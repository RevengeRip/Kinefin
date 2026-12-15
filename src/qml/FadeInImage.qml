// SPDX-FileCopyrightText: 2026 Kinefin contributors
// SPDX-License-Identifier: GPL-3.0-or-later
import QtQuick
import org.kde.kirigami as Kirigami

// A fetched image that fades in once its source has loaded, over a placeholder declared under it with `visible: <id>.opacity < 1`: a reload of the same source at another size (a resize) keeps the picture, and only a new source brings the placeholder back
Image {
    // Not bound to the status: Qt passes through Loading at every reload at a new size, even with retainWhileLoading, which would hide the picture at each step of a resize
    property bool shown: false

    asynchronous: true
    retainWhileLoading: true
    sourceSize.width: width * Screen.devicePixelRatio
    opacity: shown ? 1 : 0
    Behavior on opacity {
        NumberAnimation { duration: Kirigami.Units.longDuration; easing.type: Easing.OutCubic }
    }

    // Emitted before the new source loads, even from the cache, so the status that follows always decides
    onSourceChanged: shown = false
    onStatusChanged: {
        if (status !== Image.Loading)
            shown = status === Image.Ready;
    }
}
