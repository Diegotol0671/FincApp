-- CreateEnum
CREATE TYPE "Gender" AS ENUM ('Masculino', 'Femenino', 'Otro', 'Prefiero_no_decirlo');

-- CreateEnum
CREATE TYPE "Raza" AS ENUM ('Holstein', 'Jersey', 'Ayrshire', 'Guernsey', 'PardoSuizo', 'Angus', 'Hereford', 'Charolais', 'Limousin', 'Brahman', 'Chianina', 'Brangus', 'Nelore', 'Simmental', 'Fleckvieh', 'Normando', 'Beefmaster', 'Montbeliarde', 'Guzerat', 'Dexter');

-- CreateEnum
CREATE TYPE "geneVa" AS ENUM ('Vaca', 'Toro');

-- CreateTable
CREATE TABLE "Gestor" (
    "ID_Gestor" SERIAL NOT NULL,
    "Nombre_Completo" TEXT NOT NULL,
    "Correo" TEXT NOT NULL,
    "passwordHash" TEXT NOT NULL,
    "genero" "Gender" NOT NULL,
    "Numero_Telefonico" TEXT,
    "Birthdate" TIMESTAMP(3) NOT NULL,

    CONSTRAINT "Gestor_pkey" PRIMARY KEY ("ID_Gestor")
);

-- CreateTable
CREATE TABLE "Finca" (
    "ID_Finca" SERIAL NOT NULL,
    "Ubicacion" TEXT NOT NULL,
    "Hecateas" TEXT NOT NULL,
    "Colidancias" TEXT,
    "Descripcion" TEXT,
    "create" INTEGER NOT NULL,

    CONSTRAINT "Finca_pkey" PRIMARY KEY ("ID_Finca")
);

-- CreateTable
CREATE TABLE "Trabajador" (
    "ID_Trabajador" SERIAL NOT NULL,
    "Nombre_Completo" TEXT NOT NULL,
    "Cedula" INTEGER NOT NULL,
    "Numero_Telefonico" TEXT,
    "Correo" TEXT NOT NULL,
    "genero" "Gender" NOT NULL,
    "passwordHash" TEXT NOT NULL,
    "create" INTEGER NOT NULL,

    CONSTRAINT "Trabajador_pkey" PRIMARY KEY ("ID_Trabajador")
);

-- CreateTable
CREATE TABLE "Veterinario" (
    "ID_Veterinario" SERIAL NOT NULL,
    "Nombre_Completo" TEXT NOT NULL,
    "Cedula" TEXT NOT NULL,
    "Numero_Telefonico" TEXT,
    "Correo" TEXT NOT NULL,
    "genero" "Gender" NOT NULL,
    "passwordHash" TEXT NOT NULL,
    "create" INTEGER NOT NULL,

    CONSTRAINT "Veterinario_pkey" PRIMARY KEY ("ID_Veterinario")
);

-- CreateTable
CREATE TABLE "Finanzas" (
    "ID_Finanzas" SERIAL NOT NULL,
    "Nombre_Completo" TEXT NOT NULL,
    "Cedula" TEXT NOT NULL,
    "Numero_Telefonico" TEXT,
    "Correo" TEXT NOT NULL,
    "genero" "Gender" NOT NULL,
    "passwordHash" TEXT NOT NULL,
    "create" INTEGER NOT NULL,

    CONSTRAINT "Finanzas_pkey" PRIMARY KEY ("ID_Finanzas")
);

-- CreateTable
CREATE TABLE "Animales" (
    "ID_Animales" SERIAL NOT NULL,
    "Raza" "Raza" NOT NULL,
    "genero" "geneVa" NOT NULL,
    "Nombre" TEXT,
    "Vacunas" INTEGER NOT NULL,
    "Edad" TEXT NOT NULL,
    "Parentesco" TEXT NOT NULL,
    "Peso" TEXT NOT NULL,
    "Leche" TEXT,
    "ID_Trabajador" INTEGER,
    "ID_Veterinario" INTEGER,

    CONSTRAINT "Animales_pkey" PRIMARY KEY ("ID_Animales")
);

-- CreateTable
CREATE TABLE "Inventario" (
    "ID_Inventario" SERIAL NOT NULL,
    "Alimeto_compra" TEXT NOT NULL,
    "Costo_alimento" TEXT NOT NULL,
    "medicinas" TEXT NOT NULL,
    "Costo_medicinas" TEXT NOT NULL,
    "Alimento_consumido" TEXT NOT NULL,
    "ID_Trabajador" INTEGER,
    "ID_Veterinario" INTEGER,
    "ID_Finanzas" INTEGER,

    CONSTRAINT "Inventario_pkey" PRIMARY KEY ("ID_Inventario")
);

