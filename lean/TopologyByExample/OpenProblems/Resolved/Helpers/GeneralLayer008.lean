/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Combinatorics.Colex
public import Mathlib.Data.Nat.BitIndices
public import Mathlib.Data.Nat.Squarefree
public import Mathlib.Topology.Algebra.Group.Subgroup
public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer005
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer006
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import Mathlib.Algebra.Field.ZMod
import Mathlib.Algebra.Order.Ring.Star
public import TopologyByExample.Theorems.Consolidated.GeneralLayer028
public import TopologyByExample.Theorems.Consolidated.GeneralLayer033
public import TopologyByExample.Theorems.Consolidated.GeneralLayer036
public import TopologyByExample.Theorems.Consolidated.GeneralLayer038
public import TopologyByExample.Theorems.Consolidated.TbeOp0838

/-!
# `TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer008`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CpIntervalSquare/Matching.lean
section _Consolidated_001

/-!
# Matching coordinates across a continuous right inverse

Suppose a continuous map between two pointwise function spaces has a continuous right inverse.
Apply the finite control lemma in each direction. At least one reverse control set must contain
the original output coordinate. Otherwise a function supported away from all of the reverse
controls contradicts the right inverse identity. Labelling the two matched coordinates gives
a countable cover by closed relations, each single-valued in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CpIntervalSquare

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private def zeroFn (X : Type) [TopologicalSpace X] : CpSpace X :=
  ⟨fun _ ↦ 0, continuous_const⟩

private def rescale (G : CpSpace Y → CpSpace X) (k : ℕ) (f : CpSpace Y) : CpSpace X :=
  ⟨fun x ↦ ((k : ℝ) + 2) * ((G f).val x - (G (zeroFn Y)).val x),
    continuous_const.mul ((G f).prop.sub (G (zeroFn Y)).prop)⟩

private theorem continuous_rescale (G : CpSpace Y → CpSpace X) (hG : Continuous G) (k : ℕ) :
    Continuous (rescale G k) :=
  (continuous_pi (fun x ↦ continuous_const.mul
    ((((continuous_apply x).comp continuous_subtypeVal).comp hG).sub continuous_const))).subtype_mk
      _

/-- If `H` admits a continuous right inverse, countably many closed partial matchings between
the bases cover its output base. Each matching has injective projections in both directions. -/
theorem closed_matching_cover [T35Space X] [T35Space Y]
    [SeparableSpace C(X, ℝ)] [SeparableSpace C(Y, ℝ)]
    (H : CpSpace X → CpSpace Y) (hH : Continuous H)
    (G : CpSpace Y → CpSpace X) (hG : Continuous G) (hs : RightInverse G H) :
    ∃ R : (Code × ℕ × Code) → Set (Y × X), (∀ j, IsClosed (R j)) ∧
      (∀ j y x x', (y, x) ∈ R j → (y, x') ∈ R j → x = x') ∧
      (∀ j x y y', (y, x) ∈ R j → (y', x) ∈ R j → y = y') ∧
      (∀ y, ∃ j x, (y, x) ∈ R j) := by
  classical
  let R (j : Code × ℕ × Code) : Set (Y × X) :=
    {p | pivot H j.1 p} ∩ Prod.swap ⁻¹' {p | pivot (rescale G j.2.1) j.2.2 p}
  refine ⟨R, fun j ↦ (closed_pivot H j.1).inter ((closed_pivot _ _).preimage
    (continuous_snd.prodMk continuous_fst)), ?_, ?_, ?_⟩
  · exact fun j y x x' h h' ↦ unique H j.1 h.1 h'.1
  · exact fun j x y y' h h' ↦ unique (rescale G j.2.1) j.2.2 h.2 h'.2
  intro y
  obtain ⟨k, S, ctrl, lab⟩ := forward H hH (G (zeroFn Y))
    (fun z ↦ congrArg (fun f : CpSpace Y ↦ f.val z) (hs (zeroFn Y))) y
  have hz (x : X) : (rescale G k (zeroFn Y)).val x = 0 := by simp only [rescale, sub_self, mul_zero]
  choose n T rev labels using fun x : S ↦
    forward (rescale G k) (continuous_rescale G hG k) (zeroFn Y) hz x.val
  let A : Set Y := ⋃ x : S, ↑(T x)
  have hit : y ∈ A := by
    by_contra miss
    have fin : A.Finite := finite_iUnion fun x ↦ (T x).finite_toSet
    obtain ⟨v, hv, hy, hA⟩ := CompletelyRegularSpace.completely_regular_isOpen y Aᶜ
      fin.isClosed.isOpen_compl miss
    let g : CpSpace Y := ⟨fun t ↦ 2 * (1 - (v t).val),
      continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp hv))⟩
    have hg (z : Y) (zh : z ∈ A) : g.val z = 0 := by
      have h : v z = 1 := hA (by simpa only [compl_compl] using zh)
      simp only [h, Icc.coe_one, sub_self, mul_zero, g]
    have bound := ctrl (G g) (fun x hx ↦ by
      let i : S := ⟨x, hx⟩
      have hb := rev i g (fun z hz ↦ by
        rw [hg z (mem_iUnion.mpr ⟨i, hz⟩)]
        change dist (0 : ℝ) 0 < 1 / ((n i : ℝ) + 1)
        rw [dist_self]
        positivity)
      change |((k : ℝ) + 2) * ((G g).val x - (G (zeroFn Y)).val x)| ≤ 1 at hb
      rw [abs_mul, abs_of_pos (by positivity : 0 < (k : ℝ) + 2)] at hb
      rw [Real.dist_eq, lt_div_iff₀ (by positivity)]
      by_cases he : |(G g).val x - (G (zeroFn Y)).val x| = 0
      · simp only [he, zero_mul, zero_lt_one]
      · have hp := lt_of_le_of_ne (abs_nonneg _) (Ne.symm he)
        nlinarith)
    rw [hs g] at bound
    norm_num [g, hy] at bound
  obtain ⟨x, hx⟩ := mem_iUnion.mp hit
  obtain ⟨c, hc⟩ := lab x.val x.prop
  obtain ⟨d, hd⟩ := labels x y hx
  exact ⟨(c, k, d), x.val, hc, hd⟩

