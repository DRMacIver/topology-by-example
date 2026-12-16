/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver, Evgenii Pavlov
-/
module

public import Mathlib.Topology.ContinuousMap.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Irreducible
public import Mathlib.Topology.UniformSpace.CompactConvergence
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# `TopologyByExample.Theorems.SparseTwin042`

Sparse DAG bundle of 7 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenTranslationSwap
section _Consolidated_001

/-!
# Swapping a clopen piece, and a coordinate swap against a one-coordinate twist

Two general facts about homeomorphism groups, used for power spaces.

* In a Hausdorff zero-dimensional space in which every point can be carried to every other point
  by a homeomorphism, every open set `W` has the property that the homeomorphisms supported in
  `W` act transitively on `W`. Given `a ≠ b` in `W` and a homeomorphism `τ` with `τ a = b`, pick
  a clopen set `A ∋ a` inside `W` so small that `A` and `τ '' A` are disjoint and lie in `W`;
  the map equal to `τ` on `A`, to `τ⁻¹` on `τ '' A` and to the identity elsewhere is a
  homeomorphism supported in `W` sending `a` to `b`. Hence such a space is strongly locally
  homogeneous.
* If a power `ι → Y` has two distinct indices and `Y` has a homeomorphism moving some point,
  then the homeomorphism group of `ι → Y` is not abelian: the swap of the two coordinates does
  not commute with the map applying the homeomorphism in one coordinate only.

Short standard arguments; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

open Topology Set

variable {X : Type*} [TopologicalSpace X]

