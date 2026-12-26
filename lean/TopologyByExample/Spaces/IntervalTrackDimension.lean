/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Spaces.IntervalTracks
public import TopologyByExample.Theorems.CompactOpenBases
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality

/-!
# Dimension and cardinality of linked tracks

Give each root one colour and colour the copies independently with
open fibres. A link needs just the colours of its two endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology unitInterval Cardinal

namespace TopologyByExample.IntervalTracks

open Space SingleUltrafilter

/-- A refinement of order at most two. -/
theorem dimAtMostOne : DimAtMostOneSpace Space := by
  classical
  constructor
  intro m U ho hu
  have hcov (z : Space) : ∃ i, z ∈ U i := mem_iUnion.mp (hu.symm ▸ mem_univ z)
  choose c hc using hcov
  let p := point (hyperfilter ℕ)
  let d (t : Track) (b : Branch) :=
    if vertex t b ∈ U (c (vertex t p)) then c (vertex t p) else c (vertex t b)
  have hd (t : Track) (b : Branch) : vertex t b ∈ U (d t b) := by
    unfold d
    split
    · assumption
    · exact hc _
  have hf (t : Track) (i : Fin m) : IsOpen {b | d t b = i} := by
    apply isOpen_iff.mpr
    intro hp
    have hi : c (vertex t p) = i := by
      change d t p = i at hp
      simpa [d] using hp
    clear hp
    subst i
    apply Filter.mem_of_superset (isOpen_iff.mp ((ho (c (vertex t p))).1 t) (hc _))
    intro n hn
    change d t (nat _ n) = c (vertex t p)
    change vertex t (nat _ n) ∈ U (c (vertex t p)) at hn
    simp [d, hn]
  let colours : Space → Set (Fin m)
    | root x => {c (root x)}
    | vertex t b => {d t b}
    | link t b => {c (root (t b)), d t b}
  let V := fun i ↦ {z | i ∈ colours z}
  refine ⟨V, fun i ↦ ⟨fun t ↦ ?_, ?_⟩, fun i z hz ↦ ?_, ?_, fun z ↦ ?_⟩
  · simpa [V, preimage, colours, eq_comm] using hf t i
  · intro t b h
    exact h.elim Or.inr Or.inl
  · cases z with
    | root x => exact (show i = c (root x) from hz).symm ▸ hc _
    | vertex t b => exact (show i = d t b from hz).symm ▸ hd t b
    | link t b =>
      rcases (show i = c (root (t b)) ∨ i = d t b from hz) with rfl | rfl
      · exact (ho _).2 t b (.inr (hc _))
      · exact (ho _).2 t b (.inl (hd t b))
  · apply eq_univ_of_forall
    intro z
    apply mem_iUnion.mpr
    cases z with
    | root x => exact ⟨_, rfl⟩
    | vertex t b => exact ⟨_, rfl⟩
    | link t b => exact ⟨_, Or.inl rfl⟩
  · change (colours z).ncard ≤ 1 + 1
    cases z with
    | root x => simp [colours]
    | vertex t b => simp [colours]
    | link t b =>
      refine (ncard_insert_le _ _).trans ?_
      rw [ncard_singleton]

/-- Roots, links and the vertices in each fixed position give discrete pieces. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  let d : Space → Option (Option Branch)
    | root _ => none
    | link _ _ => some none
    | vertex _ b => some (some b)
  apply CountableDimensionalSpace.of_discrete_pieces d
  intro z
  cases z with
  | root x =>
    refine ⟨_, isOpen_star x, .inl rfl, ?_⟩
    rintro y (rfl | ⟨t, b, _, rfl⟩) hy
    · rfl
    · cases hy
  | link t b => exact ⟨_, isOpen_link t b, rfl, fun _ h _ ↦ h⟩
  | vertex t b =>
    refine ⟨_, isOpen_patch t isOpen_univ, .inl ⟨b, trivial, rfl⟩, ?_⟩
    rintro y (⟨a, _, rfl⟩ | ⟨a, _, rfl⟩) hy
    · exact congrArg (vertex t) (Option.some.inj (Option.some.inj hy))
    · cases hy

/-- There are at most continuum many tracks and points. -/
theorem cardinality : #Space ≤ 𝔠 := by
  have ht : #Track ≤ 𝔠 := by
    refine (mk_le_of_injective (show Function.Injective (fun f : Track ↦ (f : Branch → I))
      from fun _ _ h ↦ DFunLike.coe_injective h)).trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_unitInterval]
    exact (power_le_power_left continuum_ne_zero mk_le_aleph0).trans_eq continuum_power_aleph0
  have hp : #(Track × Branch) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    exact (mul_le_mul' ht (mk_le_aleph0.trans aleph0_le_continuum)).trans_eq continuum_mul_self
  let f : I ⊕ (Track × Branch) ⊕ (Track × Branch) → Space
    | .inl x => root x
    | .inr (.inl (t, b)) => vertex t b
    | .inr (.inr (t, b)) => link t b
  have hf : Function.Surjective f := by
    intro z
    cases z with
    | root x => exact ⟨.inl x, rfl⟩
    | vertex t b => exact ⟨.inr (.inl (t, b)), rfl⟩
    | link t b => exact ⟨.inr (.inr (t, b)), rfl⟩
  refine (mk_le_of_surjective hf).trans ?_
  simp only [mk_sum, lift_id, mk_unitInterval]
  exact (add_le_add le_rfl ((add_le_add hp hp).trans_eq continuum_add_self)).trans_eq
    continuum_add_self

end TopologyByExample.IntervalTracks
