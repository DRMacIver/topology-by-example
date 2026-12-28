/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovExtension
public import TopologyByExample.Theorems.LocalCountabilityMaps
public import TopologyByExample.Theorems.Networks

/-!
# Networks reflected by Katětov extensions

All six properties follow by restricting the relevant network
to the original subspace or to a neighbourhood within it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X]

theorem reflect_countableNetwork (h : CountableNetwork (KatetovExtension X)) :
    CountableNetwork X :=
  CountableNetwork.of_isInducing embedding.isInducing

theorem reflect_countableKNetwork (h : CountableKNetwork (KatetovExtension X)) :
    CountableKNetwork X :=
  CountableKNetwork.of_isInducing embedding.isInducing

theorem reflect_sigmaLocallyFiniteNetwork (h : SigmaLocallyFiniteNetwork (KatetovExtension X)) :
    SigmaLocallyFiniteNetwork X :=
  SigmaLocallyFiniteNetwork.of_isInducing embedding.isInducing

theorem reflect_sigmaLocallyFiniteKNetwork (h : SigmaLocallyFiniteKNetwork (KatetovExtension X)) :
    SigmaLocallyFiniteKNetwork X :=
  SigmaLocallyFiniteKNetwork.of_isInducing embedding.isInducing

theorem reflect_locallyCountableNetwork (h : LocallyCountableNetwork (KatetovExtension X)) :
    LocallyCountableNetwork X :=
  LocallyCountableNetwork.of_embedding embedding.isEmbedding

theorem reflect_locallyCountableKNetwork (h : LocallyCountableKNetwork (KatetovExtension X)) :
    LocallyCountableKNetwork X :=
  LocallyCountableKNetwork.of_embedding embedding.isEmbedding

end TopologyByExample.KatetovExtension
