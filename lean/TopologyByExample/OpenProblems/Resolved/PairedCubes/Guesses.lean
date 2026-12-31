/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairedCubes.Convergence
import Mathlib.SetTheory.Cardinal.Finsupp
import TopologyByExample.Spaces.RudinPart03

/-!
# Diamond guesses for paired Boolean groups

Encode the prescribed entries of the generating rows and families of
finite combinations by subsets of the first uncountable ordinal. In the
second application a closure condition brings the witnesses for all
finite tests below the guessing stage.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

open OrdinalCombinatorics Order
open Cardinal hiding univ

/-- All prescriptions on a bounded set of coordinates occur on later rows. -/
def Full (R : Seeds) : Prop :=
  ∀ b : I, ∀ q : Cube, ∃ i > b, ∀ p : Coord, p.1 < b → R i p = q p

private theorem size : ℵ₀ ≤ #I := by
  rw [RudinDowker.cardinal_index]
  exact aleph0_le_aleph _

/-- Choose the prescribed part of each row using diamond. -/
theorem exists_full (d : DiamondSequence) : ∃ R, Full R := by
  classical
  have hm : #(Coord × K) ≤ #I := by
    unfold Coord
    simp only [mk_prod, lift_id]
    exact mul_le_of_le size
      (mul_le_of_le size le_rfl (mk_le_aleph0.trans size)) (mk_le_aleph0.trans size)
  obtain ⟨c⟩ := hm
  let R (i : I) (p : Coord) : K :=
    if h : ∃ z, c (p, z) ∈ d.guess i then Classical.choose h else 0
  refine ⟨R, fun b q ↦ ?_⟩
  let S := {p : Coord | p.1 < b}
  let U := (fun p ↦ c (p, q p)) '' S
  have hu : U.Countable := (countable_earlier b).image _
  obtain ⟨a, ha⟩ := exists_bound_of_countable (hu.insert b)
  obtain ⟨i, hi, hd⟩ := d.guess_bounded (show U ⊆ Iio a from (subset_insert b U).trans ha)
  refine ⟨i, lt_trans (ha (mem_insert b U)) hi, fun p hp ↦ ?_⟩
  have hx : ∃ z, c (p, z) ∈ d.guess i := ⟨q p, hd.symm ▸ mem_image_of_mem _ hp⟩
  change (if h : ∃ z, c (p, z) ∈ d.guess i then Classical.choose h else 0) = _
  rw [dite_eq_left hx]
  have hy := hd.subset (Classical.choose_spec hx)
  obtain ⟨r, _, hr⟩ := hy
  obtain ⟨rfl, he⟩ := Prod.mk.inj (c.injective hr)
  exact he.symm

private theorem countable_constraints (i : I) :
    {F : Finset Coord | ∀ p ∈ F, p.1 ≤ i}.Countable := by
  obtain ⟨b, hb⟩ := exists_gt i
  apply ((countable_ofPred_finite_subset (countable_earlier b)).preimage
    (Finset.coe_injective (α := Coord))).mono
  intro F hF
  exact ⟨F.finite_toSet, fun p hp ↦ lt_of_le_of_lt (hF p hp) hb⟩

private theorem reflect (d : DiamondSequence) (S : Set I) (g : I → Finset Coord → I) :
    ∃ a, d.guess a = S ∩ Iio a ∧ (Iio a).Nonempty ∧
      ∀ i < a, ∀ F : Finset Coord, (∀ p ∈ F, p.1 < a) →
        ∃ j, i ≤ j ∧ g j F < a := by
  classical
  choose φ hφ using fun i ↦ exists_bound_of_countable ((countable_constraints i).image (g i))
  have hcf : Order.cof I ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using aleph0_lt_aleph_one.ne'
  have hc : IsClub {a : I | ∀ b < a, φ b < a} :=
    IsClub.diag hcf (fun b ↦ isClub_Ioi (φ b))
  let k : I := Classical.arbitrary _
  obtain ⟨a, ha, hk, hf⟩ := d.stationary S ((isClub_Ioi k).inter hcf hc)
  refine ⟨a, ha, ⟨k, hk⟩, fun i hi F hF ↦ ?_⟩
  let T := insert i (F.image Prod.fst)
  have ht : T.Nonempty := ⟨i, Finset.mem_insert_self _ _⟩
  let j := T.max' ht
  have hj : j < a := by
    rcases Finset.mem_insert.mp (T.max'_mem ht) with h | h
    · exact lt_of_eq_of_lt h hi
    obtain ⟨p, hp, he⟩ := Finset.mem_image.mp h
    exact lt_of_eq_of_lt he.symm (hF p hp)
  have hle : ∀ p ∈ F, p.1 ≤ j := fun p hp ↦
    T.le_max' _ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hp))
  refine ⟨j, T.le_max' _ (Finset.mem_insert_self _ _), lt_trans ?_ (hf j hj)⟩
  exact hφ j ⟨F, hle, rfl⟩

/-- The coherent system selected from one diamond sequence works simultaneously
for both sides and all adherent sets. -/
theorem exists_realizing (d : DiamondSequence) (R : Seeds) :
    ∃ A, ∀ s B, Adherent R A s B → Realized R A s B := by
  have : Infinite I := infinite_iff.mpr size
  have he : #(Bool × Word) ≤ #I := by
    unfold Word
    simp only [mk_prod, mk_finsupp_of_infinite, lift_id]
    exact mul_le_of_le size (mk_le_aleph0.trans size)
      (max_le le_rfl (mk_le_aleph0.trans size))
  obtain ⟨e⟩ := he
  let G (a : I) : Request := e ⁻¹' d.guess a
  obtain ⟨A, h⟩ := build R G
  refine ⟨A, fun s B ha ↦ ?_⟩
  by_contra hn
  choose v hv hv' hj using high_support h ha hn
  let c (i : I) (F : Finset Coord) := e (s, v i F)
  choose bound hb using fun i F ↦ exists_bound_of_countable
    ((v i F).support.countable_toSet.insert (c i F))
  let S := (fun w ↦ e (s, w)) '' B
  obtain ⟨a, hd, hne, hr⟩ := reflect d S bound
  have hs : Ready R A a (G a) s := by
    intro i hi F hf
    obtain ⟨j, hij, hja⟩ := hr i hi F hf
    obtain ⟨k, hk, hjk⟩ := hj j F
    refine ⟨bound j F, hja, v j F, fun l hl ↦ hb j F (mem_insert_of_mem _ hl),
      ⟨?_, hv' j F⟩, k, hk, lt_of_le_of_lt hij hjk⟩
    change c j F ∈ d.guess a
    rw [hd]
    exact ⟨⟨v j F, hv j F, rfl⟩, lt_trans (hb j F (mem_insert _ _)) hja⟩
  obtain ⟨t, u, hu, hu', ht, hz⟩ := (h a).2 hne ⟨s, hs⟩
  have htu (n : ℕ) : t = s ∧ u n ∈ B := by
    have hn' : e (t, u n) ∈ d.guess a := hu n
    rw [hd] at hn'
    obtain ⟨w, hw, hew⟩ := hn'.1
    obtain ⟨hst, hw'⟩ := Prod.mk.inj (e.injective hew)
    exact ⟨hst.symm, hw' ▸ hw⟩
  obtain rfl := (htu 0).1
  exact hn ⟨u, fun n ↦ (htu n).2, converges h hu' ht (Eventually.of_forall hz)⟩

end TopologyByExample.OpenProblems.Resolved.PairedCubes
