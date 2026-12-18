/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.Algebra.Order.Round
import Mathlib.Analysis.Convex.Combination
import Mathlib.Analysis.Convex.Hull
public import Mathlib.Analysis.Convex.Strict.Extreme
public import Mathlib.Analysis.InnerProductSpace.Convex
public import Mathlib.Analysis.InnerProductSpace.Dual
public import Mathlib.Analysis.InnerProductSpace.Projection.FiniteDimensional
public import Mathlib.Analysis.InnerProductSpace.Projection.Reflection
public import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.LocallyConvex.Separation
public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Analysis.Normed.Module.HahnBanach
public import Mathlib.Analysis.Normed.Module.Normalize
public import Mathlib.Analysis.Normed.Operator.Prod
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Data.Finsupp.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.Data.Fintype.Pigeonhole
import Mathlib.Data.ZMod.Basic
public import Mathlib.Order.Filter.Curry
import Mathlib.Order.Filter.Ultrafilter.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.ContinuousMap.Algebra
import Mathlib.Topology.ContinuousMap.Bounded.Normed
public import Mathlib.Topology.Instances.AddCircle.Real
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.Spaces.CWManifoldBase
public import TopologyByExample.Spaces.Wallace.FullTopologyMain
public import TopologyByExample.Theorems.CompactAbelian.DeterminedIffMetrizable
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
import TopologyByExample.Theorems.Consolidated.Bohr

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Opit2Ch38To55`

Consolidated from 19 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: BanachCK/Bridge.lean
section _Consolidated_001

/-!
# From continuous linear equivalences to the catalogue's `AreBanachIsomorphicCK`

The catalogue states Banach isomorphism of `C(K)` and `C(L)` through two mutually inverse
bounded linear maps given as bare functions. This file shows that a continuous linear equivalence
`C(K, ℝ) ≃L[ℝ] C(L, ℝ)` of compact spaces yields such a pair.

## Main declarations

* `OpenProblems.Solutions.BanachCK.isBoundedLinearCK_of_clm`: a continuous linear map satisfies
  `IsBoundedLinearCK`.
* `OpenProblems.Solutions.BanachCK.areBanachIsomorphicCK_of_clE`: the bridge.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.BanachCK

open scoped Topology
open TopologyByExample.OpenProblems.Opit2Ch38To55

/-- A continuous linear map `C(K) →L C(L)` of compact spaces is a bounded linear operator in the
sense of the catalogue. -/
theorem isBoundedLinearCK_of_clm {K : Type*} [TopologicalSpace K] [CompactSpace K]
    {L : Type*} [TopologicalSpace L] [CompactSpace L] (T : C(K, ℝ) →L[ℝ] C(L, ℝ)) :
    IsBoundedLinearCK (fun f => T f) := by
  refine ⟨fun f g y => ?_, fun c f y => ?_, ‖T‖, T.opNorm_nonneg, fun f r hr hf y => ?_⟩
  · have : (⟨fun x => f x + g x, f.continuous.add g.continuous⟩ : C(K, ℝ)) = f + g := rfl
    simp only [this, map_add]; rfl
  · have : (⟨fun x => c * f x, (continuous_const : Continuous fun _ : K => c).mul f.continuous⟩ :
        C(K, ℝ)) = c • f := rfl
    simp only [this, map_smul]; rfl
  · have hn : ‖f‖ ≤ r := (ContinuousMap.norm_le _ hr).2 fun x => by simpa using hf x
    calc |T f y| = ‖T f y‖ := (Real.norm_eq_abs _).symm
      _ ≤ ‖T f‖ := (T f).norm_coe_le_norm y
      _ ≤ ‖T‖ * ‖f‖ := T.le_opNorm f
      _ ≤ ‖T‖ * r := mul_le_mul_of_nonneg_left hn T.opNorm_nonneg

/-- A continuous linear equivalence `C(K) ≃L C(L)` of compact spaces gives the catalogue's
`AreBanachIsomorphicCK K L`. -/
theorem areBanachIsomorphicCK_of_clE {K : Type} [TopologicalSpace K] [CompactSpace K]
    {L : Type} [TopologicalSpace L] [CompactSpace L] (e : C(K, ℝ) ≃L[ℝ] C(L, ℝ)) :
    AreBanachIsomorphicCK K L :=
  ⟨fun f => e f, fun g => e.symm g,
    isBoundedLinearCK_of_clm (e : C(K, ℝ) →L[ℝ] C(L, ℝ)),
    isBoundedLinearCK_of_clm (e.symm : C(L, ℝ) →L[ℝ] C(K, ℝ)),
    fun f => e.symm_apply_apply f, fun g => e.apply_symm_apply g⟩

end TopologyByExample.OpenProblems.Solutions.BanachCK

end
end _Consolidated_001

-- Source: Bohr/Syndetic.lean
section _Consolidated_002

/-!
# From a finite colouring of the integers to a syndetic set

This is the reduction in Corollary 2 of *A Bohr recurrent set of integers with
a finitely colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss,
submitting contributor). We give a direct proof by induction on the palette.
If a colour class is not syndetic, translate the colouring to avoid this colour
on any prescribed finite window. An ultrafilter limit of such translates drops
the colour and preserves every forbidden distance. Eventually a colour class
must be syndetic.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

open Opit2Ch38To55 Filter

private theorem reduce_palette {C : Type} [Finite C] (P : Finset C) (c : ℤ → C)
    (hc : ∀ x, c x ∈ P)
    (h : ∀ U ∈ @nhds ℤ (addBohrTopology ℤ) 0, ∃ s ∈ U, ∀ x, c (x + s) ≠ c x) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  classical
  induction P using Finset.strongInductionOn generalizing c with
  | _ P ih =>
    intro hall
    let A := {x : ℤ | c x = c 0}
    have hn : ¬ ∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ A := by
      intro ha
      obtain ⟨_, ⟨a,ha',b,hb,rfl⟩, hs⟩ := h _ (hall A ha)
      apply hs b
      rw [add_comm, sub_add_cancel]
      exact (show c a = c 0 from ha').trans (show c b = c 0 from hb).symm
    push Not at hn
    choose t ht using hn
    let p : Ultrafilter (Finset ℤ) := Ultrafilter.of atTop
    have he (x : ℤ) : ∃ i, ∀ᶠ F in p, c (t F + x) = i :=
      Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_, rfl⟩)
    choose d hd using he
    apply ih (P.erase (c 0)) (Finset.erase_ssubset (hc 0)) d _ _ hall
    · intro x
      have hx : ∀ᶠ F : Finset ℤ in p, -x ∈ F :=
        (eventually_ge_atTop ({-x} : Finset ℤ)).filter_mono (Ultrafilter.of_le atTop)
          |>.mono fun _ hF ↦ hF (Finset.mem_singleton_self _)
      obtain ⟨F,hF,hx'⟩ := ((hd x).and hx).exists
      rw [← hF, Finset.mem_erase]
      refine ⟨?_, hc _⟩
      simpa [A] using ht F (-x) hx'
    · intro U hu
      obtain ⟨s,hs,hs'⟩ := h U hu
      refine ⟨s,hs,fun x hx ↦ ?_⟩
      obtain ⟨F,hF,hx'⟩ := ((hd (x+s)).and (hd x)).exists
      apply hs' (t F + x)
      rw [add_assoc, hF, hx, hx']

/-- The finite-colouring criterion for disproving the syndetic difference-set assertion. -/
public theorem not_syndetic_of_coloring {C : Type} [Finite C] (c : ℤ → C)
    (h : ∀ U ∈ @nhds ℤ (addBohrTopology ℤ) 0, ∃ s ∈ U, ∀ x, c (x + s) ≠ c x) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  let _ := Fintype.ofFinite C
  exact reduce_palette Finset.univ c (fun x ↦ Finset.mem_univ _) h

end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_002

-- Source: Glasner/Dynamics.lean
section _Consolidated_003

/-!
# Syndetic return times and fixed points

In any nonempty compact flow of the integers there is a point whose return times
to each neighborhood are syndetic. Indeed each orbit in a minimal closed invariant
set meets the neighborhood, so finitely many translates cover the minimal set.

For a group acting continuously, each difference of two return times supplies
a power of the chosen element that sends some point of the neighborhood back
into it. Density of these powers forces every group element to fix the point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.Glasner

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [Nonempty X]

/-- Every continuous integer action on a nonempty compact space has a point
with syndetic returns. -/
theorem exists_syndetic_point (T : ℤ → X → X) (hc : ∀ n, Continuous (T n))
    (hz : ∀ x, T 0 x = x) (ha : ∀ m n x, T m (T n x) = T (m + n) x) :
    ∃ y : X, ∀ V : Set X, IsOpen V → y ∈ V →
      ∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, T (n - f) y ∈ V := by
  let S := {K : Set X | IsClosed K ∧ K.Nonempty ∧ ∀ n, MapsTo (T n) K K}
  have chain (c : Set (Set X)) (hs : c ⊆ S) (h : IsChain (· ⊆ ·) c) (hne : c.Nonempty) :
      ∃ L ∈ S, ∀ K ∈ c, L ⊆ K := by
    have := hne.to_subtype
    have hcl : ∀ K ∈ c, IsClosed K := fun _ hk ↦ (hs hk).1
    have hdesc : IsChain (· ⊇ ·) c := h.symm
    have hne' : (⋂₀ c).Nonempty :=
      IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed hdesc.directedOn
        (fun _ hk ↦ (hs hk).2.1) (fun _ hk ↦ (hcl _ hk).isCompact) hcl
    refine ⟨⋂₀ c, ⟨isClosed_sInter hcl, hne', ?_⟩, fun _ hk ↦ sInter_subset_of_mem hk⟩
    exact fun n _ hx ↦ mem_sInter.mpr fun _ hk ↦
      (hs hk).2.2 n (mem_sInter.mp hx _ hk)
  obtain ⟨K, _, ⟨hK, hne, hT⟩, hmin⟩ := zorn_superset_nonempty S chain univ
    ⟨isClosed_univ, univ_nonempty, fun _ _ _ ↦ mem_univ _⟩
  obtain ⟨y, hy⟩ := hne
  refine ⟨y, fun V hv hyv ↦ ?_⟩
  let U (f : ℤ) := T (-f) ⁻¹' V
  have hopen (f : ℤ) : IsOpen (U f) := hv.preimage (hc _)
  have hcover : K ⊆ ⋃ f, U f := by
    by_contra h
    obtain ⟨x, hx, hx'⟩ := not_subset.mp h
    have hm : K \ (⋃ f, U f) ∈ S := by
      refine ⟨hK.sdiff (isOpen_iUnion hopen), ⟨x, hx, hx'⟩, fun n z hz' ↦ ⟨hT n hz'.1, ?_⟩⟩
      intro ht
      obtain ⟨f, hf⟩ := mem_iUnion.mp ht
      apply hz'.2
      refine mem_iUnion.mpr ⟨f - n, ?_⟩
      change T (-f) (T n z) ∈ V at hf
      change T (-(f - n)) z ∈ V
      rwa [ha, show -f + n = -(f - n) by omega] at hf
    have hbad := (hmin hm sdiff_subset hy).2
    apply hbad
    exact mem_iUnion.mpr ⟨0, show T (-0) y ∈ V by simpa only [neg_zero, hz] using hyv⟩
  obtain ⟨F, hF⟩ := hK.isCompact.elim_finite_subcover U hopen hcover
  refine ⟨F, fun n ↦ ?_⟩
  obtain ⟨f, hf, hfy⟩ := mem_iUnion₂.mp (hF (hT n hy))
  refine ⟨f, hf, ?_⟩
  change T (-f) (T n y) ∈ V at hfy
  rwa [ha, show -f + n = n - f by omega] at hfy

/-- Density of the powers indexed by each syndetic difference set forces a fixed point
in every nonempty compact Hausdorff flow. -/
theorem extremely_of_dense_differences {G : Type} [Group G] [TopologicalSpace G] (a : G)
    (hd : ∀ S : Set ℤ, (∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) →
      Dense ((fun n : ℤ ↦ a ^ n) '' {d : ℤ | ∃ x ∈ S, ∃ y ∈ S, d = x - y})) :
    IsExtremelyAmenable G := by
  rintro X t act hcompact hsep hne ⟨hc, hone, hmul⟩
  let T (n : ℤ) := act (a ^ n)
  have ht (n : ℤ) : Continuous (T n) := hc.comp (continuous_const.prodMk continuous_id)
  have hz (x : X) : T 0 x = x := by simp only [zpow_ofNat, pow_zero, hone, T]
  have ha (m n : ℤ) (x : X) : T m (T n x) = T (m + n) x := by
    unfold T
    rw [zpow_add, hmul]
  obtain ⟨y, hy⟩ := exists_syndetic_point T ht hz ha
  refine ⟨y, fun g ↦ ?_⟩
  by_contra h
  obtain ⟨U, V, hu, hv, hgy, hyv, huv⟩ := t2_separation h
  obtain ⟨W, D, hw, hd', hgw, hyd, hsub⟩ := isOpen_prod_iff.mp (hu.preimage hc) g y hgy
  let S := {n : ℤ | T n y ∈ D ∩ V}
  have hs := hd S (hy (D ∩ V) (hd'.inter hv) ⟨hyd, hyv⟩)
  obtain ⟨_, hw', d, ⟨i, hi, j, hj, rfl⟩, rfl⟩ := hs.inter_open_nonempty W hw ⟨g, hgw⟩
  have hmem : T (i - j) (T j y) ∈ U := hsub (show (a ^ (i - j), T j y) ∈ W ×ˢ D from
    ⟨hw', hj.1⟩)
  rw [ha, sub_add_cancel] at hmem
  exact Set.disjoint_left.mp huv hmem hi.2

end TopologyByExample.Glasner

end
end _Consolidated_003

-- Source: IsometryGroups/UnitarySOT.lean
section _Consolidated_004

/-!
# The unitary group of a complex inner product space with the strong operator topology

For a complex inner product space `V`, `UnitarySOT V` is the group `V ≃ₗᵢ[ℂ] V` of surjective
`ℂ`-linear isometries (unitary operators) of `V`, with the topology of pointwise convergence
(the strong operator topology), induced by the coercion to `V → V`. We show that it is a
topological group: evaluation `(T, y) ↦ T y` is jointly continuous because every isometry is
`1`-Lipschitz, which gives continuity of composition, and continuity of inversion follows from
the identity
`‖T⁻¹ x - T₀⁻¹ x‖ = ‖T₀ y - T y‖` with `y = T₀⁻¹ x`. These are standard facts.

We also identify `UnitarySOT V` with the space `UnitaryOp V` of the open-problem modules
(`unitarySOTHomeomorph`), compatibly with the group structure. This file adapts
`TopologyByExample.OpenProblems.Solutions.TbeOp2409.IsoGroup`, which treats real isometries.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.IsometryGroups

variable (V : Type*) [NormedAddCommGroup V] [InnerProductSpace ℂ V]

/-- The unitary group of `V` with the strong operator topology. -/
def UnitarySOT : Type _ := V ≃ₗᵢ[ℂ] V

namespace UnitarySOT

/-- The group structure: composition of isometries. -/
instance : Group (UnitarySOT V) := inferInstanceAs (Group (V ≃ₗᵢ[ℂ] V))

/-- Elements of `UnitarySOT V` act as bijections of `V`. -/
instance : EquivLike (UnitarySOT V) V V := inferInstanceAs (EquivLike (V ≃ₗᵢ[ℂ] V) V V)

/-- The strong operator topology: the topology of pointwise convergence. -/
instance : TopologicalSpace (UnitarySOT V) :=
  TopologicalSpace.induced (fun T : UnitarySOT V => (T : V → V)) inferInstance

variable {V}

/-- An element of `UnitarySOT V` as a linear isometry equivalence. -/
def toLIE (T : UnitarySOT V) : V ≃ₗᵢ[ℂ] V := T

/-- `toLIE` does not change the underlying map. -/
@[simp] theorem coe_toLIE (T : UnitarySOT V) : ⇑(toLIE T) = ⇑T := rfl

/-- Multiplication is composition. -/
theorem mul_apply (S T : UnitarySOT V) (x : V) : (S * T) x = S (T x) := rfl

/-- The identity element is the identity map. -/
theorem one_apply (x : V) : (1 : UnitarySOT V) x = x := rfl

/-- The inverse undoes the isometry. -/
theorem inv_apply_self (T : UnitarySOT V) (x : V) : T⁻¹ (T x) = x := by
  rw [← mul_apply, inv_mul_cancel, one_apply]

/-- The isometry undoes its inverse. -/
theorem apply_inv_self (T : UnitarySOT V) (x : V) : T (T⁻¹ x) = x := by
  rw [← mul_apply, mul_inv_cancel, one_apply]

/-- Elements of `UnitarySOT V` preserve distances. -/
theorem dist_apply (T : UnitarySOT V) (x y : V) : dist (T x) (T y) = dist x y :=
  (toLIE T).dist_map x y

/-- Elements of `UnitarySOT V` preserve norms. -/
theorem norm_apply (T : UnitarySOT V) (x : V) : ‖T x‖ = ‖x‖ := (toLIE T).norm_map x

/-- The coercion to `V → V` is continuous. -/
theorem continuous_coe : Continuous (fun T : UnitarySOT V => (T : V → V)) :=
  continuous_induced_dom

/-- Evaluation at a point is continuous. -/
theorem continuous_eval_const (x : V) : Continuous (fun T : UnitarySOT V => T x) :=
  (continuous_apply x).comp continuous_coe

/-- A map into `UnitarySOT V` is continuous as soon as all its evaluations are. -/
theorem continuous_of_eval {X : Type*} [TopologicalSpace X] {g : X → UnitarySOT V}
    (h : ∀ x : V, Continuous fun a => g a x) : Continuous g :=
  continuous_induced_rng.2 (continuous_pi h)

/-- Evaluation is jointly continuous for the strong operator topology on isometries. -/
theorem continuous_eval : Continuous (fun p : UnitarySOT V × V => p.1 p.2) := by
  refine continuous_iff_continuousAt.2 fun ⟨T₀, y₀⟩ => ?_
  refine tendsto_iff_dist_tendsto_zero.2 ?_
  have h₁ : Tendsto (fun p : UnitarySOT V × V => dist p.2 y₀) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (continuous_snd.dist
      (continuous_const : Continuous fun _ : UnitarySOT V × V => y₀)).tendsto (T₀, y₀)
  have h₂ : Tendsto (fun p : UnitarySOT V × V => dist (p.1 y₀) (T₀ y₀)) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (((continuous_eval_const y₀).comp continuous_fst).dist
      (continuous_const : Continuous fun _ : UnitarySOT V × V => T₀ y₀)).tendsto (T₀, y₀)
  refine squeeze_zero (fun _ => dist_nonneg) (fun p => ?_) (by simpa using h₁.add h₂)
  calc dist (p.1 p.2) (T₀ y₀) ≤ dist (p.1 p.2) (p.1 y₀) + dist (p.1 y₀) (T₀ y₀) :=
        dist_triangle _ _ _
    _ = dist p.2 y₀ + dist (p.1 y₀) (T₀ y₀) := by rw [dist_apply]

/-- Composition is jointly continuous for the strong operator topology. -/
instance : ContinuousMul (UnitarySOT V) where
  continuous_mul := continuous_of_eval fun _ =>
    continuous_eval.comp (continuous_fst.prodMk
      (continuous_eval.comp (continuous_snd.prodMk continuous_const)))

/-- Inversion is continuous for the strong operator topology. -/
instance : ContinuousInv (UnitarySOT V) where
  continuous_inv := by
    refine continuous_of_eval fun x => continuous_iff_continuousAt.2 fun T₀ => ?_
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have h : Tendsto (fun T : UnitarySOT V => dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x))) (𝓝 T₀) (𝓝 0) := by
      simpa using ((continuous_const : Continuous fun _ : UnitarySOT V => T₀ (T₀⁻¹ x)).dist
        (continuous_eval_const (T₀⁻¹ x))).tendsto T₀
    refine h.congr fun T => ?_
    change dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x)) = dist (T⁻¹ x) (T₀⁻¹ x)
    rw [apply_inv_self, ← dist_apply T (T⁻¹ x) (T₀⁻¹ x), apply_inv_self]

/-- The unitary group with the strong operator topology is a topological group. -/
instance : IsTopologicalGroup (UnitarySOT V) where

/-- An element of `UnitarySOT V` as an element of `UnitaryOp V`. -/
def toUnitaryOp (T : UnitarySOT V) : UnitaryOp V :=
  ⟨T, fun x y => map_add (toLIE T) x y, fun c x => map_smul (toLIE T) c x,
    EquivLike.bijective T, norm_apply T⟩

/-- An element of `UnitaryOp V` as an element of `UnitarySOT V`. -/
noncomputable def ofUnitaryOp (T : UnitaryOp V) : UnitarySOT V :=
  show V ≃ₗᵢ[ℂ] V from
  { toLinearEquiv := LinearEquiv.ofBijective
      { toFun := T.val, map_add' := T.property.1, map_smul' := T.property.2.1 }
      T.property.2.2.1
    norm_map' := T.property.2.2.2 }

variable (V) in
/-- The strong operator topology on `UnitarySOT V` agrees with that of `UnitaryOp V`. -/
noncomputable def unitarySOTHomeomorph : UnitarySOT V ≃ₜ UnitaryOp V where
  toFun := toUnitaryOp
  invFun := ofUnitaryOp
  left_inv _ := DFunLike.ext _ _ fun _ => rfl
  right_inv _ := rfl
  continuous_toFun := continuous_coe.subtype_mk _
  continuous_invFun := continuous_induced_rng.2 continuous_subtypeVal

/-- The identification with `UnitaryOp V` does not change the underlying map. -/
@[simp] theorem unitarySOTHomeomorph_apply_val (T : UnitarySOT V) :
    (unitarySOTHomeomorph V T).val = ⇑T := rfl

end UnitarySOT

end TopologyByExample.OpenProblems.Solutions.IsometryGroups

end
end _Consolidated_004

-- Source: SubsequentialIndependent.lean
section _Consolidated_005

/-!
# Independent clopens from a Cantor quotient

Following Theorem 1.4 of Koszmider and Shelah, assign an independent Boolean coordinate to each
finite binary string. A node is marked when its coordinate is true and all its proper prefixes
have false coordinates. Incomparable nodes can be marked simultaneously. The subsequential
completeness property applied along the even levels of a branch yields a clopen separator.
The resulting separators, one per branch, form an independent family.
See *Independent families in Boolean algebras with some separation properties*,
Algebra Universalis 69 (2013), 305–312, DOI 10.1007/s00012-013-0227-2.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology Function Cardinal
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SubsequentialIndependent

private abbrev Branch := ℕ → Bool
private abbrev Node := (n : ℕ) × (Fin n → Bool)

private noncomputable def number : Node ↪ ℕ :=
  ⟨_, (Countable.exists_injective_nat Node).choose_spec⟩

private def initialNode (a : Branch) (n : ℕ) : Node := ⟨n, fun i => a i⟩

private theorem prefix_eq_len {a b : Branch} {m n : ℕ}
    (h : initialNode a m = initialNode b n) : m = n :=
  congrArg Sigma.fst h

private theorem prefix_eq_bit {a b : Branch} {m n i : ℕ} (h : initialNode a m = initialNode b n)
    (hi : i < m) : a i = b i := by
  obtain rfl := prefix_eq_len h
  have e : (fun j : Fin m => a j) = (fun j : Fin m => b j) :=
    eq_of_heq (Sigma.mk.inj_iff.mp h).2
  exact congrFun e ⟨i, hi⟩

private def marked {K : Type} (f : K → Branch) (a : Branch) (n : ℕ) : Set K :=
  {x | f x (number (initialNode a n)) = true ∧ ∀ i < n, f x (number (initialNode a i)) = false}

private theorem marked_clopen {K : Type} [TopologicalSpace K] {f : K → Branch}
    (hf : Continuous f) (a : Branch) (n : ℕ) : IsClopen (marked f a n) := by
  have h (i : ℕ) (v : Bool) : IsClopen {x : K | f x i = v} :=
    (isClopen_discrete ({v} : Set Bool)).preimage ((continuous_apply i).comp hf)
  have he : marked f a n = {x | f x (number (initialNode a n)) = true} ∩
      ⋂ i ∈ Finset.range n, {x | f x (number (initialNode a i)) = false} := by
    ext x
    simp only [marked, mem_ofPred_eq, Finset.mem_range, mem_inter_iff, mem_iInter]
  rw [he]
  exact (h _ _).inter (isClopen_biInter_finset fun _ _ => h _ _)

private theorem disjoint_marked {K : Type} (f : K → Branch) (a : Branch)
    {m n : ℕ} (hmn : m ≠ n) : Disjoint (marked f a m) (marked f a n) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  rcases lt_or_gt_of_ne hmn with h | h
  · exact Bool.noConfusion (hx.1.symm.trans (hy.2 _ h))
  · exact Bool.noConfusion (hy.1.symm.trans (hx.2 _ h))

private theorem separate (S : Finset Branch) :
    ∃ N : ℕ, ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ∃ i < N, a i ≠ b i := by
  classical
  let d (a b : Branch) := if h : ∃ i, a i ≠ b i then Nat.find h + 1 else 0
  refine ⟨S.sup (fun a => S.sup (d a)), ?_⟩
  intro a ha b hb hne
  have h : ∃ i, a i ≠ b i := Function.ne_iff.mp hne
  refine ⟨Nat.find h, ?_, Nat.find_spec h⟩
  have h1 : d a b ≤ S.sup (d a) := Finset.le_sup hb
  have h2 : S.sup (d a) ≤ S.sup (fun a => S.sup (d a)) :=
    Finset.le_sup (f := fun a => S.sup (d a)) ha
  exact lt_of_lt_of_le (by simp [d, h]) (h1.trans h2)

private theorem simultaneous {K : Type} {f : K → Branch} (hsurj : Surjective f)
    (S : Finset Branch) (N : ℕ)
    (hsep : ∀ a ∈ S, ∀ b ∈ S, a ≠ b → ∃ i < N, a i ≠ b i)
    (L : Branch → ℕ) (hL : ∀ a, N ≤ L a) :
    ∃ x : K, ∀ a ∈ S, x ∈ marked f a (L a) := by
  classical
  let v (i : ℕ) : Bool := decide (∃ a ∈ S, number (initialNode a (L a)) = i)
  obtain ⟨x, hx⟩ := hsurj v
  refine ⟨x, fun a ha => ⟨?_, ?_⟩⟩
  · rw [hx]
    exact decide_eq_true ⟨a, ha, rfl⟩
  · intro k hk
    rw [hx]
    apply decide_eq_false
    rintro ⟨b, hb, he⟩
    have hp := number.injective he
    have hl := prefix_eq_len hp
    by_cases heq : a = b
    · subst b
      omega
    · obtain ⟨i, hi, hab⟩ := hsep a ha b hb heq
      exact hab (prefix_eq_bit hp (hi.trans_le (hL b))).symm

/-- A Cantor quotient and subsequential completeness of the clopens produce a continuum-sized
independent family. -/
theorem independent_of_cantor_quotient {K : Type} [TopologicalSpace K]
    (f : K → ℕ → Bool) (hf : Continuous f) (hsurj : Surjective f)
    (hscp : ∀ U : ℕ → Set K, (∀ n, IsClopen (U n)) →
      Pairwise (fun m n => Disjoint (U m) (U n)) →
      ∃ M : Set ℕ, M.Infinite ∧ IsOpen (closure (⋃ n ∈ M, U n))) :
    ∃ ℐ : Set (Set K), #ℐ = 𝔠 ∧ (∀ U ∈ ℐ, IsClopen U) ∧
      ∀ (F G : Finset (Set K)), (↑F : Set (Set K)) ⊆ ℐ → (↑G : Set (Set K)) ⊆ ℐ →
        Disjoint F G → ((⋂ U ∈ F, U) ∩ (⋂ V ∈ G, Vᶜ)).Nonempty := by
  classical
  have hsel (a : Branch) := hscp (fun n => marked f a (2 * n))
    (fun _ => marked_clopen hf _ _) (fun _ _ h => disjoint_marked _ _ (by omega))
  choose M hM ho using hsel
  let B (a : Branch) := closure (⋃ n ∈ M a, marked f a (2 * n))
  have hp (a : Branch) {n : ℕ} (hn : n ∈ M a) : marked f a (2 * n) ⊆ B a :=
    fun _ hx => subset_closure (mem_iUnion₂.mpr ⟨n, hn, hx⟩)
  have hm (a : Branch) (n : ℕ) : marked f a (2 * n + 1) ⊆ (B a)ᶜ := by
    have hh : (⋃ k ∈ M a, marked f a (2 * k)) ⊆ (marked f a (2 * n + 1))ᶜ := by
      intro x hx
      obtain ⟨k, _, hk⟩ := mem_iUnion₂.mp hx
      exact (Set.disjoint_left.mp (disjoint_marked f a (m := 2 * k) (n := 2 * n + 1) (by omega))) hk
    exact fun _ hx hy => (closure_minimal hh (marked_clopen hf a _).isOpen.isClosed_compl hy) hx
  have realize (S : Finset Branch) (T : Set Branch) :
      ∃ x : K, ∀ a ∈ S, x ∈ B a ↔ a ∈ T := by
    obtain ⟨N, hN⟩ := separate S
    choose q hq hqN using fun a => (hM a).exists_gt N
    let L (a : Branch) := if a ∈ T then 2 * q a else 2 * q a + 1
    obtain ⟨x, hx⟩ := simultaneous hsurj S N hN L (fun a => by
      have := hqN a
      dsimp only [L]
      split <;> omega)
    refine ⟨x, fun a ha => ?_⟩
    by_cases ht : a ∈ T
    · exact iff_of_true (hp a (hq a) (by simpa only [ht, ↓reduceIte, L] using hx a ha)) ht
    · exact iff_of_false (hm a (q a) (by simpa only [ht, ↓reduceIte, L] using hx a ha)) ht
  have hinj : Injective B := by
    intro a b h
    by_contra hab
    obtain ⟨x, hx⟩ := realize {a, b} {a}
    have ha := (hx a (by simp)).mpr (mem_singleton _)
    have hb := (hx b (by simp)).mp (h ▸ ha)
    exact hab (mem_singleton_iff.mp hb).symm
  refine ⟨range B, ?_, ?_, ?_⟩
  · calc
      #(range B) = #Branch := by simpa only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
          prod_const, lift_eq_id, id_eq, mk_eq_aleph0,
          two_power_aleph0] using Cardinal.mk_range_eq_of_injective hinj
      _ = 𝔠 := by simp only [Branch, mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat,
          prod_const, lift_eq_id, id_eq, mk_eq_aleph0, two_power_aleph0]
  · rintro _ ⟨a, rfl⟩
    exact ⟨isClosed_closure, ho a⟩
  · intro F G hF hG hdisj
    let idx := invFun B
    have hi {U : Set K} (hU : U ∈ range B) : B (idx U) = U := invFun_eq hU
    obtain ⟨x, hx⟩ := realize ((F ∪ G).image idx) {a | B a ∈ F}
    refine ⟨x, mem_iInter₂.mpr (fun U hU => ?_), mem_iInter₂.mpr (fun V hV => ?_)⟩
    · have hy := hx (idx U) (Finset.mem_image_of_mem _ (Finset.mem_union_left _ hU))
      simpa [hi (hF hU)] using hy.mpr (show B (idx U) ∈ F by simpa [hi (hF hU)] using hU)
    · have hy := hx (idx V) (Finset.mem_image_of_mem _ (Finset.mem_union_right _ hV))
      intro hv
      have hVF := hy.mp (show x ∈ B (idx V) by simpa only [hi (hG hV)] using hv)
      exact Finset.disjoint_left.mp hdisj (show V ∈ F by simpa [hi (hG hV)] using hVF) hV

end TopologyByExample.OpenProblems.Solutions.SubsequentialIndependent

end
end _Consolidated_005

-- Source: TbeOp0462.lean
section _Consolidated_006

/-!
# TBE-OP-0462: No separable reflexive Banach space is uniformly universal

Problem TBE-OP-0462 (`Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach`,
from Megrelishvili, *Open Problems in Topology II* (2007), Ch. 43, Question 6.5, p. 430) asks
whether there exists a separable reflexive real Banach space `U` into which every separable real
Banach space uniformly embeds. The answer is no, in ZFC.

This formalizes the theorem of N. J. Kalton, *Coarse and uniform embeddings into reflexive spaces*,
Quart. J. Math. 58 (2007), 393–414, Theorem 3.6, showing that `c₀` does not uniformly embed into
any reflexive real Banach space `U`.

## The proof

1. Realize `c₀` as the closed linear subspace `C0` of `ℕ →ᵇ ℝ` (with discrete `ℕ`) consisting of
   sequences tending to `0`, proving `CompleteSpace C0` and `SeparableSpace C0` (via finitely
   supported rational sequences).
2. From a uniform embedding `f : C0 → U`, extract `δ > 0` (`‖x - y‖ ≥ 1 → ‖f x - f y‖ ≥ δ`),
   `k ≥ 1` (`‖x - y‖ ≤ 1/k → ‖f x - f y‖ < δ/3`), and a uniform bound `M` for `‖f x‖` on the
   unit ball `‖x‖ ≤ 1`.
3. Define the summing-basis map `F : Inc k → U` on strictly increasing `k`-tuples by
   `F a := f ((1/k) • ∑ j, s_{a j})`, where `s_m` is the indicator of `{0, ..., m}`. Then
   `‖F a‖ ≤ M`, strictly interlacing tuples satisfy `‖F a - F b‖ < δ/3`, and separated tuples
   (`a_{k-1} < b_0`) satisfy `‖F a - F b‖ ≥ δ`.
4. Fix a free ultrafilter `𝒰 ≤ atTop` on `ℕ`. Using `IsReflexiveBanach U` and Hahn–Banach
   separation, define weak `𝒰`-limits `G_j : Inc j → U` backwards for `j = k, ..., 0`, with
   `w := G_0 ∅` and `G_r b ∈ closure (convexHull ℝ {G_{r+1} (b ⌢ m) | c < m})` for every `c`.
5. A `k`-step convex interlacing induction finds for every `N₀` a tuple `a ∈ Inc k` with
   `N₀ ≤ a 0` and `‖F a - w‖ < 5δ/12`. Applying this twice yields separated tuples `a, a'` with
   `δ ≤ ‖F a - F a'‖ < 5δ/6`, a contradiction.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology Metric TopologicalSpace
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0462

