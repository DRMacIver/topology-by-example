/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Count
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Tests
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Discrete families near a failure of countable tightness

Under countably many closed neighbourhood constraints at a missing closure point,
construct a discrete family of compact sets, each with countably many ambient open
tests. The tests come from the countable expansion argument related to Nyikos,
Shapirovskii, Szentmiklóssy and Veličković, *Complete normality and countable compactness*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.CompactHausdorff.Radiality

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    {A : Set X} {x : X}

private def hull (A : Set X) := {y | ∃ B ⊆ A, B.Countable ∧ y ∈ closure B}

omit [CompactSpace X] [T2Space X] in
private theorem hull_closed {D : Set X} (hd : D.Countable) (hs : D ⊆ hull A) :
    closure D ⊆ hull A := by
  have := hd.to_subtype
  choose B hb hc hm using fun y : D ↦ hs y.property
  intro y hy
  refine ⟨⋃ z, B z, iUnion_subset hb, countable_iUnion hc, ?_⟩
  exact closure_minimal (fun z hz ↦ closure_mono (subset_iUnion B ⟨z, hz⟩)
    (hm ⟨z, hz⟩)) isClosed_closure hy

private theorem hit (hx : x ∈ closure A) (hn : x ∉ hull A)
    {I : Type} [Countable I] (C : I → Set X) (hc : ∀ i, IsClosed (C i))
    (hm : ∀ i, C i ∈ 𝓝 x) : (hull A ∩ ⋂ i, C i).Infinite := by
  classical
  intro hf
  have h : (hull A ∩ ⋂ i, C i)ᶜ ∈ 𝓝 x :=
    hf.isClosed.isOpen_compl.mem_nhds (fun h ↦ hn h.1)
  obtain ⟨K, hk, hkc, hks⟩ := exists_mem_nhds_isClosed_subset h
  have step (t : Finset I) : ∃ a ∈ A, a ∈ K ∩ ⋂ i ∈ t, C i := by
    have ht : K ∩ ⋂ i ∈ t, C i ∈ 𝓝 x :=
      inter_mem hk ((biInter_finset_mem _).mpr fun i _ ↦ hm i)
    exact (mem_closure_iff_nhds.mp hx _ ht).imp fun _ h ↦ h.symm
  choose a ha ha' using step
  obtain ⟨y, ⟨hy, hyk⟩, hyc⟩ :=
    (isClosed_closure (s := range a) |>.inter hkc).isCompact.inter_iInter_nonempty C hc
      fun t ↦ ⟨a t, ⟨subset_closure (mem_range_self t), (ha' t).1⟩, (ha' t).2⟩
  exact hks hyk ⟨⟨range a, range_subset_iff.mpr ha, countable_range a, hy⟩, hyc⟩

private structure Block (A : Set X) (x : X) where
  D : Set X
  U : Set X
  V : ℕ → Set X
  small : D.Countable
  sub : D ⊆ hull A
  op : IsOpen U
  contains : closure D ⊆ U
  away : x ∉ closure U
  tests : ∀ n, IsOpen (V n) ∧ (V n ∩ D).Nonempty
  refine : ∀ O, IsOpen O → closure D ⊆ O → ∀ᶠ n in atTop, V n ⊆ O

variable [CompletelyNormalSpace X]

