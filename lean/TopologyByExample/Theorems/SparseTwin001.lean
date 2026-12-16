/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.AlexandrovDiscrete
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.LocallyCompact
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Order.Basic
public import TopologyByExample.Theorems.GridProperties

/-!
# `TopologyByExample.Theorems.SparseTwin001`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AlexandrovCountablyParacompact
section _Consolidated_001

/-!
# Locally Relatively Compact Alexandrov Spaces are Countably Paracompact

This module proves that every locally relatively compact Alexandrov-discrete topological space is
countably paracompact (`countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact`).

Given a countable open cover `U = {u₀, u₁, …}`, we define `Vₙ` to be the union of the minimal open
neighbourhoods `minOpen x` over all `x` whose least cover index is `n`. For any point `z`, pick an
open neighbourhood `W ∋ z` whose closure is compact; then `closure W ⊆ ⋃_{k < N} uₖ` for some `N`.
If `y ∈ Vₘ ∩ W` with `y ∈ minOpen x`, then every open neighbourhood of `x` contains `minOpen x`
and hence meets `W` at `y`, so `x ∈ closure W`, forcing `m < N`. Thus `W` meets only finitely many
`Vₘ`.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

universe u

/-- Every locally relatively compact Alexandrov-discrete space is countably paracompact. -/
theorem countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact
    {X : Type u} [TopologicalSpace X] [AlexandrovDiscrete X] [LocallyRelativelyCompactSpace X] :
    CountablyParacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  rcases eq_empty_or_nonempty U with rfl | hUne
  · refine ⟨∅, fun _ h ↦ h.elim, ?_, fun x ↦ ⟨univ, univ_mem, toFinite _⟩, fun _ h ↦ h.elim⟩
    simpa using hUcov
  obtain ⟨u, hu_range⟩ := hUc.exists_eq_range hUne
  have hu_mem : ∀ n : ℕ, u n ∈ U := fun n ↦ hu_range ▸ mem_range_self n
  have hu_open : ∀ n : ℕ, IsOpen (u n) := fun n ↦ hUo (u n) (hu_mem n)
  have hu_cov : ∀ x : X, ∃ n : ℕ, x ∈ u n := fun x ↦ by
    have hx : x ∈ ⋃₀ U := by rw [hUcov]; exact mem_univ x
    obtain ⟨s, hsU, hxs⟩ := mem_sUnion.mp hx
    rw [hu_range] at hsU
    obtain ⟨n, rfl⟩ := hsU
    exact ⟨n, hxs⟩
  let minOpen : X → Set X := fun x ↦ ⋂₀ {O : Set X | IsOpen O ∧ x ∈ O}
  have hmin_open : ∀ x : X, IsOpen (minOpen x) := fun x ↦
    isOpen_sInter fun _ hO ↦ hO.1
  have hmin_mem : ∀ x : X, x ∈ minOpen x := fun x ↦
    mem_sInter.mpr fun _ hO ↦ hO.2
  have hmin_sub : ∀ {x : X} {O : Set X}, IsOpen O → x ∈ O → minOpen x ⊆ O :=
    fun hOo hxO ↦ sInter_subset_of_mem ⟨hOo, hxO⟩
  let idx : X → ℕ := fun x ↦ Nat.find (hu_cov x)
  have hidx_mem : ∀ x : X, x ∈ u (idx x) := fun x ↦ Nat.find_spec (hu_cov x)
  have hidx_min : ∀ (x : X) (k : ℕ), k < idx x → x ∉ u k := fun x k hk ↦
    Nat.find_min (hu_cov x) hk
  let V : ℕ → Set X := fun n ↦ ⋃₀ {s : Set X | ∃ x : X, idx x = n ∧ s = minOpen x}
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    isOpen_sUnion (by rintro _ ⟨x, _, rfl⟩; exact hmin_open x)
  have hVsub : ∀ n, V n ⊆ u n := fun n y hy ↦ by
    obtain ⟨_, ⟨x, rfl, rfl⟩, hyx⟩ := mem_sUnion.mp hy
    exact hmin_sub (hu_open (idx x)) (hidx_mem x) hyx
  have hVcov : ⋃₀ range V = univ := by
    ext x
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨V (idx x), ⟨idx x, rfl⟩, mem_sUnion.mpr ⟨minOpen x, ⟨x, rfl, rfl⟩, hmin_mem x⟩⟩
  have hVlf : LocallyFinite (fun v : range V ↦ (v : Set X)) := by
    intro z
    obtain ⟨W, hWo, hzW, hWcomp⟩ :=
      LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure z
    have hcovW : closure W ⊆ ⋃ n : ℕ, u n := fun x _ ↦
      mem_iUnion.mpr (hu_cov x)
    obtain ⟨t, ht⟩ := hWcomp.elim_finite_subcover u hu_open hcovW
    let N : ℕ := t.sup id + 1
    refine ⟨W, hWo.mem_nhds hzW, ?_⟩
    have hsub : {v : range V | ((v : Set X) ∩ W).Nonempty} ⊆
        (fun n ↦ (⟨V n, mem_range_self n⟩ : range V)) '' (Finset.range N : Set ℕ) := by
      rintro ⟨v, ⟨m, rfl⟩⟩ ⟨y, hyV, hyW⟩
      obtain ⟨_, ⟨x, rfl, rfl⟩, hyx⟩ := mem_sUnion.mp hyV
      have hxcl : x ∈ closure W := by
        rw [mem_closure_iff]
        intro O hOo hxO
        exact ⟨y, hmin_sub hOo hxO hyx, hyW⟩
      have hxU := ht hxcl
      simp only [mem_iUnion, exists_prop] at hxU
      obtain ⟨k, hkt, hxk⟩ := hxU
      have hle : idx x ≤ k := Nat.find_min' (hu_cov x) hxk
      have hklt : k < N := Nat.lt_succ_of_le (Finset.le_sup (f := id) hkt)
      exact ⟨idx x, Finset.mem_coe.mpr (Finset.mem_range.mpr (lt_of_le_of_lt hle hklt)), rfl⟩
    exact ((Finset.range N).finite_toSet.image _).subset hsub
  refine ⟨range V, ?_, hVcov, hVlf, ?_⟩
  · rintro _ ⟨n, rfl⟩; exact hVo n
  · rintro _ ⟨n, rfl⟩; exact ⟨u n, hu_mem n, hVsub n⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompletelyRegularPseudocompactBaire
section _Consolidated_002

/-!
# Completely regular pseudocompact spaces are Baire spaces

Let `f n` be dense open sets and `W` a nonempty open set missing `⋂ n, f n`. By regularity choose
nonempty open sets `U 0 = W` and `U (n + 1)` with closure inside `U n ∩ f n`. The closures of the
`U (n + 1)` have empty intersection, so the sets `U (n + 1)` form a locally finite family. By
complete regularity pick continuous `h n : X → [0, 1]` vanishing off `U (n + 1)` and equal to `1`
at some point of it. The locally finite sum `∑ n, n * h n` is continuous and unbounded, which a
pseudocompact space does not allow. No `T₁` axiom is assumed.

Main result: `TopologyByExample.PseudocompactSpace.baireSpace_of_completelyRegular`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace PseudocompactSpace

/-- A completely regular pseudocompact space is a Baire space. -/
theorem baireSpace_of_completelyRegular [CompletelyRegularSpace X] [PseudocompactSpace X] :
    BaireSpace X := by
  refine ⟨fun f hfo hfd => ?_⟩
  rw [dense_iff_inter_open]
  intro W hW hWne
  by_contra hempty
  rw [not_nonempty_iff_eq_empty] at hempty
  let S := {V : Set X // IsOpen V ∧ V.Nonempty}
  have step : ∀ (n : ℕ) (V : S), ∃ V' : S, closure V'.val ⊆ V.val ∩ f n := by
    intro n V
    obtain ⟨x, hxV, hxf⟩ := (hfd n).inter_open_nonempty V.val V.property.1 V.property.2
    obtain ⟨t, ht, htc, hts⟩ := exists_mem_nhds_isClosed_subset
      ((V.property.1.inter (hfo n)).mem_nhds ⟨hxV, hxf⟩)
    exact ⟨⟨interior t, isOpen_interior, x, mem_interior_iff_mem_nhds.2 ht⟩,
      (closure_minimal interior_subset htc).trans hts⟩
  choose g hg using step
  let U : ℕ → S := fun n => Nat.rec ⟨W, hW, hWne⟩ (fun n V => g n V) n
  have hU : ∀ n, closure (U (n + 1)).val ⊆ (U n).val ∩ f n := fun n => hg n (U n)
  have hanti : Antitone fun n => (U n).val :=
    antitone_nat_of_succ_le fun n => subset_closure.trans ((hU n).trans inter_subset_left)
  -- every point avoids the closure of some `U (n + 1)`
  have hex : ∀ x, ∃ N, x ∉ closure (U (N + 1)).val := by
    intro x
    by_contra h
    push Not at h
    have hxW : x ∈ W := ((hU 0) (h 0)).1
    have hxf : x ∈ ⋂ n, f n := mem_iInter.2 fun n => ((hU n) (h n)).2
    have : x ∈ W ∩ ⋂ n, f n := ⟨hxW, hxf⟩
    rw [hempty] at this
    exact this
  -- bump functions
  have bump : ∀ n, ∃ x ∈ (U (n + 1)).val, ∃ h : X → ℝ, Continuous h ∧ h x = 1 ∧
      (∀ y, 0 ≤ h y) ∧ support h ⊆ (U (n + 1)).val := by
    intro n
    obtain ⟨x, hx⟩ := (U (n + 1)).property.2
    obtain ⟨φ, hφc, hφx, hφK⟩ := CompletelyRegularSpace.completely_regular x _
      (U (n + 1)).property.1.isClosed_compl (fun h => h hx)
    refine ⟨x, hx, fun y => 1 - (φ y : ℝ), continuous_const.sub
      (continuous_subtypeVal.comp hφc), by simp [hφx], fun y => by
        simp only [sub_nonneg]; exact (φ y).property.2, fun y hy => ?_⟩
    by_contra hyU
    exact hy (by simp [hφK hyU])
  choose x hx h hhc hhx hhnn hhs using bump
  let term : ℕ → X → ℝ := fun n y => (n : ℝ) * h n y
  have hlf : LocallyFinite fun n => support (term n) := by
    refine LocallyFinite.subset (f := fun n => (U (n + 1)).val) ?_
      (fun n y hy => hhs n fun h0 => hy (by simp [term, h0]))
    intro y
    obtain ⟨N, hN⟩ := hex y
    refine ⟨(closure (U (N + 1)).val)ᶜ, isClosed_closure.isOpen_compl.mem_nhds hN,
      (finite_lt_nat N).subset fun n hn => ?_⟩
    by_contra hnN
    obtain ⟨z, hz1, hz2⟩ := hn
    exact hz2 (subset_closure (hanti (Nat.succ_le_succ (not_lt.1 hnN)) hz1))
  let F : C(X, ℝ) := ⟨fun y => ∑ᶠ n, term n y,
    continuous_finsum (fun n => continuous_const.mul (hhc n)) hlf⟩
  obtain ⟨M, hM⟩ := (PseudocompactSpace.bddAbove_and_bddBelow_range F).1
  set m := ⌈M⌉₊ + 1
  have hle : term m (x m) ≤ F (x m) :=
    single_le_finsum m ((hlf.point_finite (x m)).subset fun n hn => hn)
      fun n => mul_nonneg n.cast_nonneg (hhnn n _)
  have hterm : term m (x m) = m := by simp [term, hhx]
  have hFM : F (x m) ≤ M := hM ⟨x m, rfl⟩
  have : (m : ℝ) ≤ M := hterm ▸ hle.trans hFM
  have : ((⌈M⌉₊ : ℕ) : ℝ) + 1 ≤ M := by exact_mod_cast this
  linarith [Nat.le_ceil M]

end PseudocompactSpace

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.InfiniteThinning
section _Consolidated_003

/-!
# Helpers: splitting infinite sets, and sequential discreteness from thinning

Two elementary facts used by several examples.

* An infinite set contains an infinite subset that does not belong to a given ultrafilter: split
  the set into two disjoint infinite halves, and the ultrafilter contains at most one of them.
* A `T₁` space in which every point has, for each infinite set, an open neighbourhood missing
  infinitely many of its points is sequentially discrete.

The declarations are in the namespace `TopologyByExample.InfiniteThinning`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.InfiniteThinning

/-- An infinite set is the union of two disjoint infinite subsets (we only need the two
subsets). -/
theorem exists_disjoint_infinite_subsets {α : Type*} {R : Set α} (hR : R.Infinite) :
    ∃ R₁ ⊆ R, ∃ R₂ ⊆ R, R₁.Infinite ∧ R₂.Infinite ∧ Disjoint R₁ R₂ := by
  let e := hR.natEmbedding R
  have he : Function.Injective fun k : ℕ ↦ (e k : α) :=
    Subtype.val_injective.comp e.injective
  refine ⟨range fun k ↦ (e (2 * k) : α), ?_, range fun k ↦ (e (2 * k + 1) : α), ?_,
    infinite_range_of_injective (he.comp fun a b h ↦ by simpa using h),
    infinite_range_of_injective (he.comp fun a b h ↦ by simpa using h), ?_⟩
  · rintro _ ⟨k, rfl⟩; exact (e _).property
  · rintro _ ⟨k, rfl⟩; exact (e _).property
  · rw [disjoint_iff_forall_ne]
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ h
    have := he h
    omega

/-- An infinite set has an infinite subset outside a given ultrafilter. -/
theorem exists_infinite_subset_notMem {α : Type*} {R : Set α} (hR : R.Infinite)
    (u : Ultrafilter α) : ∃ H ⊆ R, H.Infinite ∧ H ∉ u := by
  obtain ⟨R₁, h₁, R₂, h₂, hi₁, hi₂, hd⟩ := exists_disjoint_infinite_subsets hR
  by_cases hm : R₁ ∈ u
  · refine ⟨R₂, h₂, hi₂, fun hm₂ ↦ ?_⟩
    have h := inter_mem hm hm₂
    rw [hd.inter_eq] at h
    exact u.empty_notMem h
  · exact ⟨R₁, h₁, hi₁, hm⟩

/-- An infinite set has an infinite subset outside two given ultrafilters. -/
theorem exists_infinite_subset_notMem₂ {α : Type*} {R : Set α} (hR : R.Infinite)
    (u v : Ultrafilter α) : ∃ H ⊆ R, H.Infinite ∧ H ∉ u ∧ H ∉ v := by
  obtain ⟨H₁, h₁, hi₁, hu⟩ := exists_infinite_subset_notMem hR u
  obtain ⟨H₂, h₂, hi₂, hv⟩ := exists_infinite_subset_notMem hi₁ v
  exact ⟨H₂, h₂.trans h₁, hi₂, fun h ↦ hu (mem_of_superset h h₂), hv⟩

variable {X : Type*} [TopologicalSpace X]

/-- A `T₁` space is sequentially discrete if every point has, for each infinite set, an open
neighbourhood missing infinitely many of its points. -/
theorem sequentiallyDiscreteSpace_of_thinning [T1Space X] (hT : ∀ A : Set X, A.Infinite → ∀ x : X,
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite) :
    SequentiallyDiscreteSpace X := by
  refine ⟨fun u x hu ↦ ?_⟩
  by_contra hne
  rw [not_eventually] at hne
  have hN : {n | u n ≠ x}.Infinite := Nat.frequently_atTop_iff_infinite.1 hne
  set A := u '' {n | u n ≠ x}
  by_cases hA : A.Finite
  · have hxA : x ∉ A := by rintro ⟨n, hn, h⟩; exact hn h
    have hev := hu (hA.isClosed.isOpen_compl.mem_nhds hxA)
    rw [← Nat.cofinite_eq_atTop] at hev
    refine hN (hev.subset fun n hn ↦ ?_)
    exact fun h ↦ h ⟨n, hn, rfl⟩
  · obtain ⟨U, hU, hxU, hAU⟩ := hT A hA x
    have hev := hu (hU.mem_nhds hxU)
    rw [← Nat.cofinite_eq_atTop] at hev
    have hsub : A \ U ⊆ u '' {n | u n ∉ U} := by
      rintro y ⟨⟨n, -, rfl⟩, h⟩
      exact ⟨n, h, rfl⟩
    exact hAU ((hev.image u).subset hsub)

end TopologyByExample.InfiniteThinning

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ScatteredOrderZeroDimensional
section _Consolidated_004

/-!
# Scattered linearly ordered spaces are zero-dimensional

In a scattered linearly ordered topological space, every nondegenerate closed interval `[a, b]`
contains a jump `c < d` (no point strictly between them): otherwise every point of `[a, b]` would
be an accumulation point of `[a, b]`, so `[a, b]` would be a nonempty dense-in-itself set. For a
jump `c < d` the ray `(-∞, c] = (-∞, d)` is clopen. Given an open neighbourhood `U` of `x`, choose
`[x, e) ⊆ U` and `(e', x] ⊆ U` when `x` is not extremal, take jumps in `[x, e]` and `[e', x]`,
and intersect the two resulting clopen rays to get a clopen neighbourhood of `x` inside `U`.

Main result: `TopologyByExample.zeroDimensionalSpace_of_scattered`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]

