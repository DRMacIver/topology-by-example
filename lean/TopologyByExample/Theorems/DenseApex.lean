/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.SparseTwin013
public import TopologyByExample.Spaces.SparseTwin015
public import TopologyByExample.Theorems.CountableClosed

/-!
# Open copies of the labelled tree

A closed discrete subset of a space without isolated points has empty
interior. Thus if the extension keeps closed nowhere dense sets closed,
an uncountable closed discrete subspace still obstructs Lindelöfness.

For the tree, the sets of points of depth at least n are open and dense
with empty intersection. Their images retain these properties when the
tree is a dense open subspace. The subtrees of the children of the root
are pairwise disjoint, giving a lower bound on the size of any basis.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Apex

variable {Y : Type} [TopologicalSpace Y]

section Core

variable {X : Type} [TopologicalSpace X] (f : X → Y) (hf : Function.Injective f)
  (hd : ∀ x : X, ¬IsOpen ({x} : Set X))
  (hi : ∀ A : Set X, IsClosed A → interior A = ∅ → IsClosed (f '' A))
  (hs : ∃ D : Set X, IsClosed D ∧ DiscreteTopology D ∧ Uncountable D)

include hf hd hi hs

/-- The closed discrete subspace remains closed and discrete in the extension. -/
theorem notLindelof : ¬LindelofSpace Y := by
  obtain ⟨D, hc, hD, hu⟩ := hs
  have he : interior D = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ hd x ?_
    obtain ⟨U, ho, he⟩ := discreteTopology_subtype_iff'.mp hD x (interior_subset hx)
    have hxU : x ∈ U := (show x ∈ U ∩ D by rw [he]; exact rfl).1
    have he' : U ∩ interior D = {x} :=
      Subset.antisymm ((inter_subset_inter_right _ interior_subset).trans he.subset)
        (singleton_subset_iff.mpr ⟨hxU, hx⟩)
    exact he' ▸ ho.inter isOpen_interior
  have : DiscreteTopology (f '' D) := by
    rw [discreteTopology_subtype_iff']
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨U, ho, heq⟩ := discreteTopology_subtype_iff'.mp hD x hx
    have hU : x ∈ U := (show x ∈ U ∩ D by rw [heq]; exact rfl).1
    have hclosed := hi (D ∩ Uᶜ) (hc.inter ho.isClosed_compl)
      (subset_empty_iff.mp ((interior_mono inter_subset_left).trans he.subset))
    refine ⟨_, hclosed.isOpen_compl, Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨hn, y, hy, rfl⟩
      have hyU : y ∈ U := by_contra fun h ↦ hn ⟨y, ⟨hy, h⟩, rfl⟩
      exact congrArg f (show y = x from heq.subset ⟨hyU, hy⟩)
    · refine singleton_subset_iff.mpr ⟨?_, x, hx, rfl⟩
      rintro ⟨y, ⟨_, hn⟩, hy⟩
      exact hn (hf hy ▸ hU)
  have : Uncountable (f '' D) := by
    rw [← aleph0_lt_mk_iff, mk_image_eq hf]
    exact aleph0_lt_mk_iff.mpr hu
  exact CountableClosed.notLindelof _ (hi D hc he)

/-- In particular the extension is not hereditarily Lindelöf. -/
theorem notHereditarilyLindelof : ¬HereditarilyLindelofSpace Y :=
  fun _ ↦ notLindelof f hf hd hi hs inferInstance

end Core

section Tree

open Spaces.Branch Spaces.BranchCard

local instance : Fact (∀ x, ℵ₀ < k x) := ⟨large⟩

variable (f : X k → Y) (hf : IsOpenEmbedding f)
include hf

/-- The images of the sets of vertices of depth at least n are open and dense,
but no point belongs to every image. -/
theorem meagre (hr : DenseRange f) : IsMeagre (Set.univ : Set Y) := by
  let U := fun n : ℕ ↦ {x : X k | n ≤ (val k x).length}
  have ho (n : ℕ) : IsOpen (U n) := by
    intro x hx
    exact ⟨∅, empty_lt k x, fun _ hy ↦ le_trans hx (basic_suffix k hy).length_le⟩
  have hd (n : ℕ) : Dense (U n) := by
    induction n with
    | zero => exact fun x ↦ subset_closure (Nat.zero_le _)
    | succ n ih =>
      rw [dense_iff_inter_open]
      intro V hv hn
      obtain ⟨x, hx, hxu⟩ := ih.inter_open_nonempty V hv hn
      obtain ⟨S, hs, hsub⟩ := hv x hx
      have hs' : S ≠ Set.univ := by
        rintro rfl
        rw [mk_univ] at hs
        exact hs.not_ge (Spaces.BranchCard.bound _)
      obtain ⟨i, hi⟩ := nonempty_compl.mpr hs'
      exact ⟨pt k (i :: val k x), hsub (Or.inr ⟨i, hi, List.suffix_refl _⟩),
        Nat.succ_le_succ hxu⟩
  have hres : (⋂ n, f '' U n) ∈ residual Y :=
    countable_iInter_mem.mpr fun n ↦
      residual_of_dense_open (hf.isOpenMap _ (ho n)) (hr.dense_image hf.continuous (hd n))
  refine Filter.mem_of_superset hres fun y hy ↦ ?_
  obtain ⟨x, _, rfl⟩ := mem_iInter.mp hy 0
  obtain ⟨z, hz, he⟩ := mem_iInter.mp hy ((val k x).length + 1)
  have hzx := hf.injective he
  subst z
  exact (Nat.not_succ_le_self _ hz).elim

/-- A Baire space cannot contain a nonempty open copy of the meagre tree. -/
theorem notBaire : ¬BaireSpace Y := by
  intro h
  have : BaireSpace (X k) := hf.baireSpace
  exact not_isMeagre_of_isOpen isOpen_univ ⟨pt k [], trivial⟩
    (meagre id IsOpenEmbedding.id denseRange_id)

private theorem subtrees :
    ∃ U : I → Set Y, (∀ i, IsOpen (U i) ∧ (U i).Nonempty) ∧
      ∀ i j, (U i ∩ U j).Nonempty → i = j := by
  refine ⟨fun i ↦ f '' basic k (pt k [i]) ∅, fun i ↦ ?_, ?_⟩
  · exact ⟨hf.isOpenMap _ (basic_open k _ _ (empty_lt k _)),
      ⟨_, _, mem_basic k _ _, rfl⟩⟩
  rintro i j ⟨_, ⟨x, hx, rfl⟩, y, hy, he⟩
  have hxy := hf.injective he
  subst y
  have h := List.suffix_of_suffix_length_le (basic_suffix k hx) (basic_suffix k hy) le_rfl
  exact (List.cons.inj (h.eq_of_length rfl)).1

/-- The subtrees rooted at the children of the root violate the countable chain condition. -/
theorem notCCC :
    ¬(∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  intro hc
  obtain ⟨U, hu, hd⟩ := subtrees f hf
  have hi : Function.Injective U := by
    intro i j he
    apply hd i j
    rw [he, inter_self]
    exact (hu j).2
  have hs : (range U).Countable := by
    apply hc
    · rintro _ ⟨i, rfl⟩
      exact hu i
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    exact disjoint_left.mpr fun x hx hy ↦ h (congrArg U (hd i j ⟨x, hx, hy⟩))
  have hle := mk_le_aleph0_iff.mpr hs.to_subtype
  rw [mk_range_eq U hi] at hle
  exact (large []).not_ge ((Spaces.BranchCard.bound []).trans hle)

/-- A basis must provide a distinct member inside each subtree. -/
theorem notWeight (habove : 𝔠 < #I) : ¬WeightAtMostContinuum Y := by
  rintro ⟨B, hb, hB⟩
  obtain ⟨U, hu, hd⟩ := subtrees f hf
  choose x hx using fun i ↦ (hu i).2
  choose V hv hxv hs using fun i ↦ hb.exists_subset_of_mem_open (hx i) (hu i).1
  refine habove.not_ge ((mk_le_of_injective (f := fun i ↦ (⟨V i, hv i⟩ : B)) ?_).trans hB)
  intro i j he
  have he' : V i = V j := congrArg Subtype.val he
  exact hd i j ⟨x i, hx i, hs j (he' ▸ hxv i)⟩

end Tree

end TopologyByExample.Apex
