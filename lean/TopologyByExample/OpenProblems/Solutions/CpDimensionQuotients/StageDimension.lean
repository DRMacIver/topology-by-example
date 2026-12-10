/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients.StageCover
public import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma

/-!
# Preserving a covering dimension bound on the coordinate image

For a countable coordinate family, select refinements for finite basic covers and encode
them by new real coordinates. Repeating this step along an increasing sequence makes
the limit image satisfy the dimension bound of the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Function Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients

variable {X Q : Type} [TopologicalSpace X] [TopologicalSpace Q]

private def cozero (f : CpSpace X) : Set X := {x | f.val x ≠ 0}

private structure Witness {k : ℕ} (P : Fin k → Set X) (n : ℕ) where
  m : ℕ
  f : Fin m → CpSpace X
  refines : ∀ j, ∃ i, cozero (f j) ⊆ P i
  covers : ⋃ j, cozero (f j) = univ
  order : ∀ x, {j | x ∈ cozero (f j)}.ncard ≤ n + 1

private noncomputable def makeWitness [NormalSpace X] {k n : ℕ}
    (hd : CoveringDimLe n X) (P : Fin k → Set X)
    (po : ∀ i, IsOpen (P i)) (pc : ⋃ i, P i = univ) : Witness P n := Classical.choice <| by
  classical
  let ⟨m, V, vj, vc, vo⟩ := hd k P po pc
  let ⟨W, wc, _, wv⟩ := exists_iUnion_eq_closure_subset (fun i ↦ (vj i).1) (fun _ ↦ toFinite _) vc
  have ex (i) := exists_continuous_zero_one_of_isClosed (vj i).1.isClosed_compl
    (isClosed_closure (s := W i)) (disjoint_compl_left_iff_subset.mpr (wv i))
  choose f f0 f1 _ using ex
  let g (i : Fin m) : CpSpace X := ⟨f i, (f i).continuous⟩
  have sub (i) : cozero (g i) ⊆ V i := fun x h ↦ by
    by_contra miss
    exact h (f0 i miss)
  refine Nonempty.intro ?_
  exact ⟨m, g, fun j ↦ (vj j).2.imp (fun _ h ↦ (sub _).trans h),
    eq_univ_of_forall (fun x ↦ by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (wc ▸ mem_univ x)
      exact mem_iUnion.mpr ⟨i, (show (f i x) ≠ 0 by
        rw [f1 i (subset_closure hi)]
        exact one_ne_zero)⟩),
    fun x ↦ (ncard_le_ncard (t := {i | x ∈ V i}) (fun i hi ↦ sub i hi)).trans (vo x)⟩

