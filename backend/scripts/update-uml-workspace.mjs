import { readFile, writeFile } from 'node:fs/promises';
import { resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const backendRoot = resolve(fileURLToPath(new URL('..', import.meta.url)));
const workspacePath = resolve(backendRoot, '../structurizr/workspace.json');
const imagePath = resolve(backendRoot, '../structurizr/c4-codigo.svg');
const workspaceSource = await readFile(workspacePath, 'utf8');
const workspace = JSON.parse(workspaceSource);
const imageView = workspace.views.imageViews.find((view) => view.key === 'C4-codigo');

if (!imageView) {
    throw new Error('A vista C4-codigo não foi encontrada em structurizr/workspace.json');
}

const oldContent = JSON.stringify(imageView.content);
const newContent = JSON.stringify(`data:image/svg+xml;base64,${(await readFile(imagePath)).toString('base64')}`);

if (workspaceSource.split(oldContent).length !== 2) {
    throw new Error('Não foi possível atualizar a imagem UML no workspace do Structurizr');
}

await writeFile(workspacePath, workspaceSource.replace(oldContent, newContent));