/-- Every nondegenerate closed interval of a scattered linearly ordered space contains a jump. -/
theorem exists_jump_of_lt [ScatteredSpace X] {a b : X} (hab : a < b) :
    ∃ c d, a ≤ c ∧ c < d ∧ d ≤ b ∧ ∀ z, ¬ (c < z ∧ z < d) := by
  by_contra h
  push Not at h
  have hpre : Preperfect (Icc a b) := by
    intro y hy
    rw [accPt_iff_frequently, frequently_iff]
    intro N hN
    by_cases hyb : y < b
    · obtain ⟨e, he, hsub⟩ := exists_Ico_subset_of_mem_nhds hN ⟨b, hyb⟩
      obtain ⟨z, hz₁, hz₂⟩ := h y (min e b) hy.1 (lt_min he hyb) (min_le_right _ _)
      exact ⟨z, hsub ⟨hz₁.le, hz₂.trans_le (min_le_left _ _)⟩, hz₁.ne',
        hy.1.trans hz₁.le, hz₂.le.trans (min_le_right _ _)⟩
    · have hay : a < y := hab.trans_le (not_lt.1 hyb)
      obtain ⟨e, he, hsub⟩ := exists_Ioc_subset_of_mem_nhds hN ⟨a, hay⟩
      obtain ⟨z, hz₁, hz₂⟩ := h (max e a) y (le_max_right _ _) (max_lt he hay) hy.2
      exact ⟨z, hsub ⟨(le_max_left _ _).trans_lt hz₁, hz₂.le⟩, hz₂.ne,
        (le_max_right _ _).trans hz₁.le, hz₂.le.trans hy.2⟩
  exact (nonempty_Icc.2 hab.le).ne_empty (ScatteredSpace.eq_empty_of_preperfect _ hpre)

/-- At a jump `c < d`, the ray `(-∞, c]` is clopen. -/
theorem isClopen_Iic_of_jump {c d : X} (h : ∀ z, ¬ (c < z ∧ z < d)) (hcd : c < d) :
    IsClopen (Iic c) := by
  have : Iic c = Iio d := by
    ext z
    simp only [mem_Iic, mem_Iio]
    exact ⟨fun hz ↦ hz.trans_lt hcd, fun hz ↦ not_lt.1 fun hcz ↦ h z ⟨hcz, hz⟩⟩
  exact ⟨isClosed_Iic, this ▸ isOpen_Iio⟩

/-- At a jump `c < d`, the ray `[d, ∞)` is clopen. -/
theorem isClopen_Ici_of_jump {c d : X} (h : ∀ z, ¬ (c < z ∧ z < d)) (hcd : c < d) :
    IsClopen (Ici d) := by
  have : Ici d = Ioi c := by
    ext z
    simp only [mem_Ici, mem_Ioi]
    exact ⟨fun hz ↦ hcd.trans_le hz, fun hz ↦ not_lt.1 fun hzd ↦ h z ⟨hz, hzd⟩⟩
  exact ⟨isClosed_Ici, this ▸ isOpen_Ioi⟩

/-- A scattered linearly ordered space is zero-dimensional. -/
theorem zeroDimensionalSpace_of_scattered [ScatteredSpace X] : ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen)
    fun x U hxU hU ↦ ?_
  have hN : U ∈ 𝓝 x := hU.mem_nhds hxU
  have hR : ∃ R : Set X, IsClopen R ∧ x ∈ R ∧ ∀ z ∈ R, x ≤ z → z ∈ U := by
    by_cases hmax : ∃ u, x < u
    · obtain ⟨e, he, hsub⟩ := exists_Ico_subset_of_mem_nhds hN hmax
      obtain ⟨c, d, hxc, hcd, hde, hj⟩ := exists_jump_of_lt he
      exact ⟨Iic c, isClopen_Iic_of_jump hj hcd, hxc, fun z hz hxz ↦
        hsub ⟨hxz, (mem_Iic.1 hz).trans_lt (hcd.trans_le hde)⟩⟩
    · push Not at hmax
      exact ⟨univ, isClopen_univ, mem_univ _, fun z _ hxz ↦
        (le_antisymm (hmax z) hxz).symm ▸ hxU⟩
  have hL : ∃ L : Set X, IsClopen L ∧ x ∈ L ∧ ∀ z ∈ L, z ≤ x → z ∈ U := by
    by_cases hmin : ∃ l, l < x
    · obtain ⟨e, he, hsub⟩ := exists_Ioc_subset_of_mem_nhds hN hmin
      obtain ⟨c, d, hec, hcd, hdx, hj⟩ := exists_jump_of_lt he
      exact ⟨Ici d, isClopen_Ici_of_jump hj hcd, hdx, fun z hz hzx ↦
        hsub ⟨hec.trans_lt (hcd.trans_le hz), hzx⟩⟩
    · push Not at hmin
      exact ⟨univ, isClopen_univ, mem_univ _, fun z _ hzx ↦
        (le_antisymm hzx (hmin z)) ▸ hxU⟩
  obtain ⟨R, hRc, hxR, hRU⟩ := hR
  obtain ⟨L, hLc, hxL, hLU⟩ := hL
  refine ⟨L ∩ R, hLc.inter hRc, ⟨hxL, hxR⟩, fun z hz ↦ ?_⟩
  rcases le_total x z with hxz | hzx
  · exact hRU z hz.2 hxz
  · exact hLU z hz.1 hzx

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.SimonTironiMooreExtension
section _Consolidated_005

/-!
# Simon–Tironi pseudocompact Moore extension

This file formalizes Theorem 2.4 of P. Simon and G. Tironi, *First countable extensions of regular
spaces*, Proc. Amer. Math. Soc. 132 (2004), no. 9, 2783–2792 (resolving G. M. Reed's Problem 5.2
from *Open Problems in Topology*, 1990):

Every locally compact, separable Moore space embeds as an open dense subspace of a pseudocompact
Moore space.

## Construction

Given a nonempty locally compact, separable regular `T₁` developable space `X`:
1. Choose a countable dense sequence `q : ℕ → X` and open neighborhoods `W n` of `q n` with
   compact closure. Their union `W = ⋃ n, W n` is open and dense in `X`.
2. An *admissible family* is a countably infinite discrete family `𝒰` of nonempty open subsets
   of `X` whose closures are compact and contained in `W`.
3. Two admissible families are *essentially disjoint* if only finitely many members of each meet
   the union of the other.
4. Build an `ω`-tree `Node` by Zorn's lemma: `Node 0` is a maximal pairwise essentially disjoint
   family of admissible families, and the children of `t : Node n` form a maximal pairwise
   essentially disjoint family of admissible one-to-one strict refinements of `t`.
5. Adjoin the set `Branch` of infinite branches of `Node` to `X`. Each branch `f` gets basic
   neighborhoods `O(f n, K)` consisting of all branches through `f n` together with
   `⋃₀ (fam (f n) \ K)` for finite `K`.
6. The resulting space `Y = X ⊕ Branch` is regular, `T₁`, developable, and feebly compact (hence
   pseudocompact), and contains `X` as an open dense subspace.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SimonTironiMoore

section Admissible

variable {X : Type} [TopologicalSpace X]

/-- A discrete family of subsets of `X`: every point has a neighborhood meeting at most one
member of the family. -/
def IsDiscreteSetFamily (𝒰 : Set (Set X)) : Prop :=
  ∀ x : X, ∃ N ∈ 𝓝 x, {U ∈ 𝒰 | (N ∩ U).Nonempty}.Subsingleton

/-- An admissible family in `X` relative to `W`: a countably infinite discrete family of nonempty
open sets whose closures are compact and contained in `W`. -/
def IsAdmissible (W : Set X) (𝒰 : Set (Set X)) : Prop :=
  𝒰.Countable ∧ 𝒰.Infinite ∧
    (∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty ∧ IsCompact (closure U) ∧ closure U ⊆ W) ∧
    IsDiscreteSetFamily 𝒰

