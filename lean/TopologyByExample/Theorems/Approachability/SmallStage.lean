/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.Forcing.Constructible.CondensationHull

/-!
# Small transitive sets in the constructible universe

Condensation puts every member of a transitive set of size at most μ below
the next cardinal. No definability assumption on the small set is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Cardinal Order Forcing

variable {μ : Cardinal.{0}}

theorem initial_cardinal (μ : Cardinal.{0}) :
    IsCardinalIn univ μ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun a ha hi ↦ ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp ha
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet, card_ord] at hi
  exact (lt_ord.mp ho).not_ge hi

theorem omega_sub (h : ℵ₀ ≤ μ) : ZFSet.omega ⊆ μ.ord.toZFSet := by
  rw [← omega0_toZFSet_eq_omega, Ordinal.toZFSet_subset_toZFSet_iff, ← ord_aleph0]
  exact ord_le_ord.mpr h

/-- The bound on constructible ranks of hereditarily small sets. -/
theorem small_stage (hL : SatisfiesAxLProp (univ : Set ZFSet.{0})) (h : ℵ₀ ≤ μ)
    {X x : ZFSet.{0}} (ht : ZFSet.IsTransitive X) (hs : X.card ≤ μ) (hx : x ∈ X) :
    x ∈ lStage (succ μ).ord := by
  obtain ⟨α, _, hα⟩ :=
    ((condensation_class TransitiveModel.trans hL).2.2.2.2.2 X).mp (mem_univ _)
  let κ := succ (max α.card μ)
  have hκ : ℵ₀ < κ := (h.trans (le_max_right _ _)).trans_lt (lt_succ _)
  have ha : α < κ.ord := lt_ord.mpr ((le_max_left _ _).trans_lt (lt_succ _))
  have hw : Ordinal.omega0 < κ.ord := by
    rw [← ord_aleph0]
    exact ord_lt_ord.mpr hκ
  have hb : X ⊆ lStage κ.ord := isTransitive_lStage _ _ (lStage_mono ha.le hα)
  have hi : HasInjectionIn univ X μ.ord.toZFSet := by
    rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, card_ord]
    exact hs
  obtain ⟨_, hXH, _, β, _, _, _, _, hβ, _, hf, hp, _⟩ :=
    condensation_skolemHull hL (isSuccLimit_ord hκ.le) hw (mem_univ _) (mem_univ _)
      (initial_cardinal μ) (omega_sub h) (mem_univ _) hb ⟨x, hx⟩ hi
  rw [cardSuccIn_univ, Ordinal.card_toZFSet, card_ord, Ordinal.toZFSet_mem_toZFSet_iff] at hβ
  have hy := (ZFSet.pair_mem_prod.mp (hf.1 (hp x (hXH hx)))).2
  rw [mostowskiCollapse_eq_self_of_transitive hXH ht x hx] at hy
  exact lStage_mono hβ.le hy

end TopologyByExample.Approachability
