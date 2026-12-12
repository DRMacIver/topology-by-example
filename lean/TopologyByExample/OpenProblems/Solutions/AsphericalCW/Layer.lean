/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Step
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Lift

/-!
# Gluing homotopies on the lifted cells of one dimension

A point over an open cell determines its disk parameter and then its
entire lifted characteristic map. This makes homotopies on different
lifts compatible once they agree on the preceding skeleton.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

open Metric Topology.RelCWComplex

variable {X E : Type*} [TopologicalSpace X] [TopologicalSpace E] [T2Space X]
  [hX : CWComplex (univ : Set X)] {p : E → X} {n : ℕ}

/-- The part of a covering lying above the cells of dimension less than n. -/
def stage (p : E → X) (n : ℕ) := p ⁻¹' (skeletonLT (univ : Set X) n : Set X)

/-- The characteristic map on the closed parameter disk. -/
def diskMap (i : hX.cell n) : C(Disk n, X) :=
  ⟨fun v ↦ hX.map n i v.val, continuousOn_iff_continuous_domRestrict.mp (hX.continuousOn n i)⟩

omit [T2Space X] in
private theorem disk_range (i : hX.cell n) :
    range (diskMap i) = closedCell (C := (univ : Set X)) n i := by
  ext z
  exact ⟨fun ⟨x, hx⟩ ↦ ⟨x.val, x.property, hx⟩, fun ⟨x, hx, he⟩ ↦ ⟨⟨x, hx⟩, he⟩⟩

theorem boundary_mem {i : hX.cell n} {b : C(Disk n, E)}
    (hb : p ∘ b = diskMap i) (x : Rim n) : b (rim x) ∈ stage p n := by
  change (p ∘ b) (rim x) ∈ (skeletonLT (univ : Set X) n : Set X)
  rw [hb]
  exact cellFrontier_subset_skeletonLT (C := (univ : Set X)) n i ⟨x.val, x.property, rfl⟩

private theorem inner_mem {i : hX.cell n} {b : C(Disk n, E)} (hb : p ∘ b = diskMap i)
    {x : Disk n} (hx : b x ∉ stage p n) : x.val ∈ ball (0 : Fin n → ℝ) 1 := by
  apply mem_ball.mpr
  apply (mem_closedBall.mp x.property).lt_of_ne
  exact fun he ↦ hx (boundary_mem hb ⟨x.val, mem_sphere.mpr he⟩)

private theorem rim_of_mem {i : hX.cell n} {b : C(Disk n, E)} (hb : p ∘ b = diskMap i)
    {x : Disk n} (he : b x ∈ stage p n) : x.val ∈ sphere (0 : Fin n → ℝ) 1 := by
  apply mem_sphere.mpr
  apply le_antisymm (mem_closedBall.mp x.property)
  by_contra! hlt
  have ho : p (b x) ∈ openCell (C := (univ : Set X)) n i :=
    ⟨x.val, mem_ball.mpr hlt, (congrFun hb x).symm⟩
  exact disjoint_left.mp (disjoint_skeletonLT_openCell le_rfl) he ho

private theorem unique_inner (hp : IsCoveringMap p) {i j : hX.cell n}
    {b c : C(Disk n, E)} (hb : p ∘ b = diskMap i) (hc : p ∘ c = diskMap j)
    {x y : Disk n} (hx : b x ∉ stage p n) (he : b x = c y) :
    i = j ∧ b = c ∧ x = y := by
  have h₁ := inner_mem hb hx
  have h₂ := inner_mem hc (show c y ∉ stage p n by rwa [← he])
  have ha : hX.map n i x.val = hX.map n j y.val :=
    (congrFun hb x).symm.trans ((congrArg p he).trans (congrFun hc y))
  have hij : i = j := by
    by_contra hne
    have hd := disjoint_openCell_of_ne (C := (univ : Set X)) (i := i) (j := j)
      (by simpa using hne)
    exact disjoint_left.mp hd ⟨x.val, h₁, ha⟩ ⟨y.val, h₂, rfl⟩
  subst j
  rw [← hX.source_eq n i] at h₁ h₂
  have hxy : x = y := Subtype.ext ((hX.map n i).injOn h₁ h₂ ha)
  subst y
  have : ContractibleSpace (Disk n) :=
    (convex_closedBall (0 : Fin n → ℝ) 1).contractibleSpace
      ⟨0, mem_closedBall_self zero_le_one⟩
  have : LocallyPathConnectedSpace (Disk n) :=
    Convex.locallyPathConnectedSpace _ (convex_closedBall _ _)
  exact ⟨rfl, (hp.existsUnique_continuousMap_lifts (diskMap i) x (b x) (congrFun hb x)).unique
    ⟨rfl, hb⟩ ⟨he.symm, hc⟩, rfl⟩

variable {Z : Type*} [TopologicalSpace Z]

