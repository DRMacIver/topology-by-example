/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart12
public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.CocountableCopies
public import TopologyByExample.Spaces.PointStar
import all TopologyByExample.Spaces.PointStar
public import TopologyByExample.Spaces.Presentation.Results
import all TopologyByExample.Theorems.PairLoops
import Mathlib.Tactic.Lemma

/-!
# `TopologyByExample.Spaces.LeafBundle001`

Sparse DAG bundle of 6 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CountableWedgeRealProjectivePlanes
section _Consolidated_001

/-!
# Countable CW wedge of real projective planes

We construct the general countable CW wedge `CountableWedge X x₀` of countably many copies of a
pointed space `(X, x₀)` equipped with the weak (final) topology from the inclusions `inc n : X → W`,
establish its general topological, homological, and homotopical properties (Hausdorffness,
compact generation, path connectedness, compact support, retraction reflection, non-finite
generation of homology, rational acyclicity, and simple connectedness), and specialize to the
countable CW wedge of real projective planes `CountableWedgeRP2`.

## Main results

* `TopologyByExample.CountableWedgeRP2.nonempty`
* `TopologyByExample.CountableWedgeRP2.t2Space`
* `TopologyByExample.CountableWedgeRP2.compactlyGeneratedSpace`
* `TopologyByExample.CountableWedgeRP2.pathConnectedSpace`
* `TopologyByExample.CountableWedgeRP2.cardinalityContinuum`
* `TopologyByExample.CountableWedgeRP2.rationallyAcyclicSpace`
* `TopologyByExample.CountableWedgeRP2.not_asphericalSpace`
* `TopologyByExample.CountableWedgeRP2.not_finitelyGeneratedHomologySpace`
* `TopologyByExample.CountableWedgeRP2.not_finiteFundamentalGroupSpace`
* `TopologyByExample.CountableWedgeRP2.not_torsionFreeHomologySpace`
* `TopologyByExample.CountableWedgeRP2.not_trivialFirstHomologySpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Metric Function CategoryTheory
open Convexity
open scoped unitInterval Cardinal LinearAlgebra.Projectivization

namespace TopologyByExample

/-! ### General countable CW wedge `CountableWedge X x₀` -/

/-- The countable wedge sum of copies of `X` glued at a basepoint `x₀ : X`, equipped with the
weak (final) topology from the summand inclusions. -/
inductive CountableWedge (X : Type) (x₀ : X) : Type
  /-- The common glued basepoint. -/
  | glue : CountableWedge X x₀
  /-- A non-basepoint `x ≠ x₀` in the `n`-th copy of `X`. -/
  | branch (n : ℕ) (x : {x : X // x ≠ x₀}) : CountableWedge X x₀

namespace CountableWedge

variable {X : Type} {x₀ : X}

open Classical in
/-- Inclusion of the `n`-th copy of `X` into the countable wedge. -/
def inc (n : ℕ) (x : X) : CountableWedge X x₀ :=
  if h : x = x₀ then .glue else .branch n ⟨x, h⟩

@[simp] lemma inc_base (n : ℕ) : inc (x₀ := x₀) n x₀ = .glue := by
  simp only [inc, ↓reduceDIte]

lemma inc_of_ne (n : ℕ) {x : X} (hx : x ≠ x₀) :
    inc (x₀ := x₀) n x = .branch n ⟨x, hx⟩ := by
  simp only [inc, hx, ↓reduceDIte, ne_eq]

lemma inc_injective (n : ℕ) : Function.Injective (inc (x₀ := x₀) n) := by
  intro a b h
  by_cases ha : a = x₀ <;> by_cases hb : b = x₀
  · exact ha.trans hb.symm
  · rw [ha, inc_base, inc_of_ne n hb] at h; cases h
  · rw [inc_of_ne n ha, hb, inc_base] at h; cases h
  · rw [inc_of_ne n ha, inc_of_ne n hb] at h
    exact congrArg Subtype.val (branch.inj h).2

/-- Retraction onto the `n`-th copy of `X`, collapsing all other copies to `x₀`. -/
def retract (n : ℕ) : CountableWedge X x₀ → X
  | .glue => x₀
  | .branch m x => if m = n then x.val else x₀

@[simp] lemma retract_glue (n : ℕ) : retract (x₀ := x₀) n .glue = x₀ := rfl

@[simp] lemma retract_inc_same (n : ℕ) (x : X) :
    retract (x₀ := x₀) n (inc n x) = x := by
  by_cases hx : x = x₀
  · simp only [hx, inc_base, retract_glue]
  · simp only [retract, inc_of_ne n hx, ne_eq, ↓reduceIte]

@[simp] lemma retract_inc_ne {m n : ℕ} (hmn : m ≠ n) (x : X) :
    retract (x₀ := x₀) n (inc m x) = x₀ := by
  by_cases hx : x = x₀
  · simp only [hx, inc_base, retract_glue]
  · simp only [retract, inc_of_ne m hx, ne_eq, hmn, ↓reduceIte]

section Topology

variable [TopologicalSpace X]

/-- The weak (final) topology on `CountableWedge X x₀` induced by the inclusions `inc n`. -/
instance instTopologicalSpace : TopologicalSpace (CountableWedge X x₀) :=
  ⨆ n : ℕ, TopologicalSpace.coinduced (inc n) inferInstance

lemma isOpen_iff {U : Set (CountableWedge X x₀)} :
    IsOpen U ↔ ∀ n : ℕ, IsOpen (inc n ⁻¹' U) := by
  rw [show IsOpen U ↔ @IsOpen _ (⨆ n : ℕ, TopologicalSpace.coinduced (inc n) inferInstance) U
    from Iff.rfl, isOpen_iSup_iff]
  simp only [isOpen_coinduced]

lemma isClosed_iff {F : Set (CountableWedge X x₀)} :
    IsClosed F ↔ ∀ n : ℕ, IsClosed (inc n ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

lemma continuous_inc (n : ℕ) : Continuous (inc (x₀ := x₀) n) := by
  rw [continuous_def]
  intro U hU
  exact (isOpen_iff.mp hU) n

lemma continuous_iff {Y : Type*} [TopologicalSpace Y] {f : CountableWedge X x₀ → Y} :
    Continuous f ↔ ∀ n : ℕ, Continuous (f ∘ inc n) := by
  simp only [continuous_def, isOpen_iff, preimage_comp]
  exact ⟨fun h n U hU ↦ h U hU n, fun h U hU n ↦ h n U hU⟩

lemma continuous_retract (n : ℕ) : Continuous (retract (x₀ := x₀) n) := by
  rw [continuous_iff]
  intro m
  by_cases hmn : m = n
  · subst hmn
    have hfun : retract (x₀ := x₀) m ∘ inc m = id := funext (retract_inc_same m)
    rw [hfun]; exact continuous_id
  · have hfun : retract (x₀ := x₀) n ∘ inc m = fun _ ↦ x₀ := funext (retract_inc_ne hmn)
    rw [hfun]; exact continuous_const

/-- Continuous inclusion of the `n`-th summand. -/
def incC (n : ℕ) : C(X, CountableWedge X x₀) := ⟨inc n, continuous_inc n⟩

/-- Continuous retraction onto the `n`-th summand. -/
def retractC (n : ℕ) : C(CountableWedge X x₀, X) := ⟨retract n, continuous_retract n⟩

instance nonempty : Nonempty (CountableWedge X x₀) := ⟨.glue⟩

/-- An open set of `X` avoiding `x₀` embeds as an open set in the `n`-th branch. -/
lemma isOpen_image_inc {n : ℕ} {U : Set X} (hU : IsOpen U) (hx₀ : x₀ ∉ U) :
    IsOpen (inc (x₀ := x₀) n '' U) := by
  rw [isOpen_iff]
  intro m
  by_cases hmn : m = n
  · subst hmn
    rw [preimage_image_eq _ (inc_injective m)]
    exact hU
  · have hemp : inc (x₀ := x₀) m ⁻¹' (inc n '' U) = ∅ := by
      ext y
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro z hz hzy
      have hzx : z ≠ x₀ := fun h ↦ hx₀ (h ▸ hz)
      by_cases hyx : y = x₀
      · rw [hyx, inc_base, inc_of_ne n hzx] at hzy; cases hzy
      · rw [inc_of_ne m hyx, inc_of_ne n hzx] at hzy
        exact hmn (branch.inj hzy).1.symm
    rw [hemp]
    exact isOpen_empty

/-- A countable CW wedge of Hausdorff spaces is Hausdorff. -/
instance t2Space [T2Space X] : T2Space (CountableWedge X x₀) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | glue =>
    cases b with
    | glue => exact absurd rfl hab
    | branch n y =>
      obtain ⟨W, U, hW, hU, hxW, hyU, hdisj⟩ := t2_separation y.property.symm
      have hxU : x₀ ∉ U := fun hx ↦ Set.disjoint_left.mp hdisj hxW hx
      refine ⟨retract n ⁻¹' W, inc n '' U, hW.preimage (continuous_retract n),
        isOpen_image_inc hU hxU, by simpa using hxW, ⟨y.val, hyU, inc_of_ne n y.property⟩, ?_⟩
      refine Set.disjoint_left.mpr fun z hz1 hz2 ↦ ?_
      obtain ⟨u, huU, rfl⟩ := hz2
      rw [mem_preimage, retract_inc_same] at hz1
      exact Set.disjoint_left.mp hdisj hz1 huU
  | branch n x =>
    cases b with
    | glue =>
      obtain ⟨U, W, hU, hW, hxU, hxW, hdisj⟩ := t2_separation x.property
      have hx₀U : x₀ ∉ U := fun hx ↦ Set.disjoint_left.mp hdisj hx hxW
      refine ⟨inc n '' U, retract n ⁻¹' W, isOpen_image_inc hU hx₀U,
        hW.preimage (continuous_retract n), ⟨x.val, hxU, inc_of_ne n x.property⟩,
        by simpa using hxW, ?_⟩
      refine Set.disjoint_left.mpr fun z hz1 hz2 ↦ ?_
      obtain ⟨u, huU, rfl⟩ := hz1
      rw [mem_preimage, retract_inc_same] at hz2
      exact Set.disjoint_left.mp hdisj huU hz2
    | branch m y =>
      by_cases hmn : n = m
      · subst hmn
        have hxy : x.val ≠ y.val := fun h ↦ hab (by rw [Subtype.ext h])
        obtain ⟨U₁, V₁, hU₁, hV₁, hxU₁, hyV₁, hdisj1⟩ := t2_separation hxy
        obtain ⟨U₂, W₁, hU₂, _, hxU₂, hxW₁, hdisj2⟩ := t2_separation x.property
        obtain ⟨V₂, W₂, hV₂, _, hyV₂, hxW₂, hdisj3⟩ := t2_separation y.property
        have hx₀U : x₀ ∉ U₁ ∩ U₂ := fun h ↦ Set.disjoint_left.mp hdisj2 h.2 hxW₁
        have hx₀V : x₀ ∉ V₁ ∩ V₂ := fun h ↦ Set.disjoint_left.mp hdisj3 h.2 hxW₂
        refine ⟨inc n '' (U₁ ∩ U₂), inc n '' (V₁ ∩ V₂),
          isOpen_image_inc (hU₁.inter hU₂) hx₀U, isOpen_image_inc (hV₁.inter hV₂) hx₀V,
          ⟨x.val, ⟨hxU₁, hxU₂⟩, inc_of_ne n x.property⟩,
          ⟨y.val, ⟨hyV₁, hyV₂⟩, inc_of_ne n y.property⟩, ?_⟩
        refine Set.disjoint_left.mpr fun z hz1 hz2 ↦ ?_
        obtain ⟨u, hu, rfl⟩ := hz1
        obtain ⟨v, hv, huv⟩ := hz2
        have heq := inc_injective n huv
        exact Set.disjoint_left.mp hdisj1 hu.1 (heq ▸ hv.1)
      · obtain ⟨U, W₁, hU, _, hxU, hxW₁, hdisj1⟩ := t2_separation x.property
        obtain ⟨V, W₂, hV, _, hyV, hxW₂, hdisj2⟩ := t2_separation y.property
        have hx₀U : x₀ ∉ U := fun h ↦ Set.disjoint_left.mp hdisj1 h hxW₁
        have hx₀V : x₀ ∉ V := fun h ↦ Set.disjoint_left.mp hdisj2 h hxW₂
        refine ⟨inc n '' U, inc m '' V, isOpen_image_inc hU hx₀U, isOpen_image_inc hV hx₀V,
          ⟨x.val, hxU, inc_of_ne n x.property⟩, ⟨y.val, hyV, inc_of_ne m y.property⟩, ?_⟩
        refine Set.disjoint_left.mpr fun z hz1 hz2 ↦ ?_
        obtain ⟨u, hu, rfl⟩ := hz1
        obtain ⟨v, hv, huv⟩ := hz2
        have hux : u ≠ x₀ := fun h ↦ hx₀U (h ▸ hu)
        have hvx : v ≠ x₀ := fun h ↦ hx₀V (h ▸ hv)
        rw [inc_of_ne n hux, inc_of_ne m hvx] at huv
        exact hmn (branch.inj huv).1.symm

/-- A countable CW wedge of compact Hausdorff spaces is compactly generated (`k₂`-space). -/
instance compactlyGeneratedSpace [CompactSpace X] [T2Space X] :
    CompactlyGeneratedSpace (CountableWedge X x₀) := by
  refine compactlyGeneratedSpace_of_isClosed fun A hA ↦ ?_
  rw [isClosed_iff]
  intro n
  exact hA X (inc n) (continuous_inc n)

/-- A countable CW wedge of path-connected spaces is path connected. -/
instance pathConnectedSpace [PathConnectedSpace X] :
    PathConnectedSpace (CountableWedge X x₀) := by
  have hglue : ∀ w : CountableWedge X x₀, Joined .glue w := fun w ↦ by
    cases w with
    | glue => exact Joined.refl (.glue : CountableWedge X x₀)
    | branch n x =>
      have hj : Joined x₀ x.val := PathConnectedSpace.joined x₀ x.val
      have hj' := hj.map (continuous_inc (x₀ := x₀) n)
      rwa [inc_base, inc_of_ne n x.property] at hj'
  exact ⟨⟨.glue⟩, fun a b ↦ (hglue a).symm.trans (hglue b)⟩

omit [TopologicalSpace X] in
/-- Cardinality of a countable wedge of spaces of cardinality `𝔠` is `𝔠`. -/
lemma cardinalityContinuum (hX : #X = 𝔠) : #(CountableWedge X x₀) = 𝔠 := by
  apply le_antisymm
  · let f : CountableWedge X x₀ → Option (ℕ × X)
      | .glue => none
      | .branch n x => some (n, x.val)
    have hf : Function.Injective f := by
      intro a b hab
      cases a <;> cases b <;> simp only [f, reduceCtorEq, Option.some.injEq, Prod.mk.injEq] at hab
      · rfl
      · rcases hab with ⟨rfl, hx⟩
        exact congrArg (branch _) (Subtype.ext hx)
    have hle : #(CountableWedge X x₀) ≤ #(Option (ℕ × X)) := Cardinal.mk_le_of_injective hf
    have hopt : #(Option (ℕ × X)) = 𝔠 := by
      rw [Cardinal.mk_option, Cardinal.mk_prod, Cardinal.mk_nat, hX,
        Cardinal.lift_id, Cardinal.lift_id, Cardinal.aleph0_mul_continuum,
        Cardinal.add_one_of_aleph0_le Cardinal.aleph0_le_continuum]
    exact hopt ▸ hle
  · exact hX ▸ Cardinal.mk_le_of_injective (inc_injective (x₀ := x₀) 0)

/-! ### Finite stages and compact support -/

/-- The `N`-th finite stage of the countable wedge: `glue` together with branches `n < N`. -/
def stage (N : ℕ) : Set (CountableWedge X x₀) :=
  {w | match w with | .glue => True | .branch n _ => n < N}

omit [TopologicalSpace X] in
lemma mem_stage_glue (N : ℕ) : (.glue : CountableWedge X x₀) ∈ stage N := trivial

omit [TopologicalSpace X] in
lemma mem_stage_inc_of_lt {n N : ℕ} (h : n < N) (x : X) :
    inc (x₀ := x₀) n x ∈ stage N := by
  by_cases hx : x = x₀
  · simp only [stage, ne_eq, hx, inc_base, mem_ofPred_eq]
  · simp only [stage, ne_eq, inc_of_ne n hx, mem_ofPred_eq, h]

omit [TopologicalSpace X] in
lemma retract_eq_base_of_mem_stage {N : ℕ} {w : CountableWedge X x₀} (hw : w ∈ stage N) :
    retract (x₀ := x₀) N w = x₀ := by
  cases w with
  | glue => rfl
  | branch n x =>
    have hn : n < N := hw
    simp only [retract, Nat.ne_of_lt hn, ↓reduceIte]

/-- Retraction of the countable wedge onto its `N`-th finite stage. -/
def stageRetract (N : ℕ) : CountableWedge X x₀ → stage (x₀ := x₀) N
  | .glue => ⟨.glue, trivial⟩
  | .branch n x => if h : n < N then ⟨.branch n x, h⟩ else ⟨.glue, trivial⟩

lemma continuous_stageRetract (N : ℕ) : Continuous (stageRetract (x₀ := x₀) N) := by
  rw [continuous_iff]
  intro m
  by_cases hm : m < N
  · have hfun : stageRetract (x₀ := x₀) N ∘ inc m =
        fun x ↦ ⟨inc m x, mem_stage_inc_of_lt hm x⟩ := by
      funext x
      by_cases hx : x = x₀
      · simp only [hx, Function.comp_apply, stageRetract, inc_base]
      · simp only [Function.comp_apply, stageRetract, inc_of_ne m hx, ne_eq, hm, ↓reduceDIte]
    rw [hfun]
    exact (continuous_inc m).subtype_mk _
  · have hfun : stageRetract (x₀ := x₀) N ∘ inc m = fun _ ↦ ⟨.glue, trivial⟩ := by
      funext x
      by_cases hx : x = x₀
      · simp only [hx, Function.comp_apply, stageRetract, inc_base]
      · simp only [Function.comp_apply, stageRetract, inc_of_ne m hx, ne_eq, hm, ↓reduceDIte]
    rw [hfun]
    exact continuous_const

/-- Compact-support lemma: every continuous map from a compact space into a countable CW wedge
of `T₁` spaces lands in some finite stage. -/
theorem compact_support [T1Space X] {K : Type*} [TopologicalSpace K] [CompactSpace K]
    (f : C(K, CountableWedge X x₀)) : ∃ N : ℕ, ∀ k : K, f k ∈ stage N := by
  by_contra h
  push Not at h
  have hex : ∀ M : ℕ, ∃ p : ℕ × K, M ≤ p.1 ∧ ∃ x : {x : X // x ≠ x₀}, f p.2 = .branch p.1 x := by
    intro M
    obtain ⟨k, hk⟩ := h M
    cases hfk : f k with
    | glue => rw [hfk] at hk; exact absurd trivial hk
    | branch n x =>
      rw [hfk] at hk
      exact ⟨(n, k), Nat.le_of_not_lt hk, x, hfk⟩
  let seq : ℕ → ℕ × K := Nat.rec (hex 0).choose (fun _ p ↦ (hex (p.1 + 1)).choose)
  have hseq_eq (j : ℕ) : ∃ x : {x : X // x ≠ x₀}, f (seq j).2 = .branch (seq j).1 x := by
    cases j with
    | zero => exact (hex 0).choose_spec.2
    | succ j => exact (hex ((seq j).1 + 1)).choose_spec.2
  have hseq_lt (j : ℕ) : (seq j).1 < (seq (j + 1)).1 :=
    (hex ((seq j).1 + 1)).choose_spec.1
  have hseq_strictMono : StrictMono (fun j ↦ (seq j).1) := strictMono_nat_of_lt_succ hseq_lt
  let S : Set (CountableWedge X x₀) := range (fun j ↦ f (seq j).2)
  have hsub_closed : ∀ T ⊆ S, IsClosed T := by
    intro T hTS
    rw [isClosed_iff]
    intro m
    have hsub : (inc (x₀ := x₀) m ⁻¹' T).Subsingleton := by
      intro a ha b hb
      obtain ⟨ja, hja⟩ := hTS ha
      obtain ⟨jb, hjb⟩ := hTS hb
      obtain ⟨xa, hxa⟩ := hseq_eq ja
      obtain ⟨xb, hxb⟩ := hseq_eq jb
      dsimp only at hja hjb
      rw [hxa] at hja
      rw [hxb] at hjb
      have hax : a ≠ x₀ := by
        intro h0; rw [h0, inc_base] at hja; cases hja
      have hbx : b ≠ x₀ := by
        intro h0; rw [h0, inc_base] at hjb; cases hjb
      rw [inc_of_ne m hax] at hja
      rw [inc_of_ne m hbx] at hjb
      have hja_eq : (seq ja).1 = m := (branch.inj hja).1
      have hjb_eq : (seq jb).1 = m := (branch.inj hjb).1
      have hjab : ja = jb := hseq_strictMono.injective (hja_eq.trans hjb_eq.symm)
      subst hjab
      have hxx : xa = xb := (branch.inj (hxa.symm.trans hxb)).2
      subst hxx
      exact (congrArg Subtype.val (branch.inj hja).2).symm.trans
        (congrArg Subtype.val (branch.inj hjb).2)
    exact hsub.isClosed
  have hS_closed : IsClosed S := hsub_closed S Subset.rfl
  have hS_compact : IsCompact S :=
    (isCompact_range f.continuous).of_isClosed_subset hS_closed (by
      rintro _ ⟨j, rfl⟩; exact mem_range_self _)
  have hS_open_single (y : S) : IsOpen ({y} : Set S) := by
    have hcl : IsClosed (S \ {y.val}) := hsub_closed _ Set.sdiff_subset
    have hcompl : ({y} : Set S) = ((↑) : S → CountableWedge X x₀) ⁻¹' (S \ {y.val})ᶜ := by
      ext z
      simp only [mem_singleton_iff, Subtype.ext_iff, preimage_compl, preimage_sdiff,
          Subtype.coe_preimage_self, mem_compl_iff, Set.mem_sdiff, mem_univ, mem_preimage,
          true_and, not_not]
    rw [hcompl]
    exact hcl.isOpen_compl.preimage continuous_subtypeVal
  have hS_fin : S.Finite := by
    have : CompactSpace S := isCompact_iff_compactSpace.mp hS_compact
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun y : S ↦ ({y} : Set S))
      hS_open_single (fun y _ ↦ mem_iUnion.mpr ⟨y, rfl⟩)
    have hfin_univ : (univ : Set S).Finite := t.finite_toSet.subset fun y _ ↦ by
      have hy : y ∈ ⋃ i ∈ t, ({i} : Set S) := ht (mem_univ y)
      simp only [mem_iUnion, mem_singleton_iff, exists_prop, exists_eq_right'] at hy
      exact hy
    exact Set.finite_coe_iff.mp (Set.finite_univ_iff.mp hfin_univ)
  have hinj : Function.Injective (fun j ↦ f (seq j).2) := by
    intro i j hij
    obtain ⟨xi, hxi⟩ := hseq_eq i
    obtain ⟨xj, hxj⟩ := hseq_eq j
    dsimp only at hij
    rw [hxi, hxj] at hij
    exact hseq_strictMono.injective (branch.inj hij).1
  exact Set.infinite_range_of_injective hinj hS_fin

/-! ### Reflection of algebraic topology properties via retraction -/

theorem not_asphericalSpace (h : ¬ AsphericalSpace X) :
    ¬ AsphericalSpace (CountableWedge X x₀) := by
  intro hW
  apply h
  refine ⟨fun x n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  induction a using Quotient.inductionOn with
  | h a =>
    induction b using Quotient.inductionOn with
    | h b =>
      let i : C(X, CountableWedge X x₀) := incC 0
      let r : C(CountableWedge X x₀, X) := retractC 0
      let ia : GenLoop (Fin n) (CountableWedge X x₀) (i x) :=
        ⟨i.comp a.val, fun y hy ↦ congrArg i (a.property y hy)⟩
      let ib : GenLoop (Fin n) (CountableWedge X x₀) (i x) :=
        ⟨i.comp b.val, fun y hy ↦ congrArg i (b.property y hy)⟩
      have heq : (⟦ia⟧ : HomotopyGroup.Pi n (CountableWedge X x₀) (i x)) = ⟦ib⟧ :=
        (hW.out (i x) n hn).elim _ _
      obtain ⟨H⟩ := Quotient.exact heq
      refine Quotient.sound ⟨{
        toFun := fun p ↦ r (H p)
        continuous_toFun := r.continuous.comp H.continuous
        map_zero_left := fun y ↦ by
          have hz : H (0, y) = i (a.val y) := H.map_zero_left y
          rw [hz]
          exact retract_inc_same 0 (a.val y)
        map_one_left := fun y ↦ by
          have ho : H (1, y) = i (b.val y) := H.map_one_left y
          rw [ho]
          exact retract_inc_same 0 (b.val y)
        prop' := fun t y hy ↦ by
          change r (H (t, y)) = a.val y
          have hp : H (t, y) = i (a.val y) := H.prop' t y hy
          rw [hp]
          exact retract_inc_same 0 (a.val y)
      }⟩

theorem not_simplyConnectedSpace (h : ¬ SimplyConnectedSpace X)
    [PathConnectedSpace X] : ¬ SimplyConnectedSpace (CountableWedge X x₀) := by
  intro hW
  apply h
  rw [simply_connected_iff_paths_homotopic]
  refine ⟨inferInstance, fun x y ↦ ⟨fun a b ↦ ?_⟩⟩
  induction a using Quotient.inductionOn with
  | h p =>
    induction b using Quotient.inductionOn with
    | h q =>
      let i : C(X, CountableWedge X x₀) := incC 0
      let r : C(CountableWedge X x₀, X) := retractC 0
      have hpi : Path.Homotopic (p.map i.continuous) (q.map i.continuous) :=
        Quotient.exact (((simply_connected_iff_paths_homotopic.mp hW).2 (i x) (i y)).elim
          ⟦p.map i.continuous⟧ ⟦q.map i.continuous⟧)
      obtain ⟨H⟩ := hpi
      refine Quotient.sound ⟨{
        toFun := fun z ↦ r (H z)
        continuous_toFun := r.continuous.comp H.continuous
        map_zero_left := fun t ↦ by
          change r (H (0, t)) = p t
          have hz : H (0, t) = i (p t) := H.map_zero_left t
          rw [hz]
          exact retract_inc_same 0 (p t)
        map_one_left := fun t ↦ by
          change r (H (1, t)) = q t
          have ho : H (1, t) = i (q t) := H.map_one_left t
          rw [ho]
          exact retract_inc_same 0 (q t)
        prop' := fun s t ht ↦ by
          change r (H (s, t)) = p t
          have := H.prop' s t ht
          change H (s, t) = i (p t) at this
          rw [this]
          exact retract_inc_same 0 (p t)
      }⟩

lemma retract_comp_inc_homology (R : Type) [CommRing R] (n k : ℕ)
    (α : SingularHomology R X k) :
    singularHomologyMap R (retractC (x₀ := x₀) n) k
      (singularHomologyMap R (incC (x₀ := x₀) n) k α) = α := by
  have hcomp : (retractC (x₀ := x₀) n).comp (incC n) = ContinuousMap.id X := by
    ext x; exact retract_inc_same n x
  have h := congrArg (fun f ↦ f α) (singularHomologyMap_comp R (retractC (x₀ := x₀) n) (incC n) k)
  rw [hcomp, singularHomologyMap_id] at h
  exact h.symm

theorem not_trivialFirstHomologySpace (h : ¬ TrivialFirstHomologySpace X) :
    ¬ TrivialFirstHomologySpace (CountableWedge X x₀) := by
  intro hW
  apply h
  refine ⟨⟨fun a b ↦ ?_⟩⟩
  have h1 : singularHomologyMap ℤ (incC (x₀ := x₀) 0) 1 a =
      singularHomologyMap ℤ (incC (x₀ := x₀) 0) 1 b := hW.out.elim _ _
  have h2 := congrArg (singularHomologyMap ℤ (retractC (x₀ := x₀) 0) 1) h1
  simpa only [retract_comp_inc_homology] using h2

theorem not_torsionFreeHomologySpace (h : ¬ TorsionFreeHomologySpace X) :
    ¬ TorsionFreeHomologySpace (CountableWedge X x₀) := by
  intro hW
  apply h
  refine ⟨fun n x k hk hkx ↦ ?_⟩
  have hi : k • singularHomologyMap ℤ (incC (x₀ := x₀) 0) n x = 0 := by
    rw [← map_nsmul, hkx, map_zero]
  have hi0 := hW.out n _ k hk hi
  have hr := congrArg (singularHomologyMap ℤ (retractC (x₀ := x₀) 0) n) hi0
  rw [retract_comp_inc_homology, map_zero] at hr
  exact hr

theorem not_acyclicSpace (h : ¬ AcyclicSpace X) [PathConnectedSpace X] :
    ¬ AcyclicSpace (CountableWedge X x₀) := by
  intro hW
  apply h
  refine ⟨inferInstance, fun n hn ↦ ⟨fun a b ↦ ?_⟩⟩
  have h1 : singularHomologyMap ℤ (incC (x₀ := x₀) 0) n a =
      singularHomologyMap ℤ (incC (x₀ := x₀) 0) n b := (hW.vanish n hn).elim _ _
  have h2 := congrArg (singularHomologyMap ℤ (retractC (x₀ := x₀) 0) n) h1
  simpa only [retract_comp_inc_homology] using h2

/-! ### Non-finite generation of homology (and infinite `π₁`) -/

/-- Lift a concrete singular chain whose simplices all land in `stage N` to a concrete chain on
`stage N`. -/
private def liftChainToStage (R : Type) [CommRing R] (N k : ℕ)
    (z : ConcreteChain R (CountableWedge X x₀) k)
    (hz : ∀ s ∈ z.support, ∀ u, s u ∈ stage N) :
    ConcreteChain R (stage (x₀ := x₀) N) k :=
  ∑ s ∈ z.support.attach,
    Finsupp.single (⟨fun u ↦ ⟨s.val u, hz s.val s.property u⟩,
      s.val.continuous.subtype_mk _⟩ : C(StdSimplex ℝ (Fin (k + 1)), stage N)) (z s.val)

private lemma mapChain_liftChainToStage (R : Type) [CommRing R] (N k : ℕ)
    (z : ConcreteChain R (CountableWedge X x₀) k)
    (hz : ∀ s ∈ z.support, ∀ u, s u ∈ stage N) :
    concreteMapChain R ⟨Subtype.val, continuous_subtypeVal⟩ k
      (liftChainToStage R N k z hz) = z := by
  unfold liftChainToStage
  rw [map_sum]
  have hterm : ∀ s : {s // s ∈ z.support},
      concreteMapChain R ⟨Subtype.val, continuous_subtypeVal⟩ k
        (Finsupp.single (⟨fun u ↦ ⟨s.val u, hz s.val s.property u⟩,
          s.val.continuous.subtype_mk _⟩ : C(StdSimplex ℝ (Fin (k + 1)), stage N)) (z s.val)) =
      Finsupp.single s.val (z s.val) := by
    intro s
    simp only [concreteMapChain, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single]
    rfl
  simp only [hterm]
  rw [Finset.sum_attach (f := fun s ↦ Finsupp.single s (z s))]
  exact Finsupp.sum_single z

private lemma concreteMapChain_injective_of_injective (R : Type) [CommRing R]
    {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (f : C(A, B))
    (hf : Function.Injective f) (k : ℕ) :
    Function.Injective (concreteMapChain R f k) := by
  have hcomp_inj : Function.Injective (fun t : C(StdSimplex ℝ (Fin (k + 1)), A) ↦ f.comp t) := by
    intro t₁ t₂ ht
    ext u
    exact hf (DFunLike.congr_fun ht u)
  have hval (c : ConcreteChain R A k) (s : C(StdSimplex ℝ (Fin (k + 1)), A)) :
      concreteMapChain R f k c (f.comp s) = c s := by
    simp only [concreteMapChain, Finsupp.lmapDomain_apply, Finsupp.mapDomain_apply, Finsupp.sum]
    by_cases hs : s ∈ c.support
    · rw [Finset.sum_eq_single s]
      · simp only [Finsupp.single_eq_same]
      · intro t _ hts
        exact Finsupp.single_eq_of_ne (fun h ↦ hts (hcomp_inj h).symm)
      · intro h; exact absurd hs h
    · rw [Finsupp.notMem_support_iff.mp hs]
      refine Finset.sum_eq_zero fun t ht ↦ ?_
      have hts : t ≠ s := fun h ↦ hs (h ▸ ht)
      exact Finsupp.single_eq_of_ne (fun h ↦ hts (hcomp_inj h).symm)
  intro a b hab
  ext s
  rw [← hval a s, ← hval b s, hab]

private lemma concreteMapChain_retract_stage_zero (R : Type) [CommRing R]
    (N m : ℕ) (c : SingularHomology R (stage (x₀ := x₀) N) (m + 1)) :
    singularHomologyMap R (retractC (x₀ := x₀) N) (m + 1)
      (singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ (m + 1) c) = 0 := by
  have hcomp : (retractC (x₀ := x₀) N).comp ⟨Subtype.val, continuous_subtypeVal⟩ =
      (ContinuousMap.const Unit x₀).comp (ContinuousMap.const (stage N) ()) := by
    ext ⟨w, hw⟩
    exact retract_eq_base_of_mem_stage hw
  have h1 := congrArg (fun f ↦ f c)
    (singularHomologyMap_comp R (retractC (x₀ := x₀) N)
      ⟨Subtype.val, continuous_subtypeVal⟩ (m + 1))
  have h2 := congrArg (fun f ↦ f c)
    (singularHomologyMap_comp R (ContinuousMap.const Unit x₀)
      (ContinuousMap.const (stage (x₀ := x₀) N) ()) (m + 1))
  have : Subsingleton (SingularHomology R Unit (m + 1)) :=
    contractible_singularHomology_subsingleton R (Nat.succ_pos m)
  change (singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ (m + 1) ≫
    singularHomologyMap R (retractC (x₀ := x₀) N) (m + 1)) c = 0
  rw [← h1, hcomp, h2]
  change singularHomologyMap R (ContinuousMap.const Unit x₀) (m + 1)
    (singularHomologyMap R (ContinuousMap.const (stage (x₀ := x₀) N) ()) (m + 1) c) = 0
  rw [Subsingleton.elim (singularHomologyMap R (ContinuousMap.const (stage (x₀ := x₀) N) ())
    (m + 1) c) 0, map_zero]

/-- Every positive-degree singular homology class on `CountableWedge X x₀` comes from some finite
stage `stage N`. -/
lemma exists_stage_preimage [T1Space X] (R : Type) [CommRing R] (m : ℕ)
    (c : SingularHomology R (CountableWedge X x₀) (m + 1)) :
    ∃ N : ℕ, ∃ c' : SingularHomology R (stage (x₀ := x₀) N) (m + 1),
      singularHomologyMap R ⟨Subtype.val, continuous_subtypeVal⟩ (m + 1) c' = c := by
  let eW := CWComplexes.singularHomologySuccEquivConcrete R (CountableWedge X x₀) m
  obtain ⟨z, hz_eq⟩ : ∃ z : CWComplexes.concreteZSucc R (CountableWedge X x₀) m,
      Submodule.Quotient.mk z = eW c := Quotient.exists_rep (eW c)
  have hsupp : ∀ s ∈ z.val.support, ∃ N : ℕ, ∀ u, s u ∈ stage N := fun s _ ↦ compact_support s
  choose N_of hN_of using hsupp
  let N : ℕ := z.val.support.attach.sup fun s ↦ N_of s.val s.property
  have hz_stage : ∀ s ∈ z.val.support, ∀ u, s u ∈ stage N := by
    intro s hs u
    have hle : N_of s hs ≤ N := Finset.le_sup (f := fun t : {t // t ∈ z.val.support} ↦
      N_of t.val t.property) (Finset.mem_attach _ ⟨s, hs⟩)
    have hm := hN_of s hs u
    cases hsu : s u with
    | glue => trivial
    | branch n y =>
      rw [hsu] at hm
      exact lt_of_lt_of_le hm hle
  let z' : ConcreteChain R (stage N) (m + 1) := liftChainToStage R N (m + 1) z.val hz_stage
  let inclN : C(stage (x₀ := x₀) N, CountableWedge X x₀) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hmap_z' : concreteMapChain R inclN (m + 1) z' = z.val :=
    mapChain_liftChainToStage R N (m + 1) z.val hz_stage
  have hz'_ker : concreteBoundary R (stage N) m z' = 0 := by
    apply concreteMapChain_injective_of_injective R inclN Subtype.val_injective m
    rw [map_zero]
    have hcomp := LinearMap.congr_fun (concreteBoundary_comp_mapChain R inclN m) z'
    simp only [LinearMap.comp_apply] at hcomp
    rw [← hcomp, hmap_z']
    exact LinearMap.mem_ker.mp z.property
  let eN := CWComplexes.singularHomologySuccEquivConcrete R (stage (x₀ := x₀) N) m
  let c' : SingularHomology R (stage (x₀ := x₀) N) (m + 1) :=
    eN.symm (Submodule.Quotient.mk ⟨z', hz'_ker⟩)
  refine ⟨N, c', ?_⟩
  apply eW.injective
  rw [← hz_eq]
  have hnat := CWManifolds.singularHomologySuccEquivConcrete_map R inclN m ⟨z', hz'_ker⟩
  change eW (singularHomologyMap R inclN (m + 1) c') = _ at hnat
  rw [hnat]
  congr 1
  exact Subtype.ext hmap_z'

/-- If `H_{m+1}(X; ℤ)` is nontrivial, then `H_{m+1}(CountableWedge X x₀; ℤ)` is not finitely
generated as a `ℤ`-module. -/
theorem not_moduleFinite_homology_succ [T1Space X] {m : ℕ}
    (hnt : Nontrivial (SingularHomology ℤ X (m + 1))) :
    ¬ Module.Finite ℤ (SingularHomology ℤ (CountableWedge X x₀) (m + 1)) := by
  intro hfin
  obtain ⟨s, hs⟩ := Module.Finite.fg_top (R := ℤ)
    (M := SingularHomology ℤ (CountableWedge X x₀) (m + 1))
  have hex : ∀ c ∈ s, ∃ N : ℕ, ∃ c' : SingularHomology ℤ (stage (x₀ := x₀) N) (m + 1),
      singularHomologyMap ℤ ⟨Subtype.val, continuous_subtypeVal⟩ (m + 1) c' = c :=
    fun c _ ↦ exists_stage_preimage ℤ m c
  choose N_of hN_of using hex
  let N : ℕ := s.attach.sup fun c ↦ N_of c.val c.property
  have hzero_on_s : ∀ c ∈ s,
      singularHomologyMap ℤ (retractC (x₀ := x₀) N) (m + 1) c = 0 := by
    intro c hc
    obtain ⟨c', hc'⟩ := hN_of c hc
    have hle : N_of c hc ≤ N := Finset.le_sup
      (f := fun d : {d // d ∈ s} ↦ N_of d.val d.property) (Finset.mem_attach _ ⟨c, hc⟩)
    let j : C(stage (x₀ := x₀) (N_of c hc), stage (x₀ := x₀) N) :=
      ⟨fun ⟨w, hw⟩ ↦ ⟨w, by
        cases w with
        | glue => trivial
        | branch n y => exact lt_of_lt_of_le hw hle⟩,
        continuous_subtypeVal.subtype_mk _⟩
    have hfac : (⟨Subtype.val, continuous_subtypeVal⟩ :
        C(stage (x₀ := x₀) (N_of c hc), CountableWedge X x₀)) =
        (⟨Subtype.val, continuous_subtypeVal⟩ :
          C(stage (x₀ := x₀) N, CountableWedge X x₀)).comp j := by
      ext w; rfl
    rw [← hc', hfac]
    have hcomp := congrArg (fun f ↦ f c')
      (singularHomologyMap_comp ℤ
        (⟨Subtype.val, continuous_subtypeVal⟩ :
          C(stage (x₀ := x₀) N, CountableWedge X x₀)) j (m + 1))
    rw [hcomp]
    exact concreteMapChain_retract_stage_zero ℤ N m _
  have hzero_all : ∀ c : SingularHomology ℤ (CountableWedge X x₀) (m + 1),
      singularHomologyMap ℤ (retractC (x₀ := x₀) N) (m + 1) c = 0 := by
    intro c
    have hmem : c ∈ Submodule.span ℤ (s : Set _) := by rw [hs]; trivial
    refine Submodule.span_induction (p := fun x _ ↦
      singularHomologyMap ℤ (retractC (x₀ := x₀) N) (m + 1) x = 0) ?_ ?_ ?_ ?_ hmem
    · exact fun x hx ↦ hzero_on_s x hx
    · exact map_zero _
    · intro x y _ _ hx hy; rw [map_add, hx, hy, add_zero]
    · intro r x _ hx
      rw [(singularHomologyMap ℤ (retractC (x₀ := x₀) N) (m + 1)).hom.map_smul, hx, smul_zero]
  obtain ⟨α, β, hαβ⟩ := hnt.exists_pair_ne
  have hα : α = 0 := by
    have := hzero_all (singularHomologyMap ℤ (incC (x₀ := x₀) N) (m + 1) α)
    rwa [retract_comp_inc_homology] at this
  have hβ : β = 0 := by
    have := hzero_all (singularHomologyMap ℤ (incC (x₀ := x₀) N) (m + 1) β)
    rwa [retract_comp_inc_homology] at this
  exact hαβ (hα.trans hβ.symm)

theorem not_finitelyGeneratedHomologySpace [T1Space X] {m : ℕ}
    (hnt : Nontrivial (SingularHomology ℤ X (m + 1))) :
    ¬ FinitelyGeneratedHomologySpace (CountableWedge X x₀) :=
  fun hfg ↦ not_moduleFinite_homology_succ hnt (hfg.fg (m + 1))

theorem not_finiteFundamentalGroupSpace_of_nontrivial_H1 [T1Space X] [PathConnectedSpace X]
    (hnt : Nontrivial (SingularHomology ℤ X 1)) :
    ¬ FiniteFundamentalGroupSpace (CountableWedge X x₀) := by
  intro hfin
  have : Finite (FundamentalGroup (CountableWedge X x₀) .glue) := hfin.out .glue
  have : Finite (Group.Abelianization (FundamentalGroup (CountableWedge X x₀) .glue)) :=
    Finite.of_surjective QuotientGroup.mk QuotientGroup.mk_surjective
  have : Finite (Multiplicative (SingularHomology ℤ (CountableWedge X x₀) 1)) :=
    Finite.of_equiv _ (hurewiczH1 (X := CountableWedge X x₀) .glue).toEquiv
  have : Finite (SingularHomology ℤ (CountableWedge X x₀) 1) :=
    Finite.of_equiv _ Multiplicative.toAdd
  have : Module.Finite ℤ (SingularHomology ℤ (CountableWedge X x₀) 1) :=
    Module.Finite.of_finite
  exact not_moduleFinite_homology_succ (x₀ := x₀) hnt inferInstance

/-! ### Good basepoints, rational acyclicity, and simple connectedness -/

/-- A basepoint `x₀ : X` with an open neighbourhood `nbhd` that strong deformation retracts
onto `{x₀}`. -/
structure GoodBasepoint (X : Type) [TopologicalSpace X] (x₀ : X) where
  /-- Open neighbourhood of `x₀`. -/
  nbhd : Set X
  /-- Openness of `nbhd`. -/
  isOpen : IsOpen nbhd
  /-- `x₀` belongs to `nbhd`. -/
  mem : x₀ ∈ nbhd
  /-- Strong deformation retraction of `nbhd` onto `{x₀}`. -/
  homotopy : I × nbhd → nbhd
  /-- Continuity of the deformation retraction. -/
  continuous_homotopy : Continuous homotopy
  /-- At `t = 0`, the homotopy is the identity. -/
  map_zero : ∀ y : nbhd, homotopy (0, y) = y
  /-- At `t = 1`, the homotopy collapses to `x₀`. -/
  map_one : ∀ y : nbhd, homotopy (1, y) = ⟨x₀, mem⟩
  /-- The basepoint is fixed at all times `t`. -/
  fixes_base : ∀ t : I, homotopy (t, ⟨x₀, mem⟩) = ⟨x₀, mem⟩

/-- Mayer–Vietoris: if `U` and `V` are open, cover `Y`, are rationally acyclic, and `U ∩ V` is
contractible, then `Y` is rationally acyclic. -/
theorem rationallyAcyclic_of_open_cover {Y : Type} [TopologicalSpace Y] {U V : Set Y}
    (hU : IsOpen U) (hV : IsOpen V) (hUV : U ∪ V = Set.univ)
    [hRU : RationallyAcyclicSpace U] [hRV : RationallyAcyclicSpace V]
    [ContractibleSpace (U ∩ V : Set Y)] : RationallyAcyclicSpace Y := by
  have : PathConnectedSpace U := hRU.pathConnected
  have : PathConnectedSpace V := hRV.pathConnected
  obtain ⟨⟨y₀, hy₀U, hy₀V⟩⟩ := (inferInstance : PathConnectedSpace (U ∩ V : Set Y)).nonempty
  have hjoin : ∀ y : Y, Joined y₀ y := fun y ↦ by
    have hy : y ∈ U ∪ V := by rw [hUV]; trivial
    rcases hy with hyU | hyV
    · exact (PathConnectedSpace.joined (⟨y₀, hy₀U⟩ : U) ⟨y, hyU⟩).map continuous_subtypeVal
    · exact (PathConnectedSpace.joined (⟨y₀, hy₀V⟩ : V) ⟨y, hyV⟩).map continuous_subtypeVal
  have hpcY : PathConnectedSpace Y := ⟨⟨y₀⟩, fun a b ↦ (hjoin a).symm.trans (hjoin b)⟩
  refine ⟨hpcY, fun n hn ↦ ?_⟩
  match n with
  | 0 => omega
  | 1 =>
    refine ⟨fun a b ↦ ?_⟩
    suffices h0 : ∀ z : SingularHomology ℚ Y 1, z = 0 by rw [h0 a, h0 b]
    intro z
    have hbd_ker : mayerVietorisIn ℚ U V 0 (mayerVietorisBoundary ℚ hU hV hUV 0 z) = 0 :=
      (mayerVietoris_exact_left ℚ hU hV hUV 0 _).mpr ⟨z, rfl⟩
    have hbd0 : mayerVietorisBoundary ℚ hU hV hUV 0 z = 0 := by
      have hfst := congrArg Prod.fst hbd_ker
      simp only [mayerVietorisIn_apply, Prod.fst_zero] at hfst
      have haug := congrArg (singularHomologyZeroAug ℚ (U : Set Y)) hfst
      rw [singularHomologyZeroAug_naturality, map_zero] at haug
      exact (pathConnectedSingularHomologyZeroEquiv ℚ).injective
        (by simpa [pathConnectedSingularHomologyZeroEquiv_apply] using haug)
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℚ hU hV hUV 0 z).mp hbd0
    have : Subsingleton (SingularHomology ℚ U 1) := hRU.vanish 1 le_rfl
    have : Subsingleton (SingularHomology ℚ V 1) := hRV.vanish 1 le_rfl
    rw [← hp, Subsingleton.elim p 0, map_zero]
  | m + 2 =>
    refine ⟨fun a b ↦ ?_⟩
    suffices h0 : ∀ z : SingularHomology ℚ Y (m + 2), z = 0 by rw [h0 a, h0 b]
    intro z
    have : Subsingleton (SingularHomology ℚ (U ∩ V : Set Y) (m + 1)) :=
      contractible_singularHomology_subsingleton ℚ (Nat.succ_pos m)
    have hbd0 : mayerVietorisBoundary ℚ hU hV hUV (m + 1) z = 0 := Subsingleton.elim _ _
    obtain ⟨p, hp⟩ := (mayerVietoris_exact_right ℚ hU hV hUV (m + 1) z).mp hbd0
    have : Subsingleton (SingularHomology ℚ U (m + 2)) := hRU.vanish (m + 2) (by omega)
    have : Subsingleton (SingularHomology ℚ V (m + 2)) := hRV.vanish (m + 2) (by omega)
    rw [← hp, Subsingleton.elim p 0, map_zero]

/-- Continuity of a map from an open subset `U'` of `CountableWedge X x₀` checked on each branch. -/
private lemma continuous_on_open_iff {U' : Set (CountableWedge X x₀)} (hU' : IsOpen U')
    {Y : Type*} [TopologicalSpace Y] {g : U' → Y} :
    Continuous g ↔ ∀ n : ℕ, Continuous (fun x : (inc (x₀ := x₀) n ⁻¹' U') ↦
      g ⟨inc n x.val, x.property⟩) := by
  constructor
  · intro hg n
    exact hg.comp ((continuous_inc n).comp continuous_subtypeVal |>.subtype_mk _)
  · intro hg
    rw [continuous_def]
    intro S hS
    have hopen : IsOpen (Subtype.val '' (g ⁻¹' S)) := by
      rw [isOpen_iff]
      intro n
      have hopen_n : IsOpen ((fun x : (inc (x₀ := x₀) n ⁻¹' U') ↦
          g ⟨inc n x.val, x.property⟩) ⁻¹' S) := hS.preimage (hg n)
      have hsub_open : IsOpen (Subtype.val '' ((fun x : (inc (x₀ := x₀) n ⁻¹' U') ↦
          g ⟨inc n x.val, x.property⟩) ⁻¹' S)) :=
        (hU'.preimage (continuous_inc n)).isOpenMap_subtypeVal _ hopen_n
      convert hsub_open using 1
      ext x
      simp only [mem_preimage, mem_image, Subtype.exists]
      constructor
      · rintro ⟨w, hwU, hgw, hwx⟩
        refine ⟨x, ?_, ?_, rfl⟩
        · simpa only [hwx] using hwU
        · simpa only [hwx] using hgw
      · rintro ⟨y, hyU, hgy, rfl⟩
        exact ⟨inc n y, hyU, hgy, rfl⟩
    have hpre : g ⁻¹' S = Subtype.val ⁻¹' (Subtype.val '' (g ⁻¹' S)) :=
      (preimage_image_eq _ Subtype.val_injective).symm
    rw [hpre]
    exact hopen.preimage continuous_subtypeVal

/-- Continuity of a homotopy `I × U' → Y` on an open subset `U'` of `CountableWedge X x₀`. -/
private lemma continuous_prod_on_open {U' : Set (CountableWedge X x₀)} (hU' : IsOpen U')
    {Y : Type*} [TopologicalSpace Y] (F : I × U' → Y)
    (hF : ∀ n : ℕ, Continuous (fun p : I × (inc (x₀ := x₀) n ⁻¹' U') ↦
      F (p.1, ⟨inc n p.2.val, p.2.property⟩))) :
    Continuous F := by
  have hcurry : ∀ w : U', Continuous (fun t : I ↦ F (t, w)) := by
    intro ⟨w, hw⟩
    cases w with
    | glue =>
      have hw0 : x₀ ∈ inc (x₀ := x₀) 0 ⁻¹' U' := by simpa only [mem_preimage, inc_base] using hw
      have hfun : (fun t : I ↦ F (t, ⟨.glue, hw⟩)) =
          fun t : I ↦ F (t, ⟨inc 0 x₀, hw0⟩) := by
        funext t; congr 1; exact Prod.ext rfl (Subtype.ext (inc_base 0).symm)
      rw [hfun]
      exact (hF 0).comp (continuous_id.prodMk (continuous_const (y := ⟨x₀, hw0⟩)))
    | branch n x =>
      have hwx : x.val ∈ inc (x₀ := x₀) n ⁻¹' U' := by simpa [inc_of_ne n x.property] using hw
      have hfun : (fun t : I ↦ F (t, ⟨.branch n x, hw⟩)) =
          fun t : I ↦ F (t, ⟨inc n x.val, hwx⟩) := by
        funext t; congr 1; exact Prod.ext rfl (Subtype.ext (inc_of_ne n x.property).symm)
      rw [hfun]
      exact (hF n).comp (continuous_id.prodMk (continuous_const (y := ⟨x.val, hwx⟩)))
  let g : U' → C(I, Y) := fun w ↦ ⟨fun t ↦ F (t, w), hcurry w⟩
  have hg : Continuous g := by
    rw [continuous_on_open_iff hU']
    intro n
    refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
    exact (hF n).comp continuous_swap
  exact (ContinuousMap.continuous_uncurry_of_continuous
    (ContinuousMap.mk g hg)).comp continuous_swap

/-! Open cover `U, V` of `stage (N + 1)` from a `GoodBasepoint` on `(X, x₀)`,
with `U ≃ₕ stage N`, `V ≃ₕ X`, and `U ∩ V` contractible. -/
section StageCover

variable (gb : GoodBasepoint X x₀) (N : ℕ)

private def ambientU : Set (CountableWedge X x₀) :=
  {w | match w with | .glue => True | .branch n x => n ≠ N ∨ x.val ∈ gb.nbhd}

private def ambientV : Set (CountableWedge X x₀) :=
  {w | match w with | .glue => True | .branch n x => n = N ∨ x.val ∈ gb.nbhd}

private lemma isOpen_ambientU : IsOpen (ambientU gb N) := by
  rw [isOpen_iff]
  intro m
  by_cases hm : m = N
  · subst hm
    have : inc (x₀ := x₀) m ⁻¹' ambientU gb m = gb.nbhd := by
      ext x
      by_cases hx : x = x₀
      · simp only [ambientU, ne_eq, preimage_ofPred_eq, hx, mem_ofPred_eq, inc_base, gb.mem]
      · simp only [ambientU, ne_eq, preimage_ofPred_eq, mem_ofPred_eq, inc_of_ne m hx,
          not_true_eq_false, false_or]
    rw [this]; exact gb.isOpen
  · have : inc (x₀ := x₀) m ⁻¹' ambientU gb N = univ := by
      ext x; by_cases hx : x = x₀ <;> simp [hx, inc_of_ne, ambientU, hm]
    rw [this]; exact isOpen_univ

private lemma isOpen_ambientV : IsOpen (ambientV gb N) := by
  rw [isOpen_iff]
  intro m
  by_cases hm : m = N
  · subst hm
    have : inc (x₀ := x₀) m ⁻¹' ambientV gb m = univ := by
      ext x; by_cases hx : x = x₀ <;> simp [hx, inc_of_ne, ambientV]
    rw [this]; exact isOpen_univ
  · have : inc (x₀ := x₀) m ⁻¹' ambientV gb N = gb.nbhd := by
      ext x
      by_cases hx : x = x₀
      · simp only [ambientV, ne_eq, preimage_ofPred_eq, hx, mem_ofPred_eq, inc_base, gb.mem]
      · simp only [ambientV, ne_eq, preimage_ofPred_eq, mem_ofPred_eq, inc_of_ne m hx, hm, false_or]
    rw [this]; exact gb.isOpen

private def stageU : Set (stage (x₀ := x₀) (N + 1)) :=
  Subtype.val ⁻¹' ambientU gb N

private def stageV : Set (stage (x₀ := x₀) (N + 1)) :=
  Subtype.val ⁻¹' ambientV gb N

private lemma isOpen_stageU : IsOpen (stageU gb N) :=
  (isOpen_ambientU gb N).preimage continuous_subtypeVal

private lemma isOpen_stageV : IsOpen (stageV gb N) :=
  (isOpen_ambientV gb N).preimage continuous_subtypeVal

private lemma stageU_union_stageV : stageU gb N ∪ stageV gb N = Set.univ := by
  ext ⟨w, hw⟩
  simp only [stageU, stageV, mem_union, mem_preimage, mem_univ, iff_true]
  cases w with
  | glue => exact Or.inl trivial
  | branch n x =>
    by_cases hn : n = N
    · exact Or.inr (Or.inl hn)
    · exact Or.inl (Or.inl hn)

/-- `stageU gb N` is homotopy equivalent to `stage N`. -/
private def stageUHomotopyEquiv :
    ContinuousMap.HomotopyEquiv (stageU gb N) (stage (x₀ := x₀) N) := by
  let toF : C(stageU gb N, stage (x₀ := x₀) N) :=
    ⟨fun w ↦ stageRetract N w.val.val,
      (continuous_stageRetract N).comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
  let invF : C(stage (x₀ := x₀) N, stageU gb N) :=
    ⟨fun ⟨w, hw⟩ ↦ ⟨⟨w, by
        cases w with
        | glue => trivial
        | branch n x => exact Nat.lt_succ_of_lt hw⟩, by
        cases w with
        | glue => trivial
        | branch n x => exact Or.inl (Nat.ne_of_lt hw)⟩,
      (continuous_subtypeVal.subtype_mk _).subtype_mk _⟩
  let HU_amb : I × ambientU gb N → CountableWedge X x₀ := fun p ↦
    match p.2.val, p.2.property with
    | .glue, _ => .glue
    | .branch n x, h =>
      if hn : n = N then
        inc N (gb.homotopy (p.1, ⟨x.val, h.resolve_left (not_not.mpr hn)⟩)).val
      else .branch n x
  have hHU_cont : Continuous HU_amb := by
    refine continuous_prod_on_open (isOpen_ambientU gb N) HU_amb fun m ↦ ?_
    by_cases hm : m = N
    · have hmem_nbhd : ∀ x : (inc (x₀ := x₀) m ⁻¹' ambientU gb N), x.val ∈ gb.nbhd := by
        intro ⟨x, hx⟩
        by_cases hx0 : x = x₀
        · dsimp only; rw [hx0]; exact gb.mem
        · simp only [mem_preimage, inc_of_ne m hx0, ambientU] at hx
          exact hx.resolve_left (not_not.mpr hm)
      have heq : (fun p : I × (inc (x₀ := x₀) m ⁻¹' ambientU gb N) ↦
          HU_amb (p.1, ⟨inc m p.2.val, p.2.property⟩)) =
          fun p ↦ inc N (gb.homotopy (p.1, ⟨p.2.val, hmem_nbhd p.2⟩)).val := by
        funext ⟨t, ⟨x, hx⟩⟩
        by_cases hx0 : x = x₀
        · have h1 : (⟨x, hmem_nbhd ⟨x, hx⟩⟩ : gb.nbhd) = ⟨x₀, gb.mem⟩ := Subtype.ext hx0
          have hinc : inc (x₀ := x₀) m x = .glue := by rw [hx0, inc_base]
          dsimp only
          rw [h1, gb.fixes_base t]
          simp only [hinc, HU_amb, inc_base]
        · dsimp only
          have hinc : inc (x₀ := x₀) N x = .branch N ⟨x, hx0⟩ := inc_of_ne N hx0
          simp only [HU_amb, hm, hinc, ↓reduceDIte]
      rw [heq]
      exact (continuous_inc N).comp (continuous_subtypeVal.comp
        (gb.continuous_homotopy.comp (continuous_fst.prodMk
          ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))))
    · have heq : (fun p : I × (inc (x₀ := x₀) m ⁻¹' ambientU gb N) ↦
          HU_amb (p.1, ⟨inc m p.2.val, p.2.property⟩)) = fun p ↦ inc m p.2.val := by
        funext ⟨t, ⟨x, hx⟩⟩
        by_cases hx0 : x = x₀
        · simp only [ne_eq, hx0, inc_base, HU_amb]
        · simp only [ne_eq, inc_of_ne m hx0, hm, ↓reduceDIte, HU_amb]
      rw [heq]
      exact (continuous_inc m).comp (continuous_subtypeVal.comp continuous_snd)
  have hHU_mem : ∀ p : I × stageU gb N, HU_amb (p.1, ⟨p.2.val.val, p.2.property⟩) ∈ stage (N + 1) ∧
      HU_amb (p.1, ⟨p.2.val.val, p.2.property⟩) ∈ ambientU gb N := by
    intro ⟨t, ⟨⟨w, hwS⟩, hwU⟩⟩
    cases w with
    | glue => exact ⟨trivial, trivial⟩
    | branch n x =>
      by_cases hn : n = N
      · simp only [HU_amb, hn, ↓reduceDIte]
        refine ⟨mem_stage_inc_of_lt (Nat.lt_succ_self N) _, ?_⟩
        have hmem := (gb.homotopy (t, ⟨x.val, hwU.resolve_left (not_not.mpr hn)⟩)).property
        by_cases hx0 : (gb.homotopy (t, ⟨x.val, hwU.resolve_left (not_not.mpr hn)⟩)).val = x₀
        · simp only [ambientU, ne_eq, hx0, inc_base, mem_ofPred_eq]
        · simp only [ambientU, ne_eq, inc_of_ne N hx0, mem_ofPred_eq, not_true_eq_false, hmem,
            or_true]
      · simp only [HU_amb, hn, ↓reduceDIte]
        exact ⟨hwS, hwU⟩
  refine
    { toFun := toF
      invFun := invF
      left_inv := ?_
      right_inv := ?_ }
  · refine (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun p ↦ ⟨⟨HU_amb (p.1, ⟨p.2.val.val, p.2.property⟩), (hHU_mem p).1⟩, (hHU_mem p).2⟩
      continuous_toFun := ((hHU_cont.comp (continuous_fst.prodMk
        (((continuous_subtypeVal.comp continuous_subtypeVal).comp
          continuous_snd).subtype_mk _))).subtype_mk _).subtype_mk _
      map_zero_left := fun ⟨⟨w, hwS⟩, hwU⟩ ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases w with
        | glue => rfl
        | branch n x =>
          by_cases hn : n = N
          · simp only [HU_amb, hn, ↓reduceDIte, gb.map_zero]
            exact inc_of_ne N x.property
          · simp only [ne_eq, hn, ↓reduceDIte, ContinuousMap.id_apply, HU_amb]
      map_one_left := fun ⟨⟨w, hwS⟩, hwU⟩ ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases w with
        | glue => rfl
        | branch n x =>
          have hlt : n < N + 1 := hwS
          by_cases hn : n = N
          · simp only [ne_eq, hn, ↓reduceDIte, gb.map_one, inc_base, stageRetract,
              ContinuousMap.comp_apply, ContinuousMap.coe_mk, lt_self_iff_false, HU_amb, invF, toF]
          · have hlt' : n < N := by omega
            simp only [ne_eq, hn, ↓reduceDIte, stageRetract, ContinuousMap.comp_apply,
                ContinuousMap.coe_mk, hlt', HU_amb, invF, toF]
    }⟩)
  · have hcomp : toF.comp invF = ContinuousMap.id (stage (x₀ := x₀) N) := by
      ext ⟨w, hw⟩
      cases w with
      | glue => rfl
      | branch n x =>
        have hlt : n < N := hw
        simp only [stageRetract, ne_eq, ContinuousMap.comp_apply, ContinuousMap.coe_mk, hlt,
            ↓reduceDIte, ContinuousMap.id_apply, toF, invF]
    rw [hcomp]

/-- `stageV gb N` is homotopy equivalent to `X`. -/
private def stageVHomotopyEquiv :
    ContinuousMap.HomotopyEquiv (stageV gb N) X := by
  let toF : C(stageV gb N, X) :=
    ⟨fun w ↦ retract N w.val.val,
      (continuous_retract N).comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
  have hinv_mem (x : X) :
      (⟨inc N x, mem_stage_inc_of_lt (Nat.lt_succ_self N) x⟩ : stage (x₀ := x₀) (N + 1)) ∈
        stageV gb N := by
    change inc (x₀ := x₀) N x ∈ ambientV gb N
    by_cases hx : x = x₀
    · rw [hx, inc_base]; trivial
    · rw [inc_of_ne N hx]; exact Or.inl rfl
  let invF : C(X, stageV gb N) :=
    ⟨fun x ↦ ⟨⟨inc N x, mem_stage_inc_of_lt (Nat.lt_succ_self N) x⟩, hinv_mem x⟩,
      ((continuous_inc N).subtype_mk _).subtype_mk hinv_mem⟩
  let HV_amb : I × ambientV gb N → CountableWedge X x₀ := fun p ↦
    match p.2.val, p.2.property with
    | .glue, _ => .glue
    | .branch n x, h =>
      if hn : n = N then .branch n x
      else inc n (gb.homotopy (p.1, ⟨x.val, h.resolve_left hn⟩)).val
  have hHV_cont : Continuous HV_amb := by
    refine continuous_prod_on_open (isOpen_ambientV gb N) HV_amb fun m ↦ ?_
    by_cases hm : m = N
    · have heq : (fun p : I × (inc (x₀ := x₀) m ⁻¹' ambientV gb N) ↦
          HV_amb (p.1, ⟨inc m p.2.val, p.2.property⟩)) = fun p ↦ inc m p.2.val := by
        funext ⟨t, ⟨x, hx⟩⟩
        by_cases hx0 : x = x₀
        · simp only [ne_eq, hx0, inc_base, HV_amb]
        · dsimp only
          have hinc : inc (x₀ := x₀) N x = .branch N ⟨x, hx0⟩ := inc_of_ne N hx0
          simp only [HV_amb, hm, hinc, ↓reduceDIte]
      rw [heq]
      exact (continuous_inc m).comp (continuous_subtypeVal.comp continuous_snd)
    · have hmem_nbhd : ∀ x : (inc (x₀ := x₀) m ⁻¹' ambientV gb N), x.val ∈ gb.nbhd := by
        intro ⟨x, hx⟩
        by_cases hx0 : x = x₀
        · dsimp only; rw [hx0]; exact gb.mem
        · simp only [mem_preimage, inc_of_ne m hx0, ambientV] at hx
          exact hx.resolve_left hm
      have heq : (fun p : I × (inc (x₀ := x₀) m ⁻¹' ambientV gb N) ↦
          HV_amb (p.1, ⟨inc m p.2.val, p.2.property⟩)) =
          fun p ↦ inc m (gb.homotopy (p.1, ⟨p.2.val, hmem_nbhd p.2⟩)).val := by
        funext ⟨t, ⟨x, hx⟩⟩
        by_cases hx0 : x = x₀
        · have h1 : (⟨x, hmem_nbhd ⟨x, hx⟩⟩ : gb.nbhd) = ⟨x₀, gb.mem⟩ := Subtype.ext hx0
          have hinc : inc (x₀ := x₀) m x = .glue := by rw [hx0, inc_base]
          dsimp only
          rw [h1, gb.fixes_base t]
          simp only [hinc, HV_amb, inc_base]
        · dsimp only
          have hinc : inc (x₀ := x₀) m x = .branch m ⟨x, hx0⟩ := inc_of_ne m hx0
          simp only [HV_amb, hinc, hm, ↓reduceDIte]
      rw [heq]
      exact (continuous_inc m).comp (continuous_subtypeVal.comp
        (gb.continuous_homotopy.comp (continuous_fst.prodMk
          ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))))
  have hHV_mem : ∀ p : I × stageV gb N, HV_amb (p.1, ⟨p.2.val.val, p.2.property⟩) ∈ stage (N + 1) ∧
      HV_amb (p.1, ⟨p.2.val.val, p.2.property⟩) ∈ ambientV gb N := by
    intro ⟨t, ⟨⟨w, hwS⟩, hwV⟩⟩
    cases w with
    | glue => exact ⟨trivial, trivial⟩
    | branch n x =>
      by_cases hn : n = N
      · simp only [HV_amb, hn, ↓reduceDIte]
        exact ⟨by simpa only [hn] using hwS, by simpa only [stageV, hn, mem_preimage] using hwV⟩
      · simp only [HV_amb, hn, ↓reduceDIte]
        have hlt : n < N + 1 := hwS
        refine ⟨mem_stage_inc_of_lt hlt _, ?_⟩
        have hmem := (gb.homotopy (t, ⟨x.val, hwV.resolve_left hn⟩)).property
        by_cases hx0 : (gb.homotopy (t, ⟨x.val, hwV.resolve_left hn⟩)).val = x₀
        · simp only [ambientV, ne_eq, hx0, inc_base, mem_ofPred_eq]
        · simp only [ambientV, ne_eq, inc_of_ne n hx0, mem_ofPred_eq, hmem, or_true]
  refine
    { toFun := toF
      invFun := invF
      left_inv := ?_
      right_inv := ?_ }
  · refine (ContinuousMap.Homotopic.symm ⟨{
      toFun := fun p ↦ ⟨⟨HV_amb (p.1, ⟨p.2.val.val, p.2.property⟩), (hHV_mem p).1⟩, (hHV_mem p).2⟩
      continuous_toFun := ((hHV_cont.comp (continuous_fst.prodMk
        (((continuous_subtypeVal.comp continuous_subtypeVal).comp
          continuous_snd).subtype_mk _))).subtype_mk _).subtype_mk _
      map_zero_left := fun ⟨⟨w, hwS⟩, hwV⟩ ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases w with
        | glue => rfl
        | branch n x =>
          by_cases hn : n = N
          · simp only [ne_eq, hn, ↓reduceDIte, ContinuousMap.id_apply, HV_amb]
          · simp only [HV_amb, hn, ↓reduceDIte, gb.map_zero]
            exact inc_of_ne n x.property
      map_one_left := fun ⟨⟨w, hwS⟩, hwV⟩ ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases w with
        | glue => simp only [ne_eq, ContinuousMap.comp_apply, ContinuousMap.coe_mk, retract_glue,
            inc_base, HV_amb, invF, toF]
        | branch n x =>
          by_cases hn : n = N
          · simp only [HV_amb, hn, ↓reduceDIte, toF, invF, ContinuousMap.comp_apply,
              ContinuousMap.coe_mk, retract]
            exact (inc_of_ne N x.property).symm
          · simp only [ne_eq, hn, ↓reduceDIte, gb.map_one, inc_base, retract,
              ContinuousMap.comp_apply, ContinuousMap.coe_mk, ↓reduceIte, HV_amb, invF, toF]
    }⟩)
  · have hcomp : toF.comp invF = ContinuousMap.id X := by
      ext x; exact retract_inc_same N x
    rw [hcomp]

/-- `stageU gb N ∩ stageV gb N` is contractible. -/
private lemma stageUV_contractible :
    ContractibleSpace (stageU gb N ∩ stageV gb N : Set (stage (x₀ := x₀) (N + 1))) := by
  let ambientUV : Set (CountableWedge X x₀) := ambientU gb N ∩ ambientV gb N
  have hUV_open : IsOpen ambientUV := (isOpen_ambientU gb N).inter (isOpen_ambientV gb N)
  have hmem_nbhd : ∀ (n : ℕ) (x : {x : X // x ≠ x₀}),
      CountableWedge.branch n x ∈ ambientUV → x.val ∈ gb.nbhd := by
    intro n x ⟨hU, hV⟩
    by_cases hn : n = N
    · exact hU.resolve_left (not_not.mpr hn)
    · exact hV.resolve_left hn
  let HUV_amb : I × ambientUV → CountableWedge X x₀ := fun p ↦
    match p.2.val, p.2.property with
    | .glue, _ => .glue
    | .branch n x, h => inc n (gb.homotopy (p.1, ⟨x.val, hmem_nbhd n x h⟩)).val
  have hHUV_cont : Continuous HUV_amb := by
    refine continuous_prod_on_open hUV_open HUV_amb fun m ↦ ?_
    have heq : (fun p : I × (inc (x₀ := x₀) m ⁻¹' ambientUV) ↦
        HUV_amb (p.1, ⟨inc m p.2.val, p.2.property⟩)) =
        fun p ↦ inc m (gb.homotopy (p.1, ⟨p.2.val, by
          by_cases hx : p.2.val = x₀
          · rw [hx]; exact gb.mem
          · have hp : CountableWedge.branch m ⟨p.2.val, hx⟩ ∈ ambientUV := by
              have := p.2.property
              rwa [mem_preimage, inc_of_ne m hx] at this
            exact hmem_nbhd m ⟨p.2.val, hx⟩ hp⟩)).val := by
      funext ⟨t, ⟨x, hx⟩⟩
      by_cases hx0 : x = x₀
      · subst hx0
        simp only [inc_base, HUV_amb]
        have hf := gb.fixes_base t
        simp only [hf, inc_base]
      · simp only [inc_of_ne m hx0, HUV_amb]
    rw [heq]
    exact (continuous_inc m).comp (continuous_subtypeVal.comp
      (gb.continuous_homotopy.comp (continuous_fst.prodMk
        ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))))
  let baseUV : (stageU gb N ∩ stageV gb N : Set (stage (x₀ := x₀) (N + 1))) :=
    ⟨⟨.glue, trivial⟩, trivial, trivial⟩
  have hHUV_mem : ∀ p : I × (stageU gb N ∩ stageV gb N : Set (stage (x₀ := x₀) (N + 1))),
      HUV_amb (p.1, ⟨p.2.val.val, p.2.property⟩) ∈ stage (N + 1) ∧
      HUV_amb (p.1, ⟨p.2.val.val, p.2.property⟩) ∈ ambientUV := by
    intro ⟨t, ⟨⟨w, hwS⟩, hwUV⟩⟩
    cases w with
    | glue => exact ⟨trivial, trivial, trivial⟩
    | branch n x =>
      simp only [HUV_amb]
      refine ⟨mem_stage_inc_of_lt hwS _, ?_⟩
      have hmem := (gb.homotopy (t, ⟨x.val, hmem_nbhd n x hwUV⟩)).property
      by_cases hx0 : (gb.homotopy (t, ⟨x.val, hmem_nbhd n x hwUV⟩)).val = x₀
      · simp only [ambientU, ne_eq, ambientV, hx0, inc_base, mem_inter_iff, mem_ofPred_eq,
          and_self, ambientUV]
      · simp only [ambientU, ne_eq, ambientV, inc_of_ne n hx0, mem_inter_iff, mem_ofPred_eq, hmem,
          or_true, and_self, ambientUV]
  have hnull : (ContinuousMap.id _).Homotopic (ContinuousMap.const _ baseUV) := ⟨{
    toFun := fun p ↦ ⟨⟨HUV_amb (p.1, ⟨p.2.val.val, p.2.property⟩), (hHUV_mem p).1⟩, (hHUV_mem p).2⟩
    continuous_toFun := ((hHUV_cont.comp (continuous_fst.prodMk
      (((continuous_subtypeVal.comp continuous_subtypeVal).comp
        continuous_snd).subtype_mk _))).subtype_mk _).subtype_mk _
    map_zero_left := fun ⟨⟨w, hwS⟩, hwUV⟩ ↦ by
      apply Subtype.ext; apply Subtype.ext
      cases w with
      | glue => rfl
      | branch n x =>
        simp only [HUV_amb, gb.map_zero]
        exact inc_of_ne n x.property
    map_one_left := fun ⟨⟨w, hwS⟩, hwUV⟩ ↦ by
      apply Subtype.ext; apply Subtype.ext
      cases w with
      | glue => rfl
      | branch n x =>
        simp only [ne_eq, gb.map_one, inc_base, ContinuousMap.const_apply, HUV_amb, baseUV]
  }⟩
  exact ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const Unit baseUV
    left_inv := hnull.symm
    right_inv := ContinuousMap.Homotopic.refl _
  }⟩⟩

end StageCover

private lemma rationallyAcyclicSpace_of_homotopyEquiv {A B : Type} [TopologicalSpace A]
    [TopologicalSpace B] (e : ContinuousMap.HomotopyEquiv A B) [hA : RationallyAcyclicSpace A] :
    RationallyAcyclicSpace B := by
  have : PathConnectedSpace A := hA.pathConnected
  have hpcB : PathConnectedSpace B := by
    obtain ⟨a₀⟩ := (inferInstance : PathConnectedSpace A).nonempty
    have hjoin : ∀ b : B, Joined (e.toFun a₀) b := fun b ↦ by
      have h1 : Joined (e.toFun a₀) (e.toFun (e.invFun b)) :=
        (PathConnectedSpace.joined a₀ (e.invFun b)).map e.toFun.continuous
      obtain ⟨H⟩ := e.right_inv
      have h2 : Joined (e.toFun (e.invFun b)) b := ⟨{
        toFun := fun t ↦ H (t, b)
        continuous_toFun := H.continuous.comp (continuous_id.prodMk continuous_const)
        source' := H.map_zero_left b
        target' := H.map_one_left b
      }⟩
      exact h1.trans h2
    exact ⟨⟨e.toFun a₀⟩, fun b₁ b₂ ↦ (hjoin b₁).symm.trans (hjoin b₂)⟩
  refine ⟨hpcB, fun n hn ↦ ?_⟩
  have : Subsingleton (SingularHomology ℚ A n) := hA.vanish n hn
  exact (homotopyEquivSingularHomologyEquiv ℚ e n).symm.toEquiv.subsingleton

private lemma simplyConnectedSpace_of_homotopyEquiv {A B : Type} [TopologicalSpace A]
    [TopologicalSpace B] (e : ContinuousMap.HomotopyEquiv A B) [hA : SimplyConnectedSpace A] :
    SimplyConnectedSpace B :=
  e.simplyConnectedSpace_iff.mp hA

/-- Every finite stage `stage N` of a countable wedge of rationally acyclic spaces with a good
basepoint is rationally acyclic. -/
theorem stage_rationallyAcyclicSpace (gb : GoodBasepoint X x₀) [hX : RationallyAcyclicSpace X]
    (N : ℕ) : RationallyAcyclicSpace (stage (x₀ := x₀) N) := by
  induction N with
  | zero =>
    have : Subsingleton (stage (x₀ := x₀) 0) := ⟨fun ⟨a, ha⟩ ⟨b, hb⟩ ↦ by
      apply Subtype.ext
      cases a with
      | glue =>
        cases b with
        | glue => rfl
        | branch n _ => exact absurd hb (Nat.not_lt_zero n)
      | branch n _ => exact absurd ha (Nat.not_lt_zero n)⟩
    have : Nonempty (stage (x₀ := x₀) 0) := ⟨⟨.glue, trivial⟩⟩
    have : ContractibleSpace (stage (x₀ := x₀) 0) := inferInstance
    exact ⟨inferInstance, fun n hn ↦ contractible_singularHomology_subsingleton ℚ hn⟩
  | succ N ih =>
    have : RationallyAcyclicSpace (stage (x₀ := x₀) N) := ih
    have : RationallyAcyclicSpace (stageU gb N) :=
      rationallyAcyclicSpace_of_homotopyEquiv (stageUHomotopyEquiv gb N).symm
    have : RationallyAcyclicSpace (stageV gb N) :=
      rationallyAcyclicSpace_of_homotopyEquiv (stageVHomotopyEquiv gb N).symm
    have : ContractibleSpace (stageU gb N ∩ stageV gb N : Set (stage (x₀ := x₀) (N + 1))) :=
      stageUV_contractible gb N
    exact rationallyAcyclic_of_open_cover (isOpen_stageU gb N) (isOpen_stageV gb N)
      (stageU_union_stageV gb N)

/-- A countable CW wedge of rationally acyclic `T₁` spaces with a good basepoint is rationally
acyclic. -/
theorem rationallyAcyclicSpace [T1Space X] (gb : GoodBasepoint X x₀)
    [hX : RationallyAcyclicSpace X] : RationallyAcyclicSpace (CountableWedge X x₀) := by
  have : PathConnectedSpace X := hX.pathConnected
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  obtain ⟨m, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (Nat.pos_iff_ne_zero.mp hn)
  refine ⟨fun a b ↦ ?_⟩
  suffices h0 : ∀ c : SingularHomology ℚ (CountableWedge X x₀) (m + 1), c = 0 by rw [h0 a, h0 b]
  intro c
  obtain ⟨N, c', hc'⟩ := exists_stage_preimage ℚ m c
  have : Subsingleton (SingularHomology ℚ (stage (x₀ := x₀) N) (m + 1)) :=
    (stage_rationallyAcyclicSpace gb N).vanish (m + 1) (Nat.succ_pos m)
  rw [← hc', Subsingleton.elim c' 0, map_zero]

/-- Every finite stage `stage N` of a countable wedge of simply connected spaces with a good
basepoint is simply connected. -/
theorem stage_simplyConnectedSpace (gb : GoodBasepoint X x₀) [hX : SimplyConnectedSpace X]
    (N : ℕ) : SimplyConnectedSpace (stage (x₀ := x₀) N) := by
  induction N with
  | zero =>
    have : Subsingleton (stage (x₀ := x₀) 0) := ⟨fun ⟨a, ha⟩ ⟨b, hb⟩ ↦ by
      apply Subtype.ext
      cases a with
      | glue =>
        cases b with
        | glue => rfl
        | branch n _ => exact absurd hb (Nat.not_lt_zero n)
      | branch n _ => exact absurd ha (Nat.not_lt_zero n)⟩
    have : Nonempty (stage (x₀ := x₀) 0) := ⟨⟨.glue, trivial⟩⟩
    exact CWComplexes.contractible_simplyConnected
  | succ N ih =>
    have : SimplyConnectedSpace (stage (x₀ := x₀) N) := ih
    have : SimplyConnectedSpace (stageU gb N) :=
      simplyConnectedSpace_of_homotopyEquiv (stageUHomotopyEquiv gb N).symm
    have : SimplyConnectedSpace (stageV gb N) :=
      simplyConnectedSpace_of_homotopyEquiv (stageVHomotopyEquiv gb N).symm
    have : ContractibleSpace (stageU gb N ∩ stageV gb N : Set (stage (x₀ := x₀) (N + 1))) :=
      stageUV_contractible gb N
    exact CWManifolds.simplyConnected_of_open_simplyConnected_cover
      (isOpen_stageU gb N) (isOpen_stageV gb N) (stageU_union_stageV gb N)

/-- A countable CW wedge of simply connected `T₁` spaces with a good basepoint is simply
connected. -/
theorem simplyConnectedSpace [T1Space X] (gb : GoodBasepoint X x₀)
    [hX : SimplyConnectedSpace X] : SimplyConnectedSpace (CountableWedge X x₀) := by
  have : PathConnectedSpace X := (simply_connected_iff_paths_homotopic.mp hX).1
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  obtain ⟨N, hN⟩ := compact_support (x₀ := x₀) γ.toContinuousMap
  let γ' : Path (⟨x, γ.source ▸ hN 0⟩ : stage (x₀ := x₀) N) ⟨x, γ.source ▸ hN 0⟩ :=
    { toFun := fun t ↦ ⟨γ t, hN t⟩
      continuous_toFun := γ.continuous.subtype_mk _
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  have hscN := stage_simplyConnectedSpace gb N
  let x' : stage (x₀ := x₀) N := ⟨x, γ.source ▸ hN 0⟩
  have hnull : Path.Homotopic γ' (Path.refl x') :=
    Quotient.exact (((simply_connected_iff_paths_homotopic.mp hscN).2 x' x').elim
      ⟦γ'⟧ ⟦Path.refl x'⟧)
  obtain ⟨H⟩ := hnull
  refine ⟨{
    toFun := fun p ↦ (H p).val
    continuous_toFun := continuous_subtypeVal.comp H.continuous
    map_zero_left := fun t ↦ congrArg Subtype.val (H.map_zero_left t)
    map_one_left := fun t ↦ congrArg Subtype.val (H.map_one_left t)
    prop' := fun s t ht ↦ congrArg Subtype.val (H.prop' s t ht)
  }⟩

end Topology

end CountableWedge

/-! ### Countable CW wedge of real projective planes -/

/-- The basepoint `[1 : 0 : 0]` of `ℝP²`. -/
def rp2Basepoint : RealProjectivePlane :=
  Projectivization.mk ℝ (WithLp.toLp 2 ![1, 0, 0]) (by
    intro h
    have h0 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v 0) h
    norm_num at h0)

/-- The countable CW wedge of real projective planes `⋁_{n ∈ ℕ} ℝP²`. -/
abbrev CountableWedgeRP2 : Type :=
  CountableWedge RealProjectivePlane rp2Basepoint

namespace CountableWedgeRP2

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space

local instance : PathConnectedSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_rationallyAcyclic.pathConnected

local instance : RationallyAcyclicSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_rationallyAcyclic

/-- Affine chart deformation retraction around `rp2Basepoint` in `ℝP²`. -/
def goodBasepointRP2 : CountableWedge.GoodBasepoint RealProjectivePlane rp2Basepoint where
  nbhd := {p : RealProjectivePlane | RealProjectivePlane.proj p 0 0 ≠ 0}
  isOpen := isOpen_ne.preimage ((continuous_apply 0).comp
    ((continuous_apply 0).comp RealProjectivePlane.continuous_proj))
  mem := by
    rw [mem_ofPred_eq, rp2Basepoint, RealProjectivePlane.proj_mk]
    simp only [RealProjectivePlane.projMatrix, Fin.isValue, Matrix.cons_val_zero, mul_one,
        EuclideanSpace.norm_sq_eq, Real.norm_eq_abs, sq_abs, Fin.sum_univ_three, one_pow,
        Matrix.cons_val_one, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero,
        Matrix.cons_val, one_ne_zero, div_self]
  homotopy := fun p ↦
    let v : EuclideanSpace ℝ (Fin 3) :=
      WithLp.toLp 2 ![1,
        (1 - (p.1 : ℝ)) * (RealProjectivePlane.proj p.2.val 0 1 /
          RealProjectivePlane.proj p.2.val 0 0),
        (1 - (p.1 : ℝ)) * (RealProjectivePlane.proj p.2.val 0 2 /
          RealProjectivePlane.proj p.2.val 0 0)]
    have hv : v ≠ 0 := by
      intro h
      have h0 := congrArg (fun u : EuclideanSpace ℝ (Fin 3) ↦ u 0) h
      norm_num [v] at h0
    ⟨Projectivization.mk ℝ v hv, by
      rw [mem_ofPred_eq, RealProjectivePlane.proj_mk]
      simp only [RealProjectivePlane.projMatrix, v, Matrix.cons_val_zero, mul_one]
      exact div_ne_zero one_ne_zero (pow_ne_zero 2 (norm_ne_zero_iff.mpr hv))⟩
  continuous_homotopy := by
    let f : I × {p : RealProjectivePlane | RealProjectivePlane.proj p 0 0 ≠ 0} →
        {v : EuclideanSpace ℝ (Fin 3) // v ≠ 0} := fun p ↦
      ⟨WithLp.toLp 2 ![1,
        (1 - (p.1 : ℝ)) * (RealProjectivePlane.proj p.2.val 0 1 /
          RealProjectivePlane.proj p.2.val 0 0),
        (1 - (p.1 : ℝ)) * (RealProjectivePlane.proj p.2.val 0 2 /
          RealProjectivePlane.proj p.2.val 0 0)], by
        intro h
        have h0 := congrArg (fun u : EuclideanSpace ℝ (Fin 3) ↦ u 0) h
        norm_num at h0⟩
    have hf : Continuous f := by
      refine Continuous.subtype_mk ?_ _
      refine (EuclideanSpace.equiv (Fin 3) ℝ).symm.continuous.comp (continuous_pi fun i ↦ ?_)
      have hp00 : Continuous (fun p : I ×
          {p : RealProjectivePlane | RealProjectivePlane.proj p 0 0 ≠ 0} ↦
          RealProjectivePlane.proj p.2.val 0 0) :=
        (continuous_apply 0).comp ((continuous_apply 0).comp
          (RealProjectivePlane.continuous_proj.comp (continuous_subtypeVal.comp continuous_snd)))
      have hp01 : Continuous (fun p : I ×
          {p : RealProjectivePlane | RealProjectivePlane.proj p 0 0 ≠ 0} ↦
          RealProjectivePlane.proj p.2.val 0 1) :=
        (continuous_apply 1).comp ((continuous_apply 0).comp
          (RealProjectivePlane.continuous_proj.comp (continuous_subtypeVal.comp continuous_snd)))
      have hp02 : Continuous (fun p : I ×
          {p : RealProjectivePlane | RealProjectivePlane.proj p 0 0 ≠ 0} ↦
          RealProjectivePlane.proj p.2.val 0 2) :=
        (continuous_apply 2).comp ((continuous_apply 0).comp
          (RealProjectivePlane.continuous_proj.comp (continuous_subtypeVal.comp continuous_snd)))
      fin_cases i
      · exact continuous_const
      · exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
          (hp01.div hp00 fun p ↦ p.2.property)
      · exact (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).mul
          (hp02.div hp00 fun p ↦ p.2.property)
    exact (continuous_quotient_mk'.comp hf).subtype_mk _
  map_zero := fun ⟨p, hp⟩ ↦ by
    apply Subtype.ext
    change Projectivization.mk ℝ _ _ = p
    apply RealProjectivePlane.injective_proj
    rw [RealProjectivePlane.proj_mk]
    dsimp only [Set.Icc.coe_zero]
    have hp_val : RealProjectivePlane.proj p = RealProjectivePlane.projMatrix p.rep := rfl
    have hv0 : p.rep 0 ≠ 0 := by
      intro h0
      apply hp
      rw [hp_val]
      simp only [RealProjectivePlane.projMatrix, Fin.isValue, h0, mul_zero, zero_div]
    have hnorm : ‖p.rep‖ ≠ 0 := norm_ne_zero_iff.mpr p.rep_ne_zero
    have hvec : WithLp.toLp 2 ![1,
        (1 - (0 : ℝ)) * (RealProjectivePlane.proj p 0 1 / RealProjectivePlane.proj p 0 0),
        (1 - (0 : ℝ)) * (RealProjectivePlane.proj p 0 2 / RealProjectivePlane.proj p 0 0)] =
        (p.rep 0)⁻¹ • p.rep := by
      ext i
      rw [hp_val]
      fin_cases i
      · simp only [Nat.succ_eq_add_one, Nat.reduceAdd, sub_zero, Fin.isValue, one_mul,
          Fin.zero_eta, Matrix.cons_val_zero, PiLp.smul_apply, smul_eq_mul, ne_eq, hv0,
          not_false_eq_true, inv_mul_cancel₀]
      · change (1 - (0 : ℝ)) *
            (RealProjectivePlane.projMatrix p.rep 0 1 / RealProjectivePlane.projMatrix p.rep 0 0) =
            (p.rep 0)⁻¹ * p.rep 1
        simp only [RealProjectivePlane.projMatrix]
        field_simp
        ring
      · change (1 - (0 : ℝ)) *
            (RealProjectivePlane.projMatrix p.rep 0 2 / RealProjectivePlane.projMatrix p.rep 0 0) =
            (p.rep 0)⁻¹ * p.rep 2
        simp only [RealProjectivePlane.projMatrix]
        field_simp
        ring
    rw [hvec, RealProjectivePlane.projMatrix_smul p.rep (inv_ne_zero hv0)]
    rfl
  map_one := fun ⟨p, hp⟩ ↦ by
    apply Subtype.ext
    change Projectivization.mk ℝ _ _ = rp2Basepoint
    simp only [Icc.coe_one, sub_self, Fin.isValue, zero_mul, rp2Basepoint]
  fixes_base := fun t ↦ by
    apply Subtype.ext
    apply RealProjectivePlane.injective_proj
    change RealProjectivePlane.proj (Projectivization.mk ℝ _ _) =
      RealProjectivePlane.proj rp2Basepoint
    rw [RealProjectivePlane.proj_mk]
    have h01 : RealProjectivePlane.proj rp2Basepoint 0 1 = 0 := by
      rw [rp2Basepoint, RealProjectivePlane.proj_mk]
      simp only [RealProjectivePlane.projMatrix, Fin.isValue, Matrix.cons_val_zero,
          Matrix.cons_val_one, mul_zero, zero_div]
    have h02 : RealProjectivePlane.proj rp2Basepoint 0 2 = 0 := by
      rw [rp2Basepoint, RealProjectivePlane.proj_mk]
      simp only [RealProjectivePlane.projMatrix, Fin.isValue, Matrix.cons_val_zero,
          Matrix.cons_val, mul_zero, zero_div]
    dsimp only
    rw [h01, h02]
    simp only [rp2Basepoint, Fin.isValue, RealProjectivePlane.proj_mk, zero_div, mul_zero]

theorem nonempty : Nonempty CountableWedgeRP2 := inferInstance

theorem t2Space : T2Space CountableWedgeRP2 := inferInstance

theorem compactlyGeneratedSpace : CompactlyGeneratedSpace CountableWedgeRP2 := inferInstance

theorem pathConnectedSpace : PathConnectedSpace CountableWedgeRP2 := inferInstance

theorem cardinalityContinuum : #CountableWedgeRP2 = 𝔠 := by
  refine CountableWedge.cardinalityContinuum ?_
  apply le_antisymm
  · have hle : #RealProjectivePlane ≤ #(Fin 3 → Fin 3 → ℝ) :=
      Cardinal.mk_le_of_injective RealProjectivePlane.injective_proj
    have hmat : #(Fin 3 → Fin 3 → ℝ) ≤ 𝔠 := by
      simp only [Cardinal.mk_pi, Cardinal.mk_real, Cardinal.prod_const, Cardinal.mk_fintype,
        Fintype.card_fin, Cardinal.lift_id]
      rw [← Cardinal.power_mul]
      calc 𝔠 ^ ((3 : Cardinal) * 3) ≤ 𝔠 ^ ℵ₀ :=
            Cardinal.power_le_power_left Cardinal.continuum_ne_zero (by
              have h1 : (3 : Cardinal) * 3 = ((9 : ℕ) : Cardinal) := by norm_num
              rw [h1]
              exact (Cardinal.natCast_lt_aleph0 (n := 9)).le)
        _ = 𝔠 := Cardinal.continuum_power_aleph0
    exact hle.trans hmat
  · let f : Ioo (0 : ℝ) 1 → RealProjectivePlane := fun t ↦
      Projectivization.mk ℝ (WithLp.toLp 2 ![1, t.val, 0]) (by
        intro h
        have h0 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v 0) h
        norm_num at h0)
    have hf : Function.Injective f := by
      intro a b hab
      obtain ⟨c, hc⟩ := (Projectivization.mk_eq_mk_iff ℝ _ _ _ _).mp hab
      have h0 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v 0) hc
      have h1 := congrArg (fun v : EuclideanSpace ℝ (Fin 3) ↦ v 1) hc
      simp only [Units.smul_def, PiLp.smul_apply, smul_eq_mul,
        Matrix.cons_val_zero, Matrix.cons_val_one, mul_one] at h0 h1
      rw [h0, one_mul] at h1
      exact Subtype.ext h1.symm
    exact Cardinal.mk_Ioo_real zero_lt_one ▸ Cardinal.mk_le_of_injective hf

theorem rationallyAcyclicSpace : RationallyAcyclicSpace CountableWedgeRP2 :=
  CountableWedge.rationallyAcyclicSpace goodBasepointRP2

theorem not_asphericalSpace : ¬ AsphericalSpace CountableWedgeRP2 :=
  CountableWedge.not_asphericalSpace CWManifolds.realProjectivePlane_not_aspherical

theorem not_trivialFirstHomologySpace : ¬ TrivialFirstHomologySpace CountableWedgeRP2 :=
  CountableWedge.not_trivialFirstHomologySpace
    CWManifolds.realProjectivePlane_not_trivialFirstHomology

theorem not_torsionFreeHomologySpace : ¬ TorsionFreeHomologySpace CountableWedgeRP2 :=
  CountableWedge.not_torsionFreeHomologySpace
    CWManifolds.realProjectivePlane_not_torsionFreeHomology

private lemma rp2_H1_nontrivial : Nontrivial (SingularHomology ℤ RealProjectivePlane 1) := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  exact CWManifolds.realProjectivePlane_not_trivialFirstHomology ⟨h⟩

theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace CountableWedgeRP2 :=
  CountableWedge.not_finitelyGeneratedHomologySpace rp2_H1_nontrivial

theorem not_finiteFundamentalGroupSpace :
    ¬ FiniteFundamentalGroupSpace CountableWedgeRP2 :=
  CountableWedge.not_finiteFundamentalGroupSpace_of_nontrivial_H1 rp2_H1_nontrivial

end CountableWedgeRP2

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CountableWedgeMooreSpacesZ2
section _Consolidated_002

/-!
# Countable CW wedge of Moore spaces `M(ℤ/2, 2)`

The unreduced suspension `SuspendedPlane` of the real projective plane is a model of the Moore
space `M(ℤ/2, 2) = S² ∪_2 e³`. We form its countable CW wedge `CountableWedgeMooreZ2` at the
bottom pole and establish that it is simply connected (hence has trivial first homology) and
rationally acyclic, yet neither aspherical nor of finitely generated total homology.

## Main results

* `TopologyByExample.CountableWedgeMooreZ2.nonempty`
* `TopologyByExample.CountableWedgeMooreZ2.simplyConnectedSpace`
* `TopologyByExample.CountableWedgeMooreZ2.rationallyAcyclicSpace`
* `TopologyByExample.CountableWedgeMooreZ2.not_asphericalSpace`
* `TopologyByExample.CountableWedgeMooreZ2.not_finitelyGeneratedHomologySpace`

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

/-- The bottom pole of the Moore space `M(ℤ/2, 2) = Σ ℝP²`. -/
def mooreZ2Basepoint : SuspendedPlane :=
  CWSuspension.q (rp2Basepoint, 0)

/-- The countable CW wedge of Moore spaces `⋁_{n ∈ ℕ} M(ℤ/2, 2)`. -/
abbrev CountableWedgeMooreZ2 : Type :=
  CountableWedge SuspendedPlane mooreZ2Basepoint

namespace CountableWedgeMooreZ2

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  SuspendedPlane.compact SuspendedPlane.cwComplexSpace SuspendedPlane.simply
  SuspendedPlane.rational

local instance : PathConnectedSpace RealProjectivePlane :=
  CWManifolds.realProjectivePlane_rationallyAcyclic.pathConnected

local instance : T2Space SuspendedPlane := inferInstance

lemma unitMulNeOne (s t : I) (h : t ≠ 1) : s * t ≠ 1 := by
  intro he
  exact h (le_antisymm t.prop.2 (he ▸ unitInterval.mul_le_right (x := s) (y := t)))

/-- Strong deformation retraction of the lower cone `away 1` of `SuspendedPlane` onto the bottom
pole `mooreZ2Basepoint`. -/
def goodBasepointMooreZ2 : CountableWedge.GoodBasepoint SuspendedPlane mooreZ2Basepoint where
  nbhd := CWSuspension.away 1
  isOpen := CWSuspension.open_away 1
  mem := zero_ne_one
  homotopy := fun p ↦
    ⟨CWSuspension.q (CWSuspension.base p.2.val, unitInterval.symm p.1 * CWSuspension.ht p.2.val),
      unitMulNeOne _ _ p.2.property⟩
  continuous_homotopy := by
    let F : I × (CWSuspension.away (X := RealProjectivePlane) 1) →
        (CWSuspension.away (X := RealProjectivePlane) 1) :=
      fun p ↦
        ⟨CWSuspension.q (CWSuspension.base p.2.val,
          unitInterval.symm p.1 * CWSuspension.ht p.2.val),
          unitMulNeOne _ _ p.2.property⟩
    have hq_open : IsQuotientMap
        (fun p : (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
          (⟨CWSuspension.q p.val, p.property⟩ :
            CWSuspension.away (X := RealProjectivePlane) 1)) :=
      CWSuspension.quotient.restrictPreimage_isOpen (CWSuspension.open_away 1)
    have hF_lift : Continuous (fun p :
        I × (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
        F (p.1, ⟨CWSuspension.q p.2.val, p.2.property⟩)) := by
      have heq : (fun p :
          I × (CWSuspension.q (X := RealProjectivePlane) ⁻¹' CWSuspension.away 1) ↦
          F (p.1, ⟨CWSuspension.q p.2.val, p.2.property⟩)) =
          fun p ↦ ⟨CWSuspension.q (p.2.val.1, unitInterval.symm p.1 * p.2.val.2),
            unitMulNeOne _ _ p.2.property⟩ := by
        funext ⟨t, ⟨⟨x, s⟩, hs⟩⟩
        apply Subtype.ext
        change CWSuspension.q (CWSuspension.base (CWSuspension.q (x, s)),
          unitInterval.symm t * s) = CWSuspension.q (x, unitInterval.symm t * s)
        by_cases hs0 : s = 0
        · subst hs0
          simp only [mul_zero]
          exact CWSuspension.bottom _ _
        · rw [CWSuspension.base_q hs0 hs]
      rw [heq]
      refine Continuous.subtype_mk ?_ _
      exact CWSuspension.continuous_q.comp
        ((continuous_fst.comp (continuous_subtypeVal.comp continuous_snd)).prodMk
          ((unitInterval.continuous_symm.comp continuous_fst).mul
            (continuous_snd.comp (continuous_subtypeVal.comp continuous_snd))))
    -- Descend along the quotient map `q` using compactness of `I`
    have hcurry : ∀ z : CWSuspension.away (X := RealProjectivePlane) 1,
        Continuous (fun t : I ↦ F (t, z)) := by
      intro z
      obtain ⟨p, hp⟩ := hq_open.surjective z
      rw [← hp]
      exact hF_lift.comp (continuous_id.prodMk continuous_const)
    let g : CWSuspension.away (X := RealProjectivePlane) 1 →
        C(I, CWSuspension.away (X := RealProjectivePlane) 1) :=
      fun z ↦ ⟨fun t ↦ F (t, z), hcurry z⟩
    have hg : Continuous g := by
      rw [hq_open.continuous_iff]
      refine ContinuousMap.continuous_of_continuous_uncurry _ ?_
      exact hF_lift.comp continuous_swap
    exact (ContinuousMap.continuous_uncurry_of_continuous
      (ContinuousMap.mk g hg)).comp continuous_swap
  map_zero := fun ⟨z, hz⟩ ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base z, unitInterval.symm 0 * CWSuspension.ht z) = z
    simp only [unitInterval.symm_zero, one_mul]
    exact CWSuspension.base_spec z
  map_one := fun ⟨z, hz⟩ ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base z, unitInterval.symm 1 * CWSuspension.ht z) =
      mooreZ2Basepoint
    simp only [unitInterval.symm_one, zero_mul]
    exact CWSuspension.bottom _ _
  fixes_base := fun t ↦ by
    apply Subtype.ext
    change CWSuspension.q (CWSuspension.base mooreZ2Basepoint,
      unitInterval.symm t * CWSuspension.ht mooreZ2Basepoint) = mooreZ2Basepoint
    change CWSuspension.q (CWSuspension.base mooreZ2Basepoint, unitInterval.symm t * 0) =
      mooreZ2Basepoint
    simp only [mul_zero]
    exact CWSuspension.bottom _ _

theorem nonempty : Nonempty CountableWedgeMooreZ2 := inferInstance

theorem simplyConnectedSpace : SimplyConnectedSpace CountableWedgeMooreZ2 :=
  CountableWedge.simplyConnectedSpace goodBasepointMooreZ2

theorem rationallyAcyclicSpace : RationallyAcyclicSpace CountableWedgeMooreZ2 :=
  CountableWedge.rationallyAcyclicSpace goodBasepointMooreZ2

/-- The suspension `M(ℤ/2, 2) = Σ ℝP²` is not aspherical. -/
private theorem suspendedPlane_not_aspherical : ¬ AsphericalSpace SuspendedPlane := by
  intro hasph
  have : ContractibleSpace SuspendedPlane :=
    CWComplexes.cw_simplyConnected_aspherical_contractible
  have : TorsionFreeHomologySpace SuspendedPlane := by
    refine ⟨fun n x k hk hkx ↦ ?_⟩
    cases n with
    | zero =>
      let e : SingularHomology ℤ SuspendedPlane 0 ≃ₗ[ℤ] ℤ :=
        pathConnectedSingularHomologyZeroEquiv ℤ
      have hs := congrArg e hkx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
      apply e.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
    | succ m =>
      have : Subsingleton (SingularHomology ℤ SuspendedPlane (m + 1)) :=
        contractible_singularHomology_subsingleton ℤ (Nat.succ_pos m)
      exact Subsingleton.elim x 0
  exact SuspendedPlane.torsion this

theorem not_asphericalSpace : ¬ AsphericalSpace CountableWedgeMooreZ2 :=
  CountableWedge.not_asphericalSpace suspendedPlane_not_aspherical

theorem not_finitelyGeneratedHomologySpace :
    ¬ FinitelyGeneratedHomologySpace CountableWedgeMooreZ2 := by
  have hnt : ∃ m : ℕ, Nontrivial (SingularHomology ℤ SuspendedPlane (m + 1)) := by
    by_contra h
    push Not at h
    apply SuspendedPlane.torsion
    refine ⟨fun n x k hk hkx ↦ ?_⟩
    cases n with
    | zero =>
      let e : SingularHomology ℤ SuspendedPlane 0 ≃ₗ[ℤ] ℤ :=
        pathConnectedSingularHomologyZeroEquiv ℤ
      have hs := congrArg e hkx
      rw [map_nsmul, map_zero, nsmul_eq_mul] at hs
      apply e.injective
      rw [map_zero]
      exact (mul_eq_zero.mp hs).resolve_left (by exact_mod_cast hk)
    | succ m =>
      have : Subsingleton (SingularHomology ℤ SuspendedPlane (m + 1)) := h m
      exact Subsingleton.elim x 0
  obtain ⟨m, hm⟩ := hnt
  exact CountableWedge.not_finitelyGeneratedHomologySpace hm

end CountableWedgeMooreZ2

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.FivePresentation
section _Consolidated_003

/-!
# Torsion in an acyclic presentation complex

We use Lucas Wiman's five-sheeted covering of his compact acyclic
presentation complex. The attaching relations themselves yield torsion
in the fundamental group. We also use the star of pointed copies to
produce an acyclic space with infinitely generated fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function
open scoped unitInterval

namespace TopologyByExample
namespace FivePresentation

open Presentation Presentation.Five Presentation.MapCone

/-- The relations imply a tenth power relation in any group. -/
theorem tenth {G : Type*} [Group G] (x t : G) (h : t ^ 5 = x ^ 2)
    (hc : (t⁻¹ * x) ^ 3 = x ^ 2) : t ^ 10 = 1 := by
  have hx : Commute (t ^ 5) x := h.symm ▸ (Commute.refl x).pow_left 2
  have ht : Commute (t ^ 5) t := (Commute.refl t).pow_left 5
  have h1 : t * x * t = x * t⁻¹ * x := by
    calc
      _ = t * x ^ 2 * x⁻¹ * t := by group
      _ = t * (t⁻¹ * x) ^ 3 * x⁻¹ * t := by rw [hc]
      _ = _ := by rw [pow_succ _ 2, pow_two]; group
  have h2 : t * x * t ^ 2 * x * t = x * t ^ 3 * x := by
    calc
      _ = (t * x * t) ^ 2 := by simp only [pow_two, mul_assoc]
      _ = x * t⁻¹ * x ^ 2 * t⁻¹ * x := by rw [h1]; simp only [pow_two, mul_assoc]
      _ = _ := by rw [← h]; group
  let w := x * t ^ 2 * x * (t⁻¹) ^ 2 * x
  have hw : t * w * t = w := by
    calc
      _ = (t * x * t ^ 2 * x * t) * (t⁻¹) ^ 3 * x * t := by unfold w; group
      _ = x * (t⁻¹) ^ 2 * (t ^ 5 * x) * (t⁻¹) ^ 3 * x * t := by rw [h2]; group
      _ = x * (t⁻¹) ^ 3 * (t * x * t ^ 2 * x * t) := by rw [hx.eq]; group
      _ = x * (t⁻¹) ^ 3 * (x * t ^ 5) * (t⁻¹) ^ 2 * x := by rw [h2]; group
      _ = w := by rw [← hx.eq]; unfold w; group
  have he (n : ℕ) : t ^ n * w * t ^ n = w := by
    induction n with
    | zero => simp only [pow_zero, one_mul, mul_one]
    | succ n ih =>
      calc
        _ = (t * t ^ n) * w * (t ^ n * t) := by rw [← pow_succ', ← pow_succ]
        _ = t * (t ^ n * w * t ^ n) * t := by simp only [mul_assoc]
        _ = w := by rw [ih, hw]
  have hw' : Commute (t ^ 5) w :=
    (((hx.mul_right (ht.pow_right 2)).mul_right hx).mul_right
      (ht.inv_right.pow_right 2)).mul_right hx
  apply mul_left_cancel (a := w)
  rw [mul_one, show t ^ 10 = t ^ 5 * t ^ 5 from pow_add t 5 5, ← mul_assoc, ← hw'.eq]
  exact he 5

private abbrev loop (p : Path o o) : FundamentalGroup Space (incl attaching o) :=
  FundamentalGroup.fromPath (.mk (p.map (continuous_incl attaching)))

private theorem loop_trans (p q : Path o o) : loop (p.trans q) = loop q * loop p := by
  unfold loop
  rw [Path.map_trans, Path.Homotopic.Quotient.mk_trans]
  rfl

private theorem loop_symm (p : Path o o) : loop p.symm = (loop p)⁻¹ := by
  unfold loop
  rw [← Path.map_symm, Path.Homotopic.Quotient.mk_symm]
  rfl

private theorem word_null (j : Bool) : loop (word j) = 1 := by
  let H : C(I × I, Space) :=
    ⟨fun z ↦ cyl attaching (petalLoop j z.1, z.2), by fun_prop⟩
  have hp : ((word j).map (continuous_incl attaching)).Homotopic (Path.refl _) := by
    apply Detection.null_of_square H
    · intro s
      simp only [petalLoop_apply, ContinuousMap.coe_mk, cyl_one, H]
    · intro t
      change cyl attaching (petalLoop j 0, t) = cyl attaching (petalLoop j 1, t)
      rw [(petalLoop j).source, (petalLoop j).target]
    · intro s
      change incl attaching (word j s) = cyl attaching (petalLoop j s, 0)
      rw [cyl_zero]
      simp only [attaching, petalLoop_apply, relatorMap_petal]
  exact congrArg CategoryTheory.End.of (Quotient.sound hp)

/-- The two generator classes satisfy the attaching relations. -/
theorem relations : gen false ^ 2 = gen true ^ 3 ∧
    gen false ^ 2 = (gen false * (gen true)⁻¹) ^ 5 := by
  have h := word_null false
  have h' := word_null true
  simp only [word, loop_trans, loop_symm] at h h'
  simp only [pow_succ', pow_zero, mul_one]
  exact ⟨(inv_mul_eq_one.mp h).symm, (inv_mul_eq_one.mp h').symm⟩

/-- The two generator classes are different, as detected on the five-sheeted cover. -/
theorem generators_ne : gen false ≠ gen true := by
  obtain ⟨E⟩ := marking.exists_extension
  intro h
  have he := E.monodromy_gen false 0
  rw [h, E.monodromy_gen] at he
  have hz := congrArg (fun z ↦ z.val.val.2.1.1) he
  change ((0 : Fin 5).val : ℝ) = ((1 : Fin 5).val : ℝ) at hz
  norm_num at hz

/-- This acyclic complex has a nontrivial finite-order loop. -/
theorem not_torsionFree : ¬TorsionFreeFundamentalGroupSpace Space := by
  intro h
  let x := gen false
  let t := x * (gen true)⁻¹
  have he : t⁻¹ * x = gen true := by unfold t; group
  have ht := tenth x t relations.2.symm (by rw [he]; exact relations.1.symm)
  exact generators_ne (mul_inv_eq_one.mp (h.out _ t 10 (by decide) ht))



/-- The cocountable copies of the complex contain a central vertex. -/
theorem copies_nonempty : Nonempty (CocountableCopies Space) :=
  ⟨CocountableCopies.centre (incl attaching o)⟩

/-- The presentation complex contains the common vertex. -/
theorem nonempty : Nonempty Space := ⟨incl attaching o⟩

/-- The common vertex and the cone apex are distinct. -/
theorem nontrivial : Nontrivial Space :=
  ⟨incl attaching o, apex attaching, incl_ne_apex attaching o⟩

end FivePresentation

namespace PointStar

variable {X : Type*} [TopologicalSpace X]

private theorem project_loop (i : ℕ × X) (p : Path i.2 i.2) :
    ∃ q : Path hub (hub : PointStar X),
      (q.map (retract i).continuous).Homotopic p := by
  classical
  let s : Path hub (inc i i.2) := {
    toFun := ({1} : Set I).piecewise (fun _ ↦ branch i i.2) (fun _ ↦ hub)
    continuous_toFun := isClosed_singleton.continuous_piecewise_of_specializes
      continuous_const continuous_const fun _ ↦ jump i
    source' := by simp only [mem_singleton_iff, zero_ne_one, not_false_eq_true,
        piecewise_eq_of_notMem]
    target' := by simp only [mem_singleton_iff, piecewise_eq_of_mem, inc, ContinuousMap.coe_mk] }
  let q := (s.trans (p.map (inc i).continuous)).trans s.symm
  refine ⟨q, ?_⟩
  let f := retract i
  let g : Path (f hub) (f (inc i i.2)) := s.map f.continuous
  have h : f (branch i i.2) = i.2 := leftInverse i i.2
  let a : Path (f hub) (f hub) := (g.trans ((p.map (inc i).continuous).map f.continuous)).trans
    g.symm
  have he : a = ((Path.refl i.2).trans p).trans (Path.refl i.2) := by
    apply Path.ext
    funext t
    change (g.trans ((p.map (inc i).continuous).map f.continuous)).trans g.symm t =
      ((Path.refl i.2).trans p).trans (Path.refl i.2) t
    have hg (u : I) : g u = i.2 := by
      change project i (if u ∈ ({1} : Set I) then branch i i.2 else hub) = i.2
      split
      · exact h
      rfl
    simp only [Path.trans_apply, Path.symm_apply, Path.refl_apply, hg]
    split
    · split
      · rfl
      exact leftInverse i _
    exact hg _
  unfold q
  rw [Path.map_trans, Path.map_trans, ← Path.map_symm]
  change a.Homotopic p
  rw [he]
  exact (Path.Homotopic.trans_refl _).trans (.refl_trans _)

/-- If the fundamental group at the hub is finitely generated,
every branch has trivial fundamental group at every point. -/
theorem subsingleton_of_fg_hub (h : Group.FG (FundamentalGroup (PointStar X) hub)) (x : X) :
    Subsingleton (FundamentalGroup X x) := by
  classical
  let G := FundamentalGroup (PointStar X) hub
  have : Nonempty X := ⟨x⟩
  obtain ⟨S, hs, hf⟩ := Group.fg_iff.mp h
  have rep (g : G) : ∃ p : Path hub (hub : PointStar X), FundamentalGroup.fromPath ⟦p⟧ = g := by
    obtain ⟨q⟩ := g
    exact Quotient.inductionOn q fun p ↦ ⟨p, rfl⟩
  choose p hp using rep
  obtain ⟨F, hF⟩ := compact_region (⋃ g ∈ S, range (p g))
    (hf.isCompact_biUnion fun g _ ↦ isCompact_range (p g).continuous)
  obtain ⟨n, hn⟩ := Infinite.exists_notMem_finset (F.image Prod.fst)
  let i : ℕ × X := (n, x)
  let f := retract i
  let φ := FundamentalGroup.map f hub
  have hk : (⊤ : Subgroup G) ≤ φ.ker := by
    rw [← hs]
    apply (Subgroup.closure_le _).mpr
    intro g hg
    have he : (p g).map f.continuous = Path.refl (f hub) := by
      apply Path.ext
      funext t
      change project i (p g t) = i.2
      have hv := hF (mem_iUnion₂.mpr ⟨g, hg, mem_range_self t⟩)
      cases hw : p g t with
      | hub => rfl
      | branch j y =>
        rw [hw] at hv
        have hj : j ≠ i := by
          rintro rfl
          exact hn (Finset.mem_image_of_mem _ ((mem_region F _ y).mp hv))
        simp only [project, hj, ↓reduceIte]
    change φ g = 1
    rw [← hp g]
    change FundamentalGroup.fromPath ⟦(p g).map f.continuous⟧ = _
    rw [he]
    rfl
  apply LocalHomotopy.subsingleton_of_loops
  intro r
  obtain ⟨q, hq⟩ := project_loop i r
  have hv : φ (FundamentalGroup.fromPath ⟦q⟧) = 1 := hk (Subgroup.mem_top _)
  have hn : (q.map f.continuous).Homotopic (Path.refl (f hub)) :=
    Quotient.exact (congrArg CategoryTheory.End.asHom hv)
  exact hq.symm.trans hn

/-- Finite generation on the star forces abelian fundamental groups on the input. -/
theorem abelian_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (subsingleton_of_fg_hub (h.out hub) x).elim _ _⟩

/-- Finite generation on the star rules out torsion in the input fundamental groups. -/
theorem torsionFree_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (subsingleton_of_fg_hub (h.out hub) x).elim _ _⟩

/-- Finite generation on the star forces finite fundamental groups on the input. -/
theorem finite_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    FiniteFundamentalGroupSpace X := by
  refine ⟨fun x ↦ ?_⟩
  have := subsingleton_of_fg_hub (h.out hub) x
  infer_instance

/-- The star detects trivial groups on all branches by finite generation. -/
theorem trivial_groups_of_fg (h : FinitelyGeneratedFundamentalGroupSpace (PointStar X)) :
    FiniteFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace X ∧
      AbelianFundamentalGroupSpace X :=
  ⟨finite_of_fg h, torsionFree_of_fg h, abelian_of_fg h⟩

end PointStar

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.KleinBottleModels
section _Consolidated_004

/-!
# The two models of the Klein bottle are homeomorphic

The library has two planar models of the Klein bottle. `TopologyByExample.KleinBottle` is the
orbit space of `KleinGroup` acting by `(m, n) • (x, y) = (x + m, (-1)^m y + n)`, and
`TopologyByExample.CWKleinBottle` is the orbit space of `CWKleinBottle.Deck` acting by
`(a, b) • (x, y) = (2a + (-1)^b x, 2b + y)`.

The linear map `(x, y) ↦ (y / 2, x / 2)` intertwines the two actions along the group
isomorphism `(a, b) ↦ (b, a)`, and so descends to a homeomorphism of the orbit spaces,
`CWKleinBottle.homeomorphKleinBottle`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample
namespace CWKleinBottle

/-- Exchange the coordinates and halve them, taking the deck action to the `KleinGroup` action. -/
def toKleinPlane (p : ℝ × ℝ) : ℝ × ℝ := (p.2 / 2, p.1 / 2)

/-- The inverse of `toKleinPlane`: exchange the coordinates and double them. -/
def ofKleinPlane (p : ℝ × ℝ) : ℝ × ℝ := (2 * p.2, 2 * p.1)

theorem continuous_toKleinPlane : Continuous toKleinPlane := by
  unfold toKleinPlane; fun_prop

theorem continuous_ofKleinPlane : Continuous ofKleinPlane := by
  unfold ofKleinPlane; fun_prop

theorem ofKleinPlane_toKleinPlane (p : ℝ × ℝ) : ofKleinPlane (toKleinPlane p) = p := by
  simp only [ofKleinPlane, toKleinPlane]
  exact Prod.ext (by ring) (by ring)

theorem toKleinPlane_ofKleinPlane (p : ℝ × ℝ) : toKleinPlane (ofKleinPlane p) = p := by
  simp only [ofKleinPlane, toKleinPlane]
  exact Prod.ext (by ring) (by ring)

theorem σ_eq_sign (n : ℤ) : σ n = KleinGroup.sign n := by
  unfold σ KleinGroup.sign
  simp only [Int.even_iff]

/-- The deck transformation `(a, b)` corresponds to the element `(b, a)` of `KleinGroup`. -/
def deckToKlein (g : Deck) : KleinGroup := ⟨g.y, g.x⟩

/-- The element `(m, n)` of `KleinGroup` corresponds to the deck transformation `(n, m)`. -/
def kleinToDeck (h : KleinGroup) : Deck := ⟨h.snd, h.fst⟩

theorem toKleinPlane_smul (g : Deck) (p : ℝ × ℝ) :
    toKleinPlane (g • p) = deckToKlein g • toKleinPlane p := by
  rw [action, KleinGroup.smul_def]
  simp only [toKleinPlane, deckToKlein, σ_eq_sign]
  exact Prod.ext (by ring) (by ring)

theorem ofKleinPlane_smul (h : KleinGroup) (p : ℝ × ℝ) :
    ofKleinPlane (h • p) = kleinToDeck h • ofKleinPlane p := by
  rw [action, KleinGroup.smul_def]
  simp only [ofKleinPlane, kleinToDeck, σ_eq_sign]
  exact Prod.ext (by ring) (by ring)

/-- The map from the deck model of the Klein bottle to `KleinBottle`. -/
def toKleinBottle : CWKleinBottle → KleinBottle :=
  Quotient.lift (fun p ↦ KleinBottle.mk (toKleinPlane p)) <| by
    rintro p p' ⟨g, rfl⟩
    exact (congrArg KleinBottle.mk (toKleinPlane_smul g p')).trans (KleinBottle.mk_smul _ _)

/-- The map from `KleinBottle` to the deck model of the Klein bottle. -/
def ofKleinBottle : KleinBottle → CWKleinBottle :=
  Quotient.lift (s := MulAction.orbitRel KleinGroup (ℝ × ℝ)) (fun p ↦ q (ofKleinPlane p)) <| by
    rintro p p' ⟨h, rfl⟩
    exact (congrArg q (ofKleinPlane_smul h p')).trans (Quotient.sound ⟨_, rfl⟩)

theorem toKleinBottle_q (p : ℝ × ℝ) : toKleinBottle (q p) = KleinBottle.mk (toKleinPlane p) :=
  rfl

theorem ofKleinBottle_mk (p : ℝ × ℝ) : ofKleinBottle (KleinBottle.mk p) = q (ofKleinPlane p) :=
  rfl

/-- The two planar models of the Klein bottle are homeomorphic. -/
def homeomorphKleinBottle : CWKleinBottle ≃ₜ KleinBottle where
  toFun := toKleinBottle
  invFun := ofKleinBottle
  left_inv z := by
    obtain ⟨p, rfl⟩ := Quotient.mk_surjective z
    exact congrArg q (ofKleinPlane_toKleinPlane p)
  right_inv z := by
    obtain ⟨p, rfl⟩ := KleinBottle.surjective_mk z
    exact congrArg KleinBottle.mk (toKleinPlane_ofKleinPlane p)
  continuous_toFun :=
    (KleinBottle.continuous_mk.comp continuous_toKleinPlane).quotient_lift _
  continuous_invFun :=
    (q_cont.comp continuous_ofKleinPlane).quotient_lift (s := MulAction.orbitRel KleinGroup _) _

end CWKleinBottle
end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.PoincareHomologySphereMinusOpenBall
section _Consolidated_005

/-!
# Acyclic 2-complex with binary icosahedral fundamental group

The geometric realization of the order complex of the 77-point finite poset
`icosahedralCode` is a compact metrizable 2-dimensional finite simplicial complex
(homotopy equivalent to the Poincaré homology sphere minus an open 3-ball).
Its fundamental group is the binary icosahedral group of order 120, and its
reduced integral singular homology vanishes in every degree.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology CategoryTheory
open TopologyByExample.FinitePoset
open TopologyByExample.FinitePoset.Pi1Cert.Examples
open TopologyByExample.FinitePoset.HomologyCert

namespace TopologyByExample.PoincareMinusBall

/-- The forward label bijection from `icosahedralCode` to `Icosahedral.code`. -/
private def fwdList : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43,
   10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29,
   30, 31, 32, 33, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59,
   60, 61, 62, 63, 64, 65, 66, 67, 70, 69, 74, 75, 68, 72, 73, 71, 76]

/-- The inverse label bijection from `Icosahedral.code` to `icosahedralCode`. -/
private def invList : List ℕ :=
  [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29,
   30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 10, 11, 12, 13, 14, 15,
   16, 17, 18, 19, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59,
   60, 61, 62, 63, 64, 65, 66, 67, 72, 69, 68, 75, 73, 74, 70, 71, 76]

/-- Boolean check that `fwdList` and `invList` give an order isomorphism between
`icosahedralCode` and `Icosahedral.code`. -/
private def isoCheck : Bool :=
  let n := icosahedralCode.n
  (Icosahedral.code.n == n) &&
  (List.range n).all (fun i ↦
    let fi := fwdList.getD i n
    let gi := invList.getD i n
    (fi < n) && (gi < n) &&
    (invList.getD fi n == i) && (fwdList.getD gi n == i) &&
    (List.range n).all (fun j ↦
      let fj := fwdList.getD j n
      ((icosahedralCode.row j).testBit i == (Icosahedral.code.row fj).testBit fi)))

private theorem isoCheck_eq_true : isoCheck = true := by decide +kernel

private theorem isoCheck_spec :
    (∀ i < icosahedralCode.n,
      fwdList.getD i icosahedralCode.n < Icosahedral.code.n ∧
      invList.getD i icosahedralCode.n < icosahedralCode.n ∧
      invList.getD (fwdList.getD i icosahedralCode.n) icosahedralCode.n = i ∧
      fwdList.getD (invList.getD i icosahedralCode.n) icosahedralCode.n = i ∧
      ∀ j < icosahedralCode.n,
        (icosahedralCode.row j).testBit i =
          (Icosahedral.code.row (fwdList.getD j icosahedralCode.n)).testBit
            (fwdList.getD i icosahedralCode.n)) := by
  have h := isoCheck_eq_true
  simp only [isoCheck, Bool.and_eq_true, beq_iff_eq, List.all_eq_true, List.mem_range,
    decide_eq_true_eq] at h
  obtain ⟨hn, hall⟩ := h
  intro i hi
  obtain ⟨⟨⟨⟨hfi, hgi⟩, hinv⟩, hfwd⟩, hord⟩ := hall i hi
  refine ⟨hn ▸ hfi, hgi, hinv, hfwd, fun j hj ↦ hord j hj⟩

/-- Homeomorphism between the two labelings of the 77-point binary icosahedral poset. -/
private noncomputable def icosahedralCodeHomeomorph :
    icosahedralCode.Space ≃ₜ Icosahedral.code.Space :=
  homeomorphOfOrderEquiv
    { toFun := fun x ↦ ⟨fwdList.getD x.val icosahedralCode.n, (isoCheck_spec x.val x.lt).1⟩
      invFun := fun y ↦
        have hy : y.val < icosahedralCode.n := by
          have : Icosahedral.code.n = icosahedralCode.n := by decide
          exact this ▸ y.lt
        ⟨invList.getD y.val icosahedralCode.n, (isoCheck_spec y.val hy).2.1⟩
      left_inv := fun x ↦ Code.Space.ext (isoCheck_spec x.val x.lt).2.2.1
      right_inv := fun y ↦ by
        have hy : y.val < icosahedralCode.n := by
          have : Icosahedral.code.n = icosahedralCode.n := by decide
          exact this ▸ y.lt
        exact Code.Space.ext (isoCheck_spec y.val hy).2.2.2.1 }
    (fun a b ↦ by
      simp only [Code.le_iff_testBit]
      rw [(isoCheck_spec a.val a.lt).2.2.2.2 b.val b.lt]
      rfl)

/-- The 77-point binary icosahedral finite T₀ space is acyclic. -/
theorem icosahedralCode_acyclic : AcyclicSpace icosahedralCode.Space :=
  (Homeomorph.acyclicSpace_iff icosahedralCodeHomeomorph).mpr
    (Icosahedral.agrees.acyclic.mpr rfl)

/-- The 77-point binary icosahedral finite T₀ space has a finite fundamental group. -/
theorem icosahedralCode_finiteFundamentalGroup :
    FiniteFundamentalGroupSpace icosahedralCode.Space :=
  icosahedral_pi1Values.finiteFundamentalGroup.mpr rfl

/-- The 77-point binary icosahedral finite T₀ space is not simply connected. -/
theorem icosahedralCode_not_simplyConnected :
    ¬ SimplyConnectedSpace icosahedralCode.Space :=
  fun h ↦ Bool.false_ne_true (icosahedral_pi1Values.simplyConnected.mp h)

/-- The 77-point binary icosahedral finite T₀ space has a nonabelian fundamental group. -/
theorem icosahedralCode_not_abelianFundamentalGroup :
    ¬ AbelianFundamentalGroupSpace icosahedralCode.Space :=
  fun h ↦ Bool.false_ne_true (icosahedral_pi1Values.abelianFundamentalGroup.mp h)

/-- A homeomorphism induces an isomorphism of fundamental groups at corresponding basepoints. -/
noncomputable def homeomorphFundamentalGroupMulEquiv {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) (x : X) :
    FundamentalGroup X x ≃* FundamentalGroup Y (e x) where
  toFun := FundamentalGroup.map e.toContinuousMap x
  invFun := FundamentalGroup.mapOfEq e.symm.toContinuousMap (e.symm_apply_apply x)
  left_inv := fun ⟨q⟩ ↦ by
    refine Quotient.inductionOn q fun γ ↦ ?_
    erw [FundamentalGroup.mapOfEq_apply]
    apply congrArg End.of
    apply Quotient.sound
    refine ⟨(Path.Homotopy.refl γ).cast ?_ rfl⟩
    ext t
    exact (e.symm_apply_apply (γ t)).symm
  right_inv := fun ⟨q⟩ ↦ by
    refine Quotient.inductionOn q fun γ ↦ ?_
    change FundamentalGroup.map e.toContinuousMap x
      (FundamentalGroup.mapOfEq e.symm.toContinuousMap (e.symm_apply_apply x)
        (.of (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)))) = _
    erw [FundamentalGroup.mapOfEq_apply]
    apply congrArg End.of
    apply Quotient.sound
    refine ⟨(Path.Homotopy.refl γ).cast ?_ rfl⟩
    ext t
    exact (e.apply_symm_apply (γ t)).symm
  map_mul' := map_mul (FundamentalGroup.map e.toContinuousMap x)

/-- The geometric realization of the order complex of `icosahedralCode`, a compact
2-dimensional simplicial complex whose fundamental group is the binary icosahedral group
and whose reduced integral homology vanishes in all degrees. -/
abbrev Space : Type := FiniteT0.OrderRealization icosahedralCode.Space

/-- `Space` is path connected. -/
instance : PathConnectedSpace Space := by
  have := icosahedral_pathConnectedSpace
  exact FiniteT0.orderRealization_pathConnected icosahedralCode.Space

/-- `Space` is acyclic. -/
theorem acyclic : AcyclicSpace Space := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have := icosahedralCode_acyclic.vanish n hn
  let e := FiniteT0.singularHomologyOrderRealizationEquiv icosahedralCode.Space ℤ n
  exact e.toEquiv.subsingleton

/-- The fundamental group of `Space` at any basepoint is isomorphic to the fundamental group
of `icosahedralCode.Space` at the corresponding image point. -/
noncomputable def fundamentalGroupMulEquiv (w : Space) :
    FundamentalGroup Space w ≃*
      FundamentalGroup icosahedralCode.Space
        (Topology.IsUpperSet.WithUpperSetHomeomorph (α := icosahedralCode.Space)
          (@McCord.Realization.comparison icosahedralCode.Space
            (specializationOrder icosahedralCode.Space)
            (Fintype.ofFinite icosahedralCode.Space) w)) := by
  let : PartialOrder icosahedralCode.Space := specializationOrder icosahedralCode.Space
  let : Fintype icosahedralCode.Space := Fintype.ofFinite icosahedralCode.Space
  let : Topology.IsUpperSet icosahedralCode.Space :=
    FiniteT0.isUpperSet_specializationOrder icosahedralCode.Space
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := icosahedralCode.Space)
  exact (@McCord.Realization.fundamentalGroupMulEquiv icosahedralCode.Space
    (specializationOrder icosahedralCode.Space)
    (Fintype.ofFinite icosahedralCode.Space) w).trans
    (homeomorphFundamentalGroupMulEquiv e _)

/-- `Space` has a finite fundamental group (isomorphic to the binary icosahedral group). -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace Space := by
  refine ⟨fun w ↦ ?_⟩
  have := icosahedralCode_finiteFundamentalGroup.out
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := icosahedralCode.Space)
      (@McCord.Realization.comparison icosahedralCode.Space
        (specializationOrder icosahedralCode.Space)
        (Fintype.ofFinite icosahedralCode.Space) w))
  exact Finite.of_equiv _ (fundamentalGroupMulEquiv w).symm.toEquiv

/-- `Space` is not simply connected. -/
theorem not_simplyConnected : ¬ SimplyConnectedSpace Space := by
  intro h
  have := icosahedral_pathConnectedSpace
  obtain ⟨w⟩ := (inferInstance : Nonempty Space)
  have hsub := (Pi1Cert.simplyConnectedSpace_iff_of_mulEquiv (fundamentalGroupMulEquiv w)).mp h
  exact icosahedralCode_not_simplyConnected
    ((Pi1Cert.simplyConnectedSpace_iff_of_mulEquiv (MulEquiv.refl _)).mpr hsub)

instance : FiniteFundamentalGroupSpace Space := finiteFundamentalGroup

/-- A one-point space would be simply connected. -/
instance : Nontrivial Space := by
  by_contra h
  have : Subsingleton Space := not_nontrivial_iff_subsingleton.mp h
  have : ContractibleSpace Space := CWComplexes.nonempty_subsingleton_contractible
  exact not_simplyConnected CWComplexes.contractible_simplyConnected

end TopologyByExample.PoincareMinusBall

end
end _Consolidated_005

-- Source: TopologyByExample.Spaces.WedgeTwoAcyclicIcosahedralComplexes
section _Consolidated_006

/-!
# Wedge of two acyclic binary icosahedral 2-complexes

Glue two copies of the 77-point binary icosahedral poset `icosahedralCode.Space`
along its maximal point `76`. The resulting 153-point finite poset `WedgePoset`
is an open wedge of two copies of `icosahedralCode.Space`, so it is acyclic and
its fundamental group is the free product `2I * 2I`, which is infinite.
Taking the geometric realization of its order complex yields the wedge `K ∨ K`
of two copies of the acyclic 2-dimensional simplicial complex `K`, with the same
singular homology and fundamental group.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology CategoryTheory
open TopologyByExample.FinitePoset
open TopologyByExample.FinitePoset.Pi1Cert.Examples
open TopologyByExample.PoincareMinusBall

namespace TopologyByExample.WedgeTwoIcosahedral

/-- The 77-point binary icosahedral poset. -/
abbrev BasePoset : Type := icosahedralCode.Space

/-- A maximal point of `BasePoset` (the top label `76`). -/
def basePoint : BasePoset := ⟨76, by decide⟩

/-- `basePoint` is maximal in `BasePoset`. -/
theorem basePoint_isMax {x : BasePoset} (hx : basePoint ≤ x) : x = basePoint := by
  have h1 : 76 ≤ x.val := Code.val_le_of_le hx
  have h2 : x.val < 77 := x.lt
  exact Code.Space.ext (show x.val = 76 by omega)

/-- Two copies of `BasePoset` glued at the maximal point `basePoint`. -/
inductive WedgePoset : Type
  /-- The glued maximal point shared by both copies. -/
  | glue : WedgePoset
  /-- A non-base point in the left copy. -/
  | left (x : BasePoset) (hx : x ≠ basePoint) : WedgePoset
  /-- A non-base point in the right copy. -/
  | right (x : BasePoset) (hx : x ≠ basePoint) : WedgePoset
  deriving DecidableEq

/-- Equivalence identifying `WedgePoset` with a finite sum. -/
def wedgePosetEquiv :
    WedgePoset ≃ Unit ⊕ {x : BasePoset // x ≠ basePoint} ⊕ {x : BasePoset // x ≠ basePoint} where
  toFun
    | .glue => Sum.inl ()
    | .left x hx => Sum.inr (Sum.inl ⟨x, hx⟩)
    | .right x hx => Sum.inr (Sum.inr ⟨x, hx⟩)
  invFun
    | Sum.inl () => .glue
    | Sum.inr (Sum.inl ⟨x, hx⟩) => .left x hx
    | Sum.inr (Sum.inr ⟨x, hx⟩) => .right x hx
  left_inv
    | .glue => rfl
    | .left _ _ => rfl
    | .right _ _ => rfl
  right_inv
    | Sum.inl () => rfl
    | Sum.inr (Sum.inl _) => rfl
    | Sum.inr (Sum.inr _) => rfl

instance : Fintype WedgePoset := Fintype.ofEquiv _ wedgePosetEquiv.symm

instance : Finite WedgePoset := Finite.of_fintype _

/-- The partial order on `WedgePoset`: each copy keeps the order of `BasePoset` with `glue`
playing the role of `basePoint`, and non-glue points from opposite copies are incomparable. -/
def wedgeLE : WedgePoset → WedgePoset → Prop
  | .glue, .glue => True
  | .left x _, .glue => x ≤ basePoint
  | .right x _, .glue => x ≤ basePoint
  | .left x _, .left y _ => x ≤ y
  | .right x _, .right y _ => x ≤ y
  | _, _ => False

instance : PartialOrder WedgePoset where
  le := wedgeLE
  le_refl
    | .glue => trivial
    | .left _ _ => le_rfl
    | .right _ _ => le_rfl
  le_trans
    | .glue, .glue, .glue, _, _ => trivial
    | .left _ _, .glue, .glue, h1, _ => h1
    | .right _ _, .glue, .glue, h1, _ => h1
    | .left _ _, .left _ _, .glue, h1, h2 => le_trans h1 h2
    | .right _ _, .right _ _, .glue, h1, h2 => le_trans h1 h2
    | .left _ _, .left _ _, .left _ _, h1, h2 => le_trans h1 h2
    | .right _ _, .right _ _, .right _ _, h1, h2 => le_trans h1 h2
    | .glue, .glue, .left _ _, _, h2 => False.elim h2
    | .glue, .glue, .right _ _, _, h2 => False.elim h2
    | .left _ _, .glue, .left _ _, _, h2 => False.elim h2
    | .left _ _, .glue, .right _ _, _, h2 => False.elim h2
    | .right _ _, .glue, .left _ _, _, h2 => False.elim h2
    | .right _ _, .glue, .right _ _, _, h2 => False.elim h2
    | .glue, .left _ _, _, h1, _ => False.elim h1
    | .glue, .right _ _, _, h1, _ => False.elim h1
    | .left _ _, .right _ _, _, h1, _ => False.elim h1
    | .right _ _, .left _ _, _, h1, _ => False.elim h1
    | .left _ _, .left _ _, .right _ _, _, h2 => False.elim h2
    | .right _ _, .right _ _, .left _ _, _, h2 => False.elim h2
  le_antisymm
    | .glue, .glue, _, _ => rfl
    | .left _ _, .left _ _, h1, h2 => by congr; exact le_antisymm h1 h2
    | .right _ _, .right _ _, h1, h2 => by congr; exact le_antisymm h1 h2
    | .glue, .left _ _, h1, _ => False.elim h1
    | .glue, .right _ _, h1, _ => False.elim h1
    | .left _ _, .glue, _, h2 => False.elim h2
    | .right _ _, .glue, _, h2 => False.elim h2
    | .left _ _, .right _ _, h1, _ => False.elim h1
    | .right _ _, .left _ _, h1, _ => False.elim h1

/-- The upper-set topology on `WedgePoset`. -/
instance : TopologicalSpace WedgePoset := Topology.upperSet WedgePoset

/-- The open sets of `WedgePoset` are its upper sets. -/
instance : Topology.IsUpperSet WedgePoset := ⟨rfl⟩

/-- `WedgePoset` is T₀. -/
instance : T0Space WedgePoset := by
  refine t0Space_iff_inseparable _ |>.mpr fun x y h ↦ le_antisymm ?_ ?_
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes'
  · exact Topology.IsUpperSet.specializes_iff_le.mp h.specializes

/-- The left copy of `BasePoset` inside `WedgePoset`. -/
def leftSet : Set WedgePoset := {w | ∀ x hx, w ≠ .right x hx}

/-- The right copy of `BasePoset` inside `WedgePoset`. -/
def rightSet : Set WedgePoset := {w | ∀ x hx, w ≠ .left x hx}

theorem isUpperSet_leftSet : IsUpperSet leftSet := by
  intro a b hab ha x hx hb
  subst hb
  cases a with
  | glue => exact hab
  | left _ _ => exact hab
  | right y hy => exact ha y hy rfl

private theorem isUpperSet_rightSet : IsUpperSet rightSet := by
  intro a b hab ha x hx hb
  subst hb
  cases a with
  | glue => exact hab
  | right _ _ => exact hab
  | left y hy => exact ha y hy rfl

/-- `WedgePoset` is an open wedge of `leftSet` and `rightSet` along `glue`. -/
theorem isOpenWedge : Wedge.IsOpenWedge leftSet rightSet .glue := by
  apply Wedge.isOpenWedge_of_isUpperSet isUpperSet_leftSet isUpperSet_rightSet
  · ext w
    simp only [mem_union, mem_univ, iff_true]
    cases w with
    | glue => exact Or.inl (fun _ _ h ↦ nomatch h)
    | left _ _ => exact Or.inl (fun _ _ h ↦ nomatch h)
    | right _ _ => exact Or.inr (fun _ _ h ↦ nomatch h)
  · ext w
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · rintro ⟨hl, hr⟩
      cases w with
      | glue => rfl
      | left x hx => exact False.elim (hr x hx rfl)
      | right x hx => exact False.elim (hl x hx rfl)
    · rintro rfl
      exact ⟨(fun _ _ h ↦ nomatch h), (fun _ _ h ↦ nomatch h)⟩

/-- Inclusion of `BasePoset` into `WedgePoset` as the left copy. -/
def leftIncl (x : BasePoset) : leftSet :=
  if h : x = basePoint then ⟨.glue, fun _ _ h' ↦ nomatch h'⟩
  else ⟨.left x h, fun _ _ h' ↦ nomatch h'⟩

/-- Projection of the left copy back to `BasePoset`. -/
def leftProj : leftSet → BasePoset
  | ⟨.glue, _⟩ => basePoint
  | ⟨.left x _, _⟩ => x
  | ⟨.right x hx, h⟩ => False.elim (h x hx rfl)

theorem leftIncl_le_iff (a b : BasePoset) : leftIncl a ≤ leftIncl b ↔ a ≤ b := by
  unfold leftIncl
  split_ifs with ha hb hb
  · subst ha; subst hb; exact iff_of_true trivial le_rfl
  · subst ha
    exact iff_of_false id (fun h ↦ hb (basePoint_isMax h))
  · subst hb
    exact Iff.rfl
  · exact Iff.rfl

/-- Homeomorphism between `leftSet` and `BasePoset`. -/
noncomputable def leftHomeomorph : (leftSet : Set WedgePoset) ≃ₜ BasePoset := by
  have h1 : ∀ w : leftSet, leftIncl (leftProj w) = w := by
    rintro ⟨w, hw⟩
    cases w with
    | glue => simp only [leftIncl, leftProj, ↓reduceDIte]
    | left x hx => simp only [leftIncl, leftProj, hx, ↓reduceDIte]
    | right x hx => exact False.elim (hw x hx rfl)
  have h2 : ∀ x : BasePoset, leftProj (leftIncl x) = x := by
    intro x
    unfold leftIncl
    split_ifs with hx
    · exact hx.symm
    · rfl
  have hord : ∀ u v : leftSet, leftProj u ≤ leftProj v ↔ u ≤ v := by
    intro u v
    conv_rhs => rw [← h1 u, ← h1 v]
    exact (leftIncl_le_iff (leftProj u) (leftProj v)).symm
  have hup : Topology.IsUpperSet (leftSet : Set WedgePoset) := by
    refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
    rw [isOpen_induced_iff]
    constructor
    · rintro ⟨U, hU, rfl⟩ a b hab ha
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU hab ha
    · intro hs
      refine ⟨Subtype.val '' s, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_, ?_⟩
      · rintro _ b hab ⟨a, ha, rfl⟩
        have hb : b ∈ leftSet := isUpperSet_leftSet hab a.property
        exact ⟨⟨b, hb⟩, hs hab ha, rfl⟩
      · ext x
        simp only [Subtype.val_injective, preimage_image_eq]
  exact homeomorphOfOrderEquiv
    { toFun := leftProj
      invFun := leftIncl
      left_inv := h1
      right_inv := h2 }
    hord

/-- Inclusion of `BasePoset` into `WedgePoset` as the right copy. -/
private def rightIncl (x : BasePoset) : rightSet :=
  if h : x = basePoint then ⟨.glue, fun _ _ h' ↦ nomatch h'⟩
  else ⟨.right x h, fun _ _ h' ↦ nomatch h'⟩

/-- Projection of the right copy back to `BasePoset`. -/
private def rightProj : rightSet → BasePoset
  | ⟨.glue, _⟩ => basePoint
  | ⟨.right x _, _⟩ => x
  | ⟨.left x hx, h⟩ => False.elim (h x hx rfl)

private theorem rightIncl_le_iff (a b : BasePoset) : rightIncl a ≤ rightIncl b ↔ a ≤ b := by
  unfold rightIncl
  split_ifs with ha hb hb
  · subst ha; subst hb; exact iff_of_true trivial le_rfl
  · subst ha
    exact iff_of_false id (fun h ↦ hb (basePoint_isMax h))
  · subst hb
    exact Iff.rfl
  · exact Iff.rfl

/-- Homeomorphism between `rightSet` and `BasePoset`. -/
private noncomputable def rightHomeomorph : (rightSet : Set WedgePoset) ≃ₜ BasePoset := by
  have h1 : ∀ w : rightSet, rightIncl (rightProj w) = w := by
    rintro ⟨w, hw⟩
    cases w with
    | glue => simp only [rightIncl, rightProj, ↓reduceDIte]
    | right x hx => simp only [rightIncl, rightProj, hx, ↓reduceDIte]
    | left x hx => exact False.elim (hw x hx rfl)
  have h2 : ∀ x : BasePoset, rightProj (rightIncl x) = x := by
    intro x
    unfold rightIncl
    split_ifs with hx
    · exact hx.symm
    · rfl
  have hord : ∀ u v : rightSet, rightProj u ≤ rightProj v ↔ u ≤ v := by
    intro u v
    conv_rhs => rw [← h1 u, ← h1 v]
    exact (rightIncl_le_iff (rightProj u) (rightProj v)).symm
  have hup : Topology.IsUpperSet (rightSet : Set WedgePoset) := by
    refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
    rw [isOpen_induced_iff]
    constructor
    · rintro ⟨U, hU, rfl⟩ a b hab ha
      exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU hab ha
    · intro hs
      refine ⟨Subtype.val '' s, Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr ?_, ?_⟩
      · rintro _ b hab ⟨a, ha, rfl⟩
        have hb : b ∈ rightSet := isUpperSet_rightSet hab a.property
        exact ⟨⟨b, hb⟩, hs hab ha, rfl⟩
      · ext x
        simp only [Subtype.val_injective, preimage_image_eq]
  exact homeomorphOfOrderEquiv
    { toFun := rightProj
      invFun := rightIncl
      left_inv := h1
      right_inv := h2 }
    hord

private theorem leftSet_pathConnected : PathConnectedSpace leftSet := by
  have := icosahedral_pathConnectedSpace
  exact leftHomeomorph.symm.surjective.pathConnectedSpace leftHomeomorph.symm.continuous

private theorem rightSet_pathConnected : PathConnectedSpace rightSet := by
  have := icosahedral_pathConnectedSpace
  exact rightHomeomorph.symm.surjective.pathConnectedSpace rightHomeomorph.symm.continuous

/-- `WedgePoset` is path connected. -/
instance : PathConnectedSpace WedgePoset := by
  have := leftSet_pathConnected
  have := rightSet_pathConnected
  rw [pathConnectedSpace_iff_univ, ← isOpenWedge.union_eq]
  exact (isPathConnected_iff_pathConnectedSpace.mpr inferInstance).union
    (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
    ⟨.glue, isOpenWedge.mem_inter⟩

/-- `WedgePoset` is acyclic. -/
theorem wedgePoset_acyclic : AcyclicSpace WedgePoset := by
  have := rightSet_pathConnected
  have hL : AcyclicSpace leftSet :=
    (Homeomorph.acyclicSpace_iff leftHomeomorph).mpr icosahedralCode_acyclic
  have hR : AcyclicSpace rightSet :=
    (Homeomorph.acyclicSpace_iff rightHomeomorph).mpr icosahedralCode_acyclic
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have := hR.vanish n hn
  exact (isOpenWedge.homologyRight ℤ hL.vanish n).toEquiv.subsingleton

/-- `WedgePoset` does not have a finite fundamental group (its fundamental group is `2I * 2I`). -/
theorem wedgePoset_not_finiteFundamentalGroup : ¬ FiniteFundamentalGroupSpace WedgePoset := by
  have := leftSet_pathConnected
  have := rightSet_pathConnected
  have hL : ¬ AbelianFundamentalGroupSpace leftSet := fun h ↦
    icosahedralCode_not_abelianFundamentalGroup
      ((Homeomorph.abelianFundamentalGroupSpace_iff leftHomeomorph).mp h)
  have hR : ¬ AbelianFundamentalGroupSpace rightSet := fun h ↦
    icosahedralCode_not_abelianFundamentalGroup
      ((Homeomorph.abelianFundamentalGroupSpace_iff rightHomeomorph).mp h)
  exact isOpenWedge.not_finite_of_nonabelian hL hR

/-- The geometric realization of the order complex of `WedgePoset`: the wedge `K ∨ K` of two
copies of the acyclic binary icosahedral 2-complex `K`. -/
abbrev Space : Type := FiniteT0.OrderRealization WedgePoset

/-- `Space` is path connected. -/
instance : PathConnectedSpace Space :=
  FiniteT0.orderRealization_pathConnected WedgePoset

/-- `Space` is acyclic. -/
theorem acyclic : AcyclicSpace Space := by
  refine ⟨inferInstance, fun n hn ↦ ?_⟩
  have := wedgePoset_acyclic.vanish n hn
  let e := FiniteT0.singularHomologyOrderRealizationEquiv WedgePoset ℤ n
  exact e.toEquiv.subsingleton

/-- The fundamental group of `Space` at any basepoint is isomorphic to the fundamental group
of `WedgePoset` at the corresponding image point. -/
noncomputable def fundamentalGroupMulEquiv (w : Space) :
    FundamentalGroup Space w ≃*
      FundamentalGroup WedgePoset
        (Topology.IsUpperSet.WithUpperSetHomeomorph (α := WedgePoset)
          (@McCord.Realization.comparison WedgePoset
            (specializationOrder WedgePoset)
            (Fintype.ofFinite WedgePoset) w)) := by
  let : PartialOrder WedgePoset := specializationOrder WedgePoset
  let : Fintype WedgePoset := Fintype.ofFinite WedgePoset
  let : Topology.IsUpperSet WedgePoset := FiniteT0.isUpperSet_specializationOrder WedgePoset
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := WedgePoset)
  exact (@McCord.Realization.fundamentalGroupMulEquiv WedgePoset
    (specializationOrder WedgePoset)
    (Fintype.ofFinite WedgePoset) w).trans
    (homeomorphFundamentalGroupMulEquiv e _)

/-- `Space` does not have a finite fundamental group. -/
theorem not_finiteFundamentalGroup : ¬ FiniteFundamentalGroupSpace Space := by
  intro hf
  apply wedgePoset_not_finiteFundamentalGroup
  refine ⟨fun x ↦ ?_⟩
  let : PartialOrder WedgePoset := specializationOrder WedgePoset
  let : Fintype WedgePoset := Fintype.ofFinite WedgePoset
  let : Topology.IsUpperSet WedgePoset := FiniteT0.isUpperSet_specializationOrder WedgePoset
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := WedgePoset)
  obtain ⟨w, hw⟩ := @McCord.Realization.comparison_surjective WedgePoset
    (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) (e.symm x)
  have hx : e (@McCord.Realization.comparison WedgePoset
      (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) w) = x := by
    rw [hw, e.apply_symm_apply]
  have := hf.out w
  have : Finite (FundamentalGroup WedgePoset
      (e (@McCord.Realization.comparison WedgePoset
        (specializationOrder WedgePoset) (Fintype.ofFinite WedgePoset) w))) :=
    Finite.of_equiv _ (fundamentalGroupMulEquiv w).toEquiv
  exact hx ▸ this

/-- A one-point space would have a trivial fundamental group. -/
instance : Nontrivial Space := by
  by_contra h
  have : Subsingleton Space := not_nontrivial_iff_subsingleton.mp h
  have : ContractibleSpace Space := CWComplexes.nonempty_subsingleton_contractible
  have : SimplyConnectedSpace Space := CWComplexes.contractible_simplyConnected
  exact not_finiteFundamentalGroup CWComplexes.simplyConnected_finiteFundamentalGroup

end TopologyByExample.WedgeTwoIcosahedral

end
end _Consolidated_006
