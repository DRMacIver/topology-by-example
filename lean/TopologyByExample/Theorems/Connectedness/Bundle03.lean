/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.UniformSpace.HeineCantor
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle03`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ScatteredZeroDimensional
section _Consolidated_001

/-!
# Zero-dimensionality of scattered metric spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology Metric TopologicalSpace
namespace TopologyByExample

/-- A uniformly separated set in a metric space is closed. -/
theorem isClosed_of_dist_lower_bound {X : Type*} [MetricSpace X] {s : Set X}
    {δ : ℝ} (hδ : 0 < δ) (hsep : s.Pairwise fun x y ↦ δ ≤ dist x y) : IsClosed s := by
  rw [isClosed_iff_derivedSet_subset]
  intro z hz
  exfalso
  have hz' := accPt_iff_nhds.mp hz
  obtain ⟨y, ⟨hyball, hys⟩, hyz⟩ := hz' (ball z (δ / 3)) (ball_mem_nhds z (by positivity))
  have hpos : 0 < min (δ / 3) (dist y z) := lt_min (by positivity) (dist_pos.mpr hyz)
  obtain ⟨w, ⟨hwball, hws⟩, _⟩ := hz' (ball z _) (ball_mem_nhds z hpos)
  change dist w z < min (δ / 3) (dist y z) at hwball
  have hwy : w ≠ y := by
    intro he
    have := lt_of_lt_of_le hwball (min_le_right _ _)
    simp [he] at this
  have hbound := hsep hws hys hwy
  have hwsmall := lt_of_lt_of_le hwball (min_le_left _ _)
  have htri := dist_triangle w z y
  rw [dist_comm z y] at htri
  change dist y z < δ / 3 at hyball
  linarith

/-- A scattered metric space is covered by countably many sets all of whose subsets are closed. -/
theorem exists_closed_discrete_cover_of_scatteredSpace {X : Type*} [MetricSpace X]
    [ScatteredSpace X] : ∃ D : ℕ → Set X,
      (∀ n, ∀ s ⊆ D n, IsClosed s) ∧ ⋃ n, D n = univ := by
  classical
  obtain ⟨r, hr, ε, hε, hlocal⟩ := exists_wellFounded_metric_neighbourhoods (X := X)
  let D : ℕ → Set X := fun n ↦ {x | 1 / (n + 1 : ℝ) ≤ ε x}
  refine ⟨D, ?_, ?_⟩
  · intro n s hs
    apply isClosed_of_dist_lower_bound (δ := 1 / (n + 1 : ℝ)) (by positivity)
    intro x hx y hy hxy
    by_contra hdist
    have hd : dist x y < 1 / (n + 1 : ℝ) := lt_of_not_ge hdist
    have hxy' : r x y := hlocal y x hxy (lt_of_lt_of_le hd (hs hy))
    have hyx' : r y x := hlocal x y hxy.symm (by
      rw [dist_comm]
      exact lt_of_lt_of_le hd (hs hx))
    exact hr.asymmetric x y hxy' hyx'
  · apply eq_univ_of_forall
    intro x
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (hε x)
    exact mem_iUnion.mpr ⟨n, hn.le⟩

private structure ClosedDisjointPair (X : Type*) [TopologicalSpace X] where
  left : Set X
  right : Set X
  closed_left : IsClosed left
  closed_right : IsClosed right
  disjoint : Disjoint left right

private theorem extend_closed_pair {X : Type*} [TopologicalSpace X] [NormalSpace X]
    (p : ClosedDisjointPair X) (D : Set X) (hD : ∀ s ⊆ D, IsClosed s) :
    ∃ q : ClosedDisjointPair X, p.left ⊆ interior q.left ∧
      p.right ⊆ interior q.right ∧ D ⊆ interior q.left ∪ interior q.right := by
  let L := p.left ∪ (D \ p.right)
  have hL : IsClosed L := p.closed_left.union (hD _ sdiff_subset)
  have hdis : Disjoint L p.right := by
    simp only [L, disjoint_union_left]
    exact ⟨p.disjoint, disjoint_sdiff_left⟩
  obtain ⟨U, V, hU, hV, hLU, hRV, hUV⟩ := normal_separation hL p.closed_right hdis
  obtain ⟨U', hU', hLU', hU'U⟩ := normal_exists_closure_subset hL hU hLU
  obtain ⟨V', hV', hRV', hV'V⟩ := normal_exists_closure_subset p.closed_right hV hRV
  refine ⟨⟨closure U', closure V', isClosed_closure, isClosed_closure,
    hUV.mono hU'U hV'V⟩, ?_, ?_, ?_⟩
  · exact subset_union_left.trans (hLU'.trans hU'.subset_interior_closure)
  · exact hRV'.trans hV'.subset_interior_closure
  · intro x hx
    by_cases hr : x ∈ p.right
    · exact Or.inr (hV'.subset_interior_closure (hRV' hr))
    · exact Or.inl (hU'.subset_interior_closure (hLU' (Or.inr ⟨hx, hr⟩)))

/-- A normal space covered by countably many closed discrete sets separates closed sets
by clopen sets. -/
theorem exists_isClopen_separator_of_closed_discrete_cover {X : Type*}
    [TopologicalSpace X] [NormalSpace X] (D : ℕ → Set X)
    (hD : ∀ n, ∀ s ⊆ D n, IsClosed s) (hcover : ⋃ n, D n = univ)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  choose next hnext using fun (n : ℕ) (p : ClosedDisjointPair X) ↦
    extend_closed_pair p (D n) (hD n)
  let S : ℕ → ClosedDisjointPair X := Nat.rec ⟨A, B, hA, hB, hAB⟩ next
  have hstep (n : ℕ) : (S n).left ⊆ interior (S (n + 1)).left ∧
      (S n).right ⊆ interior (S (n + 1)).right ∧
      D n ⊆ interior (S (n + 1)).left ∪ interior (S (n + 1)).right := hnext n (S n)
  have hmonoL : Monotone (fun n ↦ (S n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).1.trans interior_subset
  have hmonoR : Monotone (fun n ↦ (S n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).2.1.trans interior_subset
  let U := ⋃ n, interior (S n).left
  let V := ⋃ n, interior (S n).right
  have hUV : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
    obtain ⟨m, hm⟩ := mem_iUnion.mp hxV
    exact (S (max n m)).disjoint.le_bot
      ⟨hmonoL (le_max_left _ _) (interior_subset hn),
        hmonoR (le_max_right _ _) (interior_subset hm)⟩
  have hfull : U ∪ V = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ n, D n := hcover.symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    rcases (hstep n).2.2 hn with h | h
    · exact Or.inl (mem_iUnion.mpr ⟨n + 1, h⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨n + 1, h⟩)
  have hcomp : Uᶜ = V := by
    ext x
    have hf : x ∈ U ∪ V := hfull.symm ▸ mem_univ x
    exact ⟨fun hx ↦ hf.resolve_left hx, fun hx hxu ↦ hUV.le_bot ⟨hxu, hx⟩⟩
  have hBU : B ⊆ V := fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).2.1 hx⟩
  refine ⟨U, ⟨?_, isOpen_iUnion fun _ ↦ isOpen_interior⟩, ?_, hUV.mono_right hBU⟩
  · rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun _ ↦ isOpen_interior
  · exact fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).1 hx⟩

/-- A scattered metrizable space has a basis of clopen sets. -/
theorem zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace {X : Type*}
    [TopologicalSpace X] [MetrizableSpace X] [ScatteredSpace X] : ZeroDimensionalSpace X := by
  let := metrizableSpaceMetric X
  obtain ⟨D, hD, hcover⟩ := exists_closed_discrete_cover_of_scatteredSpace (X := X)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  intro x U hx hU
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_separator_of_closed_discrete_cover
    D hD hcover isClosed_singleton hU.isClosed_compl
    (by simpa using hx : Disjoint ({x} : Set X) Uᶜ)
  exact ⟨V, hV, hxV (mem_singleton x), fun y hy ↦ by
    by_contra hyU
    exact hVU.le_bot ⟨hy, hyU⟩⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.SierpinskiContinuum
section _Consolidated_002

/-!
# Sierpiński's theorem on countable closed partitions of continua

*Sierpiński's theorem* (1918): a compact connected Hausdorff space is not the union of countably
many pairwise disjoint nonempty closed sets, unless there is only one of them. In particular the
unit interval is not such a union.

We prove it for a compact preconnected subset of a Hausdorff space, in the form: if such a set is
covered by countably many pairwise disjoint closed sets, then it meets at most one of them.

The proof is the classical nested-continua argument. The *boundary bumping* lemma says that if
`D` is a compact preconnected set and `U` an open set meeting `D`, then the connected component
of a point `x ∈ D \ U` in `D \ U` meets the closure of `U`. With it, a compact preconnected set
meeting two of the pieces and any given piece `F k` contain a compact preconnected subset that
misses `F k` and still meets two of the pieces. Enumerating the pieces gives a decreasing
sequence of nonempty compact sets, the `n`-th missing the `n`-th piece; a point of their
intersection lies in no piece, a contradiction.

As a consequence, every continuous map from a compact preconnected Hausdorff space (for example
the unit interval) to a countable T₁ space is constant, since its fibres are countably many
pairwise disjoint closed sets covering the domain. So a countable T₁ space has only constant
paths: its path components are points, and it is not path connected unless it has at most one
point. (The application to the cofinite topology on `ℕ` is in
`TopologyByExample.Spaces.CofiniteNat`.)

## Main statements

* `IsPreconnected.subsingleton_setOf_inter_nonempty`: a compact preconnected subset of a
  Hausdorff space covered by countably many pairwise disjoint closed sets meets at most one of
  them (Sierpiński's theorem).
* `PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ`: the same for the whole
  space.
* `PreconnectedSpace.constant_of_countable`: a continuous map from a compact preconnected
  Hausdorff space to a countable T₁ space is constant.
* `Joined.eq_of_countable`, `pathComponent_eq_singleton_of_countable`,
  `not_pathConnectedSpace_of_countable`: in a countable T₁ space only equal points are joined by a
  path, path components are points, and the space is not path connected if it is nontrivial.

## References

* W. Sierpiński, *Un théorème sur les ensembles fermés*, Bull. Int. Acad. Sci. Cracovie (1918),
  49–51.
* S. Willard, *General Topology*, Exercise 28E.

## Tags

Sierpiński's theorem, continuum, countable partition, closed sets, boundary bumping,
path connected, countable space

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function

variable {X : Type*} [TopologicalSpace X]

/-- *Boundary bumping*: if `D` is a compact preconnected subset of a Hausdorff space and `U` is an
open set meeting `D`, then the connected component in `D \ U` of any point of `D \ U` meets the
closure of `U`. -/
theorem connectedComponentIn_diff_inter_closure_nonempty [T2Space X]
    {D U : Set X} (hDc : IsPreconnected D) (hD : IsCompact D) (hU : IsOpen U)
    (hDU : (D ∩ U).Nonempty) {x : X} (hx : x ∈ D \ U) :
    (connectedComponentIn (D \ U) x ∩ closure U).Nonempty := by
  by_contra hK
  rw [not_nonempty_iff_eq_empty] at hK
  have : CompactSpace (D \ U : Set X) := isCompact_iff_compactSpace.1 (hD.diff hU)
  set T : Set (D \ U : Set X) := (↑) ⁻¹' closure U
  have hT : IsClosed T := isClosed_closure.preimage continuous_subtypeVal
  -- The component of `x` in `D \ U` is the intersection of the clopen sets containing it, so
  -- finitely many of them already miss the compact set `T`.
  let ι := {s : Set (D \ U : Set X) // IsClopen s ∧ ⟨x, hx⟩ ∈ s}
  have h : Disjoint T (⋂ s : ι, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen, Set.disjoint_left]
    intro z hzT hzK
    have hz : (z : X) ∈ connectedComponentIn (D \ U) x := by
      rw [connectedComponentIn_eq_image hx]
      exact mem_image_of_mem _ hzK
    exact (eq_empty_iff_forall_notMem.1 hK) z ⟨hz, hzT⟩
  obtain ⟨u, hu⟩ := hT.isCompact.elim_finite_subfamily_closed (fun s : ι ↦ s.val)
    (fun s ↦ s.property.1.1) h
  set W : Set (D \ U : Set X) := ⋂ i ∈ u, i.val
  have hW : IsClopen W := isClopen_biInter_finset fun i _ ↦ i.property.1
  have hxW : (⟨x, hx⟩ : (D \ U : Set X)) ∈ W := mem_iInter₂.2 fun i _ ↦ i.property.2
  have hWT : ∀ z ∈ W, (z : X) ∉ closure U := fun z hzW hzT ↦ hu.notMem_of_mem_left hzT hzW
  obtain ⟨O, hO, hOW⟩ := isOpen_induced_iff.1 hW.isOpen
  have hWc : IsClosed (((↑) : (D \ U : Set X) → X) '' W) :=
    (hW.isClosed.isCompact.image continuous_subtypeVal).isClosed
  -- The image of `W` is relatively clopen in `D`, so it is all of `D`; but `D` meets `U`.
  have hcov : D ⊆ O \ closure U ∪ (((↑) : (D \ U : Set X) → X) '' W)ᶜ := by
    intro z hzD
    by_cases hz : z ∈ ((↑) : (D \ U : Set X) → X) '' W
    · obtain ⟨w, hwW, rfl⟩ := hz
      refine Or.inl ⟨?_, hWT w hwW⟩
      rwa [← hOW] at hwW
    · exact Or.inr hz
  have hdisj : D ∩ ((O \ closure U) ∩ (((↑) : (D \ U : Set X) → X) '' W)ᶜ) = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    rintro z ⟨hzD, ⟨hzO, hzU⟩, hzW⟩
    have hzDU : z ∈ D \ U := ⟨hzD, fun h ↦ hzU (subset_closure h)⟩
    refine hzW ⟨⟨z, hzDU⟩, ?_, rfl⟩
    rwa [← hOW]
  rcases isPreconnected_iff_subset_of_disjoint.1 hDc _ _ (hO.sdiff isClosed_closure)
      hWc.isOpen_compl hcov hdisj with hDO | hDW
  · obtain ⟨z, hzD, hzU⟩ := hDU
    exact (hDO hzD).2 (subset_closure hzU)
  · exact hDW hx.1 (mem_image_of_mem _ hxW)

section Sierpinski

variable [T2Space X] {ι : Type*} {F : ι → Set X}

/-- The inductive step of Sierpiński's theorem: a compact preconnected set covered by pairwise
disjoint closed sets and meeting two of them contains, for any index `k`, a compact preconnected
subset that misses `F k` and still meets two of them. -/
private lemma exists_subset_disjoint (hF : ∀ i, IsClosed (F i)) (hd : Pairwise (Disjoint on F))
    {D : Set X} (hDc : IsPreconnected D) (hD : IsCompact D) (hDF : D ⊆ ⋃ i, F i) {i j : ι}
    (hij : i ≠ j) (hi : (D ∩ F i).Nonempty) (hj : (D ∩ F j).Nonempty) (k : ι) :
    ∃ E ⊆ D, IsPreconnected E ∧ IsCompact E ∧ Disjoint E (F k) ∧
      ∃ i j, i ≠ j ∧ (E ∩ F i).Nonempty ∧ (E ∩ F j).Nonempty := by
  by_cases hk : (D ∩ F k).Nonempty
  swap
  · refine ⟨D, subset_rfl, hDc, hD, ?_, i, j, hij, hi, hj⟩
    rw [Set.disjoint_iff_inter_eq_empty]
    exact not_nonempty_iff_eq_empty.1 hk
  -- Some piece `F m` other than `F k` meets `D`.
  obtain ⟨m, hmk, hm⟩ : ∃ m, m ≠ k ∧ (D ∩ F m).Nonempty := by
    by_cases hik : i = k
    · exact ⟨j, hik ▸ hij.symm, hj⟩
    · exact ⟨i, hik, hi⟩
  obtain ⟨U, V, hU, hV, hkU, hmV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
    (hD.inter_right (hF k)) (hD.inter_right (hF m))
    ((hd hmk.symm).mono inter_subset_right inter_subset_right)
  obtain ⟨x, hxD, hxm⟩ := hm
  have hxU : x ∉ U := fun h ↦ hUV.notMem_of_mem_left h (hmV ⟨hxD, hxm⟩)
  have hx : x ∈ D \ U := ⟨hxD, hxU⟩
  obtain ⟨y, hyE, hyU⟩ := connectedComponentIn_diff_inter_closure_nonempty hDc hD hU
    (hk.mono (subset_inter inter_subset_left hkU)) hx
  set E := connectedComponentIn (D \ U) x
  have hED : E ⊆ D \ U := connectedComponentIn_subset _ _
  have hEc : IsClosed E := by
    refine closure_subset_iff_isClosed.1 <|
      isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
        (subset_closure (mem_connectedComponentIn hx)) ?_
    exact closure_minimal hED (hD.isClosed.inter hU.isClosed_compl)
  obtain ⟨l, hl⟩ := mem_iUnion.1 (hDF (hED hyE).1)
  have hlm : l ≠ m := by
    rintro rfl
    exact (hUV.closure_left hV).notMem_of_mem_left hyU (hmV ⟨(hED hyE).1, hl⟩)
  refine ⟨E, hED.trans sdiff_subset, isPreconnected_connectedComponentIn,
    hD.of_isClosed_subset hEc (hED.trans sdiff_subset), ?_, l, m, hlm, ⟨y, hyE, hl⟩,
    ⟨x, mem_connectedComponentIn hx, hxm⟩⟩
  rw [Set.disjoint_left]
  intro z hzE hzk
  exact (hED hzE).2 (hkU ⟨(hED hzE).1, hzk⟩)

/-- **Sierpiński's theorem.** If a compact preconnected subset `C` of a Hausdorff space is covered
by countably many pairwise disjoint closed sets, then it meets at most one of them. -/
theorem IsPreconnected.subsingleton_setOf_inter_nonempty [Countable ι]
    (hF : ∀ i, IsClosed (F i)) (hd : Pairwise (Disjoint on F)) {C : Set X}
    (hCc : IsPreconnected C) (hC : IsCompact C) (hCF : C ⊆ ⋃ i, F i) :
    {i | (C ∩ F i).Nonempty}.Subsingleton := by
  intro i hi j hj
  by_contra hij
  have : Nonempty ι := ⟨i⟩
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  -- The compact preconnected subsets of `C` that meet two of the pieces.
  let P : Set X → Prop := fun E ↦ E ⊆ C ∧ IsPreconnected E ∧ IsCompact E ∧
    ∃ i j, i ≠ j ∧ (E ∩ F i).Nonempty ∧ (E ∩ F j).Nonempty
  have step (E : {E // P E}) (n : ℕ) : ∃ E' : {E // P E}, E'.val ⊆ E.val ∧
      Disjoint E'.val (F (e n)) := by
    obtain ⟨hEC, hEc, hE, i, j, hij, hi, hj⟩ := E.property
    obtain ⟨E', hE'E, hE'c, hE', hE'n, h'⟩ :=
      exists_subset_disjoint hF hd hEc hE (hEC.trans hCF) hij hi hj (e n)
    exact ⟨⟨E', hE'E.trans hEC, hE'c, hE', h'⟩, hE'E, hE'n⟩
  choose g hg using step
  let s : ℕ → {E // P E} := fun n ↦
    Nat.rec ⟨C, subset_rfl, hCc, hC, i, j, hij, hi, hj⟩ (fun n E ↦ g E n) n
  have hs (n : ℕ) : s (n + 1) = g (s n) n := rfl
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (s n).val) (fun n ↦ (hs n).symm ▸ (hg (s n) n).1)
    (fun n ↦ by
      obtain ⟨-, -, -, i, -, -, hi, -⟩ := (s n).property
      exact hi.mono inter_subset_left)
    hC (fun n ↦ (s n).property.2.2.1.isClosed)
  rw [mem_iInter] at hp
  obtain ⟨k, hk⟩ := mem_iUnion.1 (hCF ((s 0).property.1 (hp 0)))
  obtain ⟨n, rfl⟩ := he k
  have hpn := hp (n + 1)
  rw [hs] at hpn
  exact (hg (s n) n).2.notMem_of_mem_left hpn hk

/-- **Sierpiński's theorem** for spaces: if a compact preconnected Hausdorff space is the union of
countably many pairwise disjoint closed sets, then at most one of them is nonempty. -/
theorem PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ [PreconnectedSpace X]
    [CompactSpace X] [Countable ι] (hF : ∀ i, IsClosed (F i)) (hd : Pairwise (Disjoint on F))
    (hFU : ⋃ i, F i = univ) : {i | (F i).Nonempty}.Subsingleton := by
  simpa using isPreconnected_univ.subsingleton_setOf_inter_nonempty hF hd isCompact_univ hFU.ge

end Sierpinski


section Countable

variable {Y : Type*} [TopologicalSpace Y] [T1Space Y] [Countable Y]

/-- A continuous map from a compact preconnected Hausdorff space to a countable T₁ space is
constant: its fibres are countably many pairwise disjoint closed sets covering the domain. -/
theorem PreconnectedSpace.constant_of_countable [T2Space X] [CompactSpace X]
    (hp : PreconnectedSpace X) {f : X → Y} (hf : Continuous f) {x y : X} : f x = f y :=
  PreconnectedSpace.subsingleton_setOf_nonempty_of_iUnion_eq_univ (F := fun z : Y ↦ f ⁻¹' {z})
    (fun _ ↦ isClosed_singleton.preimage hf)
    (fun _ _ hab ↦ (disjoint_singleton.2 hab).preimage f) (by ext; simp)
    ⟨x, mem_singleton _⟩ ⟨y, mem_singleton _⟩

/-- In a countable T₁ space every path is constant. -/
theorem Path.eq_of_countable {x y : Y} (γ : Path x y) (s t : unitInterval) : γ s = γ t :=
  PreconnectedSpace.constant_of_countable inferInstance γ.continuous

/-- In a countable T₁ space two points joined by a path are equal. -/
theorem Joined.eq_of_countable {x y : Y} (h : Joined x y) : x = y := by
  simpa using h.somePath.eq_of_countable 0 1

/-- In a countable T₁ space the path component of a point is that point alone. -/
theorem pathComponent_eq_singleton_of_countable (x : Y) : pathComponent x = {x} := by
  ext y
  rw [mem_pathComponent_iff, mem_singleton_iff]
  exact ⟨fun h ↦ h.eq_of_countable.symm, fun h ↦ h ▸ Joined.refl x⟩

/-- A countable T₁ space with at least two points is not path connected. -/
theorem not_pathConnectedSpace_of_countable [Nontrivial Y] : ¬PathConnectedSpace Y := fun h ↦ by
  obtain ⟨x, y, hxy⟩ := exists_pair_ne Y
  exact hxy (h.joined x y).eq_of_countable

end Countable


end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SigmaCompactZeroDimensional
section _Consolidated_003

/-!
# Zero-dimensionality from a countable compact cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.SigmaCompactSeparation

private structure ClosedDisjointPair (X : Type*) [TopologicalSpace X] where
  left : Set X
  right : Set X
  closed_left : IsClosed left
  closed_right : IsClosed right
  disjoint : Disjoint left right

private theorem extend_closed_pair {X : Type*} [TopologicalSpace X] [NormalSpace X]
    [T2Space X] [TotallyDisconnectedSpace X]
    (p : ClosedDisjointPair X) (D : Set X) (hD : IsCompact D) :
    ∃ q : ClosedDisjointPair X, p.left ⊆ interior q.left ∧
      p.right ⊆ interior q.right ∧ D ⊆ interior q.left ∪ interior q.right := by
  have : CompactSpace D := isCompact_iff_compactSpace.mp hD
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_of_closed_subset_open (X := D)
    (p.closed_left.preimage continuous_subtypeVal)
    (p.closed_right.preimage continuous_subtypeVal).isOpen_compl
    (fun y hy hz ↦ p.disjoint.le_bot ⟨hy, hz⟩)
  let L := p.left ∪ (Subtype.val '' C)
  let R := p.right ∪ (Subtype.val '' Cᶜ)
  have hL : IsClosed L := p.closed_left.union
    (hC.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hR : IsClosed R := p.closed_right.union
    (hC.compl.isClosed.isCompact.image continuous_subtypeVal).isClosed
  have hdis : Disjoint L R := by
    apply disjoint_left.mpr
    intro x hx hy
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact p.disjoint.le_bot ⟨hx, hy⟩
    · obtain ⟨y, hy, rfl⟩ := hy
      exact hy (hAC hx)
    · obtain ⟨y, hx, rfl⟩ := hx
      exact hCB hx hy
    · obtain ⟨y, hCy, hye⟩ := hx
      obtain ⟨z, hz, hze⟩ := hy
      exact hz ((Subtype.ext (hye.trans hze.symm)) ▸ hCy)
  obtain ⟨U, V, hU, hV, hLU, hRV, hUV⟩ := normal_separation hL hR hdis
  obtain ⟨U', hU', hLU', hU'U⟩ := normal_exists_closure_subset hL hU hLU
  obtain ⟨V', hV', hRV', hV'V⟩ := normal_exists_closure_subset hR hV hRV
  refine ⟨⟨closure U', closure V', isClosed_closure, isClosed_closure,
    hUV.mono hU'U hV'V⟩, ?_, ?_, ?_⟩
  · exact subset_union_left.trans (hLU'.trans hU'.subset_interior_closure)
  · exact subset_union_left.trans (hRV'.trans hV'.subset_interior_closure)
  · intro x hx
    by_cases hxc : (⟨x, hx⟩ : D) ∈ C
    · exact Or.inl (hU'.subset_interior_closure (hLU' (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩)))
    · exact Or.inr (hV'.subset_interior_closure (hRV' (Or.inr ⟨⟨x, hx⟩, hxc, rfl⟩)))

/-- A normal Hausdorff totally disconnected space with a compact cover indexed by the
natural numbers separates disjoint closed sets by clopen sets. -/
theorem exists_isClopen_separator_of_compact_cover {X : Type*}
    [TopologicalSpace X] [NormalSpace X] [T2Space X] [TotallyDisconnectedSpace X]
    (D : ℕ → Set X) (hD : ∀ n, IsCompact (D n)) (hcover : ⋃ n, D n = univ)
    {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    ∃ U : Set X, IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  choose next hnext using fun (n : ℕ) (p : ClosedDisjointPair X) ↦
    extend_closed_pair p (D n) (hD n)
  let S : ℕ → ClosedDisjointPair X := Nat.rec ⟨A, B, hA, hB, hAB⟩ next
  have hstep (n : ℕ) : (S n).left ⊆ interior (S (n + 1)).left ∧
      (S n).right ⊆ interior (S (n + 1)).right ∧
      D n ⊆ interior (S (n + 1)).left ∪ interior (S (n + 1)).right := hnext n (S n)
  have hmonoL : Monotone (fun n ↦ (S n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).1.trans interior_subset
  have hmonoR : Monotone (fun n ↦ (S n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hstep n).2.1.trans interior_subset
  let U := ⋃ n, interior (S n).left
  let V := ⋃ n, interior (S n).right
  have hUV : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hxU hxV
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxU
    obtain ⟨m, hm⟩ := mem_iUnion.mp hxV
    exact (S (max n m)).disjoint.le_bot
      ⟨hmonoL (le_max_left _ _) (interior_subset hn),
        hmonoR (le_max_right _ _) (interior_subset hm)⟩
  have hfull : U ∪ V = univ := by
    apply eq_univ_of_forall
    intro x
    have hx : x ∈ ⋃ n, D n := hcover.symm ▸ mem_univ x
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    rcases (hstep n).2.2 hn with h | h
    · exact Or.inl (mem_iUnion.mpr ⟨n + 1, h⟩)
    · exact Or.inr (mem_iUnion.mpr ⟨n + 1, h⟩)
  have hcomp : Uᶜ = V := by
    ext x
    have hf : x ∈ U ∪ V := hfull.symm ▸ mem_univ x
    exact ⟨fun hx ↦ hf.resolve_left hx, fun hx hxu ↦ hUV.le_bot ⟨hxu, hx⟩⟩
  have hBU : B ⊆ V := fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).2.1 hx⟩
  refine ⟨U, ⟨?_, isOpen_iUnion fun _ ↦ isOpen_interior⟩, ?_, hUV.mono_right hBU⟩
  · rw [← isOpen_compl_iff, hcomp]
    exact isOpen_iUnion fun _ ↦ isOpen_interior
  · exact fun x hx ↦ mem_iUnion.mpr ⟨1, (hstep 0).1 hx⟩

/-- A normal Hausdorff sigma-compact totally disconnected space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_sigmaCompactSpace {X : Type*}
    [TopologicalSpace X] [NormalSpace X] [T2Space X] [TotallyDisconnectedSpace X]
    [SigmaCompactSpace X] : ZeroDimensionalSpace X := by
  obtain ⟨D, hD, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ IsClopen.isOpen h)
  intro x U hx hU
  obtain ⟨V, hV, hxV, hVU⟩ := exists_isClopen_separator_of_compact_cover
    D hD hcover isClosed_singleton hU.isClosed_compl
    (by simpa using hx : Disjoint ({x} : Set X) Uᶜ)
  exact ⟨V, hV, hxV (mem_singleton x), fun y hy ↦ by
    by_contra hyU
    exact hVU.le_bot ⟨hy, hyU⟩⟩

end TopologyByExample.SigmaCompactSeparation

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CountableClopenSeparation
section _Consolidated_004

/-!
# Clopen separation in countable locally compact spaces

A countable locally compact zero-dimensional Hausdorff space separates a closed
set from a disjoint closed set by a clopen set. The same argument inside an open
subspace gives a relatively clopen separator. These are applications of the
sigma-compact separation theorem, with normality obtained from paracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

/-- Countable locally compact Hausdorff spaces are collectionwise normal. -/
theorem collectionwiseNormalSpace_of_countable_locallyCompact {X : Type*}
    [TopologicalSpace X] [Countable X] [T2Space X] [WeaklyLocallyCompactSpace X] :
    CollectionwiseNormalSpace X := by
  let := sigmaCompactSpace_of_countable (X := X)
  exact collectionwiseNormalSpace_of_paracompactSpace

/-- A closed subset of an open set in a countable locally compact zero-dimensional
    Hausdorff space is contained in a clopen subset of that open set. -/
theorem exists_clopen_separator_of_countable_locallyCompact {X : Type*}
    [TopologicalSpace X] [Countable X] [T2Space X] [WeaklyLocallyCompactSpace X]
    [ZeroDimensionalSpace X] {A U : Set X} (hA : IsClosed A) (hU : IsOpen U)
    (hAU : A ⊆ U) : ∃ Z, IsClopen Z ∧ A ⊆ Z ∧ Z ⊆ U := by
  let := sigmaCompactSpace_of_countable (X := X)
  let := collectionwiseNormalSpace_of_countable_locallyCompact (X := X)
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  obtain ⟨Z, hZ, hAZ, hZU⟩ :=
    SigmaCompactSeparation.exists_isClopen_separator_of_compact_cover K hK hcover
      hA hU.isClosed_compl (disjoint_left.2 (fun x hx hn ↦ hn (hAU hx)))
  exact ⟨Z, hZ, hAZ, fun x hx ↦ by by_contra hn; exact disjoint_left.1 hZU hx hn⟩

/-- The relative version gives an open separator whose complement is open within
    the specified open subspace. -/
theorem exists_relatively_clopen_separator_of_countable_locallyCompact {X : Type*}
    [TopologicalSpace X] [Countable X] [T2Space X] [WeaklyLocallyCompactSpace X]
    [ZeroDimensionalSpace X] {A H U : Set X} (hH : IsOpen H) (hU : IsOpen U)
    (hA : IsClosed ((Subtype.val : H → X) ⁻¹' A)) (hAH : A ⊆ H) (hAU : A ⊆ U) :
    ∃ W, IsOpen W ∧ A ⊆ W ∧ W ⊆ H ∩ U ∧ IsOpen (H \ W) := by
  let : LocallyCompactSpace H := hH.isOpenEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨Z, hZ, hAZ, hZU⟩ := exists_clopen_separator_of_countable_locallyCompact
    hA (hU.preimage continuous_subtypeVal) (fun x hx ↦ hAU hx)
  refine ⟨Subtype.val '' Z, hH.isOpenEmbedding_subtypeVal.isOpenMap Z hZ.isOpen, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨⟨x, hAH hx⟩, hAZ hx, rfl⟩
  · rintro _ ⟨x, hx, rfl⟩
    exact ⟨x.property, hZU hx⟩
  · have he : H \ (Subtype.val '' Z) = Subtype.val '' Zᶜ := by
      ext x
      constructor
      · rintro ⟨hxH, hxZ⟩
        exact ⟨⟨x, hxH⟩, fun hz ↦ hxZ ⟨⟨x, hxH⟩, hz, rfl⟩, rfl⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨x.property, fun h ↦ hx (Subtype.val_injective.mem_set_image.1 h)⟩
    rw [he]
    exact hH.isOpenEmbedding_subtypeVal.isOpenMap Zᶜ hZ.compl.isOpen

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CountableClopenEnvelopes
section _Consolidated_005

/-!
# Countable clopen envelopes and normality

A countable closed set contained in a countable clopen subspace can be separated
from any disjoint closed set in a locally compact zero-dimensional Hausdorff
space. If disjoint closed sets cannot both be uncountable, this proves normality.
A further clopen decomposition shows that deleting a countable closed set
preserves normality under the same envelope hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every countable closed set lies in a countable clopen set. -/
def HasCountableClopenEnvelopes (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → F.Countable → ∃ Z, IsClopen Z ∧ Z.Countable ∧ F ⊆ Z

/-- Countable clopen envelopes yield clopen separation of countable closed sets. -/
theorem HasCountableClopenEnvelopes.exists_clopen_separator
    [T2Space X] [WeaklyLocallyCompactSpace X] [ZeroDimensionalSpace X]
    (h : HasCountableClopenEnvelopes X) {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hc : A.Countable) (hd : Disjoint A B) :
    ∃ C, IsClopen C ∧ A ⊆ C ∧ Disjoint C B := by
  obtain ⟨Z, hZ, hcZ, hAZ⟩ := h A hA hc
  let : Countable Z := hcZ.to_subtype
  let : LocallyCompactSpace Z := hZ.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_separator_of_countable_locallyCompact
    (hA.preimage (continuous_subtypeVal (p := (· ∈ Z))))
    (hB.isOpen_compl.preimage continuous_subtypeVal)
    (fun x hx ↦ disjoint_left.1 hd hx)
  refine ⟨Subtype.val '' C, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact hZ.isClosed.isClosedMap_subtypeVal C hC.isClosed
  · exact hZ.isOpen.isOpenEmbedding_subtypeVal.isOpenMap C hC.isOpen
  · exact fun x hx ↦ ⟨⟨x, hAZ hx⟩, hAC hx, rfl⟩
  · apply disjoint_left.2
    rintro _ ⟨x, hx, rfl⟩ hxB
    exact hCB hx hxB

/-- If disjoint closed sets have a countable member, countable clopen envelopes
    imply normality. -/
theorem normalSpace_of_countable_clopen_envelopes
    [T2Space X] [WeaklyLocallyCompactSpace X] [ZeroDimensionalSpace X]
    (h : HasCountableClopenEnvelopes X)
    (hc : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      A.Countable ∨ B.Countable) : NormalSpace X := by
  have sep {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
      (hAc : A.Countable) (hd : Disjoint A B) : SeparatedNhds A B := by
    obtain ⟨C, hC, hAC, hCB⟩ := h.exists_clopen_separator hA hB hAc hd
    exact ⟨C, Cᶜ, hC.isOpen, hC.compl.isOpen, hAC,
      fun _ hb hc ↦ disjoint_left.1 hCB hc hb, disjoint_compl_right⟩
  constructor
  intro A B hA hB hd
  rcases hc A B hA hB hd with hAc | hBc
  · exact sep hA hB hAc hd
  · exact (sep hB hA hBc hd.symm).symm

/-- Normality is preserved by a decomposition into two clopen subspaces. -/
theorem normalSpace_of_isClopen {Z : Set X} (hZ : IsClopen Z)
    [NormalSpace Z] [NormalSpace (Zᶜ : Set X)] : NormalSpace X := by
  constructor
  intro A B hA hB hd
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation
    (hA.preimage (continuous_subtypeVal (p := (· ∈ Z))))
    (hB.preimage continuous_subtypeVal) (hd.preimage Subtype.val)
  obtain ⟨U', V', hU', hV', hAU', hBV', hUV'⟩ := normal_separation
    (hA.preimage (continuous_subtypeVal (p := (· ∈ Zᶜ))))
    (hB.preimage continuous_subtypeVal) (hd.preimage Subtype.val)
  refine ⟨Subtype.val '' U ∪ Subtype.val '' U', Subtype.val '' V ∪ Subtype.val '' V',
    (hZ.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U hU).union
      (hZ.compl.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U' hU'),
    (hZ.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V hV).union
      (hZ.compl.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V' hV'), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxZ : x ∈ Z
    · exact Or.inl ⟨⟨x, hxZ⟩, hAU hx, rfl⟩
    · exact Or.inr ⟨⟨x, hxZ⟩, hAU' hx, rfl⟩
  · intro x hx
    by_cases hxZ : x ∈ Z
    · exact Or.inl ⟨⟨x, hxZ⟩, hBV hx, rfl⟩
    · exact Or.inr ⟨⟨x, hxZ⟩, hBV' hx, rfl⟩
  · apply disjoint_left.2
    intro x hx hy
    rcases hx with ⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩ <;>
      rcases hy with ⟨v, hv, he⟩ | ⟨v, hv, he⟩
    · exact disjoint_left.1 hUV hu (Subtype.ext he ▸ hv)
    · exact v.property (he.symm ▸ u.property)
    · exact u.property (he ▸ v.property)
    · exact disjoint_left.1 hUV' hu (Subtype.ext he ▸ hv)

/-- A co-countable open subspace remains normal when countable closed sets have
    countable clopen envelopes. -/
theorem normalSpace_of_open_countable_compl
    [T2Space X] [WeaklyLocallyCompactSpace X] [NormalSpace X]
    (h : HasCountableClopenEnvelopes X) {U : Set X}
    (hU : IsOpen U) (hc : Uᶜ.Countable) : NormalSpace U := by
  obtain ⟨Z, hZ, hcZ, hUZ⟩ := h Uᶜ hU.isClosed_compl hc
  let V : Set U := Subtype.val ⁻¹' Z
  have hV : IsClopen V := hZ.preimage continuous_subtypeVal
  let : Countable Z := hcZ.to_subtype
  let : Countable V := by
    have hf : Function.Injective (fun x : V ↦ (⟨x.val.val, x.property⟩ : Z)) := by
      intro x y he
      exact Subtype.ext (Subtype.ext (congrArg (fun z : Z ↦ z.val) he))
    exact hf.countable
  let : LocallyCompactSpace U := hU.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : LocallyCompactSpace V := hV.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : SigmaCompactSpace V := sigmaCompactSpace_of_countable
  let : NormalSpace V := inferInstance
  let f : (Vᶜ : Set U) → X := fun x ↦ x.val.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hr : Set.range f = Zᶜ := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.property
    · intro hx
      have hxU : x ∈ U := by by_contra hn; exact hx (hUZ hn)
      exact ⟨⟨⟨x, hxU⟩, hx⟩, rfl⟩
  let : NormalSpace (Vᶜ : Set U) := (show IsClosedEmbedding f from
    ⟨hf, by rw [hr]; exact hZ.compl.isClosed⟩).normalSpace
  exact normalSpace_of_isClopen hV

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.SigmaLocallyFiniteNormal
section _Consolidated_006

/-!
# Closed cores of sigma-locally finite bases

Taking the union of one layer's basis members whose closures lie in a given
open set produces an open set with closure still in that set. Regularity makes
these countably many sets cover the open set. The resulting separating covers
prove normality, without a Hausdorff assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace SigmaLocallyFiniteBase

variable (B : ℕ → Set (Set X))

/-- The union of one basis layer's members whose closures lie in a given set. -/
def innerUnion (n : ℕ) (U : Set X) : Set X :=
  ⋃ b : {b : B n // closure b.val ⊆ U}, b.val.val

/-- The union's closure remains inside the given set. -/
theorem closure_innerUnion_subset (hBf : ∀ n, LocallyFinite (fun b : B n ↦ b.val))
    (n : ℕ) (U : Set X) : closure (innerUnion B n U) ⊆ U := by
  have hf : LocallyFinite (fun b : {b : B n // closure b.val ⊆ U} ↦ b.val.val) :=
    (hBf n).comp_injective
    (Subtype.val_injective (p := fun b : B n ↦ closure b.val ⊆ U))
  rw [innerUnion, hf.closure_iUnion]
  exact iUnion_subset fun b ↦ b.property

/-- The inner unions are open when the original basis members are open. -/
theorem isOpen_innerUnion (hB : IsTopologicalBasis (⋃ n, B n)) (n : ℕ) (U : Set X) :
    IsOpen (innerUnion B n U) :=
  isOpen_iUnion fun b ↦ hB.isOpen (mem_iUnion.2 ⟨n, b.val.property⟩)

/-- Regularity ensures that the inner unions exhaust each open set. -/
theorem subset_iUnion_innerUnion [RegularSpace X] (hB : IsTopologicalBasis (⋃ n, B n))
    {U : Set X} (hU : IsOpen U) : U ⊆ ⋃ n, innerUnion B n U := by
  intro x hx
  obtain ⟨V, hV, hxV, hVU⟩ := hB.exists_closure_subset (hU.mem_nhds hx)
  obtain ⟨n, hn⟩ := mem_iUnion.1 hV
  exact mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨⟨⟨V, hn⟩, hVU⟩, hxV⟩⟩

end SigmaLocallyFiniteBase

/-- A regular space with a sigma-locally finite basis is normal. -/
theorem normalSpace_of_sigmaLocallyFiniteBase [RegularSpace X] [SigmaLocallyFiniteBase X] :
    NormalSpace X := by
  obtain ⟨B, hB, hBf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  have hc {s t : Set X} (ht : IsClosed t) (hst : Disjoint s t) :
      HasSeparatingCover s t := by
    refine ⟨fun n ↦ SigmaLocallyFiniteBase.innerUnion B n tᶜ, ?_, fun n ↦ ⟨?_, ?_⟩⟩
    · intro x hx
      exact SigmaLocallyFiniteBase.subset_iUnion_innerUnion B hB ht.isOpen_compl
        (disjoint_left.1 hst hx)
    · exact SigmaLocallyFiniteBase.isOpen_innerUnion B hB n tᶜ
    · exact disjoint_left.2 fun _ hx ↦
        SigmaLocallyFiniteBase.closure_innerUnion_subset B hBf n tᶜ hx
  exact ⟨fun _ _ hs ht hd ↦ hasSeparatingCovers_iff_separatedNhds.1
    ⟨hc ht hd, hc hs hd.symm⟩⟩

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.SimplifiedArensArcs
section _Consolidated_007

/-!
# Arc-connected neighbourhoods in the simplified Arens square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SimplifiedArensSquare

/-- Basic neighbourhoods in the simplified Arens square are arc connected. -/
theorem injectivelyPathConnectedSpace_basic (z : SimplifiedArensSquare) {ε : ℝ} (hε : 0 < ε) :
    InjectivelyPathConnectedSpace (basic z ε) := by
  let S := toPlane '' basic z ε
  have hS : S ⊆ simplifiedArensSet := by rintro _ ⟨p, -, rfl⟩; exact p.property
  have hi : InjOn ofPlane S := fun a ha b hb he ↦ by
    simpa only [toPlane_ofPlane (hS ha), toPlane_ofPlane (hS hb)] using congrArg toPlane he
  have he : ofPlane '' S = basic z ε := by
    rw [image_image]
    simp only [ofPlane_toPlane, image_id']
  rw [← he]
  exact injectivelyPathConnectedSpace_image_of_continuousOn (continuousOn_ofPlane.mono hS) hi
    (injectivelyPathConnectedSpace_of_starConvex (starConvex_basic z hε))

/-- The simplified Arens square is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    SimplifiedArensSquare := by
  refine ⟨fun z U hU hz ↦ ?_⟩
  obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds z).mem_iff.mp (hU.mem_nhds hz)
  exact ⟨_, isOpen_basic z hε, mem_basic_self z hε, hsub, injectivelyPathConnectedSpace_basic z hε⟩

end TopologyByExample.SimplifiedArensSquare

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.SineCurveArcs
section _Consolidated_008

/-!
# Arcs in the extended sine curve and the Warsaw circle

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Real

namespace TopologyByExample

/-- Two intersecting arc-connected subsets of a Hausdorff space have arc-connected union. -/
theorem injectivelyPathConnectedSpace_union {X : Type*} [TopologicalSpace X] [T2Space X]
    {s t : Set X}
    (hs : InjectivelyPathConnectedSpace s) (ht : InjectivelyPathConnectedSpace t) (hne :
        (s ∩ t).Nonempty) :
    InjectivelyPathConnectedSpace (s ∪ t : Set X) := by
  obtain ⟨u, hus, hut⟩ := hne
  let o : (s ∪ t : Set X) := ⟨u, Or.inl hus⟩
  have liftArc {a : Set X} (ha : a ⊆ s ∪ t) (hA : InjectivelyPathConnectedSpace a) (hu : u ∈ a)
      (z : (s ∪ t : Set X)) (hz : z.val ∈ a) : ArcJoined o z := by
    have h : ArcJoined (⟨u, hu⟩ : a) ⟨z.val, hz⟩ := hA.exists_injective_path _ _
    exact h.map (continuous_inclusion ha) (inclusion_injective ha)
  have h (z : (s ∪ t : Set X)) : ArcJoined o z := z.property.elim
    (liftArc subset_union_left hs hus z) (liftArc subset_union_right ht hut z)
  exact ⟨fun x y ↦ (h x).symm.trans (h y)⟩

open SineCurves

private theorem injectivelyPathConnectedSpace_graph : InjectivelyPathConnectedSpace graph :=
  injectivelyPathConnectedSpace_image_of_continuousOn
      (continuousOn_graphMap.mono Ioc_subset_Ioi_self)
    (fun _ _ _ _ h ↦ congrArg Prod.fst h) (injectivelyPathConnectedSpace_of_convex (convex_Ioc _ _))

/-- The extended topologist's sine curve is arc connected. -/
theorem ExtendedTopologistsSineCurve.injectivelyPathConnectedSpace :
    InjectivelyPathConnectedSpace ExtendedTopologistsSineCurve := by
  have hseg : InjectivelyPathConnectedSpace (limitSegment ∪ topSegment : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_union
      (injectivelyPathConnectedSpace_of_convex ((convex_singleton _).prod (convex_Icc _ _)))
      (injectivelyPathConnectedSpace_of_convex ((convex_Icc _ _).prod (convex_singleton _)))
      ⟨(0, 1), ⟨rfl, by norm_num, le_rfl⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩
  have hpi : 2 / π ∈ Ioc (0 : ℝ) 1 := ⟨by positivity, (div_le_one pi_pos).2 two_le_pi⟩
  have hsin : sin (2 / π)⁻¹ = 1 := by rw [inv_div, sin_pi_div_two]
  change InjectivelyPathConnectedSpace ((graph ∪ limitSegment) ∪ topSegment : Set (ℝ × ℝ))
  rw [union_assoc]
  exact injectivelyPathConnectedSpace_union injectivelyPathConnectedSpace_graph hseg ⟨(2 / π, 1),
    hsin ▸ mk_mem_graph hpi, Or.inr ⟨⟨hpi.1.le, hpi.2⟩, rfl⟩⟩

/-- The Warsaw circle is arc connected. -/
theorem WarsawCircle.injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace WarsawCircle
    := by
  have hsin : (-2 : ℝ) ≤ sin 1 := by linarith [neg_one_le_sin 1]
  have h1 : InjectivelyPathConnectedSpace ({0} ×ˢ Icc (-2) 1 : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_of_convex ((convex_singleton _).prod (convex_Icc _ _))
  have h2 : InjectivelyPathConnectedSpace (Icc 0 1 ×ˢ {-2} : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_of_convex ((convex_Icc _ _).prod (convex_singleton _))
  have h3 : InjectivelyPathConnectedSpace ({1} ×ˢ Icc (-2) (sin 1) : Set (ℝ × ℝ)) :=
    injectivelyPathConnectedSpace_of_convex ((convex_singleton _).prod (convex_Icc _ _))
  have harc : InjectivelyPathConnectedSpace warsawArc :=
    injectivelyPathConnectedSpace_union (injectivelyPathConnectedSpace_union h1 h2
      ⟨(0, -2), ⟨rfl, le_rfl, by norm_num⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩) h3
      ⟨(1, -2), Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩, rfl, le_rfl, hsin⟩
  change InjectivelyPathConnectedSpace warsawCircle
  rw [warsawCircle_eq]
  exact injectivelyPathConnectedSpace_union injectivelyPathConnectedSpace_graph harc ⟨(1, sin
      (1 : ℝ)⁻¹),
    mk_mem_graph ⟨one_pos, le_rfl⟩, Or.inr ⟨rfl, by rw [inv_one]; exact hsin, by rw [inv_one]⟩⟩

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.SubmetrizableTotallySeparated
section _Consolidated_009

/-!
# Second countable totally separated spaces are submetrizable

Fix a countable basis `B` of a totally separated space `X`. For each pair `(U, V)` of basic open
sets that can be separated by a clopen set (`U ⊆ C`, `V ⊆ Cᶜ`), choose such a clopen set. Two
distinct points are separated by some clopen set `C`, and choosing basic sets `x ∈ U ⊆ C` and
`y ∈ V ⊆ Cᶜ` shows that one of the countably many chosen clopen sets separates them. Their
indicator functions give a continuous injection of `X` into a countable power of `Bool`, and the
topology induced by it is a coarser metrizable topology.

Main result: `TopologyByExample.SecondCountableTotallySeparated.submetrizableSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.SecondCountableTotallySeparated

