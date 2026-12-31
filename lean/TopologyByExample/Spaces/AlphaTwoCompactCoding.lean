/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoCompactBasic
import Mathlib.Algebra.Group.Finsupp
import Mathlib.Topology.Algebra.Group.Pointwise
import Mathlib.Topology.Algebra.Monoid

/-!
# Encoding compact matrix data by generators of a countable group

A null list of data can be encoded by generators of the countable Boolean
group. Each continuous character pulls back to a finite mask. Conversely,
when the readings have unit vectors, a character determined by finitely
many readings transfers back as a continuous character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactRamsey

open RamseyGroup (D F Pos reserve reserve_large V C Mask Built coord e)


private theorem from_values (b : D → F) (hb : {t | b t ≠ 0}.Finite) :
    ∃ c : C, Mask c ∧ ∀ t, c (e t) = b t := by
  let s := hb.toFinset
  refine ⟨∑ t ∈ s, coord t, ⟨s, fun v hv ↦ ?_⟩, fun t ↦ ?_⟩
  · rw [AddMonoidHom.finsetSum_apply]
    exact Finset.sum_eq_zero hv
  rw [AddMonoidHom.finsetSum_apply]
  have hm (i) : i ∈ s ↔ b i ≠ 0 := hb.mem_toFinset
  by_cases h : b t = 0
  · rw [h]
    refine Finset.sum_eq_zero fun i hi ↦ ?_
    exact (RamseyGroup.coord_e _ _).trans
      (ite_eq_right (show t ≠ i from fun e ↦ (hm i).mp hi (e ▸ h)))
  rw [Finset.sum_eq_single_of_mem t ((hm t).mpr h), RamseyGroup.coord_e, ite_eq_left rfl]
  · exact (RamseyGroup.eq_one h).symm
  exact fun i _ hi ↦ (RamseyGroup.coord_e _ _).trans (ite_eq_right (Ne.symm hi))

/-- Allocate separate generators to the unit vectors and to the prescribed data. -/
theorem encode (a : D → K) (ha : Tendsto a cofinite (𝓝 0))
    {T : Type} (l : T → Char) (hl : ∀ i, Continuous (l i)) :
    ∃ (k p : D → D) (L : T → C), Injective p ∧ (∀ i, Mask (L i)) ∧
      (∀ i t, L i (e (k t)) = l i (unit t)) ∧ (∀ i t, L i (e (p t)) = l i (a t)) := by
  obtain ⟨u⟩ : Nonempty ((D ⊕ D) ≃ D) := nonempty_equiv_of_countable
  let b (i : T) (t : D) := l i (Sum.elim unit a (u.symm t))
  have hb (i) : {t | b i t ≠ 0}.Finite := by
    have hu := ((hl i).tendsto' 0 0 (map_zero _)).comp null_units
    have hv := ((hl i).tendsto' 0 0 (map_zero _)).comp ha
    have h0 : {(0 : F)} ∈ 𝓝 (0 : F) := by rw [nhds_discrete]; exact mem_pure.mpr rfl
    have h₁ := mem_cofinite.mp (hu h0)
    have h₂ := mem_cofinite.mp (hv h0)
    refine ((h₁.image (u ∘ Sum.inl)).union (h₂.image (u ∘ Sum.inr))).subset ?_
    intro t ht
    change l i (Sum.elim unit a (u.symm t)) ≠ 0 at ht
    cases he : u.symm t with
    | inl s =>
      rw [he] at ht
      exact Or.inl ⟨s, ht, (congrArg u he).symm.trans (u.apply_symm_apply t)⟩
    | inr s =>
      rw [he] at ht
      exact Or.inr ⟨s, ht, (congrArg u he).symm.trans (u.apply_symm_apply t)⟩
  choose L hL he using fun i ↦ from_values (b i) (hb i)
  refine ⟨u ∘ Sum.inl, u ∘ Sum.inr, L, u.injective.comp Sum.inr_injective, hL, ?_, ?_⟩
  · intro i t
    simp [he, b]
  intro i t
  simp [he, b]

/-- Turn a finite combination of readings on generators back into a continuous
character. It agrees on every input whose prescribed readings match. -/
theorem decode {T : Type} [DecidableEq T] {L : T → C} {d : C} (hd : Built L d)
    (k : T → D) (he : ∀ i j, L i (e (k j)) = if j = i then 1 else 0)
    (l : T → Char) (hl : ∀ i, Continuous (l i)) :
    ∃ c : Char, Continuous c ∧ ∀ x y, (∀ i, l i x = L i y) → c x = d y := by
  obtain ⟨s, hs⟩ := hd
  let b (i : T) : F →+ V := Finsupp.singleAddHom (k i)
  let g (i : T) := (d.comp (b i)).comp (l i)
  refine ⟨∑ i ∈ s, g i, ?_, fun x y hx ↦ ?_⟩
  · have hc (i) : Continuous (g i) :=
      (continuous_of_discreteTopology (f := d.comp (b i))).comp (hl i)
    simp only [show (⇑(∑ i ∈ s, g i)) = fun x ↦ ∑ i ∈ s, g i x from
      funext fun _ ↦ AddMonoidHom.finsetSum_apply _ _ _]
    exact continuous_finsetSum _ fun i _ ↦ hc i
  let z := ∑ i ∈ s, b i (l i x)
  have hz : (∑ i ∈ s, g i) x = d z := by
    rw [AddMonoidHom.finsetSum_apply]
    simp [z, map_sum, g]
  rw [hz, ← sub_eq_zero, ← map_sub]
  apply hs
  intro i hi
  have hb (j : T) (a : F) : L i (b j a) = if j = i then a else 0 := by
    by_cases h : a = 0
    · simp [h]
    rw [RamseyGroup.eq_one h]
    exact he i j
  rw [map_sub, sub_eq_zero]
  unfold z
  rw [map_sum, Finset.sum_eq_single_of_mem i hi, hb, ite_eq_left rfl, hx]
  exact fun j _ hj ↦ (hb j _).trans (ite_eq_right hj)

end TopologyByExample.Alpha.CompactRamsey
