*** Settings ***
Resource            ../resources/main.robot
Test Setup          Dado que eu acesse o Organo
Test Teardown       Fechar o navegador

*** Comments ***
Organização para Page Object Model

#*** Variables ***
${URL}                    http://localhost:3000/
${BROWSER}                Chrome
${CAMPO_NOME}             id:form-nome
${CAMPO_CARGO}            id:form-cargo
${CAMPO_IMAGEM}           id:form-imagem
${CAMPO_TIME}             class:lista-suspensa
${BOTAO_CARD}             id:form-botao
# Dados abaixo passados para a lista "selecionar_times"
#${OPCAO_PROGRAMACAO}      //option[contains(.,'Programação')]
#${OPCAO_FRONT}            //option[contains(.,'Front-End')]
#${OPCAO_DADOS}            //option[contains(.,'Data Science')]
#${OPCAO_DEVOPS}           //option[contains(.,'Devops')]
#${OPCAO_UX}               //option[contains(.,'UX e Design')]
#${OPCAO_MOBILE}           //option[contains(.,'Mobile')]
#${OPCAO_INOVACAO}         //option[contains(.,'Inovação e Gestão')]

@{selecionar_times}
...      //option[contains(.,'Programação')]
...      //option[contains(.,'Front-End')]
...      //option[contains(.,'Data Science')]
...      //option[contains(.,'Devops')]
...      //option[contains(.,'UX e Design')]
...      //option[contains(.,'Mobile')]
...      //option[contains(.,'Inovação e Gestão')]

*** Test Cases ***
Verificar se ao preencher os campos do formulário corretamente os dados são inseridos na lista e se um novo card é criado no time esperado
    #Dado que eu acesse o Organo
    #Quando preencho os campos do formulário
    Dado que eu preencha os campos do formulário
    E clico no botão "Criar card"
    Então identifico o card dentro do time esperado

Verificar se é possível criar mais de um card se preenchermos os campos corretamente
    Dado que eu preencha os campos do formulário
    E clico no botão "Criar card"
    Então identificar 3 cards no time esperado

Verificar se é possível criar um card para cada time disponível se preenchermos os campos corretamente
    Dado que eu preencha os campos do formulário
    Então criar e identificar um card em cada time disponível

    
*** Comments *** 
    Imput text    locator    Text -> locator é o elemento id="form-nome"(alterado igual na linha abaixo) e Text o que vai ser digitado   
    Input Text    id:form-nome      Akemi
    Input Text    id:form-cargo     Desenvolvedora
    Input Text    id:form-imagem    https://picsum.photos/200/300
    Click Element    class:lista-suspensa
    Click Element    //option[contains(., 'Programação')]
    Sleep    10s
    Click Element    id:form-botao
    Element Should Be Visible    class:colaborador
    Sleep    5s

#*** Keywords ***

#Dado que eu acesse o Organo
    #Open Browser    ${URL}    ${BROWSER}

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