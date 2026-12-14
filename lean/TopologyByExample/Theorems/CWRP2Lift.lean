/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Homotopy.Lifting
public import TopologyByExample.Spaces.CWManifoldLandmarks
public import TopologyByExample.Theorems.CWComplexOperators

/-!
# H-space structures on universal covers

A multiplication lifts through the universal covering since the product of two
simply connected spaces is simply connected. Lifting the pointed unit homotopies
then gives a pointed multiplication upstairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set
open scoped unitInterval

namespace TopologyByExample.CWComplexes

variable {E B : Type*} [TopologicalSpace E] [TopologicalSpace B]
  [SimplyConnectedSpace E] [LocallyPathConnectedSpace E] {p : E → B}

private noncomputable def liftUnit (hp : IsCoveringMap p) {e : E} {b : B} (he : p e = b)
    (f : C(E, E)) (g : C(B, B)) (h : g.HomotopyRel (ContinuousMap.id B) {b})
    (hfe : f e = e) (hf : ∀ x, p (f x) = g (p x)) :
    f.HomotopyRel (ContinuousMap.id E) (p ⁻¹' {b}) := by
  let q : C(E, B) := ⟨p, hp.continuous⟩
  let H : (g.comp q).HomotopyRel q (p ⁻¹' {b}) :=
    { toHomotopy := h.toHomotopy.compContinuousMap q
      prop' := by
        intro t x hx
        exact h.eq_fst t hx }
  exact hp.liftHomotopyRel H ⟨e, he, hfe⟩ (funext hf) rfl

private noncomputable def atPoint {f g : C(E, E)} {e : E} {b : B} (he : p e = b)
    (H : f.HomotopyRel g (p ⁻¹' {b})) : f.HomotopyRel g {e} where
  toHomotopy := H.toHomotopy
  prop' t x hx := H.prop t x (show p x = b from (congrArg p (show x = e from hx)).trans he)

/-- A universal covering of an H-space carries a compatible H-space structure. -/
theorem universalCover_hSpace (hp : IsCoveringMap p) (hs : Function.Surjective p)
    [hb : AdmitsHSpaceStructure B] :
    ∃ (h : HSpace B) (k : HSpace E), p k.e = h.e ∧
      ∀ x y, p (k.hmul (x, y)) = h.hmul (p x, p y) := by
  obtain ⟨h⟩ := hb.out
  obtain ⟨e, he⟩ := hs h.e
  have : SimplyConnectedSpace (E × E) :=
    prod_simplyConnected_iff.mpr ⟨inferInstance, inferInstance⟩
  let q : C(E, B) := ⟨p, hp.continuous⟩
  let m : C(E × E, B) := h.hmul.comp (q.prodMap q)
  have hm : p e = m (e, e) := by
    change p e = h.hmul (p e, p e)
    rw [he, h.hmul_e_e]
  obtain ⟨μ, ⟨hμ, hμp⟩, _⟩ := hp.existsUnique_continuousMap_lifts m (e, e) e hm
  have hmul (x y : E) : p (μ (x, y)) = h.hmul (p x, p y) := congrFun hμp (x, y)
  refine ⟨h, {
    hmul := μ
    e := e
    hmul_e_e := hμ
    eHmul := atPoint he (liftUnit hp he _ _ h.eHmul hμ ?_)
    hmulE := atPoint he (liftUnit hp he _ _ h.hmulE hμ ?_) }, he, hmul⟩
  · intro x
    change p (μ (e, x)) = h.hmul (h.e, p x)
    rw [hmul, he]
  · intro x
    change p (μ (x, e)) = h.hmul (p x, h.e)
    rw [hmul, he]

/-- Every deck transformation of a universal covering of an H-space is homotopic
to the identity. The assertion holds for any continuous map over the base. -/
theorem deck_homotopic_id (hp : IsCoveringMap p) (hs : Function.Surjective p)
    [AdmitsHSpaceStructure B] (d : C(E, E)) (hd : ∀ x, p (d x) = p x) :
    d.Homotopic (ContinuousMap.id E) := by
  obtain ⟨h, k, he, hmul⟩ := universalCover_hSpace hp hs
  let L (a : E) := k.hmul.comp ((ContinuousMap.const E a).prodMk (ContinuousMap.id E))
  let R := k.hmul.comp ((ContinuousMap.id E).prodMk (ContinuousMap.const E k.e))
  have hr (x : E) : p (R x) = h.hmul (p x, h.e) := by
    change p (k.hmul (x, k.e)) = _
    rw [hmul, he]
  have HR := liftUnit hp he R _ h.hmulE k.hmul_e_e hr
  have hde : R (d k.e) = d k.e := HR.fst_eq_snd ((hd k.e).trans he)
  have hl : L (d k.e) = d.comp (L k.e) := by
    apply DFunLike.ext'
    apply hp.eq_of_comp_eq (L (d k.e)).continuous (d.comp (L k.e)).continuous _ k.e
    · change R (d k.e) = d (k.hmul (k.e, k.e))
      rw [hde, k.hmul_e_e]
    · funext x
      change p (k.hmul (d k.e, x)) = p (d (k.hmul (k.e, x)))
      rw [hd, hmul, hmul, hd]
  obtain ⟨γ⟩ := PathConnectedSpace.joined (d k.e) k.e
  let H : (L (d k.e)).Homotopy (L k.e) :=
    { toFun := fun z ↦ k.hmul (γ z.1, z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun x ↦ by rw [γ.source]; rfl
      map_one_left := fun x ↦ by rw [γ.target]; rfl }
  let H' : (L k.e).Homotopy (ContinuousMap.id E) := k.eHmul.toHomotopy
  have H'' : (d.comp (L k.e)).Homotopy d :=
    (ContinuousMap.Homotopy.refl d).comp H'
  exact ⟨(H''.symm.trans (H.cast hl rfl)).trans H'⟩

/-- In particular, an H-space structure on the real projective plane would lift to
the two-sphere. -/
theorem sphere_hSpace_of_realProjectivePlane (h : AdmitsHSpaceStructure RealProjectivePlane) :
    AdmitsHSpaceStructure (EuclSphere 2) := by
  have := CWManifolds.sphere_simplyConnected
  have := CWManifolds.sphere_cwComplexSpace
  have := cw_locallyPathConnected (X := EuclSphere 2)
  obtain ⟨_, k, _⟩ := universalCover_hSpace isCoveringMap_ofSphere
    RealProjectivePlane.surjective_ofSphere
  exact ⟨⟨k⟩⟩

end TopologyByExample.CWComplexes
