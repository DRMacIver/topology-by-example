---
name: Dow–van Mill extremally disconnected Dowker space
aliases: [extremally disconnected Dowker space]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.OpenProblemLiteratureSpaces.dowVanMillEDDowker_not_countablyParacompact)"}
lean:
  type: TopologyByExample.OpenProblemLiteratureSpaces.DowVanMillExtremallyDisconnectedDowker
  module: TopologyByExample.Spaces.OpenProblemLiteratureSpaces
forms:
  subject: the Dow–van Mill extremally disconnected Dowker space
---
## Definition

Apply the Dow–van Mill extremally disconnected resolution to [Rudin's Dowker space](../rudin-dowker-space/index.md): embed Rudin's Dowker space as a closed subspace of an extremally disconnected space of ultrafilters on a discrete set so that every point outside the embedded copy is isolated while normality is preserved.

## Description

This space is normal, Hausdorff, and extremally disconnected, yet it is not countably paracompact—a ZFC extremally disconnected Dowker space.
