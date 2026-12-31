/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Euler.Ordered
public import TopologyByExample.Theorems.PL.Realization.Faces
import Mathlib.Data.Nat.Choose.Sum

/-!
# The lower intervals of a simplicial face poset

In the strict lower interval of a nonempty face, group all nonempty chains
by their largest element. The alternating sum over the Boolean lattice
then determines the signed chain count of the interval. Summing over all
faces gives the alternating face formula for the entire order complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Finset

namespace TopologyByExample.PL

open FiniteT0

variable {V : Type*} {K : PreAbstractSimplicialComplex V} [Fintype K.faces]

open Classical in
private theorem sum_sign_lower (p : K.faces) :
    ∑ q ∈ univ.filter (· < p), (-1 : ℤ) ^ q.val.card = -1 - (-1) ^ p.val.card := by
  have hn := face_nonempty p.property
  have hp : p.val ∈ p.val.powerset.erase ∅ :=
    mem_erase.mpr ⟨hn.ne_empty, mem_powerset.mpr Subset.rfl⟩
  have he : (∅ : Finset V) ∈ p.val.powerset := mem_powerset.mpr (empty_subset _)
  have hs : ∑ q ∈ univ.filter (· < p), (-1 : ℤ) ^ q.val.card =
      ∑ s ∈ (p.val.powerset.erase ∅).erase p.val, (-1 : ℤ) ^ s.card := by
    refine sum_bij (fun q _ ↦ q.val) ?_ ?_ ?_ (fun _ _ ↦ rfl)
    · intro q hq
      have hlt := (mem_filter.mp hq).2
      exact mem_erase.mpr ⟨fun h ↦ hlt.ne (Subtype.ext h), mem_erase.mpr
        ⟨(face_nonempty q.property).ne_empty, mem_powerset.mpr hlt.le⟩⟩
    · exact fun _ _ _ _ h ↦ Subtype.ext h
    · intro s hs
      obtain ⟨hne, hs⟩ := mem_erase.mp hs
      obtain ⟨hs0, hs⟩ := mem_erase.mp hs
      have hsp := mem_powerset.mp hs
      let q : K.faces :=
        ⟨s, face_of_subset p.property hsp (ne_empty_iff_nonempty.mp hs0)⟩
      have hlt : q < p := lt_of_le_of_ne hsp (fun h ↦ hne (congrArg Subtype.val h))
      exact ⟨q, mem_filter.mpr ⟨mem_univ _, hlt⟩, rfl⟩
  rw [hs, ← sub_eq_of_eq_add (add_sum_erase _ (fun s ↦ (-1 : ℤ) ^ #s) hp).symm]
  have hz := sum_powerset_neg_one_pow_card_of_nonempty hn
  rw [← add_sum_erase _ _ he, card_empty, pow_zero] at hz
  omega

open Classical in
private theorem chainSum_lower (p : K.faces) :
    chainSum (· ≤ ·) (univ.filter (· < p)) = -(-1 : ℤ) ^ p.val.card := by
  have hs := one_sub_chainSum_eq_sum_lower (univ.filter (· < p))
  have he : ∑ q ∈ univ.filter (· < p),
      chainSum (· ≤ ·) ((univ.filter (· < p)).filter (· < q)) =
      ∑ q ∈ univ.filter (· < p), -(-1 : ℤ) ^ q.val.card := by
    refine sum_congr rfl fun q hq ↦ ?_
    have hlt := (mem_filter.mp hq).2
    have hf : (univ.filter (· < p)).filter (· < q) = univ.filter (· < q) := by
      ext x
      simp only [mem_filter, mem_univ, true_and, and_iff_right_iff_imp]
      exact fun hx ↦ hx.trans hlt
    rw [hf, chainSum_lower q]
  rw [he, sum_neg_distrib, sum_sign_lower] at hs
  omega
termination_by p.val.card
decreasing_by exact card_lt_card (show q.val ⊂ p.val from hlt)

omit [Fintype K.faces] in
/-- The signed chain count of the proper nonempty subfaces of a face. -/
theorem chainSum_Iio_face [Finite K.faces] (p : K.faces) [Fintype ↥(Set.Iio p)] :
    chainSum (· ≤ ·) (univ : Finset ↥(Set.Iio p)) = -(-1 : ℤ) ^ p.val.card := by
  classical
  let := Fintype.ofFinite K.faces
  exact (chainSum_univ_subtype (· ≤ ·) (· ∈ Set.Iio p)).trans (chainSum_lower p)

/-- Grouping the chains in the face poset by the largest face gives
the alternating face sum, including the empty face. -/
theorem chainSum_faces (K : PreAbstractSimplicialComplex V) [Fintype K.faces] :
    chainSum (· ≤ ·) (univ : Finset K.faces) =
      1 + ∑ p : K.faces, (-1 : ℤ) ^ p.val.card := by
  classical
  have hs := one_sub_chainSum_eq_sum_lower (univ : Finset K.faces)
  simp only [chainSum_lower, sum_neg_distrib] at hs
  omega

end TopologyByExample.PL
