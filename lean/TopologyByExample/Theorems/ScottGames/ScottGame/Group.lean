/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.ScottGame.Transfer

/-!
# Winning around compact sets in subspaces of W-groups

Translate the moves at the identity by all points of a compact
set K. Resolve the choice of translate after seeing the reply, then
feed the residual element to the original point strategy. The tube
lemma turns convergence of the residuals into convergence to K.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.ScottGame

namespace WinsAround

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {K : Set X} {A : Set Y}

/-- Lift moves along a relation. The simulated point reply can depend
on both the new point and the current move. -/
theorem relational [Nonempty X] (hw : WinsAround K) (R : Y → X → Prop)
    (ht : ∀ U, IsOpen U → K ⊆ U →
      IsOpen {y | ∃ x ∈ U, R y x} ∧ A ⊆ {y | ∃ x ∈ U, R y x})
    (hv : ∀ V, IsOpen V → A ⊆ V → ∃ O, IsOpen O ∧ K ⊆ O ∧
      ∀ y x, x ∈ O → R y x → y ∈ V) : WinsAround A := by
  classical
  obtain ⟨u, hu, he⟩ := hw
  let T (U : Set X) := {y | ∃ x ∈ U, R y x}
  let r (U : Set X) (y : Y) := if h : y ∈ T U then h.choose else Classical.arbitrary X
  let f (n : ℕ) (v : ∀ j < n, (Fin j → Y) → Set X) (a : Fin n → Y) :=
    u n fun i ↦ r (v i i.isLt fun j ↦ a ⟨j, j.isLt.trans i.isLt⟩) (a i)
  let d := Nat.lt_wfRel.wf.fix f
  have eq (n : ℕ) (a : Fin n → Y) : d n a =
      u n fun i ↦ r (d i (fun j ↦ a ⟨j, j.isLt.trans i.isLt⟩)) (a i) := by
    rw [show d n = f n (fun j _ ↦ d j) from WellFounded.fix_eq _ _ _]
  refine ⟨fun n a ↦ T (d n a), fun n a ↦ ?_, fun z hz V ho hA ↦ ?_⟩
  · change IsOpen (T (d n a)) ∧ A ⊆ T (d n a)
    rw [eq]
    exact ht _ (hu n _).1 (hu n _).2
  let x (n : ℕ) := r (d n (fun i ↦ z i)) (z n)
  have leg (n) : x n ∈ d n (fun i ↦ z i) ∧ R (z n) (x n) := by
    have h : z n ∈ T (d n fun i ↦ z i) := hz n
    simpa only [x, r, dite_eq_left h] using h.choose_spec
  obtain ⟨O, ho', hk, h⟩ := hv V ho hA
  have hl (n : ℕ) : x n ∈ u n (fun i ↦ x i) := by
    have hh := (leg n).1
    rwa [eq] at hh
  exact (he x hl O ho' hk).mono fun n hn ↦ h _ _ hn (leg n).2

/-- Compact sets in subspaces of W-groups are W-sets. -/
theorem group [h : EmbedsInWGroup X] (hk : IsCompact K) : WinsAround K := by
  obtain ⟨G, t, hg, hw, e, he⟩ := h.out
  obtain ⟨g, ht⟩ := hg.out
  let R (x : X) (z : G) := ∃ k ∈ K, (e k)⁻¹ * e x = z
  apply (wSpace_iff.mp hw 1).relational R
  · intro U hu h
    constructor
    · have eq : {y | ∃ z ∈ U, R y z} = ⋃ k ∈ K, (fun y ↦ (e k)⁻¹ * e y) ⁻¹' U := by
        ext y
        exact ⟨fun ⟨_, hz, k, hk, he⟩ ↦ mem_iUnion₂.mpr
          ⟨k, hk, (show (e k)⁻¹ * e y ∈ U from he.symm ▸ hz)⟩,
          fun hs ↦ let ⟨k, hk, hm⟩ := mem_iUnion₂.mp hs; ⟨_, hm, k, hk, rfl⟩⟩
      rw [eq]
      exact isOpen_biUnion fun k _ ↦ hu.preimage (continuous_const.mul he.continuous)
    exact fun y hy ↦ ⟨1, singleton_subset_iff.mp h, y, hy, inv_mul_cancel _⟩
  intro V hv hh
  obtain ⟨W, hw, rfl⟩ := he.isInducing.isOpen_iff.mp hv
  let m (p : X × G) := e p.1 * p.2
  have hm : Continuous m := (he.continuous.comp continuous_fst).mul continuous_snd
  have sub : K ×ˢ ({1} : Set G) ⊆ m ⁻¹' W := by
    rintro ⟨x, z⟩ ⟨hx, hz⟩
    change e x * z ∈ W
    rw [show z = 1 from mem_singleton_iff.mp hz, mul_one]
    exact hh hx
  obtain ⟨D, O, _, ho, hd, hk', hb⟩ :=
    generalized_tube_lemma hk isCompact_singleton (hw.preimage hm) sub
  refine ⟨O, ho, hk', ?_⟩
  rintro y _ h ⟨k, hk, rfl⟩
  have he' : e k * ((e k)⁻¹ * e y) ∈ W :=
    hb (show (k, _) ∈ D ×ˢ O from ⟨hd hk, h⟩)
  exact show e y ∈ W by simpa using he'

/-- In particular this applies to every Corson compactum. -/
theorem corson [CorsonCompactSpace X] (hk : IsCompact K) : WinsAround K := by
  have : EmbedsInWGroup X := PointGames.corson_group
  exact group hk

end WinsAround

end TopologyByExample.ScottGame
