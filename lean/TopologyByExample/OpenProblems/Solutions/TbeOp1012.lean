/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.BanachCK.Bridge
public import TopologyByExample.OpenProblems.Solutions.TypeBEasyHalves
public import TopologyByExample.Theorems.BanachCK.Miljutin
public import TopologyByExample.Theorems.CountableMetrizableTotallyDisconnected

/-!
# TBE-OP-1012 under the Continuum Hypothesis

Koszmider's question asks whether, for every compact Hausdorff space `K` of weight less than `𝔠`,
the space `C(K)` is Banach-isomorphic to `C(L)` for some totally disconnected compact Hausdorff
space `L`. The source poses it under `MA + ¬CH`; the catalogue statement drops that hypothesis.
Under `CH` the answer is yes, by a classical argument:

* weight less than `𝔠 = ℵ₁` means countable weight, so `K` is second countable, hence
  metrizable;
* a countable compact metrizable space is totally disconnected, and one takes `L = K`;
* for an uncountable compact metrizable `K`, Miljutin's theorem gives
  `C(K) ≃L C(ℕ → Bool)`, and the Cantor space is totally disconnected.

This establishes the consistency of the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1012

open TopologyByExample.OpenProblems.Opit2Ch38To55

/-- TBE-OP-1012: under `CH`, for every compact Hausdorff space `K` of weight less than `𝔠`,
`C(K)` is Banach-isomorphic to `C(L)` for a totally disconnected compact Hausdorff `L`. -/
theorem op1012 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    KoszmiderMaNotChSmallWeightCkBoolean := by
  intro K _ hc hT hw
  rw [hCH, Cardinal.lt_aleph_one_iff] at hw
  have := Solutions.TypeBEasyHalves.secondCountableTopology_of_topWeight_le hw
  have : MetrizableSpace K := metrizableSpace_of_t3_secondCountable K
  by_cases hK : Countable K
  · have := totallyDisconnectedSpace_of_countable_metrizable K
    exact ⟨K, inferInstance, hc, hT, this,
      Solutions.BanachCK.areBanachIsomorphicCK_of_clE (ContinuousLinearEquiv.refl ℝ _)⟩
  · obtain ⟨e⟩ := BanachCK.nonempty_continuousLinearEquiv_cantorSpace (K := K) hK
    exact ⟨ℕ → Bool, inferInstance, inferInstance, inferInstance, inferInstance,
      Solutions.BanachCK.areBanachIsomorphicCK_of_clE e⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1012
