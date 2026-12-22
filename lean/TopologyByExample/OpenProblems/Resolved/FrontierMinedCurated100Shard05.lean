/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.SetTheory.Cardinal.Rat
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.Operators.GapTransfers
public import TopologyByExample.Spaces.CWStar
public import TopologyByExample.Spaces.CantorBranchRefinement
public import TopologyByExample.Spaces.FanCantorDeletion
public import TopologyByExample.Spaces.LexOmegaOneRatLowerSets
public import TopologyByExample.Spaces.MadFamilyKCSpace
public import TopologyByExample.Spaces.MadFamilySpace
public import TopologyByExample.Spaces.MadIdeal
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
public import TopologyByExample.Spaces.PositiveDispersionCantor
public import TopologyByExample.Spaces.PuncturedBetaNat
public import TopologyByExample.Spaces.RankExtensionOrdinalTrace
public import TopologyByExample.Spaces.RigidTreeProperties
public import TopologyByExample.Spaces.SigmaProduct.LargeIndex
public import TopologyByExample.Spaces.SparseTwin011
public import TopologyByExample.Spaces.SparseTwin016
public import TopologyByExample.Spaces.SparseTwin026
public import TopologyByExample.Spaces.ThetaSpace
public import TopologyByExample.Spaces.UltraLine
public import TopologyByExample.Spaces.UpperVietorisFinite
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.SierpinskiProductDispersion
public import TopologyByExample.Theorems.TinyBundle024
public import TopologyByExample.Theorems.UncountableRealPowerGDelta
public import TopologyByExample.Theorems.UniformConeSequentialLimits
import TopologyByExample.Operators.CocountableRefinement
import TopologyByExample.Theorems.ParacompactRealcompactness

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard05`

Consolidated from 25 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp8944.lean
section _Consolidated_001

/-!
# Biconnected limit point compact spaces are pseudocompact (TBE-OP-8944)

Let `X` be biconnected, with every infinite subset having an accumulation point, and suppose a
continuous `f : X → ℝ` is unbounded. Choose points `xₙ` with `|f xₙ₊₁| > |f xₙ| + 2`. For an
infinite set `N` of indices, an accumulation point `z` of `{xₙ : n ∈ N}` has a neighbourhood on
which `|f|` is within `1` of `|f z|`, and this neighbourhood contains at most one `xₖ`. Hence every
neighbourhood of `z` contains that `xₖ ≠ z`: `z ∈ closure {xₖ}`, so `{xₖ, z}` is connected and
`f z = f xₖ`. Applied to the even and to the odd indices this gives two disjoint connected sets with
two points each, which a biconnected space cannot contain. Hence TBE-OP-8944 is false.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8944

variable {X : Type*} [TopologicalSpace X]

/-- A two-point set `{x, z}` with `z ∈ closure {x}` is preconnected. -/
theorem isPreconnected_pair {x z : X} (h : z ∈ closure ({x} : Set X)) :
    IsPreconnected ({x, z} : Set X) :=
  isPreconnected_singleton.subset_closure (singleton_subset_iff.2 (mem_insert _ _)) (by
    rintro y (rfl | rfl)
    · exact subset_closure rfl
    · exact h)

/-- A sequence along which `|f|` grows by more than `2` at each step. -/
noncomputable def seq (f : C(X, ℝ)) (g : ℝ → X) : ℕ → X
  | 0 => g 0
  | n + 1 => g (|f (seq f g n)| + 2)

/-- In a limit point compact space, a continuous real function is bounded in absolute value. -/
theorem exists_bound [BiconnectedSpace X]
    (hacc : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) (f : C(X, ℝ)) :
    ∃ M : ℝ, ∀ x, |f x| ≤ M := by
  by_contra hcon
  push Not at hcon
  choose g hg using hcon
  set x := seq f g
  have hstep : ∀ n, |f (x n)| + 2 < |f (x (n + 1))| := fun n ↦ hg _
  have hlt : ∀ m n, m < n → |f (x m)| + 2 < |f (x n)| := by
    intro m n hmn
    induction n with
    | zero => omega
    | succ n ih =>
      rcases Nat.lt_succ_iff_lt_or_eq.1 hmn with h | rfl
      · linarith [ih h, hstep n]
      · exact hstep m
  have huniq : ∀ m n (w : ℝ), |(|f (x m)|) - w| < 1 → |(|f (x n)|) - w| < 1 → m = n := by
    intro m n w hm hn
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · have := hlt m n h
      rw [abs_lt] at hm hn; linarith
    · have := hlt n m h
      rw [abs_lt] at hm hn; linarith
  have hinj : Injective x := fun m n h ↦ huniq m n (|f (x m)|) (by simp) (by simp [h])
  -- the pair lemma
  have hpair : ∀ N : Set ℕ, N.Infinite → ∃ k ∈ N, ∃ z, z ≠ x k ∧ z ∈ closure {x k} := by
    intro N hN
    obtain ⟨z, hz⟩ := hacc _ (hN.image hinj.injOn)
    rw [accPt_iff_nhds] at hz
    set w := |f z|
    have hW0 : {y | |(|f y|) - w| < 1} ∈ 𝓝 z :=
      (isOpen_lt ((continuous_abs.comp f.continuous).sub continuous_const).abs
        continuous_const).mem_nhds (by simp)
    obtain ⟨y, ⟨hy0, k, hkN, rfl⟩, hyz⟩ := hz _ hW0
    refine ⟨k, hkN, z, Ne.symm hyz, mem_closure_iff_nhds.2 fun W hW ↦ ?_⟩
    obtain ⟨y', ⟨⟨hy'W, hy'0⟩, m, hmN, rfl⟩, -⟩ := hz _ (inter_mem hW hW0)
    exact ⟨x m, hy'W, by rw [huniq m k w hy'0 hy0]; rfl⟩
  obtain ⟨k₁, ⟨a, rfl⟩, z₁, hz₁, hc₁⟩ := hpair (range (2 * ·))
    (infinite_range_of_injective fun a b h ↦ by simpa using h)
  obtain ⟨k₂, ⟨b, rfl⟩, z₂, hz₂, hc₂⟩ := hpair (range (2 * · + 1))
    (infinite_range_of_injective fun a b h ↦ by simpa using h)
  have hf₁ : f z₁ = f (x (2 * a)) := by
    simpa using map_mem_closure f.continuous hc₁ (mapsTo_singleton.2 (mem_singleton _))
  have hf₂ : f z₂ = f (x (2 * b + 1)) := by
    simpa using map_mem_closure f.continuous hc₂ (mapsTo_singleton.2 (mem_singleton _))
  have hne : 2 * a ≠ 2 * b + 1 := by omega
  have hdisj : Disjoint ({x (2 * a), z₁} : Set X) {x (2 * b + 1), z₂} := by
    rw [disjoint_iff_forall_ne]
    have key : ∀ p ∈ ({x (2 * a), z₁} : Set X), ∀ q ∈ ({x (2 * b + 1), z₂} : Set X),
        f p = f (x (2 * a)) ∧ f q = f (x (2 * b + 1)) := by
      rintro p (rfl | rfl) q (rfl | rfl) <;> simp [hf₁, hf₂]
    intro p hp q hq hpq
    obtain ⟨h1, h2⟩ := key p hp q hq
    subst hpq
    exact hne (huniq _ _ (|f p|) (by simp [← h1]) (by simp [← h2]))
  rcases BiconnectedSpace.subsingleton_or_subsingleton (isPreconnected_pair hc₁)
    (isPreconnected_pair hc₂) hdisj with h | h
  · exact hz₁ (h (mem_insert_of_mem _ rfl) (mem_insert _ _))
  · exact hz₂ (h (mem_insert_of_mem _ rfl) (mem_insert _ _))

/-- TBE-OP-8944 is false: a biconnected space in which every infinite set has an accumulation
point is pseudocompact. -/
theorem not_curated100Frontier8944 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8944 := by
  rintro ⟨X, _, hB, hacc, hP⟩
  apply hP
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨M, hM⟩ := exists_bound hacc f
  exact ⟨⟨M, by rintro _ ⟨y, rfl⟩; exact (le_abs_self _).trans (hM y)⟩,
    ⟨-M, by rintro _ ⟨y, rfl⟩; exact neg_le.1 ((neg_le_abs _).trans (hM y))⟩⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8944

end
end _Consolidated_001

-- Source: TbeOp8963.lean
section _Consolidated_002

/-!
# TBE-OP-8963

A locally path-connected space with KC square that is not Hausdorff.

The witness and lemmas are in `TopologyByExample.ThetaSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined
open TopologyByExample.ThetaSpace TopologyByExample.ThetaSpace.TP

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8963

/-- `TBE-OP-8963`: a locally path-connected space with KC square that is not Hausdorff. -/
theorem curated100Frontier8963 : Curated100Frontier8963 :=
  ⟨TP (cocountable : Filter ℝ), inferInstance, kcSquare cocountable_compl_mem, inferInstance,
    @not_t2Space _ _ cocountable_neBot⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8963

end
end _Consolidated_002

-- Source: TbeOp8986.lean
section _Consolidated_003

/-!
# A rigid linearly ordered space that is not countable dense homogeneous (TBE-OP-8986)

We build a set `B` of reals containing the rationals such that, with the order topology (which is
the subspace topology, `B` being dense), the only autohomeomorphism of `B` is the identity.

An autohomeomorphism `h` of `B` is determined by its restriction `g : ℚ → ℝ` to the rationals,
and at each point `x ∈ B` the value `h x` is the limit of `g` at `x` along the rationals. There
are continuum many maps `ℚ → ℝ`; we list them in a recursion of length continuum, and at the stage
of a map `g` other than the inclusion we choose fresh points `x₁, x₂` to put into `B` and a fresh
point `y` to keep out of `B` so that no autohomeomorphism restricts to `g`:

* if `g` has no limit at some fresh `x`, put `x` into `B`;
* if `g` has a limit `v ≠ x` at a fresh `x` with `v` fresh, put `x` in and keep `v` out;
* if `g` has the same limit at two fresh points, put both in;
* otherwise all but fewer than continuum many fresh points `x` are limits of `g` at themselves.
  Near a rational `q` with `g q ≠ q`, continuity at `q` forces `g` close to `g q`, and a fresh
  point `x` close to `q` with limit `x` gives a contradiction, so no autohomeomorphism restricts
  to `g` at all.

Every inclusion-only restriction comes from the identity, so `B` is rigid. Then the rationals
and the rationals with one more point of `B` are countable dense sets that no autohomeomorphism
matches, so `B` is not countable dense homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal
open TopologyByExample.BernsteinRecursion (Index cardinal_index cardinal_initial exists_outside)

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8986

namespace RigidReal

/-- The map `g` has limit `v` at `x` along the rationals different from `x`. -/
def HasLim (g : ℚ → ℝ) (x v : ℝ) : Prop :=
  Tendsto g (comap ((↑) : ℚ → ℝ) (𝓝[≠] x)) (𝓝 v)