private abbrev Code (Q : Type) [TopologicalSpace Q] [SecondCountableTopology Q] :=
  Σ k : ℕ, {P : Fin k → countableBasis Q // ⋃ i, (P i).val = univ}

private noncomputable def picked [NormalSpace X] [SecondCountableTopology Q]
    {n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) (c : Code Q) :=
  makeWitness hd (fun i ↦ q ⁻¹' (c.2.val i).val)
    (fun i ↦ (isOpen_of_mem_countableBasis (c.2.val i).prop).preimage q.continuous)
    (by rw [← preimage_iUnion, c.2.prop, preimage_univ])

private noncomputable def extra [NormalSpace X] [SecondCountableTopology Q]
    {n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) : Set (CpSpace X) :=
  ⋃ c : Code Q, range (picked hd q c).f

private theorem extra_countable [NormalSpace X] [SecondCountableTopology Q]
    {n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) : (extra hd q).Countable := by
  have : Countable (countableBasis Q) := (countable_countableBasis Q).to_subtype
  exact countable_iUnion fun c ↦ countable_range _

private theorem extra_refines [NormalSpace X] [SecondCountableTopology Q] [CompactSpace Q]
    {k n : ℕ} (hd : CoveringDimLe n X) (q : C(X, Q)) (U : Fin k → Set Q)
    (uo : ∀ i, IsOpen (U i)) (uc : ⋃ i, U i = univ) :
    ∃ m, ∃ f : Fin m → CpSpace X, (∀ j, f j ∈ extra hd q) ∧
      (∀ j, ∃ i, cozero (f j) ⊆ q ⁻¹' U i) ∧ (⋃ j, cozero (f j) = univ) ∧
      ∀ x, {j | x ∈ cozero (f j)}.ncard ≤ n + 1 := by
  classical
  have localCover (x : Q) : ∃ (b : countableBasis Q) (i : Fin k), x ∈ b.val ∧ b.val ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (uc ▸ mem_univ x)
    obtain ⟨V, hV, hx, inc⟩ := (isBasis_countableBasis Q).exists_subset_of_mem_open hi (uo i)
    exact ⟨⟨V, hV⟩, i, hx, inc⟩
  choose b idx mem sub using localCover
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun x ↦ (b x).val)
    (fun x ↦ isOpen_of_mem_countableBasis (b x).prop) (fun x _ ↦ mem_iUnion.mpr ⟨x, mem x⟩)
  let bs (i : Fin F.card) := b (F.equivFin.symm i).val
  have all : ⋃ i, (bs i).val = univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.mp (hF (mem_univ x))
    exact mem_iUnion.mpr ⟨F.equivFin ⟨y, hy⟩, by simpa only [bs, Equiv.symm_apply_apply] using hx⟩
  let c : Code Q := ⟨F.card, bs, all⟩
  let w := picked hd q c
  refine ⟨w.m, w.f, fun j ↦ mem_iUnion.mpr ⟨c, mem_range_self j⟩, ?_, w.covers, w.order⟩
  intro j
  obtain ⟨i, hi⟩ := w.refines j
  exact ⟨idx _, hi.trans (preimage_mono (sub (F.equivFin.symm i).val))⟩

variable [CompactSpace X] [T2Space X]

/-- The coordinates needed for all finite open covers of a given countable model. -/
noncomputable def enlarge {n : ℕ} (hd : CoveringDimLe n X) (A : Set (CpSpace X))
    (hA : A.Countable) : Set (CpSpace X) :=
  letI := hA.to_subtype
  letI := modelSecond A
  extra hd (project A)

/-- The additional coordinates chosen for all stage-cover refinements form a countable set. -/
theorem enlarge_countable {n : ℕ} (hd : CoveringDimLe n X) (A : Set (CpSpace X))
    (hA : A.Countable) : (enlarge hd A hA).Countable := by
  let := hA.to_subtype
  let := modelSecond A
  exact extra_countable hd (project A)

/-- Closing every level under the refinement coordinates preserves the dimension bound
at the union, even if arbitrary additional coordinates enter at each successor step. -/
theorem dim_limit {n : ℕ} (hd : CoveringDimLe n X) (A : ℕ → Set (CpSpace X))
    (h : ∀ i, (A i).Countable) (increasing : Monotone A)
    (good : ∀ i, enlarge hd (A i) (h i) ⊆ A (i + 1)) : CoveringDimLe n (Image (⋃ i, A i)) := by
  classical
  intro k U uo uc
  obtain ⟨j, l, V, vo, vc, vu⟩ := finite_stage_cover A increasing U uo uc
  have : Countable (A j) := (h j).to_subtype
  have : SecondCountableTopology (Image (A j)) := modelSecond _
  obtain ⟨m, f, mem, fV, fc, fo⟩ := extra_refines hd (project (A j)) V vo vc
  let S := ⋃ i, A i
  have hf (i) : f i ∈ S := mem_iUnion.mpr ⟨j + 1, good j (mem i)⟩
  let W (i : Fin m) : Set (Image S) := {z | z.val ⟨f i, hf i⟩ ≠ 0}
  have wo (i) : IsOpen (W i) :=
    isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal) continuous_const
  have eqv (i : Fin m) (x : X) : project S x ∈ W i ↔ x ∈ cozero (f i) := Iff.rfl
  refine ⟨m, W, fun i ↦ ⟨wo i, ?_⟩, ?_, ?_⟩
  · obtain ⟨b, hb⟩ := fV i
    obtain ⟨a, ha⟩ := vu b
    refine ⟨a, fun y hy ↦ ?_⟩
    obtain ⟨x, rfl⟩ := onto_project S y
    exact ha (hb ((eqv _ _).mp hy))
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x, rfl⟩ := onto_project S y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (fc ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨i, (eqv _ _).mpr hi⟩
  · intro y
    obtain ⟨x, rfl⟩ := onto_project S y
    exact fo x

end TopologyByExample.OpenProblems.Solutions.CpDimensionQuotients
