/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Spaces.CarvalhoRodriguesDowker
public import TopologyByExample.Theorems.CountableExtent
public import Mathlib.Topology.JacobsonSpace
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Closed discrete kernels for neighbourhood assignments

Finite Cantor–Bendixson rank allows selection from the last nonempty
derivative down. Symmetric neighbourhood tests instead allow selection
by transfinite recursion in order of increasing ball index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace VanDouwenDSpace

/-- A finite set of closed points suffices in a compact T₀ space. -/
theorem of_compact_t0 [CompactSpace X] [T0Space X] : VanDouwenDSpace X := by
  intro N hn
  let S := closedPoints X
  have ho : ∀ x : S, IsOpen (N x) := fun x ↦ (hn x).2
  have hc : univ ⊆ ⋃ x : S, N x := by
    let A : Set X := (⋃ x : S, N x)ᶜ
    have ha : IsClosed A := (isOpen_iUnion ho).isClosed_compl
    intro x _
    by_contra hx
    have : Nonempty A := ⟨⟨x, hx⟩⟩
    have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
    obtain ⟨p, hp⟩ := (hasClosedPoint_of_compactSpace_t0Space (X := A)).exists_isClosed
    have h : p.val ∈ S := by
      change IsClosed ({p.val} : Set X)
      simpa using ha.isClosedEmbedding_subtypeVal.isClosedMap _ hp
    exact p.property (mem_iUnion.mpr ⟨⟨p.val, h⟩, (hn _).1⟩)
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover (fun x : S ↦ N x.val) ho hc
  let D := Subtype.val '' (F : Set S)
  have hD : D ⊆ S := image_subset_iff.mpr fun x _ ↦ x.property
  have hdf : D.Finite := F.finite_toSet.image _
  have hdc : IsClosed D := by
    rw [← biUnion_of_singleton D]
    exact hdf.isClosed_biUnion fun x hx ↦ hD hx
  refine ⟨D, hdc, hdf.isDiscrete_of_subset_closedPoints hD, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨p, hp, hx⟩ := mem_iUnion₂.mp (hf (mem_univ x))
  exact mem_iUnion₂.mpr ⟨p.val, mem_image_of_mem _ hp, hx⟩

private theorem finish {N : X → Set X} (hn : ∀ x, x ∈ N x ∧ IsOpen (N x))
    {D : Set X} (hc : IsClosed D) (hd : IsDiscrete D)
    (h : ∀ x, ¬ IsOpen ({x} : Set X) → x ∈ ⋃ y ∈ D, N y) :
    ∃ K : Set X, IsClosed K ∧ IsDiscrete K ∧ ⋃ y ∈ K, N y = univ := by
  let E := (⋃ y ∈ D, N y)ᶜ
  have he : IsClosed E := (isOpen_biUnion fun y _ ↦ (hn y).2).isClosed_compl
  have hf : IsDiscrete E := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, by_contra fun g ↦ hx (h x g), inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  refine ⟨_, hc.union he, hd.union hf hc he, eq_univ_of_forall fun x ↦ ?_⟩
  by_cases hx : x ∈ E
  · exact mem_iUnion₂.mpr ⟨x, .inr hx, (hn x).1⟩
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (not_not.mp hx)
  exact mem_iUnion₂.mpr ⟨y, .inl hy, hm⟩