-- CreateTable
CREATE TABLE "Muerto" (
    "ID_Muerto" SERIAL NOT NULL,
    "Precio" TEXT NOT NULL,
    "ID_Animales" INTEGER NOT NULL,
    "ID_Finanzas" INTEGER NOT NULL,

    CONSTRAINT "Muerto_pkey" PRIMARY KEY ("ID_Muerto")
);

-- CreateTable
CREATE TABLE "Vivo" (
    "ID_Vivo" SERIAL NOT NULL,
    "Precio" TEXT NOT NULL,
    "ID_Animales" INTEGER NOT NULL,
    "ID_Finanzas" INTEGER NOT NULL,

    CONSTRAINT "Vivo_pkey" PRIMARY KEY ("ID_Vivo")
);

-- CreateIndex
CREATE UNIQUE INDEX "Gestor_Correo_key" ON "Gestor"("Correo");

-- CreateIndex
CREATE UNIQUE INDEX "Gestor_Numero_Telefonico_key" ON "Gestor"("Numero_Telefonico");

-- CreateIndex
CREATE UNIQUE INDEX "Trabajador_Cedula_key" ON "Trabajador"("Cedula");

-- CreateIndex
CREATE UNIQUE INDEX "Trabajador_Numero_Telefonico_key" ON "Trabajador"("Numero_Telefonico");

-- CreateIndex
CREATE UNIQUE INDEX "Trabajador_Correo_key" ON "Trabajador"("Correo");

-- CreateIndex
CREATE UNIQUE INDEX "Veterinario_Cedula_key" ON "Veterinario"("Cedula");

-- CreateIndex
CREATE UNIQUE INDEX "Veterinario_Numero_Telefonico_key" ON "Veterinario"("Numero_Telefonico");

-- CreateIndex
CREATE UNIQUE INDEX "Veterinario_Correo_key" ON "Veterinario"("Correo");

-- CreateIndex
CREATE UNIQUE INDEX "Finanzas_Cedula_key" ON "Finanzas"("Cedula");

-- CreateIndex
CREATE UNIQUE INDEX "Finanzas_Numero_Telefonico_key" ON "Finanzas"("Numero_Telefonico");

-- CreateIndex
CREATE UNIQUE INDEX "Finanzas_Correo_key" ON "Finanzas"("Correo");

-- AddForeignKey
ALTER TABLE "Finca" ADD CONSTRAINT "Finca_create_fkey" FOREIGN KEY ("create") REFERENCES "Gestor"("ID_Gestor") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Trabajador" ADD CONSTRAINT "Trabajador_create_fkey" FOREIGN KEY ("create") REFERENCES "Gestor"("ID_Gestor") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Veterinario" ADD CONSTRAINT "Veterinario_create_fkey" FOREIGN KEY ("create") REFERENCES "Gestor"("ID_Gestor") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Finanzas" ADD CONSTRAINT "Finanzas_create_fkey" FOREIGN KEY ("create") REFERENCES "Gestor"("ID_Gestor") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Animales" ADD CONSTRAINT "Animales_ID_Trabajador_fkey" FOREIGN KEY ("ID_Trabajador") REFERENCES "Trabajador"("ID_Trabajador") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Animales" ADD CONSTRAINT "Animales_ID_Veterinario_fkey" FOREIGN KEY ("ID_Veterinario") REFERENCES "Veterinario"("ID_Veterinario") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Inventario" ADD CONSTRAINT "Inventario_ID_Trabajador_fkey" FOREIGN KEY ("ID_Trabajador") REFERENCES "Trabajador"("ID_Trabajador") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Inventario" ADD CONSTRAINT "Inventario_ID_Veterinario_fkey" FOREIGN KEY ("ID_Veterinario") REFERENCES "Veterinario"("ID_Veterinario") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Inventario" ADD CONSTRAINT "Inventario_ID_Finanzas_fkey" FOREIGN KEY ("ID_Finanzas") REFERENCES "Finanzas"("ID_Finanzas") ON DELETE SET NULL ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Muerto" ADD CONSTRAINT "Muerto_ID_Finanzas_fkey" FOREIGN KEY ("ID_Finanzas") REFERENCES "Finanzas"("ID_Finanzas") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Vivo" ADD CONSTRAINT "Vivo_ID_Finanzas_fkey" FOREIGN KEY ("ID_Finanzas") REFERENCES "Finanzas"("ID_Finanzas") ON DELETE RESTRICT ON UPDATE CASCADE;
