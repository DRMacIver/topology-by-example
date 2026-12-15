/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Integrate.Theorems.HomotopyGroupProduct

/-!
# Homotopy groups and inseparable points

Homotopy groups are insensitive to replacing a space by its Kolmogorov quotient:

* `genLoop_homotopic_of_inseparable`: generalized loops with pointwise inseparable values are
  homotopic relative to the boundary;
* `homotopyGroupMap_bijective_of_inseparable`, `homotopyGroupMulEquivOfInseparable`: a map with
  a right inverse `g` such that `g ∘ f` moves every point to an inseparable point induces
  isomorphisms of homotopy groups;
* `homotopyGroupMulEquivOfHomeomorph`, `homotopyGroupProdIndiscreteMulEquiv`,
  `homotopyGroupSeparationQuotientMulEquiv`: homeomorphisms, the projection from a product with
  an indiscrete space and the Kolmogorov quotient map induce isomorphisms of homotopy groups.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology unitInterval

namespace TopologyByExample

section Inseparable

variable {N X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Two generalized loops whose values are pointwise inseparable are homotopic relative to the
boundary: the homotopy is the first loop at time `0` and the second loop afterwards. -/
theorem genLoop_homotopic_of_inseparable {x : X} {p q : GenLoop N X x}
    (h : ∀ t, Inseparable (p t) (q t)) : GenLoop.Homotopic p q := by
  classical
  refine ⟨{ toFun := fun s ↦ if s.1 = 0 then p s.2 else q s.2
            continuous_toFun := ?_
            map_zero_left := fun t ↦ by simp
            map_one_left := fun t ↦ by simp
            prop' := fun τ t ht ↦ ?_ }⟩
  · rw [continuous_def]
    intro W hW
    convert (hW.preimage p.val.continuous).preimage continuous_snd using 1
    ext s
    simp only [mem_preimage]
    split_ifs
    · rfl
    · exact ((h s.2).mem_open_iff hW).symm
  · change (if τ = 0 then p t else q t) = p t
    split_ifs
    · rfl
    · exact (q.property t ht).trans (p.property t ht).symm

/-- The generalized loop obtained by composing a generalized loop at `x` with a continuous map
`f`, as a generalized loop at a point `y` equal to `f x`. -/
def genLoopMapOfEq (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x) :
    GenLoop N Y y :=
  ⟨f.comp p.val, fun t ht ↦ by rw [ContinuousMap.comp_apply, p.property t ht, h]⟩

@[simp]
theorem genLoopMapOfEq_apply (f : C(X, Y)) {x : X} {y : Y} (h : f x = y) (p : GenLoop N X x)
    (t : N → I) : genLoopMapOfEq f h p t = f (p t) :=
  rfl

/-- If `f ∘ g` is the identity and `g ∘ f` moves every point to an inseparable point, then `f`
induces a bijection of homotopy groups. -/
theorem homotopyGroupMap_bijective_of_inseparable (f : C(X, Y)) (g : C(Y, X)) {x : X}
    (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    Bijective (homotopyGroupMap (N := N) f x) := by
  refine ⟨fun a b hab ↦ ?_, fun b ↦ ?_⟩
  · induction a using Quotient.inductionOn with | h p => ?_
    induction b using Quotient.inductionOn with | h q => ?_
    have hab' : (⟦genLoopMap f x p⟧ : HomotopyGroup N Y (f x)) = ⟦genLoopMap f x q⟧ := hab
    have h : GenLoop.Homotopic (genLoopMap f x p) (genLoopMap f x q) := Quotient.exact hab'
    have h' : GenLoop.Homotopic (genLoopMapOfEq g hx (genLoopMap f x p))
        (genLoopMapOfEq g hx (genLoopMap f x q)) :=
      ContinuousMap.HomotopicRel.comp_continuousMap h g
    exact Quotient.sound <|
      ((genLoop_homotopic_of_inseparable fun t ↦ (hgf (p t)).symm).trans h').trans
        (genLoop_homotopic_of_inseparable fun t ↦ hgf (q t))
  · induction b using Quotient.inductionOn with | h q => ?_
    refine ⟨⟦genLoopMapOfEq g hx q⟧, ?_⟩
    exact congrArg (fun r ↦ (⟦r⟧ : HomotopyGroup N Y (f x)))
      (GenLoop.ext _ _ fun t ↦ hfg (q t))

/-- The bijection of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupEquivOfInseparable (f : C(X, Y)) (g : C(Y, X)) {x : X} (hx : g (f x) = x)
    (hfg : ∀ y, f (g y) = y) (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃ HomotopyGroup N Y (f x) :=
  Equiv.ofBijective _ (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

/-- The isomorphism of homotopy groups induced by a map `f` with a right inverse `g` such that
`g ∘ f` moves every point to an inseparable point. -/
def homotopyGroupMulEquivOfInseparable [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (f x) :=
  MulEquiv.ofBijective (homotopyGroupMapHom f x)
    (homotopyGroupMap_bijective_of_inseparable f g hx hfg hgf)

@[simp]
theorem homotopyGroupMulEquivOfInseparable_apply [DecidableEq N] [Nonempty N] (f : C(X, Y))
    (g : C(Y, X)) {x : X} (hx : g (f x) = x) (hfg : ∀ y, f (g y) = y)
    (hgf : ∀ z, Inseparable (g (f z)) z) (a : HomotopyGroup N X x) :
    homotopyGroupMulEquivOfInseparable f g hx hfg hgf a = homotopyGroupMap f x a :=
  rfl

/-- A homeomorphism induces an isomorphism of homotopy groups. -/
def homotopyGroupMulEquivOfHomeomorph [DecidableEq N] [Nonempty N] (e : X ≃ₜ Y) (x : X) :
    HomotopyGroup N X x ≃* HomotopyGroup N Y (e x) :=
  homotopyGroupMulEquivOfInseparable e.toContinuousMap e.symm.toContinuousMap
    (e.symm_apply_apply x) e.apply_symm_apply fun z ↦ congrArg 𝓝 (e.symm_apply_apply z)

/-- The projection from the product with an indiscrete space induces an isomorphism of
homotopy groups. -/
def homotopyGroupProdIndiscreteMulEquiv [DecidableEq N] [Nonempty N] {Z : Type*}
    [TopologicalSpace Z] [IndiscreteTopology Z] (y : Y) (z : Z) :
    HomotopyGroup N (Y × Z) (y, z) ≃* HomotopyGroup N Y y :=
  homotopyGroupMulEquivOfInseparable (ContinuousMap.fst : C(Y × Z, Y))
    ⟨fun y' ↦ (y', z), by fun_prop⟩ rfl (fun _ ↦ rfl)
    fun _ ↦ Inseparable.prod (Inseparable.refl _) (Inseparable.all _ _)

end Inseparable

/-! ### The Kolmogorov quotient -/

section SeparationQuotient

variable {X : Type*} [TopologicalSpace X]

open SeparationQuotient

open Classical in
/-- A section of the Kolmogorov quotient map sending the class of `x` to `x`. -/
def separationQuotientSection (x : X) : SeparationQuotient X → X := fun z ↦
  if z = mk x then x else surjInv surjective_mk z

theorem mk_separationQuotientSection (x : X) (z : SeparationQuotient X) :
    mk (separationQuotientSection x z) = z := by
  unfold separationQuotientSection
  split_ifs with h
  · exact h.symm
  · exact surjInv_eq surjective_mk z

@[simp]
theorem separationQuotientSection_mk (x : X) : separationQuotientSection x (mk x) = x := by
  simp [separationQuotientSection]

/-- Every section of the Kolmogorov quotient map is continuous; in particular
`separationQuotientSection x` is. -/
theorem continuous_separationQuotientSection (x : X) :
    Continuous (separationQuotientSection x) := by
  rw [continuous_def]
  intro U hU
  convert isOpenMap_mk U hU using 1
  ext z
  constructor
  · intro hz
    exact ⟨_, hz, mk_separationQuotientSection x z⟩
  · rintro ⟨u, hu, rfl⟩
    exact ((mk_eq_mk.1 (mk_separationQuotientSection x (mk u))).mem_open_iff hU).2 hu

/-- The section `separationQuotientSection x` as a continuous map. -/
def separationQuotientSectionMap (x : X) : C(SeparationQuotient X, X) :=
  ⟨separationQuotientSection x, continuous_separationQuotientSection x⟩

/-- The Kolmogorov quotient map induces a bijection of homotopy groups in every degree. -/
def homotopyGroupSeparationQuotientEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi n X x ≃ HomotopyGroup.Pi n (SeparationQuotient X) (mk x) :=
  homotopyGroupEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

/-- The Kolmogorov quotient map induces an isomorphism `π_{n+1}(X, x) ≃* π_{n+1}(X/~, [x])`. -/
def homotopyGroupSeparationQuotientMulEquiv (n : ℕ) (x : X) :
    HomotopyGroup.Pi (n + 1) X x ≃* HomotopyGroup.Pi (n + 1) (SeparationQuotient X) (mk x) :=
  homotopyGroupMulEquivOfInseparable ⟨mk, continuous_mk⟩ (separationQuotientSectionMap x)
    (separationQuotientSection_mk x) (mk_separationQuotientSection x)
    fun _ ↦ mk_eq_mk.1 (mk_separationQuotientSection x _)

@[simp]
theorem homotopyGroupSeparationQuotientMulEquiv_apply (n : ℕ) (x : X)
    (a : HomotopyGroup.Pi (n + 1) X x) :
    homotopyGroupSeparationQuotientMulEquiv n x a = homotopyGroupMap ⟨mk, continuous_mk⟩ x a :=
  rfl

end SeparationQuotient

end TopologyByExample
