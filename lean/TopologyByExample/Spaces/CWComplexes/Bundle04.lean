/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Order.IsLocallyClosed
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Theorems.CWComplexExclusions
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle04
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Spaces.CWComplexes.Bundle04`

Consolidated from 4 module(s) to reduce build overhead.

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
  simp [inc]

lemma inc_of_ne (n : ℕ) {x : X} (hx : x ≠ x₀) :
    inc (x₀ := x₀) n x = .branch n ⟨x, hx⟩ := by
  simp [inc, hx]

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
  · simp [hx]
  · simp [inc_of_ne n hx, retract]

@[simp] lemma retract_inc_ne {m n : ℕ} (hmn : m ≠ n) (x : X) :
    retract (x₀ := x₀) n (inc m x) = x₀ := by
  by_cases hx : x = x₀
  · simp [hx]
  · simp [inc_of_ne m hx, retract, hmn]

section Topology

variable [TopologicalSpace X]

/-- The weak (final) topology on `CountableWedge X x₀` induced by the inclusions `inc n`. -/
instance instTopologicalSpace : TopologicalSpace (CountableWedge X x₀) :=
  ⨆ n : ℕ, TopologicalSpace.coinduced (inc n) inferInstance

lemma isOpen_iff {U : Set (CountableWedge X x₀)} :
    IsOpen U ↔ ∀ n : ℕ, IsOpen (inc n ⁻¹' U) := by
  rw [show IsOpen U ↔ @IsOpen _ (⨆ n : ℕ, TopologicalSpace.coinduced (inc n) inferInstance) U
    from Iff.rfl, isOpen_iSup_iff]
  simp [isOpen_coinduced]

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
  · simp [hx, stage]
  · simp [inc_of_ne n hx, stage, h]

omit [TopologicalSpace X] in
lemma retract_eq_base_of_mem_stage {N : ℕ} {w : CountableWedge X x₀} (hw : w ∈ stage N) :
    retract (x₀ := x₀) N w = x₀ := by
  cases w with
  | glue => rfl
  | branch n x =>
    have hn : n < N := hw
    simp [retract, Nat.ne_of_lt hn]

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
      · simp [hx, stageRetract]
      · simp [inc_of_ne m hx, stageRetract, hm]
    rw [hfun]
    exact (continuous_inc m).subtype_mk _
  · have hfun : stageRetract (x₀ := x₀) N ∘ inc m = fun _ ↦ ⟨.glue, trivial⟩ := by
      funext x
      by_cases hx : x = x₀
      · simp [hx, stageRetract]
      · simp [inc_of_ne m hx, stageRetract, hm]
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
      simp [Subtype.ext_iff]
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
      · simp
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
        · simpa [hwx] using hwU
        · simpa [hwx] using hgw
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
      have hw0 : x₀ ∈ inc (x₀ := x₀) 0 ⁻¹' U' := by simpa [inc_base] using hw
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
      · simp [hx, ambientU, gb.mem]
      · simp [inc_of_ne m hx, ambientU]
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
      · simp [hx, ambientV, gb.mem]
      · simp [inc_of_ne m hx, ambientV, hm]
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
        · simp [hx0, HU_amb]
        · simp [inc_of_ne m hx0, HU_amb, hm]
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
        · simp [hx0, ambientU]
        · simp [inc_of_ne N hx0, ambientU, hmem]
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
          · simp [HU_amb, hn]
      map_one_left := fun ⟨⟨w, hwS⟩, hwU⟩ ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases w with
        | glue => rfl
        | branch n x =>
          have hlt : n < N + 1 := hwS
          by_cases hn : n = N
          · simp [HU_amb, hn, gb.map_one, toF, invF, stageRetract]
          · have hlt' : n < N := by omega
            simp [HU_amb, hn, toF, invF, stageRetract, hlt']
    }⟩)
  · have hcomp : toF.comp invF = ContinuousMap.id (stage (x₀ := x₀) N) := by
      ext ⟨w, hw⟩
      cases w with
      | glue => rfl
      | branch n x =>
        have hlt : n < N := hw
        simp [toF, invF, stageRetract, hlt]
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
        · simp [hx0, HV_amb]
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
        exact ⟨by simpa [hn] using hwS, by simpa [stageV, hn] using hwV⟩
      · simp only [HV_amb, hn, ↓reduceDIte]
        have hlt : n < N + 1 := hwS
        refine ⟨mem_stage_inc_of_lt hlt _, ?_⟩
        have hmem := (gb.homotopy (t, ⟨x.val, hwV.resolve_left hn⟩)).property
        by_cases hx0 : (gb.homotopy (t, ⟨x.val, hwV.resolve_left hn⟩)).val = x₀
        · simp [hx0, ambientV]
        · simp [inc_of_ne n hx0, ambientV, hmem]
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
          · simp [HV_amb, hn]
          · simp only [HV_amb, hn, ↓reduceDIte, gb.map_zero]
            exact inc_of_ne n x.property
      map_one_left := fun ⟨⟨w, hwS⟩, hwV⟩ ↦ by
        apply Subtype.ext; apply Subtype.ext
        cases w with
        | glue => simp [HV_amb, toF, invF]
        | branch n x =>
          by_cases hn : n = N
          · simp only [HV_amb, hn, ↓reduceDIte, toF, invF, ContinuousMap.comp_apply,
              ContinuousMap.coe_mk, retract]
            exact (inc_of_ne N x.property).symm
          · simp [HV_amb, hn, gb.map_one, toF, invF, retract]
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
        simp [hf]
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
      · simp [hx0, ambientUV, ambientU, ambientV]
      · simp [inc_of_ne n hx0, ambientUV, ambientU, ambientV, hmem]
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
        simp [HUV_amb, gb.map_one, baseUV]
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
    simp [RealProjectivePlane.projMatrix, EuclideanSpace.norm_sq_eq, Fin.sum_univ_three]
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
      simp [RealProjectivePlane.projMatrix, h0]
    have hnorm : ‖p.rep‖ ≠ 0 := norm_ne_zero_iff.mpr p.rep_ne_zero
    have hvec : WithLp.toLp 2 ![1,
        (1 - (0 : ℝ)) * (RealProjectivePlane.proj p 0 1 / RealProjectivePlane.proj p 0 0),
        (1 - (0 : ℝ)) * (RealProjectivePlane.proj p 0 2 / RealProjectivePlane.proj p 0 0)] =
        (p.rep 0)⁻¹ • p.rep := by
      ext i
      rw [hp_val]
      fin_cases i
      · simp [hv0]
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
    simp [rp2Basepoint]
  fixes_base := fun t ↦ by
    apply Subtype.ext
    apply RealProjectivePlane.injective_proj
    change RealProjectivePlane.proj (Projectivization.mk ℝ _ _) =
      RealProjectivePlane.proj rp2Basepoint
    rw [RealProjectivePlane.proj_mk]
    have h01 : RealProjectivePlane.proj rp2Basepoint 0 1 = 0 := by
      rw [rp2Basepoint, RealProjectivePlane.proj_mk]
      simp [RealProjectivePlane.projMatrix]
    have h02 : RealProjectivePlane.proj rp2Basepoint 0 2 = 0 := by
      rw [rp2Basepoint, RealProjectivePlane.proj_mk]
      simp [RealProjectivePlane.projMatrix]
    dsimp only
    rw [h01, h02]
    simp [rp2Basepoint, RealProjectivePlane.proj_mk]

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

-- Source: TopologyByExample.Spaces.GoodManifoldPart01
section _Consolidated_002

/-!
# Good's manifold and Prüfer-attached spaces (part 1)

Consolidated module combining the initial manifold carrier, long-ray collar, and plane stage
(`GoodManifoldCarrier`, `GoodManifoldCollar`, `GoodManifoldInitial`).

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## The carrier and filtration for Good's surface -/

noncomputable section
open Set Order Topology

namespace TopologyByExample.GoodManifold

/-- The ordinal index used by the combinatorial construction. -/
abbrev Index := OrdinalCombinatorics.OmegaOne

/-- The order identification with the index used by the long ray. -/
def indexEquiv : Index ≃o TopologyByExample.OmegaOne :=
  (Ordinal.ToType.mk.symm.trans (Set.orderIsoOfEq _ _ (by
    show Iio (Ordinal.omega ((0 : ℕ) + 1)) = Iio (Ordinal.omega 1)
    norm_num))).trans TopologyByExample.OmegaOne.mk

/-- The least countable ordinal. -/
def zero : Index := indexEquiv.symm ⊥

/-- The specified zero precedes every index. -/
theorem zero_le (a : Index) : zero ≤ a := by
  simpa only [zero, OrderIso.symm_apply_apply] using
    indexEquiv.symm.monotone (bot_le : ⊥ ≤ indexEquiv a)

/-- The positive indices, which are exactly those receiving attached intervals. -/
abbrev PositiveIndex := {a : Index // zero < a}

/-- Successor in the common ordinal indexing. -/
def next (a : Index) : Index := indexEquiv.symm (Order.succ (indexEquiv a))

/-- Every index is strictly below its successor. -/
theorem lt_next (a : Index) : a < next a := by
  simpa only [next, OrderIso.symm_apply_apply] using
    indexEquiv.symm.strictMono (Order.lt_succ (indexEquiv a))

/-- Strict inequality at the successor is ordinary weak inequality. -/
theorem lt_next_iff (a b : Index) : a < next b ↔ a ≤ b := by
  rw [← indexEquiv.lt_iff_lt, next, OrderIso.apply_symm_apply, Order.lt_succ_iff,
    indexEquiv.le_iff_le]

/-- The long-ray cut at an ordinal. -/
def cut (a : Index) : LongRay := LongRay.ofOmegaOne (indexEquiv a)

/-- The ordinal cuts preserve strict order. -/
theorem strictMono_cut : StrictMono cut := LongRay.strictMono_ofOmegaOne.comp indexEquiv.strictMono

/-- The zeroth cut is the endpoint deleted from the open long ray. -/
theorem cut_zero : cut zero = ⊥ := by
  simp only [cut, zero, OrderIso.apply_symm_apply]
  rfl

/-- A positive ordinal cut lies in the open long ray. -/
def positiveCut (a : PositiveIndex) : OpenLongRay :=
  ⟨cut a.val, by
    change (⊥ : LongRay) < cut a.val
    simpa only [cut_zero] using strictMono_cut a.property⟩

/-- The open long strip. -/
abbrev Strip := OpenLongRay × Ioo (0 : ℝ) 1

/-- The interval attached at each positive index. -/
abbrev Fibre := Ico (0 : ℝ) 1

/-- The eventual carrier, before any surface topology is specified. -/
def Carrier := Strip ⊕ (PositiveIndex × Fibre)

/-- A point of the original strip in the eventual carrier. -/
def stripPoint (p : Strip) : Carrier := Sum.inl p

/-- A point of an attached interval in the eventual carrier. -/
def fibrePoint (a : PositiveIndex) (t : Fibre) : Carrier := Sum.inr (a, t)

/-- The origin of an attached interval. -/
def origin (a : PositiveIndex) : Carrier := fibrePoint a icoZero

/-- Everything strictly before an ordinal cut. -/
def prior (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut a
  | Sum.inr p => p.1.val < a}

/-- The old part of a successor attachment, including its new strip band. -/
def old (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut (next a)
  | Sum.inr p => p.1.val < a}

/-- A completed stage, up to and including the interval indexed by its cut. -/
def stage (a : Index) : Set Carrier := {p | match (show Strip ⊕ (PositiveIndex × Fibre) from p) with
  | Sum.inl p => p.1.val < cut (next a)
  | Sum.inr p => p.1.val ≤ a}

/-- The old part is contained in the completed stage. -/
theorem old_subset_stage (a : Index) : old a ⊆ stage a := by
  intro p hp
  cases p with
  | inl p => exact hp
  | inr p => exact le_of_lt (show p.1.val < a from hp)

/-- Earlier stages lie in later old parts. -/
theorem stage_subset_old {a b : Index} (h : a < b) : stage a ⊆ old b := by
  intro p hp
  cases p with
  | inl p =>
    exact lt_of_lt_of_le hp (strictMono_cut.monotone (by
      apply indexEquiv.le_iff_le.1
      simp only [next, OrderIso.apply_symm_apply]
      exact Order.succ_le_succ (indexEquiv.monotone h.le)))
  | inr p => exact lt_of_le_of_lt hp h

/-- The completed stages increase. -/
theorem monotone_stage : Monotone stage := by
  intro a b hab
  rcases hab.eq_or_lt with rfl | hab
  · exact subset_rfl
  · exact (stage_subset_old hab).trans (old_subset_stage b)

/-- Every strip point and every attached point belongs to a stage. -/
theorem cover_stage : ⋃ a, stage a = univ := by
  apply eq_univ_of_forall
  intro p
  cases p with
  | inl p =>
    let a := indexEquiv.symm (ofLex p.1.val).1
    refine mem_iUnion.2 ⟨a, ?_⟩
    change p.1.val < LongRay.ofOmegaOne (indexEquiv (next a))
    simpa only [next, a, OrderIso.apply_symm_apply, LongRay.ofOmegaOne] using
      LongRay.lt_toLex_succ p.1.val
  | inr p => exact mem_iUnion.2 ⟨p.1.val, (show p.1.val ≤ p.1.val from le_rfl)⟩

/-- The inserted interval is precisely what a positive attachment adds. -/
theorem stage_diff_old (a : PositiveIndex) :
    stage a.val \ old a.val = range (fibrePoint a) := by
  ext p
  cases p with
  | inl p =>
    change (p.1.val < cut (next a.val) ∧ ¬p.1.val < cut (next a.val)) ↔
      ∃ t, Sum.inr (a, t) = Sum.inl p
    simp
  | inr p =>
    change (p.1.val ≤ a.val ∧ ¬p.1.val < a.val) ↔ ∃ t, Sum.inr (a, t) = Sum.inr p
    simp only [Sum.inr.injEq]
    constructor
    · rintro ⟨hle, hnlt⟩
      have he : p.1 = a := Subtype.ext (le_antisymm hle (le_of_not_gt hnlt))
      exact ⟨p.2, Prod.ext he.symm rfl⟩
    · rintro ⟨t, he⟩
      have ha : a = p.1 := congrArg Prod.fst he
      rw [← ha]
      exact ⟨le_rfl, lt_irrefl _⟩

/-- There is no attached interval in the zero stage. -/
theorem not_fibre_mem_stage_zero (a : PositiveIndex) (t : Fibre) :
    fibrePoint a t ∉ stage zero := not_le_of_gt a.property

/-- Collapse each attached interval to height one at its ordinal cut. -/
def blowdown (p : Carrier) : LongRay × Ioc (0 : ℝ) 1 :=
  match p with
  | Sum.inl p => (p.1.val, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
  | Sum.inr p => (cut p.1.val, ⟨1, zero_lt_one, le_rfl⟩)

/-- The long coordinate of a strip point or attached interval. -/
def longitude (p : Carrier) : LongRay := (blowdown p).1

/-- The height is one along every attached interval. -/
def height (p : Carrier) : ℝ := (blowdown p).2.val

/-- The fixed completed stage is a strict longitude cut. -/
theorem stage_eq_longitude (a : Index) :
    stage a = {p : Carrier | longitude p < cut (next a)} := by
  ext p
  cases p with
  | inl p => rfl
  | inr p =>
    change p.1.val ≤ a ↔ cut p.1.val < cut (next a)
    rw [strictMono_cut.lt_iff_lt, lt_next_iff]

/-- A closed longitude cut fits inside a completed stage. -/
theorem longitude_le_subset_stage (a : Index) :
    {p : Carrier | longitude p ≤ cut a} ⊆ stage a := by
  rw [stage_eq_longitude]
  exact fun _ hp ↦ hp.trans_lt (strictMono_cut (lt_next a))

/-- Points below height one are exactly points of the original strip. -/
theorem height_lt_one_iff (p : Carrier) : height p < 1 ↔ p ∈ range stripPoint := by
  cases p with
  | inl p => exact ⟨fun _ ↦ ⟨p, rfl⟩, fun _ ↦ p.2.property.2⟩
  | inr p =>
    change (1 : ℝ) < 1 ↔ ∃ q, Sum.inl q = Sum.inr p
    simp

end TopologyByExample.GoodManifold
end

/-! ## Stretching a bounded long-ray collar -/

noncomputable section
open Set Order Topology

namespace TopologyByExample.GoodManifold

/-- Closed bounded long-ray intervals of positive length have the same order type. -/
theorem nonempty_orderIso_longRay_Icc {c b d : LongRay} (hcb : c < b) (hcd : c < d) :
    Nonempty (Icc c b ≃o Icc c d) := by
  have interval (v : LongRay) (hcv : c < v) : Nonempty (Icc c v ≃o Icc (0 : ℝ) 1) := by
    let a := Order.succ (ofLex v).1
    apply nonempty_orderIso_Icc_of_countable_dense hcv (LongRay.countable_denseSet a)
    intro x y _ hxy hyv
    apply LongRay.exists_mem_denseSet hxy
    exact hyv.trans (LongRay.lt_toLex_succ v).le
  obtain ⟨e⟩ := interval b hcb
  obtain ⟨f⟩ := interval d hcd
  exact ⟨e.trans f.symm⟩

/-- An isomorphism of closed intervals preserves their common left endpoint. -/
theorem intervalIso_left {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨c, le_rfl, hcb⟩).val = c := by
  apply le_antisymm
  · have h := e.monotone (show (⟨c, le_rfl, hcb⟩ : Icc c b) ≤ e.symm ⟨c, le_rfl, hcd⟩
      from (e.symm _).property.1)
    change (e ⟨c, le_rfl, hcb⟩).val ≤ (e (e.symm ⟨c, le_rfl, hcd⟩)).val at h
    simpa only [OrderIso.apply_symm_apply] using h
  · exact (e _).property.1

/-- An isomorphism of closed intervals preserves their right endpoints. -/
theorem intervalIso_right {c b d : LongRay} (hcb : c ≤ b) (hcd : c ≤ d)
    (e : Icc c b ≃o Icc c d) : (e ⟨b, hcb, le_rfl⟩).val = d := by
  apply le_antisymm
  · exact (e _).property.2
  · have h := e.monotone (show e.symm ⟨d, hcd, le_rfl⟩ ≤ (⟨b, hcb, le_rfl⟩ : Icc c b)
      from (e.symm _).property.2)
    change (e (e.symm ⟨d, hcd, le_rfl⟩)).val ≤ (e ⟨b, hcb, le_rfl⟩).val at h
    simpa only [OrderIso.apply_symm_apply] using h

/-- Extend a closed terminal-interval isomorphism by the identity below its left endpoint. -/
def collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) : Ioo (⊥ : LongRay) d :=
  if h : p.val ≤ c then ⟨p.val, p.property.1, h.trans_lt hcd⟩ else
    ⟨e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩,
      hc.trans_le (e _).property.1, by
        have ht := e.strictMono (show (⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩ : Icc c b) <
          ⟨b, hcb.le, le_rfl⟩ from p.property.2)
        change (e ⟨p.val, (lt_of_not_ge h).le, p.property.2.le⟩).val <
          (e ⟨b, hcb.le, le_rfl⟩).val at ht
        simpa only [intervalIso_right hcb.le hcd.le e] using ht⟩

/-- The collar map fixes all points below the chosen collar. -/
theorem collarMap_of_le {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : p.val ≤ c) :
    (collarMap hc hcb hcd e p).val = p.val := by simp [collarMap, hp]

/-- A point strictly inside the changed collar stays strictly above its left endpoint. -/
theorem collarMap_gt {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) (p : Ioo (⊥ : LongRay) b) (hp : c < p.val) :
    c < (collarMap hc hcb hcd e p).val := by
  simp only [collarMap, not_le.mpr hp, dite_false]
  have h := e.strictMono (show (⟨c, le_rfl, hcb.le⟩ : Icc c b) <
    ⟨p.val, hp.le, p.property.2.le⟩ from hp)
  change (e ⟨c, le_rfl, hcb.le⟩).val < (e ⟨p.val, hp.le, p.property.2.le⟩).val at h
  simpa only [intervalIso_left hcb.le hcd.le e] using h

/-- The extended map is strictly increasing across the unchanged and changed pieces. -/
theorem strictMono_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : StrictMono (collarMap hc hcb hcd e) := by
  intro p q hpq
  change (collarMap hc hcb hcd e p).val < (collarMap hc hcb hcd e q).val
  by_cases hp : p.val ≤ c
  · rw [collarMap_of_le hc hcb hcd e p hp]
    by_cases hq : q.val ≤ c
    · rw [collarMap_of_le hc hcb hcd e q hq]
      exact hpq
    · exact hp.trans_lt (collarMap_gt hc hcb hcd e q (lt_of_not_ge hq))
  · have hq : ¬q.val ≤ c := not_le.mpr ((lt_of_not_ge hp).trans hpq)
    simp only [collarMap, hp, hq, dite_false]
    exact e.strictMono hpq

/-- The collar map reaches the entire enlarged open initial interval. -/
theorem surjective_collarMap {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Function.Surjective (collarMap hc hcb hcd e) := by
  intro q
  by_cases hq : q.val ≤ c
  · refine ⟨⟨q.val, q.property.1, hq.trans_lt hcb⟩, ?_⟩
    apply Subtype.ext
    exact collarMap_of_le hc hcb hcd e _ hq
  · let r : Icc c b := e.symm ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩
    have hcr : c < r.val := by
      have h := e.symm.strictMono (show (⟨c, le_rfl, hcd.le⟩ : Icc c d) <
        ⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ from lt_of_not_ge hq)
      change (e.symm ⟨c, le_rfl, hcd.le⟩).val < r.val at h
      simpa only [intervalIso_left hcd.le hcb.le e.symm] using h
    have hrb : r.val < b := by
      have h := e.symm.strictMono (show (⟨q.val, (lt_of_not_ge hq).le, q.property.2.le⟩ :
        Icc c d) < ⟨d, hcd.le, le_rfl⟩ from q.property.2)
      change r.val < (e.symm ⟨d, hcd.le, le_rfl⟩).val at h
      simpa only [intervalIso_right hcd.le hcb.le e.symm] using h
    refine ⟨⟨r.val, hc.trans hcr, hrb⟩, ?_⟩
    apply Subtype.ext
    simp only [collarMap, not_le.mpr hcr, dite_false]
    exact congrArg Subtype.val (e.apply_symm_apply _)

/-- The collar stretch as an order isomorphism of open initial intervals. -/
def collarOrderIso {c b d : LongRay} (hc : ⊥ < c) (hcb : c < b) (hcd : c < d)
    (e : Icc c b ≃o Icc c d) : Ioo (⊥ : LongRay) b ≃o Ioo (⊥ : LongRay) d :=
  StrictMono.orderIsoOfSurjective (collarMap hc hcb hcd e)
    (strictMono_collarMap hc hcb hcd e) (surjective_collarMap hc hcb hcd e)

end TopologyByExample.GoodManifold
end

/-! ## The actual initial plane stage -/

noncomputable section
open Set Order Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.GoodManifold

/-- The horizontal interval of the zero stage. -/
abbrev InitialHorizontal := Ioo (⊥ : LongRay) (cut (next zero))

/-- The upper cut of the zero stage is the first successor ordinal. -/
theorem cut_next_zero : cut (next zero) = toLex (Order.succ (⊥ : TopologyByExample.OmegaOne),
    icoZero) := by
  simp only [cut, next, zero, OrderIso.apply_symm_apply, LongRay.ofOmegaOne]

/-- The usual unit interval inserted horizontally into the first long-ray band. -/
def initialHorizontalMap (t : Ioo (0 : ℝ) 1) : InitialHorizontal :=
  ⟨toLex (⊥, ⟨t.val, t.property.1.le, t.property.2⟩),
    toLex_lt_toLex.2 (Or.inr ⟨rfl, t.property.1⟩), by
      rw [cut_next_zero]
      exact toLex_lt_toLex.2 (Or.inl (Order.lt_succ _))⟩

/-- The horizontal insertion is strictly increasing. -/
theorem strictMono_initialHorizontalMap : StrictMono initialHorizontalMap := by
  intro s t hst
  exact toLex_lt_toLex.2 (Or.inr ⟨rfl, hst⟩)

/-- Every point in the first long-ray band has zeroth ordinal coordinate. -/
theorem initialHorizontal_first (p : InitialHorizontal) : (ofLex p.val).1 = ⊥ := by
  have hp : p.val < toLex (Order.succ (⊥ : TopologyByExample.OmegaOne), icoZero) := by
    simpa only [cut_next_zero] using p.property.2
  obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
  rw [← he] at hp ⊢
  rcases toLex_lt_toLex.1 hp with ha | ⟨_, ht⟩
  · exact le_antisymm (Order.lt_succ_iff.1 ha) bot_le
  · exact (not_lt_of_ge (icoZero_le t) ht).elim

/-- The first long-ray band is order-isomorphic to the open unit interval. -/
def initialHorizontalIso : Ioo (0 : ℝ) 1 ≃o InitialHorizontal :=
  StrictMono.orderIsoOfSurjective initialHorizontalMap strictMono_initialHorizontalMap (by
    intro p
    have hp0 : 0 < ((ofLex p.val).2 : ℝ) := by
      have hp := p.property.1
      obtain ⟨⟨a, t⟩, he⟩ := toLex.surjective p.val
      have ha : a = ⊥ := by simpa only [← he, ofLex_toLex] using initialHorizontal_first p
      rw [← he, ha] at hp ⊢
      rcases toLex_lt_toLex.1 hp with h | ⟨_, h⟩
      · exact (lt_irrefl _ h).elim
      · exact h
    refine ⟨⟨((ofLex p.val).2 : ℝ), hp0, (ofLex p.val).2.property.2⟩, ?_⟩
    apply Subtype.ext
    apply ofLex.injective
    apply Prod.ext
    · exact (initialHorizontal_first p).symm
    · exact Subtype.ext rfl)

/-- The open unit interval identified with the real line. -/
def openUnitHomeomorph : Ioo (0 : ℝ) 1 ≃ₜ ℝ :=
  SeparatedRealSubsets.intervalReal 0 1 zero_lt_one

/-- The initial carrier with its explicitly specified topology. -/
def InitialStage := stage zero

/-- The initial carrier is exactly the product of its two open intervals. -/
def initialStageEquiv : InitialStage ≃ (InitialHorizontal × Ioo (0 : ℝ) 1) where
  toFun p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => exact (⟨p.1.val, p.1.property, hp⟩, p.2)
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  invFun p := ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩
  left_inv p := by
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p => rfl
    | inr p => exact (not_le_of_gt p.1.property hp).elim
  right_inv p := rfl

instance : TopologicalSpace InitialStage :=
  TopologicalSpace.induced initialStageEquiv inferInstance

/-- The actual plane chart for the zero stage. -/
def initialChart : InitialStage ≃ₜ (ℝ × ℝ) :=
  (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).trans
    ((initialHorizontalIso.symm.toHomeomorph.trans openUnitHomeomorph).prodCongr openUnitHomeomorph)

/-- The horizontal first band as an open subspace of the open long ray. -/
def initialHorizontalInRay (p : InitialHorizontal) : OpenLongRay :=
  ⟨p.val, p.property.1⟩

/-- The initial horizontal topology is the existing long-ray topology. -/
theorem isOpenEmbedding_initialHorizontalInRay : IsOpenEmbedding initialHorizontalInRay :=
  IsOpenEmbedding.of_comp _ isOpen_Ioi.isOpenEmbedding_subtypeVal
    (show IsOpenEmbedding (Subtype.val : InitialHorizontal → LongRay) from
      isOpen_Ioo.isOpenEmbedding_subtypeVal)

/-- The initial stage's inclusion in the original strip. -/
def initialToStrip (p : InitialStage) : Strip :=
  (initialHorizontalInRay (initialStageEquiv p).1, (initialStageEquiv p).2)

/-- The specified initial topology agrees with the original open strip. -/
theorem isOpenEmbedding_initialToStrip : IsOpenEmbedding initialToStrip :=
  (isOpenEmbedding_initialHorizontalInRay.prodMap IsOpenEmbedding.id).comp
    (initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩).isOpenEmbedding

/-- The initial strip inclusion is the identity on the original carrier. -/
theorem stripPoint_initialToStrip (p : InitialStage) : stripPoint (initialToStrip p) = p.val := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => rfl
  | inr p => exact (not_le_of_gt p.1.property hp).elim

/-- The collapse map is continuous on the explicitly constructed initial stage. -/
theorem continuous_initialBlowdown : Continuous (fun p : InitialStage ↦ blowdown p.val) := by
  let f : Strip → LongRay × Ioc (0 : ℝ) 1 := fun p ↦
    (p.1.val, ⟨p.2.val, p.2.property.1, p.2.property.2.le⟩)
  have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).prodMk
    ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  convert hf.comp isOpenEmbedding_initialToStrip.continuous using 1
  funext p
  rw [← stripPoint_initialToStrip p]
  rfl

end TopologyByExample.GoodManifold
end

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.GoodManifoldPart02
section _Consolidated_003

/-!
# Good's manifold and Prüfer-attached spaces (part 2)

Consolidated module combining the following components:
- `GoodManifoldNormalSupport`: Closed normal neighbourhoods and separation
- `GoodManifoldOld`: Gluing the old part from earlier stages and the original strip
- `GoodManifoldOldPlane`: Plane charts on old stages
- `GoodManifoldOldControl`: Retained controls in the glued old stage
- `GoodManifoldOldRay`: The central ray in an old stage
- `GoodManifoldOriginProfile`: The origin-topology interface for simultaneous geometric choices
- `GoodManifoldPositive`: Removing the isolated zero from Good's ordinal space
- `GoodManifoldOriginObstructions`: Ordinal obstructions for flexible origin topologies
- `GoodManifoldFibreControl`: Compact fibre tails and club guessing

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Closed normal neighbourhoods and separation -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

variable {X : Type*} [TopologicalSpace X]

/-- A finite union of closed normal subspaces is normal. -/
theorem normalSpace_closed_union {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    [NormalSpace A] [NormalSpace B] : NormalSpace (A ∪ B : Set X) := by
  let f : A ⊕ B → X := Sum.elim Subtype.val Subtype.val
  have hfc : Continuous f := continuous_subtypeVal.sumElim continuous_subtypeVal
  have hfclosed : IsClosedMap f :=
    hA.isClosedMap_subtypeVal.sumElim hB.isClosedMap_subtypeVal
  have hfmem (p : A ⊕ B) : f p ∈ A ∪ B := by
    cases p with
    | inl p => exact Or.inl p.property
    | inr p => exact Or.inr p.property
  let g : A ⊕ B → (A ∪ B : Set X) := fun p ↦ ⟨f p, hfmem p⟩
  apply normalSpace_of_closed_continuous_surjective (f := g) (hfc.subtype_mk hfmem)
  · intro C hC
    have he : g '' C = Subtype.val ⁻¹' (f '' C) := by
      ext p
      constructor
      · rintro ⟨q, hq, rfl⟩
        exact ⟨q, hq, rfl⟩
      · rintro ⟨q, hq, hqp⟩
        exact ⟨q, hq, Subtype.ext hqp⟩
    rw [he]
    exact (hfclosed C hC).preimage continuous_subtypeVal
  · rintro ⟨x, hx | hx⟩
    · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
    · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩

/-- A closed normal neighbourhood suffices to separate a closed set globally. -/
theorem separatedNhds_of_closed_normal_neighbourhood {A B H : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B)
    (hH : IsClosed H) [NormalSpace H] (hAH : A ⊆ interior H) : SeparatedNhds A B := by
  let C : Set H := Subtype.val ⁻¹' A
  let O : Set H := Subtype.val ⁻¹' (interior H ∩ Bᶜ)
  have hC : IsClosed C := hA.preimage continuous_subtypeVal
  have hO : IsOpen O := (isOpen_interior.inter hB.isOpen_compl).preimage continuous_subtypeVal
  have hCO : C ⊆ O := fun x hx ↦ ⟨hAH hx, fun hb ↦ disjoint_left.1 hAB hx hb⟩
  obtain ⟨U, hU, hCU, hUO⟩ := normal_exists_closure_subset hC hO hCO
  obtain ⟨V, hV, rfl⟩ := IsInducing.subtypeVal.isOpen_iff.1 hU
  let F : Set X := Subtype.val '' closure (Subtype.val ⁻¹' V : Set H)
  have hF : IsClosed F := hH.isClosedMap_subtypeVal _ isClosed_closure
  refine ⟨V ∩ interior H, Fᶜ, hV.inter isOpen_interior, hF.isOpen_compl, ?_, ?_, ?_⟩
  · intro x hx
    exact ⟨hCU (a := ⟨x, interior_subset (hAH hx)⟩) hx, hAH hx⟩
  · intro x hx
    rintro ⟨y, hy, rfl⟩
    exact (hUO hy).2 hx
  · apply disjoint_left.2
    intro x hx hxn
    exact hxn ⟨⟨x, interior_subset hx.2⟩, subset_closure hx.1, rfl⟩

/-- For each disjoint closed pair it is enough that one member have a closed normal
neighbourhood. The choice may depend on the pair. -/
theorem normalSpace_of_closed_normal_neighbourhoods
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      (∃ H : Set X, IsClosed H ∧ NormalSpace H ∧ A ⊆ interior H) ∨
      (∃ H : Set X, IsClosed H ∧ NormalSpace H ∧ B ⊆ interior H)) : NormalSpace X := by
  constructor
  intro A B hA hB hAB
  rcases h A B hA hB hAB with ⟨H, hH, hN, hAH⟩ | ⟨H, hH, hN, hBH⟩
  · let := hN
    exact separatedNhds_of_closed_normal_neighbourhood hA hB hAB hH hAH
  · let := hN
    exact (separatedNhds_of_closed_normal_neighbourhood hB hA hAB.symm hH hBH).symm

end TopologyByExample.GoodManifold
end

/-! ## Gluing the old part from earlier stages and the original strip -/

noncomputable section
open Set Order Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

/-- Successor preserves the ordinal order. -/
theorem monotone_next : Monotone next := by
  intro a b hab
  apply indexEquiv.le_iff_le.1
  simp only [next, OrderIso.apply_symm_apply]
  exact Order.succ_le_succ (indexEquiv.monotone hab)

/-- The standard strip up to the right endpoint of a completed stage. -/
abbrev BoundedStrip (a : Index) := Ioo (⊥ : LongRay) (cut (next a)) × Ioo (0 : ℝ) 1

/-- The bounded strip as a subset of the completed stage carrier. -/
def boundedStripPoint (a : Index) (p : BoundedStrip a) : stage a :=
  ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩

/-- Inclusion of standard bounded strips. -/
def boundedStripTransition {a b : Index} (h : a ≤ b) (p : BoundedStrip a) : BoundedStrip b :=
  (⟨p.1.val, p.1.property.1,
    p.1.property.2.trans_le (strictMono_cut.monotone (monotone_next h))⟩, p.2)

/-- Bounded strip inclusions are open embeddings in their standard topologies. -/
theorem isOpenEmbedding_boundedStripTransition {a b : Index} (h : a ≤ b) :
    IsOpenEmbedding (boundedStripTransition h) := by
  have hsub : Ioo (⊥ : LongRay) (cut (next a)) ⊆ Ioo (⊥ : LongRay) (cut (next b)) :=
    fun _ hp ↦ ⟨hp.1, hp.2.trans_le (strictMono_cut.monotone (monotone_next h))⟩
  exact (IsOpenEmbedding.inclusion hsub (isOpen_Ioo.preimage continuous_subtypeVal)).prodMap
    IsOpenEmbedding.id

/-- The already constructed stage topologies needed to form a new old part. -/
structure EarlierStages (a : Index) where
  /-- Earlier completed-stage topologies. -/
  topology : ∀ b : Iio a, TopologicalSpace (stage b.val)
  /-- Each earlier stage already has a plane chart. -/
  chart : ∀ b : Iio a, @Homeomorph (stage b.val) (ℝ × ℝ) (topology b) inferInstance
  /-- Earlier completed stages remain open in later ones. -/
  openEmbedding : ∀ b c : Iio a, ∀ h : b ≤ c,
    @IsOpenEmbedding (stage b.val) (stage c.val) (topology b) (topology c)
      (fun p ↦ ⟨p.val, monotone_stage h p.property⟩)
  /-- Each completed stage retains the native strip as an open subspace. -/
  stripEmbedding : ∀ b : Iio a,
    @IsOpenEmbedding (BoundedStrip b.val) (stage b.val) inferInstance (topology b)
      (boundedStripPoint b.val)
  /-- The longitude remains continuous in every earlier stage. -/
  longitudeContinuous : ∀ b : Iio a,
    @Continuous (stage b.val) LongRay (topology b) inferInstance (fun p ↦ longitude p.val)

namespace EarlierStages

variable {a : Index} (D : EarlierStages a)

/-- An earlier stage carrying its constructed topology. -/
def Stage (_D : EarlierStages a) (b : Iio a) := stage b.val

instance (b : Iio a) : TopologicalSpace (D.Stage b) := D.topology b

/-- The native strip in an earlier topological stage. -/
def strip (b : Iio a) (p : BoundedStrip b.val) : D.Stage b := boundedStripPoint b.val p

/-- The retained native-strip map is an open embedding. -/
theorem isOpenEmbedding_strip (b : Iio a) : IsOpenEmbedding (D.strip b) := D.stripEmbedding b

/-- The inclusion between two earlier topological stages. -/
def transition {b c : Iio a} (h : b ≤ c) (p : D.Stage b) : D.Stage c :=
  ⟨p.val, monotone_stage h p.property⟩

/-- Earlier-stage transition maps retain their open-embedding property. -/
theorem isOpenEmbedding_transition {b c : Iio a} (h : b ≤ c) :
    IsOpenEmbedding (D.transition h) := D.openEmbedding b c h

/-- The new old part, whose topology will be generated by the constructed pieces. -/
def Old (_D : EarlierStages a) := old a

/-- A standard strip piece or one earlier constructed stage. -/
abbrev Part : Option (Iio a) → Type
  | none => BoundedStrip a
  | some b => D.Stage b

instance (i : Option (Iio a)) : TopologicalSpace (D.Part i) := by
  cases i <;> dsimp [Part] <;> infer_instance

/-- Inclusion of each generating piece into the old carrier. -/
def piece : (i : Option (Iio a)) → D.Part i → D.Old
  | none, p => ⟨stripPoint (⟨p.1.val, p.1.property.1⟩, p.2), p.1.property.2⟩
  | some b, p => ⟨p.val, stage_subset_old b.property p.property⟩

/-- The old topology is generated by all earlier stages and its standard strip. -/
instance : TopologicalSpace D.Old :=
  ⨆ i, TopologicalSpace.coinduced (D.piece i) inferInstance

/-- Openness in the glued old part is detected on its actual pieces. -/
theorem isOpen_old_iff (U : Set D.Old) :
    IsOpen U ↔ ∀ i, IsOpen (D.piece i ⁻¹' U) := by
  rw [isOpen_iSup_iff]
  rfl

/-- Each generating piece maps continuously into the old part. -/
theorem continuous_piece (i : Option (Iio a)) : Continuous (D.piece i) := by
  constructor
  intro U hU
  exact (D.isOpen_old_iff U).1 hU i

/-- The generating maps are injective on their concrete carriers. -/
theorem injective_piece (i : Option (Iio a)) : Function.Injective (D.piece i) := by
  cases i with
  | none =>
    intro p q hpq
    have he := Sum.inl.inj (congrArg Subtype.val hpq)
    exact Prod.ext (Subtype.ext (congrArg (fun p : Strip ↦ p.1.val) he))
      (congrArg (fun p : Strip ↦ p.2) he)
  | some b => exact fun _ _ h ↦ Subtype.ext (congrArg (fun p : D.Old ↦ p.val) h)

/-- Intersecting a strip image with an earlier stage is a native-strip image. -/
theorem stage_preimage_strip_image (b : Iio a) (U : Set (BoundedStrip a)) :
    D.piece (some b) ⁻¹' (D.piece none '' U) =
      D.strip b '' (boundedStripTransition b.property.le ⁻¹' U) := by
  ext p
  constructor
  · rintro ⟨q, hq, he⟩
    have he' : stripPoint (⟨q.1.val, q.1.property.1⟩, q.2) = p.val := congrArg Subtype.val he
    have hqbound : q.1.val < cut (next b.val) := by
      have h := p.property
      rw [← he'] at h
      exact h
    refine ⟨(⟨q.1.val, q.1.property.1, hqbound⟩, q.2), hq, ?_⟩
    exact Subtype.ext he'
  · rintro ⟨q, hq, rfl⟩
    exact ⟨boundedStripTransition b.property.le q, hq, rfl⟩

/-- Intersecting an earlier-stage image with the strip is the corresponding strip trace. -/
theorem strip_preimage_stage_image (b : Iio a) (U : Set (D.Stage b)) :
    D.piece none ⁻¹' (D.piece (some b) '' U) =
      boundedStripTransition b.property.le '' (D.strip b ⁻¹' U) := by
  ext p
  constructor
  · rintro ⟨q, hq, he⟩
    have he' : q.val = stripPoint (⟨p.1.val, p.1.property.1⟩, p.2) := congrArg Subtype.val he
    have hpbound : p.1.val < cut (next b.val) := by
      have h := q.property
      rw [he'] at h
      exact h
    let r : BoundedStrip b.val := (⟨p.1.val, p.1.property.1, hpbound⟩, p.2)
    have hr : D.strip b r = q := Subtype.ext he'.symm
    refine ⟨r, ?_, rfl⟩
    change D.strip b r ∈ U
    rwa [hr]
  · rintro ⟨q, hq, rfl⟩
    exact ⟨D.strip b q, hq, rfl⟩

/-- Every piece sends open sets to open sets in the glued old topology. -/
theorem isOpenMap_piece (i : Option (Iio a)) : IsOpenMap (D.piece i) := by
  intro U hU
  rw [D.isOpen_old_iff]
  intro j
  cases i with
  | none =>
    cases j with
    | none => simpa only [(D.injective_piece none).preimage_image] using hU
    | some b =>
      rw [D.stage_preimage_strip_image]
      exact (D.isOpenEmbedding_strip b).isOpenMap _
        (hU.preimage (isOpenEmbedding_boundedStripTransition b.property.le).continuous)
  | some b =>
    cases j with
    | none =>
      rw [D.strip_preimage_stage_image]
      exact (isOpenEmbedding_boundedStripTransition b.property.le).isOpenMap _
        (hU.preimage (D.isOpenEmbedding_strip b).continuous)
    | some c =>
      rcases le_total b c with h | h
      · have he : D.piece (some c) ⁻¹' (D.piece (some b) '' U) =
            D.transition h '' U := by
          ext p
          constructor
          · rintro ⟨q, hq, he⟩
            exact ⟨q, hq, Subtype.ext (congrArg (fun p : D.Old ↦ p.val) he)⟩
          · rintro ⟨q, hq, rfl⟩
            exact ⟨q, hq, rfl⟩
        rw [he]
        exact (D.isOpenEmbedding_transition h).isOpenMap U hU
      · have he : D.piece (some c) ⁻¹' (D.piece (some b) '' U) =
            D.transition h ⁻¹' U := by
          ext p
          constructor
          · rintro ⟨q, hq, he⟩
            have hq' : q = D.transition h p :=
              Subtype.ext (congrArg (fun p : D.Old ↦ p.val) he)
            change D.transition h p ∈ U
            rwa [← hq']
          · intro hp
            exact ⟨⟨p.val, monotone_stage h p.property⟩, hp, rfl⟩
        rw [he]
        exact hU.preimage (D.isOpenEmbedding_transition h).continuous

/-- Earlier stages and the native strip retain precisely their topologies and are open. -/
theorem isOpenEmbedding_piece (i : Option (Iio a)) : IsOpenEmbedding (D.piece i) :=
  .of_continuous_injective_isOpenMap (D.continuous_piece i) (D.injective_piece i)
    (D.isOpenMap_piece i)

/-- Every old point lies in the native strip or an already constructed stage. -/
theorem exists_piece (p : D.Old) : ∃ i, ∃ q : D.Part i, D.piece i q = p := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => exact ⟨none, (⟨p.1.val, p.1.property, hp⟩, p.2), rfl⟩
  | inr p =>
    exact ⟨some ⟨p.1.val, hp⟩,
      ⟨fibrePoint p.1 p.2, (show p.1.val ≤ p.1.val from le_rfl)⟩, rfl⟩

/-- A map from the glued old part is continuous exactly when its piece maps are. -/
theorem continuous_old_iff {Y : Type*} [TopologicalSpace Y] (f : D.Old → Y) :
    Continuous f ↔ ∀ i, Continuous (f ∘ D.piece i) := by
  constructor
  · intro h i
    exact h.comp (D.continuous_piece i)
  · intro h
    constructor
    intro U hU
    rw [D.isOpen_old_iff]
    exact fun i ↦ hU.preimage (h i)

/-- The retained longitude maps glue to a continuous old-stage longitude. -/
theorem continuous_longitude : Continuous (fun p : D.Old ↦ longitude p.val) := by
  rw [D.continuous_old_iff]
  intro i
  cases i with
  | none => exact continuous_subtypeVal.comp continuous_fst
  | some b => exact D.longitudeContinuous b

end EarlierStages

end TopologyByExample.GoodManifold
end

/-! ## Plane charts on old stages -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.EarlierStages

variable {a : Index} (D : EarlierStages a) (b : Iio a)

/-- Extend a strip homeomorphism by keeping every earlier attached point fixed. -/
def expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) : D.Stage b → D.Old
  | ⟨Sum.inl p, hp⟩ => D.piece none (e (⟨p.1.val, p.1.property, hp⟩, p.2))
  | ⟨Sum.inr p, hp⟩ => D.piece (some b) ⟨Sum.inr p, hp⟩

/-- On the standard strip the expansion is precisely the prescribed chart. -/
theorem expand_strip (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (p : BoundedStrip b.val) :
    D.expand b e (D.strip b p) = D.piece none (e p) := rfl

/-- A strip chart fixed below a collar makes the expansion fixed there as well. -/
theorem expand_eq_of_longitude_le (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) (p : D.Stage b) (hp : longitude p.val ≤ c) :
    D.expand b e p = D.piece (some b) p := by
  obtain ⟨p, hpstage⟩ := p
  cases p with
  | inl p =>
    obtain ⟨hx, hy⟩ := he (⟨p.1.val, p.1.property, hpstage⟩, p.2) hp
    exact Subtype.ext (congrArg stripPoint (Prod.ext (Subtype.ext hx) hy))
  | inr p => rfl

/-- Expansion remains injective because its strip map is a homeomorphism. -/
theorem injective_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) :
    Function.Injective (D.expand b e) := by
  rintro ⟨p, hp⟩ ⟨q, hq⟩ he
  cases p with
  | inl p =>
    cases q with
    | inl q =>
      have h := Sum.inl.inj (congrArg (fun p : D.Old ↦ p.val) he)
      have hcoord : e (⟨p.1.val, p.1.property, hp⟩, p.2) =
          e (⟨q.1.val, q.1.property, hq⟩, q.2) :=
        Prod.ext (Subtype.ext (congrArg (fun p : Strip ↦ p.1.val) h))
          (congrArg (fun p : Strip ↦ p.2) h)
      have hcoord' := e.injective hcoord
      exact Subtype.ext (congrArg stripPoint
        (Prod.ext (Subtype.ext (congrArg (fun p : BoundedStrip b.val ↦ p.1.val) hcoord'))
          (congrArg (fun p : BoundedStrip b.val ↦ p.2) hcoord')))
    | inr q =>
      have h := congrArg (fun p : D.Old ↦ p.val) he
      change Sum.inl _ = Sum.inr _ at h
      cases h
  | inr p =>
    cases q with
    | inl q =>
      have h := congrArg (fun p : D.Old ↦ p.val) he
      change Sum.inr _ = Sum.inl _ at h
      cases h
    | inr q => exact Subtype.ext (congrArg (fun p : D.Old ↦ p.val) he)

/-- Every point lies in the strip or strictly before any collar beyond its last fibre. -/
theorem strip_or_longitude_lt (c : LongRay) (hc : cut b.val < c) (p : D.Stage b) :
    (∃ q : BoundedStrip b.val, D.strip b q = p) ∨ longitude p.val < c := by
  obtain ⟨p, hp⟩ := p
  cases p with
  | inl p => exact Or.inl ⟨(⟨p.1.val, p.1.property, hp⟩, p.2), rfl⟩
  | inr p => exact Or.inr ((strictMono_cut.monotone hp).trans_lt hc)

/-- A collar-fixed strip chart defines a continuous expansion of the whole stage. -/
theorem continuous_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : Continuous (D.expand b e) := by
  rw [continuous_iff_continuousAt]
  intro p
  rcases D.strip_or_longitude_lt b c hc p with ⟨q, rfl⟩ | hp
  · apply (D.isOpenEmbedding_strip b).continuousAt_iff.1
    exact ((D.continuous_piece none).comp e.continuous).continuousAt
  · have hopen : IsOpen {q : D.Stage b | longitude q.val < c} :=
      isOpen_lt (D.longitudeContinuous b) continuous_const
    apply (D.continuous_piece (some b)).continuousAt.congr
    filter_upwards [hopen.mem_nhds hp] with q hq
    exact (D.expand_eq_of_longitude_le b e c he q hq.le).symm

/-- A collar-fixed expansion is open, using the same two open pieces. -/
theorem isOpenMap_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : IsOpenMap (D.expand b e) := by
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  rintro y ⟨p, hp, rfl⟩
  rcases D.strip_or_longitude_lt b c hc p with ⟨q, rfl⟩ | hpcl
  · let V := D.strip b ⁻¹' U
    refine ⟨D.piece none '' (e '' V), ?_,
      (D.isOpenEmbedding_piece none).isOpenMap _
        (e.isOpenMap V (hU.preimage (D.isOpenEmbedding_strip b).continuous)), ?_⟩
    · rintro _ ⟨_, ⟨r, hr, rfl⟩, rfl⟩
      exact ⟨D.strip b r, hr, rfl⟩
    · exact ⟨e q, ⟨q, hp, rfl⟩, rfl⟩
  · let V : Set (D.Stage b) := U ∩ {q | longitude q.val < c}
    have hV : IsOpen V := hU.inter (isOpen_lt (D.longitudeContinuous b) continuous_const)
    refine ⟨D.piece (some b) '' V, ?_, (D.isOpenEmbedding_piece (some b)).isOpenMap V hV, ?_⟩
    · rintro _ ⟨q, hq, rfl⟩
      exact ⟨q, hq.1, D.expand_eq_of_longitude_le b e c he q hq.2.le⟩
    · exact ⟨p, ⟨hp, hpcl⟩, (D.expand_eq_of_longitude_le b e c he p hpcl.le).symm⟩

/-- Expanding only the unused collar gives an actual open embedding of the earlier plane. -/
theorem isOpenEmbedding_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) (c : LongRay)
    (hc : cut b.val < c) (he : ∀ p : BoundedStrip b.val, p.1.val ≤ c →
      (e p).1.val = p.1.val ∧ (e p).2 = p.2) : IsOpenEmbedding (D.expand b e) :=
  .of_continuous_injective_isOpenMap (D.continuous_expand b e c hc he)
    (D.injective_expand b e) (D.isOpenMap_expand b e c hc he)

/-- One earlier stage enlarged by the full bounded native strip. -/
def enlarged : Set D.Old := {p | p.val ∈ stage b.val ∨ p.val ∈ range stripPoint}

/-- The expansion has exactly the enlarged-stage carrier. -/
theorem range_expand (e : BoundedStrip b.val ≃ₜ BoundedStrip a) :
    range (D.expand b e) = D.enlarged b := by
  ext p
  constructor
  · rintro ⟨⟨q, hq⟩, rfl⟩
    cases q with
    | inl q => exact Or.inr ⟨_, rfl⟩
    | inr q => exact Or.inl hq
  · intro hp
    obtain ⟨p, hpold⟩ := p
    cases p with
    | inl p =>
      let q : BoundedStrip a := (⟨p.1.val, p.1.property, hpold⟩, p.2)
      refine ⟨D.strip b (e.symm q), ?_⟩
      rw [D.expand_strip, e.apply_symm_apply]
      rfl
    | inr p =>
      have hpstage : fibrePoint p.1 p.2 ∈ stage b.val := by
        rcases hp with h | ⟨q, hq⟩
        · exact h
        · cases hq
      exact ⟨⟨fibrePoint p.1 p.2, hpstage⟩, rfl⟩

/-- An actual collar stretch gives the enlarged stage as an open copy of the earlier plane. -/
theorem exists_open_expansion : ∃ e : BoundedStrip b.val ≃ₜ BoundedStrip a,
    IsOpenEmbedding (D.expand b e) := by
  obtain ⟨c, hbc, hcb⟩ := exists_between (strictMono_cut (lt_next b.val))
  have hc : (⊥ : LongRay) < c := bot_le.trans_lt hbc
  have hca : c < cut (next a) := hcb.trans_le
    (strictMono_cut.monotone (monotone_next b.property.le))
  obtain ⟨f⟩ := nonempty_orderIso_longRay_Icc hcb hca
  let e : BoundedStrip b.val ≃ₜ BoundedStrip a :=
    (collarOrderIso hc hcb hca f).toHomeomorph.prodCongr (Homeomorph.refl _)
  refine ⟨e, D.isOpenEmbedding_expand b e c hbc ?_⟩
  intro p hp
  exact ⟨collarMap_of_le hc hcb hca f p.1 hp, rfl⟩

/-- The enlarged plane stages are open in the actual old topology. -/
theorem isOpen_enlarged : IsOpen (D.enlarged b) := by
  obtain ⟨e, he⟩ := D.exists_open_expansion b
  rw [← D.range_expand b e]
  exact he.isOpen_range

/-- Each enlarged stage has a plane chart, with no compatibility assumption on that chart. -/
theorem nonempty_homeomorph_enlarged : Nonempty (D.enlarged b ≃ₜ (ℝ × ℝ)) := by
  obtain ⟨e, he⟩ := D.exists_open_expansion b
  let r : range (D.expand b e) ≃ₜ D.enlarged b := Homeomorph.setCongr (D.range_expand b e)
  exact ⟨r.symm.trans (he.isEmbedding.toHomeomorph.symm.trans (D.chart b))⟩

/-- Enlarged stages form an increasing family. -/
theorem monotone_enlarged : Monotone D.enlarged := by
  intro b c hbc p hp
  rcases hp with hp | hp
  · exact Or.inl (monotone_stage hbc hp)
  · exact Or.inr hp

/-- At a positive stage, the earlier enlarged stages cover the old carrier. -/
theorem cover_enlarged (ha : zero < a) : ⋃ b : Iio a, D.enlarged b = univ := by
  apply eq_univ_of_forall
  rintro ⟨p, hp⟩
  cases p with
  | inl p => exact mem_iUnion.2 ⟨⟨zero, ha⟩, Or.inr ⟨p, rfl⟩⟩
  | inr p =>
    exact mem_iUnion.2 ⟨⟨p.1.val, hp⟩, Or.inl (show p.1.val ≤ p.1.val from le_rfl)⟩

/-- The actual old-stage topology is a plane at every positive countable stage. -/
theorem nonempty_homeomorph_old (ha : zero < a) : Nonempty (D.Old ≃ₜ (ℝ × ℝ)) := by
  let : Nonempty (Iio a) := ⟨⟨zero, ha⟩⟩
  obtain ⟨c, hc, hct⟩ := exists_seq_monotone_tendsto_atTop_atTop (Iio a)
  have hcofinal : ∀ b : Iio a, ∃ n, b ≤ c n := fun b ↦
    (hct.eventually (eventually_ge_atTop b)).exists
  let U : ℕ → Set D.Old := fun n ↦ D.enlarged (c n)
  have hcover : ⋃ n, U n = univ := by
    apply eq_univ_of_forall
    intro p
    obtain ⟨b, hb⟩ := mem_iUnion.1 ((D.cover_enlarged ha).symm ▸ mem_univ p)
    obtain ⟨n, hn⟩ := hcofinal b
    exact mem_iUnion.2 ⟨n, D.monotone_enlarged hn hb⟩
  exact BrownMonotone.nonempty_homeomorph_of_open_exhaustion
    (fun n ↦ D.isOpen_enlarged (c n)) (D.monotone_enlarged.comp hc) hcover
    (fun n ↦ Classical.choice (D.nonempty_homeomorph_enlarged (c n)))

end TopologyByExample.GoodManifold.EarlierStages
end

/-! ## Retained controls in the glued old stage -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.EarlierStages

variable {a : Index} (D : EarlierStages a)

/-- Closedness in the glued topology is detected on its generating pieces. -/
theorem isClosed_old_iff (C : Set D.Old) :
    IsClosed C ↔ ∀ i, IsClosed (D.piece i ⁻¹' C) := by
  rw [← isOpen_compl_iff, D.isOpen_old_iff]
  simp only [preimage_compl, isOpen_compl_iff]

/-- Earlier continuous blowdowns give the actual continuous old-stage blowdown. -/
theorem continuous_blowdown
    (h : ∀ b : Iio a, Continuous (fun p : D.Stage b ↦ blowdown p.val)) :
    Continuous (fun p : D.Old ↦ blowdown p.val) := by
  rw [D.continuous_old_iff]
  intro i
  cases i with
  | none =>
    exact (continuous_subtypeVal.comp continuous_fst).prodMk
      ((continuous_subtypeVal.comp continuous_snd).subtype_mk _)
  | some b => exact h b

/-- Density of the retained strips in earlier stages makes the entire native strip dense. -/
theorem denseRange_strip (h : ∀ b : Iio a, DenseRange (D.strip b)) :
    DenseRange (D.piece none) := by
  intro p
  obtain ⟨i, q, rfl⟩ := D.exists_piece p
  cases i with
  | none => exact subset_closure (mem_range_self q)
  | some b =>
    have hq : D.piece (some b) q ∈ closure (D.piece (some b) '' range (D.strip b)) :=
      image_closure_subset_closure_image (D.continuous_piece (some b)) ⟨q, h b q, rfl⟩
    apply closure_mono _ hq
    rintro _ ⟨_, ⟨r, rfl⟩, rfl⟩
    exact ⟨boundedStripTransition b.property.le r, rfl⟩

/-- All old origins form a closed set if the origin sets were closed in every earlier stage. -/
theorem isClosed_originSet
    (h : ∀ b : Iio a, IsClosed {p : D.Stage b | ∃ c : PositiveIndex, p.val = origin c}) :
    IsClosed {p : D.Old | ∃ c : PositiveIndex, p.val = origin c} := by
  rw [D.isClosed_old_iff]
  intro i
  cases i with
  | none =>
    have he : D.piece none ⁻¹' {p : D.Old | ∃ c : PositiveIndex, p.val = origin c} = ∅ := by
      ext p
      simp only [mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false]
      rintro ⟨c, hc⟩
      change Sum.inl _ = Sum.inr _ at hc
      cases hc
    rw [he]
    exact isClosed_empty
  | some b => exact h b

end TopologyByExample.GoodManifold.EarlierStages
end

/-! ## The central ray in an old stage -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

/-- The original central vertical in the old stage at a positive index. -/
def centralVertical (a : PositiveIndex) (r : Ioo (0 : ℝ) 1) : old a.val :=
  ⟨stripPoint (positiveCut a, r), strictMono_cut (lt_next a.val)⟩

/-- There are no old attached fibres on the new central longitude. -/
theorem centralVertical_image (a : PositiveIndex) (r₀ : ℝ) :
    centralVertical a '' {r : Ioo (0 : ℝ) 1 | r₀ ≤ r.val} =
      {p : old a.val | longitude p.val = cut a.val ∧ r₀ ≤ height p.val} := by
  ext p
  constructor
  · rintro ⟨r, hr, rfl⟩
    exact ⟨rfl, hr⟩
  · rintro ⟨hl, hr⟩
    obtain ⟨p, hp⟩ := p
    cases p with
    | inl p =>
      have hfst : p.1 = positiveCut a := Subtype.ext hl
      exact ⟨p.2, hr, Subtype.ext (congrArg stripPoint (Prod.ext hfst.symm rfl))⟩
    | inr p =>
      have he : p.1.val = a.val := strictMono_cut.injective hl
      exact ((ne_of_lt hp) he).elim

/-- Continuous blowdown makes the central ray closed in the old surface. -/
theorem isClosed_centralVertical_image (a : PositiveIndex) [TopologicalSpace (old a.val)]
    (h : Continuous (fun p : old a.val ↦ blowdown p.val)) (r₀ : ℝ) :
    IsClosed (centralVertical a '' {r : Ioo (0 : ℝ) 1 | r₀ ≤ r.val}) := by
  rw [centralVertical_image]
  exact (isClosed_eq h.fst continuous_const).inter
    (isClosed_le continuous_const (continuous_subtypeVal.comp h.snd))

end TopologyByExample.GoodManifold
end

/-! ## The origin-topology interface for simultaneous geometric choices -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The origin-topology properties used by the ordinal obstruction arguments. -/
structure OriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) where
  /-- The actual topology on the ordinal carrier. -/
  topology : TopologicalSpace Index
  /-- Bounded initial segments are clopen. -/
  initialClopen : letI := topology; ∀ a : Index, IsClopen (Iic a)
  /-- A neighbourhood meets its centre's rank only at its centre and avoids higher ranks. -/
  lowerNeighbourhood : letI := topology; ∀ a : Index,
    ∃ U : Set Index, IsOpen U ∧ a ∈ U ∧ ∀ b ∈ U, b = a ∨ S.level b < S.level a
  /-- Every neighbourhood contains a tail of the selected lower-rank ladder points. -/
  ladderTail : letI := topology; ∀ (a : LimitStage) (U : Set Index), IsOpen U → a.val ∈ U →
    ∃ k : ℕ, ∀ j ≥ k, S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
      (G.ladder a).point (j + 1) ∈ U

namespace OriginProfile

variable {G : ClubGuessingStarSequence} {S : StationaryLevels} (P : OriginProfile G S)

/-- The ordinal carrier with the supplied topology. -/
def Space (_P : OriginProfile G S) := Index

instance : TopologicalSpace P.Space := P.topology

instance : LinearOrder P.Space := inferInstanceAs (LinearOrder Index)

/-- An ordinal regarded as a point of the supplied topology. -/
def ofIndex (a : Index) : P.Space := a

/-- The initial segments remain clopen in the supplied carrier. -/
theorem isClopen_initial (a : Index) : IsClopen {b : P.Space | (b : Index) ≤ a} :=
  P.initialClopen a

/-- The complementary tail is open. -/
theorem isOpen_tail (a : Index) : IsOpen {b : P.Space | a < (b : Index)} := by
  convert (P.isClopen_initial a).isClosed.isOpen_compl using 1
  ext b
  change a < (b : Index) ↔ ¬(b : Index) ≤ a
  exact lt_iff_not_ge

/-- Every point has an open neighbourhood confined to its own point and lower ranks. -/
theorem exists_lower_neighbourhood (a : P.Space) :
    ∃ U : Set P.Space, IsOpen U ∧ a ∈ U ∧ ∀ b ∈ U, b = a ∨ S.level b < S.level a :=
  P.lowerNeighbourhood a

/-- Finite unions of lower ranks are open. -/
theorem isOpen_level_lt (n : ℕ) : IsOpen {a : P.Space | S.level a < n} := by
  rw [isOpen_iff_forall_mem_open]
  intro a ha
  obtain ⟨U, hU, haU, hUl⟩ := P.exists_lower_neighbourhood a
  refine ⟨U, ?_, hU, haU⟩
  intro b hb
  rcases hUl b hb with rfl | hb
  · exact ha
  · exact hb.trans ha

end OriginProfile

/-- The fixed recursive ordinal example satisfies the more flexible interface. -/
def fixedOriginProfile (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    OriginProfile G S where
  topology := inferInstanceAs (TopologicalSpace (GoodDowker.Space G S.level))
  initialClopen := GoodDowker.isClopen_initial G S.level
  lowerNeighbourhood a := ⟨GoodDowker.basicSet G S.level a 0,
    GoodDowker.isOpen_basicSet G S.level a 0, GoodDowker.mem_basic G S.level a 0,
    fun _ hb ↦ GoodDowker.eq_or_level_lt_of_mem_basic G S.level hb⟩
  ladderTail a U hU haU := by
    obtain ⟨k, hk⟩ := hU (GoodDowker.ofOrdinal G S.level a.val) haU
    refine ⟨k, fun j hj hlev ↦ hk ?_⟩
    exact (GoodDowker.mem_basicSet_limit_iff G S.level a k _).2
      (Or.inr ⟨j, hj, hlev, GoodDowker.mem_basic G S.level _ _⟩)

end TopologyByExample.GoodManifold
end

/-! ## Removing the isolated zero from Good's ordinal space -/

noncomputable section
open Set Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics GoodDowker

variable (G : ClubGuessingStarSequence) (S : StationaryLevels)

/-- The positive part of Good's ordinal topology. -/
abbrev PositiveSpace := {a : Space G S.level // zero < (a : Index)}

/-- Zero is an isolated clopen point, independently of its assigned level. -/
theorem isClopen_zero : IsClopen ({ofOrdinal G S.level zero} : Set (Space G S.level)) := by
  convert isClopen_initial G S.level zero using 1
  ext a
  change a = ofOrdinal G S.level zero ↔ (a : Index) ≤ zero
  exact ⟨fun h ↦ h ▸ le_rfl, fun h ↦ le_antisymm h (zero_le a)⟩

/-- The positive part is clopen. -/
theorem isClopen_positive : IsClopen {a : Space G S.level | zero < (a : Index)} := by
  convert (isClopen_initial G S.level zero).compl using 1
  ext a
  change zero < (a : Index) ↔ ¬(a : Index) ≤ zero
  exact lt_iff_not_ge

/-- The positive part embeds as a clopen subspace of the ordinal construction. -/
theorem isClosedEmbedding_positive :
    IsClosedEmbedding (Subtype.val : PositiveSpace G S → Space G S.level) :=
  (isClopen_positive G S).isClosed.isClosedEmbedding_subtypeVal

/-- A clopen partition is an actual topological sum decomposition. -/
def clopenSumHomeomorph {X : Type*} [TopologicalSpace X] (A : Set X) (hA : IsClopen A) :
    A ⊕ (Aᶜ : Set X) ≃ₜ X := by
  classical
  exact (Equiv.Set.sumCompl A).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim continuous_subtypeVal)
    (hA.isOpen.isOpenMap_subtypeVal.sumElim hA.compl.isOpen.isOpenMap_subtypeVal)

/-- The complement of zero is exactly the positive ordinal subspace. -/
def complementZeroHomeomorph :
    ({ofOrdinal G S.level zero}ᶜ : Set (Space G S.level)) ≃ₜ PositiveSpace G S :=
  Homeomorph.setCongr (s := ({ofOrdinal G S.level zero}ᶜ : Set (Space G S.level)))
    (t := {a : Space G S.level | zero < (a : Index)}) (by
    ext a
    change a ≠ ofOrdinal G S.level zero ↔ zero < (a : Index)
    exact ⟨fun h ↦ lt_of_le_of_ne (zero_le a) h.symm, fun h ↦ ne_of_gt h⟩)

/-- Deleting zero leaves a space which is not countably metacompact. -/
theorem positive_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (PositiveSpace G S) := by
  intro h
  let A : Set (Space G S.level) := {ofOrdinal G S.level zero}
  let : CountablyMetacompactSpace (Aᶜ : Set (Space G S.level)) :=
    (Homeomorph.countablyMetacompactSpace_iff (complementZeroHomeomorph G S)).2 h
  have hs : CountablyMetacompactSpace (A ⊕ (Aᶜ : Set (Space G S.level))) :=
    countablyMetacompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  exact GoodDowker.not_countablyMetacompactSpace G S
    ((Homeomorph.countablyMetacompactSpace_iff
      (clopenSumHomeomorph A (isClopen_zero G S))).1 hs)

/-- Deleting zero leaves a space which is not completely normal. -/
theorem positive_not_completelyNormalSpace : ¬CompletelyNormalSpace (PositiveSpace G S) := by
  intro h
  let A : Set (Space G S.level) := {ofOrdinal G S.level zero}
  let : CompletelyNormalSpace (Aᶜ : Set (Space G S.level)) :=
    (Homeomorph.completelyNormalSpace_iff (complementZeroHomeomorph G S)).2 h
  have hs : CompletelyNormalSpace (A ⊕ (Aᶜ : Set (Space G S.level))) := inferInstance
  exact GoodDowker.not_completelyNormalSpace G S
    ((Homeomorph.completelyNormalSpace_iff
      (clopenSumHomeomorph A (isClopen_zero G S))).1 hs)

end TopologyByExample.GoodManifold
end

/-! ## Ordinal obstructions for flexible origin topologies -/

noncomputable section
open Set Order Filter Topology

namespace TopologyByExample.GoodManifold.OriginProfile

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels} (P : OriginProfile G S)

/-- A cofinal ladder intersection in the preceding level converges to its centre. -/
theorem mem_closure_of_hits {A : Set P.Space} (a : LimitStage) (n : ℕ)
    (ha : S.level a = n + 1) (hA : ∀ x ∈ A, S.level x = n)
    (hh : (G.ladder a).HitsCofinally A) : P.ofIndex a.val ∈ closure A := by
  rw [mem_closure_iff]
  intro U hU haU
  obtain ⟨k, hk⟩ := P.ladderTail a U hU haU
  obtain ⟨j, hj, hjA⟩ := hh ((G.ladder a).point k) ((G.ladder a).below k)
  have hkj : k < j := (G.ladder a).strictMono.lt_iff_lt.1 hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  exact ⟨(G.ladder a).point (i + 1), hk i (by omega) (by rw [hA _ hjA, ha]), hjA⟩

/-- Uncountability on a level forces a club of points of the next level into a closed set. -/
theorem club_next_level {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ∃ C : Set Index, IsClub C ∧ ∀ a ∈ C, S.level a = n + 1 → P.ofIndex a ∈ A := by
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ A | S.level x = n} hAn
  refine ⟨C, hC, ?_⟩
  intro a ha hlev
  obtain ⟨halim, hh⟩ := hCA a ha
  apply hAc.closure_subset
  apply closure_mono (s := {x ∈ A | S.level x = n}) (t := A) (fun _ hx ↦ hx.1)
  exact P.mem_closure_of_hits (A := {x ∈ A | S.level x = n})
    ⟨a, halim⟩ n hlev (fun _ hx ↦ hx.2) hh

/-- A closed set uncountable on one level is uncountable on the next. -/
theorem uncountable_next_level {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = n + 1}.Countable := by
  obtain ⟨C, hC, hCA⟩ := P.club_next_level hAc n hAn
  apply uncountable_of_isStationary
  exact (isStationary_inter_club (S.stationary (n + 1)) hC).mono
    (fun a ha ↦ ⟨hCA a ha.2 ha.1, ha.1⟩)

/-- Uncountability propagates through all later finite levels. -/
theorem uncountable_later_level {A : Set P.Space} (hAc : IsClosed A)
    {n m : ℕ} (hnm : n ≤ m) (hAn : ¬{x ∈ A | S.level x = n}.Countable) :
    ¬{x ∈ A | S.level x = m}.Countable := by
  induction m, hnm using Nat.le_induction with
  | base => exact hAn
  | succ m _ ih => exact P.uncountable_next_level hAc m ih

/-- An uncountable set has an uncountable intersection with one finite level. -/
theorem exists_uncountable_level {A : Set P.Space} (hA : ¬A.Countable) :
    ∃ n, ¬{x ∈ A | S.level x = n}.Countable := by
  by_contra! hc
  apply hA
  apply (countable_iUnion hc).mono
  intro x hx
  exact mem_iUnion.2 ⟨S.level x, hx, rfl⟩

/-- Two uncountable closed subsets of Good's ordinal space intersect. -/
theorem closed_inter_nonempty {A B : Set P.Space}
    (hAc : IsClosed A) (hBc : IsClosed B) (hA : ¬A.Countable) (hB : ¬B.Countable) :
    (A ∩ B).Nonempty := by
  obtain ⟨n, hn⟩ := P.exists_uncountable_level hA
  obtain ⟨m, hm⟩ := P.exists_uncountable_level hB
  let k := max n m
  have hAk := P.uncountable_later_level hAc (le_max_left n m) hn
  have hBk := P.uncountable_later_level hBc (le_max_right n m) hm
  obtain ⟨C, hC, hCA⟩ := P.club_next_level hAc k hAk
  obtain ⟨D, hD, hDB⟩ := P.club_next_level hBc k hBk
  obtain ⟨a, ha, haC, haD⟩ := S.stationary (k + 1)
    (hC.inter omegaOne_cof_ne_aleph0 hD)
  exact ⟨a, hCA a haC ha, hDB a haD ha⟩

/-- A closed set confined to finitely many lower levels is countable. -/
theorem countable_closed_below {A : Set P.Space} (hAc : IsClosed A) (n : ℕ)
    (hAn : A ⊆ {x | S.level x < n}) : A.Countable := by
  by_contra hA
  obtain ⟨m, hm⟩ := P.exists_uncountable_level hA
  have hu := P.uncountable_later_level hAc (le_max_left m n) hm
  apply hu
  have he : {x ∈ A | S.level x = max m n} = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    rintro x ⟨hx, he⟩
    have hh := hAn hx
    change S.level x < n at hh
    rw [he] at hh
    exact (not_lt_of_ge (le_max_right m n)) hh
  rw [he]
  exact countable_empty

/-- Good's ordinal space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace P.Space := by
  intro h
  let := h
  let F (n : ℕ) : Set P.Space := {x | n ≤ S.level x}
  have hFc (n : ℕ) : IsClosed (F n) := by
    convert (P.isOpen_level_lt n).isClosed_compl using 1
    ext x
    change n ≤ S.level x ↔ ¬S.level x < n
    exact not_lt.symm
  have hFm : Antitone F := fun _ _ h _ hx ↦ h.trans hx
  have hFe : ⋂ n, F n = ∅ := by
    apply eq_empty_iff_forall_notMem.2
    intro x hx
    exact Nat.not_succ_le_self _ (mem_iInter.1 hx (S.level x + 1))
  obtain ⟨U, hUo, hFU, hUe⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hFe
  have hc (n : ℕ) : (U n)ᶜ.Countable := by
    apply P.countable_closed_below (hUo n).isClosed_compl n
    intro x hx
    change S.level x < n
    exact lt_of_not_ge (fun hn ↦ hx (hFU n hn))
  have hu : (univ : Set P.Space).Countable := by
    have hcU := countable_iUnion hc
    rwa [← compl_iInter, hUe, compl_empty] at hcU
  exact uncountable_of_isStationary IsStationary.univ hu


/-- Disjoint subsets of a single level are separated sets in the whole space. -/
theorem disjoint_closure_of_level {H K : Set P.Space} (n : ℕ)
    (hH : ∀ x ∈ H, S.level x = n) (hK : ∀ x ∈ K, S.level x = n)
    (hd : Disjoint H K) : Disjoint (closure H) K := by
  apply disjoint_left.2
  intro x hx hKx
  obtain ⟨U, hU, hxU, hUl⟩ := P.exists_lower_neighbourhood x
  obtain ⟨y, hyU, hyH⟩ := mem_closure_iff.1 hx U hU hxU
  rcases hUl y hyU with h | h
  · subst y
    exact disjoint_left.1 hd hyH hKx
  · rw [hH y hyH, hK x hKx] at h
    exact h.false

/-- An open neighbourhood of a stationary part of level one meets level zero uncountably. -/
theorem uncountable_open_trace {H : Set Index} (hH : IsStationary H)
    (hHlev : ∀ a ∈ H, S.level a = 1) {U : Set P.Space} (hU : IsOpen U)
    (hHU : ∀ a ∈ H, P.ofIndex a ∈ U) :
    ¬{x ∈ U | S.level x = 0}.Countable := by
  intro hc
  obtain ⟨b, hb⟩ := exists_bound_of_countable hc
  obtain ⟨C, hC, hCS⟩ := G.guesses {a | S.level a = 0}
    (uncountable_of_isStationary (S.stationary 0))
  obtain ⟨a, haH, haC, hba⟩ := hH (hC.inter omegaOne_cof_ne_aleph0 (isClub_Ioi b))
  obtain ⟨halim, hh⟩ := hCS a haC
  have hcl : P.ofIndex a ∈ closure {x : P.Space | S.level x = 0} :=
    P.mem_closure_of_hits ⟨a, halim⟩ 0 (hHlev a haH) (fun _ hx ↦ hx) hh
  obtain ⟨x, hx, hx0⟩ := mem_closure_iff.1 hcl
    (U ∩ {x : P.Space | b < x}) (hU.inter (P.isOpen_tail b))
      ⟨hHU a haH, hba⟩
  exact (not_lt_of_ge (show b ≤ (x : Index) from hx.2.le))
    (show (x : Index) < b from hb ⟨hx.1, hx0⟩)

/-- Open neighbourhoods of two stationary subsets of level one must intersect. -/
theorem open_neighbourhoods_intersect {H K : Set Index}
    (hH : IsStationary H) (hK : IsStationary K)
    (hHlev : ∀ a ∈ H, S.level a = 1) (hKlev : ∀ a ∈ K, S.level a = 1)
    {U V : Set P.Space} (hU : IsOpen U) (hV : IsOpen V)
    (hHU : ∀ a ∈ H, P.ofIndex a ∈ U)
    (hKV : ∀ a ∈ K, P.ofIndex a ∈ V) : (U ∩ V).Nonempty := by
  have hA := P.uncountable_open_trace hH hHlev hU hHU
  obtain ⟨C, hC, hCA⟩ := G.guesses {x ∈ U | S.level x = 0} hA
  obtain ⟨a, haK, haC⟩ := hK hC
  obtain ⟨halim, hh⟩ := hCA a haC
  have hcl := P.mem_closure_of_hits (A := {x ∈ U | S.level x = 0})
    ⟨a, halim⟩ 0 (hKlev a haK) (fun _ hx ↦ hx.2) hh
  obtain ⟨x, hxV, hxU, _⟩ := mem_closure_iff.1 hcl V hV (hKV a haK)
  exact ⟨x, hxU, hxV⟩

/-- Good's ordinal Dowker space is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace P.Space := by
  intro h
  let := h
  obtain ⟨T, hT, hdis⟩ := exists_stationary_sequence (S.stationary 1)
  let H : Set P.Space := T 0
  let K : Set P.Space := T 1
  have hHlev : ∀ x ∈ H, S.level x = 1 := (hT 0).2
  have hKlev : ∀ x ∈ K, S.level x = 1 := (hT 1).2
  have hd : Disjoint H K := hdis (by decide : (0 : ℕ) ≠ 1)
  have hsep : SeparatedNhds H K := separatedNhds_iff_disjoint.2
    (completely_normal (P.disjoint_closure_of_level 1 hHlev hKlev hd)
      (P.disjoint_closure_of_level 1 hKlev hHlev hd.symm).symm)
  obtain ⟨U, V, hU, hV, hHU, hKV, hUV⟩ := hsep
  obtain ⟨x, hxU, hxV⟩ := P.open_neighbourhoods_intersect (hT 0).1 (hT 1).1
    (hT 0).2 (hT 1).2 hU hV hHU hKV
  exact disjoint_left.1 hUV hxU hxV


/-- The positive part of Good's ordinal topology. -/
abbrev PositiveSpace := {a : P.Space // zero < (a : Index)}

/-- Zero is an isolated clopen point, independently of its assigned level. -/
theorem isClopen_zero : IsClopen ({P.ofIndex zero} : Set (P.Space)) := by
  convert P.isClopen_initial zero using 1
  ext a
  change a = P.ofIndex zero ↔ (a : Index) ≤ zero
  exact ⟨fun h ↦ h ▸ le_rfl, fun h ↦ le_antisymm h (zero_le a)⟩

/-- The positive part is clopen. -/
theorem isClopen_positive : IsClopen {a : P.Space | zero < (a : Index)} := by
  convert (P.isClopen_initial zero).compl using 1
  ext a
  change zero < (a : Index) ↔ ¬(a : Index) ≤ zero
  exact lt_iff_not_ge

/-- The positive part embeds as a clopen subspace of the ordinal construction. -/
theorem isClosedEmbedding_positive :
    IsClosedEmbedding (Subtype.val : P.PositiveSpace → P.Space) :=
  (P.isClopen_positive).isClosed.isClosedEmbedding_subtypeVal

/-- The complement of zero is exactly the positive ordinal subspace. -/
def complementZeroHomeomorph :
    ({P.ofIndex zero}ᶜ : Set (P.Space)) ≃ₜ P.PositiveSpace :=
  Homeomorph.setCongr (s := ({P.ofIndex zero}ᶜ : Set (P.Space)))
    (t := {a : P.Space | zero < (a : Index)}) (by
    ext a
    change a ≠ P.ofIndex zero ↔ zero < (a : Index)
    exact ⟨fun h ↦ lt_of_le_of_ne (zero_le a) h.symm, fun h ↦ ne_of_gt h⟩)

/-- Deleting zero leaves a space which is not countably metacompact. -/
theorem positive_not_countablyMetacompactSpace :
    ¬CountablyMetacompactSpace (P.PositiveSpace) := by
  intro h
  let A : Set (P.Space) := {P.ofIndex zero}
  let : CountablyMetacompactSpace (Aᶜ : Set (P.Space)) :=
    (Homeomorph.countablyMetacompactSpace_iff (P.complementZeroHomeomorph)).2 h
  have hs : CountablyMetacompactSpace (A ⊕ (Aᶜ : Set (P.Space))) :=
    countablyMetacompactSpace_sum_iff.2 ⟨inferInstance, inferInstance⟩
  exact P.not_countablyMetacompactSpace
    ((Homeomorph.countablyMetacompactSpace_iff
      (clopenSumHomeomorph A (P.isClopen_zero))).1 hs)

/-- Deleting zero leaves a space which is not completely normal. -/
theorem positive_not_completelyNormalSpace : ¬CompletelyNormalSpace (P.PositiveSpace) := by
  intro h
  let A : Set (P.Space) := {P.ofIndex zero}
  let : CompletelyNormalSpace (Aᶜ : Set (P.Space)) :=
    (Homeomorph.completelyNormalSpace_iff (P.complementZeroHomeomorph)).2 h
  have hs : CompletelyNormalSpace (A ⊕ (Aᶜ : Set (P.Space))) := inferInstance
  exact P.not_completelyNormalSpace
    ((Homeomorph.completelyNormalSpace_iff
      (clopenSumHomeomorph A (P.isClopen_zero))).1 hs)


end TopologyByExample.GoodManifold.OriginProfile
end

/-! ## Compact fibre tails and club guessing -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- A nonzero limit stage, regarded as a positive index. -/
def positiveLimit (G : ClubGuessingStarSequence) (a : LimitStage) : PositiveIndex :=
  ⟨a.val, (zero_le ((G.ladder a).point 0)).trans_lt ((G.ladder a).below 0)⟩

/-- Every ladder point after the zeroth is positive. -/
def positiveLadder (G : ClubGuessingStarSequence) (a : LimitStage) (j : ℕ) : PositiveIndex :=
  ⟨(G.ladder a).point (j + 1), (zero_le ((G.ladder a).point j)).trans_lt
    ((G.ladder a).strictMono (Nat.lt_succ_self j))⟩

/-- The precise fibre-containment input supplied by controlled attachments. -/
structure FibreControl {G : ClubGuessingStarSequence} {S : StationaryLevels}
    (P : OriginProfile G S) (X : Type*) [TopologicalSpace X] where
  /-- The points on each positive fibre. -/
  point : PositiveIndex → Fibre → X
  /-- The origins have at least the continuity of the constructed ordinal topology. -/
  continuousOrigin : Continuous (fun a : P.PositiveSpace ↦ point ⟨a.val, a.property⟩ icoZero)
  /-- A fixed compact fibre portion is eventually swallowed along the selected ladder. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ 𝓝 (point (positiveLimit G a) icoZero), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        point (positiveLadder G a j) '' K ⊆ U

namespace FibreControl

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable {P : OriginProfile G S}
variable {X : Type*} [TopologicalSpace X] (F : FibreControl P X)

/-- The indices of fibres met by a set. -/
def fibreIndices (C : Set X) : Set Index :=
  {a | ∃ h : zero < a, ∃ t : Fibre, F.point ⟨a, h⟩ t ∈ C}

/-- The ordinal trace of a set on the positive origins, extended by excluding zero. -/
def originTrace (C : Set X) : Set (P.Space) :=
  Subtype.val '' ((fun a : P.PositiveSpace ↦ F.point ⟨a.val, a.property⟩ icoZero) ⁻¹' C)

/-- A closed set has a closed ordinal trace because the deleted point is isolated. -/
theorem isClosed_originTrace {C : Set X} (hC : IsClosed C) : IsClosed (F.originTrace C) :=
  (P.isClosedEmbedding_positive).isClosedMap _ (hC.preimage F.continuousOrigin)

/-- Cofinal intersection on one level makes the new origin a limit point of the set. -/
theorem origin_mem_closure_of_hits {C : Set X} {A : Set Index} (a : LimitStage) (n : ℕ)
    (ha : S.level a = n + 1) (hA : ∀ b ∈ A, S.level b = n)
    {K : Set Fibre} (hK : IsCompact K)
    (hAC : ∀ b ∈ A, ∃ h : zero < b, ∃ t ∈ K, F.point ⟨b, h⟩ t ∈ C)
    (hh : (G.ladder a).HitsCofinally A) :
    F.point (positiveLimit G a) icoZero ∈ closure C := by
  rw [mem_closure_iff]
  intro U hU haU
  obtain ⟨k, hk⟩ := F.compactTail a K hK U (hU.mem_nhds haU)
  obtain ⟨j, hj, hjA⟩ := hh ((G.ladder a).point k) ((G.ladder a).below k)
  have hkj : k < j := (G.ladder a).strictMono.lt_iff_lt.1 hj
  obtain ⟨i, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (by omega : j ≠ 0)
  obtain ⟨hpos, t, ht, htC⟩ := hAC _ hjA
  refine ⟨F.point (positiveLadder G a i) t, ?_, htC⟩
  exact hk i (by omega) (by rw [hA _ hjA, ha]) (mem_image_of_mem _ ht)

/-- Uncountably many intersected fibres force uncountably many origins into a closed set. -/
theorem uncountable_originTrace {C : Set X} (hC : IsClosed C)
    (hCI : ¬(F.fibreIndices C).Countable) : ¬(F.originTrace C).Countable := by
  let : LocallyCompactSpace Fibre := isLocallyClosed_Ico.locallyCompactSpace
  obtain ⟨K, hKc, hKcover⟩ := SigmaCompactSpace.exists_compact_covering (X := Fibre)
  let A : ℕ → Set Index := fun m ↦
    {a | ∃ h : zero < a, ∃ t ∈ K m, F.point ⟨a, h⟩ t ∈ C}
  have hAunc : ∃ m, ¬(A m).Countable := by
    by_contra! hc
    apply hCI
    apply (countable_iUnion hc).mono
    rintro a ⟨ha, t, htC⟩
    obtain ⟨m, hm⟩ := mem_iUnion.1 (hKcover.symm ▸ mem_univ t)
    exact mem_iUnion.2 ⟨m, ha, t, hm, htC⟩
  obtain ⟨m, hm⟩ := hAunc
  have hn : ∃ n, ¬{a ∈ A m | S.level a = n}.Countable := by
    by_contra! hc
    apply hm
    have hu : (⋃ n, {a ∈ A m | S.level a = n}).Countable := countable_iUnion hc
    apply hu.mono
    intro a ha
    exact mem_iUnion_of_mem (S.level a)
      (show a ∈ {b ∈ A m | S.level b = S.level a} from ⟨ha, rfl⟩)
  obtain ⟨n, hn⟩ := hn
  obtain ⟨D, hD, hDA⟩ := G.guesses {a ∈ A m | S.level a = n} hn
  apply uncountable_of_isStationary
  apply (isStationary_inter_club (S.stationary (n + 1)) hD).mono
  intro a ha
  obtain ⟨halim, hh⟩ := hDA a ha.2
  have hc : F.point (positiveLimit G ⟨a, halim⟩) icoZero ∈ C := by
    apply hC.closure_subset
    exact F.origin_mem_closure_of_hits (A := {a ∈ A m | S.level a = n})
      ⟨a, halim⟩ n ha.1 (fun _ hb ↦ hb.2)
      (hKc m) (fun _ hb ↦ hb.1) hh
  exact ⟨⟨P.ofIndex a, (positiveLimit G ⟨a, halim⟩).property⟩, hc, rfl⟩

/-- Two closed sets meeting uncountably many fibres must intersect. -/
theorem closed_inter_nonempty {C D : Set X} (hC : IsClosed C) (hD : IsClosed D)
    (hCI : ¬(F.fibreIndices C).Countable) (hDI : ¬(F.fibreIndices D).Countable) :
    (C ∩ D).Nonempty := by
  obtain ⟨a, ⟨b, hb, hba⟩, c, hc, hca⟩ := P.closed_inter_nonempty
    (F.isClosed_originTrace hC) (F.isClosed_originTrace hD)
    (F.uncountable_originTrace hC hCI) (F.uncountable_originTrace hD hDI)
  have he : b = c := Subtype.ext (hba.trans hca.symm)
  subst c
  exact ⟨F.point ⟨b.val, b.property⟩ icoZero, hb, hc⟩

/-- In a disjoint closed pair, one member meets only boundedly many fibres. -/
theorem bounded_fibres_of_disjoint_closed {C D : Set X}
    (hC : IsClosed C) (hD : IsClosed D) (hCD : Disjoint C D) :
    (∃ b : Index, F.fibreIndices C ⊆ Iio b) ∨
      (∃ b : Index, F.fibreIndices D ⊆ Iio b) := by
  by_cases hCI : (F.fibreIndices C).Countable
  · exact Or.inl (exists_bound_of_countable hCI)
  · have hDI : (F.fibreIndices D).Countable := by
      by_contra hDI
      obtain ⟨x, hxC, hxD⟩ := F.closed_inter_nonempty hC hD hCI hDI
      exact disjoint_left.1 hCD hxC hxD
    exact Or.inr (exists_bound_of_countable hDI)

end FibreControl

end TopologyByExample.GoodManifold
end

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.GoodManifoldPart03
section _Consolidated_004

/-!
# Good's manifold and Prüfer-attached spaces (part 3)

Consolidated module combining the following components:
- `GoodManifoldBands`: Disjoint supports for ladder fibre envelopes
- `GoodManifoldLocal`: Controls retained at a completed stage
- `GoodManifoldCompletion`: Transporting an actual slit completion to the fixed stage carrier
- `GoodManifoldInitialControl`: The actual initial stage with all retained controls
- `GoodManifoldRecursion`: Coherent transfinite choice of stage topologies
- `GoodManifoldLocalOld`: Passing completed-stage controls to the next old stage
- `GoodManifoldStages`: Assembling coherent planar stages
- `GoodManifoldOrigins`: The closed origin subspace in the coherent surface
- `GoodManifoldInducedOrigins`: The topology actually induced on the origins
- `GoodManifoldInducedOriginProfile`: Recovering the ordinal profile from the surface
- `GoodManifoldInducedOriginEmbedding`: Closed origin copies for the induced profile

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Disjoint supports for ladder fibre envelopes -/

noncomputable section
open Set Order Filter Topology TopologicalSpace Prod.Lex

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (G : ClubGuessingStarSequence) (a : LimitStage)

/-- A point precedes an ordinal cut exactly when its ordinal coordinate does. -/
theorem lt_cut_iff (p : LongRay) (b : Index) :
    p < cut b ↔ (ofLex p).1 < indexEquiv b := by
  obtain ⟨⟨c, t⟩, rfl⟩ := toLex.surjective p
  change toLex (c, t) < toLex (indexEquiv b, icoZero) ↔ c < indexEquiv b
  constructor
  · intro h
    rcases toLex_lt_toLex.1 h with h | ⟨_, h⟩
    · exact h
    · exact (not_lt_of_ge (icoZero_le t) h).elim
  · exact fun h ↦ toLex_lt_toLex.2 (Or.inl h)

/-- Ladder cuts approach their limit cut in the long ray. -/
theorem tendsto_ladder_cut :
    Tendsto (fun n ↦ cut ((G.ladder a).point n)) atTop (𝓝 (cut a.val)) := by
  rw [tendsto_order]
  constructor
  · intro p hp
    have hp' : indexEquiv.symm (ofLex p).1 < a.val := by
      rw [← indexEquiv.lt_iff_lt, OrderIso.apply_symm_apply]
      exact (lt_cut_iff p a.val).1 hp
    obtain ⟨n, hn⟩ := (G.ladder a).cofinal _ hp'
    refine eventually_atTop.2 ⟨n, fun m hm ↦ ?_⟩
    rw [lt_cut_iff, ← indexEquiv.apply_symm_apply (ofLex p).1, indexEquiv.lt_iff_lt]
    exact hn.trans_le ((G.ladder a).strictMono.monotone hm)
  · intro p hp
    exact Eventually.of_forall fun n ↦ (strictMono_cut ((G.ladder a).below n)).trans hp

/-- One chosen cut strictly between consecutive ladder cuts. -/
def bandMid (n : ℕ) : LongRay :=
  Classical.choose (exists_between (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))

/-- The chosen cut lies above its preceding ladder point. -/
theorem ladder_cut_lt_bandMid (n : ℕ) : cut ((G.ladder a).point n) < bandMid G a n :=
  (Classical.choose_spec (exists_between
    (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))).1

/-- The chosen cut lies below its following ladder point. -/
theorem bandMid_lt_ladder_cut (n : ℕ) : bandMid G a n < cut ((G.ladder a).point (n + 1)) :=
  (Classical.choose_spec (exists_between
    (strictMono_cut ((G.ladder a).strictMono (Nat.lt_succ_self n))))).2

/-- The intermediate cuts are strictly increasing. -/
theorem strictMono_bandMid : StrictMono (bandMid G a) :=
  strictMono_nat_of_lt_succ fun n ↦ (bandMid_lt_ladder_cut G a n).trans
    (ladder_cut_lt_bandMid G a (n + 1))

/-- The intermediate cuts approach the new limit cut. -/
theorem tendsto_bandMid : Tendsto (bandMid G a) atTop (𝓝 (cut a.val)) :=
  tendsto_of_tendsto_of_tendsto_of_le_of_le (tendsto_ladder_cut G a)
    ((tendsto_ladder_cut G a).comp (tendsto_add_atTop_nat 1))
    (fun n ↦ (ladder_cut_lt_bandMid G a n).le) (fun n ↦ (bandMid_lt_ladder_cut G a n).le)

/-- Positive height thresholds, strictly below one and tending to one. -/
def bandHeight (n : ℕ) : Ioc (0 : ℝ) 1 :=
  ⟨NestedRectangles.halfWidth n, NestedRectangles.halfWidth_pos n,
    (NestedRectangles.halfWidth_lt_one n).le⟩

/-- The thresholds approach the height of the collapsed fibres. -/
theorem tendsto_bandHeight :
    Tendsto bandHeight atTop (𝓝 (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)) :=
  tendsto_subtype_rng.2 NestedRectangles.tendsto_halfWidth

/-- A disjoint open band about the next ladder fibre, high in the strip. -/
def targetBand (n : ℕ) : Set (LongRay × Ioc (0 : ℝ) 1) :=
  Ioo (bandMid G a n) (bandMid G a (n + 1)) ×ˢ Ioi (bandHeight n)

/-- The target bands are open. -/
theorem isOpen_targetBand (n : ℕ) : IsOpen (targetBand G a n) := isOpen_Ioo.prod isOpen_Ioi

/-- The target bands are pairwise disjoint. -/
theorem pairwise_disjoint_targetBand :
    Pairwise (fun m n ↦ Disjoint (targetBand G a m) (targetBand G a n)) := by
  have hlt : ∀ m n : ℕ, m < n → Disjoint (targetBand G a m) (targetBand G a n) := by
    intro m n hmn
    apply disjoint_left.2
    intro p hp hp'
    exact (not_lt_of_ge ((strictMono_bandMid G a).monotone (Nat.succ_le_of_lt hmn)))
      (hp'.1.1.trans hp.1.2)
  intro m n hmn
  rcases lt_or_gt_of_ne hmn with h | h
  · exact hlt m n h
  · exact (hlt n m h).symm

/-- Every neighbourhood of the missing limit point contains all sufficiently late bands. -/
theorem targetBand_shrink (V : Set (LongRay × Ioc (0 : ℝ) 1))
    (hV : V ∈ 𝓝 (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1))) :
    ∀ᶠ n : ℕ in atTop, targetBand G a n ⊆ V := by
  obtain ⟨U, hU, W, hW, hUW⟩ := mem_nhds_prod_iff.1 hV
  have hu := tendsto_smallSets_iff.1
    ((tendsto_bandMid G a).Ioo ((tendsto_bandMid G a).comp (tendsto_add_atTop_nat 1))) U hU
  have hw := tendsto_smallSets_iff.1
    (tendsto_bandHeight.Ioc tendsto_const_nhds) W hW
  filter_upwards [hu, hw] with n hn hnW
  intro p hp
  exact hUW ⟨hn hp.1, hnW ⟨hp.2, p.2.property.2⟩⟩

/-- The collapsed point at the limit ordinal is absent from its old stage. -/
theorem missing_old_limit :
    (cut a.val, (⟨1, zero_lt_one, le_rfl⟩ : Ioc (0 : ℝ) 1)) ∉
      range (fun p : old a.val ↦ blowdown p.val) := by
  rintro ⟨⟨p, hp⟩, he⟩
  cases p with
  | inl p =>
    have ht : (p.2 : ℝ) = 1 := congrArg (fun z : LongRay × Ioc (0 : ℝ) 1 ↦ z.2.val) he
    exact (ne_of_lt p.2.property.2) ht
  | inr p =>
    have hc : cut p.1.val = cut a.val := congrArg Prod.fst he
    have ha : p.1.val = a.val := strictMono_cut.injective hc
    exact (ne_of_lt hp) ha

/-- The old-stage supports are inverse images of the disjoint high bands. -/
def oldBand (n : ℕ) : Set (old a.val) :=
  (fun p : old a.val ↦ blowdown p.val) ⁻¹' targetBand G a n

/-- Continuous blowdown gives open supports in the actual old-stage topology. -/
theorem isOpen_oldBand [TopologicalSpace (old a.val)]
    (hc : Continuous (fun p : old a.val ↦ blowdown p.val)) (n : ℕ) : IsOpen (oldBand G a n) :=
  (isOpen_targetBand G a n).preimage hc

/-- The supports in the old stage are pairwise disjoint. -/
theorem pairwise_disjoint_oldBand :
    Pairwise (fun m n ↦ Disjoint (oldBand G a m) (oldBand G a n)) :=
  fun _ _ h ↦ (pairwise_disjoint_targetBand G a h).preimage _

/-- Every part of the selected old fibre lies in its prescribed support. -/
theorem fibre_mem_oldBand (n : ℕ) (t : Fibre) :
    (⟨fibrePoint (positiveLadder G a n) t, (G.ladder a).below (n + 1)⟩ : old a.val) ∈
      oldBand G a n := by
  exact ⟨⟨bandMid_lt_ladder_cut G a n, ladder_cut_lt_bandMid G a (n + 1)⟩,
    NestedRectangles.halfWidth_lt_one n⟩

/-- The supports are locally finite in any old-stage topology with continuous blowdown. -/
theorem locallyFinite_oldBand [TopologicalSpace (old a.val)]
    (hc : Continuous (fun p : old a.val ↦ blowdown p.val)) : LocallyFinite (oldBand G a) := by
  apply PrueferAttachment.locallyFinite_of_missing_limit hc (missing_old_limit a)
  intro V hV
  filter_upwards [targetBand_shrink G a V hV] with n hn
  exact preimage_mono hn

end TopologyByExample.GoodManifold
end

/-! ## Controls retained at a completed stage -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- A fibre already present in a completed stage. -/
def stageFibre (a : Index) (b : PositiveIndex) (hb : b.val ≤ a) (r : Fibre) : stage a :=
  ⟨fibrePoint b r, hb⟩

/-- An origin already present in a completed stage. -/
def stageOriginPoint (a : Index) (b : PositiveIndex) (hb : b.val ≤ a) : stage a :=
  stageFibre a b hb icoZero

/-- The original vertical line below an origin already present in the stage. -/
def stageVertical (a : Index) (b : PositiveIndex) (hb : b.val ≤ a)
    (r : Ioo (0 : ℝ) 1) : stage a :=
  ⟨stripPoint (positiveCut b, r), strictMono_cut (hb.trans_lt (lt_next a))⟩

/-- The selected ladder positions that rise by one rank at their limit. -/
def Active (G : ClubGuessingStarSequence) (S : StationaryLevels) (b : LimitStage) (n : ℕ) : Prop :=
  S.level ((G.ladder b).point (n + 1)) + 1 = S.level b

/-- Precisely the geometric controls retained by the actual completed-stage construction. -/
structure LocalControl (G : ClubGuessingStarSequence) (S : StationaryLevels)
    (a : Index) (t : TopologicalSpace (stage a)) : Prop where
  /-- The completed stage is a plane. -/
  plane : letI := t; Nonempty (stage a ≃ₜ (ℝ × ℝ))
  /-- The original bounded strip retains its topology and stays open. -/
  stripEmbedding : @IsOpenEmbedding (BoundedStrip a) (stage a) inferInstance t (boundedStripPoint a)
  /-- Every inserted point is approached by the original strip. -/
  stripDense : letI := t; DenseRange (boundedStripPoint a)
  /-- The literal blowdown remains continuous. -/
  blowdownContinuous : @Continuous (stage a) (LongRay × Ioc (0 : ℝ) 1) t inferInstance
    (fun p ↦ blowdown p.val)
  /-- The entire bounded origin set is closed. -/
  originsClosed : letI := t; IsClosed {p : stage a | ∃ b : PositiveIndex, p.val = origin b}
  /-- Each origin has a neighbourhood whose other origins have smaller rank. -/
  lowerOriginNeighbourhood : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    ∃ U : Set (stage a), IsOpen U ∧ stageOriginPoint a b hb ∈ U ∧
      ∀ c : PositiveIndex, ∀ hc : c.val ≤ a, stageOriginPoint a c hc ∈ U →
        c = b ∨ S.level c.val < S.level b.val
  /-- Every earlier fibre retains an actual standard insertion chart. -/
  fibreCharts : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    ∃ j : PrueferAttachment.Attached PrueferAttachment.planeSlit → stage a,
      IsOpenEmbedding j ∧ ∀ r : Fibre,
        j (PrueferAttachment.fibre PrueferAttachment.planeSlit r) = stageFibre a b hb r
  /-- The central vertical converges to its inserted origin. -/
  verticalLimit : letI := t; ∀ b : PositiveIndex, ∀ hb : b.val ≤ a,
    Tendsto (stageVertical a b hb) atTop (𝓝 (stageOriginPoint a b hb))
  /-- Every fixed compact fibre head is eventually captured along the active ladder. -/
  compactTail : letI := t; ∀ b : LimitStage, ∀ hb : b.val ≤ a,
    ∀ K : Set Fibre, IsCompact K →
      ∀ U ∈ 𝓝 (stageOriginPoint a (positiveLimit G b) hb), ∃ k : ℕ, ∀ n ≥ k,
        Active G S b n →
          stageFibre a (positiveLadder G b n) (((G.ladder b).below (n + 1)).le.trans hb) '' K ⊆ U

/-- A closed origin set with lower-rank neighbourhoods has closed upper rank levels. -/
theorem isClosed_upper_origin_rank {Y : Type*} {A : Type*} [TopologicalSpace Y]
    (o : A → Y) (rank : A → ℕ) (hc : IsClosed (range o))
    (hlower : ∀ b : A, ∃ U : Set Y, IsOpen U ∧ o b ∈ U ∧
      ∀ c : A, o c ∈ U → c = b ∨ rank c < rank b) (n : ℕ) :
    IsClosed (o '' {b | n ≤ rank b}) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  by_cases hyo : y ∈ range o
  · obtain ⟨b, rfl⟩ := hyo
    have hb : rank b < n := by
      by_contra h
      exact hy ⟨b, le_of_not_gt h, rfl⟩
    obtain ⟨U, hU, hbU, hlow⟩ := hlower b
    refine ⟨U, ?_, hU, hbU⟩
    intro y hyU
    rintro ⟨c, hc, rfl⟩
    rcases hlow c hyU with rfl | hcb
    · exact (not_le_of_gt hb) hc
    · exact (not_le_of_gt (hcb.trans hb)) hc
  · refine ⟨(range o)ᶜ, ?_, hc.isOpen_compl, hyo⟩
    exact compl_subset_compl.2 (image_subset_range _ _)

end TopologyByExample.GoodManifold
end

/-! ## Transporting an actual slit completion to the fixed stage carrier -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

/-- The literal carrier equivalence for one positive attachment. -/
def stageSumEquiv (a : PositiveIndex) : (old a.val ⊕ Fibre) ≃ stage a.val := by
  classical
  have hf : Function.Injective (fibrePoint a) := by
    intro r s h
    exact congrArg Prod.snd (Sum.inr.inj h)
  exact ((Equiv.refl (old a.val)).sumCongr
    ((Equiv.ofInjective (fibrePoint a) hf).trans (Set.equivOfEq (stage_diff_old a).symm))).trans
    (Equiv.Set.sumDiffSubset (old_subset_stage a.val))

/-- The old summand retains its exact carrier point. -/
@[simp] theorem stageSumEquiv_inl (a : PositiveIndex) (p : old a.val) :
    (stageSumEquiv a (Sum.inl p)).val = p.val := rfl

/-- The new summand is exactly the newly inserted fibre. -/
@[simp] theorem stageSumEquiv_inr (a : PositiveIndex) (r : Fibre) :
    stageSumEquiv a (Sum.inr r) = stageFibre a.val a le_rfl r := rfl

variable (a : PositiveIndex) [TopologicalSpace (old a.val)]
  (C : SlitCompletion.Data (old a.val) Fibre)

/-- The literal equivalence, with the source now carrying its actual completion topology. -/
def completionStageEquiv : C.Space ≃ stage a.val := stageSumEquiv a

/-- The actual completion topology transported to the fixed completed-stage carrier. -/
@[instance_reducible] def completedStageTopology : TopologicalSpace (stage a.val) :=
  TopologicalSpace.induced (completionStageEquiv a C).symm inferInstance

/-- The fixed stage carrier equipped with this particular actual completion topology. -/
def CompletedStage (_C : SlitCompletion.Data (old a.val) Fibre) := stage a.val

instance : TopologicalSpace (CompletedStage a C) := completedStageTopology a C

/-- The transported stage and the actual completion are homeomorphic by their literal labels. -/
def completedStageHomeomorph : CompletedStage a C ≃ₜ C.Space := by
  let e : CompletedStage a C ≃ C.Space := (completionStageEquiv a C).symm
  exact e.toHomeomorphOfIsInducing ⟨rfl⟩

/-- The coordinate transport sends each old point to its unchanged stage label. -/
@[simp] theorem completedStageHomeomorph_symm_old (p : old a.val) :
    ((completedStageHomeomorph a C).symm (C.old p)).val = p.val := rfl

/-- The coordinate transport sends each new point to its literal new-fibre label. -/
@[simp] theorem completedStageHomeomorph_symm_fibre (r : Fibre) :
    (completedStageHomeomorph a C).symm (C.fibre r) = stageFibre a.val a le_rfl r := rfl

/-- The completed-stage coordinate sends an old literal point back to the old summand. -/
@[simp] theorem completedStageHomeomorph_old (p : old a.val) :
    completedStageHomeomorph a C ⟨p.val, old_subset_stage a.val p.property⟩ = C.old p := by
  apply (completedStageHomeomorph a C).symm.injective
  simp only [Homeomorph.symm_apply_apply]
  rfl

/-- The completed-stage coordinate sends the new literal fibre to the new summand. -/
@[simp] theorem completedStageHomeomorph_fibre (r : Fibre) :
    completedStageHomeomorph a C (stageFibre a.val a le_rfl r) = C.fibre r := by
  apply (completedStageHomeomorph a C).symm.injective
  exact (completedStageHomeomorph a C).symm_apply_apply (stageFibre a.val a le_rfl r)

/-- The unchanged old-stage inclusion is an open embedding after completion. -/
theorem isOpenEmbedding_completed_old :
    @IsOpenEmbedding (old a.val) (stage a.val) inferInstance (completedStageTopology a C)
      (fun p ↦ ⟨p.val, old_subset_stage a.val p.property⟩) := by
  let := completedStageTopology a C
  exact (completedStageHomeomorph a C).symm.isOpenEmbedding.comp C.isOpenEmbedding_old

/-- Any actual old-stage plane chart gives the completed-stage plane chart. -/
def completedStageChart (e : old a.val ≃ₜ (ℝ × ℝ)) :
    @Homeomorph (stage a.val) (ℝ × ℝ) (completedStageTopology a C) inferInstance :=
  (completedStageHomeomorph a C).trans (C.chart e)

end TopologyByExample.GoodManifold
end

/-! ## The actual initial stage with all retained controls -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The previously constructed open-square topology on the literal zero-stage carrier. -/
@[instance_reducible] def initialTopology : TopologicalSpace (stage zero) :=
  inferInstanceAs (TopologicalSpace InitialStage)

/-- The explicit zero stage satisfies every retained stage-control requirement. -/
theorem initialLocalControl (G : ClubGuessingStarSequence) (S : StationaryLevels) :
    LocalControl G S zero initialTopology := by
  let : TopologicalSpace (stage zero) := initialTopology
  let e : stage zero ≃ₜ BoundedStrip zero :=
    initialStageEquiv.toHomeomorphOfIsInducing ⟨rfl⟩
  have he : ⇑e.symm = boundedStripPoint zero := rfl
  refine {
    plane := ⟨initialChart⟩
    stripEmbedding := ?_
    stripDense := ?_
    blowdownContinuous := continuous_initialBlowdown
    originsClosed := ?_
    lowerOriginNeighbourhood := ?_
    fibreCharts := ?_
    verticalLimit := ?_
    compactTail := ?_ }
  · rw [← he]
    exact e.symm.isOpenEmbedding
  · rw [← he]
    exact e.symm.surjective.denseRange
  · have hset : {p : stage zero | ∃ b : PositiveIndex, p.val = origin b} = ∅ := by
      apply eq_empty_iff_forall_notMem.2
      rintro p ⟨b, heq⟩
      have hp := p.property
      rw [heq] at hp
      exact (not_le_of_gt b.property) hp
    rw [hset]
    exact isClosed_empty
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt b.property) hb).elim
  · intro b hb
    exact ((not_le_of_gt (positiveLimit G b).property) hb).elim

end TopologyByExample.GoodManifold
end

/-! ## Coherent transfinite choice of stage topologies -/

noncomputable section
open Set Topology

namespace TopologyByExample.GoodManifold

/-- Coherence of a family of topologies strictly before one stage. -/
def CoherentBefore (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b)) : Prop :=
  ∀ b c (hb : b < a) (hc : c < a) (hbc : b ≤ c),
    @IsOpenEmbedding (stage b) (stage c) (t b hb) (t c hc)
      (fun p ↦ ⟨p.val, monotone_stage hbc p.property⟩)

/-- The exact constructive extension obligation for a chosen local control predicate. -/
def HasStageExtension (P : ∀ a : Index, TopologicalSpace (stage a) → Prop) : Prop :=
  ∀ (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b)),
    (∀ b (hb : b < a), P b (t b hb)) → CoherentBefore a t →
      ∃ s : TopologicalSpace (stage a), P a s ∧
        ∀ b (hb : b < a), @IsOpenEmbedding (stage b) (stage a) (t b hb) s
          (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩)

namespace HasStageExtension

variable {P : ∀ a : Index, TopologicalSpace (stage a) → Prop} (H : HasStageExtension P)

include H

/-- A supplied extension construction yields actual globally coherent controlled topologies. -/
theorem exists_coherent_topologies :
    ∃ t : ∀ a : Index, TopologicalSpace (stage a), (∀ a, P a (t a)) ∧
      ∀ a b (hab : a ≤ b), @IsOpenEmbedding (stage a) (stage b) (t a) (t b)
        (fun p ↦ ⟨p.val, monotone_stage hab p.property⟩) := by
  let Q (a : Index) (t : ∀ b, b < a → TopologicalSpace (stage b))
      (s : TopologicalSpace (stage a)) : Prop := P a s ∧
    ∀ b (hb : b < a), @IsOpenEmbedding (stage b) (stage a) (t b hb) s
      (fun p ↦ ⟨p.val, monotone_stage hb.le p.property⟩)
  obtain ⟨t, ht⟩ := exists_wellFounded_recursive_choice Q (by
    intro a t ih
    apply H a t (fun b hb ↦ (ih b hb).1)
    intro b c hb hc hbc
    rcases hbc.eq_or_lt with rfl | hbc
    · let := t b hb
      exact IsOpenEmbedding.id
    · exact (ih c hc).2 b hbc)
  refine ⟨t, fun a ↦ (ht a).1, ?_⟩
  intro a b hab
  rcases hab.eq_or_lt with rfl | hab
  · let := t a
    exact IsOpenEmbedding.id
  · exact (ht b).2 a hab

end HasStageExtension

end TopologyByExample.GoodManifold
end

/-! ## Passing completed-stage controls to the next old stage -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- The old origins present strictly before a new stage. -/
abbrev OldOriginIndex (a : Index) := {b : PositiveIndex // b.val < a}

instance (a : Index) : Countable (OldOriginIndex a) := by
  let f : OldOriginIndex a → Iio a := fun b ↦ ⟨b.val.val, b.property⟩
  have hf : Function.Injective f := fun _ _ h ↦ Subtype.ext (Subtype.ext
    (congrArg (fun b : Iio a ↦ b.val) h))
  exact hf.countable

/-- Literal old origins in a constructed old topology. -/
def EarlierStages.oldOrigin {a : Index} (D : EarlierStages a) (b : OldOriginIndex a) : (D).Old :=
  ⟨origin b.val, b.property⟩

/-- Distinct old labels give distinct literal origin points. -/
theorem EarlierStages.injective_oldOrigin {a : Index} (D : EarlierStages a) :
    Function.Injective D.oldOrigin := by
  intro b c h
  exact Subtype.ext (congrArg Prod.fst (Sum.inr.inj
    (congrArg (fun p : D.Old ↦ p.val) h)))

/-- Local controls and coherent inclusions supply all inputs to the old-stage construction. -/
def earlierStages (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : Index)
    (t : ∀ b, b < a → TopologicalSpace (stage b))
    (ht : ∀ b (hb : b < a), LocalControl G S b (t b hb)) (hc : CoherentBefore a t) :
    EarlierStages a where
  topology b := t b.val b.property
  chart b := Classical.choice (ht b.val b.property).plane
  openEmbedding b c h := hc b.val c.val b.property c.property h
  stripEmbedding b := (ht b.val b.property).stripEmbedding
  longitudeContinuous b := by
    let := t b.val b.property
    exact (ht b.val b.property).blowdownContinuous.fst

namespace LocalControl

variable (G : ClubGuessingStarSequence) (S : StationaryLevels) (a : Index)
  (t : ∀ b, b < a → TopologicalSpace (stage b))
  (ht : ∀ b (hb : b < a), LocalControl G S b (t b hb)) (hc : CoherentBefore a t)

local notation "D" => earlierStages G S a t ht hc

/-- The controlled earlier blowdowns give a continuous blowdown on the actual old part. -/
theorem continuous_old_blowdown : Continuous (fun p : (D).Old ↦ blowdown p.val) :=
  (D).continuous_blowdown fun b ↦ (ht b.val b.property).blowdownContinuous

/-- The native strip remains dense in the actual old topology. -/
theorem denseRange_old_strip : DenseRange ((D).piece none) :=
  (D).denseRange_strip fun b ↦ (ht b.val b.property).stripDense

/-- The old origins are precisely the literal origin set in the old carrier. -/
theorem range_oldOrigin : range (D).oldOrigin =
    {p : (D).Old | ∃ b : PositiveIndex, p.val = origin b} := by
  ext p
  constructor
  · rintro ⟨b, rfl⟩
    exact ⟨b.val, rfl⟩
  · rintro ⟨b, hb⟩
    have hba : b.val < a := by
      have hp := p.property
      rw [hb] at hp
      exact hp
    exact ⟨⟨b, hba⟩, Subtype.ext hb.symm⟩

/-- The entire old origin set is closed in the constructed old topology. -/
theorem isClosed_old_origins : IsClosed (range (D).oldOrigin) := by
  rw [range_oldOrigin]
  exact (D).isClosed_originSet fun b ↦ (ht b.val b.property).originsClosed

/-- With its actual induced topology the countable old origin set embeds closedly. -/
theorem isClosedEmbedding_oldOrigin :
    @IsClosedEmbedding (OldOriginIndex a) (D).Old
      (TopologicalSpace.induced (D).oldOrigin inferInstance) inferInstance (D).oldOrigin := by
  let : TopologicalSpace (OldOriginIndex a) :=
    TopologicalSpace.induced (D).oldOrigin inferInstance
  exact ⟨⟨.induced _, (D).injective_oldOrigin⟩, isClosed_old_origins G S a t ht hc⟩

/-- Earlier lower-rank neighborhoods remain lower-rank neighborhoods in the old part. -/
theorem old_lower_neighbourhood (b : OldOriginIndex a) :
    ∃ U : Set (D).Old, IsOpen U ∧ (D).oldOrigin b ∈ U ∧
      ∀ c : OldOriginIndex a, (D).oldOrigin c ∈ U →
        c = b ∨ S.level c.val.val < S.level b.val.val := by
  let i : Iio a := ⟨b.val.val, b.property⟩
  obtain ⟨V, hV, hbV, hlow⟩ := (ht b.val.val b.property).lowerOriginNeighbourhood b.val le_rfl
  refine ⟨(D).piece (some i) '' V, ((D).isOpenEmbedding_piece (some i)).isOpenMap V hV,
    ⟨stageOriginPoint b.val.val b.val le_rfl, hbV, rfl⟩, ?_⟩
  intro c hcU
  obtain ⟨p, hp, he⟩ := hcU
  have hep : p.val = origin c.val := congrArg (fun p : (D).Old ↦ p.val) he
  have hcb : c.val.val ≤ b.val.val := by
    have hs := p.property
    rw [hep] at hs
    exact hs
  have hcp : stageOriginPoint b.val.val c.val hcb = p := Subtype.ext hep.symm
  have hcV : stageOriginPoint b.val.val c.val hcb ∈ V := by rwa [hcp]
  rcases hlow c.val hcb hcV with h | h
  · exact Or.inl (Subtype.ext h)
  · exact Or.inr h

/-- Origins at or above a prescribed rank form a closed forbidden set in the old stage. -/
theorem isClosed_old_upper_rank (n : ℕ) :
    IsClosed ((D).oldOrigin '' {b : OldOriginIndex a | n ≤ S.level b.val.val}) :=
  isClosed_upper_origin_rank (D).oldOrigin (fun b ↦ S.level b.val.val)
    (isClosed_old_origins G S a t ht hc) (old_lower_neighbourhood G S a t ht hc) n

/-- Every point of a lower-rank fibre avoids the forbidden upper-rank origins. -/
theorem old_fibre_avoids_upper_rank (n : ℕ) (b : OldOriginIndex a)
    (hb : S.level b.val.val < n) (r : Fibre) :
    (⟨fibrePoint b.val r, b.property⟩ : (D).Old) ∉
      (D).oldOrigin '' {c : OldOriginIndex a | n ≤ S.level c.val.val} := by
  rintro ⟨c, hc, he⟩
  have heq : c.val = b.val :=
    congrArg Prod.fst (Sum.inr.inj (congrArg (fun p : (D).Old ↦ p.val) he))
  exact (not_le_of_gt hb) (heq ▸ hc)

/-- The standard retained fibre chart transports openly into the old topology. -/
theorem old_fibre_chart (b : OldOriginIndex a) :
    ∃ j : PrueferAttachment.Attached PrueferAttachment.planeSlit → (D).Old,
      IsOpenEmbedding j ∧ ∀ r : Fibre,
        j (PrueferAttachment.fibre PrueferAttachment.planeSlit r) =
          (⟨fibrePoint b.val r, b.property⟩ : (D).Old) := by
  let i : Iio a := ⟨b.val.val, b.property⟩
  obtain ⟨j, hj, hf⟩ := (ht b.val.val b.property).fibreCharts b.val le_rfl
  refine ⟨(D).piece (some i) ∘ j, ((D).isOpenEmbedding_piece (some i)).comp hj, ?_⟩
  intro r
  exact congrArg ((D).piece (some i)) (hf r)

end LocalControl

end TopologyByExample.GoodManifold
end

/-! ## Assembling coherent planar stages -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

/-- Actual topologies and plane charts on the fixed stage carriers. -/
structure StageData where
  /-- The constructed topology at each completed stage. -/
  topology : ∀ a : Index, TopologicalSpace (stage a)
  /-- A global plane chart, needed for the following attachment. -/
  chart : ∀ a : Index, @Homeomorph (stage a) (ℝ × ℝ) (topology a) inferInstance
  /-- Earlier stages remain open with their existing topology. -/
  openEmbedding : ∀ a b (h : a ≤ b),
    @IsOpenEmbedding (stage a) (stage b) (topology a) (topology b)
      (fun x ↦ ⟨x.val, monotone_stage h x.property⟩)

namespace StageData

variable (D : StageData)

/-- The supplied stage family as coherent open-union data. -/
def unionData : CoherentOpenUnion.Data Carrier Index where
  stage := stage
  monotone := monotone_stage
  cover := cover_stage
  topology := D.topology
  openEmbedding := D.openEmbedding

/-- The eventual topology is the coherent open union of the actual stages. -/
abbrev Space := D.unionData.Space

/-- A stage with its specified topology. -/
abbrev Stage (a : Index) := D.unionData.Stage a

/-- The specified plane homeomorphism of a stage. -/
def planeChart (a : Index) : D.Stage a ≃ₜ (ℝ × ℝ) := D.chart a

instance stageT2 (a : Index) : T2Space (D.Stage a) :=
  (Homeomorph.t2Space_iff (D.planeChart a)).2 inferInstance

instance stageFirstCountable (a : Index) : FirstCountableTopology (D.Stage a) :=
  (D.planeChart a).isInducing.firstCountableTopology

instance stageLocallyCompact (a : Index) : LocallyCompactSpace (D.Stage a) :=
  (D.planeChart a).isOpenEmbedding.locallyCompactSpace

instance stageLocallyInjectivelyPathConnected (a : Index) : LocallyInjectivelyPathConnectedSpace
    (D.Stage a) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (D.planeChart a)).2
    locallyInjectivelyPathConnectedSpace_of_normedSpace

instance : Nonempty D.Space := by
  let p : D.Stage zero := (D.planeChart zero).symm (0, 0)
  exact ⟨D.unionData.inclusion zero p⟩

/-- Every point has an open neighbourhood homeomorphic to the plane. -/
theorem locallyEuclidean (x : D.Space) :
    ∃ U : Set D.Space, IsOpen U ∧ x ∈ U ∧ Nonempty (U ≃ₜ (ℝ × ℝ)) := by
  obtain ⟨a, y, rfl⟩ := D.unionData.exists_stage x
  let e := D.unionData.isOpenEmbedding_inclusion a
  exact ⟨range (D.unionData.inclusion a), e.isOpen_range, mem_range_self y,
    ⟨e.isEmbedding.toHomeomorph.symm.trans (D.planeChart a)⟩⟩

/-- Open plane charts give an open arc-connected neighbourhood basis. -/
instance : LocallyInjectivelyPathConnectedSpace D.Space := by
  constructor
  intro x U hU hx
  obtain ⟨a, y, rfl⟩ := D.unionData.exists_stage x
  exact LocallyInjectivelyPathConnectedSpace.exists_open_image
    (D.unionData.isOpenEmbedding_inclusion a) y hU hx

/-- Two points belong to one plane stage and can be joined by an arc there. -/
instance : InjectivelyPathConnectedSpace D.Space := by
  constructor
  intro x y hxy
  obtain ⟨a, p, q, rfl, rfl⟩ := D.unionData.exists_common_stage x y
  have hpq : p ≠ q := fun h ↦ hxy (congrArg (D.unionData.inclusion a) h)
  let : InjectivelyPathConnectedSpace (D.Stage a) :=
    (Homeomorph.injectivelyPathConnectedSpace_iff (D.planeChart a)).2
      injectivelyPathConnectedSpace_of_real_vector_space
  obtain ⟨c, hc⟩ := InjectivelyPathConnectedSpace.exists_injective_path p q hpq
  exact ⟨c.map (D.unionData.continuous_inclusion a),
    (D.unionData.isOpenEmbedding_inclusion a).injective.comp hc⟩

/-- The separation and local properties follow before the global normality proof. -/
theorem local_properties :
    T2Space D.Space ∧ FirstCountableTopology D.Space ∧ LocallyCompactSpace D.Space ∧
    InjectivelyPathConnectedSpace D.Space ∧ LocallyInjectivelyPathConnectedSpace D.Space :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance, inferInstance⟩

end StageData

end TopologyByExample.GoodManifold
end

/-! ## The closed origin subspace in the coherent surface -/

noncomputable section
open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable {G : ClubGuessingStarSequence} {S : StationaryLevels}
variable (D : StageData) (P : OriginProfile G S)

/-- The positive origins present in a bounded stage. -/
abbrev PositiveInitial (a : Index) := {b : P.PositiveSpace // (b.val : Index) ≤ a}

/-- The bounded positive initial segment is open in the positive ordinal topology. -/
theorem isOpenEmbedding_positiveInitial (a : Index) :
    IsOpenEmbedding (Subtype.val : PositiveInitial P a → P.PositiveSpace) :=
  ((P.isClopen_initial a).isOpen.preimage continuous_subtypeVal).isOpenEmbedding_subtypeVal

/-- The bounded origin copy in a completed plane stage. -/
def stageOrigin (a : Index) (b : PositiveInitial P a) : D.Stage a :=
  ⟨origin ⟨b.val.val, b.val.property⟩, b.property⟩

/-- The origin copy in the eventual coherent union. -/
def originMap (a : P.PositiveSpace) : D.Space := origin ⟨a.val, a.property⟩

/-- The origin map is injective already at the level of carriers. -/
theorem injective_originMap : Function.Injective (originMap D P) := by
  intro a b h
  apply Subtype.ext
  exact congrArg (fun p : PositiveIndex × Fibre ↦ p.1.val) (Sum.inr.inj h)

/-- The origin-copy statement retained by the individual attachments. -/
structure OriginStageData : Prop where
  /-- Each bounded origin copy is a closed embedding into its plane stage. -/
  closedEmbedding : ∀ a : Index, IsClosedEmbedding (stageOrigin D P a)

namespace OriginStageData

variable {D P} (O : OriginStageData D P)

include O

/-- Local continuity of the origin copies gives global continuity. -/
theorem continuous_originMap : Continuous (originMap D P) := by
  constructor
  intro U hU
  rw [isOpen_iff_forall_mem_open]
  intro x hx
  let a : Index := x.val
  let W : Set (PositiveInitial P a) :=
    (fun b ↦ D.unionData.inclusion a (stageOrigin D P a b)) ⁻¹' U
  have hW : IsOpen W := hU.preimage
    ((D.unionData.continuous_inclusion a).comp (O.closedEmbedding a).continuous)
  refine ⟨Subtype.val '' W, ?_,
    (isOpenEmbedding_positiveInitial P a).isOpenMap W hW, ?_⟩
  · rintro y ⟨b, hb, rfl⟩
    exact hb
  · exact ⟨⟨x, le_rfl⟩, hx, rfl⟩

omit O in
/-- A stage trace of an origin image is the corresponding bounded origin image. -/
theorem preimage_originMap_image (a : Index) (C : Set P.PositiveSpace) :
    D.unionData.inclusion a ⁻¹' (originMap D P '' C) =
      stageOrigin D P a '' ((Subtype.val : PositiveInitial P a → P.PositiveSpace) ⁻¹' C) := by
  ext y
  constructor
  · rintro ⟨b, hb, he⟩
    have hba : (b.val : Index) ≤ a := by
      change origin ⟨b.val, b.property⟩ ∈ stage a
      rw [show origin ⟨b.val, b.property⟩ = y.val from he]
      exact y.property
    exact ⟨⟨b, hba⟩, hb, Subtype.ext he⟩
  · rintro ⟨b, hb, he⟩
    exact ⟨b.val, hb, congrArg Subtype.val he⟩

/-- Closedness of the bounded copies gives closedness of the entire origin map. -/
theorem isClosedMap_originMap : IsClosedMap (originMap D P) := by
  intro C hC
  rw [← isOpen_compl_iff, D.unionData.isOpen_iff]
  intro a
  rw [preimage_compl, isOpen_compl_iff, preimage_originMap_image (D := D) (P := P)]
  exact (O.closedEmbedding a).isClosedMap _ (hC.preimage continuous_subtypeVal)

/-- The positive ordinal origin space embeds as a closed subspace of the coherent surface. -/
theorem isClosedEmbedding_originMap : IsClosedEmbedding (originMap D P) :=
  .of_continuous_injective_isClosedMap O.continuous_originMap
    (injective_originMap D P) O.isClosedMap_originMap

/-- The coherent surface fails countable metacompactness. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace D.Space := by
  intro h
  let := h
  exact P.positive_not_countablyMetacompactSpace
    O.isClosedEmbedding_originMap.countablyMetacompactSpace

/-- The coherent surface fails complete normality. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace D.Space := by
  intro h
  let := h
  exact P.positive_not_completelyNormalSpace
    O.isClosedEmbedding_originMap.isEmbedding.isInducing.completelyNormalSpace

end OriginStageData

end TopologyByExample.GoodManifold
end

/-! ## The topology actually induced on the origins -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold.StageData

variable (D : StageData)

/-- Positive indices with the topology induced by their actual origins. -/
def PositiveOrigins (_D : StageData) := PositiveIndex

/-- The literal origin map, before placing any topology on its domain. -/
def literalOrigin (a : D.PositiveOrigins) : D.Space := origin a

instance : TopologicalSpace D.PositiveOrigins :=
  TopologicalSpace.induced D.literalOrigin inferInstance

/-- Different positive indices label different origins. -/
theorem injective_literalOrigin : Function.Injective D.literalOrigin := by
  intro a b h
  exact congrArg Prod.fst (Sum.inr.inj h)

/-- The prescribed positive-origin topology is precisely the subspace topology. -/
theorem isEmbedding_literalOrigin : IsEmbedding D.literalOrigin :=
  ⟨.induced _, D.injective_literalOrigin⟩

/-- The full ordinal carrier with the topology induced on the positive part and isolated zero. -/
def OriginOrdinals (_D : StageData) := Index

instance : LinearOrder D.OriginOrdinals := inferInstanceAs (LinearOrder Index)

/-- Inclusion of the positive indices into the full ordinal carrier. -/
def positiveVal (a : D.PositiveOrigins) : D.OriginOrdinals := a.val

instance : TopologicalSpace D.OriginOrdinals :=
  TopologicalSpace.coinduced D.positiveVal inferInstance

/-- All openness is detected on the positive subspace; zero imposes no extra condition. -/
theorem isOpen_originOrdinals_iff (U : Set D.OriginOrdinals) :
    IsOpen U ↔ IsOpen (D.positiveVal ⁻¹' U) := Iff.rfl

/-- All closedness is likewise detected on the positive subspace. -/
theorem isClosed_originOrdinals_iff (C : Set D.OriginOrdinals) :
    IsClosed C ↔ IsClosed (D.positiveVal ⁻¹' C) := isClosed_coinduced

/-- Inclusion preserves the original positive-origin topology as an open subspace. -/
theorem isOpenEmbedding_positiveVal : IsOpenEmbedding D.positiveVal := by
  have hinj : Function.Injective D.positiveVal := fun _ _ h ↦ Subtype.ext h
  apply IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_coinduced_rng hinj
  intro U hU
  rw [D.isOpen_originOrdinals_iff, hinj.preimage_image]
  exact hU

/-- The inclusion has exactly the positive ordinal range. -/
theorem range_positiveVal : range D.positiveVal = {a : D.OriginOrdinals | zero < (a : Index)} := by
  ext a
  exact ⟨fun ⟨b, hb⟩ ↦ hb ▸ b.property, fun ha ↦ ⟨⟨a, ha⟩, rfl⟩⟩

/-- The added zero is an isolated clopen point. -/
theorem isClopen_originZero : IsClopen ({zero} : Set D.OriginOrdinals) := by
  have he : D.positiveVal ⁻¹' ({zero} : Set D.OriginOrdinals) = ∅ := by
    ext a
    exact ⟨fun h ↦ (ne_of_gt a.property h).elim, False.elim⟩
  exact ⟨(D.isClosed_originOrdinals_iff _).mpr (he ▸ isClosed_empty),
    (D.isOpen_originOrdinals_iff _).mpr (he ▸ isOpen_empty)⟩

/-- Continuous longitude makes every bounded ordinal initial segment clopen. -/
theorem isClopen_originInitial
    (hlongitude : Continuous (fun p : D.Space ↦ longitude p)) (a : Index) :
    IsClopen {b : D.OriginOrdinals | (b : Index) ≤ a} := by
  have hc : Continuous (fun b : D.PositiveOrigins ↦ cut b.val) :=
    hlongitude.comp D.isEmbedding_literalOrigin.continuous
  constructor
  · rw [D.isClosed_originOrdinals_iff]
    have he : D.positiveVal ⁻¹' {b : D.OriginOrdinals | (b : Index) ≤ a} =
        {b : D.PositiveOrigins | cut b.val ≤ cut a} := by
      ext b
      exact strictMono_cut.le_iff_le.symm
    rw [he]
    exact isClosed_le hc continuous_const
  · rw [D.isOpen_originOrdinals_iff]
    have he : D.positiveVal ⁻¹' {b : D.OriginOrdinals | (b : Index) ≤ a} =
        {b : D.PositiveOrigins | cut b.val < cut (next a)} := by
      ext b
      exact (strictMono_cut.lt_iff_lt.trans (lt_next_iff b.val a)).symm
    rw [he]
    exact isOpen_lt hc continuous_const

/-- Every open set of the ordinal topology has an actual ambient open origin trace. -/
theorem exists_open_origin_trace {U : Set D.OriginOrdinals} (hU : IsOpen U) :
    ∃ V : Set D.Space, IsOpen V ∧ D.literalOrigin ⁻¹' V = D.positiveVal ⁻¹' U := by
  exact D.isEmbedding_literalOrigin.isInducing.isOpen_iff.mp
    ((D.isOpen_originOrdinals_iff U).mp hU)

end TopologyByExample.GoodManifold.StageData
end

/-! ## Recovering the ordinal profile from the surface -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

/-- Geometric controls sufficient to recover the actual ordinal origin topology. -/
structure InducedOriginControl (D : StageData) (G : ClubGuessingStarSequence)
    (S : StationaryLevels) : Prop where
  /-- The actual longitude is continuous. -/
  longitudeContinuous : Continuous (fun p : D.Space ↦ longitude p)
  /-- Every origin has an ambient neighborhood meeting only itself and lower ranks. -/
  lowerNeighbourhood : ∀ a : PositiveIndex, ∃ V : Set D.Space,
    IsOpen V ∧ (show D.Space from origin a) ∈ V ∧
      ∀ b : PositiveIndex, (show D.Space from origin b) ∈ V →
        b = a ∨ S.level b.val < S.level a.val
  /-- The selected compact old fibre heads converge to the actual new origin. -/
  compactTail : ∀ (a : LimitStage) (K : Set Fibre), IsCompact K →
    ∀ U ∈ 𝓝 (show D.Space from origin (positiveLimit G a)), ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (fun t : Fibre ↦ (fibrePoint (positiveLadder G a j) t : D.Space)) '' K ⊆ U

namespace InducedOriginControl

variable {D : StageData} {G : ClubGuessingStarSequence} {S : StationaryLevels}
  (H : InducedOriginControl D G S)

include H

/-- Ambient lower-rank neighborhoods induce the required neighborhoods on the ordinal carrier. -/
theorem exists_lower_neighbourhood (a : D.OriginOrdinals) :
    ∃ U : Set D.OriginOrdinals, IsOpen U ∧ a ∈ U ∧
      ∀ b ∈ U, b = a ∨ S.level b < S.level a := by
  by_cases ha : a = zero
  · subst a
    exact ⟨{zero}, D.isClopen_originZero.isOpen, rfl, fun b hb ↦ Or.inl hb⟩
  · have hapos : zero < (a : Index) := lt_of_le_of_ne (zero_le a) (Ne.symm ha)
    obtain ⟨V, hV, haV, hVl⟩ := H.lowerNeighbourhood ⟨a, hapos⟩
    refine ⟨D.positiveVal '' (D.literalOrigin ⁻¹' V),
      D.isOpenEmbedding_positiveVal.isOpenMap _
        (hV.preimage D.isEmbedding_literalOrigin.continuous),
      ⟨⟨a, hapos⟩, haV, rfl⟩, ?_⟩
    rintro _ ⟨b, hb, rfl⟩
    rcases hVl b hb with h | h
    · exact Or.inl (congrArg Subtype.val h)
    · exact Or.inr h

/-- Compact-tail convergence gives ordinary convergence of selected ladder origins. -/
theorem origin_tail (a : LimitStage) {V : Set D.Space} (hV : IsOpen V)
    (haV : (show D.Space from origin (positiveLimit G a)) ∈ V) :
    ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        (show D.Space from origin (positiveLadder G a j)) ∈ V := by
  obtain ⟨k, hk⟩ := H.compactTail a {icoZero} isCompact_singleton V (hV.mem_nhds haV)
  exact ⟨k, fun j hj hlev ↦ hk j hj hlev ⟨icoZero, rfl, rfl⟩⟩

/-- Every induced ordinal neighborhood contains the selected ladder tail. -/
theorem ladder_tail (a : LimitStage) (U : Set D.OriginOrdinals)
    (hU : IsOpen U) (haU : (a.val : D.OriginOrdinals) ∈ U) :
    ∃ k : ℕ, ∀ j ≥ k,
      S.level ((G.ladder a).point (j + 1)) + 1 = S.level a →
        ((G.ladder a).point (j + 1) : D.OriginOrdinals) ∈ U := by
  obtain ⟨V, hV, htrace⟩ := D.exists_open_origin_trace hU
  have haV : (show D.Space from origin (positiveLimit G a)) ∈ V := by
    change (positiveLimit G a : D.PositiveOrigins) ∈ D.literalOrigin ⁻¹' V
    rw [htrace]
    exact haU
  obtain ⟨k, hk⟩ := H.origin_tail a hV haV
  refine ⟨k, fun j hj hlev ↦ ?_⟩
  change (positiveLadder G a j : D.PositiveOrigins) ∈ D.positiveVal ⁻¹' U
  rw [← htrace]
  exact hk j hj hlev

/-- The ordinal profile of the actual origin subspace, with an isolated zero adjoined. -/
def profile : OriginProfile G S where
  topology := inferInstanceAs (TopologicalSpace D.OriginOrdinals)
  initialClopen := D.isClopen_originInitial H.longitudeContinuous
  lowerNeighbourhood := H.exists_lower_neighbourhood
  ladderTail := H.ladder_tail

end InducedOriginControl

end TopologyByExample.GoodManifold
end

/-! ## Closed origin copies for the induced profile -/

noncomputable section
open Set Order Filter Topology TopologicalSpace

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

namespace StageData

variable (D : StageData)

/-- Closedness of the literal origin set is detected on the open completed stages. -/
theorem isClosed_originRange_of_stages
    (h : ∀ a : Index, IsClosed (D.unionData.inclusion a ⁻¹' range D.literalOrigin)) :
    IsClosed (range D.literalOrigin) := by
  rw [← isOpen_compl_iff, D.unionData.isOpen_iff]
  intro a
  rw [preimage_compl, isOpen_compl_iff]
  exact h a

end StageData

namespace InducedOriginControl

variable {D : StageData} {G : ClubGuessingStarSequence} {S : StationaryLevels}
  (H : InducedOriginControl D G S)

/-- The recovered positive profile has exactly the topology of the actual origins. -/
def positiveHomeomorph : D.PositiveOrigins ≃ₜ H.profile.PositiveSpace := by
  change D.PositiveOrigins ≃ₜ {a : D.OriginOrdinals // zero < (a : Index)}
  exact D.isOpenEmbedding_positiveVal.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr D.range_positiveVal)

/-- The identification preserves every ordinal label. -/
@[simp] theorem positiveHomeomorph_apply_val (a : D.PositiveOrigins) :
    ((H.positiveHomeomorph a).val : Index) = a.val := rfl

/-- The inverse identification also preserves every ordinal label. -/
@[simp] theorem positiveHomeomorph_symm_val (a : H.profile.PositiveSpace) :
    (H.positiveHomeomorph.symm a).val = (a.val : Index) := by
  exact congrArg (fun b : H.profile.PositiveSpace ↦ (b.val : Index))
    (H.positiveHomeomorph.apply_symm_apply a)

/-- The profile's origin map is the actual subspace embedding. -/
theorem isEmbedding_originMap : IsEmbedding (originMap D H.profile) := by
  convert D.isEmbedding_literalOrigin.comp H.positiveHomeomorph.symm.isEmbedding using 1
  funext a
  exact congrArg (fun b : PositiveIndex ↦ (origin b : D.Space))
    (Subtype.ext (H.positiveHomeomorph_symm_val a).symm)

/-- The profile map and the literal map have the same ambient range. -/
theorem range_originMap : range (originMap D H.profile) = range D.literalOrigin := by
  ext p
  constructor
  · rintro ⟨a, rfl⟩
    exact ⟨⟨a.val, a.property⟩, rfl⟩
  · rintro ⟨a, rfl⟩
    exact ⟨⟨a.val, a.property⟩, rfl⟩

/-- Closedness of the actual origin set gives a closed embedding of the positive profile. -/
theorem isClosedEmbedding_originMap (hclosed : IsClosed (range D.literalOrigin)) :
    IsClosedEmbedding (originMap D H.profile) :=
  ⟨H.isEmbedding_originMap, H.range_originMap.symm ▸ hclosed⟩

/-- Every bounded origin copy is a closed embedding in its actual plane stage. -/
theorem originStageData (hclosed : IsClosed (range D.literalOrigin)) :
    OriginStageData D H.profile where
  closedEmbedding a := by
    have hi : IsClosedEmbedding
        (Subtype.val : PositiveInitial H.profile a → H.profile.PositiveSpace) :=
      ((H.profile.isClopen_initial a).isClosed.preimage
        continuous_subtypeVal).isClosedEmbedding_subtypeVal
    apply IsClosedEmbedding.of_comp
      (hg := (D.unionData.isOpenEmbedding_inclusion a).isEmbedding)
    exact (H.isClosedEmbedding_originMap hclosed).comp hi

end InducedOriginControl

end TopologyByExample.GoodManifold
end

end

end _Consolidated_004
