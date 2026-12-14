/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Separation.GDelta

/-!
# Countably compact spaces whose closed sets are Gδ

In a countably compact space in which every closed set is a Gδ, a family of open sets
with a system of distinguished points, each lying in exactly one member, is countable.
Hence every family of pairwise disjoint nonempty open sets is countable, and so is every
discrete subspace. Neither normality nor any separation axiom is used.

The proof writes the union of the family as a countable union of closed sets. A closed
set is countably compact, and a countable open cover built from countably many members
together with the union of all the others has a finite subcover, so the closed set
contains only finitely many distinguished points.

The same argument works relative to a countably compact subset of a space whose closed
sets are Gδ: the subset meets only countably many members of a pairwise disjoint open
family. In particular an open set with countably compact closure has the countable chain
condition as a subspace.

## Main statements

* `IsCountablyCompact.finite_setOf_mem_of_isOpen`: a countably compact set covered by an
  open family contains the distinguished points of only finitely many members.
* `IsCountablyCompact.countable_of_isOpen_of_isClosed_isGδ`: the indexed form of the
  countability statement, relative to a countably compact set.
* `IsCountablyCompact.countable_of_pairwiseDisjoint_isOpen`: a countably compact set meets
  only countably many members of a pairwise disjoint open family.
* `countable_of_pairwiseDisjoint_isOpen`: a countably compact space with closed Gδ sets
  has the countable chain condition.
* `countable_of_pairwiseDisjoint_isOpen_subtype`: the countable chain condition for an open
  subspace with countably compact closure.
* `countable_of_discreteTopology`: every discrete subspace of such a space is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Let an open family cover a countably compact set, and let each index have a point
lying in no other member. Then only finitely many of these points lie in the set. -/
theorem _root_.IsCountablyCompact.finite_setOf_mem_of_isOpen {F : Set X}
    (hF : IsCountablyCompact F) {U : ι → Set X} (hU : ∀ i, IsOpen (U i)) (hFU : F ⊆ ⋃ i, U i)
    {x : ι → X} (hx : ∀ i j, x i ∈ U j → i = j) : {i | x i ∈ F}.Finite := by
  by_contra hinf
  let f : ℕ ↪ {i | x i ∈ F} := Set.Infinite.natEmbedding _ hinf
  let g : ℕ → ι := fun k ↦ (f k : ι)
  have hg : Function.Injective g := Subtype.val_injective.comp f.injective
  let V : ℕ → Set X := fun m ↦ (⋃ i ∈ (range g)ᶜ, U i) ∪ ⋃ k ∈ Iic m, U (g k)
  have hVo (m : ℕ) : IsOpen (V m) :=
    (isOpen_biUnion fun i _ ↦ hU i).union (isOpen_biUnion fun k _ ↦ hU (g k))
  have hVm : Monotone V := fun a b hab ↦
    union_subset_union_right _ (biUnion_subset_biUnion_left (Iic_subset_Iic.mpr hab))
  have hFV : F ⊆ ⋃ m, V m := fun y hy ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hFU hy)
    by_cases hr : i ∈ range g
    · obtain ⟨k, rfl⟩ := hr
      exact mem_iUnion.mpr ⟨k, Or.inr (mem_biUnion (mem_Iic.mpr le_rfl) hi)⟩
    · exact mem_iUnion.mpr ⟨0, Or.inl (mem_biUnion hr hi)⟩
  obtain ⟨m, hm⟩ := hF.elim_directed_cover V hVo hFV hVm.directed_le
  rcases hm (f (m + 1)).property with h | h
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact hi ⟨m + 1, hx _ _ hxi⟩
  · obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp h
    have := hg (hx _ _ hxk)
    have hk' : k ≤ m := hk
    omega

/-- The intersection of a countably compact set with a closed set is countably compact. -/
theorem _root_.IsCountablyCompact.inter_right {K C : Set X} (hK : IsCountablyCompact K)
    (hC : IsClosed C) : IsCountablyCompact (K ∩ C) := fun _ _ _ hle ↦
  let ⟨a, haK, hac⟩ := hK (hle.trans (principal_mono.mpr inter_subset_left))
  ⟨a, ⟨haK, isClosed_iff_clusterPt.mp hC a
    (hac.mono (hle.trans (principal_mono.mpr inter_subset_right)))⟩, hac⟩