open Opit2Ch38To55

/-! ### 1. The separable real Banach space `c₀` -/

/-- The subspace `c₀ ⊆ (ℕ →ᵇ ℝ)` of real sequences vanishing at infinity. -/
private def c0Sub : Submodule ℝ (ℕ →ᵇ ℝ) where
  carrier := {f : ℕ →ᵇ ℝ | Tendsto f atTop (𝓝 0)}
  add_mem' {f g} hf hg := by
    change Tendsto (fun n ↦ f n + g n) atTop (𝓝 0)
    simpa only [add_zero] using hf.add hg
  zero_mem' := tendsto_const_nhds
  smul_mem' c {f} hf := by
    change Tendsto (fun n ↦ c * f n) atTop (𝓝 0)
    simpa only [mul_zero] using hf.const_mul c

private abbrev C0 : Type := c0Sub

private lemma isClosed_c0Sub : IsClosed (c0Sub : Set (ℕ →ᵇ ℝ)) := by
  rw [← closure_eq_iff_isClosed]
  refine Subset.antisymm (fun f hf ↦ ?_) subset_closure
  rw [Metric.mem_closure_iff] at hf
  change Tendsto f atTop (𝓝 0)
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨g, hg, hdist⟩ := hf (ε / 2) (half_pos hε)
  change Tendsto g atTop (𝓝 0) at hg
  rw [Metric.tendsto_atTop] at hg
  obtain ⟨N, hN⟩ := hg (ε / 2) (half_pos hε)
  refine ⟨N, fun n hn ↦ ?_⟩
  have h1 : dist (f n) (g n) ≤ dist f g := BoundedContinuousFunction.dist_coe_le_dist n
  have h2 : dist (g n) 0 < ε / 2 := hN n hn
  calc dist (f n) 0 ≤ dist (f n) (g n) + dist (g n) 0 := dist_triangle _ _ _
    _ < ε / 2 + ε / 2 := add_lt_add (lt_of_le_of_lt h1 hdist) h2
    _ = ε := add_halves ε

private lemma completeSpace_C0 : CompleteSpace C0 :=
  isClosed_c0Sub.completeSpace_coe

/-- Embed finite lists of rational pairs `(z, d) ↦ (z : ℝ) / (d : ℝ)` into `C0`. -/
private noncomputable def listRatToC0 (L : List (ℤ × ℕ)) : C0 :=
  let eval : ℕ → ℝ := fun i ↦
    match L[i]? with
    | some p => (p.1 : ℝ) / (p.2 : ℝ)
    | none => 0
  let B : ℝ := ∑ i ∈ Finset.range L.length, ‖eval i‖
  ⟨BoundedContinuousFunction.mkOfBound
      ⟨eval, continuous_of_discreteTopology⟩
      (2 * B)
      (fun i j ↦ by
        have hle : ∀ t : ℕ, ‖eval t‖ ≤ B := fun t ↦ by
          by_cases ht : t < L.length
          · exact Finset.single_le_sum (fun _ _ ↦ norm_nonneg _) (Finset.mem_range.mpr ht)
          · have hnone : L[t]? = none := List.getElem?_eq_none (Nat.le_of_not_lt ht)
            have h0 : eval t = 0 := by simp only [hnone, eval]
            rw [h0, norm_zero]
            exact Finset.sum_nonneg fun _ _ ↦ norm_nonneg _
        calc dist (eval i) (eval j) ≤ ‖eval i‖ + ‖eval j‖ := by
              rw [dist_eq_norm]; exact norm_sub_le _ _
          _ ≤ B + B := add_le_add (hle i) (hle j)
          _ = 2 * B := (two_mul B).symm),
    by
      change Tendsto eval atTop (𝓝 0)
      rw [Metric.tendsto_atTop]
      intro ε hε
      refine ⟨L.length, fun n hn ↦ ?_⟩
      have hnone : L[n]? = none := List.getElem?_eq_none hn
      have h0 : eval n = 0 := by simp only [hnone, eval]
      simpa only [h0, dist_self, gt_iff_lt] using hε⟩

private lemma separableSpace_C0 : SeparableSpace C0 := by
  refine ⟨⟨range listRatToC0, countable_range _, ?_⟩⟩
  rw [Metric.dense_iff]
  intro x r hr
  have hx : Tendsto x.val atTop (𝓝 0) := x.property
  rw [Metric.tendsto_atTop] at hx
  obtain ⟨M, hM⟩ := hx (r / 2) (half_pos hr)
  have hrat : ∀ i : ℕ, ∃ q : ℚ, |(q : ℝ) - x.val i| < r / 2 := fun i ↦ by
    obtain ⟨q, h1, h2⟩ := exists_rat_btwn (show x.val i - r / 2 < x.val i + r / 2 by linarith)
    refine ⟨q, abs_lt.mpr ⟨by linarith, by linarith⟩⟩
  let L : List (ℤ × ℕ) := List.ofFn fun i : Fin M ↦
    let q := Classical.choose (hrat i.val)
    (q.num, q.den)
  refine ⟨listRatToC0 L, ?_, mem_range_self L⟩
  rw [Metric.mem_ball, Subtype.dist_eq, dist_eq_norm]
  have hnorm : ‖(listRatToC0 L).val - x.val‖ ≤ r / 2 := by
    rw [BoundedContinuousFunction.norm_le (le_of_lt (half_pos hr))]
    intro i
    change |(listRatToC0 L).val i - x.val i| ≤ r / 2
    by_cases hi : i < M
    · have hlen : i < L.length := by simpa [L] using hi
      have hget :
          L[i]? = some ((Classical.choose (hrat i)).num, (Classical.choose (hrat i)).den) := by
        rw [List.getElem?_eq_getElem hlen]
        simp only [List.getElem_ofFn, L]
      have hval : (listRatToC0 L).val i = ((Classical.choose (hrat i) : ℚ) : ℝ) := by
        change (match L[i]? with | some p => (p.1 : ℝ) / (p.2 : ℝ) | none => 0) = _
        rw [hget]
        exact (Rat.cast_def _).symm
      rw [hval]
      exact le_of_lt (Classical.choose_spec (hrat i))
    · have hlen : L.length ≤ i := by simpa [L] using Nat.le_of_not_lt hi
      have hnone : L[i]? = none := List.getElem?_eq_none hlen
      have hval : (listRatToC0 L).val i = 0 := by
        change (match L[i]? with | some p => (p.1 : ℝ) / (p.2 : ℝ) | none => 0) = 0
        rw [hnone]
      rw [hval, zero_sub, abs_neg]
      have hdist : dist (x.val i) 0 < r / 2 := hM i (Nat.le_of_not_lt hi)
      rw [Real.dist_eq, sub_zero] at hdist
      exact le_of_lt hdist
  linarith

/-! ### 2. Strictly increasing tuples and summing-basis vectors in `C0` -/

