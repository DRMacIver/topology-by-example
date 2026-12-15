/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfCounit
public import TopologyByExample.Theorems.CWHopfRetraction
public import Mathlib.Topology.Homotopy.HSpaces

/-!
# Units for the product induced by an H-space multiplication

The projection of the cross product of two cycles agrees up to a boundary
with evaluation of the augmentation on the omitted factor. For the unit
cycle the naturality of the cross product reduces multiplication to the
left or right unit map, which is homotopic to the identity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

open CategoryTheory

universe u

private def pr₁ : Transform prodSing.{u} first :=
  mkTransform (fun _ ↦ singMap ContinuousMap.fst) (by
    intro X Y f x
    exact (singMap_comp ContinuousMap.fst (f.1.hom.prodMap f.2.hom) x).symm.trans
      (singMap_comp f.1.hom ContinuousMap.fst x))

private def pr₂ : Transform prodSing.{u} second :=
  mkTransform (fun _ ↦ singMap ContinuousMap.snd) (by
    intro X Y f x
    exact (singMap_comp ContinuousMap.snd (f.1.hom.prodMap f.2.hom) x).symm.trans
      (singMap_comp f.2.hom ContinuousMap.snd x))

private lemma first_exact : freePair.{u}.Exact first := fun i ↦ sing_exact i.1

private lemma second_exact : freePair.{u}.Exact second := fun i ↦ sing_exact i.2

variable {X : Type u} [TopologicalSpace X]

private lemma project_homotopic (s : Split X) (f : C(X, X))
    (hf : f.Homotopic (ContinuousMap.id X)) (x : V (SX X)) :
    s.P ((singMap f).app (s.P x)) = s.P x := by
  induction x using lin with
  | zero => simp
  | add _ _ ha hb => simp [ha, hb]
  | smul _ _ ha => simp [ha]
  | basis i =>
    obtain ⟨n, σ⟩ := i
    rw [← incl_e, s.P_incl, singMap_incl, s.P_incl, s.homotopy _ _ hf, concreteMapChain_id,
      LinearMap.id_apply, s.pi]

private lemma project_homologous (s : Split X) (f : C(X, X))
    (hf : f.Homotopic (ContinuousMap.id X)) (x : V (SX X)) (hx : s.P x = x)
    (u w : V (SX X)) (hw : (sing X).d w = u - x) : s.P ((singMap f).app u) = x := by
  have h := s.kills ((singMap f).app w)
  rw [(singMap f).d, hw, map_sub, map_sub, sub_eq_zero] at h
  rw [h]
  simpa only [hx] using project_homotopic s f hf x

private lemma cross_nat (f g : C(X, X)) (x y : V (SX X)) :
    cross.app (TopCat.of X, TopCat.of X) (tens ((singMap f).app x) ((singMap g).app y)) =
    (singMap (f.prodMap g)).app (cross.app (TopCat.of X, TopCat.of X) (tens x y)) := by
  let a : (TopCat.of X, TopCat.of X) ⟶ (TopCat.of X, TopCat.of X) :=
    (TopCat.ofHom f, TopCat.ofHom g)
  have h := cross.nat a (tens x y)
  rw [pair_map] at h
  exact h

variable [HSpace X]

/-- The singular zero-simplex at the distinguished point of an H-space. -/
def one : V (SX X) := e ⟨0, ContinuousMap.const _ HSpace.e⟩

theorem one_mem : one ∈ G (sing X).g 0 := e_mem _ _

theorem d_one : (sing X).d one = 0 := (sing X).d_zero one_mem

theorem aug_one : aug (sing X).g one = 1 := by rw [one, aug_e]; rfl

private lemma constant_one :
    (singMap (ContinuousMap.const X (HSpace.e : X))).app one = one := by
  rw [one, singMap_e]
  rfl

theorem unit_left (s : Split X) (x : V (SX X)) (hx : s.P x = x) :
    s.P ((singMap HSpace.hmul).app (cross.app (TopCat.of X, TopCat.of X) (tens one x))) = x := by
  have hdx := s.closed x
  rw [hx] at hdx
  have hcy : (tensor (sing X) (sing X)).d (tens one x) = 0 := by
    rw [d_tens, d_one, hdx]
    simp
  obtain ⟨w, hw⟩ := freePair.homologous second_exact (pr₂.comp cross) (projTwo first second)
    (TopCat.of X, TopCat.of X) (x := tens one x) hcy
  let y := cross.app (TopCat.of X, TopCat.of X) (tens one x)
  change (sing X).d w = (singMap ContinuousMap.snd).app y - cap (aug (sing X).g) (tens one x)
    at hw
  rw [cap_tens, aug_one, one_smul] at hw
  have h := cross_nat (ContinuousMap.const X HSpace.e) (ContinuousMap.id X) one x
  rw [constant_one, singMap_id] at h
  rw [h, ← singMap_comp]
  let f := HSpace.hmul.comp ((ContinuousMap.const X HSpace.e).prodMk (ContinuousMap.id X))
  change s.P ((singMap (f.comp ContinuousMap.snd)).app y) = x
  rw [singMap_comp]
  exact project_homologous s f ⟨HSpace.eHmul.toHomotopy⟩ x hx _ w hw

theorem unit_right (s : Split X) (x : V (SX X)) (hx : s.P x = x) :
    s.P ((singMap HSpace.hmul).app (cross.app (TopCat.of X, TopCat.of X) (tens x one))) = x := by
  have hdx := s.closed x
  rw [hx] at hdx
  have hcy : (tensor (sing X) (sing X)).d (tens x one) = 0 := by
    rw [d_tens, d_one, hdx]
    simp
  obtain ⟨w, hw⟩ := freePair.homologous first_exact (pr₁.comp cross) (projOne first second)
    (TopCat.of X, TopCat.of X) (x := tens x one) hcy
  let y := cross.app (TopCat.of X, TopCat.of X) (tens x one)
  change (sing X).d w = (singMap ContinuousMap.fst).app y -
    capR (aug (sing X).g) (tens x one) at hw
  rw [capR_tens, aug_one, one_smul] at hw
  have h := cross_nat (ContinuousMap.id X) (ContinuousMap.const X HSpace.e) x one
  rw [constant_one, singMap_id] at h
  rw [h, ← singMap_comp]
  let f := HSpace.hmul.comp ((ContinuousMap.id X).prodMk (ContinuousMap.const X HSpace.e))
  change s.P ((singMap (f.comp ContinuousMap.fst)).app y) = x
  rw [singMap_comp]
  exact project_homologous s f ⟨HSpace.hmulE.toHomotopy⟩ x hx _ w hw

end TopologyByExample.CWComplexes.Hopf
