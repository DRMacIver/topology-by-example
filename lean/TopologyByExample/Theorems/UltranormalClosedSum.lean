/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import Mathlib.Topology.DiscreteSubset
import Mathlib.Tactic.TypeStar

/-!
# Closed sum theorem for ultranormality

In a normal space a clopen separation of a closed subspace can be
extended to open sets with disjoint closures. Apply this to countably many
closed subspaces successively, or once when the complement is discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltranormalSpace
variable {X : Type*} [TopologicalSpace X] [NormalSpace X]

/-- A clopen partition of a closed subspace can prescribe both open neighbourhoods. -/
theorem separate_cover {F A B : Set X} (hf : IsClosed F) (hu : UltranormalSpace F)
    (ha : IsClosed A) (hb : IsClosed B) (hd : Disjoint A B) :
    ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧
      Disjoint (closure U) (closure V) ∧ F ⊆ U ∪ V := by
  have hf' := hf.isClosedEmbedding_subtypeVal
  obtain ⟨W, hw, hl, hr⟩ := out (Subtype.val ⁻¹' A : Set F) (Subtype.val ⁻¹' B)
    (ha.preimage continuous_subtypeVal) (hb.preimage continuous_subtypeVal)
    (hd.preimage _)
  let C := A ∪ (Subtype.val '' W)
  let D := B ∪ (Subtype.val '' Wᶜ)
  have hc : IsClosed C := ha.union (hf'.isClosedMap _ hw.isClosed)
  have he : IsClosed D := hb.union (hf'.isClosedMap _ hw.compl.isClosed)
  have hcd : C ⊆ Dᶜ := by
    rintro x (hxa | ⟨y, hy, rfl⟩) (hxb | ⟨z, hz, heq⟩)
    · exact disjoint_left.mp hd hxa hxb
    · exact hz (hl (show (z : X) ∈ A from heq.symm ▸ hxa))
    · exact hr hxb hy
    · exact hz (hf'.injective heq ▸ hy)
  obtain ⟨U, ho, hcu, huid⟩ := normal_exists_closure_subset hc he.isOpen_compl hcd
  obtain ⟨V, hp, hdv, hviu⟩ := normal_exists_closure_subset he
    (isClosed_closure (s := U)).isOpen_compl (fun _ hx hy ↦ huid hy hx)
  refine ⟨U, V, ho, hp, subset_union_left.trans hcu, subset_union_left.trans hdv,
    disjoint_left.mpr fun _ hx hy ↦ hviu hy hx, ?_⟩
  intro x hx
  by_cases h : (⟨x, hx⟩ : F) ∈ W
  · exact Or.inl (hcu (Or.inr ⟨⟨x, hx⟩, h, rfl⟩))
  exact Or.inr (hdv (Or.inr ⟨⟨x, hx⟩, h, rfl⟩))

/-- A closed ultranormal subspace with discrete complement suffices. -/
theorem of_closed_discrete_compl {F : Set X} (hf : IsClosed F) (hu : UltranormalSpace F)
    (hc : IsDiscrete Fᶜ) : UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  obtain ⟨U, V, ho, hp, hA, hB, hs, ht⟩ := separate_cover hf hu ha hb hd
  have hUV : Disjoint U V := hs.mono subset_closure subset_closure
  refine ⟨U, ⟨isOpen_compl_iff.mp ?_, ho⟩, hA, fun _ hx hy ↦ disjoint_left.mp hUV hy (hB hx)⟩
  obtain ⟨W, hw, he⟩ := isDiscrete_iff_forall_subset_exists_isOpen.mp hc
    (Uᶜ ∩ Fᶜ) inter_subset_right
  have heq : Uᶜ = V ∪ (W ∩ Fᶜ) := by
    rw [he]
    exact Subset.antisymm
      (fun x hx ↦ or_iff_not_imp_left.mpr fun hv ↦ ⟨hx, fun hf ↦ hv ((ht hf).resolve_left hx)⟩)
      (union_subset (fun _ hv hu ↦ disjoint_left.mp hUV hu hv) inter_subset_left)
  rw [heq]
  exact hp.union (hw.inter hf.isOpen_compl)

/-- A normal space covered by countably many closed ultranormal subspaces
is ultranormal. -/
theorem of_closed_iUnion (F : ℕ → Set X) (hf : ∀ n, IsClosed (F n))
    (hu : ∀ n, UltranormalSpace (F n)) (hc : (⋃ n, F n) = univ) :
    UltranormalSpace X := by
  constructor
  intro A B ha hb hd
  let P := {p : Set X × Set X // IsOpen p.1 ∧ IsOpen p.2 ∧
    Disjoint (closure p.1) (closure p.2)}
  obtain ⟨U, V, ho, hp, hA, hB, hs, -⟩ := separate_cover (hf 0) (hu 0) ha hb hd
  let start : P := ⟨(U, V), ho, hp, hs⟩
  have step (n : ℕ) (p : P) :
      ∃ q : P, p.val.1 ⊆ q.val.1 ∧ p.val.2 ⊆ q.val.2 ∧ F n ⊆ q.val.1 ∪ q.val.2 := by
    obtain ⟨C, D, hl, hr, hC, hD, he, ht⟩ := separate_cover (hf n) (hu n)
      isClosed_closure isClosed_closure p.property.2.2
    exact ⟨⟨(C, D), hl, hr, he⟩, subset_closure.trans hC, subset_closure.trans hD, ht⟩
  let S : ℕ → P := Nat.rec start (fun n p ↦ (step n p).choose)
  let L (n : ℕ) := (S n).val.1
  let R (n : ℕ) := (S n).val.2
  have hs' (n : ℕ) : L n ⊆ L (n + 1) ∧ R n ⊆ R (n + 1) ∧
      F n ⊆ L (n + 1) ∪ R (n + 1) := (step n (S n)).choose_spec
  have hl : Monotone L := monotone_nat_of_le_succ fun n ↦ (hs' n).1
  have hr : Monotone R := monotone_nat_of_le_succ fun n ↦ (hs' n).2.1
  have hd' : Disjoint (⋃ n, L n) (⋃ n, R n) := by
    refine disjoint_iUnion_left.mpr fun n ↦ disjoint_iUnion_right.mpr fun m ↦ ?_
    exact (S (max n m)).property.2.2.mono ((hl (le_max_left n m)).trans subset_closure)
      ((hr (le_max_right n m)).trans subset_closure)
  have heq : (⋃ n, L n)ᶜ = ⋃ n, R n := by
    refine Subset.antisymm ?_ fun _ hx hy ↦ disjoint_left.mp hd' hy hx
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x : x ∈ ⋃ n, F n)
    exact mem_iUnion.mpr ⟨n + 1, ((hs' n).2.2 hn).resolve_left
      (fun hy ↦ hx (mem_iUnion.mpr ⟨n + 1, hy⟩))⟩
  refine ⟨_, ⟨isOpen_compl_iff.mp ?_, isOpen_iUnion fun n ↦ (S n).property.1⟩,
    hA.trans (subset_iUnion L 0), ?_⟩
  · rw [heq]
    exact isOpen_iUnion fun n ↦ (S n).property.2.1
  rw [heq]
  exact hB.trans (subset_iUnion R 0)

end TopologyByExample.UltranormalSpace
