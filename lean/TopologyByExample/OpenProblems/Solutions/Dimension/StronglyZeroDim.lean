/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.Algebra.Nonarchimedean.Basic
public import Mathlib.Topology.Algebra.OpenSubgroup

/-!
# Strongly zero-dimensional spaces: retracts and nonarchimedean groups

A space is *strongly zero-dimensional* (`TopologyByExample.OpenProblems.StronglyZeroDimensional`)
if every finite cover by cozero sets has a finite clopen refinement. This file proves:

* `exists_clopen_refinement_of_antitone_setoid`: if a decreasing sequence of partitions into
  open classes is eventually finer than a finite open cover at every point, the cover has a
  refinement by finitely many pairwise disjoint clopen sets, one inside each member.
* `StronglyZeroDimensional.of_retract`: a retract of a strongly zero-dimensional space is
  strongly zero-dimensional.
* `stronglyZeroDimensional_of_isRFactorizableGroup`: an `ℝ`-factorizable nonarchimedean group
  (one whose identity has a neighbourhood base of open subgroups) is strongly zero-dimensional.
  Factor each function of a cozero cover through a second-countable group, pull back a countable
  neighbourhood base of the identity, shrink to open subgroups, and apply the first result to
  their left cosets.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.OpenProblems

namespace TopologyByExample.Dimension

universe u v

section Refinement

variable {X : Type u}

/-- If `s` is a decreasing sequence of equivalence relations on `X` whose classes are open, and
every point has, at some level, its class inside a member of the finite family `U`, then there are
pairwise disjoint clopen sets `V i ⊆ U i` covering `X`. -/
theorem exists_clopen_refinement_of_antitone_setoid [TopologicalSpace X] {k : ℕ}
    (U : Fin k → Set X) (s : ℕ → Setoid X) (hs : Antitone s)
    (hopen : ∀ n x, IsOpen {y | s n y x}) (hcov : ∀ x, ∃ n i, {y | s n y x} ⊆ U i) :
    ∃ V : Fin k → Set X, (∀ i, IsClopen (V i) ∧ V i ⊆ U i) ∧ (⋃ i, V i = univ) ∧
      Pairwise (fun i j => Disjoint (V i) (V j)) := by
  classical
  -- the least good level of a point, and its class at that level
  let N : X → ℕ := fun x => Nat.find (hcov x)
  let C : X → Set X := fun x => {y | s (N x) y x}
  have hNspec : ∀ x, ∃ i, C x ⊆ U i := fun x => Nat.find_spec (hcov x)
  have hmemC : ∀ x, x ∈ C x := fun x => (s (N x)).refl x
  -- points in the same class at level `N x` have the same class
  have key : ∀ x y, y ∈ C x → C y = C x := by
    intro x y hy
    have hy' : s (N x) y x := hy
    -- the classes of `x` and `y` at level `N x` coincide
    have hcl : ∀ n, s n y x → {z | s n z y} = {z | s n z x} := by
      intro n h
      ext z
      exact ⟨fun hz => (s n).trans hz h, fun hz => (s n).trans hz ((s n).symm h)⟩
    have h1 : N y ≤ N x := Nat.find_min' (hcov y) (by rw [hcl _ hy']; exact hNspec x)
    have hy'' : s (N y) y x := Setoid.le_def.1 (hs h1) hy'
    have h2 : N x ≤ N y :=
      Nat.find_min' (hcov x) (by rw [← hcl _ hy'']; exact hNspec y)
    have hN : N y = N x := le_antisymm h1 h2
    change {z | s (N y) z y} = {z | s (N x) z x}
    rw [hN]
    exact hcl _ hy'
  -- the least index of a member containing the class
  let V : Fin k → Set X := fun i => {x | C x ⊆ U i ∧ ∀ j < i, ¬ C x ⊆ U j}
  have hVsat : ∀ i x y, x ∈ V i → y ∈ C x → y ∈ V i := by
    intro i x y hx hy
    change C y ⊆ U i ∧ ∀ j < i, ¬ C y ⊆ U j
    rw [key x y hy]
    exact hx
  have hVopen : ∀ i, IsOpen (V i) := by
    intro i
    rw [isOpen_iff_mem_nhds]
    intro x hx
    exact Filter.mem_of_superset ((hopen (N x) x).mem_nhds (hmemC x))
      (fun y hy => hVsat i x y hx hy)
  have hVcov : ⋃ i, V i = univ := by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi, hmin⟩ := WellFounded.has_min wellFounded_lt {i | C x ⊆ U i} (hNspec x)
    exact mem_iUnion.2 ⟨i, hi, fun j hj hjU => hmin j hjU hj⟩
  have hVdisj : Pairwise (fun i j => Disjoint (V i) (V j)) := by
    intro i j hij
    rw [Set.disjoint_left]
    intro x hxi hxj
    rcases lt_or_gt_of_ne hij with h | h
    · exact hxj.2 i h hxi.1
    · exact hxi.2 j h hxj.1
  refine ⟨V, fun i => ⟨⟨?_, hVopen i⟩, fun x hx => hx.1 (hmemC x)⟩, hVcov, hVdisj⟩
  -- the complement of `V i` is the union of the other members
  have : (V i)ᶜ = ⋃ (j : Fin k) (_ : j ≠ i), V j := by
    ext x
    simp only [mem_compl_iff, mem_iUnion]
    constructor
    · intro hx
      obtain ⟨j, hj⟩ := mem_iUnion.1 (hVcov ▸ mem_univ x : x ∈ ⋃ i, V i)
      exact ⟨j, fun h => hx (h ▸ hj), hj⟩
    · rintro ⟨j, hji, hj⟩ hi
      exact Set.disjoint_left.1 (hVdisj hji) hj hi
  rw [← isOpen_compl_iff, this]
  exact isOpen_iUnion fun j => isOpen_iUnion fun _ => hVopen j

