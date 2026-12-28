/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularGDeltaSequences
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Cardinal bounds from regular Gδ diagonals

For each open neighbourhood of the diagonal choose a cover by open sets
whose squares lie inside it. Almost Lindelöfness gives a countable family
whose closures separate points. Under weak Lindelöfness use instead the
closures of unions of subfamilies. These are the countable cases of
Gotchev's cardinal bounds for regular diagonals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.RegularGDeltaDiagonal

variable {X : Type*} [TopologicalSpace X]

private theorem covers (hd : RegularGDeltaDiagonal X) :
    ∃ W : ℕ → Set (X × X), ∃ U : ℕ → Set (Set X),
      (∀ n, (∀ V ∈ U n, IsOpen V ∧ V ×ˢ V ⊆ W n) ∧ ⋃₀ U n = univ) ∧
      (⋂ n, closure (W n)) = diagonal X := by
  obtain ⟨W, ho, he⟩ := IsRegularGDelta.sequence hd
  refine ⟨W, fun n ↦ {V | IsOpen V ∧ V ×ˢ V ⊆ W n}, fun n ↦ ⟨fun _ h ↦ h, ?_⟩, he⟩
  refine eq_univ_of_forall fun x ↦ mem_sUnion.mpr ?_
  obtain ⟨A, B, ha, hb, hx, hx', hs⟩ := isOpen_prod_iff.mp (ho n).1 x x ((ho n).2 rfl)
  exact ⟨A ∩ B, ⟨ha.inter hb, fun _ h ↦ hs ⟨h.1.1, h.2.2⟩⟩, hx, hx'⟩

private theorem powerset_bound {Y : Type*} [Countable Y] : #(Set Y) ≤ 𝔠 := by
  rw [mk_set, ← two_power_aleph0]
  exact power_le_power_left two_ne_zero mk_le_aleph0

/-- The closures selected from a sequence of covers separate points. -/
theorem cardinality_of_almostLindelof (hd : RegularGDeltaDiagonal X)
    (hl : AlmostLindelofSpace X) : #X ≤ 𝔠 := by
  obtain ⟨W, U, hu, he⟩ := covers hd
  choose V hs hc hv using fun n ↦ hl (U n) (fun v h ↦ ((hu n).1 v h).1) (hu n).2
  let F := ⋃ n, V n
  have : Countable F := (countable_iUnion hc).to_subtype
  let f (x : X) := {v : F | x ∈ closure v.val}
  refine (mk_le_of_injective (f := f) ?_).trans powerset_bound
  intro x y hxy
  refine (show (x, y) ∈ diagonal X from he.subset (mem_iInter.mpr fun n ↦ ?_))
  obtain ⟨v, hvn, hx⟩ := hv n x
  let i : F := ⟨v, mem_iUnion.mpr ⟨n, hvn⟩⟩
  have hy : y ∈ closure v := hxy.subset (show i ∈ f x from hx)
  refine closure_mono ((hu n).1 v (hs n hvn)).2 ?_
  rw [closure_prod_eq]
  exact ⟨hx, hy⟩

/-- For a weakly Lindelöf space the closures of subunions separate points. -/
theorem cardinality_of_weaklyLindelof (hd : RegularGDeltaDiagonal X)
    [hl : WeaklyLindelofSpace X] : #X ≤ 2 ^ 𝔠 := by
  obtain ⟨W, U, hu, he⟩ := covers hd
  choose V hs hc hv using fun n ↦ hl.out (U n) (fun v h ↦ ((hu n).1 v h).1) (hu n).2
  let F := ⋃ n, V n
  have : Countable F := (countable_iUnion hc).to_subtype
  let f (x : X) := {A : Set F | x ∈ closure (⋃ v ∈ A, v.val)}
  refine (mk_le_of_injective (f := f) ?_).trans ?_
  · intro x y hxy
    refine (show (x, y) ∈ diagonal X from he.subset (mem_iInter.mpr fun n ↦ ?_))
    by_contra hn
    obtain ⟨A, B, ha, hb, hx, hy, h⟩ :=
      isOpen_prod_iff.mp isClosed_closure.isOpen_compl x y (show (x, y) ∈ (closure (W n))ᶜ from hn)
    let R := {v : F | v.val ∈ V n ∧ (A ∩ v.val).Nonempty}
    have hr : R ∈ f x := by
      refine closure_mono ?_ ((hv n).open_subset_closure_inter ha hx)
      rintro z ⟨hza, hz⟩
      obtain ⟨v, hvn, hzv⟩ := mem_sUnion.mp hz
      exact mem_iUnion₂.mpr ⟨⟨v, mem_iUnion.mpr ⟨n, hvn⟩⟩, ⟨hvn, z, hza, hzv⟩, hzv⟩
    have hr' : y ∈ closure (⋃ v ∈ R, v.val) := hxy.subset hr
    obtain ⟨b, hbb, hbr⟩ := mem_closure_iff.mp hr' B hb hy
    obtain ⟨v, ⟨hvn, a, haa, hav⟩, hbv⟩ := mem_iUnion₂.mp hbr
    exact h (show (a, b) ∈ A ×ˢ B from ⟨haa, hbb⟩)
      (subset_closure (((hu n).1 _ (hs n hvn)).2 ⟨hav, hbv⟩))
  rw [mk_set]
  exact power_le_power_left two_ne_zero powerset_bound

end TopologyByExample.RegularGDeltaDiagonal
