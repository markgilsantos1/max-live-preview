-- Max Live Preview: export the complete current scene to Wavefront OBJ.
-- Save as preview/scene.obj in the repository checkout, then keep the browser
-- viewer open. Export again after edits; the viewer reloads the changed file.
-- This exports geometry/material approximations only; it is not Corona IR.

fn exportPreviewOBJ =
(
    local outputFile = getSaveFileName \
        caption:"Export preview scene as OBJ" \
        filename:(getDir #export + "\\scene.obj") \
        types:"Wavefront OBJ (*.obj)|*.obj|"

    if outputFile == undefined then
    (
        format "Preview export cancelled.\n"
        false
    )
    else
    (
        if (toLower (getFilenameType outputFile)) != ".obj" do
            outputFile += ".obj"

        format "Exporting the full scene to % ...\n" outputFile
        local exported = exportFile outputFile #noPrompt selectedOnly:false
        if exported then
            format "Preview export complete: %\n" outputFile
        else
        (
            format "ERROR: The registered Wavefront OBJ exporter did not complete the export.\n"
            messageBox "OBJ export did not complete. Check the Max listener and verify that the OBJ exporter is installed and the folder is writable." title:"Max Live Preview"
        )
        exported
    )
)

exportPreviewOBJ()