/-- The homeomorphism equal to `τ` on a clopen set `A`, to `τ⁻¹` on the clopen set `τ '' A`
(assumed disjoint from `A`) and to the identity elsewhere. -/
noncomputable def clopenSwap (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) : X ≃ₜ X := by
  classical
  have hB : IsClopen (τ.symm ⁻¹' A) := hA.preimage τ.symm.continuous
  let f : X → X := fun z ↦ if z ∈ A then τ z else if τ.symm z ∈ A then τ.symm z else z
  have hinv : ∀ z, f (f z) = z := by
    intro z
    by_cases hz : z ∈ A
    · have h1 : τ z ∉ A := hdisj z hz
      simp [f, hz, h1]
    · by_cases hz' : τ.symm z ∈ A
      · simp [f, hz, hz']
      · simp [f, hz, hz']
  have hcont : Continuous f := by
    refine Continuous.if (fun z hz ↦ ?_) τ.continuous ?_
    · simp [hA.frontier_eq] at hz
    · refine Continuous.if (fun z hz ↦ ?_) τ.symm.continuous continuous_id
      have hfr : frontier {a | τ.symm a ∈ A} = ∅ := hB.frontier_eq
      simp [hfr] at hz
  exact
    { toFun := f
      invFun := f
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }

/-- On `A`, `clopenSwap` acts as `τ`. -/
theorem clopenSwap_apply_of_mem (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) {z : X} (hz : z ∈ A) : clopenSwap τ A hA hdisj z = τ z := by
  simp [clopenSwap, hz]

/-- Off `A` and `τ '' A`, `clopenSwap` is the identity. -/
theorem clopenSwap_apply_of_not_mem (τ : X ≃ₜ X) (A : Set X) (hA : IsClopen A)
    (hdisj : ∀ z ∈ A, τ z ∉ A) {z : X} (hz : z ∉ A) (hz' : τ.symm z ∉ A) :
    clopenSwap τ A hA hdisj z = z := by
  simp [clopenSwap, hz, hz']

/-- A Hausdorff zero-dimensional space whose homeomorphism group acts transitively is strongly
locally homogeneous; in fact every open set can serve as its own neighbourhood `U`. -/
theorem stronglyLocallyHomogeneousSpace_of_zeroDimensional [T2Space X]
    [ZeroDimensionalSpace X] (htrans : ∀ a b : X, ∃ τ : X ≃ₜ X, τ a = b) :
    StronglyLocallyHomogeneousSpace X := by
  refine ⟨fun x W hW hxW ↦ ⟨W, hW, hxW, subset_rfl, fun a ha b hb ↦ ?_⟩⟩
  by_cases hab : a = b
  · exact ⟨Homeomorph.refl X, hab, fun _ _ ↦ rfl⟩
  obtain ⟨τ, hτ⟩ := htrans a b
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := t2_separation hab
  have hN : IsOpen (P ∩ W ∩ τ ⁻¹' (W ∩ Q)) :=
    (hP.inter hW).inter ((hW.inter hQ).preimage τ.continuous)
  obtain ⟨A, hA, haA, hAN⟩ :=
    exists_isClopen_mem_of_isOpen hN ⟨⟨haP, ha⟩, by simpa [hτ] using ⟨hb, hbQ⟩⟩
  have hAP : ∀ z ∈ A, z ∈ P := fun z hz ↦ (hAN hz).1.1
  have hAW : ∀ z ∈ A, z ∈ W := fun z hz ↦ (hAN hz).1.2
  have hτW : ∀ z ∈ A, τ z ∈ W ∧ τ z ∈ Q := fun z hz ↦ (hAN hz).2
  have hdisj : ∀ z ∈ A, τ z ∉ A := fun z hz hz' ↦
    hPQ.ne_of_mem (hAP _ hz') (hτW z hz).2 rfl
  refine ⟨clopenSwap τ A hA hdisj, ?_, fun z hz ↦ ?_⟩
  · rw [clopenSwap_apply_of_mem _ _ _ _ haA, hτ]
  · have hzA : z ∉ A := fun h ↦ hz (hAW z h)
    have hzA' : τ.symm z ∉ A := fun h ↦ hz (by simpa using (hτW _ h).1)
    exact clopenSwap_apply_of_not_mem _ _ _ _ hzA hzA'

/-- A product of zero-dimensional spaces is zero-dimensional. -/
theorem zeroDimensionalSpace_pi {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    [∀ i, ZeroDimensionalSpace (Y i)] : ZeroDimensionalSpace (∀ i, Y i) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis ?_
    (isTopologicalBasis_pi fun _ ↦ isTopologicalBasis_isClopen)
  rintro _ ⟨s, I, hs, rfl⟩
  rw [Set.pi_def]
  exact isClopen_biInter_finset fun i hi ↦ (hs i hi).preimage (continuous_apply i)

/-- In a product of homogeneous spaces the homeomorphism group acts transitively. -/
theorem pi_transitive {ι : Type*} {Y : ι → Type*} [∀ i, TopologicalSpace (Y i)]
    (h : ∀ i, ∀ a b : Y i, ∃ τ : Y i ≃ₜ Y i, τ a = b) (x y : ∀ i, Y i) :
    ∃ τ : (∀ i, Y i) ≃ₜ (∀ i, Y i), τ x = y := by
  choose τ hτ using fun i ↦ h i (x i) (y i)
  exact ⟨Homeomorph.piCongrRight τ, funext fun i ↦ hτ i⟩

/-- If `ι` has two distinct indices and `Y` has a homeomorphism moving a point, then the
homeomorphism group of `ι → Y` is not abelian. -/
theorem not_abelianHomeomorphismGroup_pi {ι Y : Type*} [TopologicalSpace Y] {i j : ι}
    (hij : i ≠ j) (φ : Y ≃ₜ Y) {y₀ : Y} (hy : φ y₀ ≠ y₀) :
    ¬ AbelianHomeomorphismGroup (ι → Y) := by
  classical
  intro h
  let S : (ι → Y) ≃ₜ (ι → Y) :=
    { toFun := fun z k ↦ z (Equiv.swap i j k)
      invFun := fun z k ↦ z (Equiv.swap i j k)
      left_inv := fun z ↦ funext fun k ↦ by simp
      right_inv := fun z ↦ funext fun k ↦ by simp
      continuous_toFun := continuous_pi fun k ↦ continuous_apply _
      continuous_invFun := continuous_pi fun k ↦ continuous_apply _ }
  let T : (ι → Y) ≃ₜ (ι → Y) :=
    Homeomorph.piCongrRight fun k ↦ if k = i then φ else Homeomorph.refl Y
  have hT (z : ι → Y) (k : ι) : T z k = if k = i then φ (z k) else z k := by
    by_cases hk : k = i <;> simp [T, hk]
  have he := congrFun (congrArg (fun f : (ι → Y) ≃ₜ (ι → Y) ↦ (f : (ι → Y) → ι → Y))
    (h.out S T)) fun _ ↦ y₀
  have hj := congrFun he j
  simp only [Homeomorph.trans_apply, hT] at hj
  simp only [hij.symm, ↓reduceIte, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
    Equiv.swap_apply_right, S, hT] at hj
  exact hy hj.symm

end TopologyByExample.OpenProblems.Solutions.ClopenTranslationSwap

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableEndomorphisms
section _Consolidated_002

/-!
# Spaces with countably many continuous self-maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- There are at most countably many continuous endomorphisms of the space. -/
class CountableEndomorphisms (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countability of the set of continuous self-maps. -/
  out : Countable C(X, X)

/-- Conjugation identifies the sets of continuous self-maps. -/
theorem Homeomorph.countableEndomorphisms_iff (e : X ≃ₜ Y) :
    CountableEndomorphisms X ↔ CountableEndomorphisms Y := by
  let f := e.continuousMapCongr e
  constructor
  · intro h
    have := h.out
    exact ⟨f.symm.injective.countable⟩
  · intro h
    have := h.out
    exact ⟨f.injective.countable⟩

/-- On a finite space there are only finitely many functions to begin with. -/
theorem countableEndomorphisms_of_finite [Finite X] : CountableEndomorphisms X :=
  ⟨Function.Injective.countable (f := fun f : C(X, X) ↦ (f : X → X))
    (fun _ _ h ↦ DFunLike.coe_injective h)⟩

/-- Constant maps detect every point. -/
theorem countable_of_countableEndomorphisms [h : CountableEndomorphisms X] : Countable X := by
  have := h.out
  exact Function.Injective.countable (f := ContinuousMap.const X)
    (fun x _ he ↦ DFunLike.congr_fun he x)

/-- Homeomorphisms form a subset of the continuous self-maps. -/
theorem countableHomeos_of_countableEndomorphisms [h : CountableEndomorphisms X] :
    CountableHomeomorphismGroup X := by
  have := h.out
  exact ⟨Function.Injective.countable (f := fun g : X ≃ₜ X ↦ g.toContinuousMap)
    (fun _ _ he ↦ Homeomorph.ext fun x ↦ DFunLike.congr_fun he x)⟩

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountableSharpAction
section _Consolidated_003

/-!
# Counting autohomeomorphisms of uniquely homogeneous spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

/-- In a nonempty uniquely homogeneous space evaluation at one point determines
the entire homeomorphism. -/
theorem countable_uniquelyHomogeneous_countableHomeo {X : Type*} [TopologicalSpace X]
    [Countable X] [UniquelyHomogeneousSpace X] : CountableHomeomorphismGroup X := by
  rcases isEmpty_or_nonempty X with h | h
  · have : Subsingleton (X ≃ₜ X) := ⟨fun f g ↦ Homeomorph.ext fun x ↦ isEmptyElim x⟩
    exact ⟨inferInstance⟩
  obtain ⟨x⟩ := h
  exact ⟨Function.Injective.countable (f := fun g : X ≃ₜ X ↦ g x) fun f g he ↦
    (UniquelyHomogeneousSpace.out x (g x)).unique he rfl⟩

end TopologyByExample.HomeoGroups

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.LocalReturn
section _Consolidated_004

/-!
# Delaying the return of a nonisolated point

Strong local homogeneity allows successive perturbations of a homeomorphism
away from the first finitely many points of an orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.HomeoGroups

/-- In any neighbourhood of a nonisolated point, a supported homeomorphism can
prevent that point from returning for any prescribed finite number of steps. -/
theorem exists_local_nonreturn {X : Type*} [TopologicalSpace X] [T1Space X]
    [StronglyLocallyHomogeneousSpace X] (p : X) (hp : ¬ IsOpen ({p} : Set X))
    (U : Set X) (hu : U ∈ 𝓝 p) (n : ℕ) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∀ i : ℕ, 0 < i → i ≤ n → f^[i] p ≠ p := by
  induction n with
  | zero => exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, fun i hi hi' ↦ by omega⟩
  | succ n ih =>
    obtain ⟨f, hf, hn⟩ := ih
    by_cases hr : f^[n + 1] p = p
    · let A := (fun i : ℕ ↦ f^[i] p) '' Icc 1 n
      have hpA : p ∉ A := by
        rintro ⟨i, hi, he⟩
        exact hn i hi.1 hi.2 he
      have ho : IsOpen (interior U \ A) := isOpen_interior.sdiff
        ((finite_Icc _ _).image _).isClosed
      obtain ⟨V, hv, hpv, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out p _ ho
        ⟨mem_interior_iff_mem_nhds.mpr hu, hpA⟩
      obtain ⟨q, hq, hne⟩ : ∃ q ∈ V, q ≠ p := by
        by_contra! h
        exact hp ((Subset.antisymm (show V ⊆ {p} from fun x hx ↦ h x hx)
          (singleton_subset_iff.mpr hpv)) ▸ hv)
      obtain ⟨k, hk, hfix⟩ := hm p hpv q hq
      refine ⟨f.trans k, ?_, ?_⟩
      · intro x hx
        rw [Homeomorph.trans_apply, hf x hx]
        exact hfix x (fun he ↦ hx (interior_subset (hsub he).1))
      have same (i : ℕ) (hi : i ≤ n) : (f.trans k)^[i] p = f^[i] p := by
        induction i with
        | zero => rfl
        | succ i ih =>
          rw [Function.iterate_succ_apply', ih (by omega), Function.iterate_succ_apply',
            Homeomorph.trans_apply]
          apply hfix
          intro hv'
          exact (hsub hv').2 ⟨i + 1, ⟨by omega, hi⟩, Function.iterate_succ_apply' _ _ _⟩
      intro i hi hle
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · rw [Function.iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← Function.iterate_succ_apply' (f : X → X) n p, hr, hk]
        exact hne
      · rw [same i (by omega)]
        exact hn i hi (by omega)
    · refine ⟨f, hf, fun i hi hle ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hle with rfl | hlt
      · exact hr
      · exact hn i hi (by omega)

end TopologyByExample.HomeoGroups

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.TorsionOrbits
section _Consolidated_005

/-!
# Open orbits and periodic homeomorphisms

An open orbit contains every point specialising to any of its elements. A finite-order
homeomorphism cannot carry a point strictly up the specialisation preorder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology

namespace TopologyByExample

/-- Open orbits and a torsion homeomorphism group imply symmetric specialisation. -/
theorem r0Space_of_openOrbits_torsion {X : Type*} [TopologicalSpace X]
    [OpenOrbitsSpace X] [TorsionHomeomorphismGroup X] : R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨e, he⟩ := specializes_iff_forall_open.mp h _ (OpenOrbitsSpace.out y)
    ⟨Homeomorph.refl X, rfl⟩
  obtain ⟨n, hn, hp⟩ := TorsionHomeomorphismGroup.out e
  have hs : e y ⤳ y := he.symm ▸ h
  have iter (k : ℕ) : (e : X → X)^[k] y ⤳ y := by
    induction k with
    | zero => exact specializes_rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply']
      exact (ih.map e.continuous).trans hs
  obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
  have back := (iter k).map e.continuous
  rw [← Function.iterate_succ_apply' (e : X → X) k y, hp, he] at back
  exact back

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.UnequalFactors
section _Consolidated_006

/-!
# Splitting homeomorphisms of products by cardinality

Let X be uncountable with all proper closed subsets countable, and let Y be
countable. Assume both are T₁ and hyperconnected. The horizontal fibres are
the minimal uncountable closed irreducible sets. Once a homeomorphism is
known to permute them, the rectangle property of irreducible sets forces
the vertical fibres to be preserved as a family too.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.HomeoGroups

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Homeomorphisms of the product act separately on the two factors. -/
@[expose] public def SplitsProduct (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] : Prop :=
  ∀ e : X × Y ≃ₜ X × Y, ∃ (f : X ≃ₜ X) (g : Y ≃ₜ Y), e = f.prodCongr g

private theorem rectangle {B : Set (X × Y)} (hB : IsClosed B) (hir : IsPreirreducible B)
    {p q : X × Y} (hp : p ∈ B) (hq : q ∈ B) : (p.1, q.2) ∈ B := by
  by_contra hn
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ :=
    isOpen_prod_iff.mp hB.isOpen_compl p.1 q.2 hn
  obtain ⟨z, hz, h1, h2⟩ := hir _ _ (hu.preimage continuous_fst)
    (hv.preimage continuous_snd) ⟨p, hp, hx⟩ ⟨q, hq, hy⟩
  exact hd (show z ∈ U ×ˢ V from ⟨h1, h2⟩) hz

variable [Uncountable X] [Countable Y] [PreirreducibleSpace X] [T1Space Y]
  (hc : ∀ A : Set X, IsClosed A → A ≠ univ → A.Countable)

include hc in
private theorem maps_line (e : X × Y ≃ₜ X × Y) (x : X) (y : Y) (u : X) :
    (e.symm (u, (e (x, y)).2)).2 = y := by
  let B := e '' (Prod.snd ⁻¹' {y})
  have hb : IsClosed B := e.isClosedMap _ (isClosed_singleton.preimage continuous_snd)
  have hi : IsPreirreducible B := by
    have he : (Prod.snd ⁻¹' {y} : Set (X × Y)) = (fun z ↦ (z, y)) '' univ := by
      ext ⟨a,b⟩
      simp [eq_comm]
    unfold B
    rw [he]
    exact (PreirreducibleSpace.isPreirreducible_univ.image _
      (continuous_id.prodMk continuous_const).continuousOn).image
      _ e.continuous.continuousOn
  let A := {z | (z, (e (x, y)).2) ∈ B}
  have hu : A = univ := by
    by_contra hn
    have ha := hc A (hb.preimage (continuous_id.prodMk continuous_const)) hn
    have hbc : B.Countable := (ha.prod (countable_univ (α := Y))).mono (by
      intro z hz
      exact ⟨rectangle hb hi hz (mem_image_of_mem e (show (x,y) ∈ Prod.snd ⁻¹' {y} from rfl)),
        mem_univ _⟩)
    have hsub : (univ : Set X) ⊆ Prod.fst '' (e ⁻¹' B) :=
      fun z _ ↦ ⟨(z,y), mem_image_of_mem e (show (z,y) ∈ Prod.snd ⁻¹' {y} from rfl), rfl⟩
    exact not_countable_univ (((hbc.preimage e.injective).image _).mono hsub)
  obtain ⟨p, hp, he⟩ := (show u ∈ A by rw [hu]; trivial)
  rw [← he, e.symm_apply_apply]
  exact hp

variable [PreirreducibleSpace Y] [T1Space X]

include hc in
private theorem first (e : X × Y ≃ₜ X × Y) (x : X) (y z : Y) :
    (e (x, y)).1 = (e (x, z)).1 := by
  let B := e '' (Prod.fst ⁻¹' {x})
  have hb : IsClosed B := e.isClosedMap _ (isClosed_singleton.preimage continuous_fst)
  have hi : IsPreirreducible B := by
    have he : (Prod.fst ⁻¹' {x} : Set (X × Y)) = Prod.mk x '' univ := by
      ext ⟨a,b⟩
      simp [eq_comm]
    unfold B
    rw [he]
    exact (PreirreducibleSpace.isPreirreducible_univ.image _
      (continuous_const.prodMk continuous_id).continuousOn).image _ e.continuous.continuousOn
  have hm (t : Y) : e (x,t) ∈ B := ⟨(x,t), rfl, rfl⟩
  obtain ⟨⟨u,v⟩, hp, he⟩ := rectangle hb hi (hm y) (hm z)
  change u = x at hp
  subst u
  have hv := maps_line hc e x z (e (x,y)).1
  rw [← he, e.symm_apply_apply] at hv
  change v = z at hv
  subst v
  exact (congrArg Prod.fst he).symm

include hc in
/-- Countability of proper closed sets distinguishes the factors intrinsically. -/
public theorem splits_of_countable_closed [Nonempty Y] : SplitsProduct X Y := by
  intro e
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  have fst (g : X × Y ≃ₜ X × Y) (a : X) :
      (g.symm ((g (a, y)).1, y)).1 = a := by
    rw [first hc _ _ y (g (a, y)).2, Prod.mk.eta, g.symm_apply_apply]
  let f : X ≃ₜ X :=
    { toFun := fun a ↦ (e (a, y)).1
      invFun := fun a ↦ (e.symm (a, y)).1
      left_inv := fst e
      right_inv := fst e.symm
      continuous_toFun := continuous_fst.comp (e.continuous.comp
        (continuous_id.prodMk continuous_const))
      continuous_invFun := continuous_fst.comp (e.symm.continuous.comp
        (continuous_id.prodMk continuous_const)) }
  let g : Y ≃ₜ Y :=
    { toFun := fun b ↦ (e (x, b)).2
      invFun := fun b ↦ (e.symm (x, b)).2
      left_inv := fun b ↦ maps_line hc e x b x
      right_inv := fun b ↦ maps_line hc e.symm x b x
      continuous_toFun := continuous_snd.comp (e.continuous.comp
        (continuous_const.prodMk continuous_id))
      continuous_invFun := continuous_snd.comp (e.symm.continuous.comp
        (continuous_const.prodMk continuous_id)) }
  refine ⟨f, g, Homeomorph.ext ?_⟩
  rintro ⟨a,b⟩
  refine Prod.ext (first hc e a b y) ?_
  exact g.symm.injective ((maps_line hc e a b x).trans (g.symm_apply_apply b).symm)

end TopologyByExample.HomeoGroups

end _Consolidated_006

-- Source: TopologyByExample.Theorems.UniformCompositionHomeoGroups
section _Consolidated_007

/-!
# Discontinuous composition from uniformly small homeomorphisms

Suppose that `X` embeds in a uniform space `Y`. A compact-open neighbourhood of the identity of
`Homeo(X)` contains every homeomorphism that is uniformly close to the identity on a suitable
compact set, measured in `Y`. If, for every compact set and every entourage, two such
homeomorphisms `g` and `f` can be found whose composite moves a fixed point `x` out of a fixed
neighbourhood, then composition is not continuous at the identity.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology Uniformity

namespace TopologyByExample.HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [UniformSpace Y]

/-- If pairs of homeomorphisms uniformly close to the identity on any prescribed compact set
(measured through an inducing map into a uniform space) can always be composed to move a point
out of a fixed open neighbourhood, then `Homeo(X)` is not a topological group in the
compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_uniform_composition {e : X → Y}
    (he : IsInducing e) (x : X) {W : Set X} (hW : IsOpen W) (hxW : x ∈ W)
    (H : ∀ K : Set X, IsCompact K → ∀ V ∈ 𝓤 Y, ∃ g f : X ≃ₜ X,
      (∀ k ∈ K, (e (g k), e k) ∈ V) ∧ (∀ k ∈ K, (e (f k), e k) ∈ V) ∧ f (g x) ∉ W) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) := h.continuous_comp
  let B : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | φ x ∈ W}
  have hB : IsOpen B :=
    (hW.preimage (continuous_eval_const x)).preimage continuous_induced_dom
  have hpre := isOpen_prod_iff.mp (hB.preimage hc) (Homeomorph.refl X) (Homeomorph.refl X)
    (by simp [B, hxW])
  obtain ⟨A₁, A₂, hA₁, hA₂, h₁, h₂, hsub⟩ := hpre
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hA₁.inter hA₂)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ A₁ ∩ A₂ := ⟨h₁, h₂⟩
    rw [← hOA] at this
    exact this
  let eC : C(X, Y) := ⟨e, he.continuous⟩
  have hι := ContinuousMap.isInducing_postcomp (X := X) eC he
  have hO' : O ∈ 𝓝 (Homeomorph.refl X).toContinuousMap := hO.mem_nhds hrefl
  rw [hι.nhds_eq_comap] at hO'
  obtain ⟨P, hP, hPO⟩ := mem_comap.mp hO'
  obtain ⟨⟨K, V⟩, ⟨hK, hV⟩, hKV⟩ :=
    (nhds_basis_uniformity (ContinuousMap.hasBasis_compactConvergenceUniformity)).mem_iff.mp hP
  obtain ⟨g, f, hg, hf, hfg⟩ := H K hK V hV
  have hmem (φ : X ≃ₜ X) (hφ : ∀ k ∈ K, (e (φ k), e k) ∈ V) : φ ∈ A₁ ∩ A₂ := by
    rw [← hOA]
    apply hPO
    apply hKV
    exact hφ
  have hgf : (g, f) ∈ A₁ ×ˢ A₂ := ⟨(hmem g hg).1, (hmem f hf).2⟩
  exact hfg (hsub hgf)

variable {X : Type*} [TopologicalSpace X]

/-- If, for every finite family of compact-open conditions satisfied by the identity, two
homeomorphisms satisfying them can be composed to move a point out of a fixed open
neighbourhood, then `Homeo(X)` is not a topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_composition (x : X) {W : Set X} (hW : IsOpen W)
    (hxW : x ∈ W)
    (H : ∀ P : Set (Set X × Set X), P.Finite → (∀ p ∈ P, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2) →
      ∃ g f : X ≃ₜ X, (∀ p ∈ P, MapsTo g p.1 p.2) ∧ (∀ p ∈ P, MapsTo f p.1 p.2) ∧
        f (g x) ∉ W) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦ p.1.trans p.2) := h.continuous_comp
  let B : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {φ : C(X, X) | φ x ∈ W}
  have hB : IsOpen B :=
    (hW.preimage (continuous_eval_const x)).preimage continuous_induced_dom
  have hpre := isOpen_prod_iff.mp (hB.preimage hc) (Homeomorph.refl X) (Homeomorph.refl X)
    (by simp [B, hxW])
  obtain ⟨A₁, A₂, hA₁, hA₂, h₁, h₂, hsub⟩ := hpre
  obtain ⟨O, hO, hOA⟩ := isOpen_induced_iff.mp (hA₁.inter hA₂)
  have hrefl : (Homeomorph.refl X).toContinuousMap ∈ O := by
    have : Homeomorph.refl X ∈ A₁ ∩ A₂ := ⟨h₁, h₂⟩
    rw [← hOA] at this
    exact this
  rw [ContinuousMap.compactOpen_eq] at hO
  have hbasis := TopologicalSpace.isTopologicalBasis_of_subbasis (s := Set.image2
    (fun (K : Set X) (U : Set X) ↦ {f : C(X, X) | MapsTo f K U})
    {K | IsCompact K} {U | IsOpen U}) rfl
  obtain ⟨_, ⟨S, ⟨hSfin, hSsub⟩, rfl⟩, hreflS, hSO⟩ := hbasis.isOpen_iff.1 hO _ hrefl
  have hch : ∀ t ∈ S, ∃ p : Set X × Set X,
      IsCompact p.1 ∧ IsOpen p.2 ∧ t = {f : C(X, X) | MapsTo f p.1 p.2} := by
    intro t ht
    obtain ⟨K, hK, U, hU, rfl⟩ := hSsub ht
    exact ⟨(K, U), hK, hU, rfl⟩
  choose! φ hφ using hch
  have hP : ∀ p ∈ φ '' S, IsCompact p.1 ∧ IsOpen p.2 ∧ p.1 ⊆ p.2 := by
    rintro _ ⟨t, ht, rfl⟩
    refine ⟨(hφ t ht).1, (hφ t ht).2.1, fun y hy ↦ ?_⟩
    have hid := hreflS t ht
    rw [(hφ t ht).2.2] at hid
    exact hid hy
  obtain ⟨g, f, hg, hf, hfg⟩ := H _ (hSfin.image φ) hP
  have hmem (ψ : X ≃ₜ X) (hψ : ∀ p ∈ φ '' S, MapsTo ψ p.1 p.2) : ψ ∈ A₁ ∩ A₂ := by
    rw [← hOA]
    apply hSO
    intro t ht
    rw [(hφ t ht).2.2]
    exact hψ _ ⟨t, ht, rfl⟩
  have hgf : (g, f) ∈ A₁ ×ˢ A₂ := ⟨(hmem g hg).1, (hmem f hf).2⟩
  exact hfg (hsub hgf)

end TopologyByExample.HomeoGroups

end
end _Consolidated_007