/-- Paste a family of maps on the lifted cells to one on the preceding skeleton. -/
theorem glue_layer [CompactSpace X] (hp : IsCoveringMap p) (g : E → Z)
    (hg : ContinuousOn g (stage p n))
    (F : ∀ i : hX.cell n, ∀ b : C(Disk n, E), p ∘ b = diskMap i → C(Disk n, Z))
    (hf : ∀ i b hb (x : Rim n), F i b hb (rim x) = g (b (rim x))) :
    ∃ G : E → Z, ContinuousOn G (stage p (n + 1)) ∧ EqOn G g (stage p n) ∧
      ∀ i b hb (x : Disk n), G (b x) = F i b hb x := by
  classical
  have : CompactSpace (Disk n) := isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  have : ContractibleSpace (Disk n) :=
    (convex_closedBall (0 : Fin n → ℝ) 1).contractibleSpace
      ⟨0, mem_closedBall_self zero_le_one⟩
  have : LocallyPathConnectedSpace (Disk n) :=
    Convex.locallyPathConnectedSpace _ (convex_closedBall _ _)
  let R (e : E) (z : Z) := ∃ (i : hX.cell n) (b : C(Disk n, E)) (hb : p ∘ b = diskMap i)
    (x : Disk n), b x = e ∧ F i b hb x = z
  let G (e : E) := if h : ∃ z, R e z then h.choose else g e
  have h_old : EqOn G g (stage p n) := by
    intro e he
    dsimp [G]
    split
    · rename_i h
      obtain ⟨i, b, hb, x, rfl, hx⟩ := h.choose_spec
      have hs := rim_of_mem hb he
      exact hx.symm.trans (hf i b hb ⟨x.val, hs⟩)
    · rfl
  have h_new (i : hX.cell n) (b : C(Disk n, E)) (hb : p ∘ b = diskMap i)
      (x : Disk n) : G (b x) = F i b hb x := by
    have h : ∃ z, R (b x) z := ⟨_, i, b, hb, x, rfl, rfl⟩
    by_cases he : b x ∈ stage p n
    · rw [h_old he]
      have hs := rim_of_mem hb he
      exact (hf i b hb ⟨x.val, hs⟩).symm
    rw [show G (b x) = h.choose from dite_eq_left h]
    obtain ⟨j, c, hc, y, hy, hu⟩ := h.choose_spec
    obtain ⟨rfl, rfl, rfl⟩ := unique_inner hp hb hc he hy.symm
    exact hu.symm
  refine ⟨G, ?_, h_old, h_new⟩
  have := CWComplexes.cw_compact_finiteCells (X := X)
  have : Finite (hX.cell n) := RelCWComplex.FiniteType.finite_cell (C := (univ : Set X)) n
  unfold stage
  rw [Nat.cast_succ, ← skeletonLT_union_iUnion_closedCell_eq_skeletonLT_succ, preimage_union,
    preimage_iUnion]
  have hcls (i : hX.cell n) : IsClosed (p ⁻¹' closedCell (C := (univ : Set X)) n i) :=
    isClosed_closedCell.preimage hp.continuous
  refine (hg.congr h_old).union_of_isClosed
    ((locallyFinite_of_finite _).continuousOn_iUnion hcls ?_)
    ((skeletonLT (univ : Set X) n).closed.preimage hp.continuous)
    (isClosed_iUnion_of_finite hcls)
  intro i
  rw [← disk_range]
  exact continuousOn_lifts hp _ _ fun b hb ↦ (F i b hb).continuous.congr
    (fun x ↦ (h_new i b hb x).symm)

/-- A point of the next stage is either old or on some lifted disk. -/
theorem stage_cases (hp : IsCoveringMap p) {e : E} (he : e ∈ stage p (n + 1)) :
    e ∈ stage p n ∨ ∃ (i : hX.cell n) (b : C(Disk n, E)) (x : Disk n),
      p ∘ b = diskMap i ∧ b x = e := by
  have : ContractibleSpace (Disk n) :=
    (convex_closedBall (0 : Fin n → ℝ) 1).contractibleSpace
      ⟨0, mem_closedBall_self zero_le_one⟩
  have : LocallyPathConnectedSpace (Disk n) :=
    Convex.locallyPathConnectedSpace _ (convex_closedBall _ _)
  unfold stage at he
  rw [Nat.cast_succ, ← skeletonLT_union_iUnion_closedCell_eq_skeletonLT_succ] at he
  rcases he with he | he
  · exact Or.inl he
  obtain ⟨i, hi⟩ := mem_iUnion.mp he
  rw [← disk_range] at hi
  obtain ⟨x, hx⟩ := hi
  obtain ⟨b, ⟨h₁, h₂⟩, _⟩ := hp.existsUnique_continuousMap_lifts (diskMap i) x e hx.symm
  exact Or.inr ⟨i, b, x, h₂, h₁⟩

omit [TopologicalSpace E] in
/-- Compactness of the base suffices for a finite number of stages. -/
theorem stage_all [CompactSpace X] (p : E → X) : ∃ n, stage p n = univ := by
  have := CWComplexes.cw_compact_finiteCells (X := X)
  obtain ⟨N, hN⟩ := eventually_atTop.1
    (RelCWComplex.FiniteDimensional.eventually_isEmpty_cell (C := (univ : Set X)) (D := ∅))
  refine ⟨N, eq_univ_of_forall fun e ↦ ?_⟩
  have he : p e ∈ ⋃ m, ⋃ i, openCell (C := (univ : Set X)) m i := by
    rw [CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))]
    trivial
  obtain ⟨m, hm⟩ := mem_iUnion.mp he
  obtain ⟨i, hi⟩ := mem_iUnion.mp hm
  have hlt : m < N := lt_of_not_ge fun h ↦ (hN m h).false i
  change p e ∈ (skeletonLT (univ : Set X) N : Set X)
  rw [← CWComplex.iUnion_openCell_eq_skeletonLT]
  exact mem_iUnion.mpr ⟨m, mem_iUnion.mpr ⟨by exact_mod_cast hlt, mem_iUnion.mpr ⟨i, hi⟩⟩⟩

end TopologyByExample.AsphericalCW