/-- A closed D-subspace containing all nonisolated points suffices. -/
theorem of_closed_subspace {A : Set X} (hc : IsClosed A)
    (hi : ∀ x ∉ A, IsOpen ({x} : Set X)) (h : VanDouwenDSpace A) : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨D, hd, he, hu⟩ := h (fun a ↦ Subtype.val ⁻¹' N a) fun a ↦
    ⟨(hn a).1, (hn a).2.preimage continuous_subtypeVal⟩
  refine finish hn (hc.isClosedEmbedding_subtypeVal.isClosedMap _ hd)
    (he.image IsEmbedding.subtypeVal.isInducing) ?_
  intro x hx
  let a : A := ⟨x, by_contra fun h ↦ hx (hi x h)⟩
  obtain ⟨y, hy, hm⟩ := mem_iUnion₂.mp (hu.symm ▸ mem_univ a)
  exact mem_iUnion₂.mpr ⟨y.val, mem_image_of_mem _ hy, hm⟩

/-- Work down from the first empty derivative. -/
theorem of_finite_rank [FiniteCantorBendixsonRankSpace X] : VanDouwenDSpace X := by
  obtain ⟨n, hn⟩ := FiniteCantorBendixsonRankSpace.exists_cbDerivedSetIter_eq_empty (X := X)
  suffices ∀ (k : ℕ) (Y : Type _) [TopologicalSpace Y],
      cbDerivedSetIter k (univ : Set Y) = ∅ → VanDouwenDSpace Y from this n X hn
  intro k
  induction k with
  | zero =>
    intro Y _ h N _
    exact ⟨∅, isClosed_empty, subsingleton_empty.isDiscrete,
      by simpa using (show univ = (∅ : Set Y) from h).symm⟩
  | succ k ih =>
    intro Y _ h
    let D := cbDerivedSet (univ : Set Y)
    apply of_closed_subspace (A := D) isClosed_cbDerivedSet_univ
      (fun _ hx ↦ not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp hx)
    apply ih D
    apply image_eq_empty (f := Subtype.val) |>.mp
    rw [cbDerivedSetIter_subtype_val, Subtype.coe_image_univ]
    exact (cbDerivedSetIter_succ_eq k univ).symm.trans h

/-- Nonisolated points of a door space cannot be separated by disjoint opens. -/
theorem of_door [DoorSpace X] : VanDouwenDSpace X := by
  intro N hn
  by_cases h : ∃ x : X, ¬ IsOpen ({x} : Set X)
  · obtain ⟨p, hp⟩ := h
    let D := {x | ¬ IsOpen ({x} : Set X) ∧ x ∉ N p}
    have hc (S : Set X) (hs : S ⊆ D) : IsClosed S := by
      rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
      · exact isClosed_empty
      exact (DoorSpace.out S).resolve_left fun ho ↦ DoorSpace.not_separated hp
        (hs hx).1 (hn p).2 ho (hn p).1 hx (disjoint_left.mpr fun _ ha hb ↦ (hs hb).2 ha)
    have hd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
      ⟨S, hc S hs, inter_eq_self_of_subset_left hs⟩
    have he : IsClosed ({p} : Set X) := (DoorSpace.out _).resolve_left hp
    refine finish hn (he.union (hc D subset_rfl))
      (subsingleton_singleton.isDiscrete.union hd he (hc D subset_rfl)) ?_
    intro x hx
    by_cases hm : x ∈ N p
    · exact mem_iUnion₂.mpr ⟨p, .inl rfl, hm⟩
    exact mem_iUnion₂.mpr ⟨x, .inr ⟨hx, hm⟩, (hn x).1⟩
  exact finish hn isClosed_empty subsingleton_empty.isDiscrete fun x hx ↦ (h ⟨x, hx⟩).elim

/-- Process points by increasing index of a symmetric ball inside the assignment,
selecting each point still uncovered by its predecessors. -/
theorem of_symmetrizable [h : Develop.Symmetrizable X] : VanDouwenDSpace X := by
  classical
  have : T1Space X := Develop.t1
  obtain ⟨B, -, hs, ha, -, ho⟩ := h.out
  intro N hn
  choose m hm using fun x ↦ (ho _).mp (hn x).2 x (hn x).1
  obtain ⟨ord, hw⟩ := exists_wellFoundedLT X
  let f : X → ℕ ×ₗ X := fun x ↦ toLex (m x, x)
  have hf : Function.Injective f := fun _ _ he ↦ (Prod.mk.inj (toLex.injective he)).2
  let r (x y : X) := f x < f y
  have wf : WellFounded r := InvImage.wf f wellFounded_lt
  let D := {x | wf.fix (C := fun _ ↦ Prop)
    (fun z g ↦ ∀ w, ∀ h : r w z, g w h → z ∉ N w) x}
  have hd (x : X) : x ∈ D ↔ ∀ y, r y x → y ∈ D → x ∉ N y := by
    unfold D
    simp only [mem_ofPred_eq]
    rw [WellFounded.fix_eq]
  have cov (x : X) : {y ∈ D | x ∈ N y}.Nonempty := by
    by_contra e
    have h : x ∈ D := (hd x).mpr fun y _ hy hx ↦ e ⟨y, hy, hx⟩
    exact e ⟨x, h, (hn x).1⟩
  have closed (A : Set X) (hA : A ⊆ D) : IsClosed A := by
    rw [← isOpen_compl_iff, ho]
    intro x hx
    obtain ⟨y, ⟨hy, hxy⟩, hfirst⟩ := wf.has_min {y ∈ D | x ∈ N y} (cov x)
    have ht := (hn y).2.sdiff ((finite_singleton y).subset
      (inter_subset_left (s := {y}) (t := A))).isClosed
    obtain ⟨k, hk⟩ := (ho _).mp ht x ⟨hxy, fun h ↦ hx h.2⟩
    refine ⟨max k (m y), ?_⟩
    intro z hz hza
    have hz' := hk (ha x (le_max_left _ _) hz)
    rcases lt_trichotomy (f z) (f y) with hlt | heq | hgt
    · have hmz : m z ≤ m y := (Prod.Lex.lt_iff'.mp hlt).1
      have hball := ha z (hmz.trans (le_max_right k (m y))) (hs _ _ _ hz)
      exact hfirst z ⟨hA hza, hm z hball⟩ hlt
    · exact hz'.2 ⟨hf heq, hza⟩
    exact (hd z).mp (hA hza) y hgt hy hz'.1
  refine ⟨D, closed D subset_rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
    (fun A hA ↦ ⟨A, closed A hA, inter_eq_self_of_subset_left hA⟩), eq_univ_of_forall ?_⟩
  intro x
  obtain ⟨y, hy, hx⟩ := cov x
  exact mem_iUnion₂.mpr ⟨y, hy, hx⟩

end VanDouwenDSpace

/-- Equal-radius pseudometric balls form a development as their radii decrease to zero. -/
theorem Develop.of_pseudometrizable [PseudoMetrizableSpace X] : Develop.Developable X := by
  let := pseudoMetrizableSpacePseudoMetric X
  refine ⟨fun n x ↦ Metric.ball x (1 / (n + 1 : ℝ)), fun n x ↦
    ⟨Metric.isOpen_ball, Metric.mem_ball_self (by positivity)⟩, ?_⟩
  intro x U hu
  obtain ⟨ε, hε, hs⟩ := Metric.mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  refine ⟨n, fun y hy z hz ↦ hs ?_⟩
  rw [Metric.mem_ball, dist_comm] at hy
  rw [Metric.mem_ball] at hz ⊢
  exact (dist_triangle _ y _).trans_lt (by linarith)

namespace DowkerAlephTwo

/-- Each closed discrete set in the walk space is countable, by splitting
it into integer levels and bounding each level separately. -/
theorem countableExtent_walkSpace :
    ∀ D : Set Pt, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  apply countableExtent_iff.mpr
  intro D hc hd
  let A (j : ℤ) := {x ∈ D | x.z = j}
  have ha (j : ℤ) : (A j).Countable := by
    have hs : A j ⊆ D := fun _ h ↦ h.1
    have hcl := isClosed_of_subset_discrete_closed hs hd hc
    have hb : ¬ Big (A j) := by
      intro h
      obtain ⟨x, ⟨hx, hx'⟩, -⟩ := big_inter_z_lt hcl h j (Classical.arbitrary Omega2)
      exact (show x.z < j from hx').ne hx.2
    obtain ⟨β, hβ⟩ := exists_subset_Le_of_not_big hb
    exact ((isLindelof_le β).of_isClosed_subset hcl hβ).countable_of_isDiscrete (hd.mono hs)
  refine (countable_iUnion ha).mono ?_
  intro x hx
  exact mem_iUnion_of_mem x.z (show x ∈ A x.z from ⟨hx, rfl⟩)

/-- The Carvalho–Rodrigues space inherits countable extent as a closed subspace. -/
theorem countableExtent_core :
    ∀ D : Set core, ¬ D.Countable → ∃ x, AccPt x (𝓟 D) := by
  apply countableExtent_iff.mpr
  intro D hc hd
  have h := countableExtent_iff.mp countableExtent_walkSpace _
    (isClosed_image_core hc) (hd.image IsEmbedding.subtypeVal.isInducing)
  exact (mapsTo_image _ D).countable_of_injOn Subtype.val_injective.injOn h

end DowkerAlephTwo

end TopologyByExample
