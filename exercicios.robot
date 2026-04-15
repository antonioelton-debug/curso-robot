*** Settings ***
Library    SeleniumLibrary

*** Test Cases ***

Abrir navegador e cessar o site do Organo
    Open Browser    http://localhost:3000/    Chrome

Preencher os campos do formulário
    Input Text    id:form-nome    Antonio
    Input Text    id:form-cargo    Quality Assurance
    Input Text    id:form-imagem    https://picsum.photos/200/300
    Sleep    6s
    Click Element    class:lista-suspensa
    Click Element    //option[contains(., 'UX e Design')]
    Click Element    id:form-botao
    Element Should Be Visible    class:colaborador
    Sleep    5s     
