/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.SmallDisplacement.StairDef
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TopTools
public import TopologyByExample.OpenProblems.Solutions.TreeLike.SmallDisplacement

/-!
# A product construction for small-displacement fixed-point-free maps

Let `B` be a compact metrizable Hausdorff space, `f : B → B` a continuous map without fixed
points, `Z ⊆ B` a closed set mapped into itself by `f`, and `ζ ∈ Z`. Inside the countable power
`ℕ → B` consider the set `seqSpace ζ Z` of sequences that equal `ζ` before some index `k` and lie
in `Z` after it (the coordinate `k` is free). This set is closed (`isClosed_seqSpace`), hence
compact metrizable.

For each `N` the map `seqMap f N` keeps the coordinates below `N`, applies `f` at the coordinate
`N` and puts `ζ` at the coordinates beyond `N`. It maps `seqSpace ζ Z` into itself (this is where
`f '' Z ⊆ Z` is used) and has no fixed point, since it moves the coordinate `N`. As it fixes the
coordinates below `N`, its displacement is uniformly small for large `N` in any compatible metric.

To see that `seqSpace ζ Z` is tree-like, take continuous surjections `σ m : B → T m` onto
Hausdorff spaces, each determined by the next and jointly separating points. Applying `σ m` to the
first `m + 1` coordinates maps `seqSpace ζ Z` onto the staircase `stair (σ m ζ) (σ m '' Z) m`
(`sigmaMap`, `sigmaMap_surjective`); these maps again form a separating sequence, so
`seqSpace ζ Z` has tree covers as soon as every staircase does (`hasTreeCovers_seqSpace`). The
conclusion `not_lewis28_of_fpf_of_stair` then gives a negative answer to Bellamy's question
whether a tree-like continuum has an `ε > 0` such that every map moving each point less than `ε`
has a fixed point.

The space and the maps follow the proof of Theorem 4.2 of P. Minc, *A tree-like continuum
admitting fixed point free maps with arbitrarily small trajectories*, Topology Appl. 46 (1992),
99-106, with a single factor `B` in place of the paper's sequence of factors (only
fixed-point-freeness is needed here, not the absence of periodic points of small period). The
proof of tree-likeness through maps onto staircases is the agents' own; it replaces the paper's
Proposition 4.1, whose proof rests on results of Case-Chamberlin and Sher that were not obtained.
The argument has not been checked by a human and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TreeLike.SmallDisplacement

variable {B : Type*} [TopologicalSpace B]

/-- The sequences in `B` that equal `ζ` before some index `k` and lie in `Z` after it. -/
def seqSpace (ζ : B) (Z : Set B) : Set (ℕ → B) :=
  {x | ∃ k, (∀ j < k, x j = ζ) ∧ ∀ j, k < j → x j ∈ Z}