private theorem next_block (hx : x ∈ closure A) (hn : x ∉ hull A)
    {I : Type} [Countable I] (C : I → Set X) (hc : ∀ i, IsClosed (C i))
    (hm : ∀ i, C i ∈ 𝓝 x) (i : OmegaOne) (g : ∀ j, j < i → Block A x) :
    ∃ p : Block A x, p.D ⊆ ⋂ k, C k ∧ ∀ j (h : j < i),
      Disjoint p.U (closure (g j h).D) ∧ Disjoint (g j h).U (closure p.D) := by
  have := (OmegaOne.countable_Iio i).to_subtype
  let E := ⋃ j : Iio i, (g j j.property).D
  have he : x ∉ closure E := fun h ↦ hn (hull_closed
    (countable_iUnion fun j : Iio i ↦ (g j j.property).small)
    (iUnion_subset fun j : Iio i ↦ (g j j.property).sub) h)
  obtain ⟨T, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds he)
  choose W hw hwc hws using fun j : Iio i ↦ exists_mem_nhds_isClosed_subset
    (isClosed_closure.isOpen_compl.mem_nhds (g j j.property).away)
  let N : Option (I ⊕ Iio i) → Set X := fun j ↦ j.elim T (Sum.elim C W)
  have hnc : ∀ j, IsClosed (N j) := by
    rintro (_ | (k | j))
    · exact htc
    · exact hc k
    · exact hwc j
  have hnm : ∀ j, N j ∈ 𝓝 x := by
    rintro (_ | (k | j))
    · exact ht
    · exact hm k
    · exact hw j
  obtain ⟨D, hd, hdc, V, hv, hr⟩ := open_tests (hit hx hn N hnc hnm)
  have hs : D ⊆ hull A := hd.trans inter_subset_left
  have hd' (j) : closure D ⊆ N j := closure_minimal
    (fun _ h ↦ mem_iInter.mp (hd h).2 j) (hnc j)
  obtain ⟨U, hu, hdu, hus⟩ := normal_exists_closure_subset (isClosed_closure (s := D))
    ((isClosed_singleton (x := x)).union (isClosed_closure (s := E))).isOpen_compl
    (fun y hy ↦ not_or.mpr ⟨fun heq ↦ hn (heq ▸ hull_closed hdc hs hy), hts (hd' none hy)⟩)
  refine ⟨⟨D, U, V, hdc, hs, hu, hdu, fun h ↦ hus h (.inl rfl), hv, hr⟩,
    subset_iInter fun k ↦ subset_closure.trans (hd' (some (.inl k))), fun j h ↦ ?_⟩
  exact ⟨disjoint_left.mpr fun _ hy hz ↦ hus (subset_closure hy)
    (.inr (closure_mono (subset_iUnion (fun z : Iio i ↦ (g z z.property).D) ⟨j, h⟩) hz)),
    disjoint_left.mpr fun _ hy hz ↦ hws ⟨j, h⟩ (hd' (some (.inr ⟨j, h⟩)) hz)
      (subset_closure hy)⟩

/-- If countable samples fail, any countable intersection of closed neighbourhoods
contains a discrete family of compact targets with ambient open tests. -/
theorem family (hx : x ∈ closure A) (hn : ∀ B ⊆ A, B.Countable → x ∉ closure B)
    {I : Type} [Countable I] (C : I → Set X) (hc : ∀ i, IsClosed (C i))
    (hm : ∀ i, C i ∈ 𝓝 x) :
    ∃ (K : OmegaOne → Set X) (V : OmegaOne × ℕ → Set X),
      (∀ i, ∃ O : Set X, IsOpen O ∧ K i ⊆ O ∧ ∀ j, j ≠ i → Disjoint O (K j)) ∧
      (∀ p, IsOpen (V p) ∧ (V p ∩ ((⋂ k, C k) ∩ closure A)).Nonempty) ∧
      ∀ i U, IsOpen U → K i ⊆ U → ∀ᶠ n in atTop, V (i, n) ⊆ U := by
  have h : x ∉ hull A := by
    rintro ⟨B, hb, hc, hm⟩
    exact hn B hb hc hm
  choose step hstep using next_block hx h C hc hm
  let p := (wellFounded_lt (α := OmegaOne)).fix step
  have hp (i : OmegaOne) : (p i).D ⊆ ⋂ k, C k ∧ ∀ j, j < i →
      Disjoint (p i).U (closure (p j).D) ∧ Disjoint (p j).U (closure (p i).D) := by
    have hh := hstep i (fun j _ ↦ p j)
    rwa [show step i (fun j _ ↦ p j) = p i from (WellFounded.fix_eq _ _ _).symm] at hh
  refine ⟨fun i ↦ closure (p i).D, fun q ↦ (p q.1).V q.2, fun i ↦
    ⟨_, (p i).op, (p i).contains, fun j hj ↦ ?_⟩, ?_, fun i ↦ (p i).refine⟩
  · exact (lt_or_gt_of_ne hj).elim (fun h ↦ ((hp i).2 j h).1) (fun h ↦ ((hp j).2 i h).2)
  rintro ⟨i, n⟩
  obtain ⟨ho, y, hy, hd⟩ := (p i).tests n
  obtain ⟨B, hb, -, hy'⟩ := (p i).sub hd
  exact ⟨ho, y, hy, (hp i).1 hd, closure_mono hb hy'⟩

end TopologyByExample.CompactHausdorff.Radiality
