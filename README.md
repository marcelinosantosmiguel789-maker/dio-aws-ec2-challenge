# Desafio DIO: Gerenciamento de Instâncias EC2 na AWS

Este repositório foi criado como parte do desafio de laboratório da **DIO (Digital Innovation One)**, com o objetivo de consolidar conhecimentos sobre o gerenciamento de instâncias **Amazon EC2 (Elastic Compute Cloud)** na AWS.

## 🚀 Introdução ao Amazon EC2

O **Amazon EC2** é um dos serviços fundamentais da AWS, fornecendo capacidade de computação escalável na nuvem. Ele permite que usuários executem servidores virtuais (instâncias), configurem segurança, redes e gerenciem armazenamento de forma flexível.

### Principais Conceitos

| Conceito | Descrição |
| :--- | :--- |
| **Instância** | Servidor virtual na nuvem AWS. |
| **AMI (Amazon Machine Image)** | Modelo pré-configurado (SO + software) para iniciar instâncias. |
| **Tipos de Instância** | Combinações de CPU, memória, armazenamento e rede para diferentes cargas de trabalho. |
| **Security Groups** | Firewall virtual que controla o tráfego de entrada e saída. |
| **Key Pairs** | Par de chaves (pública/privada) para acesso seguro via SSH ou RDP. |
| **EBS (Elastic Block Store)** | Volumes de armazenamento persistente anexados às instâncias. |

---

## 🛠️ Passo a Passo: Criando uma Instância EC2

Abaixo, descrevo o processo padrão para lançar uma instância Linux via Console AWS:

1.  **Acesse o Console AWS**: Vá até o serviço **EC2**.
2.  **Launch Instance**: Clique no botão "Launch Instance" (Executar Instância).
3.  **Nome e Tags**: Defina um nome para sua instância (ex: `MeuServidorWeb`).
4.  **Escolha da AMI**: Selecione o Sistema Operacional (ex: *Amazon Linux 2023* ou *Ubuntu*).
5.  **Tipo de Instância**: Escolha `t2.micro` (elegível para o Nível Gratuito).
6.  **Key Pair**: Crie ou selecione um par de chaves para acesso remoto.
7.  **Configurações de Rede**:
    *   Crie um **Security Group**.
    *   Permita tráfego **SSH (porta 22)** para seu IP.
    *   (Opcional) Permita **HTTP (porta 80)** se for um servidor web.
8.  **Armazenamento**: Configure o tamanho do volume EBS (padrão 8GB).
9.  **Launch**: Revise as configurações e clique em "Launch Instance".

---

## 🔐 Melhores Práticas de Segurança

Para manter seu ambiente seguro, siga estas recomendações:

*   **Princípio do Menor Privilégio**: No Security Group, libere apenas as portas necessárias e restrinja o acesso SSH ao seu endereço IP específico.
*   **Gerenciamento de Chaves**: Nunca compartilhe seu arquivo `.pem` ou `.ppk`. Armazene-o em local seguro.
*   **IAM Roles**: Use perfis do IAM para conceder permissões a aplicações rodando na instância, em vez de usar chaves de acesso fixas.
*   **Monitoramento**: Utilize o **Amazon CloudWatch** para acompanhar o desempenho e a saúde das instâncias.

---

## 💡 Insights e Aprendizados

Durante a realização deste laboratório, os principais pontos de destaque foram:

1.  **Escalabilidade**: A facilidade de alterar o tipo de instância ou adicionar novas instâncias conforme a demanda.
2.  **Modelo de Responsabilidade Compartilhada**: Entender que a AWS cuida da infraestrutura física, mas a segurança do SO e dos dados é responsabilidade do usuário.
3.  **Custo-Benefício**: A importância de desligar ou encerrar instâncias que não estão em uso para evitar cobranças desnecessárias, especialmente fora do *Free Tier*.

---

## 📂 Estrutura do Repositório

*   `README.md`: Documentação principal do desafio.
*   `/images`: (Opcional) Capturas de tela do processo de criação.
*   `/scripts`: (Opcional) Scripts de automação ou User Data utilizados.

---

## 🔗 Links Úteis

*   [Documentação Oficial Amazon EC2](https://docs.aws.amazon.com/pt_br/AWSEC2/latest/UserGuide/concepts.html)
*   [Melhores Práticas EC2](https://docs.aws.amazon.com/pt_br/AWSEC2/latest/UserGuide/ec2-best-practices.html)
*   [Portal DIO](https://www.dio.me/)

---
Desenvolvido por [Seu Nome/GitHub User] como parte da Formação AWS na DIO.
