/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.BrownMonotoneEngulfing

/-!
# `TopologyByExample.Theorems.BrownMonotoneUnion`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BrownMonotoneGluing
section _Consolidated_001

/-!
# Gluing stabilized open embeddings

Open embeddings defined on one source space can stabilize on increasing open
subsets. If those subsets cover the source and their stabilized images cover
the target, the stabilized map is a homeomorphism. This is the final gluing
step in the monotone union argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.BrownMonotone

variable {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Open embeddings that stabilize on an increasing open exhaustion of their source. -/
structure StabilizingEmbeddings (X : Type*) (Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The open subsets on which the maps have already stabilized. -/
  core : ℕ → Set X
  /-- Each stabilizing subset is open. -/
  isOpen_core : ∀ n, IsOpen (core n)
  /-- The stabilized regions increase. -/
  monotone_core : Monotone core
  /-- Every point eventually lies in a stabilized region. -/
  cover_core : ⋃ n, core n = univ
  /-- The sequence of open embeddings. -/
  map : ℕ → X → Y
  /-- Every map embeds the source as an open subspace of the target. -/
  isOpenEmbedding_map : ∀ n, IsOpenEmbedding (map n)
  /-- Later maps agree on every earlier stabilized region. -/
  agree : ∀ n m, n ≤ m → EqOn (map m) (map n) (core n)
  /-- The stabilized images cover the target. -/
  cover_image : ⋃ n, map n '' core n = univ

namespace StabilizingEmbeddings

variable (D : StabilizingEmbeddings X Y)

/-- The restrictions of the maps agree whenever their domains overlap. -/
theorem compatible (n m : ℕ) {x : X} (hn : x ∈ D.core n) (hm : x ∈ D.core m) :
    D.map n x = D.map m x := by
  rcases le_total n m with h | h
  · exact (D.agree n m h hn).symm
  · exact D.agree m n h hm

/-- The stabilized map, glued from the restrictions to the open cores. -/
def limitMap : C(X, Y) :=
  ContinuousMap.liftCover D.core
    (fun n ↦ ⟨fun x ↦ D.map n x, (D.isOpenEmbedding_map n).continuous.comp
      continuous_subtypeVal⟩)
    (fun n m _ hn hm ↦ D.compatible n m hn hm)
    (fun x ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
      exact ⟨n, (D.isOpen_core n).mem_nhds hn⟩)

/-- The glued map equals every stabilized restriction. -/
theorem limitMap_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.limitMap x = D.map n x :=
  ContinuousMap.liftCover_coe (S := D.core) ⟨x, hx⟩

/-- The stabilized map is injective because two points occur in a common core. -/
theorem injective_limitMap : Function.Injective D.limitMap := by
  intro x y hxy
  obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
  obtain ⟨m, hm⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ y)
  rw [D.limitMap_eq (D.monotone_core (le_max_left n m) hn),
    D.limitMap_eq (D.monotone_core (le_max_right n m) hm)] at hxy
  exact (D.isOpenEmbedding_map (max n m)).injective hxy

/-- Exhaustion by stabilized images makes the glued map surjective. -/
theorem surjective_limitMap : Function.Surjective D.limitMap := by
  intro y
  obtain ⟨n, x, hx, rfl⟩ := mem_iUnion.1 (D.cover_image.symm ▸ mem_univ y)
  exact ⟨x, D.limitMap_eq hx⟩

/-- The image of a set is the union of its images on the stabilized cores. -/
theorem image_limitMap (A : Set X) :
    D.limitMap '' A = ⋃ n, D.map n '' (A ∩ D.core n) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.1 (D.cover_core.symm ▸ mem_univ x)
    exact mem_iUnion.2 ⟨n, x, ⟨hx, hn⟩, (D.limitMap_eq hn).symm⟩
  · intro hy
    obtain ⟨n, x, ⟨hx, hn⟩, rfl⟩ := mem_iUnion.1 hy
    exact ⟨x, hx, D.limitMap_eq hn⟩

/-- The glued map is open because it locally agrees with an open embedding. -/
theorem isOpenMap_limitMap : IsOpenMap D.limitMap := by
  intro A hA
  rw [D.image_limitMap]
  exact isOpen_iUnion fun n ↦ (D.isOpenEmbedding_map n).isOpenMap _
    (hA.inter (D.isOpen_core n))

/-- Stabilized open embeddings with exhaustive source cores and target images glue to a
homeomorphism. -/
def homeomorph : X ≃ₜ Y :=
  (Equiv.ofBijective D.limitMap ⟨D.injective_limitMap, D.surjective_limitMap⟩)
    |>.toHomeomorphOfContinuousOpen D.limitMap.continuous D.isOpenMap_limitMap

/-- The resulting homeomorphism agrees with a given map on its stabilized core. -/
theorem homeomorph_eq {n : ℕ} {x : X} (hx : x ∈ D.core n) :
    D.homeomorph x = D.map n x := D.limitMap_eq hx

end StabilizingEmbeddings

end TopologyByExample.BrownMonotone

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BrownMonotoneUnion
section _Consolidated_002

/-!
# Monotone unions of open cells

An increasing countable open cover by copies of a proper real normed space has
a union homeomorphic to that space. The proof repeatedly engulfs compact sets
while keeping earlier coordinate balls fixed, then glues the stabilized maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric

namespace TopologyByExample.BrownMonotone

variable {E : Type*} {X : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [ProperSpace E]
  [TopologicalSpace X]

/-- A positive open ball is homeomorphic to its ambient real normed space. -/
def ballHomeomorph (r : ℝ) (hr : 0 < r) : E ≃ₜ ball (0 : E) r :=
  Homeomorph.unitBall.trans (OpenPartialHomeomorph.unitBallBall 0 r hr).toHomeomorphSourceTarget

/-- A chart of the union whose whole image is contained in one stage. -/
structure BoundedChart (U : ℕ → Set X) (E : Type*) [TopologicalSpace E] where
  /-- The coordinate map into the eventual union. -/
  map : E → X
  /-- Coordinates embed as an open subspace. -/
  isOpenEmbedding_map : IsOpenEmbedding map
  /-- A stage containing the whole coordinate image. -/
  index : ℕ
  /-- The image remains inside the recorded stage. -/
  range_subset : range map ⊆ U index

variable {U : ℕ → Set X}

omit [NormedSpace ℝ E] [ProperSpace E] in
/-- An increasing open cover by Hausdorff spaces is Hausdorff. -/
theorem t2Space_of_open_exhaustion (hU : ∀ n, IsOpen (U n)) (hmono : Monotone U)
    (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) : T2Space X := by
  rw [t2Space_iff_disjoint_nhds]
  intro x y hxy
  obtain ⟨n, hn⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ x)
  obtain ⟨m, hm⟩ := mem_iUnion.1 (hcover.symm ▸ mem_univ y)
  let a : U (max n m) := ⟨x, hmono (le_max_left n m) hn⟩
  let b : U (max n m) := ⟨y, hmono (le_max_right n m) hm⟩
  let : T2Space (U (max n m)) := (e (max n m)).symm.t2Space
  have hab : a ≠ b := fun he ↦ hxy (congrArg Subtype.val he)
  have hf := (hU (max n m)).isOpenEmbedding_subtypeVal
  rw [← hf.map_nhds_eq a, ← hf.map_nhds_eq b]
  exact (disjoint_map hf.injective).2 (disjoint_nhds_nhds.2 hab)

omit [NormedSpace ℝ E] in
/-- A countable open-cell cover supplies a countable compact cover of the union. -/
theorem exists_compact_cover (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    ∃ K : ℕ → Set X, (∀ n, IsCompact (K n)) ∧ ⋃ n, K n = univ := by
  have hstage : ∀ n, IsSigmaCompact (U n) := by
    intro n
    have h := isSigmaCompact_univ.image
      (continuous_subtypeVal.comp (e n).symm.continuous)
    convert h using 1
    ext x
    simp only [mem_image, mem_univ, true_and]
    constructor
    · intro hx
      exact ⟨e n ⟨x, hx⟩, congrArg Subtype.val ((e n).symm_apply_apply ⟨x, hx⟩)⟩
    · rintro ⟨y, rfl⟩
      exact ((e n).symm y).property
  have h := isSigmaCompact_iUnion U hstage
  rw [hcover] at h
  exact h

variable [T2Space X]

/-- Enlarge a bounded chart to cover one compact target set while keeping a coordinate ball
fixed. The next, slightly larger coordinate ball contains the target set. -/
theorem BoundedChart.exists_grow (hU : ∀ n, IsOpen (U n)) (hmono : Monotone U)
    (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E)
    (s : BoundedChart U E) (n : ℕ) {L : Set X} (hL : IsCompact L) :
    ∃ t : BoundedChart U E,
      EqOn t.map s.map (closedBall 0 (n : ℝ)) ∧
        L ⊆ t.map '' ball 0 ((n : ℝ) + 1) := by
  obtain ⟨j, hj⟩ := hL.elim_directed_cover U hU (by rw [hcover]; exact subset_univ _)
    hmono.directed_le
  let k := max s.index j
  have hsk : range s.map ⊆ U k := s.range_subset.trans (hmono (le_max_left _ _))
  have hLk : L ⊆ U k := hj.trans (hmono (le_max_right _ _))
  let A := s.map '' ball 0 ((n : ℝ) + 1)
  have hA : IsOpen A := s.isOpenEmbedding_map.isOpenMap _ isOpen_ball
  have hAk : A ⊆ U k := (image_subset_range _ _).trans hsk
  let eA : A ≃ₜ E := (s.isOpenEmbedding_map.isEmbedding.homeomorphImage
    (ball 0 ((n : ℝ) + 1))).symm.trans (ballHomeomorph _ (by positivity)).symm
  have hK : IsCompact (s.map '' closedBall 0 (n : ℝ)) :=
    (isCompact_closedBall _ _).image s.isOpenEmbedding_map.continuous
  have hKA : s.map '' closedBall 0 (n : ℝ) ⊆ A :=
    image_mono (closedBall_subset_ball (lt_add_one _))
  obtain ⟨h, hfix, hfixk, hLA⟩ :=
    exists_engulfing hA (hU k) hAk eA (e k) hK hKA hL hLk
  have hk : h '' U k = U k := image_eq_self_of_eqOn_compl h hfixk
  let t : BoundedChart U E :=
    { map := h ∘ s.map
      isOpenEmbedding_map := h.isOpenEmbedding.comp s.isOpenEmbedding_map
      index := k
      range_subset := by
        rintro _ ⟨x, rfl⟩
        rw [← hk]
        exact mem_image_of_mem h (hsk (mem_range_self x)) }
  refine ⟨t, ?_, ?_⟩
  · intro x hx
    exact hfix (mem_image_of_mem s.map hx)
  · simpa only [t, A, image_comp] using hLA

/-- Brown's monotone union theorem for a proper real normed space, with Hausdorffness supplied
explicitly for the engulfing construction. -/
theorem nonempty_homeomorph_of_open_exhaustion_aux (hU : ∀ n, IsOpen (U n))
    (hmono : Monotone U) (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    Nonempty (X ≃ₜ E) := by
  obtain ⟨K, hK, hKcover⟩ := exists_compact_cover hcover e
  let initial : BoundedChart U E :=
    { map := fun y ↦ ((e 0).symm y : X)
      isOpenEmbedding_map := isOpenEmbedding_chart (hU 0) (e 0)
      index := 0
      range_subset := by rintro _ ⟨y, rfl⟩; exact ((e 0).symm y).property }
  have hstep := fun n (s : BoundedChart U E) ↦ s.exists_grow hU hmono hcover e n (hK n)
  let next := fun n s ↦ Classical.choose (hstep n s)
  let S : ℕ → BoundedChart U E := fun n ↦ Nat.rec initial (fun n s ↦ next n s) n
  have hS (n : ℕ) :
      EqOn (S (n + 1)).map (S n).map (closedBall 0 (n : ℝ)) ∧
        K n ⊆ (S (n + 1)).map '' ball 0 ((n : ℝ) + 1) :=
    Classical.choose_spec (hstep n (S n))
  let D : StabilizingEmbeddings E X :=
    { core := fun n ↦ ball 0 (n : ℝ)
      isOpen_core := fun _ ↦ isOpen_ball
      monotone_core := fun n m hnm ↦ ball_subset_ball (Nat.cast_le.2 hnm)
      cover_core := iUnion_ball_nat 0
      map := fun n ↦ (S n).map
      isOpenEmbedding_map := fun n ↦ (S n).isOpenEmbedding_map
      agree := by
        intro n m hnm x hx
        induction m, hnm using Nat.le_induction with
        | base => rfl
        | succ m hnm ih =>
          rw [(hS m).1 (closedBall_subset_closedBall (Nat.cast_le.2 hnm)
            (ball_subset_closedBall hx))]
          exact ih
      cover_image := by
        apply eq_univ_of_forall
        intro x
        obtain ⟨n, hn⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ x)
        exact mem_iUnion.2 ⟨n + 1, by simpa only [Nat.cast_add, Nat.cast_one] using (hS n).2 hn⟩ }
  exact ⟨D.homeomorph.symm⟩

omit [T2Space X] in
/-- An increasing countable union of open copies of a proper real normed space is homeomorphic
to that space. No compatibility between the individual charts is required. -/
theorem nonempty_homeomorph_of_open_exhaustion (hU : ∀ n, IsOpen (U n))
    (hmono : Monotone U) (hcover : ⋃ n, U n = univ) (e : ∀ n, U n ≃ₜ E) :
    Nonempty (X ≃ₜ E) := by
  let : T2Space X := t2Space_of_open_exhaustion hU hmono hcover e
  exact nonempty_homeomorph_of_open_exhaustion_aux hU hmono hcover e

end TopologyByExample.BrownMonotone

end
end _Consolidated_002