universe u

variable {X : Type u} [τ : TopologicalSpace X]

/-- A second countable totally separated space admits a continuous injection into a metrizable
space. -/
theorem exists_continuous_injective [SecondCountableTopology X] [TotallySeparatedSpace X] :
    ∃ (ι : Type u) (_ : Countable ι) (f : X → ι → Bool), Continuous f ∧ Function.Injective f := by
  classical
  let B := countableBasis X
  have hB : IsTopologicalBasis B := isBasis_countableBasis X
  have : Countable B := (countable_countableBasis X).to_subtype
  let P : B × B → Prop := fun p ↦
    ∃ C : Set X, IsClopen C ∧ (p.1 : Set X) ⊆ C ∧ (p.2 : Set X) ⊆ Cᶜ
  let C : B × B → Set X := fun p ↦ if h : P p then h.choose else ∅
  have hC : ∀ p, IsClopen (C p) := fun p ↦ by
    by_cases h : P p
    · simp only [C, h, dite_true]; exact h.choose_spec.1
    · simp only [C, h, dite_false]; exact isClopen_empty
  refine ⟨B × B, inferInstance, fun x p ↦ (C p).boolIndicator x,
    continuous_pi fun p ↦ (continuous_boolIndicator_iff_isClopen _).mpr (hC p), ?_⟩
  intro x y hxy
  by_contra hne
  obtain ⟨D, hD, hxD, hyD⟩ := exists_isClopen_of_totally_separated hne
  obtain ⟨U, hU, hxU, hUD⟩ := hB.exists_subset_of_mem_open hxD hD.isOpen
  obtain ⟨V, hV, hyV, hVD⟩ := hB.exists_subset_of_mem_open hyD hD.compl.isOpen
  let p : B × B := (⟨U, hU⟩, ⟨V, hV⟩)
  have hP : P p := ⟨D, hD, hUD, hVD⟩
  have hx : x ∈ C p := by
    simp only [C, hP, dite_true]; exact hP.choose_spec.2.1 hxU
  have hy : y ∉ C p := by
    simp only [C, hP, dite_true]; exact hP.choose_spec.2.2 hyV
  have := congrFun hxy p
  simp only at this
  rw [mem_iff_boolIndicator] at hx
  rw [mem_iff_boolIndicator, ← this, hx] at hy
  exact hy rfl