end Refinement

/-- A retract of a strongly zero-dimensional space is strongly zero-dimensional: if `r ∘ s = id`
with `s : Y → X` and `r : X → Y` continuous, and `X` is strongly zero-dimensional, so is `Y`. -/
theorem StronglyZeroDimensional.of_retract {X : Type u} {Y : Type v} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : StronglyZeroDimensional X) {s : Y → X} {r : X → Y}
    (hs : Continuous s) (hr : Continuous r) (hrs : ∀ y, r (s y) = y) :
    StronglyZeroDimensional Y := by
  intro k f hf
  obtain ⟨m, V, hV, hVcov⟩ := hX k (fun i => (f i).comp ⟨r, hr⟩) (by
    refine eq_univ_of_forall fun x => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hf ▸ mem_univ (r x) : r x ∈ ⋃ i, {y | f i y ≠ 0})
    exact mem_iUnion.2 ⟨i, hi⟩)
  refine ⟨m, fun j => s ⁻¹' V j, fun j => ⟨(hV j).1.preimage hs, ?_⟩, ?_⟩
  · obtain ⟨i, hi⟩ := (hV j).2
    refine ⟨i, fun y hy => ?_⟩
    have := hi hy
    simpa [hrs] using this
  · rw [← preimage_iUnion, hVcov, preimage_univ]

section Groups

variable {G : Type u} [Group G] [TopologicalSpace G]

