*** Settings ***
Resource    ../main.robot

*** Variables ***
${URL}                    http://localhost:3000/
${BROWSER}                Chrome
${CAMPO_NOME}             id:form-nome
${CAMPO_CARGO}            id:form-cargo
${CAMPO_IMAGEM}           id:form-imagem
${CAMPO_TIME}             class:lista-suspensa
${BOTAO_CARD}             id:form-botao

@{selecionar_times}
...      //option[contains(.,'Programação')]
...      //option[contains(.,'Front-End')]
...      //option[contains(.,'Data Science')]
...      //option[contains(.,'Devops')]
...      //option[contains(.,'UX e Design')]
...      //option[contains(.,'Mobile')]
...      //option[contains(.,'Inovação e Gestão')]


*** Keywords ***
Dado que eu preencha os campos do formulário
    ${Nome}           FakerLibrary.First Name
    Input Text        ${CAMPO_NOME}      ${Nome}
    ${Cargo}          FakerLibrary.Job
    Input Text        ${CAMPO_CARGO}     ${Cargo}
    ${Imagem}         FakerLibrary.Image Url    width=200    height=200
    Input Text        ${CAMPO_IMAGEM}    ${Imagem}
    Click Element     ${CAMPO_TIME}
    Click Element     ${selecionar_times}[0]
    Sleep    4s
E clico no botão "Criar card"
    Click Element    ${BOTAO_CARD}


Então identifico o card dentro do time esperado
    Element Should Be Visible    class:colaborador
    Sleep    5s

Então identificar 3 cards no time esperado
    FOR    ${i}    IN RANGE    1    3
        Dado que eu preencha os campos do formulário
        E clico no botão "Criar card"
        
    END
    Sleep    10s

Então criar e identificar um card em cada time disponível
    FOR    ${indice}    ${time}    IN ENUMERATE    @{selecionar_times}
        Dado que eu preencha os campos do formulário
        Click Element    ${time}
        E clico no botão "Criar card"
        
    END
    Sleep    10s 

Dado que clico no botão "Criar card"
    Click Element    ${BOTAO_CARD}

Então apresenta mensagens de erros nos campos obrigatórios
    Element Should Be Visible    ${ERRO_NOME}
    Element Should Be Visible    ${ERRO_CARGO}
    Element Should Be Visible    ${ERRO_TIME}
    # validando a mensagem do campo cargo
    Element Text Should Be    ${ERRO_CARGO}    O campo cargo deve ser preenchido 