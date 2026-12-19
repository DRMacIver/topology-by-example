/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

/-!
# Interior points in open homeomorphism orbits

Each orbit meets every dense set. In a Baire space this transports compact neighbourhoods
from interiors of members of a countable closed cover, and local bases from points off
the boundaries of network closures.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrbitInteriors

variable {X : Type*} [TopologicalSpace X] [BaireSpace X]

omit [BaireSpace X] in
private theorem move_to_dense [OpenOrbitsSpace X] {D : Set X} (hd : Dense D) (x : X) :
    ∃ e : X ≃ₜ X, e x ∈ D := by
  obtain ⟨_, ⟨e, rfl⟩, he⟩ := hd.inter_open_nonempty _ (OpenOrbitsSpace.out x)
    ⟨x, Homeomorph.refl X, rfl⟩
  exact ⟨e, he⟩

section Compact

variable [OpenOrbitsSpace X]

/-- Every open orbit meets the interior of some member of a countable closed family
covering a dense Gδ. -/
theorem move_to_interior {ι : Type*} [Countable ι] {D : Set X} (hg : IsGδ D) (hd : Dense D)
    {F : ι → Set X} (hc : ∀ i, IsClosed (F i)) (h : D ⊆ ⋃ i, F i) (x : X) :
    ∃ (i : ι) (e : X ≃ₜ X), e x ∈ interior (F i) := by
  obtain ⟨e, he⟩ := move_to_dense (hg.dense_iUnion_interior_of_closed hd hc h) x
  obtain ⟨i, hi⟩ := mem_iUnion.mp he
  exact ⟨i, e, hi⟩

private theorem compact_neighbourhoods [SigmaCompactSpace X]
    (h : ∀ K : Set X, IsCompact K → IsCompact (closure K)) :
    LocallyRelativelyCompactSpace X := by
  obtain ⟨K, hk, hu⟩ := isSigmaCompact_univ (X := X)
  have hc : univ ⊆ ⋃ n, closure (K n) := hu.ge.trans (iUnion_mono fun _ ↦ subset_closure)
  refine locallyRelativelyCompactSpace_iff_closed.mpr fun x ↦ ?_
  obtain ⟨i, e, he⟩ := move_to_interior .univ dense_univ (fun _ ↦ isClosed_closure) hc x
  exact ⟨_, e.continuous.continuousAt (mem_interior_iff_mem_nhds.mp he),
    isClosed_closure.preimage e.continuous, e.isCompact_preimage.mpr (h _ (hk i))⟩

/-- Closed compact neighbourhoods in a σ-compact KC Baire space with open orbits. -/
theorem locallyRelativelyCompact_of_kc [SigmaCompactSpace X] [KCSpace X] :
    LocallyRelativelyCompactSpace X :=
  compact_neighbourhoods fun K hk ↦ (KCSpace.isClosed_of_isCompact K hk).closure_eq.symm ▸ hk

/-- Weak local compactness in a σ-compact KC Baire space with open orbits. -/
theorem weaklyLocallyCompact_of_kc [SigmaCompactSpace X] [KCSpace X] :
    WeaklyLocallyCompactSpace X := by
  have : LocallyRelativelyCompactSpace X := locallyRelativelyCompact_of_kc
  infer_instance

/-- The R₁ condition also suffices, since the closure of each compact set is compact. -/
theorem locallyRelativelyCompact_of_r1 [SigmaCompactSpace X] [R1Space X] :
    LocallyRelativelyCompactSpace X :=
  compact_neighbourhoods fun _ hk ↦ hk.closure

end Compact

section Network

omit [BaireSpace X] in
private theorem locallyFinite_frontiers {ι : Type*} {A : ι → Set X} (hf : LocallyFinite A) :
    LocallyFinite (fun i ↦ frontier (closure (A i))) :=
  hf.closure.subset fun i ↦ ((isClosed_closure (s := A i)).frontier_eq ▸ sdiff_subset)

