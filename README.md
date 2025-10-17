# Laboratório de IaC com Terraform e AWS - PUC Minas

## Disciplina: Infraestrutura como Código
## Professor: Kledson Hugo

### Objetivo

Este projeto utiliza o Terraform para provisionar uma infraestrutura básica na AWS, consistindo em uma VPC com uma sub-rede pública que hospeda uma instância EC2 funcionando como um servidor web "Hello World".

### Recursos Provisionados

-   VPC
-   Subnet Pública
-   Internet Gateway
-   Tabela de Rotas
-   Security Group (liberando portas 80 e 22)
-   Instância EC2 (t2.micro) com um servidor web Apache

### Pré-requisitos

1.  [Terraform](https://www.terraform.io/downloads.html) instalado.
2.  [AWS CLI](https://aws.amazon.com/cli/) instalado.
3.  Credenciais da AWS configuradas (recomenda-se usar um perfil nomeado).

### Como Executar

1.  Clone o repositório:
    ```bash
    git clone <URL_DO_SEU_REPOSITORIO>
    cd puc-minas-iac-lab
    ```

2.  Inicialize o Terraform. Isso irá baixar o provedor da AWS.
    ```bash
    terraform init
    ```

3.  Planeje a execução para visualizar o que será criado.
    ```bash
    terraform plan
    ```

4.  Aplique a configuração para criar a infraestrutura na AWS.
    ```bash
    terraform apply
    ```
    Digite `yes` quando solicitado para confirmar.

5.  Ao final, o Terraform exibirá a URL do seu servidor web no output `website_url`.

### Como Destruir a Infraestrutura

Para remover todos os recursos criados e evitar custos, execute:
```bash
terraform destroy