/-- In a space whose closed sets are Gδ, let an open family have a system of points, each
lying in its own member and in no other, and all lying in one countably compact set. Then
the family is countable. -/
theorem _root_.IsCountablyCompact.countable_of_isOpen_of_isClosed_isGδ {K : Set X}
    (hK : IsCountablyCompact K) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {U : ι → Set X}
    (hU : ∀ i, IsOpen (U i)) {x : ι → X} (hxK : ∀ i, x i ∈ K) (hxU : ∀ i, x i ∈ U i)
    (hx : ∀ i j, x i ∈ U j → i = j) : Countable ι := by
  obtain ⟨G, hGo, hGe⟩ := isGδ_iff_eq_iInter_nat.mp (hG (isOpen_iUnion hU).isClosed_compl)
  have hsub (n : ℕ) : K ∩ (G n)ᶜ ⊆ ⋃ i, U i := by
    refine inter_subset_right.trans ?_
    rw [compl_subset_comm, hGe]
    exact iInter_subset _ n
  have hfin (n : ℕ) : {i | x i ∈ K ∩ (G n)ᶜ}.Finite :=
    (hK.inter_right (hGo n).isClosed_compl).finite_setOf_mem_of_isOpen hU (hsub n) hx
  have hcov : (univ : Set ι) ⊆ ⋃ n, {i | x i ∈ K ∩ (G n)ᶜ} := fun i _ ↦ by
    have hi : x i ∉ ⋂ n, G n := by
      rw [← hGe]
      exact fun h ↦ h (mem_iUnion.mpr ⟨i, hxU i⟩)
    obtain ⟨n, hn⟩ := not_forall.mp (fun h ↦ hi (mem_iInter.mpr h))
    exact mem_iUnion.mpr ⟨n, hxK i, hn⟩
  exact countable_univ_iff.mp ((countable_iUnion fun n ↦ (hfin n).countable).mono hcov)

/-- In a space whose closed sets are Gδ, a countably compact set meets only countably many
members of a family of pairwise disjoint open sets. -/
theorem _root_.IsCountablyCompact.countable_of_pairwiseDisjoint_isOpen {K : Set X}
    (hK : IsCountablyCompact K) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {S : Set (Set X)}
    (hS : ∀ s ∈ S, IsOpen s ∧ (s ∩ K).Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  choose x hx using fun s : S ↦ (hS s s.property).2
  refine countable_coe_iff.mp (hK.countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun s : S ↦ (s : Set X)) (fun s ↦ (hS s s.property).1) (fun s ↦ (hx s).2)
    (fun s ↦ (hx s).1) fun s t hst ↦ ?_)
  by_contra hne
  exact disjoint_left.mp (hd s.property t.property fun h ↦ hne (Subtype.ext h)) (hx s).1 hst

/-- In a space whose closed sets are Gδ, an open set with countably compact closure has the
countable chain condition as a subspace. -/
theorem countable_of_pairwiseDisjoint_isOpen_subtype {V : Set X} (hV : IsOpen V)
    (hK : IsCountablyCompact (closure V)) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h)
    {S : Set (Set V)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  have hinj : Function.Injective (image Subtype.val : Set V → Set X) :=
    image_injective.mpr Subtype.val_injective
  refine countable_of_injective_of_countable_image hinj.injOn
    (hK.countable_of_pairwiseDisjoint_isOpen hG ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨y, hy⟩ := (hS s hs).2
    exact ⟨hV.isOpenMap_subtypeVal s (hS s hs).1,
      y, mem_image_of_mem _ hy, subset_closure y.property⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    exact (disjoint_image_iff Subtype.val_injective).mpr
      (hd hs ht fun h ↦ hne (congrArg _ h))

/-- In a countably compact space whose closed sets are Gδ, an open family with a system of
points, each lying in its own member and in no other, is countable. -/
theorem countable_of_isOpen_of_isClosed_isGδ [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {U : ι → Set X} (hU : ∀ i, IsOpen (U i))
    {x : ι → X} (hxU : ∀ i, x i ∈ U i) (hx : ∀ i j, x i ∈ U j → i = j) : Countable ι :=
  CountablyCompactSpace.isCountablyCompact_univ.countable_of_isOpen_of_isClosed_isGδ hG hU
    (fun _ ↦ mem_univ _) hxU hx

/-- A countably compact space whose closed sets are Gδ has the countable chain condition:
every family of pairwise disjoint nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint_isOpen [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {S : Set (Set X)}
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  choose x hx using fun s : S ↦ (hS s s.property).2
  refine countable_coe_iff.mp (countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun s : S ↦ (s : Set X)) (fun s ↦ (hS s s.property).1) hx fun s t hst ↦ ?_)
  by_contra hne
  exact disjoint_left.mp (hd s.property t.property fun h ↦ hne (Subtype.ext h)) (hx s) hst

/-- A countably compact perfectly normal space has the countable chain condition. -/
theorem countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace [CountablyCompactSpace X]
    [PerfectlyNormalSpace X] {S : Set (Set X)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable :=
  countable_of_pairwiseDisjoint_isOpen (fun _ h ↦ h.isGδ) hS hd

/-- Every discrete subspace of a countably compact space whose closed sets are Gδ is
countable. -/
theorem countable_of_discreteTopology [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {D : Set X} [DiscreteTopology D] :
    D.Countable := by
  choose U hUo hUD using discreteTopology_subtype_iff'.mp ‹DiscreteTopology D›
  refine countable_coe_iff.mp (countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun d : D ↦ U d d.property) (x := fun d : D ↦ (d : X)) (fun d ↦ hUo d d.property)
    (fun d ↦ ?_) fun d e hde ↦ ?_)
  · have : (d : X) ∈ U d d.property ∩ D := by
      rw [hUD d d.property]
      rfl
    exact this.1
  · have : (d : X) ∈ U e e.property ∩ D := ⟨hde, d.property⟩
    rw [hUD e e.property] at this
    exact Subtype.ext this

end TopologyByExample