private theorem dense_off_frontiers {ι : Type*} {A : ι → Set X} (hf : LocallyFinite A) :
    Dense (⋃ i, frontier (closure (A i)))ᶜ := by
  let F i := frontier (closure (A i))
  refine interior_eq_empty_iff_dense_compl.mp (eq_empty_of_forall_notMem fun x hx ↦ ?_)
  obtain ⟨U, hu, hfin⟩ := locallyFinite_frontiers hf x
  let I := {i | (F i ∩ U).Nonempty}
  have : Countable I := hfin.countable.to_subtype
  have hx' : x ∈ interior (⋃ i : I, F i) := by
    refine mem_interior_iff_mem_nhds.mpr (mem_of_superset (inter_mem
      (mem_interior_iff_mem_nhds.mp hx) hu) ?_)
    rintro y ⟨hy, hyu⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    exact mem_iUnion.mpr ⟨⟨i, y, hi, hyu⟩, hi⟩
  rw [interior_iUnion_of_isClosed (fun _ ↦ isClosed_frontier)
    (fun _ ↦ isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier isClosed_closure))] at hx'
  exact hx'

/-- In a Baire space, simultaneously avoid the boundaries of the closures of every
member of a σ-locally finite family. -/
theorem dense_off_boundaries_of_closures {B : ℕ → Set (Set X)}
    (hf : ∀ n, LocallyFinite (fun b : B n ↦ (b : Set X))) :
    Dense {x : X | ∀ A ∈ ⋃ n, B n, x ∈ closure A → x ∈ interior (closure A)} := by
  have hd := dense_iInter_of_isOpen
    (fun n ↦ ((locallyFinite_frontiers (hf n)).isClosed_iUnion
      fun _ ↦ isClosed_frontier).isOpen_compl)
    (fun n ↦ dense_off_frontiers (hf n))
  refine hd.mono fun x hx A hA hxa ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp hA
  by_contra h
  exact mem_iInter.mp hx n (mem_iUnion.mpr ⟨⟨A, hn⟩, subset_closure hxa, h⟩)

