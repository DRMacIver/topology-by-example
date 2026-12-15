/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1

/-!
# Martin's axiom with `𝔠 = ℵ₂`: full Martin's axiom and the negation of `CH`

When `𝔠 = ℵ₂`, Martin's axiom (`MA(κ)` for every `κ < 𝔠`) says no more than `MA(ℵ₁)`, since every
cardinal below `ℵ₂` is at most `ℵ₁`. The Solovay–Tennenbaum model (Model 4: the length-`ω₂`
finite-support ccc iteration over `L`) satisfies both `MA(ℵ₁)` and `𝔠 = ℵ₂`, so the conjunction is
consistent with ZFC (`maContinuumEqAleph2ConsistentWithZFC`), and it implies full Martin's axiom
together with `¬ CH` (`martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2`). A theorem proved
from `MartinsAxiom ∧ ¬ CH` therefore holds in a model certified by this bundle.

## Main results

* `TopologyByExample.SetTheory.MartinsAxiomKappa.mono`: `MA(λ)` implies `MA(κ)` for `κ ≤ λ`.
* `TopologyByExample.Forcing.martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2`.
* `TopologyByExample.Forcing.maContinuumEqAleph2ConsistentWithZFC`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.SetTheory

/-- `MA(λ)` implies `MA(κ)` for `κ ≤ λ`. -/
theorem MartinsAxiomKappa.mono {κ μ : Cardinal.{0}} (h : MartinsAxiomKappa μ) (hκμ : κ ≤ μ) :
    MartinsAxiomKappa κ := fun P _ _ hccc D hD hDκ ↦ h P hccc D hD (hDκ.trans hκμ)

end TopologyByExample.SetTheory

namespace TopologyByExample.Forcing

open SetTheory

/-- Under `𝔠 = ℵ₂`, `MA(ℵ₁)` gives full Martin's axiom, and the continuum hypothesis fails. -/
theorem martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2
    (h : MartinsAxiomKappa (Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :
    MartinsAxiom ∧ ¬ Cardinal.continuum.{0} = Cardinal.aleph 1 := by
  obtain ⟨hMA, hc⟩ := h
  have h2 : (Cardinal.aleph 2 : Cardinal.{0}) = Order.succ (Cardinal.aleph 1) := by
    rw [Cardinal.succ_aleph]; norm_num
  refine ⟨fun κ hκ ↦ hMA.mono ?_, fun hCH ↦ ?_⟩
  · rw [hc, h2] at hκ
    exact Order.lt_succ_iff.1 hκ
  · rw [hc, h2] at hCH
    exact (Order.lt_succ (Cardinal.aleph 1)).ne' hCH

/-- `MA(ℵ₁) ∧ 𝔠 = ℵ₂` holds in a countable transitive model of ZFC: the Solovay–Tennenbaum model
(Model 4). By `martinsAxiom_and_not_ch_of_maAleph1_continuumEqAleph2` it certifies theorems proved
from full Martin's axiom and `¬ CH`. -/
def maContinuumEqAleph2ConsistentWithZFC :
    ConsistentWithZFC
      (MartinsAxiomKappa (Cardinal.aleph 1) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2) :=
  martinAxiomAleph1IndependentOfZFC.toConsistentWithZFC.and
    continuumEqAleph2IndependentOfZFC.toConsistentWithZFC
    (let ⟨M, _, hc2, _, _, _, _, _, _, _, _, _, _, hMA⟩ := exists_ctm_model4_ma_aleph1_profile.{0};
      ⟨M, satisfies_martinAxiomAleph1Sentence_iff.mpr hMA,
        satisfies_continuumEqAleph2Sentence_iff.mpr hc2⟩)

end TopologyByExample.Forcing
