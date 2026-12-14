# Third-Party Notices

Record Only is an independent fork of the Meetily Community Edition. It is not
affiliated with or endorsed by Zackriya Solutions.

This file records the principal third-party components distributed with the
application. The MPL-2.0 components are listed below with their exact versions
and where their source is published.

## Meetily Community Edition

- Project: Meetily Community Edition
- Copyright: Copyright (c) 2024 Zackriya Solutions
- License: MIT
- Source: https://github.com/Zackriya-Solutions/meetily

The complete MIT text is included as `LICENSE.md` beside this notice.

## FFmpeg

- Project: FFmpeg
- License: GNU Lesser General Public License 2.1 or later
- Project site: https://ffmpeg.org/
- Source: the exact source archive, detached signature, checksum, and build
  configuration are attached to the same GitHub release as the application

Record Only invokes FFmpeg as a separate executable. Release builds use no GPL
or nonfree FFmpeg components and no external codec libraries. The exact build
configuration is included in `licenses/ffmpeg/` in the application bundle.

## Rust and native components

The application includes Rust crates under permissive or weak-copyleft
licenses, principally MIT, Apache-2.0, BSD, ISC, Unlicense, Zlib, Unicode-3.0,
and MPL-2.0. The MPL-2.0 crates, with the version this release contains and
where its source is published (each crate's page on crates.io links its
repository and offers the source archive of that version):

Notable MPL-2.0 components include:

- colored 2.2.0: https://crates.io/crates/colored/2.2.0
- cssparser 0.36.0: https://crates.io/crates/cssparser/0.36.0
- cssparser-macros 0.6.1: https://crates.io/crates/cssparser-macros/0.6.1
- dtoa-short 0.3.5: https://crates.io/crates/dtoa-short/0.3.5
- option-ext 0.2.0: https://crates.io/crates/option-ext/0.2.0
- selectors 0.36.1: https://crates.io/crates/selectors/0.36.1
- symphonia 0.5.5: https://crates.io/crates/symphonia/0.5.5
- symphonia-bundle-flac 0.5.5: https://crates.io/crates/symphonia-bundle-flac/0.5.5
- symphonia-bundle-mp3 0.5.5: https://crates.io/crates/symphonia-bundle-mp3/0.5.5
- symphonia-codec-aac 0.5.5: https://crates.io/crates/symphonia-codec-aac/0.5.5
- symphonia-codec-adpcm 0.5.5: https://crates.io/crates/symphonia-codec-adpcm/0.5.5
- symphonia-codec-pcm 0.5.5: https://crates.io/crates/symphonia-codec-pcm/0.5.5
- symphonia-codec-vorbis 0.5.5: https://crates.io/crates/symphonia-codec-vorbis/0.5.5
- symphonia-core 0.5.5: https://crates.io/crates/symphonia-core/0.5.5
- symphonia-format-isomp4 0.5.5: https://crates.io/crates/symphonia-format-isomp4/0.5.5
- symphonia-format-mkv 0.5.5: https://crates.io/crates/symphonia-format-mkv/0.5.5
- symphonia-format-ogg 0.5.5: https://crates.io/crates/symphonia-format-ogg/0.5.5
- symphonia-format-riff 0.5.5: https://crates.io/crates/symphonia-format-riff/0.5.5
- symphonia-metadata 0.5.5: https://crates.io/crates/symphonia-metadata/0.5.5
- symphonia-utils-xiph 0.5.5: https://crates.io/crates/symphonia-utils-xiph/0.5.5
- webpki-roots 0.25.4: https://crates.io/crates/webpki-roots/0.25.4
- Eigen, compiled into ONNX Runtime: https://gitlab.com/libeigen/eigen

Notable inference components include:

- llama-cpp-rs / llama.cpp bindings — MIT OR Apache-2.0:
  https://github.com/utilityai/llama-cpp-rs
- whisper-rs — Unlicense: https://github.com/tazz4843/whisper-rs
- ONNX Runtime Rust bindings — MIT OR Apache-2.0:
  https://github.com/pykeio/ort