/-- Two families of sets are essentially disjoint if only finitely many members of each meet
the union of the other. -/
def EssDisjoint (𝒰 𝒱 : Set (Set X)) : Prop :=
  {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒱).Nonempty}.Finite ∧ {V ∈ 𝒱 | (V ∩ ⋃₀ 𝒰).Nonempty}.Finite

/-- One-to-one strict refinement: every member of `𝒱` has its closure inside a member of `𝒰`,
and every member of `𝒰` meets at most one member of `𝒱`. -/
def RefinesOneToOne (𝒱 𝒰 : Set (Set X)) : Prop :=
  (∀ V ∈ 𝒱, ∃ U ∈ 𝒰, closure V ⊆ U) ∧
    (∀ U ∈ 𝒰, {V ∈ 𝒱 | (V ∩ U).Nonempty}.Subsingleton)

omit [TopologicalSpace X] in
theorem EssDisjoint.symm {𝒰 𝒱 : Set (Set X)} (h : EssDisjoint 𝒰 𝒱) : EssDisjoint 𝒱 𝒰 :=
  ⟨h.2, h.1⟩

theorem IsDiscreteSetFamily.pairwiseDisjoint {𝒰 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰) :
    𝒰.PairwiseDisjoint id := by
  intro U hU V hV hne
  rw [Function.onFun, Set.disjoint_left]
  intro x hxU hxV
  obtain ⟨N, hN, hsub⟩ := h𝒰 x
  have hxN : x ∈ N := mem_of_mem_nhds hN
  exact hne (hsub ⟨hU, x, hxN, hxU⟩ ⟨hV, x, hxN, hxV⟩)

theorem IsDiscreteSetFamily.finite_inter_compact {𝒰 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰)
    {K : Set X} (hK : IsCompact K) : {U ∈ 𝒰 | (K ∩ U).Nonempty}.Finite := by
  choose N hN hsub using h𝒰
  choose O hON hO hxO using fun x ↦ mem_nhds_iff.mp (hN x)
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover O hO fun x _ ↦ mem_iUnion.mpr ⟨x, hxO x⟩
  have hsub' : {U ∈ 𝒰 | (K ∩ U).Nonempty} ⊆
      ⋃ x ∈ t, {U ∈ 𝒰 | (N x ∩ U).Nonempty} := by
    intro U ⟨hU, y, hyK, hyU⟩
    obtain ⟨x, hxt, hyO⟩ := mem_iUnion₂.mp (ht hyK)
    exact mem_iUnion₂.mpr ⟨x, hxt, hU, y, hON x hyO, hyU⟩
  exact (t.finite_toSet.biUnion fun x _ ↦ (hsub x).finite).subset hsub'

theorem IsDiscreteSetFamily.closure_sUnion {𝒰 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰) :
    closure (⋃₀ 𝒰) = ⋃ U ∈ 𝒰, closure U := by
  apply Subset.antisymm
  · intro x hx
    obtain ⟨N, hN, hsub⟩ := h𝒰 x
    obtain ⟨O, hON, hO, hxO⟩ := mem_nhds_iff.mp hN
    obtain ⟨y, hyO, U, hU, hyU⟩ := mem_closure_iff.mp hx O hO hxO
    refine mem_iUnion₂.mpr ⟨U, hU, mem_closure_iff.mpr fun M hM hxM ↦ ?_⟩
    obtain ⟨z, ⟨hzM, hzO⟩, V, hV, hzV⟩ :=
      mem_closure_iff.mp hx (M ∩ O) (hM.inter hO) ⟨hxM, hxO⟩
    have hUV : V = U := hsub ⟨hV, z, hON hzO, hzV⟩ ⟨hU, y, hON hyO, hyU⟩
    exact ⟨z, hzM, hUV ▸ hzV⟩
  · exact iUnion₂_subset fun U hU ↦ closure_mono (subset_sUnion_of_mem hU)

theorem IsDiscreteSetFamily.mono {𝒰 𝒱 : Set (Set X)} (h𝒰 : IsDiscreteSetFamily 𝒰)
    (h : 𝒱 ⊆ 𝒰) : IsDiscreteSetFamily 𝒱 := fun x ↦ by
  obtain ⟨N, hN, hsub⟩ := h𝒰 x
  exact ⟨N, hN, hsub.anti fun V ⟨hV, hNV⟩ ↦ ⟨h hV, hNV⟩⟩

theorem IsAdmissible.essDisjoint_iff_left {W : Set X} {𝒰 𝒱 : Set (Set X)}
    (h𝒰 : IsAdmissible W 𝒰) (h𝒱 : IsAdmissible W 𝒱) :
    EssDisjoint 𝒰 𝒱 ↔ {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒱).Nonempty}.Finite := by
  refine ⟨fun h ↦ h.1, fun hfin ↦ ⟨hfin, ?_⟩⟩
  have hsub : {V ∈ 𝒱 | (V ∩ ⋃₀ 𝒰).Nonempty} ⊆
      ⋃ U ∈ {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒱).Nonempty}, {V ∈ 𝒱 | (closure U ∩ V).Nonempty} := by
    rintro V ⟨hV, x, hxV, U, hU, hxU⟩
    exact mem_iUnion₂.mpr ⟨U, ⟨hU, x, hxU, V, hV, hxV⟩, hV, x, subset_closure hxU, hxV⟩
  refine (hfin.biUnion fun U hU ↦ ?_).subset hsub
  exact h𝒱.2.2.2.finite_inter_compact (h𝒰.2.2.1 U hU.1).2.2.1

theorem IsAdmissible.not_essDisjoint_self {W : Set X} {𝒰 : Set (Set X)}
    (h𝒰 : IsAdmissible W 𝒰) : ¬EssDisjoint 𝒰 𝒰 := by
  intro h
  have heq : {U ∈ 𝒰 | (U ∩ ⋃₀ 𝒰).Nonempty} = 𝒰 := by
    ext U
    refine ⟨fun hU ↦ hU.1, fun hU ↦ ⟨hU, ?_⟩⟩
    obtain ⟨x, hx⟩ := (h𝒰.2.2.1 U hU).2.1
    exact ⟨x, hx, U, hU, hx⟩
  exact h𝒰.2.1 (heq ▸ h.1)

theorem RefinesOneToOne.trans {𝒲 𝒱 𝒰 : Set (Set X)}
    (h₁ : RefinesOneToOne 𝒲 𝒱) (h₂ : RefinesOneToOne 𝒱 𝒰) : RefinesOneToOne 𝒲 𝒰 := by
  refine ⟨fun W hW ↦ ?_, fun U hU W₁ ⟨hW₁, x₁, hx₁W, hx₁U⟩ W₂ ⟨hW₂, x₂, hx₂W, hx₂U⟩ ↦ ?_⟩
  · obtain ⟨V, hV, hWV⟩ := h₁.1 W hW
    obtain ⟨U, hU, hVU⟩ := h₂.1 V hV
    exact ⟨U, hU, hWV.trans (subset_closure.trans hVU)⟩
  · obtain ⟨V₁, hV₁, hWV₁⟩ := h₁.1 W₁ hW₁
    obtain ⟨V₂, hV₂, hWV₂⟩ := h₁.1 W₂ hW₂
    have hVeq : V₁ = V₂ :=
      h₂.2 U hU ⟨hV₁, x₁, hWV₁ (subset_closure hx₁W), hx₁U⟩
        ⟨hV₂, x₂, hWV₂ (subset_closure hx₂W), hx₂U⟩
    subst hVeq
    exact h₁.2 V₁ hV₁ ⟨hW₁, x₁, hx₁W, hWV₁ (subset_closure hx₁W)⟩
      ⟨hW₂, x₂, hx₂W, hWV₂ (subset_closure hx₂W)⟩

theorem RefinesOneToOne.sUnion_subset {𝒱 𝒰 : Set (Set X)} (h : RefinesOneToOne 𝒱 𝒰) :
    ⋃₀ 𝒱 ⊆ ⋃₀ 𝒰 := by
  rintro x ⟨V, hV, hxV⟩
  obtain ⟨U, hU, hVU⟩ := h.1 V hV
  exact ⟨U, hU, hVU (subset_closure hxV)⟩

theorem RefinesOneToOne.finite_meeting {𝒱 𝒰 : Set (Set X)} (h : RefinesOneToOne 𝒱 𝒰)
    {K : Set (Set X)} (hK : K.Finite) (hKU : K ⊆ 𝒰) :
    {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty}.Finite := by
  have hsub : {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty} ⊆
      ⋃ U ∈ K, {V ∈ 𝒱 | (V ∩ U).Nonempty} := by
    rintro V ⟨hV, x, hxV, U, hUK, hxU⟩
    exact mem_iUnion₂.mpr ⟨U, hUK, hV, x, hxV, hxU⟩
  exact (hK.biUnion fun U hUK ↦ (h.2 U (hKU hUK)).finite).subset hsub

theorem RefinesOneToOne.closure_sUnion_diff_subset {𝒱 𝒰 : Set (Set X)}
    (h : RefinesOneToOne 𝒱 𝒰) (h𝒱 : IsDiscreteSetFamily 𝒱)
    (hne : ∀ V ∈ 𝒱, V.Nonempty) {K : Set (Set X)} :
    closure (⋃₀ (𝒱 \ {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty})) ⊆ ⋃₀ (𝒰 \ K) := by
  rw [(h𝒱.mono sdiff_subset).closure_sUnion]
  refine iUnion₂_subset fun V ⟨hV, hVnK⟩ ↦ ?_
  obtain ⟨U, hU, hVU⟩ := h.1 V hV
  obtain ⟨y, hyV⟩ := hne V hV
  exact hVU.trans (subset_sUnion_of_mem ⟨hU, fun hUK ↦
    hVnK ⟨hV, y, hyV, U, hUK, hVU (subset_closure hyV)⟩⟩)

theorem RefinesOneToOne.sUnion_diff_subset {𝒱 𝒰 : Set (Set X)}
    (h : RefinesOneToOne 𝒱 𝒰) (h𝒱 : IsDiscreteSetFamily 𝒱)
    (hne : ∀ V ∈ 𝒱, V.Nonempty) {K : Set (Set X)} :
    ⋃₀ (𝒱 \ {V ∈ 𝒱 | (V ∩ ⋃₀ K).Nonempty}) ⊆ ⋃₀ (𝒰 \ K) :=
  subset_closure.trans (h.closure_sUnion_diff_subset h𝒱 hne)