/-- A second countable totally separated space is submetrizable. -/
theorem submetrizableSpace [SecondCountableTopology X] [TotallySeparatedSpace X] :
    TopologyByExample.SubmetrizableSpace X := by
  obtain ⟨ι, _, f, hf, hinj⟩ := exists_continuous_injective (X := X)
  refine ⟨⟨induced f inferInstance, continuous_iff_le_induced.mp hf, ?_⟩⟩
  let _ : TopologicalSpace X := induced f inferInstance
  exact (IsEmbedding.mk ⟨rfl⟩ hinj).metrizableSpace

end TopologyByExample.SecondCountableTotallySeparated

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.TangentDiscArcs
section _Consolidated_010

/-!
# Local arcs in the tangent disc topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- An arc-connected subset stays arc connected when a point is adjoined that can be
joined to it by an arc in the enlarged subspace. -/
theorem injectivelyPathConnectedSpace_insert_of_arcJoined {X : Type*} [TopologicalSpace X]
    [T2Space X]
    {D : Set X} (hD : InjectivelyPathConnectedSpace D) {x z : X} (hz : z ∈ D)
    (h : ArcJoined (⟨x, mem_insert x D⟩ : (insert x D : Set X)) ⟨z, mem_insert_of_mem _ hz⟩) :
    InjectivelyPathConnectedSpace (insert x D : Set X) := by
  let c : (insert x D : Set X) := ⟨z, mem_insert_of_mem _ hz⟩
  have hub (y : (insert x D : Set X)) : ArcJoined y c := by
    rcases y.property with hy | hy
    · exact (Subtype.ext hy : y = ⟨x, mem_insert _ _⟩) ▸ h
    · have hA : ArcJoined (⟨y.val, hy⟩ : D) ⟨z, hz⟩ := hD.exists_injective_path _ _
      exact hA.map (f := Set.inclusion (subset_insert x D)) (by fun_prop)
        (Set.inclusion_injective _)
  exact ⟨fun y w ↦ (hub y).trans (hub w).symm⟩

