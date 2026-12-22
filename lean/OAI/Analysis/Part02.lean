/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Lean.Elab.Tactic.Omega
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Analysis.LocallyConvex.WeakSpace
public import Mathlib.Analysis.Normed.Group.Basic
public import Mathlib.Analysis.Normed.Module.Ball.Pointwise
public import Mathlib.Analysis.Normed.Module.Basic
public import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Basic.Real.Basic
public import Mathlib.Order.Filter.Ultrafilter.Defs
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.UniformSpace.Pi
public import OAI.Analysis.Part01

/-!
# `OAI.Analysis.Part02`

Consolidated from 34 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: OAI.Analysis.Nonexpansive.ScalarNormalization
section _Consolidated_001

/-!
# Scalar normalization in the original norm

We move the actual invariant set by a positive scalar and conjugate its
map. No norm instance is replaced. Minimality and absence of fixed points
are transported by the explicit inverse scalar multiplication.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set Metric TopologicalSpace
open scoped Pointwise

namespace ReflexiveFixedPoints

universe u
variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The actual homothety between a set and its nonzero scalar image. -/
def scaledSubtypeEquiv (K : Set X) (c : ℝ) (hc : c ≠ 0) : K ≃ (c • K : Set X) where
  toFun x := ⟨c • (x : X), ⟨x, x.property, rfl⟩⟩
  invFun y := ⟨c⁻¹ • (y : X), by
    obtain ⟨x, hx, hxy⟩ := y.property
    rw [← hxy, inv_smul_smul₀ hc]
    exact hx⟩
  left_inv x := by ext; exact inv_smul_smul₀ hc (x : X)
  right_inv y := by ext; exact smul_inv_smul₀ hc (y : X)

@[simp] theorem scaledSubtypeEquiv_apply (K : Set X) (c : ℝ) (hc : c ≠ 0) (x : K) :
    (scaledSubtypeEquiv K c hc x : X) = c • (x : X) := rfl

@[simp] theorem scaledSubtypeEquiv_symm_apply
    (K : Set X) (c : ℝ) (hc : c ≠ 0) (y : (c • K : Set X)) :
    ((scaledSubtypeEquiv K c hc).symm y : X) = c⁻¹ • (y : X) := rfl

/-- Conjugate an actual selfmap by the scalar bijection. -/
def scaledMap (K : Set X) (T : K → K) (c : ℝ) (hc : c ≠ 0) :
    (c • K : Set X) → (c • K : Set X) :=
  fun y => scaledSubtypeEquiv K c hc (T ((scaledSubtypeEquiv K c hc).symm y))

/-- Fixed points pull back through the actual scalar change of variables. -/
theorem scaledMap_fixed_iff (K : Set X) (T : K → K) (c : ℝ) (hc : c ≠ 0)
    (y : (c • K : Set X)) :
    scaledMap K T c hc y = y ↔
      T ((scaledSubtypeEquiv K c hc).symm y) = (scaledSubtypeEquiv K c hc).symm y := by
  constructor
  · intro h
    have := congrArg (scaledSubtypeEquiv K c hc).symm h
    simpa only [scaledMap, Equiv.symm_apply_apply] using this
  · intro h
    change scaledSubtypeEquiv K c hc _ = y
    rw [h, Equiv.apply_symm_apply]

