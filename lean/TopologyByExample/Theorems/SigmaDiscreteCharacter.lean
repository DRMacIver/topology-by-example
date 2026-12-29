/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactType
public import TopologyByExample.Theorems.DiscreteCovers

/-!
# Compact subsets of first countable σ-discrete spaces

Inside every compact set there is a countable subset whose open
neighbourhoods all contain the compact set. This gives the compact
set countable character, and in an R₀ space makes it countable.

In a compact space the proof removes the discrete layers one at a time.
A closed set that cannot be covered by the saturations of countably
many points remains so after a suitable open neighbourhood of a
discrete layer has been removed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaDiscreteSpace

variable {X : Type*} [TopologicalSpace X]

/-- Contained in the saturation of a countable subset of the ambient space. -/
private def Small (F : Set X) : Prop :=
  ∃ A : Set X, A.Countable ∧ ∀ U : Set X, IsOpen U → A ⊆ U → F ⊆ U

private theorem small_of_countable {F : Set X} (h : F.Countable) : Small F :=
  ⟨F, h, fun _ _ hs ↦ hs⟩

variable [FirstCountableTopology X]

/-- Removing a neighbourhood of a small compact set preserves non-smallness
for at least one choice of the neighbourhood. -/
private theorem remove_compact {F K : Set X} (hf : ¬ Small F)
    (hk : IsCompact K) (hs : Small K) :
    ∃ W : Set X, IsOpen W ∧ K ⊆ W ∧ ¬ Small (F \ W) := by
  classical
  obtain ⟨A, ha, hs⟩ := hs
  obtain ⟨B, hb, ho, hr⟩ := CountableTypeSpace.countable_open_refinements hk ha hs
  by_contra! he
  have hm (W : B) : Small (F \ W.val) :=
    he W.val (ho W W.property).1 (ho W W.property).2
  unfold Small at hm
  choose D hd hc using hm
  have : Countable B := hb.to_subtype
  apply hf
  refine ⟨A ∪ ⋃ W, D W, ha.union (countable_iUnion hd), ?_⟩
  intro U hu h
  obtain ⟨W, hw, hwU⟩ := hr U hu (subset_union_left.trans h)
  have hsub : F \ W ⊆ U :=
    hc ⟨W, hw⟩ U hu ((subset_iUnion D ⟨W, hw⟩).trans (subset_union_right.trans h))
  exact fun x hx ↦ by_cases (fun h ↦ hwU h) fun hn ↦ hsub ⟨hx, hn⟩

omit [FirstCountableTopology X] in
/-- In the open union of isolating neighbourhoods, every compact set
meets the discrete set in finitely many points. -/
private theorem open_around_discrete {D : Set X} (hd : IsDiscrete D) :
    ∃ U : Set X, IsOpen U ∧ D ⊆ U ∧
      ∀ K : Set X, IsCompact K → K ⊆ U → (K ∩ D).Finite := by
  choose V ho he using fun x : D ↦ isDiscrete_iff_forall_mem_exists_isOpen.mp hd x x.property
  refine ⟨⋃ x, V x, isOpen_iUnion ho, ?_, ?_⟩
  · intro x hx
    have h : x ∈ V ⟨x, hx⟩ ∩ D := by rw [he]; rfl
    exact mem_iUnion.mpr ⟨_, h.1⟩
  intro K hk hs
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover V ho hs
  refine (s.finite_toSet.image (Subtype.val : D → X)).subset ?_
  rintro x ⟨hx, hD⟩
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hs hx)
  have hxy : x ∈ V y ∩ D := ⟨hm, hD⟩
  rw [he] at hxy
  exact ⟨y, hy, (show x = y.val from hxy).symm⟩

