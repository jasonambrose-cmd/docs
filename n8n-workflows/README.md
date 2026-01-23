# n8n Workflows

This directory contains your n8n workflow definitions.

## Structure

- Each workflow is stored as a JSON file
- Workflows can be imported/exported from the n8n UI
- You can version control your workflows by committing them to git

## Importing Workflows

1. Open n8n at http://localhost:5678
2. Click on "Workflows" in the menu
3. Click "Import from File"
4. Select the workflow JSON file from this directory

## Exporting Workflows

1. Open the workflow you want to export in n8n
2. Click on the three dots menu (...)
3. Select "Download"
4. Save the file to this directory

## Example Workflows

Check out the n8n templates library for example workflows:
https://n8n.io/workflows/

## Workflow Best Practices

1. **Naming**: Use descriptive names for your workflows
2. **Documentation**: Add notes to complex nodes to explain their purpose
3. **Error Handling**: Use error workflows to catch and handle failures
4. **Testing**: Test workflows with sample data before deploying
5. **Credentials**: Keep credentials secure and never commit them to git
6. **Versioning**: Export and commit workflows after significant changes