/-- Every point has countably many open neighbourhoods refining all its regular open
neighbourhoods. -/
theorem regularOpen_family [OpenOrbitsSpace X] [SigmaLocallyFiniteNetwork X] (x : X) :
    ∃ B : Set (Set X), B.Countable ∧ (∀ V ∈ B, IsOpen V ∧ x ∈ V) ∧
      ∀ U : Set X, IsRegularOpen U → x ∈ U → ∃ V ∈ B, V ⊆ U := by
  obtain ⟨N, hn, hf⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  obtain ⟨e, he⟩ := move_to_dense (dense_off_boundaries_of_closures hf) x
  let B (n : ℕ) := (fun A : N n ↦ e ⁻¹' interior (closure (A : Set X))) ''
    {A : N n | e x ∈ (A : Set X)}
  refine ⟨⋃ n, B n, countable_iUnion (fun n ↦ ((hf n).point_finite (e x)).countable.image _),
    ?_, ?_⟩
  · intro V hv
    obtain ⟨n, A, ha, rfl⟩ := mem_iUnion.mp hv
    exact ⟨isOpen_interior.preimage e.continuous,
      he A (mem_iUnion.mpr ⟨n, A.property⟩) (subset_closure ha)⟩
  intro U hu hxu
  have huo := hu.isOpen.preimage e.symm.continuous
  obtain ⟨A, ha, hxa, hau⟩ := hn (e x) _ huo (by simpa)
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  refine ⟨_, mem_iUnion.mpr ⟨n, ⟨A, hn⟩, hxa, rfl⟩, ?_⟩
  have hsub : interior (closure A) ⊆ e.symm ⁻¹' U := by
    have h := interior_mono (closure_mono hau)
    rwa [← e.symm.preimage_closure, ← e.symm.preimage_interior, isRegularOpen_iff.mp hu] at h
  intro y hy
  simpa using hsub hy

end Network

/-- For semiregular spaces the regular open neighbourhoods already form a basis. -/
theorem firstCountable [OpenOrbitsSpace X] [SigmaLocallyFiniteNetwork X] [SemiregularSpace X] :
    FirstCountableTopology X := by
  constructor
  intro x
  obtain ⟨B, hc, ho, hb⟩ := regularOpen_family x
  refine HasCountableBasis.isCountablyGenerated (p := fun U ↦ U ∈ B) (s := id)
    ⟨⟨fun U ↦ ⟨fun hu ↦ ?_, ?_⟩⟩, hc⟩
  · obtain ⟨V, hv, hx, hsub⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp hu
    obtain ⟨W, hw, hwv⟩ := hb V hv hx
    exact ⟨W, hw, hwv.trans hsub⟩
  · rintro ⟨V, hv, hsub⟩
    exact mem_of_superset ((ho V hv).1.mem_nhds (ho V hv).2) hsub

/-- Semi-Hausdorff separation suffices for the countable family to isolate its centre. -/
theorem gdelta_points [OpenOrbitsSpace X] [SigmaLocallyFiniteNetwork X] [SemiHausdorffSpace X]
    (x : X) : IsGδ ({x} : Set X) := by
  obtain ⟨B, hc, ho, hb⟩ := regularOpen_family x
  refine ⟨B, fun V hv ↦ (ho V hv).1, hc, Subset.antisymm (singleton_subset_iff.mpr
    (mem_sInter.mpr fun V hv ↦ (ho V hv).2)) ?_⟩
  intro y hy
  by_contra h
  obtain ⟨U, hu, hx, hny⟩ := SemiHausdorffSpace.out (x := x) (y := y) (Ne.symm h)
  obtain ⟨V, hv, hvu⟩ := hb U hu hx
  exact hny (hvu (mem_sInter.mp hy V hv))

/-- A countable network in a semiregular Baire space gives a countable π-base.
No assumption on the orbits is needed here. -/
theorem countablePiWeight [CountableNetwork X] [SemiregularSpace X] : CountablePiWeight X := by
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  let B := (fun A : Set X ↦ interior (closure A)) '' N
  refine ⟨{V ∈ B | V.Nonempty}, ⟨?_, ?_⟩, (hc.image _).mono (sep_subset _ _)⟩
  · rintro _ ⟨⟨A, _, rfl⟩, ha⟩
    exact ⟨isOpen_interior, ha⟩
  rintro U hu ⟨x, hx⟩
  obtain ⟨V, hv, hxv, hvu⟩ := SemiregularSpace.isTopologicalBasis.mem_nhds_iff.mp
    (hu.mem_nhds hx)
  have hr : IsRegularOpen V := hv
  let S := {A ∈ N | A ⊆ V}
  have hne : (interior (⋃ A ∈ S, closure A)).Nonempty := by
    refine ⟨x, interior_maximal ?_ hr.isOpen hxv⟩
    intro y hy
    obtain ⟨A, ha, hya, hav⟩ := hn y V hr.isOpen hy
    exact mem_iUnion₂.mpr ⟨A, ⟨ha, hav⟩, subset_closure hya⟩
  have h : ∃ A ∈ S, (interior (closure A)).Nonempty := by
    by_contra! h
    exact hne.ne_empty (interior_biUnion_of_isClosed (fun _ _ ↦ isClosed_closure)
      (hc.mono (sep_subset _ _)) (fun A ha ↦ isClosed_closure.isNowhereDense_iff.mpr
        (h A ha)))
  obtain ⟨A, ⟨ha, hav⟩, hne⟩ := h
  exact ⟨_, ⟨⟨A, ha, rfl⟩, hne⟩, (interior_mono (closure_mono hav)).trans
    ((isRegularOpen_iff.mp hr).subset.trans hvu)⟩

section ExtremallyDisconnected

variable [OpenOrbitsSpace X] [SigmaLocallyFiniteNetwork X] [ExtremallyDisconnected X]

private theorem smallest_clopen (x : X) :
    ∃ C : Set X, IsClopen C ∧ x ∈ C ∧ ∀ V : Set X, IsClopen V → x ∈ V → C ⊆ V := by
  obtain ⟨B, hc, ho, hb⟩ := regularOpen_family x
  obtain ⟨V, hv, _⟩ := hb univ isRegularOpen_univ (mem_univ x)
  obtain ⟨b, rfl⟩ := hc.exists_eq_range ⟨V, hv⟩
  let S := {C : Set X // IsClopen C ∧ x ∈ C}
  let K (n : ℕ) : S := ⟨closure (b n), ⟨isClosed_closure,
    ExtremallyDisconnected.open_closure _ (ho _ (mem_range_self n)).1⟩,
    subset_closure (ho _ (mem_range_self n)).2⟩
  have base (V : Set X) (hv : IsClopen V) (hx : x ∈ V) : ∃ n, (K n).val ⊆ V := by
    have hr : IsRegularOpen V := by
      rw [isRegularOpen_iff, hv.isClosed.closure_eq, hv.isOpen.interior_eq]
    obtain ⟨_, ⟨n, rfl⟩, hsub⟩ := hb V hr hx
    exact ⟨n, closure_minimal hsub hv.isClosed⟩
  by_contra h
  have step (n : ℕ) (C : S) : ∃ D : S, D.val ⊂ C.val ∧ D.val ⊆ (K n).val := by
    have hex : ¬∀ V : Set X, IsClopen V → x ∈ V → C.val ⊆ V :=
      fun hall ↦ h ⟨_, C.property.1, C.property.2, hall⟩
    push Not at hex
    obtain ⟨E, he, hx, hne⟩ := hex
    refine ⟨⟨C.val ∩ E ∩ (K n).val, (C.property.1.inter he).inter (K n).property.1,
      ⟨C.property.2, hx⟩, (K n).property.2⟩, ⟨fun _ hy ↦ hy.1.1, ?_⟩, fun _ hy ↦ hy.2⟩
    exact fun hsub ↦ hne fun _ hy ↦ (hsub hy).1.2
  choose next hlt hsub using step
  let C : ℕ → S := Nat.rec (motive := fun _ ↦ S) (K 0) next
  have anti : Antitone (fun n ↦ (C n).val) :=
    antitone_nat_of_succ_le fun n ↦ (hlt n (C n)).le
  let D (n : ℕ) := (C n).val \ (C (n + 1)).val
  have hd (n : ℕ) : (D n).Nonempty := nonempty_of_not_subset (hlt n (C n)).2
  have dis (i j : ℕ) (hij : i < j) : Disjoint (D i) (D j) :=
    disjoint_left.mpr fun _ hi hj ↦ hi.2 (anti hij hj.1)
  let A (j : ℕ) := ⋃ i : ℕ, D (2 * i + j)
  have hA (j : ℕ) : IsOpen (A j) := isOpen_iUnion fun i ↦
    (C _).property.1.isOpen.sdiff (C (2 * i + j + 1)).property.1.isClosed
  have hxA (j : ℕ) : x ∈ closure (A j) := by
    by_contra hn
    have ha : IsClopen (closure (A j)) :=
      ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (hA j)⟩
    obtain ⟨n, hn⟩ := base _ ha.compl hn
    obtain ⟨y, hy⟩ := hd (2 * (n + 1) + j)
    have hy' : y ∈ (C (n + 1)).val := anti (show n + 1 ≤ 2 * (n + 1) + j by omega) hy.1
    exact hn (hsub n (C n) hy') (subset_closure (mem_iUnion.mpr ⟨n + 1, hy⟩))
  have hdis : Disjoint (A 0) (A 1) := by
    refine disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr fun j ↦ ?_
    rcases le_or_gt i j with hij | hij
    · exact dis (2 * i + 0) (2 * j + 1) (by omega)
    · exact (dis (2 * j + 1) (2 * i + 0) (by omega)).symm
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    hdis (hA 0) (hA 1)) (hxA 0) (hxA 1)

/-- In the extremally disconnected case the smallest clopen neighbourhoods are
hyperconnected, giving a connected open neighbourhood basis. -/
theorem locallyConnected : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun x U hu ↦ ?_
  obtain ⟨C, hc, hxc, hmin⟩ := smallest_clopen x
  have adh (W : Set X) (hw : IsOpen W) (hne : W.Nonempty) (hsub : W ⊆ C) :
      x ∈ closure W := by
    by_contra hn
    have hcl : IsClopen (closure W) :=
      ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ hw⟩
    obtain ⟨y, hy⟩ := hne
    exact hmin _ hcl.compl hn (hsub hy) (subset_closure hy)
  let V := interior U ∩ C
  have hv : IsOpen V := isOpen_interior.inter hc.isOpen
  have hxv : x ∈ V := ⟨mem_interior_iff_mem_nhds.mpr hu, hxc⟩
  refine ⟨V, inter_subset_left.trans interior_subset, hv, hxv, ⟨x, hxv⟩, ?_⟩
  intro P Q hp hq _ hP hQ
  by_contra hn
  have dis : Disjoint (V ∩ P) (V ∩ Q) :=
    disjoint_left.mpr fun y hy hz ↦ hn ⟨y, hy.1, hy.2, hz.2⟩
  exact disjoint_left.mp (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
    dis (hv.inter hp) (hv.inter hq))
    (adh _ (hv.inter hp) hP fun _ hy ↦ hy.1.2)
    (adh _ (hv.inter hq) hQ fun _ hy ↦ hy.1.2)

end ExtremallyDisconnected

end TopologyByExample.OrbitInteriors
