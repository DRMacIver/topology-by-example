/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PSpaces

/-!
# `TopologyByExample.Theorems.SparseTwin054`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CoreCompactPSpaceLocallyConnected
section _Consolidated_001

/-!
# Core-compact P-spaces are locally connected

Fix an open set `U` and call `C ⊆ U` *relatively clopen* if `C` and `U \ C` are open. In a
P-space relatively clopen sets are closed under countable intersections. Two points of `U` are
equivalent if every relatively clopen set contains both or neither.

If `x ∈ W ≪ U`, only finitely many classes meet `W`: given points `y i ∈ W` in pairwise distinct
classes, countable intersections produce pairwise disjoint relatively clopen sets `E i ∋ y i`, and
the `E i` together with the open set `U \ ⋃ i, E i` cover `U` with no finite subfamily covering
`W`. Hence the class of `x` contains the open set cut out of `W` by finitely many relatively
clopen sets. So every class is open; each class is then relatively clopen and connected, and the
space is locally connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.CoreCompactPSpace

variable {X : Type*} [TopologicalSpace X]

/-- `C` is a relatively clopen subset of `U`. -/
def RelClopen (U C : Set X) : Prop := C ⊆ U ∧ IsOpen C ∧ IsOpen (U \ C)

/-- The class of `y` in `U`: points of `U` lying in the same relatively clopen sets as `y`. -/
def cls (U : Set X) (y : X) : Set X := {z | z ∈ U ∧ ∀ C, RelClopen U C → (y ∈ C ↔ z ∈ C)}

/-- `U` is relatively clopen in itself. -/
theorem relClopen_self {U : Set X} (hU : IsOpen U) : RelClopen U U :=
  ⟨subset_rfl, hU, by simp⟩

/-- The relative complement of a relatively clopen set is relatively clopen. -/
theorem RelClopen.diff {U C : Set X} (h : RelClopen U C) : RelClopen U (U \ C) :=
  ⟨sdiff_subset, h.2.2, by rw [sdiff_sdiff_cancel_left h.1]; exact h.2.1⟩

/-- In a P-space relatively clopen sets are closed under countable intersections. -/
theorem RelClopen.iInter [PSpace X] {U : Set X} {C : ℕ → Set X} (h : ∀ n, RelClopen U (C n)) :
    RelClopen U (⋂ n, C n) :=
  ⟨iInter_subset_of_subset 0 (h 0).1, PSpace.isOpen_iInter _ fun n ↦ (h n).2.1,
    by rw [sdiff_iInter]; exact isOpen_iUnion fun n ↦ (h n).2.2⟩

/-- A point of `U` lies in its own class. -/
theorem mem_cls_self {U : Set X} {y : X} (hy : y ∈ U) : y ∈ cls U y :=
  ⟨hy, fun _ _ ↦ Iff.rfl⟩

/-- Classes are subsets of `U`. -/
theorem cls_subset (U : Set X) (y : X) : cls U y ⊆ U := fun _ h ↦ h.1

/-- The class of a member of a class is that class. -/
theorem cls_eq_of_mem {U : Set X} {y z : X} (hz : z ∈ cls U y) : cls U z = cls U y := by
  ext w
  exact ⟨fun h ↦ ⟨h.1, fun C hC ↦ (hz.2 C hC).trans (h.2 C hC)⟩,
    fun h ↦ ⟨h.1, fun C hC ↦ (hz.2 C hC).symm.trans (h.2 C hC)⟩⟩

/-- Points in different classes are separated by a relatively clopen set. -/
theorem exists_sep {U : Set X} {y z : X} (hy : y ∈ U) (hz : z ∈ U) (h : cls U y ≠ cls U z) :
    ∃ C, RelClopen U C ∧ y ∈ C ∧ z ∉ C := by
  by_contra hne
  push Not at hne
  refine h (cls_eq_of_mem (U := U) (y := y) (z := z) ⟨hz, fun C hC ↦ ⟨hne C hC, fun hzC ↦ ?_⟩⟩).symm
  by_contra hyC
  exact (hne _ hC.diff ⟨hy, hyC⟩).2 hzC