/-- Rationals accumulate at every real. -/
theorem neBot (x : ℝ) : NeBot (comap ((↑) : ℚ → ℝ) (𝓝[≠] x)) := by
  refine comap_neBot fun t ht ↦ ?_
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhdsWithin_iff.mp ht
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show x < x + ε by linarith)
  refine ⟨r, hsub ⟨?_, hr1.ne'⟩⟩
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- Limits along the rationals are unique. -/
theorem HasLim.eq {g : ℚ → ℝ} {x v w : ℝ} (h₁ : HasLim g x v) (h₂ : HasLim g x w) : v = w := by
  have := neBot x
  exact tendsto_nhds_unique h₁ h₂

/-- At a point of `B`, an autohomeomorphism of `B` is the limit of its values at rationals. -/
theorem hasLim_of_homeomorph {B : Set ℝ} (hQ : ∀ r : ℚ, (r : ℝ) ∈ B) (h : B ≃ₜ B)
    {g : ℚ → ℝ} (hg : ∀ r : ℚ, (h ⟨r, hQ r⟩ : ℝ) = g r) {x : ℝ} (hx : x ∈ B) :
    HasLim g x (h ⟨x, hx⟩) := by
  have hι : Tendsto (fun r : ℚ ↦ (⟨r, hQ r⟩ : B)) (comap ((↑) : ℚ → ℝ) (𝓝[≠] x))
      (𝓝 ⟨x, hx⟩) := by
    rw [nhds_subtype, tendsto_comap_iff]
    exact tendsto_comap.mono_right nhdsWithin_le_nhds
  have ht := (continuous_subtypeVal.tendsto _).comp ((h.continuous.tendsto _).comp hι)
  have he : (Subtype.val ∘ h ∘ fun r : ℚ ↦ (⟨r, hQ r⟩ : B)) = g := funext hg
  rw [he] at ht
  exact ht

/-- Putting `x₁, x₂` into `B` and keeping `y` out rules out every autohomeomorphism of `B`
that restricts to `g` on the rationals. -/
def Kills (g : ℚ → ℝ) (x₁ x₂ y : ℝ) : Prop :=
  ∀ B : Set ℝ, ∀ hQ : ∀ r : ℚ, (r : ℝ) ∈ B, x₁ ∈ B → x₂ ∈ B → y ∉ B →
    ∀ h : B ≃ₜ B, (∀ r : ℚ, (h ⟨r, hQ r⟩ : ℝ) = g r) → False

/-- Adding a point keeps a set of reals smaller than the continuum. -/
theorem small_insert {S : Set ℝ} (hS : #S < 𝔠) (a : ℝ) : #(insert a S : Set ℝ) < 𝔠 :=
  mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_lt_continuum.le hS)

