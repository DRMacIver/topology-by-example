/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BellamyPower.Climb

/-!
# Lifting a continuum into a finite product

Use one application of connected mountain climbing for each factor.
Replacing the chosen coordinate leaves all earlier equalities intact.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open unitInterval

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y] [CompactSpace X] [CompactSpace Y]
  [ConnectedSpace X] [ConnectedSpace Y] {ι : Type*} [Finite ι]
  {f : X → ι → I} {p : Y → I} {a b : X} {c d : Y}

private theorem partial_pullback (hf : Continuous f) (hp : Continuous p)
    (ha : ∀ i, f a i = 0) (hb : ∀ i, f b i = 1) (hc : p c = 0) (hd : p d = 1)
    (s : Finset ι) :
    ∃ K : Set (X × (ι → Y)), IsCompact K ∧ IsConnected K ∧ (a, fun _ ↦ c) ∈ K ∧
      (b, fun _ ↦ d) ∈ K ∧ ∀ u ∈ K, ∀ i ∈ s, f u.1 i = p (u.2 i) := by
  classical
  let := Fintype.ofFinite ι
  induction s using Finset.induction_on with
  | empty => exact ⟨univ, isCompact_univ, isConnected_univ, trivial, trivial, by simp⟩
  | @insert i s hi ih =>
    obtain ⟨K, hK, hconn, hl, hr, h⟩ := ih
    let := isCompact_iff_compactSpace.mp hK
    let := isConnected_iff_connectedSpace.mp hconn
    let g (u : K) := f u.val.1 i
    have hg : Continuous g :=
      (continuous_apply i).comp (hf.comp continuous_subtypeVal.fst)
    obtain ⟨S, hs, hn, h₀, h₁, he⟩ := climb (a := (⟨_, hl⟩ : K)) (b := ⟨_, hr⟩)
      hg hp (ha i) (hb i) hc hd
    let F (v : K × Y) := (v.1.val.1, update v.1.val.2 i v.2)
    have hF : Continuous F := by
      apply Continuous.prodMk
      · exact continuous_fst.subtypeVal.fst
      · apply continuous_pi
        intro j
        by_cases hj : j = i
        · subst j
          simp only [update_self]
          exact continuous_snd
        · simp only [update_of_ne hj]
          exact (continuous_apply _).comp continuous_fst.subtypeVal.snd
    refine ⟨F '' S, hs.image hF, hn.image _ hF.continuousOn,
      ⟨_, h₀, ?_⟩, ⟨_, h₁, ?_⟩, ?_⟩
    · exact Prod.ext rfl (funext fun j ↦ by simp [F, update])
    · exact Prod.ext rfl (funext fun j ↦ by simp [F, update])
    · rintro _ ⟨u, hu, rfl⟩ j hj
      change f u.1.val.1 j = p (update u.1.val.2 i u.2 j)
      rcases Finset.mem_insert.mp hj with rfl | hj
      · rw [update_self]
        exact he _ hu
      · rw [update_of_ne (show j ≠ i by rintro rfl; contradiction)]
        exact h _ u.1.property j hj

/-- A connected subset of a pullback joining two specified corners. -/
theorem pullback (hf : Continuous f) (hp : Continuous p)
    (ha : ∀ i, f a i = 0) (hb : ∀ i, f b i = 1) (hc : p c = 0) (hd : p d = 1) :
    ∃ K : Set (X × (ι → Y)), IsCompact K ∧ IsConnected K ∧ (a, fun _ ↦ c) ∈ K ∧
      (b, fun _ ↦ d) ∈ K ∧ ∀ u ∈ K, ∀ i, f u.1 i = p (u.2 i) := by
  let := Fintype.ofFinite ι
  obtain ⟨K, hk, hn, hl, hr, h⟩ := partial_pullback hf hp ha hb hc hd Finset.univ
  exact ⟨K, hk, hn, hl, hr, fun u hu i ↦ h u hu i (Finset.mem_univ i)⟩

end TopologyByExample.BellamyPower
