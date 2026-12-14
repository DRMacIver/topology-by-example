/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWCoverEulerMV
public import Mathlib.Topology.Homotopy.Lifting

/-!
# Homotopy invariance for pullbacks of coverings

Precomposing a classifying map with a homotopy equivalence does not alter the
Euler characteristic of its pullback covering. We lift the two homotopies
separately and get injections in homology in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology CategoryTheory
open scoped unitInterval

namespace TopologyByExample.CWComplexes.CoverEuler

universe u v w

variable {K : Type} [Field K]

private def Embeds (K : Type) [Field K] (X Y : Type u) [TopologicalSpace X]
    [TopologicalSpace Y] : Prop :=
  ∀ n, ∃ f : SingularHomology K X n →ₗ[K] SingularHomology K Y n, Function.Injective f

private theorem dominates {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (a : C(X, Y)) (b : C(Y, X)) (h : (ContinuousMap.id X).Homotopic (b.comp a)) :
    Embeds K X Y := by
  intro n
  refine ⟨(singularHomologyMap K a n).hom, fun x y hxy ↦ ?_⟩
  have he := singularHomologyMap_congr_homotopic K h n
  rw [singularHomologyMap_id, singularHomologyMap_comp] at he
  change (𝟙 (SingularHomology K X n)) x = (𝟙 (SingularHomology K X n)) y
  rw [he]
  exact congrArg (singularHomologyMap K b n) hxy

/-- Pullback of `p` along `f`. -/
abbrev Pull {E B X : Type*} [TopologicalSpace X] [TopologicalSpace B]
    (p : E → B) (f : C(X, B)) := {z : X × E // f z.1 = p z.2}

variable {B : Type*} [TopologicalSpace B]

private theorem forward {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (f : C(X, B)) :
    Embeds K (Pull p f) (Pull p (f.comp e.invFun)) := by
  obtain ⟨H⟩ := e.left_inv
  let F : C(I × Pull p f, B) := ⟨fun z ↦ f (H.symm (z.1, z.2.val.1)), by fun_prop⟩
  let g : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have h0 (z : Pull p f) : F (0, z) = p (g z) :=
    (congrArg f (H.symm.map_zero_left z.val.1)).trans z.property
  let L := hp.liftHomotopy F g h0
  have hL (t : I) (z : Pull p f) : f (H.symm (t, z.val.1)) = p (L (t, z)) :=
    (congrFun (hp.liftHomotopy_lifts F g h0) (t, z)).symm
  let a : C(Pull p f, Pull p (f.comp e.invFun)) :=
    ⟨fun z ↦ ⟨(e z.val.1, L (1, z)), (congrArg f (H.symm.map_one_left z.val.1)).symm.trans
      (hL 1 z)⟩, by fun_prop⟩
  let b : C(Pull p (f.comp e.invFun), Pull p f) :=
    ⟨fun z ↦ ⟨(e.invFun z.val.1, z.val.2), z.property⟩, by fun_prop⟩
  refine dominates a b ⟨?_⟩
  exact {
    toFun := fun z ↦ ⟨(H.symm (z.1, z.2.val.1), L z), hL z.1 z.2⟩
    continuous_toFun := by fun_prop
    map_zero_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_zero_left z.val.1)
      (hp.liftHomotopy_zero F g h0 z))
    map_one_left := fun z ↦ Subtype.ext (Prod.ext (H.symm.map_one_left z.val.1) rfl) }

private theorem homotopic {E : Type u} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} [TopologicalSpace X]
    {f g : C(X, B)} (h : f.Homotopic g) :
    Embeds K (Pull p f) (Pull p g) := by
  obtain ⟨H⟩ := h
  let F : C(I × Pull p f, B) := ⟨fun a ↦ H (a.1, a.2.val.1), by fun_prop⟩
  let G : C(I × Pull p g, B) := ⟨fun a ↦ H.symm (a.1, a.2.val.1), by fun_prop⟩
  let a : C(Pull p f, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  let b : C(Pull p g, E) := ⟨fun z ↦ z.val.2, by fun_prop⟩
  have hf (z : Pull p f) : F (0, z) = p (a z) := (H.map_zero_left _).trans z.property
  have hg (z : Pull p g) : G (0, z) = p (b z) := (H.symm.map_zero_left _).trans z.property
  let L := hp.liftHomotopy F a hf
  let M := hp.liftHomotopy G b hg
  have hl (t : I) (z : Pull p f) : p (L (t, z)) = H (t, z.val.1) :=
    congrFun (hp.liftHomotopy_lifts F a hf) (t, z)
  have hm (t : I) (z : Pull p g) : p (M (t, z)) = H (unitInterval.symm t, z.val.1) :=
    congrFun (hp.liftHomotopy_lifts G b hg) (t, z)
  let A : C(Pull p f, Pull p g) :=
    ⟨fun z ↦ ⟨(z.val.1, L (1, z)), ((hl 1 z).trans (H.map_one_left _)).symm⟩, by fun_prop⟩
  let D : C(Pull p g, Pull p f) :=
    ⟨fun z ↦ ⟨(z.val.1, M (1, z)), ((hm 1 z).trans (H.symm.map_one_left _)).symm⟩,
      by fun_prop⟩
  refine dominates A D ?_
  have hDA : D.comp A = ContinuousMap.id _ := by
    apply ContinuousMap.ext
    intro z
    have he : (fun t : I ↦ M (t, A z)) = fun t ↦ L (unitInterval.symm t, z) := by
      refine hp.eq_of_comp_eq (by fun_prop) (by fun_prop) (funext fun t ↦ ?_) 0 ?_
      · exact (hm t (A z)).trans (hl _ z).symm
      · rw [unitInterval.symm_zero]
        exact hp.liftHomotopy_zero G b hg (A z)
    apply Subtype.ext
    refine Prod.ext rfl ?_
    change M (1, A z) = z.val.2
    have h1 := congrFun he 1
    rw [unitInterval.symm_one] at h1
    exact h1.trans (hp.liftHomotopy_zero F a hf z)
  rw [hDA]

/-- Pullback along a homotopy equivalence preserves finite Euler characteristic. -/
theorem transfer {E : Type (max u v w)} [TopologicalSpace E] {p : E → B}
    (hp : IsCoveringMap p) {X : Type v} {Y : Type w} [TopologicalSpace X] [TopologicalSpace Y]
    (e : ContinuousMap.HomotopyEquiv X Y) (f : C(X, B)) {z : ℤ}
    (h : HasEulerOver K (Pull p (f.comp e.invFun)) z) : HasEulerOver K (Pull p f) z := by
  classical
  apply HasEulerOver.of_equiv _ h
  intro n
  apply Classical.choice
  have := h.finite n
  obtain ⟨a, ha⟩ := forward.{u,v,w,_} (K := K) hp e f n
  obtain ⟨b, hb⟩ := forward.{u,w,v,_} (K := K) hp e.symm (f.comp e.invFun) n
  have H : ((f.comp e.invFun).comp e.toFun).Homotopic f :=
    ContinuousMap.Homotopic.comp (.refl f) e.left_inv
  obtain ⟨c, hc⟩ := homotopic (K := K) hp H n
  have hi : Function.Injective (a.comp (c.comp b)) := ha.comp (hc.comp hb)
  have hs := LinearMap.surjective_of_injective hi
  exact ⟨LinearEquiv.ofBijective a ⟨ha, fun x ↦ by
    obtain ⟨y, hy⟩ := hs x
    exact ⟨c (b y), hy⟩⟩⟩

end TopologyByExample.CWComplexes.CoverEuler
