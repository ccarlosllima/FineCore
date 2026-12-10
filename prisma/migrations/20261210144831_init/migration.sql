-- CreateTable
CREATE TABLE "Cliente" (
    "id" SERIAL NOT NULL,
    "name" TEXT NOT NULL,
    "limit" DECIMAL(65,30) NOT NULL,
    "ativo" BOOLEAN NOT NULL DEFAULT true,

    CONSTRAINT "Cliente_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Documento" (
    "documentoId" SERIAL NOT NULL,
    "clientId" INTEGER NOT NULL,
    "documentoNomeSacado" TEXT NOT NULL,
    "documentoValor" DECIMAL(65,30) NOT NULL,
    "documentoDataVencimento" TIMESTAMP(3) NOT NULL,
    "pago" BOOLEAN NOT NULL DEFAULT false,

    CONSTRAINT "Documento_pkey" PRIMARY KEY ("documentoId")
);

-- AddForeignKey
ALTER TABLE "Documento" ADD CONSTRAINT "Documento_clientId_fkey" FOREIGN KEY ("clientId") REFERENCES "Cliente"("id") ON DELETE RESTRICT ON UPDATE CASCADE;