/-- Conjugation by a positive homothety preserves nonexpansiveness. -/
theorem scaledMap_nonexpansive (K : Set X) (T : K → K)
    (hT : LipschitzWith 1 T) (c : ℝ) (hc : 0 < c) :
    LipschitzWith 1 (scaledMap K T c hc.ne') := by
  apply LipschitzWith.of_dist_le_mul
  intro y z
  let e := scaledSubtypeEquiv K c hc.ne'
  have ht := hT.dist_le_mul (e.symm y) (e.symm z)
  have ht' : ‖(T (e.symm y) : X) - (T (e.symm z) : X)‖ ≤
      ‖(e.symm y : X) - (e.symm z : X)‖ := by
    simpa only [one_mul, NNReal.coe_one, Subtype.dist_eq, dist_eq_norm] using ht
  simp only [Subtype.dist_eq, dist_eq_norm]
  change ‖c • (T (e.symm y) : X) - c • (T (e.symm z) : X)‖ ≤
    (1 : ℝ) * ‖(y : X) - (z : X)‖
  calc
    ‖c • (T (e.symm y) : X) - c • (T (e.symm z) : X)‖ =
        c * ‖(T (e.symm y) : X) - (T (e.symm z) : X)‖ := by
      rw [← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos hc]
    _ ≤ c * ‖(e.symm y : X) - (e.symm z : X)‖ := mul_le_mul_of_nonneg_left ht' hc.le
    _ = c * (c⁻¹ * ‖(y : X) - (z : X)‖) := by
      change c * ‖c⁻¹ • (y : X) - c⁻¹ • (z : X)‖ = _
      rw [← smul_sub, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hc)]
    _ = (1 : ℝ) * ‖(y : X) - (z : X)‖ := by rw [← mul_assoc, mul_inv_cancel₀ hc.ne']

/-- The image under a positive homothety retains minimality. -/
theorem scaledMap_minimal (K : Set X) (T : K → K)
    (hT : MinimalInvariant K T) (c : ℝ) (hc : 0 < c) :
    MinimalInvariant (c • K) (scaledMap K T c hc.ne') := by
  intro s hsK hs hclosed hconv hinv
  let A : Set X := (fun x : X => c • x) ⁻¹' s
  have hAK : A ⊆ K := by
    intro x hx
    obtain ⟨y, hy, heq⟩ := hsK hx
    have hxy : x = y := (smul_right_injective X hc.ne') heq.symm
    simpa only [hxy] using hy
  have hAne : A.Nonempty := by
    obtain ⟨y, hy⟩ := hs
    obtain ⟨x, hx, hxy⟩ := hsK hy
    exact ⟨x, by change c • x ∈ s; simpa only [hxy] using hy⟩
  have hAc : IsClosed A := hclosed.preimage (continuous_const.smul continuous_id)
  have hAv : Convex ℝ A := hconv.smul_preimage c
  have hAi : InvariantSubset K T A := by
    intro x hx
    let e := scaledSubtypeEquiv K c hc.ne'
    have hy : (e x : X) ∈ s := hx
    have h := hinv (e x) hy
    change c • (T x : X) ∈ s
    simpa only [e, scaledMap, Equiv.symm_apply_apply, scaledSubtypeEquiv_apply] using h
  have hAeq : A = K := hT A hAK hAne hAc hAv hAi
  apply Set.Subset.antisymm hsK
  rintro y ⟨x, hx, rfl⟩
  have hxA : x ∈ A := hAeq.symm ▸ hx
  exact hxA

namespace MinimalInvariantData

/-- A fixed-point-free invariant set cannot have zero diameter. -/
theorem diam_pos (D : MinimalInvariantData (X := X)) : 0 < Metric.diam D.K := by
  obtain ⟨x, hx⟩ := D.nonempty
  have hne := D.no_fixed ⟨x, hx⟩
  have hdist : 0 < dist (D.T ⟨x, hx⟩) (⟨x, hx⟩ : D.K) := dist_pos.mpr hne
  exact hdist.trans_le (Metric.dist_le_diam_of_mem D.bounded (D.T ⟨x, hx⟩).property hx)

/-- All structural properties survive the actual scalar homothety. -/
def scaled (D : MinimalInvariantData (X := X)) (hX : CanonicallyReflexive X)
    (c : ℝ) (hc : 0 < c) : MinimalInvariantData (X := X) where
  K := c • D.K
  nonempty := D.nonempty.image (fun x : X => c • x)
  closed := D.closed.smul_of_ne_zero hc.ne'
  bounded := D.bounded.smul₀ c
  convex := D.convex.smul c
  separable := D.separable.image (continuous_const.smul continuous_id)
  weak_compact := weaklyCompact_of_closed_bounded_convex hX
    (D.closed.smul_of_ne_zero hc.ne') (D.bounded.smul₀ c) (D.convex.smul c)
  T := scaledMap D.K D.T c hc.ne'
  nonexpansive := scaledMap_nonexpansive D.K D.T D.nonexpansive c hc
  no_fixed := fun y h => D.no_fixed _ ((scaledMap_fixed_iff D.K D.T c hc.ne' y).mp h)
  minimal := scaledMap_minimal D.K D.T D.minimal c hc

/-- Diameter is exactly one after inverse-diameter scaling. -/
theorem scaled_inv_diam (D : MinimalInvariantData (X := X))
    (hX : CanonicallyReflexive X) :
    Metric.diam (D.scaled hX (Metric.diam D.K)⁻¹ (inv_pos.mpr D.diam_pos)).K = 1 := by
  change Metric.diam ((Metric.diam D.K)⁻¹ • D.K) = 1
  rw [diam_smul₀, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr D.diam_pos),
    inv_mul_cancel₀ D.diam_pos.ne']

end MinimalInvariantData

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_001

-- Source: OAI.Analysis.Nonexpansive.WeakMetric
section _Consolidated_002

/-!
# Metrizability of norm-separable weakly compact sets

For a dense sequence in the norm carrier, choose a norming functional for
each pairwise difference. These countably many functionals separate the
points of the set. Their evaluations embed the compact weak carrier into
a countable product of real lines. No separability of the ambient space,
or of its entire dual, is assumed.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set TopologicalSpace NormedSpace
open scoped Pointwise

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- One actual norming functional for each difference of dense points. -/
def pairNormingFunctional {K : Set X} (z : ℕ → K) (ij : ℕ × ℕ) : StrongDual ℝ X :=
  Classical.choose (exists_dual_vector'' ℝ ((z ij.1 : X) - (z ij.2 : X)))

theorem pairNormingFunctional_norm {K : Set X} (z : ℕ → K) (ij : ℕ × ℕ) :
    ‖pairNormingFunctional z ij‖ ≤ 1 :=
  (Classical.choose_spec (exists_dual_vector'' ℝ ((z ij.1 : X) - (z ij.2 : X)))).1

theorem pairNormingFunctional_apply {K : Set X} (z : ℕ → K) (ij : ℕ × ℕ) :
    pairNormingFunctional z ij ((z ij.1 : X) - (z ij.2 : X)) =
      ‖(z ij.1 : X) - (z ij.2 : X)‖ :=
  (Classical.choose_spec (exists_dual_vector'' ℝ ((z ij.1 : X) - (z ij.2 : X)))).2

/-- The selected countable family separates the original norm carrier. -/
theorem pairNormingFunctional_separates {K : Set X} (z : ℕ → K)
    (hz : DenseRange z) :
    Function.Injective (fun a : K => fun ij => pairNormingFunctional z ij a) := by
  intro a b hab
  apply Subtype.ext
  by_contra hne
  have hd : 0 < ‖(a : X) - (b : X)‖ :=
    norm_pos_iff.mpr (sub_ne_zero.mpr hne)
  obtain ⟨i, hi⟩ := hz.exists_dist_lt a
    (show 0 < ‖(a : X) - (b : X)‖ / 8 by linarith)
  obtain ⟨j, hj⟩ := hz.exists_dist_lt b
    (show 0 < ‖(a : X) - (b : X)‖ / 8 by linarith)
  have hai : ‖(a : X) - (z i : X)‖ < ‖(a : X) - (b : X)‖ / 8 := by
    simpa only [Subtype.dist_eq, dist_eq_norm] using hi
  have hbj : ‖(b : X) - (z j : X)‖ < ‖(a : X) - (b : X)‖ / 8 := by
    simpa only [Subtype.dist_eq, dist_eq_norm] using hj
  let w : X := (a : X) - (b : X)
  let t : X := (z i : X) - (z j : X)
  let f : StrongDual ℝ X := pairNormingFunctional z (i, j)
  have hf0 : f w = 0 := by
    change f ((a : X) - (b : X)) = 0
    rw [map_sub]
    exact sub_eq_zero.mpr (congr_fun hab (i, j))
  have hft : f t = ‖t‖ := pairNormingFunctional_apply z (i, j)
  have hfn : ‖f‖ ≤ 1 := pairNormingFunctional_norm z (i, j)
  have he : ‖t - w‖ < ‖w‖ / 4 := by
    have heq : t - w = ((z i : X) - (a : X)) - ((z j : X) - (b : X)) := by
      dsimp only [t, w]
      abel
    rw [heq]
    have htri := norm_sub_le ((z i : X) - (a : X)) ((z j : X) - (b : X))
    rw [norm_sub_rev (z i : X) (a : X), norm_sub_rev (z j : X) (b : X)] at htri
    dsimp only [w]
    linarith
  have ht : ‖t‖ ≤ ‖t - w‖ := calc
    ‖t‖ = f t := hft.symm
    _ = f (t - w) := by rw [map_sub f t w, hf0, sub_zero]
    _ ≤ ‖f (t - w)‖ := le_abs_self _
    _ ≤ ‖f‖ * ‖t - w‖ := f.le_opNorm _
    _ ≤ 1 * ‖t - w‖ := mul_le_mul_of_nonneg_right hfn (norm_nonneg _)
    _ = ‖t - w‖ := one_mul _
  have hw : ‖w‖ ≤ ‖t‖ + ‖t - w‖ := calc
    ‖w‖ = ‖t - (t - w)‖ := by congr 1; abel
    _ ≤ ‖t‖ + ‖t - w‖ := norm_sub_le _ _
  change 0 < ‖w‖ at hd
  linarith

/-- The actual weak topology on a norm-separable weakly compact set is
metrizable. The empty set and zero ambient space are included. -/
theorem weakCarrier_metrizable {K : Set X} (hsep : IsSeparable K)
    (hcompact : WeaklyCompact K) : MetrizableSpace (WeakCarrier K) := by
  classical
  let : CompactSpace (WeakCarrier K) := hcompact.compactSpace
  by_cases hne : K.Nonempty
  · let : Nonempty K := hne.to_subtype
    let : SeparableSpace K := hsep.separableSpace
    obtain ⟨z, hz⟩ := exists_dense_seq K
    let e : WeakCarrier K → (ℕ × ℕ) → ℝ :=
      fun a ij => pairNormingFunctional z ij ((normToWeak K).symm a)
    have he : Continuous e := by
      apply continuous_pi
      intro ij
      exact (LinearMap.IsWeak.continuous_eval (WeakBilin.pairing (topDualPairing ℝ X).flip)
        (pairNormingFunctional z ij)).comp continuous_subtypeVal
    have hinj : Function.Injective e := by
      intro a b hab
      apply (normToWeak K).symm.injective
      exact pairNormingFunctional_separates z hz hab
    let : MetrizableSpace ((ℕ × ℕ) → ℝ) := UniformSpace.metrizableSpace
    exact (he.isClosedEmbedding hinj).isEmbedding.metrizableSpace
  · have hinj : Function.Injective (fun _ : WeakCarrier K => (0 : ℝ)) := by
      intro a b _
      exact (hne ⟨(toWeakSpace ℝ X).symm a, a.property⟩).elim
    exact ((continuous_const : Continuous (fun _ : WeakCarrier K => (0 : ℝ))).isClosedEmbedding
      hinj).isEmbedding.metrizableSpace

/-- The difference set of a separable set is separable in the original norm. -/
theorem differences_isSeparable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {K : Set X} (hsep : IsSeparable K) :
    IsSeparable (K - K) := by
  have h := (hsep.prod hsep).image
    (continuous_fst.sub continuous_snd : Continuous (fun p : X × X => p.1 - p.2))
  rw [← Set.sub_image_prod]
  exact h

/-- Closing the real linear span preserves separability. -/
theorem differenceSpan_isSeparable {K : Set X} (hsep : IsSeparable K) :
    IsSeparable (differenceSpan K : Set X) := by
  change IsSeparable (closure (Submodule.span ℝ (K - K) : Set X))
  exact (differences_isSeparable hsep).span.closure

theorem differenceSpan_separableSpace {K : Set X} (hsep : IsSeparable K) :
    SeparableSpace (differenceSpan K) :=
  (differenceSpan_isSeparable hsep).separableSpace

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_002

-- Source: OAI.Analysis.Nonexpansive.Reduction
section _Consolidated_003

/-!
# Full reduction of an original-norm counterexample

Starting from the given map, this producer constructs the separable minimal
invariant set, scales its points and conjugates its map in the same ambient
space, and proves the weak compactness and metrizability conclusions.
In particular the compact ball is the entire unit ball of the closed
linear span of the differences; compactness of the minimal set alone
would not supply that conclusion.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set TopologicalSpace

namespace ReflexiveFixedPoints

universe u
variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- A genuine original-norm fixed-point-free map produces all normalized
minimal invariant data used by the anchor and switching constructions. -/
theorem exists_normalizedMinimalData_of_counterexample
    (hX : CanonicallyReflexive X) {C : Set X}
    (hne : C.Nonempty) (hclosed : IsClosed C)
    (hbounded : Bornology.IsBounded C) (hconvex : Convex ℝ C)
    (F : C → C) (hF : LipschitzWith 1 F) (hno : ∀ x : C, F x ≠ x) :
    Nonempty (NormalizedMinimalData (X := X)) := by
  classical
  obtain ⟨D, _hDC⟩ := exists_minimalInvariantData_of_counterexample
    hX hne hclosed hbounded hconvex F hF hno
  let E := D.scaled hX (Metric.diam D.K)⁻¹ (inv_pos.mpr D.diam_pos)
  let : Nonempty E.K := E.nonempty.to_subtype
  let : SeparableSpace E.K := E.separable.separableSpace
  obtain ⟨z, hz⟩ := exists_dense_seq E.K
  exact ⟨{
    toMinimalInvariantData := E
    diam_one := D.scaled_inv_diam hX
    z := z
    dense_z := hz
    weak_metrizable := weakCarrier_metrizable E.separable E.weak_compact
    weak_ball_compact := weaklyCompact_differenceBall hX E.K
  }⟩

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_003

-- Source: OAI.Analysis.Nonexpansive.WeakNestedConvexHull
section _Consolidated_004

/-!
# Closed convex hulls of decreasing weakly compact sets

All closures of convex hulls below are taken in the original norm topology.
The compact sets themselves live in the distinct weak copy.  A continuous
linear functional attains a maximum on each compact set.  Nested compact
half-space cuts then supply a point of the intersection with at least the
value of the proposed anchor.  Hahn--Banach separation proves membership
in the norm-closed convex hull of that intersection.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set Topology

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The scalar evaluations separate points of the actual weak copy. -/
private theorem weakCopy_t2Space : T2Space (WeakSpace ℝ X) := by
  apply T2Space.of_injective_continuous
    (f := fun z : WeakSpace ℝ X =>
      fun f : X →L[ℝ] ℝ => f ((toWeakSpace ℝ X).symm z))
  · intro z w h
    apply (toWeakSpace ℝ X).symm.injective
    by_contra hne
    obtain ⟨f, hf⟩ := geometric_hahn_banach_point_point hne
    exact hf.ne (congrFun h f)
  · exact LinearMap.IsWeak.coeFn_continuous (WeakBilin.pairing (topDualPairing ℝ X).flip)

/-- A decreasing sequence of nonempty weakly compact sets has nonempty
compact intersection.  No completeness assumption on the normed space is
needed. -/
theorem weaklyCompact_iInter_nonempty_compact
    (B : ℕ → Set (WeakSpace ℝ X))
    (hBc : ∀ n, IsCompact (B n)) (hBn : ∀ n, (B n).Nonempty)
    (hBanti : Antitone B) :
    (⋂ n, B n).Nonempty ∧ IsCompact (⋂ n, B n) := by
  let : T2Space (WeakSpace ℝ X) := weakCopy_t2Space
  refine ⟨?_, ?_⟩
  · exact IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      B hBanti.directed_ge hBn hBc (fun n => (hBc n).isClosed)
  · exact (hBc 0).of_isClosed_subset
      (isClosed_iInter fun n => (hBc n).isClosed) (iInter_subset B 0)

/-- A functional's maximum over a nonempty weakly compact set bounds its
value on the norm-closed convex hull. -/
theorem exists_dual_ge_of_mem_closure_convexHull_weaklyCompact
    (B : Set (WeakSpace ℝ X)) (hBc : IsCompact B) (hBn : B.Nonempty)
    {x : X} (hx : x ∈ closure (convexHull ℝ ((toWeakSpace ℝ X) ⁻¹' B)))
    (f : X →L[ℝ] ℝ) :
    ∃ z ∈ B, f x ≤ f ((toWeakSpace ℝ X).symm z) := by
  let F : WeakSpace ℝ X → ℝ := fun z => f ((toWeakSpace ℝ X).symm z)
  have hF : Continuous F :=
    LinearMap.IsWeak.continuous_eval (WeakBilin.pairing (topDualPairing ℝ X).flip) f
  obtain ⟨z, hz, hzmax⟩ := hBc.exists_isMaxOn hBn hF.continuousOn
  refine ⟨z, hz, ?_⟩
  have hbound : closure (convexHull ℝ ((toWeakSpace ℝ X) ⁻¹' B)) ⊆
      {y : X | f y ≤ f ((toWeakSpace ℝ X).symm z)} := by
    apply closure_minimal
    · apply convexHull_min
      · intro y hy
        have h : F ((toWeakSpace ℝ X) y) ≤ F z := hzmax hy
        change f y ≤ f ((toWeakSpace ℝ X).symm z)
        simpa only [F, LinearEquiv.symm_apply_apply] using h
      · exact (convex_Iic (f ((toWeakSpace ℝ X).symm z))).linear_preimage
          f.toLinearMap
    · exact isClosed_le f.continuous continuous_const
  exact hbound hx

/-- A point in the norm-closed convex hull of every decreasing nonempty
weakly compact set belongs to the norm-closed convex hull of their
intersection.  Compactness, rather than a general interchange law for
convex hulls and intersections, supplies the crucial step. -/
theorem mem_closure_convexHull_iInter_weaklyCompact
    (B : ℕ → Set (WeakSpace ℝ X))
    (hBc : ∀ n, IsCompact (B n)) (hBn : ∀ n, (B n).Nonempty)
    (hBanti : Antitone B) {x : X}
    (hx : ∀ n, x ∈ closure (convexHull ℝ ((toWeakSpace ℝ X) ⁻¹' B n))) :
    x ∈ closure (convexHull ℝ ((toWeakSpace ℝ X) ⁻¹' (⋂ n, B n))) := by
  let : T2Space (WeakSpace ℝ X) := weakCopy_t2Space
  by_contra hxout
  obtain ⟨f, u, hfu, hux⟩ := geometric_hahn_banach_closed_point
    (convex_convexHull ℝ ((toWeakSpace ℝ X) ⁻¹' (⋂ n, B n))).closure
    isClosed_closure hxout
  let F : WeakSpace ℝ X → ℝ := fun z => f ((toWeakSpace ℝ X).symm z)
  have hF : Continuous F :=
    LinearMap.IsWeak.continuous_eval (WeakBilin.pairing (topDualPairing ℝ X).flip) f
  let C : ℕ → Set (WeakSpace ℝ X) := fun n => B n ∩ {z | f x ≤ F z}
  have hCc (n : ℕ) : IsCompact (C n) :=
    (hBc n).inter_right (isClosed_le continuous_const hF)
  have hCn (n : ℕ) : (C n).Nonempty := by
    obtain ⟨z, hz, hzx⟩ :=
      exists_dual_ge_of_mem_closure_convexHull_weaklyCompact (B n) (hBc n) (hBn n)
        (hx n) f
    exact ⟨z, hz, hzx⟩
  have hCanti : Antitone C := by
    intro m n hmn z hz
    exact ⟨hBanti hmn hz.1, hz.2⟩
  obtain ⟨⟨z, hz⟩, _⟩ := weaklyCompact_iInter_nonempty_compact C hCc hCn hCanti
  have hzB : z ∈ ⋂ n, B n := mem_iInter.mpr fun n => (mem_iInter.mp hz n).1
  have hzD : (toWeakSpace ℝ X).symm z ∈
      closure (convexHull ℝ ((toWeakSpace ℝ X) ⁻¹' (⋂ n, B n))) := by
    apply subset_closure
    apply subset_convexHull
    simpa only [mem_preimage, LinearEquiv.apply_symm_apply] using hzB
  have hzx : f x ≤ f ((toWeakSpace ℝ X).symm z) := (mem_iInter.mp hz 0).2
  exact not_le_of_gt (hux.trans_le hzx) (hfu _ hzD).le

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_004

-- Source: OAI.Analysis.Nonexpansive.WeakSelfMap
section _Consolidated_005

/-!
# Selfmaps with the topology of pointwise weak convergence

The domain remains the norm subtype.  The codomain is the separate weak
carrier, so the function space has exactly the product weak topology.
Composition converts the inner value back to a domain point algebraically.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set
open scoped Topology

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Actual selfmaps of `K`, with pointwise weak topology on their values. -/
abbrev WeakSelfMap (K : Set X) := K → WeakCarrier K

namespace WeakSelfMap

variable {K : Set X}

def ofNorm (f : K → K) : WeakSelfMap K := fun a => normToWeak K (f a)

def toNorm (f : WeakSelfMap K) : K → K := fun a => (normToWeak K).symm (f a)

@[simp] theorem toNorm_ofNorm (f : K → K) : toNorm (ofNorm f) = f := by
  funext a
  exact (normToWeak K).symm_apply_apply (f a)

@[simp] theorem ofNorm_toNorm (f : WeakSelfMap K) : ofNorm (toNorm f) = f := by
  funext a
  exact (normToWeak K).apply_symm_apply (f a)

theorem toNorm_injective : Function.Injective (toNorm (K := K)) := by
  intro f g h
  simpa only [ofNorm_toNorm] using congrArg ofNorm h

theorem ofNorm_injective : Function.Injective (ofNorm (K := K)) := by
  intro f g h
  simpa only [toNorm_ofNorm] using congrArg toNorm h

/-- Pointwise weak values in their ambient vector space. -/
def weakAmbient (f : WeakSelfMap K) : K → WeakSpace ℝ X := fun a => f a

/-- The same actual values in the original normed space. -/
def normAmbient (f : WeakSelfMap K) : K → X := fun a => (toNorm f a : X)

theorem weakAmbient_injective : Function.Injective (weakAmbient (K := K)) := by
  intro f g h
  funext a
  exact Subtype.ext (congrFun h a)

theorem continuous_weakAmbient : Continuous (weakAmbient (K := K)) :=
  continuous_pi fun a => continuous_subtypeVal.comp (continuous_apply a)

theorem continuous_normToWeak (K : Set X) : Continuous (normToWeak K) := by
  exact ((toWeakSpaceCLM ℝ X).continuous.comp continuous_subtypeVal).subtype_mk _

/-- Norm-pointwise convergence implies weak-pointwise convergence. -/
theorem continuous_ofNorm : Continuous (ofNorm (K := K)) :=
  continuous_pi fun a => (continuous_normToWeak K).comp (continuous_apply a)

/-- Composition is actual composition of the underlying norm selfmaps. -/
def comp (f g : WeakSelfMap K) : WeakSelfMap K := fun a => f (toNorm g a)

@[simp] theorem toNorm_comp (f g : WeakSelfMap K) :
    toNorm (comp f g) = toNorm f ∘ toNorm g := rfl

@[simp] theorem ofNorm_comp (f g : K → K) :
    ofNorm (f ∘ g) = comp (ofNorm f) (ofNorm g) := by
  funext a
  simp only [ofNorm, Function.comp_apply, comp, toNorm, Equiv.symm_apply_apply]

theorem comp_assoc (f g h : WeakSelfMap K) :
    comp (comp f g) h = comp f (comp g h) := rfl

/-- Only the right argument is fixed.  The inner map need not be weakly continuous. -/
theorem continuous_comp_right (g : WeakSelfMap K) :
    Continuous (fun f : WeakSelfMap K => comp f g) :=
  Pi.continuous_precomp (toNorm g)

/-- Coordinatewise algebraic change from norm values to weak values. -/
def weakify : (K → X) ≃ₗ[ℝ] (K → WeakSpace ℝ X) :=
  LinearEquiv.piCongrRight fun _ => toWeakSpace ℝ X

@[simp] theorem weakify_apply (f : K → X) (a : K) :
    weakify f a = toWeakSpace ℝ X (f a) := rfl

@[simp] theorem weakAmbient_ofNorm (f : K → K) :
    weakAmbient (ofNorm f) = weakify (fun a => (f a : X)) := rfl

theorem convex_weakAmbient_image_ofNorm {B : Set (K → K)}
    (hB : Convex ℝ ((fun f : K → K => fun a => (f a : X)) '' B)) :
    Convex ℝ (weakAmbient '' (ofNorm '' B)) := by
  have heq : weakAmbient '' (ofNorm '' B) =
      weakify '' ((fun f : K → K => fun a => (f a : X)) '' B) := by
    rw [Set.image_image, Set.image_image]
    rfl
  rw [heq]
  exact hB.linear_image weakify.toLinearMap

end WeakSelfMap

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_005

-- Source: OAI.Analysis.Nonexpansive.CompactMapSemigroup
section _Consolidated_006

/-!
# Compact semigroups of nonexpansive selfmaps

Convexity converts pointwise weak closure into finite simultaneous norm
approximation.  This justifies composition of limits without asserting weak
continuity of an arbitrary nonlinear map.  Fixed right translations are
continuous and the compact semigroup theorem then gives an idempotent.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set
open scoped Topology

namespace ReflexiveFixedPoints

universe u v

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {K : Set X}

namespace WeakSelfMap

/-- Convexity of an actual map family is measured in its ambient function
vector space.  The subtype of points of `K` need not be a vector space. -/
def ConvexFamily (B : Set (WeakSelfMap K)) : Prop :=
  Convex ℝ (weakAmbient '' B)

/-- One actual member approximates at all the chosen arguments. -/
theorem exists_finite_norm_approx {B : Set (WeakSelfMap K)}
    (hB : ConvexFamily B) {h : WeakSelfMap K} (hh : h ∈ closure B)
    {ι : Type v} [Finite ι] (a : ι → K) {ε : ℝ} (hε : 0 < ε) :
    ∃ g ∈ B, ∀ i, dist (toNorm g (a i)) (toNorm h (a i)) < ε := by
  let := Fintype.ofFinite ι
  have hw : weakAmbient h ∈ closure (weakAmbient '' B) :=
    mem_closure_image continuous_weakAmbient.continuousAt hh
  obtain ⟨_, ⟨g, hg, rfl⟩, hnear⟩ :=
    exists_mem_norm_approx_of_mem_pointwiseWeak_closure hB hw a hε
  refine ⟨g, hg, fun i => ?_⟩
  change dist ((toNorm g (a i) : K) : X) ((toNorm h (a i) : K) : X) < ε
  rw [dist_eq_norm]
  exact hnear i

theorem exists_finset_norm_approx {B : Set (WeakSelfMap K)}
    (hB : ConvexFamily B) {h : WeakSelfMap K} (hh : h ∈ closure B)
    (s : Finset K) {ε : ℝ} (hε : 0 < ε) :
    ∃ g ∈ B, ∀ a ∈ s, dist (toNorm g a) (toNorm h a) < ε := by
  classical
  obtain ⟨g, hg, hnear⟩ := exists_finite_norm_approx hB hh
    (fun a : s => (a : K)) hε
  exact ⟨g, hg, fun a ha => hnear ⟨a, ha⟩⟩

/-- Nonexpansiveness passes to pointwise weak closure of a convex family. -/
theorem nonexpansive_of_mem_closure {B : Set (WeakSelfMap K)}
    (hB : ConvexFamily B)
    (hLip : ∀ g ∈ B, LipschitzWith 1 (toNorm g))
    {h : WeakSelfMap K} (hh : h ∈ closure B) :
    LipschitzWith 1 (toNorm h) := by
  classical
  apply LipschitzWith.of_dist_le_mul
  intro a b
  simp only [NNReal.coe_one, one_mul]
  by_contra hab
  have hgap : 0 < dist (toNorm h a) (toNorm h b) - dist a b :=
    sub_pos.mpr (lt_of_not_ge hab)
  let ε := (dist (toNorm h a) (toNorm h b) - dist a b) / 4
  have hε : 0 < ε := by dsimp only [ε]; linarith
  obtain ⟨g, hg, hnear⟩ := exists_finset_norm_approx hB hh {a, b} hε
  have ha := hnear a (by simp only [Finset.mem_insert, Finset.mem_singleton, true_or])
  have hb := hnear b (by simp only [Finset.mem_insert, Finset.mem_singleton, or_true])
  have hgl : dist (toNorm g a) (toNorm g b) ≤ dist a b := by
    simpa only [NNReal.coe_one, one_mul] using (hLip g hg).dist_le_mul a b
  have htri := dist_triangle4 (toNorm h a) (toNorm g a)
    (toNorm g b) (toNorm h b)
  rw [dist_comm (toNorm h a) (toNorm g a)] at htri
  dsimp only [ε] at ha hb
  linarith

/-- Finite norm approximations suffice for membership in weak closure. -/
theorem mem_closure_of_finite_norm_approx {B : Set (WeakSelfMap K)}
    {h : WeakSelfMap K}
    (happrox : ∀ (s : Finset K) (ε : ℝ), 0 < ε →
      ∃ g ∈ B, ∀ a ∈ s, dist (toNorm g a) (toNorm h a) < ε) :
    h ∈ closure B := by
  have hn : toNorm h ∈ closure (toNorm '' B) := by
    apply mem_closure_of_finite_dist_approx
    intro s ε hε
    obtain ⟨g, hg, hnear⟩ := happrox s ε hε
    exact ⟨toNorm g, ⟨g, hg, rfl⟩, hnear⟩
  have hw := mem_closure_image continuous_ofNorm.continuousAt hn
  have hs : ofNorm '' (toNorm '' B) ⊆ B := by
    rintro _ ⟨_, ⟨g, hg, rfl⟩, rfl⟩
    simpa only [ofNorm_toNorm] using hg
  exact closure_mono hs (by simpa only [ofNorm_toNorm] using hw)

/-- The closure is composition-closed using two finite simultaneous
approximations, both evaluated at arguments fixed before approximation. -/
theorem comp_mem_closure {B : Set (WeakSelfMap K)}
    (hB : ConvexFamily B)
    (hLip : ∀ g ∈ B, LipschitzWith 1 (toNorm g))
    (hcomp : ∀ f ∈ B, ∀ g ∈ B, comp f g ∈ B)
    {h k : WeakSelfMap K} (hh : h ∈ closure B) (hk : k ∈ closure B) :
    comp h k ∈ closure B := by
  classical
  apply mem_closure_of_finite_norm_approx
  intro s ε hε
  obtain ⟨kg, hkg, hknear⟩ := exists_finset_norm_approx hB hk s
    (show 0 < ε / 3 by linarith)
  obtain ⟨hg, hhg, hhnear⟩ := exists_finite_norm_approx hB hh
    (fun a : s => toNorm k a) (show 0 < ε / 3 by linarith)
  refine ⟨comp hg kg, hcomp hg hhg kg hkg, ?_⟩
  intro a ha
  have hfirst : dist (toNorm hg (toNorm kg a)) (toNorm hg (toNorm k a)) ≤
      dist (toNorm kg a) (toNorm k a) := by
    simpa only [NNReal.coe_one, one_mul] using (hLip hg hhg).dist_le_mul (toNorm kg a) (toNorm k a)
  have hsecond := hhnear ⟨a, ha⟩
  have hkfirst := hknear a ha
  change dist (toNorm hg (toNorm kg a)) (toNorm h (toNorm k a)) < ε
  have htri := dist_triangle (toNorm hg (toNorm kg a))
    (toNorm hg (toNorm k a)) (toNorm h (toNorm k a))
  linarith

/-- A decreasing family of nonempty convex composition-closed families
of nonexpansive maps has an idempotent in the intersection of its
pointwise weak closures. -/
theorem exists_idempotent_in_iInter_closure
    [CompactSpace (WeakCarrier K)] [T2Space (WeakCarrier K)]
    (B : ℕ → Set (WeakSelfMap K))
    (hBn : ∀ n, (B n).Nonempty) (hBanti : Antitone B)
    (hBconv : ∀ n, ConvexFamily (B n))
    (hBLip : ∀ n g, g ∈ B n → LipschitzWith 1 (toNorm g))
    (hBcomp : ∀ n f, f ∈ B n → ∀ g, g ∈ B n → comp f g ∈ B n) :
    ∃ P ∈ ⋂ n, closure (B n), comp P P = P ∧ LipschitzWith 1 (toNorm P) := by
  let A : Set (WeakSelfMap K) := ⋂ n, closure (B n)
  have hClosureAnti : Antitone (fun n => closure (B n)) := by
    intro i j hij
    exact closure_mono (hBanti hij)
  have hAn : A.Nonempty :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      (fun n => closure (B n))
      hClosureAnti.directed_ge
      (fun n => (hBn n).mono subset_closure)
      (fun _ => isClosed_closure.isCompact) (fun _ => isClosed_closure)
  have hAc : IsCompact A := (isClosed_iInter fun _ => isClosed_closure).isCompact
  have hAcomp : ∀ f ∈ A, ∀ g ∈ A, comp f g ∈ A := by
    intro f hf g hg
    apply mem_iInter.mpr
    intro n
    exact comp_mem_closure (hBconv n) (hBLip n) (hBcomp n)
      (mem_iInter.mp hf n) (mem_iInter.mp hg n)
  let : Semigroup (WeakSelfMap K) :=
    { mul := comp
      mul_assoc := comp_assoc }
  obtain ⟨P, hP, hPP⟩ := exists_idempotent_in_compact_subsemigroup
    (fun g : WeakSelfMap K => continuous_comp_right g) A hAn hAc hAcomp
  refine ⟨P, hP, hPP, ?_⟩
  exact nonexpansive_of_mem_closure (hBconv 0) (hBLip 0) (mem_iInter.mp hP 0)

end WeakSelfMap

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_006

-- Source: OAI.Analysis.Nonexpansive.TailMapSemigroup
section _Consolidated_007

/-!
# The compact semigroup supplied by the actual resolvent tails

The ambient convex hull of each resolvent tail consists of genuine generated
selfmaps.  Changing their values to the weak carrier therefore gives a convex,
composition-closed family of nonexpansive selfmaps.  The decreasing sequence
of their pointwise weak closures has an actual idempotent.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set
open scoped Topology

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable [CompleteSpace X] {K : Set X}
variable (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
variable (T : K → K) (hT : LipschitzWith 1 T)

/-- Actual selfmaps whose ambient representatives belong to the algebraic
convex hull of the resolvent tail.  The ambient function space is used for
convexity, and the weak selfmap space is used for topology. -/
def weakTailConvexFamily (m : ℕ) : Set (WeakSelfMap K) :=
  {f | ambientMap (WeakSelfMap.toNorm f) ∈
    ambientTailConvexHull hKclosed hKconvex T hT m}

/-- Every point of the ambient convex hull has an actual selfmap
representative, so passing to weak values loses no elements. -/
theorem weakAmbient_image_weakTailConvexFamily (m : ℕ) :
    WeakSelfMap.weakAmbient '' weakTailConvexFamily hKclosed hKconvex T hT m =
      WeakSelfMap.weakify '' ambientTailConvexHull hKclosed hKconvex T hT m := by
  ext y
  constructor
  · rintro ⟨f, hf, rfl⟩
    refine ⟨ambientMap (WeakSelfMap.toNorm f), hf, ?_⟩
    exact (congrArg WeakSelfMap.weakify
      (funext (ambientMap_apply (WeakSelfMap.toNorm f)))).trans
      ((WeakSelfMap.weakAmbient_ofNorm (WeakSelfMap.toNorm f)).symm.trans
        (congrArg WeakSelfMap.weakAmbient (WeakSelfMap.ofNorm_toNorm f)))
  · rintro ⟨f, hf, rfl⟩
    obtain ⟨g, _, hgf⟩ :=
      ambientTailConvexHull_representative hKclosed hKconvex T hT hf
    refine ⟨WeakSelfMap.ofNorm g, ?_, ?_⟩
    · change ambientMap (WeakSelfMap.toNorm (WeakSelfMap.ofNorm g)) ∈
        ambientTailConvexHull hKclosed hKconvex T hT m
      rw [WeakSelfMap.toNorm_ofNorm, hgf]
      exact hf
    · rw [WeakSelfMap.weakAmbient_ofNorm]
      exact congrArg WeakSelfMap.weakify hgf

theorem weakTailConvexFamily_nonempty (m : ℕ) (hm : 1 ≤ m) :
    (weakTailConvexFamily hKclosed hKconvex T hT m).Nonempty := by
  obtain ⟨f, hf⟩ := ambientTailConvexHull_nonempty hKclosed hKconvex T hT m hm
  obtain ⟨g, _, hgf⟩ :=
    ambientTailConvexHull_representative hKclosed hKconvex T hT hf
  refine ⟨WeakSelfMap.ofNorm g, ?_⟩
  change ambientMap (WeakSelfMap.toNorm (WeakSelfMap.ofNorm g)) ∈
    ambientTailConvexHull hKclosed hKconvex T hT m
  rw [WeakSelfMap.toNorm_ofNorm, hgf]
  exact hf

theorem weakTailConvexFamily_antitone :
    Antitone (weakTailConvexFamily hKclosed hKconvex T hT) := by
  intro m n hmn f hf
  exact ambientTailConvexHull_antitone hKclosed hKconvex T hT hmn hf

theorem convex_weakTailConvexFamily (m : ℕ) :
    WeakSelfMap.ConvexFamily (weakTailConvexFamily hKclosed hKconvex T hT m) := by
  change Convex ℝ
    (WeakSelfMap.weakAmbient '' weakTailConvexFamily hKclosed hKconvex T hT m)
  rw [weakAmbient_image_weakTailConvexFamily]
  exact (convex_ambientTailConvexHull hKclosed hKconvex T hT m).linear_image
    WeakSelfMap.weakify.toLinearMap

/-- A member is generated by the actual identity, resolvents, composition,
and finite convex operations. -/
theorem weakTailConvexFamily_generated {m : ℕ} {f : WeakSelfMap K}
    (hf : f ∈ weakTailConvexFamily hKclosed hKconvex T hT m) :
    Generated hKclosed hKconvex T hT (WeakSelfMap.toNorm f) :=
  generated_of_ambient_mem
    (ambientTailConvexHull_subset_generated hKclosed hKconvex T hT m hf)

theorem weakTailConvexFamily_nonexpansive {m : ℕ} {f : WeakSelfMap K}
    (hf : f ∈ weakTailConvexFamily hKclosed hKconvex T hT m) :
    LipschitzWith 1 (WeakSelfMap.toNorm f) :=
  generated_nonexpansive (weakTailConvexFamily_generated hKclosed hKconvex T hT hf)

/-- Composition closure is inherited from actual tail maps.  No nonlinear
map is distributed over a convex combination in its input. -/
theorem weakTailConvexFamily_comp {m : ℕ} {f g : WeakSelfMap K}
    (hf : f ∈ weakTailConvexFamily hKclosed hKconvex T hT m)
    (hg : g ∈ weakTailConvexFamily hKclosed hKconvex T hT m) :
    WeakSelfMap.comp f g ∈ weakTailConvexFamily hKclosed hKconvex T hT m := by
  change ambientMap (WeakSelfMap.toNorm (WeakSelfMap.comp f g)) ∈
    ambientTailConvexHull hKclosed hKconvex T hT m
  rw [WeakSelfMap.toNorm_comp]
  exact ambientTailConvexHull_comp hKclosed hKconvex T hT hf hg

/-- An idempotent in every positive tail closure.  Compactness and
Hausdorffness are properties of the actual weak carrier supplied by the
weak-compactness foundations. -/
theorem exists_idempotent_in_tail_closures
    [CompactSpace (WeakCarrier K)] [T2Space (WeakCarrier K)] :
    ∃ P ∈ ⋂ n, closure (weakTailConvexFamily hKclosed hKconvex T hT (n + 1)),
      WeakSelfMap.comp P P = P ∧ LipschitzWith 1 (WeakSelfMap.toNorm P) := by
  refine WeakSelfMap.exists_idempotent_in_iInter_closure
    (fun n => weakTailConvexFamily hKclosed hKconvex T hT (n + 1)) ?_ ?_ ?_ ?_ ?_
  · intro n
    exact weakTailConvexFamily_nonempty hKclosed hKconvex T hT (n + 1)
      (Nat.succ_le_succ (Nat.zero_le n))
  · intro m n hmn
    exact weakTailConvexFamily_antitone hKclosed hKconvex T hT
      (Nat.add_le_add_right hmn 1)
  · intro n
    exact convex_weakTailConvexFamily hKclosed hKconvex T hT (n + 1)
  · intro n f hf
    exact weakTailConvexFamily_nonexpansive hKclosed hKconvex T hT hf
  · intro n f hf g hg
    exact weakTailConvexFamily_comp hKclosed hKconvex T hT hf hg

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_007

-- Source: OAI.Analysis.Nonexpansive.Anchor
section _Consolidated_008

/-!
# The actual anchor of the resolvent tail families

The tail-limit set is an intersection of closures in the weak carrier.
Its points are then viewed in the original normed space.  The idempotent
constructed from the actual resolvents fixes the selected anchor, and
compactness plus separation gives the required norm-convex-hull property.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set
open scoped Topology

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {K : Set X}

/-- Underlying original-norm point of a weak carrier element.
No weak-to-norm continuity assertion is made. -/
def weakCarrierPoint (w : WeakCarrier K) : X := (toWeakSpace ℝ X).symm w

/-- The closure of the `(n+1)`st tail image, in the weak subtype topology. -/
def anchorTailClosure (H : ℕ → Set (K → K)) (x : K) (n : ℕ) :
    Set (WeakCarrier K) :=
  closure ((fun h : K → K => normToWeak K (h x)) '' H (n + 1))

/-- The literal tail-limit set, viewed in the original ambient space. -/
def anchorTailSet (H : ℕ → Set (K → K)) (x : K) : Set X :=
  weakCarrierPoint '' (⋂ n, anchorTailClosure H x n)

theorem anchorTailSet_subset (H : ℕ → Set (K → K)) (x : K) :
    anchorTailSet H x ⊆ K := by
  rintro _ ⟨w, _, rfl⟩
  exact w.property

theorem anchorTailSet_mem_tailClosure (H : ℕ → Set (K → K)) (x : K)
    {m : ℕ} (hm : 1 ≤ m) (d : anchorTailSet H x) :
    normToWeak K ⟨d, anchorTailSet_subset H x d.property⟩ ∈
      closure ((fun h : K → K => normToWeak K (h x)) '' H m) := by
  rcases d.property with ⟨w, hw, hwd⟩
  have hpoint : normToWeak K ⟨d, anchorTailSet_subset H x d.property⟩ = w := by
    apply Subtype.ext
    change toWeakSpace ℝ X (d : X) = (w : WeakSpace ℝ X)
    rw [← hwd]
    exact (toWeakSpace ℝ X).apply_symm_apply w
  rw [hpoint]
  have hm' : m - 1 + 1 = m := Nat.sub_add_cancel hm
  simpa only [anchorTailClosure, hm'] using mem_iInter.mp hw (m - 1)

/-- This record states actual output properties.  Its tail-set equality
retains the concrete intersection definition used to construct it. -/
structure AnchorPoint (H : ℕ → Set (K → K)) where
  x : K
  D : Set X
  D_eq_tailSet : D = anchorTailSet H x
  D_subset : D ⊆ K
  D_nonempty : D.Nonempty
  D_weaklyCompact : WeaklyCompact D
  mem_closedConvexHull : (x : X) ∈ closure (convexHull ℝ D)
  tail_closure : ∀ m : ℕ, 1 ≤ m → ∀ d : D,
    normToWeak K ⟨d, D_subset d.property⟩ ∈
      closure ((fun h : K → K => normToWeak K (h x)) '' H m)

private theorem subtype_val_image_iInter (B : ℕ → Set (WeakCarrier K)) :
    (Subtype.val : WeakCarrier K → WeakSpace ℝ X) '' (⋂ n, B n) =
      ⋂ n, (Subtype.val : WeakCarrier K → WeakSpace ℝ X) '' B n := by
  ext z
  constructor
  · rintro ⟨w, hw, rfl⟩
    exact mem_iInter.mpr fun n => ⟨w, mem_iInter.mp hw n, rfl⟩
  · intro hz
    obtain ⟨w, hw, hwz⟩ := mem_iInter.mp hz 0
    refine ⟨w, mem_iInter.mpr fun n => ?_, hwz⟩
    obtain ⟨v, hv, hvz⟩ := mem_iInter.mp hz n
    have hvw : v = w := Subtype.ext (hvz.trans hwz.symm)
    simpa only [hvw] using hv

private theorem norm_preimage_subtype_image (B : Set (WeakCarrier K)) :
    (toWeakSpace ℝ X) ⁻¹' ((Subtype.val : WeakCarrier K → WeakSpace ℝ X) '' B) =
      weakCarrierPoint '' B := by
  ext z
  constructor
  · rintro ⟨w, hw, hwz⟩
    refine ⟨w, hw, ?_⟩
    simpa only [weakCarrierPoint, LinearEquiv.symm_apply_apply] using
      congrArg (toWeakSpace ℝ X).symm hwz
  · rintro ⟨w, hw, rfl⟩
    exact ⟨w, hw, ((toWeakSpace ℝ X).apply_symm_apply w).symm⟩

section ActualTails

variable [CompleteSpace X]
variable (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
variable (T : K → K) (hT : LipschitzWith 1 T)

private theorem evaluated_tail_hull_mem {m : ℕ} {f : K → K}
    (hf : ambientMap f ∈ ambientTailConvexHull hKclosed hKconvex T hT m)
    (x : K) :
    (f x : X) ∈ convexHull ℝ
      ((fun h : K → K => (h x : X)) '' tailFamily hKclosed hKconvex T hT m) := by
  let ev : (K → X) →ₗ[ℝ] X := LinearMap.proj x
  have he : (f x : X) ∈ ev ''
      convexHull ℝ (ambientTailFamily hKclosed hKconvex T hT m) :=
    ⟨ambientMap f, hf, rfl⟩
  rw [ev.image_convexHull] at he
  have hset : ev '' ambientTailFamily hKclosed hKconvex T hT m =
      (fun h : K → K => (h x : X)) '' tailFamily hKclosed hKconvex T hT m := by
    rw [ambientTailFamily, Set.image_image]
    rfl
  rwa [hset] at he

private theorem anchor_mem_closedConvexHull_each
    {P : WeakSelfMap K} {x : K} (hPx : WeakSelfMap.toNorm P x = x)
    (hP : ∀ n, P ∈ closure (weakTailConvexFamily hKclosed hKconvex T hT (n + 1)))
    (n : ℕ) :
    (x : X) ∈ closure (convexHull ℝ ((toWeakSpace ℝ X) ⁻¹'
      ((Subtype.val : WeakCarrier K → WeakSpace ℝ X) ''
        anchorTailClosure (tailFamily hKclosed hKconvex T hT) x n))) := by
  classical
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  obtain ⟨g, hg, hnear⟩ := WeakSelfMap.exists_finset_norm_approx
    (convex_weakTailConvexFamily hKclosed hKconvex T hT (n + 1)) (hP n) {x} hε
  have hxnear : dist (WeakSelfMap.toNorm g x) x < ε := by
    simpa only [hPx] using hnear x (by simp only [Finset.mem_singleton])
  refine ⟨(WeakSelfMap.toNorm g x : X), ?_, ?_⟩
  · apply convexHull_mono (s := (fun h : K → K => (h x : X)) ''
        tailFamily hKclosed hKconvex T hT (n + 1)) ?_
      (evaluated_tail_hull_mem hKclosed hKconvex T hT hg x)
    rintro _ ⟨h, hh, rfl⟩
    exact ⟨normToWeak K (h x), subset_closure ⟨h, hh, rfl⟩, rfl⟩
  · simpa only [Subtype.dist_eq, dist_comm] using hxnear

/-- Construct the actual anchor and its literal tail-limit set from the
resolvents.  No approximation, semigroup, or convex-hull law is assumed. -/
theorem exists_anchorPoint (hKnonempty : K.Nonempty)
    (hKweak : WeaklyCompact K) :
    Nonempty (AnchorPoint (tailFamily hKclosed hKconvex T hT)) := by
  let : CompactSpace (WeakCarrier K) := hKweak.compactSpace
  let : T2Space (WeakSpace ℝ X) := weakSpaceT2Space (X := X)
  let : T2Space (WeakCarrier K) := inferInstance
  obtain ⟨P, hP, hPP, hPLip⟩ :=
    exists_idempotent_in_tail_closures hKclosed hKconvex T hT
  let a : K := ⟨hKnonempty.choose, hKnonempty.choose_spec⟩
  let x : K := WeakSelfMap.toNorm P a
  have hPx : WeakSelfMap.toNorm P x = x := by
    have he := congrArg (fun f : WeakSelfMap K => WeakSelfMap.toNorm f a) hPP
    exact he
  let H := tailFamily hKclosed hKconvex T hT
  let B : ℕ → Set (WeakCarrier K) := anchorTailClosure H x
  have hBanti : Antitone B := by
    intro m n hmn
    exact closure_mono (image_mono
      (tailFamily_antitone hKclosed hKconvex T hT (Nat.add_le_add_right hmn 1)))
  have hBn (n : ℕ) : (B n).Nonempty :=
    ((tailFamily_nonempty hKclosed hKconvex T hT (n + 1) (Nat.succ_le_succ (Nat.zero_le n))).image
      (fun h : K → K => normToWeak K (h x))).mono subset_closure
  have hBc (n : ℕ) : IsCompact (B n) := isClosed_closure.isCompact
  have hBclosed (n : ℕ) : IsClosed (B n) := isClosed_closure
  have hIn : (⋂ n, B n).Nonempty :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      B hBanti.directed_ge hBn hBc hBclosed
  have hIc : IsCompact (⋂ n, B n) := (isClosed_iInter hBclosed).isCompact
  let D : Set X := anchorTailSet H x
  have hDn : D.Nonempty := hIn.image weakCarrierPoint
  have hDweak : WeaklyCompact D := by
    have hc := hIc.image (continuous_subtypeVal :
      Continuous (Subtype.val : WeakCarrier K → WeakSpace ℝ X))
    change IsCompact ((toWeakSpace ℝ X) '' (weakCarrierPoint '' (⋂ n, B n)))
    rw [Set.image_image]
    have heq : (fun w : WeakCarrier K => toWeakSpace ℝ X (weakCarrierPoint w)) =
        (Subtype.val : WeakCarrier K → WeakSpace ℝ X) := by
      funext w
      exact (toWeakSpace ℝ X).apply_symm_apply w
    rw [heq]
    exact hc
  have hxD : (x : X) ∈ closure (convexHull ℝ D) := by
    let C : ℕ → Set (WeakSpace ℝ X) := fun n =>
      (Subtype.val : WeakCarrier K → WeakSpace ℝ X) '' B n
    have hCc (n : ℕ) : IsCompact (C n) := (hBc n).image continuous_subtypeVal
    have hCn (n : ℕ) : (C n).Nonempty := (hBn n).image Subtype.val
    have hCanti : Antitone C := fun m n hmn => image_mono (hBanti hmn)
    have hxC : ∀ n, (x : X) ∈ closure (convexHull ℝ ((toWeakSpace ℝ X) ⁻¹' C n)) :=
      anchor_mem_closedConvexHull_each hKclosed hKconvex T hT hPx
        (fun n => mem_iInter.mp hP n)
    have hm := mem_closure_convexHull_iInter_weaklyCompact C hCc hCn hCanti hxC
    have hset : (toWeakSpace ℝ X) ⁻¹' (⋂ n, C n) = D := by
      change (toWeakSpace ℝ X) ⁻¹'
        (⋂ n, (Subtype.val : WeakCarrier K → WeakSpace ℝ X) '' B n) =
          weakCarrierPoint '' (⋂ n, B n)
      rw [← subtype_val_image_iInter, norm_preimage_subtype_image]
    rwa [hset] at hm
  refine ⟨{
    x := x
    D := D
    D_eq_tailSet := rfl
    D_subset := anchorTailSet_subset H x
    D_nonempty := hDn
    D_weaklyCompact := hDweak
    mem_closedConvexHull := hxD
    tail_closure := ?_
  }⟩
  intro m hm d
  exact anchorTailSet_mem_tailClosure H x hm d

end ActualTails

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_008

-- Source: OAI.Analysis.Nonexpansive.AnchorAdaptiveSelection
section _Consolidated_009

/-!
# Adaptive selection for the constructed anchor

The analytic hypotheses of the generic finite-selection theorem are
discharged by the actual tail-limit set and closed-convex-hull conclusions
of `AnchorPoint`.  `resolventAnchorPoint` chooses that record from the
proved compact-semigroup construction for the actual resolvent tails.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set
open scoped BigOperators

namespace ReflexiveFixedPoints

universe u v

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {K : Set X}

/-- An anchor supports finite successive selections with arbitrary
state-dependent thresholds and post-map auxiliary choices. -/
theorem AnchorPoint.adaptive_selection
    [TopologicalSpace.MetrizableSpace (WeakCarrier K)]
    {H : ℕ → Set (K → K)} (A : AnchorPoint H)
    {S : Type v} (threshold : ℕ → S → ℕ)
    (hthreshold : ∀ i s, 1 ≤ threshold i s)
    (transition : ℕ → S → (K → K) → S → Prop) (initial : S)
    (htransition : ∀ i s G,
      G ∈ H (threshold i s) → ∃ s', transition i s G s')
    {τ : ℝ} (hτ : 0 < τ) :
    ∃ (N : ℕ), 0 < N ∧
      ∃ (state : Fin (N + 1) → S) (selected : Fin N → K → K)
        (β : Fin N → ℝ),
        state ⟨0, Nat.succ_pos N⟩ = initial ∧
        (∀ i : Fin N,
          selected i ∈ H (threshold i (state i.castSucc)) ∧
          transition i (state i.castSucc) (selected i) (state i.succ)) ∧
        (∀ i, 0 ≤ β i) ∧ (∑ i, β i = 1) ∧
        ‖(∑ i, β i • (selected i A.x : X)) - (A.x : X)‖ < τ := by
  exact adaptive_finite_selection (fun G => G A.x) H A.x A.D
    A.D_subset A.mem_closedConvexHull A.tail_closure threshold hthreshold
    transition initial htransition hτ

/-- The anchor is constructed from actual resolvent tails.  No idempotent,
return law, or tail-limit convex-hull statement is an extra premise. -/
def resolventAnchorPoint [CompleteSpace X]
    (hKnonempty : K.Nonempty) (hKclosed : IsClosed K) (hKconvex : Convex ℝ K)
    (T : K → K) (hT : LipschitzWith 1 T) (hKweak : WeaklyCompact K) :
    AnchorPoint (tailFamily hKclosed hKconvex T hT) :=
  Classical.choice (exists_anchorPoint hKclosed hKconvex T hT hKnonempty hKweak)

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_009

-- Source: OAI.Analysis.Nonexpansive.WeightedDeficit
section _Consolidated_010

/-!
Finite weighted deficits used after the actual leaf-switching estimates.

The scalar argument allows zero leaf weights and returns a positive-weight leaf.
The application constructs its vectors using the strictly positive path weights,
then supplies the row estimates through `block_deficit_of_detection`.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

/-- Sum of the nonnegative deficits on the path incident to a leaf. -/
def pathDeficit {V S : Type*} [Fintype V]
    (R : V → S → Prop) [DecidableRel R]
    (a : V → S → ℝ) (s : S) : ℝ :=
  ∑ v, if R v s then 1 - a v s else 0

/-- Equality at the threshold is bad, so a good leaf has a strict inequality. -/
def IsBadLeaf {V S : Type*}
    (R : V → S → Prop) (a : V → S → ℝ) (s : S) : Prop :=
  ∃ v, R v s ∧ a v s ≤ (1 : ℝ) / 2

/-- The total weight of leaves with at least one failing incident detector. -/
def badLeafMass {V S : Type*} [Fintype S]
    (R : V → S → Prop) (w : S → ℝ) (a : V → S → ℝ) : ℝ := by
  classical
  exact ∑ s, if IsBadLeaf R a s then w s else 0

/-- Finite double counting gives a common leaf without a lower bound on weights.

The first two conclusions retain the quantitative estimates. The
selected leaf has positive weight and satisfies every incident detector strictly.
-/
theorem finite_weighted_deficit
    {V S : Type*} [Fintype V] [Fintype S]
    (R : V → S → Prop) [DecidableRel R]
    (w : S → ℝ) (e : V → ℝ) (a : V → S → ℝ)
    (hw : ∀ s, 0 ≤ w s)
    (hw_sum : (∑ s, w s) = 1)
    (ha : ∀ v s, R v s → a v s ≤ 1)
    (hrow : ∀ v,
      (∑ s, if R v s then w s * (1 - a v s) else 0) ≤ 5 * e v)
    (he_sum : (∑ v, e v) ≤ (1 : ℝ) / 128) :
    (∑ s, w s * pathDeficit R a s) ≤ (5 : ℝ) / 128 ∧
      badLeafMass R w a ≤ (5 : ℝ) / 64 ∧
      ∃ s, 0 < w s ∧ ∀ v, R v s → (1 : ℝ) / 2 < a v s := by
  classical
  have hterm (v : V) (s : S) :
      0 ≤ (if R v s then 1 - a v s else 0) := by
    by_cases h : R v s
    · simpa only [ite_eq_left h] using sub_nonneg.mpr (ha v s h)
    · simp only [ite_eq_right h, le_refl]
  have hpath (s : S) : 0 ≤ pathDeficit R a s := by
    exact Finset.sum_nonneg fun v _ => hterm v s
  have hexchange :
      (∑ s, w s * pathDeficit R a s) =
        ∑ v, ∑ s, if R v s then w s * (1 - a v s) else 0 := by
    simp only [pathDeficit, Finset.mul_sum]
    rw [Finset.sum_comm]
    apply Finset.sum_congr rfl
    intro v _
    apply Finset.sum_congr rfl
    intro s _
    by_cases h : R v s <;> simp only [h, ite_true, ite_false, mul_zero]
  have htotal :
      (∑ s, w s * pathDeficit R a s) ≤ (5 : ℝ) / 128 := by
    calc
      (∑ s, w s * pathDeficit R a s) =
          ∑ v, ∑ s, if R v s then w s * (1 - a v s) else 0 := hexchange
      _ ≤ ∑ v, 5 * e v := Finset.sum_le_sum fun v _ => hrow v
      _ = 5 * ∑ v, e v := (Finset.mul_sum _ _ _).symm
      _ ≤ (5 : ℝ) / 128 := by linarith
  have hbad_path (s : S) (hs : IsBadLeaf R a s) :
      (1 : ℝ) / 2 ≤ pathDeficit R a s := by
    obtain ⟨v, hv, hva⟩ := hs
    have hsingle := Finset.single_le_sum
      (fun u (_ : u ∈ (Finset.univ : Finset V)) => hterm u s)
      (Finset.mem_univ v)
    change (if R v s then 1 - a v s else 0) ≤ pathDeficit R a s at hsingle
    rw [ite_eq_left hv] at hsingle
    linarith
  have hbad_half :
      badLeafMass R w a / 2 ≤ ∑ s, w s * pathDeficit R a s := by
    unfold badLeafMass
    rw [Finset.sum_div]
    apply Finset.sum_le_sum
    intro s _
    by_cases hs : IsBadLeaf R a s
    · rw [ite_eq_left hs]
      have hmul := mul_le_mul_of_nonneg_left (hbad_path s hs) (hw s)
      simpa only [div_eq_mul_inv, one_mul] using hmul
    · rw [ite_eq_right hs, zero_div]
      exact mul_nonneg (hw s) (hpath s)
  have hbad_mass : badLeafMass R w a ≤ (5 : ℝ) / 64 := by
    linarith
  refine ⟨htotal, hbad_mass, ?_⟩
  by_contra hnone
  have hbad_of_pos (s : S) (hs : 0 < w s) : IsBadLeaf R a s := by
    by_contra hgood
    apply hnone
    refine ⟨s, hs, ?_⟩
    intro v hv
    apply lt_of_not_ge
    intro hle
    exact hgood ⟨v, hv, hle⟩
  have hmass_one : badLeafMass R w a = 1 := by
    calc
      badLeafMass R w a = ∑ s, w s := by
        unfold badLeafMass
        apply Finset.sum_congr rfl
        intro s _
        by_cases hs : 0 < w s
        · exact ite_eq_left (hbad_of_pos s hs)
        · have hz : w s = 0 := le_antisymm (le_of_not_gt hs) (hw s)
          simp only [hz, ite_self]
      _ = 1 := hw_sum
  linarith

/-- A block's actual telescoping identity turns detection into weighted deficit.

Only the detector is linear. The block outputs may come from nonlinear maps;
their actual finite telescoping identity is the input `htelescope`.
-/
theorem block_deficit_of_detection
    {X S : Type*} [AddCommGroup X] [Module ℝ X]
    (block : Finset S) (w : S → ℝ) (d : S → X)
    (f : X →ₗ[ℝ] ℝ) (U V : X) (W e : ℝ)
    (hmass : (∑ s ∈ block, w s) = W)
    (htelescope : (∑ s ∈ block, w s • d s) = U - V)
    (hdetect : W - 5 * e ≤ f (U - V)) :
    (∑ s ∈ block, w s * (1 - f (d s))) ≤ 5 * e := by
  have hlinear : (∑ s ∈ block, w s * f (d s)) = f (U - V) := by
    rw [← htelescope, map_sum]
    apply Finset.sum_congr rfl
    intro s _
    simp only [map_smul, smul_eq_mul]
  calc
    (∑ s ∈ block, w s * (1 - f (d s))) = W - f (U - V) := by
      simp only [mul_sub, mul_one, Finset.sum_sub_distrib, hmass, hlinear]
    _ ≤ 5 * e := by linarith

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_010

-- Source: OAI.Analysis.Nonexpansive.WeightedTree
section _Consolidated_011

/-!
# Positive edge weights and the actual path mass

Path mass is defined recursively from the parent maps and edge weights.
Its normalization and its mass on every descendant block are consequences
of the normalization at each parent.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

open scoped BigOperators

namespace ReflexiveFixedPoints

/-- Partition a finite sum by the fibers of a function. -/
theorem sum_fiber_partition {A B M : Type*} [Fintype A] [Fintype B]
    [DecidableEq B] [AddCommMonoid M] (f : A → B) (g : A → M) :
    (∑ b, ∑ a ∈ Finset.univ.filter (fun a => f a = b), g a) = ∑ a, g a := by
  classical
  exact Finset.sum_fiberwise Finset.univ f g

/-- Regroup a weighted finite sum by the fibers of a function. -/
theorem sum_fiber_mul {A B R : Type*} [Fintype A] [Fintype B]
    [DecidableEq B] [NonUnitalNonAssocSemiring R]
    (f : A → B) (r : B → R) (g : A → R) :
    (∑ b, r b * (∑ a ∈ Finset.univ.filter (fun a => f a = b), g a)) =
      ∑ a, r (f a) * g a := by
  classical
  calc
    _ = ∑ b, ∑ a ∈ Finset.univ.filter (fun a => f a = b), r (f a) * g a := by
      apply Finset.sum_congr rfl
      intro b _
      rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro a ha
      rw [(Finset.mem_filter.mp ha).2]
    _ = _ := sum_fiber_partition f _

/-- Positive edge weights, normalized separately over each parent's children. -/
structure WeightedTree (T : OrderedTree) where
  weight : (k : ℕ) → T.Node (k + 1) → ℝ
  weight_pos : ∀ k c, 0 < weight k c
  weight_sum : ∀ k p,
    (∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p), weight k c) = 1

namespace WeightedTree

variable {T : OrderedTree} (W : WeightedTree T)

theorem weight_nonneg (k : ℕ) (c : T.Node (k + 1)) : 0 ≤ W.weight k c :=
  (W.weight_pos k c).le

theorem weight_le_one (k : ℕ) (c : T.Node (k + 1)) : W.weight k c ≤ 1 := by
  calc
    W.weight k c ≤
        ∑ d ∈ Finset.univ.filter (fun d => T.parent k d = T.parent k c),
          W.weight k d :=
      Finset.single_le_sum (fun d _ => W.weight_nonneg k d) (by simp)
    _ = 1 := W.weight_sum k (T.parent k c)

/-- The product of the actual edge weights on the path from the root. -/
def pathWeight : (k : ℕ) → T.Node k → ℝ
  | 0, _ => 1
  | k + 1, c => pathWeight k (T.parent k c) * W.weight k c

@[simp] theorem pathWeight_zero (v : T.Node 0) : W.pathWeight 0 v = 1 := rfl

@[simp] theorem pathWeight_succ (k : ℕ) (c : T.Node (k + 1)) :
    W.pathWeight (k + 1) c = W.pathWeight k (T.parent k c) * W.weight k c := rfl

theorem pathWeight_pos (k : ℕ) (v : T.Node k) : 0 < W.pathWeight k v := by
  induction k with
  | zero => exact zero_lt_one
  | succ k ih => exact mul_pos (ih (T.parent k v)) (W.weight_pos k v)

theorem pathWeight_nonneg (k : ℕ) (v : T.Node k) : 0 ≤ W.pathWeight k v :=
  (W.pathWeight_pos k v).le

theorem pathWeight_le_one (k : ℕ) (v : T.Node k) : W.pathWeight k v ≤ 1 := by
  induction k with
  | zero => exact le_refl 1
  | succ k ih =>
      calc
        W.pathWeight (k + 1) v =
            W.pathWeight k (T.parent k v) * W.weight k v := rfl
        _ ≤ 1 * 1 :=
          mul_le_mul (ih (T.parent k v)) (W.weight_le_one k v)
            (W.weight_nonneg k v) zero_le_one
        _ = 1 := one_mul 1

/-- The parent map pushes the child path masses to the parent path masses. -/
theorem sum_pathWeight_parent (k : ℕ) (f : T.Node k → ℝ) :
    (∑ c, W.pathWeight (k + 1) c * f (T.parent k c)) =
      ∑ p, W.pathWeight k p * f p := by
  calc
    _ = ∑ c, (W.pathWeight k (T.parent k c) * f (T.parent k c)) * W.weight k c := by
      apply Finset.sum_congr rfl
      intro c _
      rw [W.pathWeight_succ]
      exact mul_right_comm (W.pathWeight k (T.parent k c)) (W.weight k c)
        (f (T.parent k c))
    _ = ∑ p, (W.pathWeight k p * f p) *
        (∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p), W.weight k c) :=
      (sum_fiber_mul (T.parent k) (fun p => W.pathWeight k p * f p) (W.weight k)).symm
    _ = _ := by simp only [W.weight_sum, mul_one]

theorem sum_pathWeight (k : ℕ) : (∑ v, W.pathWeight k v) = 1 := by
  induction k with
  | zero => simp only [OrderedTree.Node, pathWeight, Finset.sum_const, Finset.card_univ,
      T.size_zero, Fintype.card_unique, one_smul]
  | succ k ih =>
      calc
        (∑ v, W.pathWeight (k + 1) v) = ∑ p, W.pathWeight k p := by
          simpa only [mul_one] using W.sum_pathWeight_parent k (fun _ => 1)
        _ = 1 := ih

/-- Every ancestor map pushes later-level path masses to earlier-level masses. -/
theorem sum_pathWeight_ancestor {i j : ℕ} (h : i ≤ j) (f : T.Node i → ℝ) :
    (∑ v, W.pathWeight j v * f (T.ancestorLE h v)) =
      ∑ p, W.pathWeight i p * f p := by
  induction h using Nat.leRec with
  | refl => simp only [OrderedTree.ancestorLE_refl_apply]
  | @le_succ_of_le j h ih =>
      calc
        _ = ∑ v, W.pathWeight (j + 1) v * f (T.ancestorLE h (T.parent j v)) := by
          simp only [T.ancestorLE_step_apply h]
        _ = ∑ p, W.pathWeight j p * f (T.ancestorLE h p) :=
          W.sum_pathWeight_parent j (fun p => f (T.ancestorLE h p))
        _ = _ := ih

/-- The total mass below a node is exactly that node's path mass. -/
theorem descendant_sum_pathWeight {i j : ℕ} (h : i ≤ j) (p : T.Node i) :
    (∑ v ∈ T.descendants h p, W.pathWeight j v) = W.pathWeight i p := by
  classical
  have hf := W.sum_pathWeight_ancestor h (fun q => if q = p then (1 : ℝ) else 0)
  simpa only [OrderedTree.descendants, Finset.sum_filter, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] using hf

theorem pathWeight_le_ancestor {i j : ℕ} (h : i ≤ j) (v : T.Node j) :
    W.pathWeight j v ≤ W.pathWeight i (T.ancestorLE h v) := by
  calc
    W.pathWeight j v ≤
        ∑ s ∈ T.descendants h (T.ancestorLE h v), W.pathWeight j s :=
      Finset.single_le_sum (fun s _ => W.pathWeight_nonneg j s) (by simp)
    _ = _ := W.descendant_sum_pathWeight h (T.ancestorLE h v)

theorem pathWeight_ratio_pos {i j : ℕ} (h : i ≤ j) (v : T.Node j) :
    0 < W.pathWeight j v / W.pathWeight i (T.ancestorLE h v) :=
  div_pos (W.pathWeight_pos j v) (W.pathWeight_pos i (T.ancestorLE h v))

theorem pathWeight_ratio_le_one {i j : ℕ} (h : i ≤ j) (v : T.Node j) :
    W.pathWeight j v / W.pathWeight i (T.ancestorLE h v) ≤ 1 :=
  (div_le_one (W.pathWeight_pos i (T.ancestorLE h v))).2 (W.pathWeight_le_ancestor h v)

end WeightedTree
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_011

-- Source: OAI.Analysis.Nonexpansive.CandidateLedger
section _Consolidated_012

/-!
# All candidates and the retained ordered level

The candidate ledger keeps discarded labels. An order embedding selects the
actual children. Their coefficients extend by zero to discarded candidates;
restricting these coefficients to the earlier candidate prefix gives the
actual prediction parameter and the exact ideal child-average identity.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

/-- A completed candidate level, including every discarded candidate. -/
structure CandidateLedger (T : OrderedTree) (k : ℕ) (Y : Type*) where
  count : ℕ
  parent : Fin count → T.Node k
  parent_monotone : Monotone parent
  point : Fin count → Y
  retain : T.Node (k + 1) ↪o Fin count
  parent_retain : ∀ v, parent (retain v) = T.parent k v

namespace CandidateLedger

variable {T : OrderedTree} {k : ℕ} {Y : Type*}
variable (L : CandidateLedger T k Y)

def retainedPoint (v : T.Node (k + 1)) : Y := L.point (L.retain v)

/-- Retained weights at retained candidates, and zero at discarded candidates. -/
def coefficient (W : WeightedTree T) : Fin L.count → ℝ :=
  Function.extend L.retain (W.weight k) (fun _ => 0)

@[simp] theorem coefficient_retain (W : WeightedTree T) (v : T.Node (k + 1)) :
    L.coefficient W (L.retain v) = W.weight k v := by
  exact L.retain.injective.extend_apply (W.weight k) (fun _ => 0) v

theorem coefficient_discarded (W : WeightedTree T) (c : Fin L.count)
    (hc : ¬ ∃ v, L.retain v = c) : L.coefficient W c = 0 := by
  exact Function.extend_apply' (W.weight k) (fun _ => 0) c hc

theorem coefficient_nonneg (W : WeightedTree T) (c : Fin L.count) :
    0 ≤ L.coefficient W c := by
  by_cases hc : ∃ v, L.retain v = c
  · obtain ⟨v, rfl⟩ := hc
    rw [L.coefficient_retain]
    exact W.weight_nonneg k v
  · rw [L.coefficient_discarded W c hc]

theorem coefficient_pos_iff (W : WeightedTree T) (c : Fin L.count) :
    0 < L.coefficient W c ↔ ∃ v, L.retain v = c := by
  constructor
  · intro hpos
    by_contra hc
    rw [L.coefficient_discarded W c hc] at hpos
    exact (lt_irrefl 0) hpos
  · rintro ⟨v, rfl⟩
    rw [L.coefficient_retain]
    exact W.weight_pos k v

theorem coefficient_eq_zero_iff (W : WeightedTree T) (c : Fin L.count) :
    L.coefficient W c = 0 ↔ ¬ ∃ v, L.retain v = c := by
  constructor
  · intro hz hc
    have hp := (L.coefficient_pos_iff W c).2 hc
    rw [hz] at hp
    exact (lt_irrefl 0) hp
  · exact L.coefficient_discarded W c

/-- Every full candidate parent group has exactly the actual child mass one. -/
theorem coefficientSum_eq_one (W : WeightedTree T) (p : T.Node k) :
    Prediction.coefficientSum L.parent (L.coefficient W) p = 1 := by
  classical
  unfold Prediction.coefficientSum
  calc
    (∑ c, Prediction.groupedCoefficient L.parent (L.coefficient W) p c) =
        ∑ v, Prediction.groupedCoefficient L.parent (L.coefficient W) p
          (L.retain v) := by
      apply FinitePrefix.sum_univ_supported_embedding L.retain.toEmbedding
      intro c hc
      simp only [Prediction.groupedCoefficient, L.coefficient_discarded W c hc, ite_self]
    _ = 1 := by
      simpa only [Prediction.groupedCoefficient, L.parent_retain,
        L.coefficient_retain, Finset.sum_filter] using W.weight_sum k p

theorem coefficient_mem_coefficientSet (W : WeightedTree T) :
    L.coefficient W ∈ Prediction.coefficientSet L.parent := by
  refine ⟨L.coefficient_nonneg W, ?_⟩
  intro p
  exact (L.coefficientSum_eq_one W p).le

/-- Earlier candidates include discarded entries and omit the current entry. -/
abbrev Earlier (v : T.Node (k + 1)) := Fin (L.retain v).val

def earlierInclusion (v : T.Node (k + 1)) : L.Earlier v ↪ Fin L.count :=
  FinitePrefix.inclusion (L.retain v).isLt.le

def earlierParent (v : T.Node (k + 1)) : L.Earlier v → T.Node k :=
  fun c => L.parent (L.earlierInclusion v c)

def earlierPoint (v : T.Node (k + 1)) : L.Earlier v → Y :=
  fun c => L.point (L.earlierInclusion v c)

def actualTheta (W : WeightedTree T) (v : T.Node (k + 1)) : L.Earlier v → ℝ :=
  fun c => L.coefficient W (L.earlierInclusion v c)

/-- The restricted candidate parameter obeys every parent budget. -/
theorem actualTheta_mem (W : WeightedTree T) (v : T.Node (k + 1)) :
    L.actualTheta W v ∈ Prediction.coefficientSet (L.earlierParent v) := by
  refine ⟨fun c => L.coefficient_nonneg W (L.earlierInclusion v c), ?_⟩
  intro p
  calc
    Prediction.coefficientSum (L.earlierParent v) (L.actualTheta W v) p =
        ∑ c : Fin L.count, if c.val < (L.retain v).val then
          Prediction.groupedCoefficient L.parent (L.coefficient W) p c else 0 := by
      exact FinitePrefix.sum_prefix_eq_sum_cutoff (L.retain v).isLt.le
        (Prediction.groupedCoefficient L.parent (L.coefficient W) p)
    _ ≤ Prediction.coefficientSum L.parent (L.coefficient W) p := by
      apply Finset.sum_le_sum
      intro c _
      split_ifs
      · exact le_refl _
      · exact Prediction.groupedCoefficient_nonneg L.parent
          (L.coefficient_nonneg W) p c
    _ = 1 := L.coefficientSum_eq_one W p

/-- The ledger's chronological order restricts to the retained level order. -/
theorem retained_before_iff (v w : T.Node (k + 1)) :
    (L.retain w).val < (L.retain v).val ↔ w < v := by
  change L.retain w < L.retain v ↔ w < v
  exact L.retain.lt_iff_lt

section AffineIdentity

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The correction predicted from all earlier candidates equals the correction
from exactly the earlier retained children. Discarded terms vanish by definition. -/
theorem actualTheta_correction (W : WeightedTree T) (v : T.Node (k + 1))
    (val : Y → X) (b : X) (p : T.Node k) :
    (∑ c : L.Earlier v,
      Prediction.groupedCoefficient (L.earlierParent v) (L.actualTheta W v) p c •
        (val (L.earlierPoint v c) - b)) =
      ∑ w ∈ Finset.univ.filter (fun w => T.parent k w = p),
        if w < v then W.weight k w • (val (L.retainedPoint w) - b) else 0 := by
  classical
  calc
    _ = ∑ w : T.Node (k + 1), if w < v then
        Prediction.groupedCoefficient L.parent (L.coefficient W) p (L.retain w) •
          (val (L.point (L.retain w)) - b) else 0 := by
      exact
        (FinitePrefix.sum_prefix_eq_sum_retained (M := X) L.retain v
          (fun c => Prediction.groupedCoefficient L.parent (L.coefficient W) p c •
            (val (L.point c) - b)) (by
              intro c hc
              simp [Prediction.groupedCoefficient, L.coefficient_discarded W c hc]))
    _ = _ := by
      rw [Finset.sum_filter]
      apply Finset.sum_congr rfl
      intro w _
      by_cases hwp : T.parent k w = p <;> by_cases hwv : w < v <;>
        simp [Prediction.groupedCoefficient, L.parent_retain,
          L.coefficient_retain, retainedPoint, hwp, hwv]

/-- The actual ideal weighted child average is exactly the earlier-candidate
residual point, before any nonlinear parent map is applied. -/
theorem ideal_child_average_eq_residualPoint (W : WeightedTree T)
    (v : T.Node (k + 1)) (val : Y → X) (b : X) (p : T.Node k) :
    (∑ w ∈ Finset.univ.filter (fun w => T.parent k w = p),
      W.weight k w • (if w < v then val (L.retainedPoint w) else b)) =
      Prediction.residualPoint (L.earlierParent v)
        (fun c => val (L.earlierPoint v c)) b (L.actualTheta W v) p := by
  classical
  rw [Prediction.residualPoint, L.actualTheta_correction W v val b p]
  calc
    _ = (∑ w ∈ Finset.univ.filter (fun w => T.parent k w = p),
          W.weight k w • b) +
        ∑ w ∈ Finset.univ.filter (fun w => T.parent k w = p),
          if w < v then W.weight k w • (val (L.retainedPoint w) - b) else 0 := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro w _
      by_cases hwv : w < v
      · simp only [hwv, ite_true, smul_sub]
        abel
      · simp only [hwv, ↓reduceIte, add_zero]
    _ = _ := by
      rw [← Finset.sum_smul, W.weight_sum k p, one_smul]

end AffineIdentity
end CandidateLedger
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_012

-- Source: OAI.Analysis.Nonexpansive.TreeEvaluation
section _Consolidated_013

/-!
# Actual nonlinear evaluation on a weighted ordered tree

The maps act on the literal subtype of a convex subset of a real normed
space. A cutoff value is an output: its own node map is not applied again.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

structure TreeEvaluation {T : OrderedTree} (W : WeightedTree T) (K : Set X) where
  convex : Convex ℝ K
  map : (k : ℕ) → T.Node k → K → K
  nonexpansive : ∀ k v, LipschitzWith 1 (map k v)

namespace TreeEvaluation

variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- The actual convex average of the child outputs. -/
noncomputable def childAverage (k : ℕ) (H : T.Node (k + 1) → K)
    (p : T.Node k) : K := by
  classical
  refine ⟨∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
    W.weight k c • (H c : X), ?_⟩
  exact E.convex.sum_mem
    (fun c _ => le_of_lt (W.weight_pos k c))
    (W.weight_sum k p) (fun c _ => (H c).property)

@[simp] theorem childAverage_val (k : ℕ) (H : T.Node (k + 1) → K)
    (p : T.Node k) :
    (E.childAverage k H p : X) =
      ∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
        W.weight k c • (H c : X) := rfl

/-- One genuine level of the nonlinear recursive evaluation. -/
noncomputable def collapse (k : ℕ) (H : T.Node (k + 1) → K)
    (p : T.Node k) : K := E.map k p (E.childAverage k H p)

/-- Evaluate a cutoff assignment, applying maps strictly above its level. -/
noncomputable def evaluate : (k : ℕ) → (T.Node k → K) → K
  | 0, H => H T.root
  | k + 1, H => evaluate k (E.collapse k H)

@[simp] theorem evaluate_zero (H : T.Node 0 → K) :
    E.evaluate 0 H = H T.root := rfl

@[simp] theorem evaluate_succ (k : ℕ) (H : T.Node (k + 1) → K) :
    E.evaluate (k + 1) H = E.evaluate k (E.collapse k H) := rfl

/-- Evaluate only between the two indicated depths. -/
noncomputable def evaluateFrom (k : ℕ) :
    (d : ℕ) → (T.Node (k + d) → K) → T.Node k → K
  | 0, H => H
  | d + 1, H => evaluateFrom k d (E.collapse (k + d) H)

@[simp] theorem evaluateFrom_zero (k : ℕ) (H : T.Node k → K) :
    E.evaluateFrom k 0 H = H := rfl

@[simp] theorem evaluateFrom_succ (k d : ℕ) (H : T.Node (k + (d + 1)) → K) :
    E.evaluateFrom k (d + 1) H =
      E.evaluateFrom k d (E.collapse (k + d) H) := rfl

/-- Evaluation factorizes at every intermediate cutoff. -/
theorem evaluate_factorization (k d : ℕ) (H : T.Node (k + d) → K) :
    E.evaluate (k + d) H = E.evaluate k (E.evaluateFrom k d H) := by
  induction d with
  | zero => rfl
  | succ d ih =>
      exact ih (E.collapse (k + d) H)

/-- A finite weighted average has the expected weighted sensitivity. -/
theorem childAverage_norm_sub_le (k : ℕ) (H H' : T.Node (k + 1) → K)
    (p : T.Node k) :
    ‖(E.childAverage k H p : X) - E.childAverage k H' p‖ ≤
      ∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
        W.weight k c * ‖(H c : X) - H' c‖ := by
  classical
  rw [E.childAverage_val, E.childAverage_val, ← Finset.sum_sub_distrib]
  simp_rw [← smul_sub]
  calc
    ‖∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
        W.weight k c • ((H c : X) - H' c)‖ ≤
        ∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
          ‖W.weight k c • ((H c : X) - H' c)‖ := norm_sum_le _ _
    _ = _ := by
      apply Finset.sum_congr rfl
      intro c hc
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (W.weight_pos k c)]

/-- Each actual parent map is nonexpansive after taking its child average. -/
theorem collapse_norm_sub_le (k : ℕ) (H H' : T.Node (k + 1) → K)
    (p : T.Node k) :
    ‖(E.collapse k H p : X) - E.collapse k H' p‖ ≤
      ∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
        W.weight k c * ‖(H c : X) - H' c‖ := by
  have hm : ‖(E.collapse k H p : X) - E.collapse k H' p‖ ≤
      ‖(E.childAverage k H p : X) - E.childAverage k H' p‖ := by
    simpa only [collapse, Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
      using (E.nonexpansive k p).dist_le_mul (E.childAverage k H p)
        (E.childAverage k H' p)
  exact hm.trans (E.childAverage_norm_sub_le k H H' p)

/-- The sensitivity estimate for actual nonlinear root outputs. -/
theorem evaluate_norm_sub_le (k : ℕ) (H H' : T.Node k → K) :
    ‖(E.evaluate k H : X) - E.evaluate k H'‖ ≤
      ∑ v, W.pathWeight k v * ‖(H v : X) - H' v‖ := by
  classical
  induction k with
  | zero =>
      have hsingle : (Finset.univ : Finset (T.Node 0)) = {T.root} := by
        ext v
        simp only [T.eq_root v, Finset.mem_univ, Finset.mem_singleton]
      simp only [evaluate, hsingle, WeightedTree.pathWeight, one_mul, Finset.sum_singleton,
          Std.le_refl]
  | succ k ih =>
      calc
        ‖(E.evaluate (k + 1) H : X) - E.evaluate (k + 1) H'‖ ≤
            ∑ p, W.pathWeight k p *
              ‖(E.collapse k H p : X) - E.collapse k H' p‖ :=
          ih (E.collapse k H) (E.collapse k H')
        _ ≤ ∑ p, W.pathWeight k p *
            ∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
              W.weight k c * ‖(H c : X) - H' c‖ := by
          apply Finset.sum_le_sum
          intro p hp
          exact mul_le_mul_of_nonneg_left (E.collapse_norm_sub_le k H H' p)
            (le_of_lt (W.pathWeight_pos k p))
        _ = ∑ p, ∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
            W.pathWeight k (T.parent k c) * W.weight k c *
              ‖(H c : X) - H' c‖ := by
          apply Finset.sum_congr rfl
          intro p hp
          rw [Finset.mul_sum]
          apply Finset.sum_congr rfl
          intro c hc
          have hcp := (Finset.mem_filter.mp hc).2
          rw [hcp, mul_assoc]
        _ = ∑ c, W.pathWeight (k + 1) c * ‖(H c : X) - H' c‖ := by
          rw [Finset.sum_fiberwise]
          rfl

/-- Uniform cutoff errors propagate with no increase to the root. -/
theorem evaluate_norm_sub_le_of_forall (k : ℕ) (H H' : T.Node k → K)
    {ε : ℝ} (hε : ∀ v, ‖(H v : X) - H' v‖ ≤ ε) :
    ‖(E.evaluate k H : X) - E.evaluate k H'‖ ≤ ε := by
  calc
    ‖(E.evaluate k H : X) - E.evaluate k H'‖ ≤
        ∑ v, W.pathWeight k v * ‖(H v : X) - H' v‖ :=
      E.evaluate_norm_sub_le k H H'
    _ ≤ ∑ v, W.pathWeight k v * ε := by
      exact Finset.sum_le_sum fun v _ =>
        mul_le_mul_of_nonneg_left (hε v) (le_of_lt (W.pathWeight_pos k v))
    _ = ε := by rw [← Finset.sum_mul, W.sum_pathWeight, one_mul]

/-- Changing just one cutoff output has its actual path weight as sensitivity. -/
theorem evaluate_norm_sub_le_single (k : ℕ) (H H' : T.Node k → K)
    (v : T.Node k) (heq : ∀ w, w ≠ v → H w = H' w) :
    ‖(E.evaluate k H : X) - E.evaluate k H'‖ ≤
      W.pathWeight k v * ‖(H v : X) - H' v‖ := by
  classical
  refine (E.evaluate_norm_sub_le k H H').trans_eq ?_
  apply Finset.sum_eq_single v
  · intro w hw hwv
    rw [heq w hwv, sub_self, norm_zero, mul_zero]
  · simp only [Finset.mem_univ, not_true_eq_false, mul_eq_zero, norm_eq_zero, IsEmpty.forall_iff]

end TreeEvaluation
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_013

-- Source: OAI.Analysis.Nonexpansive.PredictionOutputs
section _Consolidated_014

/-!
# Actual evaluated prediction outputs and their compact detector sets

At a candidate one level below a completed cutoff, the parent residual inputs
are formed from the earlier candidate labels. The parent maps and the prior
tree evaluation are then applied in the stated order. Compactness chooses weak
limits of these already evaluated outputs. Uniform coefficient estimates give
norm continuity of their image without weak continuity of a nonlinear map.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set Filter
open scoped BigOperators Topology

namespace ReflexiveFixedPoints.Prediction

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- Actual existence of a weak ultrafilter limit in a weakly compact set. -/
theorem exists_weakLimit {J : Type*} {K : Set X} (hK : WeaklyCompact K)
    (q : J → K) (U : Ultrafilter J) :
    ∃ z : K, Tendsto (fun j => toWeakSpace ℝ X (q j : X)) (U : Filter J)
      (𝓝 (toWeakSpace ℝ X (z : X))) := by
  let f : J → WeakSpace ℝ X := fun j => toWeakSpace ℝ X (q j : X)
  have hmem : (toWeakSpace ℝ X) '' K ∈ Ultrafilter.map f U := by
    rw [Ultrafilter.mem_map]
    exact Filter.univ_mem' fun j => ⟨(q j : X), (q j).property, rfl⟩
  obtain ⟨z, hzK, hz⟩ :=
    (show IsCompact ((toWeakSpace ℝ X) '' K) from hK).ultrafilter_le_nhds'
      (Ultrafilter.map f U) hmem
  obtain ⟨x, hx, hxeq⟩ := hzK
  refine ⟨⟨x, hx⟩, ?_⟩
  change Filter.map f (U : Filter J) ≤ 𝓝 (toWeakSpace ℝ X x)
  rw [hxeq]
  exact hz

/-- A chosen actual limit, obtained from compactness rather than a limit-existence field. -/
def chosenWeakLimit {J : Type*} {K : Set X} (hK : WeaklyCompact K)
    (q : J → K) (U : Ultrafilter J) : K :=
  Classical.choose (exists_weakLimit hK q U)

theorem tendsto_chosenWeakLimit {J : Type*} {K : Set X} (hK : WeaklyCompact K)
    (q : J → K) (U : Ultrafilter J) :
    Tendsto (fun j => toWeakSpace ℝ X (q j : X)) (U : Filter J)
      (𝓝 (toWeakSpace ℝ X (chosenWeakLimit hK q U : X))) :=
  Classical.choose_spec (exists_weakLimit hK q U)

section TreePredictions

variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K) (k : ℕ)
variable {I : Type*} [Fintype I]
variable (parent : I → T.Node k) (y : I → K)

/-- The common point receives all unassigned mass in each parent group. -/
def residualInput (b : K) (theta : coefficientSet parent) (p : T.Node k) : K :=
  ⟨residualPoint parent (fun i => (y i : X)) (b : X) theta.val p,
    residualPoint_mem parent E.convex (fun i => (y i : X))
      (fun i => (y i).property) (b : X) b.property theta.property p⟩

@[simp] theorem residualInput_val (b : K) (theta : coefficientSet parent)
    (p : T.Node k) :
    (residualInput E k parent y b theta p : X) =
      residualPoint parent (fun i => (y i : X)) (b : X) theta.val p := rfl

/-- Apply the parent maps once, then the actual evaluation strictly above the cutoff. -/
def evaluatedPrediction (b : K) (theta : coefficientSet parent) : K :=
  E.evaluate k (fun p => E.map k p (residualInput E k parent y b theta p))

/-- Uniform coefficient control of the actual nonlinear root evaluation. -/
theorem evaluatedPrediction_norm_sub_le
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : K) (theta eta : coefficientSet parent) :
    ‖(evaluatedPrediction E k parent y b theta : X) -
      evaluatedPrediction E k parent y b eta‖ ≤
        ∑ i, |theta.val i - eta.val i| := by
  unfold evaluatedPrediction
  apply E.evaluate_norm_sub_le_of_forall
  intro p
  have hm :
      ‖(E.map k p (residualInput E k parent y b theta p) : X) -
        E.map k p (residualInput E k parent y b eta p)‖ ≤
      ‖(residualInput E k parent y b theta p : X) -
        residualInput E k parent y b eta p‖ := by
    simpa only [Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
      using (E.nonexpansive k p).dist_le_mul
        (residualInput E k parent y b theta p) (residualInput E k parent y b eta p)
  refine hm.trans ?_
  exact residualPoint_norm_sub_le parent
    (fun a ha b hb => hdiam ⟨a, ha⟩ ⟨b, hb⟩)
    (fun i => (y i : X)) (fun i => (y i).property)
    (b : X) b.property theta.val eta.val p

/-- The actual weak limit of already evaluated prediction outputs. -/
def predictionWeakLimit (hK : WeaklyCompact K) (b : ℕ → K) (U : Ultrafilter ℕ)
    (theta : coefficientSet parent) : K :=
  chosenWeakLimit hK (fun j => evaluatedPrediction E k parent y (b j) theta) U

theorem tendsto_predictionWeakLimit (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (theta : coefficientSet parent) :
    Tendsto (fun j => toWeakSpace ℝ X
      (evaluatedPrediction E k parent y (b j) theta : X)) (U : Filter ℕ)
      (𝓝 (toWeakSpace ℝ X (predictionWeakLimit E k parent y hK b U theta : X))) :=
  tendsto_chosenWeakLimit hK
    (fun j => evaluatedPrediction E k parent y (b j) theta) U

/-- The chosen weak limits satisfy the same uniform sum-norm coefficient estimate. -/
theorem predictionWeakLimit_norm_sub_le (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) (theta eta : coefficientSet parent) :
    ‖(predictionWeakLimit E k parent y hK b U theta : X) -
      predictionWeakLimit E k parent y hK b U eta‖ ≤
        ∑ i, |theta.val i - eta.val i| :=
  norm_sub_le_of_weak_tendsto
    (tendsto_predictionWeakLimit E k parent y hK b U theta)
    (tendsto_predictionWeakLimit E k parent y hK b U eta)
    (fun j => evaluatedPrediction_norm_sub_le E k parent y hdiam (b j) theta eta)

/-- Norm continuity in the original ambient norm, after choosing the weak limits. -/
theorem continuous_predictionWeakLimit_val (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) :
    Continuous (fun theta => (predictionWeakLimit E k parent y hK b U theta : X)) :=
  continuous_of_coefficient_bound _
    (predictionWeakLimit_norm_sub_le E k parent y hK hdiam b U)

/-- The limit map is also continuous into the literal norm subtype. -/
theorem continuous_predictionWeakLimit (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) :
    Continuous (predictionWeakLimit E k parent y hK b U) :=
  (continuous_predictionWeakLimit_val E k parent y hK hdiam b U).subtype_mk
    (fun theta => (predictionWeakLimit E k parent y hK b U theta).property)

/-- The image of the actual prediction limits is norm compact. -/
theorem isCompact_predictionWeakLimit_range (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) :
    IsCompact (Set.range (fun theta =>
      (predictionWeakLimit E k parent y hK b U theta : X))) := by
  let : CompactSpace (coefficientSet parent) :=
    isCompact_iff_compactSpace.mp (isCompact_coefficientSet parent)
  exact isCompact_range (continuous_predictionWeakLimit_val E k parent y hK hdiam b U)

/-- The first `k + 1` test points and every possible actual prediction limit.
The sequence is supplied before the candidate map; density is only used later. -/
def detectorSet (hK : WeaklyCompact K) (b : ℕ → K) (U : Ultrafilter ℕ)
    (densePoints : ℕ → K) : Set X :=
  Set.range (fun i : Fin (k + 1) => (densePoints i.val : X)) ∪
    Set.range (fun theta => (predictionWeakLimit E k parent y hK b U theta : X))

/-- A test point witnesses nonemptiness before any current candidate is chosen. -/
theorem detectorSet_nonempty (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) :
    (detectorSet E k parent y hK b U densePoints).Nonempty := by
  refine ⟨(densePoints 0 : X), Or.inl ?_⟩
  exact ⟨⟨0, Nat.succ_pos k⟩, rfl⟩

/-- Both parts of the detector set consist of actual points of `K`. -/
theorem detectorSet_subset (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) :
    detectorSet E k parent y hK b U densePoints ⊆ K := by
  intro x hx
  rcases hx with ⟨i, rfl⟩ | ⟨theta, rfl⟩
  · exact (densePoints i.val).property
  · exact (predictionWeakLimit E k parent y hK b U theta).property

theorem mem_detectorSet_prefix (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) (i : Fin (k + 1)) :
    (densePoints i.val : X) ∈ detectorSet E k parent y hK b U densePoints :=
  Or.inl ⟨i, rfl⟩

theorem mem_detectorSet_predictionWeakLimit (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) (theta : coefficientSet parent) :
    (predictionWeakLimit E k parent y hK b U theta : X) ∈
      detectorSet E k parent y hK b U densePoints :=
  Or.inr ⟨theta, rfl⟩

/-- This compactness is in the original norm topology, as required by the detector lemma. -/
theorem isCompact_detectorSet (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) (densePoints : ℕ → K) :
    IsCompact (detectorSet E k parent y hK b U densePoints) :=
  (Set.finite_range (fun i : Fin (k + 1) => (densePoints i.val : X))).isCompact.union
    (isCompact_predictionWeakLimit_range E k parent y hK hdiam b U)

end TreePredictions

end ReflexiveFixedPoints.Prediction

end

end OAI

end

end _Consolidated_014

-- Source: OAI.Analysis.Nonexpansive.PredictionCutoff
section _Consolidated_015

/-!
# The actual retained coefficient parameter predicts the ideal cutoff

Earlier retained children carry their labels. The current and all later
children carry one common point. Discarded candidates remain in the earlier
parameter domain with zero coefficient. The identity is proved before
applying the identical nonlinear maps on both sides.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints.CandidateLedger

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X} {k : ℕ}
variable (L : CandidateLedger T k K)

/-- The actual coefficients are used only after the retained weights are known. -/
def actualParameter (W : WeightedTree T) (v : T.Node (k + 1)) :
    Prediction.coefficientSet (L.earlierParent v) :=
  ⟨L.actualTheta W v, L.actualTheta_mem W v⟩

/-- The ideal cutoff immediately after the current descendant block switches. -/
def idealOutput (v : T.Node (k + 1)) (b : K) (w : T.Node (k + 1)) : K :=
  if w < v then L.retainedPoint w else b

/-- The actual ideal child average equals its residual candidate prediction. -/
theorem childAverage_idealOutput (E : TreeEvaluation W K)
    (v : T.Node (k + 1)) (b : K) (p : T.Node k) :
    E.childAverage k (L.idealOutput v b) p =
      Prediction.residualInput E k (L.earlierParent v) (L.earlierPoint v)
        b (L.actualParameter W v) p := by
  apply Subtype.ext
  rw [E.childAverage_val, Prediction.residualInput_val]
  change (∑ w ∈ Finset.univ.filter (fun w => T.parent k w = p),
      W.weight k w • (L.idealOutput v b w : X)) = _
  have hideal (w : T.Node (k + 1)) :
      (L.idealOutput v b w : X) =
        if w < v then (L.retainedPoint w : X) else (b : X) := by
    unfold idealOutput
    split_ifs <;> rfl
  simp_rw [hideal]
  exact L.ideal_child_average_eq_residualPoint W v (fun z : K => (z : X)) b p

/-- The ideal cutoff's root output is the already specified prediction,
with actual coefficients inserted only after all weights are fixed. -/
theorem evaluate_idealOutput (E : TreeEvaluation W K)
    (v : T.Node (k + 1)) (b : K) :
    E.evaluate (k + 1) (L.idealOutput v b) =
      Prediction.evaluatedPrediction E k (L.earlierParent v) (L.earlierPoint v)
        b (L.actualParameter W v) := by
  rw [E.evaluate_succ]
  unfold Prediction.evaluatedPrediction
  congr 1
  funext p
  unfold TreeEvaluation.collapse
  rw [L.childAverage_idealOutput E v b p]

end ReflexiveFixedPoints.CandidateLedger

end

end OAI

end

end _Consolidated_015

-- Source: OAI.Analysis.Nonexpansive.PrefixPredictionOutputs
section _Consolidated_016

/-!
# Prediction families from a finite constructed frontier

The evaluator is the actual evaluator of an already constructed
finite frontier. Its uniform sensitivity is a proved helper premise. No future
infinite tree is needed to form the coefficient family or its detector set.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set Filter
open scoped BigOperators Topology

namespace ReflexiveFixedPoints.Prediction.Prefix

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {P I : Type*} [DecidableEq P] [Fintype I]
variable {K : Set X}
variable (hconvex : Convex ℝ K)
variable (maps : P → K → K) (evaluate : (P → K) → K)
variable (parent : I → P) (y : I → K)

/-- The finite frontier's residual parent input, before any current map is chosen. -/
def residualInput (b : K) (theta : Prediction.coefficientSet parent) (p : P) : K :=
  ⟨Prediction.residualPoint parent (fun i => (y i : X)) (b : X) theta.val p,
    Prediction.residualPoint_mem parent hconvex (fun i => (y i : X))
      (fun i => (y i).property) (b : X) b.property theta.property p⟩

@[simp] theorem residualInput_val (b : K) (theta : Prediction.coefficientSet parent)
    (p : P) :
    (residualInput hconvex parent y b theta p : X) =
      Prediction.residualPoint parent (fun i => (y i : X)) (b : X) theta.val p := rfl

/-- The actual prediction evaluates the current frontier maps on its residual inputs. -/
def evaluatedPrediction (b : K) (theta : Prediction.coefficientSet parent) : K :=
  evaluate (fun p => maps p (residualInput hconvex parent y b theta p))

/-- Actual norm sensitivity of the finite evaluator gives a uniform coefficient estimate. -/
theorem evaluatedPrediction_norm_sub_le
    (hmaps : ∀ p, LipschitzWith 1 (maps p))
    (hevaluate : ∀ H H' (ε : ℝ),
      (∀ p, ‖(H p : X) - (H' p : X)‖ ≤ ε) →
        ‖(evaluate H : X) - (evaluate H' : X)‖ ≤ ε)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : K) (theta eta : Prediction.coefficientSet parent) :
    ‖(evaluatedPrediction hconvex maps evaluate parent y b theta : X) -
      evaluatedPrediction hconvex maps evaluate parent y b eta‖ ≤
        ∑ i, |theta.val i - eta.val i| := by
  unfold evaluatedPrediction
  apply hevaluate
  intro p
  have hm :
      ‖(maps p (residualInput hconvex parent y b theta p) : X) -
        maps p (residualInput hconvex parent y b eta p)‖ ≤
      ‖(residualInput hconvex parent y b theta p : X) -
        residualInput hconvex parent y b eta p‖ := by
    simpa only [Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
      using (hmaps p).dist_le_mul
        (residualInput hconvex parent y b theta p)
        (residualInput hconvex parent y b eta p)
  refine hm.trans ?_
  exact Prediction.residualPoint_norm_sub_le parent
    (fun a ha b hb => hdiam ⟨a, ha⟩ ⟨b, hb⟩)
    (fun i => (y i : X)) (fun i => (y i).property)
    (b : X) b.property theta.val eta.val p

/-- Compactness chooses limits of the already evaluated finite-frontier outputs. -/
def predictionWeakLimit (hK : WeaklyCompact K) (b : ℕ → K) (U : Ultrafilter ℕ)
    (theta : Prediction.coefficientSet parent) : K :=
  Prediction.chosenWeakLimit hK
    (fun j => evaluatedPrediction hconvex maps evaluate parent y (b j) theta) U

theorem tendsto_predictionWeakLimit (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (theta : Prediction.coefficientSet parent) :
    Tendsto (fun j => toWeakSpace ℝ X
      (evaluatedPrediction hconvex maps evaluate parent y (b j) theta : X))
      (U : Filter ℕ)
      (𝓝 (toWeakSpace ℝ X
        (predictionWeakLimit hconvex maps evaluate parent y hK b U theta : X))) :=
  Prediction.tendsto_chosenWeakLimit hK
    (fun j => evaluatedPrediction hconvex maps evaluate parent y (b j) theta) U

/-- The selected weak limits preserve the finite coefficient estimate. -/
theorem predictionWeakLimit_norm_sub_le
    (hmaps : ∀ p, LipschitzWith 1 (maps p))
    (hevaluate : ∀ H H' (ε : ℝ),
      (∀ p, ‖(H p : X) - (H' p : X)‖ ≤ ε) →
        ‖(evaluate H : X) - (evaluate H' : X)‖ ≤ ε)
    (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) (theta eta : Prediction.coefficientSet parent) :
    ‖(predictionWeakLimit hconvex maps evaluate parent y hK b U theta : X) -
      predictionWeakLimit hconvex maps evaluate parent y hK b U eta‖ ≤
        ∑ i, |theta.val i - eta.val i| :=
  Prediction.norm_sub_le_of_weak_tendsto
    (tendsto_predictionWeakLimit hconvex maps evaluate parent y hK b U theta)
    (tendsto_predictionWeakLimit hconvex maps evaluate parent y hK b U eta)
    (fun j => evaluatedPrediction_norm_sub_le hconvex maps evaluate parent y
      hmaps hevaluate hdiam (b j) theta eta)

/-- Continuity of the chosen limit family in the original ambient norm. -/
theorem continuous_predictionWeakLimit_val
    (hmaps : ∀ p, LipschitzWith 1 (maps p))
    (hevaluate : ∀ H H' (ε : ℝ),
      (∀ p, ‖(H p : X) - (H' p : X)‖ ≤ ε) →
        ‖(evaluate H : X) - (evaluate H' : X)‖ ≤ ε)
    (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) :
    Continuous (fun theta =>
      (predictionWeakLimit hconvex maps evaluate parent y hK b U theta : X)) :=
  Prediction.continuous_of_coefficient_bound _
    (predictionWeakLimit_norm_sub_le hconvex maps evaluate parent y
      hmaps hevaluate hK hdiam b U)

/-- Continuity also holds for the literal norm subtype. -/
theorem continuous_predictionWeakLimit
    (hmaps : ∀ p, LipschitzWith 1 (maps p))
    (hevaluate : ∀ H H' (ε : ℝ),
      (∀ p, ‖(H p : X) - (H' p : X)‖ ≤ ε) →
        ‖(evaluate H : X) - (evaluate H' : X)‖ ≤ ε)
    (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) :
    Continuous (predictionWeakLimit hconvex maps evaluate parent y hK b U) :=
  (continuous_predictionWeakLimit_val hconvex maps evaluate parent y
    hmaps hevaluate hK hdiam b U).subtype_mk
      (fun theta => (predictionWeakLimit hconvex maps evaluate parent y hK b U theta).property)

/-- The finite-prefix prediction image is norm compact. -/
theorem isCompact_predictionWeakLimit_range
    (hmaps : ∀ p, LipschitzWith 1 (maps p))
    (hevaluate : ∀ H H' (ε : ℝ),
      (∀ p, ‖(H p : X) - (H' p : X)‖ ≤ ε) →
        ‖(evaluate H : X) - (evaluate H' : X)‖ ≤ ε)
    (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ) :
    IsCompact (Set.range (fun theta =>
      (predictionWeakLimit hconvex maps evaluate parent y hK b U theta : X))) := by
  let : CompactSpace (Prediction.coefficientSet parent) :=
    isCompact_iff_compactSpace.mp (Prediction.isCompact_coefficientSet parent)
  exact isCompact_range (continuous_predictionWeakLimit_val hconvex maps evaluate parent y
    hmaps hevaluate hK hdiam b U)

/-- The prescribed finite test prefix and all possible evaluated prediction limits. -/
def detectorSet (hK : WeaklyCompact K) (b : ℕ → K) (U : Ultrafilter ℕ)
    (densePoints : ℕ → K) (densePrefixLength : ℕ) : Set X :=
  Set.range (fun i : Fin densePrefixLength => (densePoints i.val : X)) ∪
    Set.range (fun theta =>
      (predictionWeakLimit hconvex maps evaluate parent y hK b U theta : X))

/-- Nonemptiness follows from the zero parameter even if the test prefix is empty. -/
theorem detectorSet_nonempty (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) (densePrefixLength : ℕ) :
    (detectorSet hconvex maps evaluate parent y hK b U densePoints densePrefixLength).Nonempty := by
  let theta : Prediction.coefficientSet parent :=
    ⟨0, Prediction.zero_mem_coefficientSet parent⟩
  exact ⟨(predictionWeakLimit hconvex maps evaluate parent y hK b U theta : X),
    Or.inr ⟨theta, rfl⟩⟩

theorem detectorSet_subset (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) (densePrefixLength : ℕ) :
    detectorSet hconvex maps evaluate parent y hK b U densePoints densePrefixLength ⊆ K := by
  intro x hx
  rcases hx with ⟨i, rfl⟩ | ⟨theta, rfl⟩
  · exact (densePoints i.val).property
  · exact (predictionWeakLimit hconvex maps evaluate parent y hK b U theta).property

theorem mem_detectorSet_prefix (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) (densePrefixLength : ℕ)
    (i : Fin densePrefixLength) :
    (densePoints i.val : X) ∈
      detectorSet hconvex maps evaluate parent y hK b U densePoints densePrefixLength :=
  Or.inl ⟨i, rfl⟩

theorem mem_detectorSet_predictionWeakLimit (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) (densePrefixLength : ℕ)
    (theta : Prediction.coefficientSet parent) :
    (predictionWeakLimit hconvex maps evaluate parent y hK b U theta : X) ∈
      detectorSet hconvex maps evaluate parent y hK b U densePoints densePrefixLength :=
  Or.inr ⟨theta, rfl⟩

/-- Compactness in the original norm topology supplies exactly the compact-detector input. -/
theorem isCompact_detectorSet
    (hmaps : ∀ p, LipschitzWith 1 (maps p))
    (hevaluate : ∀ H H' (ε : ℝ),
      (∀ p, ‖(H p : X) - (H' p : X)‖ ≤ ε) →
        ‖(evaluate H : X) - (evaluate H' : X)‖ ≤ ε)
    (hK : WeaklyCompact K)
    (hdiam : ∀ a b : K, ‖(a : X) - (b : X)‖ ≤ 1)
    (b : ℕ → K) (U : Ultrafilter ℕ)
    (densePoints : ℕ → K) (densePrefixLength : ℕ) :
    IsCompact (detectorSet hconvex maps evaluate parent y hK b U densePoints densePrefixLength) :=
  (Set.finite_range (fun i : Fin densePrefixLength => (densePoints i.val : X))).isCompact.union
    (isCompact_predictionWeakLimit_range hconvex maps evaluate parent y
      hmaps hevaluate hK hdiam b U)

/-- An exact evaluator correspondence preserves every actual prediction. -/
theorem evaluatedPrediction_congr_evaluate {evaluate' : (P → K) → K}
    (heq : ∀ H, evaluate H = evaluate' H)
    (b : K) (theta : Prediction.coefficientSet parent) :
    evaluatedPrediction hconvex maps evaluate parent y b theta =
      evaluatedPrediction hconvex maps evaluate' parent y b theta :=
  heq _

/-- The chosen weak limits are preserved by equality of the actual evaluated sequences. -/
theorem predictionWeakLimit_congr_evaluate {evaluate' : (P → K) → K}
    (heq : ∀ H, evaluate H = evaluate' H)
    (hK : WeaklyCompact K) (b : ℕ → K) (U : Ultrafilter ℕ)
    (theta : Prediction.coefficientSet parent) :
    predictionWeakLimit hconvex maps evaluate parent y hK b U theta =
      predictionWeakLimit hconvex maps evaluate' parent y hK b U theta := by
  unfold predictionWeakLimit
  apply congrArg (fun q : ℕ → K => Prediction.chosenWeakLimit hK q U)
  funext j
  exact evaluatedPrediction_congr_evaluate hconvex maps evaluate parent y heq (b j) theta

end ReflexiveFixedPoints.Prediction.Prefix

end

end OAI

end

end _Consolidated_016

-- Source: OAI.Analysis.Nonexpansive.PrefixPredictionReindex
section _Consolidated_017

/-!
# Reindexing a finite prediction history

Equivalent finite candidate labels give the same residual inputs, actual
nonlinear predictions, and chosen weak limits. The coefficient domain is
transported in both directions, so the full detector sets also agree. These
identities connect a recorded finite prefix to the final ledger without
changing any map or passing a weak limit through a nonlinear operation.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Set Filter
open scoped BigOperators Topology

namespace ReflexiveFixedPoints.Prediction.Prefix

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {P I J : Type*} [DecidableEq P] [Fintype I] [Fintype J]
variable {parentI : I → P} {parentJ : J → P}

/-- Every parent-group mass is preserved under a finite equivalence of candidate labels. -/
theorem coefficientSum_pullCoeff {P I J : Type*}
    [DecidableEq P] [Fintype I] [Fintype J]
    {parentI : I → P} {parentJ : J → P} (e : I ≃ J)
    (hp : ∀ i, parentJ (e i) = parentI i) (theta : J → ℝ) (p : P) :
    Prediction.coefficientSum parentI (fun i => theta (e i)) p =
      Prediction.coefficientSum parentJ theta p := by
  unfold Prediction.coefficientSum Prediction.groupedCoefficient
  simpa only [hp] using
    (e.sum_comp (fun j => if parentJ j = p then theta j else 0))

/-- Pull back an admissible coefficient function along the candidate-label equivalence. -/
def pullCoeff (e : I ≃ J) (hp : ∀ i, parentJ (e i) = parentI i)
    (theta : Prediction.coefficientSet parentJ) : Prediction.coefficientSet parentI :=
  ⟨fun i => theta.val (e i),
    ⟨fun i => theta.property.1 (e i), fun p => by
      rw [coefficientSum_pullCoeff e hp]
      exact theta.property.2 p⟩⟩

@[simp] theorem pullCoeff_apply (e : I ≃ J)
    (hp : ∀ i, parentJ (e i) = parentI i)
    (theta : Prediction.coefficientSet parentJ) (i : I) :
    (pullCoeff e hp theta).val i = theta.val (e i) := rfl

/-- Reindexing is an equivalence of the entire admissible coefficient domains. -/
def pullCoeffEquiv (e : I ≃ J) (hp : ∀ i, parentJ (e i) = parentI i) :
    Prediction.coefficientSet parentJ ≃ Prediction.coefficientSet parentI where
  toFun := pullCoeff e hp
  invFun := pullCoeff e.symm (fun j => by simpa using (hp (e.symm j)).symm)
  left_inv theta := by
    apply Subtype.ext
    funext j
    simp only [pullCoeff_apply, Equiv.apply_symm_apply]
  right_inv theta := by
    apply Subtype.ext
    funext i
    simp only [pullCoeff_apply, Equiv.symm_apply_apply]

@[simp] theorem pullCoeffEquiv_apply (e : I ≃ J)
    (hp : ∀ i, parentJ (e i) = parentI i)
    (theta : Prediction.coefficientSet parentJ) :
    pullCoeffEquiv e hp theta = pullCoeff e hp theta := rfl

/-- The ambient residual finite sum is unchanged by reindexing every candidate. -/
theorem residualPoint_pullCoeff (e : I ≃ J)
    (hp : ∀ i, parentJ (e i) = parentI i)
    (yI : I → X) (yJ : J → X) (hy : ∀ i, yJ (e i) = yI i)
    (b : X) (theta : Prediction.coefficientSet parentJ) (p : P) :
    Prediction.residualPoint parentI yI b (pullCoeff e hp theta).val p =
      Prediction.residualPoint parentJ yJ b theta.val p := by
  unfold Prediction.residualPoint
  apply congrArg (fun s : X => b + s)
  calc
    (∑ i, Prediction.groupedCoefficient parentI (pullCoeff e hp theta).val p i • (yI i - b)) =
        ∑ i, Prediction.groupedCoefficient parentJ theta.val p (e i) • (yJ (e i) - b) := by
      apply Finset.sum_congr rfl
      intro i _
      simp only [Prediction.groupedCoefficient, pullCoeff_apply, hp, hy]
    _ = ∑ j, Prediction.groupedCoefficient parentJ theta.val p j • (yJ j - b) :=
      e.sum_comp (fun j => Prediction.groupedCoefficient parentJ theta.val p j • (yJ j - b))

section ActualOutputs

variable {K : Set X}
variable (hconvex : Convex ℝ K)
variable (maps : P → K → K) (evaluate : (P → K) → K)
variable (e : I ≃ J) (hp : ∀ i, parentJ (e i) = parentI i)
variable (yI : I → K) (yJ : J → K) (hy : ∀ i, yJ (e i) = yI i)
include e hp hy

/-- The residual inputs agree as elements of the actual norm subtype. -/
theorem residualInput_pullCoeff (b : K) (theta : Prediction.coefficientSet parentJ) (p : P) :
    residualInput hconvex parentI yI b (pullCoeff e hp theta) p =
      residualInput hconvex parentJ yJ b theta p := by
  apply Subtype.ext
  exact residualPoint_pullCoeff e hp (fun i => (yI i : X)) (fun j => (yJ j : X))
    (fun i => congrArg Subtype.val (hy i)) (b : X) theta p

/-- Nonlinear maps receive exactly equal inputs; no linearity is required. -/
theorem evaluatedPrediction_pullCoeff (b : K) (theta : Prediction.coefficientSet parentJ) :
    evaluatedPrediction hconvex maps evaluate parentI yI b (pullCoeff e hp theta) =
      evaluatedPrediction hconvex maps evaluate parentJ yJ b theta := by
  unfold evaluatedPrediction
  apply congrArg evaluate
  funext p
  apply congrArg (maps p)
  exact residualInput_pullCoeff hconvex e hp yI yJ hy b theta p

/-- Equality of the actual sequences preserves the exact compactness-selected weak limit. -/
theorem predictionWeakLimit_pullCoeff (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (theta : Prediction.coefficientSet parentJ) :
    predictionWeakLimit hconvex maps evaluate parentI yI hK b U (pullCoeff e hp theta) =
      predictionWeakLimit hconvex maps evaluate parentJ yJ hK b U theta := by
  unfold predictionWeakLimit
  apply congrArg (fun q : ℕ → K => Prediction.chosenWeakLimit hK q U)
  funext j
  exact evaluatedPrediction_pullCoeff hconvex maps evaluate e hp yI yJ hy (b j) theta

/-- Reindexing preserves the full prediction image, not merely a selected parameter. -/
theorem predictionWeakLimit_range_reindex (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) :
    Set.range (fun theta =>
      (predictionWeakLimit hconvex maps evaluate parentI yI hK b U theta : X)) =
    Set.range (fun theta =>
      (predictionWeakLimit hconvex maps evaluate parentJ yJ hK b U theta : X)) := by
  ext x
  constructor
  · rintro ⟨thetaI, rfl⟩
    obtain ⟨thetaJ, htheta⟩ := (pullCoeffEquiv e hp).surjective thetaI
    change pullCoeff e hp thetaJ = thetaI at htheta
    rw [← htheta]
    exact ⟨thetaJ, congrArg Subtype.val
      (predictionWeakLimit_pullCoeff hconvex maps evaluate e hp yI yJ hy hK b U thetaJ).symm⟩
  · rintro ⟨thetaJ, rfl⟩
    exact ⟨pullCoeff e hp thetaJ, congrArg Subtype.val
      (predictionWeakLimit_pullCoeff hconvex maps evaluate e hp yI yJ hy hK b U thetaJ)⟩

/-- The complete pre-map detector set is identical after a finite history reindexing. -/
theorem detectorSet_reindex (hK : WeaklyCompact K) (b : ℕ → K)
    (U : Ultrafilter ℕ) (densePoints : ℕ → K) (densePrefixLength : ℕ) :
    detectorSet hconvex maps evaluate parentI yI hK b U densePoints densePrefixLength =
      detectorSet hconvex maps evaluate parentJ yJ hK b U densePoints densePrefixLength := by
  unfold detectorSet
  rw [predictionWeakLimit_range_reindex hconvex maps evaluate e hp yI yJ hy hK b U]

end ActualOutputs

end ReflexiveFixedPoints.Prediction.Prefix

end

end OAI

end

end _Consolidated_017

-- Source: OAI.Analysis.Nonexpansive.SubtreeEvaluation
section _Consolidated_018

/-!
# Actual evaluation of a subtree

Evaluation between two arbitrary levels is an iteration of the same
`collapse` operation used by root evaluation. The cutoff's own maps are
not applied. Composition gives both the root factorization and the
recurrence at the top of a subtree.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

namespace TreeEvaluation

variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- The actual outputs between two levels, formed by iterating `collapse`. -/
noncomputable def subtreeOutput {i j : ℕ} (h : i ≤ j) :
    (T.Node j → K) → T.Node i → K :=
  Nat.leRec (motive := fun n _ => (T.Node n → K) → T.Node i → K)
    id (fun {n} _ f H => f (E.collapse n H)) h

@[simp] theorem subtreeOutput_refl_apply (i : ℕ) (H : T.Node i → K) :
    E.subtreeOutput (Nat.le_refl i) H = H := by
  simp only [subtreeOutput, Nat.leRec_self, id_eq]

/-- Peel off the collapse immediately above the cutoff level. -/
theorem subtreeOutput_step {i j : ℕ} (h : i ≤ j) {h' : i ≤ j + 1}
    (H : T.Node (j + 1) → K) :
    E.subtreeOutput h' H = E.subtreeOutput h (E.collapse j H) := by
  unfold subtreeOutput
  rw [Nat.leRec_succ _ _ h]

@[simp] theorem subtreeOutput_succ (i : ℕ) (H : T.Node (i + 1) → K) :
    E.subtreeOutput (Nat.le_succ i) H = E.collapse i H := by
  rw [E.subtreeOutput_step (Nat.le_refl i), E.subtreeOutput_refl_apply]

/-- Evaluating through two consecutive intervals equals their actual composite. -/
theorem subtreeOutput_comp {i j k : ℕ} (hij : i ≤ j) (hjk : j ≤ k)
    (H : T.Node k → K) :
    E.subtreeOutput hij (E.subtreeOutput hjk H) =
      E.subtreeOutput (hij.trans hjk) H := by
  induction hjk using Nat.leRec with
  | refl => simp only [E.subtreeOutput_refl_apply]
  | @le_succ_of_le k hjk ih =>
      rw [E.subtreeOutput_step hjk, E.subtreeOutput_step (hij.trans hjk)]
      exact ih (E.collapse k H)

/-- The recursive rule at the top of a subtree uses its actual child outputs. -/
theorem subtreeOutput_top_step {i j : ℕ} (h : i ≤ j) (hnext : i + 1 ≤ j)
    (H : T.Node j → K) :
    E.subtreeOutput h H = E.collapse i (E.subtreeOutput hnext H) := by
  calc
    E.subtreeOutput h H =
        E.subtreeOutput (Nat.le_succ i) (E.subtreeOutput hnext H) :=
      (E.subtreeOutput_comp (Nat.le_succ i) hnext H).symm
    _ = _ := E.subtreeOutput_succ i _

theorem subtreeOutput_top_step_apply {i j : ℕ} (h : i ≤ j) (hnext : i + 1 ≤ j)
    (H : T.Node j → K) (v : T.Node i) :
    E.subtreeOutput h H v =
      E.map i v (E.childAverage i (E.subtreeOutput hnext H) v) := by
  rw [E.subtreeOutput_top_step h hnext H]
  rfl

/-- Root evaluation factorizes through the actual outputs at every intermediate level. -/
theorem evaluate_subtreeOutput {i j : ℕ} (h : i ≤ j) (H : T.Node j → K) :
    E.evaluate j H = E.evaluate i (E.subtreeOutput h H) := by
  induction h using Nat.leRec with
  | refl => simp only [E.subtreeOutput_refl_apply]
  | @le_succ_of_le j h ih =>
      rw [E.evaluate_succ, E.subtreeOutput_step h]
      exact ih (E.collapse j H)

@[simp] theorem subtreeOutput_zero_root (j : ℕ) (H : T.Node j → K) :
    E.subtreeOutput (Nat.zero_le j) H T.root = E.evaluate j H := by
  simpa only [E.evaluate_zero] using (E.evaluate_subtreeOutput (Nat.zero_le j) H).symm

/-- The inequality-indexed and distance-indexed implementations coincide. -/
theorem subtreeOutput_eq_evaluateFrom (i d : ℕ) (H : T.Node (i + d) → K) :
    E.subtreeOutput (Nat.le_add_right i d) H = E.evaluateFrom i d H := by
  induction d with
  | zero => simp only [Nat.add_zero, E.subtreeOutput_refl_apply, E.evaluateFrom_zero]
  | succ d ih =>
      rw [E.subtreeOutput_step (Nat.le_add_right i d), E.evaluateFrom_succ]
      exact ih (E.collapse (i + d) H)

/-- A child average depends only on the children belonging to that parent. -/
theorem childAverage_congr (k : ℕ) (H H' : T.Node (k + 1) → K)
    (p : T.Node k) (heq : ∀ c, T.parent k c = p → H c = H' c) :
    E.childAverage k H p = E.childAverage k H' p := by
  apply Subtype.ext
  simp only [E.childAverage_val]
  apply Finset.sum_congr rfl
  intro c hc
  rw [heq c (Finset.mem_filter.mp hc).2]

/-- The nonlinear parent map preserves equality of its actual child input. -/
theorem collapse_congr (k : ℕ) (H H' : T.Node (k + 1) → K)
    (p : T.Node k) (heq : ∀ c, T.parent k c = p → H c = H' c) :
    E.collapse k H p = E.collapse k H' p := by
  unfold collapse
  rw [E.childAverage_congr k H H' p heq]

/-- A subtree output depends only on the cutoff values below that node. -/
theorem subtreeOutput_congr {i j : ℕ} (h : i ≤ j) :
    ∀ (H H' : T.Node j → K) (v : T.Node i),
      (∀ s, T.ancestorLE h s = v → H s = H' s) →
      E.subtreeOutput h H v = E.subtreeOutput h H' v := by
  induction h using Nat.leRec with
  | refl =>
      intro H H' v heq
      simpa only [E.subtreeOutput_refl_apply] using heq v (by simp)
  | @le_succ_of_le j h ih =>
      intro H H' v heq
      rw [E.subtreeOutput_step h, E.subtreeOutput_step h]
      apply ih (E.collapse j H) (E.collapse j H') v
      intro p hp
      apply E.collapse_congr j H H' p
      intro c hc
      apply heq c
      rw [T.ancestorLE_step_apply h, hc]
      exact hp

theorem subtreeOutput_congr_of_descendants {i j : ℕ} (h : i ≤ j)
    (H H' : T.Node j → K) (v : T.Node i)
    (heq : ∀ s ∈ T.descendants h v, H s = H' s) :
    E.subtreeOutput h H v = E.subtreeOutput h H' v := by
  apply E.subtreeOutput_congr h H H' v
  intro s hs
  exact heq s ((T.mem_descendants h v s).2 hs)

end TreeEvaluation
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_018

-- Source: OAI.Analysis.Nonexpansive.SubtreeErrors
section _Consolidated_019

/-!
Errors of the actual nonlinear subtree evaluation.

An untouched subtree is compared to its map applied to the anchor. The proof
uses the actual collapse rule and child-average estimates at each internal
level. The local version follows from equality on descendant leaves.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints
namespace TreeEvaluation

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- Averaging a constant child assignment returns the same actual point. -/
@[simp] theorem childAverage_const (k : ℕ) (b : K) (p : T.Node k) :
    E.childAverage k (fun _ => b) p = b := by
  apply Subtype.ext
  rw [E.childAverage_val, ← Finset.sum_smul, W.weight_sum, one_smul]

/-- Each assigned map is nonexpansive in the original ambient norm. -/
theorem map_norm_sub_le (k : ℕ) (p : T.Node k) (a b : K) :
    ‖(E.map k p a : X) - E.map k p b‖ ≤ ‖(a : X) - b‖ := by
  simpa only [Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
    using (E.nonexpansive k p).dist_le_mul a b

/-- One actual collapse transmits a constant up to the node's displacement. -/
theorem collapse_norm_sub_point_le (k : ℕ) (H : T.Node (k + 1) → K)
    (b : K) (p : T.Node k) :
    ‖(E.collapse k H p : X) - b‖ ≤
      (∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
        W.weight k c * ‖(H c : X) - b‖) + ‖(E.map k p b : X) - b‖ := by
  have hcompare : ‖(E.collapse k H p : X) - E.map k p b‖ ≤
      ∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
        W.weight k c * ‖(H c : X) - b‖ := by
    simpa only [collapse, E.childAverage_const] using
      E.collapse_norm_sub_le k H (fun _ => b) p
  calc
    ‖(E.collapse k H p : X) - b‖ ≤
        ‖(E.collapse k H p : X) - E.map k p b‖ +
          ‖(E.map k p b : X) - b‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
    _ ≤ _ := add_le_add_left hcompare _

/-- Compare an actual parent output to the parent's prescribed anchor label. -/
theorem collapse_norm_sub_label_le (k : ℕ) (H : T.Node (k + 1) → K)
    (x : K) (p : T.Node k) :
    ‖(E.collapse k H p : X) - E.map k p x‖ ≤
      (∑ c ∈ Finset.univ.filter (fun c => T.parent k c = p),
        W.weight k c * ‖(H c : X) - E.map (k + 1) c x‖) +
      ‖(E.childAverage k (fun c => E.map (k + 1) c x) p : X) - x‖ := by
  calc
    ‖(E.collapse k H p : X) - E.map k p x‖ ≤
        ‖(E.collapse k H p : X) -
          E.collapse k (fun c => E.map (k + 1) c x) p‖ +
        ‖(E.collapse k (fun c => E.map (k + 1) c x) p : X) -
          E.map k p x‖ := norm_sub_le_norm_sub_add_norm_sub _ _ _
    _ ≤ _ := add_le_add
      (E.collapse_norm_sub_le k H (fun c => E.map (k + 1) c x) p)
      (E.map_norm_sub_le k p
        (E.childAverage k (fun c => E.map (k + 1) c x) p) x)

/-- The canonical untouched subtree incurs the sum of its finite level errors. -/
theorem subtreeOutput_labels_norm_sub_le (x : K) (τ : ℕ → ℝ) {N : ℕ}
    (haverage : ∀ k, k < N → ∀ p : T.Node k,
      ‖(E.childAverage k (fun c => E.map (k + 1) c x) p : X) - x‖ ≤ τ k)
    {k : ℕ} (h : k ≤ N) (v : T.Node k) :
    ‖(E.subtreeOutput h (fun s => E.map N s x) v : X) - E.map k v x‖ ≤
      ∑ d ∈ Finset.Ico k N, τ d := by
  classical
  induction h using Nat.decreasingInduction with
  | self => simp only [subtreeOutput_refl_apply, sub_self, norm_zero, Std.le_refl,
      Finset.Ico_eq_empty_of_le, Finset.sum_empty]
  | of_succ k hk ih =>
      rw [E.subtreeOutput_top_step (Nat.le_of_lt hk) hk]
      calc
        ‖(E.collapse k (E.subtreeOutput hk (fun s => E.map N s x)) v : X) -
            E.map k v x‖ ≤
            (∑ c ∈ Finset.univ.filter (fun c => T.parent k c = v),
              W.weight k c *
                ‖(E.subtreeOutput hk (fun s => E.map N s x) c : X) -
                  E.map (k + 1) c x‖) + τ k :=
          (E.collapse_norm_sub_label_le k
            (E.subtreeOutput hk (fun s => E.map N s x)) x v).trans
            (add_le_add_right (haverage k hk v) _)
        _ ≤ (∑ c ∈ Finset.univ.filter (fun c => T.parent k c = v),
              W.weight k c * (∑ d ∈ Finset.Ico (k + 1) N, τ d)) + τ k := by
          apply add_le_add_left
          apply Finset.sum_le_sum
          intro c _
          exact mul_le_mul_of_nonneg_left (ih c) (W.weight_nonneg k c)
        _ = (∑ d ∈ Finset.Ico (k + 1) N, τ d) + τ k := by
          rw [← Finset.sum_mul, W.weight_sum, one_mul]
        _ = ∑ d ∈ Finset.Ico k N, τ d := by
          rw [Finset.sum_eq_sum_Ico_succ_bot hk τ]
          exact add_comm _ _

/-- Only descendant leaves need be untouched; all other leaf states are arbitrary. -/
theorem subtreeOutput_untouched_norm_sub_le (x : K) (τ : ℕ → ℝ) {N : ℕ}
    (haverage : ∀ k, k < N → ∀ p : T.Node k,
      ‖(E.childAverage k (fun c => E.map (k + 1) c x) p : X) - x‖ ≤ τ k)
    {k : ℕ} (h : k ≤ N) (H : T.Node N → K) (v : T.Node k)
    (huntouched : ∀ s, T.ancestorLE h s = v → H s = E.map N s x) :
    ‖(E.subtreeOutput h H v : X) - E.map k v x‖ ≤
      ∑ d ∈ Finset.Ico k N, τ d := by
  rw [E.subtreeOutput_congr h H (fun s => E.map N s x) v huntouched]
  exact E.subtreeOutput_labels_norm_sub_le x τ haverage h v

end TreeEvaluation
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_019

-- Source: OAI.Analysis.Nonexpansive.BlockBefore
section _Consolidated_020

/-!
# The actual root output before switching a descendant block

We follow one node through the recursive nonlinear evaluation.  The other
child outputs contribute at most their total weight because they lie in a
set of diameter at most one.  The error along the chosen path is the actual
displacement of its ancestor maps at the comparison point.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

/-- Separate one term of a normalized weighted sum.  Only the other terms
need to be bounded by one. -/
theorem weighted_focus_sum_le {ι : Type*} (s : Finset ι) (w D : ι → ℝ)
    (v : ι) (hv : v ∈ s)
    (hw : ∀ i ∈ s, 0 ≤ w i) (hsum : ∑ i ∈ s, w i = 1)
    (hD : ∀ i ∈ s, i ≠ v → D i ≤ 1) :
    (∑ i ∈ s, w i * D i) ≤ w v * D v + (1 - w v) := by
  classical
  have hmass : (∑ i ∈ s.erase v, w i) + w v = 1 := by
    simpa only [hsum] using Finset.sum_erase_add s w hv
  have hoff : (∑ i ∈ s.erase v, w i * D i) ≤ ∑ i ∈ s.erase v, w i := by
    apply Finset.sum_le_sum
    intro i hi
    have his := (Finset.mem_erase.mp hi).2
    have hiv := (Finset.mem_erase.mp hi).1
    simpa only [mul_one] using mul_le_mul_of_nonneg_left (hD i his hiv) (hw i his)
  have hsplit := Finset.sum_erase_add s (fun i => w i * D i) hv
  linarith

namespace TreeEvaluation

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- Sum the actual displacement at the proper ancestors of the selected node. -/
def pathDisplacement : (k : ℕ) → T.Node k → K → ℝ
  | 0, _, _ => 0
  | k + 1, v, z => pathDisplacement k (T.parent k v) z +
      ‖(E.map k (T.parent k v) z : X) - z‖

@[simp] theorem pathDisplacement_zero (v : T.Node 0) (z : K) :
    E.pathDisplacement 0 v z = 0 := rfl

@[simp] theorem pathDisplacement_succ (k : ℕ) (v : T.Node (k + 1)) (z : K) :
    E.pathDisplacement (k + 1) v z = E.pathDisplacement k (T.parent k v) z +
      ‖(E.map k (T.parent k v) z : X) - z‖ := rfl

/-- The same ancestor displacements weighted by their actual root path mass. -/
def weightedPathDisplacement : (k : ℕ) → T.Node k → K → ℝ
  | 0, _, _ => 0
  | k + 1, v, z => weightedPathDisplacement k (T.parent k v) z +
      W.pathWeight k (T.parent k v) * ‖(E.map k (T.parent k v) z : X) - z‖

@[simp] theorem weightedPathDisplacement_zero (v : T.Node 0) (z : K) :
    E.weightedPathDisplacement 0 v z = 0 := rfl

@[simp] theorem weightedPathDisplacement_succ (k : ℕ) (v : T.Node (k + 1)) (z : K) :
    E.weightedPathDisplacement (k + 1) v z =
      E.weightedPathDisplacement k (T.parent k v) z +
        W.pathWeight k (T.parent k v) * ‖(E.map k (T.parent k v) z : X) - z‖ := rfl

theorem pathDisplacement_nonneg (k : ℕ) (v : T.Node k) (z : K) :
    0 ≤ E.pathDisplacement k v z := by
  induction k with
  | zero => exact le_refl 0
  | succ k ih => exact add_nonneg (ih (T.parent k v)) (norm_nonneg _)

theorem weightedPathDisplacement_nonneg (k : ℕ) (v : T.Node k) (z : K) :
    0 ≤ E.weightedPathDisplacement k v z := by
  induction k with
  | zero => exact le_refl 0
  | succ k ih =>
      exact add_nonneg (ih (T.parent k v))
        (mul_nonneg (W.pathWeight_nonneg k _) (norm_nonneg _))

/-- Dropping path weights can only increase this sum of nonnegative errors. -/
theorem weightedPathDisplacement_le_pathDisplacement (k : ℕ) (v : T.Node k) (z : K) :
    E.weightedPathDisplacement k v z ≤ E.pathDisplacement k v z := by
  induction k with
  | zero => exact le_refl 0
  | succ k ih =>
      apply add_le_add (ih (T.parent k v))
      simpa only [one_mul] using
        mul_le_mul_of_nonneg_right (W.pathWeight_le_one k (T.parent k v))
          (norm_nonneg ((E.map k (T.parent k v) z : X) - z))

/-- Focus one actual child while bounding all off-path child outputs by the
diameter of the set.  The node map is used only through nonexpansiveness. -/
theorem collapse_focus_norm_sub_le
    (hdiam : ∀ a b : K, ‖(a : X) - b‖ ≤ 1)
    (k : ℕ) (H : T.Node (k + 1) → K) (v : T.Node (k + 1)) (z : K) :
    ‖(E.collapse k H (T.parent k v) : X) - z‖ ≤
      W.weight k v * ‖(H v : X) - z‖ + (1 - W.weight k v) +
        ‖(E.map k (T.parent k v) z : X) - z‖ := by
  classical
  have hsum := weighted_focus_sum_le
    (Finset.univ.filter (fun c => T.parent k c = T.parent k v))
    (W.weight k) (fun c => ‖(H c : X) - z‖) v (by simp)
    (fun c _ => W.weight_nonneg k c) (W.weight_sum k (T.parent k v))
    (fun c _ _ => hdiam (H c) z)
  exact (E.collapse_norm_sub_point_le k H z (T.parent k v)).trans
    (add_le_add_left hsum _)

/-- Follow one selected cutoff value through the actual nonlinear evaluation.
No affinity or positive lower bound on path weights is used. -/
theorem evaluate_focus_norm_sub_le
    (hdiam : ∀ a b : K, ‖(a : X) - b‖ ≤ 1)
    (k : ℕ) (H : T.Node k → K) (v : T.Node k) (z : K) :
    ‖(E.evaluate k H : X) - z‖ ≤
      W.pathWeight k v * ‖(H v : X) - z‖ + (1 - W.pathWeight k v) +
        E.weightedPathDisplacement k v z := by
  induction k with
  | zero => simp only [evaluate, T.eq_root v, WeightedTree.pathWeight_zero, one_mul, sub_self,
      add_zero, weightedPathDisplacement, Std.le_refl]
  | succ k ih =>
      have hstep := E.collapse_focus_norm_sub_le hdiam k H v z
      calc
        ‖(E.evaluate (k + 1) H : X) - z‖ ≤
            W.pathWeight k (T.parent k v) *
              ‖(E.collapse k H (T.parent k v) : X) - z‖ +
              (1 - W.pathWeight k (T.parent k v)) +
                E.weightedPathDisplacement k (T.parent k v) z :=
          ih (E.collapse k H) (T.parent k v)
        _ ≤ W.pathWeight k (T.parent k v) *
              (W.weight k v * ‖(H v : X) - z‖ + (1 - W.weight k v) +
                ‖(E.map k (T.parent k v) z : X) - z‖) +
              (1 - W.pathWeight k (T.parent k v)) +
                E.weightedPathDisplacement k (T.parent k v) z :=
          add_le_add_left (add_le_add_left
            (mul_le_mul_of_nonneg_left hstep (W.pathWeight_nonneg k _)) _) _
        _ = W.pathWeight (k + 1) v * ‖(H v : X) - z‖ +
              (1 - W.pathWeight (k + 1) v) +
                E.weightedPathDisplacement (k + 1) v z := by
          rw [W.pathWeight_succ, E.weightedPathDisplacement_succ]
          ring

/-- The before-block root bound from the actual focused cutoff error and the
actual unweighted ancestor displacement budget. -/
theorem before_block_bound
    (hdiam : ∀ a b : K, ‖(a : X) - b‖ ≤ 1)
    (k : ℕ) (H : T.Node k → K) (v : T.Node k) (z : K) {e : ℝ}
    (hfocused : ‖(H v : X) - z‖ ≤ e)
    (hpath : E.pathDisplacement k v z ≤ e) :
    ‖(E.evaluate k H : X) - z‖ ≤ 1 - W.pathWeight k v + 2 * e := by
  have he : 0 ≤ e := (norm_nonneg _).trans hfocused
  have hterm : W.pathWeight k v * ‖(H v : X) - z‖ ≤ e := by
    calc
      W.pathWeight k v * ‖(H v : X) - z‖ ≤ W.pathWeight k v * e :=
        mul_le_mul_of_nonneg_left hfocused (W.pathWeight_nonneg k v)
      _ ≤ 1 * e := mul_le_mul_of_nonneg_right (W.pathWeight_le_one k v) he
      _ = e := one_mul e
  have herr : E.weightedPathDisplacement k v z ≤ e :=
    (E.weightedPathDisplacement_le_pathDisplacement k v z).trans hpath
  have hfocus := E.evaluate_focus_norm_sub_le hdiam k H v z
  linarith

end TreeEvaluation
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_020

-- Source: OAI.Analysis.Nonexpansive.SwitchingStates
section _Consolidated_021

/-!
# Actual root states during right-to-left switching

At cutoff `t`, the leaves with index strictly below `t` retain their labels;
all other leaves have the common terminal value.  Decreasing `t` by one is one
actual switch.  Every increment below is a difference of these evaluated root
states, so finite telescoping never assumes that a node map is linear.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints
namespace TreeEvaluation

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- The actual leaf assignment after every leaf at or to the right of the
cutoff has switched. -/
def switchLeaves (_E : TreeEvaluation W K) (N : ℕ) (y : T.Node N → K)
    (b : K) (t : ℕ) : T.Node N → K :=
  fun s => if s.val < t then y s else b

/-- One fully evaluated actual root state of the switching experiment. -/
noncomputable def switchRoot (N : ℕ) (y : T.Node N → K) (b : K) (t : ℕ) : K :=
  E.evaluate N (E.switchLeaves N y b t)

@[simp] theorem switchLeaves_zero (N : ℕ) (y : T.Node N → K) (b : K) :
    E.switchLeaves N y b 0 = fun _ => b := by
  funext s
  simp only [switchLeaves, not_lt_zero, ↓reduceIte]

@[simp] theorem switchLeaves_full (N : ℕ) (y : T.Node N → K) (b : K) :
    E.switchLeaves N y b (T.size N) = y := by
  funext s
  simp only [switchLeaves, s.isLt, ↓reduceIte]

/-- Two consecutive cutoff states differ only at the leaf being switched. -/
theorem switchLeaves_succ_eq_of_ne (N : ℕ) (y : T.Node N → K) (b : K)
    (s w : T.Node N) (hws : w ≠ s) :
    E.switchLeaves N y b (s.val + 1) w = E.switchLeaves N y b s.val w := by
  have hv : w.val ≠ s.val := fun h => hws (Fin.ext h)
  have hc : (w.val < s.val + 1) ↔ (w.val < s.val) := by omega
  simp only [switchLeaves, hc]

/-- The root increment of one leaf has its actual path weight as its norm
bound. -/
theorem switchRoot_single_norm_le (N : ℕ) (y : T.Node N → K) (b : K)
    (s : T.Node N) :
    ‖(E.switchRoot N y b (s.val + 1) : X) - E.switchRoot N y b s.val‖ ≤
      W.pathWeight N s * ‖(y s : X) - b‖ := by
  have h := E.evaluate_norm_sub_le_single N
    (E.switchLeaves N y b (s.val + 1)) (E.switchLeaves N y b s.val) s
    (fun w hw => E.switchLeaves_succ_eq_of_ne N y b s w hw)
  simpa only [switchRoot, switchLeaves, Nat.lt_succ_self, ite_true,
    lt_self_iff_false, ite_false] using h

/-- Diameter one bounds the actual single-leaf root increment by its weight. -/
theorem switchRoot_single_norm_le_weight (N : ℕ) (y : T.Node N → K) (b : K)
    (hdiam : ∀ a c : K, ‖(a : X) - c‖ ≤ 1) (s : T.Node N) :
    ‖(E.switchRoot N y b (s.val + 1) : X) - E.switchRoot N y b s.val‖ ≤
      W.pathWeight N s := by
  refine (E.switchRoot_single_norm_le N y b s).trans ?_
  simpa only [mul_one] using
    mul_le_mul_of_nonneg_left (hdiam (y s) b) (le_of_lt (W.pathWeight_pos N s))

/-- The normalized difference associated to a single actual leaf switch. -/
noncomputable def switchVector (N : ℕ) (y : T.Node N → K) (b : K)
    (s : T.Node N) : X :=
  (W.pathWeight N s)⁻¹ •
    ((E.switchRoot N y b (s.val + 1) : X) - E.switchRoot N y b s.val)

/-- The actual normalized switch vector lies in the whole unit ball of any
subspace containing all differences of points in K. -/
theorem switchVector_mem_norm_reconstruct (N : ℕ) (y : T.Node N → K) (b : K)
    (Y : Submodule ℝ X) (hY : ∀ a c : K, (a : X) - c ∈ Y)
    (hdiam : ∀ a c : K, ‖(a : X) - c‖ ≤ 1) (s : T.Node N) :
    E.switchVector N y b s ∈ Y ∧ ‖E.switchVector N y b s‖ ≤ 1 ∧
      W.pathWeight N s • E.switchVector N y b s =
        (E.switchRoot N y b (s.val + 1) : X) - E.switchRoot N y b s.val := by
  exact normalized_switch_difference Y
    (E.switchRoot N y b (s.val + 1)) (E.switchRoot N y b s.val)
    (W.pathWeight N s) (W.pathWeight_pos N s)
    (hY _ _) (E.switchRoot_single_norm_le_weight N y b hdiam s)

/-- Consecutive actual root outputs telescope over a half-open interval.
No node map is moved through the sum. -/
theorem switchRoot_interval_telescope (N : ℕ) (y : T.Node N → K) (b : K)
    {lo hi : ℕ} (h : lo ≤ hi) :
    (∑ i ∈ Finset.Ico lo hi,
      ((E.switchRoot N y b (i + 1) : X) - E.switchRoot N y b i)) =
        (E.switchRoot N y b hi : X) - E.switchRoot N y b lo := by
  exact Finset.sum_Ico_sub (fun i => (E.switchRoot N y b i : X)) h

end TreeEvaluation
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_021

-- Source: OAI.Analysis.Nonexpansive.SwitchingBlocks
section _Consolidated_022

/-!
# Actual whole-block switches and their vector telescope

The ordered descendant interval determines the actual before/after root states.
All leaf increments come from the same cutoff experiment.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

namespace OrderedTree

/-- Reindex a sum over an actual descendant fiber by its consecutive natural
interval. -/
theorem sum_descendants_eq_Ico (T : OrderedTree)
    {k N : ℕ} (h : k ≤ N) (v : T.Node k)
    {A : Type*} [AddCommMonoid A] (f : ℕ → A) :
    (∑ s ∈ T.descendants h v, f s.val) =
      ∑ i ∈ Finset.Ico (T.descendantLo h v) (T.descendantHi h v), f i := by
  classical
  apply Finset.sum_bij (fun s _ => s.val)
  · intro s hs
    exact Finset.mem_Ico.mpr
      ((T.ancestorLE_eq_iff_interval h v s).mp ((T.mem_descendants h v s).mp hs))
  · intro s hs t ht hst
    exact Fin.ext hst
  · intro i hi
    have hi' := Finset.mem_Ico.mp hi
    have him : i < T.size N := lt_of_lt_of_le hi'.2 (T.descendantHi_le_size h v)
    refine ⟨⟨i, him⟩, ?_, rfl⟩
    apply (T.mem_descendants h v _).mpr
    exact (T.ancestorLE_eq_iff_interval h v _).mpr hi'
  · intro s hs
    rfl

end OrderedTree

namespace TreeEvaluation

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- The actual root just before the entire descendant block switches. -/
noncomputable def beforeBlock {k N : ℕ} (h : k ≤ N)
    (y : T.Node N → K) (b : K) (v : T.Node k) : K :=
  E.switchRoot N y b (T.descendantHi h v)

/-- The actual root just after the entire descendant block switches. -/
noncomputable def afterBlock {k N : ℕ} (h : k ≤ N)
    (y : T.Node N → K) (b : K) (v : T.Node k) : K :=
  E.switchRoot N y b (T.descendantLo h v)

/-- At the before-block cutoff, a leaf is unchanged exactly when its depth-k
ancestor is at or to the left of the block's node. -/
theorem switchLeaves_beforeBlock {k N : ℕ} (h : k ≤ N)
    (y : T.Node N → K) (b : K) (v : T.Node k) (s : T.Node N) :
    E.switchLeaves N y b (T.descendantHi h v) s =
      if T.ancestorLE h s ≤ v then y s else b := by
  simp only [switchLeaves, T.lt_descendantHi_iff_ancestorLE_le h v s]

/-- At the after-block cutoff, a leaf is unchanged exactly when its depth-k
ancestor is strictly to the left of the block's node. -/
theorem switchLeaves_afterBlock {k N : ℕ} (h : k ≤ N)
    (y : T.Node N → K) (b : K) (v : T.Node k) (s : T.Node N) :
    E.switchLeaves N y b (T.descendantLo h v) s =
      if T.ancestorLE h s < v then y s else b := by
  simp only [switchLeaves, T.lt_descendantLo_iff_ancestorLE_lt h v s]

/-- A node's own descendants are all unchanged immediately before its block. -/
theorem switchLeaves_beforeBlock_of_descendant {k N : ℕ} (h : k ≤ N)
    (y : T.Node N → K) (b : K) (v : T.Node k) (s : T.Node N)
    (hs : T.ancestorLE h s = v) :
    E.switchLeaves N y b (T.descendantHi h v) s = y s := by
  rw [E.switchLeaves_beforeBlock h y b v s, hs, ite_eq_left le_rfl]

/-- Multiplying the actual normalized increment by its positive path weight
recovers exactly the actual before-minus-after single-leaf difference. -/
theorem pathWeight_smul_switchVector (N : ℕ) (y : T.Node N → K) (b : K)
    (s : T.Node N) :
    W.pathWeight N s • E.switchVector N y b s =
      (E.switchRoot N y b (s.val + 1) : X) - E.switchRoot N y b s.val := by
  rw [switchVector, smul_smul, mul_inv_cancel₀ (ne_of_gt (W.pathWeight_pos N s)),
    one_smul]

/-- The sum of the actual normalized leaf increments over a descendant block
is exactly its actual before-minus-after root difference. -/
theorem switchVector_block_telescope {k N : ℕ} (h : k ≤ N)
    (y : T.Node N → K) (b : K) (v : T.Node k) :
    (∑ s ∈ T.descendants h v, W.pathWeight N s • E.switchVector N y b s) =
      (E.beforeBlock h y b v : X) - E.afterBlock h y b v := by
  calc
    (∑ s ∈ T.descendants h v, W.pathWeight N s • E.switchVector N y b s) =
        ∑ s ∈ T.descendants h v,
          ((E.switchRoot N y b (s.val + 1) : X) - E.switchRoot N y b s.val) := by
      apply Finset.sum_congr rfl
      intro s hs
      exact E.pathWeight_smul_switchVector N y b s
    _ = ∑ i ∈ Finset.Ico (T.descendantLo h v) (T.descendantHi h v),
          ((E.switchRoot N y b (i + 1) : X) - E.switchRoot N y b i) :=
      T.sum_descendants_eq_Ico h v
        (fun i => (E.switchRoot N y b (i + 1) : X) - E.switchRoot N y b i)
    _ = (E.beforeBlock h y b v : X) - E.afterBlock h y b v :=
      E.switchRoot_interval_telescope N y b (le_of_lt (T.descendantLo_lt_hi h v))

end TreeEvaluation
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_022

-- Source: OAI.Analysis.Nonexpansive.FiniteWitness
section _Consolidated_023

/-!
# A common path witness from actual block detection

Every vector in this finite argument is the normalized increment of the same
actual right-to-left switching experiment.  The construction of the terminal
point and the proof of block detection are supplied by the later tree-data
integration; they are not assumptions of the final fixed-point theorem.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

namespace OrderedTree

/-- All nonroot nodes in a finite truncation, with their actual finite levels. -/
abbrev TruncationNode (T : OrderedTree) (N : ℕ) :=
  Σ k : Fin N, T.Node (k.val + 1)

namespace TruncationNode

variable {T : OrderedTree} {N : ℕ}

theorem levelBound (v : T.TruncationNode N) : v.1.val + 1 ≤ N :=
  Nat.succ_le_of_lt v.1.isLt

end TruncationNode
end OrderedTree

namespace TreeEvaluation

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- Actual before/after block detection yields one leaf whose own normalized
root increment is detected at every nonroot point of its ancestor path.
There is no lower bound on the positive path weights. -/
theorem finite_witness_of_block_detection
    (N : ℕ) (y : T.Node N → K) (b : K)
    (Y : Submodule ℝ X) (hY : ∀ a c : K, (a : X) - c ∈ Y)
    (hdiam : ∀ a c : K, ‖(a : X) - c‖ ≤ 1)
    (f : (k : ℕ) → T.Node k → X →L[ℝ] ℝ)
    (hf : ∀ k v, ‖f k v‖ ≤ 1)
    (e : T.TruncationNode N → ℝ)
    (he : (∑ v, e v) ≤ (1 : ℝ) / 128)
    (hblock : ∀ v : T.TruncationNode N,
      W.pathWeight (v.1.val + 1) v.2 - 5 * e v ≤
        f (v.1.val + 1) v.2
          ((E.beforeBlock v.levelBound y b v.2 : X) -
            E.afterBlock v.levelBound y b v.2)) :
    ∃ s : T.Node N,
      E.switchVector N y b s ∈ Y ∧ ‖E.switchVector N y b s‖ ≤ 1 ∧
        ∀ i (hi : i ≤ N), 0 < i →
          (1 : ℝ) / 2 ≤ f i (T.ancestorLE hi s) (E.switchVector N y b s) := by
  classical
  let R : T.TruncationNode N → T.Node N → Prop :=
    fun v s => T.ancestorLE v.levelBound s = v.2
  let a : T.TruncationNode N → T.Node N → ℝ :=
    fun v s => f (v.1.val + 1) v.2 (E.switchVector N y b s)
  have hvector (s : T.Node N) :=
    E.switchVector_mem_norm_reconstruct N y b Y hY hdiam s
  have ha : ∀ v s, R v s → a v s ≤ 1 := by
    intro v s hrs
    exact functional_apply_le_one (f (v.1.val + 1) v.2)
      (hf _ _) (E.switchVector N y b s) (hvector s).2.1
  have hrow : ∀ v : T.TruncationNode N,
      (∑ s, if R v s then W.pathWeight N s * (1 - a v s) else 0) ≤ 5 * e v := by
    intro v
    have hv := block_deficit_of_detection
      (T.descendants v.levelBound v.2) (W.pathWeight N) (E.switchVector N y b)
      (f (v.1.val + 1) v.2).toLinearMap
      (E.beforeBlock v.levelBound y b v.2) (E.afterBlock v.levelBound y b v.2)
      (W.pathWeight (v.1.val + 1) v.2) (e v)
      (W.descendant_sum_pathWeight v.levelBound v.2)
      (E.switchVector_block_telescope v.levelBound y b v.2) (hblock v)
    simpa only [OrderedTree.descendants, Finset.sum_filter, R, a,
      ContinuousLinearMap.coe_coe] using hv
  obtain ⟨_, _, s, _, hgood⟩ := finite_weighted_deficit R (W.pathWeight N) e a
    (W.pathWeight_nonneg N) (W.sum_pathWeight N) ha hrow he
  refine ⟨s, (hvector s).1, (hvector s).2.1, ?_⟩
  intro i hi hipos
  cases i with
  | zero => omega
  | succ k =>
      have hk : k < N := Nat.lt_of_succ_le hi
      let v : T.TruncationNode N := ⟨⟨k, hk⟩, T.ancestorLE hi s⟩
      have hv : R v s := rfl
      exact le_of_lt (hgood v hv)

end TreeEvaluation
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_023

-- Source: OAI.Analysis.Nonexpansive.TransmittedSubtreeErrors
section _Consolidated_024

/-!
# Error transmitted from constant terminal values

Every map displacement is counted at its actual node, with its actual path
weight.  The proof follows the concrete finite evaluator.  No positive
uniform lower bound on the weights and no affine property of the node maps
is needed.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

namespace TreeEvaluation

variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- Regroup the weighted children of the descendants at one level. -/
theorem sum_descendant_weighted_children {k n : ℕ} (h : k ≤ n)
    (v : T.Node k) (f : T.Node (n + 1) → ℝ) :
    (∑ p ∈ T.descendants h v, W.pathWeight n p *
      (∑ c ∈ Finset.univ.filter (fun c => T.parent n c = p), W.weight n c * f c)) =
      ∑ c ∈ T.descendants (Nat.le_succ_of_le h) v, W.pathWeight (n + 1) c * f c := by
  classical
  calc
    _ = ∑ p, (if T.ancestorLE h p = v then W.pathWeight n p else 0) *
        (∑ c ∈ Finset.univ.filter (fun c => T.parent n c = p), W.weight n c * f c) := by
      simp only [OrderedTree.descendants, Finset.sum_filter, ite_mul, zero_mul]
    _ = ∑ c, (if T.ancestorLE h (T.parent n c) = v then
        W.pathWeight n (T.parent n c) else 0) * (W.weight n c * f c) :=
      sum_fiber_mul (T.parent n)
        (fun p => if T.ancestorLE h p = v then W.pathWeight n p else 0)
        (fun c => W.weight n c * f c)
    _ = _ := by
      simp only [OrderedTree.descendants, Finset.sum_filter,
        T.ancestorLE_step_apply h, WeightedTree.pathWeight_succ,
        ite_mul, zero_mul, mul_assoc]

/-- The actual path weight times subtree sensitivity is bounded by the
weighted cutoff errors on that subtree's own descendants. -/
theorem subtreeOutput_scaled_norm_sub_le {k N : ℕ} (h : k ≤ N) :
    ∀ (H H' : T.Node N → K) (v : T.Node k),
      W.pathWeight k v *
          ‖(E.subtreeOutput h H v : X) - E.subtreeOutput h H' v‖ ≤
        ∑ s ∈ T.descendants h v, W.pathWeight N s * ‖(H s : X) - H' s‖ := by
  classical
  induction h using Nat.leRec with
  | refl =>
      intro H H' v
      have hdesc : T.descendants (Nat.le_refl k) v = {v} := by
        ext s
        simp only [T.mem_descendants, T.ancestorLE_refl_apply, Finset.mem_singleton]
      simpa only [E.subtreeOutput_refl_apply, hdesc, Finset.sum_singleton] using
        (le_refl (W.pathWeight k v * ‖(H v : X) - H' v‖))
  | @le_succ_of_le N h ih =>
      intro H H' v
      rw [E.subtreeOutput_step h, E.subtreeOutput_step h]
      calc
        _ ≤ ∑ p ∈ T.descendants h v, W.pathWeight N p *
            ‖(E.collapse N H p : X) - E.collapse N H' p‖ :=
          ih (E.collapse N H) (E.collapse N H') v
        _ ≤ ∑ p ∈ T.descendants h v, W.pathWeight N p *
            (∑ c ∈ Finset.univ.filter (fun c => T.parent N c = p),
              W.weight N c * ‖(H c : X) - H' c‖) := by
          apply Finset.sum_le_sum
          intro p hp
          exact mul_le_mul_of_nonneg_left (E.collapse_norm_sub_le N H H' p)
            (W.pathWeight_nonneg N p)
        _ = _ := sum_descendant_weighted_children (W := W) h v
          (fun c => ‖(H c : X) - H' c‖)

/-- The unweighted displacement of all maps strictly above terminal depth. -/
noncomputable def terminalDefect (N : ℕ) (b : K) : ℝ :=
  ∑ d ∈ Finset.range N, ∑ v : T.Node d, ‖(E.map d v b : X) - b‖

/-- Weighted map displacement on one level below a specified ancestor.
Levels before the ancestor contribute zero. -/
noncomputable def descendantLevelDefect {k : ℕ} (v : T.Node k) (b : K)
    (d : ℕ) : ℝ := by
  classical
  exact if hd : k ≤ d then
    ∑ s ∈ T.descendants hd v, W.pathWeight d s * ‖(E.map d s b : X) - b‖
  else 0

/-- The exact finite weighted sum over internal descendants of a node. -/
noncomputable def internalDescendantDefect {k : ℕ} (N : ℕ) (b : K)
    (v : T.Node k) : ℝ :=
  ∑ d ∈ Finset.range N, E.descendantLevelDefect v b d

@[simp] theorem internalDescendantDefect_self (k : ℕ) (b : K) (v : T.Node k) :
    E.internalDescendantDefect k b v = 0 := by
  classical
  apply Finset.sum_eq_zero
  intro d hd
  simp only [descendantLevelDefect, dite_eq_right (Nat.not_le.mpr (Finset.mem_range.mp hd))]

theorem internalDescendantDefect_succ {k N : ℕ} (h : k ≤ N) (b : K)
    (v : T.Node k) :
    E.internalDescendantDefect (N + 1) b v = E.internalDescendantDefect N b v +
      ∑ s ∈ T.descendants h v, W.pathWeight N s * ‖(E.map N s b : X) - b‖ := by
  classical
  simp only [internalDescendantDefect, Finset.sum_range_succ,
    descendantLevelDefect, dite_eq_left h]

/-- Every descendant path weight is at most its ancestor's path weight. -/
theorem descendantLevelDefect_le {k : ℕ} (v : T.Node k) (b : K) (d : ℕ) :
    E.descendantLevelDefect v b d ≤
      W.pathWeight k v * ∑ s : T.Node d, ‖(E.map d s b : X) - b‖ := by
  classical
  unfold descendantLevelDefect
  split_ifs with hd
  · rw [OrderedTree.descendants, Finset.sum_filter, Finset.mul_sum]
    apply Finset.sum_le_sum
    intro s hs
    by_cases hancestor : T.ancestorLE hd s = v
    · rw [ite_eq_left hancestor]
      have hweight : W.pathWeight d s ≤ W.pathWeight k v := by
        simpa only [hancestor] using W.pathWeight_le_ancestor hd s
      exact mul_le_mul_of_nonneg_right hweight (norm_nonneg _)
    · rw [ite_eq_right hancestor]
      exact mul_nonneg (W.pathWeight_nonneg k v) (norm_nonneg _)
  · exact mul_nonneg (W.pathWeight_nonneg k v)
      (Finset.sum_nonneg fun s _ => norm_nonneg _)

/-- Summing the ancestor-weight comparisons gives the full unweighted
terminal displacement budget, multiplied by just the ancestor's weight. -/
theorem internalDescendantDefect_le {k : ℕ} (N : ℕ) (b : K) (v : T.Node k) :
    E.internalDescendantDefect N b v ≤ W.pathWeight k v * E.terminalDefect N b := by
  classical
  unfold internalDescendantDefect terminalDefect
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro d hd
  exact E.descendantLevelDefect_le v b d

/-- Exact scaled transmitted bound for a constant terminal assignment. -/
theorem subtreeOutput_const_scaled_norm_sub_le {k N : ℕ} (h : k ≤ N)
    (b : K) (v : T.Node k) :
    W.pathWeight k v * ‖(E.subtreeOutput h (fun _ => b) v : X) - b‖ ≤
      E.internalDescendantDefect N b v := by
  classical
  induction h using Nat.leRec with
  | refl => simp only [subtreeOutput_refl_apply, sub_self, norm_zero, mul_zero,
      internalDescendantDefect_self, Std.le_refl]
  | @le_succ_of_le N h ih =>
      rw [E.subtreeOutput_step h, E.internalDescendantDefect_succ h]
      have hs : W.pathWeight k v *
          ‖(E.subtreeOutput h (E.collapse N (fun _ => b)) v : X) -
            E.subtreeOutput h (fun _ => b) v‖ ≤
          ∑ s ∈ T.descendants h v,
            W.pathWeight N s * ‖(E.map N s b : X) - b‖ := by
        simpa only [collapse, E.childAverage_const] using
          E.subtreeOutput_scaled_norm_sub_le h
            (E.collapse N (fun _ => b)) (fun _ => b) v
      calc
        _ ≤ W.pathWeight k v *
            (‖(E.subtreeOutput h (E.collapse N (fun _ => b)) v : X) -
                E.subtreeOutput h (fun _ => b) v‖ +
              ‖(E.subtreeOutput h (fun _ => b) v : X) - b‖) :=
          mul_le_mul_of_nonneg_left (norm_sub_le_norm_sub_add_norm_sub _ _ _)
            (W.pathWeight_nonneg k v)
        _ = W.pathWeight k v *
            ‖(E.subtreeOutput h (E.collapse N (fun _ => b)) v : X) -
              E.subtreeOutput h (fun _ => b) v‖ +
            W.pathWeight k v * ‖(E.subtreeOutput h (fun _ => b) v : X) - b‖ :=
          mul_add _ _ _
        _ ≤ (∑ s ∈ T.descendants h v,
            W.pathWeight N s * ‖(E.map N s b : X) - b‖) +
              E.internalDescendantDefect N b v := add_le_add hs ih
        _ = _ := add_comm _ _

/-- Dividing by the positive weight gives the weighted
internal-descendant error formula. -/
theorem subtreeOutput_const_norm_sub_le_quotient {k N : ℕ} (h : k ≤ N)
    (b : K) (v : T.Node k) :
    ‖(E.subtreeOutput h (fun _ => b) v : X) - b‖ ≤
      E.internalDescendantDefect N b v / W.pathWeight k v := by
  apply (le_div_iff₀ (W.pathWeight_pos k v)).2
  simpa only [mul_comm] using E.subtreeOutput_const_scaled_norm_sub_le h b v

/-- Constant terminal error is at most the total unweighted displacement.
Only positivity of this one path weight is used to cancel it. -/
theorem subtreeOutput_const_norm_sub_le_terminalDefect {k N : ℕ} (h : k ≤ N)
    (b : K) (v : T.Node k) :
    ‖(E.subtreeOutput h (fun _ => b) v : X) - b‖ ≤ E.terminalDefect N b := by
  exact (mul_le_mul_iff_right₀ (W.pathWeight_pos k v)).mp
    ((E.subtreeOutput_const_scaled_norm_sub_le h b v).trans
      (E.internalDescendantDefect_le N b v))

/-- The scaled bound only needs constant terminal values below this node. -/
theorem subtreeOutput_scaled_norm_sub_le_of_descendants_eq {k N : ℕ} (h : k ≤ N)
    (H : T.Node N → K) (b : K) (v : T.Node k)
    (heq : ∀ s ∈ T.descendants h v, H s = b) :
    W.pathWeight k v * ‖(E.subtreeOutput h H v : X) - b‖ ≤
      E.internalDescendantDefect N b v := by
  rw [E.subtreeOutput_congr_of_descendants h H (fun _ => b) v heq]
  exact E.subtreeOutput_const_scaled_norm_sub_le h b v

/-- A completely switched subtree has error bounded by the common terminal
budget, regardless of all terminal values outside that subtree. -/
theorem subtreeOutput_norm_sub_le_terminalDefect {k N : ℕ} (h : k ≤ N)
    (H : T.Node N → K) (b : K) (v : T.Node k)
    (heq : ∀ s ∈ T.descendants h v, H s = b) :
    ‖(E.subtreeOutput h H v : X) - b‖ ≤ E.terminalDefect N b := by
  rw [E.subtreeOutput_congr_of_descendants h H (fun _ => b) v heq]
  exact E.subtreeOutput_const_norm_sub_le_terminalDefect h b v

end TreeEvaluation
end ReflexiveFixedPoints

end OAI

end

end _Consolidated_024

-- Source: OAI.Analysis.Nonexpansive.BlockEstimates
section _Consolidated_025

/-!
# Detection of actual switched descendant blocks

The before and after estimates are proved for the actual root states.  The
ideal cutoff contains labels strictly to the left and the common terminal
point elsewhere.  Its identification with an earlier prediction is supplied
by the candidate construction, after which the terminal detector applies.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints
namespace TreeEvaluation

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X}
variable (E : TreeEvaluation W K)

/-- The ideal state at a cutoff immediately after a whole block has switched. -/
def idealCutoff (k : ℕ) (x b : K) (v : T.Node k) : T.Node k → K :=
  fun u => if u < v then E.map k u x else b

/-- The actual before-block root is close to the selected node's label. -/
theorem beforeBlock_norm_sub_label_le
    (hdiam : ∀ a c : K, ‖(a : X) - c‖ ≤ 1)
    (x b : K) (τ : ℕ → ℝ) {k N : ℕ} (h : k ≤ N) (v : T.Node k)
    (haverage : ∀ d, d < N → ∀ p : T.Node d,
      ‖(E.childAverage d (fun c => E.map (d + 1) c x) p : X) - x‖ ≤ τ d)
    {e : ℝ} (htail : (∑ d ∈ Finset.Ico k N, τ d) ≤ e)
    (hpath : E.pathDisplacement k v (E.map k v x) ≤ e) :
    ‖(E.beforeBlock h (fun s => E.map N s x) b v : X) - E.map k v x‖ ≤
      1 - W.pathWeight k v + 2 * e := by
  unfold beforeBlock switchRoot
  rw [E.evaluate_subtreeOutput h]
  apply E.before_block_bound hdiam k _ v (E.map k v x)
  · refine (E.subtreeOutput_untouched_norm_sub_le x τ haverage h
      (E.switchLeaves N (fun s => E.map N s x) b (T.descendantHi h v)) v ?_).trans htail
    intro s hs
    exact E.switchLeaves_beforeBlock_of_descendant h (fun s => E.map N s x) b v s hs
  · exact hpath

/-- Uniform errors of untouched and transmitted subtrees give the actual
post-block root's distance from its ideal cutoff evaluation. -/
theorem afterBlock_norm_sub_ideal_le
    (x b : K) (τ : ℕ → ℝ) {k N : ℕ} (h : k ≤ N) (v : T.Node k)
    (haverage : ∀ d, d < N → ∀ p : T.Node d,
      ‖(E.childAverage d (fun c => E.map (d + 1) c x) p : X) - x‖ ≤ τ d)
    {e : ℝ} (htail : (∑ d ∈ Finset.Ico k N, τ d) ≤ e)
    (hterminal : E.terminalDefect N b ≤ e) :
    ‖(E.afterBlock h (fun s => E.map N s x) b v : X) -
      E.evaluate k (E.idealCutoff k x b v)‖ ≤ e := by
  unfold afterBlock switchRoot
  rw [E.evaluate_subtreeOutput h]
  apply E.evaluate_norm_sub_le_of_forall
  intro u
  by_cases huv : u < v
  · simp only [idealCutoff, ite_eq_left huv]
    refine (E.subtreeOutput_untouched_norm_sub_le x τ haverage h
      (E.switchLeaves N (fun s => E.map N s x) b (T.descendantLo h v)) u ?_).trans htail
    intro s hs
    rw [E.switchLeaves_afterBlock h (fun s => E.map N s x) b v s, hs, ite_eq_left huv]
  · simp only [idealCutoff, ite_eq_right huv]
    refine (E.subtreeOutput_norm_sub_le_terminalDefect h
      (E.switchLeaves N (fun s => E.map N s x) b (T.descendantLo h v)) b u ?_).trans hterminal
    intro s hs
    have hsu := (T.mem_descendants h u s).mp hs
    rw [E.switchLeaves_afterBlock h (fun s => E.map N s x) b v s, hsu, ite_eq_right huv]

/-- The exact `W_v - 5e_v` lower bound for an actual before-minus-after block
increment, proved from the actual child averages and ancestor displacements. -/
theorem actual_block_detection
    (hdiam : ∀ a c : K, ‖(a : X) - c‖ ≤ 1)
    (x b : K) (τ : ℕ → ℝ) {k N : ℕ} (h : k ≤ N) (v : T.Node k)
    (haverage : ∀ d, d < N → ∀ p : T.Node d,
      ‖(E.childAverage d (fun c => E.map (d + 1) c x) p : X) - x‖ ≤ τ d)
    (f : X →L[ℝ] ℝ) (hf : ‖f‖ ≤ 1) {e : ℝ}
    (htail : (∑ d ∈ Finset.Ico k N, τ d) ≤ e)
    (hpath : E.pathDisplacement k v (E.map k v x) ≤ e)
    (hterminal : E.terminalDefect N b ≤ e)
    (hdetect : 1 - 2 * e ≤
      f ((E.map k v x : X) - E.evaluate k (E.idealCutoff k x b v))) :
    W.pathWeight k v - 5 * e ≤
      f ((E.beforeBlock h (fun s => E.map N s x) b v : X) -
        E.afterBlock h (fun s => E.map N s x) b v) := by
  exact block_detection_of_norm_bounds f hf
    (E.beforeBlock h (fun s => E.map N s x) b v)
    (E.afterBlock h (fun s => E.map N s x) b v)
    (E.map k v x) (E.evaluate k (E.idealCutoff k x b v))
    (W.pathWeight k v) e hdetect
    (E.beforeBlock_norm_sub_label_le hdiam x b τ h v haverage htail hpath)
    (E.afterBlock_norm_sub_ideal_le x b τ h v haverage htail hterminal)

end TreeEvaluation
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_025

-- Source: OAI.Analysis.Nonexpansive.LedgerPredictionLimits
section _Consolidated_026

/-!
# Actual ideal-cutoff limits for a completed candidate ledger

The coefficient parameter is filled in only after the positive child
weights exist. The exact cutoff identity proves that its prediction limit
is a limit of the actual nonlinear ideal cutoff outputs.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Filter
open scoped Topology

namespace ReflexiveFixedPoints.CandidateLedger

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {T : OrderedTree} {W : WeightedTree T} {K : Set X} {k : ℕ}
variable (L : CandidateLedger T k K) (E : TreeEvaluation W K)

/-- The actual retained parameter inserted into the completed prediction family. -/
def predictionLimit (hK : WeaklyCompact K) (b : ℕ → K) (U : Ultrafilter ℕ)
    (v : T.Node (k + 1)) : K :=
  Prediction.predictionWeakLimit E k (L.earlierParent v) (L.earlierPoint v)
    hK b U (L.actualParameter W v)

/-- The limit comes from already evaluated nonlinear cutoff outputs. -/
theorem tendsto_predictionLimit (hK : WeaklyCompact K)
    (b : ℕ → K) (U : Ultrafilter ℕ) (v : T.Node (k + 1)) :
    Tendsto (fun j => toWeakSpace ℝ X (E.evaluate (k + 1) (L.idealOutput v (b j)) : X))
      (U : Filter ℕ) (𝓝 (toWeakSpace ℝ X (L.predictionLimit E hK b U v : X))) := by
  have h := Prediction.tendsto_predictionWeakLimit E k (L.earlierParent v)
    (L.earlierPoint v) hK b U (L.actualParameter W v)
  simpa only [L.evaluate_idealOutput E, predictionLimit] using h

/-- Once the actual retained labels are identified, the ledger cutoff is
exactly the switching construction's ideal cutoff. -/
theorem idealOutput_eq_idealCutoff (x : K)
    (hlabels : ∀ w, L.retainedPoint w = E.map (k + 1) w x)
    (v : T.Node (k + 1)) (b : K) :
    L.idealOutput v b = E.idealCutoff (k + 1) x b v := by
  funext w
  simp only [idealOutput, TreeEvaluation.idealCutoff, hlabels]

/-- The prediction is an actual weak limit of the ideal cutoff in the
final evaluated tree, with its original maps and weights. -/
theorem tendsto_predictionLimit_idealCutoff (hK : WeaklyCompact K)
    (b : ℕ → K) (U : Ultrafilter ℕ) (x : K)
    (hlabels : ∀ w, L.retainedPoint w = E.map (k + 1) w x)
    (v : T.Node (k + 1)) :
    Tendsto (fun j => toWeakSpace ℝ X
      (E.evaluate (k + 1) (E.idealCutoff (k + 1) x (b j) v) : X))
      (U : Filter ℕ) (𝓝 (toWeakSpace ℝ X (L.predictionLimit E hK b U v : X))) := by
  have h := L.tendsto_predictionLimit E hK b U v
  simpa only [L.idealOutput_eq_idealCutoff E x hlabels] using h

end ReflexiveFixedPoints.CandidateLedger

end

end OAI

end

end _Consolidated_026

-- Source: OAI.Analysis.Nonexpansive.SwitchingTreeData
section _Consolidated_027

/-!
# The concrete tree-construction output consumed by switching

This record states the conclusions of the adaptive ordered-tree producer.
Its candidate labels are the original global selection ordinals. Predictions
are the actual evaluations of the ideal cutoff; the producer derives their
weak limits and detectors from its full earlier-candidate families, with all
discarded candidates retained. No field below is an additional hypothesis of
the public original-norm fixed-point theorem.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open Filter
open scoped Topology BigOperators

namespace ReflexiveFixedPoints

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

structure SwitchingTreeData (D : NormalizedMinimalData (X := X)) where
  tree : OrderedTree
  weights : WeightedTree tree
  evaluation : TreeEvaluation weights D.K
  anchor : D.K
  label : tree.NonrootNode → ℕ
  label_injective : Function.Injective label
  generated : ∀ k v, Generated D.closed D.convex D.T D.nonexpansive
    (evaluation.map k v)
  root_map : evaluation.map 0 tree.root = id
  functional : (k : ℕ) → tree.Node (k + 1) → X →L[ℝ] ℝ
  functional_norm : ∀ k v, ‖functional k v‖ ≤ 1
  child_average : ∀ k p,
    ‖(evaluation.childAverage k (fun c => evaluation.map (k + 1) c anchor) p : X) -
      anchor‖ ≤ tree.tolerance (OrderedTree.retainedBudget label) k
  path_displacement : ∀ k v,
    evaluation.pathDisplacement (k + 1) v (evaluation.map (k + 1) v anchor) ≤
      OrderedTree.retainedBudget label ⟨k, v⟩
  ultrafilter : Ultrafilter ℕ
  ultrafilter_le_atTop : (ultrafilter : Filter ℕ) ≤ atTop
  predictionLimit : (k : ℕ) → tree.Node (k + 1) → D.K
  prediction_tendsto : ∀ k v, Tendsto
    (fun j => toWeakSpace ℝ X
      (evaluation.evaluate (k + 1)
        (evaluation.idealCutoff (k + 1) anchor
          (terminalSequence D.closed D.convex D.T D.nonexpansive anchor j) v)))
    (ultrafilter : Filter ℕ) (𝓝 (toWeakSpace ℝ X (predictionLimit k v)))
  prediction_detector : ∀ k v,
    1 - OrderedTree.retainedBudget label ⟨k, v⟩ ≤
      functional k v ((evaluation.map (k + 1) v anchor : X) - predictionLimit k v)
  dense_detector : ∀ k v i, i < k + 1 →
    1 - OrderedTree.retainedBudget label ⟨k, v⟩ ≤
      functional k v ((evaluation.map (k + 1) v anchor : X) - D.z i)

namespace SwitchingTreeData

variable {D : NormalizedMinimalData (X := X)} (A : SwitchingTreeData D)

/-- Extend the nonroot budget by zero at the root, which has no detector. -/
def budget : (k : ℕ) → A.tree.Node k → ℝ
  | 0, _ => 0
  | k + 1, v => OrderedTree.retainedBudget A.label ⟨k, v⟩

/-- Extend the actual nonroot functionals by the zero functional at the root. -/
def functionalAt : (k : ℕ) → A.tree.Node k → X →L[ℝ] ℝ
  | 0, _ => 0
  | k + 1, v => A.functional k v

/-- The actual anchor images labelling every node of the tree. -/
def nodeLabel (k : ℕ) (v : A.tree.Node k) : D.K :=
  A.evaluation.map k v A.anchor

/-- The single actual terminal sequence fixed for this constructed tree. -/
def terminal (j : ℕ) : D.K :=
  terminalSequence D.closed D.convex D.T D.nonexpansive A.anchor j

/-- All extended functionals still have norm at most one. -/
theorem functionalAt_norm (k : ℕ) (v : A.tree.Node k) :
    ‖A.functionalAt k v‖ ≤ 1 := by
  cases k with
  | zero => simp only [functionalAt, norm_zero, zero_le_one]
  | succ k => exact A.functional_norm k v

theorem budget_pos (k : ℕ) (v : A.tree.Node (k + 1)) :
    0 < A.budget (k + 1) v :=
  OrderedTree.retainedBudget_pos A.label ⟨k, v⟩

theorem summable_budget :
    Summable (fun v : A.tree.NonrootNode => A.budget (v.1 + 1) v.2) :=
  OrderedTree.summable_retainedBudget A.label A.label_injective

end SwitchingTreeData
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_027

-- Source: OAI.Analysis.Nonexpansive.TreeFrontier
section _Consolidated_028

/-!
# Finite, already evaluated tree frontiers

A frontier contains only the current finite level and the actual evaluation
of the part already built. The root and extension operations below construct
that evaluation by recursion. In particular, a prediction made at a frontier
does not inspect any future tree level.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI

noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

/-- The current maps and the evaluation strictly above a finite cutoff. -/
structure TreeFrontier (K : Set X) where
  convex : Convex ℝ K
  size : ℕ
  size_pos : 0 < size
  map : Fin size → K → K
  nonexpansive : ∀ p, LipschitzWith 1 (map p)
  evaluate : (Fin size → K) → K
  evaluate_norm_sub_le_of_forall : ∀ H H' {ε : ℝ},
    (∀ p, ‖(H p : X) - (H' p : X)‖ ≤ ε) →
    ‖(evaluate H : X) - (evaluate H' : X)‖ ≤ ε

namespace TreeFrontier

variable {K : Set X}

/-- At depth zero the sole cutoff output is already the root output. -/
def root (hK : Convex ℝ K) : TreeFrontier K where
  convex := hK
  size := 1
  size_pos := Nat.zero_lt_one
  map := fun _ => id
  nonexpansive := fun _ => LipschitzWith.id
  evaluate := fun H => H ⟨0, Nat.zero_lt_one⟩
  evaluate_norm_sub_le_of_forall := fun _ _ _ h => h ⟨0, Nat.zero_lt_one⟩

@[simp] theorem root_size (hK : Convex ℝ K) : (root hK).size = 1 := rfl

@[simp] theorem root_map (hK : Convex ℝ K) (p : Fin (root hK).size) :
    (root hK).map p = id := rfl

@[simp] theorem root_evaluate (hK : Convex ℝ K) (H : Fin 1 → K) :
    (root hK).evaluate H = H ⟨0, Nat.zero_lt_one⟩ := rfl

end TreeFrontier

/-- One concrete finite successor level. Its parentwise positive weights
are supplied only after the corresponding adaptive selections stop. -/
structure FrontierExtension {K : Set X} (F : TreeFrontier K) where
  size : ℕ
  size_pos : 0 < size
  parent : Fin size → Fin F.size
  parent_monotone : Monotone parent
  parent_surjective : Function.Surjective parent
  weight : Fin size → ℝ
  weight_pos : ∀ c, 0 < weight c
  weight_sum : ∀ p,
    (∑ c ∈ Finset.univ.filter (fun c => parent c = p), weight c) = 1
  map : Fin size → K → K
  nonexpansive : ∀ c, LipschitzWith 1 (map c)

namespace FrontierExtension

variable {K : Set X} {F : TreeFrontier K} (C : FrontierExtension F)

/-- Actual parentwise convex average of the new cutoff outputs. -/
def childAverage (H : Fin C.size → K) (p : Fin F.size) : K := by
  classical
  refine ⟨∑ c ∈ Finset.univ.filter (fun c => C.parent c = p),
    C.weight c • (H c : X), ?_⟩
  exact F.convex.sum_mem (fun c _ => (C.weight_pos c).le)
    (C.weight_sum p) (fun c _ => (H c).property)

@[simp] theorem childAverage_val (H : Fin C.size → K) (p : Fin F.size) :
    (C.childAverage H p : X) =
      ∑ c ∈ Finset.univ.filter (fun c => C.parent c = p),
        C.weight c • (H c : X) := rfl

/-- The current maps act once, after the new child averages. -/
def collapse (H : Fin C.size → K) (p : Fin F.size) : K :=
  F.map p (C.childAverage H p)

/-- A uniform cutoff bound remains a uniform bound after averaging. -/
theorem childAverage_norm_sub_le_of_forall
    (H H' : Fin C.size → K) {ε : ℝ}
    (h : ∀ c, ‖(H c : X) - (H' c : X)‖ ≤ ε) (p : Fin F.size) :
    ‖(C.childAverage H p : X) - (C.childAverage H' p : X)‖ ≤ ε := by
  classical
  rw [C.childAverage_val, C.childAverage_val, ← Finset.sum_sub_distrib]
  simp_rw [← smul_sub]
  calc
    ‖∑ c ∈ Finset.univ.filter (fun c => C.parent c = p),
        C.weight c • ((H c : X) - (H' c : X))‖ ≤
        ∑ c ∈ Finset.univ.filter (fun c => C.parent c = p),
          ‖C.weight c • ((H c : X) - (H' c : X))‖ := norm_sum_le _ _
    _ = ∑ c ∈ Finset.univ.filter (fun c => C.parent c = p),
        C.weight c * ‖(H c : X) - (H' c : X)‖ := by
      apply Finset.sum_congr rfl
      intro c _
      rw [norm_smul, Real.norm_eq_abs, abs_of_pos (C.weight_pos c)]
    _ ≤ ∑ c ∈ Finset.univ.filter (fun c => C.parent c = p),
        C.weight c * ε := by
      exact Finset.sum_le_sum fun c _ =>
        mul_le_mul_of_nonneg_left (h c) (C.weight_pos c).le
    _ = ε := by rw [← Finset.sum_mul, C.weight_sum, one_mul]

theorem collapse_norm_sub_le_of_forall
    (H H' : Fin C.size → K) {ε : ℝ}
    (h : ∀ c, ‖(H c : X) - (H' c : X)‖ ≤ ε) (p : Fin F.size) :
    ‖(C.collapse H p : X) - (C.collapse H' p : X)‖ ≤ ε := by
  have hm : ‖(C.collapse H p : X) - (C.collapse H' p : X)‖ ≤
      ‖(C.childAverage H p : X) - (C.childAverage H' p : X)‖ := by
    simpa only [collapse, Subtype.dist_eq, dist_eq_norm, NNReal.coe_one, one_mul]
      using (F.nonexpansive p).dist_le_mul (C.childAverage H p) (C.childAverage H' p)
  exact hm.trans (C.childAverage_norm_sub_le_of_forall H H' h p)

/-- The next frontier evaluation is built from the preceding one. -/
def toFrontier : TreeFrontier K where
  convex := F.convex
  size := C.size
  size_pos := C.size_pos
  map := C.map
  nonexpansive := C.nonexpansive
  evaluate := fun H => F.evaluate (C.collapse H)
  evaluate_norm_sub_le_of_forall := fun H H' _ h =>
    F.evaluate_norm_sub_le_of_forall (C.collapse H) (C.collapse H')
      (C.collapse_norm_sub_le_of_forall H H' h)

@[simp] theorem toFrontier_size : C.toFrontier.size = C.size := rfl

@[simp] theorem toFrontier_map (c : Fin C.size) :
    C.toFrontier.map c = C.map c := rfl

@[simp] theorem toFrontier_evaluate (H : Fin C.size → K) :
    C.toFrontier.evaluate H = F.evaluate (C.collapse H) := rfl

end FrontierExtension
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_028

-- Source: OAI.Analysis.Nonexpansive.CandidatePreparation
section _Consolidated_029

/-!
# Preparing a candidate from the completed history

The actual compact prediction set and all ancestor displacement constants
are fixed before selecting a candidate map.  Their detector scale and
finite sum determine one tail threshold.  Every map in that tail then has
a detector and satisfies the ancestor displacement budget at every input.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set Filter
open scoped Topology BigOperators

namespace ReflexiveFixedPoints

universe u v w

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable [CompleteSpace X]

/-- Prepare one tail threshold from the existing finite frontier and its
earlier outputs.  The quantified candidate map and its input occur only
after that threshold has been selected.  The detector separates the
candidate output from every point of the actual compact prediction set,
including its prescribed dense prefix.

Each ancestor constant is obtained from its `Generated` derivation.  The
same threshold controls their total displacement; no additional geometric
assumption or assumed candidate-selection law is used. -/
theorem exists_prepared_candidate_threshold
    (D : NormalizedMinimalData (X := X)) (F : TreeFrontier D.K)
    {I : Type v} {A : Type w} [Fintype I] [Fintype A]
    (parent : I → Fin F.size) (y : I → D.K)
    (b : ℕ → D.K) (U : Ultrafilter ℕ) (k : ℕ)
    (G : A → D.K → D.K)
    (hG : ∀ a, Generated D.closed D.convex D.T D.nonexpansive (G a))
    {e : ℝ} (he : 0 < e) :
    ∃ m : ℕ, 1 ≤ m ∧ ∀ g : D.K → D.K,
      g ∈ tailFamily D.closed D.convex D.T D.nonexpansive m →
      Generated D.closed D.convex D.T D.nonexpansive g ∧
        ∀ x : D.K, ∃ f : X →L[ℝ] ℝ, ‖f‖ ≤ 1 ∧
          (∀ z ∈ Prediction.Prefix.detectorSet F.convex F.map F.evaluate
            parent y D.weak_compact b U D.z k,
            1 - e ≤ f ((g x : X) - z)) ∧
          (∑ a, ‖(G a (g x) : X) - (g x : X)‖) ≤ e := by
  classical
  have hconstants : ∀ a : A, ∃ c : ℝ, 0 ≤ c ∧ ∀ x : D.K,
      ‖(G a x : X) - (x : X)‖ ≤ c * ‖(D.T x : X) - (x : X)‖ :=
    fun a => generated_displacement (hG a)
  choose c hc hdisplacement using hconstants
  have hnonempty := Prediction.Prefix.detectorSet_nonempty
    F.convex F.map F.evaluate parent y D.weak_compact b U D.z k
  have hsubset := Prediction.Prefix.detectorSet_subset
    F.convex F.map F.evaluate parent y D.weak_compact b U D.z k
  have hcompact := Prediction.Prefix.isCompact_detectorSet
    F.convex F.map F.evaluate parent y F.nonexpansive
    (fun H H' ε h => F.evaluate_norm_sub_le_of_forall H H' h)
    D.weak_compact D.norm_sub_le_one b U D.z k
  obtain ⟨δ, hδ, hdetector⟩ := D.compact_detector hnonempty hsubset hcompact he
  obtain ⟨m, hm, hdetectorScale, hancestorScale⟩ :=
    exists_candidate_threshold (C := ∑ a, c a) hδ he
  refine ⟨m, hm, ?_⟩
  intro g hg
  refine ⟨tailFamily_generated D.closed D.convex D.T D.nonexpansive hg, ?_⟩
  intro x
  have hdefect := tailFamily_defect_le D.closed D.convex D.T D.nonexpansive
    D.norm_sub_le_one hm hg x
  obtain ⟨f, hf, hseparate⟩ :=
    hdetector (g x) (hdefect.trans hdetectorScale.le)
  refine ⟨f, hf, hseparate, ?_⟩
  exact candidate_ancestor_displacement (fun a => (G a (g x) : X)) c (g x : X)
    hc (fun a => hdisplacement a (g x)) hdefect hancestorScale

end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_029

-- Source: OAI.Analysis.Nonexpansive.CandidateRecords
section _Consolidated_030

/-!
# Candidate records and their immutable preceding history

The detector set of a new record is computed from the entire preceding
list. This list includes records which will later receive coefficient zero.
No coefficient, retained child list, or future frontier occurs in that set.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

/-- A genuine generated selfmap, carrying the proof of its origin. -/
abbrev GeneratedSelfMap (D : NormalizedMinimalData (X := X)) :=
  {g : D.K → D.K // Generated D.closed D.convex D.T D.nonexpansive g}

/-- Data already fixed when construction of a new finite level starts. -/
structure CandidateContext (D : NormalizedMinimalData (X := X)) where
  frontier : TreeFrontier D.K
  frontier_generated : ∀ p, Generated D.closed D.convex D.T D.nonexpansive (frontier.map p)
  anchor : D.K
  terminal : ℕ → D.K
  ultrafilter : Ultrafilter ℕ
  depth : ℕ
  base : ℕ
  ancestors : Fin frontier.size → List (GeneratedSelfMap D)

/-- The auxiliary functional is chosen after this actual map has been
selected. The budget and detector set are derived from the record's prefix. -/
structure CandidateRecord {D : NormalizedMinimalData (X := X)}
    (C : CandidateContext D) where
  parent : Fin C.frontier.size
  map : D.K → D.K
  generated : Generated D.closed D.convex D.T D.nonexpansive map
  functional : X →L[ℝ] ℝ

namespace CandidateContext

variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)

/-- The globally fresh zero-based label before a candidate is chosen. -/
def nextOrdinal (history : List (CandidateRecord C)) : ℕ := C.base + history.length

/-- The next budget is fixed by the full history, including discarded maps. -/
def nextBudget (history : List (CandidateRecord C)) : ℝ :=
  candidateBudget (C.nextOrdinal history)

theorem nextBudget_pos (history : List (CandidateRecord C)) :
    0 < C.nextBudget history := candidateBudget_pos _

/-- Earlier parent labels, read without changing their order. -/
def historyParent (history : List (CandidateRecord C))
    (i : Fin history.length) : Fin C.frontier.size := (history.get i).parent

/-- Earlier candidate outputs at the fixed anchor. -/
def historyPoint (history : List (CandidateRecord C))
    (i : Fin history.length) : D.K := (history.get i).map C.anchor

/-- The actual compact prediction detector, computed before the next map. -/
def detectorSet (history : List (CandidateRecord C)) : Set X :=
  Prediction.Prefix.detectorSet C.frontier.convex C.frontier.map C.frontier.evaluate
    (C.historyParent history) (C.historyPoint history) D.weak_compact C.terminal
    C.ultrafilter D.z C.depth

theorem detectorSet_nonempty (history : List (CandidateRecord C)) :
    (C.detectorSet history).Nonempty :=
  Prediction.Prefix.detectorSet_nonempty C.frontier.convex C.frontier.map
    C.frontier.evaluate (C.historyParent history) (C.historyPoint history)
    D.weak_compact C.terminal C.ultrafilter D.z C.depth

theorem detectorSet_subset (history : List (CandidateRecord C)) :
    C.detectorSet history ⊆ D.K :=
  Prediction.Prefix.detectorSet_subset C.frontier.convex C.frontier.map
    C.frontier.evaluate (C.historyParent history) (C.historyPoint history)
    D.weak_compact C.terminal C.ultrafilter D.z C.depth

theorem isCompact_detectorSet (history : List (CandidateRecord C)) :
    IsCompact (C.detectorSet history) :=
  Prediction.Prefix.isCompact_detectorSet C.frontier.convex C.frontier.map
    C.frontier.evaluate (C.historyParent history) (C.historyPoint history)
    C.frontier.nonexpansive
    (fun H H' ε h => C.frontier.evaluate_norm_sub_le_of_forall H H' (ε := ε) h)
    D.weak_compact D.norm_sub_le_one C.terminal C.ultrafilter D.z C.depth

/-- The actual maps on the fixed path to a parent. -/
def ancestorMap (p : Fin C.frontier.size)
    (i : Fin (C.ancestors p).length) : D.K → D.K := ((C.ancestors p).get i).val

theorem ancestorMap_generated (p : Fin C.frontier.size)
    (i : Fin (C.ancestors p).length) :
    Generated D.closed D.convex D.T D.nonexpansive (C.ancestorMap p i) :=
  ((C.ancestors p).get i).property

/-- Proper ancestors of a new child include its current parent map. -/
def candidateAncestors (p : Fin C.frontier.size) : List (GeneratedSelfMap D) :=
  C.ancestors p ++ [⟨C.frontier.map p, C.frontier_generated p⟩]

def candidateAncestorMap (p : Fin C.frontier.size)
    (i : Fin (C.candidateAncestors p).length) : D.K → D.K :=
  ((C.candidateAncestors p).get i).val

theorem candidateAncestorMap_generated (p : Fin C.frontier.size)
    (i : Fin (C.candidateAncestors p).length) :
    Generated D.closed D.convex D.T D.nonexpansive (C.candidateAncestorMap p i) :=
  ((C.candidateAncestors p).get i).property

/-- Legality is relative to the exact immutable preceding prefix. -/
def Legal (history : List (CandidateRecord C)) (r : CandidateRecord C) : Prop :=
  ‖r.functional‖ ≤ 1 ∧
  (∀ z ∈ C.detectorSet history,
    1 - C.nextBudget history ≤ r.functional ((r.map C.anchor : X) - z)) ∧
  (∑ i : Fin (C.candidateAncestors r.parent).length,
    ‖(C.candidateAncestorMap r.parent i (r.map C.anchor) : X) - (r.map C.anchor : X)‖) ≤
      C.nextBudget history

@[simp] theorem nextOrdinal_append (history : List (CandidateRecord C))
    (r : CandidateRecord C) :
    C.nextOrdinal (history ++ [r]) = C.nextOrdinal history + 1 := by
  simp [nextOrdinal, Nat.add_assoc]

theorem nextOrdinal_lt_append (history : List (CandidateRecord C))
    (r : CandidateRecord C) :
    C.nextOrdinal history < C.nextOrdinal (history ++ [r]) := by
  rw [C.nextOrdinal_append]
  exact Nat.lt_succ_self _

end CandidateContext
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_030

-- Source: OAI.Analysis.Nonexpansive.CandidateSelection
section _Consolidated_031

/-!
# Actual adaptive selection of one parent's candidate group

Every state carries a valid complete candidate history. Its threshold is
computed from that history before the next map is chosen. The actual compact
detector then produces a legal new record. The adaptive anchor chooses a
finite return, and only afterward does positive-support extraction select
its children. Neither candidate existence nor a return law is assumed.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open Set
open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]

namespace CandidateContext

variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)

/-- The type used by adaptive selection contains only valid immutable histories. -/
abbrev State := HistoryState (CandidateRecord C) C.Legal

/-- A threshold prepared solely from the existing history works for every
map in its actual resolvent tail. Auxiliary records are selected afterward. -/
theorem exists_threshold (p : Fin C.frontier.size)
    (history : List (CandidateRecord C)) :
    ∃ m : ℕ, 1 ≤ m ∧ ∀ g : D.K → D.K,
      g ∈ tailFamily D.closed D.convex D.T D.nonexpansive m →
      ∃ r : CandidateRecord C, r.parent = p ∧ r.map = g ∧ C.Legal history r := by
  obtain ⟨m, hm, hprepared⟩ := exists_prepared_candidate_threshold D C.frontier
    (C.historyParent history) (C.historyPoint history) C.terminal C.ultrafilter C.depth
    (C.candidateAncestorMap p) (C.candidateAncestorMap_generated p) (C.nextBudget_pos history)
  refine ⟨m, hm, ?_⟩
  intro g hg
  obtain ⟨hgenerated, houtput⟩ := hprepared g hg
  obtain ⟨f, hf, hsep, hanc⟩ := houtput C.anchor
  exact ⟨⟨p, g, hgenerated, f⟩, rfl, rfl, hf, hsep, hanc⟩

/-- No selected map or convex coefficient is an argument to this threshold. -/
def threshold (p : Fin C.frontier.size) (_i : ℕ) (s : C.State) : ℕ :=
  Classical.choose (C.exists_threshold p s.entries)

theorem threshold_pos (p : Fin C.frontier.size) (i : ℕ) (s : C.State) :
    1 ≤ C.threshold p i s :=
  (Classical.choose_spec (C.exists_threshold p s.entries)).1

/-- One transition appends exactly one actual selected map and its detector. -/
def Transition (p : Fin C.frontier.size) (_i : ℕ)
    (s : C.State) (g : D.K → D.K) (s' : C.State) : Prop :=
  ∃ r : CandidateRecord C, r.parent = p ∧ r.map = g ∧
    ∃ h : C.Legal s.entries r, s' = s.append r h

/-- Post-map auxiliary selection is total on the valid state type. -/
theorem exists_transition (p : Fin C.frontier.size) (i : ℕ) (s : C.State)
    (g : D.K → D.K)
    (hg : g ∈ tailFamily D.closed D.convex D.T D.nonexpansive (C.threshold p i s)) :
    ∃ s', C.Transition p i s g s' := by
  obtain ⟨r, hp, hmap, hlegal⟩ :=
    (Classical.choose_spec (C.exists_threshold p s.entries)).2 g hg
  exact ⟨s.append r hlegal, r, hp, hmap, hlegal, rfl⟩

theorem transition_length {p : Fin C.frontier.size} {i : ℕ} {s s' : C.State}
    {g : D.K → D.K} (h : C.Transition p i s g s') :
    s'.entries.length = s.entries.length + 1 := by
  obtain ⟨r, _, _, hr, rfl⟩ := h
  exact s.append_length r hr

/-- Earlier entries survive a legal transition literally. -/
theorem transition_take {p : Fin C.frontier.size} {i : ℕ} {s s' : C.State}
    {g : D.K → D.K} (h : C.Transition p i s g s') :
    s'.entries.take s.entries.length = s.entries := by
  obtain ⟨r, _, _, hr, rfl⟩ := h
  simp only [HistoryState.append_entries, List.take_append_of_le_length le_rfl,
    List.take_length]

/-- Every parent return retains the full states and candidates, including
candidates subsequently assigned coefficient zero. -/
abbrev ParentReturn (p : Fin C.frontier.size) (initial : C.State) (τ : ℝ) :=
  AdaptiveParentReturn (fun g : D.K → D.K => g C.anchor)
    (tailFamily D.closed D.convex D.T D.nonexpansive) C.anchor
    (C.threshold p) (C.Transition p) initial τ

/-- The actual anchor discharges all analytic inputs to adaptive selection. -/
def selectParent
    (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
    (hanchor : C.anchor = A.x) (p : Fin C.frontier.size)
    (initial : C.State) {τ : ℝ} (hτ : 0 < τ) : C.ParentReturn p initial τ := by
  letI : TopologicalSpace.MetrizableSpace (WeakCarrier D.K) := D.weak_metrizable
  apply adaptive_parent_return (fun g : D.K → D.K => g C.anchor)
    (tailFamily D.closed D.convex D.T D.nonexpansive) C.anchor A.D
    A.D_subset ?_ ?_ (C.threshold p) (C.threshold_pos p)
    (C.Transition p) initial (C.exists_transition p) hτ
  · simpa only [hanchor] using A.mem_closedConvexHull
  · intro m hm d
    simpa only [hanchor] using A.tail_closure m hm d

end CandidateContext
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_031

-- Source: OAI.Analysis.Nonexpansive.FrontierFromGroups
section _Consolidated_032

/-!
# Assembling a frontier from its ordered parent groups

The local children are concatenated in parent order.  The inverse of the
actual concatenation equivalence retrieves each child's weight and map.
Reindexing the parent fiber proves normalization and identifies the actual
child average with its local group sum.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints.FrontierExtension

universe u v

/-- Read a local value using the unique group and position of a global index. -/
def groupValue {n : ℕ} (c : Fin n → ℕ) {V : Type v}
    (f : ∀ p, Fin (c p) → V) (i : Fin (OrderedGroupConcat.total c)) : V :=
  let s := (OrderedGroupConcat.equiv c).symm i
  f s.1 s.2

@[simp] theorem groupValue_group {n : ℕ} (c : Fin n → ℕ) {V : Type v}
    (f : ∀ p, Fin (c p) → V) (p : Fin n) (j : Fin (c p)) :
    groupValue c f (OrderedGroupConcat.group c p j) = f p j := by
  change (fun s : OrderedGroupConcat.Index c => f s.1 s.2)
    ((OrderedGroupConcat.equiv c).symm (OrderedGroupConcat.equiv c ⟨p, j⟩)) = f p j
  rw [Equiv.symm_apply_apply]

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]
variable {K : Set X}
variable (F : TreeFrontier K)
variable (childCount : Fin F.size → ℕ)
variable (count_pos : ∀ p, 0 < childCount p)
variable (childWeight : ∀ p, Fin (childCount p) → ℝ)
variable (weight_pos : ∀ p j, 0 < childWeight p j)
variable (weight_sum : ∀ p, ∑ j, childWeight p j = 1)
variable (childMap : ∀ p, Fin (childCount p) → K → K)
variable (map_nonexpansive : ∀ p j, LipschitzWith 1 (childMap p j))

/-- Assemble the actual extension from the positive, normalized child groups. -/
def ofGroups : FrontierExtension F where
  size := OrderedGroupConcat.total childCount
  size_pos := OrderedGroupConcat.total_pos childCount F.size_pos count_pos
  parent := OrderedGroupConcat.parent childCount
  parent_monotone := OrderedGroupConcat.parent_monotone childCount
  parent_surjective := OrderedGroupConcat.parent_surjective childCount count_pos
  weight := groupValue childCount childWeight
  weight_pos := fun i =>
    weight_pos ((OrderedGroupConcat.equiv childCount).symm i).1
      ((OrderedGroupConcat.equiv childCount).symm i).2
  weight_sum := by
    intro p
    rw [OrderedGroupConcat.sum_parent_fiber]
    simpa only [groupValue_group] using weight_sum p
  map := groupValue childCount childMap
  nonexpansive := fun i =>
    map_nonexpansive ((OrderedGroupConcat.equiv childCount).symm i).1
      ((OrderedGroupConcat.equiv childCount).symm i).2

@[simp] theorem ofGroups_size :
    (ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).size = OrderedGroupConcat.total childCount := rfl

@[simp] theorem ofGroups_parent (i : Fin (OrderedGroupConcat.total childCount)) :
    (ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).parent i = OrderedGroupConcat.parent childCount i := rfl

@[simp] theorem ofGroups_parent_group (p : Fin F.size) (j : Fin (childCount p)) :
    (ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).parent (OrderedGroupConcat.group childCount p j) = p :=
  OrderedGroupConcat.parent_group childCount p j

@[simp] theorem ofGroups_weight_group (p : Fin F.size) (j : Fin (childCount p)) :
    (ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).weight (OrderedGroupConcat.group childCount p j) =
      childWeight p j :=
  groupValue_group childCount childWeight p j

@[simp] theorem ofGroups_map_group (p : Fin F.size) (j : Fin (childCount p)) :
    (ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).map (OrderedGroupConcat.group childCount p j) =
      childMap p j :=
  groupValue_group childCount childMap p j

/-- The extension's actual parent fiber average is exactly the local group sum. -/
theorem ofGroups_childAverage_val
    (H : Fin (OrderedGroupConcat.total childCount) → K) (p : Fin F.size) :
    ((ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).childAverage H p : X) =
      ∑ j, childWeight p j • (H (OrderedGroupConcat.group childCount p j) : X) := by
  change (∑ i ∈ Finset.univ.filter
      (fun i => OrderedGroupConcat.parent childCount i = p),
      groupValue childCount childWeight i • (H i : X)) = _
  rw [OrderedGroupConcat.sum_parent_fiber]
  simp only [groupValue_group]

/-- Label every global child by its actual map applied to the common anchor. -/
theorem ofGroups_childAverage_map_val (x : K) (p : Fin F.size) :
    ((ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).childAverage
        (fun i => (ofGroups F childCount count_pos childWeight weight_pos weight_sum
          childMap map_nonexpansive).map i x) p : X) =
      ∑ j, childWeight p j • (childMap p j x : X) := by
  change (∑ i ∈ Finset.univ.filter
      (fun i => OrderedGroupConcat.parent childCount i = p),
      groupValue childCount childWeight i • (groupValue childCount childMap i x : X)) = _
  rw [OrderedGroupConcat.sum_parent_fiber]
  simp only [groupValue_group]

/-- Every local anchor return estimate is preserved by the assembled extension. -/
theorem ofGroups_childAverage_near (x : K) {τ : ℝ}
    (hreturn : ∀ p, ‖(∑ j, childWeight p j • (childMap p j x : X)) - (x : X)‖ < τ)
    (p : Fin F.size) :
    ‖((ofGroups F childCount count_pos childWeight weight_pos weight_sum
      childMap map_nonexpansive).childAverage
        (fun i => (ofGroups F childCount count_pos childWeight weight_pos weight_sum
          childMap map_nonexpansive).map i x) p : X) - (x : X)‖ < τ := by
  rw [ofGroups_childAverage_map_val]
  exact hreturn p

end ReflexiveFixedPoints.FrontierExtension

end

end OAI

end

end _Consolidated_032

-- Source: OAI.Analysis.Nonexpansive.CandidateLevel
section _Consolidated_033

/-!
# A concrete sequential construction of one finite level

Parents are visited in their finite order.  Each adaptive return starts
from the full final history of the preceding parent.  The retained
positive children are then concatenated into an actual frontier extension.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints.CandidateContext

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X] [CompleteSpace X]
variable {D : NormalizedMinimalData (X := X)} (C : CandidateContext D)

/-- A total parent index for the natural-number recursion.  Only the first
`frontier.size` stages are used to construct the finite level. -/
def parentAt (i : ℕ) : Fin C.frontier.size :=
  ⟨i % C.frontier.size, Nat.mod_lt i C.frontier.size_pos⟩

@[simp] theorem parentAt_fin (p : Fin C.frontier.size) : C.parentAt p.val = p := by
  apply Fin.ext
  exact Nat.mod_eq_of_lt p.isLt

variable (A : AnchorPoint (tailFamily D.closed D.convex D.T D.nonexpansive))
variable (hanchor : C.anchor = A.x) {τ : ℝ} (hτ : 0 < τ)

/-- Successive parents share the complete chronological candidate history. -/
def levelStates : ℕ → C.State
  | 0 => HistoryState.empty
  | i + 1 =>
    let r := C.selectParent A hanchor (C.parentAt i)
      (levelStates i) hτ
    r.state (Fin.last r.N)

@[simp] theorem levelStates_zero :
    C.levelStates A hanchor hτ 0 = HistoryState.empty := rfl

theorem levelStates_succ (i : ℕ) :
    C.levelStates A hanchor hτ (i + 1) =
      let r := C.selectParent A hanchor (C.parentAt i)
        (C.levelStates A hanchor hτ i) hτ
      r.state (Fin.last r.N) := rfl

/-- The actual return chosen while processing this parent. -/
def group (p : Fin C.frontier.size) :
    C.ParentReturn (C.parentAt p.val) (C.levelStates A hanchor hτ p.val) τ :=
  C.selectParent A hanchor (C.parentAt p.val) (C.levelStates A hanchor hτ p.val) hτ

/-- The entire final state of a parent's return starts the next stage. -/
theorem group_finalState (p : Fin C.frontier.size) :
    (C.group A hanchor hτ p).state (Fin.last (C.group A hanchor hτ p).N) =
      C.levelStates A hanchor hτ (p.val + 1) := rfl

/-- Each retained child is the actual tail map selected by its parent's sequence. -/
theorem group_map_generated (p : Fin C.frontier.size)
    (j : Fin (C.group A hanchor hτ p).q) :
    Generated D.closed D.convex D.T D.nonexpansive
      ((C.group A hanchor hτ p).selected ((C.group A hanchor hτ p).retain j)) :=
  tailFamily_generated D.closed D.convex D.T D.nonexpansive
    ((C.group A hanchor hτ p).legal ((C.group A hanchor hτ p).retain j)).1

theorem group_map_nonexpansive (p : Fin C.frontier.size)
    (j : Fin (C.group A hanchor hτ p).q) :
    LipschitzWith 1
      ((C.group A hanchor hτ p).selected ((C.group A hanchor hτ p).retain j)) :=
  tailFamily_nonexpansive D.closed D.convex D.T D.nonexpansive
    ((C.group A hanchor hτ p).legal ((C.group A hanchor hτ p).retain j)).1

/-- Assemble the retained positive children, in their original parent order. -/
def levelExtension : FrontierExtension C.frontier :=
  FrontierExtension.ofGroups C.frontier
    (fun p => (C.group A hanchor hτ p).q)
    (fun p => (C.group A hanchor hτ p).q_pos)
    (fun p j => (C.group A hanchor hτ p).β ((C.group A hanchor hτ p).retain j))
    (fun p j => (C.group A hanchor hτ p).retained_pos j)
    (fun p => (C.group A hanchor hτ p).retained_sum)
    (fun p j => (C.group A hanchor hτ p).selected ((C.group A hanchor hτ p).retain j))
    (C.group_map_nonexpansive A hanchor hτ)

@[simp] theorem levelExtension_size :
    (C.levelExtension A hanchor hτ).size =
      OrderedGroupConcat.total (fun p => (C.group A hanchor hτ p).q) := rfl

@[simp] theorem levelExtension_parent_group (p : Fin C.frontier.size)
    (j : Fin (C.group A hanchor hτ p).q) :
    (C.levelExtension A hanchor hτ).parent
      (OrderedGroupConcat.group (fun p => (C.group A hanchor hτ p).q) p j) = p :=
  OrderedGroupConcat.parent_group (fun p => (C.group A hanchor hτ p).q) p j

@[simp] theorem levelExtension_weight_group (p : Fin C.frontier.size)
    (j : Fin (C.group A hanchor hτ p).q) :
    (C.levelExtension A hanchor hτ).weight
      (OrderedGroupConcat.group (fun p => (C.group A hanchor hτ p).q) p j) =
      (C.group A hanchor hτ p).β ((C.group A hanchor hτ p).retain j) := by
  unfold levelExtension
  exact FrontierExtension.ofGroups_weight_group C.frontier
    (fun p => (C.group A hanchor hτ p).q)
    (fun p => (C.group A hanchor hτ p).q_pos)
    (fun p j => (C.group A hanchor hτ p).β ((C.group A hanchor hτ p).retain j))
    (fun p j => (C.group A hanchor hτ p).retained_pos j)
    (fun p => (C.group A hanchor hτ p).retained_sum)
    (fun p j => (C.group A hanchor hτ p).selected ((C.group A hanchor hτ p).retain j))
    (C.group_map_nonexpansive A hanchor hτ) p j

@[simp] theorem levelExtension_map_group (p : Fin C.frontier.size)
    (j : Fin (C.group A hanchor hτ p).q) :
    (C.levelExtension A hanchor hτ).map
      (OrderedGroupConcat.group (fun p => (C.group A hanchor hτ p).q) p j) =
      (C.group A hanchor hτ p).selected ((C.group A hanchor hτ p).retain j) := by
  unfold levelExtension
  exact FrontierExtension.ofGroups_map_group C.frontier
    (fun p => (C.group A hanchor hτ p).q)
    (fun p => (C.group A hanchor hτ p).q_pos)
    (fun p j => (C.group A hanchor hτ p).β ((C.group A hanchor hτ p).retain j))
    (fun p j => (C.group A hanchor hτ p).retained_pos j)
    (fun p => (C.group A hanchor hτ p).retained_sum)
    (fun p j => (C.group A hanchor hτ p).selected ((C.group A hanchor hτ p).retain j))
    (C.group_map_nonexpansive A hanchor hτ) p j

/-- Every map in the assembled extension has its actual generation proof. -/
theorem levelExtension_generated (i : Fin (C.levelExtension A hanchor hτ).size) :
    Generated D.closed D.convex D.T D.nonexpansive
      ((C.levelExtension A hanchor hτ).map i) := by
  let s : OrderedGroupConcat.Index (fun p => (C.group A hanchor hτ p).q) :=
    (OrderedGroupConcat.equiv (fun p => (C.group A hanchor hτ p).q)).symm i
  exact C.group_map_generated A hanchor hτ s.1 s.2

/-- The actual child averages return to the anchor with the chosen tolerance. -/
theorem levelExtension_childAverage_near (p : Fin C.frontier.size) :
    ‖((C.levelExtension A hanchor hτ).childAverage
      (fun i => (C.levelExtension A hanchor hτ).map i C.anchor) p : X) -
      (C.anchor : X)‖ < τ := by
  unfold levelExtension
  apply FrontierExtension.ofGroups_childAverage_near
  intro p
  exact (C.group A hanchor hτ p).retained_near

/-- The history after precisely one pass through all current parents. -/
def finalState : C.State := C.levelStates A hanchor hτ C.frontier.size

end ReflexiveFixedPoints.CandidateContext

end

end OAI

end

end _Consolidated_033

-- Source: OAI.Analysis.Nonexpansive.FrontierTower
section _Consolidated_034

/-!
# From actual finite extensions to one infinite evaluated tree

A tower records the concrete successor extension at every finite stage.
Its coherence equalities identify each new frontier with that extension.
The infinite tree, its positive weights, and its nonlinear evaluation are
extracted from these records. Finite and infinite evaluation agree by
induction on the number of extensions.

Adapted from *Fixed Points of Nonexpansive Maps in Reflexive Banach Spaces* (OpenAI, 2026).
The upstream proof is by OpenAI. This file was ported by Codex (OpenAI's AI model)
working under the direction of Evgenii Pavlov.
-/

@[expose] public section

namespace OAI



noncomputable section

open scoped BigOperators

namespace ReflexiveFixedPoints

universe u

variable {X : Type u} [NormedAddCommGroup X] [NormedSpace ℝ X]

namespace TreeFrontier

variable {K : Set X}

/-- Transport a node map through equality of the concrete frontiers. -/
theorem map_transport {F G : TreeFrontier K} (h : F = G) (p : Fin F.size) :
    F.map p = G.map (finCongr (congrArg TreeFrontier.size h) p) := by
  subst G
  rfl

/-- Transport a cutoff assignment through equality of concrete frontiers. -/
theorem evaluate_transport {F G : TreeFrontier K} (h : F = G)
    (H : Fin F.size → K) :
    F.evaluate H =
      G.evaluate (fun p => H ((finCongr (congrArg TreeFrontier.size h)).symm p)) := by
  subst G
  rfl

theorem evaluate_eq_root_of_eq {F : TreeFrontier K} {hK : Convex ℝ K}
    (h : F = TreeFrontier.root hK) (H : Fin F.size → K) :
    F.evaluate H = H ⟨0, F.size_pos⟩ := by
  subst F
  rfl

theorem map_eq_id_of_eq_root {F : TreeFrontier K} {hK : Convex ℝ K}
    (h : F = TreeFrontier.root hK) (p : Fin F.size) : F.map p = id := by
  subst F
  rfl

end TreeFrontier

/-- A coherent sequence of actual finite extensions, beginning with the root. -/
structure FrontierTower (K : Set X) where
  convex : Convex ℝ K
  frontier : ℕ → TreeFrontier K
  step : (k : ℕ) → FrontierExtension (frontier k)
  zero : frontier 0 = TreeFrontier.root convex
  next : ∀ k, frontier (k + 1) = (step k).toFrontier

namespace FrontierTower

variable {K : Set X} (S : FrontierTower K)

theorem next_size (k : ℕ) : (S.frontier (k + 1)).size = (S.step k).size :=
  congrArg TreeFrontier.size (S.next k)

/-- The canonical identification of next-level nodes with the actual extension. -/
def nextNode (k : ℕ) : Fin (S.frontier (k + 1)).size ≃ Fin (S.step k).size :=
  finCongr (S.next_size k)

@[simp] theorem nextNode_val (k : ℕ) (v : Fin (S.frontier (k + 1)).size) :
    (S.nextNode k v).val = v.val := rfl

@[simp] theorem nextNode_symm_val (k : ℕ) (v : Fin (S.step k).size) :
    ((S.nextNode k).symm v).val = v.val := rfl

theorem nextNode_monotone (k : ℕ) : Monotone (S.nextNode k) := by
  intro a b hab
  exact hab

/-- The single infinite ordered tree extracted from all concrete levels. -/
def toOrderedTree : OrderedTree where
  size := fun k => (S.frontier k).size
  size_pos := fun k => (S.frontier k).size_pos
  size_zero := congrArg TreeFrontier.size S.zero
  parent := fun k c => (S.step k).parent (S.nextNode k c)
  parent_monotone := fun k => (S.step k).parent_monotone.comp (S.nextNode_monotone k)
  parent_surjective := fun k => (S.step k).parent_surjective.comp (S.nextNode k).surjective

@[simp] theorem toOrderedTree_size (k : ℕ) :
    S.toOrderedTree.size k = (S.frontier k).size := rfl

@[simp] theorem toOrderedTree_parent (k : ℕ) (c : S.toOrderedTree.Node (k + 1)) :
    S.toOrderedTree.parent k c = (S.step k).parent (S.nextNode k c) := rfl

/-- Extract the actual positive weights chosen by every finite extension. -/
def toWeightedTree : WeightedTree S.toOrderedTree where
  weight := fun k c => (S.step k).weight (S.nextNode k c)
  weight_pos := fun k c => (S.step k).weight_pos (S.nextNode k c)
  weight_sum := by
    classical
    intro k p
    dsimp +instances only [toOrderedTree, OrderedTree.Node] at p ⊢
    simp only [Finset.sum_filter]
    calc
      _ = ∑ c : Fin (S.step k).size,
          if (S.step k).parent c = p then (S.step k).weight c else 0 :=
        (S.nextNode k).sum_comp _
      _ = 1 := by simpa only [Finset.sum_filter] using (S.step k).weight_sum p

@[simp] theorem toWeightedTree_weight (k : ℕ) (c : S.toOrderedTree.Node (k + 1)) :
    S.toWeightedTree.weight k c = (S.step k).weight (S.nextNode k c) := rfl

/-- The final nonlinear evaluator uses exactly the maps stored in the frontiers. -/
def toEvaluation : TreeEvaluation S.toWeightedTree K where
  convex := S.convex
  map := fun k v => (S.frontier k).map v
  nonexpansive := fun k v => (S.frontier k).nonexpansive v

@[simp] theorem toEvaluation_map (k : ℕ) (v : S.toOrderedTree.Node k) :
    S.toEvaluation.map k v = (S.frontier k).map v := rfl

theorem toEvaluation_map_succ (k : ℕ) (v : S.toOrderedTree.Node (k + 1)) :
    S.toEvaluation.map (k + 1) v = (S.step k).map (S.nextNode k v) :=
  TreeFrontier.map_transport (S.next k) v

@[simp] theorem toEvaluation_map_zero (v : S.toOrderedTree.Node 0) :
    S.toEvaluation.map 0 v = id :=
  TreeFrontier.map_eq_id_of_eq_root S.zero v

/-- Reindexing the new children preserves their actual convex average. -/
theorem childAverage_agreement (k : ℕ) (H : S.toOrderedTree.Node (k + 1) → K)
    (p : S.toOrderedTree.Node k) :
    S.toEvaluation.childAverage k H p =
      (S.step k).childAverage (fun c => H ((S.nextNode k).symm c)) p := by
  classical
  dsimp only [toOrderedTree, OrderedTree.Node] at H p ⊢
  apply Subtype.ext
  dsimp only [TreeEvaluation.childAverage, FrontierExtension.childAverage,
    toEvaluation, toWeightedTree, toOrderedTree, OrderedTree.Node]
  simp only [Finset.sum_filter]
  apply Fintype.sum_equiv (S.nextNode k)
  intro c
  simp only [Equiv.symm_apply_apply]

theorem collapse_agreement (k : ℕ) (H : S.toOrderedTree.Node (k + 1) → K) :
    S.toEvaluation.collapse k H =
      (S.step k).collapse (fun c => H ((S.nextNode k).symm c)) := by
  funext p
  change (S.frontier k).map p (S.toEvaluation.childAverage k H p) =
    (S.frontier k).map p ((S.step k).childAverage (fun c => H ((S.nextNode k).symm c)) p)
  rw [S.childAverage_agreement]

theorem frontier_zero_evaluate (H : S.toOrderedTree.Node 0 → K) :
    (S.frontier 0).evaluate H = H S.toOrderedTree.root :=
  TreeFrontier.evaluate_eq_root_of_eq S.zero H

/-- Successor frontier evaluation is its recorded predecessor composition. -/
theorem frontier_succ_evaluate (k : ℕ) (H : S.toOrderedTree.Node (k + 1) → K) :
    (S.frontier (k + 1)).evaluate H =
      (S.frontier k).evaluate
        ((S.step k).collapse (fun c => H ((S.nextNode k).symm c))) :=
  TreeFrontier.evaluate_transport (S.next k) H

/-- The finite prediction evaluator equals the final infinite-tree evaluator. -/
theorem evaluate_agreement (k : ℕ) (H : S.toOrderedTree.Node k → K) :
    (S.frontier k).evaluate H = S.toEvaluation.evaluate k H := by
  induction k with
  | zero => exact S.frontier_zero_evaluate H
  | succ k ih =>
      calc
        (S.frontier (k + 1)).evaluate H =
            (S.frontier k).evaluate
              ((S.step k).collapse (fun c => H ((S.nextNode k).symm c))) :=
          S.frontier_succ_evaluate k H
        _ = S.toEvaluation.evaluate k
            ((S.step k).collapse (fun c => H ((S.nextNode k).symm c))) := ih _
        _ = S.toEvaluation.evaluate k (S.toEvaluation.collapse k H) := by
          rw [S.collapse_agreement]
        _ = S.toEvaluation.evaluate (k + 1) H := rfl

/-- Agreement also holds after applying each already chosen cutoff map once. -/
theorem evaluate_map_agreement (k : ℕ) (H : S.toOrderedTree.Node k → K) :
    (S.frontier k).evaluate (fun p => (S.frontier k).map p (H p)) =
      S.toEvaluation.evaluate k (fun p => S.toEvaluation.map k p (H p)) :=
  S.evaluate_agreement k _

end FrontierTower
end ReflexiveFixedPoints

end

end OAI

end

end _Consolidated_034
