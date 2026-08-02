window.Demo = {};

window.Demo.EditMarkdown = function (editorId, value) {
    const elt = document.getElementById(editorId);
    if (elt) {
        const editor = new EasyMDE({
            element: elt,
            initialValue: value,
            autoDownloadFontAwesome: false,
            inputStyle: 'textarea',
            nativeSpellcheck: false,
            sideBySideFullscreen: false,
            previewImagesInEditor: true
        });
    }
}