- ONNX Runtime — MIT, Copyright (c) Microsoft Corporation:
  https://github.com/microsoft/onnxruntime. `ort-sys 2.0.0-rc.10` links ONNX
  Runtime 1.22.0 statically. The third-party code inside it, such as Eigen
  (MPL-2.0), protobuf and ONNX, is listed with its licenses in
  https://github.com/microsoft/onnxruntime/blob/v1.22.0/ThirdPartyNotices.txt

The source form of the MPL-covered crates is the source archive of the version
named above on crates.io. The source form of Eigen is the one at the link above,
at the version ONNX Runtime 1.22.0 takes.

## JavaScript components

The frontend includes packages under permissive licenses and these MPL-2.0
packages. Each is listed with the version this release contains and the page of
its package on npm, which links its repository and offers the source archive of
that version:

- @blocknote/core 0.36.0: https://www.npmjs.com/package/@blocknote/core/v/0.36.0
- @blocknote/react 0.36.0: https://www.npmjs.com/package/@blocknote/react/v/0.36.0
- @blocknote/shadcn 0.36.0: https://www.npmjs.com/package/@blocknote/shadcn/v/0.36.0
- axe-core 4.12.1: https://www.npmjs.com/package/axe-core/v/4.12.1

The source form of these is the archive of that version on npm.

## Bundled voice models

Two small models that tell voices apart are built into the application.

### pyannote segmentation-3.0

- Model: pyannote segmentation-3.0, in the ONNX conversion by onnx-community
- Trained by: Séverin Baroudi, with pyannote.audio 3.0.0
- pyannote.audio and the papers behind the model: Hervé Bredin and Alexis
  Plaquet
- Copyright: Copyright (c) 2020 CNRS
- License: MIT
- File the build takes:
  https://huggingface.co/onnx-community/pyannote-segmentation-3.0/resolve/main/onnx/model.onnx
- Converted from: https://huggingface.co/pyannote/segmentation-3.0

The MIT text is the one in `LICENSE.md` beside this notice, with the copyright
line above.

### WeSpeaker ResNet34-LM

- Model: WeSpeaker ResNet34-LM trained on VoxCeleb
  (`wespeaker_en_voxceleb_resnet34_LM`)
- Authors: the WeSpeaker project: https://github.com/wenet-e2e/wespeaker
- Original: https://huggingface.co/Wespeaker/wespeaker-resnet34-LM
- License: CC BY 4.0, as WeSpeaker states for this model on that page:
  https://creativecommons.org/licenses/by/4.0/
- Changes: sherpa-onnx (k2-fsa) added metadata to the model with
  `scripts/wespeaker/add_meta_data.py`:
  https://github.com/k2-fsa/sherpa-onnx/blob/master/scripts/wespeaker/add_meta_data.py
- File the build takes, the ONNX file of the sherpa-onnx release, which Record
  Only bundles as sherpa-onnx publishes it:
  https://github.com/k2-fsa/sherpa-onnx/releases/download/speaker-recongition-models/wespeaker_en_voxceleb_resnet34_LM.onnx

Record Only offers this model without warranty.

## Downloadable models

Apart from the two voice models above, model weights are not part of the
application installer. When a user chooses to download a model, Record Only
displays its source, attribution, and license before downloading it.

- Qwen 3.5 GGUF — Apache-2.0:
  https://huggingface.co/unsloth/Qwen3.5-2B-GGUF
- NVIDIA Parakeet TDT v2/v3 ONNX conversions — CC-BY-4.0:
  https://huggingface.co/istupakov/parakeet-tdt-0.6b-v2-onnx and
  https://huggingface.co/istupakov/parakeet-tdt-0.6b-v3-onnx
- whisper.cpp model files — MIT:
  https://huggingface.co/ggerganov/whisper.cpp

Google Gemma weights are not offered for a new download unless their current
terms can be displayed and explicitly accepted.
