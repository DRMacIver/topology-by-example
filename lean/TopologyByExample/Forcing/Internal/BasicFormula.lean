/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Basic
public import TopologyByExample.Forcing.FormulaMeta.Derive

/-!
# Uniform formulas for spaces in a transitive model

Each command registers a reusable rule for `uform_auto`. Proving that a new assertion
about all spaces is a sentence needs no manipulation of bound variables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.Internal

derive_zf IsTopology
derive_zf Covers
derive_zf Compact
derive_zf CountablyCompact
derive_zf Hausdorff
derive_zf Adherent
derive_zf CountablyTight
derive_zf Separable
derive_zf HereditarilySeparable
derive_zf ConvergesAlong
derive_zf SeqCompact
derive_zf Sequential
derive_zf Small

derive_zf T unfolding ForSpaces
derive_zf A unfolding ForSpaces
derive_zf V unfolding ForSpaces

end TopologyByExample.Forcing.Internal