namespace Niemytzki

/-- Each open tangent disc is arc connected. -/
theorem injectivelyPathConnectedSpace_disc (x : ℝ) {r : ℝ}
    (hr : 0 < r) : InjectivelyPathConnectedSpace (disc x r) := by
  have he : disc x r = ofPlane '' planeDisc x r := by
    ext p
    refine ⟨fun hp ↦ ⟨p.toPlane, hp, ofPlane_toPlane p⟩, ?_⟩
    rintro ⟨q, hq, rfl⟩
    exact (ofPlane_mem_disc_iff (pos_of_mem_planeDisc hq hr.le).le).mpr hq
  rw [he]
  have hp (q) (hq : q ∈ planeDisc x r) := pos_of_mem_planeDisc hq hr.le
  apply injectivelyPathConnectedSpace_image_of_continuousOn (continuousOn_ofPlane hp)
  · intro z hz w hw h
    simpa only [toPlane_ofPlane (hp _ hz).le, toPlane_ofPlane (hp _ hw).le] using congrArg toPlane h
  · exact injectivelyPathConnectedSpace_of_starConvex (starConvex_planeDisc x r)

/-- Adding the point of tangency to a disc preserves its arc connectedness. -/
theorem injectivelyPathConnectedSpace_insert_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    InjectivelyPathConnectedSpace (insert (axisPt x) (disc x r) : Set Niemytzki) := by
  let S : Set Niemytzki := insert (axisPt x) (disc x r)
  have hc : ofPlane (x, r) ∈ disc x r := ofPlane_mem_disc hr (by linarith)
  apply injectivelyPathConnectedSpace_insert_of_arcJoined
      (injectivelyPathConnectedSpace_disc x hr) hc
  let f (t : unitInterval) := ofPlane (x, r * t)
  have hm (t : unitInterval) : f t ∈ S := by
    rcases t.property.1.eq_or_lt with ht | ht
    · left
      simp only [f, ← ht, mul_zero, axisPt]
    · right
      exact ofPlane_mem_disc (mul_pos hr ht) (by nlinarith [t.property.2])
  have hf : Continuous f := (continuous_ofPlane_vertical x).comp (by fun_prop)
  let γ : Path (⟨axisPt x, mem_insert _ _⟩ : S) ⟨ofPlane (x, r), mem_insert_of_mem _ hc⟩ :=
    { toFun := fun t ↦ ⟨f t, hm t⟩
      continuous_toFun := hf.subtype_mk _
      source' := Subtype.ext (by simp [f, axisPt])
      target' := Subtype.ext (by simp [f]) }
  intro _
  refine ⟨γ, fun s t h ↦ Subtype.ext ?_⟩
  have he := congrArg (fun w : S ↦ w.val.toPlane.2) h
  change (ofPlane (x, r * (s : ℝ))).toPlane.2 = (ofPlane (x, r * (t : ℝ))).toPlane.2 at he
  rw [toPlane_ofPlane (mul_nonneg hr.le s.property.1),
    toPlane_ofPlane (mul_nonneg hr.le t.property.1)] at he
  exact mul_left_cancel₀ hr.ne' he

/-- The Niemytzki plane is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace Niemytzki := by
  refine ⟨fun p U hU hp ↦ ?_⟩
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.mp (hU.mem_nhds hp)
    exact ⟨_, isOpen_insert_disc x hr, mem_insert _ _, hrs,
        injectivelyPathConnectedSpace_insert_disc x hr⟩
  · let : LocallyInjectivelyPathConnectedSpace (ℝ × ℝ)
      := locallyInjectivelyPathConnectedSpace_of_normedSpace
    let : LocallyInjectivelyPathConnectedSpace {q : ℝ × ℝ // 0 < q.2} :=
      locallyInjectivelyPathConnectedSpace_open (isOpen_lt continuous_const continuous_snd)
    let q : {q : ℝ × ℝ // 0 < q.2} := ⟨p.toPlane, p.snd_nonneg.lt_of_ne (Ne.symm h)⟩
    have he : ofUpper q = p := ofPlane_toPlane p
    exact he ▸ LocallyInjectivelyPathConnectedSpace.exists_open_image isOpenEmbedding_ofUpper q hU
        (he ▸ hp)

end Niemytzki

namespace RationalTangentDisc

/-- The open upper half-plane together with the rational points of the axis is open
in the Niemytzki plane. -/
theorem isOpen_carrier : IsOpen carrier := by
  rw [isOpen_iff_mem_nhds]
  intro p hp
  by_cases h : p.toPlane.2 = 0
  · obtain ⟨q, rfl⟩ := exists_rat_of_mem_carrier hp h
    exact Filter.mem_of_superset ((Niemytzki.hasBasis_nhds_axisPt q).mem_of_mem one_pos)
      (insert_disc_subset_carrier q 1)
  · exact Filter.mem_of_superset (Niemytzki.isOpen_compl_axis.mem_nhds h)
      fun z hz ↦ mem_carrier_of_pos (z.snd_nonneg.lt_of_ne (Ne.symm hz))

/-- The rational tangent disc space is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    RationalTangentDisc := by
  let := Niemytzki.locallyInjectivelyPathConnectedSpace
  exact locallyInjectivelyPathConnectedSpace_open isOpen_carrier

end RationalTangentDisc

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.UltraconnectedArcProduct
section _Consolidated_011

/-!
# Arcs in products with an ultraconnected factor

An ultraconnected coordinate can label the two halves of an excursion along an arc.
The two endpoint labels have a common specialization, which supplies continuity
at the turnaround point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private noncomputable def specializationStep {x z : X} (h : x ⤳ z) : Path x z where
  toFun := Set.piecewise {1} (fun _ ↦ z) (fun _ ↦ x)
  continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
    continuous_const continuous_const fun _ ↦ h
  source' := by simp
  target' := by simp

/-- An ultraconnected space times a nontrivial arc-connected space is arc connected. -/
theorem injectivelyPathConnectedSpace_ultraconnected_prod [UltraconnectedSpace X]
    [InjectivelyPathConnectedSpace Y] [Nontrivial Y] : InjectivelyPathConnectedSpace (X × Y) := by
  refine ⟨fun ⟨x, i⟩ ⟨y, j⟩ hxy ↦ ?_⟩
  by_cases hij : i = j
  · subst j
    have hne : x ≠ y := fun h ↦ hxy (Prod.ext h rfl)
    obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes x y
    obtain ⟨w, hw⟩ := exists_ne i
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path i w hw.symm
    let a := (specializationStep hx).prod p
    let b := (specializationStep hy).symm.prod p.symm
    have ha : Function.Injective a := fun _ _ h ↦ hp (congrArg Prod.snd h)
    have hb : Function.Injective b := fun _ _ h ↦
      (hp.comp unitInterval.symm_bijective.injective) (congrArg Prod.snd h)
    refine ⟨a.trans b, injective_path_trans a b ha hb ?_⟩
    intro s t h
    by_cases hs : s = 1
    · subst s
      exact ⟨rfl, hb (h.symm.trans (a.target.trans b.source.symm))⟩
    by_cases ht : t = 0
    · subst t
      exact ⟨ha (h.trans (b.source.trans a.target.symm)), rfl⟩
    have he := congrArg Prod.fst h
    exact (hne (by simpa [a, b, specializationStep, unitInterval.symm_eq_one, hs, ht]
      using he)).elim
  · obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
    obtain ⟨q, hq⟩ := InjectivelyPathConnectedSpace.exists_injective_path i j hij
    exact ⟨p.prod q, fun _ _ h ↦ hq (congrArg Prod.snd h)⟩

/-- A nontrivial arc-connected space times an ultraconnected space is arc connected. -/
theorem injectivelyPathConnectedSpace_prod_ultraconnected [UltraconnectedSpace X]
    [InjectivelyPathConnectedSpace Y] [Nontrivial Y] : InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    injectivelyPathConnectedSpace_ultraconnected_prod

/-- An ultraconnected space times an arc-connected space that is not totally path
disconnected is arc connected. -/
theorem injectivelyPathConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected
    [UltraconnectedSpace X] [InjectivelyPathConnectedSpace Y]
    (hY : ¬TotallyPathDisconnectedSpace Y) : InjectivelyPathConnectedSpace (X × Y) := by
  rcases subsingleton_or_nontrivial Y with h | h
  · let := h
    exact (hY inferInstance).elim
  · let := h
    exact injectivelyPathConnectedSpace_ultraconnected_prod

/-- An arc-connected space that is not totally path disconnected times an ultraconnected
space is arc connected. -/
theorem injectivelyPathConnectedSpace_prod_ultraconnected_of_not_totallyPathDisconnected
    [UltraconnectedSpace X] [InjectivelyPathConnectedSpace Y]
    (hY : ¬TotallyPathDisconnectedSpace Y) : InjectivelyPathConnectedSpace (Y × X) :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (Homeomorph.prodComm Y X)).mpr
    (injectivelyPathConnectedSpace_ultraconnected_prod_of_not_totallyPathDisconnected hY)

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.UltraconnectedDispersion
section _Consolidated_012

/-!
# Compactness from ultraconnectedness and dispersion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Away from a dispersion point, a singleton's closure has no other possible point. -/
theorem closure_singleton_subset_pair_of_dispersion {p q : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (hq : q ≠ p) :
    closure ({q} : Set X) ⊆ {p,q} := by
  intro z hz
  by_cases hzp : z = p
  · simp [hzp]
  have hc : IsPreconnected ({q,z} : Set X) :=
    (isPreconnected_singleton (x := q)).subset_closure (by simp)
      (insert_subset (subset_closure (by simp)) (singleton_subset_iff.mpr hz))
  have hs := hp {q,z} (by simp [hq.symm, Ne.symm hzp]) hc
  have he : z = q := hs (by simp) (by simp)
  simp [he]

/-- An ultraconnected space with a dispersion point is compact. -/
theorem compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint
    [UltraconnectedSpace X] [HasDispersionPoint X] : CompactSpace X := by
  classical
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases hs : ({p}ᶜ : Set X).Subsingleton
  · have hf : (univ : Set X).Finite := by
      rw [← union_compl_self ({p} : Set X)]
      exact (finite_singleton p).union hs.finite
    let : Finite X := finite_univ_iff.mp hf
    infer_instance
  have hall (q : X) : q ⤳ p := by
    by_cases hqp : q = p
    · subst q; exact specializes_rfl
    obtain ⟨a, ha, b, hb, hab⟩ := Set.not_subsingleton_iff.mp hs
    have hr : ∃ r : X, r ≠ p ∧ r ≠ q := by
      by_cases haq : a = q
      · exact ⟨b, hb, fun h ↦ hab (haq.trans h.symm)⟩
      · exact ⟨a, ha, haq⟩
    obtain ⟨r, hrp, hrq⟩ := hr
    obtain ⟨z, hzq, hzr⟩ := UltraconnectedSpace.closure_inter_closure_nonempty q r
    have hqz := closure_singleton_subset_pair_of_dispersion hp hqp hzq
    have hrz := closure_singleton_subset_pair_of_dispersion hp hrp hzr
    have hzp : z = p := by simp only [mem_insert_iff, mem_singleton_iff] at hqz hrz; grind
    exact specializes_iff_mem_closure.mpr (hzp ▸ hzq)
  refine ⟨isCompact_iff_finite_subcover.mpr ?_⟩
  intro ι U hU hcov
  obtain ⟨i, hpi⟩ := mem_iUnion.mp (hcov (mem_univ p))
  refine ⟨{i}, ?_⟩
  intro x _
  have hxi : x ∈ U i := (hall x).mem_open (hU i) hpi
  exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨by simp, hxi⟩⟩
end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PathDispersion
section _Consolidated_013

/-!
# Specialization at a dispersion point in a path-connected space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/
@[expose] public section
open Set Topology
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Every point is comparable in the specialization order with a dispersion point
of a path-connected space. -/
theorem specializes_or_of_dispersion [PathPreconnectedSpace X] {p : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (q : X) : p ⤳ q ∨ q ⤳ p := by
  classical
  by_cases h : p ⤳ q
  · exact Or.inl h
  right
  by_contra hn
  have hqp : q ≠ p := fun he ↦ h (he ▸ specializes_rfl)
  have hclosed : IsClosed ({q} : Set X) := by
    apply isClosed_of_closure_subset
    intro z hz
    rcases closure_singleton_subset_pair_of_dispersion hp hqp hz with he | he
    · exact (hn (specializes_iff_mem_closure.mpr (he ▸ hz))).elim
    · exact he
  obtain ⟨g⟩ := PathPreconnectedSpace.joined q p
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let F : Set unitInterval := g ⁻¹' {q}
  have hFclosed : IsClosed F := hclosed.preimage g.continuous
  have hFopen : IsOpen F := by
    apply isOpen_iff_mem_nhds.mpr
    intro t ht
    have htq : g t = q := ht
    have htout : g t ∈ (closure ({p} : Set X))ᶜ := by
      rw [mem_compl_iff, htq]
      exact fun hh ↦ h (specializes_iff_mem_closure.mpr hh)
    obtain ⟨A, hAs, hAo, htA, hAc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace unitInterval) t _
        ((isClosed_closure.isOpen_compl.preimage g.continuous).mem_nhds htout)
    have hsub : g '' A ⊆ ({p}ᶜ : Set X) := by
      rintro _ ⟨z, hz, rfl⟩
      intro he
      apply hAs hz
      change g z = p at he
      simpa only [he] using (subset_closure (mem_singleton p))
    have hs := hp (g '' A) hsub (hAc.isPreconnected.image g g.continuous.continuousOn)
    exact Filter.mem_of_superset (hAo.mem_nhds htA) fun z hz ↦
      (hs (mem_image_of_mem g hz) (mem_image_of_mem g htA)).trans htq
  have hall : F = univ := IsClopen.eq_univ ⟨hFclosed, hFopen⟩ ⟨0, g.source⟩
  have he : p = q := g.target.symm.trans (show g 1 = q from (hall ▸ mem_univ 1 : 1 ∈ F))
  exact hqp he.symm

/-- A dispersion point of a path-connected space either specializes to every
point or is specialized to by every point. -/
theorem dispersion_specialization_dichotomy [PathPreconnectedSpace X] {p : X}
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) :
    (∀ q, p ⤳ q) ∨ (∀ q, q ⤳ p) := by
  classical
  by_cases h : ∀ q, p ⤳ q
  · exact Or.inl h
  push Not at h
  obtain ⟨q, hq⟩ := h
  have hqp := (specializes_or_of_dispersion hp q).resolve_left hq
  have hne : q ≠ p := fun he ↦ hq (he ▸ specializes_rfl)
  right
  intro x
  rcases specializes_or_of_dispersion hp x with hx | hx
  · have hm := closure_singleton_subset_pair_of_dispersion hp hne
      (specializes_iff_mem_closure.mp (hqp.trans hx))
    rcases hm with hx | hx
    · subst x
      exact specializes_rfl
    · simp only [mem_singleton_iff] at hx
      subst x
      exact hqp
  · exact hx

/-- A path-connected space with a dispersion point is locally path connected
or ultraconnected. -/
theorem locallyPathConnectedSpace_or_ultraconnectedSpace_of_hasDispersionPoint
    [PathPreconnectedSpace X] [HasDispersionPoint X] :
    LocallyPathConnectedSpace X ∨ UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  rcases dispersion_specialization_dichotomy hp with h | h
  · exact Or.inl (locallyPathConnectedSpace_of_forall_specializes p h)
  · exact Or.inr ⟨fun x y ↦ ⟨p, specializes_iff_mem_closure.mp (h x),
      specializes_iff_mem_closure.mp (h y)⟩⟩

/-- Failure of local path connectedness forces ultraconnectedness in a
path-connected space with a dispersion point. -/
theorem ultraconnectedSpace_of_path_dispersion_not_locallyPathConnected
    [PathPreconnectedSpace X] [HasDispersionPoint X] (h : ¬LocallyPathConnectedSpace X) :
    UltraconnectedSpace X :=
  locallyPathConnectedSpace_or_ultraconnectedSpace_of_hasDispersionPoint.resolve_left h
end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PathDispersionUltraconnected
section _Consolidated_014

/-!
# Hyperconnected or ultraconnected path-connected spaces with a dispersion point

Every path-connected space with a dispersion point is either hyperconnected or ultraconnected.
Consequently, failure of hyperconnectedness forces ultraconnectedness in a path-connected space
with a dispersion point.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A path-connected space with a dispersion point is hyperconnected or ultraconnected. -/
theorem preirreducibleSpace_or_ultraconnectedSpace_of_hasDispersionPoint
    [PathPreconnectedSpace X] [HasDispersionPoint X] :
    PreirreducibleSpace X ∨ UltraconnectedSpace X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  rcases dispersion_specialization_dichotomy hp with h | h
  · exact Or.inl (preirreducibleSpace_of_forall_specializes p h)
  · exact Or.inr ⟨fun x y ↦ ⟨p, specializes_iff_mem_closure.mp (h x),
      specializes_iff_mem_closure.mp (h y)⟩⟩

/-- Failure of hyperconnectedness forces ultraconnectedness in a path-connected space with a
dispersion point. -/
theorem ultraconnectedSpace_of_path_dispersion_not_preirreducible
    [PathPreconnectedSpace X] [HasDispersionPoint X] (h : ¬ PreirreducibleSpace X) :
    UltraconnectedSpace X :=
  preirreducibleSpace_or_ultraconnectedSpace_of_hasDispersionPoint.resolve_left h

end TopologyByExample

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.UniformSmallPaths
section _Consolidated_015

/-!
# Uniformly small paths in compact locally path connected spaces

Compactness turns a basis of path connected neighbourhoods into uniform
small-path control. Choosing the paths at the first failed scale gives a
single family whose images shrink uniformly as their endpoints approach.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.Peano

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]

/-- Nearby points in a compact locally path connected space admit uniformly small paths. -/
theorem exists_uniform_small_paths {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x y : X, dist x y < δ →
      ∃ p : Path x y, ∀ t, dist (p t) x < ε := by
  have hlocal (x : X) : ∃ U : Set X,
      IsOpen U ∧ x ∈ U ∧ IsPathConnected U ∧ U ⊆ ball x (ε / 2) := by
    obtain ⟨U, ⟨hUo, hxU, hUp⟩, hUsub⟩ :=
      (isOpen_isPathConnected_basis x).mem_iff.mp (ball_mem_nhds x (by positivity : 0 < ε / 2))
    exact ⟨U, hUo, hxU, hUp, hUsub⟩
  choose U hUo hxU hUp hUsub using hlocal
  obtain ⟨δ, hδ, hδcover⟩ := lebesgue_number_lemma_of_metric isCompact_univ hUo
    (show (univ : Set X) ⊆ ⋃ x, U x from fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  refine ⟨δ, hδ, ?_⟩
  intro x y hxy
  obtain ⟨z, hz⟩ := hδcover x (mem_univ x)
  have hx : x ∈ U z := hz (mem_ball_self hδ)
  have hy : y ∈ U z := hz (by simpa only [mem_ball, dist_comm] using hxy)
  obtain ⟨p, hp⟩ := (hUp z).joinedIn x hx y hy
  refine ⟨p, fun t ↦ ?_⟩
  have ht := hUsub z (hp t)
  have hxx := hUsub z hx
  exact (dist_triangle (p t) z x).trans_lt (by
    have ht' : dist (p t) z < ε / 2 := ht
    have hx' : dist x z < ε / 2 := hxx
    rw [dist_comm z x]
    linarith)

/-- A decreasing positive scale subordinated to prescribed positive radii. -/
def smallScale (d : ℕ → ℝ) : ℕ → ℝ
  | 0 => min (d 0) 1
  | n + 1 => min (smallScale d n) (min (d (n + 1)) (1 / ((n : ℝ) + 2)))

/-- The subordinate scale is positive. -/
theorem smallScale_pos {d : ℕ → ℝ} (hd : ∀ n, 0 < d n) (n : ℕ) :
    0 < smallScale d n := by
  induction n with
  | zero => exact lt_min (hd 0) zero_lt_one
  | succ n ih => exact lt_min ih (lt_min (hd _) (by positivity))

/-- The subordinate scale decreases. -/
theorem antitone_smallScale (d : ℕ → ℝ) : Antitone (smallScale d) :=
  antitone_nat_of_succ_le fun _ ↦ min_le_left _ _

/-- Each scale is bounded by its prescribed radius. -/
theorem smallScale_le (d : ℕ → ℝ) (n : ℕ) : smallScale d n ≤ d n := by
  cases n with
  | zero => exact min_le_left _ _
  | succ n => exact (min_le_right _ _).trans (min_le_left _ _)

/-- The subordinate scale tends to zero quantitatively. -/
theorem smallScale_le_inv (d : ℕ → ℝ) (n : ℕ) :
    smallScale d n ≤ 1 / ((n : ℝ) + 1) := by
  cases n with
  | zero => simpa only [smallScale, Nat.cast_zero, zero_add, div_one] using (min_le_right (d 0) 1)
  | succ n =>
    simpa only [smallScale, Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two]
      using (min_le_right (smallScale d n) (min (d (n + 1)) (1 / ((n : ℝ) + 2)))).trans
        (min_le_right _ _)

/-- A single choice of paths has uniformly small images when its endpoints are close. -/
theorem exists_uniform_small_path_family [PathConnectedSpace X] :
    ∃ p : ∀ x y : X, Path x y, ∀ ε > 0, ∃ δ > 0,
      ∀ x y : X, dist x y < δ → ∀ t, dist (p x y t) x < ε := by
  classical
  have hsmall (n : ℕ) := exists_uniform_small_paths (X := X)
    (ε := 1 / ((n : ℝ) + 1)) (by positivity)
  choose d hd hpath using hsmall
  have hex (x y : X) : ∃ p : Path x y, ∀ n,
      dist x y < smallScale d (n + 1) → ∀ t, dist (p t) x < 1 / ((n : ℝ) + 1) := by
    by_cases he : x = y
    · subst y
      exact ⟨Path.refl x, fun n _ t ↦ by
        simp only [Path.refl_apply, dist_self]
        positivity⟩
    have hdist : 0 < dist x y := dist_pos.mpr he
    have hfail : ∃ k, smallScale d k ≤ dist x y := by
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hdist
      exact ⟨k, (smallScale_le_inv d k).trans hk.le⟩
    let k := Nat.find hfail
    have hk : smallScale d k ≤ dist x y := Nat.find_spec hfail
    have hlower {n : ℕ} (hn : dist x y < smallScale d (n + 1)) : n + 1 < k := by
      by_contra h
      exact (not_lt_of_ge ((antitone_smallScale d (not_lt.mp h)).trans hk)) hn
    by_cases hkzero : k = 0
    · obtain ⟨p⟩ := PathConnectedSpace.joined x y
      exact ⟨p, fun n hn ↦ (by have := hlower hn; omega)⟩
    have hprev : dist x y < d (k - 1) := by
      apply lt_of_lt_of_le _ (smallScale_le d (k - 1))
      exact lt_of_not_ge (Nat.find_min hfail (by omega : k - 1 < k))
    obtain ⟨p, hp⟩ := hpath (k - 1) x y hprev
    refine ⟨p, fun n hn t ↦ (hp t).trans_le ?_⟩
    apply one_div_le_one_div_of_le (by positivity : (0 : ℝ) < (n : ℝ) + 1)
    have hnk : n ≤ k - 1 := by have := hlower hn; omega
    exact_mod_cast Nat.add_le_add_right hnk 1
  choose p hp using hex
  refine ⟨p, ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨smallScale d (n + 1), smallScale_pos hd _, fun x y hxy t ↦ (hp x y n hxy t).trans hn⟩

end TopologyByExample.Peano

end
end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.IntervalPathExtension
section _Consolidated_016

/-!
# Extending a closed-subset map across interval gaps

The values on each complementary interval are supplied by a joining path.
Uniform control of the path images will give continuity where gaps accumulate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric Filter

namespace TopologyByExample.Peano.IntervalClosedSet

variable (C : IntervalClosedSet) {X : Type*} [MetricSpace X]
variable (f : C.carrier → X) (p : ∀ a b : C.carrier, Path (f a) (f b))

/-- Interpolate across each gap using its chosen joining path. -/
def interpolate (t : unitInterval) : X :=
  (p (C.left t) (C.right t)).extend
    (((t : ℝ) - (C.left t : ℝ)) / ((C.right t : ℝ) - (C.left t : ℝ)))

/-- On the closed subset interpolation agrees with the original function. -/
theorem interpolate_eq {t : unitInterval} (ht : (t : ℝ) ∈ C.carrier) :
    C.interpolate f p t = f ⟨t, ht⟩ := by
  have hl : C.left t = ⟨t, ht⟩ := Subtype.ext (C.left_eq ht)
  have hr : C.right t = ⟨t, ht⟩ := Subtype.ext (C.right_eq ht)
  simp [interpolate, hl, hr]

/-- Inside a complementary interval interpolation is continuous. -/
theorem continuousAt_interpolate_of_notMem {t : unitInterval}
    (ht : (t : ℝ) ∉ C.carrier) : ContinuousAt (C.interpolate f p) t := by
  let q : unitInterval → X := fun s ↦ (p (C.left t) (C.right t)).extend
    (((s : ℝ) - (C.left t : ℝ)) / ((C.right t : ℝ) - (C.left t : ℝ)))
  have hq : Continuous q := by fun_prop
  have hU : {s : unitInterval | (s : ℝ) ∈ Ioo (C.left t : ℝ) (C.right t : ℝ)} ∈ 𝓝 t :=
    (isOpen_Ioo.preimage continuous_subtypeVal).mem_nhds ⟨C.left_lt ht, C.lt_right ht⟩
  have he : C.interpolate f p =ᶠ[𝓝 t] q := by
    filter_upwards [hU] with s hs
    exact congrArg₂ (fun a b : C.carrier ↦
      (p a b).extend (((s : ℝ) - (a : ℝ)) / ((b : ℝ) - (a : ℝ))))
      (C.left_eq_of_between hs) (C.right_eq_of_between hs)
  exact hq.continuousAt.congr_of_eventuallyEq he

/-- The affine gap parameter always lies in the unit interval outside the carrier. -/
theorem gap_parameter_mem {t : unitInterval} (ht : (t : ℝ) ∉ C.carrier) :
    ((t : ℝ) - (C.left t : ℝ)) / ((C.right t : ℝ) - (C.left t : ℝ)) ∈ unitInterval := by
  have hlt := (C.left_lt ht).trans (C.lt_right ht)
  constructor
  · exact div_nonneg (sub_nonneg.mpr (C.left_le t)) (sub_nonneg.mpr hlt.le)
  · apply (div_le_iff₀ (sub_pos.mpr hlt)).mpr
    have h := C.le_right t
    linarith

/-- Bounds on all points of the joining path also bound the interpolated point. -/
theorem dist_interpolate_left_lt {t : unitInterval} {ε : ℝ} (hε : 0 < ε)
    (hp : ∀ u, dist (p (C.left t) (C.right t) u) (f (C.left t)) < ε) :
    dist (C.interpolate f p t) (f (C.left t)) < ε := by
  by_cases ht : (t : ℝ) ∈ C.carrier
  · have hl : C.left t = ⟨t, ht⟩ := Subtype.ext (C.left_eq ht)
    simpa only [C.interpolate_eq f p ht, hl, dist_self] using hε
  · unfold interpolate
    rw [Path.extend_apply _ (C.gap_parameter_mem ht)]
    exact hp _

/-- Small gaps near a carrier point have uniformly small image displacement. -/
theorem exists_small_gap_bound (hf : Continuous f)
    (hp : ∀ ε > 0, ∃ δ > 0, ∀ a b : C.carrier,
      dist (f a) (f b) < δ → ∀ u, dist (p a b u) (f a) < ε)
    {ε : ℝ} (hε : 0 < ε) : ∃ η > 0, ∀ c : C.carrier, ∀ t : unitInterval,
      dist (t : ℝ) (c : ℝ) < η → (C.right t : ℝ) - (C.left t : ℝ) < η →
      dist (C.interpolate f p t) (f c) < ε := by
  obtain ⟨δ, hδ, hpaths⟩ := hp (ε / 2) (by positivity)
  obtain ⟨r, hr, hfsmall⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hf)
    (min δ (ε / 2)) (lt_min hδ (by positivity))
  refine ⟨r / 3, by positivity, ?_⟩
  intro c t htc hgap
  have hleft : dist (C.left t : ℝ) (t : ℝ) ≤ (C.right t : ℝ) - (C.left t : ℝ) := by
    rw [dist_comm, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr (C.left_le t))]
    exact sub_le_sub_right (C.le_right t) _
  have hlc : dist (C.left t) c < r := by
    change dist (C.left t : ℝ) (c : ℝ) < r
    exact (dist_triangle _ (t : ℝ) _).trans_lt
      ((add_lt_add (hleft.trans_lt hgap) htc).trans (by linarith))
  have hlr : dist (C.left t) (C.right t) < r := by
    change dist (C.left t : ℝ) (C.right t : ℝ) < r
    rw [dist_comm, Real.dist_eq,
      abs_of_nonneg (sub_nonneg.mpr ((C.left_le t).trans (C.le_right t)))]
    exact hgap.trans (by linarith)
  have himage := C.dist_interpolate_left_lt f p (by positivity : 0 < ε / 2)
    (hpaths _ _ ((hfsmall hlr).trans_le (min_le_left _ _)))
  have hbase := (hfsmall hlc).trans_le (min_le_right _ _)
  exact (dist_triangle _ (f (C.left t)) _).trans_lt (by linarith)

/-- Near a carrier point, the left side is controlled by small gaps or one fixed gap. -/
theorem exists_left_control (c : C.carrier) {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η)
    (hsmall : ∀ t : unitInterval, dist (t : ℝ) (c : ℝ) < η →
      (C.right t : ℝ) - (C.left t : ℝ) < η → dist (C.interpolate f p t) (f c) < ε) :
    ∃ δ > 0, ∀ t : unitInterval, dist (t : ℝ) (c : ℝ) < δ →
      (t : ℝ) ≤ c → dist (C.interpolate f p t) (f c) < ε := by
  classical
  let ci : unitInterval := ⟨c, C.subset_unitInterval c.property⟩
  have hself {t : unitInterval} (ht : (t : ℝ) = c) :
      dist (C.interpolate f p t) (f c) < ε := by
    have htC : (t : ℝ) ∈ C.carrier := ht ▸ c.property
    rw [C.interpolate_eq f p htC]
    have he : (⟨t, htC⟩ : C.carrier) = c := Subtype.ext ht
    simpa only [he, dist_self] using hε
  by_cases hnear : ∃ a ∈ C.carrier, (c : ℝ) - η < a ∧ a < c
  · obtain ⟨a, ha, hca, hac⟩ := hnear
    refine ⟨min η ((c : ℝ) - a), lt_min hη (sub_pos.mpr hac), ?_⟩
    intro t ht htc
    have hta : a < (t : ℝ) := by
      have hd := ht.trans_le (min_le_right _ _)
      rw [Real.dist_eq] at hd
      have := (abs_lt.mp hd).1
      linarith
    apply hsmall t (ht.trans_le (min_le_left _ _))
    have hl := C.le_left ha hta.le
    have hr := C.right_le c.property htc
    linarith
  have hnear (a : ℝ) (ha : a ∈ C.carrier) (hca : (c : ℝ) - η < a) : ¬a < c :=
    fun hac ↦ hnear ⟨a, ha, hca, hac⟩
  by_cases hex : ∃ u : unitInterval, (c : ℝ) - η < u ∧ (u : ℝ) < c
  · obtain ⟨u, hcu, huc⟩ := hex
    have hru : C.right u = c := by
      apply Subtype.ext
      apply le_antisymm (C.right_le c.property huc.le)
      exact le_of_not_gt (hnear _ (C.right u).property (hcu.trans_le (C.le_right u)))
    have hlu : (C.left u : ℝ) ≤ (c : ℝ) - η := by
      by_contra h
      exact (hnear _ (C.left u).property (not_le.mp h)) ((C.left_le u).trans_lt huc)
    have hden : (c : ℝ) - (C.left u : ℝ) ≠ 0 := by linarith
    let q : unitInterval → X := fun t ↦ (p (C.left u) c).extend
      (((t : ℝ) - (C.left u : ℝ)) / ((c : ℝ) - (C.left u : ℝ)))
    have hq : Continuous q := by fun_prop
    have hqc : q ci = f c := by simp only [q, ci, div_self hden, Path.extend_one]
    obtain ⟨r, hr, hqr⟩ := Metric.continuousAt_iff.mp (hq.continuousAt (x := ci)) ε hε
    refine ⟨min η r, lt_min hη hr, ?_⟩
    intro t ht htc
    rcases lt_or_eq_of_le htc with htc | htc
    · have hlow : (c : ℝ) - η < t := by
        have hd := ht.trans_le (min_le_left _ _)
        rw [Real.dist_eq] at hd
        have := (abs_lt.mp hd).1
        linarith
      have hinside : (t : ℝ) ∈ Ioo (C.left u : ℝ) (C.right u : ℝ) :=
        ⟨hlu.trans_lt hlow, by simpa only [hru] using htc⟩
      have he : C.interpolate f p t = q t :=
        congrArg₂ (fun a b : C.carrier ↦
          (p a b).extend (((t : ℝ) - (a : ℝ)) / ((b : ℝ) - (a : ℝ))))
          (C.left_eq_of_between hinside) ((C.right_eq_of_between hinside).trans hru)
      rw [he]
      simpa only [hqc] using hqr (ht.trans_le (min_le_right _ _))
    · exact hself htc
  · refine ⟨η, hη, ?_⟩
    intro t ht htc
    rcases lt_or_eq_of_le htc with htc | htc
    · exfalso
      apply hex
      refine ⟨t, ?_, htc⟩
      rw [Real.dist_eq] at ht
      have := (abs_lt.mp ht).1
      linarith
    · exact hself htc

/-- Near a carrier point, the right side is controlled by small gaps or one fixed gap. -/
theorem exists_right_control (c : C.carrier) {ε η : ℝ} (hε : 0 < ε) (hη : 0 < η)
    (hsmall : ∀ t : unitInterval, dist (t : ℝ) (c : ℝ) < η →
      (C.right t : ℝ) - (C.left t : ℝ) < η → dist (C.interpolate f p t) (f c) < ε) :
    ∃ δ > 0, ∀ t : unitInterval, dist (t : ℝ) (c : ℝ) < δ →
      (c : ℝ) ≤ t → dist (C.interpolate f p t) (f c) < ε := by
  classical
  let ci : unitInterval := ⟨c, C.subset_unitInterval c.property⟩
  have hself {t : unitInterval} (ht : (t : ℝ) = c) :
      dist (C.interpolate f p t) (f c) < ε := by
    have htC : (t : ℝ) ∈ C.carrier := ht ▸ c.property
    rw [C.interpolate_eq f p htC]
    have he : (⟨t, htC⟩ : C.carrier) = c := Subtype.ext ht
    simpa only [he, dist_self] using hε
  by_cases hnear : ∃ b ∈ C.carrier, (c : ℝ) < b ∧ b < (c : ℝ) + η
  · obtain ⟨b, hb, hcb, hbc⟩ := hnear
    refine ⟨min η (b - (c : ℝ)), lt_min hη (sub_pos.mpr hcb), ?_⟩
    intro t ht hct
    have htb : (t : ℝ) < b := by
      have hd := ht.trans_le (min_le_right _ _)
      rw [Real.dist_eq] at hd
      have := (abs_lt.mp hd).2
      linarith
    apply hsmall t (ht.trans_le (min_le_left _ _))
    have hl := C.le_left c.property hct
    have hr := C.right_le hb htb.le
    linarith
  have hnear (b : ℝ) (hb : b ∈ C.carrier) (hcb : (c : ℝ) < b) : ¬b < (c : ℝ) + η :=
    fun hbc ↦ hnear ⟨b, hb, hcb, hbc⟩
  by_cases hex : ∃ u : unitInterval, (c : ℝ) < u ∧ (u : ℝ) < (c : ℝ) + η
  · obtain ⟨u, hcu, huc⟩ := hex
    have hlu : C.left u = c := by
      apply Subtype.ext
      apply le_antisymm _ (C.le_left c.property hcu.le)
      apply le_of_not_gt
      intro h
      exact (hnear _ (C.left u).property h) ((C.left_le u).trans_lt huc)
    have hru : (c : ℝ) + η ≤ C.right u := by
      by_contra h
      exact (hnear _ (C.right u).property (hcu.trans_le (C.le_right u))) (not_le.mp h)
    let q : unitInterval → X := fun t ↦ (p c (C.right u)).extend
      (((t : ℝ) - (c : ℝ)) / ((C.right u : ℝ) - (c : ℝ)))
    have hq : Continuous q := by fun_prop
    have hqc : q ci = f c := by simp only [q, ci, sub_self, zero_div, Path.extend_zero]
    obtain ⟨r, hr, hqr⟩ := Metric.continuousAt_iff.mp (hq.continuousAt (x := ci)) ε hε
    refine ⟨min η r, lt_min hη hr, ?_⟩
    intro t ht hct
    rcases lt_or_eq_of_le hct with hct | hct
    · have hhigh : (t : ℝ) < (c : ℝ) + η := by
        have hd := ht.trans_le (min_le_left _ _)
        rw [Real.dist_eq] at hd
        have := (abs_lt.mp hd).2
        linarith
      have hinside : (t : ℝ) ∈ Ioo (C.left u : ℝ) (C.right u : ℝ) :=
        ⟨by simpa only [hlu] using hct, hhigh.trans_le hru⟩
      have he : C.interpolate f p t = q t :=
        congrArg₂ (fun a b : C.carrier ↦
          (p a b).extend (((t : ℝ) - (a : ℝ)) / ((b : ℝ) - (a : ℝ))))
          ((C.left_eq_of_between hinside).trans hlu) (C.right_eq_of_between hinside)
      rw [he]
      simpa only [hqc] using hqr (ht.trans_le (min_le_right _ _))
    · exact hself hct.symm
  · refine ⟨η, hη, ?_⟩
    intro t ht hct
    rcases lt_or_eq_of_le hct with hct | hct
    · exfalso
      apply hex
      refine ⟨t, hct, ?_⟩
      rw [Real.dist_eq] at ht
      have := (abs_lt.mp ht).2
      linarith
    · exact hself hct.symm

/-- Uniformly shrinking joining paths give a continuous extension across every gap. -/
theorem continuous_interpolate (hf : Continuous f)
    (hp : ∀ ε > 0, ∃ δ > 0, ∀ a b : C.carrier,
      dist (f a) (f b) < δ → ∀ u, dist (p a b u) (f a) < ε) :
    Continuous (C.interpolate f p) := by
  rw [continuous_iff_continuousAt]
  intro t
  by_cases ht : (t : ℝ) ∈ C.carrier
  · rw [Metric.continuousAt_iff]
    intro ε hε
    obtain ⟨η, hη, hsmall⟩ := C.exists_small_gap_bound f p hf hp hε
    obtain ⟨a, ha, hleft⟩ := C.exists_left_control f p ⟨t, ht⟩ hε hη (hsmall ⟨t, ht⟩)
    obtain ⟨b, hb, hright⟩ := C.exists_right_control f p ⟨t, ht⟩ hε hη (hsmall ⟨t, ht⟩)
    refine ⟨min a b, lt_min ha hb, ?_⟩
    intro s hs
    rw [C.interpolate_eq f p ht]
    rcases le_total (s : ℝ) (t : ℝ) with hst | hts
    · exact hleft s (hs.trans_le (min_le_left _ _)) hst
    · exact hright s (hs.trans_le (min_le_right _ _)) hts
  · exact C.continuousAt_interpolate_of_notMem f p ht

omit p in
/-- A closed-interval-subset map into a compact locally path connected target extends. -/
theorem exists_continuous_extension [CompactSpace X] [LocallyPathConnectedSpace X]
    [PathConnectedSpace X] (hf : Continuous f) :
    ∃ g : C(unitInterval, X), ∀ (t : unitInterval) (ht : (t : ℝ) ∈ C.carrier),
      g t = f ⟨t, ht⟩ := by
  obtain ⟨p, hp⟩ := exists_uniform_small_path_family (X := X)
  let q : ∀ a b : C.carrier, Path (f a) (f b) := fun a b ↦ p (f a) (f b)
  have hq : ∀ ε > 0, ∃ δ > 0, ∀ a b : C.carrier,
      dist (f a) (f b) < δ → ∀ u, dist (q a b u) (f a) < ε := by
    intro ε hε
    obtain ⟨δ, hδ, hsmall⟩ := hp ε hε
    exact ⟨δ, hδ, fun a b hab ↦ hsmall (f a) (f b) hab⟩
  exact ⟨⟨C.interpolate f q, C.continuous_interpolate f q hf hq⟩,
    fun t ht ↦ C.interpolate_eq f q ht⟩

end TopologyByExample.Peano.IntervalClosedSet

end
end

end _Consolidated_016