private theorem avoid_discrete [CompactSpace X] {F D : Set X}
    (hc : IsClosed F) (hf : ¬ Small F) (hd : IsDiscrete D) :
    ∃ G : Set X, IsClosed G ∧ ¬ Small G ∧ G ⊆ F ∧ Disjoint G D := by
  obtain ⟨U, hu, hs, hfin⟩ := open_around_discrete hd
  have hcl : IsClosed (F \ U) := hc.sdiff hu
  by_cases h : Small (F \ U)
  · obtain ⟨W, hw, hsub, hg⟩ := remove_compact hf hcl.isCompact h
    have hclosed : IsClosed (F \ W) := hc.sdiff hw
    have hfu : F \ W ⊆ U := fun x hx ↦ by_contra fun hn ↦ hx.2 (hsub ⟨hx.1, hn⟩)
    have hset := hfin _ hclosed.isCompact hfu
    obtain ⟨V, hv, hv', hrem⟩ :=
      remove_compact hg hset.isCompact (small_of_countable hset.countable)
    exact ⟨_, hclosed.sdiff hv, hrem, sdiff_subset.trans sdiff_subset,
      disjoint_left.mpr fun _ hx hy ↦ hx.2 (hv' ⟨hx.1, hy⟩)⟩
  exact ⟨_, hcl, h, sdiff_subset, disjoint_left.mpr fun _ hx hy ↦ hx.2 (hs hy)⟩

private theorem small_univ [CompactSpace X] [SigmaDiscreteSpace X] : Small (univ : Set X) := by
  classical
  by_contra h
  obtain ⟨D, hD, hd⟩ := SigmaDiscreteSpace.out (X := X)
  let P := {F : Set X | IsClosed F ∧ ¬ Small F}
  have step (n : ℕ) (F : P) :
      ∃ G : P, G.val ⊆ F.val ∧ Disjoint G.val (D n) := by
    obtain ⟨G, hg, hn, hs, hdis⟩ := avoid_discrete F.property.1 F.property.2 (hd n)
    exact ⟨⟨G, hg, hn⟩, hs, hdis⟩
  choose next hn hd' using step
  let E : ℕ → P := Nat.rec ⟨univ, isClosed_univ, h⟩ next
  have hne (n : ℕ) : (E n).val.Nonempty := by
    by_contra h'
    exact (E n).property.2 (small_of_countable
      (by rw [not_nonempty_iff_eq_empty.mp h']; exact countable_empty))
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (E n).val) (fun n ↦ hn n (E n)) hne (E 0).property.1.isCompact
    (fun n ↦ (E n).property.1)
  obtain ⟨n, hxn⟩ := mem_iUnion.mp (show x ∈ ⋃ n, D n by rw [hD]; trivial)
  exact disjoint_left.mp (hd' n (E n)) (mem_iInter.mp hx (n + 1)) hxn

variable [SigmaDiscreteSpace X]

/-- Every open superset of a suitable countable subset already covers K. -/
public theorem countable_subset_of_compact {K : Set X} (hk : IsCompact K) :
    ∃ A ⊆ K, A.Countable ∧ ∀ U : Set X, IsOpen U → A ⊆ U → K ⊆ U := by
  have : SigmaDiscreteSpace K :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨A, ha, h⟩ := small_univ (X := K)
  refine ⟨Subtype.val '' A, image_subset_iff.mpr fun x _ ↦ x.property, ha.image _, ?_⟩
  intro U hu hs x hx
  exact h _ (hu.preimage continuous_subtypeVal) (image_subset_iff.mp hs)
    (mem_univ (⟨x, hx⟩ : K))

/-- Every compact subset has countable character, without a separation hypothesis. -/
public theorem countable_character {K : Set X} (hk : IsCompact K) :
    (𝓝ˢ K).IsCountablyGenerated := by
  obtain ⟨A, hs, ha, h⟩ := countable_subset_of_compact hk
  exact CountableTypeSpace.countable_character_of_cover hk ha hs h

/-- A first countable σ-discrete space is of countable type. -/
public theorem countableType : CountableTypeSpace X :=
  fun K hk ↦ ⟨K, Subset.rfl, hk, countable_character hk⟩

/-- In an R₀ space each discrete layer meets a singleton saturation at most once. -/
public theorem compactSetsCountable [R0Space X] : CompactSetsCountable X := by
  obtain ⟨D, hD, hd⟩ := SigmaDiscreteSpace.out (X := X)
  have hc (x : X) : {y : X | y ⤳ x}.Countable := by
    suffices h : (⋃ n, {y ∈ D n | y ⤳ x}).Countable by
      refine h.mono fun y hy ↦ ?_
      obtain ⟨n, hn⟩ := mem_iUnion.mp (show y ∈ ⋃ n, D n by rw [hD]; trivial)
      exact mem_iUnion.mpr ⟨n, hn, hy⟩
    apply countable_iUnion
    intro n
    apply Set.Subsingleton.countable
    rintro a ⟨ha, hax⟩ b ⟨hb, hbx⟩
    obtain ⟨U, hu, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd n) a ha
    have hm : a ∈ U ∩ D n := by rw [he]; rfl
    have hn : b ∈ U ∩ D n := ⟨(hbx.trans hax.symm).mem_open hu hm.1, hb⟩
    rw [he] at hn
    exact (show b = a from hn).symm
  intro K hk
  obtain ⟨A, -, ha, h⟩ := countable_subset_of_compact hk
  refine (ha.biUnion fun x _ ↦ hc x).mono ?_
  intro y hy
  by_contra hn
  have hs : A ⊆ (closure {y})ᶜ := fun x hx hxy ↦
    hn (mem_iUnion₂.mpr ⟨x, hx, specializes_iff_mem_closure.mpr hxy⟩)
  exact h _ isClosed_closure.isOpen_compl hs hy (subset_closure rfl)

end TopologyByExample.SigmaDiscreteSpace
