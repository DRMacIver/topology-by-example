/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianIdeals
import Mathlib.Tactic.TypeStar

/-!
# A dimension obstruction from two nonnormal Alexandrov factors

Disjoint closed sets admitting specialisations from the same point force a
high multiplicity in a certain finite open cover. A failure of normality in
each factor produces four such disjoint sets in the product.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Disjoint closed sets all meeting one point closure force multiplicity at
least their number in every shrinking of a suitable finite cover. -/
theorem CoveringDimLe.closed_bound {ι : Type*} [Fintype ι] [Nonempty ι] {n : ℕ}
    (h : CoveringDimLe X n) (x : X) (K : ι → Set X) (hc : ∀ i, IsClosed (K i))
    (hd : Pairwise fun i j ↦ Disjoint (K i) (K j)) (hs : ∀ i, ∃ y ∈ K i, x ⤳ y) :
    Fintype.card ι ≤ n + 1 := by
  classical
  let m := Fintype.card ι
  let e : Fin m ≃ ι := (Fintype.equivFin ι).symm
  let U (i : Fin m) := (⋃ j ∈ ({i} : Set (Fin m))ᶜ, K (e j))ᶜ
  have ho (i) : IsOpen (U i) :=
    ((toFinite _).isClosed_biUnion fun j _ ↦ hc (e j)).isOpen_compl
  have hcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_
    by_cases hy : ∃ i, y ∈ K i
    · obtain ⟨i, hi⟩ := hy
      refine ⟨e.symm i, fun h ↦ ?_⟩
      obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp h
      exact disjoint_left.mp (hd (show e j ≠ i from fun he ↦
        hj (e.injective (he.trans (e.apply_symm_apply i).symm)))) hj' hi
    refine ⟨e.symm (Classical.arbitrary ι), fun h ↦ ?_⟩
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.mp h
    exact hy ⟨_, hj⟩
  obtain ⟨V, hv, hsub, he, hb⟩ := h m U ho hcov
  have hx : {i | x ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨y, hy, hxy⟩ := hs (e i)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (he.symm ▸ mem_univ y)
    have hij : i = j := by
      by_contra hn
      exact hsub _ hj (mem_iUnion₂.mpr ⟨i, hn, hy⟩)
    exact hxy.mem_open (hv i) (hij.symm ▸ hj)
  simpa only [hx, ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin, m] using hb x

namespace ProductSeparation

private theorem two_sets [AlexandrovDiscrete X] (h : ¬NormalSpace X) :
    ∃ (x : X) (K : Bool → Set X), (∀ i, IsClosed (K i)) ∧
      (Pairwise fun i j ↦ Disjoint (K i) (K j)) ∧ ∀ i, ∃ y ∈ K i, x ⤳ y := by
  have hn : ∃ A B : Set X, IsClosed A ∧ IsClosed B ∧ Disjoint A B ∧
      ¬ Disjoint (nhdsKer A) (nhdsKer B) := by
    by_contra! hsep
    exact h ⟨fun A B ha hb hd ↦ ⟨nhdsKer A, nhdsKer B, isOpen_nhdsKer, isOpen_nhdsKer,
      subset_nhdsKer, subset_nhdsKer, hsep A B ha hb hd⟩⟩
  obtain ⟨A, B, ha, hb, hd, hn⟩ := hn
  obtain ⟨x, hx, hy⟩ := not_disjoint_iff.mp hn
  refine ⟨x, fun b ↦ if b then A else B, ?_, ?_, ?_⟩
  · intro b
    cases b
    · exact hb
    exact ha
  · rintro (_ | _) (_ | _) hne
    · exact (hne rfl).elim
    · exact hd.symm
    · exact hd
    exact (hne rfl).elim
  intro b
  cases b
  · exact mem_nhdsKer_iff_specializes.mp hy
  exact mem_nhdsKer_iff_specializes.mp hx

/-- Two nonnormal Alexandrov spaces have a product of covering dimension
at least three. -/
theorem normal_of_dimension_two [AlexandrovDiscrete X] [AlexandrovDiscrete Y]
    (h : CoveringDimLe (X × Y) 2) : NormalSpace X ∨ NormalSpace Y := by
  by_contra! hn
  obtain ⟨x, A, ha, hd, hx⟩ := two_sets hn.1
  obtain ⟨y, B, hb, he, hy⟩ := two_sets hn.2
  have hle := h.closed_bound (x, y) (fun i : Bool × Bool ↦ A i.1 ×ˢ B i.2)
    (fun _ ↦ (ha _).prod (hb _)) (by
      intro i j hij
      refine disjoint_left.mpr fun z hi hj ↦ hij (Prod.ext ?_ ?_)
      · exact by_contra fun h ↦ disjoint_left.mp (hd h) hi.1 hj.1
      exact by_contra fun h ↦ disjoint_left.mp (he h) hi.2 hj.2) (by
      intro i
      obtain ⟨a, h₁, h₂⟩ := hx i.1
      obtain ⟨b, h₃, h₄⟩ := hy i.2
      exact ⟨(a, b), ⟨h₁, h₃⟩, specializes_prod.mpr ⟨h₂, h₄⟩⟩)
  exact (by decide : ¬ Fintype.card (Bool × Bool) ≤ 2 + 1) hle

/-- If the product of two Alexandrov spaces has dimension at most one, one
of the two factors is normal. -/
theorem normal_of_dimension_one [AlexandrovDiscrete X] [AlexandrovDiscrete Y]
    [h : DimAtMostOneSpace (X × Y)] : NormalSpace X ∨ NormalSpace Y :=
  normal_of_dimension_two (h.out.mono (by decide))

end ProductSeparation

end TopologyByExample
