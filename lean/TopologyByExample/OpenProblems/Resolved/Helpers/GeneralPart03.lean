/-
Copyright (c) 2026 Deklan Webster, Lucas Wiman, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, Lucas Wiman, Evgenii Pavlov
-/
module

public import Mathlib.Combinatorics.Colex
public import Mathlib.Data.Fintype.Order
public import Mathlib.Data.Nat.BitIndices
public import Mathlib.Data.Nat.Squarefree
public import Mathlib.Logic.Equiv.Nat
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Order.SetAccumulate
import Mathlib.Topology.Algebra.Group.Quotient
public import Mathlib.Topology.Algebra.GroupCompletion
import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.ShrinkingLemma
public import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Resolved.Helpers.General
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart02
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Consolidated.GeneralPart02
public import TopologyByExample.Theorems.Consolidated.GeneralPart04
public import TopologyByExample.Theorems.Consolidated.GeneralPart06
public import TopologyByExample.Theorems.Consolidated.GeneralPart07
public import TopologyByExample.Theorems.Consolidated.GeneralPart08
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.General.Bundle12

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralPart03`

Consolidated from 19 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0263/Network.lean
section _Consolidated_001

/-!
# Closed incidence strata

We use the Siwiec–Nagata refinement twice. A closure-preserving closed family
determines a partition into classes of points with the same memberships. In the
presence of a monotone closed exhaustion of open sets, this partition admits a
refinement by countably many discrete families of closed sets. For the attribution
see K. Tamano, *The M₃ ⇒ M₁ question and function spaces*, RIMS Kôkyûroku 1188
(2001), Theorem 9.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Closed subunions for a discrete family of closed sets. -/
theorem closed_union_of_discrete {D : ι → Set X} (hd : IsDiscreteFamily D)
    (hc : ∀ i, IsClosed (D i)) (J : Set ι) : IsClosed (⋃ i ∈ J, D i) := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨W, hw, hxw, hu⟩ := hd x
  obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hx W hw hxw
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hy'
  refine mem_iUnion₂.mpr ⟨i, hi, ?_⟩
  have hsub : W ∩ (⋃ i ∈ J, D i) ⊆ D i := by
    rintro z ⟨hz, hz'⟩
    obtain ⟨j, _, hzj⟩ := mem_iUnion₂.mp hz'
    rwa [hu i j ⟨y, hy, hyi⟩ ⟨z, hz, hzj⟩]
  exact closure_minimal hsub (hc i) (hw.inter_closure ⟨hxw, hx⟩)

/-- Closed approximants to open sets, monotone in the open set. -/
structure Exhaustion (X : Type*) [TopologicalSpace X] where
  /-- The closed approximants. -/
  c : ℕ → Set X → Set X
  /-- Closedness. -/
  closed : ∀ m U, IsClosed (c m U)
  /-- Containment in the argument. -/
  small : ∀ m U, c m U ⊆ U
  /-- Monotonicity in the argument. -/
  mono : ∀ m {U V}, U ⊆ V → c m U ⊆ c m V
  /-- Exhaustion of open sets. -/
  cover : ∀ {U}, IsOpen U → ∀ ⦃x⦄, x ∈ U → ∃ m, x ∈ c m U

/-- Each stratification gives such a closed exhaustion. -/
def Stratification.exhaustion (S : Stratification X) : Exhaustion X where
  c m U := closure (S.s m U)
  closed _ _ := isClosed_closure
  small := S.small
  mono _ _ _ h := closure_mono (S.mono le_rfl h)
  cover h _ hx := (S.cover h hx).imp fun _ hy => subset_closure hy

/-- A continuous closed surjection transports a closed exhaustion. -/
def Exhaustion.map (E : Exhaustion X) {Y : Type*} [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hc : IsClosedMap f) (hs : Function.Surjective f) :
    Exhaustion Y where
  c m U := f '' E.c m (f ⁻¹' U)
  closed m U := hc _ (E.closed m _)
  small m U := image_subset_iff.mpr (E.small m _)
  mono m _ _ h := image_mono (E.mono m (preimage_mono h))
  cover hU y hy := by
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨m, hm⟩ := E.cover (hU.preimage hf) hy
    exact ⟨m, x, hm, rfl⟩

/-- Layers refining the partition by incidence with the members of `K`. -/
structure Strata (K : ι → Set X) where
  /-- A closed piece with prescribed membership pattern. -/
  d : ℕ → Set ι → Set X
  /-- Closedness of each piece. -/
  closed : ∀ m P, IsClosed (d m P)
  /-- Discreteness at each level. -/
  discrete : ∀ m, IsDiscreteFamily (d m)
  /-- Every point belongs to a piece. -/
  cover : ∀ x, ∃ m P, x ∈ d m P
  /-- Every point of a piece has the indicated memberships. -/
  pattern : ∀ {m P x}, x ∈ d m P → ∀ i, x ∈ K i ↔ i ∈ P

/-- A closed family with closed subunions can be decomposed into incidence strata. -/
theorem exists_strata (E : Exhaustion X) {K : ι → Set X} (hc : ∀ i, IsClosed (K i))
    (h : ∀ J : Set ι, IsClosed (⋃ i ∈ J, K i)) : Nonempty (Strata K) := by
  let p (x : X) := {i | x ∈ K i}
  let u (P : Set ι) := (⋃ i ∈ Pᶜ, K i)ᶜ
  have hu (P : Set ι) : IsOpen (u P) := (h _).isOpen_compl
  have hmem (x : X) (P : Set ι) : x ∈ u P ↔ p x ⊆ P := by
    constructor
    · intro hx i hi
      by_contra hi'
      exact hx (mem_iUnion₂.mpr ⟨i, hi', hi⟩)
    · intro hx hy
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hy
      exact hi (hx hi')
  let d (m : ℕ) (P : Set ι) := (⋂ i ∈ P, K i) ∩ E.c m (u P)
  have lower {m P x} (hx : x ∈ d m P) : P ⊆ p x :=
    fun i hi => mem_iInter₂.mp hx.1 i hi
  refine ⟨⟨d, ?_, ?_, ?_, ?_⟩⟩
  · exact fun m P => (isClosed_biInter fun i _ => hc i).inter (E.closed m (u P))
  · intro m y
    let W := u (p y) \ E.c m {y}ᶜ
    have hw (P : Set ι) (hwP : (W ∩ d m P).Nonempty) : P = p y := by
      obtain ⟨x, ⟨hx, hx'⟩, hxd⟩ := hwP
      refine Subset.antisymm ((lower hxd).trans ((hmem x _).mp hx)) ((hmem y _).mp ?_)
      by_contra hy
      have hsub : u P ⊆ {y}ᶜ := by
        rintro z hz (rfl : z = y)
        exact hy hz
      exact hx' (E.mono m hsub hxd.2)
    refine ⟨W, (hu _).sdiff (E.closed _ _), ⟨(hmem y _).mpr Subset.rfl, ?_⟩,
      fun P Q hP hQ => (hw P hP).trans (hw Q hQ).symm⟩
    exact fun hy => E.small m _ hy rfl
  · intro x
    obtain ⟨m, hm⟩ := E.cover (hu (p x)) ((hmem x _).mpr Subset.rfl)
    exact ⟨m, p x, mem_iInter₂.mpr fun _ hi => hi, hm⟩
  · intro m P x hx i
    exact ⟨fun hxi => (hmem x P).mp (E.small m _ hx.2) hxi, fun hi => lower hx hi⟩

namespace Strata

variable {K : ι → Set X} (D : Strata K)

/-- The union of each level is closed. -/
theorem closed_level (m : ℕ) : IsClosed (⋃ P, D.d m P) := by
  simpa using closed_union_of_discrete (D.discrete m) (D.closed m) univ

/-- On each level, membership in any fixed `K i` is locally constant. -/
theorem local_subset {m : ℕ} {x : X} (hx : x ∈ ⋃ P, D.d m P) {i : ι} (hi : x ∈ K i) :
    ∃ W, IsOpen W ∧ x ∈ W ∧ W ∩ (⋃ P, D.d m P) ⊆ K i := by
  obtain ⟨P, hp⟩ := mem_iUnion.mp hx
  obtain ⟨W, hw, hxw, hu⟩ := D.discrete m x
  refine ⟨W, hw, hxw, ?_⟩
  rintro y ⟨hy, hy'⟩
  obtain ⟨Q, hq⟩ := mem_iUnion.mp hy'
  have he := hu P Q ⟨x, hxw, hp⟩ ⟨y, hy, hq⟩
  exact (D.pattern hq i).mpr (he ▸ (D.pattern hp i).mp hi)

end Strata

end TopologyByExample.OpenProblems.Op0263

end
end _Consolidated_001

-- Source: TbeOp0311/Parameter.lean
section _Consolidated_002

/-!
# The finite-support parameter space

In a product of countable metrizable spaces, the points with finite support
form a σ-compact zero-dimensional Fréchet–Urysohn space. Compact sets bounding
both support size and the codes of all non-default entries exhaust this space.
The sequence construction extends the finite support recursion used in
`Spaces.SigmaProductCantorCube` to nondiscrete coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0311

variable {ι : Type} {D : ι → Type} (e : ∀ i, D i)

/-- Parameters that differ from the chosen base point in only finitely many places. -/
abbrev Param := {x : ∀ i, D i // {i | x i ≠ e i}.Finite}

variable [∀ i, MetricSpace (D i)]

scoped instance paramFrechet : FrechetUrysohnSpace (Param e) := by
  classical
  refine ⟨fun A x hx => ?_⟩
  let r (n : ℕ) := (1 / 2 : ℝ) ^ n
  have approx (n) (F : Finset ι) : ∃ a ∈ A, ∀ i ∈ F, dist (a.val i) (x.val i) < r n := by
    let U (i : ι) := (fun a : Param e => a.val i) ⁻¹' Metric.ball (x.val i) (r n)
    have ho : IsOpen (⋂ i ∈ F, U i) := isOpen_biInter_finset fun i _ =>
      Metric.isOpen_ball.preimage ((continuous_apply i).comp continuous_subtypeVal)
    have hr : 0 < r n := by unfold r; positivity
    obtain ⟨a, h, ha⟩ := mem_closure_iff.mp hx _ ho
      (mem_iInter₂.mpr fun i _ => Metric.mem_ball_self hr)
    exact ⟨a, ha, fun i hi => mem_iInter₂.mp h i hi⟩
  choose a ha hdist using approx
  let F : ℕ → Finset ι := Nat.rec (motive := fun _ => Finset ι) x.property.toFinset
    (fun n s => s ∪ (a n s).property.toFinset)
  have hs (n : ℕ) : F (n+1) = F n ∪ (a n (F n)).property.toFinset := rfl
  have hm : Monotone F := monotone_nat_of_le_succ fun n => by
    rw [hs]
    exact Finset.subset_union_left
  refine ⟨fun n => a n (F n), fun n => ha _ _, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  rcases Classical.em (∃ n : ℕ, i ∈ F n) with hi | hi
  · obtain ⟨m, hm'⟩ := hi
    refine Metric.tendsto_nhds.mpr fun ε hε => ?_
    have ht : Tendsto r atTop (𝓝 0) :=
      tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num)
    filter_upwards [eventually_ge_atTop m, ht.eventually (gt_mem_nhds hε)] with n h h'
    exact (hdist n _ i (hm h hm')).trans h'
  · push Not at hi
    refine tendsto_nhds_of_eventually_eq (Eventually.of_forall fun n => ?_)
    have h₁ : x.val i = e i := by
      have h : i ∉ x.property.toFinset := hi 0
      simpa using h
    have h₂ := hi (n + 1)
    rw [hs, Finset.mem_union, not_or] at h₂
    rw [h₁]
    simpa using h₂.2

variable [∀ i, Countable (D i)]

scoped instance paramZeroDimensional : ZeroDimensionalSpace (Param e) :=
  zeroDimensionalSpace_of_isInducing (Y := ∀ i, D i) (f := Subtype.val)
    IsEmbedding.subtypeVal.isInducing

scoped instance paramSigmaCompact : SigmaCompactSpace (Param e) := by
  classical
  let (i : ι) : Encodable (D i) := Encodable.ofCountable _
  let C (n : ℕ) (i : ι) : Set (D i) := insert (e i) (Encodable.encode ⁻¹' Iic n)
  have ck (n i) : IsCompact (C n i) :=
    ((finite_Iic n).preimage Encodable.encode_injective.injOn |>.insert (e i)).isCompact
  let S (n : ℕ) : Set (∀ i, D i) :=
    {x | ∀ F : Finset ι, (∀ i ∈ F, x i ≠ e i) → F.card ≤ n}
  have cl (n) : IsClosed (S n) := by
    apply isClosed_of_closure_subset
    intro x hx F hF
    have ho : IsOpen (⋂ i ∈ F, {y : ∀ i, D i | y i ≠ e i}) :=
      isOpen_biInter_finset fun i _ => isClosed_eq (continuous_apply i) continuous_const
        |>.isOpen_compl
    obtain ⟨y, hy, hyS⟩ := mem_closure_iff.mp hx _ ho (mem_iInter₂.mpr hF)
    exact hyS F (mem_iInter₂.mp hy)
  let K (n) := {x : ∀ i, D i | ∀ i, x i ∈ C n i} ∩ S n
  have hk (n) : IsCompact (K n) := (isCompact_pi_infinite (ck n)).inter_right (cl n)
  let v : Param e → (∀ i, D i) := Subtype.val
  refine ⟨fun n => v ⁻¹' K n, fun n => ?_, eq_univ_of_forall fun x => ?_⟩
  · apply (IsEmbedding.subtypeVal
      (p := fun x : ∀ i, D i => {i | x i ≠ e i}.Finite)).isCompact_iff.mpr
    change IsCompact (v '' (v ⁻¹' K n))
    rw [image_preimage_eq_of_subset]
    · exact hk n
    intro x hx
    refine ⟨⟨x, ?_⟩, rfl⟩
    by_contra h
    obtain ⟨F, hF, hcard⟩ := Set.Infinite.exists_subset_card_eq h (n+1)
    have hle := hx.2 F fun i hi => hF hi
    rw [hcard] at hle
    exact Nat.not_succ_le_self n hle
  · let u (i : ι) := Encodable.encode (x.val i)
    obtain ⟨m, hm⟩ := Set.Finite.exists_le (Set.Finite.image u x.property)
    refine mem_iUnion.mpr ⟨max m x.property.toFinset.card, ?_, ?_⟩
    · intro i
      by_cases hi : x.val i = e i
      · exact Or.inl hi
      exact Or.inr ((hm _ ⟨i, hi, rfl⟩).trans (le_max_left _ _))
    · intro F hF
      refine le_trans (Finset.card_le_card ?_) (le_max_right _ _)
      exact fun i hi => x.property.mem_toFinset.mpr (hF i hi)

end TopologyByExample.OpenProblems.Solutions.TbeOp0311

end
end _Consolidated_002

-- Source: TbeOp0434/Cover.lean
section _Consolidated_003

/-!
# Tightness bound across a homeomorphism of function spaces

Let `X` and `Y` be compact Hausdorff spaces and `h : C_p(X) ≃ₜ C_p(Y)`. For `n m : ℕ` let
`G n m ⊆ Xⁿ × Y` be the set of pairs `(v, y)` such that `|h f y - h 0 y| ≤ 1/2` for every `f`
with `|f (v i)| < 1/(m+1)` for all `i`. Each `G n m` is closed; by openness of `h` its fibres over
`Xⁿ` are finite; by continuity of `h` the projections of the `G n m` to `Y` cover `Y`. With the
results on `κ`-closed sets, this gives `t(Y) ≤ κ` whenever `t(X) ≤ κ` and `κ` is infinite. This is
the compact case of Okunev's theorem that tightness of compact spaces is preserved by
`t`-equivalence.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0434

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- The zero function in `C_p(X)`. -/
def cpZero (X : Type u) [TopologicalSpace X] : CpSpace X :=
  ⟨fun _ => 0, continuous_const⟩

/-- Evaluation at a point is continuous on `C_p(X)`. -/
theorem continuous_cpEval (x : X) : Continuous fun f : CpSpace X => f.val x :=
  (continuous_apply x).comp continuous_subtypeVal

/-- A neighbourhood of `g` in `C_p(Y)` contains a basic neighbourhood determined by finitely many
points. -/
theorem exists_finite_of_mem_nhds {g : CpSpace Y} {S : Set (CpSpace Y)} (hS : S ∈ 𝓝 g) :
    ∃ I : Set Y, I.Finite ∧ ∃ t : Y → Set ℝ, (∀ y, t y ∈ 𝓝 (g.val y)) ∧
      ∀ g' : CpSpace Y, (∀ y ∈ I, g'.val y ∈ t y) → g' ∈ S := by
  obtain ⟨u, hu, hsub⟩ := (mem_nhds_induced (fun g : CpSpace Y => g.val) g S).1 hS
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, t, ht, hIt⟩ := hu
  exact ⟨I, hI, t, ht, fun g' hg' => hsub (hIt hg')⟩

/-- The closed sets `G n m ⊆ Xⁿ × Y` attached to a homeomorphism `h : C_p(X) ≃ₜ C_p(Y)`. -/
def graphSet (h : CpSpace X ≃ₜ CpSpace Y) (n m : ℕ) : Set ((Fin n → X) × Y) :=
  {q | ∀ f : CpSpace X, (∀ i, |f.val (q.fst i)| < 1 / ((m : ℝ) + 1)) →
      |(h f).val q.snd - (h (cpZero X)).val q.snd| ≤ 1 / 2}

/-- Each set `G n m` is closed in `Xⁿ × Y`. -/
theorem isClosed_graphSet (h : CpSpace X ≃ₜ CpSpace Y) (n m : ℕ) : IsClosed (graphSet h n m) := by
  have heq : graphSet h n m = ⋂ f : CpSpace X,
      ({q : (Fin n → X) × Y | ∀ i, |f.val (q.fst i)| < 1 / ((m : ℝ) + 1)}ᶜ ∪
        {q | |(h f).val q.snd - (h (cpZero X)).val q.snd| ≤ 1 / 2}) := by
    ext q
    simp only [graphSet, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, imp_iff_not_or]
  rw [heq]
  refine isClosed_iInter fun f => IsClosed.union ?_ ?_
  · refine IsOpen.isClosed_compl ?_
    simp only [ofPred_forall]
    exact isOpen_iInter_of_finite fun i => isOpen_lt
      (continuous_abs.comp (f.property.comp ((continuous_apply i).comp continuous_fst)))
      continuous_const
  · exact isClosed_le (continuous_abs.comp
      (((h f).property.comp continuous_snd).sub ((h (cpZero X)).property.comp continuous_snd)))
      continuous_const

/-- The fibres of `G n m` over `Xⁿ` are finite: openness of `h`. -/
theorem finite_fibre_graphSet [CompactSpace Y] [T2Space Y] (h : CpSpace X ≃ₜ CpSpace Y)
    (n m : ℕ) (v : Fin n → X) : {y | (v, y) ∈ graphSet h n m}.Finite := by
  set U : Set (CpSpace X) := {f | ∀ i, |f.val (v i)| < 1 / ((m : ℝ) + 1)} with hUdef
  have hU : IsOpen U := by
    simp only [hUdef, ofPred_forall]
    exact isOpen_iInter_of_finite fun i =>
      isOpen_lt (continuous_abs.comp (continuous_cpEval (v i))) continuous_const
  have h0U : cpZero X ∈ U := fun i => by
    simp only [cpZero, abs_zero]
    positivity
  have hnhds : h '' U ∈ 𝓝 (h (cpZero X)) := (h.isOpenMap U hU).mem_nhds ⟨_, h0U, rfl⟩
  obtain ⟨I, hI, t, ht, hsub⟩ := exists_finite_of_mem_nhds hnhds
  refine hI.subset fun y hy => ?_
  by_contra hyI
  obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed hI.isClosed
    isClosed_singleton (disjoint_singleton_right.2 hyI)
  set g : CpSpace Y := ⟨fun z => (h (cpZero X)).val z + φ z,
    (h (cpZero X)).property.add φ.continuous⟩
  have hg : g ∈ h '' U := hsub g fun z hz => by
    simpa [g, hφ0 hz] using mem_of_mem_nhds (ht z)
  obtain ⟨f, hfU, hfg⟩ := hg
  have hle := hy f hfU
  rw [hfg] at hle
  simp [g, hφ1 (mem_singleton y)] at hle
  norm_num at hle

/-- The projections of the sets `G n m` cover `Y`: continuity of `h`. -/
theorem exists_mem_graphSet (h : CpSpace X ≃ₜ CpSpace Y) (y : Y) :
    ∃ n m : ℕ, ∃ v : Fin n → X, (v, y) ∈ graphSet h n m := by
  set Φ : CpSpace X → ℝ := fun f => (h f).val y with hΦ
  have hΦc : Continuous Φ := (continuous_cpEval y).comp h.continuous
  have hS : Φ ⁻¹' Metric.ball (Φ (cpZero X)) (1 / 2) ∈ 𝓝 (cpZero X) :=
    hΦc.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds _ (by norm_num))
  obtain ⟨I, hI, t, ht, hsub⟩ := exists_finite_of_mem_nhds hS
  have hT : (⋂ x ∈ I, t x) ∈ 𝓝 (0 : ℝ) := (biInter_mem hI).2 fun x _ => ht x
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hT
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
  refine ⟨hI.toFinset.card, m, fun i => (hI.toFinset.equivFin.symm i : X), ?_⟩
  intro f hf
  have hfS : f ∈ Φ ⁻¹' Metric.ball (Φ (cpZero X)) (1 / 2) := hsub f fun x hx => by
    have hx' : x ∈ hI.toFinset := hI.mem_toFinset.2 hx
    have hfx := hf (hI.toFinset.equivFin ⟨x, hx'⟩)
    simp only [Equiv.symm_apply_apply] at hfx
    have hmem : f.val x ∈ Metric.ball (0 : ℝ) ε := by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero]
      exact hfx.trans hm
    exact mem_iInter₂.1 (hball hmem) x hx
  rw [mem_preimage, Metric.mem_ball, Real.dist_eq] at hfS
  exact hfS.le

/-- A `κ`-closed subset of `Y` meets the projection of each `G n m` in a closed set. -/
theorem isClosed_inter_image_graphSet {κ : Cardinal.{u}} [CompactSpace X] [T2Space X]
    [CompactSpace Y] [T2Space Y] (hX : KClosedClosed κ X) (h : CpSpace X ≃ₜ CpSpace Y)
    (n m : ℕ) {A : Set Y} (hA : IsKClosed κ A) :
    IsClosed (A ∩ Prod.snd '' graphSet h n m) := by
  set G := graphSet h n m
  have : CompactSpace G := isCompact_iff_compactSpace.1 (isClosed_graphSet h n m).isCompact
  have hp : Continuous fun g : G => g.val.fst := continuous_fst.comp continuous_subtypeVal
  have hq : Continuous fun g : G => g.val.snd := continuous_snd.comp continuous_subtypeVal
  have hG : KClosedClosed κ G := by
    refine kClosedClosed_of_isClosedMap hp hp.isClosedMap (kClosedClosed_pi_fin hX n)
      fun B _ w => ?_
    have hfin : {g : G | g.val.fst = w}.Finite := by
      refine Set.Finite.of_finite_image (f := fun g : G => g.val.snd)
        ((finite_fibre_graphSet h n m w).subset ?_) ?_
      · rintro _ ⟨g, hg, rfl⟩
        simp only [mem_ofPred_eq] at hg ⊢
        rw [← hg]
        exact g.property
      · intro g₁ hg₁ g₂ hg₂ heq
        exact Subtype.ext (Prod.ext (hg₁.trans hg₂.symm) heq)
    exact (hfin.subset inter_subset_right).isClosed
  have hcl : IsClosed ((fun g : G => g.val.snd) '' ((fun g : G => g.val.snd) ⁻¹' A)) :=
    ((hG _ (hA.preimage hq)).isCompact.image hq).isClosed
  convert hcl using 1
  ext y
  constructor
  · rintro ⟨hyA, ⟨q, hq, rfl⟩⟩
    exact ⟨⟨q, hq⟩, hyA, rfl⟩
  · rintro ⟨g, hgA, rfl⟩
    exact ⟨hgA, g.val, g.property, rfl⟩

/-- In a compact regular space covered by countably many sets each meeting every `κ`-closed set in
a closed set, every `κ`-closed set is closed (`κ` infinite). -/
theorem kClosedClosed_of_cover {κ : Cardinal.{u}} [CompactSpace Y] [RegularSpace Y]
    (hκ : ℵ₀ ≤ κ) (P : ℕ → Set Y) (hP : ∀ y, ∃ k, y ∈ P k)
    (hAP : ∀ A : Set Y, IsKClosed κ A → ∀ k, IsClosed (A ∩ P k)) : KClosedClosed κ Y := by
  intro A hA
  refine closure_subset_iff_isClosed.1 fun y hy => ?_
  by_contra hyA
  have hV : ∀ k, ∃ V ∈ 𝓝 y, IsClosed V ∧ V ⊆ (A ∩ P k)ᶜ := fun k =>
    exists_mem_nhds_isClosed_subset ((hAP A hA k).isOpen_compl.mem_nhds fun h => hyA h.1)
  choose V hVy hVc hVsub using hV
  have ha : ∀ N, ∃ a ∈ A, ∀ k < N, a ∈ V k := fun N => by
    have hW : (⋂ k ∈ Finset.range N, V k) ∈ 𝓝 y :=
      (biInter_finset_mem (Finset.range N)).2 fun k _ => hVy k
    obtain ⟨a, ha1, ha2⟩ := mem_closure_iff_nhds.1 hy _ hW
    exact ⟨a, ha2, fun k hk => mem_iInter₂.1 ha1 k (Finset.mem_range.2 hk)⟩
  choose a haA haV using ha
  obtain ⟨z, -, hz⟩ := isCompact_univ.exists_mapClusterPt (f := atTop) (u := a)
    (by simp)
  have hzA : z ∈ A := by
    have hcount : #(range a) ≤ κ := (mk_le_aleph0_iff.2 (countable_range a).to_subtype).trans hκ
    refine hA _ (range_subset_iff.2 haA) hcount
      (isClosed_closure.mem_of_mapClusterPt hz (Eventually.of_forall fun N =>
        subset_closure (mem_range_self N)))
  obtain ⟨k, hk⟩ := hP z
  have hzV : z ∈ V k := (hVc k).mem_of_mapClusterPt hz
    (eventually_atTop.2 ⟨k + 1, fun N hN => haV N k (by omega)⟩)
  exact hVsub k hzV ⟨hzA, hk⟩

/-- **Okunev's inequality, compact case.** If `X` and `Y` are compact Hausdorff spaces with
homeomorphic `C_p`-spaces, `κ` is infinite and `t(X) ≤ κ`, then `t(Y) ≤ κ`. -/
theorem topTightness_le_of_homeomorph {κ : Cardinal.{u}} [CompactSpace X] [T2Space X]
    [CompactSpace Y] [T2Space Y] (h : CpSpace X ≃ₜ CpSpace Y) (hκ : ℵ₀ ≤ κ)
    (hX : topTightness X ≤ κ) : topTightness Y ≤ κ := by
  refine topTightness_le_of_kClosedClosed hκ (kClosedClosed_of_cover hκ
    (fun k => Prod.snd '' graphSet h (Nat.unpair k).1 (Nat.unpair k).2) (fun y => ?_)
    fun A hA k => isClosed_inter_image_graphSet (kClosedClosed_of_topTightness_le hX) h _ _ hA)
  obtain ⟨n, m, v, hv⟩ := exists_mem_graphSet h y
  refine ⟨Nat.pair n m, ?_⟩
  rw [Nat.unpair_pair]
  exact ⟨(v, y), hv, rfl⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0434

end
end _Consolidated_003

-- Source: TbeOp4634/CardinalFunctions.lean
section _Consolidated_004

/-!
# Countable tightness and countable character as cardinal-function bounds

The open-problem catalogue states tightness and character conditions through the cardinal
functions `topTightness` and `topCharacter`, while the library's spaces record them through the
classes `CountablyTightSpace` and `FirstCountableTopology`. This file proves that the two
formulations agree at `ℵ₀`.

## Main statements

* `topTightness_le_aleph0_iff`: `t(X) ≤ ℵ₀` exactly when `X` is countably tight.
* `topCharacterAt_le_aleph0_iff`: `χ(x, X) ≤ ℵ₀` exactly when the neighbourhood filter of `x`
  is countably generated.
* `topCharacter_le_aleph0_iff`: `χ(X) ≤ ℵ₀` exactly when `X` is first countable.
* `aleph0_lt_topCharacter_iff`: `ℵ₀ < χ(X)` exactly when `X` is not first countable.

No nonemptiness assumption is needed: the character of the empty space is `0`, and the empty
space is first countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal Topology Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4634

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The tightness of a space is at most `ℵ₀` exactly when the space is countably tight. -/
theorem topTightness_le_aleph0_iff : topTightness X ≤ ℵ₀ ↔ CountablyTightSpace X := by
  rw [TbeOp0434.topTightness_le_iff]
  constructor
  · intro h
    refine ⟨fun A x hx => ?_⟩
    obtain ⟨B, hBA, hB, hxB⟩ := h A x hx
    exact ⟨B, hBA, le_aleph0_iff_set_countable.1 hB, hxB⟩
  · intro h A x hx
    obtain ⟨B, hBA, hB, hxB⟩ := h.out A x hx
    exact ⟨B, hBA, le_aleph0_iff_set_countable.2 hB, hxB⟩

/-- The character of a space at a point is at most `ℵ₀` exactly when the neighbourhood filter
of that point is countably generated. -/
theorem topCharacterAt_le_aleph0_iff {x : X} :
    topCharacterAt X x ≤ ℵ₀ ↔ (𝓝 x).IsCountablyGenerated := by
  set S := {κ : Cardinal.{u} | ∃ ℬ : Set (Set X),
    (∀ U ∈ ℬ, IsOpen U ∧ x ∈ U) ∧
    (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ, V ⊆ U) ∧ #ℬ = κ}
  have hS : S.Nonempty :=
    ⟨_, {U | IsOpen U ∧ x ∈ U}, fun _ hU => hU, fun U hU hxU => ⟨U, ⟨hU, hxU⟩, subset_rfl⟩, rfl⟩
  constructor
  · intro hle
    obtain ⟨ℬ, hℬ, hbase, hcard⟩ := csInf_mem hS
    have hcount : ℬ.Countable :=
      le_aleph0_iff_set_countable.1 (hcard.trans_le hle)
    have hbasis : (𝓝 x).HasBasis (· ∈ ℬ) id :=
      (nhds_basis_opens x).to_hasBasis
        (fun U ⟨hxU, hU⟩ => hbase U hU hxU)
        (fun V hV => ⟨V, ⟨(hℬ V hV).2, (hℬ V hV).1⟩, subset_rfl⟩)
    exact (HasCountableBasis.mk hbasis hcount).isCountablyGenerated
  · intro _
    obtain ⟨u, hu, hanti⟩ := (nhds_basis_opens x).exists_antitone_subbasis
    have hmem : #(range u) ∈ S := by
      refine ⟨range u, ?_, ?_, rfl⟩
      · rintro _ ⟨n, rfl⟩
        exact ⟨(hu n).2, (hu n).1⟩
      · intro U hU hxU
        obtain ⟨n, -, hn⟩ := hanti.toHasBasis.mem_iff.1 (hU.mem_nhds hxU)
        exact ⟨u n, mem_range_self n, hn⟩
    exact (csInf_le' hmem).trans (le_aleph0_iff_set_countable.2 (countable_range u))

/-- The character of a space is at most `ℵ₀` exactly when the space is first countable. -/
theorem topCharacter_le_aleph0_iff : topCharacter X ≤ ℵ₀ ↔ FirstCountableTopology X := by
  rw [topCharacter, ciSup_le_iff' bddAbove_of_small]
  simp only [topCharacterAt_le_aleph0_iff]
  exact ⟨fun h => ⟨h⟩, fun h => h.nhds_generated_countable⟩

/-- The character of a space is uncountable exactly when the space is not first countable. -/
theorem aleph0_lt_topCharacter_iff : ℵ₀ < topCharacter X ↔ ¬ FirstCountableTopology X := by
  rw [← topCharacter_le_aleph0_iff, not_le]

end TopologyByExample.OpenProblems.Solutions.TbeOp4634

end
end _Consolidated_004

-- Source: TbeOp0508/Cube.lean
section _Consolidated_005

/-!
# Fixed points from controlled extensions on faces

Associate a coordinate to each member of a finite open cover. Shrinking the cover
gives a map to the upper surface of the cube, with each positive coordinate
witnessing membership. Fill the faces one dimension at a time to give an approximate
left inverse. The upper surface is a retract of the cube, so Brouwer gives
approximate fixed points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0508

variable {ι Y : Type}

private theorem continuousOn_finset {X : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (u : ι → Set X) (s : Finset ι) (hc : ∀ i ∈ s, IsClosed (u i))
    (hf : ∀ i ∈ s, ContinuousOn f (u i)) : ContinuousOn f (⋃ i ∈ s, u i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp
  | @insert i s _ ih =>
    simp only [Finset.mem_insert, forall_eq_or_imp] at hc hf
    rw [Finset.set_biUnion_insert]
    exact hf.1.union_of_isClosed (ih hc.2 hf.2) hc.1 (isClosed_biUnion_finset hc.2)

private theorem rim_union [DecidableEq ι] (s : Finset ι) :
    rim s = ⋃ i ∈ s, face (s.erase i) := by
  ext x
  constructor
  · rintro ⟨⟨hx, j, hj, he⟩, i, hi, hz⟩
    have hn : j ≠ i := by
      rintro rfl
      exact zero_ne_one (hz.symm.trans he)
    refine mem_iUnion₂.mpr ⟨i, hi, ?_, j, Finset.mem_erase.mpr ⟨hn, hj⟩, he⟩
    intro l hl
    by_cases h : l = i
    · exact h.symm ▸ hz
    · exact hx _ fun h' ↦ hl (Finset.mem_erase.mpr ⟨h, h'⟩)
  · intro h
    obtain ⟨i, hi, hx, j, hj, he⟩ := mem_iUnion₂.mp h
    exact ⟨⟨fun l hl ↦ hx _ (fun hm ↦ hl (Finset.mem_of_mem_erase hm)), j,
      Finset.mem_of_mem_erase hj, he⟩, i, hi, hx i (Finset.notMem_erase _ _)⟩

private theorem retract [Fintype ι] [Nonempty ι] :
    ∃ r : (ι → I) → ι → I, Continuous r ∧ (∀ x, r x ∈ face Finset.univ) ∧
      EqOn r id (face Finset.univ) := by
  let m (x : ι → I) := Finset.univ.sup' Finset.univ_nonempty (fun i ↦ (x i).val)
  have hc : Continuous m := Continuous.finset_sup'_apply (f := fun i (x : ι → I) ↦ (x i).val)
    Finset.univ_nonempty (fun i _ ↦ (continuous_apply i).subtypeVal)
  have hle (x : ι → I) (i : ι) : (x i).val ≤ m x :=
    Finset.le_sup' (fun j ↦ (x j).val) (Finset.mem_univ i)
  have h1 (x : ι → I) : m x ≤ 1 :=
    Finset.sup'_le _ _ fun i _ ↦ (x i).property.2
  let r (x : ι → I) (i : ι) : I :=
    ⟨(x i).val + (1 - m x), add_nonneg (x i).property.1 (sub_nonneg.mpr (h1 x)),
      by linarith [hle x i]⟩
  refine ⟨r, continuous_pi fun i ↦ ?_, ?_, ?_⟩
  · exact ((continuous_apply i).subtypeVal.add (continuous_const.sub hc)).subtype_mk _
  · intro x
    obtain ⟨i, hi, he⟩ := Finset.exists_mem_eq_sup' (s := Finset.univ)
      Finset.univ_nonempty (fun j ↦ (x j).val)
    refine ⟨by simp, i, hi, Subtype.ext ?_⟩
    change (x i).val + (1 - m x) = 1
    change m x = (x i).val at he
    linarith
  · rintro x ⟨_, i, _, hi⟩
    have hm : m x = 1 := le_antisymm (h1 x) (by simpa [hi] using hle x i)
    refine funext fun j ↦ Subtype.ext ?_
    change (x j).val + (1 - m x) = (x j).val
    rw [hm, sub_self, add_zero]

variable [MetricSpace Y]

private theorem weights [Fintype ι] {U : ι → Set Y} (ho : ∀ i, IsOpen (U i))
    (hcov : ∀ y, ∃ i, y ∈ U i) :
    ∃ p : Y → ι → I, Continuous p ∧ (∀ y, p y ∈ face Finset.univ) ∧
      ∀ y i, p y i ≠ 0 → y ∈ U i := by
  obtain ⟨V, hv, hcl, hs⟩ := exists_subset_iUnion_closed_subset isClosed_univ ho
    (fun _ _ ↦ toFinite _) (fun y _ ↦ mem_iUnion.mpr (hcov y))
  choose q hq0 hq1 hq using fun i ↦ exists_continuous_zero_one_of_isClosed
    (ho i).isClosed_compl (hcl i) (disjoint_compl_left.mono_right (hs i))
  refine ⟨fun y i ↦ ⟨q i y, hq i y⟩, continuous_pi fun i ↦ (q i).continuous.subtype_mk _,
    ?_, ?_⟩
  · intro y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hv (mem_univ y))
    exact ⟨by simp, i, Finset.mem_univ _, Subtype.ext (hq1 i hi)⟩
  · exact fun y i hn ↦ by_contra fun h ↦ hn (Subtype.ext (hq0 i h))

/-- A face of size `k` controls distance to each point common to its cover members. -/
def Controlled (U : ι → Set Y) (r : ℕ → ℝ) (s : Finset ι) (f : (ι → I) → Y) : Prop :=
  ContinuousOn f (face s) ∧
    ∀ x ∈ face s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (f x) z ≤ r s.card

/-- A sufficient extension condition on the positive-dimensional faces. -/
def Fill (U : ι → Set Y) (r : ℕ → ℝ) : Prop :=
  ∀ s : Finset ι, 2 ≤ s.card → ∀ f : (ι → I) → Y, ContinuousOn f (rim s) →
    (∀ x ∈ rim s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (f x) z ≤ r (s.card - 1)) →
    ∃ g : (ι → I) → Y, ContinuousOn g (face s) ∧ EqOn g f (rim s) ∧
      ∀ x ∈ face s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (g x) z ≤ r s.card

private theorem step {U : ι → Set Y} {r : ℕ → ℝ}
    (hv : ∀ i, ∃ y, ∀ z ∈ U i, dist y z ≤ r 1) (he : Fill U r)
    {k : ℕ} {f : (ι → I) → Y} (hf : ∀ s : Finset ι, s.card ≤ k → Controlled U r s f)
    (s : Finset ι) (hs : s.card ≤ k + 1) :
    ∃ g : (ι → I) → Y, Controlled U r s g ∧
      ∀ t : Finset ι, t.card ≤ k + 1 → s ≠ t → EqOn g f (face s ∩ face t) := by
  classical
  by_cases h : s.card ≤ k
  · exact ⟨f, hf s h, fun _ _ _ ↦ eqOn_refl _ _⟩
  have hcard : s.card = k + 1 := by omega
  have overlap (t : Finset ι) (ht : t.card ≤ k + 1) (hne : s ≠ t) :
      face s ∩ face t ⊆ rim s := by
    intro x hx
    refine ⟨hx.1, ?_⟩
    by_contra hn
    exact hne (Finset.eq_of_subset_of_card_le
      (fun i hi ↦ by_contra fun hni ↦ hn ⟨i, hi, hx.2.1 i hni⟩) (hcard.symm ▸ ht))
  by_cases h1 : s.card = 1
  · obtain ⟨i, rfl⟩ := Finset.card_eq_one.mp h1
    obtain ⟨y, hy⟩ := hv i
    refine ⟨fun _ ↦ y, ⟨continuousOn_const, fun _ _ z hz ↦ ?_⟩, ?_⟩
    · exact h1.symm ▸ hy z (hz _ (Finset.mem_singleton_self i))
    · intro t ht hne x hx
      obtain ⟨⟨_, j, hj, hj1⟩, l, hl, hl0⟩ := overlap t ht hne hx
      rw [Finset.mem_singleton.mp hj] at hj1
      rw [Finset.mem_singleton.mp hl] at hl0
      exact (zero_ne_one (hl0.symm.trans hj1)).elim
  have herase (i) (hi : i ∈ s) : (s.erase i).card ≤ k := by
    rw [Finset.card_erase_of_mem hi, hcard, Nat.add_sub_cancel]
  have hc : ContinuousOn f (rim s) := by
    rw [rim_union]
    exact continuousOn_finset _ _ (fun _ _ ↦ isClosed_face _)
      (fun i hi ↦ (hf _ (herase i hi)).1)
  have hb : ∀ x ∈ rim s, ∀ z, (∀ i ∈ s, z ∈ U i) → dist (f x) z ≤ r (s.card - 1) := by
    rw [rim_union]
    intro x hx z hz
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    rw [← Finset.card_erase_of_mem hi]
    exact (hf _ (herase i hi)).2 x hxi z fun j hj ↦ hz j (Finset.mem_of_mem_erase hj)
  obtain ⟨g, hg, hgf, hctrl⟩ := he s (by omega) f hc hb
  exact ⟨g, ⟨hg, hctrl⟩, fun t ht hne ↦ hgf.mono (overlap t ht hne)⟩

private theorem extend_all [Nonempty Y] {U : ι → Set Y} {r : ℕ → ℝ}
    (hv : ∀ i, ∃ y, ∀ z ∈ U i, dist y z ≤ r 1) (he : Fill U r) (k : ℕ) :
    ∃ f : (ι → I) → Y, ∀ s : Finset ι, s.card ≤ k → Controlled U r s f := by
  classical
  induction k with
  | zero =>
    refine ⟨fun _ ↦ Classical.arbitrary Y, fun s hs ↦ ?_⟩
    have heq := Finset.card_eq_zero.mp (Nat.eq_zero_of_le_zero hs)
    subst s
    simp [Controlled, face]
  | succ k ih =>
    obtain ⟨f, hf⟩ := ih
    choose g hg ho using step hv he hf
    let Q (x : ι → I) := ∃ s : Finset ι, s.card ≤ k + 1 ∧ x ∈ face s
    let q (x : ι → I) := if h : Q x then g h.choose h.choose_spec.1 x else f x
    refine ⟨q, fun s hs ↦ ?_⟩
    have eq : EqOn q (g s hs) (face s) := by
      intro x hx
      have h : Q x := ⟨s, hs, hx⟩
      simp only [q, dite_eq_left h]
      by_cases heq : h.choose = s
      · exact congrArg (fun a : {t : Finset ι // t.card ≤ k + 1} ↦ g a.val a.property x)
          (show (⟨h.choose, h.choose_spec.1⟩ : {t : Finset ι // t.card ≤ k + 1}) =
            ⟨s, hs⟩ from Subtype.ext heq)
      · exact (ho _ h.choose_spec.1 s hs heq ⟨h.choose_spec.2, hx⟩).trans
          (ho _ hs _ h.choose_spec.1 (Ne.symm heq) ⟨hx, h.choose_spec.2⟩).symm
    refine ⟨(hg s hs).1.congr eq, fun x hx z hz ↦ ?_⟩
    rw [eq hx]
    exact (hg s hs).2 x hx z hz

/-- Compact metric spaces admitting arbitrarily accurate controlled extensions
on the faces associated to finite open covers have the fixed-point property. -/
theorem fixedPoint_of_faces [CompactSpace Y] [Nonempty Y]
    (h : ∀ ε : ℝ, 0 < ε → ∃ (ι : Type) (_ : Finite ι) (U : ι → Set Y) (r : ℕ → ℝ),
      (∀ i, IsOpen (U i)) ∧ (∀ y, ∃ i, y ∈ U i) ∧ (∀ k, r k ≤ ε) ∧
      (∀ i, ∃ y, ∀ z ∈ U i, dist y z ≤ r 1) ∧ Fill U r) :
    HasFixedPointProperty Y := by
  classical
  intro f hf
  apply fixedPoint_of_approx hf
  intro ε hε
  obtain ⟨ι, hi, U, r, ho, hcov, hr, hv, he⟩ := h ε hε
  let : Fintype ι := Fintype.ofFinite ι
  let : Nonempty ι := (hcov (Classical.arbitrary Y)).nonempty
  obtain ⟨p, hp, htop, hsupp⟩ := weights ho hcov
  obtain ⟨q, hq⟩ := extend_all hv he (Fintype.card ι)
  obtain ⟨R, hR, hRtop, hRid⟩ := retract (ι := ι)
  have hqR := (hq Finset.univ (Finset.card_le_univ _)).1.comp_continuous hR hRtop
  have hb : HasFixedPointProperty (ι → I) :=
    fixedPoint_of_homeomorph (Homeomorph.piCongrLeft (Y := fun _ ↦ I) (Fintype.equivFin ι))
      (PolishSpaces.fixedPointProperty_fin_unitInterval _).out
  obtain ⟨x, hx⟩ := hb (p ∘ f ∘ (q ∘ R)) (hp.comp (hf.comp hqR))
  let y := q (R x)
  change p (f y) = x at hx
  have heq : y = q (p (f y)) := by
    change q (R x) = _
    rw [← hx]
    exact congrArg q (hRid (htop _))
  let s := Finset.univ.filter (fun i ↦ p (f y) i ≠ 0)
  have hs : p (f y) ∈ face s := by
    obtain ⟨i, hi, h1⟩ := (htop (f y)).2
    exact ⟨fun j hj ↦ by_contra fun hn ↦ hj (Finset.mem_filter.mpr ⟨Finset.mem_univ j, hn⟩),
      i, Finset.mem_filter.mpr ⟨hi, h1 ▸ one_ne_zero⟩, h1⟩
  refine ⟨y, ?_⟩
  nth_rw 1 [heq]
  exact ((hq s (Finset.card_le_univ s)).2 _ hs _ fun i hi ↦
    hsupp _ _ (Finset.mem_filter.mp hi).2).trans (hr _)

end TopologyByExample.OpenProblems.Solutions.TbeOp0508

end
end _Consolidated_005

-- Source: TbeOp0906/Universal.lean
section _Consolidated_006

/-!
# The universal tournament on `ℕ` and linear orders

A tournament `T` on `ℕ` is *universal on* `M ⊆ ℕ` (`Univ T M`) if for any two disjoint finite
subsets `F`, `G` of `M` there is a further element `n` of `M` chosen over by every element of
`F` and choosing every element of `G`. The tournament `tau` (for `j < k`, `k` is chosen from
`{j, k}` exactly when bit `j` of `k` is set) is universal on `ℕ`.

The main result, `exists_pair`, says that for a tournament universal on `ℕ` and any strict
linear order `r` on `ℕ`, there are disjoint infinite sets `K₀`, `K₁` with every element of `K₁`
chosen over every element of `K₀`, each almost aligned with every point, and such that every
element of `K₀ ∪ K₁` has only finitely many `r`-predecessors (or only finitely many
`r`-successors) in `K₀ ∪ K₁`. This is a version of Proposition 2.4 and Lemma 2.6 of Hrušák and
Martínez-Ruiz (*Selections and weak orderability*, Fund. Math. 203, 2009).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0906

open TopologyByExample.OpenProblems.Solutions.TbeOp0906.PsiSpace

/-- The universal tournament: for `j < k`, `k` is chosen from `{j, k}` iff bit `j` of `k` is
set. -/
def tau (j k : ℕ) : Prop :=
  (j < k ∧ j ∈ k.bitIndices) ∨ (k < j ∧ k ∉ j.bitIndices)

theorem isTournament_tau : IsTournament tau := by
  intro j k hjk
  rcases lt_or_gt_of_ne hjk with h | h
  · simp [tau, h, h.not_gt]
  · simp [tau, h, h.not_gt]

/-- `T` is universal on `M`: the extension property of the random tournament, inside `M`. -/
def Univ (T : ℕ → ℕ → Prop) (M : Set ℕ) : Prop :=
  ∀ F G : Finset ℕ, (F : Set ℕ) ⊆ M → (G : Set ℕ) ⊆ M → Disjoint F G →
    ∃ n ∈ M, n ∉ F ∧ n ∉ G ∧ (∀ a ∈ F, T a n) ∧ ∀ b ∈ G, T n b

theorem univ_tau : Univ tau univ := by
  classical
  intro F G _ _ hFG
  set N := (F ∪ G).sup id + 1 with hN
  have hlt : ∀ x ∈ F ∪ G, x < N := fun x hx =>
    Nat.lt_succ_of_le (Finset.le_sup (f := id) hx)
  set s : Finset ℕ := insert N F
  set n := ∑ i ∈ s, 2 ^ i
  have hmem : ∀ i, i ∈ n.bitIndices ↔ i ∈ s := fun i => by
    rw [← List.mem_toFinset, Finset.toFinset_bitIndices_sum_two_pow]
  have hNn : N < n := lt_of_lt_of_le (Nat.lt_two_pow_self)
    (Nat.two_pow_le_of_mem_bitIndices ((hmem N).mpr (Finset.mem_insert_self _ _)))
  have hxn : ∀ x ∈ F ∪ G, x < n := fun x hx => (hlt x hx).trans hNn
  refine ⟨n, mem_univ _, fun h => ?_, fun h => ?_, fun a ha => ?_, fun b hb => ?_⟩
  · exact (hxn n (Finset.mem_union_left _ h)).false
  · exact (hxn n (Finset.mem_union_right _ h)).false
  · exact Or.inl ⟨hxn a (Finset.mem_union_left _ ha),
      (hmem a).mpr (Finset.mem_insert_of_mem ha)⟩
  · refine Or.inr ⟨hxn b (Finset.mem_union_right _ hb), fun h => ?_⟩
    rcases Finset.mem_insert.mp ((hmem b).mp h) with h' | h'
    · exact (hlt b (Finset.mem_union_right _ hb)).ne h'
    · exact Finset.disjoint_left.mp hFG h' hb

variable {T : ℕ → ℕ → Prop}

/-- One of the two pieces of a partition of a universal set is universal. -/
theorem Univ.split {M : Set ℕ} (hM : Univ T M) (p : ℕ → Prop) :
    ∃ M₁ ⊆ M, Univ T M₁ ∧ ((∀ m ∈ M₁, p m) ∨ (∀ m ∈ M₁, ¬ p m)) := by
  classical
  by_cases hP : Univ T {m ∈ M | p m}
  · exact ⟨_, sep_subset _ _, hP, Or.inl fun m hm => hm.2⟩
  refine ⟨{m ∈ M | ¬ p m}, sep_subset _ _, ?_, Or.inr fun m hm => hm.2⟩
  intro F₁ G₁ hF₁ hG₁ hFG₁
  by_contra hno₁
  apply hP
  intro F₀ G₀ hF₀ hG₀ hFG₀
  by_contra hno₀
  have hdisj : Disjoint (F₀ ∪ F₁) (G₀ ∪ G₁) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    rcases Finset.mem_union.mp ha with ha | ha <;> rcases Finset.mem_union.mp hb with hb | hb
    · exact Finset.disjoint_left.mp hFG₀ ha hb
    · exact (hG₁ hb).2 (hF₀ ha).2
    · exact (hF₁ ha).2 (hG₀ hb).2
    · exact Finset.disjoint_left.mp hFG₁ ha hb
  have hsub : ∀ {A B : Finset ℕ}, (A : Set ℕ) ⊆ {m ∈ M | p m} →
      (B : Set ℕ) ⊆ {m ∈ M | ¬ p m} → ((A ∪ B : Finset ℕ) : Set ℕ) ⊆ M := by
    intro A B hA hB x hx
    rcases Finset.mem_union.mp hx with hx | hx
    · exact (hA hx).1
    · exact (hB hx).1
  obtain ⟨n, hnM, hnF, hnG, hFn, hnGb⟩ :=
    hM (F₀ ∪ F₁) (G₀ ∪ G₁) (hsub hF₀ hF₁) (hsub hG₀ hG₁) hdisj
  simp only [Finset.mem_union, not_or] at hnF hnG
  by_cases hpn : p n
  · exact hno₀ ⟨n, ⟨hnM, hpn⟩, hnF.1, hnG.1, fun a ha => hFn a (Finset.mem_union_left _ ha),
      fun b hb => hnGb b (Finset.mem_union_left _ hb)⟩
  · exact hno₁ ⟨n, ⟨hnM, hpn⟩, hnF.2, hnG.2, fun a ha => hFn a (Finset.mem_union_right _ ha),
      fun b hb => hnGb b (Finset.mem_union_right _ hb)⟩

/-- The elements of a universal set lying between `x` and `y` form a universal set. -/
theorem Univ.between {M : Set ℕ} (hM : Univ T M) {x y : ℕ} (hx : x ∈ M) (hy : y ∈ M)
    (hxy : x ≠ y) : Univ T {m ∈ M | m ≠ x ∧ m ≠ y ∧ T x m ∧ T m y} := by
  classical
  intro F G hF hG hFG
  have hdisj : Disjoint (insert x F) (insert y G) := by
    rw [Finset.disjoint_left]
    intro a ha hb
    rcases Finset.mem_insert.mp ha with rfl | ha <;> rcases Finset.mem_insert.mp hb with hb | hb
    · exact hxy hb
    · exact (hG hb).2.1 rfl
    · exact (hF ha).2.2.1 hb
    · exact Finset.disjoint_left.mp hFG ha hb
  have hsub : ∀ {z : ℕ} {A : Finset ℕ}, z ∈ M →
      (A : Set ℕ) ⊆ {m ∈ M | m ≠ x ∧ m ≠ y ∧ T x m ∧ T m y} → ((insert z A : Finset ℕ) :
        Set ℕ) ⊆ M := by
    intro z A hz hA w hw
    rcases Finset.mem_insert.mp hw with rfl | hw
    · exact hz
    · exact (hA hw).1
  obtain ⟨n, hnM, hnF, hnG, hFn, hnGb⟩ := hM _ _ (hsub hx hF) (hsub hy hG) hdisj
  simp only [Finset.mem_insert, not_or] at hnF hnG
  exact ⟨n, ⟨hnM, hnF.1, hnG.1, hFn x (Finset.mem_insert_self _ _),
      hnGb y (Finset.mem_insert_self _ _)⟩, hnF.2, hnG.2,
    fun a ha => hFn a (Finset.mem_insert_of_mem ha),
    fun b hb => hnGb b (Finset.mem_insert_of_mem hb)⟩

/-- A universal set contains a chosen pair in increasing position for any strict linear order
(from a 3-cycle). -/
theorem Univ.exists_up {M : Set ℕ} (hM : Univ T M) {r : ℕ → ℕ → Prop}
    (hr : IsStrictLinear r) : ∃ x ∈ M, ∃ y ∈ M, x ≠ y ∧ T x y ∧ r x y := by
  classical
  obtain ⟨a, ha, -, -, -, -⟩ := hM ∅ ∅ (by simp) (by simp) (by simp)
  obtain ⟨b, hb, hba, -, hab, -⟩ := hM {a} ∅ (by simpa using ha) (by simp) (by simp)
  simp only [Finset.mem_singleton, forall_eq] at hba hab
  obtain ⟨c, hc, hcb, hca, hbc, hca'⟩ := hM {b} {a} (by simpa using hb) (by simpa using ha)
    (by simpa using hba)
  simp only [Finset.mem_singleton, forall_eq] at hcb hca hbc hca'
  by_contra hno
  have h1 : ¬ r a b := fun h => hno ⟨a, ha, b, hb, Ne.symm hba, hab, h⟩
  have h2 : ¬ r b c := fun h => hno ⟨b, hb, c, hc, Ne.symm hcb, hbc, h⟩
  have h3 : ¬ r c a := fun h => hno ⟨c, hc, a, ha, hca, hca', h⟩
  have h1' := (hr.total b a hba).resolve_right h1
  have h2' := (hr.total c b hcb).resolve_right h2
  have h3' := (hr.total a c (Ne.symm hca)).resolve_right h3
  exact hr.irrefl _ (hr.trans _ _ _ (hr.trans _ _ _ h3' h2') h1')

/-- What one step of the recursion produces. -/
structure StepSpec (T r : ℕ → ℕ → Prop) (n : ℕ) (M : Set ℕ) (x y : ℕ) (M' : Set ℕ) : Prop where
  /-- The new set is universal. -/
  univ : Univ T M'
  /-- The first chosen point lies in the old set. -/
  x_mem : x ∈ M
  /-- The second chosen point lies in the old set. -/
  y_mem : y ∈ M
  /-- The new set is contained in the old one. -/
  sub : M' ⊆ M
  /-- The chosen points are distinct. -/
  ne : x ≠ y
  /-- The first chosen point is not in the new set. -/
  x_nmem : x ∉ M'
  /-- The second chosen point is not in the new set. -/
  y_nmem : y ∉ M'
  /-- The second point is chosen over the first. -/
  xy : T x y
  /-- At even steps the points are in increasing `r`-order. -/
  even : Even n → r x y
  /-- At odd steps the points are in decreasing `r`-order. -/
  odd : ¬ Even n → r y x
  /-- Every point of the new set lies between the chosen points. -/
  between : ∀ m ∈ M', T x m ∧ T m y
  /-- The chosen points and the new set lie on one `r`-side of `n`. -/
  sideR : (∀ m ∈ insert x (insert y M'), r m n) ∨ (∀ m ∈ insert x (insert y M'), ¬ r m n)
  /-- The chosen points and the new set lie on one `T`-side of `n`. -/
  sideT : (∀ m ∈ insert x (insert y M'), T n m) ∨ (∀ m ∈ insert x (insert y M'), ¬ T n m)

theorem step {r : ℕ → ℕ → Prop} (hr : IsStrictLinear r) {M : Set ℕ} (hM : Univ T M) (n : ℕ) :
    ∃ p : ℕ × ℕ × Set ℕ, StepSpec T r n M p.1 p.2.1 p.2.2 := by
  classical
  obtain ⟨M₁, hM₁M, hM₁, hs₁⟩ := hM.split (fun m => r m n)
  obtain ⟨M₂, hM₂M₁, hM₂, hs₂⟩ := hM₁.split (fun m => T n m)
  have hpair : ∃ x ∈ M₂, ∃ y ∈ M₂, x ≠ y ∧ T x y ∧ (Even n → r x y) ∧ (¬ Even n → r y x) := by
    by_cases he : Even n
    · obtain ⟨x, hx, y, hy, hne, hT, hrxy⟩ := hM₂.exists_up hr
      exact ⟨x, hx, y, hy, hne, hT, fun _ => hrxy, fun h => absurd he h⟩
    · have hr' : IsStrictLinear fun a b => r b a :=
        ⟨hr.irrefl, fun a b c h1 h2 => hr.trans _ _ _ h2 h1,
          fun a b hab => (hr.total a b hab).symm⟩
      obtain ⟨x, hx, y, hy, hne, hT, hrxy⟩ := hM₂.exists_up hr'
      exact ⟨x, hx, y, hy, hne, hT, fun h => absurd h he, fun _ => hrxy⟩
  obtain ⟨x, hx, y, hy, hne, hTxy, hev, hod⟩ := hpair
  let M' := {m ∈ M₂ | m ≠ x ∧ m ≠ y ∧ T x m ∧ T m y}
  have hins : insert x (insert y M') ⊆ M₂ := by
    intro m hm
    rcases hm with rfl | rfl | hm
    · exact hx
    · exact hy
    · exact hm.1
  refine ⟨(x, y, M'), hM₂.between hx hy hne, hM₁M (hM₂M₁ hx), hM₁M (hM₂M₁ hy),
    fun m hm => hM₁M (hM₂M₁ hm.1), hne, fun h => h.2.1 rfl, fun h => h.2.2.1 rfl, hTxy, hev,
    hod, fun m hm => ⟨hm.2.2.2.1, hm.2.2.2.2⟩, ?_, ?_⟩
  · rcases hs₁ with h | h
    · exact Or.inl fun m hm => h m (hM₂M₁ (hins hm))
    · exact Or.inr fun m hm => h m (hM₂M₁ (hins hm))
  · rcases hs₂ with h | h
    · exact Or.inl fun m hm => h m (hins hm)
    · exact Or.inr fun m hm => h m (hins hm)

/-- The recursion: a nested sequence of universal sets with chosen pairs. -/
theorem exists_seq {r : ℕ → ℕ → Prop} (hr : IsStrictLinear r) (hU : Univ T univ) :
    ∃ (M : ℕ → Set ℕ) (x y : ℕ → ℕ), ∀ n, StepSpec T r n (M n) (x n) (y n) (M (n + 1)) := by
  have h : ∀ (n : ℕ) (M : {M : Set ℕ // Univ T M}),
      ∃ p : ℕ × ℕ × {M : Set ℕ // Univ T M}, StepSpec T r n M.val p.1 p.2.1 p.2.2.val := by
    intro n M
    obtain ⟨⟨x, y, M'⟩, hs⟩ := step hr M.property n
    exact ⟨(x, y, ⟨M', hs.univ⟩), hs⟩
  choose g hg using h
  let seq : ℕ → {M : Set ℕ // Univ T M} := fun n =>
    Nat.rec ⟨univ, hU⟩ (fun n M => (g n M).2.2) n
  exact ⟨fun n => (seq n).val, fun n => (g n (seq n)).1, fun n => (g n (seq n)).2.1,
    fun n => hg n (seq n)⟩

/-- Every point is almost aligned with `K`. -/
def Aligned (T : ℕ → ℕ → Prop) (K : Set ℕ) : Prop :=
  ∀ j, {k ∈ K | ¬ T j k}.Finite ∨ {k ∈ K | ¬ T k j}.Finite

theorem Aligned.mono {K K' : Set ℕ} (h : Aligned T K) (hK : K' ⊆ K) : Aligned T K' := by
  intro j
  rcases h j with h | h
  · exact Or.inl (h.subset fun k hk => ⟨hK hk.1, hk.2⟩)
  · exact Or.inr (h.subset fun k hk => ⟨hK hk.1, hk.2⟩)

section Seq

variable {r : ℕ → ℕ → Prop} {M : ℕ → Set ℕ} {x y : ℕ → ℕ}
  (hs : ∀ n, StepSpec T r n (M n) (x n) (y n) (M (n + 1)))
include hs

theorem seq_antitone : Antitone M :=
  antitone_nat_of_succ_le fun n => (hs n).sub

theorem seq_mem_of_lt {n k : ℕ} (h : n < k) : x k ∈ M (n + 1) ∧ y k ∈ M (n + 1) :=
  ⟨seq_antitone hs (Nat.succ_le_of_lt h) (hs k).x_mem,
    seq_antitone hs (Nat.succ_le_of_lt h) (hs k).y_mem⟩

theorem seq_x_ne_y (i j : ℕ) : x i ≠ y j := by
  rcases lt_trichotomy i j with h | rfl | h
  · intro he
    exact (hs i).x_nmem (he ▸ (seq_mem_of_lt hs h).2)
  · exact (hs i).ne
  · intro he
    exact (hs j).y_nmem (he ▸ (seq_mem_of_lt hs h).1)

theorem seq_x_injective : Function.Injective x := by
  intro i j he
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact (hs i).x_nmem (he ▸ (seq_mem_of_lt hs h).1)
  · exact (hs j).x_nmem (he.symm ▸ (seq_mem_of_lt hs h).1)

theorem seq_y_injective : Function.Injective y := by
  intro i j he
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · exact (hs i).y_nmem (he ▸ (seq_mem_of_lt hs h).2)
  · exact (hs j).y_nmem (he.symm ▸ (seq_mem_of_lt hs h).2)

theorem seq_dom (i j : ℕ) : T (x i) (y j) := by
  rcases lt_trichotomy i j with h | rfl | h
  · exact ((hs i).between _ (seq_mem_of_lt hs h).2).1
  · exact (hs i).xy
  · exact ((hs j).between _ (seq_mem_of_lt hs h).1).2

theorem seq_mem_ins {n k : ℕ} (h : n ≤ k) :
    x k ∈ insert (x n) (insert (y n) (M (n + 1))) ∧
      y k ∈ insert (x n) (insert (y n) (M (n + 1))) := by
  rcases h.eq_or_lt with rfl | h
  · exact ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩
  · exact ⟨Or.inr (Or.inr (seq_mem_of_lt hs h).1), Or.inr (Or.inr (seq_mem_of_lt hs h).2)⟩

theorem seq_sideR (n : ℕ) : (∀ k ≥ n, r (x k) n ∧ r (y k) n) ∨
    (∀ k ≥ n, ¬ r (x k) n ∧ ¬ r (y k) n) := by
  rcases (hs n).sideR with h | h
  · exact Or.inl fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩
  · exact Or.inr fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩

theorem seq_sideT (n : ℕ) : (∀ k ≥ n, T n (x k) ∧ T n (y k)) ∨
    (∀ k ≥ n, ¬ T n (x k) ∧ ¬ T n (y k)) := by
  rcases (hs n).sideT with h | h
  · exact Or.inl fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩
  · exact Or.inr fun k hk => ⟨h _ (seq_mem_ins hs hk).1, h _ (seq_mem_ins hs hk).2⟩

theorem seq_aligned (hT : IsTournament T) : Aligned T (range x) ∧ Aligned T (range y) := by
  have key : ∀ z : ℕ → ℕ, (∀ j, (∀ k ≥ j, T j (z k)) ∨ (∀ k ≥ j, ¬ T j (z k))) →
      Aligned T (range z) := by
    intro z hz j
    rcases hz j with h | h
    · refine Or.inl (((finite_Iio j).image z).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      refine ⟨k, ?_, rfl⟩
      by_contra hkj
      exact hk (h k (not_lt.mp hkj))
    · refine Or.inr ((((finite_Iio j).image z).insert j).subset ?_)
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      by_cases hzj : z k = j
      · exact Or.inl hzj
      · refine Or.inr ⟨k, ?_, rfl⟩
        by_contra hkj
        exact hk ((hT (z k) j hzj).mpr (h k (not_lt.mp hkj)))
  refine ⟨key x fun j => ?_, key y fun j => ?_⟩
  · rcases seq_sideT hs j with h | h
    · exact Or.inl fun k hk => (h k hk).1
    · exact Or.inr fun k hk => (h k hk).1
  · rcases seq_sideT hs j with h | h
    · exact Or.inl fun k hk => (h k hk).2
    · exact Or.inr fun k hk => (h k hk).2

end Seq

/-- Elements eventually below finitely many: the finite-predecessor bound from an eventual
bound. -/
theorem finite_of_eventually {x y : ℕ → ℕ} {p : ℕ → Prop} {W : Set ℕ}
    (hW : W ⊆ range x ∪ range y) (N : ℕ) (hp : ∀ k ≥ N, ¬ p (x k) ∧ ¬ p (y k)) :
    {u ∈ W | p u}.Finite := by
  apply (((finite_Iio N).image x).union ((finite_Iio N).image y)).subset
  rintro u ⟨huW, hpu⟩
  rcases hW huW with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · refine Or.inl ⟨k, ?_, rfl⟩
    by_contra hk
    exact (hp k (not_lt.mp hk)).1 hpu
  · refine Or.inr ⟨k, ?_, rfl⟩
    by_contra hk
    exact (hp k (not_lt.mp hk)).2 hpu

theorem infinite_of_forall_gt {s : Set ℕ} (h : ∀ a, ∃ b ∈ s, a < b) : s.Infinite :=
  Set.infinite_of_forall_exists_gt h

/-- **Two monotone almost-dominating sets.** For a tournament universal on `ℕ` and a strict
linear order `r` on `ℕ`. -/
theorem exists_pair (hT : IsTournament T) (hU : Univ T univ) {r : ℕ → ℕ → Prop}
    (hr : IsStrictLinear r) :
    ∃ K₀ K₁ : Set ℕ, K₀.Infinite ∧ K₁.Infinite ∧ Disjoint K₀ K₁ ∧
      (∀ a ∈ K₀, ∀ b ∈ K₁, T a b) ∧ Aligned T K₀ ∧ Aligned T K₁ ∧
      (FinPred r (K₀ ∪ K₁) ∨ FinPred (fun a b => r b a) (K₀ ∪ K₁)) := by
  classical
  obtain ⟨M, x, y, hs⟩ := exists_seq hr hU
  have hxi := seq_x_injective hs
  have hyi := seq_y_injective hs
  obtain ⟨halx, haly⟩ := seq_aligned hs hT
  let S : Set ℕ := {s | ∃ N, ∀ k ≥ N, r s (x k) ∧ r s (y k)}
  have hSdown : ∀ a b, r a b → b ∈ S → a ∈ S := by
    rintro a b hab ⟨N, hN⟩
    exact ⟨N, fun k hk => ⟨hr.trans _ _ _ hab (hN k hk).1, hr.trans _ _ _ hab (hN k hk).2⟩⟩
  have hnS : ∀ s, s ∉ S → ∃ N, ∀ k ≥ N, r (x k) s ∧ r (y k) s := by
    intro s hsS
    rcases seq_sideR hs s with h | h
    · exact ⟨s, h⟩
    · exfalso
      apply hsS
      have hfx : {k | x k = s}.Finite := (finite_singleton s).preimage hxi.injOn
      have hfy : {k | y k = s}.Finite := (finite_singleton s).preimage hyi.injOn
      obtain ⟨B, hB⟩ := (hfx.union hfy).bddAbove
      refine ⟨max s (B + 1), fun k hk => ?_⟩
      have hks : s ≤ k := le_of_max_le_left hk
      have hkB : B < k := Nat.lt_of_succ_le (le_of_max_le_right hk)
      have hxk : x k ≠ s := fun he => (hB (Or.inl he)).not_gt hkB
      have hyk : y k ≠ s := fun he => (hB (Or.inr he)).not_gt hkB
      exact ⟨(hr.total _ _ hxk).resolve_left (h k hks).1,
        (hr.total _ _ hyk).resolve_left (h k hks).2⟩
  have hsub : ∀ A B : Set ℕ, x '' A ∪ y '' B ⊆ range x ∪ range y := by
    rintro A B u (⟨k, -, rfl⟩ | ⟨k, -, rfl⟩)
    · exact Or.inl ⟨k, rfl⟩
    · exact Or.inr ⟨k, rfl⟩
  have hdisj : ∀ A B : Set ℕ, Disjoint (x '' A) (y '' B) := by
    intro A B
    rw [Set.disjoint_left]
    rintro _ ⟨i, -, rfl⟩ ⟨j, -, hj⟩
    exact seq_x_ne_y hs i j hj.symm
  have hdom : ∀ A B : Set ℕ, ∀ a ∈ x '' A, ∀ b ∈ y '' B, T a b := by
    rintro A B _ ⟨i, -, rfl⟩ _ ⟨j, -, rfl⟩
    exact seq_dom hs i j
  by_cases hI : {k | x k ∈ S}.Infinite ∧ {k | y k ∈ S}.Infinite
  · refine ⟨x '' {k | x k ∈ S}, y '' {k | y k ∈ S}, hI.1.image hxi.injOn,
      hI.2.image hyi.injOn, hdisj _ _, hdom _ _, halx.mono (image_subset_range _ _),
      haly.mono (image_subset_range _ _), Or.inl ?_⟩
    intro v hv
    have hvS : v ∈ S := by
      rcases hv with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩
      · exact hk
      · exact hk
    obtain ⟨N, hN⟩ := hvS
    exact finite_of_eventually (hsub _ _) N fun k hk =>
      ⟨fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).1),
        fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).2)⟩
  · let J := {k | x k ∉ S ∧ y k ∉ S}
    have hJ : J.Infinite := by
      intro hJf
      apply hI
      obtain ⟨B, hB⟩ := hJf.bddAbove
      have hbig : ∀ k, B < k → x k ∈ S ∨ y k ∈ S := by
        intro k hk
        by_contra hc
        push Not at hc
        exact (hB hc).not_gt hk
      constructor
      · apply infinite_of_forall_gt
        intro a
        refine ⟨2 * (a + B + 1), ?_, by omega⟩
        have he : Even (2 * (a + B + 1)) := even_two_mul _
        rcases hbig (2 * (a + B + 1)) (by omega) with h | h
        · exact h
        · exact hSdown _ _ ((hs _).even he) h
      · apply infinite_of_forall_gt
        intro a
        refine ⟨2 * (a + B + 1) + 1, ?_, by omega⟩
        have ho : ¬ Even (2 * (a + B + 1) + 1) := by
          rw [Nat.not_even_iff_odd]; exact odd_two_mul_add_one _
        rcases hbig (2 * (a + B + 1) + 1) (by omega) with h | h
        · exact hSdown _ _ ((hs _).odd ho) h
        · exact h
    refine ⟨x '' J, y '' J, hJ.image hxi.injOn, hJ.image hyi.injOn, hdisj _ _, hdom _ _,
      halx.mono (image_subset_range _ _), haly.mono (image_subset_range _ _), Or.inr ?_⟩
    intro v hv
    have hvS : v ∉ S := by
      rcases hv with ⟨k, hk, rfl⟩ | ⟨k, hk, rfl⟩
      · exact hk.1
      · exact hk.2
    obtain ⟨N, hN⟩ := hnS v hvS
    exact finite_of_eventually (hsub _ _) N fun k hk =>
      ⟨fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).1),
        fun h => hr.irrefl _ (hr.trans _ _ _ h (hN k hk).2)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0906

end
end _Consolidated_006

-- Source: TbeOp1153/Squarefree.lean
section _Consolidated_007

/-!
# The squarefree-order torsion of the circle

Let `sqfTorsion` be the subgroup of the circle `ℝ / ℤ` of the elements of squarefree order, with
the subspace topology, and `SqfGroup` the same group written multiplicatively. This is the group
`G₂` of D. L. Grant and W. W. Comfort, *Products and cardinal invariants of minimal topological
groups*, Canad. Math. Bull. 29 (1986), 44–49, §4 (read): their Theorem 4.1 (p. 47) states that
every finite power of `G_r` (`r ≥ 2`) is minimal and that the countable power is not.

* `isMinimalGroup_fin_pi`: every finite power `Fin n → SqfGroup` (`n = 0` included) is minimal;
* `not_isMinimalGroup_nat_pi`: the countable power `ℕ → SqfGroup` is not minimal.

The proofs differ from Grant and Comfort's. For finite powers we use the minimality criterion of
`Criterion` together with the existence of prime-order elements in nontrivial closed subgroups of
tori (`Circle`), instead of the minimality of powers of the full torsion group. For the countable
power we use the closed subgroup `solenoid` of sequences `x` with `2 x₀ = 0` and `2 x_{j+1} = x_j`,
which meets the power only in `0` (its coordinates would be killed by `2^(j+1)` and by a squarefree
number, hence by `2`), instead of the closure of a cyclic group used in the paper. These arguments
were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open Topology Set Function TopologyByExample.OpenProblems

/-- The least common multiple of two squarefree natural numbers is squarefree. -/
theorem squarefree_lcm {d e : ℕ} (hd : Squarefree d) (he : Squarefree e) :
    Squarefree (d.lcm e) := by
  have hd0 : d ≠ 0 := by rintro rfl; exact not_squarefree_zero hd
  have he0 : e ≠ 0 := by rintro rfl; exact not_squarefree_zero he
  rw [Nat.squarefree_iff_factorization_le_one (Nat.lcm_ne_zero hd0 he0),
    Nat.factorization_lcm hd0 he0]
  intro p
  rw [Finsupp.sup_apply]
  exact sup_le ((Nat.squarefree_iff_factorization_le_one hd0).mp hd p)
    ((Nat.squarefree_iff_factorization_le_one he0).mp he p)

/-- The elements of the circle killed by a squarefree natural number. -/
def sqfTorsion : AddSubgroup Circ where
  carrier := {x | ∃ d : ℕ, Squarefree d ∧ d • x = 0}
  zero_mem' := ⟨1, squarefree_one, smul_zero 1⟩
  add_mem' := by
    rintro x y ⟨d, hd, hdx⟩ ⟨e, he, hey⟩
    refine ⟨d.lcm e, squarefree_lcm hd he, ?_⟩
    have hx : (d.lcm e) • x = 0 :=
      addOrderOf_dvd_iff_nsmul_eq_zero.mp
        ((addOrderOf_dvd_iff_nsmul_eq_zero.mpr hdx).trans (Nat.dvd_lcm_left d e))
    have hy : (d.lcm e) • y = 0 :=
      addOrderOf_dvd_iff_nsmul_eq_zero.mp
        ((addOrderOf_dvd_iff_nsmul_eq_zero.mpr hey).trans (Nat.dvd_lcm_right d e))
    rw [nsmul_add, hx, hy, add_zero]
  neg_mem' := by
    rintro x ⟨d, hd, hdx⟩
    exact ⟨d, hd, by rw [smul_neg, hdx, neg_zero]⟩

/-- An element killed by a prime lies in `sqfTorsion`. -/
theorem mem_sqfTorsion_of_prime {x : Circ} {p : ℕ} (hp : p.Prime) (hx : p • x = 0) :
    x ∈ sqfTorsion :=
  ⟨p, hp.prime.squarefree, hx⟩

/-- An element of `sqfTorsion` killed by a power of `2` is killed by `2`. -/
theorem two_nsmul_eq_zero {x : Circ} (hx : x ∈ sqfTorsion) {k : ℕ} (hk : 2 ^ k • x = 0) :
    2 • x = 0 := by
  obtain ⟨d, hd, hdx⟩ := hx
  have ho1 := addOrderOf_dvd_iff_nsmul_eq_zero.mpr hdx
  have ho2 := addOrderOf_dvd_iff_nsmul_eq_zero.mpr hk
  obtain ⟨i, hi, hoi⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp ho2
  have hi1 : i ≤ 1 := by
    by_contra h
    have h4 : 2 * 2 ∣ d := by
      have : 2 * 2 ∣ 2 ^ i := by
        rw [← pow_two]; exact Nat.pow_dvd_pow 2 (by omega)
      exact this.trans (hoi ▸ ho1)
    exact absurd (Nat.isUnit_iff.mp (hd 2 h4)) (by norm_num)
  apply addOrderOf_dvd_iff_nsmul_eq_zero.mp
  rw [hoi]
  exact (Nat.pow_dvd_pow 2 hi1).trans (by norm_num)

/-- The squarefree-order torsion is dense in the circle. -/
theorem dense_sqfTorsion : Dense (sqfTorsion : Set Circ) := by
  let π := QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))
  let P : AddSubgroup ℝ := sqfTorsion.comap π
  have hinv : ∀ p : ℕ, p.Prime → (1 / p : ℝ) ∈ P := by
    intro p hp
    have hz : (p : ℝ) * (1 / p) = 1 ∨ (p : ℝ) * (1 / p) = -1 :=
      Or.inl (mul_one_div_cancel (by exact_mod_cast hp.ne_zero))
    exact mem_sqfTorsion_of_prime hp (nsmul_coe_eq_zero_and_ne hp hz).1
  have hP : Dense (P : Set ℝ) := by
    refine P.dense_of_no_min ?_ ?_
    · rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
      exact ⟨⟨1 / 2, hinv 2 Nat.prime_two⟩, fun h => by
        have := congrArg Subtype.val h; norm_num at this⟩
    · rintro ⟨a, ⟨-, ha0⟩, hmin⟩
      obtain ⟨p, hp1, hp⟩ := Nat.exists_infinite_primes (⌈1 / a⌉₊ + 1)
      have hpa : 1 / a < p := by
        have := Nat.le_ceil (1 / a)
        have : (⌈1 / a⌉₊ : ℝ) + 1 ≤ p := by exact_mod_cast hp1
        linarith
      have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
      have hlt : 1 / (p : ℝ) < a := by
        rw [div_lt_iff₀ hp0]; rw [div_lt_iff₀ ha0] at hpa; linarith
      exact absurd (hmin ⟨hinv p hp, by positivity⟩) (not_le.mpr hlt)
  have hsurj : Surjective π := QuotientAddGroup.mk'_surjective _
  refine (hsurj.denseRange.dense_image (AddCircle.continuous_mk' 1) hP).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  exact hx

/-- Powers of the circle, written multiplicatively, are Hausdorff (a local instance: Mathlib has
no `T2Space` instance for `Multiplicative`). -/
local instance t2Space_multiplicative_pi (ι : Type) : T2Space (Multiplicative (ι → Circ)) :=
  inferInstanceAs (T2Space (ι → Circ))

/-- The squarefree-order torsion of the circle, as a multiplicative group (with the subspace
topology). -/
abbrev SqfGroup : Type := Multiplicative sqfTorsion

/-- The coordinatewise inclusion of a power of `SqfGroup` into the corresponding power of the
circle, written multiplicatively. -/
def powIncl (ι : Type) : (ι → SqfGroup) →* Multiplicative (ι → Circ) where
  toFun x := Multiplicative.ofAdd fun i => ((Multiplicative.toAdd (x i) : sqfTorsion) : Circ)
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The coordinates of `powIncl ι x` are those of `x`. -/
theorem powIncl_apply (ι : Type) (x : ι → SqfGroup) (i : ι) :
    Multiplicative.toAdd (powIncl ι x) i = ((Multiplicative.toAdd (x i) : sqfTorsion) : Circ) :=
  rfl

/-- `powIncl ι` is inducing (the product topology is the subspace topology). -/
theorem isInducing_powIncl (ι : Type) : IsInducing (powIncl ι) := by
  have : IsInducing (Pi.map fun _ : ι => fun y : SqfGroup =>
      ((Multiplicative.toAdd y : sqfTorsion) : Circ)) :=
    IsInducing.piMap fun _ => IsInducing.subtypeVal.comp IsInducing.id
  exact this

/-- `powIncl ι` is injective. -/
theorem injective_powIncl (ι : Type) : Injective (powIncl ι) := by
  intro x y h
  funext i
  have := congrFun (congrArg Multiplicative.toAdd h) i
  exact congrArg Multiplicative.ofAdd (Subtype.ext this)

/-- `powIncl ι` is continuous. -/
theorem continuous_powIncl (ι : Type) : Continuous (powIncl ι) :=
  (isInducing_powIncl ι).continuous

/-- `powIncl ι` has dense range, since `sqfTorsion` is dense in the circle. -/
theorem denseRange_powIncl (ι : Type) : DenseRange (powIncl ι) := by
  have hd : Dense (univ.pi fun _ : ι => (sqfTorsion : Set Circ)) :=
    dense_pi univ fun _ _ => dense_sqfTorsion
  refine hd.mono ?_
  intro x hx
  exact ⟨fun i => Multiplicative.ofAdd ⟨x i, hx i trivial⟩, rfl⟩

/-- Every finite power of `SqfGroup` is a minimal group. -/
theorem isMinimalGroup_fin_pi (n : ℕ) : IsMinimalGroup (Fin n → SqfGroup) := by
  refine isMinimalGroup_of_forall_closedSubgroup (powIncl (Fin n)) (isInducing_powIncl _)
    (injective_powIncl _) fun H hH hne => ?_
  let H' : AddSubgroup (Fin n → Circ) := AddSubgroup.toSubgroup.symm H
  have hmem : ∀ x, x ∈ H' ↔ Multiplicative.ofAdd x ∈ H := fun _ => Iff.rfl
  have hH' : IsClosed (H' : Set (Fin n → Circ)) := hH.preimage continuous_ofAdd
  have hne' : H' ≠ ⊥ := by
    intro h
    apply hne
    rw [eq_bot_iff]
    intro x hx
    have : Multiplicative.toAdd x ∈ H' := hx
    rw [h, AddSubgroup.mem_bot] at this
    exact (Subgroup.mem_bot).mpr this
  obtain ⟨h, hh, h0, p, hp, hph⟩ := exists_prime_nsmul_eq_zero_pi n H' hH' hne'
  have hmemT : ∀ i, h i ∈ sqfTorsion := fun i =>
    mem_sqfTorsion_of_prime hp (by simpa using congrFun hph i)
  refine ⟨fun i => Multiplicative.ofAdd ⟨h i, hmemT i⟩, fun h1 => h0 ?_, (hmem h).mp hh⟩
  funext i
  have := congrArg (fun y => ((Multiplicative.toAdd (y i) : sqfTorsion) : Circ)) h1
  exact this

/-- The closed subgroup of `ℕ → ℝ/ℤ` of sequences `x` with `2 x₀ = 0` and `2 x_{j+1} = x_j`. -/
def solenoid : AddSubgroup (ℕ → Circ) where
  carrier := {x | 2 • x 0 = 0 ∧ ∀ j, 2 • x (j + 1) = x j}
  zero_mem' := ⟨smul_zero 2, fun _ => smul_zero 2⟩
  add_mem' := by
    rintro x y ⟨hx0, hx⟩ ⟨hy0, hy⟩
    exact ⟨by simp [hx0, hy0], fun j => by simp [hx j, hy j]⟩
  neg_mem' := by
    rintro x ⟨hx0, hx⟩
    exact ⟨by simp [hx0], fun j => by simp [hx j]⟩

/-- The solenoid is closed. -/
theorem isClosed_solenoid : IsClosed (solenoid : Set (ℕ → Circ)) := by
  have h0 : IsClosed {x : ℕ → Circ | 2 • x 0 = 0} :=
    isClosed_eq ((continuous_apply 0).nsmul 2) continuous_const
  have h1 : IsClosed {x : ℕ → Circ | ∀ j, 2 • x (j + 1) = x j} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun j =>
      isClosed_eq ((continuous_apply (j + 1)).nsmul 2) (continuous_apply j)
  exact h0.inter h1

/-- The solenoid is nontrivial: it contains `(1/2, 1/4, 1/8, …)`. -/
theorem solenoid_ne_bot : solenoid ≠ ⊥ := by
  rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
  let a : ℕ → Circ := fun j => ((1 / 2 ^ (j + 1) : ℝ) : Circ)
  have hz : (2 : ℕ) * (1 / 2 : ℝ) = 1 ∨ (2 : ℕ) * (1 / 2 : ℝ) = -1 := Or.inl (by norm_num)
  have ha : a ∈ solenoid := by
    refine ⟨?_, fun j => ?_⟩
    · simpa [a] using (nsmul_coe_eq_zero_and_ne Nat.prime_two hz).1
    · simp only [a]
      rw [← AddCircle.coe_nsmul, nsmul_eq_mul]
      congr 1
      rw [pow_succ 2 (j + 1)]
      push_cast
      field_simp
  refine ⟨⟨a, ha⟩, fun h => ?_⟩
  have h0 := congrFun (congrArg Subtype.val h) 0
  exact (nsmul_coe_eq_zero_and_ne Nat.prime_two hz).2 (by simpa [a] using h0)

/-- An element of the solenoid has its `j`-th coordinate killed by `2 ^ (j + 1)`. -/
theorem pow_nsmul_eq_zero_of_mem_solenoid {x : ℕ → Circ} (hx : x ∈ solenoid) :
    ∀ j, 2 ^ (j + 1) • x j = 0
  | 0 => by simpa using hx.1
  | j + 1 => by
    rw [pow_succ', mul_nsmul, hx.2 j]
    exact pow_nsmul_eq_zero_of_mem_solenoid hx j

/-- The solenoid meets the countable power of `sqfTorsion` only in `0`. -/
theorem eq_zero_of_mem_solenoid {x : ℕ → Circ} (hx : x ∈ solenoid)
    (hT : ∀ j, x j ∈ sqfTorsion) : x = 0 := by
  have h2 : ∀ j, 2 • x j = 0 := fun j =>
    two_nsmul_eq_zero (hT j) (pow_nsmul_eq_zero_of_mem_solenoid hx j)
  funext j
  rw [Pi.zero_apply, ← hx.2 j, h2 (j + 1)]

/-- The countable power of `SqfGroup` is not a minimal group. -/
theorem not_isMinimalGroup_nat_pi : ¬ IsMinimalGroup (ℕ → SqfGroup) := by
  let N : Subgroup (Multiplicative (ℕ → Circ)) := AddSubgroup.toSubgroup solenoid
  have hN : IsClosed (N : Set (Multiplicative (ℕ → Circ))) :=
    isClosed_solenoid.preimage continuous_toAdd
  have hne : N ≠ ⊥ := by
    intro h
    apply solenoid_ne_bot
    rw [eq_bot_iff]
    intro x hx
    have : Multiplicative.ofAdd x ∈ N := hx
    rw [h, Subgroup.mem_bot] at this
    exact (AddSubgroup.mem_bot).mpr (congrArg Multiplicative.toAdd this)
  refine not_isMinimalGroup_of_closedSubgroup (powIncl ℕ) (continuous_powIncl ℕ)
    (denseRange_powIncl ℕ) N hN hne fun d hd => ?_
  have h0 := eq_zero_of_mem_solenoid (x := Multiplicative.toAdd (powIncl ℕ d)) hd
    fun j => (Multiplicative.toAdd (d j)).property
  funext j
  have := congrFun h0 j
  exact congrArg Multiplicative.ofAdd (Subtype.ext this)

end TopologyByExample.OpenProblems.Solutions.TbeOp1153

end
end _Consolidated_007

-- Source: TbeOp1443/Reduction.lean
section _Consolidated_008

/-!
# From a stratification of `C_k(ℚ)` to compact assignments

`exists_assignment_of_isStratifiable`: if `C(ℚ, ℝ)` with the compact-open topology is
stratifiable, there are compact sets `F n W ⊆ W` (for `n : ℕ` and `W ⊆ ℚ`) and, for every compact
`K ⊆ ℚ`, an index `n` and a compact set `L` such that `F n W` meets `L` whenever `W` is clopen and
meets `K`.

This is a countable-index form of one direction of a characterization due to Gartside and
Reznichenko (*Near metric properties of function spaces*, Fund. Math. 164 (2000), Lemma 29). The
proof here works directly from the stratification `G`: for compact `K`, the open set
`U_K = {g | g < 1 on K}` contains `0`, so some `G n U_K` is a neighbourhood of `0`, which gives `n`
and `L`; for clopen `W`, the indicator function `χ_W` lies outside the closure of
`G n {χ_W}ᶜ`, which gives `F n W`. Monotonicity of `G` and a Urysohn function vanishing on `L` and
off `W`, and equal to `1` on `F n W`, give the hitting property.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1443

/-- Every neighbourhood of `f` in the compact-open topology contains all maps agreeing with `f`
on some compact set. -/
theorem exists_compact_eqOn_subset {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : C(X, Y)} {N : Set C(X, Y)} (hN : N ∈ 𝓝 f) :
    ∃ L : Set X, IsCompact L ∧ ∀ g : C(X, Y), EqOn g f L → g ∈ N := by
  have hle : (⨅ L ∈ {L : Set X | IsCompact L}, 𝓟 {g : C(X, Y) | EqOn g f L}) ≤ 𝓝 f := by
    rw [ContinuousMap.nhds_compactOpen]
    refine le_iInf₂ fun K hK ↦ le_iInf₂ fun U _ ↦ le_iInf fun hfKU ↦ ?_
    refine iInf₂_le_of_le K hK (principal_mono.2 fun g hg x hx ↦ ?_)
    rw [hg hx]
    exact hfKU hx
  have hdir : DirectedOn ((fun L ↦ 𝓟 {g : C(X, Y) | EqOn g f L}) ⁻¹'o (· ≥ ·))
      {L : Set X | IsCompact L} := fun L₁ h₁ L₂ h₂ ↦
    ⟨L₁ ∪ L₂, h₁.union h₂, principal_mono.2 fun _ hg ↦ hg.mono subset_union_left,
      principal_mono.2 fun _ hg ↦ hg.mono subset_union_right⟩
  obtain ⟨L, hL, hLN⟩ := (mem_biInf_of_directed hdir ⟨∅, isCompact_empty⟩).1 (hle hN)
  exact ⟨L, hL, fun g hg ↦ hLN hg⟩

/-- The indicator function of a clopen subset of `ℚ`, as a continuous map. -/
noncomputable def chi (W : Set ℚ) (hW : IsClopen W) : C(ℚ, ℝ) :=
  ⟨W.indicator 1, hW.continuous_indicator continuous_const⟩

/-- The indicator function is `1` on the set. -/
theorem chi_apply_of_mem {W : Set ℚ} (hW : IsClopen W) {x : ℚ} (hx : x ∈ W) : chi W hW x = 1 :=
  by simp [chi, hx]

/-- The indicator function is `0` off the set. -/
theorem chi_apply_of_notMem {W : Set ℚ} (hW : IsClopen W) {x : ℚ} (hx : x ∉ W) :
    chi W hW x = 0 := by
  simp [chi, hx]

/-- A stratification of `C(ℚ, ℝ)` yields compact assignments with the hitting property. -/
theorem exists_assignment_of_isStratifiable (h : IsStratifiableSpace C(ℚ, ℝ)) :
    ∃ F : ℕ → Set ℚ → Set ℚ, (∀ n W, IsCompact (F n W) ∧ F n W ⊆ W) ∧
      ∀ K : Set ℚ, IsCompact K → ∃ n, ∃ L : Set ℚ, IsCompact L ∧
        ∀ W, IsClopen W → (W ∩ K).Nonempty → ¬ Disjoint (F n W) L := by
  classical
  obtain ⟨_, G, hG, hGU, hGmono⟩ := h
  have hW : ∀ n (W : Set ℚ) (hW : IsClopen W), ∃ L, IsCompact L ∧
      ∀ g : C(ℚ, ℝ), EqOn g (chi W hW) L → g ∉ G n {chi W hW}ᶜ := by
    intro n W hW
    have hopen : IsOpen ({chi W hW}ᶜ : Set C(ℚ, ℝ)) := isOpen_compl_singleton
    have hnot : chi W hW ∉ closure (G n {chi W hW}ᶜ) := fun hmem ↦ (hG n _ hopen).2 hmem rfl
    obtain ⟨L, hL, hLN⟩ :=
      exists_compact_eqOn_subset (isClosed_closure.isOpen_compl.mem_nhds hnot)
    exact ⟨L, hL, fun g hg hgG ↦ hLN g hg (subset_closure hgG)⟩
  choose L hLc hL using hW
  refine ⟨fun n W ↦ if hW : IsClopen W then L n W hW ∩ W else ∅, fun n W ↦ ?_, fun K hK ↦ ?_⟩
  · dsimp only
    split_ifs with hW
    · exact ⟨(hLc n W hW).inter_right hW.isClosed, inter_subset_right⟩
    · exact ⟨isCompact_empty, empty_subset _⟩
  set UK : Set C(ℚ, ℝ) := {g | MapsTo g K (Iio 1)} with hUKdef
  have hUK : IsOpen UK := ContinuousMap.isOpen_setOfPred_mapsTo hK isOpen_Iio
  have h0 : (0 : C(ℚ, ℝ)) ∈ UK := fun x _ ↦ by simp
  rw [← hGU UK hUK] at h0
  obtain ⟨n, hn⟩ := mem_iUnion.1 h0
  obtain ⟨M, hM, hMG⟩ := exists_compact_eqOn_subset ((hG n UK hUK).1.mem_nhds hn)
  refine ⟨n, M, hM, fun W hW hWK hdisj ↦ ?_⟩
  simp only [hW, ↓reduceDIte] at hdisj
  have hsep : Disjoint (M ∪ Wᶜ) (L n W hW ∩ W) :=
    disjoint_union_left.2 ⟨hdisj.symm, disjoint_compl_left.mono_right inter_subset_right⟩
  obtain ⟨g, hg0, hg1, -⟩ := exists_continuous_zero_one_of_isClosed
    (hM.isClosed.union hW.isOpen.isClosed_compl) ((hLc n W hW).isClosed.inter hW.isClosed) hsep
  have hgUK : g ∈ G n UK := hMG g fun x hx ↦ by simpa using hg0 (Or.inl hx)
  have hsub : UK ⊆ {chi W hW}ᶜ := by
    rintro f hf rfl
    obtain ⟨x, hxW, hxK⟩ := hWK
    have h1 : chi W hW x < 1 := hf hxK
    rw [chi_apply_of_mem hW hxW] at h1
    exact lt_irrefl _ h1
  refine hL n W hW g (fun x hx ↦ ?_) (hGmono n UK _ hUK isOpen_compl_singleton hsub hgUK)
  by_cases hxW : x ∈ W
  · rw [hg1 ⟨hx, hxW⟩, chi_apply_of_mem hW hxW]
    rfl
  · rw [hg0 (Or.inr hxW), chi_apply_of_notMem hW hxW]
    rfl

end TopologyByExample.OpenProblems.Solutions.TbeOp1443

end
end _Consolidated_008

-- Source: TbeOp2878/Recursion.lean
section _Consolidated_009

/-!
# A two-colouring from splits

Let `X` be a countable space without isolated points in which every open set `P ∋ x` can be
split at `x` (`IsSplit`): there are a clopen `U ∋ x` inside `P`, a continuous involution `t`
fixing `x` and leaving `U` invariant, and an open `D` with `U \ {x} = D ⊔ t '' D`. Then `X` is
resolvable.

The colouring is built in countably many steps. A state consists of a partial colouring with
domain `K` and a set of *families*; a family is an open set `P` with a set of *copies* `(f, s)`,
`f` a continuous self-map of `X` and `s` a bit. The images `f '' P` of all copies of all families
are pairwise disjoint, disjoint from `K`, and cover the complement of `K`. Points `f p`, `f' p`
of one family at the same parameter `p` are bound to receive colours differing by `s + s'`.

