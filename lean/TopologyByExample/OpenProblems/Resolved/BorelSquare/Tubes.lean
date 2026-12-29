/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.Arrangement

/-!
# Open sets of admissible translations

A finite set of shifts works simultaneously in some nonempty open region
of tuples. First place the points in prescribed open sets, then cover the
resulting translates. Passing to open representatives and using the tube
lemma allows the shifts as well as the points to vary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.TranslatedGamma

open TopologicalSpace

open LuzinGeneric

namespace Arrangement

variable {R : Set ℝ} (A : Arrangement R)

/-- The finite set of translates at one stage. -/
def block (a : OmegaOne) : Set ℝ :=
  (fun d : R ↦ A.x a + d.val) '' (A.D a : Set R)

theorem finite_block (a : OmegaOne) : (A.block a).Finite :=
  (A.D a).finite_toSet.image _

/-- The union of all the translated sets. -/
def points : Set ℝ := ⋃ a, A.block a

theorem block_subset (a : OmegaOne) : A.block a ⊆ A.points :=
  subset_iUnion A.block a

variable {m : ℕ}

private theorem place (E : Finset R) {V : Set (Fin m → ℝ)}
    (hv : IsOpen V) (hn : V.Nonempty) (a : OmegaOne) :
    ∃ t : Fin m → OmegaOne, (∀ i, a ≤ t i) ∧ (∀ i, A.D (t i) = E) ∧ A.x ∘ t ∈ V := by
  obtain ⟨z, hz⟩ := hn
  obtain ⟨B, ho, hs⟩ := isOpen_pi_iff'.mp hv z hz
  choose t ht he hB using fun i ↦ A.placement E (B i) (ho i).1 ⟨z i, (ho i).2⟩ a
  exact ⟨t, ht, he, hs fun i _ ↦ hB i⟩

private theorem expand (E : Finset R) {V : Set (Fin m → ℝ)} {O : Set ℝ}
    (hv : IsOpen V) (ho : IsOpen O) (z : Fin m → ℝ) (hz : z ∈ V)
    (he : ∀ i, ∀ d ∈ E, z i + d.val ∈ O) :
    ∃ (W : Set (Fin m → ℝ)) (P : Set R), IsOpen W ∧ W.Nonempty ∧ W ⊆ V ∧
      IsOpen P ∧ (E : Set R) ⊆ P ∧ ∀ y ∈ W, ∀ i, ∀ d ∈ P, y i + d.val ∈ O := by
  let U := ⋂ i, {w : (Fin m → ℝ) × R | w.1 i + w.2.val ∈ O}
  have hu : IsOpen U := by
    refine isOpen_iInter_of_finite fun i ↦ ?_
    exact ho.preimage (((continuous_apply i).comp continuous_fst).add
      (continuous_subtypeVal.comp continuous_snd))
  have hs : {z} ×ˢ (E : Set R) ⊆ U := by
    rintro ⟨y, d⟩ ⟨(rfl : y = z), hd⟩
    exact mem_iInter.mpr fun i ↦ he i d hd
  obtain ⟨W, P, hw, hp, hW, hP, h⟩ :=
    generalized_tube_lemma isCompact_singleton E.finite_toSet.isCompact hu hs
  exact ⟨W ∩ V, P, hw.inter hv, ⟨z, hW rfl, hz⟩, inter_subset_right, hp, hP,
    fun y hy i d hd ↦ mem_iInter.mp (h (show (y, d) ∈ W ×ˢ P from ⟨hy.1, hd⟩)) i⟩

/-- The shifts in an admissible open set can all be used throughout a single
smaller open region, while the selected cover member contains the fixed set. -/
def admissible (R : Set ℝ) (S : Finset ℝ) (U O : ℕ → Set ℝ) (V : Set (Fin m → ℝ)) :
    Set (Set R) :=
  {P | IsOpen P ∧ ∃ (k : ℕ) (W : Set (Fin m → ℝ)),
    (S : Set ℝ) ⊆ U k ∧ IsOpen W ∧ W.Nonempty ∧ W ⊆ V ∧
    ∀ y ∈ W, ∀ i, ∀ d ∈ P, y i + d.val ∈ O k}

/-- Admissible sets contain every finite set of parameters. -/
theorem finite_admissible (S : Finset ℝ) (hs : (S : Set ℝ) ⊆ A.points)
    (U O : ℕ → Set ℝ) (ho : ∀ k, IsOpen (O k)) (hc : OmegaCovers U A.points)
    (a : OmegaOne) (ha : ∀ b ≥ a, ∀ d ∈ A.D b, ∀ k,
      A.x b + d.val ∈ U k ↔ A.x b + d.val ∈ O k)
    {V : Set (Fin m → ℝ)} (hv : IsOpen V) (hn : V.Nonempty) (E : Finset R) :
    ∃ P ∈ admissible R S U O V, (E : Set R) ⊆ P := by
  obtain ⟨t, ht, he, hz⟩ := A.place E hv hn a
  have hfin := S.finite_toSet.union (finite_iUnion fun i ↦ A.finite_block (t i))
  obtain ⟨k, hk⟩ := hc hfin.toFinset (by
    rw [hfin.coe_toFinset]
    exact union_subset hs (iUnion_subset fun i ↦ A.block_subset (t i)))
  rw [hfin.coe_toFinset] at hk
  have hm (i : Fin m) (d : R) (hd : d ∈ E) : (A.x ∘ t) i + d.val ∈ O k := by
    have hd' : d ∈ A.D (t i) := (he i).symm ▸ hd
    exact (ha _ (ht i) d hd' k).mp (hk (Or.inr <|
      mem_iUnion.mpr ⟨i, mem_image_of_mem _ hd'⟩))
  obtain ⟨W, P, hw, hW, hsub, hp, hP, h⟩ := expand E hv (ho k) _ hz hm
  exact ⟨P, ⟨hp, k, W, subset_union_left.trans hk, hw, hW, hsub, h⟩, hP⟩

end Arrangement

end TopologyByExample.OpenProblems.Resolved.TranslatedGamma
