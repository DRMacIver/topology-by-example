/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Spaces.LeafBundle008
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Small diagonals from closed sets of size at most ℵ₁

A deleted-square family can be thinned to size ℵ₁. When all sets up to
that size are closed, the thinned family avoids the diagonal even after
taking its closure. Applications include topologies of small complements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Closedness of sets of size at most ℵ₁ gives a small diagonal. -/
theorem SmallDiagonal.of_closed_alephOne {X : Type} [TopologicalSpace X]
    (h : ∀ A : Set X, #A ≤ ℵ₁ → IsClosed A) : SmallDiagonal X := by
  refine SmallDiagonal.iff_on.mpr fun S hs hu ↦ ?_
  have hb : #((ℵ₁).ord.ToType) ≤ #S := by
    rw [mk_ord_toType, aleph_one_le_iff]
    exact lt_of_not_ge fun he ↦ hu (le_aleph0_iff_set_countable.mp he)
  obtain ⟨f⟩ := hb
  let g := Subtype.val ∘ f
  have hi : Injective g := Subtype.val_injective.comp f.injective
  have hc : #(range g) = ℵ₁ := (mk_range_eq g hi).trans (mk_ord_toType _)
  refine ⟨range g, range_subset_iff.mpr (fun i ↦ (f i).property),
    fun ht ↦ aleph0_lt_aleph_one.not_ge (hc.symm ▸ le_aleph0_iff_set_countable.mpr ht), ?_⟩
  rintro ⟨x, y⟩ hm he
  obtain rfl : x = y := he
  let A (p : X × X → X) := p '' range g \ {x}
  have ho (p) : IsOpen (A p)ᶜ := (h _
    ((mk_le_mk_of_subset sdiff_subset).trans (mk_image_le.trans hc.le))).isOpen_compl
  have hx (p) : x ∈ (A p)ᶜ := fun hn ↦ hn.2 rfl
  obtain ⟨z, ⟨hz, hz'⟩, hg⟩ := mem_closure_iff.mp hm _
    ((ho Prod.fst).prod (ho Prod.snd)) ⟨hx _, hx _⟩
  have h₁ : z.1 = x := by_contra fun hn ↦ hz ⟨mem_image_of_mem _ hg, hn⟩
  have h₂ : z.2 = x := by_contra fun hn ↦ hz' ⟨mem_image_of_mem _ hg, hn⟩
  obtain ⟨i, rfl⟩ := hg
  exact hs (f i).property (h₁.trans h₂.symm)

/-- In the small-complement topology on ℵω, sets of size ℵ₁ are closed. -/
theorem SingularToronto.smallDiagonal : SmallDiagonal SingularToronto.Space := by
  apply SmallDiagonal.of_closed_alephOne
  intro S hs
  apply isOpen_compl_iff.mp
  intro _
  rw [compl_compl]
  exact hs.trans_lt (aleph_lt_aleph.mpr (by simp))

namespace ContinuumComplements

/-- The power set of the real line. -/
def Space := Set ℝ

instance : Nontrivial Space := inferInstanceAs (Nontrivial (Set ℝ))

/-- The carrier has the cardinality of the power set of the real line. -/
theorem size : #Space = 2 ^ 𝔠 := by rw [Space, mk_set, mk_real]

private theorem small_union {A B : Set Space} (ha : #A ≤ 𝔠) (hb : #B ≤ 𝔠) :
    #(A ∪ B : Set Space) ≤ 𝔠 :=
  (mk_union_le _ _).trans ((add_le_add ha hb).trans_eq (add_eq_self aleph0_le_continuum))

instance : TopologicalSpace Space where
  IsOpen U := U.Nonempty → #(Uᶜ : Set Space) ≤ 𝔠
  isOpen_univ := fun _ ↦ by simp
  isOpen_inter U V hu hv h := by
    rw [compl_inter]
    exact small_union (hu (h.mono inter_subset_left)) (hv (h.mono inter_subset_right))
  isOpen_sUnion S hs := by
    rintro ⟨x, U, hu, hx⟩
    exact (mk_le_mk_of_subset (compl_subset_compl.mpr
      (subset_sUnion_of_mem hu))).trans (hs U hu ⟨x, hx⟩)

private theorem small_closed {A : Set Space} (h : #A ≤ 𝔠) : IsClosed A := by
  apply isOpen_compl_iff.mp
  intro _
  rwa [compl_compl]

instance : T1Space Space :=
  ⟨fun x ↦ small_closed (by rw [mk_singleton]; exact one_le_aleph0.trans aleph0_le_continuum)⟩

private theorem proper {A : Set Space} (h : #A ≤ 𝔠) : A ≠ Set.univ := by
  rintro rfl
  rw [mk_univ, size] at h
  exact (Cardinal.cantor _).not_ge h

instance : PreirreducibleSpace Space where
  isPreirreducible_univ U V hu hv hU hV := by
    have hn := proper (small_union (hu (hU.mono inter_subset_right))
      (hv (hV.mono inter_subset_right)))
    obtain ⟨x, hx⟩ := Set.nonempty_compl.mpr hn
    simp only [mem_compl_iff, mem_union, not_or, not_not] at hx
    exact ⟨x, trivial, hx⟩

instance : PSpace Space where
  isOpen_of_isGδ S h := by
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    intro hn
    rw [compl_iInter]
    refine (mk_iUnion_le _).trans ((mul_le_mul' ?_ ?_).trans_eq (mul_eq_self aleph0_le_continuum))
    · rw [mk_nat]
      exact aleph0_le_continuum
    exact ciSup_le' fun n ↦ ho n (hn.mono (iInter_subset U n))

/-- Every subset of size at most the continuum is closed and proper. -/
theorem not_density : ¬ Cardinals.density Space ≤ 𝔠 := by
  intro h
  obtain ⟨A, ha, hc⟩ := (Cardinals.density_le_iff aleph0_le_continuum).mp h
  exact proper hc ((small_closed hc).dense_iff.mp ha)

/-- Taking ℵ₁ pairs suffices to obtain a family whose closure misses the diagonal. -/
theorem smallDiagonal : SmallDiagonal Space :=
  SmallDiagonal.of_closed_alephOne fun _ h ↦ small_closed (h.trans aleph_one_le_continuum)

end ContinuumComplements

end TopologyByExample