A step colours a given point `g = f x` with `x ∈ P`: split `P` at `x`, colour each `f' x` by its
bit `s'`, and replace the family by `P \ U` with the same copies and by `D` with the copies
`(f', s')` together with `(f' ∘ t, s' + 1)`. The relation `Q` recording the bound pairs only
grows, and every neighbourhood of `g` contains a bound pair `f d`, `f (t d)` with `d ∈ D` whose
colours must differ. Colouring the points of an enumeration of `X` one after another gives a
colouring whose two colour classes are dense.

Applied to reflections `y ↦ x y⁻¹ x` in a countable Hausdorff group without elements of order `2`,
this answers a question attributed to I. V. Protasov and recorded in A. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures* (2008), Chapter 4; the answer is a
published theorem of Y. Zelenyuk (Canad. J. Math. 61 (2009), Corollary 3.4), proved there by a
different method. The direct argument formalized here was proposed by an AI model (OpenAI's
Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the agents and by Lean. Not
claimed as new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ResolvableSplit

variable {X : Type*} [TopologicalSpace X]

/-- A copy of a family: a continuous self-map together with a bit. -/
abbrev Copy (X : Type*) [TopologicalSpace X] := C(X, X) × ZMod 2

/-- A family: an open set of parameters together with a set of copies. -/
structure Fam (X : Type*) [TopologicalSpace X] where
  /-- The parameter set. -/
  P : Set X
  /-- The copies. -/
  cs : Set (Copy X)

/-- A state of the construction: families, the coloured set `K` and the colouring. -/
structure State (X : Type*) [TopologicalSpace X] where
  /-- The families. -/
  fams : Set (Fam X)
  /-- The set of points already coloured. -/
  K : Set X
  /-- The colouring (meaningful on `K`). -/
  col : X → ZMod 2

/-- The relation "the final colours of `a` and `b` add up to `δ`", as recorded by a state:
either both points are coloured accordingly, or they are copies of one parameter in a family. -/
def Q (S : State X) (a b : X) (δ : ZMod 2) : Prop :=
  (a ∈ S.K ∧ b ∈ S.K ∧ S.col a + S.col b = δ) ∨
    ∃ F ∈ S.fams, ∃ c ∈ F.cs, ∃ c' ∈ F.cs, ∃ p ∈ F.P, a = c.1 p ∧ b = c'.1 p ∧ δ = c.2 + c'.2

/-- Well-formed states. -/
structure WF (S : State X) : Prop where
  /-- Parameter sets are open. -/
  isOpen : ∀ F ∈ S.fams, IsOpen F.P
  /-- Every point is coloured or a copy of a parameter. -/
  cover : ∀ g, g ∈ S.K ∨ ∃ F ∈ S.fams, ∃ c ∈ F.cs, ∃ p ∈ F.P, g = c.1 p
  /-- Copies of parameters are not coloured. -/
  notMemK : ∀ F ∈ S.fams, ∀ c ∈ F.cs, ∀ p ∈ F.P, c.1 p ∉ S.K
  /-- Distinct copies of parameters are distinct points. -/
  inj : ∀ F ∈ S.fams, ∀ F' ∈ S.fams, ∀ c ∈ F.cs, ∀ c' ∈ F'.cs, ∀ p ∈ F.P, ∀ p' ∈ F'.P,
    c.1 p = c'.1 p' → F = F' ∧ c = c' ∧ p = p'
  /-- Every neighbourhood of a coloured point contains a pair bound to differ. -/
  dense : ∀ g ∈ S.K, ∀ W, IsOpen W → g ∈ W → ∃ a ∈ W, ∃ b ∈ W, Q S a b 1

/-- `S'` extends `S`: the colouring is extended and the recorded relation only grows. -/
structure Le (S S' : State X) : Prop where
  /-- The coloured set grows. -/
  K_subset : S.K ⊆ S'.K
  /-- Colours already given are kept. -/
  col_eq : ∀ a ∈ S.K, S'.col a = S.col a
  /-- The recorded relation grows. -/
  Q_mono : ∀ a b δ, Q S a b δ → Q S' a b δ

/-- `Le` is reflexive. -/
theorem Le.refl (S : State X) : Le S S := ⟨subset_rfl, fun _ _ => rfl, fun _ _ _ h => h⟩

/-- `Le` is transitive. -/
theorem Le.trans {S S' S'' : State X} (h : Le S S') (h' : Le S' S'') : Le S S'' :=
  ⟨h.K_subset.trans h'.K_subset, fun a ha => (h'.col_eq a (h.K_subset ha)).trans (h.col_eq a ha),
    fun a b δ hQ => h'.Q_mono a b δ (h.Q_mono a b δ hQ)⟩

/-- The copy `(f ∘ t, s + 1)` of a copy `(f, s)`. -/
def tcopy (t : C(X, X)) (c : Copy X) : Copy X := (c.1.comp t, c.2 + 1)

open scoped Classical in
/-- One step: split the family `F` at `x ∈ F.P`, colouring all copies of `x`. -/
noncomputable def step (S : State X) (F : Fam X) (x : X) (t : C(X, X)) (U D : Set X) :
    State X where
  fams := insert ⟨F.P \ U, F.cs⟩ (insert ⟨D, F.cs ∪ tcopy t '' F.cs⟩ (S.fams \ {F}))
  K := S.K ∪ {y | ∃ c ∈ F.cs, y = c.1 x}
  col y := if h : ∃ c ∈ F.cs, y = c.1 x then h.choose.2 else S.col y

section Step

variable {S : State X} {F : Fam X} {x : X} {t : C(X, X)} {U D : Set X}

/-- The families after a step. -/
theorem mem_fams_step {F' : Fam X} :
    F' ∈ (step S F x t U D).fams ↔ F' = ⟨F.P \ U, F.cs⟩ ∨ F' = ⟨D, F.cs ∪ tcopy t '' F.cs⟩ ∨
      (F' ∈ S.fams ∧ F' ≠ F) := by
  simp [step]

variable (hS : WF S) (hF : F ∈ S.fams) (hx : x ∈ F.P) (hsp : IsSplit F.P x t U D)
include hS hF hx hsp

omit hS hF hx in
/-- Points of the new family `D` are points of `F` at parameters in `U \ {x}`. -/
theorem piece_D {c' : Copy X} (hc' : c' ∈ F.cs ∪ tcopy t '' F.cs) {p' : X} (hp' : p' ∈ D) :
    ∃ c ∈ F.cs, ∃ p ∈ U, p ≠ x ∧ c'.1 p' = c.1 p := by
  rcases hc' with hc' | ⟨c, hc, rfl⟩
  · exact ⟨c', hc', p', (hsp.D_subset p' hp').1, (hsp.D_subset p' hp').2, rfl⟩
  · refine ⟨c, hc, t p', hsp.t_U _ (hsp.D_subset p' hp').1, fun h => ?_, rfl⟩
    exact (hsp.D_subset p' hp').2 (by rw [← hsp.t_t p', h, hsp.t_x])

omit hS hF hx in
/-- Points of the two new families are points of `F` at parameters other than `x`. -/
theorem piece {F' : Fam X} (hF' : F' = ⟨F.P \ U, F.cs⟩ ∨ F' = ⟨D, F.cs ∪ tcopy t '' F.cs⟩)
    {c' : Copy X} (hc' : c' ∈ F'.cs) {p' : X} (hp' : p' ∈ F'.P) :
    ∃ c ∈ F.cs, ∃ p ∈ F.P, p ≠ x ∧ c'.1 p' = c.1 p := by
  rcases hF' with rfl | rfl
  · exact ⟨c', hc', p', hp'.1, fun h => hp'.2 (h ▸ hsp.mem_U), rfl⟩
  · obtain ⟨c, hc, p, hpU, hpx, he⟩ := piece_D hsp hc' hp'
    exact ⟨c, hc, p, hsp.U_subset hpU, hpx, he⟩

omit hsp in
/-- A step keeps the colours already given. -/
theorem col_step_of_mem {y : X} (hy : y ∈ S.K) : (step S F x t U D).col y = S.col y := by
  have : ¬ ∃ c ∈ F.cs, y = c.1 x := by
    rintro ⟨c, hc, rfl⟩
    exact hS.notMemK F hF c hc x hx hy
  simp [step, this]

omit hsp in
/-- A step colours each copy of the centre by its bit. -/
theorem col_step_center {c : Copy X} (hc : c ∈ F.cs) :
    (step S F x t U D).col (c.1 x) = c.2 := by
  have h : ∃ c' ∈ F.cs, c.1 x = c'.1 x := ⟨c, hc, rfl⟩
  have hc' := h.choose_spec
  have := (hS.inj F hF F hF c hc _ hc'.1 x hx x hx hc'.2).2.1
  simp only [step, h, ↓reduceDIte]
  rw [← this]

/-- A step preserves the recorded relation. -/
theorem Q_step {a b : X} {δ : ZMod 2} (hQ : Q S a b δ) : Q (step S F x t U D) a b δ := by
  rcases hQ with ⟨ha, hb, hab⟩ | ⟨F', hF', c, hc, c', hc', p, hp, rfl, rfl, rfl⟩
  · refine Or.inl ⟨Or.inl ha, Or.inl hb, ?_⟩
    rw [col_step_of_mem hS hF hx ha, col_step_of_mem hS hF hx hb, hab]
  by_cases hFF : F' = F
  swap
  · exact Or.inr ⟨F', mem_fams_step.2 (Or.inr (Or.inr ⟨hF', hFF⟩)), c, hc, c', hc', p, hp,
      rfl, rfl, rfl⟩
  subst hFF
  by_cases hpU : p ∈ U
  swap
  · exact Or.inr ⟨_, mem_fams_step.2 (Or.inl rfl), c, hc, c', hc', p, ⟨hp, hpU⟩, rfl, rfl, rfl⟩
  by_cases hpx : p = x
  · subst hpx
    refine Or.inl ⟨Or.inr ⟨c, hc, rfl⟩, Or.inr ⟨c', hc', rfl⟩, ?_⟩
    rw [col_step_center hS hF hx hc, col_step_center hS hF hx hc']
  rcases hsp.cover p hpU hpx with hpD | hpD
  · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), c, Or.inl hc, c', Or.inl hc', p,
      hpD, rfl, rfl, rfl⟩
  · refine Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), tcopy t c,
      Or.inr (mem_image_of_mem _ hc), tcopy t c', Or.inr (mem_image_of_mem _ hc'), t p, hpD, ?_,
      ?_, ?_⟩
    · simp [tcopy, hsp.t_t]
    · simp [tcopy, hsp.t_t]
    · simp only [tcopy]
      generalize c.2 = u
      generalize c'.2 = v
      revert u v
      decide