/-- Zorn's lemma gives a maximal pairwise essentially disjoint subfamily of any predicate `P`
of admissible families. -/
theorem exists_max_essDisjoint {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) :
    ∃ 𝒜 : Set (Set (Set X)),
      (∀ 𝒰 ∈ 𝒜, P 𝒰) ∧ 𝒜.Pairwise EssDisjoint ∧
      ∀ 𝒱, P 𝒱 → ∃ 𝒰 ∈ 𝒜, ¬EssDisjoint 𝒰 𝒱 := by
  let S : Set (Set (Set (Set X))) :=
    {𝒜 | (∀ 𝒰 ∈ 𝒜, P 𝒰) ∧ 𝒜.Pairwise EssDisjoint}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → ∃ ub ∈ S, ∀ a ∈ c, a ⊆ ub := by
    intro c hcS hc
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun a ha ↦ subset_sUnion_of_mem ha⟩
    · rintro 𝒰 ⟨a, ha, hUa⟩
      exact (hcS ha).1 𝒰 hUa
    · rintro 𝒰 ⟨a, ha, hUa⟩ 𝒱 ⟨b, hb, hVb⟩ hne
      rcases hc.total ha hb with hab | hba
      · exact (hcS hb).2 (hab hUa) hVb hne
      · exact (hcS ha).2 hUa (hba hVb) hne
  obtain ⟨𝒜, h𝒜S, hmax⟩ := zorn_subset S hchain
  refine ⟨𝒜, h𝒜S.1, h𝒜S.2, fun 𝒱 hP𝒱 ↦ ?_⟩
  by_contra hnone
  push Not at hnone
  have hnotmem : 𝒱 ∉ 𝒜 := fun hmem ↦ (hP 𝒱 hP𝒱).not_essDisjoint_self (hnone 𝒱 hmem)
  have hins : insert 𝒱 𝒜 ∈ S := by
    refine ⟨?_, ?_⟩
    · intro 𝒰 h𝒰
      rcases mem_insert_iff.mp h𝒰 with rfl | h𝒰
      · exact hP𝒱
      · exact h𝒜S.1 𝒰 h𝒰
    · intro 𝒰 h𝒰 𝒲 h𝒲 hne
      rcases mem_insert_iff.mp h𝒰 with rfl | h𝒰'
      · rcases mem_insert_iff.mp h𝒲 with rfl | h𝒲'
        · exact (hne rfl).elim
        · exact (hnone 𝒲 h𝒲').symm
      · rcases mem_insert_iff.mp h𝒲 with rfl | h𝒲'
        · exact hnone 𝒰 h𝒰'
        · exact h𝒜S.2 h𝒰' h𝒲' hne
  exact hnotmem (hmax hins (subset_insert 𝒱 𝒜) (mem_insert 𝒱 𝒜))

/-- Chosen maximal pairwise essentially disjoint family for a predicate `P`. -/
noncomputable def maxFamily {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) : Set (Set (Set X)) :=
  (exists_max_essDisjoint P hP).choose

theorem maxFamily_mem {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) {𝒰 : Set (Set X)}
    (h : 𝒰 ∈ maxFamily P hP) : P 𝒰 :=
  (exists_max_essDisjoint P hP).choose_spec.1 𝒰 h

theorem maxFamily_pairwise {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) :
    (maxFamily P hP).Pairwise EssDisjoint :=
  (exists_max_essDisjoint P hP).choose_spec.2.1

theorem maxFamily_maximal {W : Set X} (P : Set (Set X) → Prop)
    (hP : ∀ 𝒰, P 𝒰 → IsAdmissible W 𝒰) {𝒱 : Set (Set X)} (h𝒱 : P 𝒱) :
    ∃ 𝒰 ∈ maxFamily P hP, ¬EssDisjoint 𝒰 𝒱 :=
  (exists_max_essDisjoint P hP).choose_spec.2.2 𝒱 h𝒱

end Admissible

section Tree

noncomputable section

variable {X : Type} [TopologicalSpace X]

/-- Auxiliary recursive definition pairing level-`n` nodes with their underlying families. -/
noncomputable def NodePair (W : Set X) : ℕ → Σ T : Type, T → Set (Set X)
  | 0 => ⟨{𝒰 : Set (Set X) // 𝒰 ∈ maxFamily (IsAdmissible W) fun _ h ↦ h}, Subtype.val⟩
  | n + 1 =>
    let prev := NodePair W n
    ⟨Σ t : prev.1,
      {𝒱 : Set (Set X) //
        𝒱 ∈ maxFamily (fun 𝒱 ↦ IsAdmissible W 𝒱 ∧ RefinesOneToOne 𝒱 (prev.2 t))
          fun _ h ↦ h.1},
      fun s ↦ s.2.val⟩

/-- The `ω`-tree of maximal essentially disjoint admissible families over `W`. -/
abbrev Node (W : Set X) (n : ℕ) : Type := (NodePair W n).1

/-- The underlying admissible family of a node. -/
abbrev Node.family {W : Set X} {n : ℕ} (t : Node W n) : Set (Set X) := (NodePair W n).2 t

/-- Every tree node is an admissible family. -/
theorem Node.admissible {W : Set X} : {n : ℕ} → (t : Node W n) → IsAdmissible W t.family
  | 0, t => maxFamily_mem _ _ t.property
  | _ + 1, t => (maxFamily_mem _ _ t.2.property).1

/-- Every non-root node strictly refines its parent one-to-one. -/
theorem Node.refines_parent {W : Set X} {n : ℕ} (t : Node W (n + 1)) :
    RefinesOneToOne t.family (Node.family t.1) :=
  (maxFamily_mem _ _ t.2.property).2

/-- An infinite branch through the Simon–Tironi tree. -/
structure Branch (W : Set X) : Type where
  /-- The node at each level `n`. -/
  node : ∀ n : ℕ, Node W n
  /-- Parent compatibility across consecutive levels. -/
  compat : ∀ n : ℕ, (node (n + 1)).1 = node n

@[ext]
theorem Branch.ext {W : Set X} {f g : Branch W} (h : ∀ n, f.node n = g.node n) : f = g := by
  cases f; cases g; congr; funext n; exact h n

theorem Branch.node_eq_of_le {W : Set X} {f g : Branch W} {k n : ℕ} (hkn : k ≤ n)
    (hn : f.node n = g.node n) : f.node k = g.node k := by
  induction hkn with
  | refl => exact hn
  | @step m _ ih =>
    apply ih
    rw [← f.compat m, ← g.compat m, hn]

theorem Branch.refines_of_lt {W : Set X} (f : Branch W) {k n : ℕ} (hkn : k < n) :
    RefinesOneToOne (f.node n).family (f.node k).family := by
  induction n with
  | zero => exact (Nat.not_lt_zero k hkn).elim
  | succ m ih =>
    have hstep : RefinesOneToOne (f.node (m + 1)).family (f.node m).family := by
      simpa [f.compat m] using (f.node (m + 1)).refines_parent
    rcases Nat.lt_succ_iff_lt_or_eq.mp hkn with hlt | rfl
    · exact hstep.trans (ih hlt)
    · exact hstep

theorem Branch.sUnion_subset_of_le {W : Set X} (f : Branch W) {k n : ℕ} (hkn : k ≤ n) :
    ⋃₀ (f.node n).family ⊆ ⋃₀ (f.node k).family := by
  rcases eq_or_lt_of_le hkn with rfl | hlt
  · exact Subset.rfl
  · exact (f.refines_of_lt hlt).sUnion_subset

theorem Branch.essDisjoint_at_first_diff {W : Set X} {f g : Branch W} (hne : f ≠ g) :
    ∃ n : ℕ, f.node n ≠ g.node n ∧ (∀ k < n, f.node k = g.node k) ∧
      EssDisjoint (f.node n).family (g.node n).family := by
  classical
  have hex : ∃ n, f.node n ≠ g.node n := by
    by_contra hall
    push Not at hall
    exact hne (Branch.ext hall)
  let n := Nat.find hex
  have hn : f.node n ≠ g.node n := Nat.find_spec hex
  have hmin : ∀ k < n, f.node k = g.node k := fun k hk ↦ by
    by_contra h
    exact Nat.find_min hex hk h
  refine ⟨n, hn, hmin, ?_⟩
  cases hneq : n with
  | zero =>
    have hne0 : f.node 0 ≠ g.node 0 := hneq ▸ hn
    have hfam_ne : (f.node 0).family ≠ (g.node 0).family := fun h ↦ hne0 (Subtype.ext h)
    exact maxFamily_pairwise (IsAdmissible W) (fun _ h ↦ h) (f.node 0).property
      (g.node 0).property hfam_ne
  | succ m =>
    have hneS : f.node (m + 1) ≠ g.node (m + 1) := hneq ▸ hn
    have hlt : m < n := hneq ▸ Nat.lt_succ_self m
    have heq_m : f.node m = g.node m := hmin m hlt
    have hparent : (f.node (m + 1)).1 = (g.node (m + 1)).1 := by
      rw [f.compat m, g.compat m, heq_m]
    rcases hf : f.node (m + 1) with ⟨tf, vf⟩
    rcases hg : g.node (m + 1) with ⟨tg, vg⟩
    rw [hf, hg] at hparent hneS
    dsimp at hparent
    subst hparent
    have hne_val : vf.val ≠ vg.val := fun h ↦ hneS (congrArg (Sigma.mk tf) (Subtype.ext h))
    have hdisj := maxFamily_pairwise
      (fun 𝒱 ↦ IsAdmissible W 𝒱 ∧ RefinesOneToOne 𝒱 (Node.family tf)) (fun _ h ↦ h.1) vf.property
      vg.property hne_val
    simpa [Node.family, NodePair, hf, hg] using hdisj

/-- The underlying type of the Simon–Tironi extension. -/
abbrev Extension (W : Set X) : Type := X ⊕ Branch W

/-- A basic open neighborhood around a tree node `t : Node W n`, omitting a finite subfamily `K`. -/
def basicOpen {W : Set X} {n : ℕ} (t : Node W n) (K : Set (Set X)) : Set (Extension W) :=
  (Sum.inl '' ⋃₀ (t.family \ K)) ∪ (Sum.inr '' {g : Branch W | g.node n = t})

/-- The basis for the topology on `Extension W`. -/
def ExtensionBasis (W : Set X) : Set (Set (Extension W)) :=
  {S | ∃ U : Set X, IsOpen U ∧ S = Sum.inl '' U} ∪
    {S | ∃ (n : ℕ) (t : Node W n) (K : Set (Set X)), K.Finite ∧ S = basicOpen t K}

/-- The Simon–Tironi topology on `Extension W`. -/
@[instance_reducible]
def extensionTopology (W : Set X) : TopologicalSpace (Extension W) :=
  TopologicalSpace.generateFrom (ExtensionBasis W)

/-- In a regular space, every neighborhood of `x` contains the closure of an open neighborhood. -/
theorem exists_open_closure_subset {X : Type*} [TopologicalSpace X] [RegularSpace X]
    {x : X} {S : Set X} (hS : S ∈ 𝓝 x) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ S := by
  obtain ⟨F, ⟨hFnhds, hFclosed⟩, hFS⟩ := (closed_nhds_basis x).mem_iff.mp hS
  obtain ⟨V, hVF, hVo, hxV⟩ := mem_nhds_iff.mp hFnhds
  exact ⟨V, hVo, hxV, (closure_minimal hVF hFclosed).trans hFS⟩

theorem isTopologicalBasis_extensionBasis (W : Set X) :
    @IsTopologicalBasis (Extension W) (extensionTopology W) (ExtensionBasis W) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine ⟨?_, ?_, rfl⟩
  · rintro S₁ hS₁ S₂ hS₂ y ⟨hy₁, hy₂⟩
    cases y with
    | inl x =>
      have hopen : ∀ S ∈ ExtensionBasis W, IsOpen (Sum.inl ⁻¹' S : Set X) := by
        rintro S (⟨U, hU, rfl⟩ | ⟨n, t, K, _, rfl⟩)
        · simpa [preimage_image_eq _ Sum.inl_injective] using hU
        · have heq : Sum.inl ⁻¹' basicOpen t K = ⋃₀ (t.family \ K) := by
            ext z
            simp [basicOpen, mem_sUnion]
          rw [heq]
          exact isOpen_sUnion fun U hU ↦ (t.admissible.2.2.1 U hU.1).1
      let U : Set X := (Sum.inl ⁻¹' S₁) ∩ (Sum.inl ⁻¹' S₂)
      refine ⟨Sum.inl '' U, Or.inl ⟨U, (hopen S₁ hS₁).inter (hopen S₂ hS₂), rfl⟩,
        ⟨x, ⟨hy₁, hy₂⟩, rfl⟩, ?_⟩
      rintro _ ⟨z, ⟨hz₁, hz₂⟩, rfl⟩
      exact ⟨hz₁, hz₂⟩
    | inr g =>
      have hmem : ∀ S ∈ ExtensionBasis W, Sum.inr g ∈ S →
          ∃ (n : ℕ) (K : Set (Set X)), K.Finite ∧ S = basicOpen (g.node n) K := by
        rintro S (⟨U, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩) hgS
        · rcases hgS with ⟨x, _, hx⟩
          exact (Sum.inl_ne_inr hx).elim
        · rcases hgS with ⟨x, _, hx⟩ | ⟨g', hg't, hg'eq⟩
          · exact (Sum.inl_ne_inr hx).elim
          · cases Sum.inr.inj hg'eq
            subst hg't
            exact ⟨n, K, hK, rfl⟩
      obtain ⟨n₁, K₁, hK₁, rfl⟩ := hmem S₁ hS₁ hy₁
      obtain ⟨n₂, K₂, hK₂, rfl⟩ := hmem S₂ hS₂ hy₂
      have hle_case : ∀ (a b : ℕ) (Ka Kb : Set (Set X)), a ≤ b → Ka.Finite → Kb.Finite →
          ∃ K' : Set (Set X), K'.Finite ∧
            basicOpen (g.node b) K' ⊆ basicOpen (g.node a) Ka ∩ basicOpen (g.node b) Kb := by
        intro a b Ka Kb hab hKa hKb
        rcases eq_or_lt_of_le hab with rfl | hlt
        · refine ⟨Ka ∪ Kb, hKa.union hKb, ?_⟩
          rintro z (⟨x, ⟨U, ⟨hU, hUn⟩, hxU⟩, rfl⟩ | ⟨h, hhn, rfl⟩)
          · exact ⟨Or.inl ⟨x, ⟨U, ⟨hU, fun h ↦ hUn (Or.inl h)⟩, hxU⟩, rfl⟩,
              Or.inl ⟨x, ⟨U, ⟨hU, fun h ↦ hUn (Or.inr h)⟩, hxU⟩, rfl⟩⟩
          · exact ⟨Or.inr ⟨h, hhn, rfl⟩, Or.inr ⟨h, hhn, rfl⟩⟩
        · have href : RefinesOneToOne (g.node b).family (g.node a).family := g.refines_of_lt hlt
          let Ka' := Ka ∩ (g.node a).family
          let M := {V ∈ (g.node b).family | (V ∩ ⋃₀ Ka').Nonempty}
          have hMfin : M.Finite := href.finite_meeting (hKa.inter_of_left _) inter_subset_right
          refine ⟨Kb ∪ M, hKb.union hMfin, ?_⟩
          rintro z (⟨x, ⟨V, ⟨hV, hVn⟩, hxV⟩, rfl⟩ | ⟨h, hhn, rfl⟩)
          · refine ⟨Or.inl ⟨x, ?_, rfl⟩, Or.inl ⟨x, ⟨V, ⟨hV, fun h ↦ hVn (Or.inl h)⟩, hxV⟩, rfl⟩⟩
            obtain ⟨U, hU, hVU⟩ := href.1 V hV
            refine ⟨U, ⟨hU, fun hUKa ↦ hVn (Or.inr ⟨hV, x, hxV, U, ⟨hUKa, hU⟩,
              hVU (subset_closure hxV)⟩)⟩, hVU (subset_closure hxV)⟩
          · exact ⟨Or.inr ⟨h, g.node_eq_of_le hab hhn.symm |>.symm, rfl⟩,
              Or.inr ⟨h, hhn, rfl⟩⟩
      rcases le_total n₁ n₂ with h | h
      · obtain ⟨K', hK', hsub⟩ := hle_case n₁ n₂ K₁ K₂ h hK₁ hK₂
        exact ⟨basicOpen (g.node n₂) K', Or.inr ⟨n₂, g.node n₂, K', hK', rfl⟩,
          Or.inr ⟨g, rfl, rfl⟩, hsub⟩
      · obtain ⟨K', hK', hsub⟩ := hle_case n₂ n₁ K₂ K₁ h hK₂ hK₁
        exact ⟨basicOpen (g.node n₁) K', Or.inr ⟨n₁, g.node n₁, K', hK', rfl⟩,
          Or.inr ⟨g, rfl, rfl⟩, by rw [inter_comm]; exact hsub⟩
  · ext y
    simp only [mem_sUnion, mem_univ, iff_true]
    cases y with
    | inl x => exact ⟨Sum.inl '' univ, Or.inl ⟨univ, isOpen_univ, rfl⟩, ⟨x, mem_univ x, rfl⟩⟩
    | inr g => exact ⟨basicOpen (g.node 0) ∅, Or.inr ⟨0, g.node 0, ∅, finite_empty, rfl⟩,
        Or.inr ⟨g, rfl, rfl⟩⟩

theorem isOpen_inl_image (W : Set X) {U : Set X} (hU : IsOpen U) :
    @IsOpen (Extension W) (extensionTopology W) (Sum.inl '' U) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  exact (isTopologicalBasis_extensionBasis W).isOpen (Or.inl ⟨U, hU, rfl⟩)

theorem isOpen_basicOpen (W : Set X) {n : ℕ} (t : Node W n) {K : Set (Set X)} (hK : K.Finite) :
    @IsOpen (Extension W) (extensionTopology W) (basicOpen t K) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  exact (isTopologicalBasis_extensionBasis W).isOpen (Or.inr ⟨n, t, K, hK, rfl⟩)

theorem isOpenEmbedding_inl (W : Set X) :
    @Topology.IsOpenEmbedding X (Extension W) _ (extensionTopology W) Sum.inl := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine ⟨⟨⟨?_⟩, Sum.inl_injective⟩, image_univ ▸ isOpen_inl_image W isOpen_univ⟩
  ext U
  simp only [isOpen_induced_iff]
  constructor
  · intro hU
    exact ⟨Sum.inl '' U, isOpen_inl_image W hU, preimage_image_eq U Sum.inl_injective⟩
  · rintro ⟨V, hV, rfl⟩
    rw [(isTopologicalBasis_extensionBasis W).isOpen_iff] at hV
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨S, hS, hxS, hSV⟩ := hV (Sum.inl x) hx
    rcases hS with ⟨O, hO, rfl⟩ | ⟨n, t, K, _, rfl⟩
    · rcases hxS with ⟨x', hx'O, hx'eq⟩
      cases Sum.inl.inj hx'eq
      refine ⟨O, fun z hz ↦ hSV ⟨z, hz, rfl⟩, hO, hx'O⟩
    · rcases hxS with ⟨x', hx'U, hx'eq⟩ | ⟨g, _, hg⟩
      · cases Sum.inl.inj hx'eq
        refine ⟨⋃₀ (t.family \ K), fun z hz ↦ hSV (Or.inl ⟨z, hz, rfl⟩),
          isOpen_sUnion fun A hA ↦ (t.admissible.2.2.1 A hA.1).1, hx'U⟩
      · exact (Sum.inr_ne_inl hg).elim

theorem dense_range_inl (W : Set X) :
    @Dense (Extension W) (extensionTopology W) (range (Sum.inl : X → Extension W)) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  rw [(isTopologicalBasis_extensionBasis W).dense_iff]
  rintro S hS ⟨y, hyS⟩
  rcases hS with ⟨U, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩
  · rcases hyS with ⟨x, hxU, rfl⟩
    exact ⟨Sum.inl x, ⟨x, hxU, rfl⟩, ⟨x, rfl⟩⟩
  · have hinf : (t.family \ K).Infinite := t.admissible.2.1.sdiff hK
    obtain ⟨U, hU⟩ := hinf.nonempty
    obtain ⟨x, hxU⟩ := (t.admissible.2.2.1 U hU.1).2.1
    exact ⟨Sum.inl x, Or.inl ⟨x, ⟨U, hU, hxU⟩, rfl⟩, ⟨x, rfl⟩⟩

theorem t1Space_extension (W : Set X) [T1Space X] :
    @T1Space (Extension W) (extensionTopology W) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine ⟨fun y ↦ isOpen_compl_iff.mp ?_⟩
  rw [isOpen_iff_forall_mem_open]
  intro z hzy
  cases y with
  | inl x =>
    cases z with
    | inl x' =>
      have hne : x' ≠ x := fun h ↦ hzy (congrArg Sum.inl h)
      refine ⟨Sum.inl '' ({x}ᶜ : Set X), ?_, isOpen_inl_image W isClosed_singleton.isOpen_compl,
        ⟨x', hne, rfl⟩⟩
      rintro _ ⟨w, hw, rfl⟩ hwx
      exact hw (Sum.inl.inj hwx)
    | inr g =>
      let K : Set (Set X) := {U ∈ (g.node 0).family | x ∈ U}
      have hKsub : K.Subsingleton := by
        intro U hU V hV
        by_contra hne
        exact Set.disjoint_left.mp ((g.node 0).admissible.2.2.2.pairwiseDisjoint hU.1 hV.1 hne)
          hU.2 hV.2
      refine ⟨basicOpen (g.node 0) K, ?_, isOpen_basicOpen W (g.node 0) hKsub.finite,
        Or.inr ⟨g, rfl, rfl⟩⟩
      rintro w hw rfl
      rcases hw with ⟨x', ⟨U, ⟨hU, hUnK⟩, hx'U⟩, hx'eq⟩ | ⟨h, _, heq⟩
      · cases Sum.inl.inj hx'eq
        exact hUnK ⟨hU, hx'U⟩
      · exact Sum.inr_ne_inl heq
  | inr f =>
    cases z with
    | inl x' =>
      refine ⟨Sum.inl '' univ, ?_, isOpen_inl_image W isOpen_univ, ⟨x', mem_univ x', rfl⟩⟩
      rintro _ ⟨w, _, rfl⟩ hwf
      exact Sum.inl_ne_inr hwf
    | inr g =>
      have hne : g ≠ f := fun h ↦ hzy (congrArg Sum.inr h)
      obtain ⟨n, hgn, _, _⟩ := Branch.essDisjoint_at_first_diff hne
      refine ⟨basicOpen (g.node n) ∅, ?_, isOpen_basicOpen W (g.node n) finite_empty,
        Or.inr ⟨g, rfl, rfl⟩⟩
      rintro w hw rfl
      rcases hw with ⟨x', _, hx'⟩ | ⟨h, hhn, heq⟩
      · exact Sum.inl_ne_inr hx'
      · cases Sum.inr.inj heq
        exact hgn hhn.symm

theorem regularSpace_extension (W : Set X) [RegularSpace X] [LocallyCompactSpace X] :
    @RegularSpace (Extension W) (extensionTopology W) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun y S hS ↦ ?_
  obtain ⟨B, hB, hyB, hBS⟩ := (isTopologicalBasis_extensionBasis W).mem_nhds_iff.mp hS
  cases y with
  | inl x =>
    have hU : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ Sum.inl '' U ⊆ B := by
      rcases hB with ⟨U, hUo, rfl⟩ | ⟨n, t, K, _, rfl⟩
      · rcases hyB with ⟨x', hx'U, hx'eq⟩
        cases Sum.inl.inj hx'eq
        exact ⟨U, hUo, hx'U, Subset.rfl⟩
      · rcases hyB with ⟨x', hx'U, hx'eq⟩ | ⟨g, _, heq⟩
        · cases Sum.inl.inj hx'eq
          exact ⟨⋃₀ (t.family \ K), isOpen_sUnion fun A hA ↦ (t.admissible.2.2.1 A hA.1).1,
            hx'U, by rintro _ ⟨z, hz, rfl⟩; exact Or.inl ⟨z, hz, rfl⟩⟩
        · exact (Sum.inr_ne_inl heq).elim
    obtain ⟨U, hUo, hxU, hUB⟩ := hU
    obtain ⟨C, hCc, hxC, hCU⟩ := exists_compact_subset hUo hxU
    obtain ⟨V, hVo, hxV, hVC⟩ := exists_open_closure_subset (mem_nhds_iff.mpr
      ⟨interior C, interior_subset, isOpen_interior, hxC⟩)
    have hclC : IsCompact (closure V) := hCc.of_isClosed_subset isClosed_closure hVC
    have hcl_sub : closure (Sum.inl '' V : Set (Extension W)) ⊆ Sum.inl '' closure V := by
      intro z hz
      cases z with
      | inl x' =>
        refine ⟨x', mem_closure_iff.mpr fun O hO hx'O ↦ ?_, rfl⟩
        obtain ⟨w, hwO, x'', hx''V, rfl⟩ :=
          mem_closure_iff.mp hz (Sum.inl '' O) (isOpen_inl_image W hO) ⟨x', hx'O, rfl⟩
        rcases hwO with ⟨x''', hx'''O, heq⟩
        cases Sum.inl.inj heq
        exact ⟨x'', hx'''O, hx''V⟩
      | inr g =>
        exfalso
        let K : Set (Set X) := {A ∈ (g.node 0).family | (closure V ∩ A).Nonempty}
        have hKfin : K.Finite := (g.node 0).admissible.2.2.2.finite_inter_compact hclC
        obtain ⟨w, hwO, x'', hx''V, rfl⟩ :=
          mem_closure_iff.mp hz (basicOpen (g.node 0) K)
            (isOpen_basicOpen W (g.node 0) hKfin) (Or.inr ⟨g, rfl, rfl⟩)
        rcases hwO with ⟨x''', ⟨A, ⟨hA, hAnK⟩, hx'''A⟩, heq⟩ | ⟨h, _, heq⟩
        · cases Sum.inl.inj heq
          exact hAnK ⟨hA, x'', subset_closure hx''V, hx'''A⟩
        · exact Sum.inr_ne_inl heq
    refine ⟨closure (Sum.inl '' V : Set (Extension W)),
      mem_of_superset ((isOpen_inl_image W hVo).mem_nhds ⟨x, hxV, rfl⟩) subset_closure,
      isClosed_closure, ?_⟩
    exact hcl_sub.trans ((image_mono (hVC.trans hCU)).trans (hUB.trans hBS))
  | inr f =>
    have hfB : ∃ (n : ℕ) (K : Set (Set X)), K.Finite ∧ B = basicOpen (f.node n) K := by
      rcases hB with ⟨U, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩
      · rcases hyB with ⟨x', _, heq⟩
        exact (Sum.inl_ne_inr heq).elim
      · rcases hyB with ⟨x', _, heq⟩ | ⟨g, hgt, heq⟩
        · exact (Sum.inl_ne_inr heq).elim
        · cases Sum.inr.inj heq
          subst hgt
          exact ⟨n, K, hK, rfl⟩
    obtain ⟨n, K, hK, rfl⟩ := hfB
    have href : RefinesOneToOne (f.node (n + 1)).family (f.node n).family :=
      f.refines_of_lt (Nat.lt_succ_self n)
    let K' : Set (Set X) :=
      {V ∈ (f.node (n + 1)).family | (V ∩ ⋃₀ (K ∩ (f.node n).family)).Nonempty}
    have hK'fin : K'.Finite :=
      href.finite_meeting (hK.inter_of_left _) inter_subset_right
    have hcl_sub : closure (basicOpen (f.node (n + 1)) K') ⊆ basicOpen (f.node n) K := by
      intro z hz
      cases z with
      | inl x =>
        refine Or.inl ⟨x, ?_, rfl⟩
        have hxcl : x ∈ closure (⋃₀ ((f.node (n + 1)).family \ K')) := by
          rw [mem_closure_iff]
          intro O hO hxO
          obtain ⟨w, hwO, hwB⟩ :=
            mem_closure_iff.mp hz (Sum.inl '' O) (isOpen_inl_image W hO) ⟨x, hxO, rfl⟩
          rcases hwO with ⟨x', hx'O, rfl⟩
          rcases hwB with ⟨x'', hx''U, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact ⟨x', hx'O, hx''U⟩
          · exact (Sum.inr_ne_inl heq).elim
        have hsub := href.closure_sUnion_diff_subset (f.node (n + 1)).admissible.2.2.2
          (fun V hV ↦ ((f.node (n + 1)).admissible.2.2.1 V hV).2.1)
          (K := K ∩ (f.node n).family) hxcl
        rcases hsub with ⟨U, ⟨hU, hUn⟩, hxU⟩
        exact ⟨U, ⟨hU, fun hUK ↦ hUn ⟨hUK, hU⟩⟩, hxU⟩
      | inr g =>
        by_cases hgn : g.node (n + 1) = f.node (n + 1)
        · exact Or.inr ⟨g, (g.node_eq_of_le (Nat.le_succ n) hgn), rfl⟩
        · exfalso
          have hne : g ≠ f := fun h ↦ hgn (h ▸ rfl)
          obtain ⟨m, hgm, hmin, hdisj⟩ := Branch.essDisjoint_at_first_diff hne
          have hmle : m ≤ n + 1 := by
            by_contra hlt
            exact hgn (hmin (n + 1) (Nat.lt_of_not_ge hlt))
          let Kg : Set (Set X) :=
            {A ∈ (g.node m).family | (A ∩ ⋃₀ (f.node m).family).Nonempty}
          have hKgfin : Kg.Finite := hdisj.1
          obtain ⟨w, hwG, hwF⟩ := mem_closure_iff.mp hz (basicOpen (g.node m) Kg)
            (isOpen_basicOpen W (g.node m) hKgfin) (Or.inr ⟨g, rfl, rfl⟩)
          rcases hwG with ⟨x, ⟨A, ⟨hA, hAnK⟩, hxA⟩, rfl⟩ | ⟨h, hhm, rfl⟩
          · rcases hwF with ⟨x', hx'F, heq⟩ | ⟨h, _, heq⟩
            · cases Sum.inl.inj heq
              have hxm : x ∈ ⋃₀ (f.node m).family :=
                f.sUnion_subset_of_le hmle (sUnion_mono sdiff_subset hx'F)
              exact hAnK ⟨hA, x, hxA, hxm⟩
            · exact Sum.inr_ne_inl heq
          · rcases hwF with ⟨x', _, heq⟩ | ⟨h', h'n, heq⟩
            · exact Sum.inl_ne_inr heq
            · cases Sum.inr.inj heq
              exact hgm (hhm.symm.trans (Branch.node_eq_of_le hmle h'n))
    refine ⟨closure (basicOpen (f.node (n + 1)) K'),
      mem_of_superset ((isOpen_basicOpen W (f.node (n + 1)) hK'fin).mem_nhds
        (Or.inr ⟨f, rfl, rfl⟩)) subset_closure,
      isClosed_closure, hcl_sub.trans hBS⟩

/-- Developability of `Extension W` from a monotone development of `X` and an exhaustion of `W`
by open sets with compact closure. -/
theorem developable_extension {W : Set X} (Wseq : ℕ → Set X)
    (hWopen : ∀ n, IsOpen (Wseq n))
    (hWcomp : ∀ n, IsCompact (closure (Wseq n)))
    (hWeq : W = ⋃ n, Wseq n)
    (𝒢 : ℕ → Set (Set X))
    (hcov : ∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ)
    (hmono : ∀ ⦃m n : ℕ⦄, m ≤ n → ∀ x : X, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ ⋃₀ {V ∈ 𝒢 m | x ∈ V})
    (hdev : ∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ U) :
    let _ : TopologicalSpace (Extension W) := extensionTopology W
    ∃ ℋ : ℕ → Set (Set (Extension W)),
      (∀ n, (∀ U ∈ ℋ n, IsOpen U) ∧ ⋃₀ ℋ n = univ) ∧
      (∀ y U, IsOpen U → y ∈ U → ∃ n, ⋃₀ {V ∈ ℋ n | y ∈ V} ⊆ U) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  let C : ℕ → Set X := fun n ↦ ⋃ m ≤ n, closure (Wseq m)
  have hCcomp : ∀ n, IsCompact (C n) := fun n ↦
    (finite_le_nat n).isCompact_biUnion fun m _ ↦ hWcomp m
  let F : ∀ {n : ℕ}, Node W n → Set (Set X) :=
    fun {n} t ↦ {U ∈ t.family | (C n ∩ U).Nonempty}
  have hFfin : ∀ {n : ℕ} (t : Node W n), (F t).Finite := fun {n} t ↦
    t.admissible.2.2.2.finite_inter_compact (hCcomp n)
  let ℋ : ℕ → Set (Set (Extension W)) := fun n ↦
    {S | ∃ G ∈ 𝒢 n, S = Sum.inl '' G} ∪ {S | ∃ t : Node W n, S = basicOpen t (F t)}
  refine ⟨ℋ, ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_⟩
    · rintro S (⟨G, hG, rfl⟩ | ⟨t, rfl⟩)
      · exact isOpen_inl_image W ((hcov n).1 G hG)
      · exact isOpen_basicOpen W t (hFfin t)
    · ext y
      simp only [mem_sUnion, mem_univ, iff_true]
      cases y with
      | inl x =>
        have hx : x ∈ ⋃₀ 𝒢 n := (hcov n).2 ▸ mem_univ x
        obtain ⟨G, hG, hxG⟩ := hx
        exact ⟨Sum.inl '' G, Or.inl ⟨G, hG, rfl⟩, ⟨x, hxG, rfl⟩⟩
      | inr f =>
        exact ⟨basicOpen (f.node n) (F (f.node n)), Or.inr ⟨f.node n, rfl⟩, Or.inr ⟨f, rfl, rfl⟩⟩
  · intro y U hUo hyU
    obtain ⟨B, hB, hyB, hBU⟩ := (isTopologicalBasis_extensionBasis W).isOpen_iff.mp hUo y hyU
    cases y with
    | inl x =>
      have hOx : ∃ O : Set X, IsOpen O ∧ x ∈ O ∧ Sum.inl '' O ⊆ B := by
        rcases hB with ⟨O, hOo, rfl⟩ | ⟨n, t, K, _, rfl⟩
        · rcases hyB with ⟨x', hx'O, heq⟩
          cases Sum.inl.inj heq
          exact ⟨O, hOo, hx'O, Subset.rfl⟩
        · rcases hyB with ⟨x', hx'O, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact ⟨⋃₀ (t.family \ K), isOpen_sUnion fun A hA ↦ (t.admissible.2.2.1 A hA.1).1,
              hx'O, by rintro _ ⟨z, hz, rfl⟩; exact Or.inl ⟨z, hz, rfl⟩⟩
          · exact (Sum.inr_ne_inl heq).elim
      obtain ⟨O, hOo, hxO, hOB⟩ := hOx
      obtain ⟨n₀, hn₀⟩ := hdev x O hOo hxO
      have havoid : ∃ m : ℕ, ∀ n ≥ m, ∀ t : Node W n, Sum.inl x ∉ basicOpen t (F t) := by
        by_cases hxW : x ∈ W
        · rw [hWeq] at hxW
          obtain ⟨m, hxm⟩ := mem_iUnion.mp hxW
          refine ⟨m, fun n hmn t hmem ↦ ?_⟩
          rcases hmem with ⟨x', ⟨A, ⟨hA, hAnF⟩, hx'A⟩, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact hAnF ⟨hA, x, mem_iUnion₂.mpr ⟨m, hmn, subset_closure hxm⟩, hx'A⟩
          · exact Sum.inr_ne_inl heq
        · refine ⟨0, fun n _ t hmem ↦ ?_⟩
          rcases hmem with ⟨x', ⟨A, ⟨hA, _⟩, hx'A⟩, heq⟩ | ⟨g, _, heq⟩
          · cases Sum.inl.inj heq
            exact hxW ((t.admissible.2.2.1 A hA).2.2.2 (subset_closure hx'A))
          · exact Sum.inr_ne_inl heq
      obtain ⟨m, hm⟩ := havoid
      let N := max n₀ m
      refine ⟨N, ?_⟩
      rintro z ⟨S, ⟨hSℋ, hxS⟩, hzS⟩
      apply hBU
      rcases hSℋ with ⟨G, hG, rfl⟩ | ⟨t, rfl⟩
      · rcases hxS with ⟨x', hx'G, heq⟩
        cases Sum.inl.inj heq
        rcases hzS with ⟨z', hz'G, rfl⟩
        exact hOB ⟨z', hn₀ (hmono (le_max_left n₀ m) x ⟨G, ⟨hG, hx'G⟩, hz'G⟩), rfl⟩
      · exact (hm N (le_max_right n₀ m) t hxS).elim
    | inr f =>
      have hfB : ∃ (k : ℕ) (K : Set (Set X)), K.Finite ∧ B = basicOpen (f.node k) K := by
        rcases hB with ⟨O, _, rfl⟩ | ⟨k, t, K, hK, rfl⟩
        · rcases hyB with ⟨x', _, heq⟩
          exact (Sum.inl_ne_inr heq).elim
        · rcases hyB with ⟨x', _, heq⟩ | ⟨g, hgt, heq⟩
          · exact (Sum.inl_ne_inr heq).elim
          · cases Sum.inr.inj heq
            subst hgt
            exact ⟨k, K, hK, rfl⟩
      obtain ⟨k, K, hK, rfl⟩ := hfB
      let Kf := K ∩ (f.node k).family
      have hKf_fin : Kf.Finite := hK.inter_of_left _
      have hKf_comp : IsCompact (⋃ A ∈ Kf, closure A) :=
        hKf_fin.isCompact_biUnion fun A hA ↦ ((f.node k).admissible.2.2.1 A hA.2).2.2.1
      have hKf_sub : (⋃ A ∈ Kf, closure A) ⊆ ⋃ m, Wseq m := by
        rw [← hWeq]
        exact iUnion₂_subset fun A hA ↦ ((f.node k).admissible.2.2.1 A hA.2).2.2.2
      obtain ⟨t, ht⟩ := hKf_comp.elim_finite_subcover Wseq hWopen hKf_sub
      let N := max (k + 1) (t.sup id)
      have hkN : k < N := lt_of_lt_of_le (Nat.lt_succ_self k) (le_max_left _ _)
      have htN : ∀ m ∈ t, m ≤ N := fun m hm ↦
        (Finset.le_sup (f := id) hm).trans (le_max_right _ _)
      refine ⟨N, ?_⟩
      rintro z ⟨S, ⟨hSℋ, hfS⟩, hzS⟩
      apply hBU
      rcases hSℋ with ⟨G, _, rfl⟩ | ⟨s, rfl⟩
      · rcases hfS with ⟨x', _, heq⟩
        exact (Sum.inl_ne_inr heq).elim
      · rcases hfS with ⟨x', _, heq⟩ | ⟨g, hgs, heq⟩
        · exact (Sum.inl_ne_inr heq).elim
        · cases Sum.inr.inj heq
          subst hgs
          rcases hzS with ⟨x, ⟨V, ⟨hV, hVnF⟩, hxV⟩, rfl⟩ | ⟨h, hhn, rfl⟩
          · refine Or.inl ⟨x, ?_, rfl⟩
            have href := f.refines_of_lt hkN
            obtain ⟨A, hA, hVA⟩ := href.1 V hV
            refine ⟨A, ⟨hA, fun hAK ↦ ?_⟩, hVA (subset_closure hxV)⟩
            have hxcl : x ∈ ⋃ A' ∈ Kf, closure A' :=
              mem_iUnion₂.mpr ⟨A, ⟨hAK, hA⟩, subset_closure (hVA (subset_closure hxV))⟩
            obtain ⟨m, hmt, hxm⟩ := mem_iUnion₂.mp (ht hxcl)
            exact hVnF ⟨hV, x, mem_iUnion₂.mpr ⟨m, htN m hmt, subset_closure hxm⟩, hxV⟩
          · exact Or.inr ⟨h, Branch.node_eq_of_le hkN.le hhn, rfl⟩

/-- Every countably infinite discrete family of nonempty open sets in `Extension W` is impossible,
so `Extension W` is feebly compact (and hence pseudocompact). -/
theorem not_exists_infinite_discrete_open {W : Set X} [RegularSpace X] [LocallyCompactSpace X]
    (hWopen : IsOpen W) (hWdense : Dense W) :
    let _ : TopologicalSpace (Extension W) := extensionTopology W
    ¬∃ D : ℕ → Set (Extension W),
      (∀ k, IsOpen (D k) ∧ (D k).Nonempty) ∧
      (∀ y : Extension W, ∃ N ∈ 𝓝 y, {k : ℕ | (N ∩ D k).Nonempty}.Subsingleton) := by
  let _ : TopologicalSpace (Extension W) := extensionTopology W
  dsimp only
  rintro ⟨D, hD, hDdisc⟩
  have hstep : ∀ k : ℕ, ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ IsCompact (closure V) ∧
      closure V ⊆ W ∧ Sum.inl '' V ⊆ D k := by
    intro k
    have hDne : (D k ∩ (Sum.inl '' W)).Nonempty := by
      have hW'dense : Dense (Sum.inl '' W : Set (Extension W)) := by
        rw [dense_iff_closure_eq]
        have h1 : range (Sum.inl : X → Extension W) ⊆ closure (Sum.inl '' W) := by
          rintro _ ⟨x, rfl⟩
          rw [mem_closure_iff]
          intro O hO hxO
          have hpre : IsOpen (Sum.inl ⁻¹' O : Set X) :=
            (isOpenEmbedding_inl W).continuous.isOpen_preimage O hO
          obtain ⟨w, hwO, hwW⟩ := hWdense.inter_open_nonempty (Sum.inl ⁻¹' O) hpre ⟨x, hxO⟩
          exact ⟨Sum.inl w, hwO, w, hwW, rfl⟩
        exact eq_univ_of_subset (closure_minimal h1 isClosed_closure |>.trans Subset.rfl)
          ((dense_range_inl W).closure_eq ▸ rfl)
      exact hW'dense.inter_open_nonempty (D k) (hD k).1 (hD k).2
    obtain ⟨_, hxD, x, hxW, rfl⟩ := hDne
    have hO : IsOpen (Sum.inl ⁻¹' D k ∩ W) :=
      ((isOpenEmbedding_inl W).continuous.isOpen_preimage _ (hD k).1).inter hWopen
    obtain ⟨C, hCc, hxC, hCO⟩ := exists_compact_subset hO ⟨hxD, hxW⟩
    obtain ⟨V, hVo, hxV, hVC⟩ := exists_open_closure_subset
      (mem_nhds_iff.mpr ⟨interior C, interior_subset, isOpen_interior, hxC⟩)
    exact ⟨V, hVo, ⟨x, hxV⟩, hCc.of_isClosed_subset isClosed_closure hVC,
      (hVC.trans hCO).trans inter_subset_right,
      by rintro _ ⟨z, hz, rfl⟩; exact (hCO (hVC (subset_closure hz))).1⟩
  choose V hVo hVne hVc hVW hVD using hstep
  have hVinj : Function.Injective V := by
    intro i j hij
    obtain ⟨x, hx⟩ := hVne i
    obtain ⟨N, hN, hsub⟩ := hDdisc (Sum.inl x)
    have hxN : Sum.inl x ∈ N := mem_of_mem_nhds hN
    exact hsub ⟨Sum.inl x, hxN, hVD i ⟨x, hx, rfl⟩⟩
      ⟨Sum.inl x, hxN, hVD j ⟨x, hij ▸ hx, rfl⟩⟩
  let 𝒱 : Set (Set X) := range V
  have h𝒱adm : IsAdmissible W 𝒱 := by
    refine ⟨countable_range V, infinite_range_of_injective hVinj, ?_, ?_⟩
    · rintro _ ⟨k, rfl⟩
      exact ⟨hVo k, hVne k, hVc k, hVW k⟩
    · intro x
      obtain ⟨N, hN, hsub⟩ := hDdisc (Sum.inl x)
      refine ⟨Sum.inl ⁻¹' N,
        (isOpenEmbedding_inl W).continuous.continuousAt.preimage_mem_nhds hN, ?_⟩
      rintro _ ⟨⟨i, rfl⟩, a, haN, haVi⟩ _ ⟨⟨j, rfl⟩, b, hbN, hbVj⟩
      have hij : i = j :=
        hsub ⟨Sum.inl a, haN, hVD i ⟨a, haVi, rfl⟩⟩ ⟨Sum.inl b, hbN, hVD j ⟨b, hbVj, rfl⟩⟩
      rw [hij]
  -- Helper: given a node `t` whose family is not essentially disjoint from `𝒱`, find a child
  -- of `t` whose family is also not essentially disjoint from `𝒱`.
  have hnext : ∀ {n : ℕ} (t : Node W n), ¬EssDisjoint t.family 𝒱 →
      ∃ s : Node W (n + 1), s.1 = t ∧ ¬EssDisjoint s.family 𝒱 := by
    intro n t hnot
    have hinf : {U ∈ t.family | (U ∩ ⋃₀ 𝒱).Nonempty}.Infinite := by
      intro hfin
      exact hnot ((t.admissible.essDisjoint_iff_left h𝒱adm).mpr hfin)
    let emb := hinf.natEmbedding
    let U : ℕ → Set X := fun k ↦ (emb k).val
    have hUmem : ∀ k, U k ∈ t.family := fun k ↦ (emb k).property.1
    have hUmeet : ∀ k, (U k ∩ ⋃₀ 𝒱).Nonempty := fun k ↦ (emb k).property.2
    have hUinj : Function.Injective U := fun i j hij ↦ emb.injective (Subtype.ext hij)
    have hMstep : ∀ k : ℕ, ∃ M : Set X, IsOpen M ∧ M.Nonempty ∧
        closure M ⊆ U k ∧ M ⊆ ⋃₀ 𝒱 := by
      intro k
      obtain ⟨x, hxU, A, hA, hxA⟩ := hUmeet k
      have hopen : IsOpen (U k ∩ A) :=
        (t.admissible.2.2.1 (U k) (hUmem k)).1.inter (h𝒱adm.2.2.1 A hA).1
      obtain ⟨M, hMo, hxM, hMcl⟩ := exists_open_closure_subset (hopen.mem_nhds ⟨hxU, hxA⟩)
      exact ⟨M, hMo, ⟨x, hxM⟩, hMcl.trans inter_subset_left,
        (subset_closure.trans (hMcl.trans inter_subset_right)).trans (subset_sUnion_of_mem hA)⟩
    choose M hMo hMne hMcl hM𝒱 using hMstep
    have hMinj : Function.Injective M := by
      intro i j hij
      obtain ⟨x, hx⟩ := hMne i
      have hxUi : x ∈ U i := hMcl i (subset_closure hx)
      have hxUj : x ∈ U j := hMcl j (subset_closure (hij ▸ hx))
      apply hUinj
      by_contra hne
      exact Set.disjoint_left.mp
        (t.admissible.2.2.2.pairwiseDisjoint (hUmem i) (hUmem j) hne) hxUi hxUj
    let ℳ : Set (Set X) := range M
    have hℳadm : IsAdmissible W ℳ := by
      refine ⟨countable_range M, infinite_range_of_injective hMinj, ?_, ?_⟩
      · rintro _ ⟨k, rfl⟩
        have hUk := t.admissible.2.2.1 (U k) (hUmem k)
        exact ⟨hMo k, hMne k,
          hUk.2.2.1.of_isClosed_subset isClosed_closure (hMcl k |>.trans subset_closure),
          (hMcl k |>.trans subset_closure).trans hUk.2.2.2⟩
      · intro x
        obtain ⟨N, hN, hsub⟩ := t.admissible.2.2.2 x
        refine ⟨N, hN, ?_⟩
        rintro _ ⟨⟨i, rfl⟩, a, haN, haMi⟩ _ ⟨⟨j, rfl⟩, b, hbN, hbMj⟩
        have hUeq : U i = U j :=
          hsub ⟨hUmem i, a, haN, hMcl i (subset_closure haMi)⟩
            ⟨hUmem j, b, hbN, hMcl j (subset_closure hbMj)⟩
        rw [hUinj hUeq]
    have hℳref : RefinesOneToOne ℳ t.family := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨k, rfl⟩
        exact ⟨U k, hUmem k, hMcl k⟩
      · intro A hA
        rintro _ ⟨⟨i, rfl⟩, a, haMi, haA⟩ _ ⟨⟨j, rfl⟩, b, hbMj, hbA⟩
        have h1 : U i = A := by
          by_contra hne
          exact Set.disjoint_left.mp
            (t.admissible.2.2.2.pairwiseDisjoint (hUmem i) hA hne)
            (hMcl i (subset_closure haMi)) haA
        have h2 : U j = A := by
          by_contra hne
          exact Set.disjoint_left.mp
            (t.admissible.2.2.2.pairwiseDisjoint (hUmem j) hA hne)
            (hMcl j (subset_closure hbMj)) hbA
        rw [hUinj (h1.trans h2.symm)]
    obtain ⟨𝒮, h𝒮mem, h𝒮not⟩ := maxFamily_maximal
      (fun 𝒲 ↦ IsAdmissible W 𝒲 ∧ RefinesOneToOne 𝒲 t.family) (fun _ h ↦ h.1) ⟨hℳadm, hℳref⟩
    let s : Node W (n + 1) := ⟨t, ⟨𝒮, h𝒮mem⟩⟩
    refine ⟨s, rfl, fun hdisj ↦ h𝒮not ?_⟩
    have hℳsub : ⋃₀ ℳ ⊆ ⋃₀ 𝒱 := by
      rintro x ⟨_, ⟨k, rfl⟩, hx⟩
      exact hM𝒱 k hx
    exact (s.admissible.essDisjoint_iff_left hℳadm).mpr
      (hdisj.1.subset fun A ⟨hA, x, hxA, hxℳ⟩ ↦ ⟨hA, x, hxA, hℳsub hxℳ⟩)
  -- Build an infinite branch `f : Branch W` whose every node is not essentially disjoint from `𝒱`.
  obtain ⟨𝒰₀, h𝒰₀mem, h𝒰₀not⟩ := maxFamily_maximal (IsAdmissible W) (fun _ h ↦ h) h𝒱adm
  let t₀ : Node W 0 := ⟨𝒰₀, h𝒰₀mem⟩
  let seq : ∀ n : ℕ, {t : Node W n // ¬EssDisjoint t.family 𝒱} :=
    Nat.rec ⟨t₀, h𝒰₀not⟩ fun n ih ↦
      ⟨(hnext ih.val ih.property).choose, (hnext ih.val ih.property).choose_spec.2⟩
  let f : Branch W := {
    node := fun n ↦ (seq n).val
    compat := fun n ↦ (hnext (seq n).val (seq n).property).choose_spec.1 }
  -- Now `f` must have a neighborhood meeting at most one `D k`, contradiction!
  obtain ⟨N, hN, hNsub⟩ := hDdisc (Sum.inr f)
  obtain ⟨B, hB, hfB, hBN⟩ := (isTopologicalBasis_extensionBasis W).mem_nhds_iff.mp hN
  have hfB' : ∃ (n : ℕ) (K : Set (Set X)), K.Finite ∧ B = basicOpen (f.node n) K := by
    rcases hB with ⟨O, _, rfl⟩ | ⟨n, t, K, hK, rfl⟩
    · rcases hfB with ⟨x', _, heq⟩
      exact (Sum.inl_ne_inr heq).elim
    · rcases hfB with ⟨x', _, heq⟩ | ⟨g, hgt, heq⟩
      · exact (Sum.inl_ne_inr heq).elim
      · cases Sum.inr.inj heq
        subst hgt
        exact ⟨n, K, hK, rfl⟩
  obtain ⟨n, K, hK, rfl⟩ := hfB'
  have hfn_not : ¬EssDisjoint (f.node n).family 𝒱 := (seq n).property
  have hfn_inf : {A ∈ (f.node n).family | (A ∩ ⋃₀ 𝒱).Nonempty}.Infinite := fun hfin ↦
    hfn_not (((f.node n).admissible.essDisjoint_iff_left h𝒱adm).mpr hfin)
  have hdiff_inf : ({A ∈ (f.node n).family | (A ∩ ⋃₀ 𝒱).Nonempty} \ K).Infinite :=
    hfn_inf.sdiff hK
  obtain ⟨A₁, ⟨⟨hA₁, x₁, hx₁A₁, _, ⟨k₁, rfl⟩, hx₁V₁⟩, hA₁nK⟩⟩ := hdiff_inf.nonempty
  have hfin_k₁ : {A ∈ (f.node n).family | (closure (V k₁) ∩ A).Nonempty}.Finite :=
    (f.node n).admissible.2.2.2.finite_inter_compact (hVc k₁)
  obtain ⟨A₂, ⟨⟨⟨hA₂, x₂, hx₂A₂, _, ⟨k₂, rfl⟩, hx₂V₂⟩, hA₂nK⟩, hA₂nk₁⟩⟩ :=
    (hdiff_inf.sdiff hfin_k₁).nonempty
  have hk_ne : k₁ ≠ k₂ := by
    rintro rfl
    exact hA₂nk₁ ⟨hA₂, x₂, subset_closure hx₂V₂, hx₂A₂⟩
  have h1 : (N ∩ D k₁).Nonempty :=
    ⟨Sum.inl x₁, hBN (Or.inl ⟨x₁, ⟨A₁, ⟨hA₁, hA₁nK⟩, hx₁A₁⟩, rfl⟩), hVD k₁ ⟨x₁, hx₁V₁, rfl⟩⟩
  have h2 : (N ∩ D k₂).Nonempty :=
    ⟨Sum.inl x₂, hBN (Or.inl ⟨x₂, ⟨A₂, ⟨hA₂, hA₂nK⟩, hx₂A₂⟩, rfl⟩), hVD k₂ ⟨x₂, hx₂V₂, rfl⟩⟩
  exact hk_ne (hNsub h1 h2)

/-- A space with no countably infinite discrete family of nonempty open sets is pseudocompact. -/
theorem pseudocompactSpace_of_no_infinite_discrete_open {Y : Type*} [TopologicalSpace Y]
    (h : ¬∃ D : ℕ → Set Y,
      (∀ k, IsOpen (D k) ∧ (D k).Nonempty) ∧
      (∀ y : Y, ∃ N ∈ 𝓝 y, {k : ℕ | (N ∩ D k).Nonempty}.Subsingleton)) :
    PseudocompactSpace Y := by
  refine ⟨fun f ↦ ?_⟩
  have hbdd : ∃ M : ℝ, ∀ y : Y, |f y| ≤ M := by
    by_contra hunb
    push Not at hunb
    let y : ℕ → Y := Nat.rec (hunb 0).choose fun _ prev ↦ (hunb (|f prev| + 2)).choose
    have hy_step : ∀ k, |f (y k)| + 2 < |f (y (k + 1))| := fun k ↦
      (hunb (|f (y k)| + 2)).choose_spec
    have hy_sep : ∀ {i j : ℕ}, i < j → |f (y i)| + 2 ≤ |f (y j)| := by
      intro i j hij
      induction hij with
      | refl => exact (hy_step i).le
      | @step m _ ih => linarith [hy_step m]
    let D : ℕ → Set Y := fun k ↦ f ⁻¹' Metric.ball (f (y k)) (1 / 2)
    refine h ⟨D, fun k ↦ ⟨Metric.isOpen_ball.preimage f.continuous,
      ⟨y k, by simp [D]⟩⟩, fun z ↦ ?_⟩
    refine ⟨f ⁻¹' Metric.ball (f z) (1 / 2),
      (Metric.isOpen_ball.preimage f.continuous).mem_nhds (by simp), ?_⟩
    intro i hi j hj
    rcases lt_trichotomy i j with hij | rfl | hji
    · exfalso
      obtain ⟨a, haN, haD⟩ := hi
      obtain ⟨b, hbN, hbD⟩ := hj
      have h1 : |f a - f z| < 1 / 2 := by simpa [Real.dist_eq] using haN
      have h2 : |f a - f (y i)| < 1 / 2 := by simpa [D, Real.dist_eq] using haD
      have h3 : |f b - f z| < 1 / 2 := by simpa [Real.dist_eq] using hbN
      have h4 : |f b - f (y j)| < 1 / 2 := by simpa [D, Real.dist_eq] using hbD
      have h5 : |f (y j) - f (y i)| < 2 := by
        have := abs_sub_le (f (y j)) (f b) (f z)
        have := abs_sub_le (f z) (f a) (f (y i))
        have := abs_sub_le (f (y j)) (f z) (f (y i))
        rw [abs_sub_comm (f (y j)) (f b)] at *
        rw [abs_sub_comm (f z) (f a)] at *
        linarith
      have h6 : |f (y j)| - |f (y i)| ≤ |f (y j) - f (y i)| := abs_sub_abs_le_abs_sub _ _
      linarith [hy_sep hij]
    · rfl
    · exfalso
      obtain ⟨a, haN, haD⟩ := hi
      obtain ⟨b, hbN, hbD⟩ := hj
      have h1 : |f a - f z| < 1 / 2 := by simpa [Real.dist_eq] using haN
      have h2 : |f a - f (y i)| < 1 / 2 := by simpa [D, Real.dist_eq] using haD
      have h3 : |f b - f z| < 1 / 2 := by simpa [Real.dist_eq] using hbN
      have h4 : |f b - f (y j)| < 1 / 2 := by simpa [D, Real.dist_eq] using hbD
      have h5 : |f (y i) - f (y j)| < 2 := by
        have := abs_sub_le (f (y i)) (f a) (f z)
        have := abs_sub_le (f z) (f b) (f (y j))
        have := abs_sub_le (f (y i)) (f z) (f (y j))
        rw [abs_sub_comm (f (y i)) (f a)] at *
        rw [abs_sub_comm (f z) (f b)] at *
        linarith
      have h6 : |f (y i)| - |f (y j)| ≤ |f (y i) - f (y j)| := abs_sub_abs_le_abs_sub _ _
      linarith [hy_sep hji]
  obtain ⟨M, hM⟩ := hbdd
  exact ⟨⟨M, by rintro _ ⟨y, rfl⟩; exact le_trans (le_abs_self _) (hM y)⟩,
    ⟨-M, by rintro _ ⟨y, rfl⟩; exact neg_le_of_abs_le (hM y)⟩⟩

/-- Convert any development into a monotone (star-decreasing) development. -/
theorem exists_monotone_development (𝒢 : ℕ → Set (Set X))
    (hcov : ∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ)
    (hdev : ∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ U) :
    ∃ 𝒢' : ℕ → Set (Set X),
      (∀ n, (∀ U ∈ 𝒢' n, IsOpen U) ∧ ⋃₀ 𝒢' n = univ) ∧
      (∀ ⦃m n : ℕ⦄, m ≤ n → ∀ x : X, ⋃₀ {V ∈ 𝒢' n | x ∈ V} ⊆ ⋃₀ {V ∈ 𝒢' m | x ∈ V}) ∧
      (∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢' n | x ∈ V} ⊆ U) := by
  let 𝒢' : ℕ → Set (Set X) := fun n ↦
    {U | ∃ f : Fin (n + 1) → Set X, (∀ k : Fin (n + 1), f k ∈ 𝒢 k.val) ∧ U = ⋂ k, f k}
  refine ⟨𝒢', ?_, ?_, ?_⟩
  · intro n
    refine ⟨?_, ?_⟩
    · rintro U ⟨f, hf, rfl⟩
      exact isOpen_iInter_of_finite fun k ↦ (hcov k.val).1 (f k) (hf k)
    · ext x
      simp only [mem_sUnion, mem_univ, iff_true]
      have hmem : ∀ k : Fin (n + 1), ∃ G ∈ 𝒢 k.val, x ∈ G := fun k ↦ by
        have hx : x ∈ ⋃₀ 𝒢 k.val := (hcov k.val).2 ▸ mem_univ x
        exact hx
      choose f hf hxf using hmem
      exact ⟨⋂ k, f k, ⟨f, hf, rfl⟩, mem_iInter.mpr hxf⟩
  · rintro m n hmn x y ⟨U, ⟨⟨f, hf, rfl⟩, hxU⟩, hyU⟩
    let g : Fin (m + 1) → Set X := fun k ↦
      f ⟨k.val, Nat.lt_of_lt_of_le k.isLt (Nat.add_le_add_right hmn 1)⟩
    refine ⟨⋂ k, g k, ⟨⟨g, fun k ↦ hf ⟨k.val, Nat.lt_of_lt_of_le k.isLt
        (Nat.add_le_add_right hmn 1)⟩, rfl⟩,
      mem_iInter.mpr fun k ↦ mem_iInter.mp hxU _⟩,
      mem_iInter.mpr fun k ↦ mem_iInter.mp hyU _⟩
  · intro x U hUo hxU
    obtain ⟨n, hn⟩ := hdev x U hUo hxU
    refine ⟨n, ?_⟩
    rintro y ⟨V, ⟨⟨f, hf, rfl⟩, hxV⟩, hyV⟩
    exact hn ⟨f ⟨n, Nat.lt_succ_self n⟩,
      ⟨hf ⟨n, Nat.lt_succ_self n⟩, mem_iInter.mp hxV ⟨n, Nat.lt_succ_self n⟩⟩,
      mem_iInter.mp hyV ⟨n, Nat.lt_succ_self n⟩⟩

/-- **Simon–Tironi (2004), Theorem 2.4**: every locally compact, separable Moore space embeds as
an open dense subspace of a pseudocompact Moore space. -/
theorem exists_pseudocompact_moore_extension (X : Type) [TopologicalSpace X]
    [RegularSpace X] [T1Space X] [LocallyCompactSpace X] [SeparableSpace X]
    (𝒢 : ℕ → Set (Set X))
    (hcov : ∀ n, (∀ U ∈ 𝒢 n, IsOpen U) ∧ ⋃₀ 𝒢 n = univ)
    (hdev : ∀ x U, IsOpen U → x ∈ U → ∃ n, ⋃₀ {V ∈ 𝒢 n | x ∈ V} ⊆ U) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (e : X → Y),
      RegularSpace Y ∧ T1Space Y ∧
      (∃ ℋ : ℕ → Set (Set Y),
        (∀ n, (∀ U ∈ ℋ n, IsOpen U) ∧ ⋃₀ ℋ n = univ) ∧
        (∀ y U, IsOpen U → y ∈ U → ∃ n, ⋃₀ {V ∈ ℋ n | y ∈ V} ⊆ U)) ∧
      PseudocompactSpace Y ∧ Topology.IsEmbedding e ∧ Dense (range e) := by
  rcases isEmpty_or_nonempty X with hEmpty | hNe
  · refine ⟨X, inferInstance, id, inferInstance, inferInstance, ⟨𝒢, hcov, hdev⟩,
      ⟨fun f ↦ ⟨⟨0, by rintro _ ⟨x, _⟩; exact (hEmpty.false x).elim⟩,
        ⟨0, by rintro _ ⟨x, _⟩; exact (hEmpty.false x).elim⟩⟩⟩,
      Topology.IsEmbedding.id, by simp⟩
  · obtain ⟨q, hq⟩ := exists_dense_seq X
    have hWstep : ∀ n : ℕ, ∃ O : Set X, IsOpen O ∧ q n ∈ O ∧ IsCompact (closure O) := by
      intro n
      obtain ⟨C, hCc, hCnhds⟩ := exists_compact_mem_nhds (q n)
      obtain ⟨O, hOo, hqO, hOC⟩ := exists_open_closure_subset hCnhds
      exact ⟨O, hOo, hqO, hCc.of_isClosed_subset isClosed_closure hOC⟩
    choose Wseq hWopen hWq hWcomp using hWstep
    let W : Set X := ⋃ n, Wseq n
    have hW_open : IsOpen W := isOpen_iUnion hWopen
    have hW_dense : Dense W := hq.mono (by
      rintro _ ⟨n, rfl⟩
      exact mem_iUnion.mpr ⟨n, hWq n⟩)
    obtain ⟨𝒢', hcov', hmono', hdev'⟩ := exists_monotone_development 𝒢 hcov hdev
    let _ : TopologicalSpace (Extension W) := extensionTopology W
    refine ⟨Extension W, extensionTopology W, Sum.inl,
      regularSpace_extension W, t1Space_extension W,
      developable_extension Wseq hWopen hWcomp rfl 𝒢' hcov' hmono' hdev',
      pseudocompactSpace_of_no_infinite_discrete_open
        (not_exists_infinite_discrete_open hW_open hW_dense),
      (isOpenEmbedding_inl W).isEmbedding, dense_range_inl W⟩

end

end Tree

end TopologyByExample.SimonTironiMoore

end
end _Consolidated_005