/-- No sequence in a set way below `U` meets infinitely many pairwise distinct classes. -/
theorem not_pairwise_sep [PSpace X] {U W : Set X} (hU : IsOpen U) (hW : WayBelowOpen W U)
    (y : ℕ → X) (hyW : ∀ n, y n ∈ W)
    (hsep : ∀ i j, i ≠ j → ∃ C, RelClopen U C ∧ y i ∈ C ∧ y j ∉ C) : False := by
  have hyU : ∀ n, y n ∈ U := fun n ↦ hW.1 (hyW n)
  have hC : ∀ i j, ∃ C, RelClopen U C ∧ y i ∈ C ∧ (i ≠ j → y j ∉ C) := by
    intro i j
    by_cases hij : i = j
    · exact ⟨U, relClopen_self hU, hyU i, fun h ↦ (h hij).elim⟩
    · obtain ⟨C, h1, h2, h3⟩ := hsep i j hij
      exact ⟨C, h1, h2, fun _ ↦ h3⟩
  choose C hCr hCi hCj using hC
  let D : ℕ → Set X := fun i ↦ ⋂ j, C i j
  have hD : ∀ i, RelClopen U (D i) := fun i ↦ RelClopen.iInter (hCr i)
  have hDi : ∀ i, y i ∈ D i := fun i ↦ mem_iInter.2 (hCi i)
  have hDj : ∀ i j, i ≠ j → y j ∉ D i := fun i j h hm ↦ hCj i j h (mem_iInter.1 hm j)
  let G : ℕ → ℕ → Set X := fun i k ↦ if k < i then U \ D k else D i
  let E : ℕ → Set X := fun i ↦ ⋂ k, G i k
  have hG : ∀ i k, RelClopen U (G i k) := by
    intro i k
    by_cases h : k < i
    · simpa [G, h] using (hD k).diff
    · simpa [G, h] using hD i
  have hE : ∀ i, RelClopen U (E i) := fun i ↦ RelClopen.iInter (hG i)
  have hyE : ∀ i, y i ∈ E i := by
    intro i
    refine mem_iInter.2 fun k ↦ ?_
    by_cases h : k < i
    · simpa [G, h] using ⟨hyU i, hDj k i (Nat.ne_of_lt h)⟩
    · simpa [G, h] using hDi i
  have hEsub : ∀ i k, E i ⊆ G i k := fun i k ↦ iInter_subset _ k
  have hdisj : ∀ i j, i < j → Disjoint (E i) (E j) := by
    intro i j hij
    refine Set.disjoint_left.2 fun z hzi hzj ↦ ?_
    have h1 : z ∈ D i := by simpa [G] using hEsub i i hzi
    have h2 : z ∈ U \ D i := by simpa [G, hij] using hEsub j i hzj
    exact h2.2 h1
  have hEinj : ∀ i j, E i = E j → i = j := by
    intro i j h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · exact Set.disjoint_left.1 (hdisj i j hlt) (hyE i) (h ▸ hyE i)
    · exact Set.disjoint_left.1 (hdisj j i hlt) (h ▸ hyE i) (hyE i)
  let R : Set X := U \ ⋃ i, E i
  have hR : IsOpen R := by
    have : R = ⋂ i, U \ E i := sdiff_iUnion _ _
    rw [this]
    exact PSpace.isOpen_iInter _ fun i ↦ (hE i).2.2
  obtain ⟨ℱ, hℱ, hfin, hcov⟩ := hW.2 (insert R (range E))
    (by
      rintro V (rfl | ⟨i, rfl⟩)
      · exact hR
      · exact (hE i).2.1)
    (by
      intro z hz
      by_cases h : z ∈ ⋃ i, E i
      · obtain ⟨i, hi⟩ := mem_iUnion.1 h
        exact mem_sUnion.2 ⟨E i, mem_insert_of_mem _ ⟨i, rfl⟩, hi⟩
      · exact mem_sUnion.2 ⟨R, mem_insert _ _, hz, h⟩)
  have hpre : (E ⁻¹' ℱ).Finite := hfin.preimage fun i _ j _ h ↦ hEinj i j h
  obtain ⟨i, hi⟩ := hpre.infinite_compl.nonempty
  obtain ⟨V, hVℱ, hV⟩ := mem_sUnion.1 (hcov (hyW i))
  rcases hℱ hVℱ with rfl | ⟨j, rfl⟩
  · exact hV.2 (mem_iUnion.2 ⟨i, hyE i⟩)
  · have hij : i ≠ j := fun h ↦ hi (h ▸ hVℱ)
    rcases lt_or_gt_of_ne hij with hlt | hlt
    · exact Set.disjoint_left.1 (hdisj i j hlt) (hyE i) hV
    · exact Set.disjoint_left.1 (hdisj j i hlt) hV (hyE i)

/-- Every class contains an open neighbourhood of each of its points. -/
theorem exists_open_subset_cls [PSpace X] [CoreCompactSpace X] {U : Set X} (hU : IsOpen U)
    {x : X} (hx : x ∈ U) : ∃ N, IsOpen N ∧ x ∈ N ∧ N ⊆ cls U x := by
  obtain ⟨W, hWo, hxW, hW⟩ := CoreCompactSpace.exists_wayBelowOpen U hU x hx
  let T : Set (Set X) := cls U '' W
  have hT : T.Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding T hinf
    have hrep : ∀ n, ∃ y ∈ W, cls U y = (e n : Set X) := fun n ↦ (e n).property
    choose y hyW hyc using hrep
    refine not_pairwise_sep hU hW y hyW fun i j hij ↦ exists_sep (hW.1 (hyW i)) (hW.1 (hyW j)) ?_
    rw [hyc, hyc]
    exact fun h ↦ hij (e.injective (Subtype.ext h))
  have hsepT : ∀ t : Set X, ∃ C, t ∈ T → t ≠ cls U x →
      RelClopen U C ∧ x ∈ C ∧ ∀ z ∈ t, z ∉ C := by
    intro t
    by_cases ht : t ∈ T ∧ t ≠ cls U x
    · obtain ⟨⟨y, hyW, rfl⟩, hne⟩ := ht
      obtain ⟨C, hC, hxC, hyC⟩ := exists_sep hx (hW.1 (hyW)) (Ne.symm hne)
      exact ⟨C, fun _ _ ↦ ⟨hC, hxC, fun z hz hzC ↦ hyC ((hz.2 C hC).2 hzC)⟩⟩
    · exact ⟨univ, fun h1 h2 ↦ (ht ⟨h1, h2⟩).elim⟩
  choose C hC using hsepT
  have hT' : {t ∈ T | t ≠ cls U x}.Finite := hT.subset fun _ h ↦ h.1
  refine ⟨W ∩ ⋂ t ∈ {t ∈ T | t ≠ cls U x}, C t,
    hWo.inter (hT'.isOpen_biInter fun t ht ↦ (hC t ht.1 ht.2).1.2.1),
    ⟨hxW, mem_iInter₂.2 fun t ht ↦ (hC t ht.1 ht.2).2.1⟩, ?_⟩
  rintro z ⟨hzW, hzC⟩
  by_contra hz
  have hne : cls U z ≠ cls U x := fun h ↦ hz (h ▸ mem_cls_self (hW.1 hzW))
  have hmem : cls U z ∈ {t ∈ T | t ≠ cls U x} := ⟨⟨z, hzW, rfl⟩, hne⟩
  exact (hC _ hmem.1 hmem.2).2.2 z (mem_cls_self (hW.1 hzW)) (mem_iInter₂.1 hzC _ hmem)

/-- Classes are open. -/
theorem isOpen_cls [PSpace X] [CoreCompactSpace X] {U : Set X} (hU : IsOpen U) (x : X) :
    IsOpen (cls U x) := by
  refine isOpen_iff_forall_mem_open.2 fun z hz ↦ ?_
  obtain ⟨N, hN, hzN, hNz⟩ := exists_open_subset_cls hU hz.1
  exact ⟨N, hNz.trans (cls_eq_of_mem hz).subset, hN, hzN⟩

/-- Classes are connected. -/
theorem isPreconnected_cls [PSpace X] [CoreCompactSpace X] {U : Set X} (hU : IsOpen U) (x : X) :
    IsPreconnected (cls U x) := by
  intro u v hu hv hsub ⟨a, hau⟩ ⟨b, hbv⟩
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  have hcompl : IsOpen (U \ cls U x) := by
    refine isOpen_iff_forall_mem_open.2 fun z hz ↦ ?_
    refine ⟨cls U z, fun w hw ↦ ⟨cls_subset U z hw, fun hwx ↦ hz.2 ?_⟩, isOpen_cls hU z,
      mem_cls_self hz.1⟩
    have h1 := cls_eq_of_mem hw
    have h2 := cls_eq_of_mem hwx
    exact h2 ▸ h1 ▸ mem_cls_self hz.1
  have hrc : RelClopen U (cls U x ∩ u) := by
    refine ⟨inter_subset_left.trans (cls_subset U x), (isOpen_cls hU x).inter hu, ?_⟩
    have : U \ (cls U x ∩ u) = (U \ cls U x) ∪ (cls U x ∩ v) := by
      ext w
      constructor
      · rintro ⟨hwU, hw⟩
        by_cases hwx : w ∈ cls U x
        · exact Or.inr ⟨hwx, ((hsub hwx).resolve_left fun hwu ↦ hw ⟨hwx, hwu⟩)⟩
        · exact Or.inl ⟨hwU, hwx⟩
      · rintro (⟨hwU, hwx⟩ | ⟨hwx, hwv⟩)
        · exact ⟨hwU, fun h ↦ hwx (mem_of_mem_inter_left h)⟩
        · refine ⟨cls_subset U x hwx, fun h ↦ ?_⟩
          have : w ∈ cls U x ∩ (u ∩ v) := ⟨hwx, h.2, hwv⟩
          rw [hempty] at this
          exact this
    rw [this]
    exact hcompl.union ((isOpen_cls hU x).inter hv)
  by_cases hxu : x ∈ cls U x ∩ u
  · have : b ∈ cls U x ∩ u := (hbv.1.2 _ hrc).1 hxu
    have hb : b ∈ cls U x ∩ (u ∩ v) := ⟨hbv.1, this.2, hbv.2⟩
    rw [hempty] at hb
    exact hb
  · exact hxu ((hau.1.2 _ hrc).2 hau)

/-- Core-compact P-spaces are locally connected. -/
theorem locallyConnectedSpace [PSpace X] [CoreCompactSpace X] : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x U hU ↦ ?_
  have hx : x ∈ interior U := mem_interior_iff_mem_nhds.2 hU
  exact ⟨cls (interior U) x, (cls_subset _ x).trans interior_subset,
    isOpen_cls isOpen_interior x, mem_cls_self hx,
    ⟨⟨x, mem_cls_self hx⟩, isPreconnected_cls isOpen_interior x⟩⟩

end TopologyByExample.CoreCompactPSpace

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PSpacesCompactness
section _Consolidated_002

/-!
# Countable P-spaces and core-compact T₁ P-spaces

A countable P-space is Alexandrov-discrete: an intersection of open sets is the intersection of
countably many of them, one for each point left out. Consequently it is first and second
countable, locally compact and locally path connected.

In the other direction, a core-compact T₁ P-space is discrete. (Every compact subset of a T₁
P-space is finite, by `TopologyByExample.anticompactSpace_of_pSpace_of_t1Space`.)

These are standard facts.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### Countable P-spaces -/

/-- A countable P-space is Alexandrov-discrete. -/
theorem PSpace.alexandrovDiscrete_of_countable [PSpace X] [Countable X] :
    AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    have h : ∀ y : X, ∃ t : Set X, IsOpen t ∧ ⋂₀ S ⊆ t ∧ (y ∉ ⋂₀ S → y ∉ t) := by
      intro y
      by_cases hy : y ∈ ⋂₀ S
      · exact ⟨univ, isOpen_univ, subset_univ _, fun h ↦ absurd hy h⟩
      · obtain ⟨s, hs, hys⟩ : ∃ s ∈ S, y ∉ s := by simpa using hy
        exact ⟨s, hS s hs, sInter_subset_of_mem hs, fun _ ↦ hys⟩
    choose t hto hSt hty using h
    have heq : ⋂₀ S = ⋂ y, t y := by
      refine Subset.antisymm (subset_iInter hSt) fun x hx ↦ ?_
      by_contra hxS
      exact hty x hxS (mem_iInter.1 hx x)
    rw [heq]
    exact PSpace.isOpen_iInter t hto

/-! ### Core-compact T₁ P-spaces -/

/-- A core-compact T₁ P-space is discrete. -/
theorem PSpace.discreteTopology_of_coreCompactSpace [PSpace X] [T1Space X] [CoreCompactSpace X] :
    DiscreteTopology X :=
  discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
    obtain ⟨V, hVo, hxV, -, hV⟩ :=
      CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ x)
    have hfin : V.Finite := by
      by_contra hinf
      obtain ⟨D, hDV, hDc, hDi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
      obtain ⟨ℱ, hℱ, hℱfin, hcov⟩ := hV (range fun d : X ↦ (D \ {d})ᶜ)
        (by
          rintro _ ⟨d, rfl⟩
          exact (PSpace.isClosed_of_countable (hDc.mono sdiff_subset)).isOpen_compl)
        (fun z _ ↦ ⟨_, ⟨z, rfl⟩, fun h ↦ h.2 rfl⟩)
      have : Nonempty X := ⟨x⟩
      choose! g hg using fun W (hW : W ∈ ℱ) ↦ hℱ hW
      have hsub : D ⊆ g '' ℱ := by
        intro d hd
        obtain ⟨W, hW, hdW⟩ := hcov (hDV hd)
        refine ⟨W, hW, ?_⟩
        by_contra hne
        rw [← hg W hW] at hdW
        exact hdW ⟨hd, fun h ↦ hne h.symm⟩
      exact hDi ((hℱfin.image g).subset hsub)
    exact isOpen_singleton_of_finite_mem_nhds x (hVo.mem_nhds hxV) hfin

end TopologyByExample

end
end _Consolidated_002
