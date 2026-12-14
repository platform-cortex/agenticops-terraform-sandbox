# agenticops-terraform-sandbox

Um módulo Terraform descartável usado para exercitar o review de código do
[agenticops](https://github.com/platform-cortex/agenticops).

O `main` tem um módulo AWS pequeno e limpo: um bucket de dados versionado,
criptografado com KMS e com acesso público bloqueado, e um bucket opcional de
logs de acesso.

Os pull requests contra o `main` adicionam código com **defeitos
propositais** (segurança, correção e convenção) para o agenticops encontrar.
Eles nunca devem ser mergeados, e nada aqui é aplicado numa conta real.

Leia em inglês: [README.md](README.md).