/-- An `ℝ`-factorizable nonarchimedean group is strongly zero-dimensional. -/
theorem stronglyZeroDimensional_of_isRFactorizableGroup [NonarchimedeanGroup G]
    (hG : IsRFactorizableGroup G) : StronglyZeroDimensional G := by
  classical
  intro k f hf
  -- factor every function of the cover
  have hfac := fun i => hG (f i) (f i).continuous
  choose H _ _ π g hHtop _ hH2 hπ _ hg hfg using hfac
  -- countable neighbourhood bases of the identity in the factors
  have hbasis : ∀ i, ∃ W : ℕ → Set (H i), (𝓝 (1 : H i)).HasAntitoneBasis W := fun i =>
    (𝓝 (1 : H i)).exists_antitone_basis
  choose W hW using hbasis
  -- open subgroups of `G` inside the preimages
  have hO : ∀ i m, ∃ O : OpenSubgroup G, (O : Set G) ⊆ π i ⁻¹' W i m := by
    intro i m
    refine NonarchimedeanGroup.is_nonarchimedean _ ?_
    have : (π i) ⁻¹' W i m ∈ 𝓝 (1 : G) := by
      have h := (hπ i).tendsto (1 : G)
      rw [map_one] at h
      exact h ((hW i).mem m)
    exact this
  choose O hOsub using hO
  -- the decreasing chain of open subgroups
  let P : ℕ → Subgroup G := fun n => ⨅ (i : Fin k) (m : ℕ) (_ : m ≤ n), (O i m : Subgroup G)
  have hPle : ∀ n i m, m ≤ n → P n ≤ (O i m : Subgroup G) := fun n i m hm =>
    (iInf_le _ i).trans ((iInf_le _ m).trans (iInf_le _ hm))
  have hPanti : Antitone P := fun n n' hnn' =>
    le_iInf fun i => le_iInf fun m => le_iInf fun hm => hPle n' i m (hm.trans hnn')
  have hPopen : ∀ n, IsOpen (P n : Set G) := by
    intro n
    refine Subgroup.isOpen_of_mem_nhds _ (g := 1) ?_
    have : (⋂ (i : Fin k) (m ∈ Finset.range (n + 1)), (O i m : Set G)) ⊆ (P n : Set G) := by
      intro x hx
      simp only [mem_iInter, Finset.mem_range] at hx
      simp only [P, Subgroup.coe_iInf, mem_iInter, SetLike.mem_coe]
      intro i m hm
      exact hx i m (Nat.lt_succ_of_le hm)
    refine Filter.mem_of_superset ?_ this
    refine Filter.iInter_mem.2 fun i => (Filter.biInter_finset_mem _).2 fun m _ => ?_
    exact (O i m).isOpen.mem_nhds (O i m).one_mem
  -- the partitions into left cosets
  let s : ℕ → Setoid G := fun n => QuotientGroup.leftRel (P n)
  have hclass : ∀ n x, {y | s n y x} = (fun y => y⁻¹ * x) ⁻¹' (P n : Set G) := by
    intro n x
    ext y
    simp only [mem_ofPred_eq, mem_preimage, SetLike.mem_coe]
    exact QuotientGroup.leftRel_apply
  obtain ⟨V, hV, hVcov, -⟩ := exists_clopen_refinement_of_antitone_setoid
    (fun i => {x | f i x ≠ 0}) s
    (fun n n' h => Setoid.le_def.2 fun {x y} hxy => by
      change (QuotientGroup.leftRel (P n')) x y at hxy
      change (QuotientGroup.leftRel (P n)) x y
      rw [QuotientGroup.leftRel_apply] at hxy ⊢
      exact hPanti h hxy)
    (fun n x => by
      rw [hclass]
      exact (hPopen n).preimage (by fun_prop))
    (by
      intro x
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hf ▸ mem_univ x : x ∈ ⋃ i, {x | f i x ≠ 0})
      -- a neighbourhood of `π i x` on which `g i` does not vanish
      have hgx : g i (π i x) ≠ 0 := by rw [← hfg]; exact hi
      have hnhds : {h : H i | g i h ≠ 0} ∈ 𝓝 (π i x) :=
        (isOpen_ne_fun (hg i) continuous_const).mem_nhds hgx
      have hnhds1 : (fun h => π i x * h) ⁻¹' {h : H i | g i h ≠ 0} ∈ 𝓝 (1 : H i) := by
        have hc : Continuous (fun h : H i => π i x * h) := by fun_prop
        have := hc.tendsto 1
        simp only [mul_one] at this
        exact this hnhds
      obtain ⟨m, hm⟩ := (hW i).mem_iff.1 hnhds1
      refine ⟨m, i, fun y hy => ?_⟩
      rw [hclass] at hy
      -- `y = x * p⁻¹` with `p = y⁻¹ * x ∈ P m`
      have hp : y⁻¹ * x ∈ (O i m : Set G) := hPle m i m le_rfl hy
      have hp' : x⁻¹ * y ∈ (O i m : Set G) := by
        have := (O i m).inv_mem hp
        simpa using this
      have hw : π i (x⁻¹ * y) ∈ W i m := hOsub i m hp'
      have := hm hw
      simp only [mem_preimage, mem_ofPred_eq, map_mul, map_inv, mul_inv_cancel_left] at this
      simp only [mem_ofPred_eq, hfg]
      exact this)
  exact ⟨k, V, fun i => ⟨(hV i).1, i, (hV i).2⟩, hVcov⟩

end Groups

end TopologyByExample.Dimension
