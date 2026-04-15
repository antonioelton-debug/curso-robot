*** Settings ***
Resource            ../resources/main.robot
Test Setup          Dado que eu acesse o Organo
Test Teardown       Fechar o navegador
#Test Teardown    Close Browser    # Fecha o navegador automaticamente após cada teste

*** Variables ***
${BOTAO_CARD}             id:form-botao
${ERRO_NOME}              id:form-nome-erro
${ERRO_CARGO}             id:form-cargo-erro
${ERRO_TIME}              id:form-times-erro

*** Test Cases ***
Verificar se quando um campo obrigatório não for preenchido corretamente, o sistema exibe uma mensagem de campo obrigatório
    [Documentation]    Verifica se o sistema impede o envio do formulário vazio e exibe alertas.
    Dado que clico no botão "Criar card"
    Então apresenta mensagens de erros nos campos obrigatórios


*** Comments ***
#*** Keywords ***
#Dado que acesso o site Organo
    #Open Browser    ${URL}    ${Browser}
    #Maximize Browser Window    # Boa prática para evitar elementos escondidos

Dado que clico no botão "Criar card"
    Click Element    ${BOTAO_CARD}

Então apresenta mensagens de erros nos campos obrigatórios
    Element Should Be Visible    ${ERRO_NOME}
    Element Should Be Visible    ${ERRO_CARGO}
    Element Should Be Visible    ${ERRO_TIME}
    # validando a mensagem do campo cargo
    Element Text Should Be    ${ERRO_CARGO}    O campo cargo deve ser preenchido 