/-- If `ζ ∈ Z` and `Z` is closed in a T1 space, then `seqSpace ζ Z` is closed. -/
theorem isClosed_seqSpace [T1Space B] {ζ : B} {Z : Set B} (hZ : IsClosed Z) (hζ : ζ ∈ Z) :
    IsClosed (seqSpace ζ Z) := by
  classical
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  have hex : ∃ k, x k ≠ ζ := by
    by_contra h
    push Not at h
    exact hx ⟨0, fun j hj ↦ absurd hj (Nat.not_lt_zero j), fun j _ ↦ (h j).symm ▸ hζ⟩
  let k := Nat.find hex
  have hk : x k ≠ ζ := Nat.find_spec hex
  have hbelow : ∀ j < k, x j = ζ := fun j hj ↦ by
    by_contra h
    exact Nat.find_min hex hj h
  obtain ⟨j, hkj, hj⟩ : ∃ j, k < j ∧ x j ∉ Z := by
    by_contra h
    push Not at h
    exact hx ⟨k, hbelow, h⟩
  refine ⟨{y | y k ≠ ζ ∧ y j ∉ Z}, ?_, ?_, ⟨hk, hj⟩⟩
  · rintro y ⟨hyk, hyj⟩ ⟨k', hk'1, hk'2⟩
    rcases lt_trichotomy k' k with h | h | h
    · exact hyj (hk'2 j (h.trans hkj))
    · exact hyj (hk'2 j (h ▸ hkj))
    · exact hyk (hk'1 k h)
  · exact ((isOpen_compl_singleton.preimage (continuous_apply k)).inter
      ((continuous_apply j : Continuous fun y : ℕ → B ↦ y j).isOpen_preimage _
        hZ.isOpen_compl))

/-- The underlying map of `seqMap`: keep the coordinates below `N`, apply `f` at `N`, and put `ζ`
beyond `N`. -/
def seqMapFun (f : B → B) (ζ : B) (N : ℕ) (x : ℕ → B) : ℕ → B :=
  fun j ↦ if j < N then x j else if j = N then f (x N) else ζ

/-- `seqMapFun f ζ N` is continuous when `f` is. -/
theorem continuous_seqMapFun {f : B → B} (hf : Continuous f) (ζ : B) (N : ℕ) :
    Continuous (seqMapFun f ζ N) := by
  refine continuous_pi fun j ↦ ?_
  unfold seqMapFun
  split_ifs
  · exact continuous_apply j
  · exact hf.comp (continuous_apply N)
  · exact continuous_const

omit [TopologicalSpace B] in
/-- `seqMapFun f ζ N` maps `seqSpace ζ Z` into itself when `f` maps `Z` into itself and `ζ ∈ Z`. -/
theorem mapsTo_seqMapFun {f : B → B} {ζ : B} {Z : Set B} (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (N : ℕ) : MapsTo (seqMapFun f ζ N) (seqSpace ζ Z) (seqSpace ζ Z) := by
  rintro x ⟨k, hk1, hk2⟩
  by_cases hkN : k < N
  · refine ⟨k, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [seqMapFun, ite_eq_left (hj.trans hkN), hk1 j hj]
    · simp only [seqMapFun]
      split_ifs with h1 h2
      · exact hk2 j hj
      · exact hfZ (hk2 N hkN)
      · exact hζ
  · refine ⟨N, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [seqMapFun, ite_eq_left hj]
      exact hk1 j (lt_of_lt_of_le hj (not_lt.mp hkN))
    · simp only [seqMapFun, ite_eq_right (not_lt.mpr hj.le), ite_eq_right hj.ne']
      exact hζ

/-- The self-map of `seqSpace ζ Z` that keeps the coordinates below `N`, applies `f` at the
coordinate `N` and puts `ζ` at the coordinates beyond `N`. -/
def seqMap {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z) (N : ℕ) :
    C(seqSpace ζ Z, seqSpace ζ Z) where
  toFun x := ⟨seqMapFun f ζ N x, mapsTo_seqMapFun hfZ hζ N x.property⟩
  continuous_toFun :=
    ((continuous_seqMapFun f.continuous ζ N).comp continuous_subtypeVal).subtype_mk _

/-- `seqMap` does not change the coordinates below `N`. -/
theorem seqMap_apply_of_lt {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    {N j : ℕ} (hj : j < N) (x : seqSpace ζ Z) : (seqMap f hfZ hζ N x).val j = x.val j := by
  change seqMapFun f ζ N x.val j = x.val j
  simp only [seqMapFun, ite_eq_left hj]

/-- `seqMap` applies `f` at the coordinate `N`. -/
theorem seqMap_apply_self {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (N : ℕ) (x : seqSpace ζ Z) : (seqMap f hfZ hζ N x).val N = f (x.val N) := by
  change seqMapFun f ζ N x.val N = f (x.val N)
  simp only [seqMapFun, lt_irrefl, ite_false, ite_true]

/-- If `f` has no fixed point then neither has `seqMap`. -/
theorem seqMap_ne {ζ : B} {Z : Set B} (f : C(B, B)) (hfZ : MapsTo f Z Z) (hζ : ζ ∈ Z)
    (hf : ∀ b, f b ≠ b) (N : ℕ) (x : seqSpace ζ Z) : seqMap f hfZ hζ N x ≠ x := by
  intro h
  apply hf (x.val N)
  rw [← seqMap_apply_self f hfZ hζ N x, h]

section Sigma

variable {T : ℕ → Type*} [∀ m, TopologicalSpace (T m)] {ζ : B} {Z : Set B}

/-- Applying `σ m` to the first `m + 1` coordinates maps `seqSpace ζ Z` into the staircase of
`σ m ζ` and `σ m '' Z`. -/
theorem mapsTo_sigma (σ : ∀ m, C(B, T m)) (m : ℕ) (x : ℕ → B) (hx : x ∈ seqSpace ζ Z) :
    (fun j : Fin (m + 1) ↦ σ m (x j)) ∈ stair (σ m ζ) (σ m '' Z) m := by
  obtain ⟨k, hk1, hk2⟩ := hx
  by_cases hkm : k ≤ m
  · refine ⟨⟨k, Nat.lt_succ_of_le hkm⟩, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · simp only [hk1 j hj]
    · exact mem_image_of_mem _ (hk2 j hj)
  · refine ⟨Fin.last m, fun j hj ↦ ?_, fun j hj ↦ absurd hj (not_lt.mpr (Fin.le_last j))⟩
    have hj' : (j : ℕ) < m := hj
    simp only [hk1 j (hj'.trans (not_le.mp hkm))]

/-- The map from `seqSpace ζ Z` to the staircase of `σ m ζ` and `σ m '' Z` applying `σ m` to the
first `m + 1` coordinates. -/
def sigmaMap (σ : ∀ m, C(B, T m)) (m : ℕ) : C(seqSpace ζ Z, stair (σ m ζ) (σ m '' Z) m) where
  toFun x := ⟨fun j ↦ σ m (x.val j), mapsTo_sigma σ m x.val x.property⟩
  continuous_toFun := (continuous_pi fun j : Fin (m + 1) ↦
    (σ m).continuous.comp ((continuous_apply (j : ℕ)).comp continuous_subtypeVal)).subtype_mk _

/-- The coordinates of `sigmaMap σ m x`. -/
theorem sigmaMap_apply (σ : ∀ m, C(B, T m)) (m : ℕ) (x : seqSpace ζ Z) (j : Fin (m + 1)) :
    (sigmaMap σ m x).val j = σ m (x.val j) := rfl

/-- If `σ m` is surjective and `ζ ∈ Z`, then `sigmaMap σ m` is surjective. -/
theorem sigmaMap_surjective (σ : ∀ m, C(B, T m)) (m : ℕ) (hs : Function.Surjective (σ m))
    (hζ : ζ ∈ Z) : Function.Surjective (sigmaMap (ζ := ζ) (Z := Z) σ m) := by
  classical
  rintro ⟨v, k, hk1, hk2⟩
  choose g hg using hs
  let zp : T m → B := fun t ↦ if h : t ∈ σ m '' Z then h.choose else ζ
  have hzpZ : ∀ t, zp t ∈ Z := fun t ↦ by
    by_cases h : t ∈ σ m '' Z
    · simp only [zp, dite_eq_left h]
      exact h.choose_spec.1
    · simp only [zp, dite_eq_right h]
      exact hζ
  have hzpσ : ∀ t ∈ σ m '' Z, σ m (zp t) = t := fun t h ↦ by
    simp only [zp, dite_eq_left h]
    exact h.choose_spec.2
  let x : ℕ → B := fun i ↦
    if h : i < m + 1 then
      (if (⟨i, h⟩ : Fin (m + 1)) < k then ζ
        else if (⟨i, h⟩ : Fin (m + 1)) = k then g (v k) else zp (v ⟨i, h⟩))
    else ζ
  have hx : x ∈ seqSpace ζ Z := by
    refine ⟨k, fun j hj ↦ ?_, fun j hj ↦ ?_⟩
    · have hjm : j < m + 1 := hj.trans k.isLt
      have hjk : (⟨j, hjm⟩ : Fin (m + 1)) < k := hj
      simp only [x, dite_eq_left hjm, ite_eq_left hjk]
    · by_cases hjm : j < m + 1
      · have hjk : k < (⟨j, hjm⟩ : Fin (m + 1)) := hj
        simp only [x, dite_eq_left hjm, ite_eq_right (not_lt.mpr hjk.le), ite_eq_right hjk.ne']
        exact hzpZ _
      · simp only [x, dite_eq_right hjm]
        exact hζ
  refine ⟨⟨x, hx⟩, Subtype.ext (funext fun j ↦ ?_)⟩
  rw [sigmaMap_apply]
  have hj : (j : ℕ) < m + 1 := j.isLt
  simp only [x, dite_eq_left hj, Fin.eta]
  split_ifs with h1 h2
  · exact (hk1 j h1).symm
  · rw [hg, h2]
  · exact hzpσ _ (hk2 j (lt_of_le_of_ne (not_lt.mp h1) (Ne.symm h2)))

/-- If `σ (m + 1)` determines `σ m`, then `sigmaMap σ (m + 1)` determines `sigmaMap σ m`. -/
theorem sigmaMap_mono (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b') (m : ℕ) (x x' : seqSpace ζ Z)
    (h : sigmaMap σ (m + 1) x = sigmaMap σ (m + 1) x') : sigmaMap σ m x = sigmaMap σ m x' := by
  refine Subtype.ext (funext fun j ↦ ?_)
  rw [sigmaMap_apply, sigmaMap_apply]
  apply hmono
  have := congrArg (fun v ↦ v.val ⟨j, by omega⟩) h
  simpa only [sigmaMap_apply] using this

/-- Agreement under `σ n` implies agreement under `σ m` for `m ≤ n`, when each `σ (k + 1)`
determines `σ k`. -/
theorem sigma_eq_of_le (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b') {m n : ℕ} (hmn : m ≤ n)
    {b b' : B} (h : σ n b = σ n b') : σ m b = σ m b' := by
  induction n, hmn using Nat.le_induction with
  | base => exact h
  | succ n _ ih => exact ih (hmono n b b' h)

/-- If the `σ m` separate points of `B`, then the maps `sigmaMap σ m` separate points of
`seqSpace ζ Z`. -/
theorem sigmaMap_sep (σ : ∀ m, C(B, T m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b') (x x' : seqSpace ζ Z) (hne : x ≠ x') :
    ∃ m, sigmaMap σ m x ≠ sigmaMap σ m x' := by
  obtain ⟨j, hj⟩ : ∃ j, x.val j ≠ x'.val j := by
    by_contra h
    push Not at h
    exact hne (Subtype.ext (funext h))
  obtain ⟨m₀, hm₀⟩ := hsep _ _ hj
  refine ⟨max m₀ j, fun h ↦ hm₀ (sigma_eq_of_le σ hmono (le_max_left m₀ j) ?_)⟩
  have := congrArg (fun v ↦ v.val ⟨j, Nat.lt_succ_of_le (le_max_right m₀ j)⟩) h
  simpa only [sigmaMap_apply] using this

end Sigma

/-- `seqSpace ζ Z` has tree covers when `B` is compact metrizable, `Z` is closed and contains
`ζ`, and there is a separating sequence of continuous surjections `σ m` of `B` onto Hausdorff
spaces, each determined by the next, such that every staircase of `σ m ζ` and `σ m '' Z` has tree
covers. -/
theorem hasTreeCovers_seqSpace [CompactSpace B] [MetrizableSpace B]
    {T : ℕ → Type*} [∀ m, TopologicalSpace (T m)] [∀ m, T2Space (T m)] (σ : ∀ m, C(B, T m))
    (hsurj : ∀ m, Function.Surjective (σ m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b') {ζ : B} {Z : Set B} (hZ : IsClosed Z)
    (hζ : ζ ∈ Z) (hstair : ∀ m, HasTreeCovers (stair (σ m ζ) (σ m '' Z) m)) :
    HasTreeCovers (seqSpace ζ Z) := by
  have : CompactSpace (seqSpace ζ Z) :=
    isCompact_iff_compactSpace.mp (isClosed_seqSpace hZ hζ).isCompact
  exact PeriodicPointFree.hasTreeCovers_of_separating (sigmaMap σ)
    (fun m ↦ sigmaMap_surjective σ m (hsurj m) hζ) (sigmaMap_mono σ hmono)
    (sigmaMap_sep σ hmono hsep) hstair

open TopologyByExample.OpenProblems in
/-- A negative answer to Bellamy's small-displacement question for tree-like continua, from one
compact metrizable Hausdorff space `B` with two points, a fixed-point-free self-map `f`, a closed
set `Z` mapped into itself by `f`, a point `ζ ∈ Z`, and a separating sequence of continuous
surjections `σ m` onto Hausdorff spaces, each determined by the next, whose staircases of `σ m ζ`
and `σ m '' Z` have tree covers. The space `seqSpace ζ Z` is then a tree-like continuum, and the
maps `seqMap f N` are fixed-point free with displacement tending to zero. The space and the maps
follow P. Minc (1992), Theorem 4.2, with one factor `B`. -/
theorem not_lewis28_of_fpf_of_stair {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B]
    [MetrizableSpace B] [Nontrivial B] (f : C(B, B)) (hf : ∀ b, f b ≠ b) {Z : Set B}
    (hZ : IsClosed Z) (hfZ : Set.MapsTo f Z Z) {ζ : B} (hζ : ζ ∈ Z)
    {T : ℕ → Type} [∀ m, TopologicalSpace (T m)] [∀ m, T2Space (T m)] (σ : ∀ m, C(B, T m))
    (hsurj : ∀ m, Function.Surjective (σ m))
    (hmono : ∀ m b b', σ (m + 1) b = σ (m + 1) b' → σ m b = σ m b')
    (hsep : ∀ b b', b ≠ b' → ∃ m, σ m b ≠ σ m b')
    (hstair : ∀ m, HasTreeCovers (stair (σ m ζ) (σ m '' Z) m)) :
    ¬ PearlTopologyProceedings2.Lewis28BellamyTreeLikeSmallDisplacementFpp := by
  intro H
  have : CompactSpace (seqSpace ζ Z) :=
    isCompact_iff_compactSpace.mp (isClosed_seqSpace hZ hζ).isCompact
  let e : B → seqSpace ζ Z := fun b ↦ ⟨fun j ↦ if j = 0 then b else ζ, 0,
    fun j hj ↦ absurd hj (Nat.not_lt_zero j),
    fun j hj ↦ by simp only [ite_eq_right hj.ne']; exact hζ⟩
  have : Nontrivial (seqSpace ζ Z) := by
    obtain ⟨b, b', hbb'⟩ := exists_pair_ne B
    refine ⟨e b, e b', fun h ↦ hbb' ?_⟩
    simpa [e] using congrArg (fun x : seqSpace ζ Z ↦ x.val 0) h
  have htree := hasTreeCovers_seqSpace σ hsurj hmono hsep hZ hζ hstair
  let M : MetricSpace (seqSpace ζ Z) := metrizableSpaceMetric (seqSpace ζ Z)
  obtain ⟨ε, hε, hfix⟩ :=
    H (seqSpace ζ Z) (PeriodicPointFree.isTreeLikeContinuum_of_hasTreeCovers htree)
  obtain ⟨N, hN⟩ := exists_dist_lt_of_forall_lt_eq (fun n (x : seqSpace ζ Z) ↦ x.val n)
    (fun n ↦ (continuous_apply n).comp continuous_subtypeVal)
    (fun x y h ↦ Subtype.ext (funext h)) hε
  obtain ⟨x, hx⟩ := hfix (seqMap f hfZ hζ N) (seqMap f hfZ hζ N).continuous
    fun x ↦ hN _ _ fun n hn ↦ (seqMap_apply_of_lt f hfZ hζ hn x).symm
  exact seqMap_ne f hfZ hζ hf N x hx

end TopologyByExample.TreeLike.SmallDisplacement