/-- A step extends the state. -/
theorem le_step : Le S (step S F x t U D) :=
  ⟨subset_union_left, fun _ ha => col_step_of_mem hS hF hx ha,
    fun _ _ _ hQ => Q_step hS hF hx hsp hQ⟩

/-- A step preserves well-formedness. -/
theorem wf_step (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y) :
    WF (step S F x t U D) where
  isOpen F' hF' := by
    rcases mem_fams_step.1 hF' with rfl | rfl | ⟨hF', -⟩
    · exact (hS.isOpen F hF).sdiff hsp.isClopen_U.isClosed
    · exact hsp.isOpen_D
    · exact hS.isOpen F' hF'
  cover g := by
    rcases hS.cover g with hg | ⟨F', hF', c, hc, p, hp, rfl⟩
    · exact Or.inl (Or.inl hg)
    by_cases hFF : F' = F
    swap
    · exact Or.inr ⟨F', mem_fams_step.2 (Or.inr (Or.inr ⟨hF', hFF⟩)), c, hc, p, hp, rfl⟩
    subst hFF
    by_cases hpU : p ∈ U
    swap
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inl rfl), c, hc, p, ⟨hp, hpU⟩, rfl⟩
    by_cases hpx : p = x
    · exact Or.inl (Or.inr ⟨c, hc, by rw [hpx]⟩)
    rcases hsp.cover p hpU hpx with hpD | hpD
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), c, Or.inl hc, p, hpD, rfl⟩
    · exact Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)), tcopy t c,
        Or.inr (mem_image_of_mem _ hc), t p, hpD, by simp [tcopy, hsp.t_t]⟩
  notMemK F' hF' c' hc' p' hp' := by
    rintro (hK | ⟨c, hc, he⟩)
    · rcases mem_fams_step.1 hF' with h | h | ⟨hF', -⟩
      · obtain ⟨c, hc, p, hp, -, he⟩ := piece hsp (Or.inl h) hc' hp'
        exact hS.notMemK F hF c hc p hp (he ▸ hK)
      · obtain ⟨c, hc, p, hp, -, he⟩ := piece hsp (Or.inr h) hc' hp'
        exact hS.notMemK F hF c hc p hp (he ▸ hK)
      · exact hS.notMemK F' hF' c' hc' p' hp' hK
    · rcases mem_fams_step.1 hF' with h | h | ⟨hF', hne⟩
      · obtain ⟨c₀, hc₀, p, hp, hpx, he'⟩ := piece hsp (Or.inl h) hc' hp'
        exact hpx (hS.inj F hF F hF c₀ hc₀ c hc p hp x hx (he'.symm.trans he)).2.2
      · obtain ⟨c₀, hc₀, p, hp, hpx, he'⟩ := piece hsp (Or.inr h) hc' hp'
        exact hpx (hS.inj F hF F hF c₀ hc₀ c hc p hp x hx (he'.symm.trans he)).2.2
      · exact hne (hS.inj F' hF' F hF c' hc' c hc p' hp' x hx he).1
  inj F₁ hF₁ F₂ hF₂ c₁ hc₁ c₂ hc₂ p₁ hp₁ p₂ hp₂ he := by
    rcases mem_fams_step.1 hF₁ with h₁ | h₁ | ⟨hF₁', hne₁⟩ <;>
      rcases mem_fams_step.1 hF₂ with h₂ | h₂ | ⟨hF₂', hne₂⟩
    -- the family `P \ U` with itself
    · subst h₁ h₂
      obtain ⟨-, hc, hp⟩ := hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁.1 p₂ hp₂.1 he
      exact ⟨rfl, hc, hp⟩
    -- `P \ U` against `D`
    · subst h₁ h₂
      obtain ⟨c, hc, p, hpU, -, he'⟩ := piece_D hsp hc₂ hp₂
      exact (hp₁.2 ((hS.inj F hF F hF c₁ hc₁ c hc p₁ hp₁.1 p (hsp.U_subset hpU)
        (he.trans he')).2.2 ▸ hpU)).elim
    -- `P \ U` against an old family
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inl h₁) hc₁ hp₁
      exact (hne₂ (hS.inj F hF F₂ hF₂' c hc c₂ hc₂ p hp p₂ hp₂ (he'.symm.trans he)).1.symm).elim
    -- `D` against `P \ U`
    · subst h₁ h₂
      obtain ⟨c, hc, p, hpU, -, he'⟩ := piece_D hsp hc₁ hp₁
      exact (hp₂.2 ((hS.inj F hF F hF c hc c₂ hc₂ p (hsp.U_subset hpU) p₂ hp₂.1
        (he'.symm.trans he)).2.2 ▸ hpU)).elim
    -- `D` with itself
    · subst h₁ h₂
      refine ⟨rfl, ?_⟩
      have hp₁U := hsp.U_subset (hsp.D_subset p₁ hp₁).1
      have hp₂U := hsp.U_subset (hsp.D_subset p₂ hp₂).1
      have htp₁U := hsp.U_subset (hsp.t_U _ (hsp.D_subset p₁ hp₁).1)
      have htp₂U := hsp.U_subset (hsp.t_U _ (hsp.D_subset p₂ hp₂).1)
      rcases hc₁ with hc₁ | ⟨c₁, hc₁, rfl⟩ <;> rcases hc₂ with hc₂ | ⟨c₂, hc₂, rfl⟩
      · exact (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁U p₂ hp₂U he).2
      · have := (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ p₁ hp₁U (t p₂) htp₂U he).2.2
        exact (hsp.t_D p₂ hp₂ (this ▸ hp₁)).elim
      · have := (hS.inj F hF F hF c₁ hc₁ c₂ hc₂ (t p₁) htp₁U p₂ hp₂U he).2.2
        exact (hsp.t_D p₁ hp₁ (this ▸ hp₂)).elim
      · obtain ⟨-, rfl, h⟩ := hS.inj F hF F hF c₁ hc₁ c₂ hc₂ (t p₁) htp₁U (t p₂) htp₂U he
        exact ⟨rfl, by rw [← hsp.t_t p₁, h, hsp.t_t]⟩
    -- `D` against an old family
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inr h₁) hc₁ hp₁
      exact (hne₂ (hS.inj F hF F₂ hF₂' c hc c₂ hc₂ p hp p₂ hp₂ (he'.symm.trans he)).1.symm).elim
    -- an old family against the new ones
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inl h₂) hc₂ hp₂
      exact (hne₁ (hS.inj F₁ hF₁' F hF c₁ hc₁ c hc p₁ hp₁ p hp (he.trans he')).1).elim
    · obtain ⟨c, hc, p, hp, -, he'⟩ := piece hsp (Or.inr h₂) hc₂ hp₂
      exact (hne₁ (hS.inj F₁ hF₁' F hF c₁ hc₁ c hc p₁ hp₁ p hp (he.trans he')).1).elim
    -- two old families
    · exact hS.inj F₁ hF₁' F₂ hF₂' c₁ hc₁ c₂ hc₂ p₁ hp₁ p₂ hp₂ he
  dense g hg W hW hgW := by
    rcases hg with hg | ⟨c, hc, rfl⟩
    · obtain ⟨a, ha, b, hb, hQ⟩ := hS.dense g hg W hW hgW
      exact ⟨a, ha, b, hb, Q_step hS hF hx hsp hQ⟩
    let A := c.1 ⁻¹' W ∩ U
    have hA : IsOpen A := (hW.preimage c.1.continuous).inter hsp.isClopen_U.isOpen
    have hxA : x ∈ A := ⟨hgW, hsp.mem_U⟩
    obtain ⟨y, ⟨hyA, htyA⟩, hyx⟩ := hiso x (A ∩ t ⁻¹' A) (hA.inter (hA.preimage t.continuous))
      ⟨hxA, by simpa [hsp.t_x] using hxA⟩
    obtain ⟨d, hdD, hdA, htdA⟩ : ∃ d ∈ D, d ∈ A ∧ t d ∈ A := by
      rcases hsp.cover y hyA.2 hyx with h | h
      · exact ⟨y, h, hyA, htyA⟩
      · exact ⟨t y, h, htyA, by rwa [hsp.t_t]⟩
    refine ⟨c.1 d, hdA.1, c.1 (t d), htdA.1, Or.inr ⟨_, mem_fams_step.2 (Or.inr (Or.inl rfl)),
      c, Or.inl hc, tcopy t c, Or.inr (mem_image_of_mem _ hc), d, hdD, rfl, rfl, ?_⟩⟩
    simp only [tcopy]
    generalize c.2 = u
    revert u
    decide

end Step

/-- Every well-formed state can be extended to a well-formed state colouring a given point. -/
theorem exists_step (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y)
    (hsplit : ∀ P : Set X, IsOpen P → ∀ x ∈ P, ∃ (t : C(X, X)) (U D : Set X), IsSplit P x t U D)
    {S : State X} (hS : WF S) (g : X) : ∃ S', WF S' ∧ Le S S' ∧ g ∈ S'.K := by
  rcases hS.cover g with hg | ⟨F, hF, c, hc, p, hp, rfl⟩
  · exact ⟨S, hS, Le.refl S, hg⟩
  obtain ⟨t, U, D, hsp⟩ := hsplit F.P (hS.isOpen F hF) p hp
  exact ⟨step S F p t U D, wf_step hS hF hp hsp hiso, le_step hS hF hp hsp,
    Or.inr ⟨c, hc, rfl⟩⟩

/-- The initial state: one family, the whole space with the identity copy. -/
def initState (X : Type*) [TopologicalSpace X] : State X :=
  ⟨{⟨univ, {(ContinuousMap.id X, 0)}⟩}, ∅, fun _ => 0⟩

/-- The initial state is well formed. -/
theorem wf_initState : WF (initState X) where
  isOpen F hF := by
    simp only [initState, mem_singleton_iff] at hF
    subst hF
    exact isOpen_univ
  cover g := Or.inr ⟨_, rfl, _, rfl, g, mem_univ g, rfl⟩
  notMemK _ _ _ _ _ _ h := h
  inj F hF F' hF' c hc c' hc' p _ p' _ he := by
    simp only [initState, mem_singleton_iff] at hF hF'
    subst hF hF'
    simp only [mem_singleton_iff] at hc hc'
    subst hc hc'
    exact ⟨rfl, rfl, he⟩
  dense _ h := h.elim

/-- A countable space without isolated points, in which every open set can be split at each
of its points, is resolvable. -/
theorem isResolvableSpace_of_split [Countable X] [Nonempty X]
    (hiso : ∀ y : X, ∀ W, IsOpen W → y ∈ W → ∃ z ∈ W, z ≠ y)
    (hsplit : ∀ P : Set X, IsOpen P → ∀ x ∈ P, ∃ (t : C(X, X)) (U D : Set X), IsSplit P x t U D) :
    TopologyByExample.OpenProblems.IsResolvableSpace X := by
  obtain ⟨e, he⟩ := exists_surjective_nat X
  choose nxt hnxt using fun (S : {S : State X // WF S}) (g : X) =>
    exists_step hiso hsplit S.property g
  let seq : ℕ → {S : State X // WF S} := fun n =>
    Nat.rec ⟨initState X, wf_initState⟩ (fun n S => ⟨nxt S (e n), (hnxt S (e n)).1⟩) n
  have hseq : ∀ n, seq (n + 1) = ⟨nxt (seq n) (e n), (hnxt (seq n) (e n)).1⟩ := fun _ => rfl
  have hle : ∀ n m, n ≤ m → Le (seq n).val (seq m).val := by
    intro n m hnm
    induction m, hnm using Nat.le_induction with
    | base => exact Le.refl _
    | succ m _ ih => exact ih.trans (by rw [hseq]; exact (hnxt (seq m) (e m)).2.1)
  have hmem : ∀ n, e n ∈ (seq (n + 1)).val.K := fun n => by
    rw [hseq]
    exact (hnxt (seq n) (e n)).2.2
  let k : X → ℕ := Function.surjInv he
  have hk : ∀ g, g ∈ (seq (k g + 1)).val.K := fun g => by
    simpa [k, Function.surjInv_eq he g] using hmem (k g)
  let col : X → ZMod 2 := fun g => (seq (k g + 1)).val.col g
  have hcol : ∀ g m, k g + 1 ≤ m → (seq m).val.col g = col g := fun g m hm =>
    (hle _ _ hm).col_eq g (hk g)
  have hfinal : ∀ n a b δ, Q (seq n).val a b δ → col a + col b = δ := by
    intro n a b δ hQ
    let m := max n (max (k a + 1) (k b + 1))
    have hQm := (hle n m (le_max_left _ _)).Q_mono a b δ hQ
    have ham : k a + 1 ≤ m := (le_max_left _ _).trans (le_max_right _ _)
    have hbm : k b + 1 ≤ m := (le_max_right _ _).trans (le_max_right _ _)
    have haK : a ∈ (seq m).val.K := (hle _ _ ham).K_subset (hk a)
    rcases hQm with ⟨-, -, h⟩ | ⟨F, hF, c, hc, -, -, p, hp, rfl, -, -⟩
    · rw [← hcol a m ham, ← hcol b m hbm, h]
    · exact ((seq m).property.notMemK F hF c hc p hp haK).elim
  have hsplit01 : ∀ u v : ZMod 2, u + v = 1 → (u = 0 ∧ v = 1) ∨ (u = 1 ∧ v = 0) := by decide
  have hboth : ∀ W : Set X, IsOpen W → W.Nonempty →
      (∃ a ∈ W, col a = 0) ∧ ∃ b ∈ W, col b = 1 := by
    rintro W hW ⟨g, hg⟩
    obtain ⟨a, ha, b, hb, hQ⟩ := (seq (k g + 1)).property.dense g (hk g) W hW hg
    rcases hsplit01 _ _ (hfinal (k g + 1) a b 1 hQ) with ⟨h0, h1⟩ | ⟨h1, h0⟩
    · exact ⟨⟨a, ha, h0⟩, b, hb, h1⟩
    · exact ⟨⟨b, hb, h0⟩, a, ha, h1⟩
  refine ⟨{g | col g = 0}, {g | col g = 1}, ?_, ?_, ?_⟩
  · refine dense_iff_inter_open.2 fun W hW hne => ?_
    obtain ⟨a, ha, h⟩ := (hboth W hW hne).1
    exact ⟨a, ha, h⟩
  · refine dense_iff_inter_open.2 fun W hW hne => ?_
    obtain ⟨b, hb, h⟩ := (hboth W hW hne).2
    exact ⟨b, hb, h⟩
  · refine disjoint_left.2 fun g h0 h1 => ?_
    have : (0 : ZMod 2) = 1 := (show col g = 0 from h0).symm.trans h1
    exact absurd this (by decide)

end TopologyByExample.ResolvableSplit

end
end _Consolidated_009

-- Source: TbeOp3062/Space.lean
section _Consolidated_010

/-!
# The space for TBE-OP-3062

Let `ι = Set ℝ`, so that `#ι = 2^𝔠`, and let `K = ι → Bool` be the Cantor cube. Its points `z α`
(the indicator of `{α}`) form a discrete subset. Let `L` be the Alexandroff duplicate of `K`,
whose outer points are isolated and dense, and let `ℕ∞ = OnePoint ℕ`. The space is
`(L × ℕ) ∪ ({inner (z α) | α ∈ ι} × {∞}) ⊆ L × ℕ∞`, a variant of M. V. Matveev's space
`(Dᵏ × ω) ∪ (Z × {ω})` (in the form described by Y.-K. Song), with the Cantor cube replaced by its
Alexandroff duplicate.

The main step is `exists_closed_discrete_star`: for every open cover `𝒰` and every dense set
`D` there is a countable closed discrete `E ⊆ D` with `St(E, 𝒰) = X`. The top points are reached
through a countable set of points of `K`, built from a colouring of the finite set mapping
given by the basic neighbourhoods of the points `z α` (`FreeSets.lean`); a pair of coordinates
`γ₀, γ₁` that no relevant neighbourhood mentions keeps the chosen points away from the top
points.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologyByExample.AlexandroffDuplicate OnePoint
open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3062

/-- The index set, of cardinality `2^𝔠`. -/
abbrev Idx : Type := Set ℝ

/-- The Cantor cube `2^Idx`. -/
abbrev Cube : Type := Idx → Bool

/-- The Alexandroff duplicate of the Cantor cube. -/
abbrev Dup : Type := AlexandroffDuplicate Cube

open Classical in
/-- The indicator of a singleton. -/
def z (α : Idx) : Cube := fun β => decide (β = α)

/-- The points of `Dup × OnePoint ℕ` making up the space. -/
def carrier : Set (Dup × OnePoint ℕ) :=
  {p | p.2 ≠ ∞ ∨ ∃ α, p.1 = inner (z α)}

/-- The space: levels `Dup × {n}` and the top points `(inner (z α), ∞)`. -/
abbrev Space : Type := ↥carrier

/-- The point `(l, n)` of the `n`th level. -/
def pt (l : Dup) (n : ℕ) : Space := ⟨(l, (n : OnePoint ℕ)), Or.inl (OnePoint.coe_ne_infty n)⟩

/-- The top point over `α`. -/
def topPt (α : Idx) : Space := ⟨(inner (z α), ∞), Or.inr ⟨α, rfl⟩⟩

/-- The cylinder of points agreeing with `y` on `G`. -/
def cyl (G : Finset Idx) (y : Cube) : Set Cube := {x | ∀ β ∈ G, x β = y β}

/-- A point lies in its own cylinders. -/
theorem mem_cyl_self (G : Finset Idx) (y : Cube) : y ∈ cyl G y := fun _ _ => rfl

/-- Cylinders are open. -/
theorem isOpen_cyl (G : Finset Idx) (y : Cube) : IsOpen (cyl G y) := by
  have : cyl G y = ⋂ β ∈ G, (fun x : Cube => x β) ⁻¹' {y β} := by
    ext x; simp [cyl]
  rw [this]
  exact isOpen_biInter_finset fun β _ => (isOpen_discrete _).preimage (continuous_apply β)

/-- Every neighbourhood in the Cantor cube contains a cylinder. -/
theorem exists_cyl_subset {y : Cube} {V : Set Cube} (hV : V ∈ 𝓝 y) :
    ∃ G : Finset Idx, cyl G y ⊆ V := by
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, t, ht, hsub⟩ := hV
  refine ⟨hI.toFinset, fun x hx => hsub fun i hi => ?_⟩
  have := hx i (hI.mem_toFinset.2 hi)
  rw [this]
  exact mem_of_mem_nhds (ht i)

/-- A neighbourhood of `∞` in `OnePoint ℕ` contains a tail of `ℕ`. -/
theorem eventually_coe_mem {M : Set (OnePoint ℕ)} (hM : M ∈ 𝓝 (∞ : OnePoint ℕ)) :
    ∃ m : ℕ, ∀ j ≥ m, ((j : ℕ) : OnePoint ℕ) ∈ M := by
  have h := OnePoint.tendsto_coe_infty (X := ℕ) hM
  rw [Filter.coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at h
  exact Filter.eventually_atTop.1 h

/-- Basic neighbourhoods of the points `(inner y, k)`. -/
theorem exists_basic {y : Cube} {k : OnePoint ℕ} {u : Set (Dup × OnePoint ℕ)}
    (hu : u ∈ 𝓝 (inner y, k)) :
    ∃ G : Finset Idx, ∃ M ∈ 𝓝 k, ∀ q : Dup, ∀ k' ∈ M, fst q ∈ cyl G y → q ≠ outer y →
      (q, k') ∈ u := by
  obtain ⟨W, hW, M, hM, hWM⟩ := mem_nhds_prod_iff.1 hu
  obtain ⟨V, hV, hVW⟩ := mem_nhds_inner_iff.1 hW
  obtain ⟨G, hG⟩ := exists_cyl_subset hV
  exact ⟨G, M, hM, fun q k' hk' hq hne => hWM ⟨hVW q (hG hq) hne, hk'⟩⟩

/-- The inclusion of a level is continuous. -/
theorem continuous_pt (n : ℕ) : Continuous fun l : Dup => pt l n :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The natural numbers are isolated in `OnePoint ℕ`. -/
theorem isOpen_coe_singleton (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  rw [← image_singleton]
  exact OnePoint.isOpen_image_coe.2 (isOpen_discrete _)

/-- The outer points of the levels are isolated. -/
theorem isOpen_singleton_pt_outer (x : Cube) (n : ℕ) : IsOpen ({pt (outer x) n} : Set Space) := by
  have : ({pt (outer x) n} : Set Space) =
      Subtype.val ⁻¹' ({outer x} ×ˢ {(n : OnePoint ℕ)}) := by
    ext ⟨⟨l, k⟩, hp⟩
    simp only [mem_singleton_iff, mem_preimage, mem_prod, pt, Subtype.ext_iff, Prod.ext_iff]
  rw [this]
  exact ((isOpen_singleton_outer x).prod (isOpen_coe_singleton n)).preimage
    continuous_subtypeVal

/-- The `n`th level. -/
def level (n : ℕ) : Set Space := {p | p.val.2 = (n : OnePoint ℕ)}

/-- Each level is open. -/
theorem isOpen_level (n : ℕ) : IsOpen (level n) :=
  (isOpen_coe_singleton n).preimage (continuous_snd.comp continuous_subtypeVal)

/-- The point `pt l n` lies on the `n`th level. -/
theorem pt_mem_level (l : Dup) (n : ℕ) : pt l n ∈ level n := rfl

/-- Every point is on a level or a top point. -/
theorem pt_or_top (p : Space) : (∃ l n, p = pt l n) ∨ ∃ α, p = topPt α := by
  obtain ⟨⟨l, k⟩, hp⟩ := p
  induction k using OnePoint.rec with
  | infty =>
    rcases hp with h | ⟨α, h⟩
    · exact (h rfl).elim
    · right; exact ⟨α, Subtype.ext (Prod.ext h rfl)⟩
  | coe n => left; exact ⟨l, n, rfl⟩

/-- The index set is uncountable. -/
theorem uncountable_idx : ¬ Countable Idx := fun _ =>
  Cardinal.not_countable_real (countable_univ_iff.2
    (Function.Injective.countable (f := fun x : ℝ => ({x} : Set ℝ)) singleton_injective))

/-- A countable set of indices misses some index. -/
theorem exists_not_mem_of_countable {s : Set Idx} (hs : s.Countable) : ∃ x, x ∉ s := by
  by_contra! h
  exact uncountable_idx (countable_univ_iff.1 (hs.mono fun x _ => h x))

/-! ### The countable set reaching the top points -/

section TopSet

variable (Gt : Idx → Finset Idx) (c : Idx → ℕ) (γ₀ γ₁ : Idx)

/-- The colour classes. -/
def cls (m : ℕ) : Cube := fun β => decide (c β = m)

open Classical in
/-- A colour class with `γ₀, γ₁` added. -/
def cls' (m : ℕ) : Cube := fun β => cls c m β || decide (β = γ₀) || decide (β = γ₁)

/-- The countable family. -/
def sq (k : ℕ) : Cube := if Even k then cls c (k / 2) else cls' c γ₀ γ₁ (k / 2)

open Classical in
/-- A representative of each nonempty colour class. -/
def rep (m : ℕ) : Idx := if h : ∃ α, c α = m then h.choose else ∅

open Classical in
/-- The second element of the colour class of `α`, if any. -/
def other (α : Idx) : Idx :=
  if h : ∃ β, β ≠ α ∧ c β = c α then h.choose else α

open Classical in
/-- The finite set separating `z α` from the family. -/
def sepSet (α : Idx) : Finset Idx := {α, γ₀, γ₁, other c α}

variable {Gt c γ₀ γ₁}

/-- Every basic neighbourhood of `z α` (determined by `Gt α`) contains a point of the family
other than `z α`. -/
theorem sq_reach (hc : ∀ a, ∀ b ∈ (Gt a).erase a, c b ≠ c a) (hγ : γ₀ ≠ γ₁)
    (hγ₀ : ∀ m, γ₀ ∉ Gt (rep c m)) (hγ₁ : ∀ m, γ₁ ∉ Gt (rep c m)) (α : Idx) :
    ∃ k, sq c γ₀ γ₁ k ∈ cyl (Gt α) (z α) ∧ sq c γ₀ γ₁ k ≠ z α := by
  have hmem : cls c (c α) ∈ cyl (Gt α) (z α) := by
    intro β hβ
    by_cases h : β = α
    · subst h; simp [cls, z]
    · have := hc α β (Finset.mem_erase.2 ⟨h, hβ⟩)
      simp [cls, z, this, h]
  by_cases hne : cls c (c α) ≠ z α
  · refine ⟨2 * c α, ?_⟩
    have : sq c γ₀ γ₁ (2 * c α) = cls c (c α) := by
      simp [sq, show (2 * c α) / 2 = c α by omega]
    rw [this]; exact ⟨hmem, hne⟩
  · push Not at hne
    have hsing : ∀ β, c β = c α ↔ β = α := fun β => by
      have := congrFun hne β
      simpa [cls, z] using this
    have hrep : rep c (c α) = α := by
      have h : ∃ β, c β = c α := ⟨α, rfl⟩
      simp only [rep, h, dite_true]
      exact (hsing _).1 h.choose_spec
    refine ⟨2 * c α + 1, ?_⟩
    have : sq c γ₀ γ₁ (2 * c α + 1) = cls' c γ₀ γ₁ (c α) := by
      have : ¬ Even (2 * c α + 1) := by simp
      simp [sq, this, show (2 * c α + 1) / 2 = c α by omega]
    rw [this]
    refine ⟨fun β hβ => ?_, fun h => ?_⟩
    · have h0 : β ≠ γ₀ := fun e => hγ₀ (c α) (by rw [hrep, ← e]; exact hβ)
      have h1 : β ≠ γ₁ := fun e => hγ₁ (c α) (by rw [hrep, ← e]; exact hβ)
      have := hmem β hβ
      simp only [cls'] at this ⊢
      simp [h0, h1, this]
    · have h0 := congrFun h γ₀
      have h1 := congrFun h γ₁
      simp only [cls', z] at h0 h1
      by_cases e : γ₀ = α
      · subst e; simp [Ne.symm hγ] at h1
      · simp [e] at h0

/-- Each `z α` is separated from the other points of the family by the finite set
`sepSet c γ₀ γ₁ α`. -/
theorem sq_sep (α : Idx) (hγ : γ₀ ≠ γ₁) (k : ℕ) (hk : sq c γ₀ γ₁ k ≠ z α) :
    ∃ β ∈ sepSet c γ₀ γ₁ α, sq c γ₀ γ₁ k β ≠ z α β := by
  by_cases he : Even k
  · simp only [sq, he, ite_true] at hk ⊢
    set m := k / 2
    by_cases hm : m = c α
    · -- the class of `α` has a second element
      have hex : ∃ β, β ≠ α ∧ c β = c α := by
        by_contra! h
        apply hk
        funext β
        by_cases hβ : β = α
        · subst hβ; simp [cls, z, hm]
        · simp [cls, z, hβ, hm, h β hβ]
      refine ⟨other c α, by simp [sepSet], ?_⟩
      have hspec := hex.choose_spec
      simp only [other, hex, dite_true, cls, z, hm, hspec.2, hspec.1]
      simp
    · exact ⟨α, by simp [sepSet], by simp [cls, z, Ne.symm hm]⟩
  · simp only [sq, he, ite_false] at hk ⊢
    by_cases e : α = γ₀
    · subst e
      exact ⟨γ₁, by simp [sepSet], by simp [cls', z, Ne.symm hγ]⟩
    · exact ⟨γ₀, by simp [sepSet], by simp [cls', z, Ne.symm e]⟩

end TopSet

/-! ### Auxiliary points and the main covering argument -/

open Classical in
/-- A point agreeing with `x` on `G`, equal to `true` at `γ₀, γ₁`, and different from `x`. -/
def yC (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : Cube := fun β =>
  if β ∈ G then x β else if β = γ₀ ∨ β = γ₁ then true else !x β

/-- `yC` agrees with `x` on `G`. -/
theorem yC_mem (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : yC γ₀ γ₁ G x ∈ cyl G x :=
  fun β hβ => by simp [yC, hβ]

/-- `yC` differs from `x`. -/
theorem yC_ne (γ₀ γ₁ : Idx) (G : Finset Idx) (x : Cube) : yC γ₀ γ₁ G x ≠ x := by
  obtain ⟨β, hβ⟩ := exists_not_mem_of_countable
    ((G.finite_toSet.union (toFinite {γ₀, γ₁})).countable)
  simp only [mem_union, Finset.mem_coe, mem_insert_iff, mem_singleton_iff, not_or] at hβ
  intro h
  have := congrFun h β
  simp [yC, hβ.1, hβ.2.1, hβ.2.2] at this

/-- `yC` is `true` at `γ₀` and `γ₁` when they are not in `G`. -/
theorem yC_γ {γ₀ γ₁ γ : Idx} {G : Finset Idx} (x : Cube) (hγ : γ ∉ G) (h : γ = γ₀ ∨ γ = γ₁) :
    yC γ₀ γ₁ G x γ = true := by
  simp [yC, hγ, h]

/-- A point of the duplicate that is not inner is outer. -/
theorem eq_outer_of_ne_inner {l : Dup} (h : l ≠ inner (fst l)) : l = outer (fst l) := by
  induction l using AlexandroffDuplicate.induction with
  | inner y => exact (h rfl).elim
  | outer y => rfl

/-- Every dense set contains the outer points of the levels. -/
theorem mem_of_dense_of_outer {D : Set Space} (hD : Dense D) (x : Cube) (n : ℕ) :
    pt (outer x) n ∈ D := by
  obtain ⟨p, hp, hpD⟩ := hD.inter_open_nonempty _ (isOpen_singleton_pt_outer x n)
    (singleton_nonempty _)
  rw [mem_singleton_iff.1 hp] at hpD
  exact hpD

/-- For every open cover and dense set there is a countable closed discrete subset of the dense
set whose star is the whole space. -/
theorem exists_closed_discrete_star (𝒰 : Set (Set Space)) (hU : ∀ U ∈ 𝒰, IsOpen U)
    (hcov : ⋃₀ 𝒰 = univ) (D : Set Space) (hD : Dense D) :
    ∃ E ⊆ D, E.Countable ∧ IsClosed E ∧ IsDiscrete E ∧ starSet E 𝒰 = univ := by
  classical
  have hmem : ∀ p : Space, ∃ U ∈ 𝒰, p ∈ U := fun p => by
    have : p ∈ ⋃₀ 𝒰 := hcov ▸ mem_univ p
    simpa only [mem_sUnion] using this
  choose Uof hUof hpUof using hmem
  have hnhds : ∀ p, Uof p ∈ 𝓝 p := fun p => (hU _ (hUof p)).mem_nhds (hpUof p)
  -- the basic neighbourhoods of the top points
  have htop : ∀ α, ∃ G : Finset Idx, ∃ M ∈ 𝓝 (∞ : OnePoint ℕ), ∀ q : Dup, ∀ k' ∈ M,
      fst q ∈ cyl G (z α) → q ≠ outer (z α) → ∀ h, (⟨(q, k'), h⟩ : Space) ∈ Uof (topPt α) := by
    intro α
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 (hnhds (topPt α))
    obtain ⟨G, M, hM, hG⟩ := exists_basic hu
    exact ⟨G, M, hM, fun q k' hk' hq hne _ => hsub (hG q k' hk' hq hne)⟩
  choose Gt Mt hMt hGt using htop
  -- the basic neighbourhoods of the inner points of the levels
  have hlev : ∀ (n : ℕ) (x : Cube), ∃ G : Finset Idx, ∀ q : Dup, fst q ∈ cyl G x →
      q ≠ outer x → pt q n ∈ Uof (pt (inner x) n) := by
    intro n x
    obtain ⟨u, hu, hsub⟩ := (mem_nhds_subtype _ _ _).1 (hnhds (pt (inner x) n))
    obtain ⟨G, M, hM, hG⟩ := exists_basic hu
    exact ⟨G, fun q hq hne => hsub (hG q _ (mem_of_mem_nhds hM) hq hne)⟩
  choose Gl hGl using hlev
  let B : ℕ → Dup → Set Dup := fun n l =>
    if l = inner (fst l) then {q | fst q ∈ cyl (Gl n (fst l)) (fst l) ∧ q ≠ outer (fst l)}
    else {l}
  have hBopen : ∀ n l, IsOpen (B n l) := by
    intro n l
    by_cases hl : l = inner (fst l)
    · rw [show B n l = _ from ite_eq_left hl]
      exact (isOpen_fst_preimage (isOpen_cyl _ _)).inter (isOpen_compl_singleton_outer _)
    · rw [show B n l = _ from ite_eq_right hl, eq_outer_of_ne_inner hl]
      exact isOpen_singleton_outer _
  have hBmem : ∀ n l, l ∈ B n l := by
    intro n l
    by_cases hl : l = inner (fst l)
    · rw [show B n l = _ from ite_eq_left hl]
      refine ⟨mem_cyl_self _ _, ?_⟩
      rw [hl]; exact inner_ne_outer _ _
    · rw [show B n l = _ from ite_eq_right hl]; exact mem_singleton l
  -- the parts of the levels not covered through the top points
  let R : ℕ → Set Dup := fun n => {l | ∀ α, pt l n ∉ Uof (topPt α)}
  have hRc : ∀ n, IsCompact (R n) := by
    intro n
    refine IsClosed.isCompact ?_
    have : (R n)ᶜ = ⋃ α, (fun l => pt l n) ⁻¹' Uof (topPt α) := by
      ext l; simp [R]
    rw [← isOpen_compl_iff, this]
    exact isOpen_iUnion fun α => (hU _ (hUof _)).preimage (continuous_pt n)
  have hfin : ∀ n, ∃ t : Finset Dup, R n ⊆ ⋃ l ∈ t, B n l := fun n =>
    (hRc n).elim_finite_subcover (B n) (hBopen n) (fun l _ => mem_iUnion.2 ⟨l, hBmem n l⟩)
  choose T hT using hfin
  -- the colouring and the two fresh coordinates
  obtain ⟨c, hc⟩ := exists_coloring (fun α => (Gt α).erase α) (fun α => Finset.notMem_erase α _)
  let Bad : Set Idx :=
    (⋃ n, ⋃ l ∈ T n, (Gl n (fst l) : Set Idx)) ∪ ⋃ m, (Gt (rep c m) : Set Idx)
  have hBad : Bad.Countable :=
    (countable_iUnion fun n => (T n).countable_toSet.biUnion fun l _ =>
      (Gl n (fst l)).countable_toSet).union
      (countable_iUnion fun m => (Gt (rep c m)).countable_toSet)
  obtain ⟨γ₀, h₀⟩ := exists_not_mem_of_countable hBad
  obtain ⟨γ₁, h₁⟩ := exists_not_mem_of_countable (hBad.union (countable_singleton γ₀))
  simp only [mem_union, mem_singleton_iff, not_or] at h₁
  have hγ : γ₀ ≠ γ₁ := Ne.symm h₁.2
  have hBad₀ : ∀ n, ∀ l ∈ T n, γ₀ ∉ Gl n (fst l) := fun n l hl h =>
    h₀ (Or.inl (mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨l, hl, h⟩⟩))
  have hBad₁ : ∀ n, ∀ l ∈ T n, γ₁ ∉ Gl n (fst l) := fun n l hl h =>
    h₁.1 (Or.inl (mem_iUnion.2 ⟨n, mem_iUnion₂.2 ⟨l, hl, h⟩⟩))
  have hrep₀ : ∀ m, γ₀ ∉ Gt (rep c m) := fun m h => h₀ (Or.inr (mem_iUnion.2 ⟨m, h⟩))
  have hrep₁ : ∀ m, γ₁ ∉ Gt (rep c m) := fun m h => h₁.1 (Or.inr (mem_iUnion.2 ⟨m, h⟩))
  set s := sq c γ₀ γ₁ with hs
  -- the chosen points of the levels
  let F : ℕ → Set Dup := fun n => {q | ∃ l ∈ T n,
    (l = inner (fst l) ∧ q = outer (yC γ₀ γ₁ (Gl n (fst l)) (fst l))) ∨
      (l ≠ inner (fst l) ∧ l ∈ R n ∧ q = l)}
  have hFfin : ∀ n, (F n).Finite := by
    intro n
    refine ((T n).finite_toSet.image
      (fun l => outer (yC γ₀ γ₁ (Gl n (fst l)) (fst l)))).union (T n).finite_toSet |>.subset ?_
    rintro q ⟨l, hl, ⟨-, rfl⟩ | ⟨-, -, rfl⟩⟩
    · exact Or.inl ⟨l, hl, rfl⟩
    · exact Or.inr hl
  let E : Set Space := {p | ∃ i j, i < j ∧ p = pt (outer (s i)) j} ∪
    {p | ∃ n, ∃ q ∈ F n, p = pt q n}
  have hEouter : ∀ p ∈ E, ∃ x n, p = pt (outer x) n := by
    rintro p (⟨i, j, -, rfl⟩ | ⟨n, q, ⟨l, -, ⟨-, rfl⟩ | ⟨hl, -, rfl⟩⟩, rfl⟩)
    · exact ⟨_, _, rfl⟩
    · exact ⟨_, _, rfl⟩
    · exact ⟨_, n, by rw [← eq_outer_of_ne_inner hl]⟩
  refine ⟨E, fun p hp => ?_, ?_, ?_, ?_, ?_⟩
  · obtain ⟨x, n, rfl⟩ := hEouter p hp
    exact mem_of_dense_of_outer hD x n
  · refine Countable.union ?_ ?_
    · refine (countable_range fun ij : ℕ × ℕ => pt (outer (s ij.1)) ij.2).mono ?_
      rintro p ⟨i, j, -, rfl⟩
      exact ⟨(i, j), rfl⟩
    · refine (countable_iUnion fun n => ((hFfin n).image fun q => pt q n).countable).mono ?_
      rintro p ⟨n, q, hq, rfl⟩
      exact mem_iUnion.2 ⟨n, q, hq, rfl⟩
  · -- closedness
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro p hp
    rcases pt_or_top p with ⟨l, n, rfl⟩ | ⟨α, rfl⟩
    · let Fn : Set Space := {p | ∃ i < n, p = pt (outer (s i)) n} ∪ (fun q => pt q n) '' F n
      have hFn : Fn.Finite := by
        refine Finite.union ?_ ((hFfin n).image _)
        refine ((finite_lt_nat n).image fun i => pt (outer (s i)) n).subset ?_
        rintro p ⟨i, hi, rfl⟩
        exact ⟨i, hi, rfl⟩
      have hEn : E ∩ level n ⊆ Fn := by
        rintro e ⟨⟨i, j, hij, rfl⟩ | ⟨m, q, hq, rfl⟩, he⟩
        · have : j = n := by simpa [level, pt] using he
          subst this
          exact Or.inl ⟨i, hij, rfl⟩
        · have : m = n := by simpa [level, pt] using he
          subst this
          exact Or.inr ⟨q, hq, rfl⟩
      have hFnE : Fn ⊆ E := by
        rintro e (⟨i, hi, rfl⟩ | ⟨q, hq, rfl⟩)
        · exact Or.inl ⟨i, n, hi, rfl⟩
        · exact Or.inr ⟨n, q, hq, rfl⟩
      refine mem_of_superset ((isOpen_level n).inter hFn.isClosed.isOpen_compl |>.mem_nhds
        ⟨pt_mem_level l n, fun h => hp (hFnE h)⟩) ?_
      rintro e ⟨he, heF⟩ heE
      exact heF (hEn ⟨heE, he⟩)
    · let Y : Set (Dup × OnePoint ℕ) :=
        ({q | fst q ∈ cyl (Gt α ∪ sepSet c γ₀ γ₁ α) (z α)} ∩ {outer (z α)}ᶜ) ×ˢ Mt α
      have hY : Y ∈ 𝓝 ((topPt α : Space) : Dup × OnePoint ℕ) :=
        prod_mem_nhds (((isOpen_fst_preimage (isOpen_cyl _ _)).inter
          (isOpen_compl_singleton_outer _)).mem_nhds ⟨mem_cyl_self _ _, inner_ne_outer _ _⟩)
          (hMt α)
      refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds hY) ?_
      rintro e ⟨⟨hcyl, hne⟩, hM⟩ heE
      have hcyl' : ∀ β, β ∈ Gt α ∨ β ∈ sepSet c γ₀ γ₁ α → fst e.val.1 β = z α β :=
        fun β hβ => hcyl β (Finset.mem_union.2 hβ)
      rcases heE with ⟨i, j, -, rfl⟩ | ⟨n, q, ⟨l, hl, ⟨hli, rfl⟩ | ⟨hli, hlR, hql⟩⟩, rfl⟩
      · have hne' : s i ≠ z α := fun h => hne (by simp [pt, h])
        obtain ⟨β, hβ, hβne⟩ := sq_sep α hγ i hne'
        exact hβne (hcyl' β (Or.inr hβ))
      · have e0 := hcyl' γ₀ (Or.inr (by simp [sepSet]))
        have e1 := hcyl' γ₁ (Or.inr (by simp [sepSet]))
        simp only [pt, fst_outer] at e0 e1
        rw [yC_γ _ (hBad₀ n l hl) (Or.inl rfl)] at e0
        rw [yC_γ _ (hBad₁ n l hl) (Or.inr rfl)] at e1
        simp [z] at e0 e1
        exact hγ (e0.trans e1.symm)
      · have hqR : q ∈ R n := hql ▸ hlR
        exact hqR α (hGt α q _ hM (fun β hβ => hcyl' β (Or.inl hβ)) hne _)
  · -- discreteness
    rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    rintro ⟨p, hp⟩
    obtain ⟨x, n, rfl⟩ := hEouter p hp
    have : ({⟨pt (outer x) n, hp⟩} : Set E) = Subtype.val ⁻¹' {pt (outer x) n} := by
      ext ⟨q, hq⟩; simp [Subtype.ext_iff]
    rw [this]
    exact (isOpen_singleton_pt_outer x n).preimage continuous_subtypeVal
  · -- the star is everything
    have hhit : ∀ α, (E ∩ Uof (topPt α)).Nonempty := by
      intro α
      obtain ⟨k, hk, hkne⟩ := sq_reach (Gt := Gt) hc hγ hrep₀ hrep₁ α
      obtain ⟨m, hm⟩ := eventually_coe_mem (hMt α)
      refine ⟨pt (outer (s k)) (max m (k + 1)), Or.inl ⟨k, _, by omega, rfl⟩, ?_⟩
      exact hGt α (outer (s k)) _ (hm _ (le_max_left _ _)) hk (by simpa using hkne) _
    refine eq_univ_of_forall fun p => ?_
    have key : ∃ U ∈ 𝒰, (E ∩ U).Nonempty ∧ p ∈ U := by
      rcases pt_or_top p with ⟨l, n, rfl⟩ | ⟨α, rfl⟩
      · by_cases h : ∃ α, pt l n ∈ Uof (topPt α)
        · obtain ⟨α, hα⟩ := h
          exact ⟨_, hUof _, hhit α, hα⟩
        · push Not at h
          obtain ⟨l', hl'T, hlB⟩ := mem_iUnion₂.1 (hT n (show l ∈ R n from h))
          by_cases hli : l' = inner (fst l')
          · rw [show B n l' = _ from ite_eq_left hli] at hlB
            have hl'U := hGl n (fst l') l hlB.1 hlB.2
            refine ⟨_, hUof _, ⟨pt (outer (yC γ₀ γ₁ (Gl n (fst l')) (fst l'))) n,
              Or.inr ⟨n, _, ⟨l', hl'T, Or.inl ⟨hli, rfl⟩⟩, rfl⟩, ?_⟩, hl'U⟩
            exact hGl n (fst l') _ (yC_mem _ _ _ _)
              (by simpa using yC_ne γ₀ γ₁ (Gl n (fst l')) (fst l'))
          · rw [show B n l' = _ from ite_eq_right hli, mem_singleton_iff] at hlB
            exact ⟨_, hUof _, ⟨pt l n, Or.inr ⟨n, l, ⟨l', hl'T, Or.inr ⟨hli, hlB ▸ h, hlB⟩⟩,
              rfl⟩, hpUof _⟩, hpUof _⟩
      · exact ⟨_, hUof _, hhit α, hpUof _⟩
    obtain ⟨U, hU𝒰, hEU, hpU⟩ := key
    exact mem_sUnion.2 ⟨U, ⟨hU𝒰, hEU⟩, hpU⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3062

end

end
end _Consolidated_010

-- Source: TbeOp3190/Reduction.lean
section _Consolidated_011

/-!
# From a condensation to a good code

Let `f : C_p(X) → Y` be a continuous bijection onto a Hausdorff `σ`-compact space, `ℚ ⊆ X ⊆ ℝ`.

* Using the countable network of `C_p(X)`, `Y` has a countable family `O` of open sets separating
  its points in the Hausdorff sense (`exists_separating`).
* Each compact subset of `Y` is second countable: it embeds into the countable power of the
  Sierpiński space by `y ↦ (y ∈ O k)ₖ` (`secondCountable_of_isCompact`). Hence it is Polish, and
  by the Lusin–Souslin theorem the injective Borel map `y ↦ (y ∈ O k)ₖ` into the Cantor space
  sends `Y` onto a Borel set (`measurableSet_range_encode`).
* Each `f⁻¹(O k)` is a countable union of rational boxes; the countably many points involved
  together with the rationals are enumerated by `d`, and the boxes are rewritten as rational
  boxes of `ℝ^ℕ`. This gives a good code for `X` (`exists_good_code`).

These steps replace the paper's reduction to a second-countable target, its Borel injection of a
countable union of metrizable compacta onto a `σ`-compact metrizable space, and its use of
Kuratowski's extension theorem for Borel maps.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

section Separating

variable {Y : Type*} [TopologicalSpace Y]

/-- A family of sets separates the points of `Y` in the Hausdorff sense. -/
def Separating (O : ℕ → Set Y) : Prop :=
  ∀ y y', y ≠ y' → ∃ k k', y ∈ O k ∧ y' ∈ O k' ∧ Disjoint (O k) (O k')

/-- A Hausdorff continuous image of `C_p(X)` has a countable family of open sets separating its
points. -/
theorem exists_separating [T2Space Y] {X : Set ℝ} {f : CpSpace X → Y} (hf : Continuous f)
    (hs : Surjective f) : ∃ O : ℕ → Set Y, (∀ k, IsOpen (O k)) ∧ Separating O := by
  let J := Finset (ℚ × ℚ × ℚ × ℚ) × Finset (ℚ × ℚ × ℚ × ℚ)
  have key : ∀ j : J, ∃ V : Set Y × Set Y, IsOpen V.1 ∧ IsOpen V.2 ∧
      ((∃ W W' : Set Y, IsOpen W ∧ IsOpen W' ∧ Disjoint W W' ∧ f '' net X j.1 ⊆ W ∧
        f '' net X j.2 ⊆ W') →
        Disjoint V.1 V.2 ∧ f '' net X j.1 ⊆ V.1 ∧ f '' net X j.2 ⊆ V.2) := by
    intro j
    by_cases h : ∃ W W' : Set Y, IsOpen W ∧ IsOpen W' ∧ Disjoint W W' ∧ f '' net X j.1 ⊆ W ∧
        f '' net X j.2 ⊆ W'
    · obtain ⟨W, W', hW, hW', hd, h1, h2⟩ := h
      exact ⟨(W, W'), hW, hW', fun _ ↦ ⟨hd, h1, h2⟩⟩
    · exact ⟨(univ, univ), isOpen_univ, isOpen_univ, fun h' ↦ (h h').elim⟩
  choose V hV using key
  let Fam : J × Bool → Set Y := fun p ↦ if p.2 then (V p.1).1 else (V p.1).2
  obtain ⟨φ, hφ⟩ := exists_surjective_nat (J × Bool)
  refine ⟨Fam ∘ φ, fun k ↦ ?_, fun y y' hne ↦ ?_⟩
  · simp only [comp_apply, Fam]
    split_ifs
    · exact (hV _).1
    · exact (hV _).2.1
  obtain ⟨W, W', hW, hW', hyW, hyW', hd⟩ := t2_separation hne
  obtain ⟨s, hys, hsW⟩ := exists_net_image hf hs hW hyW
  obtain ⟨s', hys', hsW'⟩ := exists_net_image hf hs hW' hyW'
  have hP := (hV (s, s')).2.2 ⟨W, W', hW, hW', hd, hsW, hsW'⟩
  obtain ⟨k, hk⟩ := hφ ((s, s'), true)
  obtain ⟨k', hk'⟩ := hφ ((s, s'), false)
  refine ⟨k, k', ?_, ?_, ?_⟩
  · simp only [comp_apply, hk, Fam, ite_true]
    exact hP.2.1 hys
  · simp only [comp_apply, hk', Fam, Bool.false_eq_true, ite_false]
    exact hP.2.2 hys'
  · simp only [comp_apply, hk, hk', Fam, ite_true, Bool.false_eq_true, ite_false]
    exact hP.1

/-- A compact subset of a space with a countable separating family of open sets is second
countable. -/
theorem secondCountable_of_isCompact {O : ℕ → Set Y} (hO : ∀ k, IsOpen (O k))
    (hsep : Separating O) {L : Set Y} (hL : IsCompact L) : SecondCountableTopology L := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL
  let Ψ : L → (ℕ → Prop) := fun y k ↦ (y : Y) ∈ O k
  have hΨ : Continuous Ψ := continuous_pi fun k ↦
    isOpen_iff_continuous_mem.mp ((hO k).preimage continuous_subtypeVal)
  have hinj : Injective Ψ := by
    intro y y' he
    by_contra hne
    obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' fun h ↦ hne (Subtype.ext h)
    have : (y' : Y) ∈ O k := by
      have := congrFun he k
      simp only [Ψ] at this
      exact this ▸ hk
    exact disjoint_left.mp hd this hk'
  have hopen (k : ℕ) : IsOpen {p : ℕ → Prop | p k} :=
    isOpen_iff_continuous_mem.mpr (continuous_apply k)
  have : T2Space (range Ψ) := by
    refine ⟨fun a b hab ↦ ?_⟩
    obtain ⟨_, y, rfl⟩ := a
    obtain ⟨_, y', rfl⟩ := b
    have hne : (y : Y) ≠ y' := fun h ↦ hab (by rw [Subtype.ext h])
    obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' hne
    refine ⟨Subtype.val ⁻¹' {p | p k}, Subtype.val ⁻¹' {p | p k'},
      (hopen k).preimage continuous_subtypeVal, (hopen k').preimage continuous_subtypeVal,
      hk, hk', ?_⟩
    rw [disjoint_left]
    rintro ⟨_, z, rfl⟩ h1 h2
    exact disjoint_left.mp hd h1 h2
  have hemb : IsClosedEmbedding (rangeFactorization Ψ) :=
    (hΨ.subtype_mk _).isClosedEmbedding fun y y' he ↦ hinj (congrArg Subtype.val he)
  exact hemb.isEmbedding.secondCountableTopology

open Classical in
/-- The encoding of a point by its membership pattern in a sequence of sets. -/
def encode (O : ℕ → Set Y) (y : Y) : ℕ → Bool := fun k ↦ decide (y ∈ O k)

omit [TopologicalSpace Y] in
/-- The encoding by a separating family is injective. -/
theorem encode_injective {O : ℕ → Set Y} (hsep : Separating O) : Injective (encode O) := by
  intro y y' he
  by_contra hne
  obtain ⟨k, k', hk, hk', hd⟩ := hsep y y' hne
  classical
  have := congrFun he k
  simp only [encode, hk, decide_true] at this
  exact disjoint_left.mp hd (of_decide_eq_true this.symm) hk'

/-- The encoding of a compact set by a countable separating family of open sets is Borel. -/
theorem measurableSet_image_encode [T2Space Y] {O : ℕ → Set Y} (hO : ∀ k, IsOpen (O k))
    (hsep : Separating O) {L : Set Y} (hL : IsCompact L) :
    MeasurableSet (encode O '' L) := by
  have : CompactSpace L := isCompact_iff_compactSpace.mp hL
  have : SecondCountableTopology L := secondCountable_of_isCompact hO hsep hL
  have := TopologicalSpace.metrizableSpace_of_t3_secondCountable L
  let := TopologicalSpace.metrizableSpaceMetric L
  let : MeasurableSpace L := borel L
  have : BorelSpace L := ⟨rfl⟩
  have hmeas : Measurable (encode O ∘ Subtype.val : L → ℕ → Bool) := by
    refine measurable_pi_iff.mpr fun k ↦ measurable_to_countable' fun b ↦ ?_
    have ho : IsOpen (Subtype.val ⁻¹' O k : Set L) := (hO k).preimage continuous_subtypeVal
    cases b
    · convert ho.measurableSet.compl using 1
      ext y; simp [encode]
    · convert ho.measurableSet using 1
      ext y; simp [encode]
  have h := MeasurableSet.image_of_measurable_injOn MeasurableSet.univ hmeas
    ((encode_injective hsep).comp Subtype.val_injective).injOn
  rwa [image_univ, range_comp, Subtype.range_coe] at h

/-- The encoding of a `σ`-compact Hausdorff space by a countable separating family of open sets
has Borel range. -/
theorem measurableSet_range_encode [T2Space Y] [SigmaCompactSpace Y] {O : ℕ → Set Y}
    (hO : ∀ k, IsOpen (O k)) (hsep : Separating O) : MeasurableSet (range (encode O)) := by
  rw [← image_univ, ← iUnion_compactCovering, image_iUnion]
  exact MeasurableSet.iUnion fun n ↦
    measurableSet_image_encode hO hsep (isCompact_compactCovering Y n)

end Separating

section Code

variable {X : Set ℝ}

open Classical in
/-- The extension by zero of a continuous function on `X` to a function on `ℝ`. -/
def extend (h : CpSpace X) : ℝ → ℝ := fun t ↦ if ht : t ∈ X then h.val ⟨t, ht⟩ else 0

/-- The extension by zero is continuous on `X`. -/
theorem continuousOn_extend (h : CpSpace X) : ContinuousOn (extend h) X := by
  rw [continuousOn_iff_continuous_domRestrict]
  convert h.property using 1
  funext t
  simp [extend, t.property]

/-- The extension by zero agrees with the function on `X`. -/
theorem extend_of_mem (h : CpSpace X) {t : ℝ} (ht : t ∈ X) : extend h t = h.val ⟨t, ht⟩ := by
  simp [extend, ht]

/-- Every trace of `X` on points of `X` comes from a continuous function on `X`. -/
theorem exists_of_mem_traces {d : ℕ → ℝ} (hd : range d ⊆ X) {z : ℕ → ℝ}
    (hz : z ∈ traces X d) : ∃ h : CpSpace X, extend h ∘ d = z := by
  obtain ⟨g, hg, rfl⟩ := hz
  refine ⟨⟨X.domRestrict g, continuousOn_iff_continuous_domRestrict.mp hg⟩, ?_⟩
  funext n
  exact extend_of_mem (X := X) _ (hd ⟨n, rfl⟩)

/-- A condensation of `C_p(X)` onto a Hausdorff `σ`-compact space gives a good code `c` for `X`
with `ℚ ⊆ range c.d ⊆ X`. -/
theorem exists_good_code (hQX : range ((↑) : ℚ → ℝ) ⊆ X) {Y : Type*} [TopologicalSpace Y]
    [T2Space Y] [SigmaCompactSpace Y] {f : CpSpace X → Y} (hf : Continuous f)
    (hb : Bijective f) :
    ∃ c : Code, range c.d ⊆ X ∧ range ((↑) : ℚ → ℝ) ⊆ range c.d ∧ Good c X := by
  classical
  obtain ⟨O, hO, hsep⟩ := exists_separating hf hb.2
  have hcov (k : ℕ) := exists_countable_cbox_cover ((hO k).preimage hf)
  choose F hFc hF using hcov
  let D : Set ℝ := range ((↑) : ℚ → ℝ) ∪
    ⋃ k, ⋃ b ∈ F k, (fun t : X × ℚ × ℚ ↦ (t.1 : ℝ)) '' (b : Set (X × ℚ × ℚ))
  have hDc : D.Countable := (countable_range _).union (countable_iUnion fun k ↦
    (hFc k).biUnion fun b _ ↦ (b.finite_toSet.image _).countable)
  have hDX : D ⊆ X := by
    rintro x (hx | hx)
    · exact hQX hx
    · simp only [mem_iUnion, mem_image] at hx
      obtain ⟨_, _, _, t, _, rfl⟩ := hx
      exact t.1.property
  have hDne : D.Nonempty := ⟨0, Or.inl ⟨0, by simp⟩⟩
  obtain ⟨d, hd⟩ := hDc.exists_eq_range hDne
  let idx : ℝ → ℕ := invFun d
  have hidx {x : ℝ} (hx : x ∈ D) : d (idx x) = x := by
    rw [hd] at hx; exact invFun_eq hx
  have hpt {k : ℕ} {b : Finset (X × ℚ × ℚ)} (hb : b ∈ F k) {t : X × ℚ × ℚ} (ht : t ∈ b) :
      (t.1 : ℝ) ∈ D :=
    Or.inr (mem_iUnion.mpr ⟨k, mem_biUnion hb ⟨t, ht, rfl⟩⟩)
  let tr : Finset (X × ℚ × ℚ) → Finset (ℕ × ℚ × ℚ) :=
    fun b ↦ b.image fun t ↦ (idx t.1, t.2.1, t.2.2)
  let c : Code := ⟨d, fun k ↦ tr '' F k, range (encode O), measurableSet_range_encode hO hsep⟩
  have hdX : range d ⊆ X := hd ▸ hDX
  -- Membership of a trace in the `k`-th set of the code.
  have hkey (h : CpSpace X) (k : ℕ) : extend h ∘ d ∈ c.set k ↔ f h ∈ O k := by
    have hval {b : Finset (X × ℚ × ℚ)} (hb : b ∈ F k) {t : X × ℚ × ℚ} (ht : t ∈ b) :
        (extend h ∘ d) (idx t.1) = h.val t.1 := by
      simp only [comp_apply, hidx (hpt hb ht), extend_of_mem h t.1.property]
    change extend h ∘ d ∈ ⋃ b' ∈ tr '' F k, ratBox b' ↔ h ∈ f ⁻¹' O k
    rw [hF k]
    simp only [mem_iUnion, exists_prop, mem_image]
    constructor
    · rintro ⟨_, ⟨b, hb, rfl⟩, hz⟩
      refine ⟨b, hb, fun t ht ↦ ?_⟩
      have := hz _ (Finset.mem_image.mpr ⟨t, ht, rfl⟩)
      rwa [hval hb ht] at this
    · rintro ⟨b, hb, hh⟩
      refine ⟨tr b, ⟨b, hb, rfl⟩, fun t' ht' ↦ ?_⟩
      obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp ht'
      rw [hval hb ht]
      exact hh t ht
  have henc (h : CpSpace X) : c.enc (extend h ∘ d) = encode O (f h) := by
    funext k
    simp only [Code.enc, encode, hkey h k]
  refine ⟨c, hdX, hd ▸ subset_union_left, ?_, ?_⟩
  · intro z₁ hz₁ z₂ hz₂ he
    obtain ⟨h₁, rfl⟩ := exists_of_mem_traces hdX hz₁
    obtain ⟨h₂, rfl⟩ := exists_of_mem_traces hdX hz₂
    rw [henc, henc] at he
    rw [hb.1 (encode_injective hsep he)]
  · apply subset_antisymm
    · rintro _ ⟨z, hz, rfl⟩
      obtain ⟨h, rfl⟩ := exists_of_mem_traces hdX hz
      exact ⟨f h, (henc h).symm⟩
    · rintro _ ⟨y, rfl⟩
      obtain ⟨h, rfl⟩ := hb.2 y
      exact ⟨extend h ∘ d, ⟨extend h, continuousOn_extend h, rfl⟩, henc h⟩

end Code

end TopologyByExample.OpenProblems.Solutions.TbeOp3190

end
end _Consolidated_011

-- Source: TbeOp3749/NoWeakSelection.lean
section _Consolidated_012

/-!
# No continuous weak selection on the sine curve with two limit points

Let `X = G ∪ {(0, 1), (0, -1)}`, `G` the graph of `g(t) = (t, sin t⁻¹)` over `(0, 1]`, and suppose
`f` is a continuous weak selection on `X`. The set `D = {(s, t) : 0 < s < t ≤ 1}` is convex, hence
connected. The sets of `(s, t) ∈ D` with `f(g s, g t) = g s`, respectively `= g t`, are closed in
`D` (equalizers of continuous maps into a Hausdorff space), disjoint (as `g s ≠ g t`) and cover
`D`. So `f` picks the point of smaller parameter for every pair, or the point of larger parameter
for every pair.

Now take `uₖ = (π / 2 + 2πk)⁻¹` and `vₖ = (3π / 2 + 2πk)⁻¹`, so that `g uₖ → (0, 1)`,
`g vₖ → (0, -1)` and `uₖ₊₁ < vₖ < uₖ`. Both pairs `(g uₖ, g vₖ)` and `(g uₖ₊₁, g vₖ)` tend to
`((0, 1), (0, -1))`, and `f` takes the point `g vₖ` on one of them and a point `g uₖ` or `g uₖ₊₁`
on the other. Continuity of `f` would make `f((0, 1), (0, -1))` equal to both `(0, 1)` and
`(0, -1)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3749

/-- The parameter region `{(s, t) : 0 < s < t ≤ 1}`. -/
def region : Set (ℝ × ℝ) := {p | 0 < p.1 ∧ p.1 < p.2 ∧ p.2 ≤ 1}

/-- The parameter region is convex. -/
theorem convex_region : Convex ℝ region := by
  intro x hx y hy a b ha hb hab
  obtain ⟨hx1, hx2, hx3⟩ := hx
  obtain ⟨hy1, hy2, hy3⟩ := hy
  simp only [region, mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]
  rcases ha.lt_or_eq with ha' | rfl
  · refine ⟨by positivity, by nlinarith, by nlinarith⟩
  · simp only [zero_add] at hab
    subst hab
    simp only [zero_mul, one_mul, zero_add]
    exact ⟨hy1, hy2, hy3⟩

/-- The point of smaller parameter of a pair in the region. -/
noncomputable def ptL (d : region) : Space :=
  pt ⟨d.val.1, d.property.1, d.property.2.1.le.trans d.property.2.2⟩

/-- The point of larger parameter of a pair in the region. -/
noncomputable def ptR (d : region) : Space :=
  pt ⟨d.val.2, d.property.1.trans d.property.2.1, d.property.2.2⟩

/-- The smaller-parameter point depends continuously on the pair. -/
theorem continuous_ptL : Continuous ptL :=
  continuous_pt.comp ((continuous_fst.comp continuous_subtypeVal).subtype_mk _)

/-- The larger-parameter point depends continuously on the pair. -/
theorem continuous_ptR : Continuous ptR :=
  continuous_pt.comp ((continuous_snd.comp continuous_subtypeVal).subtype_mk _)

/-- The two points of a pair in the region are distinct. -/
theorem ptL_ne_ptR (d : region) : ptL d ≠ ptR d := fun h ↦
  d.property.2.1.ne (congrArg Subtype.val (pt_injective h))

/-- A continuous weak selection picks the point of smaller parameter for every pair, or the point
of larger parameter for every pair. -/
theorem dichotomy (f : Space × Space → Space) (hf : Continuous f)
    (hsel : ∀ x y, f (x, y) = x ∨ f (x, y) = y) :
    (∀ d : region, f (ptL d, ptR d) = ptL d) ∨ (∀ d : region, f (ptL d, ptR d) = ptR d) := by
  have : PreconnectedSpace region := Subtype.preconnectedSpace convex_region.isPreconnected
  have hc : Continuous fun d : region ↦ f (ptL d, ptR d) :=
    hf.comp (continuous_ptL.prodMk continuous_ptR)
  have hcompl : {d : region | f (ptL d, ptR d) = ptL d}ᶜ =
      {d : region | f (ptL d, ptR d) = ptR d} := by
    ext d
    simp only [mem_compl_iff, mem_ofPred_eq]
    constructor
    · exact fun h ↦ (hsel _ _).resolve_left h
    · exact fun h h' ↦ ptL_ne_ptR d (h'.symm.trans h)
  have hclopen : IsClopen {d : region | f (ptL d, ptR d) = ptL d} := by
    refine ⟨isClosed_eq hc continuous_ptL, ?_⟩
    rw [← isClosed_compl_iff, hcompl]
    exact isClosed_eq hc continuous_ptR
  rcases isClopen_iff.1 hclopen with h | h
  · right
    intro d
    have : d ∈ {d : region | f (ptL d, ptR d) = ptL d}ᶜ := by rw [h]; exact notMem_empty d
    rw [hcompl] at this
    exact this
  · left
    intro d
    have : d ∈ {d : region | f (ptL d, ptR d) = ptL d} := by rw [h]; exact mem_univ d
    exact this

/-- The space `G ∪ {(0, 1), (0, -1)}` admits no continuous weak selection. -/
theorem not_hasWeakSelection : ¬ HasWeakSelection Space := by
  rintro ⟨f, hf, hsym, hsel⟩
  let d₁ : ℕ → region := fun k ↦ ⟨(v k, u k), (v_mem k).1, v_lt_u k, (u_mem k).2⟩
  let d₂ : ℕ → region := fun k ↦ ⟨(u (k + 1), v k), (u_mem (k + 1)).1, u_succ_lt_v k, (v_mem k).2⟩
  have hL₁ : ∀ k, ptL (d₁ k) = pt ⟨v k, v_mem k⟩ := fun _ ↦ rfl
  have hR₁ : ∀ k, ptR (d₁ k) = pt ⟨u k, u_mem k⟩ := fun _ ↦ rfl
  have hL₂ : ∀ k, ptL (d₂ k) = pt ⟨u (k + 1), u_mem (k + 1)⟩ := fun _ ↦ rfl
  have hR₂ : ∀ k, ptR (d₂ k) = pt ⟨v k, v_mem k⟩ := fun _ ↦ rfl
  have hlim₁ : Tendsto (fun k ↦ f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩)) atTop
      (𝓝 (f (topPt, botPt))) :=
    (hf.tendsto _).comp (tendsto_pt_u.prodMk_nhds tendsto_pt_v)
  have hlim₂ : Tendsto (fun k ↦ f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩)) atTop
      (𝓝 (f (topPt, botPt))) :=
    (hf.tendsto _).comp (tendsto_pt_u_succ.prodMk_nhds tendsto_pt_v)
  rcases dichotomy f hf hsel with h | h
  · have e₁ : ∀ k, f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩) = pt ⟨v k, v_mem k⟩ := fun k ↦ by
      rw [hsym, ← hL₁, ← hR₁, h]
    have e₂ : ∀ k, f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩) =
        pt ⟨u (k + 1), u_mem (k + 1)⟩ := fun k ↦ by
      rw [← hL₂, ← hR₂, h]
    simp only [e₁] at hlim₁
    simp only [e₂] at hlim₂
    exact topPt_ne_botPt ((tendsto_nhds_unique tendsto_pt_u_succ hlim₂).trans
      (tendsto_nhds_unique hlim₁ tendsto_pt_v))
  · have e₁ : ∀ k, f (pt ⟨u k, u_mem k⟩, pt ⟨v k, v_mem k⟩) = pt ⟨u k, u_mem k⟩ := fun k ↦ by
      rw [hsym, ← hL₁, ← hR₁, h]
    have e₂ : ∀ k, f (pt ⟨u (k + 1), u_mem (k + 1)⟩, pt ⟨v k, v_mem k⟩) =
        pt ⟨v k, v_mem k⟩ := fun k ↦ by
      rw [← hL₂, ← hR₂, h]
    simp only [e₁] at hlim₁
    simp only [e₂] at hlim₂
    exact topPt_ne_botPt ((tendsto_nhds_unique tendsto_pt_u hlim₁).trans
      (tendsto_nhds_unique hlim₂ tendsto_pt_v))

end TopologyByExample.OpenProblems.Solutions.TbeOp3749

end
end _Consolidated_012

-- Source: TbeOp4200/Concrete.lean
section _Consolidated_013

/-!
# The neighbourhood data of Brandenburg and Mysior's space

Let `α` be a type and `Z : (ℕ → α) → ℤ` a partition of the sequences into classes `Z⁻¹{i}`. On
`P = (ℕ → α) × (ℕ → α)` the points with distinct coordinates are isolated, and a diagonal point
`(x, x)` has the basic neighbourhoods `U n x`, consisting of `(x, x)`, the points `(x, z)` with `z`
in the next class and agreeing with `x` on the first `n` terms, and the points `(z, x)` with `z`
in the previous class and agreeing with `x` on the first `n` terms. The punctured neighbourhoods
of the two ends are the unions of the `U n x` over the classes below `-n`, respectively above `n`.

This is the space `S` of Lemma 2 of H. Brandenburg and A. Mysior, *For every Hausdorff space Y
there exists a non-trivial Moore space on which all continuous functions into Y are constant*,
Pacific J. Math. 111 (1984) 1–8, without its two end points, with two changes made by the agents:
the metric condition `d(x, z) < 1/n` is replaced by agreement on the first `n` terms, and the
horizontal and vertical parts of `U n x` use only the adjacent class. We check the axioms of
`NbhdData`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.BrandenburgMysior

section Agree

variable {α : Type}

/-- Agreement on `m` terms gives agreement on fewer terms. -/
theorem Agree.mono {m n : ℕ} {x z : ℕ → α} (h : Agree m x z) (hnm : n ≤ m) : Agree n x z :=
  fun i hi => h i (by omega)

/-- Agreement is symmetric. -/
theorem Agree.symm {n : ℕ} {x z : ℕ → α} (h : Agree n x z) : Agree n z x :=
  fun i hi => (h i hi).symm

/-- Distinct sequences disagree within some initial segment. -/
theorem exists_not_agree {x z : ℕ → α} (h : x ≠ z) : ∃ n, ¬Agree n x z := by
  obtain ⟨i, hi⟩ := Function.ne_iff.1 h
  exact ⟨i + 1, fun ha => hi (ha i (by omega))⟩

end Agree

variable {α : Type} (Z : (ℕ → α) → ℤ)

/-- The basic neighbourhoods of a diagonal point `(x, x)`. -/
def U (n : ℕ) (x : ℕ → α) : Set ((ℕ → α) × (ℕ → α)) :=
  {q | q = (x, x) ∨ (q.1 = x ∧ Z q.2 = Z x + 1 ∧ Agree n x q.2) ∨
    (q.2 = x ∧ Z q.1 + 1 = Z x ∧ Agree n x q.1)}

variable {Z}

/-- The neighbourhoods `U n x` decrease with `n`. -/
theorem U_anti {m n : ℕ} (h : n ≤ m) (x : ℕ → α) : U Z m x ⊆ U Z n x := by
  rintro q (hq | ⟨h1, h2, h3⟩ | ⟨h1, h2, h3⟩)
  exacts [Or.inl hq, Or.inr (Or.inl ⟨h1, h2, h3.mono h⟩), Or.inr (Or.inr ⟨h1, h2, h3.mono h⟩)]

/-- `(x, x)` lies in each of its neighbourhoods. -/
theorem self_mem_U (n : ℕ) (x : ℕ → α) : (x, x) ∈ U Z n x := Or.inl rfl

/-- The horizontal part of `U n x`. -/
theorem horiz_mem_U {n : ℕ} {x z : ℕ → α} (hz : Z z = Z x + 1) (ha : Agree n x z) :
    (x, z) ∈ U Z n x := Or.inr (Or.inl ⟨rfl, hz, ha⟩)

/-- The vertical part of `U n z`. -/
theorem vert_mem_U {n : ℕ} {x z : ℕ → α} (hz : Z x + 1 = Z z) (ha : Agree n z x) :
    (x, z) ∈ U Z n z := Or.inr (Or.inr ⟨rfl, hz, ha⟩)

/-- The classes of the coordinates of a point of `U n x`. -/
theorem Z_of_mem_U {n : ℕ} {x : ℕ → α} {q : (ℕ → α) × (ℕ → α)} (hq : q ∈ U Z n x) :
    Z x - 1 ≤ Z q.1 ∧ Z q.1 ≤ Z x ∧ Z x ≤ Z q.2 ∧ Z q.2 ≤ Z x + 1 := by
  rcases hq with rfl | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩
  · simp
  · rw [h1]; omega
  · rw [h1]; omega

/-- The only diagonal point of `U n x` is `(x, x)`. -/
theorem diag_mem_U {n : ℕ} {x y : ℕ → α} (h : (y, y) ∈ U Z n x) : y = x := by
  rcases h with h | ⟨h1, h2, -⟩ | ⟨h1, h2, -⟩
  · exact (Prod.mk.inj h).1
  · simp only at h1 h2; rw [h1] at h2; omega
  · simp only at h1 h2; rw [h1] at h2; omega

/-- An off-diagonal point of `U n x` has `x` as a coordinate, and its coordinates agree on the
first `n` terms. -/
theorem off_mem_U {n : ℕ} {x : ℕ → α} {q : (ℕ → α) × (ℕ → α)} (hq : q ∈ U Z n x)
    (hne : q.1 ≠ q.2) : (q.1 = x ∨ q.2 = x) ∧ Agree n q.1 q.2 := by
  rcases hq with rfl | ⟨h1, -, h3⟩ | ⟨h1, -, h3⟩
  · exact absurd rfl hne
  · exact ⟨Or.inl h1, h1 ▸ h3⟩
  · exact ⟨Or.inr h1, (h1 ▸ h3).symm⟩

variable (Z)

open Classical in
/-- The basic neighbourhoods of the points of `P`. -/
noncomputable def Bc (n : ℕ) (q : (ℕ → α) × (ℕ → α)) : Set ((ℕ → α) × (ℕ → α)) :=
  if q.1 = q.2 then U Z n q.1 else {q}

/-- Punctured neighbourhoods of the upper end. -/
def Upc (n : ℕ) : Set ((ℕ → α) × (ℕ → α)) := {q | ∃ x, (n : ℤ) < Z x ∧ q ∈ U Z n x}

/-- Punctured neighbourhoods of the lower end. -/
def Umc (n : ℕ) : Set ((ℕ → α) × (ℕ → α)) := {q | ∃ x, Z x < -(n : ℤ) ∧ q ∈ U Z n x}

variable {Z}

/-- The basic neighbourhoods of a diagonal point. -/
theorem Bc_diag (n : ℕ) (x : ℕ → α) : Bc Z n (x, x) = U Z n x := by simp [Bc]

/-- Off-diagonal points are isolated. -/
theorem Bc_off {n : ℕ} {q : (ℕ → α) × (ℕ → α)} (h : q.1 ≠ q.2) : Bc Z n q = {q} := by
  simp [Bc, h]

/-- A diagonal point of `U n x` is `(x, x)`. -/
theorem eq_of_mem_U_diag {n : ℕ} {x : ℕ → α} {t : (ℕ → α) × (ℕ → α)} (ht : t ∈ U Z n x)
    (hd : t.1 = t.2) : t = (x, x) := by
  obtain ⟨a, b⟩ := t
  simp only at hd
  subst hd
  rw [diag_mem_U ht]

/-- Each point lies in its basic neighbourhoods. -/
theorem mem_Bc_self (n : ℕ) (q : (ℕ → α) × (ℕ → α)) : q ∈ Bc Z n q := by
  by_cases h : q.1 = q.2
  · obtain ⟨a, b⟩ := q
    simp only at h
    subst h
    rw [Bc_diag]
    exact self_mem_U n a
  · rw [Bc_off h]; rfl

/-- Basic neighbourhoods are either `{t}` or the whole basic neighbourhood. -/
theorem Bc_of_mem {n : ℕ} {s t : (ℕ → α) × (ℕ → α)} (ht : t ∈ Bc Z n s) :
    Bc Z n t ⊆ Bc Z n s := by
  by_cases htd : t.1 = t.2
  · by_cases hsd : s.1 = s.2
    · obtain ⟨x, y⟩ := s
      simp only at hsd
      subst hsd
      rw [Bc_diag] at ht
      rw [eq_of_mem_U_diag ht htd]
    · rw [Bc_off hsd] at ht
      rw [ht]
  · rw [Bc_off htd]
    exact singleton_subset_iff.2 ht

variable (Z) in
/-- The neighbourhood data of Brandenburg and Mysior's space. -/
noncomputable def nd : NbhdData ((ℕ → α) × (ℕ → α)) where
  B := Bc Z
  Up := Upc Z
  Um := Umc Z
  mem_B := mem_Bc_self
  B_anti := fun s m n h => by
    by_cases hs : s.1 = s.2
    · simp only [Bc, hs, ite_true]
      exact U_anti h _
    · simp [Bc, hs]
  B_open := fun n s t ht => ⟨n, Bc_of_mem ht⟩
  B_reg := fun s n => by
    refine ⟨n, fun t ht => ?_⟩
    by_cases htd : t.1 = t.2
    · obtain ⟨y, y'⟩ := t
      simp only at htd
      subst htd
      by_cases hsd : s.1 = s.2
      · obtain ⟨x, x'⟩ := s
        simp only at hsd
        subst hsd
        have hxy : y ≠ x := fun h => ht (by rw [h]; exact mem_Bc_self n _)
        obtain ⟨k, hk⟩ := exists_not_agree hxy
        refine ⟨k, disjoint_left.2 fun q h1 h2 => ?_⟩
        rw [Bc_diag] at h1 h2
        by_cases hqd : q.1 = q.2
        · exact hxy ((eq_of_mem_U_diag h1 hqd).symm.trans (eq_of_mem_U_diag h2 hqd) |>
            fun h => (Prod.mk.inj h).1)
        · obtain ⟨hy, hay⟩ := off_mem_U h1 hqd
          obtain ⟨hx, -⟩ := off_mem_U h2 hqd
          rcases hy with hy | hy <;> rcases hx with hx | hx
          · exact hxy (hy.symm.trans hx)
          · exact hk (hy ▸ hx ▸ hay)
          · exact hk (hy ▸ hx ▸ hay.symm)
          · exact hxy (hy.symm.trans hx)
      · obtain ⟨k, hk⟩ := exists_not_agree hsd
        refine ⟨k, disjoint_left.2 fun q h1 h2 => ?_⟩
        rw [Bc_off hsd] at h2
        rw [mem_singleton_iff.1 h2, Bc_diag] at h1
        exact hk (off_mem_U h1 hsd).2
    · refine ⟨0, ?_⟩
      rw [Bc_off htd]
      exact disjoint_singleton_left.2 ht
  B_t1 := fun s t hts => by
    by_cases hsd : s.1 = s.2
    · obtain ⟨x, x'⟩ := s
      simp only at hsd
      subst hsd
      by_cases htd : t.1 = t.2
      · refine ⟨0, fun h => hts ?_⟩
        rw [Bc_diag] at h
        exact eq_of_mem_U_diag h htd
      · obtain ⟨k, hk⟩ := exists_not_agree htd
        exact ⟨k, fun h => hk (off_mem_U (by rwa [Bc_diag] at h) htd).2⟩
    · exact ⟨0, by rw [Bc_off hsd]; exact hts⟩
  B_dev := fun s n => by
    by_cases hsd : s.1 = s.2
    · refine ⟨n, fun t hst => ?_⟩
      by_cases htd : t.1 = t.2
      · obtain ⟨y, y'⟩ := t
        simp only at htd
        subst htd
        rw [Bc_diag] at hst
        rw [eq_of_mem_U_diag hst hsd, Bc_diag]
      · rw [Bc_off htd] at hst ⊢
        rw [← mem_singleton_iff.1 hst]
        exact singleton_subset_iff.2 (mem_Bc_self n s)
    · obtain ⟨k, hk⟩ := exists_not_agree hsd
      refine ⟨k, fun t hst => ?_⟩
      by_cases htd : t.1 = t.2
      · obtain ⟨y, y'⟩ := t
        simp only at htd
        subst htd
        rw [Bc_diag] at hst
        exact absurd (off_mem_U hst hsd).2 hk
      · rw [Bc_off htd] at hst ⊢
        rw [← mem_singleton_iff.1 hst]
        exact singleton_subset_iff.2 (mem_Bc_self n s)
  Up_anti := fun m n h q ⟨x, hx, hq⟩ => ⟨x, by omega, U_anti h x hq⟩
  Um_anti := fun m n h q ⟨x, hx, hq⟩ => ⟨x, by omega, U_anti h x hq⟩
  Up_open := fun n t ⟨x, hx, ht⟩ => by
    refine ⟨n, ?_⟩
    by_cases htd : t.1 = t.2
    · rw [eq_of_mem_U_diag ht htd, Bc_diag]
      exact fun q hq => ⟨x, hx, hq⟩
    · rw [Bc_off htd]
      exact singleton_subset_iff.2 ⟨x, hx, ht⟩
  Um_open := fun n t ⟨x, hx, ht⟩ => by
    refine ⟨n, ?_⟩
    by_cases htd : t.1 = t.2
    · rw [eq_of_mem_U_diag ht htd, Bc_diag]
      exact fun q hq => ⟨x, hx, hq⟩
    · rw [Bc_off htd]
      exact singleton_subset_iff.2 ⟨x, hx, ht⟩
  disj := fun n => disjoint_left.2 fun q ⟨x, hx, h1⟩ ⟨x', hx', h2⟩ => by
    have := Z_of_mem_U h1
    have := Z_of_mem_U h2
    omega
  Up_sep := fun n t ht => by
    by_cases htd : t.1 = t.2
    · obtain ⟨y, y'⟩ := t
      simp only at htd
      subst htd
      have hy : Z y ≤ n := by
        by_contra h
        exact ht ⟨y, by omega, self_mem_U n y⟩
      refine ⟨0, disjoint_left.2 fun q h1 ⟨x, hx, h2⟩ => ?_⟩
      rw [Bc_diag] at h1
      have := Z_of_mem_U h1
      have := Z_of_mem_U h2
      push_cast at hx
      omega
    · refine ⟨0, ?_⟩
      rw [Bc_off htd]
      exact disjoint_singleton_left.2 fun ⟨x, hx, h⟩ =>
        ht ⟨x, by push_cast at hx; omega, U_anti (by omega) x h⟩
  Um_sep := fun n t ht => by
    by_cases htd : t.1 = t.2
    · obtain ⟨y, y'⟩ := t
      simp only at htd
      subst htd
      have hy : -(n : ℤ) ≤ Z y := by
        by_contra h
        exact ht ⟨y, by omega, self_mem_U n y⟩
      refine ⟨0, disjoint_left.2 fun q h1 ⟨x, hx, h2⟩ => ?_⟩
      rw [Bc_diag] at h1
      have := Z_of_mem_U h1
      have := Z_of_mem_U h2
      push_cast at hx
      omega
    · refine ⟨0, ?_⟩
      rw [Bc_off htd]
      exact disjoint_singleton_left.2 fun ⟨x, hx, h⟩ =>
        ht ⟨x, by push_cast at hx; omega, U_anti (by omega) x h⟩
  eventually := fun s => by
    refine ⟨(Z s.1).natAbs + 1, fun ⟨x, hx, h⟩ => ?_, fun ⟨x, hx, h⟩ => ?_⟩
    · have := Z_of_mem_U h
      have := le_abs_self (Z s.1)
      push_cast at hx
      omega
    · have := Z_of_mem_U h
      have := neg_abs_le (Z s.1)
      push_cast at hx
      omega

/-- The basic neighbourhoods of a diagonal point, for `nd Z`. -/
theorem nd_B_diag (n : ℕ) (x : ℕ → α) : (nd Z).B n (x, x) = U Z n x := Bc_diag n x

/-- Diagonal points in classes below `-n` lie near the lower end. -/
theorem diag_mem_nd_Um {n : ℕ} {x : ℕ → α} (h : Z x < -(n : ℤ)) : (x, x) ∈ (nd Z).Um n :=
  ⟨x, h, self_mem_U n x⟩

/-- Diagonal points in classes above `n` lie near the upper end. -/
theorem diag_mem_nd_Up {n : ℕ} {x : ℕ → α} (h : (n : ℤ) < Z x) : (x, x) ∈ (nd Z).Up n :=
  ⟨x, h, self_mem_U n x⟩

end TopologyByExample.BrandenburgMysior

end
end _Consolidated_013

-- Source: WeakSelections/RayUniform.lean
section _Consolidated_014

/-!
# Ray-local uniformity on sequentially compact spaces

Let `R` be a tournament with the separation property (`Basic.lean`) on a sequentially compact
space. We prove `rayLU`: if `R c a` with `c ≠ a`, then `a` has a neighbourhood `V` such that
every `p` with `R p c` lies strictly below all of `V` or strictly above all of `V`.

This is the case of Motooka's Lemma 3.1 (*Weak selections and countable compactness*, Topology
Proc. 53 (2019), proof read in full) in which the given neighbourhood of `a` is the open ray
above `c`. It is exactly the case used in the closedness step of the Motooka–Yamauchi
construction (`Order.lean`), whose general hypothesis, local uniformity with respect to the
selection topology, is only ever applied to such rays. We follow Motooka's argument with one
departure: Motooka uses the regularity of the selection topology (Gutev and Nogura) to choose
neighbourhoods with small closures; for a ray this is not needed, since the separation property
directly gives a neighbourhood of `a` whose closure lies above `c`
(`Sep.exists_nhds_closure`), and the later closures only need to lie in closed rays.

The argument: if no such `V` exists, choose a decreasing sequence of neighbourhoods `V n` of `a`
inside such a small neighbourhood `Q`, points `p n` with `R (p n) c`, and `y n ∈ V n` on the
other side of `p n` from the next neighbourhood `V (n + 1)` (which lies in the open ray of
`p n` containing `a`). Along a subsequence on which the side is constant, the limits `u` of
`p` and `v` of `y` satisfy both `R u v` and `R v u`, so `u = v`; but `u` lies below `c` and `v`
above it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.WeakSelections

variable {X : Type*} [TopologicalSpace X] {R : X → X → Prop}

/-- *Ray-local uniformity* of a relation: whenever `R c a` and `c ≠ a`, the point `a` has a
neighbourhood `V` such that each `p` with `R p c` lies strictly below every point of `V` or
strictly above every point of `V`. -/
def RayLU (R : X → X → Prop) : Prop :=
  ∀ c a, R c a → c ≠ a → ∃ V ∈ 𝓝 a, ∀ p, R p c →
    (∀ v ∈ V, R p v ∧ p ≠ v) ∨ (∀ v ∈ V, R v p ∧ v ≠ p)

/-- The limit argument behind `rayLU`: there are no sequences `p` in a closed set `K` and `y` in
a set `Q` whose closure misses `K` with `R (p n) (y n)` for all `n` and `R (y n) (p m)` for
`m < n`. -/
theorem false_of_seq [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) {K Q : Set X}
    (hK : IsClosed K) (hKQ : ∀ v ∈ closure Q, v ∉ K) {p y : ℕ → X} (hp : ∀ n, p n ∈ K)
    (hy : ∀ n, y n ∈ Q) (h1 : ∀ n, R (p n) (y n)) (h2 : ∀ m n, m < n → R (y n) (p m)) :
    False := by
  obtain ⟨u, φ, hφ, hu⟩ := SeqCompactSpace.tendsto_subseq p
  obtain ⟨v, ψ, hψ, hv⟩ := SeqCompactSpace.tendsto_subseq (y ∘ φ)
  have hu' : Tendsto (p ∘ (φ ∘ ψ)) atTop (𝓝 u) := hu.comp hψ.tendsto_atTop
  have hθ : StrictMono (φ ∘ ψ) := hφ.comp hψ
  have huK : u ∈ K := hK.mem_of_tendsto hu' (Eventually.of_forall fun n => hp _)
  have hvQ : v ∈ closure Q := mem_closure_of_tendsto hv (Eventually.of_forall fun n => hy _)
  have huv : R u v :=
    (hS.isClosed_graph hR).mem_of_tendsto (hu'.prodMk_nhds hv)
      (Eventually.of_forall fun n => h1 _)
  have hvp : ∀ m, R v (p ((φ ∘ ψ) m)) := fun m =>
    (hS.isClosed_le hR _).mem_of_tendsto hv
      ((eventually_gt_atTop m).mono fun n hn => h2 _ _ (hθ hn))
  have hvu : R v u := (hS.isClosed_ge hR v).mem_of_tendsto hu' (Eventually.of_forall hvp)
  have := hR.antisymm u v huv hvu
  subst this
  exact hKQ u hvQ huK

/-- **Ray-local uniformity** (Motooka's Lemma 3.1 for rays). On a sequentially compact space, a
tournament with the separation property is ray-locally uniform. -/
theorem rayLU [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) : RayLU R := by
  classical
  intro c a hca hne
  obtain ⟨Q, hQ, hQc⟩ := hS.exists_nhds_closure hR hca hne
  have hKQ : ∀ v ∈ closure Q, v ∉ {w | R w c} := fun v hv hvc =>
    (hQc v hv).2 (hR.antisymm _ _ (hQc v hv).1 hvc)
  by_contra hcon
  have key0 : ∀ V, V ∈ 𝓝 a → V ⊆ Q → ∃ p y₁ y₂, R p c ∧ y₁ ∈ V ∧ (R y₁ p ∧ y₁ ≠ p) ∧
      y₂ ∈ V ∧ (R p y₂ ∧ p ≠ y₂) := by
    intro V hV hVQ
    by_contra hk
    refine hcon ⟨V, hV, fun p hp => ?_⟩
    have hpV : p ∉ V := fun hpV => hKQ p (subset_closure (hVQ hpV)) hp
    by_contra hno
    rw [not_or, not_forall, not_forall] at hno
    obtain ⟨⟨v₂, hv₂⟩, ⟨v₁, hv₁⟩⟩ := hno
    rw [Classical.not_imp] at hv₁ hv₂
    have hp₂ : v₂ ≠ p := fun h => hpV (h ▸ hv₂.1)
    have hp₁ : p ≠ v₁ := fun h => hpV (h.symm ▸ hv₁.1)
    refine hk ⟨p, v₂, v₁, hp, hv₂.1, ⟨?_, hp₂⟩, hv₁.1, ⟨?_, hp₁⟩⟩
    · by_contra h
      exact hv₂.2 ⟨(hR.total v₂ p).resolve_left h, hp₂.symm⟩
    · by_contra h
      exact hv₁.2 ⟨(hR.total p v₁).resolve_left h, hp₁.symm⟩
  have key : ∀ V : Set X, ∃ p y₁ y₂ : X, V ∈ 𝓝 a → V ⊆ Q → R p c ∧ y₁ ∈ V ∧
      (R y₁ p ∧ y₁ ≠ p) ∧ y₂ ∈ V ∧ (R p y₂ ∧ p ≠ y₂) := by
    intro V
    by_cases hV : V ∈ 𝓝 a ∧ V ⊆ Q
    · obtain ⟨p, y₁, y₂, h⟩ := key0 V hV.1 hV.2
      exact ⟨p, y₁, y₂, fun _ _ => h⟩
    · exact ⟨a, a, a, fun h1 h2 => absurd ⟨h1, h2⟩ hV⟩
  choose P Y₁ Y₂ hkey using key
  have hPc : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (P V) c := fun V h1 h2 => (hkey V h1 h2).1
  have hY₁V : ∀ V, V ∈ 𝓝 a → V ⊆ Q → Y₁ V ∈ V := fun V h1 h2 => (hkey V h1 h2).2.1
  have hY₁ : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (Y₁ V) (P V) ∧ Y₁ V ≠ P V := fun V h1 h2 =>
    (hkey V h1 h2).2.2.1
  have hY₂V : ∀ V, V ∈ 𝓝 a → V ⊆ Q → Y₂ V ∈ V := fun V h1 h2 => (hkey V h1 h2).2.2.2.1
  have hY₂ : ∀ V, V ∈ 𝓝 a → V ⊆ Q → R (P V) (Y₂ V) ∧ P V ≠ Y₂ V := fun V h1 h2 =>
    (hkey V h1 h2).2.2.2.2
  -- the open ray of `p` containing `a`
  let ray : X → Set X := fun p => if R a p then {w | R w p ∧ w ≠ p} else {w | R p w ∧ w ≠ p}
  have hray : ∀ p, R p c → ray p ∈ 𝓝 a := by
    intro p hp
    have hap : a ≠ p := by
      rintro rfl
      exact hne (hR.antisymm _ _ hca hp)
    by_cases h : R a p
    · simp only [ray, h, ↓reduceIte]
      exact hS.lt_mem_nhds h hap
    · simp only [ray, h, ↓reduceIte]
      exact hS.flip.lt_mem_nhds ((hR.total a p).resolve_left h) hap
  let V : ℕ → Set X := fun n => Nat.rec Q (fun _ W => W ∩ ray (P W)) n
  have hVsucc : ∀ n, V (n + 1) = V n ∩ ray (P (V n)) := fun n => rfl
  have hVgood : ∀ n, V n ∈ 𝓝 a ∧ V n ⊆ Q := by
    intro n
    induction n with
    | zero => exact ⟨hQ, subset_rfl⟩
    | succ n ih =>
      rw [hVsucc]
      exact ⟨inter_mem ih.1 (hray _ (hPc _ ih.1 ih.2)), inter_subset_left.trans ih.2⟩
  have hVanti : Antitone V := antitone_nat_of_succ_le fun n => by
    rw [hVsucc]; exact inter_subset_left
  set p : ℕ → X := fun n => P (V n)
  have hpc : ∀ n, R (p n) c := fun n => hPc _ (hVgood n).1 (hVgood n).2
  have hstep : ∀ m n, m < n → ∀ w ∈ V n, w ∈ ray (p m) := fun m n hmn w hw => by
    have := hVanti (Nat.succ_le_of_lt hmn) hw
    rw [hVsucc] at this
    exact this.2
  by_cases hfr : ∃ᶠ n in atTop, R a (p n)
  · obtain ⟨φ, hφ, hφa⟩ := extraction_of_frequently_atTop hfr
    refine false_of_seq hR hS (hS.isClosed_le hR c) hKQ (p := p ∘ φ)
      (y := fun n => Y₂ (V (φ n))) (fun n => hpc _)
      (fun n => (hVgood _).2 (hY₂V _ (hVgood _).1 (hVgood _).2))
      (fun n => (hY₂ _ (hVgood _).1 (hVgood _).2).1) fun m n hmn => ?_
    have := hstep _ _ (hφ hmn) _ (hY₂V _ (hVgood _).1 (hVgood _).2)
    simp only [ray, Function.comp, hφa m, ↓reduceIte] at this ⊢
    exact this.1
  · rw [not_frequently] at hfr
    obtain ⟨φ, hφ, hφa⟩ := extraction_of_frequently_atTop hfr.frequently
    refine false_of_seq hR.flip hS.flip (hS.isClosed_le hR c) hKQ (p := p ∘ φ)
      (y := fun n => Y₁ (V (φ n))) (fun n => hpc _)
      (fun n => (hVgood _).2 (hY₁V _ (hVgood _).1 (hVgood _).2))
      (fun n => (hY₁ _ (hVgood _).1 (hVgood _).2).1) fun m n hmn => ?_
    have := hstep _ _ (hφ hmn) _ (hY₁V _ (hVgood _).1 (hVgood _).2)
    simp only [ray, Function.comp, hφa m, ↓reduceIte] at this ⊢
    exact this.1

/-- The dual form of ray-local uniformity, for the reversed relation. -/
theorem rayLU_flip [SeqCompactSpace X] (hR : IsTourn R) (hS : Sep R) : RayLU (flip R) :=
  rayLU hR.flip hS.flip

end TopologyByExample.OpenProblems.Solutions.WeakSelections

end
end _Consolidated_014

-- Source: TbeOp2435/Dense.lean
section _Consolidated_015

/-!
# Dense subgroups of an infinite symmetric group are totally minimal

Let `X` be an infinite type and `G` a subgroup of `Equiv.Perm X` that is dense for the topology of
pointwise convergence. Then `G`, with the subspace topology, is a minimal topological group and
has no closed normal subgroups other than `⊥` and `⊤`; hence it is totally minimal. Shakhmatov
(arXiv:0901.0175) attributes these facts to Dierolf and Schwanengel (1977); that paper was not
consulted.

The argument given here is our own. Gaughan's theorem is available in the library in the form
`TopologyByExample.GroupTopologies.zariskiTopology_perm_eq_pointwiseTopology` (after Banakh,
Guran and Protasov). Given a coarser Hausdorff group topology `τ` on `G`, the closures in
`Equiv.Perm X` of the `τ`-neighbourhoods of `1` form a group filter basis on `Equiv.Perm X`. (For
the conjugation axiom, conjugation by `s` is written as conjugation by an element `g ∈ G`
followed by conjugation by `s * g⁻¹`, an element which fixes a prescribed finite set and so lies
in the closure of any given neighbourhood.) The intersection of the basis is a closed normal
subgroup of `Equiv.Perm X` meeting `G` trivially, so it is trivial. Hence the topology of the
basis is a Hausdorff group topology on `Equiv.Perm X`, so by Gaughan's theorem it is finer than
the pointwise topology; pulling back to `G` shows that `τ` is the subspace topology.

## Main results

* `TbeOp2435.continuous_of_dense`: the key step, stated for an injective homomorphism with dense
  range.
* `TbeOp2435.isMinimalGroup_of_dense`: a dense subgroup is a minimal group.
* `TbeOp2435.normal_eq_bot_or_eq_top_of_dense`: its closed normal subgroups are `⊥` and `⊤`.
* `TbeOp2435.isTotallyMinimalGroup_of_dense`: it is totally minimal.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set Filter TopologicalSpace Topology Equiv Equiv.Perm
open scoped Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2435

universe u

variable {X : Type u}

theorem perm_inv_apply_self (f : Perm X) (x : X) : f⁻¹ (f x) = x := Perm.inv_eq_iff_eq.mpr rfl

theorem perm_apply_inv_self (f : Perm X) (x : X) : f (f⁻¹ x) = x := (eq_symm_apply f).mp rfl

section Pointwise

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- If `a * b * c⁻¹ ∈ D` for all `a ∈ A`, `b ∈ B`, `c ∈ C`, the same holds for the closures. -/
theorem mul_mul_inv_mem_closure {A B C D : Set (Perm X)}
    (h : ∀ a ∈ A, ∀ b ∈ B, ∀ c ∈ C, a * b * c⁻¹ ∈ D) {a b c : Perm X} (ha : a ∈ closure A)
    (hb : b ∈ closure B) (hc : c ∈ closure C) : a * b * c⁻¹ ∈ closure D := by
  have hcont : Continuous fun p : Perm X × Perm X × Perm X => p.1 * p.2.1 * p.2.2⁻¹ := by
    fun_prop
  have hmem : (a, b, c) ∈ closure (A ×ˢ B ×ˢ C) := by
    rw [closure_prod_eq, closure_prod_eq]
    exact ⟨ha, hb, hc⟩
  exact map_mem_closure (f := fun p : Perm X × Perm X × Perm X => p.1 * p.2.1 * p.2.2⁻¹) hcont
    hmem fun p hp => h _ hp.1 _ hp.2.1 _ hp.2.2

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- In a topological group, every neighbourhood `V` of `1` contains `a * b * c⁻¹` for all `a`, `b`,
`c` in some smaller neighbourhood. -/
theorem exists_nhds_one_mul_mul_inv {V : Set G} (hV : V ∈ 𝓝 (1 : G)) :
    ∃ W ∈ 𝓝 (1 : G), ∀ a ∈ W, ∀ b ∈ W, ∀ c ∈ W, a * b * c⁻¹ ∈ V := by
  obtain ⟨V₂, hV₂, h₂⟩ := exists_nhds_one_split hV
  obtain ⟨V₃, hV₃, h₃⟩ := exists_nhds_one_split hV₂
  refine ⟨V₃ ∩ V₂⁻¹, inter_mem hV₃ (inv_mem_nhds_one G hV₂), ?_⟩
  intro a ha b hb c hc
  exact h₂ _ (h₃ _ ha.1 _ hb.1) _ (Set.mem_inv.1 hc.2)

/-- The closures of the images of the neighbourhoods of `1`. -/
def hatSets (ι : G →* Perm X) : Set (Set (Perm X)) :=
  {U | ∃ V ∈ 𝓝 (1 : G), U = closure (ι '' V)}

variable (ι : G →* Perm X)

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Conjugating by a fixed element of `G` maps closures of images into closures of images. -/
theorem conj_mem_closure_image {V W : Set G} (g : G) (hW : ∀ w ∈ W, g * w * g⁻¹ ∈ V) {w : Perm X}
    (hw : w ∈ closure (ι '' W)) : ι g * w * (ι g)⁻¹ ∈ closure (ι '' V) := by
  refine mul_mul_inv_mem_closure (A := ι '' {g}) (C := ι '' {g}) ?_
    (subset_closure ⟨g, rfl, rfl⟩) hw (subset_closure ⟨g, rfl, rfl⟩)
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
  rw [mem_singleton_iff] at ha hc
  rw [ha, hc]
  exact ⟨g * b * g⁻¹, hW b hb, by simp⟩

omit [TopologicalSpace G] [IsTopologicalGroup G] in
/-- Closures of images are closed under `(a, b, c) ↦ a * b * c⁻¹` when the sets are. -/
theorem mul_mul_inv_mem_closure_image {V W : Set G}
    (hW : ∀ a ∈ W, ∀ b ∈ W, ∀ c ∈ W, a * b * c⁻¹ ∈ V)
    {a b c : Perm X} (ha : a ∈ closure (ι '' W)) (hb : b ∈ closure (ι '' W))
    (hc : c ∈ closure (ι '' W)) : a * b * c⁻¹ ∈ closure (ι '' V) := by
  refine mul_mul_inv_mem_closure ?_ ha hb hc
  rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩
  exact ⟨a * b * c⁻¹, hW a ha b hb c hc, by simp⟩

omit [IsTopologicalGroup G] in
/-- `1` lies in the closure of the image of a neighbourhood of `1`. -/
theorem one_mem_closure_image {V : Set G} (hV : V ∈ 𝓝 (1 : G)) : (1 : Perm X) ∈ closure (ι '' V) :=
  subset_closure ⟨1, mem_of_mem_nhds hV, map_one ι⟩

/-- The standing hypotheses: `ι` has dense range, and every neighbourhood of `1` contains the
elements whose images fix a finite set pointwise. -/
structure DenseCoarse (ι : G →* Perm X) : Prop where
  dense : ∀ (p : Perm X) (F : Finset X), ∃ g : G, ι g ∈ agreeSet p F
  coarse : ∀ V ∈ 𝓝 (1 : G), ∃ F : Finset X, ∀ g : G, (∀ x ∈ F, ι g x = x) → g ∈ V

variable {ι}

/-- The group filter basis of closures of images of neighbourhoods of `1`. -/
@[instance_reducible]
def hatBasis (hι : DenseCoarse ι) : GroupFilterBasis (Perm X) where
  sets := hatSets ι
  nonempty := ⟨_, univ, univ_mem, rfl⟩
  inter_sets := by
    rintro _ _ ⟨V, hV, rfl⟩ ⟨V', hV', rfl⟩
    exact ⟨_, ⟨V ∩ V', inter_mem hV hV', rfl⟩,
      subset_inter (closure_mono (image_mono inter_subset_left))
        (closure_mono (image_mono inter_subset_right))⟩
  one' := by
    rintro _ ⟨V, hV, rfl⟩
    exact one_mem_closure_image ι hV
  mul' := by
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := exists_nhds_one_mul_mul_inv hV
    refine ⟨_, ⟨W, hW, rfl⟩, ?_⟩
    rintro _ ⟨a, ha, b, hb, rfl⟩
    simpa using mul_mul_inv_mem_closure_image ι hWV ha hb (one_mem_closure_image ι hW)
  inv' := by
    rintro _ ⟨V, hV, rfl⟩
    obtain ⟨W, hW, hWV⟩ := exists_nhds_one_mul_mul_inv hV
    refine ⟨_, ⟨W, hW, rfl⟩, fun c hc => ?_⟩
    simpa using mul_mul_inv_mem_closure_image ι hWV (one_mem_closure_image ι hW)
      (one_mem_closure_image ι hW) hc
  conj' := by
    rintro s _ ⟨V, hV, rfl⟩
    obtain ⟨V₁, hV₁, hV₁V⟩ := exists_nhds_one_mul_mul_inv hV
    obtain ⟨F, hF⟩ := hι.coarse V₁ hV₁
    classical
    obtain ⟨g, hg⟩ := hι.dense s (F.image ⇑(s⁻¹))
    set u : Perm X := s * (ι g)⁻¹ with hu
    have hufix : ∀ y ∈ F, u y = y := by
      intro y hy
      have h1 : ι g (s⁻¹ y) = s (s⁻¹ y) := hg _ (Finset.mem_image_of_mem _ hy)
      rw [perm_apply_inv_self] at h1
      have h2 : (ι g)⁻¹ y = s⁻¹ y := Perm.inv_eq_iff_eq.2 h1.symm
      simp only [hu, Perm.coe_mul, Function.comp_apply]
      rw [h2, perm_apply_inv_self]
    have hu₁ : u ∈ closure (ι '' V₁) := by
      rw [mem_closure_pointwise_iff]
      intro F'
      obtain ⟨g', hg'⟩ := hι.dense u (F ∪ F')
      refine ⟨ι g', ⟨g', hF g' fun x hx => ?_, rfl⟩,
        fun x hx => hg' x (Finset.mem_union_right _ hx)⟩
      rw [hg' x (Finset.mem_union_left _ hx), hufix x hx]
    have hW : (fun w => g * w * g⁻¹) ⁻¹' V₁ ∈ 𝓝 (1 : G) := by
      have : ContinuousAt (fun w : G => g * w * g⁻¹) 1 := by fun_prop
      exact this.preimage_mem_nhds (by simpa using hV₁)
    refine ⟨_, ⟨_, hW, rfl⟩, fun w hw => ?_⟩
    have hgw := conj_mem_closure_image ι g (fun w hw => hw) hw
    have := mul_mul_inv_mem_closure_image ι hV₁V hu₁ hgw hu₁
    simp only [mem_preimage]
    convert this using 1
    simp only [hu]
    group

/-- The intersection of the sets of `hatBasis`, a closed normal subgroup. -/
def hatKernel (hι : DenseCoarse ι) : Subgroup (Perm X) where
  carrier := {p | ∀ U ∈ hatSets ι, p ∈ U}
  mul_mem' {p q} hp hq U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).mul' hU
    exact hVU ⟨p, hp V hV, q, hq V hV, rfl⟩
  one_mem' U hU := (hatBasis hι).one' hU
  inv_mem' {p} hp U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).inv' hU
    exact hVU (hp V hV)

instance hatKernel_normal (hι : DenseCoarse ι) : (hatKernel hι).Normal where
  conj_mem p hp s U hU := by
    obtain ⟨V, hV, hVU⟩ := (hatBasis hι).conj' s hU
    exact hVU (hp V hV)

theorem isClosed_hatKernel (hι : DenseCoarse ι) : IsClosed (hatKernel hι : Set (Perm X)) := by
  have : (hatKernel hι : Set (Perm X)) = ⋂ U ∈ hatSets ι, U := by
    ext p
    simp [hatKernel]
  rw [this]
  refine isClosed_biInter ?_
  rintro _ ⟨V, _, rfl⟩
  exact isClosed_closure

variable [T2Space G]

/-- The kernel meets the image of `ι` only in `1`. -/
theorem eq_one_of_mem_hatKernel (hι : DenseCoarse ι) {g : G} (hg : ι g ∈ hatKernel hι) :
    g = 1 := by
  by_contra hg1
  have := IsTopologicalGroup.regularSpace G
  obtain ⟨V, hV, hVc, hVg⟩ := exists_mem_nhds_isClosed_subset
    (compl_singleton_mem_nhds (Ne.symm hg1))
  have hgV : g ∉ V := fun h => hVg h rfl
  have hO : (fun h => g * h) ⁻¹' Vᶜ ∈ 𝓝 (1 : G) := by
    have : ContinuousAt (fun h : G => g * h) 1 := by fun_prop
    exact this.preimage_mem_nhds (by simpa using hVc.isOpen_compl.mem_nhds hgV)
  obtain ⟨F, hF⟩ := hι.coarse _ hO
  have hcl := hg _ ⟨V, hV, rfl⟩
  rw [mem_closure_pointwise_iff] at hcl
  obtain ⟨_, ⟨v, hv, rfl⟩, hvF⟩ := hcl F
  have := hF (g⁻¹ * v) fun x hx => by
    rw [map_mul, map_inv, Perm.coe_mul, Function.comp_apply, hvF x hx, perm_inv_apply_self]
  exact (show g * (g⁻¹ * v) ∉ V from this) (by rwa [mul_inv_cancel_left])

/-- Under the standing hypotheses, every stabiliser `{g | ι g x = x}` is a neighbourhood of `1`. -/
theorem stab_mem_nhds [Infinite X] (hι : DenseCoarse ι) (x : X) :
    {g : G | ι g x = x} ∈ 𝓝 (1 : G) := by
  classical
  -- the kernel is trivial
  have hbot : hatKernel hι = ⊥ := by
    rcases normal_eq_bot_or_eq_top (isClosed_hatKernel hι) with h | h
    · exact h
    obtain ⟨y, hy⟩ := Infinite.exists_notMem_finset ({x} : Finset X)
    obtain ⟨g, hg⟩ := hι.dense (swap x y) {x}
    have hgx : ι g x = y := by simpa using hg x (Finset.mem_singleton_self x)
    have hg1 := eq_one_of_mem_hatKernel hι (h ▸ Subgroup.mem_top (ι g))
    rw [hg1, map_one, Perm.one_apply] at hgx
    exact absurd hgx.symm (by simpa using hy)
  -- so the topology of `hatBasis` is a `T₁` group topology
  let B := hatBasis hι
  let tB : TopologicalSpace (Perm X) := B.topology
  have hgrp : @IsTopologicalGroup (Perm X) tB _ := B.isTopologicalGroup
  have hT1 : @T1Space (Perm X) tB := by
    refine @IsTopologicalGroup.t1Space _ tB _ hgrp.toContinuousMul ?_
    rw [← @closure_subset_iff_isClosed _ tB]
    intro p hp
    rw [@mem_closure_iff_nhds _ tB] at hp
    have : p⁻¹ ∈ hatKernel hι := by
      intro U hU
      obtain ⟨_, ⟨u, hu, hpu⟩, h1⟩ := hp _ ((B.nhds_hasBasis p).mem_of_mem hU)
      rw [mem_singleton_iff] at h1
      rw [h1] at hpu
      rw [show p⁻¹ = u from (inv_eq_of_mul_eq_one_right hpu)]
      exact hu
    rw [hbot, Subgroup.mem_bot, inv_eq_one] at this
    exact this
  -- by Gaughan's theorem it is finer than the pointwise topology
  have hle : tB ≤ pointwiseTopology X := by
    rw [← TopologyByExample.GroupTopologies.zariskiTopology_perm_eq_pointwiseTopology]
    exact @TopologyByExample.GroupTopologies.le_zariskiTopology _ _ tB hgrp hT1
  have hstab : {p : Perm X | p x = x} ∈ @nhds _ tB 1 :=
    @IsOpen.mem_nhds _ tB _ _ (hle _ (isOpen_pointwiseTopology_setOf_apply_eq x x)) rfl
  obtain ⟨_, ⟨V, hV, rfl⟩, hVU⟩ := (B.nhds_hasBasis 1).mem_iff.1 hstab
  refine Filter.mem_of_superset hV fun g hg => ?_
  exact hVU ⟨ι g, @subset_closure _ (pointwiseTopology X) _ (ι g) ⟨g, hg, rfl⟩, one_mul _⟩

/-- **Key step.** Under the standing hypotheses, `ι` is continuous for the pointwise topology. -/
theorem continuous_of_dense [Infinite X] (hι : DenseCoarse ι) : Continuous ι := by
  refine continuous_generateFrom_iff.2 ?_
  rintro _ ⟨x, y, rfl⟩
  rw [isOpen_iff_mem_nhds]
  intro g₀ hg₀
  have hS := stab_mem_nhds hι x
  have : ContinuousAt (fun h : G => g₀⁻¹ * h) g₀ := by fun_prop
  have hS' : (fun h => g₀⁻¹ * h) ⁻¹' {g : G | ι g x = x} ∈ 𝓝 g₀ :=
    this.preimage_mem_nhds (by simpa using hS)
  refine Filter.mem_of_superset hS' fun h hh => ?_
  simp only [mem_preimage, mem_ofPred_eq, map_mul, map_inv, Perm.coe_mul,
    Function.comp_apply] at hh hg₀ ⊢
  rw [Perm.inv_eq_iff_eq] at hh
  rw [← hg₀, hh]

end Pointwise

section Subgroup

attribute [local instance] pointwiseTopology isTopologicalGroup_pointwiseTopology
  t2Space_pointwiseTopology

/-- A subgroup of `Equiv.Perm X` is dense in the topology of pointwise convergence. -/
def IsPointwiseDense (Γ : Subgroup (Perm X)) : Prop :=
  ∀ (p : Perm X) (F : Finset X), ∃ g ∈ Γ, g ∈ agreeSet p F

variable [Infinite X] {Γ : Subgroup (Perm X)}

omit [Infinite X] in
/-- A dense subgroup is dense. -/
theorem mem_closure_of_isPointwiseDense (hΓ : IsPointwiseDense Γ) (s : Perm X) :
    s ∈ closure (Γ : Set (Perm X)) :=
  mem_closure_pointwise_iff.2 fun F => hΓ s F

/-- A dense subgroup of `Equiv.Perm X` is a minimal topological group. -/
theorem isMinimalGroup_of_dense (hΓ : IsPointwiseDense Γ) : IsMinimalGroup Γ := by
  refine ⟨inferInstance, inferInstance, fun t' ht' h1 h2 => le_antisymm ?_ ht'⟩
  have hcoarse : ∀ V ∈ @nhds Γ t' 1, ∃ F : Finset X,
      ∀ g : Γ, (∀ x ∈ F, Γ.subtype g x = x) → g ∈ V := by
    intro V hV
    have hV' : V ∈ @nhds Γ instTopologicalSpaceSubtype 1 := nhds_mono ht' hV
    have hV'' : V ∈ Filter.comap Subtype.val (𝓝 ((1 : Γ) : Perm X)) := by
      rw [← nhds_induced]
      exact hV'
    obtain ⟨u, hu, huV⟩ := Filter.mem_comap.1 hV''
    obtain ⟨F, hF⟩ := mem_nhds_pointwise_iff.1 hu
    exact ⟨F, fun g hg => huV (hF fun x hx => hg x hx)⟩
  let := t'
  have hι : DenseCoarse Γ.subtype := ⟨fun p F => by
    obtain ⟨g, hg, hgF⟩ := hΓ p F
    exact ⟨⟨g, hg⟩, hgF⟩, hcoarse⟩
  exact continuous_iff_le_induced.1 (continuous_of_dense hι)

/-- A dense subgroup of `Equiv.Perm X` has no closed normal subgroups other than `⊥` and `⊤`. -/
theorem normal_eq_bot_or_eq_top_of_dense (hΓ : IsPointwiseDense Γ) {N : Subgroup Γ}
    [hN : N.Normal] (hcl : IsClosed (N : Set Γ)) : N = ⊥ ∨ N = ⊤ := by
  let M : Subgroup (Perm X) := (N.map Γ.subtype).topologicalClosure
  have hMcoe : (M : Set (Perm X)) = closure (Subtype.val '' (N : Set Γ)) := by
    rw [Subgroup.topologicalClosure_coe, Subgroup.coe_map]
    rfl
  have hMn : M.Normal := by
    constructor
    intro m hm s
    have hA : IsClosed {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} := by
      have : {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} =
          ⋂ m ∈ (M : Set (Perm X)), (fun s => s * m * s⁻¹) ⁻¹' M := by
        ext
        simp
      rw [this]
      exact isClosed_biInter fun m _ => (N.map Γ.subtype).isClosed_topologicalClosure.preimage
        (show Continuous fun s : Perm X => s * m * s⁻¹ by fun_prop)
    have hsub : (Γ : Set (Perm X)) ⊆
        {s : Perm X | ∀ m ∈ (M : Set (Perm X)), s * m * s⁻¹ ∈ (M : Set _)} := by
      intro g hg m hm
      rw [hMcoe] at hm ⊢
      refine map_mem_closure (f := fun m => g * m * g⁻¹) (by fun_prop) hm ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨⟨g, hg⟩ * n * ⟨g, hg⟩⁻¹, hN.conj_mem n hn ⟨g, hg⟩, rfl⟩
    exact (hA.closure_subset_iff.2 hsub) (mem_closure_of_isPointwiseDense hΓ s) m hm
  rcases normal_eq_bot_or_eq_top (N := M) (N.map Γ.subtype).isClosed_topologicalClosure with h | h
  · left
    rw [eq_bot_iff]
    intro n hn
    have : (n : Perm X) ∈ M := (N.map Γ.subtype).le_topologicalClosure ⟨n, hn, rfl⟩
    rw [h, Subgroup.mem_bot] at this
    exact Subgroup.mem_bot.2 (Subtype.ext this)
  · right
    rw [eq_top_iff]
    intro n _
    have hn : (n : Perm X) ∈ (M : Set (Perm X)) := by rw [h]; trivial
    rw [hMcoe] at hn
    rw [← SetLike.mem_coe, ← hcl.closure_eq,
      Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image]
    exact hn

/-- A dense subgroup of `Equiv.Perm X`, for an infinite `X`, is a totally minimal group. -/
theorem isTotallyMinimalGroup_of_dense (hΓ : IsPointwiseDense Γ) : IsTotallyMinimalGroup Γ := by
  refine ⟨inferInstance, inferInstance, fun H _ tH φ hH1 hH2 hφ hsurj => ?_⟩
  have hmin := isMinimalGroup_of_dense hΓ
  have hker : IsClosed (φ.ker : Set Γ) := by
    have : (φ.ker : Set Γ) = φ ⁻¹' {1} := by
      ext
      simp [MonoidHom.mem_ker]
    rw [this]
    exact isClosed_singleton.preimage hφ
  rcases normal_eq_bot_or_eq_top_of_dense hΓ hker with h | h
  · have hinj : Function.Injective φ := (MonoidHom.ker_eq_bot_iff φ).1 h
    let t' : TopologicalSpace Γ := TopologicalSpace.induced φ tH
    have h1 : @IsTopologicalGroup Γ t' _ := isTopologicalGroup_induced φ
    have h2 : @T2Space Γ t' := @T2Space.of_injective_continuous Γ H t' _ _ φ hinj
      continuous_induced_dom
    have hle : (instTopologicalSpaceSubtype : TopologicalSpace Γ) ≤ t' :=
      continuous_iff_le_induced.1 hφ
    have heq : t' = _ := hmin.2.2 t' hle h1 h2
    intro U hU
    have hU' : IsOpen[t'] U := by rw [heq]; exact hU
    obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU'
    rw [Set.image_preimage_eq W hsurj]
    exact hW
  · have hsub : ∀ y : H, y = 1 := fun y => by
      obtain ⟨g, rfl⟩ := hsurj y
      have : g ∈ φ.ker := h ▸ Subgroup.mem_top g
      exact this
    intro U _
    rcases (φ '' U).eq_empty_or_nonempty with he | ⟨y, hy⟩
    · rw [he]
      exact isOpen_empty
    · have : φ '' U = univ := eq_univ_of_forall fun z => by rwa [hsub z, ← hsub y]
      rw [this]
      exact isOpen_univ

end Subgroup

end TopologyByExample.OpenProblems.Solutions.TbeOp2435

end
end
end _Consolidated_015

-- Source: Prodanov.lean
section _Consolidated_016

/-!
# The Prodanov–Stoyanov theorem

Every minimal abelian group is precompact. Minimality passes to a Hausdorff
group containing the original group as a dense subgroup. We apply this to the
completion and use the coarser topology construction on complete noncompact
abelian groups.

The completion argument adapts Lucas Wiman's code for TBE-OP-0898.
This proof was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open scoped Pointwise
namespace TopologyByExample.OpenProblems.Solutions.Prodanov
noncomputable section

/-- A Hausdorff topological group containing a dense minimal subgroup is minimal. -/
public theorem minimal_of_dense {G K : Type} [Group G] [Group K]
    [t : TopologicalSpace G] [s : TopologicalSpace K]
    [IsTopologicalGroup K] [T2Space K] (hm : IsMinimalGroup G)
    (f : G →* K) (hf : IsEmbedding f) (hd : DenseRange f) :
    IsMinimalGroup K := by
  refine ⟨inferInstance, inferInstance, ?_⟩
  have hi := hf.injective
  intro s' hs hg ht
  have htg : @IsTopologicalGroup G (TopologicalSpace.induced f s') _ := by
    let _ := s'
    exact isTopologicalGroup_induced f
  have ht2 : @T2Space G (TopologicalSpace.induced f s') := by
    let _ := s'
    let _ : TopologicalSpace G := TopologicalSpace.induced f s'
    exact (IsEmbedding.mk (IsInducing.induced f) hi).t2Space
  let _ : TopologicalSpace K := s
  have hle : t ≤ TopologicalSpace.induced f s' :=
    hf.eq_induced.le.trans (induced_mono hs)
  have heq := hm.2.2 _ hle htg ht2
  have he : 𝓝 (1 : G) = comap f (@nhds K s' 1) := by
    let _ : TopologicalSpace K := s'
    rw [← heq, nhds_induced, map_one]
  have hl : @nhds K s' 1 ≤ 𝓝 (1 : K) := by
    intro U hU
    obtain ⟨V, hV, hv, hvu⟩ := exists_mem_nhds_isClosed_subset hU
    have hp : f ⁻¹' V ∈ 𝓝 (1 : G) := hf.continuous.continuousAt.preimage_mem_nhds
      (by rw [map_one]; exact hV)
    rw [he] at hp
    obtain ⟨W, hW, hw⟩ := mem_comap.mp hp
    obtain ⟨A, ha, ha', ha1⟩ := (@mem_nhds_iff K s' 1 W).mp hW
    have hao : IsOpen[s] A := hs _ ha'
    refine (@mem_nhds_iff K s' 1 U).mpr ⟨A, ?_, ha', ha1⟩
    intro a haA
    apply hvu
    by_contra hn
    obtain ⟨_, ⟨hx, hy⟩, ⟨g, rfl⟩⟩ := mem_closure_iff_nhds.mp (hd a) _
      (inter_mem (hao.mem_nhds haA) (hv.isOpen_compl.mem_nhds hn))
    exact hy (hw (show f g ∈ W from ha hx))
  refine le_antisymm ((le_iff_nhds _ _).mpr fun x => ?_) hs
  rw [← @map_mul_left_nhds_one K s _ _ x, ← @map_mul_left_nhds_one K s' _ _ x]
  exact Filter.map_mono hl


private theorem compact_of_complete (X : Type) [AddCommGroup X] [UniformSpace X]
    [IsUniformAddGroup X] [CompleteSpace X] [T2Space X]
    (hm : IsMinimalGroup (Multiplicative X)) : CompactSpace X := by
  by_contra hn
  obtain ⟨s, hle, hg, ht, hne⟩ := coarser_of_noncompact hn (character X)
  have hg' : @IsTopologicalGroup (Multiplicative X) s _ := by
    let _ := s
    exact inferInstanceAs (IsTopologicalGroup (Multiplicative X))
  have ht' : @T2Space (Multiplicative X) s := ht
  exact hne (hm.2.2 _ hle hg' ht')

/-- **Prodanov–Stoyanov.** Every minimal abelian topological group embeds as
a dense subgroup of a compact Hausdorff abelian group. -/
public theorem exists_compact_completion (G : Type) [CommGroup G] [TopologicalSpace G]
    (hm : IsMinimalGroup G) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K) (_ : IsTopologicalGroup K)
      (_ : CompactSpace K) (_ : T2Space K) (ι : G →* K), IsEmbedding ι ∧ DenseRange ι := by
  have := hm.1
  have := hm.2.1
  let _ : UniformSpace G := IsTopologicalGroup.rightUniformSpace G
  have _ : IsUniformGroup G := isUniformGroup_of_commGroup
  have _ : IsUniformAddGroup (Additive G) :=
    ⟨(uniformContinuous_div : UniformContinuous fun p : G × G => p.1 / p.2)⟩
  have _ : T0Space (Additive G) := inferInstanceAs (T0Space G)
  let C := UniformSpace.Completion (Additive G)
  have _ : T2Space (Multiplicative C) := inferInstanceAs (T2Space C)
  let ι : G →* Multiplicative C :=
    { toFun := fun g => Multiplicative.ofAdd ((Additive.ofMul g : Additive G) : C)
      map_one' := congrArg Multiplicative.ofAdd (UniformSpace.Completion.coe_zero)
      map_mul' := fun a b => congrArg Multiplicative.ofAdd
        (UniformSpace.Completion.coe_add (Additive.ofMul a) (Additive.ofMul b)) }
  have he : IsEmbedding ι :=
    (UniformSpace.Completion.isUniformEmbedding_coe (Additive G)).isEmbedding
  have hd : DenseRange ι := UniformSpace.Completion.denseRange_coe
  have _ : CompactSpace C := compact_of_complete C (minimal_of_dense hm ι he hd)
  exact ⟨Multiplicative C, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, ι, he, hd⟩

end
end TopologyByExample.OpenProblems.Solutions.Prodanov

end _Consolidated_016

-- Source: SakaiReflection.lean
section _Consolidated_017

/-!
# Countable approximations in the finite powers of Sakai's space

For each ordinal cutoff choose countably many tuples whose projections are dense in
the projections of the prescribed sets. Take a sequence of cutoffs with all the chosen
coordinates below the next cutoff. At its supremum the retracted tuples belong to the
closures of the countable samples, by compactness of the auxiliary stages.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section
open Set Topology Function TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.SakaiOrdinal
open SakaiOrdinalStages

private abbrev Tuples (φ : ℝ → OmegaOne) (n : ℕ) := Fin (n + 1) → X φ

/-- A single retraction onto a space with a countable network reflects every member
of a countable family of sets of finite tuples into the closure of a countable sample. -/
theorem exists_reflection (φ : ℝ → OmegaOne) (F : (n j : ℕ) → Set (Fin (n + 1) → X φ)) :
    ∃ r : X φ → X φ, Continuous r ∧ HasCountableNetwork (range r) ∧
      ∃ E : (n j : ℕ) → Set (Fin (n + 1) → X φ), ∀ n j, (E n j).Countable ∧ E n j ⊆ F n j ∧
        ∀ p ∈ F n j, r ∘ p ∈ closure (E n j) := by
  classical
  let st (a : OmegaOne) (n : ℕ) (p : Tuples φ n) : Fin (n + 1) → P a := trunc a ∘ p
  choose D hc hDF hd using fun a n j ↦ SakaiStages.countable_image_approx (st a n) (F n j)
  let heights (a : OmegaOne) := ⋃ n : ℕ, ⋃ j : ℕ, ⋃ p ∈ D a n j,
    range (fun i ↦ ((p i).val.2 : OmegaOne))
  have hct (a : OmegaOne) : (heights a).Countable :=
    countable_iUnion fun n ↦ countable_iUnion fun j ↦
      (hc a n j).biUnion fun p _ ↦ countable_range _
  choose b hb using fun a ↦ OmegaOne.bddAbove_of_countable (hct a)
  let β : ℕ → OmegaOne := Nat.rec ⊥ (fun _ a ↦ max a (b a))
  have hm : Monotone β := monotone_nat_of_le_succ (fun n ↦ le_max_left _ _)
  let α := ⨆ n, β n
  have hB : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
  have hβα (k : ℕ) : β k ≤ α := le_ciSup hB k
  let E (n j : ℕ) := ⋃ k : ℕ, D (β k) n j
  have bound {n j : ℕ} {d : Tuples φ n} (hd : d ∈ E n j) (i : Fin (n + 1)) :
      (d i).val.2 ≤ α := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp hd
    have hh : (d i).val.2 ∈ heights (β k) :=
      mem_iUnion.mpr ⟨n, mem_iUnion.mpr ⟨j, mem_iUnion₂.mpr ⟨d, hk, mem_range_self i⟩⟩⟩
    exact (hb (β k) hh).trans ((le_max_right _ _).trans (hβα (k + 1)))
  refine ⟨retract φ α, continuous_retract _ _, countableNetwork_range_retract _ _, E, fun n j ↦
    ⟨countable_iUnion fun k ↦ hc _ _ _, iUnion_subset fun k ↦ hDF _ _ _, ?_⟩⟩
  intro p hp
  let q (k : ℕ) (v : Fin (n + 1) → P α) := link (β k) α ∘ v
  let D' := st α n '' E n j
  have ht (k : ℕ) : q k (st α n p) ∈ closure (q k '' D') := by
    have eqv (v : Tuples φ n) : q k (st α n v) = st (β k) n v := by
      funext i
      exact link_trunc (hβα k) _
    rw [eqv]
    apply closure_mono _ (hd (β k) n j (mem_image_of_mem _ hp))
    rintro _ ⟨v, hv, rfl⟩
    exact ⟨st α n v, mem_image_of_mem _ (mem_iUnion.mpr ⟨k, hv⟩), eqv v⟩
  have ht' : st α n p ∈ closure D' := by
    refine SakaiStages.mem_closure_of_stages q (fun k ↦
      continuous_pi fun i ↦ (continuous_link _ _).comp (continuous_apply i)) ?_ ?_ ht
    · intro k x y he
      funext i
      exact link_succ_refines β hm α k _ _ (congrFun he i)
    · intro x y he
      funext i
      exact links_separate β rfl _ _ (fun k ↦ congrFun (he k) i)
  let amb (v : Tuples φ n) := ambient ∘ v
  let liftStage (v : Fin (n + 1) → P α) := stageIncl α ∘ v
  have he : IsEmbedding amb := IsEmbedding.piMap (fun _ ↦ isEmbedding_ambient)
  have hlift : Continuous liftStage := continuous_pi fun i ↦
    (isEmbedding_stageIncl α).continuous.comp (continuous_apply i)
  rw [he.closure_eq_preimage_closure_image]
  change liftStage (st α n p) ∈ closure (amb '' E n j)
  apply closure_mono _ (mem_closure_image hlift.continuousAt ht')
  rintro _ ⟨_, ⟨d, hd, rfl⟩, rfl⟩
  exact ⟨d, hd, funext fun i ↦ (stageIncl_trunc (bound hd i)).symm⟩

end TopologyByExample.OpenProblems.Solutions.SakaiOrdinal

end
end _Consolidated_017

-- Source: SelectionAdditivity/IncreasingUnion.lean
section _Consolidated_018

/-!
# Increasing countable unions and `F_σ` subsets for `S_fin(Γ, Ω)` and `S₁(Γ, Ω)`

Let `Z` be a space and `A : ℕ → Set Z` a sequence of subsets such that every finite subset of
`Z` lies in some `A n` (for instance, an increasing sequence with union `Z`). If every subspace
`A n` has the selection property `S_fin(Γ, Ω)`, then so does `Z`; likewise for `S₁(Γ, Ω)`.

Given open `γ`-covers `𝒰 k` of `Z`, split the indices into the infinitely many infinite blocks
`{Nat.pair n j | j : ℕ}`. In block `n`, either some member of some `𝒰 (Nat.pair n j)` contains
all of `A n`, and we select it; or no member does, so the traces of the covers of block `n` on
`A n` are open `γ`-covers of `A n`, and the property of `A n` gives selections whose traces form
an `ω`-cover of `A n`. Either way, every finite subset of `A n` lies in a selected set. Since
every finite subset of `Z` lies in some `A n`, all the selected sets together form an
`ω`-cover of `Z`.

Combined with heredity for closed subsets, this shows that both properties are hereditary for
`F_σ` subsets: an `F_σ` subset is the increasing union of the closed sets
`F 0 ∪ ⋯ ∪ F n`.

## Main results

* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_forall_finset_subset` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_forall_finset_subset`.
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_monotone` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_monotone`: increasing
  countable unions.
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_iUnion_isClosed` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_iUnion_isClosed`: heredity for
  `F_σ` subsets.

## References

* T. Orenshtein and B. Tsaban, *Linear σ-additivity and some applications*,
  Trans. Amer. Math. Soc. 363 (2011), Section 2.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

variable {Z : Type*} [TopologicalSpace Z]

/-- If no member of an open `γ`-cover of `Z` contains `A`, the traces of its members on `A` form
an open `γ`-cover of `A`. -/
theorem image_preimage_val_mem_gammaCovers {A : Set Z} {𝒰 : Set (Set Z)}
    (h𝒰 : 𝒰 ∈ gammaCovers Z) (hA : ∀ U ∈ 𝒰, ¬ A ⊆ U) :
    ((Subtype.val : A → Z) ⁻¹' ·) '' 𝒰 ∈ gammaCovers A :=
  image_preimage_mem_gammaCovers continuous_subtypeVal h𝒰 fun U hU h =>
    hA U hU (by simpa [preimage_eq_univ_iff] using h)

/-- One block of the union argument for `S_fin(Γ, Ω)`: from a sequence of open `γ`-covers of `Z`
we can select finite subfamilies such that every finite subset of `A` lies in a selected set,
provided `A` has `S_fin(Γ, Ω)`. -/
theorem exists_sfin_selection_covering_finsets {A : Set Z}
    (hA : SelectionSfin (gammaCovers A) (omegaCovers A)) {𝒱 : ℕ → Set (Set Z)}
    (h𝒱 : ∀ j, 𝒱 j ∈ gammaCovers Z) :
    ∃ ℱ : ℕ → Set (Set Z), (∀ j, (ℱ j).Finite ∧ ℱ j ⊆ 𝒱 j) ∧
      ∀ F : Finset Z, (↑F : Set Z) ⊆ A → ∃ U ∈ ⋃ j, ℱ j, (↑F : Set Z) ⊆ U := by
  classical
  by_cases hex : ∃ j, ∃ U ∈ 𝒱 j, A ⊆ U
  · obtain ⟨j, U, hU, hAU⟩ := hex
    refine ⟨fun i => if i = j then {U} else ∅, fun i => ?_,
      fun F hF => ⟨U, mem_iUnion.2 ⟨j, by simp⟩, hF.trans hAU⟩⟩
    dsimp only
    split_ifs with h
    · subst h
      exact ⟨finite_singleton U, singleton_subset_iff.2 hU⟩
    · exact ⟨finite_empty, empty_subset _⟩
  · push Not at hex
    obtain ⟨𝒢, h𝒢, hω⟩ := hA _ fun j => image_preimage_val_mem_gammaCovers (h𝒱 j) (hex j)
    have hlift : ∀ j, ∃ ℱ ⊆ 𝒱 j, ℱ.Finite ∧ 𝒢 j = ((Subtype.val : A → Z) ⁻¹' ·) '' ℱ :=
      fun j => exists_subset_image_finite_and.1 ⟨𝒢 j, (h𝒢 j).2, (h𝒢 j).1, rfl⟩
    choose ℱ hℱsub hℱfin hℱeq using hlift
    refine ⟨ℱ, fun j => ⟨hℱfin j, hℱsub j⟩, fun F hF => ?_⟩
    obtain ⟨T, hT, hFT⟩ := hω.2.finite_subset (F.subtype (· ∈ A))
    obtain ⟨j, hj⟩ := mem_iUnion.1 hT
    rw [hℱeq j] at hj
    obtain ⟨U, hU, rfl⟩ := hj
    refine ⟨U, mem_iUnion.2 ⟨j, hU⟩, fun z hz => ?_⟩
    exact hFT (show (⟨z, hF hz⟩ : A) ∈ (↑(F.subtype (· ∈ A)) : Set A) by simpa using hz)

/-- One block of the union argument for `S₁(Γ, Ω)`: from a sequence of open `γ`-covers of `Z`
we can select one member of each such that every finite subset of `A` lies in a selected set,
provided `A` has `S₁(Γ, Ω)`. -/
theorem exists_s1_selection_covering_finsets {A : Set Z}
    (hA : SelectionS1 (gammaCovers A) (omegaCovers A)) {𝒱 : ℕ → Set (Set Z)}
    (h𝒱 : ∀ j, 𝒱 j ∈ gammaCovers Z) :
    ∃ U : ℕ → Set Z, (∀ j, U j ∈ 𝒱 j) ∧
      ∀ F : Finset Z, (↑F : Set Z) ⊆ A → ∃ j, (↑F : Set Z) ⊆ U j := by
  classical
  by_cases hex : ∃ j, ∃ U ∈ 𝒱 j, A ⊆ U
  · obtain ⟨j, U, hU, hAU⟩ := hex
    choose W hW using fun i => (h𝒱 i).1.nonempty
    refine ⟨fun i => if i = j then U else W i, fun i => ?_, fun F hF => ⟨j, ?_⟩⟩
    · dsimp only
      split_ifs with h
      · exact h ▸ hU
      · exact hW i
    · simpa using hF.trans hAU
  · push Not at hex
    obtain ⟨T, hT, hω⟩ := hA _ fun j => image_preimage_val_mem_gammaCovers (h𝒱 j) (hex j)
    choose U hU hUT using hT
    refine ⟨U, hU, fun F hF => ?_⟩
    obtain ⟨_, ⟨j, rfl⟩, hFT⟩ := hω.2.finite_subset (F.subtype (· ∈ A))
    refine ⟨j, fun z hz => ?_⟩
    have := hFT (show (⟨z, hF hz⟩ : A) ∈ (↑(F.subtype (· ∈ A)) : Set A) by simpa using hz)
    rw [← hUT j] at this
    exact this

/-- If every finite subset of `Z` lies in one of the subspaces `A n`, and each `A n` has
`S_fin(Γ, Ω)`, then `Z` has `S_fin(Γ, Ω)`. -/
theorem selectionSfin_gamma_omega_of_forall_finset_subset {A : ℕ → Set Z}
    (hA : ∀ n, SelectionSfin (gammaCovers (A n)) (omegaCovers (A n)))
    (hcov : ∀ F : Finset Z, ∃ n, (↑F : Set Z) ⊆ A n) :
    SelectionSfin (gammaCovers Z) (omegaCovers Z) := by
  intro 𝒰 h𝒰
  choose ℱ hℱ hcovn using fun n =>
    exists_sfin_selection_covering_finsets (hA n) (𝒱 := fun j => 𝒰 (Nat.pair n j))
      fun j => h𝒰 _
  have hsub : ∀ k : ℕ, ℱ k.unpair.1 k.unpair.2 ⊆ 𝒰 k := fun k => by
    simpa only [Nat.pair_unpair] using (hℱ k.unpair.1 k.unpair.2).2
  refine ⟨fun k : ℕ => ℱ k.unpair.1 k.unpair.2, fun k => ⟨(hℱ _ _).1, hsub k⟩, ?_⟩
  have hmem : ∀ U ∈ ⋃ k : ℕ, ℱ k.unpair.1 k.unpair.2, ∃ k, U ∈ 𝒰 k := fun U hU => by
    obtain ⟨k, hk⟩ := mem_iUnion.1 hU
    exact ⟨k, hsub k hk⟩
  refine mem_omegaCovers_of_finite_subset (fun U hU => ?_) (fun hU => ?_) fun F => ?_
  · obtain ⟨k, hk⟩ := hmem U hU
    exact (h𝒰 k).1.isOpen U hk
  · obtain ⟨k, hk⟩ := hmem univ hU
    exact (h𝒰 k).1.not_univ hk
  · obtain ⟨n, hn⟩ := hcov F
    obtain ⟨U, hU, hFU⟩ := hcovn n F hn
    obtain ⟨j, hj⟩ := mem_iUnion.1 hU
    exact ⟨U, mem_iUnion.2 ⟨Nat.pair n j, by simpa only [Nat.unpair_pair] using hj⟩, hFU⟩

/-- If every finite subset of `Z` lies in one of the subspaces `A n`, and each `A n` has
`S₁(Γ, Ω)`, then `Z` has `S₁(Γ, Ω)`. -/
theorem selectionS1_gamma_omega_of_forall_finset_subset {A : ℕ → Set Z}
    (hA : ∀ n, SelectionS1 (gammaCovers (A n)) (omegaCovers (A n)))
    (hcov : ∀ F : Finset Z, ∃ n, (↑F : Set Z) ⊆ A n) :
    SelectionS1 (gammaCovers Z) (omegaCovers Z) := by
  intro 𝒰 h𝒰
  choose U hU hcovn using fun n =>
    exists_s1_selection_covering_finsets (hA n) (𝒱 := fun j => 𝒰 (Nat.pair n j))
      fun j => h𝒰 _
  have hsel : ∀ k : ℕ, U k.unpair.1 k.unpair.2 ∈ 𝒰 k := fun k => by
    simpa only [Nat.pair_unpair] using hU k.unpair.1 k.unpair.2
  refine ⟨fun k : ℕ => U k.unpair.1 k.unpair.2, hsel, ?_⟩
  refine mem_omegaCovers_of_finite_subset ?_ ?_ fun F => ?_
  · rintro _ ⟨k, rfl⟩
    exact (h𝒰 k).1.isOpen _ (hsel k)
  · rintro ⟨k, hk⟩
    exact (h𝒰 k).1.not_univ (hk ▸ hsel k)
  · obtain ⟨n, hn⟩ := hcov F
    obtain ⟨j, hFU⟩ := hcovn n F hn
    exact ⟨_, ⟨Nat.pair n j, rfl⟩, by simpa only [Nat.unpair_pair] using hFU⟩

omit [TopologicalSpace Z] in
/-- Every finite subset of the union of an increasing sequence of sets lies in one of them. -/
theorem exists_finset_subset_of_monotone {A : ℕ → Set Z} (hmono : Monotone A)
    (hunion : ⋃ n, A n = univ) (F : Finset Z) : ∃ n, (↑F : Set Z) ⊆ A n := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨0, by simp⟩
  | insert a s _ ih =>
    obtain ⟨n, hn⟩ := ih
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hunion.symm ▸ mem_univ a : a ∈ ⋃ n, A n)
    refine ⟨max m n, ?_⟩
    rw [Finset.coe_insert]
    exact insert_subset (hmono (le_max_left m n) hm) (hn.trans (hmono (le_max_right m n)))

/-- `S_fin(Γ, Ω)` is preserved by increasing countable unions. -/
theorem selectionSfin_gamma_omega_of_monotone {A : ℕ → Set Z} (hmono : Monotone A)
    (hunion : ⋃ n, A n = univ)
    (hA : ∀ n, SelectionSfin (gammaCovers (A n)) (omegaCovers (A n))) :
    SelectionSfin (gammaCovers Z) (omegaCovers Z) :=
  selectionSfin_gamma_omega_of_forall_finset_subset hA
    (exists_finset_subset_of_monotone hmono hunion)

/-- `S₁(Γ, Ω)` is preserved by increasing countable unions. -/
theorem selectionS1_gamma_omega_of_monotone {A : ℕ → Set Z} (hmono : Monotone A)
    (hunion : ⋃ n, A n = univ)
    (hA : ∀ n, SelectionS1 (gammaCovers (A n)) (omegaCovers (A n))) :
    SelectionS1 (gammaCovers Z) (omegaCovers Z) :=
  selectionS1_gamma_omega_of_forall_finset_subset hA
    (exists_finset_subset_of_monotone hmono hunion)

/-- For closed sets `F n`, the partial unions `F 0 ∪ ⋯ ∪ F n`, viewed inside `⋃ n, F n`, are
closed-embedded in `Z` through the two subtype inclusions. -/
theorem isClosedEmbedding_accumulate_val {F : ℕ → Set Z} (hF : ∀ n, IsClosed (F n)) (n : ℕ) :
    IsClosedEmbedding (fun x : ((Subtype.val : (⋃ m, F m) → Z) ⁻¹' accumulate F n) =>
      (x : (⋃ m, F m)).val) := by
  refine ⟨IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal, ?_⟩
  have : range (fun x : ((Subtype.val : (⋃ m, F m) → Z) ⁻¹' accumulate F n) =>
      (x : (⋃ m, F m)).val) = accumulate F n := by
    ext z
    refine ⟨?_, fun hz => ?_⟩
    · rintro ⟨x, rfl⟩
      exact x.property
    · exact ⟨⟨⟨z, accumulate_subset_iUnion n hz⟩, hz⟩, rfl⟩
  rw [this, accumulate_def]
  exact (finite_le_nat n).isClosed_biUnion fun m _ => hF m

omit [TopologicalSpace Z] in
/-- The partial unions `F 0 ∪ ⋯ ∪ F n`, as subsets of `⋃ n, F n`, increase to the whole
space. -/
theorem iUnion_preimage_val_accumulate (F : ℕ → Set Z) :
    ⋃ n, ((Subtype.val : (⋃ m, F m) → Z) ⁻¹' accumulate F n) = univ := by
  rw [← preimage_iUnion, iUnion_accumulate, Subtype.coe_preimage_self]

/-- `S_fin(Γ, Ω)` is hereditary for `F_σ` subsets. -/
theorem selectionSfin_gamma_omega_iUnion_isClosed {F : ℕ → Set Z} (hF : ∀ n, IsClosed (F n))
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers (⋃ n, F n)) (omegaCovers (⋃ n, F n)) :=
  selectionSfin_gamma_omega_of_monotone (fun _ _ h => preimage_mono (monotone_accumulate h))
    (iUnion_preimage_val_accumulate F) fun n =>
      selectionSfin_gamma_omega_of_isClosedEmbedding (isClosedEmbedding_accumulate_val hF n) hZ

/-- `S₁(Γ, Ω)` is hereditary for `F_σ` subsets. -/
theorem selectionS1_gamma_omega_iUnion_isClosed {F : ℕ → Set Z} (hF : ∀ n, IsClosed (F n))
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers (⋃ n, F n)) (omegaCovers (⋃ n, F n)) :=
  selectionS1_gamma_omega_of_monotone (fun _ _ h => preimage_mono (monotone_accumulate h))
    (iUnion_preimage_val_accumulate F) fun n =>
      selectionS1_gamma_omega_of_isClosedEmbedding (isClosedEmbedding_accumulate_val hF n) hZ

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_018

-- Source: TbeOp0276/Antichain.lean
section _Consolidated_019

/-!
# Finite Rudin–Keisler antichains of weak P-points on `ℕ`

An OK ultrafilter indexed by an uncountable set is a weak P-point in the combinatorial sense: for
every countable family of free ultrafilters different from it there is one of its members that
belongs to none of them. This is Kunen's observation that OK points are weak P-points (K. Kunen,
*Weak P-points in N\**, 1980, not read), proved here directly for ultrafilters. Transporting the
incomparable OK ultrafilters of `Incomparable` to `ℕ` gives, for every `n`, `n` free weak P-points
on `ℕ` that are pairwise Rudin–Keisler incomparable (a finite case of a theorem of Simon, which we
have not read; the argument is our own).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section
open Set Filter Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0276

open TopologyByExample.LinkedFilters TopologyByExample.OpenProblems TopologyByExample.SetTheory

/-- An OK ultrafilter over an uncountable index set avoids every countable family of other free
ultrafilters: some member of it belongs to none of them. -/
theorem IsOKUltrafilter.exists_mem_not_mem {ι α : Type} [Uncountable ι] {u : Ultrafilter α}
    (hu : IsOKUltrafilter ι u) (h : ℕ → Ultrafilter α)
    (hh : ∀ k, (h k : Filter α) ≤ cofinite ∧ h k ≠ u) : ∃ S ∈ u, ∀ k, S ∉ h k := by
  classical
  have hU (k : ℕ) : ∃ U ∈ u, U ∉ h k := by
    by_contra hc
    push Not at hc
    exact (hh k).2 (Ultrafilter.eq_of_le fun s hs ↦ hc s hs)
  choose U hUu hUh using hU
  obtain ⟨V, hV, hVW⟩ := hu (decreasingSequence U) (decreasingSequence_mem hUu)
  have hbad (k : ℕ) : {x : ι | V x ∈ h k}.Finite := by
    by_contra hinf
    obtain ⟨E, hEsub, hEcard⟩ := Set.Infinite.exists_subset_card_eq hinf (k + 1)
    have hE : E.Nonempty := Finset.card_pos.mp (by omega)
    have hmem : finiteIntersection V E ∈ h k :=
      (biInter_finset_mem E).mpr fun x hx ↦ hEsub hx
    have hfin := hVW E hE
    have hW : decreasingSequence U E.card ∈ h k := by
      apply mem_of_superset (inter_mem hmem ((hh k).1 hfin.compl_mem_cofinite))
      intro z hz
      by_contra hzW
      exact hz.2 ⟨hz.1, hzW⟩
    rw [hEcard] at hW
    exact hUh k (mem_of_superset hW fun z hz ↦
      decreasingSequence_subset U k (decreasingSequence_antitone U (Nat.le_succ k) hz))
  have hcount : (⋃ k, {x : ι | V x ∈ h k}).Countable :=
    Set.countable_iUnion fun k ↦ (hbad k).countable
  obtain ⟨x, hx⟩ : (⋃ k, {x : ι | V x ∈ h k})ᶜ.Nonempty := by
    by_contra hne
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hne
    exact not_countable_univ (hne ▸ hcount)
  refine ⟨V x, hV x, fun k hk ↦ hx (mem_iUnion.mpr ⟨k, hk⟩)⟩

/-- For every `n` there are `n` free weak P-points on `ℕ` that are pairwise Rudin–Keisler
incomparable. -/
theorem exists_weakP_rk_antichain (n : ℕ) :
    ∃ w : Fin n → Ultrafilter ℕ, (∀ i, IsFreeUltrafilter (w i) ∧
      ∀ h : ℕ → Ultrafilter ℕ, (∀ k, IsFreeUltrafilter (h k) ∧ h k ≠ w i) →
        ∃ S ∈ w i, ∀ k, S ∉ h k) ∧
      ∀ i j, IsRudinKeislerBelow (w i) (w j) → i = j := by
  classical
  obtain ⟨u, huF, hOK, hinc⟩ := exists_ok_incomparable LinkedMatrix.rowEntry
    (fun x y _ _ h ↦ LinkedMatrix.rowEntry_mono x y h)
    LinkedMatrix.row_finite_excess_intersection LinkedMatrix.rowFilter
    LinkedMatrix.row_matrix_independent LinkedMatrix.rowFilter_le_cofinite
    LinkedMatrix.cardinal_index n
  let e : LinkedMatrix.Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((Cardinal.mk_eq_aleph0 LinkedMatrix.Ground).trans Cardinal.mk_nat.symm))
  have : Uncountable LinkedMatrix.Index := Cardinal.aleph0_lt_mk_iff.mp
    (by rw [LinkedMatrix.cardinal_index]; exact Cardinal.aleph0_lt_continuum)
  refine ⟨fun i ↦ (u i).map e, fun i ↦ ⟨?_, fun h hh ↦ ?_⟩, fun i j ⟨f, hf⟩ ↦ ?_⟩
  · intro s hs
    change e ⁻¹' s ∈ u i
    apply huF i
    apply LinkedMatrix.rowFilter_le_cofinite
    exact mem_cofinite.mpr (by
      simpa only [preimage_compl] using (mem_cofinite.mp hs).preimage e.injective.injOn)
  · exact IsOKUltrafilter.exists_mem_not_mem ((hOK i).map_equiv e) h hh
  · by_contra hij
    apply hinc i j hij (e.symm ∘ f ∘ e)
    have h1 : ((u j).map (e.symm ∘ f ∘ e)) = (((u j).map e).map f).map e.symm := by
      simp only [Ultrafilter.map_map]
    rw [h1, hf, Ultrafilter.map_map, Equiv.symm_comp_self]
    exact Ultrafilter.map_id _

end TopologyByExample.OpenProblems.Solutions.TbeOp0276

end
end _Consolidated_019