/-- Strictly increasing `j`-tuples of natural numbers `[ℕ]^j`. -/
private abbrev Inc (j : ℕ) : Type := {a : Fin j → ℕ // StrictMono a}

private def emptyInc : Inc 0 := ⟨Fin.elim0, fun i ↦ Fin.elim0 i⟩

private def snocInc {r : ℕ} (c : Inc r) (m : ℕ) (hm : ∀ i : Fin r, c.val i < m) : Inc (r + 1) :=
  ⟨Fin.snoc c.val m, by
    intro i j hij
    revert i hij
    refine Fin.lastCases ?_ (fun j' ↦ ?_) j
    · intro i
      refine Fin.lastCases (fun h ↦ (lt_irrefl _ h).elim) (fun i' _ ↦ ?_) i
      simp only [Fin.snoc_castSucc, Fin.snoc_last]
      exact hm i'
    · intro i
      refine Fin.lastCases (fun h ↦ (not_lt_of_ge (Fin.le_last _) h).elim) (fun i' h ↦ ?_) i
      simp only [Fin.snoc_castSucc]
      exact c.property (Fin.castSucc_lt_castSucc_iff.mp h)⟩

private lemma snocInc_castSucc {r : ℕ} (c : Inc r) (m : ℕ) (hm : ∀ i : Fin r, c.val i < m)
    (i : Fin r) : (snocInc c m hm).val i.castSucc = c.val i := by
  simp only [snocInc, Fin.snoc_castSucc]

private lemma snocInc_last {r : ℕ} (c : Inc r) (m : ℕ) (hm : ∀ i : Fin r, c.val i < m) :
    (snocInc c m hm).val (Fin.last r) = m := by
  simp only [snocInc, Fin.snoc_last]

/-- The `m`-th summing-basis element `s_m ∈ C0`: `1` on `{0, ..., m}` and `0` beyond `m`. -/
private noncomputable def sumElem (m : ℕ) : C0 :=
  ⟨BoundedContinuousFunction.mkOfBound
      ⟨fun i ↦ if i ≤ m then (1 : ℝ) else 0, continuous_of_discreteTopology⟩
      1
      (fun i j ↦ by
        by_cases hi : i ≤ m <;> by_cases hj : j ≤ m <;>
          simp [hi, hj, Real.dist_eq]),
    by
      change Tendsto (fun i ↦ if i ≤ m then (1 : ℝ) else 0) atTop (𝓝 0)
      rw [Metric.tendsto_atTop]
      intro ε hε
      refine ⟨m + 1, fun n hn ↦ ?_⟩
      have hnot : ¬ n ≤ m := by omega
      change dist (if n ≤ m then (1 : ℝ) else 0) 0 < ε
      simpa only [hnot, ↓reduceIte, dist_self, gt_iff_lt] using hε⟩

private lemma sumElem_apply (m i : ℕ) :
    (sumElem m).val i = if i ≤ m then (1 : ℝ) else 0 := rfl

/-- Averaged summing-basis vector `y(a) = (1/k) • ∑ j, s_{a j} ∈ C0`. -/
private noncomputable def yVec (k : ℕ) (a : Inc k) : C0 :=
  ((k : ℝ)⁻¹) • ∑ j : Fin k, sumElem (a.val j)

private lemma yVec_apply (k : ℕ) (a : Inc k) (i : ℕ) :
    (yVec k a).val i = ((Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card : ℝ) / (k : ℝ) := by
  have hsum : (∑ j : Fin k, sumElem (a.val j)).val i =
      ∑ j : Fin k, (if i ≤ a.val j then (1 : ℝ) else 0) := by
    have hcoe : (∑ j : Fin k, sumElem (a.val j)).val = ∑ j : Fin k, (sumElem (a.val j)).val :=
      map_sum c0Sub.subtype (fun j : Fin k ↦ sumElem (a.val j)) Finset.univ
    rw [hcoe, FunLike.coe_sum, Finset.sum_apply]
    rfl
  change (k : ℝ)⁻¹ * (∑ j : Fin k, sumElem (a.val j)).val i = _
  rw [hsum, Finset.sum_boole, div_eq_inv_mul]

private lemma norm_yVec_le_one {k : ℕ} (hk : 0 < k) (a : Inc k) : ‖yVec k a‖ ≤ 1 := by
  change ‖(yVec k a).val‖ ≤ 1
  rw [BoundedContinuousFunction.norm_le zero_le_one]
  intro i
  rw [Real.norm_eq_abs, yVec_apply]
  have hkpos : (0 : ℝ) < k := Nat.cast_pos.mpr hk
  have hcard : ((Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card : ℝ) ≤ k := by
    have hle : (Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card ≤ k := by
      simpa using Finset.card_le_univ (Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j)
    exact_mod_cast hle
  have hnonneg : 0 ≤ ((Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j).card : ℝ) / (k : ℝ) :=
    div_nonneg (Nat.cast_nonneg _) (le_of_lt hkpos)
  rw [abs_of_nonneg hnonneg, div_le_one hkpos]
  exact hcard

/-- Strict interlacing of two `k`-tuples: `a 0 < b 0 < a 1 < b 1 < ⋯ < a (k-1) < b (k-1)`. -/
private def Interlaces {k : ℕ} (a b : Inc k) : Prop :=
  (∀ j : Fin k, a.val j < b.val j) ∧
  (∀ (j : Fin k) (hj : j.val + 1 < k), b.val j < a.val ⟨j.val + 1, hj⟩)

private lemma norm_yVec_sub_le_of_interlaces {k : ℕ} (hk : 0 < k) {a b : Inc k}
    (hint : Interlaces a b) : ‖yVec k a - yVec k b‖ ≤ (k : ℝ)⁻¹ := by
  change ‖(yVec k a).val - (yVec k b).val‖ ≤ (k : ℝ)⁻¹
  have hkpos : (0 : ℝ) < k := Nat.cast_pos.mpr hk
  rw [BoundedContinuousFunction.norm_le (inv_nonneg.mpr (le_of_lt hkpos))]
  intro i
  change |(yVec k a).val i - (yVec k b).val i| ≤ (k : ℝ)⁻¹
  rw [yVec_apply, yVec_apply]
  let A : Finset (Fin k) := Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j
  let B : Finset (Fin k) := Finset.univ.filter fun j : Fin k ↦ i ≤ b.val j
  have hAB : A ⊆ B := by
    intro j hj
    rw [Finset.mem_filter] at hj ⊢
    exact ⟨Finset.mem_univ _, le_of_lt (lt_of_le_of_lt hj.2 (hint.1 j))⟩
  have hle1 : A.card ≤ B.card := Finset.card_le_card hAB
  -- Inject `B \ {last}` into `A` via `j ↦ j + 1`.
  let lastFin : Fin k := ⟨k - 1, Nat.sub_lt hk Nat.zero_lt_one⟩
  let B' : Finset (Fin k) := B.erase lastFin
  have hB'le : B'.card ≤ A.card := by
    let shift : Fin k → Fin k := fun j ↦
      if hj : j.val + 1 < k then ⟨j.val + 1, hj⟩ else lastFin
    have himg : B'.image shift ⊆ A := by
      intro x hx
      obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp hx
      have hne : j ≠ lastFin := (Finset.mem_erase.mp hj).1
      have hjB : i ≤ b.val j := (Finset.mem_filter.mp (Finset.mem_erase.mp hj).2).2
      have hjlt : j.val + 1 < k := by
        have hlt : j.val < k := j.isLt
        have hvalne : j.val ≠ k - 1 := fun e ↦ hne (Fin.ext e)
        omega
      simp only [shift, dite_eq_left hjlt]
      exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, le_of_lt (lt_of_le_of_lt hjB (hint.2 j hjlt))⟩
    have hinj : Set.InjOn shift B' := by
      intro j₁ hj₁ j₂ hj₂ heq
      have h1 : j₁.val + 1 < k := by
        have hne : j₁ ≠ lastFin := (Finset.mem_erase.mp hj₁).1
        have hlt : j₁.val < k := j₁.isLt
        have hvalne : j₁.val ≠ k - 1 := fun e ↦ hne (Fin.ext e)
        omega
      have h2 : j₂.val + 1 < k := by
        have hne : j₂ ≠ lastFin := (Finset.mem_erase.mp hj₂).1
        have hlt : j₂.val < k := j₂.isLt
        have hvalne : j₂.val ≠ k - 1 := fun e ↦ hne (Fin.ext e)
        omega
      simp only [shift, dite_eq_left h1, dite_eq_left h2] at heq
      have hval : j₁.val + 1 = j₂.val + 1 := congr_arg Fin.val heq
      exact Fin.ext (Nat.succ.inj hval)
    calc B'.card = (B'.image shift).card := (Finset.card_image_of_injOn hinj).symm
      _ ≤ A.card := Finset.card_le_card himg
  have hle2 : B.card ≤ A.card + 1 := by
    have her : B.card - 1 ≤ B'.card := Finset.pred_card_le_card_erase
    omega
  have hdiff_nonneg : (0 : ℝ) ≤ (B.card : ℝ) - (A.card : ℝ) := by
    have : (A.card : ℝ) ≤ (B.card : ℝ) := Nat.cast_le.mpr hle1
    linarith
  have hdiff_le_one : (B.card : ℝ) - (A.card : ℝ) ≤ 1 := by
    have : (B.card : ℝ) ≤ (A.card : ℝ) + 1 := by exact_mod_cast hle2
    linarith
  rw [← sub_div, abs_div, abs_of_pos hkpos, abs_sub_comm, abs_of_nonneg hdiff_nonneg,
    div_le_iff₀ hkpos, inv_mul_cancel₀ (ne_of_gt hkpos)]
  exact hdiff_le_one

private lemma one_le_norm_yVec_sub_of_sep {k : ℕ} (hk : 0 < k) {a b : Inc k}
    (hsep : a.val ⟨k - 1, Nat.sub_lt hk Nat.zero_lt_one⟩ < b.val ⟨0, hk⟩) :
    1 ≤ ‖yVec k a - yVec k b‖ := by
  let i : ℕ := b.val ⟨0, hk⟩
  have hle : ‖(yVec k a - yVec k b).val i‖ ≤ ‖yVec k a - yVec k b‖ :=
    BoundedContinuousFunction.norm_coe_le_norm (yVec k a - yVec k b).val i
  have ha0 : (yVec k a).val i = 0 := by
    rw [yVec_apply]
    have hemp : (Finset.univ.filter fun j : Fin k ↦ i ≤ a.val j) = ∅ := by
      rw [Finset.filter_eq_empty_iff]
      intro j _
      have hjle : a.val j ≤ a.val ⟨k - 1, Nat.sub_lt hk Nat.zero_lt_one⟩ :=
        a.property.monotone (show j ≤ ⟨k - 1, _⟩ by change j.val ≤ k - 1; omega)
      exact not_le_of_gt (lt_of_le_of_lt hjle hsep)
    simp only [hemp, Finset.card_empty, CharP.cast_eq_zero, zero_div]
  have hb1 : (yVec k b).val i = 1 := by
    rw [yVec_apply]
    have hall : (Finset.univ.filter fun j : Fin k ↦ i ≤ b.val j) = Finset.univ := by
      rw [Finset.filter_eq_self]
      intro j _
      exact b.property.monotone (show ⟨0, hk⟩ ≤ j by change 0 ≤ j.val; exact Nat.zero_le _)
    rw [hall, Finset.card_univ, Fintype.card_fin]
    exact div_self (Nat.cast_ne_zero.mpr (ne_of_gt hk))
  have heval : ‖(yVec k a - yVec k b).val i‖ = 1 := by
    change |(yVec k a).val i - (yVec k b).val i| = 1
    rw [ha0, hb1]
    norm_num
  linarith

/-! ### 3. Weak ultrafilter limits in a reflexive real Banach space -/

private lemma exists_weak_ulimit {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    (href : IsReflexiveBanach U) (𝒰 : Ultrafilter ℕ) {M : ℝ} (hM : 0 ≤ M)
    (u : ℕ → U) (hu : ∀ n : ℕ, ‖u n‖ ≤ M) :
    ∃ v : U, ‖v‖ ≤ M ∧
      (∀ φ : U →L[ℝ] ℝ, Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 (φ v))) ∧
      (∀ S : Set U, {n : ℕ | u n ∈ S} ∈ (𝒰 : Filter ℕ) → v ∈ closure (convexHull ℝ S)) := by
  -- For each `φ : U →L[ℝ] ℝ`, `n ↦ φ (u n)` lies in compact `Icc (-(‖φ‖ * M)) (‖φ‖ * M)`.
  have hlim : ∀ φ : U →L[ℝ] ℝ,
      ∃ r : ℝ, r ∈ Icc (-(‖φ‖ * M)) (‖φ‖ * M) ∧
        Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 r) := by
    intro φ
    have hmem : ∀ n : ℕ, φ (u n) ∈ Icc (-(‖φ‖ * M)) (‖φ‖ * M) := fun n ↦ by
      have hbound : |φ (u n)| ≤ ‖φ‖ * M := by
        calc |φ (u n)| = ‖φ (u n)‖ := (Real.norm_eq_abs _).symm
          _ ≤ ‖φ‖ * ‖u n‖ := φ.le_opNorm (u n)
          _ ≤ ‖φ‖ * M := mul_le_mul_of_nonneg_left (hu n) (norm_nonneg φ)
      exact abs_le.mp hbound
    have hle : Filter.map (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) ≤ 𝓟 (Icc (-(‖φ‖ * M)) (‖φ‖ * M)) := by
      rw [Filter.le_principal_iff, Filter.mem_map]
      exact Filter.univ_mem' hmem
    obtain ⟨r, hrIcc, hrTend⟩ := isCompact_Icc.ultrafilter_le_nhds (𝒰.map (fun n ↦ φ (u n))) hle
    exact ⟨r, hrIcc, hrTend⟩
  let Lval : (U →L[ℝ] ℝ) → ℝ := fun φ ↦ Classical.choose (hlim φ)
  have hLspec : ∀ φ : U →L[ℝ] ℝ,
      Lval φ ∈ Icc (-(‖φ‖ * M)) (‖φ‖ * M) ∧
        Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 (Lval φ)) :=
    fun φ ↦ Classical.choose_spec (hlim φ)
  let Llin : (U →L[ℝ] ℝ) →ₗ[ℝ] ℝ :=
    { toFun := Lval
      map_add' := fun φ ψ ↦ by
        have h1 := (hLspec φ).2.add (hLspec ψ).2
        have h2 := (hLspec (φ + ψ)).2
        exact tendsto_nhds_unique h2 h1
      map_smul' := fun c φ ↦ by
        have h1 := (hLspec φ).2.const_mul c
        have h2 := (hLspec (c • φ)).2
        exact tendsto_nhds_unique h2 h1 }
  let Φ : (U →L[ℝ] ℝ) →L[ℝ] ℝ := Llin.mkContinuous M fun φ ↦ by
    change |Lval φ| ≤ M * ‖φ‖
    have hIcc := (hLspec φ).1
    have habs : |Lval φ| ≤ ‖φ‖ * M := abs_le.mpr hIcc
    linarith
  obtain ⟨v, hv⟩ := href.2 Φ
  have hv_tend : ∀ φ : U →L[ℝ] ℝ, Tendsto (fun n ↦ φ (u n)) (𝒰 : Filter ℕ) (𝓝 (φ v)) := by
    intro φ
    have heq : φ v = Lval φ := (hv φ).symm
    rw [heq]
    exact (hLspec φ).2
  have hv_norm : ‖v‖ ≤ M := by
    obtain ⟨φ, hφnorm, hφv⟩ := exists_dual_vector'' ℝ v
    have hφv' : φ v = ‖v‖ := by simpa only [RCLike.ofReal_real_eq_id, id_eq] using hφv
    have h1 : φ v = Lval φ := (hv φ).symm
    have h2 : Lval φ ≤ ‖φ‖ * M := (hLspec φ).1.2
    have h3 : ‖φ‖ * M ≤ 1 * M := mul_le_mul_of_nonneg_right hφnorm hM
    linarith
  have hv_hull : ∀ S : Set U, {n : ℕ | u n ∈ S} ∈ (𝒰 : Filter ℕ) →
      v ∈ closure (convexHull ℝ S) := by
    intro S hS
    by_contra hnot
    obtain ⟨φ, c, hφv, hφt⟩ :=
      geometric_hahn_banach_point_closed (convex_convexHull ℝ S).closure isClosed_closure hnot
    have hgt : {n : ℕ | c < φ (u n)} ∈ (𝒰 : Filter ℕ) := by
      refine Filter.mem_of_superset hS fun n hn ↦ ?_
      exact hφt (u n) (subset_closure (subset_convexHull ℝ S hn))
    have hlt : {n : ℕ | φ (u n) < c} ∈ (𝒰 : Filter ℕ) :=
      (hv_tend φ).eventually (isOpen_Iio.mem_nhds hφv)
    have hemp : ({n : ℕ | c < φ (u n)} ∩ {n : ℕ | φ (u n) < c}) ∈ (𝒰 : Filter ℕ) :=
      Filter.inter_mem hgt hlt
    have hdisj : ({n : ℕ | c < φ (u n)} ∩ {n : ℕ | φ (u n) < c}) = ∅ := by
      ext n
      simp only [mem_inter_iff, mem_ofPred_eq, mem_empty_iff_false, iff_false, not_and]
      intro h1 h2
      linarith
    rw [hdisj] at hemp
    exact (𝒰 : Filter ℕ).empty_notMem hemp
  exact ⟨v, hv_norm, hv_tend, hv_hull⟩

/-- Extract a finite convex list approximation from `v ∈ closure (convexHull ℝ (g '' s))`. -/
private lemma exists_list_convex_approx {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {α : Type} {s : Set α} {g : α → U} {v : U}
    (hv : v ∈ closure (convexHull ℝ (g '' s))) {ε : ℝ} (hε : 0 < ε) :
    ∃ L : List (ℝ × α),
      (∀ p ∈ L, 0 ≤ p.1 ∧ p.2 ∈ s) ∧
      (L.map Prod.fst).sum = 1 ∧
      ‖v - (L.map fun p ↦ p.1 • g p.2).sum‖ < ε := by
  classical
  rw [Metric.mem_closure_iff] at hv
  obtain ⟨y, hyHull, hdist⟩ := hv ε hε
  rw [convexHull_eq] at hyHull
  obtain ⟨ι, t, w, z, hw, hsum, hz, hcm⟩ := hyHull
  have hpick : ∀ i : ι, i ∈ t → ∃ a ∈ s, g a = z i := fun i hi ↦ hz i hi
  let pickA : ι → α := fun i ↦ if h : i ∈ t then Classical.choose (hpick i h) else
    Classical.choose (show s.Nonempty by
      have htne : t.Nonempty := by
        by_contra hemp
        rw [Finset.not_nonempty_iff_eq_empty] at hemp
        simp only [hemp, Finset.sum_empty, zero_ne_one] at hsum
      obtain ⟨i₀, hi₀⟩ := htne
      obtain ⟨a₀, ha₀, _⟩ := hz i₀ hi₀
      exact ⟨a₀, ha₀⟩)
  let L : List (ℝ × α) := t.toList.map fun i ↦ (w i, pickA i)
  refine ⟨L, ?_, ?_, ?_⟩
  · intro p hp
    obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hp
    have hit : i ∈ t := Finset.mem_toList.mp hi
    refine ⟨hw i hit, ?_⟩
    simp only [pickA, dite_eq_left hit]
    exact (Classical.choose_spec (hpick i hit)).1
  · have hmap : L.map Prod.fst = t.toList.map w := by
      simp only [List.map_map, comp_def, L]
    have hsum_toList : (t.toList.map w).sum = ∑ i ∈ t, w i := by
      rw [← Multiset.sum_coe, ← Multiset.map_coe, Finset.coe_toList]
      rfl
    rw [hmap, hsum_toList]
    exact hsum
  · have hsum_eq : (L.map fun p ↦ p.1 • g p.2).sum = y := by
      have hmap : (L.map fun p ↦ p.1 • g p.2) = t.toList.map fun i ↦ w i • g (pickA i) := by
        simp only [List.map_map, comp_def, L]
      have hsum_toList : (t.toList.map fun i ↦ w i • g (pickA i)).sum =
          ∑ i ∈ t, w i • g (pickA i) := by
        rw [← Multiset.sum_coe, ← Multiset.map_coe, Finset.coe_toList]
        rfl
      rw [hmap, hsum_toList]
      have hcongr : ∑ i ∈ t, w i • g (pickA i) = ∑ i ∈ t, w i • z i := by
        refine Finset.sum_congr rfl fun i hi ↦ ?_
        simp only [pickA, dite_eq_left hi]
        rw [(Classical.choose_spec (hpick i hi)).2]
      rw [hcongr]
      have hcm' : t.centerMass w z = ∑ i ∈ t, w i • z i := by
        rw [Finset.centerMass_eq_of_sum_1 t z hsum]
      exact hcm'.symm.trans hcm
    rw [hsum_eq, ← dist_eq_norm]
    exact hdist

/-! ### 4. List convex combination helpers -/

private lemma list_flatMap_sum_eq {α β : Type} (L : List (ℝ × α))
    (M : α → List (ℝ × β)) (hM : ∀ p ∈ L, ((M p.2).map Prod.fst).sum = 1) :
    ((L.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map Prod.fst).sum =
      (L.map Prod.fst).sum := by
  induction L with
  | nil => simp only [List.flatMap_nil, List.map_nil, List.sum_nil]
  | cons p ps ih =>
    simp only [List.flatMap_cons, List.map_append, List.sum_append, List.map_cons, List.sum_cons]
    have hhead : (((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map Prod.fst).sum = p.1 := by
      have hm : ((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map Prod.fst =
          ((M p.2).map Prod.fst).map (p.1 * ·) := by
        simp only [List.map_map, comp_def]
      rw [hm, List.sum_map_mul_left, List.map_id', hM p List.mem_cons_self, mul_one]
    rw [hhead, ih fun x hx ↦ hM x (List.mem_cons_of_mem p hx)]

private lemma list_convex_approx_step {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {α β : Type} (L : List (ℝ × α)) (G₁ : α → U) (G₂ : β → U)
    (M : α → List (ℝ × β)) {ε : ℝ}
    (hnonneg : ∀ p ∈ L, 0 ≤ p.1)
    (happrox : ∀ p ∈ L, ‖G₁ p.2 - ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum‖ ≤ ε) :
    ‖(L.map fun p ↦ p.1 • G₁ p.2).sum -
      ((L.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map fun r ↦ r.1 • G₂ r.2).sum‖ ≤
      (L.map Prod.fst).sum * ε := by
  induction L with
  | nil => simp only [List.map_nil, List.sum_nil, List.flatMap_nil, sub_self, norm_zero, zero_mul,
      Std.le_refl]
  | cons p ps ih =>
    simp only [List.map_cons, List.sum_cons, List.flatMap_cons, List.map_append, List.sum_append]
    have hhead_eq :
        (((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map fun r ↦ r.1 • G₂ r.2).sum =
          p.1 • ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum := by
      have hm : (((M p.2).map fun q ↦ (p.1 * q.1, q.2)).map fun r ↦ r.1 • G₂ r.2) =
          ((M p.2).map fun q ↦ q.1 • G₂ q.2).map (p.1 • ·) := by
        simp only [List.map_map, comp_def, mul_smul]
      rw [hm]
      induction (M p.2).map (fun q ↦ q.1 • G₂ q.2) with
      | nil => simp only [List.map_nil, List.sum_nil, smul_zero]
      | cons x xs ihx => simp only [List.map_cons, List.sum_cons, ihx, smul_add]
    rw [hhead_eq]
    have hsplit : (p.1 • G₁ p.2 + (ps.map fun p ↦ p.1 • G₁ p.2).sum) -
        (p.1 • ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum +
          ((ps.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map
            fun r ↦ r.1 • G₂ r.2).sum) =
        p.1 • (G₁ p.2 - ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum) +
        ((ps.map fun p ↦ p.1 • G₁ p.2).sum -
          ((ps.flatMap fun p ↦ (M p.2).map fun q ↦ (p.1 * q.1, q.2)).map
            fun r ↦ r.1 • G₂ r.2).sum) := by
      rw [smul_sub]; abel
    rw [hsplit]
    have hp0 : 0 ≤ p.1 := hnonneg p List.mem_cons_self
    have h1 : ‖p.1 • (G₁ p.2 - ((M p.2).map fun q ↦ q.1 • G₂ q.2).sum)‖ ≤ p.1 * ε := by
      rw [norm_smul, Real.norm_of_nonneg hp0]
      exact mul_le_mul_of_nonneg_left (happrox p List.mem_cons_self) hp0
    have h2 := ih (fun x hx ↦ hnonneg x (List.mem_cons_of_mem p hx))
      (fun x hx ↦ happrox x (List.mem_cons_of_mem p hx))
    calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
      _ ≤ p.1 * ε + (ps.map Prod.fst).sum * ε := add_le_add h1 h2
      _ = (p.1 + (ps.map Prod.fst).sum) * ε := (add_mul _ _ _).symm

private lemma list_convex_dist_bound {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {α : Type} (L : List (ℝ × α)) (x : U) (F : α → U) {c : ℝ}
    (hnonneg : ∀ p ∈ L, 0 ≤ p.1) (hsum : (L.map Prod.fst).sum = 1)
    (hbd : ∀ p ∈ L, ‖x - F p.2‖ < c) :
    ‖x - (L.map fun p ↦ p.1 • F p.2).sum‖ < c := by
  have haux : ∀ (L' : List (ℝ × α)),
      (∀ p ∈ L', 0 ≤ p.1) → (∀ p ∈ L', ‖x - F p.2‖ < c) →
      ‖(L'.map Prod.fst).sum • x - (L'.map fun p ↦ p.1 • F p.2).sum‖ ≤
        (L'.map Prod.fst).sum * c ∧
      (L' ≠ [] → ‖(L'.map Prod.fst).sum • x - (L'.map fun p ↦ p.1 • F p.2).sum‖ <
        (L'.map Prod.fst).sum * c ∨ (L'.map Prod.fst).sum = 0) := by
    intro L'
    induction L' with
    | nil =>
      intro _ _
      exact ⟨by simp, fun h ↦ (h rfl).elim⟩
    | cons p ps ih =>
      intro hnn hb
      have hp0 : 0 ≤ p.1 := hnn p List.mem_cons_self
      have hpc : ‖x - F p.2‖ < c := hb p List.mem_cons_self
      have ⟨ih_le, ih_lt⟩ := ih (fun q hq ↦ hnn q (List.mem_cons_of_mem p hq))
        (fun q hq ↦ hb q (List.mem_cons_of_mem p hq))
      have hsplit : ((p.1 + (ps.map Prod.fst).sum) • x -
          (p.1 • F p.2 + (ps.map fun q ↦ q.1 • F q.2).sum)) =
          p.1 • (x - F p.2) + ((ps.map Prod.fst).sum • x - (ps.map fun q ↦ q.1 • F q.2).sum) := by
        rw [add_smul, smul_sub]; abel
      simp only [List.map_cons, List.sum_cons]
      rw [hsplit]
      have h1 : ‖p.1 • (x - F p.2)‖ ≤ p.1 * c := by
        rw [norm_smul, Real.norm_of_nonneg hp0]
        exact mul_le_mul_of_nonneg_left (le_of_lt hpc) hp0
      refine ⟨?_, ?_⟩
      · calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
          _ ≤ p.1 * c + (ps.map Prod.fst).sum * c := add_le_add h1 ih_le
          _ = (p.1 + (ps.map Prod.fst).sum) * c := (add_mul _ _ _).symm
      · intro _
        by_cases hppos : 0 < p.1
        · left
          have h1s : ‖p.1 • (x - F p.2)‖ < p.1 * c := by
            rw [norm_smul, Real.norm_of_nonneg hp0]
            exact mul_lt_mul_of_pos_left hpc hppos
          calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
            _ < p.1 * c + (ps.map Prod.fst).sum * c := add_lt_add_of_lt_of_le h1s ih_le
            _ = (p.1 + (ps.map Prod.fst).sum) * c := (add_mul _ _ _).symm
        · have hpzero : p.1 = 0 := le_antisymm (le_of_not_gt hppos) hp0
          cases ps with
          | nil =>
            right
            simp only [hpzero, List.map_nil, List.sum_nil, add_zero]
          | cons q qs =>
            rcases ih_lt (List.cons_ne_nil q qs) with hlt | hzero
            · left
              calc ‖_ + _‖ ≤ _ + _ := norm_add_le _ _
                _ < p.1 * c + ((q :: qs).map Prod.fst).sum * c := add_lt_add_of_le_of_lt h1 hlt
                _ = (p.1 + ((q :: qs).map Prod.fst).sum) * c := (add_mul _ _ _).symm
            · right
              rw [hpzero, zero_add]
              exact hzero
  have hne : L ≠ [] := by
    intro hemp
    simp only [hemp, List.map_nil, List.sum_nil, zero_ne_one] at hsum
  rcases (haux L hnonneg hbd).2 hne with hlt | hzero
  · simpa only [gt_iff_lt, hsum, one_smul, one_mul] using hlt
  · linarith

/-! ### 5. Main Kalton disproof -/

private lemma exists_weak_tower
    {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    (href : IsReflexiveBanach U) {M : ℝ} (hMnonneg : 0 ≤ M) :
    ∀ (n : ℕ) (H : Inc n → U), (∀ a, ‖H a‖ ≤ M) →
      ∃ G : ∀ j : Fin (n + 1), Inc j.val → U,
        (∀ a : Inc n, G (Fin.last n) a = H a) ∧
        (∀ (j : Fin n) (c : Inc j.val) (cut : ℕ),
          G j.castSucc c ∈ closure (convexHull ℝ
            ((fun m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} ↦
                G j.succ (snocInc c m.val m.property)) ''
              {m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} | cut < m.val}))) := by
  classical
  let 𝒰 : Ultrafilter ℕ := Ultrafilter.of atTop
  have h𝒰_tail : ∀ c : ℕ, {m : ℕ | c < m} ∈ (𝒰 : Filter ℕ) := fun c ↦
    Ultrafilter.of_le atTop (Filter.eventually_atTop.mpr ⟨c + 1, fun m hm ↦ by omega⟩)
  have hweakStep : ∀ {j : ℕ} (H : Inc (j + 1) → U), (∀ b, ‖H b‖ ≤ M) →
      ∃ H' : Inc j → U, (∀ c, ‖H' c‖ ≤ M) ∧
        ∀ (c : Inc j) (cut : ℕ),
          H' c ∈ closure (convexHull ℝ
            ((fun m : {m : ℕ // ∀ i : Fin j, c.val i < m} ↦ H (snocInc c m.val m.property)) ''
              {m : {m : ℕ // ∀ i : Fin j, c.val i < m} | cut < m.val})) := by
    intro j H hH
    have hfor : ∀ c : Inc j,
        ∃ v : U, ‖v‖ ≤ M ∧
          ∀ cut : ℕ,
            v ∈ closure (convexHull ℝ
              ((fun m : {m : ℕ // ∀ i : Fin j, c.val i < m} ↦ H (snocInc c m.val m.property)) ''
                {m : {m : ℕ // ∀ i : Fin j, c.val i < m} | cut < m.val})) := by
      intro c
      let u : ℕ → U := fun m ↦
        if hm : ∀ i : Fin j, c.val i < m then H (snocInc c m hm) else 0
      have hu : ∀ m : ℕ, ‖u m‖ ≤ M := fun m ↦ by
        by_cases hm : ∀ i : Fin j, c.val i < m
        · simp only [u, dite_eq_left hm]; exact hH _
        · simp only [u, dite_eq_right hm, norm_zero]; exact hMnonneg
      obtain ⟨v, hvM, _, hvhull⟩ := exists_weak_ulimit href 𝒰 hMnonneg u hu
      refine ⟨v, hvM, fun cut ↦ ?_⟩
      apply hvhull
      let bound : ℕ := max cut (Finset.univ.sup c.val)
      refine Filter.mem_of_superset (h𝒰_tail bound) fun m hm ↦ ?_
      have hmc : ∀ i : Fin j, c.val i < m := fun i ↦
        lt_of_le_of_lt
          (le_trans (Finset.le_sup (f := c.val) (Finset.mem_univ i)) (le_max_right _ _)) hm
      have hmcut : cut < m := lt_of_le_of_lt (le_max_left _ _) hm
      refine ⟨⟨m, hmc⟩, hmcut, ?_⟩
      simp only [dite_eq_left hmc, u]
    exact ⟨fun c ↦ Classical.choose (hfor c),
      fun c ↦ (Classical.choose_spec (hfor c)).1,
      fun c cut ↦ (Classical.choose_spec (hfor c)).2 cut⟩
  intro n
  induction n with
  | zero =>
    intro H _
    refine ⟨fun j c ↦
      H ((show j.val = 0 from Nat.eq_zero_of_le_zero (Nat.lt_succ_iff.mp j.isLt)) ▸ c),
      fun _ ↦ rfl, fun j ↦ Fin.elim0 j⟩
  | succ n ih =>
    intro H hH
    obtain ⟨H', hH'bound, hH'step⟩ := hweakStep H hH
    obtain ⟨G', hG'top, hG'step⟩ := ih H' hH'bound
    let G : ∀ j : Fin (n + 2), Inc j.val → U := fun j c ↦
      if h : j.val = n + 1 then H (h ▸ c) else G' ⟨j.val, by omega⟩ c
    refine ⟨G, fun a ↦ by simp [G], fun j ↦ ?_⟩
    refine Fin.lastCases ?_ (fun j' ↦ ?_) j
    · intro c cut
      have hnot : ¬ (Fin.last n).castSucc.val = n + 1 := by simp
      have hsucc : (Fin.last n).succ.val = n + 1 := by simp
      have h1 : G (Fin.last n).castSucc c = H' c := by
        simp only [G, dite_eq_right hnot]
        exact hG'top c
      have h2 : ∀ (m : {m : ℕ // ∀ i : Fin n, c.val i < m}),
          G (Fin.last n).succ (snocInc c m.val m.property) = H (snocInc c m.val m.property) := by
        intro m
        simp only [G, dite_eq_left hsucc]
      rw [h1]
      simp_rw [h2]
      exact hH'step c cut
    · intro c cut
      have hnot1 : ¬ j'.castSucc.castSucc.val = n + 1 := by simp only [Fin.val_castSucc]; omega
      have hnot2 : ¬ j'.castSucc.succ.val = n + 1 := by simp; omega
      have h1 : G j'.castSucc.castSucc c = G' j'.castSucc c := by
        simp only [G, dite_eq_right hnot1]; rfl
      have h2 : ∀ (m : {m : ℕ // ∀ i : Fin j'.val, c.val i < m}),
          G j'.castSucc.succ (snocInc c m.val m.property) =
            G' j'.succ (snocInc c m.val m.property) := by
        intro m
        simp only [G, dite_eq_right hnot2]; rfl
      rw [h1]
      simp_rw [h2]
      exact hG'step j' c cut

private lemma exists_interlacing_approx
    {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    {k : ℕ} (hkpos : 0 < k) {δ : ℝ} (hδ : 0 < δ)
    (F : Inc k → U)
    (hF_interlace : ∀ {a b : Inc k}, Interlaces a b → ‖F a - F b‖ < δ / 3)
    (G : ∀ j : Fin (k + 1), Inc j.val → U)
    (hG_top : ∀ a : Inc k, G (Fin.last k) a = F a)
    (hG_step : ∀ (j : Fin k) (c : Inc j.val) (cut : ℕ),
      G j.castSucc c ∈ closure (convexHull ℝ
        ((fun m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} ↦
            G j.succ (snocInc c m.val m.property)) ''
          {m : {m : ℕ // ∀ i : Fin j.val, c.val i < m} | cut < m.val})))
    (N₀ : ℕ) :
    ∃ a : Inc k,
      N₀ ≤ a.val ⟨0, hkpos⟩ ∧ ‖F a - G ⟨0, Nat.zero_lt_succ k⟩ emptyInc‖ < δ / 3 + δ / 12 := by
  let w : U := G ⟨0, Nat.zero_lt_succ k⟩ emptyInc
  let ε' : ℝ := δ / (12 * ((k : ℝ) + 1))
  have hε' : 0 < ε' := div_pos hδ (by positivity)
  have hind : ∀ (r : ℕ) (hr : r ≤ k),
      ∃ (a : Inc r) (L : List (ℝ × Inc r)),
        (∀ h0 : 0 < r, N₀ ≤ a.val ⟨0, h0⟩) ∧
        (∀ p ∈ L, 0 ≤ p.1 ∧ Interlaces a p.2) ∧
        (L.map Prod.fst).sum = 1 ∧
        ‖w - (L.map fun p ↦ p.1 • G ⟨r, Nat.lt_succ_of_le hr⟩ p.2).sum‖ < ((r : ℝ) + 1) * ε' := by
    intro r
    induction r with
    | zero =>
      intro hr
      refine ⟨emptyInc, [(1, emptyInc)], fun h0 ↦ (lt_irrefl 0 h0).elim, ?_, by simp, ?_⟩
      · intro p hp
        simp only [List.mem_singleton] at hp
        subst hp
        exact ⟨zero_le_one, ⟨fun j ↦ Fin.elim0 j, fun j ↦ Fin.elim0 j⟩⟩
      · simp only [Fin.zero_eta, List.map_cons, one_smul, List.map_nil, List.sum_cons,
          List.sum_nil, add_zero, sub_self, norm_zero, CharP.cast_eq_zero, zero_add, one_mul, hε',
          w]
    | succ r ih =>
      intro hr
      obtain ⟨a, L, hN₀a, hLprop, hLsum, hLdist⟩ := ih (Nat.le_of_succ_le hr)
      let maxL : ℕ :=
        if hr0 : 0 < r then
          (L.map fun p ↦ p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩).foldr max 0
        else 0
      let ar : ℕ := max N₀ (maxL + 1)
      have har_gt_L : ∀ p ∈ L, ∀ i : Fin r, p.2.val i < ar := by
        intro p hp i
        have hr0 : 0 < r := Nat.pos_of_ne_zero (fun e ↦ by subst e; exact Fin.elim0 i)
        have hle1 : p.2.val i ≤ p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ :=
          p.2.property.monotone (show i ≤ ⟨r - 1, _⟩ by change i.val ≤ r - 1; omega)
        have hmem : p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ ∈
            L.map fun q ↦ q.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ :=
          List.mem_map.mpr ⟨p, hp, rfl⟩
        have hle_fold : ∀ (xs : List ℕ) (x : ℕ), x ∈ xs → x ≤ xs.foldr max 0 := by
          intro xs
          induction xs with
          | nil => intro _ h; cases h
          | cons y ys ihy =>
            intro x hx
            rcases List.mem_cons.mp hx with rfl | hmem'
            · exact le_max_left _ _
            · exact le_trans (ihy x hmem') (le_max_right _ _)
        have hle2 : p.2.val ⟨r - 1, Nat.sub_lt hr0 Nat.zero_lt_one⟩ ≤ maxL := by
          simp only [maxL, dite_eq_left hr0]
          exact hle_fold _ _ hmem
        have hlt : maxL < ar := lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_right _ _)
        exact lt_of_le_of_lt (le_trans hle1 hle2) hlt
      have har_gt_a : ∀ i : Fin r, a.val i < ar := by
        intro i
        have hLne : L ≠ [] := by
          intro hemp; simp only [hemp, List.map_nil, List.sum_nil, zero_ne_one] at hLsum
        obtain ⟨p₀, hp₀⟩ := List.exists_mem_of_ne_nil L hLne
        exact lt_trans ((hLprop p₀ hp₀).2.1 i) (har_gt_L p₀ hp₀ i)
      let a' : Inc (r + 1) := snocInc a ar har_gt_a
      have happrox_each : ∀ b : Inc r,
          ∃ M : List (ℝ × Inc (r + 1)),
            (∀ q ∈ M, 0 ≤ q.1 ∧ (∃ (m : ℕ) (hm : ∀ i : Fin r, b.val i < m),
              ar < m ∧ q.2 = snocInc b m hm)) ∧
            (M.map Prod.fst).sum = 1 ∧
            ‖G ⟨r, Nat.lt_succ_of_le (Nat.le_of_succ_le hr)⟩ b -
              (M.map fun q ↦ q.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ q.2).sum‖ < ε' := by
        intro b
        obtain ⟨M0, hM0prop, hM0sum, hM0dist⟩ :=
          exists_list_convex_approx (hG_step ⟨r, hr⟩ b ar) hε'
        let M : List (ℝ × Inc (r + 1)) :=
          M0.map fun q ↦ (q.1, snocInc b q.2.val q.2.property)
        refine ⟨M, ?_, ?_, ?_⟩
        · intro q hq
          obtain ⟨q₀, hq₀, rfl⟩ := List.mem_map.mp hq
          have hspec := hM0prop q₀ hq₀
          exact ⟨hspec.1, q₀.2.val, q₀.2.property, hspec.2, rfl⟩
        · have hm : M.map Prod.fst = M0.map Prod.fst := by
            simp only [List.map_map, comp_def, M]
          rw [hm]
          exact hM0sum
        · have hm : (M.map fun q ↦ q.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ q.2) =
              (M0.map fun q ↦
                q.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ (snocInc b q.2.val q.2.property)) := by
            simp only [List.map_map, comp_def, M]
          rw [hm]
          exact hM0dist
      let Mof : Inc r → List (ℝ × Inc (r + 1)) := fun b ↦ Classical.choose (happrox_each b)
      let L' : List (ℝ × Inc (r + 1)) :=
        L.flatMap fun p ↦ (Mof p.2).map fun q ↦ (p.1 * q.1, q.2)
      refine ⟨a', L', ?_, ?_, ?_, ?_⟩
      · intro _
        cases r with
        | zero =>
          change N₀ ≤ a'.val (Fin.last 0)
          rw [snocInc_last]
          exact le_max_left _ _
        | succ r' =>
          change N₀ ≤ a'.val (Fin.castSucc ⟨0, Nat.zero_lt_succ r'⟩)
          rw [snocInc_castSucc]
          exact hN₀a (Nat.zero_lt_succ r')
      · intro r' hr'
        obtain ⟨p, hp, hqmem⟩ := List.mem_flatMap.mp hr'
        obtain ⟨q, hq, rfl⟩ := List.mem_map.mp hqmem
        have hps := hLprop p hp
        have hqs := (Classical.choose_spec (happrox_each p.2)).1 q hq
        obtain ⟨m, hm, harm, hqeq⟩ := hqs.2
        refine ⟨mul_nonneg hps.1 hqs.1, ?_, ?_⟩
        · intro j
          rw [hqeq]
          refine Fin.lastCases ?_ (fun j' ↦ ?_) j
          · rw [snocInc_last, snocInc_last]
            exact harm
          · rw [snocInc_castSucc, snocInc_castSucc]
            exact hps.2.1 j'
        · intro j hj
          rw [hqeq]
          revert hj
          refine Fin.lastCases (fun h ↦ (lt_irrefl _ h).elim) (fun j' h ↦ ?_) j
          rw [snocInc_castSucc]
          dsimp only [Fin.val_castSucc] at h ⊢
          by_cases hlast : j'.val + 1 < r
          · have hcast :
                (⟨j'.val + 1, h⟩ : Fin (r + 1)) = (⟨j'.val + 1, hlast⟩ : Fin r).castSucc := rfl
            rw [hcast, snocInc_castSucc]
            exact hps.2.2 j' hlast
          · have hcast : (⟨j'.val + 1, h⟩ : Fin (r + 1)) = Fin.last r := by
              ext; dsimp only [Fin.val_last]; omega
            rw [hcast, snocInc_last]
            exact har_gt_L p hp j'
      · rw [list_flatMap_sum_eq L Mof fun p _ ↦ (Classical.choose_spec (happrox_each p.2)).2.1]
        exact hLsum
      · have hstep := list_convex_approx_step L
          (G ⟨r, Nat.lt_succ_of_le (Nat.le_of_succ_le hr)⟩)
          (G ⟨r + 1, Nat.lt_succ_of_le hr⟩) Mof
          (fun p hp ↦ (hLprop p hp).1)
          (fun p _ ↦ le_of_lt (Classical.choose_spec (happrox_each p.2)).2.2)
        rw [hLsum, one_mul] at hstep
        let s1 : U := (L.map fun p ↦ p.1 • G ⟨r, Nat.lt_succ_of_le (Nat.le_of_succ_le hr)⟩ p.2).sum
        let s2 : U := (L'.map fun p ↦ p.1 • G ⟨r + 1, Nat.lt_succ_of_le hr⟩ p.2).sum
        have htri : ‖w - s2‖ ≤ ‖w - s1‖ + ‖s1 - s2‖ := by
          simpa only [sub_add_sub_cancel] using norm_add_le (w - s1) (s1 - s2)
        push_cast
        linarith
  obtain ⟨a, L, hN₀a, hLprop, hLsum, hLdist⟩ := hind k le_rfl
  refine ⟨a, hN₀a hkpos, ?_⟩
  have hLdistF : ‖w - (L.map fun p ↦ p.1 • F p.2).sum‖ < δ / 12 := by
    have heq : (L.map fun p ↦ p.1 • G ⟨k, Nat.lt_succ_self k⟩ p.2) =
        (L.map fun p ↦ p.1 • F p.2) := by
      congr 1; funext p; exact congr_arg (p.1 • ·) (hG_top p.2)
    rw [← heq]
    have hval : ((k : ℝ) + 1) * ε' = δ / 12 := by
      simp only [ε']
      have hne : (k : ℝ) + 1 ≠ 0 := by positivity
      field_simp
    linarith
  have hF_to_sum : ‖F a - (L.map fun p ↦ p.1 • F p.2).sum‖ < δ / 3 :=
    list_convex_dist_bound L (F a) F (fun p hp ↦ (hLprop p hp).1) hLsum
      (fun p hp ↦ hF_interlace (hLprop p hp).2)
  have htri : ‖F a - w‖ ≤ ‖F a - (L.map fun p ↦ p.1 • F p.2).sum‖ +
      ‖(L.map fun p ↦ p.1 • F p.2).sum - w‖ := by
    simpa using norm_add_le
      (F a - (L.map fun p ↦ p.1 • F p.2).sum)
      ((L.map fun p ↦ p.1 • F p.2).sum - w)
  rw [norm_sub_rev (L.map fun p ↦ p.1 • F p.2).sum w] at htri
  linarith

private lemma not_uniform_embed_C0_into_reflexive
    {U : Type} [NormedAddCommGroup U] [NormedSpace ℝ U]
    (href : IsReflexiveBanach U)
    (f : C0 → U) (hf : UniformContinuous f)
    (hinv : ∀ ε : ℝ, 0 < ε → ∃ δ : ℝ, 0 < δ ∧ ∀ x y : C0, dist (f x) (f y) < δ → dist x y < ε) :
    False := by
  -- Step 1: Moduli `δ > 0`, `k ≥ 1`, and unit-ball bound `M ≥ 0`.
  obtain ⟨δ, hδ, hδspec⟩ := hinv 1 zero_lt_one
  have hsep_bound : ∀ x y : C0, 1 ≤ ‖x - y‖ → δ ≤ ‖f x - f y‖ := by
    intro x y hxy
    by_contra hlt
    push Not at hlt
    have hd : dist x y < 1 := hδspec x y (by simpa only [dist_eq_norm] using hlt)
    rw [Subtype.dist_eq, dist_eq_norm] at hd
    change 1 ≤ ‖x.val - y.val‖ at hxy
    linarith
  rw [Metric.uniformContinuous_iff] at hf
  obtain ⟨η, hη, hηspec⟩ := hf (δ / 3) (by linarith)
  obtain ⟨k, hkgt⟩ := exists_nat_gt η⁻¹
  have hkpos : 0 < k := by
    by_contra h0
    have hk0 : k = 0 := Nat.eq_zero_of_not_pos h0
    rw [hk0, Nat.cast_zero] at hkgt
    exact not_lt_of_ge (inv_nonneg.mpr (le_of_lt hη)) hkgt
  have hkinv : (k : ℝ)⁻¹ < η := by
    rw [inv_lt_comm₀ (Nat.cast_pos.mpr hkpos) hη]
    exact hkgt
  have hclose_bound : ∀ x y : C0, ‖x - y‖ ≤ (k : ℝ)⁻¹ → ‖f x - f y‖ < δ / 3 := by
    intro x y hxy
    have hd : dist x y < η := by
      rw [Subtype.dist_eq, dist_eq_norm]
      change ‖x.val - y.val‖ ≤ (k : ℝ)⁻¹ at hxy
      exact lt_of_le_of_lt hxy hkinv
    simpa only [gt_iff_lt, dist_eq_norm] using hηspec hd
  -- Uniform bound `M` on `{x : C0 | ‖x‖ ≤ 1}`.
  obtain ⟨r, hr, hrspec⟩ := hf 1 zero_lt_one
  obtain ⟨N, hNgt⟩ := exists_nat_gt r⁻¹
  have hNpos : 0 < N := by
    by_contra h0
    have hN0 : N = 0 := Nat.eq_zero_of_not_pos h0
    rw [hN0, Nat.cast_zero] at hNgt
    exact not_lt_of_ge (inv_nonneg.mpr (le_of_lt hr)) hNgt
  have hNinv : (N : ℝ)⁻¹ < r := by
    rw [inv_lt_comm₀ (Nat.cast_pos.mpr hNpos) hr]
    exact hNgt
  let M : ℝ := ‖f 0‖ + (N : ℝ)
  have hMnonneg : 0 ≤ M := add_nonneg (norm_nonneg _) (Nat.cast_nonneg _)
  have hball_bound : ∀ x : C0, ‖x‖ ≤ 1 → ‖f x‖ ≤ M := by
    intro x hx
    have hstep : ∀ m : ℕ, m ≤ N → ‖f (((m : ℝ) / (N : ℝ)) • x)‖ ≤ ‖f 0‖ + (m : ℝ) := by
      intro m
      induction m with
      | zero =>
        intro _
        simp only [CharP.cast_eq_zero, zero_div, zero_smul, add_zero, Std.le_refl]
      | succ m ih =>
        intro hm
        have hstep_dist :
            dist ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) (((m : ℝ) / (N : ℝ)) • x) < r := by
          rw [Subtype.dist_eq, dist_eq_norm]
          change ‖((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x.val - ((m : ℝ) / (N : ℝ)) • x.val)‖ < r
          have hsub_smul : ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x.val - ((m : ℝ) / (N : ℝ)) • x.val) =
              (((m + 1 : ℕ) : ℝ) / (N : ℝ) - (m : ℝ) / (N : ℝ)) • x.val :=
            (sub_smul (((m + 1 : ℕ) : ℝ) / (N : ℝ)) ((m : ℝ) / (N : ℝ)) x.val).symm
          rw [hsub_smul, norm_smul, Real.norm_eq_abs]
          have hsub : ((m + 1 : ℕ) : ℝ) / (N : ℝ) - (m : ℝ) / (N : ℝ) = (N : ℝ)⁻¹ := by
            push_cast
            rw [← sub_div, add_sub_cancel_left, one_div]
          rw [hsub, abs_of_pos (inv_pos.mpr (Nat.cast_pos.mpr hNpos))]
          change (N : ℝ)⁻¹ * ‖x‖ < r
          calc (N : ℝ)⁻¹ * ‖x‖ ≤ (N : ℝ)⁻¹ * 1 :=
                mul_le_mul_of_nonneg_left hx (inv_nonneg.mpr (Nat.cast_nonneg _))
            _ = (N : ℝ)⁻¹ := mul_one _
            _ < r := hNinv
        have hdiff : ‖f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) - f (((m : ℝ) / (N : ℝ)) • x)‖ < 1 := by
          simpa only [Nat.cast_add, Nat.cast_one, dist_eq_norm] using hrspec hstep_dist
        have hprev := ih (Nat.le_of_succ_le hm)
        have htri : ‖f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x)‖ ≤
            ‖f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) - f (((m : ℝ) / (N : ℝ)) • x)‖ +
            ‖f (((m : ℝ) / (N : ℝ)) • x)‖ := by
          simpa using norm_add_le
            (f ((((m + 1 : ℕ) : ℝ) / (N : ℝ)) • x) - f (((m : ℝ) / (N : ℝ)) • x))
            (f (((m : ℝ) / (N : ℝ)) • x))
        have hcast : ((m + 1 : ℕ) : ℝ) = (m : ℝ) + 1 := Nat.cast_succ m
        linarith
    have hN' := hstep N le_rfl
    have hdiv : ((N : ℝ) / (N : ℝ)) = 1 := div_self (Nat.cast_ne_zero.mpr (ne_of_gt hNpos))
    simpa only [ge_iff_le, hdiv, one_smul] using hN'
  -- Step 2: Summing-basis map `F : Inc k → U`.
  let F : Inc k → U := fun a ↦ f (yVec k a)
  have hF_bound : ∀ a : Inc k, ‖F a‖ ≤ M := fun a ↦
    hball_bound (yVec k a) (norm_yVec_le_one hkpos a)
  have hF_interlace : ∀ {a b : Inc k}, Interlaces a b → ‖F a - F b‖ < δ / 3 := fun hint ↦
    hclose_bound _ _ (norm_yVec_sub_le_of_interlaces hkpos hint)
  have hF_sep : ∀ {a b : Inc k},
      a.val ⟨k - 1, Nat.sub_lt hkpos Nat.zero_lt_one⟩ < b.val ⟨0, hkpos⟩ → δ ≤ ‖F a - F b‖ :=
    fun hsep ↦ hsep_bound _ _ (one_le_norm_yVec_sub_of_sep hkpos hsep)
  -- Step 3–4: Backward weak tower and convex interlacing approximation.
  obtain ⟨G, hG_top, hG_step⟩ := exists_weak_tower href hMnonneg k F hF_bound
  let w : U := G ⟨0, Nat.zero_lt_succ k⟩ emptyInc
  have hfind : ∀ N₀ : ℕ, ∃ a : Inc k, N₀ ≤ a.val ⟨0, hkpos⟩ ∧ ‖F a - w‖ < δ / 3 + δ / 12 :=
    exists_interlacing_approx hkpos hδ F hF_interlace G hG_top hG_step
  -- Step 5: Two separated tuples yield `δ ≤ ‖F a - F a'‖ < 5δ/6`, contradiction.
  obtain ⟨a, _, haw⟩ := hfind 0
  obtain ⟨a', ha'ge, ha'w⟩ := hfind (a.val ⟨k - 1, Nat.sub_lt hkpos Nat.zero_lt_one⟩ + 1)
  have hsep : a.val ⟨k - 1, Nat.sub_lt hkpos Nat.zero_lt_one⟩ < a'.val ⟨0, hkpos⟩ := by omega
  have hge : δ ≤ ‖F a - F a'‖ := hF_sep hsep
  have htri : ‖F a - F a'‖ ≤ ‖F a - w‖ + ‖w - F a'‖ := by
    simpa only [sub_add_sub_cancel] using norm_add_le (F a - w) (w - F a')
  rw [norm_sub_rev w (F a')] at htri
  linarith

/-- Disproof of `Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach`
(TBE-OP-0462): by N. J. Kalton (2007), the separable Banach space `c₀` does not uniformly embed
into any reflexive real Banach space. -/
theorem disproved : ¬ Opit2Ch38To55.MegrelishviliUniformlyUniversalSeparableReflexiveBanach := by
  rintro ⟨U, _, _, href, _, huniv⟩
  obtain ⟨f, hf, hinv⟩ := huniv C0 completeSpace_C0 separableSpace_C0
  exact not_uniform_embed_C0_into_reflexive href f hf hinv

end TopologyByExample.OpenProblems.Solutions.TbeOp0462

end
end _Consolidated_006

-- Source: TbeOp0464/Basic.lean
section _Consolidated_007

/-!
# The discrete group of null-homotopic maps of the quaternionic sphere

We use this group to study the compact-open topology in Poguntke's density question
(*Open Problems in Topology II*, Chapter 42, Question 3). The domain of every representation
has the discrete topology, while the sphere itself retains its ordinary metric topology.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Opit2Ch38To55
open scoped unitInterval

/-- Pointwise multiplication and inversion preserve homotopies to the unit map. -/
def nullGroup : Subgroup C(ThreeSphere, ThreeSphere) where
  carrier := {f | f.Homotopic 1}
  one_mem' := ContinuousMap.Homotopic.refl _
  mul_mem' := by
    rintro f g ⟨H⟩ ⟨K⟩
    exact ⟨{
      toFun := fun z ↦ H z * K z
      continuous_toFun := H.continuous.mul K.continuous
      map_zero_left := by simp only [ContinuousMap.Homotopy.apply_zero, ContinuousMap.mul_apply,
          implies_true]
      map_one_left := by simp only [ContinuousMap.Homotopy.apply_one, ContinuousMap.one_apply,
          mul_one, implies_true]
    }⟩
  inv_mem' := by
    rintro f ⟨H⟩
    exact ⟨{
      toFun := fun z ↦ (H z)⁻¹
      continuous_toFun := H.continuous.inv
      map_zero_left := by simp only [ContinuousMap.Homotopy.apply_zero, ContinuousMap.inv_apply,
          implies_true]
      map_one_left := by simp only [ContinuousMap.Homotopy.apply_one, ContinuousMap.one_apply,
          inv_one, implies_true]
    }⟩

/-- The null-homotopic maps, with a separate type to install the discrete topology. -/
def G : Type := ↥nullGroup

instance : Group G := inferInstanceAs (Group ↥nullGroup)

instance : TopologicalSpace G := ⊥

instance : DiscreteTopology G := ⟨rfl⟩

/-- The underlying continuous map. -/
def G.toMap (g : G) : C(ThreeSphere, ThreeSphere) := (show ↥nullGroup from g).val

/-- Regard a null-homotopic map as an element of the discrete group. -/
def G.mk (f : C(ThreeSphere, ThreeSphere)) (h : f.Homotopic 1) : G :=
  (⟨f, h⟩ : ↥nullGroup)

/-- The defining homotopy condition on group elements. -/
theorem G.null (g : G) : g.toMap.Homotopic 1 := (show ↥nullGroup from g).property

/-- Extensionality for the discrete mapping group. -/
theorem G.ext (g h : G) (he : ∀ x, g.toMap x = h.toMap x) : g = h :=
  Subtype.ext (ContinuousMap.ext he : g.toMap = h.toMap)

@[simp] theorem G.toMap_mk (f : C(ThreeSphere, ThreeSphere)) (h : f.Homotopic 1) :
    (G.mk f h).toMap = f := rfl

@[simp] theorem G.toMap_mul (g h : G) : (g * h).toMap = g.toMap * h.toMap := rfl

@[simp] theorem G.toMap_one : (1 : G).toMap = 1 := rfl

@[simp] theorem G.toMap_inv (g : G) : (g⁻¹).toMap = g.toMap⁻¹ := rfl

/-- A map is supported in a set when it is trivial outside that set. -/
def Supported (g : G) (U : Set ThreeSphere) : Prop := ∀ x ∉ U, g.toMap x = 1

/-- A set is good for a representation when supported elements have commuting images. -/
def Good {n : ℕ} (π : FinUnitaryRep G n) (U : Set ThreeSphere) : Prop :=
  ∀ a b : G, Supported a U → Supported b U → π.val (a * b) = π.val (b * a)

private theorem interpolate_ne_zero (a b : ThreeSphere) (hab : a ≠ -b) (t : I) :
    (1 - (t : ℝ)) • a.val + (t : ℝ) • b.val ≠ 0 := by
  intro h
  have he := eq_neg_of_add_eq_zero_left h
  have ht := congrArg norm he
  rw [norm_neg, norm_smul, norm_smul, norm_eq_of_mem_sphere, norm_eq_of_mem_sphere,
    Real.norm_of_nonneg (sub_nonneg.mpr t.property.2), Real.norm_of_nonneg t.property.1,
    mul_one, mul_one] at ht
  rw [ht, ← smul_neg] at he
  exact hab (Subtype.ext (smul_right_injective _ (by linarith : (t : ℝ) ≠ 0) he))

/-- Straight-line interpolation, followed by normalization, gives a homotopy whenever
corresponding points on the unit sphere are never antipodal. -/
theorem homotopic_of_ne_neg (f g : C(ThreeSphere, ThreeSphere)) (hne : ∀ x, f x ≠ -(g x)) :
    f.Homotopic g := by
  let v : I × ThreeSphere → Quaternion ℝ :=
    fun z ↦ (1 - (z.1 : ℝ)) • (f z.2).val + (z.1 : ℝ) • (g z.2).val
  have hv : Continuous v := by unfold v; fun_prop
  have hv₀ : ∀ z, v z ≠ 0 := fun z ↦ interpolate_ne_zero _ _ (hne z.2) _
  refine ⟨{
    toFun := fun z ↦ ⟨NormedSpace.normalize (v z),
      mem_sphere_zero_iff_norm.mpr (NormedSpace.norm_normalize (hv₀ z))⟩
    continuous_toFun := ((hv.norm.inv₀ fun z ↦ norm_ne_zero_iff.mpr (hv₀ z)).smul hv).subtype_mk _
    map_zero_left := ?_
    map_one_left := ?_
  }⟩
  · intro x
    apply Subtype.ext
    simpa [v] using NormedSpace.normalize_eq_self_of_norm_eq_one (norm_eq_of_mem_sphere (f x))
  · intro x
    apply Subtype.ext
    simpa [v] using NormedSpace.normalize_eq_self_of_norm_eq_one (norm_eq_of_mem_sphere (g x))

end TopologyByExample.OpenProblems.Solutions.TbeOp0464

end
end _Consolidated_007

-- Source: TbeOp0667.lean
section _Consolidated_008

/-!
# A countably compact abelian group with no `ω`-bounded group topology, in ZFC

Problem TBE-OP-0667 (Comfort's chapter of *Open Problems in Topology II*, Question 2.4) asks for
an abelian group that admits a Hausdorff countably compact group topology but no Hausdorff
`ω`-bounded group topology (one in which every countable set has compact closure), in ZFC.

The witness is the free abelian group of rank continuum. That it admits a Hausdorff countably
compact group topology is the main theorem of J. T. Fraga and V. de O. Rodrigues (arXiv:2608.17317,
an unrefereed preprint), whose Lean companion is ported in
`TopologyByExample.OpenProblems.Solutions.Wallace.*`; their paper does not mention Comfort's
question. That it admits no `ω`-bounded Hausdorff group topology is
`finsupp_int_not_isOmegaBounded`, from
`TopologyByExample.Spaces.Wallace.NoOmegaBounded`: an elementary argument
written by the agents that may well be known and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0667

/-- A group topology on `Multiplicative B` is an additive group topology on `B`. -/
lemma isTopologicalAddGroup_of_multiplicative {B : Type*} [AddGroup B]
    (t : TopologicalSpace (Multiplicative B)) (h : @IsTopologicalGroup (Multiplicative B) t _) :
    @IsTopologicalAddGroup B t _ :=
  letI : TopologicalSpace B := t
  { continuous_add := h.continuous_mul
    continuous_neg := h.continuous_inv }

/-- An additive group topology on `B` is a group topology on `Multiplicative B`. -/
lemma isTopologicalGroup_multiplicative {B : Type*} [AddGroup B] (t : TopologicalSpace B)
    (h : @IsTopologicalAddGroup B t _) : @IsTopologicalGroup (Multiplicative B) t _ :=
  letI : TopologicalSpace (Multiplicative B) := t
  { continuous_mul := h.continuous_add
    continuous_inv := h.continuous_neg }

open TopologyByExample.Wallace TopologyByExample.Wallace.TriangularPreprocess in
/-- **TBE-OP-0667.** The free abelian group of rank continuum, written multiplicatively, admits
a Hausdorff countably compact group topology (Fraga–Rodrigues) but no Hausdorff `ω`-bounded
group topology. -/
theorem proved : Opit2Ch38To55.ComfortCountablyCompactNotOmegaBoundedAbelianZFC := by
  obtain ⟨t, -, -, -, htg, ht2, hcc, -, -⟩ := continuumFreeAbelianGroup_mainTheorem_explicit
  refine ⟨Multiplicative ContinuumFreeGroup, inferInstance,
    ⟨t, isTopologicalGroup_multiplicative t htg, ht2, hcc⟩, ?_⟩
  rintro ⟨t', htg', ht2', hω⟩
  exact @finsupp_int_not_isOmegaBounded ContinuumIndex continuumIndex_infinite.nonempty.some t'
    (isTopologicalAddGroup_of_multiplicative t' htg') ht2' hω

end TopologyByExample.OpenProblems.Solutions.TbeOp0667

end
end _Consolidated_008

-- Source: TbeOp0670.lean
section _Consolidated_009

/-!
# TBE-OP-0670: A discrete MAP group with no Bohr-convergent sequence need not be abelian-by-finite

Problem TBE-OP-0670 (`Opit2Ch38To55.GalindoHernandezWuNoBohrConvSeqImpliesAbelianByFinite`, from
Galindo, Hernández, and Wu, *Open Problems in Topology II* (2007), Ch. 42, Question 9(a), p. 416)
asks whether every discrete maximally almost periodic (MAP) group containing no nontrivial
Bohr-convergent sequence must have a normal abelian subgroup of finite index. The answer is no,
in ZFC.

## The proof

Let `G` be the free 2-step nilpotent group of exponent `3` on countably many generators, realized
explicitly as `G := V × W` where `V := ℕ →₀ ZMod 3`, `P := {p : ℕ × ℕ // p.1 < p.2}`,
`W := P →₀ ZMod 3`, with multiplication `(v₁, w₁) * (v₂, w₂) := (v₁ + v₂, w₁ + w₂ + B v₁ v₂)`
using the alternating bi-additive cocycle `B v₁ v₂ (i, j) := v₁ i * v₂ j - v₁ j * v₂ i`.

1. **Finite-dimensional unitary representations:** Every pair `α, β : ℕ → ZMod 3` defines a
   homomorphism `Φ α β : G →* H3` into the 27-element Heisenberg group `H3` over `ZMod 3`.
   Composing with the left regular permutation representation `permMat : H3 → UnitaryMatrix 27`
   yields continuous 27-dimensional unitary representations `rep α β : FinUnitaryRep G 27` that
   separate points of `G`, proving `IsMAPGroup G`.
2. **No finite-index abelian subgroup:** Pigeonhole on cosets of the generators
   `u n := (single n 1, 0)` yields two commuting-pair candidates `x, y ∈ A` whose supports are
   strictly separated (`i₁ < j₁ < i₂ < j₂`), whence `B x.v y.v (i₁, i₂) = 1 ≠ 0` and
   `x * y ≠ y * x`.
3. **No nontrivial Bohr-convergent sequence:** Any Bohr-convergent sequence `s k → x` forces
   `Φ α β (x⁻¹ * s k) = 1` eventually for all `α, β : ℕ → ZMod 3`. A dual-space escape lemma
   forces `(x⁻¹ * s k).v = 0` eventually, leaving an injective sequence `(w k)` in `W` with
   `Q α β (w k) = 0` eventually for all `α, β`. Splitting on whether the vertex supports of `w k`
   eventually all meet a fixed finite set `B` (Case A: reduced to dual-space escape on the rows of
   `B`) or repeatedly escape every finite `B` (Case B: recursive extension of `α, β` via the
   bilinear four-point identity `f(1,1) - f(1,0) - f(0,1) + f(0,0) = w_{k_{r+1}}(p*) ≠ 0`) yields
   a contradiction.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0670

open Opit2Ch38To55

/-! ### 1. The free 2-step nilpotent group `G` of exponent 3 on `ℕ` -/

private abbrev V : Type := ℕ →₀ ZMod 3

private abbrev Pair : Type := {p : ℕ × ℕ // p.1 < p.2}

private abbrev W : Type := Pair →₀ ZMod 3

@[ext]
private structure G where
  v : V
  w : W

/-- Alternating bi-additive cocycle `B : V → V → W`. -/
private noncomputable def B (v₁ v₂ : V) : W :=
  let S : Finset ℕ := v₁.support ∪ v₂.support
  Finsupp.onFinset
    ((S ×ˢ S).subtype fun p : ℕ × ℕ ↦ p.1 < p.2)
    (fun p : Pair ↦ v₁ p.val.1 * v₂ p.val.2 - v₁ p.val.2 * v₂ p.val.1)
    (by
      intro p hp
      rw [Finset.mem_subtype, Finset.mem_product]
      by_cases h1 : v₁ p.val.1 = 0 ∧ v₂ p.val.1 = 0
      · exfalso
        exact hp (by simp only [h1.1, zero_mul, h1.2, mul_zero, sub_self])
      · by_cases h2 : v₁ p.val.2 = 0 ∧ v₂ p.val.2 = 0
        · exfalso
          exact hp (by simp only [h2.2, mul_zero, h2.1, zero_mul, sub_self])
        · constructor
          · rw [Finset.mem_union, Finsupp.mem_support_iff, Finsupp.mem_support_iff]
            tauto
          · rw [Finset.mem_union, Finsupp.mem_support_iff, Finsupp.mem_support_iff]
            tauto)

private lemma B_apply (v₁ v₂ : V) (p : Pair) :
    B v₁ v₂ p = v₁ p.val.1 * v₂ p.val.2 - v₁ p.val.2 * v₂ p.val.1 := by
  simp only [B, Finset.product_union, Finset.union_product, Finset.union_assoc,
      Finsupp.onFinset_apply]

private lemma B_add_left (v₁ v₂ v₃ : V) : B (v₁ + v₂) v₃ = B v₁ v₃ + B v₂ v₃ := by
  ext p
  simp only [B_apply, Finsupp.add_apply]
  ring

private lemma B_add_right (v₁ v₂ v₃ : V) : B v₁ (v₂ + v₃) = B v₁ v₂ + B v₁ v₃ := by
  ext p
  simp only [B_apply, Finsupp.add_apply]
  ring

private lemma B_zero_left (v : V) : B 0 v = 0 := by
  ext p
  simp only [B_apply, Finsupp.coe_zero, Pi.zero_apply, zero_mul, sub_self]

private lemma B_zero_right (v : V) : B v 0 = 0 := by
  ext p
  simp only [B_apply, Finsupp.coe_zero, Pi.zero_apply, mul_zero, sub_self]

private lemma B_neg_left_self (v : V) : B (-v) v = 0 := by
  ext p
  simp only [B_apply, Finsupp.neg_apply, Finsupp.coe_zero, Pi.zero_apply]
  ring

private noncomputable instance : Group G where
  one := ⟨0, 0⟩
  mul x y := ⟨x.v + y.v, x.w + y.w + B x.v y.v⟩
  inv x := ⟨-x.v, -x.w⟩
  mul_assoc x y z := by
    ext p
    · change (x.v + y.v + z.v) p = (x.v + (y.v + z.v)) p
      rw [add_assoc]
    · change (x.w + y.w + B x.v y.v + z.w + B (x.v + y.v) z.v) p =
        (x.w + (y.w + z.w + B y.v z.v) + B x.v (y.v + z.v)) p
      rw [B_add_left, B_add_right]
      simp only [Finsupp.add_apply]
      ring
  one_mul x := by
    ext p
    · change (0 + x.v) p = x.v p
      simp only [zero_add]
    · change (0 + x.w + B 0 x.v) p = x.w p
      simp only [zero_add, B_zero_left, add_zero]
  mul_one x := by
    ext p
    · change (x.v + 0) p = x.v p
      simp only [add_zero]
    · change (x.w + 0 + B x.v 0) p = x.w p
      simp only [add_zero, B_zero_right]
  inv_mul_cancel x := by
    ext p
    · change (-x.v + x.v) p = (0 : V) p
      simp only [neg_add_cancel, Finsupp.coe_zero, Pi.zero_apply]
    · change (-x.w + x.w + B (-x.v) x.v) p = (0 : W) p
      simp only [neg_add_cancel, B_neg_left_self, add_zero, Finsupp.coe_zero, Pi.zero_apply]

private lemma G_one_v : (1 : G).v = 0 := rfl
private lemma G_one_w : (1 : G).w = 0 := rfl
private lemma G_mul_v (x y : G) : (x * y).v = x.v + y.v := rfl
private lemma G_mul_w (x y : G) : (x * y).w = x.w + y.w + B x.v y.v := rfl
private lemma G_inv_v (x : G) : x⁻¹.v = -x.v := rfl
private lemma G_inv_w (x : G) : x⁻¹.w = -x.w := rfl

private instance : TopologicalSpace G := ⊥
private instance : DiscreteTopology G := ⟨rfl⟩

/-! ### 2. The 27-element Heisenberg group `H3` and its permutation representation -/

@[ext]
private structure H3 where
  a : ZMod 3
  b : ZMod 3
  c : ZMod 3
  deriving DecidableEq

private instance : Group H3 where
  one := ⟨0, 0, 0⟩
  mul x y := ⟨x.a + y.a, x.b + y.b, x.c + y.c + x.a * y.b - x.b * y.a⟩
  inv x := ⟨-x.a, -x.b, -x.c⟩
  mul_assoc x y z := by
    ext
    · change x.a + y.a + z.a = x.a + (y.a + z.a); ring
    · change x.b + y.b + z.b = x.b + (y.b + z.b); ring
    · change x.c + y.c + x.a * y.b - x.b * y.a + z.c + (x.a + y.a) * z.b - (x.b + y.b) * z.a =
        x.c + (y.c + z.c + y.a * z.b - y.b * z.a) + x.a * (y.b + z.b) - x.b * (y.a + z.a); ring
  one_mul x := by
    ext
    · change 0 + x.a = x.a; ring
    · change 0 + x.b = x.b; ring
    · change 0 + x.c + 0 * x.b - 0 * x.a = x.c; ring
  mul_one x := by
    ext
    · change x.a + 0 = x.a; ring
    · change x.b + 0 = x.b; ring
    · change x.c + 0 + x.a * 0 - x.b * 0 = x.c; ring
  inv_mul_cancel x := by
    ext
    · change -x.a + x.a = 0; ring
    · change -x.b + x.b = 0; ring
    · change -x.c + x.c + (-x.a) * x.b - (-x.b) * x.a = 0; ring

/-- Explicit equivalence `H3 ≃ Fin 27`. -/
private def equivH3 : H3 ≃ Fin 27 where
  toFun h := ⟨h.a.val + 3 * h.b.val + 9 * h.c.val, by
    have ha := h.a.val_lt
    have hb := h.b.val_lt
    have hc := h.c.val_lt
    omega⟩
  invFun k := ⟨(k.val % 3 : ℕ), ((k.val / 3) % 3 : ℕ), (k.val / 9 : ℕ)⟩
  left_inv h := by
    have ha := h.a.val_lt
    have hb := h.b.val_lt
    have hc := h.c.val_lt
    ext
    · apply ZMod.val_injective 3
      change (((h.a.val + 3 * h.b.val + 9 * h.c.val) % 3 : ℕ) : ZMod 3).val = h.a.val
      rw [ZMod.val_natCast]; omega
    · apply ZMod.val_injective 3
      change ((((h.a.val + 3 * h.b.val + 9 * h.c.val) / 3) % 3 : ℕ) : ZMod 3).val = h.b.val
      rw [ZMod.val_natCast]; omega
    · apply ZMod.val_injective 3
      change (((h.a.val + 3 * h.b.val + 9 * h.c.val) / 9 : ℕ) : ZMod 3).val = h.c.val
      rw [ZMod.val_natCast]; omega
  right_inv k := by
    ext
    have hk := k.isLt
    change ((k.val % 3 : ℕ) : ZMod 3).val + 3 * (((k.val / 3) % 3 : ℕ) : ZMod 3).val +
      9 * ((k.val / 9 : ℕ) : ZMod 3).val = k.val
    simp only [ZMod.val_natCast]
    omega

/-- Left regular permutation-matrix representation `H3 → UnitaryMatrix 27`. -/
private def permMat (h : H3) : UnitaryMatrix 27 :=
  ⟨fun i j ↦ if i = equivH3 (h * equivH3.symm j) then 1 else 0, by
    intro i j
    let k₀ : Fin 27 := equivH3 (h⁻¹ * equivH3.symm i)
    have hsingle : ∀ k ∈ (Finset.univ : Finset (Fin 27)), k ≠ k₀ →
        (if i = equivH3 (h * equivH3.symm k) then (1 : ℂ) else 0) *
          star (if j = equivH3 (h * equivH3.symm k) then (1 : ℂ) else 0) = 0 := by
      intro k _ hk
      have hne : i ≠ equivH3 (h * equivH3.symm k) := by
        intro heq
        apply hk
        have h1 : equivH3.symm i = h * equivH3.symm k := by
          rw [heq, Equiv.symm_apply_apply]
        have h2 : equivH3.symm k = h⁻¹ * equivH3.symm i := by
          rw [h1, inv_mul_cancel_left]
        calc k = equivH3 (equivH3.symm k) := (Equiv.apply_symm_apply _ _).symm
          _ = k₀ := by rw [h2]
      simp only [hne, ↓reduceIte, RCLike.star_def, MonoidWithZeroHom.map_ite_one_zero, mul_ite,
          mul_one, mul_zero, ite_self]
    rw [Finset.sum_eq_single k₀ hsingle (by simp)]
    have hk0 : equivH3 (h * equivH3.symm k₀) = i := by
      simp only [Equiv.symm_apply_apply, mul_inv_cancel_left, Equiv.apply_symm_apply, k₀]
    rw [hk0, ite_eq_left rfl, one_mul]
    by_cases hij : i = j
    · subst hij
      simp only [↓reduceIte, star_one]
    · have hji : j ≠ i := Ne.symm hij
      simp only [hji, ↓reduceIte, star_zero, hij]⟩

private lemma permMat_one : (permMat 1).val = matId 27 := by
  ext i j
  simp only [RCLike.star_def, permMat, one_mul, Equiv.apply_symm_apply, matId]

private lemma permMat_mul (h₁ h₂ : H3) :
    (permMat (h₁ * h₂)).val = matMul (permMat h₁).val (permMat h₂).val := by
  ext i j
  simp only [matMul, permMat]
  let k₀ : Fin 27 := equivH3 (h₂ * equivH3.symm j)
  have hsingle : ∀ k ∈ (Finset.univ : Finset (Fin 27)), k ≠ k₀ →
      (if i = equivH3 (h₁ * equivH3.symm k) then (1 : ℂ) else 0) *
        (if k = equivH3 (h₂ * equivH3.symm j) then (1 : ℂ) else 0) = 0 := by
    intro k _ hk
    simp only [ne_eq, k₀] at hk
    simp only [hk, ↓reduceIte, mul_zero]
  rw [Finset.sum_eq_single k₀ hsingle (by simp)]
  simp only [mul_assoc, Equiv.symm_apply_apply, ↓reduceIte, mul_one, k₀]

private lemma permMat_injective : Injective (fun h : H3 ↦ (permMat h).val) := by
  intro h₁ h₂ hEq
  have hentry := congr_fun (congr_fun hEq (equivH3 h₁)) (equivH3 1)
  simp only [permMat, Equiv.symm_apply_apply, mul_one, ↓reduceIte] at hentry
  by_cases h : equivH3 h₁ = equivH3 h₂
  · exact equivH3.injective h
  · simp only [h, ↓reduceIte, one_ne_zero] at hentry

private lemma eventually_eq_of_tendsto_permMat {h : ℕ → H3} {h₀ : H3}
    (ht : Tendsto (fun k ↦ permMat (h k)) atTop (𝓝 (permMat h₀))) :
    ∃ K : ℕ, ∀ k ≥ K, h k = h₀ := by
  let eval : UnitaryMatrix 27 → ℂ := fun U ↦ U.val (equivH3 h₀) (equivH3 1)
  have hcont : Continuous eval :=
    (continuous_apply (equivH3 1)).comp
      ((continuous_apply (equivH3 h₀)).comp continuous_subtypeVal)
  have ht' : Tendsto (fun k ↦ eval (permMat (h k))) atTop (𝓝 (eval (permMat h₀))) :=
    (hcont.tendsto _).comp ht
  have heval0 : eval (permMat h₀) = 1 := by
    simp only [RCLike.star_def, permMat, Equiv.symm_apply_apply, mul_one, ↓reduceIte, eval]
  rw [heval0] at ht'
  have hmem : {z : ℂ | z ≠ 0} ∈ 𝓝 (1 : ℂ) := isOpen_ne.mem_nhds one_ne_zero
  obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (ht'.eventually hmem)
  refine ⟨K, fun k hk ↦ ?_⟩
  have hne : eval (permMat (h k)) ≠ 0 := hK k hk
  simp only [eval, permMat, Equiv.symm_apply_apply, mul_one] at hne
  by_contra hneq
  have heq : equivH3 h₀ ≠ equivH3 (h k) := fun e ↦ hneq (equivH3.injective e).symm
  simp only [heq, ↓reduceIte, ne_eq, not_true_eq_false] at hne

/-! ### 3. Linear and alternating-bilinear functionals `L`, `Q` and homomorphisms `Φ` -/

private def L (α : ℕ → ZMod 3) (v : V) : ZMod 3 :=
  v.sum fun i c ↦ α i * c

private def Q (α β : ℕ → ZMod 3) (w : W) : ZMod 3 :=
  w.sum fun p c ↦ (α p.val.1 * β p.val.2 - α p.val.2 * β p.val.1) * c

private lemma L_add (α : ℕ → ZMod 3) (v₁ v₂ : V) : L α (v₁ + v₂) = L α v₁ + L α v₂ := by
  simpa [L] using Finsupp.sum_add_index' (f := v₁) (g := v₂)
    (h := fun i c ↦ α i * c) (fun _ ↦ by ring) (fun _ _ _ ↦ by ring)

private lemma L_zero (α : ℕ → ZMod 3) : L α 0 = 0 := by
  simp only [L, Finsupp.sum_zero_index]

private lemma Q_add (α β : ℕ → ZMod 3) (w₁ w₂ : W) : Q α β (w₁ + w₂) = Q α β w₁ + Q α β w₂ := by
  simpa [Q] using Finsupp.sum_add_index' (f := w₁) (g := w₂)
    (h := fun p c ↦ (α p.val.1 * β p.val.2 - α p.val.2 * β p.val.1) * c)
    (fun _ ↦ by ring) (fun _ _ _ ↦ by ring)

private lemma Q_zero (α β : ℕ → ZMod 3) : Q α β 0 = 0 := by
  simp only [Q, Finsupp.sum_zero_index]

private lemma L_eq_sum_of_support_subset (α : ℕ → ZMod 3) (v : V) {S : Finset ℕ}
    (hS : v.support ⊆ S) : L α v = ∑ i ∈ S, α i * v i := by
  unfold L Finsupp.sum
  refine Finset.sum_subset hS fun i _ hi ↦ ?_
  dsimp only
  rw [Finsupp.notMem_support_iff.mp hi, mul_zero]

/-- Partitioning `S ×ˢ S` into `i < j`, `j < i`, and `i = j`. -/
private lemma sum_lt_add_swap (S : Finset ℕ) (F : ℕ → ℕ → ZMod 3) :
    (∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2), (F p.1 p.2 + F p.2 p.1)) +
      ∑ i ∈ S, F i i = ∑ i ∈ S, ∑ j ∈ S, F i j := by
  let P := S ×ˢ S
  let Plt := P.filter (fun p : ℕ × ℕ ↦ p.1 < p.2)
  let Pgt := P.filter (fun p : ℕ × ℕ ↦ p.2 < p.1)
  let Peq := P.filter (fun p : ℕ × ℕ ↦ p.1 = p.2)
  have hswap : ∑ p ∈ Plt, F p.2 p.1 = ∑ p ∈ Pgt, F p.1 p.2 := by
    refine Finset.sum_bij (fun p _ ↦ (p.2, p.1)) ?_ ?_ ?_ ?_
    · intro p hp
      simp only [Plt, Pgt, P, Finset.mem_filter, Finset.mem_product] at hp ⊢
      exact ⟨⟨hp.1.2, hp.1.1⟩, hp.2⟩
    · intro p₁ _ p₂ _ h
      exact Prod.ext (congr_arg Prod.snd h) (congr_arg Prod.fst h)
    · intro q hq
      refine ⟨(q.2, q.1), ?_, rfl⟩
      simp only [Plt, Pgt, P, Finset.mem_filter, Finset.mem_product] at hq ⊢
      exact ⟨⟨hq.1.2, hq.1.1⟩, hq.2⟩
    · intro _ _; rfl
  have hdiag : ∑ i ∈ S, F i i = ∑ p ∈ Peq, F p.1 p.2 := by
    refine Finset.sum_bij (fun i _ ↦ (i, i)) ?_ ?_ ?_ ?_
    · intro i hi
      simp only [Finset.mem_filter, Finset.mem_product, hi, and_self, Peq, P]
    · intro i₁ _ i₂ _ h
      exact congr_arg Prod.fst h
    · intro p hp
      simp only [Peq, P, Finset.mem_filter, Finset.mem_product] at hp
      exact ⟨p.1, hp.1.1, Prod.ext rfl hp.2⟩
    · intro _ _; rfl
  have hunion : Plt ∪ Pgt ∪ Peq = P := by
    ext p
    simp only [Plt, Pgt, Peq, P, Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro ((h | h) | h) <;> exact h.1
    · intro hp
      rcases lt_trichotomy p.1 p.2 with h | h | h
      · exact Or.inl (Or.inl ⟨hp, h⟩)
      · exact Or.inr ⟨hp, h⟩
      · exact Or.inl (Or.inr ⟨hp, h⟩)
  have hdisj1 : Disjoint Plt Pgt := by
    rw [Finset.disjoint_left]
    intro p h1 h2
    simp only [Plt, Pgt, Finset.mem_filter] at h1 h2
    exact lt_asymm h1.2 h2.2
  have hdisj2 : Disjoint (Plt ∪ Pgt) Peq := by
    rw [Finset.disjoint_left]
    intro p h1 h2
    simp only [Plt, Pgt, Peq, Finset.mem_union, Finset.mem_filter] at h1 h2
    rcases h1 with h1 | h1
    · exact ne_of_lt h1.2 h2.2
    · exact ne_of_gt h1.2 h2.2
  rw [Finset.sum_add_distrib, hswap, hdiag, ← Finset.sum_union hdisj1,
    ← Finset.sum_union hdisj2, hunion, ← Finset.sum_product']

private lemma Q_B (α β : ℕ → ZMod 3) (v₁ v₂ : V) :
    Q α β (B v₁ v₂) = L α v₁ * L β v₂ - L β v₁ * L α v₂ := by
  let S : Finset ℕ := v₁.support ∪ v₂.support
  have hsup : (B v₁ v₂).support ⊆ (S ×ˢ S).subtype (fun p : ℕ × ℕ ↦ p.1 < p.2) := by
    intro p hp
    have hne : B v₁ v₂ p ≠ 0 := Finsupp.mem_support_iff.mp hp
    rw [B_apply] at hne
    rw [Finset.mem_subtype, Finset.mem_product]
    by_cases h1 : v₁ p.val.1 = 0 ∧ v₂ p.val.1 = 0
    · exfalso; exact hne (by simp only [h1.1, zero_mul, h1.2, mul_zero, sub_self])
    · by_cases h2 : v₁ p.val.2 = 0 ∧ v₂ p.val.2 = 0
      · exfalso; exact hne (by simp only [h2.2, mul_zero, h2.1, zero_mul, sub_self])
      · constructor <;>
        · rw [Finset.mem_union, Finsupp.mem_support_iff, Finsupp.mem_support_iff]
          tauto
  have hQ : Q α β (B v₁ v₂) =
      ∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2),
        (α p.1 * β p.2 - α p.2 * β p.1) * (v₁ p.1 * v₂ p.2 - v₁ p.2 * v₂ p.1) := by
    unfold Q Finsupp.sum
    rw [Finset.sum_subset hsup (fun p _ hp ↦ by
      dsimp only
      rw [Finsupp.notMem_support_iff.mp hp, mul_zero])]
    refine Finset.sum_bij (fun p _ ↦ p.val) ?_ ?_ ?_ ?_
    · intro p hp
      rw [Finset.mem_subtype] at hp
      exact Finset.mem_filter.mpr ⟨hp, p.property⟩
    · intro p₁ _ p₂ _ h
      exact Subtype.ext h
    · intro q hq
      rw [Finset.mem_filter] at hq
      exact ⟨⟨q, hq.2⟩, Finset.mem_subtype.mpr hq.1, rfl⟩
    · intro p _
      rw [B_apply]
  rw [hQ]
  let F₁ : ℕ → ℕ → ZMod 3 := fun i j ↦ (α i * v₁ i) * (β j * v₂ j)
  let F₂ : ℕ → ℕ → ZMod 3 := fun i j ↦ (α i * v₂ i) * (β j * v₁ j)
  have hterm : ∀ p : ℕ × ℕ,
      (α p.1 * β p.2 - α p.2 * β p.1) * (v₁ p.1 * v₂ p.2 - v₁ p.2 * v₂ p.1) =
        (F₁ p.1 p.2 + F₁ p.2 p.1) - (F₂ p.1 p.2 + F₂ p.2 p.1) := by
    intro p; simp only [F₁, F₂]; ring
  simp_rw [hterm, Finset.sum_sub_distrib]
  have h1 := sum_lt_add_swap S F₁
  have h2 := sum_lt_add_swap S F₂
  have hdiag : (∑ i ∈ S, F₁ i i) = ∑ i ∈ S, F₂ i i := by
    refine Finset.sum_congr rfl fun i _ ↦ ?_
    simp only [F₁, F₂]; ring
  have hdiff : (∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2), (F₁ p.1 p.2 + F₁ p.2 p.1)) -
      (∑ p ∈ (S ×ˢ S).filter (fun p : ℕ × ℕ ↦ p.1 < p.2), (F₂ p.1 p.2 + F₂ p.2 p.1)) =
      (∑ i ∈ S, ∑ j ∈ S, F₁ i j) - (∑ i ∈ S, ∑ j ∈ S, F₂ i j) := by
    rw [← h1, ← h2, hdiag]
    ring
  rw [hdiff]
  have hF1 : ∑ i ∈ S, ∑ j ∈ S, F₁ i j = L α v₁ * L β v₂ := by
    rw [L_eq_sum_of_support_subset α v₁ Finset.subset_union_left,
      L_eq_sum_of_support_subset β v₂ Finset.subset_union_right,
      Finset.sum_mul_sum]
  have hF2 : ∑ i ∈ S, ∑ j ∈ S, F₂ i j = L β v₁ * L α v₂ := by
    rw [L_eq_sum_of_support_subset β v₁ Finset.subset_union_left,
      L_eq_sum_of_support_subset α v₂ Finset.subset_union_right,
      mul_comm, Finset.sum_mul_sum]
  rw [hF1, hF2]

/-- Group homomorphism `Φ α β : G →* H3`. -/
private def Φ (α β : ℕ → ZMod 3) : G →* H3 where
  toFun g := ⟨L α g.v, L β g.v, Q α β g.w⟩
  map_one' := by
    ext
    · exact L_zero α
    · exact L_zero β
    · exact Q_zero α β
  map_mul' x y := by
    ext
    · exact L_add α x.v y.v
    · exact L_add β x.v y.v
    · change Q α β (x.w + y.w + B x.v y.v) =
        Q α β x.w + Q α β y.w + L α x.v * L β y.v - L β x.v * L α y.v
      rw [Q_add, Q_add, Q_B]
      ring

/-- Continuous 27-dimensional unitary representation `rep α β : FinUnitaryRep G 27`. -/
private def rep (α β : ℕ → ZMod 3) : FinUnitaryRep G 27 :=
  ⟨⟨fun g ↦ permMat (Φ α β g), continuous_of_discreteTopology⟩,
    by simp only [RCLike.star_def, ContinuousMap.coe_mk, map_one, permMat_one],
    fun g h ↦ by simp only [RCLike.star_def, ContinuousMap.coe_mk, map_mul, permMat_mul]⟩

private def delta (i : ℕ) : ℕ → ZMod 3 := fun t ↦ if t = i then 1 else 0

private lemma L_delta (i : ℕ) (v : V) : L (delta i) v = v i := by
  by_cases hi : i ∈ v.support
  · unfold L Finsupp.sum
    rw [Finset.sum_eq_single i (fun j _ hj ↦ by simp [delta, hj]) (fun h ↦ (h hi).elim)]
    simp only [delta, ↓reduceIte, one_mul]
  · unfold L Finsupp.sum
    rw [Finset.sum_eq_zero (fun j hj ↦ by
      have hne : j ≠ i := fun h ↦ hi (h ▸ hj)
      simp only [delta, hne, ↓reduceIte, zero_mul])]
    exact (Finsupp.notMem_support_iff.mp hi).symm

private lemma Q_delta_delta (p : Pair) (w : W) : Q (delta p.val.1) (delta p.val.2) w = w p := by
  have hcoef : ∀ q : Pair,
      delta p.val.1 q.val.1 * delta p.val.2 q.val.2 -
        delta p.val.2 q.val.1 * delta p.val.1 q.val.2 =
        if q = p then 1 else 0 := by
    intro q
    by_cases hqp : q = p
    · subst hqp
      have hne : q.val.1 ≠ q.val.2 := ne_of_lt q.property
      simp only [delta, ↓reduceIte, mul_one, hne, Ne.symm hne, mul_zero, sub_zero]
    · rw [ite_eq_right hqp]
      have h1 : delta p.val.1 q.val.1 * delta p.val.2 q.val.2 = 0 := by
        by_cases ha : q.val.1 = p.val.1
        · have hb : q.val.2 ≠ p.val.2 := fun hb ↦ hqp (Subtype.ext (Prod.ext ha hb))
          simp only [delta, hb, ↓reduceIte, mul_zero]
        · simp only [delta, ha, ↓reduceIte, mul_ite, mul_one, mul_zero, ite_self]
      have h2 : delta p.val.2 q.val.1 * delta p.val.1 q.val.2 = 0 := by
        by_cases ha : q.val.1 = p.val.2
        · have hb : q.val.2 ≠ p.val.1 := by
            intro hb
            have hlt1 : q.val.1 < q.val.2 := q.property
            have hlt2 : p.val.1 < p.val.2 := p.property
            omega
          simp only [delta, hb, ↓reduceIte, mul_zero]
        · simp only [delta, ha, ↓reduceIte, mul_ite, mul_one, mul_zero, ite_self]
      rw [h1, h2, sub_self]
  have hQeq :
      Q (delta p.val.1) (delta p.val.2) w = ∑ q ∈ w.support, (if q = p then 1 else 0) * w q := by
    unfold Q Finsupp.sum
    refine Finset.sum_congr rfl fun q _ ↦ ?_
    dsimp only
    rw [mul_comm (delta p.val.1 q.val.2) (delta p.val.2 q.val.1), hcoef q]
  rw [hQeq]
  by_cases hp : p ∈ w.support
  · rw [Finset.sum_eq_single p (fun q _ hq ↦ by simp [hq]) (fun h ↦ (h hp).elim)]
    simp only [↓reduceIte, one_mul]
  · rw [Finset.sum_eq_zero (fun q hq ↦ by
      have hne : q ≠ p := fun h ↦ hp (h ▸ hq)
      simp only [hne, ↓reduceIte, zero_mul])]
    exact (Finsupp.notMem_support_iff.mp hp).symm

/-! ### 4. `G` is maximally almost periodic (MAP) -/

private lemma isMAPGroup_G : IsMAPGroup G := by
  intro g hg
  by_cases hv : g.v ≠ 0
  · obtain ⟨i, hi⟩ : ∃ i : ℕ, g.v i ≠ 0 := by
      by_contra h
      push Not at h
      exact hv (Finsupp.ext h)
    refine ⟨27, rep (delta i) 0, ?_⟩
    intro heq
    have heq' : (permMat (Φ (delta i) 0 g)).val = (permMat 1).val := heq.trans permMat_one.symm
    have h1 : Φ (delta i) 0 g = 1 := permMat_injective heq'
    have ha : L (delta i) g.v = 0 := congr_arg H3.a h1
    rw [L_delta] at ha
    exact hi ha
  · push Not at hv
    have hw : g.w ≠ 0 := fun hw0 ↦ hg (by ext <;> simp [hv, hw0, G_one_v, G_one_w])
    obtain ⟨p, hp⟩ : ∃ p : Pair, g.w p ≠ 0 := by
      by_contra h
      push Not at h
      exact hw (Finsupp.ext h)
    refine ⟨27, rep (delta p.val.1) (delta p.val.2), ?_⟩
    intro heq
    have heq' : (permMat (Φ (delta p.val.1) (delta p.val.2) g)).val = (permMat 1).val :=
      heq.trans permMat_one.symm
    have h1 : Φ (delta p.val.1) (delta p.val.2) g = 1 := permMat_injective heq'
    have hc : Q (delta p.val.1) (delta p.val.2) g.w = 0 := congr_arg H3.c h1
    rw [Q_delta_delta] at hc
    exact hp hc

/-! ### 5. `G` has no finite-index abelian subgroup -/

private lemma no_finite_index_abelian_subgroup :
    ¬ ∃ A : Subgroup G, A.Normal ∧ (∀ a ∈ A, ∀ b ∈ A, a * b = b * a) ∧
      ∃ F : Finset G, ⋃ g ∈ F, (fun x ↦ g * x) '' (A : Set G) = univ := by
  rintro ⟨A, _, hAb, F, hcov⟩
  let u : ℕ → G := fun n ↦ ⟨Finsupp.single n 1, 0⟩
  have hcoset : ∀ n : ℕ, ∃ f : F, ∃ a ∈ A, f.val * a = u n := by
    intro n
    have hmem : u n ∈ ⋃ g ∈ F, (fun x ↦ g * x) '' (A : Set G) := by rw [hcov]; trivial
    rw [mem_iUnion₂] at hmem
    obtain ⟨g, hgF, a, haA, hga⟩ := hmem
    exact ⟨⟨g, hgF⟩, a, haA, hga⟩
  let M : ℕ := F.card
  -- Helper extracting `i < j` in `[offset, offset + M]` with `(u i)⁻¹ * (u j) ∈ A`.
  have hpair : ∀ offset : ℕ,
      ∃ i j : ℕ, offset ≤ i ∧ i < j ∧ j ≤ offset + M ∧ (u i)⁻¹ * u j ∈ A := by
    intro offset
    let pick : Fin (M + 1) → F := fun k ↦ Classical.choose (hcoset (offset + k.val))
    have hcard : Fintype.card F < Fintype.card (Fin (M + 1)) := by
      simp only [Fintype.card_coe, Fintype.card_fin, lt_add_iff_pos_right, Order.lt_one_iff, M]
    obtain ⟨k₁, k₂, hne, heq⟩ := Fintype.exists_ne_map_eq_of_card_lt pick hcard
    have hmemA : ∀ a b : Fin (M + 1), pick a = pick b →
        (u (offset + a.val))⁻¹ * u (offset + b.val) ∈ A := by
      intro a b hab
      obtain ⟨xa, hxaA, hxa⟩ := Classical.choose_spec (hcoset (offset + a.val))
      obtain ⟨xb, hxbA, hxb⟩ := Classical.choose_spec (hcoset (offset + b.val))
      have heq_prod : (u (offset + a.val))⁻¹ * u (offset + b.val) = xa⁻¹ * xb := by
        rw [← hxa, ← hxb, mul_inv_rev, mul_assoc, ← mul_assoc (pick a : G)⁻¹ (pick b : G) xb,
          hab, inv_mul_cancel, one_mul]
      rw [heq_prod]
      exact A.mul_mem (A.inv_mem hxaA) hxbA
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hlt
    · exact ⟨offset + k₁.val, offset + k₂.val, Nat.le_add_right _ _, by omega, by omega,
        hmemA k₁ k₂ heq⟩
    · exact ⟨offset + k₂.val, offset + k₁.val, Nat.le_add_right _ _, by omega, by omega,
        hmemA k₂ k₁ heq.symm⟩
  obtain ⟨i₁, j₁, _, hij₁, hj₁, hxA⟩ := hpair 0
  obtain ⟨i₂, j₂, hi₂, hij₂, _, hyA⟩ := hpair (M + 1)
  let x : G := (u i₁)⁻¹ * u j₁
  let y : G := (u i₂)⁻¹ * u j₂
  have hcomm : x * y = y * x := hAb x hxA y hyA
  let p : Pair := ⟨(i₁, i₂), by omega⟩
  have hxy : (x * y).w p = (y * x).w p := congr_arg (fun g : G ↦ g.w p) hcomm
  simp only [G_mul_w, Finsupp.add_apply, B_apply] at hxy
  have hxv1 : x.v i₁ = -1 := by
    have hne : j₁ ≠ i₁ := ne_of_gt hij₁
    simp only [G_mul_v, G_inv_v, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        Finsupp.single_eq_same, ne_eq, hne, not_false_eq_true, Finsupp.single_eq_of_ne', add_zero,
        x, u]
  have hxv2 : x.v i₂ = 0 := by
    have h1 : i₁ ≠ i₂ := by omega
    have h2 : j₁ ≠ i₂ := by omega
    simp only [G_mul_v, G_inv_v, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        ne_eq, h1, not_false_eq_true, Finsupp.single_eq_of_ne', neg_zero, h2, add_zero, x, u]
  have hyv1 : y.v i₁ = 0 := by
    have h1 : i₂ ≠ i₁ := by omega
    have h2 : j₂ ≠ i₁ := by omega
    simp only [G_mul_v, G_inv_v, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        ne_eq, h1, not_false_eq_true, Finsupp.single_eq_of_ne', neg_zero, h2, add_zero, y, u]
  have hyv2 : y.v i₂ = -1 := by
    have hne : j₂ ≠ i₂ := ne_of_gt hij₂
    simp only [G_mul_v, G_inv_v, Finsupp.coe_add, Finsupp.coe_neg, Pi.add_apply, Pi.neg_apply,
        Finsupp.single_eq_same, ne_eq, hne, not_false_eq_true, Finsupp.single_eq_of_ne', add_zero,
        y, u]
  simp only [p, hxv1, hxv2, hyv1, hyv2] at hxy
  have hcontra : (1 : ZMod 3) = -1 := by
    have h0 : x.w p + y.w p + (-1 * -1 - 0 * 0) = y.w p + x.w p + (0 * 0 - -1 * -1) := hxy
    linear_combination h0
  exact (by decide : (1 : ZMod 3) ≠ -1) hcontra

/-! ### 6. Dual-space escape lemma and absence of nontrivial Bohr-convergent sequences -/

private lemma dual_escape (u : ℕ → V)
    (h : ∀ α : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, L α (u k) = 0) :
    ∃ K₀ : ℕ, ∀ k ≥ K₀, u k = 0 := by
  classical
  by_contra hinf
  push Not at hinf
  have hfin_zero : ∀ S : Finset ℕ, ∃ K : ℕ, ∀ k ≥ K, ∀ i ∈ S, u k i = 0 := by
    intro S
    have hi : ∀ i : ℕ, ∃ K : ℕ, ∀ k ≥ K, u k i = 0 := fun i ↦ by
      obtain ⟨K, hK⟩ := h (delta i)
      exact ⟨K, fun k hk ↦ by simpa only [L_delta] using hK k hk⟩
    let Kof : ℕ → ℕ := fun i ↦ Classical.choose (hi i)
    refine ⟨S.sup Kof, fun k hk i hiS ↦ ?_⟩
    exact Classical.choose_spec (hi i) k (le_trans (Finset.le_sup (f := Kof) hiS) hk)
  -- Recursively choose `k_r` with `u (k_r) ≠ 0` and pairwise disjoint supports.
  let nextK : Finset ℕ → ℕ → ℕ := fun S m ↦
    let K1 := Classical.choose (hfin_zero S)
    Classical.choose (hinf (max m K1))
  let recPair : ℕ → ℕ × Finset ℕ := fun r ↦
    Nat.rec
      (let k0 := Classical.choose (hinf 0); (k0, (u k0).support))
      (fun _ prev ↦
        let k := nextK prev.2 (prev.1 + 1)
        (k, prev.2 ∪ (u k).support))
      r
  let seq : ℕ → ℕ := fun r ↦ (recPair r).1
  let Bset : ℕ → Finset ℕ := fun r ↦ (recPair r).2
  have hseq_ne : ∀ r, u (seq r) ≠ 0 := by
    intro r
    cases r with
    | zero => exact (Classical.choose_spec (hinf 0)).2
    | succ r => exact (Classical.choose_spec (hinf _)).2
  have hseq_lt : ∀ r, seq r < seq (r + 1) := by
    intro r
    have hge := (Classical.choose_spec
      (hinf (max (seq r + 1) (Classical.choose (hfin_zero (Bset r)))))).1
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_trans (le_max_left _ _) hge)
  have hseq_ge : ∀ r, r ≤ seq r := by
    intro r
    induction r with
    | zero => exact Nat.zero_le _
    | succ r ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hseq_lt r))
  have hB_sub : ∀ r, (u (seq r)).support ⊆ Bset r := by
    intro r
    cases r with
    | zero => exact Subset.rfl
    | succ r => exact Finset.subset_union_right
  have hB_mono : ∀ {a b : ℕ}, a ≤ b → Bset a ⊆ Bset b := by
    intro a b hab
    induction hab with
    | refl => exact Subset.rfl
    | step _ ih => exact Subset.trans ih Finset.subset_union_left
  have hdisj_prev : ∀ r, ∀ i ∈ Bset r, u (seq (r + 1)) i = 0 := by
    intro r i hi
    have hge := (Classical.choose_spec
      (hinf (max (seq r + 1) (Classical.choose (hfin_zero (Bset r)))))).1
    exact Classical.choose_spec (hfin_zero (Bset r)) (seq (r + 1))
      (le_trans (le_max_right _ _) hge) i hi
  have hpick : ∀ r, ∃ i : ℕ, i ∈ (u (seq r)).support := by
    intro r
    by_contra hemp
    push Not at hemp
    exact hseq_ne r (Finsupp.ext fun i ↦ Finsupp.notMem_support_iff.mp (hemp i))
  let idx : ℕ → ℕ := fun r ↦ Classical.choose (hpick r)
  have hidx_mem : ∀ r, idx r ∈ (u (seq r)).support := fun r ↦ Classical.choose_spec (hpick r)
  have hidx_ne : ∀ r m, r ≠ m → idx m ∉ (u (seq r)).support := by
    intro r m hne hmem
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · -- `r < m`, so `idx m` lies in `(u (seq m)).support`, disjoint from `Bset (m - 1) ⊇ Bset r`.
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      have hinB : idx (r + d + 1) ∈ Bset (r + d) :=
        hB_mono (Nat.le_add_right r d) (hB_sub r hmem)
      have hzero : u (seq (r + d + 1)) (idx (r + d + 1)) = 0 := hdisj_prev (r + d) _ hinB
      exact (Finsupp.mem_support_iff.mp (hidx_mem (r + d + 1))) hzero
    · -- `m < r`, so `idx m ∈ Bset m ⊆ Bset (r - 1)`, hence `u (seq r) (idx m) = 0`.
      obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hlt
      have hinB : idx m ∈ Bset (m + d) :=
        hB_mono (Nat.le_add_right m d) (hB_sub m (hidx_mem m))
      have hzero : u (seq (m + d + 1)) (idx m) = 0 := hdisj_prev (m + d) _ hinB
      exact (Finsupp.mem_support_iff.mp hmem) hzero
  let α : ℕ → ZMod 3 := fun t ↦ if ∃ m : ℕ, t = idx m then 1 else 0
  obtain ⟨K, hK⟩ := h α
  have hL : L α (u (seq K)) = u (seq K) (idx K) := by
    unfold L Finsupp.sum
    rw [Finset.sum_eq_single (idx K)
      (fun j hj hne ↦ by
        have hno : ¬ ∃ m : ℕ, j = idx m := by
          rintro ⟨m, rfl⟩
          have hKm : K ≠ m := fun e ↦ hne (e ▸ rfl)
          exact hidx_ne K m hKm hj
        simp only [hno, ↓reduceIte, zero_mul, α])
      (fun h ↦ (h (hidx_mem K)).elim)]
    have hex : ∃ m : ℕ, idx K = idx m := ⟨K, rfl⟩
    simp only [hex, ↓reduceIte, one_mul, α]
  have hzero : L α (u (seq K)) = 0 := hK (seq K) (hseq_ge K)
  rw [hL] at hzero
  exact (Finsupp.mem_support_iff.mp (hidx_mem K)) hzero

/-- Vertex support of `w : W`: all coordinates appearing in pairs of `w.support`. -/
private def Vsupp (w : W) : Finset ℕ :=
  w.support.biUnion fun p ↦ {p.val.1, p.val.2}

/-- Row functional `row i w : V` representing `j ↦ M(w)_{i, j}`. -/
private noncomputable def row (i : ℕ) (w : W) : V :=
  Finsupp.onFinset (Vsupp w)
    (fun j ↦ if h : i < j then w ⟨(i, j), h⟩ else if h' : j < i then -w ⟨(j, i), h'⟩ else 0)
    (by
      intro j hj
      by_cases h1 : i < j
      · simp only [dite_eq_left h1] at hj
        exact Finset.mem_biUnion.mpr ⟨⟨(i, j), h1⟩, Finsupp.mem_support_iff.mpr hj, by simp⟩
      · by_cases h2 : j < i
        · simp only [dite_eq_right h1, dite_eq_left h2, neg_ne_zero] at hj
          exact Finset.mem_biUnion.mpr ⟨⟨(j, i), h2⟩, Finsupp.mem_support_iff.mpr hj, by simp⟩
        · simp only [dite_eq_right h1, dite_eq_right h2] at hj
          exact (hj rfl).elim)

private lemma row_apply (i : ℕ) (w : W) (j : ℕ) :
    row i w j = if h : i < j then w ⟨(i, j), h⟩ else if h' : j < i then -w ⟨(j, i), h'⟩ else 0 := by
  simp only [row, Finsupp.onFinset_apply]

private lemma L_row_eq_Q_delta (i : ℕ) (β : ℕ → ZMod 3) (w : W) :
    L β (row i w) = Q (delta i) β w := by
  have hsup : (row i w).support ⊆ Vsupp w := by
    intro j hj
    have hne : row i w j ≠ 0 := Finsupp.mem_support_iff.mp hj
    rw [row_apply] at hne
    by_cases h1 : i < j
    · simp only [dite_eq_left h1] at hne
      exact Finset.mem_biUnion.mpr ⟨⟨(i, j), h1⟩, Finsupp.mem_support_iff.mpr hne, by simp⟩
    · by_cases h2 : j < i
      · simp only [dite_eq_right h1, dite_eq_left h2, neg_ne_zero] at hne
        exact Finset.mem_biUnion.mpr ⟨⟨(j, i), h2⟩, Finsupp.mem_support_iff.mpr hne, by simp⟩
      · simp only [dite_eq_right h1, dite_eq_right h2] at hne
        exact (hne rfl).elim
  rw [L_eq_sum_of_support_subset β (row i w) hsup]
  -- Split `Vsupp w` into `j > i` and `j < i` and match with `w.support`.
  let S_gt := (Vsupp w).filter (fun j ↦ i < j)
  let S_lt := (Vsupp w).filter (fun j ↦ j < i)
  let S_eq := (Vsupp w).filter (fun j ↦ j = i)
  have hpart : S_gt ∪ S_lt ∪ S_eq = Vsupp w := by
    ext j
    simp only [S_gt, S_lt, S_eq, Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro ((h | h) | h) <;> exact h.1
    · intro hj
      rcases lt_trichotomy j i with h | h | h
      · exact Or.inl (Or.inr ⟨hj, h⟩)
      · exact Or.inr ⟨hj, h⟩
      · exact Or.inl (Or.inl ⟨hj, h⟩)
  have hd1 : Disjoint S_gt S_lt := by
    rw [Finset.disjoint_left]; intro j h1 h2
    simp only [S_gt, S_lt, Finset.mem_filter] at h1 h2
    exact lt_asymm h1.2 h2.2
  have hd2 : Disjoint (S_gt ∪ S_lt) S_eq := by
    rw [Finset.disjoint_left]; intro j h1 h2
    simp only [S_gt, S_lt, S_eq, Finset.mem_union, Finset.mem_filter] at h1 h2
    rcases h1 with h1 | h1
    · exact ne_of_gt h1.2 h2.2
    · exact ne_of_lt h1.2 h2.2
  rw [← hpart, Finset.sum_union hd2, Finset.sum_union hd1]
  have hSeq : ∑ j ∈ S_eq, β j * row i w j = 0 := by
    refine Finset.sum_eq_zero fun j hj ↦ ?_
    have hji : j = i := (Finset.mem_filter.mp hj).2
    subst hji
    simp only [row_apply, lt_self_iff_false, ↓reduceDIte, mul_zero]
  rw [hSeq, add_zero]
  -- Now split `w.support` into `p.val.1 = i`, `p.val.2 = i`, and neither.
  let W1 := w.support.filter (fun p : Pair ↦ p.val.1 = i)
  let W2 := w.support.filter (fun p : Pair ↦ p.val.2 = i)
  let W0 := w.support.filter (fun p : Pair ↦ p.val.1 ≠ i ∧ p.val.2 ≠ i)
  have hWpart : W1 ∪ W2 ∪ W0 = w.support := by
    ext p
    simp only [W1, W2, W0, Finset.mem_union, Finset.mem_filter]
    constructor
    · rintro ((h | h) | h) <;> exact h.1
    · intro hp
      by_cases h1 : p.val.1 = i
      · exact Or.inl (Or.inl ⟨hp, h1⟩)
      · by_cases h2 : p.val.2 = i
        · exact Or.inl (Or.inr ⟨hp, h2⟩)
        · exact Or.inr ⟨hp, h1, h2⟩
  have hWd1 : Disjoint W1 W2 := by
    rw [Finset.disjoint_left]; intro p h1 h2
    simp only [W1, W2, Finset.mem_filter] at h1 h2
    exact ne_of_lt p.property (h1.2.trans h2.2.symm)
  have hWd2 : Disjoint (W1 ∪ W2) W0 := by
    rw [Finset.disjoint_left]; intro p h1 h2
    simp only [W1, W2, W0, Finset.mem_union, Finset.mem_filter] at h1 h2
    rcases h1 with h1 | h1
    · exact h2.2.1 h1.2
    · exact h2.2.2 h1.2
  unfold Q Finsupp.sum
  rw [← hWpart, Finset.sum_union hWd2, Finset.sum_union hWd1]
  have hW0 : ∑ p ∈ W0, (delta i p.val.1 * β p.val.2 - delta i p.val.2 * β p.val.1) * w p = 0 := by
    refine Finset.sum_eq_zero fun p hp ↦ ?_
    have hne := (Finset.mem_filter.mp hp).2
    simp only [delta, hne.1, ↓reduceIte, zero_mul, hne.2, sub_self]
  rw [hW0, add_zero]
  have hsum1 : ∑ j ∈ S_gt, β j * row i w j =
      ∑ p ∈ W1, (delta i p.val.1 * β p.val.2 - delta i p.val.2 * β p.val.1) * w p := by
    have hgt_sub : ∀ j ∈ S_gt, j ∉ (W1.image (fun p : Pair ↦ p.val.2)) → β j * row i w j = 0 := by
      intro j hj hnot
      have hlt : i < j := (Finset.mem_filter.mp hj).2
      rw [row_apply, dite_eq_left hlt]
      by_cases hw0 : w ⟨(i, j), hlt⟩ = 0
      · rw [hw0, mul_zero]
      · exfalso
        apply hnot
        exact Finset.mem_image.mpr ⟨⟨(i, j), hlt⟩,
          Finset.mem_filter.mpr ⟨Finsupp.mem_support_iff.mpr hw0, rfl⟩, rfl⟩
    have himg_sub : W1.image (fun p : Pair ↦ p.val.2) ⊆ S_gt := by
      intro j hj
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hj
      obtain ⟨hps, hpi⟩ := Finset.mem_filter.mp hp
      refine Finset.mem_filter.mpr ⟨?_, hpi ▸ p.property⟩
      exact Finset.mem_biUnion.mpr ⟨p, hps, by simp⟩
    rw [← Finset.sum_subset himg_sub hgt_sub]
    rw [Finset.sum_image (by
      intro p₁ hp₁ p₂ hp₂ heq
      have h1 : p₁.val.1 = i := (Finset.mem_filter.mp hp₁).2
      have h2 : p₂.val.1 = i := (Finset.mem_filter.mp hp₂).2
      exact Subtype.ext (Prod.ext (h1.trans h2.symm) heq))]
    refine Finset.sum_congr rfl fun p hp ↦ ?_
    have h1 : p.val.1 = i := (Finset.mem_filter.mp hp).2
    have hlt : i < p.val.2 := h1 ▸ p.property
    have hne : p.val.2 ≠ i := ne_of_gt hlt
    rw [row_apply, dite_eq_left hlt]
    have hpeq : (⟨(i, p.val.2), hlt⟩ : Pair) = p := Subtype.ext (Prod.ext h1.symm rfl)
    rw [hpeq]
    simp only [delta, h1, ↓reduceIte, one_mul, hne, zero_mul, sub_zero]
  have hsum2 : ∑ j ∈ S_lt, β j * row i w j =
      ∑ p ∈ W2, (delta i p.val.1 * β p.val.2 - delta i p.val.2 * β p.val.1) * w p := by
    have hlt_sub : ∀ j ∈ S_lt, j ∉ (W2.image (fun p : Pair ↦ p.val.1)) → β j * row i w j = 0 := by
      intro j hj hnot
      have hlt : j < i := (Finset.mem_filter.mp hj).2
      have hnotgt : ¬ i < j := not_lt_of_gt hlt
      rw [row_apply, dite_eq_right hnotgt, dite_eq_left hlt]
      by_cases hw0 : w ⟨(j, i), hlt⟩ = 0
      · rw [hw0, neg_zero, mul_zero]
      · exfalso
        apply hnot
        exact Finset.mem_image.mpr ⟨⟨(j, i), hlt⟩,
          Finset.mem_filter.mpr ⟨Finsupp.mem_support_iff.mpr hw0, rfl⟩, rfl⟩
    have himg_sub : W2.image (fun p : Pair ↦ p.val.1) ⊆ S_lt := by
      intro j hj
      obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hj
      obtain ⟨hps, hpi⟩ := Finset.mem_filter.mp hp
      refine Finset.mem_filter.mpr ⟨?_, hpi ▸ p.property⟩
      exact Finset.mem_biUnion.mpr ⟨p, hps, by simp⟩
    rw [← Finset.sum_subset himg_sub hlt_sub]
    rw [Finset.sum_image (by
      intro p₁ hp₁ p₂ hp₂ heq
      have h1 : p₁.val.2 = i := (Finset.mem_filter.mp hp₁).2
      have h2 : p₂.val.2 = i := (Finset.mem_filter.mp hp₂).2
      exact Subtype.ext (Prod.ext heq (h1.trans h2.symm)))]
    refine Finset.sum_congr rfl fun p hp ↦ ?_
    have h2 : p.val.2 = i := (Finset.mem_filter.mp hp).2
    have hlt : p.val.1 < i := h2 ▸ p.property
    have hnotgt : ¬ i < p.val.1 := not_lt_of_gt hlt
    have hne : p.val.1 ≠ i := ne_of_lt hlt
    rw [row_apply, dite_eq_right hnotgt, dite_eq_left hlt]
    have hpeq : (⟨(p.val.1, i), hlt⟩ : Pair) = p := Subtype.ext (Prod.ext rfl h2.symm)
    rw [hpeq]
    simp only [mul_neg, delta, hne, ↓reduceIte, h2, zero_mul, one_mul, zero_sub, neg_mul]
  rw [hsum1, hsum2]

/-- Four-point bilinear identity for `Q`: changing `α` at `i*` and `β` at `j*` (`i* < j*`)
extracts `w ⟨(i*, j*), _⟩` when `i*, j*` are outside the supports of `α, β`. -/
private lemma Q_four_point (α β : ℕ → ZMod 3) (w : W) (p : Pair) :
    let α1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 1 else α t
    let α0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 0 else α t
    let β1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 1 else β t
    let β0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 0 else β t
    Q α1 β1 w - Q α1 β0 w - Q α0 β1 w + Q α0 β0 w = w p := by
  intro α1 α0 β1 β0
  have hα : ∀ t, α1 t - α0 t = delta p.val.1 t := fun t ↦ by
    by_cases h : t = p.val.1 <;> simp [α1, α0, delta, h]
  have hβ : ∀ t, β1 t - β0 t = delta p.val.2 t := fun t ↦ by
    by_cases h : t = p.val.2 <;> simp [β1, β0, delta, h]
  have hcomb : Q α1 β1 w - Q α1 β0 w - Q α0 β1 w + Q α0 β0 w =
      Q (delta p.val.1) (delta p.val.2) w := by
    unfold Q Finsupp.sum
    rw [← Finset.sum_sub_distrib, ← Finset.sum_sub_distrib, ← Finset.sum_add_distrib]
    refine Finset.sum_congr rfl fun q _ ↦ ?_
    dsimp only
    have ha1 := hα q.val.1
    have ha2 := hα q.val.2
    have hb1 := hβ q.val.1
    have hb2 := hβ q.val.2
    rw [← ha1, ← ha2, ← hb1, ← hb2]
    ring
  rw [hcomb, Q_delta_delta]

private lemma Q_congr_on_Vsupp {α₁ α₂ β₁ β₂ : ℕ → ZMod 3} {w : W}
    (hα : ∀ t ∈ Vsupp w, α₁ t = α₂ t) (hβ : ∀ t ∈ Vsupp w, β₁ t = β₂ t) :
    Q α₁ β₁ w = Q α₂ β₂ w := by
  unfold Q Finsupp.sum
  refine Finset.sum_congr rfl fun p hp ↦ ?_
  dsimp only
  have h1 : p.val.1 ∈ Vsupp w := Finset.mem_biUnion.mpr ⟨p, hp, by simp⟩
  have h2 : p.val.2 ∈ Vsupp w := Finset.mem_biUnion.mpr ⟨p, hp, by simp⟩
  rw [hα _ h1, hα _ h2, hβ _ h1, hβ _ h2]

private structure CaseBState where
  k : ℕ
  B : Finset ℕ
  α : ℕ → ZMod 3
  β : ℕ → ZMod 3

private lemma caseB_contradiction (w : ℕ → W) (K₀ : ℕ)
    (hQ0 : ∀ α β : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, Q α β (w k) = 0)
    (hCaseB : ∀ (B : Finset ℕ) (K : ℕ),
      ∃ k ≥ K, ∃ p ∈ (w k).support, p.val.1 ∉ B ∧ p.val.2 ∉ B) : False := by
  classical
  have hext : ∀ (B : Finset ℕ) (α β : ℕ → ZMod 3) (k : ℕ) (p : Pair),
      p ∈ (w k).support → p.val.1 ∉ B → p.val.2 ∉ B →
      ∃ α' β' : ℕ → ZMod 3,
        (∀ t ∈ B, α' t = α t) ∧ (∀ t ∈ B, β' t = β t) ∧ Q α' β' (w k) ≠ 0 := by
    intro B α β k p hp h1 h2
    let α1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 1 else α t
    let α0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.1 then 0 else α t
    let β1 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 1 else β t
    let β0 : ℕ → ZMod 3 := fun t ↦ if t = p.val.2 then 0 else β t
    have h4 := Q_four_point α β (w k) p
    have hne : w k p ≠ 0 := Finsupp.mem_support_iff.mp hp
    have hα1B : ∀ t ∈ B, α1 t = α t := fun t ht ↦ by
      simp only [show t ≠ p.val.1 from fun e ↦ h1 (e ▸ ht), ↓reduceIte, α1]
    have hα0B : ∀ t ∈ B, α0 t = α t := fun t ht ↦ by
      simp only [show t ≠ p.val.1 from fun e ↦ h1 (e ▸ ht), ↓reduceIte, α0]
    have hβ1B : ∀ t ∈ B, β1 t = β t := fun t ht ↦ by
      simp only [show t ≠ p.val.2 from fun e ↦ h2 (e ▸ ht), ↓reduceIte, β1]
    have hβ0B : ∀ t ∈ B, β0 t = β t := fun t ht ↦ by
      simp only [show t ≠ p.val.2 from fun e ↦ h2 (e ▸ ht), ↓reduceIte, β0]
    by_cases c11 : Q α1 β1 (w k) ≠ 0
    · exact ⟨α1, β1, hα1B, hβ1B, c11⟩
    · by_cases c10 : Q α1 β0 (w k) ≠ 0
      · exact ⟨α1, β0, hα1B, hβ0B, c10⟩
      · by_cases c01 : Q α0 β1 (w k) ≠ 0
        · exact ⟨α0, β1, hα0B, hβ1B, c01⟩
        · by_cases c00 : Q α0 β0 (w k) ≠ 0
          · exact ⟨α0, β0, hα0B, hβ0B, c00⟩
          · push Not at c11 c10 c01 c00
            exfalso
            apply hne
            rw [← h4, c11, c10, c01, c00]
            ring
  let nextState : CaseBState → CaseBState := fun prev ↦
    let hstep := hCaseB prev.B (prev.k + 1)
    let k' := Classical.choose hstep
    let hp' := Classical.choose_spec hstep
    let p' := Classical.choose hp'.2
    let hpp' := Classical.choose_spec hp'.2
    let hpair' := hext prev.B prev.α prev.β k' p' hpp'.1 hpp'.2.1 hpp'.2.2
    let α' := Classical.choose hpair'
    let β' := Classical.choose (Classical.choose_spec hpair')
    ⟨k', prev.B ∪ Vsupp (w k'), α', β'⟩
  have hnext : ∀ prev : CaseBState,
      prev.k < (nextState prev).k ∧
      (nextState prev).B = prev.B ∪ Vsupp (w (nextState prev).k) ∧
      (∀ t ∈ prev.B, (nextState prev).α t = prev.α t) ∧
      (∀ t ∈ prev.B, (nextState prev).β t = prev.β t) ∧
      Q (nextState prev).α (nextState prev).β (w (nextState prev).k) ≠ 0 := by
    intro prev
    set hstep := hCaseB prev.B (prev.k + 1)
    set k' := Classical.choose hstep
    set hp' := Classical.choose_spec hstep
    set p' := Classical.choose hp'.2
    set hpp' := Classical.choose_spec hp'.2
    set hpair' := hext prev.B prev.α prev.β k' p' hpp'.1 hpp'.2.1 hpp'.2.2
    have hspec := Classical.choose_spec (Classical.choose_spec hpair')
    exact ⟨hp'.1, rfl, hspec.1, hspec.2.1, hspec.2.2⟩
  let baseSpec := hCaseB ∅ K₀
  let k0 := Classical.choose baseSpec
  let p0 := Classical.choose (Classical.choose_spec baseSpec).2
  let state : ℕ → CaseBState := fun r ↦
    Nat.rec ⟨k0, Vsupp (w k0), delta p0.val.1, delta p0.val.2⟩ (fun _ prev ↦ nextState prev) r
  have hstate_succ : ∀ r, state (r + 1) = nextState (state r) := fun _ ↦ rfl
  have hVsub : ∀ r, Vsupp (w (state r).k) ⊆ (state r).B := by
    intro r
    cases r with
    | zero => exact Subset.rfl
    | succ r =>
      rw [hstate_succ, (hnext (state r)).2.1]
      exact Finset.subset_union_right
  have hBmono : ∀ {a b : ℕ}, a ≤ b → (state a).B ⊆ (state b).B := by
    intro a b hab
    induction hab with
    | refl => exact Subset.rfl
    | @step m _ ih =>
      rw [hstate_succ, (hnext (state m)).2.1]
      exact Subset.trans ih Finset.subset_union_left
  have hα_agree : ∀ {a b : ℕ}, a ≤ b → ∀ t ∈ (state a).B, (state b).α t = (state a).α t := by
    intro a b hab
    induction hab with
    | refl => intro _ _; rfl
    | @step m hm ih =>
      intro t ht
      have htm : t ∈ (state m).B := hBmono hm ht
      rw [hstate_succ]
      exact ((hnext (state m)).2.2.1 t htm).trans (ih t ht)
  have hβ_agree : ∀ {a b : ℕ}, a ≤ b → ∀ t ∈ (state a).B, (state b).β t = (state a).β t := by
    intro a b hab
    induction hab with
    | refl => intro _ _; rfl
    | @step m hm ih =>
      intro t ht
      have htm : t ∈ (state m).B := hBmono hm ht
      rw [hstate_succ]
      exact ((hnext (state m)).2.2.2.1 t htm).trans (ih t ht)
  have hQne : ∀ r, Q (state r).α (state r).β (w (state r).k) ≠ 0 := by
    intro r
    cases r with
    | zero =>
      change Q (delta p0.val.1) (delta p0.val.2) (w k0) ≠ 0
      rw [Q_delta_delta]
      exact Finsupp.mem_support_iff.mp
        (Classical.choose_spec (Classical.choose_spec baseSpec).2).1
    | succ r =>
      rw [hstate_succ]
      exact (hnext (state r)).2.2.2.2
  have hk_lt : ∀ r, (state r).k < (state (r + 1)).k := by
    intro r
    rw [hstate_succ]
    exact (hnext (state r)).1
  have hk_ge : ∀ r, r ≤ (state r).k := by
    intro r
    induction r with
    | zero => exact Nat.zero_le _
    | succ r ih => exact Nat.succ_le_of_lt (lt_of_le_of_lt ih (hk_lt r))
  let α : ℕ → ZMod 3 := fun t ↦
    if h : ∃ r : ℕ, t ∈ (state r).B then (state (Classical.choose h)).α t else 0
  let β : ℕ → ZMod 3 := fun t ↦
    if h : ∃ r : ℕ, t ∈ (state r).B then (state (Classical.choose h)).β t else 0
  have hα_global : ∀ r, ∀ t ∈ (state r).B, α t = (state r).α t := by
    intro r t ht
    have hex : ∃ m : ℕ, t ∈ (state m).B := ⟨r, ht⟩
    simp only [α, dite_eq_left hex]
    set m := Classical.choose hex
    have htm : t ∈ (state m).B := Classical.choose_spec hex
    rcases le_total r m with hle | hle
    · exact hα_agree hle t ht
    · exact (hα_agree hle t htm).symm
  have hβ_global : ∀ r, ∀ t ∈ (state r).B, β t = (state r).β t := by
    intro r t ht
    have hex : ∃ m : ℕ, t ∈ (state m).B := ⟨r, ht⟩
    simp only [β, dite_eq_left hex]
    set m := Classical.choose hex
    have htm : t ∈ (state m).B := Classical.choose_spec hex
    rcases le_total r m with hle | hle
    · exact hβ_agree hle t ht
    · exact (hβ_agree hle t htm).symm
  obtain ⟨K, hK⟩ := hQ0 α β
  have hzero : Q α β (w (state K).k) = 0 := hK (state K).k (hk_ge K)
  have heq : Q α β (w (state K).k) = Q (state K).α (state K).β (w (state K).k) :=
    Q_congr_on_Vsupp
      (fun t ht ↦ hα_global K t (hVsub K ht))
      (fun t ht ↦ hβ_global K t (hVsub K ht))
  exact hQne K (heq.symm.trans hzero)

private lemma no_bohr_convergent_seq :
    ¬ ∃ (s : ℕ → G) (x : G), Injective s ∧
      ∀ (n : ℕ) (π : FinUnitaryRep G n), Tendsto (fun k ↦ π.val (s k)) atTop (𝓝 (π.val x)) := by
  rintro ⟨s, x, hsinj, hconv⟩
  let t : ℕ → G := fun k ↦ x⁻¹ * s k
  have htinj : Injective t := fun k₁ k₂ h ↦ hsinj (mul_left_cancel h)
  have hΦ0 : ∀ α β : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, Φ α β (t k) = 1 := by
    intro α β
    obtain ⟨K, hK⟩ := eventually_eq_of_tendsto_permMat (hconv 27 (rep α β))
    refine ⟨K, fun k hk ↦ ?_⟩
    simp only [t, map_mul, map_inv, hK k hk, inv_mul_cancel]
  have hv_zero : ∃ K₀ : ℕ, ∀ k ≥ K₀, (t k).v = 0 := by
    apply dual_escape (fun k ↦ (t k).v)
    intro α
    obtain ⟨K, hK⟩ := hΦ0 α 0
    exact ⟨K, fun k hk ↦ congr_arg H3.a (hK k hk)⟩
  obtain ⟨K₀, hK₀⟩ := hv_zero
  let w : ℕ → W := fun k ↦ (t k).w
  have hw_inj : ∀ k₁ ≥ K₀, ∀ k₂ ≥ K₀, w k₁ = w k₂ → k₁ = k₂ := by
    intro k₁ hk₁ k₂ hk₂ heq
    apply htinj
    ext p
    · rw [hK₀ k₁ hk₁, hK₀ k₂ hk₂]
    · exact congr_arg (fun z : W ↦ z p) heq
  have hQ0 : ∀ α β : ℕ → ZMod 3, ∃ K : ℕ, ∀ k ≥ K, Q α β (w k) = 0 := by
    intro α β
    obtain ⟨K, hK⟩ := hΦ0 α β
    exact ⟨K, fun k hk ↦ congr_arg H3.c (hK k hk)⟩
  by_cases hCaseA :
      ∃ B : Finset ℕ, ∃ K₁ : ℕ, K₀ ≤ K₁ ∧
        ∀ k ≥ K₁, ∀ p ∈ (w k).support, p.val.1 ∈ B ∨ p.val.2 ∈ B
  · obtain ⟨B, K₁, hK01, hhit⟩ := hCaseA
    have hrow_zero : ∀ i : ℕ, ∃ K : ℕ, ∀ k ≥ K, row i (w k) = 0 := by
      intro i
      apply dual_escape (fun k ↦ row i (w k))
      intro β
      obtain ⟨K, hK⟩ := hQ0 (delta i) β
      exact ⟨K, fun k hk ↦ by rw [L_row_eq_Q_delta]; exact hK k hk⟩
    let Kof : ℕ → ℕ := fun i ↦ Classical.choose (hrow_zero i)
    let Kstar : ℕ := max K₁ (B.sup Kof)
    have hw_all_zero : ∀ k ≥ Kstar, w k = 0 := by
      intro k hk
      ext p
      by_contra hne
      have hp : p ∈ (w k).support := Finsupp.mem_support_iff.mpr hne
      rcases hhit k (le_trans (le_max_left _ _) hk) p hp with h1 | h2
      · have hrow : row p.val.1 (w k) = 0 :=
          Classical.choose_spec (hrow_zero p.val.1) k
            (le_trans (Finset.le_sup (f := Kof) h1) (le_trans (le_max_right _ _) hk))
        have hv : row p.val.1 (w k) p.val.2 = 0 := by rw [hrow]; rfl
        rw [row_apply, dite_eq_left p.property] at hv
        exact hne hv
      · have hrow : row p.val.2 (w k) = 0 :=
          Classical.choose_spec (hrow_zero p.val.2) k
            (le_trans (Finset.le_sup (f := Kof) h2) (le_trans (le_max_right _ _) hk))
        have hv : row p.val.2 (w k) p.val.1 = 0 := by rw [hrow]; rfl
        rw [row_apply, dite_eq_right (not_lt_of_gt p.property),
          dite_eq_left p.property, neg_eq_zero] at hv
        exact hne hv
    have heq : w Kstar = w (Kstar + 1) := by
      rw [hw_all_zero Kstar le_rfl, hw_all_zero (Kstar + 1) (Nat.le_succ _)]
    have hcontra := hw_inj Kstar (le_trans hK01 (le_max_left _ _))
      (Kstar + 1) (le_trans hK01 (le_trans (le_max_left _ _) (Nat.le_succ _))) heq
    omega
  · apply caseB_contradiction w K₀ hQ0
    intro B K
    by_contra hno
    push Not at hno
    apply hCaseA
    refine ⟨B, max K₀ K, le_max_left _ _, fun k hk p hp ↦ ?_⟩
    have h1 := hno k (le_trans (le_max_right _ _) hk) p hp
    tauto

/-- Disproof of `Opit2Ch38To55.GalindoHernandezWuNoBohrConvSeqImpliesAbelianByFinite`
(TBE-OP-0670): the discrete free 2-step nilpotent group of exponent 3 on `ℕ` is MAP and has no
nontrivial Bohr-convergent sequence, yet has no finite-index abelian subgroup. -/
theorem disproved : ¬ Opit2Ch38To55.GalindoHernandezWuNoBohrConvSeqImpliesAbelianByFinite := by
  intro h
  exact no_finite_index_abelian_subgroup (h G inferInstance isMAPGroup_G no_bohr_convergent_seq)

end TopologyByExample.OpenProblems.Solutions.TbeOp0670

end
end _Consolidated_009

-- Source: TbeOp1145.lean
section _Consolidated_010

/-!
# Determined compact abelian groups are exactly the metrizable ones

Problem TBE-OP-1145 (Comfort, Raczkowski, Trigos-Arrieta; Comfort's chapter of Open Problems in
Topology II, Question 5.5) asks whether a compact Hausdorff abelian group is determined exactly
when its weight is below `ℵ₁`, that is, when it is metrizable. It is: the direction "determined
implies metrizable" is due to S. Hernández, S. Macario and F. J. Trigos-Arrieta (2008), with a
short proof by D. Dikranjan and D. Shakhmatov (arXiv:0807.3846, Corollary 2.6); the converse is
due to M. J. Chasco and L. Außenhofer. See
`CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one` for the proof and its
departures from the sources. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1145

/-- **TBE-OP-1145 is proved**: determined compact abelian groups are exactly those of weight
below `ℵ₁`. -/
theorem proved : Opit2Ch38To55.ComfortDeterminedCompactAbelianIffMetrizable :=
  fun _ _ _ _ _ _ =>
    CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one

end TopologyByExample.OpenProblems.Solutions.TbeOp1145

end
end _Consolidated_010

-- Source: TbeOp1979/Grid.lean
section _Consolidated_011

/-!
# A grid with row and column limit points

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1979

open Set Filter Topology TopologicalSpace Function

noncomputable section

open scoped _root_.OnePoint

/-- An uncountable discrete set of column indices. -/
inductive Col
  /-- The column with real index x. -/
  | mk (x : ℝ)

instance : TopologicalSpace Col := ⊥
instance : DiscreteTopology Col := discreteTopology_bot _
instance : Uncountable Col :=
  (show Surjective (fun c : Col ↦ match c with | .mk x => x) from fun x ↦ ⟨.mk x, rfl⟩).uncountable

/-- The two-element group of sheet labels. -/
abbrev Sheet := Multiplicative (Fin 2)

/-- Each level has two possible twists. -/
abbrev Level := ℕ × Sheet

/-- The prescribed compactification. -/
abbrev Box := OnePoint ℕ × OnePoint Col × OnePoint Level

/-- The orbit space contains the grid and its row and column ends. -/
inductive Place
  /-- An isolated grid point. -/
  | node (r : ℕ) (c : Col) (l : Level)
  /-- A row end. -/
  | row (r : ℕ)
  /-- A column end. -/
  | col (c : Col)

/-- Inclusion of the orbit space into the prescribed compactification. -/
@[expose] def base : Place → Box
  | .node r c l => (r, c, l)
  | .row r => (r, ∞, ∞)
  | .col c => (∞, c, ∞)

instance : TopologicalSpace Place := induced base inferInstance

/-- The prescribed compactification induces the topology of the orbit space. -/
theorem base_embedding : IsEmbedding base := by
  refine ⟨⟨rfl⟩, ?_⟩
  intro p q h
  cases p <;> cases q <;> simp_all [base, Prod.mk.injEq]

/-- The isolated grid is already dense in the prescribed compactification. -/
theorem base_dense : Dense (range base) := by
  have disc (I : Type) [TopologicalSpace I] [DiscreteTopology I] [Infinite I] :
      NoncompactSpace I := ⟨fun h ↦ infinite_univ (isCompact_iff_finite.mp h)⟩
  have := disc Col
  have := disc Level
  have h := (OnePoint.denseRange_coe (X := ℕ)).prodMap
    ((OnePoint.denseRange_coe (X := Col)).prodMap (OnePoint.denseRange_coe (X := Level)))
  apply Dense.mono _ h
  rintro _ ⟨⟨r, c, l⟩, rfl⟩
  exact ⟨.node r c l, rfl⟩

/-- Attach a sheet label to a finite coordinate and leave infinity at infinity. -/
@[expose] def tag {I : Type} (s : Sheet) : OnePoint I → OnePoint (I × Sheet) :=
  OnePoint.map (fun i ↦ (i, s))

/-- Attaching a fixed sheet is continuous on a one-point compactification. -/
theorem continuous_tag {I : Type} [TopologicalSpace I] [DiscreteTopology I] (s : Sheet) :
    Continuous (tag (I := I) s) := by
  apply OnePoint.continuous_map continuous_of_discreteTopology
  simpa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
    (show Injective (fun i : I ↦ (i, s)) from fun _ _ h ↦ congrArg Prod.fst h).tendsto_cofinite

/-- At infinity a varying finite sheet label does not affect convergence. -/
theorem tendsto_tag_infty {I A : Type} [TopologicalSpace I] [DiscreteTopology I] {l : Filter A}
    {f : A → OnePoint I} (h : Tendsto f l (𝓝 ∞)) (s : A → Sheet) :
    Tendsto (fun a ↦ tag (s a) (f a)) l (𝓝 ∞) := by
  intro U hU
  have each (g : Sheet) : ∀ᶠ a in l, tag g (f a) ∈ U :=
    (((continuous_tag g).tendsto ∞).comp h) hU
  exact (eventually_all.mpr each).mono fun a ha ↦ ha (s a)

/-- Finite coordinates going to the cofinite filter tend to the added point. -/
theorem coe_infty {I : Type} [TopologicalSpace I] [DiscreteTopology I] :
    Tendsto ((↑) : I → OnePoint I) cofinite (𝓝 ∞) := by
  simpa [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] using
    (OnePoint.tendsto_coe_infty (X := I))

/-- Fixed-twist levels tend to infinity. -/
theorem level_infty (d : Sheet) : Tendsto (fun n : ℕ ↦ ((n, d) : Level) : ℕ → OnePoint Level)
    atTop (𝓝 ∞) := by
  have h := (show Injective (fun n : ℕ ↦ (n, d)) from fun _ _ e ↦ congrArg Prod.fst e)
  simpa only [comp_def, Nat.cofinite_eq_atTop] using coe_infty.comp h.tendsto_cofinite

end

end TopologyByExample.OpenProblems.Solutions.TbeOp1979

end
end _Consolidated_011

-- Source: TbeOp2393.lean
section _Consolidated_012

/-!
# A weight threshold for determined compact abelian groups

Problem TBE-OP-2393 (Comfort, Raczkowski, Trigos-Arrieta; Comfort's chapter of Open Problems in
Topology II, Question 5.5) asks whether some cardinal `κ` has the property that a compact
Hausdorff abelian group is determined exactly when its weight is below `κ`. The answer is yes,
with `κ = ℵ₁`: a compact abelian group is determined if and only if it is metrizable. The
direction "determined implies metrizable" is due to S. Hernández, S. Macario and
F. J. Trigos-Arrieta (2008), with a short proof by D. Dikranjan and D. Shakhmatov
(arXiv:0807.3846, Corollary 2.6); the converse is due to M. J. Chasco and L. Außenhofer. See
`CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one` for the proof and its
departures from the sources. Not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2393

/-- **TBE-OP-2393 is proved**, with threshold `κ = ℵ₁`. -/
theorem proved : Opit2Ch38To55.ComfortDeterminedCompactAbelianWeightThreshold :=
  ⟨Cardinal.aleph 1, fun _ _ _ _ _ _ =>
    CompactAbelian.isDeterminedAbelianGroup_iff_topWeight_lt_aleph_one⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2393

end
end _Consolidated_012

-- Source: TbeOp2409/IsoGroup.lean
section _Consolidated_013

/-!
# The isometry group of a normed space with the strong operator topology

For a real normed space `V`, `IsoSOT V` is the group `V ≃ₗᵢ[ℝ] V` of surjective linear
isometries of `V`, with the topology of pointwise convergence (the strong operator topology),
induced by the coercion to `V → V`. We show that it is a topological group: evaluation
`(T, y) ↦ T y` is jointly continuous because every isometry is `1`-Lipschitz, which gives
continuity of composition, and continuity of inversion follows from the identity
`‖T⁻¹ x - T₀⁻¹ x‖ = ‖T₀ y - T y‖` with `y = T₀⁻¹ x`. These are standard facts.

We also identify `IsoSOT V` with the space `LinIsoOp V` of the open-problem modules
(`isoSOTHomeomorph`), compatibly with the group structure.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2409

variable (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- The group of surjective linear isometries of `V` with the strong operator topology. -/
def IsoSOT : Type _ := V ≃ₗᵢ[ℝ] V

namespace IsoSOT

/-- The group structure: composition of isometries. -/
instance : Group (IsoSOT V) := inferInstanceAs (Group (V ≃ₗᵢ[ℝ] V))

/-- Elements of `IsoSOT V` act as bijections of `V`. -/
instance : EquivLike (IsoSOT V) V V := inferInstanceAs (EquivLike (V ≃ₗᵢ[ℝ] V) V V)

/-- The strong operator topology: the topology of pointwise convergence. -/
instance : TopologicalSpace (IsoSOT V) :=
  TopologicalSpace.induced (fun T : IsoSOT V => (T : V → V)) inferInstance

variable {V}

/-- An element of `IsoSOT V` as a linear isometry equivalence. -/
def toLIE (T : IsoSOT V) : V ≃ₗᵢ[ℝ] V := T

/-- `toLIE` does not change the underlying map. -/
@[simp] theorem coe_toLIE (T : IsoSOT V) : ⇑(toLIE T) = ⇑T := rfl

/-- Multiplication is composition. -/
theorem mul_apply (S T : IsoSOT V) (x : V) : (S * T) x = S (T x) := rfl

/-- The identity element is the identity map. -/
theorem one_apply (x : V) : (1 : IsoSOT V) x = x := rfl

/-- The inverse undoes the isometry. -/
theorem inv_apply_self (T : IsoSOT V) (x : V) : T⁻¹ (T x) = x := by
  rw [← mul_apply, inv_mul_cancel, one_apply]

/-- The isometry undoes its inverse. -/
theorem apply_inv_self (T : IsoSOT V) (x : V) : T (T⁻¹ x) = x := by
  rw [← mul_apply, mul_inv_cancel, one_apply]

/-- Elements of `IsoSOT V` preserve distances. -/
theorem dist_apply (T : IsoSOT V) (x y : V) : dist (T x) (T y) = dist x y :=
  (toLIE T).dist_map x y

/-- Elements of `IsoSOT V` preserve norms. -/
theorem norm_apply (T : IsoSOT V) (x : V) : ‖T x‖ = ‖x‖ := (toLIE T).norm_map x

/-- The coercion to `V → V` is continuous. -/
theorem continuous_coe : Continuous (fun T : IsoSOT V => (T : V → V)) :=
  continuous_induced_dom

/-- Evaluation at a point is continuous. -/
theorem continuous_eval_const (x : V) : Continuous (fun T : IsoSOT V => T x) :=
  (continuous_apply x).comp continuous_coe

/-- A map into `IsoSOT V` is continuous as soon as all its evaluations are. -/
theorem continuous_of_eval {X : Type*} [TopologicalSpace X] {g : X → IsoSOT V}
    (h : ∀ x : V, Continuous fun a => g a x) : Continuous g :=
  continuous_induced_rng.2 (continuous_pi h)

/-- Evaluation is jointly continuous for the strong operator topology on isometries. -/
theorem continuous_eval : Continuous (fun p : IsoSOT V × V => p.1 p.2) := by
  refine continuous_iff_continuousAt.2 fun ⟨T₀, y₀⟩ => ?_
  refine tendsto_iff_dist_tendsto_zero.2 ?_
  have h₁ : Tendsto (fun p : IsoSOT V × V => dist p.2 y₀) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (continuous_snd.dist
      (continuous_const : Continuous fun _ : IsoSOT V × V => y₀)).tendsto (T₀, y₀)
  have h₂ : Tendsto (fun p : IsoSOT V × V => dist (p.1 y₀) (T₀ y₀)) (𝓝 (T₀, y₀)) (𝓝 0) := by
    simpa using (((continuous_eval_const y₀).comp continuous_fst).dist
      (continuous_const : Continuous fun _ : IsoSOT V × V => T₀ y₀)).tendsto (T₀, y₀)
  refine squeeze_zero (fun _ => dist_nonneg) (fun p => ?_) (by simpa using h₁.add h₂)
  calc dist (p.1 p.2) (T₀ y₀) ≤ dist (p.1 p.2) (p.1 y₀) + dist (p.1 y₀) (T₀ y₀) :=
        dist_triangle _ _ _
    _ = dist p.2 y₀ + dist (p.1 y₀) (T₀ y₀) := by rw [dist_apply]

/-- Composition is jointly continuous for the strong operator topology. -/
instance : ContinuousMul (IsoSOT V) where
  continuous_mul := continuous_of_eval fun _ =>
    continuous_eval.comp (continuous_fst.prodMk
      (continuous_eval.comp (continuous_snd.prodMk continuous_const)))

/-- Inversion is continuous for the strong operator topology. -/
instance : ContinuousInv (IsoSOT V) where
  continuous_inv := by
    refine continuous_of_eval fun x => continuous_iff_continuousAt.2 fun T₀ => ?_
    refine tendsto_iff_dist_tendsto_zero.2 ?_
    have h : Tendsto (fun T : IsoSOT V => dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x))) (𝓝 T₀) (𝓝 0) := by
      simpa using ((continuous_const : Continuous fun _ : IsoSOT V => T₀ (T₀⁻¹ x)).dist
        (continuous_eval_const (T₀⁻¹ x))).tendsto T₀
    refine h.congr fun T => ?_
    change dist (T₀ (T₀⁻¹ x)) (T (T₀⁻¹ x)) = dist (T⁻¹ x) (T₀⁻¹ x)
    rw [apply_inv_self, ← dist_apply T (T⁻¹ x) (T₀⁻¹ x), apply_inv_self]

/-- The isometry group with the strong operator topology is a topological group. -/
instance : IsTopologicalGroup (IsoSOT V) where

/-- An element of `IsoSOT V` as an element of `LinIsoOp V`. -/
def toLinIsoOp (T : IsoSOT V) : LinIsoOp V :=
  ⟨T, fun x y => map_add (toLIE T) x y, fun c x => map_smul (toLIE T) c x,
    EquivLike.bijective T, norm_apply T⟩

/-- An element of `LinIsoOp V` as an element of `IsoSOT V`. -/
noncomputable def ofLinIsoOp (T : LinIsoOp V) : IsoSOT V :=
  show V ≃ₗᵢ[ℝ] V from
  { toLinearEquiv := LinearEquiv.ofBijective
      { toFun := T.val, map_add' := T.property.1, map_smul' := T.property.2.1 }
      T.property.2.2.1
    norm_map' := T.property.2.2.2 }

variable (V) in
/-- The strong operator topology on `IsoSOT V` agrees with that of `LinIsoOp V`. -/
noncomputable def isoSOTHomeomorph : IsoSOT V ≃ₜ LinIsoOp V where
  toFun := toLinIsoOp
  invFun := ofLinIsoOp
  left_inv _ := DFunLike.ext _ _ fun _ => rfl
  right_inv _ := rfl
  continuous_toFun := continuous_coe.subtype_mk _
  continuous_invFun := continuous_induced_rng.2 continuous_subtypeVal

/-- The identification with `LinIsoOp V` does not change the underlying map. -/
@[simp] theorem isoSOTHomeomorph_apply_val (T : IsoSOT V) :
    (isoSOTHomeomorph V T).val = ⇑T := rfl

end IsoSOT

end TopologyByExample.OpenProblems.Solutions.TbeOp2409

end
end _Consolidated_013

-- Source: TbeOp2409/Witness.lean
section _Consolidated_014

/-!
# A reflexive space whose isometries do not act transitively on the sphere

Let `W = ℝ × ℓ²` with the maximum norm. We prove that `W` is a separable reflexive real
Banach space, and that the distance to the set `E` of extreme points of its closed unit ball
is a function on `W` invariant under every surjective linear isometry which is not weakly
sequentially continuous along the unit sphere: the points `(1, bₙ)`, for the standard Hilbert
basis `bₙ` of `ℓ²`, lie in `E` and converge weakly to `(1, 0)`, whose distance to `E` is at
least `1`.

The extreme points of the unit ball of `W` are the pairs `(±1, y)` with `‖y‖ = 1`, by the
description of the extreme points of a product and of the unit ball of a strictly convex
space. Linear isometries preserve the unit ball, hence its extreme points, hence the distance
to them.

These are elementary facts, collected here for the counterexample to Megrelishvili's question
(`TopologyByExample.OpenProblems.Solutions.TbeOp2409`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function Metric Set TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2409

/-- The real Hilbert space `ℓ²(ℕ, ℝ)`. -/
abbrev L2 : Type := lp (fun _ : ℕ => ℝ) 2

/-- The witness space `ℝ × ℓ²`, with the maximum norm. -/
abbrev W : Type := ℝ × L2

/-- The standard Hilbert basis of `ℓ²`. -/
noncomputable def stdBasis : HilbertBasis ℕ ℝ L2 := default

/-- `ℓ²` is separable: its standard Hilbert basis is countable with dense span. -/
instance : SeparableSpace L2 := by
  have h := ((Set.countable_range stdBasis).isSeparable.span (R := ℝ)).closure
  rw [← Submodule.topologicalClosure_coe, stdBasis.dense_span] at h
  exact isSeparable_univ_iff.1 (by simpa only [Submodule.top_coe] using h)

/-- `ℓ²` is nontrivial. -/
instance : Nontrivial L2 := nontrivial_of_ne _ _ (stdBasis.orthonormal.ne_zero 0)

/-- The witness space is separable. -/
theorem separableSpace_W : SeparableSpace W := inferInstance

/-- Riesz representation for `ℓ²`, as an equality of functionals. -/
theorem eq_innerSL_toDual_symm (ψ : L2 →L[ℝ] ℝ) :
    ψ = innerSL ℝ ((InnerProductSpace.toDual ℝ L2).symm ψ) := by
  ext w
  simp only [coe_innerSL_apply, InnerProductSpace.toDual_symm_apply]

/-- The decomposition of a functional on `W` along the two factors. -/
theorem functional_apply (φ : W →L[ℝ] ℝ) (s : ℝ) (y : L2) :
    φ (s, y) = s * φ (1, 0) + φ (0, y) := by
  have : ((s, y) : W) = s • ((1 : ℝ), (0 : L2)) + ((0 : ℝ), y) := by simp only [Prod.smul_mk,
      smul_eq_mul, mul_one, smul_zero, Prod.mk_add_mk, add_zero, zero_add]
  rw [this, map_add, map_smul, smul_eq_mul]

/-- The functional `w ↦ Φ (⟪w, ·⟫ ∘ snd)` on `ℓ²` attached to an element `Φ` of the bidual. -/
noncomputable def sndDual (Φ : (W →L[ℝ] ℝ) →L[ℝ] ℝ) : L2 →L[ℝ] ℝ :=
  LinearMap.mkContinuous
    { toFun := fun w => Φ ((innerSL ℝ w).comp (ContinuousLinearMap.snd ℝ ℝ L2))
      map_add' := fun w w' => by simp only [map_add, ContinuousLinearMap.add_comp]
      map_smul' := fun c w => by simp [ContinuousLinearMap.smul_comp] }
    ‖Φ‖ fun w => by
      refine (Φ.le_opNorm _).trans (mul_le_mul_of_nonneg_left ?_ (norm_nonneg _))
      refine (ContinuousLinearMap.opNorm_comp_le _ _).trans ?_
      rw [innerSL_apply_norm]
      exact mul_le_of_le_one_right (norm_nonneg _) (ContinuousLinearMap.norm_snd_le ℝ ℝ L2)

/-- `W` is a reflexive real Banach space. -/
theorem isReflexiveBanach_W : IsReflexiveBanach W := by
  refine ⟨inferInstance, fun Φ => ?_⟩
  refine ⟨(Φ (ContinuousLinearMap.fst ℝ ℝ L2),
    (InnerProductSpace.toDual ℝ L2).symm (sndDual Φ)), fun φ => ?_⟩
  set ψ : L2 →L[ℝ] ℝ := φ.comp (ContinuousLinearMap.inr ℝ ℝ L2)
  set z := (InnerProductSpace.toDual ℝ L2).symm ψ
  set y := (InnerProductSpace.toDual ℝ L2).symm (sndDual Φ)
  have hz : ∀ w : L2, φ (0, w) = inner ℝ z w := fun w => by
    rw [InnerProductSpace.toDual_symm_apply]
    rfl
  have hφ : φ = φ (1, 0) • ContinuousLinearMap.fst ℝ ℝ L2 +
      (innerSL ℝ z).comp (ContinuousLinearMap.snd ℝ ℝ L2) := by
    refine ContinuousLinearMap.ext fun p => ?_
    rw [← Prod.mk.eta (p := p), functional_apply, hz]
    simp only [Prod.mk.eta, add_apply, smul_apply, ContinuousLinearMap.coe_fst', smul_eq_mul,
        mul_comm, ContinuousLinearMap.comp_apply, ContinuousLinearMap.coe_snd', coe_innerSL_apply]
  have hΦ : Φ ((innerSL ℝ z).comp (ContinuousLinearMap.snd ℝ ℝ L2)) = φ (0, y) := by
    change sndDual Φ z = _
    rw [hz, ← InnerProductSpace.toDual_symm_apply, real_inner_comm]
  calc Φ φ = φ (1, 0) * Φ (ContinuousLinearMap.fst ℝ ℝ L2) + φ (0, y) := by
        conv_lhs => rw [hφ]
        rw [map_add, map_smul, smul_eq_mul, hΦ]
    _ = φ (Φ (ContinuousLinearMap.fst ℝ ℝ L2), y) := by
        rw [functional_apply φ (Φ (ContinuousLinearMap.fst ℝ ℝ L2)) y, mul_comm]

/-- The set of extreme points of the closed unit ball of `W`. -/
noncomputable def extremeSet : Set W := extremePoints ℝ (closedBall (0 : W) 1)

/-- The extreme points of the unit ball of `W` are the pairs `(±1, y)` with `‖y‖ = 1`. -/
theorem extremeSet_eq : extremeSet = sphere (0 : ℝ) 1 ×ˢ sphere (0 : L2) 1 := by
  rw [extremeSet, ← Prod.mk_zero_zero, ← closedBall_prod_same, extremePoints_prod,
    StrictConvexSpace.extremePoints_closedBall_eq_sphere,
    StrictConvexSpace.extremePoints_closedBall_eq_sphere]

/-- The distance to the extreme points of the unit ball. -/
noncomputable def distExt (v : W) : ℝ := infDist v extremeSet

/-- Linear isometries preserve the distance to the extreme points of the unit ball. -/
theorem distExt_map (T : W ≃ₗᵢ[ℝ] W) (v : W) : distExt (T v) = distExt v := by
  have hB : T '' closedBall (0 : W) 1 = closedBall 0 1 := by
    rw [T.image_closedBall, map_zero]
  have hE : T '' extremeSet = extremeSet := by
    rw [extremeSet, image_extremePoints, hB]
  rw [distExt, ← hE, infDist_image T.isometry, distExt]

/-- The points `(1, bₙ)` are extreme points of the unit ball. -/
theorem mem_extremeSet_one_basis (n : ℕ) : ((1 : ℝ), stdBasis n) ∈ extremeSet := by
  rw [extremeSet_eq]
  exact ⟨by simp, by simp [stdBasis.orthonormal.1 n]⟩

/-- The distance to the extreme points vanishes at `(1, bₙ)`. -/
theorem distExt_one_basis (n : ℕ) : distExt (1, stdBasis n) = 0 :=
  infDist_zero_of_mem (mem_extremeSet_one_basis n)

/-- The point `(1, 0)` has distance at least `1` from the extreme points. -/
theorem one_le_distExt_one_zero : 1 ≤ distExt (1, 0) := by
  refine (le_infDist ⟨_, mem_extremeSet_one_basis 0⟩).2 fun p hp => ?_
  rw [extremeSet_eq] at hp
  rw [Prod.dist_eq]
  refine le_trans (le_of_eq ?_) (le_max_right _ _)
  simpa only [dist_comm, dist_zero_right] using hp.2.symm

/-- The points `(1, bₙ)` lie on the unit sphere. -/
theorem norm_one_basis (n : ℕ) : ‖((1 : ℝ), stdBasis n)‖ = 1 := by
  simp only [Prod.norm_def, norm_one, stdBasis.orthonormal.1 n, max_self]

/-- The point `(1, 0)` lies on the unit sphere. -/
theorem norm_one_zero : ‖((1 : ℝ), (0 : L2))‖ = 1 := by
  simp only [Prod.norm_def, norm_one, norm_zero, zero_le_one, sup_of_le_left]

/-- The coefficients of a vector in the standard basis tend to zero. -/
theorem tendsto_inner_basis (z : L2) :
    Tendsto (fun n => inner ℝ (stdBasis n) z) atTop (𝓝 0) := by
  have h := (stdBasis.summable_norm_inner_sq z).tendsto_atTop_zero
  have h' := h.sqrt
  simp only [Real.sqrt_zero, Real.sqrt_sq (norm_nonneg _)] at h'
  exact tendsto_zero_iff_norm_tendsto_zero.2 h'

/-- The points `(1, bₙ)` converge weakly to `(1, 0)`. -/
theorem tendsto_functional_one_basis (φ : W →L[ℝ] ℝ) :
    Tendsto (fun n => φ (1, stdBasis n)) atTop (𝓝 (φ (1, 0))) := by
  set ψ : L2 →L[ℝ] ℝ := φ.comp (ContinuousLinearMap.inr ℝ ℝ L2)
  have hψ : ∀ y : L2, φ (0, y) = inner ℝ y ((InnerProductSpace.toDual ℝ L2).symm ψ) := by
    intro y
    rw [real_inner_comm, InnerProductSpace.toDual_symm_apply]
    rfl
  have key : Tendsto (fun n => φ (1, 0) + φ (0, stdBasis n)) atTop (𝓝 (φ (1, 0) + 0)) := by
    refine tendsto_const_nhds.add ?_
    simp_rw [hψ]
    exact tendsto_inner_basis _
  rw [add_zero] at key
  refine key.congr fun n => ?_
  rw [functional_apply φ 1 (stdBasis n), one_mul]

end TopologyByExample.OpenProblems.Solutions.TbeOp2409

end
end _Consolidated_014

-- Source: TbeOp3077.lean
section _Consolidated_015

/-!
# TBE-OP-3077: Discrete fibrations on `f` and `Conv(f)` need not be local homeomorphisms

We disprove `Opit2Ch38To55.ClementinoHofmannConvDiscreteFibrationIsLocalHomeo`
(Clementino–Hofmann–Janelidze, Open Problems in Topology II, Ch. 39, Question 9, p. 372): there
exist countable zero-dimensional Tychonoff spaces `X, Y` and a continuous map `f : X → Y` such
that both `f` and `Conv(f)` are discrete fibrations for ultrafilter convergence, yet `f` fails to
be a local homeomorphism.

## Counterexample

Fix a non-principal ultrafilter `v` on `ℕ` (extending `Filter.cofinite`) and let
`u := v.bind (fun n ↦ v.map (Prod.mk n))` be the Fubini product `v ⊗ v` on `ℕ × ℕ`. Equip
`Y := Option ℕ` with the single-ultrafilter topology `ultraTop v` (every `some n` isolated;
neighborhoods of `none` are `{U | none ∈ U ∧ some ⁻¹' U ∈ v}`), equip `X := Option (ℕ × ℕ)` with
`ultraTop u`, and let `f := Option.map Prod.fst : X → Y`.

- Since `u.map Prod.fst = v`, `f` is continuous.
- In `ultraTop w`, the only ultrafilter converging to `some a` is `pure (some a)`, and the only
  ultrafilters converging to `none` are `pure none` and `w.map some`. Thus `f` is a discrete
  fibration, and `Conv(f)` is also a discrete fibration (principal base ultrafilters lift uniquely
  via finite fibers; non-principal `u.map some` lifts uniquely via the singleton sections over
  `range some`).
- Every open neighborhood of `none` in `X` has `some`-preimage `A ∈ u = v ⊗ v`, which contains two
  distinct pairs `(n, k₁) ≠ (n, k₂)` with the same first coordinate; hence `f` is not locally
  injective at `none`, so `f` is not a local homeomorphism.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3077

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch38To55
open Set Topology Filter

/-- Single-ultrafilter topology on `Option α`: every `some a` is isolated, and `U ∋ none` is open
iff `some ⁻¹' U ∈ w`. -/
@[instance_reducible]
def ultraTop {α : Type} (w : Ultrafilter α) : TopologicalSpace (Option α) where
  IsOpen U := none ∈ U → some ⁻¹' U ∈ w
  isOpen_univ _ := Filter.univ_mem
  isOpen_inter U V hU hV hmem := by
    rw [preimage_inter]
    exact Filter.inter_mem (hU hmem.1) (hV hmem.2)
  isOpen_sUnion S hS hmem := by
    obtain ⟨U, hUS, hnU⟩ := mem_sUnion.mp hmem
    exact Filter.mem_of_superset (hS U hUS hnU) fun a ha ↦ mem_sUnion.mpr ⟨U, hUS, ha⟩

lemma isOpen_ultraTop_singleton_some {α : Type} (w : Ultrafilter α) (a : α) :
    @IsOpen (Option α) (ultraTop w) {some a} :=
  fun h ↦ by cases h

lemma nhds_ultraTop_some {α : Type} (w : Ultrafilter α) (a : α) :
    @nhds (Option α) (ultraTop w) (some a) = pure (some a) := by
  let : TopologicalSpace (Option α) := ultraTop w
  exact le_antisymm
    (le_pure_iff.mpr ((isOpen_ultraTop_singleton_some w a).mem_nhds rfl))
    (pure_le_nhds (some a))

lemma conv_ultraTop_some {α : Type} (w : Ultrafilter α) (a : α) (z : Ultrafilter (Option α))
    (hz : (z : Filter (Option α)) ≤ @nhds (Option α) (ultraTop w) (some a)) :
    z = pure (some a) := by
  rw [nhds_ultraTop_some] at hz
  exact Ultrafilter.eq_of_le hz

lemma map_some_conv_none {α : Type} (w : Ultrafilter α) :
    ((w.map some : Ultrafilter (Option α)) : Filter (Option α)) ≤
      @nhds (Option α) (ultraTop w) none := by
  let : TopologicalSpace (Option α) := ultraTop w
  intro U hU
  obtain ⟨V, hVsub, hVo, hnV⟩ := mem_nhds_iff.mp hU
  change some ⁻¹' U ∈ w
  exact Filter.mem_of_superset (hVo hnV) fun a ha ↦ hVsub ha

lemma conv_ultraTop_none {α : Type} (w : Ultrafilter α) (z : Ultrafilter (Option α))
    (hz : (z : Filter (Option α)) ≤ @nhds (Option α) (ultraTop w) none) :
    z = pure none ∨ z = w.map some := by
  let : TopologicalSpace (Option α) := ultraTop w
  by_cases hn : ({none} : Set (Option α)) ∈ z
  · left
    exact Ultrafilter.eq_of_le (le_pure_iff.mpr hn)
  · right
    have hrange : range (some : α → Option α) ∈ z := by
      have hcompl : ({none} : Set (Option α))ᶜ ∈ z := Ultrafilter.compl_mem_iff_notMem.mpr hn
      refine Filter.mem_of_superset hcompl fun x hx ↦ ?_
      cases x with
      | none => exact False.elim (hx rfl)
      | some a => exact ⟨a, rfl⟩
    apply Ultrafilter.eq_of_le
    intro S hS
    change some ⁻¹' S ∈ w at hS
    let U : Set (Option α) := insert none (some '' (some ⁻¹' S))
    have hUo : IsOpen U := by
      intro _
      refine Filter.mem_of_superset hS fun a ha ↦ Or.inr ⟨a, ha, rfl⟩
    have hUz : U ∈ z := hz (hUo.mem_nhds (Or.inl rfl))
    refine Filter.mem_of_superset (Filter.inter_mem hUz hrange) ?_
    rintro x ⟨hxU, ⟨a, rfl⟩⟩
    rcases hxU with h | ⟨b, hb, heq⟩
    · cases h
    · exact (Option.some.inj heq) ▸ hb

lemma pure_none_ne_map_some {α : Type} (w : Ultrafilter α) :
    (pure none : Ultrafilter (Option α)) ≠ w.map some := by
  intro heq
  have h1 : ({none} : Set (Option α)) ∈ (pure none : Ultrafilter (Option α)) := rfl
  rw [heq] at h1
  have hemp : (∅ : Set α) ∈ w := by
    have : some ⁻¹' ({none} : Set (Option α)) = ∅ := by ext a; simp only [mem_preimage,
        mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
    exact this ▸ h1
  exact Ultrafilter.empty_notMem hemp

/-- Non-principal ultrafilter `v` on `ℕ` extending `Filter.cofinite`. -/
noncomputable def v : Ultrafilter ℕ :=
  Ultrafilter.of Filter.cofinite

lemma infinite_of_mem_v {S : Set ℕ} (hS : S ∈ v) : S.Infinite := by
  intro hfin
  have hcompl : Sᶜ ∈ v := Ultrafilter.of_le Filter.cofinite hfin.compl_mem_cofinite
  exact (Ultrafilter.compl_mem_iff_notMem.mp hcompl) hS

/-- Fubini product ultrafilter `u = v ⊗ v` on `ℕ × ℕ`. -/
noncomputable def u : Ultrafilter (ℕ × ℕ) :=
  v.bind fun n ↦ v.map (Prod.mk n)

lemma mem_u_iff {A : Set (ℕ × ℕ)} :
    A ∈ u ↔ {n : ℕ | {k : ℕ | (n, k) ∈ A} ∈ v} ∈ v :=
  Iff.rfl

lemma u_map_fst : u.map Prod.fst = v := by
  apply Ultrafilter.eq_of_le
  intro V hV
  change Prod.fst ⁻¹' V ∈ u
  rw [mem_u_iff]
  have heq : {n : ℕ | {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} ∈ v} = V := by
    ext n
    by_cases hn : n ∈ V
    · refine iff_of_true ?_ hn
      have h1 : {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} = univ := by ext k; simp only [mem_preimage, hn,
          ofPred_true, mem_univ]
      change {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} ∈ (v : Filter ℕ)
      rw [h1]; exact Filter.univ_mem
    · refine iff_of_false ?_ hn
      have h0 : {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} = ∅ := by ext k; simp only [mem_preimage, hn,
          ofPred_false, mem_empty_iff_false]
      change {k : ℕ | (n, k) ∈ Prod.fst ⁻¹' V} ∉ v
      rw [h0]; exact Ultrafilter.empty_notMem
  rw [heq]
  exact hV

/-- The counterexample map `f = Option.map Prod.fst : Option (ℕ × ℕ) → Option ℕ`. -/
def fMap : Option (ℕ × ℕ) → Option ℕ :=
  Option.map Prod.fst

lemma continuous_fMap :
    @Continuous (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  let : TopologicalSpace (Option (ℕ × ℕ)) := ultraTop u
  let : TopologicalSpace (Option ℕ) := ultraTop v
  rw [continuous_def]
  intro W hWo hn
  have hnW : none ∈ W := hn
  have hpre : some ⁻¹' W ∈ v := hWo hnW
  have heq : some ⁻¹' (fMap ⁻¹' W) = Prod.fst ⁻¹' (some ⁻¹' W) := by
    ext ⟨n, k⟩; rfl
  rw [heq]
  rw [← u_map_fst] at hpre
  exact hpre

lemma isDiscreteFibration_fMap :
    @IsDiscreteFibration (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  let : TopologicalSpace (Option (ℕ × ℕ)) := ultraTop u
  let : TopologicalSpace (Option ℕ) := ultraTop v
  refine ⟨continuous_fMap, fun x₀ w hw ↦ ?_⟩
  cases x₀ with
  | some p =>
    have hw_eq : w = pure (some p.1) := conv_ultraTop_some v p.1 w hw
    subst hw_eq
    refine ⟨pure (some p), ⟨le_of_eq (nhds_ultraTop_some u p).symm, rfl⟩, ?_⟩
    rintro z ⟨hz, _⟩
    exact conv_ultraTop_some u p z hz
  | none =>
    rcases conv_ultraTop_none v w hw with rfl | rfl
    · refine ⟨pure none, ⟨pure_le_nhds none, rfl⟩, ?_⟩
      rintro z ⟨hz, hmap⟩
      rcases conv_ultraTop_none u z hz with rfl | rfl
      · rfl
      · exfalso
        have hcomp : (u.map some).map fMap = v.map some := by
          rw [Ultrafilter.map_map]
          have hfn : fMap ∘ some = some ∘ Prod.fst := rfl
          rw [hfn, ← Ultrafilter.map_map, u_map_fst]
        exact pure_none_ne_map_some v (hmap.symm.trans hcomp)
    · have hcomp : (u.map some).map fMap = v.map some := by
        rw [Ultrafilter.map_map]
        have hfn : fMap ∘ some = some ∘ Prod.fst := rfl
        rw [hfn, ← Ultrafilter.map_map, u_map_fst]
      refine ⟨u.map some, ⟨map_some_conv_none u, hcomp⟩, ?_⟩
      rintro z ⟨hz, hmap⟩
      rcases conv_ultraTop_none u z hz with rfl | rfl
      · exfalso
        exact pure_none_ne_map_some v hmap
      · rfl

/-- Auxiliary uniqueness lemma: an ultrafilter on `ConvSpace (Option α)` whose projection to
`Option α` equals `w.map some` must equal `w.map σ`, where `σ a = (pure (some a), some a)`. -/
lemma eq_map_section_of_map_snd {α : Type} (w : Ultrafilter α)
    (U : Ultrafilter (@ConvSpace (Option α) (ultraTop w)))
    (hU : U.map (fun q ↦ q.val.2) = w.map some) :
    U = w.map (fun a ↦ (⟨(pure (some a), some a),
      le_of_eq (nhds_ultraTop_some w a).symm⟩ : @ConvSpace (Option α) (ultraTop w))) := by
  let : TopologicalSpace (Option α) := ultraTop w
  let σ : α → ConvSpace (Option α) := fun a ↦
    ⟨(pure (some a), some a), le_of_eq (nhds_ultraTop_some w a).symm⟩
  have hS : range σ ∈ U := by
    have hrange : range (some : α → Option α) ∈ U.map (fun q ↦ q.val.2) := by
      rw [hU]
      change some ⁻¹' range some ∈ w
      have : some ⁻¹' range (some : α → Option α) = univ := by ext a; simp only [preimage_range,
          mem_univ]
      rw [this]
      exact Filter.univ_mem
    refine Filter.mem_of_superset hrange ?_
    rintro ⟨⟨z, x⟩, hzx⟩ ⟨a, ha⟩
    change some a = x at ha
    subst ha
    have hz : z = pure (some a) := conv_ultraTop_some w a z hzx
    refine ⟨a, Subtype.ext ?_⟩
    exact Prod.ext hz.symm rfl
  apply Ultrafilter.eq_of_le
  intro B hB
  change σ ⁻¹' B ∈ w at hB
  have himg : some '' (σ ⁻¹' B) ∈ U.map (fun q ↦ q.val.2) := by
    rw [hU]
    change some ⁻¹' (some '' (σ ⁻¹' B)) ∈ w
    refine Filter.mem_of_superset hB fun a ha ↦ ⟨a, ha, rfl⟩
  refine Filter.mem_of_superset (Filter.inter_mem hS himg) ?_
  rintro q ⟨⟨a, rfl⟩, ⟨b, hb, hab⟩⟩
  have hba : b = a := Option.some.inj hab
  exact hba ▸ hb

lemma isConvDiscreteFibration_fMap :
    @IsConvDiscreteFibration (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  let tX : TopologicalSpace (Option (ℕ × ℕ)) := ultraTop u
  let tY : TopologicalSpace (Option ℕ) := ultraTop v
  refine ⟨continuous_fMap, fun p₀ V hV ↦ ?_⟩
  rcases p₀ with ⟨⟨u₀, x₀⟩, hu₀⟩
  have hcases : u₀ = pure x₀ ∨ (x₀ = none ∧ u₀ = u.map some) := by
    cases x₀ with
    | some p => exact Or.inl (conv_ultraTop_some u p u₀ hu₀)
    | none =>
      rcases conv_ultraTop_none u u₀ hu₀ with rfl | rfl
      · exact Or.inl rfl
      · exact Or.inr ⟨rfl, rfl⟩
  rcases hcases with rfl | ⟨rfl, rfl⟩
  · -- Case A: `u₀ = pure x₀`, so `V` concentrates on the finite fiber over `fMap x₀`.
    have hVpure : V.map (fun q ↦ q.val.2) = pure (fMap x₀) := hV
    let FY : Set (@ConvSpace (Option ℕ) tY) := {q | q.val.2 = fMap x₀}
    have hFYmem : FY ∈ V := by
      have : ({fMap x₀} : Set (Option ℕ)) ∈ V.map (fun q ↦ q.val.2) := by
        rw [hVpure]; rfl
      exact this
    have hex_q₀ : ∃ q₀ ∈ FY, V = pure q₀ := by
      cases hfx : fMap x₀ with
      | some n =>
        let q₀ : @ConvSpace (Option ℕ) tY :=
          ⟨(pure (some n), some n), le_of_eq (nhds_ultraTop_some v n).symm⟩
        have hsub : FY ⊆ {q₀} := by
          rintro ⟨⟨w, y⟩, hwy⟩ hy
          have hyeq : y = some n := hy.trans hfx
          subst hyeq
          have hw : w = pure (some n) := conv_ultraTop_some v n w hwy
          exact Subtype.ext (Prod.ext hw rfl)
        exact ⟨q₀, hfx.symm,
          Ultrafilter.eq_of_le (le_pure_iff.mpr (Filter.mem_of_superset hFYmem hsub))⟩
      | none =>
        let q₁ : @ConvSpace (Option ℕ) tY := ⟨(pure none, none), pure_le_nhds none⟩
        let q₂ : @ConvSpace (Option ℕ) tY := ⟨(v.map some, none), map_some_conv_none v⟩
        have hsub : FY ⊆ ({q₁} : Set (@ConvSpace (Option ℕ) tY)) ∪ {q₂} := by
          rintro ⟨⟨w, y⟩, hwy⟩ hy
          have hyeq : y = none := hy.trans hfx
          subst hyeq
          rcases conv_ultraTop_none v w hwy with rfl | rfl
          · exact Or.inl rfl
          · exact Or.inr rfl
        have hunion : ({q₁} : Set (@ConvSpace (Option ℕ) tY)) ∪ {q₂} ∈ V :=
          Filter.mem_of_superset hFYmem hsub
        rcases (Ultrafilter.union_mem_iff.mp hunion) with h1 | h2
        · exact ⟨q₁, hfx.symm, Ultrafilter.eq_of_le (le_pure_iff.mpr h1)⟩
        · exact ⟨q₂, hfx.symm, Ultrafilter.eq_of_le (le_pure_iff.mpr h2)⟩
    obtain ⟨q₀, hq₀FY, hVeq⟩ := hex_q₀
    have hq₀_snd : q₀.val.2 = fMap x₀ := hq₀FY
    have hq₀_conv : (q₀.val.1 : Filter (Option ℕ)) ≤ @nhds (Option ℕ) tY (fMap x₀) :=
      hq₀_snd ▸ q₀.property
    obtain ⟨u₁, ⟨hu₁_conv, hu₁_map⟩, hu₁_uniq⟩ :=
      isDiscreteFibration_fMap.2 x₀ q₀.val.1 hq₀_conv
    let r₀ : @ConvSpace (Option (ℕ × ℕ)) tX := ⟨(u₁, x₀), hu₁_conv⟩
    refine ⟨pure r₀, ⟨rfl, ?_⟩, ?_⟩
    · rw [hVeq]
      change pure (u₁.map fMap, fMap x₀) = pure q₀.val
      congr 1
      exact Prod.ext hu₁_map hq₀_snd.symm
    · intro U ⟨hU1, hU2⟩
      have h1 : {r : @ConvSpace (Option (ℕ × ℕ)) tX | r.val.2 = x₀} ∈ U := by
        have : ({x₀} : Set (Option (ℕ × ℕ))) ∈ U.map (fun r ↦ r.val.2) := by rw [hU1]; rfl
        exact this
      have h2 : {r : @ConvSpace (Option (ℕ × ℕ)) tX |
          (r.val.1.map fMap, fMap r.val.2) = q₀.val} ∈ U := by
        have : ({q₀.val} : Set (Ultrafilter (Option ℕ) × Option ℕ)) ∈
            U.map (fun r ↦ (r.val.1.map fMap, fMap r.val.2)) := by
          rw [hU2, hVeq]; rfl
        exact this
      have hsing : ({r₀} : Set (@ConvSpace (Option (ℕ × ℕ)) tX)) ∈ U := by
        refine Filter.mem_of_superset (Filter.inter_mem h1 h2) ?_
        rintro ⟨⟨z, x⟩, hzx⟩ ⟨hx, hq⟩
        change x = x₀ at hx
        subst hx
        have hzmap : z.map fMap = q₀.val.1 := congrArg Prod.fst hq
        have hzeq : z = u₁ := hu₁_uniq z ⟨hzx, hzmap⟩
        exact Subtype.ext (Prod.ext hzeq rfl)
      exact Ultrafilter.eq_of_le (le_pure_iff.mpr hsing)
  · -- Case B: `u₀ = u.map some`, lifted uniquely via the singleton section over `range some`.
    have hVmap : V.map (fun q ↦ q.val.2) = v.map some := by
      rw [hV, Ultrafilter.map_map]
      have hfn : fMap ∘ some = some ∘ Prod.fst := rfl
      rw [hfn, ← Ultrafilter.map_map, u_map_fst]
    let σX : ℕ × ℕ → @ConvSpace (Option (ℕ × ℕ)) tX := fun p ↦
      ⟨(pure (some p), some p), le_of_eq (nhds_ultraTop_some u p).symm⟩
    let σY : ℕ → @ConvSpace (Option ℕ) tY := fun n ↦
      ⟨(pure (some n), some n), le_of_eq (nhds_ultraTop_some v n).symm⟩
    have hVeq : V = v.map σY := eq_map_section_of_map_snd v V hVmap
    refine ⟨u.map σX, ⟨?_, ?_⟩, ?_⟩
    · rw [Ultrafilter.map_map]; rfl
    · rw [hVeq, Ultrafilter.map_map, Ultrafilter.map_map]
      have hfn : (fun p : ℕ × ℕ ↦
          ((pure (some p) : Ultrafilter (Option (ℕ × ℕ))).map fMap, fMap (some p))) =
          (fun n : ℕ ↦ ((pure (some n) : Ultrafilter (Option ℕ)), some n)) ∘ Prod.fst := by
        funext p; rfl
      change u.map (fun p : ℕ × ℕ ↦
        ((pure (some p) : Ultrafilter (Option (ℕ × ℕ))).map fMap, fMap (some p))) =
        v.map (fun n : ℕ ↦ ((pure (some n) : Ultrafilter (Option ℕ)), some n))
      rw [hfn, ← Ultrafilter.map_map, u_map_fst]
    · intro U ⟨hU1, _⟩
      exact eq_map_section_of_map_snd u U hU1

lemma not_isLocalHomeoMap_fMap :
    ¬ @IsLocalHomeoMap (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap := by
  rintro ⟨_, _, hloc⟩
  obtain ⟨U, hUo, hnU, hinj⟩ := hloc none
  have hAu : some ⁻¹' U ∈ u := hUo hnU
  rw [mem_u_iff] at hAu
  have hSnonempty : {n : ℕ | {k : ℕ | (n, k) ∈ some ⁻¹' U} ∈ v}.Nonempty :=
    Ultrafilter.nonempty_of_mem hAu
  obtain ⟨n, hn⟩ := hSnonempty
  have hKinf : {k : ℕ | (n, k) ∈ some ⁻¹' U}.Infinite := infinite_of_mem_v hn
  obtain ⟨k₁, hk₁, k₂, hk₂, hne⟩ := hKinf.nontrivial
  have heq : fMap (some (n, k₁)) = fMap (some (n, k₂)) := rfl
  have hpair := hinj hk₁ hk₂ heq
  exact hne (congrArg Prod.snd (Option.some.inj hpair))

/-- **TBE-OP-3077** is false: `Option.map Prod.fst : (Option (ℕ × ℕ), ultraTop (v ⊗ v)) →
(Option ℕ, ultraTop v)` has both `f` and `Conv(f)` discrete fibrations, yet is not a local
homeomorphism. -/
theorem disproved : ¬ Opit2Ch38To55.ClementinoHofmannConvDiscreteFibrationIsLocalHomeo := by
  intro h
  exact not_isLocalHomeoMap_fMap
    (@h (Option (ℕ × ℕ)) (Option ℕ) (ultraTop u) (ultraTop v) fMap
      isDiscreteFibration_fMap isConvDiscreteFibration_fMap)

end TopologyByExample.OpenProblems.Solutions.TbeOp3077

end
end _Consolidated_015

-- Source: Bohr/Transfer.lean
section _Consolidated_016

/-!
# From the finite cyclic construction to the syndetic difference problem

Following Section 2 of *A Bohr recurrent set of integers with a finitely
colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss, submitting
contributor), test the generating character along with rounded frequencies.
A small value of the generating character gives a short representative of
the shift. This bounds the accumulated rounding error.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

open Opit2Ch38To55 Filter Topology
noncomputable section

private theorem short {q : ℕ} [NeZero q] (s : ZMod q) :
    ∃ a : ℤ, (a : ZMod q) = s ∧ |(a : ℝ)| / q = ‖ZMod.toAddCircle s‖ := by
  obtain ⟨z,rfl⟩ := ZMod.intCast_surjective s
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  refine ⟨z - round ((z : ℝ) / q) * (q : ℤ), by simp, ?_⟩
  rw [ZMod.toAddCircle_intCast, UnitAddCircle.norm_eq]
  push_cast
  rw [← abs_of_pos hq, ← abs_div, abs_of_pos hq]
  congr 1
  field_simp

private theorem rounded (q : ℕ) [NeZero q] (b : UnitAddCircle) :
    ∃ χ : ZMod q →+ UnitAddCircle, ∀ a : ℤ,
      ‖a • b - χ a‖ ≤ |(a : ℝ)| / q := by
  have hq : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
  obtain ⟨x,rfl⟩ := QuotientAddGroup.mk_surjective b
  let j := round ((q : ℝ)*x)
  refine ⟨j • (ZMod.toAddCircle : ZMod q →+ UnitAddCircle), fun a ↦ ?_⟩
  rw [AddMonoidHom.smul_apply, ZMod.toAddCircle_intCast, ← AddCircle.coe_zsmul,
    ← AddCircle.coe_zsmul, ← AddCircle.coe_sub, zsmul_eq_mul, zsmul_eq_mul,
    UnitAddCircle.norm_eq]
  refine (round_le _ 0).trans ?_
  rw [Int.cast_zero, sub_zero, show (a : ℝ)*x - j*(a/q) =
    a/q * (q*x - j) by field_simp, abs_mul, abs_div, abs_of_pos hq]
  exact mul_le_of_le_one_right (by positivity) ((abs_sub_round _).trans (by norm_num))

/-- The finite cyclic assertion required in the proof. -/
@[expose] public def CyclicTests (k : ℕ) : Prop :=
  ∀ (d : ℕ) (ε : ℝ), 0 < ε → ∃ (q : ℕ) (_ : NeZero q) (c : ZMod q → Fin k), Odd q ∧
    ∀ χ : Fin d → ZMod q →+ UnitAddCircle, ∃ s,
      (∀ i, ‖χ i s‖ < ε) ∧ ∀ x, c (x + s) ≠ c x

private def test (n : ℕ) (D : Set ℤ) : Prop :=
  ∀ b : Fin n → UnitAddCircle, ∃ s ∈ D, ∀ i, ‖s • b i‖ < 1 / ((n : ℝ) + 1)

private theorem digit {k : ℕ} [NeZero k] (h : CyclicTests k) (n : ℕ) (m : ℤ) :
    ∃ q : ℤ, 0 < q ∧ Odd q ∧
      ∃ (c : ℤ → ZMod k) (D : Set ℤ), test n D ∧ (∀ x t, c (x + q * t) = c x) ∧
        ∀ s ∈ D, ∃ a, s = m * a ∧ 2 * |a| ≤ q ∧ ∀ x, c (x + a) ≠ c x := by
  let δ := 1 / ((n : ℝ) + 1)
  have hd : 0 < δ := by unfold δ; positivity
  have hd' : δ ≤ 1 := div_le_self (by norm_num) (by simp)
  obtain ⟨q,hq,c,ho,hc⟩ := h (n+1) (δ / 2) (half_pos hd)
  let f (x : ℤ) := ZMod.finEquiv k (c (x : ZMod q))
  let D : Set ℤ := {s | ∃ a : ℤ, s = m * a ∧ 2 * |a| ≤ (q : ℤ) ∧ ∀ x, f (x + a) ≠ f x}
  refine ⟨q, by exact_mod_cast NeZero.pos q, by exact_mod_cast ho, f, D, ?_,
    by intros; simp [f], fun _ hs ↦ hs⟩
  intro b
  choose χ hχ using fun i ↦ rounded q (m • b i)
  obtain ⟨s,hs,he⟩ := hc (Fin.cons ZMod.toAddCircle χ)
  obtain ⟨a,rfl,ha⟩ := short s
  have hl : |(a : ℝ)| / q < δ / 2 := ha.trans_lt (by simpa only [Fin.cons_zero] using hs 0)
  refine ⟨m * a, ⟨a,rfl,?_,?_⟩, ?_⟩
  · have hp : (0 : ℝ) < q := by exact_mod_cast NeZero.pos q
    have hh := (div_lt_iff₀ hp).mp (hl.trans_le (by linarith : δ / 2 ≤ 1 / 2))
    exact_mod_cast (by linarith : 2 * |(a : ℝ)| ≤ q)
  · intro x hx
    apply he (x : ZMod q)
    simpa only [Int.cast_add] using (ZMod.finEquiv k).injective hx
  · intro i
    have hi : ‖χ i (a : ZMod q)‖ < δ / 2 := by simpa only [Fin.cons_succ] using hs i.succ
    rw [mul_comm m, mul_smul]
    exact lt_of_le_of_lt (norm_le_norm_sub_add _ (χ i (a : ZMod q)))
      ((add_lt_add ((hχ i a).trans_lt hl) hi).trans_eq (add_halves δ))

private abbrev CharZ := {f : ℤ → Circle // ∀ x y : ℤ, f (x + y) = f x * f y}

private theorem real_char (χ : CharZ) :
    ∃ b : UnitAddCircle, ∀ x : ℤ, χ.val x = AddCircle.toCircle (x • b) := by
  obtain ⟨b,hb⟩ := (AddCircle.homeomorphCircle (one_ne_zero : (1 : ℝ) ≠ 0)).surjective (χ.val 1)
  rw [AddCircle.homeomorphCircle_apply] at hb
  let f : ℤ →+ Additive Circle := AddMonoidHom.mk' (fun x ↦ Additive.ofMul (χ.val x))
    (fun x y ↦ congrArg Additive.ofMul (χ.property x y))
  refine ⟨b, fun x ↦ ?_⟩
  rw [AddCircle.toCircle_zsmul, hb]
  exact congrArg Additive.toMul (show f x = x • f 1 by
    rw [← map_zsmul, zsmul_eq_mul, mul_one, Int.cast_id])

private theorem near (χ : CharZ) (V : Set ℤ)
    (hv : V ∈ @nhds ℤ (TopologicalSpace.induced χ.val inferInstance) 0) :
    ∃ b : UnitAddCircle, ∀ᶠ n : ℕ in atTop, ∀ s : ℤ,
      ‖s • b‖ < 1 / ((n : ℝ) + 1) → s ∈ V := by
  obtain ⟨b,hb⟩ := real_char χ
  rw [nhds_induced, mem_comap] at hv
  obtain ⟨U,hu,hsub⟩ := hv
  rw [hb, zero_smul] at hu
  obtain ⟨ε,hε,he⟩ := Metric.mem_nhds_iff.mp
    (AddCircle.continuous_toCircle.continuousAt.preimage_mem_nhds hu)
  refine ⟨b, ?_⟩
  filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually (gt_mem_nhds hε)]
    with n hn
  intro s hs
  apply hsub
  rw [Set.mem_preimage,hb]
  exact he (by simpa only [Metric.mem_ball, dist_zero_right] using hs.trans hn)

private theorem recurrent (U : Set ℤ) (hu : U ∈ @nhds ℤ (addBohrTopology ℤ) 0) :
    ∃ n, ∀ D, test n D → ∃ s ∈ D, s ∈ U := by
  classical
  rw [addBohrTopology, nhds_iInf] at hu
  obtain ⟨I,hI,V,hv,rfl⟩ := Filter.mem_iInf.mp hu
  let _ := hI.fintype
  choose b hb using fun i : I ↦ near i.val (V i) (hv i)
  obtain ⟨n,hn,hnb⟩ := ((eventually_ge_atTop (Fintype.card I)).and
    (eventually_all.mpr hb)).exists
  obtain ⟨e⟩ := Function.Embedding.nonempty_of_card_le (α := I) (β := Fin n)
    (by simpa only [Fintype.card_fin] using hn)
  refine ⟨n, fun D hd ↦ ?_⟩
  obtain ⟨s,hs,he⟩ := hd (Function.extend e b 0)
  refine ⟨s,hs,Set.mem_iInter.mpr fun i ↦ hnb i s ?_⟩
  simpa only [e.injective.extend_apply] using he (e i)

/-- A single fixed bound on the cyclic colourings suffices for the negative answer. -/
public theorem not_syndetic_of_cyclic {k : ℕ} [NeZero k] (h : CyclicTests k) :
    ¬ PestovSyndeticDifferenceSetBohrNeighborhood := by
  obtain ⟨f,hf⟩ := assemble (k := k) test (fun n m _ ↦ digit h n m)
  apply not_syndetic_of_coloring f
  intro U hu
  obtain ⟨n,hn⟩ := recurrent U hu
  obtain ⟨D,hd,hs⟩ := hf n
  obtain ⟨s,hsd,hsu⟩ := hn D hd
  exact ⟨s,hsu,hs s hsd⟩

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_016

-- Source: Glasner/Reverse.lean
section _Consolidated_017

/-!
# Extreme amenability forces dense difference sets

If finitely many translates of a set have dense union and its differences miss
an open set, a right uniformly continuous function separates the set from one
of its translates. The closure of the orbit of this function in the product
of unit intervals is a compact flow without a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set Filter Topology
open scoped Uniformity
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.DieudonneComplete

namespace TopologyByExample.Glasner

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- A common modulus of continuity with respect to right translation. -/
private def RightUniform (f : G → unitInterval) : Prop :=
  ∀ ε : ℝ, 0 < ε → ∃ V ∈ 𝓝 (1 : G), ∀ x y : G, y * x⁻¹ ∈ V → dist (f y) (f x) ≤ ε

private theorem RightUniform.continuous {f : G → unitInterval} (hf : RightUniform f) :
    Continuous f := by
  refine continuous_iff_continuousAt.mpr fun x ↦ Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
  obtain ⟨V, hv, h⟩ := hf _ (half_pos hε)
  have hc : Continuous (fun y ↦ y * x⁻¹) := continuous_mul_const _
  filter_upwards [hc.continuousAt (x := x) |>.preimage_mem_nhds
    (show V ∈ 𝓝 (x * x⁻¹) by simpa only [mul_inv_cancel] using hv)] with y hy
  exact lt_of_le_of_lt (h x y hy) (half_lt_self hε)

/-- Right uniform continuity keeps the action jointly continuous after taking the
pointwise closure of all translates. -/
private theorem constant_in_closure (he : IsExtremelyAmenable G)
    {f : G → unitInterval} (hf : RightUniform f) :
    ∃ c : unitInterval, (fun _ : G ↦ c) ∈ closure (range (fun t x : G ↦ f (x * t))) := by
  let orbit (t x : G) := f (x * t)
  let K := closure (range orbit)
  have hc : IsClosed K := isClosed_closure
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc.isCompact
  have : Nonempty K := ⟨⟨orbit 1, subset_closure (mem_range_self _)⟩⟩
  let shift (g : G) (b : G → unitInterval) (x : G) := b (x * g)
  have hs (g : G) : MapsTo (shift g) K K := by
    have hcont : Continuous (shift g) := continuous_pi fun x ↦ continuous_apply (x * g)
    change closure (range orbit) ⊆ shift g ⁻¹' K
    apply closure_minimal _ (hc.preimage hcont)
    rintro _ ⟨t, rfl⟩
    exact subset_closure (show shift g (orbit t) ∈ range orbit from
      ⟨g * t, funext fun x ↦ by simp only [mul_assoc, orbit, shift]⟩)
  let act (g : G) (b : K) : K := ⟨shift g b.val, hs g b.property⟩
  have hjoint : Continuous (fun p : G × K ↦ act p.1 p.2) := by
    apply Continuous.subtype_mk
    refine continuous_pi fun x ↦ continuous_iff_continuousAt.mpr fun p ↦ ?_
    refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨V, hv, h⟩ := hf _ (half_pos hε)
    have hmod (u v : G) (hvu : v * u⁻¹ ∈ V) (b : K) :
        dist (b.val v) (b.val u) ≤ ε / 2 := by
      have hsub : range orbit ⊆ {F : G → unitInterval | dist (F v) (F u) ≤ ε / 2} := by
        rintro _ ⟨t, rfl⟩
        exact h (u * t) (v * t) (by simpa [mul_assoc] using hvu)
      exact closure_minimal hsub (isClosed_le ((continuous_apply _).dist
        (continuous_apply _)) continuous_const) b.property
    let y := x * p.1
    have hc₁ : Continuous (fun q : G × K ↦ x * q.1 * y⁻¹) :=
      (continuous_const.mul continuous_fst).mul continuous_const
    have hc₂ : Continuous (fun q : G × K ↦ q.2.val y) :=
      (continuous_apply _).comp (continuous_subtypeVal.comp continuous_snd)
    filter_upwards [hc₁.continuousAt (x := p) |>.preimage_mem_nhds
      (show V ∈ 𝓝 (x * p.1 * y⁻¹) by simpa [y] using hv),
      Metric.tendsto_nhds.mp (hc₂.continuousAt (x := p)) _ (half_pos hε)] with q hq hdist
    refine (dist_triangle (q.2.val (x * q.1)) (q.2.val y) (p.2.val y)).trans_lt ?_
    exact (add_lt_add_of_le_of_lt (hmod y (x * q.1) hq q.2) hdist).trans_eq (add_halves _)
  have hG : IsGAction act := by
    refine ⟨hjoint, ?_, ?_⟩
    · intro b
      exact Subtype.ext (funext fun x ↦ congrArg b.val (mul_one x))
    · intro g h b
      exact Subtype.ext (funext fun x ↦ congrArg b.val (mul_assoc x g h).symm)
  obtain ⟨b, hb⟩ := he K act inferInstance inferInstance inferInstance hG
  have hconst : (fun _ : G ↦ b.val 1) = b.val := by
    funext x
    have hh : b.val (1 * x) = b.val 1 := congrArg (fun c : K ↦ c.val 1) (hb x)
    simpa only [one_mul] using hh.symm
  exact ⟨b.val 1, hconst.symm ▸ b.property⟩

/-- Outside the closure of the differences, the original set and the corresponding
translate can be separated by a right uniformly continuous function. -/
private theorem separator {S : Set G} (hs : S.Nonempty) {g : G}
    (hg : g ∉ closure {d : G | ∃ x ∈ S, ∃ y ∈ S, d = x * y⁻¹}) :
    ∃ f : G → unitInterval, RightUniform f ∧ ∀ x ∈ S, f x = 0 ∧ f (g * x) = 1 := by
  let D := {d : G | ∃ x ∈ S, ∃ y ∈ S, d = x * y⁻¹}
  let V := (fun x : G ↦ x⁻¹ * g) ⁻¹' (closure D)ᶜ
  have hopen : IsOpen V :=
    isClosed_closure.isOpen_compl.preimage (continuous_inv.mul continuous_const)
  have hv : (1 : G) ∈ V := by simpa [V, D] using hg
  let u := IsTopologicalGroup.rightUniformSpace G
  have hE : {p : G × G | p.2 * p.1⁻¹ ∈ V} ∈ @uniformity G u := by
    change _ ∈ Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1)
    exact Filter.mem_comap.mpr ⟨V, hopen.mem_nhds hv, subset_rfl⟩
  obtain ⟨ρ, self, symm, tri, bnd, uc, sep⟩ :=
    @exists_bounded_pseudometric_of_mem_uniformity G u _ hE
  have := hs.to_subtype
  let d (x : G) := ⨅ y : S, ρ y.val x
  have low (x : G) : BddBelow (range fun y : S ↦ ρ y.val x) :=
    ⟨0, by rintro _ ⟨y, rfl⟩; exact (bnd _ _).1⟩
  have le (x : G) (y : S) : d x ≤ ρ y.val x := ciInf_le (low x) y
  obtain ⟨z, hz⟩ := hs
  let f (x : G) : unitInterval :=
    ⟨d x, le_ciInf fun _ ↦ (bnd _ _).1, (le x ⟨z, hz⟩).trans (bnd _ _).2⟩
  have step (x y : G) : d x - d y ≤ ρ x y := by
    rw [sub_le_comm]
    refine le_ciInf fun w ↦ ?_
    have ht := tri w.val y x
    rw [symm y x] at ht
    exact sub_le_iff_le_add.mpr ((le x w).trans ht)
  refine ⟨f, ?_, fun x hx ↦ ⟨?_, ?_⟩⟩
  · intro ε hε
    have h : {p : G × G | ρ p.1 p.2 < ε} ∈
        Filter.comap (fun p : G × G ↦ p.2 * p.1⁻¹) (𝓝 1) := uc ε hε
    obtain ⟨W, hw, hsub⟩ := Filter.mem_comap.mp h
    refine ⟨W, hw, fun x y hyx ↦ ?_⟩
    have hxy : ρ x y < ε := hsub (show (x, y) ∈ _ from hyx)
    rw [Subtype.dist_eq, Real.dist_eq, abs_sub_le_iff]
    exact ⟨(step y x).trans (by rw [symm]; exact hxy.le), (step x y).trans hxy.le⟩
  · apply Subtype.ext
    exact le_antisymm ((le x ⟨x, hx⟩).trans_eq (self x)) (f x).property.1
  · apply Subtype.ext
    refine le_antisymm (f (g * x)).property.2 (le_ciInf fun y ↦ le_of_not_gt fun ht ↦ ?_)
    have hmem : g * x * y.val⁻¹ ∈ V := sep _ _ ht
    apply hmem
    apply subset_closure
    exact ⟨y.val, y.property, x, hx, by group⟩

/-- If finitely many left translates of a set have dense union in an extremely amenable
group, the differences of two elements of the set form a dense subset. -/
theorem dense_differences_of_translates {ι : Type*} [Finite ι]
    (he : IsExtremelyAmenable G) (S : Set G) (p : ι → G)
    (hd : Dense {x : G | ∃ i, p i * x ∈ S}) :
    Dense {d : G | ∃ x ∈ S, ∃ y ∈ S, d = x * y⁻¹} := by
  intro g
  by_contra hg
  obtain ⟨y, i, hi⟩ := hd.nonempty
  obtain ⟨f, hf, hs⟩ := separator ⟨p i * y, hi⟩ hg
  let K := ⋃ i, {b : G → unitInterval | b (p i) = 0 ∧ b (g * p i) = 1}
  have hK : IsClosed K := isClosed_iUnion_of_finite fun _ ↦
    (isClosed_eq (continuous_apply _) continuous_const).inter
      (isClosed_eq (continuous_apply _) continuous_const)
  let orbit (t x : G) := f (x * t)
  have ho : Continuous orbit := continuous_pi fun x ↦
    hf.continuous.comp (continuous_const.mul continuous_id)
  have hr : range orbit ⊆ K := by
    rintro _ ⟨t, rfl⟩
    refine closure_minimal ?_ (hK.preimage ho) (hd t)
    rintro z ⟨j, hj⟩
    obtain ⟨h₁, h₂⟩ := hs _ hj
    exact mem_iUnion.mpr ⟨j, h₁, by simpa only [orbit, mul_assoc] using h₂⟩
  obtain ⟨c, hc⟩ := constant_in_closure he hf
  obtain ⟨_, h₀, h₁⟩ := mem_iUnion.mp (closure_minimal hr hK hc)
  exact zero_ne_one (α := unitInterval) (h₀.symm.trans h₁)

/-- For a dense cyclic subgroup of an extremely amenable group, the powers indexed by
the difference set of any syndetic set of integers are dense. -/
theorem dense_differences_of_extremely (a : G) (ha : Dense {g : G | ∃ k : ℤ, g = a ^ k})
    (he : IsExtremelyAmenable G) (S : Set ℤ)
    (hS : ∃ F : Finset ℤ, ∀ n : ℤ, ∃ f ∈ F, n - f ∈ S) :
    Dense ((fun n : ℤ ↦ a ^ n) '' {d : ℤ | ∃ x ∈ S, ∃ y ∈ S, d = x - y}) := by
  obtain ⟨F, hF⟩ := hS
  let A := (fun n : ℤ ↦ a ^ n) '' S
  have h : Dense {t : G | ∃ i : F, a ^ (-i.val) * t ∈ A} := by
    apply ha.mono
    rintro _ ⟨n, rfl⟩
    obtain ⟨i, hi, hn⟩ := hF n
    exact ⟨⟨i, hi⟩, n - i, hn, by rw [← zpow_add, show n - i = -i + n by omega]⟩
  apply (dense_differences_of_translates he A (fun i : F ↦ a ^ (-i.val)) h).mono
  rintro _ ⟨_, ⟨x, hx, rfl⟩, _, ⟨y, hy, rfl⟩, rfl⟩
  exact ⟨x - y, ⟨x, hx, y, hy, rfl⟩, by simp only [sub_eq_add_neg, zpow_add, zpow_neg]⟩

end TopologyByExample.Glasner

end
end _Consolidated_017

-- Source: TbeOp3946.lean
section _Consolidated_018

/-!
# The unitary action on `ℓ²` is not equinormal

Megrelishvili asks (Pearl (ed.), *Open Problems in Topology II* (2007), Ch. 43, Question 3.5,
p. 425) whether the action of the unitary group `U(ℓ²)`, with the strong operator topology, on
`ℓ²` is `G`-normal: whether any two closed `π`-disjoint subsets are separated by a bounded
continuous right-uniformly continuous function. We show that it is not.

The witness is `H = ℓ²(ℕ, ℂ)` with its unitary group. Let `e n` be the standard basis and
`c n = 1 + 1 / (n + 1)`. The sets `A = {e n}` and `B = {c n • e n}` are closed (they are
uniformly discrete) and `π`-disjoint (unitaries preserve norms, and `‖c n • e n‖ > 1`). If `f`
separated them, choose a neighbourhood `W` of the identity on which `f` moves by less than
`1 / 4`. The coordinate transpositions `s i j` tend to the identity as `i, j → ∞`, so some `N`
has `s N n ∈ W` for all `n ≥ N`. Then `f (c n • e N) > 3 / 4` for `n > N`, since
`s N n (c n • e n) = c n • e N`, and letting `n → ∞` gives `f (e N) ≥ 3 / 4`, against
`f (e N) = 0`. The argument does not use joint continuity of the action.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch38To55
open TopologyByExample.OpenProblems.Solutions.IsometryGroups

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3946

/-- The Hilbert space `ℓ²(ℕ, ℂ)`. -/
abbrev Hsp : Type := lp (fun _ : ℕ => ℂ) 2

/-- `ℓ²(ℕ, ℂ)` is separable: the span of a countable Hilbert basis is dense. -/
theorem separableSpace_Hsp : SeparableSpace Hsp := by
  let b : HilbertBasis ℕ ℂ Hsp := HilbertBasis.ofRepr (LinearIsometryEquiv.refl ℂ Hsp)
  have hspan : IsSeparable (Submodule.span ℂ (Set.range b) : Set Hsp) :=
    (Set.countable_range b).isSeparable.span
  have hcl := hspan.closure
  rw [← Submodule.topologicalClosure_coe, b.dense_span, Submodule.top_coe] at hcl
  exact isSeparable_univ_iff.1 hcl

/-- The standard basis vector `e n` of `ℓ²(ℕ, ℂ)`, scaled by `a`. -/
noncomputable abbrev basisVec (n : ℕ) (a : ℂ) : Hsp := lp.single 2 n a

/-- The norm of a scaled basis vector. -/
theorem norm_basisVec (n : ℕ) (a : ℂ) : ‖basisVec n a‖ = ‖a‖ :=
  lp.norm_single (E := fun _ : ℕ => ℂ) (p := 2) (by norm_num) n a

/-- The standard basis of `ℓ²(ℕ, ℂ)` is orthonormal. -/
theorem exists_orthonormal_seq :
    ∃ b : ℕ → Hsp, (∀ n, ‖b n‖ = 1) ∧ ∀ m n, m ≠ n → inner ℂ (b m) (b n) = 0 := by
  refine ⟨fun n => basisVec n 1, fun n => by simp, fun m n hmn => ?_⟩
  simp only [basisVec, lp.inner_single_left, lp.single_apply, ne_eq, hmn, not_false_eq_true,
      Pi.single_eq_of_ne, RCLike.inner_apply, map_one, mul_one]

/-- The scale factors `c n = 1 + 1 / (n + 1)`. -/
noncomputable abbrev scale (n : ℕ) : ℝ := 1 + 1 / ((n : ℝ) + 1)

/-- Each scale factor exceeds `1`. -/
theorem one_lt_scale (n : ℕ) : 1 < scale n := by
  have : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  simp only [scale]; linarith

/-- The scale factors tend to `1`. -/
theorem tendsto_scale : Tendsto (fun n => ((scale n : ℝ) : ℂ)) atTop (𝓝 1) := by
  have h : Tendsto scale atTop (𝓝 (1 + 0)) :=
    tendsto_const_nhds.add tendsto_one_div_add_atTop_nhds_zero_nat
  rw [add_zero] at h
  have h' := (Complex.continuous_ofReal.tendsto 1).comp h
  rwa [Complex.ofReal_one] at h'

/-- The set `A = {e n}`. -/
noncomputable abbrev setA : Set Hsp := Set.range fun n => basisVec n 1

/-- The set `B = {c n • e n}`. -/
noncomputable abbrev setB : Set Hsp := Set.range fun n => basisVec n (scale n)

/-- A family of scaled basis vectors with scalars of norm at least `1` has closed range. -/
theorem isClosed_range_basisVec (a : ℕ → ℂ) (ha : ∀ n, 1 ≤ ‖a n‖) :
    IsClosed (Set.range fun n => basisVec n (a n)) := by
  refine Metric.isClosed_of_pairwise_le_dist one_pos ?_
  rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
  have hmn : m ≠ n := fun h => hne (by rw [h])
  exact (ha m).trans (norm_le_dist_single hmn _ _)

/-- The coordinate transposition `i ↔ j`, as a unitary operator. -/
noncomputable def swapU (i j : ℕ) : UnitarySOT Hsp := lpPerm (Equiv.swap i j)

/-- The coordinate transpositions tend to the identity in the strong operator topology. -/
theorem tendsto_swapU :
    Tendsto (fun ij : ℕ × ℕ => swapU ij.1 ij.2) (atTop ×ˢ atTop) (𝓝 1) := by
  rw [nhds_induced, tendsto_comap_iff, tendsto_pi_nhds]
  exact fun x => tendsto_lpPerm_swap (by norm_num) x

/-- The action of the unitary group on `ℓ²(ℕ, ℂ)`, through `UnitaryOp`. -/
noncomputable abbrev act (g : UnitarySOT Hsp) (v : Hsp) : Hsp :=
  (UnitarySOT.unitarySOTHomeomorph Hsp g).val v

/-- `A` and `B` are `π`-disjoint, with the whole group as neighbourhood. -/
theorem arePiDisjoint_setA_setB : ArePiDisjoint act setA setB := by
  refine ⟨Set.univ, isOpen_univ, Set.mem_univ _, Set.disjoint_left.2 ?_⟩
  rintro y ⟨g, -, _, ⟨m, rfl⟩, rfl⟩ ⟨g', -, _, ⟨n, rfl⟩, h⟩
  have h1 := UnitarySOT.norm_apply g (basisVec m 1)
  have h2 := UnitarySOT.norm_apply g' (basisVec n (scale n))
  change g' _ = g _ at h
  rw [h, h1, norm_basisVec, norm_basisVec] at h2
  have := one_lt_scale n
  simp only [Complex.norm_real, Real.norm_eq_abs, norm_one] at h2
  rw [abs_of_pos (by linarith)] at h2
  linarith

/-- The separation clause of `G`-normality fails for the unitary action on `ℓ²(ℕ, ℂ)`. -/
theorem not_separated :
    ¬ ∃ f : Hsp → ℝ, IsRUCGFunc act f ∧ (∀ a ∈ setA, f a = 0) ∧ (∀ b ∈ setB, f b = 1) := by
  rintro ⟨f, ⟨hfc, -, hruc⟩, hA, hB⟩
  obtain ⟨W, hWo, hW1, hW⟩ := hruc (1 / 4) (by norm_num)
  have hev := tendsto_swapU.eventually (hWo.mem_nhds hW1)
  rw [prod_atTop_atTop_eq, eventually_atTop_prod_self'] at hev
  obtain ⟨N, hN⟩ := hev
  have hlarge : ∀ n, N < n → 3 / 4 < f (basisVec N (scale n)) := by
    intro n hn
    have hmove := hW _ (hN N le_rfl n hn.le) (basisVec n (scale n))
    have hs : act (swapU N n) (basisVec n (scale n)) = basisVec N (scale n) :=
      lpPerm_swap_single_right N n _
    rw [hs, hB _ ⟨n, rfl⟩] at hmove
    linarith [(abs_lt.1 hmove).1]
  have hlim : Tendsto (fun n => f (basisVec N (scale n))) atTop (𝓝 (f (basisVec N 1))) :=
    (hfc.tendsto _).comp
      ((lp.isometry_single (E := fun _ : ℕ => ℂ) (p := 2) N).continuous.tendsto 1 |>.comp
        tendsto_scale)
  have hge : 3 / 4 ≤ f (basisVec N 1) :=
    ge_of_tendsto hlim ((eventually_gt_atTop N).mono fun n hn => (hlarge n hn).le)
  rw [hA _ ⟨N, rfl⟩] at hge
  norm_num at hge

/-- **Megrelishvili's Question 3.5(a) has a negative answer**: the canonical action of the
unitary group of `ℓ²(ℕ, ℂ)`, with the strong operator topology, is not `G`-normal. -/
theorem disproved : ¬ MegrelishviliUnitaryHilbertActionEquinormal := by
  intro h
  have hG := h Hsp inferInstance separableSpace_Hsp exists_orthonormal_seq (UnitarySOT Hsp)
    (UnitarySOT.unitarySOTHomeomorph Hsp) inferInstance (fun _ => rfl) (fun _ _ _ => rfl)
  refine not_separated (hG.2 setA setB ?_ ?_ arePiDisjoint_setA_setB)
  · exact isClosed_range_basisVec (fun _ => 1) fun _ => by simp only [norm_one, Std.le_refl]
  · refine isClosed_range_basisVec (fun n => (scale n : ℂ)) fun n => ?_
    have := one_lt_scale n
    rw [Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by linarith)]
    exact this.le

end TopologyByExample.OpenProblems.Solutions.TbeOp3946

end
end _Consolidated_018

-- Source: UnitaryTransversals/Transitive.lean
section _Consolidated_019

/-!
# Moving a prescribed unit vector

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function
open TopologyByExample.OpenProblems.Solutions.IsometryGroups
namespace TopologyByExample.OpenProblems.Solutions.UnitaryTransversals
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

private theorem exists_perp (hi : ¬ FiniteDimensional ℂ H) (u v : H) :
    ∃ z : H, ‖z‖ = 1 ∧ inner ℂ u z = 0 ∧ inner ℂ v z = 0 := by
  classical
  let F : Finset H := {u,v}
  let K := Submodule.span ℂ (F : Set H)
  have : FiniteDimensional ℂ K := inferInstance
  have hK : K ≠ ⊤ := by
    intro h
    rw [h] at this
    exact hi (FiniteDimensional.of_injective
      (Submodule.topEquiv (R := ℂ) (M := H)).symm.toLinearMap
      (Submodule.topEquiv (R := ℂ) (M := H)).symm.injective)
  obtain ⟨w,hw,hne⟩ := Kᗮ.ne_bot_iff.mp (mt K.orthogonal_eq_bot_iff.mp hK)
  let z := (‖w‖⁻¹ : ℂ) • w
  have hz : z ∈ Kᗮ := Kᗮ.smul_mem _ hw
  exact ⟨z,norm_smul_inv_norm (𝕜 := ℂ) hne,
    hz _ (Submodule.subset_span (by simp [F])),hz _ (Submodule.subset_span (by simp [F]))⟩

private theorem swap_orthogonal {u v : H} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) (h : inner ℂ u v = 0) :
    ∃ g : UnitarySOT H, g u = v := by
  refine ⟨(ℂ ∙ (u-v))ᗮ.reflection, ?_⟩
  change (ℂ ∙ (u-v))ᗮ.reflection u = v
  rw [Submodule.reflection_orthogonal_apply,Submodule.reflection_singleton_apply]
  have e1 : inner ℂ (u-v) u = 1 := by
    rw [inner_sub_left,inner_self_eq_norm_sq_to_K,hu,inner_eq_zero_symm.mpr h]; norm_num
  have e2 : (‖u-v‖ : ℂ)^2 = 2 := by
    norm_cast
    rw [@norm_sub_sq ℂ, hu,hv,h]; norm_num
  change -(2 • (inner ℂ (u-v) u / (‖u-v‖ : ℂ)^2) • (u-v) - u) = v
  rw [e1,e2,← Nat.cast_smul_eq_nsmul ℂ,smul_smul]
  norm_num

/-- Any unit vector may be carried onto any other by a unitary transformation. -/
theorem unitary_transitive (hi : ¬ FiniteDimensional ℂ H) {u v : H} (hu : ‖u‖ = 1) (hv : ‖v‖ = 1) :
    ∃ g : UnitarySOT H, g u = v := by
  obtain ⟨z,hz,h1,h2⟩ := exists_perp hi u v
  obtain ⟨g,hg⟩ := swap_orthogonal hu hz h1
  obtain ⟨k,hk⟩ := swap_orthogonal hz hv (inner_eq_zero_symm.mp h2)
  exact ⟨k*g,by rw [UnitarySOT.mul_apply,hg,hk]⟩

end TopologyByExample.OpenProblems.Solutions.UnitaryTransversals

end
end _Consolidated_019