/-- There is a real outside any set smaller than the continuum. -/
theorem exists_notMem {S : Set ℝ} (hS : #S < 𝔠) : ∃ x, x ∉ S := by
  obtain ⟨x, -, hx⟩ := exists_outside mk_univ_real hS
  exact ⟨x, hx⟩

/-- Fresh distinct points completing a given fresh point. -/
theorem exists_two {S : Set ℝ} (hS : #S < 𝔠) (a : ℝ) :
    ∃ b c : ℝ, b ∉ S ∧ c ∉ S ∧ b ≠ a ∧ c ≠ a ∧ b ≠ c := by
  obtain ⟨b, hb⟩ := exists_notMem (small_insert hS a)
  obtain ⟨c, hc⟩ := exists_notMem (small_insert (small_insert hS a) b)
  simp only [mem_insert_iff, not_or] at hb hc
  exact ⟨b, c, hb.2, hc.2.2, hb.1, hc.2.1, Ne.symm hc.1⟩

/-- The good choices at one stage. -/
def Good (S : Set ℝ) (g : ℚ → ℝ) (t : ℝ × ℝ × ℝ) : Prop :=
  t.1 ∉ S ∧ t.2.1 ∉ S ∧ t.2.2 ∉ S ∧ t.1 ≠ t.2.1 ∧ t.1 ≠ t.2.2 ∧ t.2.1 ≠ t.2.2 ∧
    ((∀ r : ℚ, g r = r) ∨ Kills g t.1 t.2.1 t.2.2)

/-- In the last case no autohomeomorphism restricts to `g` at all. -/
theorem no_ext {g : ℚ → ℝ} {q : ℚ} (hq : g q ≠ q) {S : Set ℝ} (hS : #S < 𝔠)
    (hA : ∀ x ∉ S, ∃ v, HasLim g x v)
    (hB : ∀ x ∉ S, ∀ v, HasLim g x v → v ∉ S → v = x)
    (hC : ∀ x₁ ∉ S, ∀ x₂ ∉ S, ∀ v, HasLim g x₁ v → HasLim g x₂ v → x₁ = x₂)
    {B : Set ℝ} (hQ : ∀ r : ℚ, (r : ℝ) ∈ B) (h : B ≃ₜ B)
    (hg : ∀ r : ℚ, (h ⟨r, hQ r⟩ : ℝ) = g r) : False := by
  classical
  let M : Set ℝ := {x | x ∉ S ∧ ¬ HasLim g x x}
  have hM : #M ≤ #S := by
    choose v hv using hA
    refine mk_le_of_injective (f := fun x : M ↦ (⟨v x x.property.1, ?_⟩ : S)) ?_
    · by_contra hn
      have he := hB x x.property.1 _ (hv x x.property.1) hn
      have hx := hv x x.property.1
      rw [he] at hx
      exact x.property.2 hx
    · intro a b hab
      have hab' : v a a.property.1 = v b b.property.1 := congrArg Subtype.val hab
      have hb := hv b b.property.1
      rw [← hab'] at hb
      exact Subtype.ext (hC a a.property.1 b b.property.1 _ (hv a a.property.1) hb)
  have hlim : HasLim g q (g q) := by
    have := hasLim_of_homeomorph hQ h hg (hQ q)
    rwa [hg q] at this
  set ε := dist (g q) q / 3 with hεdef
  have hε : 0 < ε := by have := dist_pos.mpr hq; positivity
  have hev := Metric.tendsto_nhds.mp hlim ε hε
  rw [eventually_comap] at hev
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhdsWithin_iff.mp hev
  set η := min δ ε with hηdef
  have hη : 0 < η := lt_min hδ hε
  have hsmall : #(S ∪ M : Set ℝ) < 𝔠 :=
    (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_lt_continuum.le hS (hM.trans_lt hS))
  obtain ⟨x, hxI, hxSM⟩ := exists_outside (mk_Ioo_real (show (q : ℝ) < q + η by linarith))
    hsmall
  simp only [mem_union, not_or, M, mem_ofPred_eq, not_and, not_not] at hxSM
  have hxx : HasLim g x x := hxSM.2 hxSM.1
  have hnear : ∀ᶠ r in comap ((↑) : ℚ → ℝ) (𝓝[≠] x), dist (g r) (g q) ≤ ε := by
    have hI : Ioo (q : ℝ) (q + η) ∈ 𝓝[≠] x := mem_nhdsWithin_of_mem_nhds (isOpen_Ioo.mem_nhds hxI)
    filter_upwards [preimage_mem_comap hI] with r hr
    refine (hball ⟨?_, ?_⟩ r rfl).le
    · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have := min_le_left δ ε
      constructor <;> linarith [hr.1, hr.2]
    · exact hr.1.ne'
  have := neBot x
  have hxq : dist x (g q) ≤ ε := le_of_tendsto (hxx.dist tendsto_const_nhds) hnear
  have hdx : dist x q < η := by
    rw [Real.dist_eq, abs_lt]
    constructor <;> linarith [hxI.1, hxI.2]
  have htri := dist_triangle (g q) x q
  rw [dist_comm (g q) x] at htri
  have := min_le_right δ ε
  have hpos := dist_pos.mpr hq
  linarith

/-- Every stage has a good choice. -/
theorem exists_good (g : ℚ → ℝ) {S : Set ℝ} (hS : #S < 𝔠) : ∃ t, Good S g t := by
  classical
  by_cases hid : ∀ r : ℚ, g r = r
  · obtain ⟨a, ha⟩ := exists_notMem hS
    obtain ⟨b, c, hb, hc, hba, hca, hbc⟩ := exists_two hS a
    exact ⟨(a, b, c), ha, hb, hc, Ne.symm hba, Ne.symm hca, hbc, Or.inl hid⟩
  push Not at hid
  obtain ⟨q, hq⟩ := hid
  by_cases hA : ∃ x ∉ S, ∀ v, ¬ HasLim g x v
  · obtain ⟨x, hxS, hx⟩ := hA
    obtain ⟨b, c, hb, hc, hba, hca, hbc⟩ := exists_two hS x
    refine ⟨(x, b, c), hxS, hb, hc, Ne.symm hba, Ne.symm hca, hbc, Or.inr ?_⟩
    intro B hQ hxB _ _ h hg
    exact hx _ (hasLim_of_homeomorph hQ h hg hxB)
  push Not at hA
  by_cases hB : ∃ x ∉ S, ∃ v, HasLim g x v ∧ v ∉ S ∧ v ≠ x
  · obtain ⟨x, hxS, v, hv, hvS, hvx⟩ := hB
    obtain ⟨b, hb⟩ := exists_notMem (small_insert (small_insert hS x) v)
    simp only [mem_insert_iff, not_or] at hb
    refine ⟨(x, b, v), hxS, hb.2.2, hvS, Ne.symm hb.2.1, Ne.symm hvx, hb.1, Or.inr ?_⟩
    intro B hQ hxB _ hvB h hg
    have he := (hasLim_of_homeomorph hQ h hg hxB).eq hv
    exact hvB (he ▸ (h ⟨x, hxB⟩).property)
  push Not at hB
  by_cases hC : ∃ x₁ ∉ S, ∃ x₂ ∉ S, x₁ ≠ x₂ ∧ ∃ v, HasLim g x₁ v ∧ HasLim g x₂ v
  · obtain ⟨x₁, h₁, x₂, h₂, h12, v, hv₁, hv₂⟩ := hC
    obtain ⟨c, hc⟩ := exists_notMem (small_insert (small_insert hS x₁) x₂)
    simp only [mem_insert_iff, not_or] at hc
    refine ⟨(x₁, x₂, c), h₁, h₂, hc.2.2, h12, Ne.symm hc.2.1, Ne.symm hc.1, Or.inr ?_⟩
    intro B hQ hx₁ hx₂ _ h hg
    have e₁ := (hasLim_of_homeomorph hQ h hg hx₁).eq hv₁
    have e₂ := (hasLim_of_homeomorph hQ h hg hx₂).eq hv₂
    exact h12 (congrArg Subtype.val (h.injective (Subtype.ext (e₁.trans e₂.symm))))
  push Not at hC
  obtain ⟨a, ha⟩ := exists_notMem hS
  obtain ⟨b, c, hb, hc, hba, hca, hbc⟩ := exists_two hS a
  refine ⟨(a, b, c), ha, hb, hc, Ne.symm hba, Ne.symm hca, hbc, Or.inr ?_⟩
  intro B hQ _ _ _ h hg
  refine no_ext hq hS hA (fun x hx v hv hvS ↦ ?_) (fun x₁ h₁ x₂ h₂ v hv₁ hv₂ ↦ ?_) hQ h hg
  · exact hB x hx v hv hvS
  · by_contra hne
    exact hC x₁ h₁ x₂ h₂ hne v hv₁ hv₂

/-- There are continuum many maps from the rationals to the reals. -/
theorem mk_rat_arrow : #(ℚ → ℝ) = 𝔠 := by
  rw [← power_def, mk_real, Cardinal.mkRat, continuum_power_aleph0]

/-- An enumeration of the maps from the rationals to the reals by the stages. -/
def enum : Index ≃ (ℚ → ℝ) := Classical.choice (Cardinal.eq.mp (cardinal_index.trans
  mk_rat_arrow.symm))

/-- The points already used before a stage, together with the rationals. -/
def used (a : Index) (old : ∀ b, b < a → ℝ × ℝ × ℝ) : Set ℝ :=
  range ((↑) : ℚ → ℝ) ∪ range (fun b : Iio a ↦ (old b b.property).1) ∪
    range (fun b : Iio a ↦ (old b b.property).2.1) ∪ range (fun b : Iio a ↦ (old b b.property).2.2)

/-- Fewer than continuum many points are used before each stage. -/
theorem mk_used (a : Index) (old : ∀ b, b < a → ℝ × ℝ × ℝ) : #(used a old) < 𝔠 := by
  have hr : #(range ((↑) : ℚ → ℝ)) < 𝔠 :=
    mk_range_le.trans_lt (by rw [Cardinal.mkRat]; exact aleph0_lt_continuum)
  have hi := cardinal_initial a
  have hc := aleph0_lt_continuum.le
  exact (mk_union_le _ _).trans_lt (add_lt_of_lt hc ((mk_union_le _ _).trans_lt
    (add_lt_of_lt hc ((mk_union_le _ _).trans_lt (add_lt_of_lt hc hr
      (mk_range_le.trans_lt hi))) (mk_range_le.trans_lt hi))) (mk_range_le.trans_lt hi))

/-- The triples chosen by the recursion. -/
def triples : Index → ℝ × ℝ × ℝ :=
  wellFounded_lt.fix fun a old ↦ (exists_good (enum a) (mk_used a old)).choose

/-- Each chosen triple is good for the points used before it. -/
theorem triples_spec (a : Index) :
    Good (used a fun b _ ↦ triples b) (enum a) (triples a) := by
  rw [triples, WellFounded.fix_eq]
  exact (exists_good (enum a) (mk_used a fun b _ ↦ triples b)).choose_spec

/-- Earlier chosen points are used before later stages. -/
theorem mem_used {a b : Index} (h : b < a) :
    (triples b).1 ∈ used a (fun c _ ↦ triples c) ∧
      (triples b).2.1 ∈ used a (fun c _ ↦ triples c) ∧
      (triples b).2.2 ∈ used a (fun c _ ↦ triples c) :=
  ⟨Or.inl (Or.inl (Or.inr ⟨⟨b, h⟩, rfl⟩)), Or.inl (Or.inr ⟨⟨b, h⟩, rfl⟩), Or.inr ⟨⟨b, h⟩, rfl⟩⟩

/-- The rationals are used before every stage. -/
theorem rat_mem_used (a : Index) (r : ℚ) : (r : ℝ) ∈ used a (fun c _ ↦ triples c) :=
  Or.inl (Or.inl (Or.inl ⟨r, rfl⟩))

/-- The rigid set of reals. -/
def B : Set ℝ :=
  range ((↑) : ℚ → ℝ) ∪ range (fun a ↦ (triples a).1) ∪ range (fun a ↦ (triples a).2.1)

/-- The rationals lie in `B`. -/
theorem rat_mem (r : ℚ) : (r : ℝ) ∈ B := Or.inl (Or.inl ⟨r, rfl⟩)

/-- The first chosen points lie in `B`. -/
theorem fst_mem (a : Index) : (triples a).1 ∈ B := Or.inl (Or.inr ⟨a, rfl⟩)

/-- The second chosen points lie in `B`. -/
theorem snd_mem (a : Index) : (triples a).2.1 ∈ B := Or.inr ⟨a, rfl⟩

/-- The excluded points stay out of `B`. -/
theorem thd_notMem (a : Index) : (triples a).2.2 ∉ B := by
  have hs := triples_spec a
  rintro ((⟨r, hr⟩ | ⟨b, hb⟩) | ⟨b, hb⟩)
  · exact hs.2.2.1 (hr ▸ rat_mem_used a r)
  · have hb' : (triples b).1 = (triples a).2.2 := hb
    rcases lt_trichotomy b a with h | rfl | h
    · exact hs.2.2.1 (hb' ▸ (mem_used h).1)
    · exact hs.2.2.2.2.1 hb'
    · exact (triples_spec b).1 (hb' ▸ (mem_used h).2.2)
  · have hb' : (triples b).2.1 = (triples a).2.2 := hb
    rcases lt_trichotomy b a with h | rfl | h
    · exact hs.2.2.1 (hb' ▸ (mem_used h).2.1)
    · exact hs.2.2.2.2.2.1 hb'
    · exact (triples_spec b).2.1 (hb' ▸ (mem_used h).2.2)

/-- The rationals, as points of `B`. -/
def rat (r : ℚ) : B := ⟨r, rat_mem r⟩

/-- The rationals are dense in `B`. -/
theorem dense_range_rat : Dense (range rat) := by
  refine dense_iff_inter_open.mpr fun U hU ⟨z, hz⟩ ↦ ?_
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW z hz
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show (z : ℝ) < z + ε by linarith)
  refine ⟨rat r, hball ?_, r, rfl⟩
  change (r : ℝ) ∈ Metric.ball (z : ℝ) ε
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- `B` carries the order topology. -/
theorem orderTopology : OrderTopology B := by
  refine ⟨le_antisymm ?_ ?_⟩
  · change _ ≤ TopologicalSpace.generateFrom _
    rw [TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  · let tOrd : TopologicalSpace B :=
      TopologicalSpace.generateFrom {s : Set B | ∃ a, s = Ioi a ∨ s = Iio a}
    intro U hUo
    change IsOpen[tOrd] U
    rw [@isOpen_iff_forall_mem_open B tOrd]
    intro x hxU
    obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (hWo.mem_nhds (by
      have : x ∈ Subtype.val ⁻¹' W := hWU.symm ▸ hxU
      exact this))
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show (x : ℝ) - ε < x by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show (x : ℝ) < x + ε by linarith)
    refine ⟨Ioi (rat a) ∩ Iio (rat b), fun y ⟨hya, hyb⟩ ↦ ?_,
      @IsOpen.inter B tOrd _ _
        (TopologicalSpace.isOpen_generateFrom_of_mem ⟨rat a, Or.inl rfl⟩)
        (TopologicalSpace.isOpen_generateFrom_of_mem ⟨rat b, Or.inr rfl⟩),
      ⟨ha2, hb1⟩⟩
    have hyW : y ∈ Subtype.val ⁻¹' W := hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have h1 : (a : ℝ) < y := hya
      have h2 : (y : ℝ) < b := hyb
      constructor <;> linarith)
    rwa [hWU] at hyW

/-- The only autohomeomorphism of `B` is the identity. -/
theorem rigidSpace : RigidSpace B := by
  refine ⟨fun h ↦ ?_⟩
  let g : ℚ → ℝ := fun r ↦ (h (rat r) : ℝ)
  have hs := (triples_spec (enum.symm g)).2.2.2.2.2.2
  rw [Equiv.apply_symm_apply] at hs
  rcases hs with hid | hk
  · have he : (h : B → B) = id := Continuous.ext_on dense_range_rat h.continuous continuous_id
      (by rintro _ ⟨r, rfl⟩; exact Subtype.ext (hid r))
    exact Homeomorph.ext fun z ↦ congrFun he z
  · exact (hk B rat_mem (fst_mem _) (snd_mem _) (thd_notMem _) h fun _ ↦ rfl).elim

/-- `B` is not countable dense homogeneous. -/
theorem not_countableDenseHomogeneousSpace : ¬ CountableDenseHomogeneousSpace B := by
  intro hcdh
  let a : Index := enum.symm fun _ ↦ 0
  let p : B := ⟨(triples a).1, fst_mem a⟩
  have hd₁ := dense_range_rat
  obtain ⟨h, hh⟩ := hcdh.out (range rat) (insert p (range rat)) (countable_range _) hd₁
    ((countable_range _).insert p) (hd₁.mono (subset_insert _ _))
  rw [rigidSpace.out h] at hh
  have hp : p ∈ range rat := by
    have : p ∈ (Homeomorph.refl B) '' range rat := hh ▸ mem_insert p _
    simpa only [mem_range, Homeomorph.refl_apply, id_eq, image_id'] using this
  obtain ⟨r, hr⟩ := hp
  have hr' : (r : ℝ) = (triples a).1 := congrArg Subtype.val hr
  exact (triples_spec a).1 (hr' ▸ rat_mem_used a r)

end RigidReal

/-- TBE-OP-8986 has a positive answer: a dense set of reals built by recursion is a rigid
linearly ordered space that is not countable dense homogeneous. -/
theorem curated100Frontier8986 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8986 :=
  ⟨RigidReal.B, inferInstance,
    ⟨inferInstance, RigidReal.orderTopology⟩,
    RigidReal.rigidSpace,
    RigidReal.not_countableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8986

end
end _Consolidated_003

-- Source: TbeOp8998.lean
section _Consolidated_004

/-!
# A sequentially discrete non-well-filtered space with the fixed-point property (TBE-OP-8998)

The space `TopologyByExample.PuncturedBetaNat.Pt`, `βℕ` minus a weak P-point whose proper closed
sets are the compact sets, has the fixed-point property, is sequentially discrete and is not
well-filtered.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8998

open PuncturedBetaNat in
/-- TBE-OP-8998: there is a space with the fixed-point property that is sequentially discrete and
not well-filtered. -/
theorem curated100Frontier8998 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8998 :=
  ⟨Pt, inferInstance, fixedPointProperty, sequentiallyDiscreteSpace, not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8998

end
end _Consolidated_004

-- Source: TbeOp9080.lean
section _Consolidated_005

/-!
# A large hereditarily separable KC space from a maximal almost disjoint family (TBE-OP-9080)

The witness and its properties are in `TopologyByExample.Spaces.MadFamilyKCSpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function
open Cardinal (mk_set mk_real cantor)
open TopologyByExample.MadFamilyKCSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9080

/-- TBE-OP-9080 holds: there is a hereditarily separable KC space of cardinality greater than
`2 ^ 𝔠`. -/
theorem curated100Frontier9080 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9080 :=
  ⟨Pt, inferInstance, hereditarilySeparable, kcSpace, not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9080

end
end _Consolidated_005

-- Source: TbeOp9081.lean
section _Consolidated_006

/-!
# A hereditarily separable, sequentially discrete uncountable space (TBE-OP-9081)

The real line refined by deleting sets with countable closure (`TopologyByExample.SeqReal`) is
hereditarily separable, sequentially discrete and uncountable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9081

/-- TBE-OP-9081 holds: a hereditarily separable, sequentially discrete uncountable space. -/
theorem curated100Frontier9081 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9081 :=
  ⟨SeqReal, inferInstance, SeqReal.hereditarilySeparableSpace,
    SeqReal.sequentiallyDiscreteSpace, SeqReal.not_countable⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9081

end
end _Consolidated_006

-- Source: TbeOp9100.lean
section _Consolidated_007

/-!
# A countably tight space with unique sequential limits that is not well-filtered (TBE-OP-9100)

The witness and its properties are in `TopologyByExample.Spaces.RankExtensionOrdinalTrace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.RankExtensionOrdinalTrace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9100

/-- TBE-OP-9100: there is a countably tight space with unique sequential limits that is not
well-filtered. -/
theorem curated100Frontier9100 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9100 :=
  ⟨Rank, inferInstance, inferInstance, inferInstance, not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9100

end
end _Consolidated_007

-- Source: TbeOp9132.lean
section _Consolidated_008

/-!
# A hereditarily separable space with unique sequential limits of cardinality above `2 ^ 𝔠`
(TBE-OP-9132)

The witness and its properties are in `TopologyByExample.Spaces.MadFamilySpace`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample.MadFamilySpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9132

/-- TBE-OP-9132 holds: there is a hereditarily separable space with unique sequential limits
whose cardinality exceeds `2 ^ 𝔠`. -/
theorem curated100Frontier9132 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9132 :=
  ⟨MadSpace (Set (Set ℝ)), inferInstance, hereditarilySeparableSpace,
    uniqueSequentialLimitsSpace, not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9132

end
end _Consolidated_008

-- Source: TbeOp9145.lean
section _Consolidated_009

/-!
# A non-normal topological group of countable tightness (TBE-OP-9145)

Let `S = {⋆} ⊔ ℕ ⊔ ℝ` and let `G` be the subgroup of the power `S → ℤ/2` (product topology) of
the finitely supported elements with an even number of nonzero coordinates. It is a topological
group, and a subspace of the Σ-product of copies of `ℤ/2` over `S`, which has countable tightness,
so it has countable tightness too.

The sets `A = {e⋆ + eᵢ : i ∈ ℕ}` and `B = {e⋆ + eⱼ : j ∈ ℝ}` are disjoint and closed in `G`: a
point in the closure of `A` has coordinate `1` at `⋆`, vanishes on `ℝ` and has at most one
nonzero coordinate in `ℕ`, and parity forces exactly one. They cannot be separated: if `U ⊇ A`
and `V ⊇ B` are open, each `e⋆ + eᵢ` has a cylinder neighbourhood in `U` over a finite set
`Fᵢ` of coordinates, so some `j ∈ ℝ` lies outside every `Fᵢ`; then some `i` lies outside the
finite set `Gⱼ` for `e⋆ + eⱼ`, and `e⋆ + eᵢ + eⱼ + e_{i'}`, with a fresh `i' ∈ ℕ`, lies in both
cylinders, hence in `U ∩ V`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9145

open TopologyByExample.SigmaProduct LargeIndex

/-- The index set `{⋆} ⊔ ℕ ⊔ ℝ`. -/
abbrev S : Type := Option (ℕ ⊕ ℝ)

/-- The generator of the two-element group. -/
def g : Two := Multiplicative.ofAdd 1

/-- The generator is not the identity. -/
theorem g_ne_one : g ≠ 1 := by decide

/-- The generator has order two. -/
theorem g_mul_g : g * g = 1 := by decide

/-- Every element other than the identity is the generator. -/
theorem eq_g {x : Two} (h : x ≠ 1) : x = g := by
  revert x h; decide

/-- The finitely supported elements of `S → ℤ/2` with an even number of nonzero coordinates. -/
def evenGroup : Subgroup (S → Two) where
  carrier := {x | (mulSupport x).Finite ∧ ∏ᶠ s, x s = 1}
  one_mem' := ⟨by simp, by simp⟩
  mul_mem' := fun {x y} hx hy => ⟨(hx.1.union hy.1).subset (mulSupport_mul _ _), by
    change ∏ᶠ s, x s * y s = 1
    rw [finprod_mul_distrib hx.1 hy.1, hx.2, hy.2, one_mul]⟩
  inv_mem' := fun {x} hx => ⟨by
    change (mulSupport x⁻¹).Finite
    rw [mulSupport_inv]; exact hx.1, by
    change ∏ᶠ s, (x s)⁻¹ = 1
    rw [finprod_inv_distrib, hx.2, inv_one]⟩

/-- The witness: the group `evenGroup` with the subspace topology. -/
abbrev Space : Type := evenGroup

/-- The indicator of a finite set of coordinates. -/
def ind (T : Finset S) : S → Two := fun s => if s ∈ T then g else 1

/-- The indicator of an even set of coordinates lies in `evenGroup`. -/
theorem ind_mem {T : Finset S} (hT : Even T.card) : ind T ∈ evenGroup := by
  have hsub : mulSupport (ind T) ⊆ (T : Set S) := fun s hs => by
    by_contra h
    exact hs (ite_eq_right h)
  refine ⟨T.finite_toSet.subset hsub, ?_⟩
  rw [finprod_eq_prod_of_mulSupport_subset _ hsub,
    Finset.prod_congr rfl fun s hs => (show ind T s = g from ite_eq_left hs), Finset.prod_const]
  obtain ⟨k, hk⟩ := hT
  rw [hk, ← two_mul, pow_mul, pow_two, g_mul_g, one_pow]

/-- The point `e⋆ + e_{φ k}` of the witness. -/
def pt {κ : Type*} (φ : κ → S) (hφ : ∀ k, φ k ≠ none) (k : κ) : Space :=
  ⟨ind {none, φ k}, ind_mem (by rw [Finset.card_pair (hφ k).symm]; exact even_two)⟩

/-- The points `e⋆ + e_{φ k}` form a closed set, for `φ` injective avoiding `⋆`. -/
theorem isClosed_range_pt {κ : Type*} {φ : κ → S} (hφ : ∀ k, φ k ≠ none) (hinj : Injective φ) :
    IsClosed (range (pt φ hφ)) := by
  refine isClosed_of_closure_subset fun x hx => ?_
  rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
    mem_closure_iff_cylinder] at hx
  have h1 : x.val none = g := by
    obtain ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, ht⟩ := hx {none}
    rw [← ht none (Finset.mem_singleton_self _)]
    simp only [pt, ind, Finset.mem_insert, Finset.mem_singleton, true_or, ↓reduceIte]
  have h2 : ∀ s, s ≠ none → s ∉ range φ → x.val s = 1 := by
    intro s hs hsr
    obtain ⟨_, ⟨_, ⟨k, rfl⟩, rfl⟩, ht⟩ := hx {s}
    rw [← ht s (Finset.mem_singleton_self _)]
    have : s ≠ φ k := fun h => hsr ⟨k, h.symm⟩
    simp only [pt, ind, Finset.mem_insert, hs, Finset.mem_singleton, this, or_self, ↓reduceIte]
  have h3 : ∀ k k', k ≠ k' → x.val (φ k) = 1 ∨ x.val (φ k') = 1 := by
    intro k k' hkk
    obtain ⟨_, ⟨_, ⟨m, rfl⟩, rfl⟩, ht⟩ := hx {φ k, φ k'}
    rw [← ht (φ k) (by simp), ← ht (φ k') (by simp)]
    by_cases hm : k = m
    · subst hm
      right
      simp only [pt, ind, Finset.mem_insert, hφ k', Finset.mem_singleton, hinj.ne hkk.symm,
          or_self, ↓reduceIte]
    · left
      simp only [pt, ind, Finset.mem_insert, hφ k, Finset.mem_singleton, hinj.ne hm, or_self,
          ↓reduceIte]
  obtain ⟨k, hk⟩ : ∃ k, x.val (φ k) ≠ 1 := by
    by_contra! hall
    have hpar := x.property.2
    rw [finprod_eq_single _ none fun s hs => ?_, h1] at hpar
    · exact g_ne_one hpar
    · by_cases hsr : s ∈ range φ
      · obtain ⟨k, rfl⟩ := hsr
        exact hall k
      · exact h2 s hs hsr
  refine ⟨k, Subtype.ext (funext fun s => ?_)⟩
  change ind {none, φ k} s = x.val s
  by_cases hs : s = none
  · subst hs; simp only [ind, Finset.mem_insert, Finset.mem_singleton, true_or, ↓reduceIte, h1]
  by_cases hsk : s = φ k
  · subst hsk; simp only [ind, Finset.mem_insert, Finset.mem_singleton, or_true, ↓reduceIte,
      eq_g hk]
  have : x.val s = 1 := by
    by_cases hsr : s ∈ range φ
    · obtain ⟨k', rfl⟩ := hsr
      exact (h3 k k' fun h => hsk (h ▸ rfl)).resolve_left hk
    · exact h2 s hs hsr
  simp only [ind, Finset.mem_insert, hs, Finset.mem_singleton, hsk, or_self, ↓reduceIte, this]


/-- A point of an open set of the witness has a cylinder neighbourhood inside it. -/
theorem exists_cylinder {U : Set Space} (hU : IsOpen U) {x : Space} (hx : x ∈ U) :
    ∃ F : Finset S, ∀ y : Space, (∀ s ∈ F, y.val s = x.val s) → y ∈ U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨F, u, hu, hFW⟩ := isOpen_pi_iff.1 hW x.val hx
  exact ⟨F, fun y hy => hFW fun s hs => (hy s hs) ▸ (hu s hs).2⟩

/-- The first block of points `e⋆ + eᵢ`, `i ∈ ℕ`. -/
abbrev ptA : ℕ → Space := pt (fun i => some (Sum.inl i)) fun _ => Option.some_ne_none _

/-- The second block of points `e⋆ + eⱼ`, `j ∈ ℝ`. -/
abbrev ptB : ℝ → Space := pt (fun j => some (Sum.inr j)) fun _ => Option.some_ne_none _

/-- The witness is not normal. -/
theorem not_normalSpace : ¬ NormalSpace Space := by
  intro hN
  have hA := isClosed_range_pt (φ := fun i : ℕ => some (Sum.inl i)) (fun _ => Option.some_ne_none _)
    fun _ _ h => Sum.inl_injective (Option.some_injective _ h)
  have hB := isClosed_range_pt (φ := fun j : ℝ => some (Sum.inr j)) (fun _ => Option.some_ne_none _)
    fun _ _ h => Sum.inr_injective (Option.some_injective _ h)
  have hdisj : Disjoint (range ptA) (range ptB) := by
    rw [disjoint_iff_forall_ne]
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ h
    have := congrFun (congrArg Subtype.val h) (some (Sum.inl i))
    simp only [pt, ind, Finset.mem_insert, reduceCtorEq, Finset.mem_singleton, or_true,
      ↓reduceIte, Option.some.injEq, or_self] at this
    exact g_ne_one this
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation hA hB hdisj
  choose F hF using fun i => exists_cylinder hU (hAU ⟨i, rfl⟩)
  choose G hG using fun j => exists_cylinder hV (hBV ⟨j, rfl⟩)
  have hJ : {j : ℝ | ∃ i, some (Sum.inr j) ∈ F i}.Countable := by
    have : {j : ℝ | ∃ i, some (Sum.inr j) ∈ F i} =
        (fun j : ℝ => (some (Sum.inr j) : S)) ⁻¹' ⋃ i, (F i : Set S) := by
      ext j; simp only [mem_ofPred_eq, preimage_iUnion, mem_iUnion, mem_preimage, SetLike.mem_coe]
    rw [this]
    exact (countable_iUnion fun i => (F i).countable_toSet).preimage
      fun _ _ h => Sum.inr_injective (Option.some_injective _ h)
  obtain ⟨j, hj⟩ : ∃ j, j ∉ {j : ℝ | ∃ i, some (Sum.inr j) ∈ F i} := by
    by_contra! h
    exact Cardinal.not_countable_real (hJ.mono fun j _ => h j)
  simp only [mem_ofPred_eq, not_exists] at hj
  have hfin : ∀ T : Finset S, {i : ℕ | some (Sum.inl i) ∈ T}.Finite := fun T =>
    T.finite_toSet.preimage fun _ _ _ _ h => Sum.inl_injective (Option.some_injective _ h)
  obtain ⟨i, hi⟩ := (hfin (G j)).exists_notMem
  obtain ⟨i', hi'⟩ := ((hfin (G j ∪ F i)).union (finite_singleton i)).exists_notMem
  simp only [mem_union, mem_ofPred_eq, Finset.mem_union, mem_singleton_iff, not_or] at hi hi'
  obtain ⟨⟨hi'G, hi'F⟩, hii'⟩ := hi'
  let T : Finset S := {none, some (Sum.inl i), some (Sum.inr j), some (Sum.inl i')}
  have hT : Even T.card := by
    have : T.card = 4 := by
      simp only [Finset.mem_insert, reduceCtorEq, Finset.mem_singleton, or_self, not_false_eq_true,
          Finset.card_insert_of_notMem, Option.some.injEq, Sum.inl.injEq, Ne.symm hii',
          Finset.card_singleton, Nat.reduceAdd, T]
    rw [this]; exact ⟨2, rfl⟩
  let z : Space := ⟨ind T, ind_mem hT⟩
  have hzU : z ∈ U := hF i z fun s hs => by
    have h1 : s ≠ some (Sum.inr j) := fun h => hj i (h ▸ hs)
    have h2 : s ≠ some (Sum.inl i') := fun h => hi'F (h ▸ hs)
    simp only [ind, Finset.mem_insert, h1, Finset.mem_singleton, h2, or_self, or_false, pt, T, z]
  have hzV : z ∈ V := hG j z fun s hs => by
    have h1 : s ≠ some (Sum.inl i) := fun h => hi (h ▸ hs)
    have h2 : s ≠ some (Sum.inl i') := fun h => hi'G (h ▸ hs)
    simp only [ind, Finset.mem_insert, h1, Finset.mem_singleton, h2, or_false, false_or, pt, T, z]
  exact hUV.le_bot ⟨hzU, hzV⟩

/-- The witness, seen inside the Σ-product. -/
def toSigma (x : Space) : sigmaProduct S Two := ⟨x.val, x.property.1.countable⟩

/-- The inclusion into the Σ-product is inducing. -/
theorem isInducing_toSigma : IsInducing toSigma :=
  IsInducing.of_comp (continuous_subtypeVal.subtype_mk _) continuous_subtypeVal
    IsInducing.subtypeVal

/-- The witness has countable tightness, as a subspace of the Σ-product. -/
theorem countablyTightSpace : CountablyTightSpace Space := by
  refine ⟨fun A x hx => ?_⟩
  have hfx : toSigma x ∈ closure (toSigma '' A) := by
    rw [isInducing_toSigma.closure_eq_preimage_closure_image] at hx
    exact hx
  obtain ⟨C', hC'sub, hC'cnt, hfxC'⟩ := CountablyTightSpace.out _ _ hfx
  refine ⟨A ∩ toSigma ⁻¹' C', inter_subset_left, ?_, ?_⟩
  · exact (hC'cnt.preimage (f := toSigma)
      fun a b h => Subtype.ext (congrArg (fun y : sigmaProduct S Two => y.val) h)).mono
        inter_subset_right
  · rw [isInducing_toSigma.closure_eq_preimage_closure_image, mem_preimage]
    have himg : toSigma '' (A ∩ toSigma ⁻¹' C') = C' := by
      refine Subset.antisymm (image_subset_iff.2 inter_subset_right) fun y hy => ?_
      obtain ⟨a, ha, rfl⟩ := hC'sub hy
      exact ⟨a, ⟨ha, hy⟩, rfl⟩
    rwa [himg]

/-- TBE-OP-9145 holds. -/
theorem curated100Frontier9145 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9145 :=
  ⟨Space, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩, countablyTightSpace, not_normalSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9145

end
end _Consolidated_009

-- Source: TbeOp9167.lean
section _Consolidated_010

/-!
# A locally arc connected non-Fréchet–Urysohn space with a countable dispersion set (TBE-OP-9167)

Inside `CountableStar × [0, 1]` take the vertical segment over the centre together with a copy of
the `n`-th spoke placed at height `1 / (n + 2)`. The resulting comb is Hausdorff and locally path
connected, hence locally arc connected. Deleting the countably many points with a rational
coordinate leaves a totally disconnected set: the sum of the height and the distance from the
centre is irrational there, and the height takes only countably many values on each level set of
that sum.

The comb is not Fréchet–Urysohn. The bottom of the vertical segment lies in the closure of the
points at distance `1 / (m + 1)` from the centre on the teeth, but a sequence of such points
converging to it would have to visit infinitely many teeth, and its projection to the star would
be a compact set meeting infinitely many spokes.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Metric
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9167

namespace StarComb

open CWStar

/-- The height `1 / (n + 2)` of the `n`-th tooth. -/
noncomputable def toothHeight (n : ℕ) : I :=
  ⟨1 / (n + 2), by positivity, by
    rw [div_le_one (by positivity)]
    linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]⟩

/-- The height of the `n`-th tooth is `1 / (n + 2)`. -/
theorem toothHeight_val (n : ℕ) : (toothHeight n : ℝ) = 1 / (n + 2) := rfl

/-- Distinct teeth sit at distinct heights. -/
theorem toothHeight_injective : Function.Injective toothHeight := by
  intro m n h
  have h' : (1 : ℝ) / (m + 2) = 1 / (n + 2) := congrArg Subtype.val h
  rw [div_eq_div_iff (by positivity) (by positivity), one_mul, one_mul] at h'
  exact_mod_cast (add_right_cancel h').symm

/-- The comb: the segment over the centre and the `n`-th spoke at height `1 / (n + 2)`. -/
def combSet : Set (CountableStar × I) :=
  {z | z.1 = CWStar.center ∨ ∃ n r, z.1 = pt n r ∧ z.2 = toothHeight n}

/-- The comb, as a subspace of `CountableStar × [0, 1]`. -/
abbrev Comb : Type := combSet

/-- The point at height `s` on the vertical segment. -/
def vert (s : I) : Comb := ⟨(CWStar.center, s), Or.inl rfl⟩

/-- The point at distance `t` from the vertical segment on the `n`-th tooth. -/
noncomputable def tooth (n : ℕ) (t : I) : Comb :=
  ⟨(spoke n t, toothHeight n), by
    by_cases ht : t.val = 0
    · left
      simp only [spoke, ht, ↓reduceDIte]
    · right
      exact ⟨n, _, spoke_of_pos n (lt_of_le_of_ne t.property.left (Ne.symm ht)), rfl⟩⟩

/-- The root of the `n`-th tooth lies on the vertical segment. -/
theorem tooth_zero (n : ℕ) : tooth n 0 = vert (toothHeight n) :=
  Subtype.ext (Prod.ext (spoke_zero n) rfl)

/-- The vertical segment is a continuous image of the interval. -/
theorem continuous_vert : Continuous vert :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Each tooth is a continuous image of the interval. -/
theorem continuous_tooth (n : ℕ) : Continuous (tooth n) :=
  ((continuous_spoke n).prodMk continuous_const).subtype_mk _

/-- A comb point over the centre lies on the vertical segment. -/
theorem eq_vert {z : Comb} (h : z.val.1 = CWStar.center) : z = vert z.val.2 :=
  Subtype.ext (Prod.ext h rfl)

/-- The unit-interval point underlying a point of an open spoke. -/
def ofIoc (r : Ioc (0 : ℝ) 1) : I := ⟨r.val, r.property.left.le, r.property.right⟩

/-- A comb point on the `n`-th open spoke lies at the height of the `n`-th tooth. -/
theorem height_of_pt {z : Comb} {n : ℕ} {r : Ioc (0 : ℝ) 1} (h : z.val.1 = pt n r) :
    z.val.2 = toothHeight n := by
  rcases z.property with h' | ⟨m, s, hs, hh⟩
  · rw [h] at h'
    exact absurd h' (by simp)
  · rw [h] at hs
    obtain ⟨rfl, -⟩ := pt.inj hs
    exact hh

/-- The spoke map at a positive parameter is the corresponding spoke point. -/
theorem spoke_ofIoc (n : ℕ) (r : Ioc (0 : ℝ) 1) : spoke n (ofIoc r) = pt n r :=
  spoke_of_pos n (t := ofIoc r) r.property.left

/-- A comb point on the `n`-th open spoke lies on the `n`-th tooth. -/
theorem eq_tooth {z : Comb} {n : ℕ} {r : Ioc (0 : ℝ) 1} (h : z.val.1 = pt n r) :
    z = tooth n (ofIoc r) :=
  Subtype.ext (Prod.ext (h.trans (spoke_ofIoc n r).symm) (height_of_pt h))

/-- The affine path from `a` to `b` in the unit interval. -/
noncomputable def seg (a b s : I) : I :=
  ⟨(1 - s) * a + s * b, by
    nlinarith [a.property.left, b.property.left, s.property.left, s.property.right], by
    nlinarith [a.property.right, b.property.right, s.property.left, s.property.right,
      a.property.left, b.property.left]⟩

/-- The affine path is continuous. -/
theorem continuous_seg (a b : I) : Continuous (seg a b) :=
  Continuous.subtype_mk (by fun_prop) _

/-- The affine path starts at `a`. -/
theorem seg_zero (a b : I) : seg a b 0 = a := Subtype.ext (by simp [seg])

/-- The affine path ends at `b`. -/
theorem seg_one (a b : I) : seg a b 1 = b := Subtype.ext (by simp [seg])

/-- The affine path stays above the smaller endpoint. -/
theorem min_le_seg (a b s : I) : min (a : ℝ) b ≤ seg a b s := by
  have h1 := min_le_left (a : ℝ) b
  have h2 := min_le_right (a : ℝ) b
  change _ ≤ (1 - (s : ℝ)) * a + s * b
  nlinarith [s.property.left, s.property.right]

/-- The affine path stays below the larger endpoint. -/
theorem seg_le_max (a b s : I) : (seg a b s : ℝ) ≤ max (a : ℝ) b := by
  have h1 := le_max_left (a : ℝ) b
  have h2 := le_max_right (a : ℝ) b
  change (1 - (s : ℝ)) * a + s * b ≤ _
  nlinarith [s.property.left, s.property.right]

/-- The affine path between two positive parameters stays positive. -/
theorem seg_pos {a b : I} (ha : 0 < (a : ℝ)) (hb : 0 < (b : ℝ)) (s : I) :
    0 < (seg a b s : ℝ) := by
  change 0 < (1 - (s : ℝ)) * a + s * b
  rcases le_total (s : ℝ) (1 / 2) with h | h
  · nlinarith [mul_nonneg s.property.left hb.le, mul_nonneg (sub_nonneg.mpr h) ha.le]
  · nlinarith [mul_nonneg (sub_nonneg.mpr s.property.right) ha.le,
      mul_nonneg (sub_nonneg.mpr h) hb.le]

/-- The affine path between two points of a ball stays in the ball. -/
theorem dist_seg_lt {a b c : I} {ε : ℝ} (ha : dist a c < ε) (hb : dist b c < ε) (s : I) :
    dist (seg a b s) c < ε := by
  rw [Subtype.dist_eq, Real.dist_eq, abs_sub_lt_iff] at *
  have h1 := min_le_seg a b s
  have h2 := seg_le_max a b s
  rcases le_total (a : ℝ) b with hab | hab
  · rw [min_eq_left hab] at h1
    rw [max_eq_right hab] at h2
    constructor <;> linarith [ha.left, ha.right, hb.left, hb.right]
  · rw [min_eq_right hab] at h1
    rw [max_eq_left hab] at h2
    constructor <;> linarith [ha.left, ha.right, hb.left, hb.right]

/-- A continuous map of the interval into a set joins its endpoints in that set. -/
theorem joinedIn_of_map {F : Set Comb} {x y : Comb} {γ : I → Comb} (hγ : Continuous γ)
    (h0 : γ 0 = x) (h1 : γ 1 = y) (hF : ∀ s, γ s ∈ F) : JoinedIn F x y := by
  subst h0 h1
  exact ⟨⟨⟨γ, hγ⟩, rfl, rfl⟩, hF⟩

/-- A spoke point below the radius lies in the star neighbourhood. -/
theorem spoke_mem_starNbhd {δ : ℕ → ℝ} (n : ℕ) {t : I}
    (ht : (t : ℝ) < δ n) : spoke n t ∈ starNbhd δ := by
  by_cases h0 : t.val = 0
  · simp only [spoke, h0, ↓reduceDIte, starNbhd, mem_ofPred_eq]
  · simpa only [starNbhd, spoke, h0, ↓reduceDIte, mem_ofPred_eq] using ht

/-- Every point has arbitrarily small open neighbourhoods in which it is joined to every
point. -/
theorem exists_open_joined (z : Comb) (U : Set Comb) (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ V : Set Comb, IsOpen V ∧ z ∈ V ∧ V ⊆ U ∧ ∀ y ∈ V, JoinedIn V z y := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨u, v, hu, hv, hzu, hzv, huv⟩ := isOpen_prod_iff.mp hW z.val.1 z.val.2 hzU
  obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.mp hv _ hzv
  rcases hc : z.val.1 with _ | ⟨n, r⟩
  · rw [hc] at hzu
    obtain ⟨δ, hδ, hδu⟩ := exists_starNbhd_subset hu hzu
    rw [eq_vert hc]
    set t := z.val.2
    refine ⟨{y | y.val.1 ∈ starNbhd δ ∧ dist y.val.2 t < ε}, ?_,
      ⟨trivial, lt_of_eq_of_lt (dist_self _) hε⟩,
      fun y hy ↦ huv ⟨hδu hy.left, hεv hy.right⟩, ?_⟩
    · exact ((isOpen_starNbhd hδ).preimage (continuous_fst.comp continuous_subtypeVal)).inter
        (isOpen_lt ((continuous_snd.comp continuous_subtypeVal).dist continuous_const)
          continuous_const)
    have hvert : ∀ s : I, dist s t < ε → JoinedIn
        {y : Comb | y.val.1 ∈ starNbhd δ ∧ dist y.val.2 t < ε} (vert t) (vert s) := by
      intro s hs
      refine joinedIn_of_map (γ := fun τ ↦ vert (seg t s τ))
        (continuous_vert.comp (continuous_seg t s)) (by rw [seg_zero]) (by rw [seg_one]) ?_
      intro τ
      exact ⟨trivial, dist_seg_lt (lt_of_eq_of_lt (dist_self _) hε) hs τ⟩
    rintro y ⟨hy1, hy2⟩
    rcases hy : y.val.1 with _ | ⟨m, q⟩
    · rw [eq_vert hy]
      exact hvert _ hy2
    · have hh := height_of_pt hy
      rw [hh] at hy2
      rw [eq_tooth hy]
      refine (hvert _ hy2).trans ?_
      have hq : (q : ℝ) < δ m := by
        rw [hy] at hy1
        exact hy1
      refine joinedIn_of_map (γ := fun τ ↦ tooth m (seg 0 (ofIoc q) τ))
        ((continuous_tooth m).comp (continuous_seg _ _)) (by rw [seg_zero, tooth_zero])
        (by rw [seg_one]) ?_
      intro τ
      refine ⟨spoke_mem_starNbhd m ?_, hy2⟩
      have := seg_le_max 0 (ofIoc q) τ
      have h0 : max ((0 : I) : ℝ) (ofIoc q) = q := max_eq_right q.property.left.le
      rw [h0] at this
      exact lt_of_le_of_lt this hq
  · set r₀ := ofIoc r
    have hsp : spoke n r₀ = pt n r := spoke_of_pos n r.property.left
    have hzt : z.val.2 = toothHeight n := height_of_pt hc
    have hpre : IsOpen (spoke n ⁻¹' u) := hu.preimage (continuous_spoke n)
    obtain ⟨η, hη, hηu⟩ := Metric.isOpen_iff.mp hpre r₀ (by
      rw [mem_preimage, hsp, ← hc]
      exact hzu)
    have hret : ∀ s : Ioc (0 : ℝ) 1, retract n (pt n s) = ofIoc s := by
      intro s
      simp only [retract, ↓reduceIte, ofIoc]
    refine ⟨{y | y.val.1 ∈ {x : CountableStar | ∃ s, x = pt n s} ∧
      dist (retract n y.val.1) r₀ < η}, ?_,
      ⟨⟨r, hc⟩, by rw [hc, hret]; exact lt_of_eq_of_lt (dist_self _) hη⟩, ?_, ?_⟩
    · exact ((isOpen_openSpoke n).preimage (continuous_fst.comp continuous_subtypeVal)).inter
        (isOpen_lt (((continuous_retract n).comp (continuous_fst.comp continuous_subtypeVal)).dist
          continuous_const) continuous_const)
    · rintro y ⟨⟨s, hs⟩, hy⟩
      refine huv ⟨?_, ?_⟩
      · rw [hs, hret] at hy
        have := hηu hy
        rwa [mem_preimage, spoke_ofIoc, ← hs] at this
      · rw [height_of_pt hs, ← hzt]
        exact hzv
    · rintro y ⟨⟨s, hs⟩, hy⟩
      rw [hs, hret] at hy
      rw [eq_tooth hc, eq_tooth hs]
      refine joinedIn_of_map (γ := fun τ ↦ tooth n (seg r₀ (ofIoc s) τ))
        ((continuous_tooth n).comp (continuous_seg _ _)) (by rw [seg_zero])
        (by rw [seg_one]) ?_
      intro τ
      have hpos : (0 : ℝ) < seg r₀ (ofIoc s) τ := seg_pos r.property.left s.property.left τ
      refine ⟨⟨_, spoke_of_pos n hpos⟩, ?_⟩
      change dist (retract n (spoke n (seg r₀ (ofIoc s) τ))) r₀ < η
      rw [retract_spoke_self]
      exact dist_seg_lt (lt_of_eq_of_lt (dist_self _) hη) hy τ

/-- The comb is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Comb := by
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro z U hU hzU
  obtain ⟨V, hVo, hzV, hVU, hV⟩ := exists_open_joined z U hU hzU
  exact Filter.mem_of_superset (hVo.mem_nhds hzV) fun y hy ↦ (hV y hy).mono hVU

/-- The comb is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace Comb := by
  have := locallyPathConnectedSpace
  have := locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected (X := Comb)
  exact .of_locallyInjectivelyPathConnectedSpace

/-- The point `1 / (m + 1)` of the unit interval. -/
noncomputable def invSucc (m : ℕ) : I :=
  ⟨1 / (m + 1), by positivity, by
    rw [div_le_one (by positivity)]
    linarith [(m.cast_nonneg : (0 : ℝ) ≤ m)]⟩

/-- The comb is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace Comb := by
  intro hfu
  let A : Set Comb := range fun p : ℕ × ℕ ↦ tooth p.1 (invSucc p.2)
  have hcl : vert 0 ∈ closure A := by
    rw [_root_.mem_closure_iff]
    intro O hO hO0
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hO
    obtain ⟨u, v, hu, hv, hzu, hzv, huv⟩ := isOpen_prod_iff.mp hW CWStar.center 0 hO0
    obtain ⟨ε, hε, hεv⟩ := Metric.isOpen_iff.mp hv _ hzv
    obtain ⟨δ, hδ, hδu⟩ := exists_starNbhd_subset hu hzu
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (hδ n)
    refine ⟨tooth n (invSucc m), huv ⟨hδu (spoke_mem_starNbhd n hm), hεv ?_⟩, ⟨(n, m), rfl⟩⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |(1 : ℝ) / (n + 2) - 0| < ε
    rw [sub_zero, abs_of_pos (by positivity)]
    refine lt_of_le_of_lt ?_ hn
    gcongr
    norm_num
  obtain ⟨w, hwA, hw⟩ := hfu.closure_subset_seqClosure A hcl
  choose p hp using hwA
  have hK : IsCompact (insert CWStar.center (range fun k ↦ (w k).val.1)) :=
    ((continuous_fst.comp continuous_subtypeVal).tendsto _ |>.comp hw).isCompact_insert_range
  obtain ⟨B, hB⟩ := (isCompact_finite_spokes hK).bddAbove
  have hh : Tendsto (fun k ↦ ((w k).val.2 : ℝ)) atTop (𝓝 0) :=
    ((continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)).tendsto _).comp hw
  obtain ⟨k, hk⟩ := (hh.eventually (gt_mem_nhds (show (0 : ℝ) < 1 / (B + 2) by positivity))).exists
  have hwk : w k = tooth (p k).1 (invSucc (p k).2) := (hp k).symm
  have hpos : (0 : ℝ) < invSucc (p k).2 := by
    change (0 : ℝ) < 1 / ((p k).2 + 1)
    positivity
  have hmem : (p k).1 ∈ {i | ∃ r : Ioc (0 : ℝ) 1, pt i r ∈
      insert CWStar.center (range fun k ↦ (w k).val.1)} :=
    ⟨_, Or.inr ⟨k, show (w k).val.1 = _ by rw [hwk]; exact spoke_of_pos _ hpos⟩⟩
  have hle : (p k).1 ≤ B := hB hmem
  rw [hwk] at hk
  change (1 : ℝ) / ((p k).1 + 2) < 1 / (B + 2) at hk
  rw [div_lt_div_iff_of_pos_left one_pos (by positivity) (by positivity)] at hk
  have : ((p k).1 : ℝ) ≤ B := by exact_mod_cast hle
  linarith

/-- The distance from the centre along a spoke. -/
def radius : CountableStar → ℝ
  | CWStar.center => 0
  | pt _ r => r.val

/-- The distance from the centre of a spoke point is its parameter. -/
theorem radius_spoke (n : ℕ) (t : I) : radius (spoke n t) = t := by
  by_cases ht : t.val = 0
  · simp only [radius, spoke, ht, ↓reduceDIte]
  · simp only [radius, spoke, ht, ↓reduceDIte]

/-- The distance from the centre is continuous. -/
theorem continuous_radius : Continuous radius := by
  rw [CWStar.continuous_iff]
  intro i
  have : radius ∘ spoke i = fun t : I ↦ (t : ℝ) := funext (radius_spoke i)
  rw [this]
  exact continuous_subtypeVal

/-- The countable set of comb points with a rational coordinate. -/
noncomputable def ratSet : Set Comb :=
  range (fun q : ℚ ↦ vert (projIcc 0 1 zero_le_one q)) ∪
    range (fun p : ℕ × ℚ ↦ tooth p.1 (projIcc 0 1 zero_le_one p.2))

/-- Only countably many comb points have a rational coordinate. -/
theorem ratSet_countable : ratSet.Countable :=
  (countable_range _).union (countable_range _)

/-- Off the rational points, height plus distance from the centre is irrational. -/
theorem irrational_of_notMem {z : Comb} (hz : z ∉ ratSet) :
    Irrational ((z.val.2 : ℝ) + radius z.val.1) := by
  rcases hc : z.val.1 with _ | ⟨n, r⟩
  · rw [eq_vert hc] at hz
    simp only [radius, add_zero]
    rintro ⟨q, hq⟩
    refine hz (Or.inl ⟨q, ?_⟩)
    change vert (projIcc 0 1 zero_le_one (q : ℝ)) = vert z.val.2
    rw [hq, projIcc_of_mem _ z.val.2.property]
  · rw [eq_tooth hc] at hz
    have hr : Irrational (r : ℝ) := by
      rintro ⟨q, hq⟩
      refine hz (Or.inr ⟨(n, q), ?_⟩)
      change tooth n (projIcc 0 1 zero_le_one (q : ℝ)) = tooth n (ofIoc r)
      rw [hq]
      congr 1
      exact projIcc_of_mem _ (ofIoc r).property
    rw [height_of_pt hc, toothHeight_val]
    have h := hr.ratCast_add ((1 : ℚ) / (n + 2))
    push_cast at h
    exact h

/-- A preconnected set of irrational numbers has at most one point. -/
theorem subsingleton_of_irrational {T : Set ℝ} (hT : IsPreconnected T)
    (h : ∀ x ∈ T, Irrational x) : T.Subsingleton := by
  intro a ha b hb
  by_contra hne
  rcases lt_or_gt_of_ne hne with hab | hab
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hab
    exact h _ (hT.Icc_subset ha hb ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hab
    exact h _ (hT.Icc_subset hb ha ⟨hq1.le, hq2.le⟩) ⟨q, rfl⟩

/-- A comb point is determined by its height and its distance from the centre. -/
theorem eq_of_height_radius {x y : Comb} (hh : (x.val.2 : ℝ) = y.val.2)
    (hr : radius x.val.1 = radius y.val.1) : x = y := by
  rcases hx : x.val.1 with _ | ⟨n, r⟩ <;> rcases hy : y.val.1 with _ | ⟨m, s⟩
  · exact Subtype.ext (Prod.ext (hx.trans hy.symm) (Subtype.ext hh))
  · rw [hx, hy] at hr
    exact absurd hr (ne_of_lt s.property.left)
  · rw [hx, hy] at hr
    exact absurd hr (ne_of_gt r.property.left)
  · rw [height_of_pt hx, height_of_pt hy] at hh
    obtain rfl := toothHeight_injective (Subtype.ext hh)
    rw [hx, hy] at hr
    rw [eq_tooth hx, eq_tooth hy]
    congr 1
    exact Subtype.ext hr

/-- Deleting the rational points leaves a totally disconnected set. -/
theorem isTotallyDisconnected_compl : IsTotallyDisconnected ratSetᶜ := by
  intro S hS hpre
  let f : Comb → ℝ := fun z ↦ (z.val.2 : ℝ) + radius z.val.1
  let g : Comb → ℝ := fun z ↦ (z.val.2 : ℝ)
  have hg : Continuous g := continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal)
  have hf : Continuous f :=
    hg.add (continuous_radius.comp (continuous_fst.comp continuous_subtypeVal))
  have hfS : (f '' S).Subsingleton := subsingleton_of_irrational (hpre.image f hf.continuousOn)
    (by rintro _ ⟨z, hz, rfl⟩; exact irrational_of_notMem (hS hz))
  intro x hx y hy
  have hfxy : f x = f y := hfS ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  have hsub : g '' S ⊆ insert (f x) (range fun n : ℕ ↦ (1 : ℝ) / (n + 2)) := by
    rintro _ ⟨w, hw, rfl⟩
    rcases hc : w.val.1 with _ | ⟨n, r⟩
    · left
      have hfw : f w = f x := hfS ⟨w, hw, rfl⟩ ⟨x, hx, rfl⟩
      simp only [f, hc, radius, add_zero] at hfw
      exact hfw
    · right
      exact ⟨n, by simp only [g, height_of_pt hc, toothHeight_val]⟩
  have hgxy : g x = g y :=
    (((countable_range _).insert _).isTotallyDisconnected _ hsub
      (hpre.image g hg.continuousOn)) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
  refine eq_of_height_radius hgxy ?_
  have : f x - g x = f y - g y := by rw [hfxy, hgxy]
  simpa [f, g] using this

end StarComb

/-- **TBE-OP-9167**: a locally arc connected space with a countable dispersion set that is not
Fréchet–Urysohn. -/
theorem curated100Frontier9167 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9167 :=
  ⟨StarComb.Comb, inferInstance,
    ⟨⟨StarComb.ratSet, StarComb.ratSet_countable, StarComb.isTotallyDisconnected_compl⟩⟩,
    StarComb.locallyArcConnectedSpace, StarComb.not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9167

end
end _Consolidated_010

-- Source: TbeOp9207.lean
section _Consolidated_011

/-!
# A hereditarily Lindelöf refinement of the Cantor topology of weight above `𝔠` (TBE-OP-9207)

The witness and its properties are in `TopologyByExample.Spaces.CantorBranchRefinement`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace
open TopologyByExample.CantorBranchRefinement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9207

/-- TBE-OP-9207: there is a hereditarily Lindelöf space with a countable dispersion set whose
weight exceeds `𝔠`. -/
theorem curated100Frontier9207 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9207 :=
  ⟨Node, inferInstance, HasCountableDispersionSet.of_totallyDisconnectedSpace, inferInstance,
    not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9207

end
end _Consolidated_011

-- Source: TbeOp9216.lean
section _Consolidated_012

/-!
# A homogeneous hereditarily separable space that is not hereditarily Lindelöf (TBE-OP-9216)

The witness and its properties are in `TopologyByExample.Spaces.LexOmegaOneRatLowerSets`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.LexOmegaOneRatLowerSets

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9216

/-- TBE-OP-9216: there is a homogeneous hereditarily separable space that is not hereditarily
Lindelöf. -/
theorem curated100Frontier9216 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9216 :=
  ⟨Space, inferInstance, inferInstance, inferInstance, not_hereditarilyLindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9216

end
end _Consolidated_012

-- Source: TbeOp9226.lean
section _Consolidated_013

/-!
# An anticompact rigid space without a countable dispersion set (TBE-OP-9226)

For a rigid, anticompact, uncountable `T₁` space `R`, the product `R × Prop` with the Sierpiński
space is rigid (`TopologyByExample.SierpinskiProduct.rigidSpace`) and anticompact, and it has no
countable dispersion set. The library's rigid labelled tree serves as `R`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9226

/-- TBE-OP-9226: the product of the rigid labelled tree with the Sierpiński space is anticompact
and rigid, but has no countable dispersion set. -/
theorem curated100Frontier9226 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9226 := by
  have : T1Space Spaces.RigidTree.Tree :=
    ⟨fun x ↦ Spaces.RigidTree.closed_countable {x} (countable_singleton x)⟩
  exact ⟨Spaces.RigidTree.Tree × Prop, inferInstance, SierpinskiProduct.anticompactSpace_prod_prop,
    SierpinskiProduct.rigidSpace, SierpinskiProduct.not_hasCountableDispersionSet_prod_prop⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9226

end
end _Consolidated_013

-- Source: TbeOp9229.lean
section _Consolidated_014

/-!
# A biconnected hereditarily Lindelöf space of weight greater than `𝔠` (TBE-OP-9229)

The witness is the closed extension of the branch tree `TopologyByExample.BranchTree.Node`:
a new point is added to every nonempty open set. The tree is totally separated, so its closed
extension has a dispersion point and is biconnected. A subset of the closed extension is the new
point (perhaps) together with a copy of a subset of the tree, so hereditary Lindelöfness passes to
the closed extension, and the weight of the closed extension is that of the tree, greater than `𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9229

open TopologyByExample.BranchTree

/-- TBE-OP-9229 has a positive answer: the closed extension of the branch tree is biconnected and
hereditarily Lindelöf, and does not have weight at most `𝔠`. -/
theorem curated100Frontier9229 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9229 := by
  have := totallySeparatedSpace
  have := hereditarilyLindelofSpace
  have : HasDispersionPoint (ClosedExtension Node) :=
    ClosedExtension.hasDispersionPoint_iff.2 inferInstance
  exact ⟨ClosedExtension Node, inferInstance, inferInstance,
    ClosedExtension.lindelof_transfer.2 inferInstance,
    fun h ↦ not_weightAtMostContinuum (GapTransfers.weightAtMostContinuum_closedExtension_iff.1 h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9229

end
end _Consolidated_014

-- Source: TbeOp9256.lean
section _Consolidated_015

/-!
# TBE-OP-9256

TBE-OP-9256: there is a hereditarily separable space with KC square and more than `2 ^ 𝔠` points.
The proof uses `TopologyByExample.Spaces.MadIdeal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9256

/-- TBE-OP-9256: there is a hereditarily separable space with KC square and more than `2 ^ 𝔠`
points. -/
theorem curated100Frontier9256 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9256 :=
  ⟨MadIdeal.Space, inferInstance, MadIdeal.hereditarilySeparableSpace, MadIdeal.kcSquare,
    MadIdeal.not_mk_le⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9256

end
end _Consolidated_015

-- Source: TbeOp9296.lean
section _Consolidated_016

/-!
# An anticompact hereditarily separable space of size continuum (TBE-OP-9296)

The real line refined by deleting countable sets with countable closure
(`TopologyByExample.CountableClosureRefinedLine.Space`) is anticompact, hereditarily separable
and of size continuum.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9296

open TopologyByExample.CountableClosureRefinedLine

/-- TBE-OP-9296 holds. -/
theorem curated100Frontier9296 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9296 :=
  ⟨Space, inferInstance, anticompactSpace, hereditarilySeparableSpace,
    fun h => (lt_irrefl Cardinal.continuum) (by
      have h' : Cardinal.mk ℝ < Cardinal.continuum := h
      rwa [Cardinal.mk_real] at h')⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp9296

end
end _Consolidated_016

-- Source: TbeOp9341.lean
section _Consolidated_017

/-!
# TBE-OP-9341

TBE-OP-9341: there is an ultraconnected space with an infinite compact subset and no injective
convergent sequence. The proof uses `TopologyByExample.Spaces.UpperVietorisFinite`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9341

open TopologyByExample.UpperVietorisFinite

/-- TBE-OP-9341: there is an ultraconnected space with an infinite compact subset and no injective
convergent sequence. -/
theorem curated100Frontier9341 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9341 := by
  classical
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  exact ⟨UV (Ultrafilter ℕ), inferInstance, ultraconnectedSpace, not_anticompactSpace,
    not_hasNontrivialConvergentSequence not_hasNontrivialConvergentSequence_betaNat⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9341

end
end _Consolidated_017

-- Source: TbeOp9343.lean
section _Consolidated_018

/-!
# A countably compact, totally disconnected space that is not a Baire space (TBE-OP-9343)

The Cantor space times `ω + 1` with a twisted topology (`TopologyByExample.TwistedCantorLevels`)
is countably compact and totally disconnected but not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9343

/-- `Curated100Frontier9343` holds: the twisted product of the Cantor space with `ω + 1` is
countably compact and totally disconnected but not a Baire space. -/
theorem curated100Frontier9343 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9343 :=
  ⟨TwistedCantorLevels, inferInstance, inferInstance, inferInstance,
    TwistedCantorLevels.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9343

end
end _Consolidated_018

-- Source: TbeOp9363.lean
section _Consolidated_019

/-!
# TBE-OP-9363

TBE-OP-9363 has a positive answer: the product `ℝ → ℝ` admits a topological group structure, is
contractible, and is not perfectly normal. The proof uses
`TopologyByExample.Theorems.UncountableRealPowerGDelta`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9363

open TopologyByExample.UncountableRealPowerGDelta

/-- TBE-OP-9363 has a positive answer: the product `ℝ → ℝ` admits a topological group structure,
is contractible, and is not perfectly normal. -/
theorem curated100Frontier9363 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9363 :=
  ⟨ℝ → ℝ, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup, inferInstance,
    fun h ↦ not_isGδ_zero (h.closed_gdelta isClosed_singleton)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9363

end
end _Consolidated_019

-- Source: TbeOp9391.lean
section _Consolidated_020

/-!
# TBE-OP-9391

TBE-OP-9391: there is a contractible space with unique sequential limits that is not KC. The proof
uses `TopologyByExample.Theorems.UniformConeSequentialLimits`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9391

open TopologyByExample.UniformConeSequentialLimits

/-- TBE-OP-9391: there is a contractible space with unique sequential limits that is not KC. -/
theorem curated100Frontier9391 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9391 := by
  have := OmegaOnePlusOneDoubledEndpoint.uniqueSequentialLimitsSpace
  refine ⟨UniformCone OmegaOnePlusOneDoubledEndpoint, inferInstance,
    GapTransfers.contractibleSpace_uniformCone, uniqueSequentialLimitsSpace_uniformCone,
    not_kcSpace_uniformCone fun h ↦ OmegaOnePlusOneDoubledEndpoint.not_coherentSpace ?_⟩
  exact coherentSpace_of_kcSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp9391

end
end _Consolidated_020

-- Source: TbeOp9394.lean
section _Consolidated_021

/-!
# A separable countable dense homogeneous space that is not radial (TBE-OP-9394)

The real line with the open sets of a free ultrafilter concentrated on the naturals,
`TopologyByExample.UltraLine`, is separable and countable dense homogeneous but not radial.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9394

/-- TBE-OP-9394: the real line with the topology of a free ultrafilter concentrated on the
natural numbers is separable and countable dense homogeneous but not radial. -/
theorem curated100Frontier9394 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9394 :=
  ⟨UltraLine, inferInstance, UltraLine.countableDenseHomogeneousSpace,
    UltraLine.separableSpace, UltraLine.not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9394

end
end _Consolidated_021

-- Source: TbeOp9407.lean
section _Consolidated_022

/-!
# A dispersion point without nontrivial convergent sequences, not strongly connected (TBE-OP-9407)

The space `TopologyByExample.FanCantorDeletion.Pt` has a dispersion point and no nontrivial
convergent sequence, and it is not strongly connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9407

open FanCantorDeletion in
/-- TBE-OP-9407: there is a space with a dispersion point and no nontrivial convergent sequence
that is not strongly connected. -/
theorem curated100Frontier9407 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9407 :=
  ⟨Pt, inferInstance, hasDispersionPoint, not_hasNontrivialConvergentSequence,
    not_stronglyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9407

end
end _Consolidated_022

-- Source: TbeOp9409.lean
section _Consolidated_023

/-!
# TBE-OP-9409

TBE-OP-9409 has a positive answer: the part of positive height of `CompactDispersionCantor` has a
dispersion point, is σ-compact and weakly locally compact, and is not pseudocompact. The proof uses
`TopologyByExample.Spaces.PositiveDispersionCantor`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9409

/-- TBE-OP-9409 has a positive answer: the part of positive height of `CompactDispersionCantor`
has a dispersion point, is σ-compact and weakly locally compact, and is not pseudocompact. -/
theorem curated100Frontier9409 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9409 :=
  ⟨PositiveDispersionCantor, inferInstance, PositiveDispersionCantor.hasDispersionPoint,
    ⟨PositiveDispersionCantor.sigmaCompactSpace,
      PositiveDispersionCantor.weaklyLocallyCompactSpace⟩,
    PositiveDispersionCantor.notPseudocompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9409

end
end _Consolidated_023

-- Source: TbeOpBatch38.lean
section _Consolidated_024

/-!
# Solution to `TBE-OP-9407` via `CocountableRefinement KnasterKuratowskiFan`

Resolves `TBE-OP-9407` in ZFC using `CocountableRefinement KnasterKuratowskiFan`: refining the
Knaster–Kuratowski fan by all cocountable sets preserves the dispersion point and failure of strong
connectedness while eliminating all nontrivial convergent sequences.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.CocountableRefinement

namespace TopologyByExample.OpenProblems.Solutions.Batch38

private abbrev RefFan := CocountableRefinement KnasterKuratowskiFan

private lemma fan_nontrivial : Nontrivial KnasterKuratowskiFan := by
  refine ⟨⟨KnasterKuratowski.apexPt, KnasterKuratowski.toFan KnasterKuratowski.baseParam, ?_⟩⟩
  have hmem : KnasterKuratowski.toFan KnasterKuratowski.baseParam ∈
      range KnasterKuratowski.toFan := ⟨KnasterKuratowski.baseParam, rfl⟩
  rw [KnasterKuratowski.range_toFan] at hmem
  exact fun h ↦ hmem h.symm

private lemma fan_hasDispersionPoint : HasDispersionPoint KnasterKuratowskiFan :=
  @HasDispersionPoint.mk KnasterKuratowskiFan _ KnasterKuratowskiFan.preconnectedSpace
    ⟨KnasterKuratowski.apexPt, KnasterKuratowski.isTotallyDisconnected_compl_apexPt⟩

private lemma fan_not_stronglyConnected : ¬StronglyConnectedSpace KnasterKuratowskiFan := by
  intro hsc
  let f : C(KnasterKuratowskiFan, ℝ) := ⟨fun x ↦ x.val.2, continuous_snd.comp continuous_subtypeVal⟩
  have heq := hsc.apply_eq_apply f KnasterKuratowski.apexPt
    (KnasterKuratowski.toFan KnasterKuratowski.baseParam)
  have h1 : f KnasterKuratowski.apexPt = 1 / 2 := rfl
  have h2 : f (KnasterKuratowski.toFan KnasterKuratowski.baseParam) < 1 / 2 :=
    KnasterKuratowski.baseParam.property.2.1.2
  linarith

private lemma refFan_hasDispersionPoint : HasDispersionPoint RefFan := by
  have : BaireSpace KnasterKuratowskiFan := KnasterKuratowskiFan.baireSpace
  have : Nontrivial KnasterKuratowskiFan := fan_nontrivial
  have : HasDispersionPoint KnasterKuratowskiFan := fan_hasDispersionPoint
  exact CocountableRefinement.hasDispersionPoint

private lemma refFan_not_stronglyConnected : ¬StronglyConnectedSpace RefFan :=
  CocountableRefinement.not_stronglyConnectedSpace fan_not_stronglyConnected

/-- Solution to `TBE-OP-9407`: has a dispersion point, no nontrivial convergent sequences, not
strongly connected. -/
theorem tbeOp9407 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9407 :=
  ⟨RefFan, inferInstance, refFan_hasDispersionPoint, not_hasNontrivialConvergentSequence,
    refFan_not_stronglyConnected⟩

end TopologyByExample.OpenProblems.Solutions.Batch38

end
end _Consolidated_024

-- Source: TwoCardinalRealcompact.lean
section _Consolidated_025

/-!
# Realcompactness of the two-cardinal P-space

The two-cardinal P-space already used for TBE-OP-9241 is hereditarily
paracompact and Hausdorff. Its cardinality is below every measurable cardinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TwoCardinalRealcompact

open FrontierMined

/-- The two-cardinal example is a realcompact nonradial P-space. -/
theorem op9249 : Curated100Frontier9249 :=
  (by
    have := OmegaOneOmegaTwoPSpace.hereditarilyParacompactSpace
    have := CompactHausdorff.hereditarilyParacompact_paracompact (X := OmegaOneOmegaTwoPSpace)
    exact ⟨OmegaOneOmegaTwoPSpace, inferInstance, OmegaOneOmegaTwoPSpace.pSpace,
      realcompactSpace_of_paracompact_of_belowMeasurable
        (BelowMeasurable.two_continuum OmegaOneOmegaTwoPSpace.card_le_two_pow_continuum),
      OmegaOneOmegaTwoPSpace.not_radialSpace⟩)

end TopologyByExample.OpenProblems.Solutions.TwoCardinalRealcompact

end
end _Consolidated_025