end TopologyByExample.OpenProblems.Solutions.CpIntervalSquare

end

end _Consolidated_001

-- Source: SelectionAdditivity/ClosedHeredity.lean
section _Consolidated_002

/-!
# `S_fin(Γ, Ω)` and `S₁(Γ, Ω)` pass to closed subspaces

If `Z` has the selection property `S_fin(Γ, Ω)` (or `S₁(Γ, Ω)`) and `f : C → Z` is a closed
embedding, then `C` has the same property. Given open `γ`-covers of `C`, extend each member
`V` to the open set `f '' V ∪ (range f)ᶜ` of `Z`; this gives open `γ`-covers of `Z`. Apply the
property in `Z` and take preimages of the selected sets. In particular both properties are
hereditary for closed subsets and invariant under homeomorphisms.

## Main results

* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_isClosedEmbedding`
* `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_isClosedEmbedding`
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_of_isClosed` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_of_isClosed`: closed subspaces.
* `TopologyByExample.SelectionPrinciples.selectionSfin_gamma_omega_congr` and
  `TopologyByExample.SelectionPrinciples.selectionS1_gamma_omega_congr`: homeomorphism invariance.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function Topology TopologyByExample.OpenProblems

namespace TopologyByExample.SelectionPrinciples

variable {C Z : Type*} [TopologicalSpace C] [TopologicalSpace Z]

/-- `S_fin(Γ, Ω)` passes from a space to any space that closed-embeds in it. -/
theorem selectionSfin_gamma_omega_of_isClosedEmbedding {f : C → Z} (hf : IsClosedEmbedding f)
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers C) (omegaCovers C) := by
  intro 𝒰 h𝒰
  obtain ⟨𝒢, h𝒢, hω⟩ := hZ (fun n => closedExtend f '' 𝒰 n)
    (fun n => image_closedExtend_mem_gammaCovers hf (h𝒰 n))
  refine ⟨fun n => (f ⁻¹' ·) '' 𝒢 n, fun n => ⟨(h𝒢 n).1.image _, ?_⟩, ?_⟩
  · rintro _ ⟨W, hW, rfl⟩
    obtain ⟨V, hV, rfl⟩ := (h𝒢 n).2 hW
    simpa only [preimage_closedExtend hf.injective] using hV
  · rw [← image_iUnion]
    refine image_preimage_mem_omegaCovers hf.continuous hω fun W hW => ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hW
    obtain ⟨V, hV, rfl⟩ := (h𝒢 n).2 hn
    rw [preimage_closedExtend hf.injective]
    rintro rfl
    exact (h𝒰 n).1.not_univ hV

/-- `S₁(Γ, Ω)` passes from a space to any space that closed-embeds in it. -/
theorem selectionS1_gamma_omega_of_isClosedEmbedding {f : C → Z} (hf : IsClosedEmbedding f)
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers C) (omegaCovers C) := by
  intro 𝒰 h𝒰
  obtain ⟨U, hU, hω⟩ := hZ (fun n => closedExtend f '' 𝒰 n)
    (fun n => image_closedExtend_mem_gammaCovers hf (h𝒰 n))
  choose V hV hVU using hU
  have hVeq : ∀ n, f ⁻¹' U n = V n := fun n => by
    rw [← hVU n, preimage_closedExtend hf.injective]
  refine ⟨V, hV, ?_⟩
  have : range V = (f ⁻¹' ·) '' range U := by
    rw [← range_comp]
    exact congrArg range (funext fun n => (hVeq n).symm)
  rw [this]
  refine image_preimage_mem_omegaCovers hf.continuous hω ?_
  rintro _ ⟨n, rfl⟩
  rw [hVeq n]
  rintro h
  exact (h𝒰 n).1.not_univ (h ▸ hV n)

/-- `S_fin(Γ, Ω)` is hereditary for closed subsets. -/
theorem selectionSfin_gamma_omega_of_isClosed {A : Set Z} (hA : IsClosed A)
    (hZ : SelectionSfin (gammaCovers Z) (omegaCovers Z)) :
    SelectionSfin (gammaCovers A) (omegaCovers A) :=
  selectionSfin_gamma_omega_of_isClosedEmbedding hA.isClosedEmbedding_subtypeVal hZ

/-- `S₁(Γ, Ω)` is hereditary for closed subsets. -/
theorem selectionS1_gamma_omega_of_isClosed {A : Set Z} (hA : IsClosed A)
    (hZ : SelectionS1 (gammaCovers Z) (omegaCovers Z)) :
    SelectionS1 (gammaCovers A) (omegaCovers A) :=
  selectionS1_gamma_omega_of_isClosedEmbedding hA.isClosedEmbedding_subtypeVal hZ

/-- `S_fin(Γ, Ω)` is invariant under homeomorphisms. -/
theorem selectionSfin_gamma_omega_congr (e : C ≃ₜ Z) :
    SelectionSfin (gammaCovers C) (omegaCovers C) ↔
      SelectionSfin (gammaCovers Z) (omegaCovers Z) :=
  ⟨selectionSfin_gamma_omega_of_isClosedEmbedding e.symm.isClosedEmbedding,
    selectionSfin_gamma_omega_of_isClosedEmbedding e.isClosedEmbedding⟩

/-- `S₁(Γ, Ω)` is invariant under homeomorphisms. -/
theorem selectionS1_gamma_omega_congr (e : C ≃ₜ Z) :
    SelectionS1 (gammaCovers C) (omegaCovers C) ↔
      SelectionS1 (gammaCovers Z) (omegaCovers Z) :=
  ⟨selectionS1_gamma_omega_of_isClosedEmbedding e.symm.isClosedEmbedding,
    selectionS1_gamma_omega_of_isClosedEmbedding e.isClosedEmbedding⟩

end TopologyByExample.SelectionPrinciples

end

end _Consolidated_002

-- Source: TbeOp0263/Network.lean
section _Consolidated_003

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
  simpa only [mem_univ, iUnion_true] using closed_union_of_discrete (D.discrete m) (D.closed m) univ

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

end _Consolidated_003

-- Source: TbeOp0434/Cover.lean
section _Consolidated_004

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
    simpa only [hφ0 hz, Pi.zero_apply, add_zero, g] using mem_of_mem_nhds (ht z)
  obtain ⟨f, hfU, hfg⟩ := hg
  have hle := hy f hfU
  rw [hfg] at hle
  simp only [hφ1 (mem_singleton y), Pi.one_apply, add_sub_cancel_left, abs_one, one_div, g] at hle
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

end _Consolidated_004

-- Source: TbeOp0677/Group.lean
section _Consolidated_005

/-!
# An ω-bounded Boolean group from a matrix

Encode each entry above the diagonal as a nonzero pair of bits. The two bit rows
at each index are elements of the group. In general an element is obtained by
applying an additive functional to every column. We require the functional to
depend on a countable set of rows, but it need not be continuous. The elements
with a given countable support form a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section
open Set Cardinal Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

/-- Each entry of the matrix is a pair of bits. -/
abbrev Pair := ZMod 2 × ZMod 2

/-- The three possible entries above the diagonal. -/
abbrev Color := {z : Pair // z ≠ 0}

/-- The interval admits a surjection onto the three colors. -/
theorem exists_decode : ∃ q : unitInterval → Color, Function.Surjective q := by
  have : Nonempty Color := ⟨⟨(1, 0), by decide⟩⟩
  obtain ⟨e⟩ : Nonempty (Color ↪ unitInterval) :=
    (Cardinal.le_def _ _).mp (mk_le_aleph0.trans (aleph0_lt_continuum.le.trans_eq
      mk_unitInterval.symm))
  exact ⟨_, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Decode the interval values of the pattern theorem into nonzero pairs. -/
def decode : unitInterval → Color := exists_decode.choose

/-- Each nonzero pair is represented by an interval value. -/
theorem decode_surjective : Function.Surjective decode := exists_decode.choose_spec

variable (c : Index → Index → unitInterval)

/-- Below and on the diagonal, both bits vanish. -/
def column (β α : Index) : Pair := if α < β then decode (c α β) else 0

/-- The elements represented by additive functionals depending only on rows in `S`. -/
def piece (S : Set Index) : Set (Index → ZMod 2) :=
  {x | ∃ f : (Index → Pair) →+ ZMod 2,
    (∀ u v, EqOn u v S → f u = f v) ∧ ∀ β, x β = f (column c β)}

/-- Enlarging a support preserves every represented group element. -/
theorem piece_mono {R S : Set Index} (h : R ⊆ S) : piece c R ⊆ piece c S := by
  rintro x ⟨f, hf, he⟩
  exact ⟨f, fun u v huv ↦ hf u v (huv.mono h), he⟩

/-- The defining equations on functionals are closed in the topology of pointwise
convergence. Evaluating at the columns preserves compactness. -/
theorem compact_piece (S : Set Index) : IsCompact (piece c S) := by
  let F : Set ((Index → Pair) → ZMod 2) :=
    {f | (∀ u v, f (u + v) = f u + f v) ∧ (∀ u v, EqOn u v S → f u = f v)}
  have hF : IsClosed F := by
    have eval (u : Index → Pair) : Continuous fun f : (Index → Pair) → ZMod 2 ↦ f u :=
      continuous_apply u
    simp only [F, ofPred_and, ofPred_forall]
    refine IsClosed.inter ?_ ?_
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦
        isClosed_eq (eval _) ((eval u).add (eval v)))
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦
        isClosed_eq (eval u) (eval v))
  let ev := fun f : (Index → Pair) → ZMod 2 ↦ fun β ↦ f (column c β)
  have he : piece c S = ev '' F := by
    ext x
    constructor
    · rintro ⟨f, hf, hx⟩
      exact ⟨f, ⟨map_add f, hf⟩, (funext hx).symm⟩
    · rintro ⟨f, ⟨ha, hf⟩, rfl⟩
      exact ⟨AddMonoidHom.mk' f ha, hf, fun _ ↦ rfl⟩
  rw [he]
  exact hF.isCompact.image (continuous_pi fun _ ↦ continuous_apply _)

/-- The union of the compact pieces over countable supports. -/
def subgroup : AddSubgroup (Index → ZMod 2) where
  carrier := {x | ∃ S : Set Index, S.Countable ∧ x ∈ piece c S}
  zero_mem' := ⟨∅, countable_empty, 0, fun _ _ _ ↦ rfl, fun _ ↦ rfl⟩
  neg_mem' := by
    rintro x ⟨S, hs, f, hf, hx⟩
    exact ⟨S, hs, -f, fun u v h ↦ congrArg Neg.neg (hf u v h),
      fun β ↦ congrArg Neg.neg (hx β)⟩
  add_mem' := by
    rintro x y ⟨S, hs, f, hf, hx⟩ ⟨T, ht, g, hg, hy⟩
    refine ⟨S ∪ T, hs.union ht, f + g, fun u v huv ↦ ?_, fun β ↦ congrArg₂ (· + ·) (hx β) (hy β)⟩
    exact congrArg₂ (· + ·) (hf u v (huv.mono subset_union_left))
      (hg u v (huv.mono subset_union_right))

/-- The Boolean group with its subspace topology. -/
abbrev G := ↥(subgroup c)

/-- Every countable set lies in a compact piece. -/
theorem omegaBounded (A : Set (G c)) (hA : A.Countable) : IsCompact (closure A) := by
  have := hA.to_subtype
  choose S hs hx using fun x : A ↦
    (show ∃ S : Set Index, S.Countable ∧ x.val.val ∈ piece c S from x.val.property)
  let T := ⋃ x : A, S x
  have ht : T.Countable := countable_iUnion hs
  let C : Set (G c) := Subtype.val ⁻¹' piece c T
  have hc : IsCompact C := by
    apply IsEmbedding.subtypeVal.isCompact_iff.mpr
    have he : Subtype.val '' C = piece c T := by
      refine Subset.antisymm (image_preimage_subset _ _) ?_
      exact fun x h ↦ ⟨⟨x, T, ht, h⟩, h, rfl⟩
    rw [he]
    exact compact_piece c T
  have ha : A ⊆ C := fun x h ↦ piece_mono c (subset_iUnion S ⟨x, h⟩) (hx ⟨x, h⟩)
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal ha hc.isClosed)

/-- Countable compactness follows from the compactness of countable closures. -/
theorem countablyCompact : CountablyCompactSpace (G c) :=
  countablyCompactSpace_of_omegaBounded (omegaBounded c)

/-- Every neighbourhood contains all group elements agreeing with its centre
on a suitable finite set of coordinates. -/
theorem finite_test {U : Set (G c)} (hu : IsOpen U) {x : G c} (hx : x ∈ U) :
    ∃ F : Finset Index, ∀ y : G c, EqOn y.val x.val F → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, u, h, hf⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨F, fun y hy ↦ hf ?_⟩
  intro j hj
  rw [hy hj]
  exact (h j hj).2

end TopologyByExample.OpenProblems.Solutions.TbeOp0677

end
end

end _Consolidated_005

-- Source: TbeOp0898/Essential.lean
section _Consolidated_006

/-!
# A minimal dense subgroup is essential

`essential_of_minimal`: a minimal dense subgroup `G` of a Hausdorff topological group `K` meets
every nontrivial closed normal subgroup `N` of `K`. This is the special case, for the inclusion
of `G`, of `TbeOp1153.not_isMinimalGroup_of_closedSubgroup` (if `N` met `G` only in `1`, the
quotient map would induce a strictly coarser Hausdorff group topology on `G`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0898

/-- A minimal dense subgroup of a Hausdorff topological group meets every nontrivial
closed normal subgroup. -/
theorem essential_of_minimal {K : Type} [Group K] [TopologicalSpace K] [IsTopologicalGroup K]
    [T2Space K] (G : Subgroup K) (hd : Dense (G : Set K)) (minimal : IsMinimalGroup G) :
    Essential G := by
  intro N normal closed nontriv
  by_contra! fail
  exact TbeOp1153.not_isMinimalGroup_of_closedSubgroup G.subtype continuous_subtypeVal
    (by simpa [DenseRange] using hd) N closed nontriv
    (fun d hd => Subtype.ext (fail _ hd d.property)) minimal

end TopologyByExample.OpenProblems.Solutions.TbeOp0898

end

end _Consolidated_006

-- Source: TbeOp0906/Universal.lean
section _Consolidated_007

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
  · simp only [tau, h, Nat.mem_bitIndices, true_and, h.not_gt, Bool.not_eq_true, false_and,
      or_false, false_or, Bool.not_eq_false]
  · simp only [tau, h.not_gt, Nat.mem_bitIndices, false_and, h, Bool.not_eq_true, true_and,
      false_or, or_false]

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

end _Consolidated_007

-- Source: TbeOp1153/Squarefree.lean
section _Consolidated_008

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
  | 0 => by simpa only [zero_add, pow_one] using hx.1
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

end _Consolidated_008

-- Source: TbeOp4200/Concrete.lean
section _Consolidated_009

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
  · simp only [tsub_le_iff_right, le_add_iff_nonneg_right, zero_le_one, Std.le_refl, and_self]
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
theorem Bc_diag (n : ℕ) (x : ℕ → α) : Bc Z n (x, x) = U Z n x := by simp only [Bc, ↓reduceIte]

/-- Off-diagonal points are isolated. -/
theorem Bc_off {n : ℕ} {q : (ℕ → α) × (ℕ → α)} (h : q.1 ≠ q.2) : Bc Z n q = {q} := by
  simp only [Bc, h, ↓reduceIte]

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
    · simp only [Bc, hs, ↓reduceIte, Std.le_refl]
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

end _Consolidated_009

-- Source: TbeOp4634/CardinalFunctions.lean
section _Consolidated_010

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

end _Consolidated_010
