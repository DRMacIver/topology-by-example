/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Free fundamental groups from two-colour splittings

We use an edge-label version of the splitting criterion of Cianci and Ottina,
*Poset splitting and minimality of finite models*, Theorem 3.7 (arXiv:1512.06088).
A change of labels at vertices makes the labels of monochromatic edges trivial.
In a triangle the other two edges then either agree or are inverses. Orienting
all changes of colour the same way therefore lifts the cocycle to a free group.
The induced map on fundamental groups is injective by evaluation of the free
generators. Nielsen–Schreier gives freeness.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.FinitePoset.SmallSplitting

open CategoryTheory EdgePath Set

variable {X G : Type} [PartialOrder X] [Group G] {L : Edge X → G}

/-- A potential at the vertices makes the labels trivial within each colour. -/
@[expose] def Splits (L : Edge X → G) : Prop :=
  ∃ (c : X → Bool) (u : X → G), ∀ x y, x ≤ y → c x = c y → u x * eps L x y = u y

private def letter (a b : Bool) (g : G) : FreeGroup G :=
  if a = b then 1 else if a then (FreeGroup.of g⁻¹)⁻¹ else FreeGroup.of g

private theorem letter_mul (a b c : Bool) (g h : G)
    (ab : a = b → g = 1) (bc : b = c → h = 1) (ac : a = c → g * h = 1) :
    letter a b g * letter b c h = letter a c (g * h) := by
  by_cases e : a = b
  · simp [letter, ab e, e]
  by_cases f : b = c
  · simp [letter, bc f, f]
  have eq : a = c := by cases a <;> cases b <;> cases c <;> simp_all
  have : h = g⁻¹ := eq_inv_of_mul_eq_one_right (ac eq)
  cases a <;> cases b <;> simp_all [letter]

/-- Lift the labels through evaluation from a free group, preserving every triangle. -/
theorem Splits.lift (s : Splits L) (hL : IsCocycle L) :
    ∃ M : Edge X → FreeGroup G, IsCocycle M ∧ ∀ e, FreeGroup.lift id (M e) = L e := by
  obtain ⟨c, u, hu⟩ := s
  let g (e : Edge X) := u e.val.1 * L e * (u e.val.2)⁻¹
  have one (e : Edge X) (hc : c e.val.1 = c e.val.2) : g e = 1 := by
    have h := hu _ _ e.property.le hc
    rw [eps_of_lt _ e.property] at h
    exact mul_inv_eq_one.mpr h
  let l (e : Edge X) := letter (c e.val.1) (c e.val.2) (g e)
  have hl : IsCocycle l := by
    intro a b d ab bd
    let x : Edge X := ⟨(a, b), ab⟩
    let y : Edge X := ⟨(b, d), bd⟩
    let z : Edge X := ⟨(a, d), ab.trans bd⟩
    have xyz : g x * g y = g z := by
      simp only [g, x, y, z, mul_assoc, inv_mul_cancel_left]
      rw [← mul_assoc (L _) (L _), hL]
    exact (letter_mul (c a) (c b) (c d) (g x) (g y) (one x) (one y)
      (fun h ↦ xyz.trans (one z h))).trans (congrArg (letter _ _) xyz)
  let v (a : X) := FreeGroup.of (u a)
  refine ⟨fun e ↦ (v e.val.1)⁻¹ * l e * v e.val.2, ?_, ?_⟩
  · intro a b d ab bd
    simp only [mul_assoc, mul_inv_cancel_left]
    rw [← mul_assoc (l _) (l _), hl]
  · intro e
    have he : FreeGroup.lift id (l e) = g e := by
      by_cases h : c e.val.1 = c e.val.2
      · simp [l, letter, h, one e h]
      · simp only [l, letter, ite_eq_right h]
        split <;> simp
    simp [v, he, g, mul_assoc]

/-- The edge-path holonomy embeds the fundamental group into a free group
whenever its generating cocycle splits. -/
theorem free_of_splits [TopologicalSpace X] [Topology.IsUpperSet X]
    [PreconnectedSpace X] (x : X)
    (split : ∀ {G : Type} [Group G] {L : Edge X → G}, IsCocycle L → Splits L) :
    IsFreeGroup (FundamentalGroup X x) := by
  classical
  obtain ⟨T⟩ := nonempty_rootedTree x
  obtain ⟨M, hM, hm⟩ := (split (isCocycle_gen T)).lift (isCocycle_gen T)
  let ev : FreeGroup (EdgePathGroup T) →* EdgePathGroup T := FreeGroup.lift id
  let enc : FundamentalGroup X x →* FreeGroup (EdgePathGroup T) := {
    toFun g := (holonomy hM).map g.asHom
    map_one' := (holonomy hM).map_id _
    map_mul' g h := (holonomy hM).map_comp h.asHom g.asHom }
  have eq : holonomy hM ⋙ SingleObj.mapHom _ _ ev = holonomy (isCocycle_gen T) := by
    apply fundamentalGroupoid_functor_ext_of_openCover (fun i : X ↦ Ici i)
      isOpen_Ici' EdgePath.iUnion_Ici
    intro i a b γ hγ
    change ev ((holonomy hM).map _) = _
    rw [holonomy_map_fromPath _ γ i hγ, holonomy_map_fromPath _ γ i hγ,
      map_mul, map_inv, map_eps, map_eps]
    simp only [ev, hm]
  have eval (g : FundamentalGroup X x) : ev (enc g) = fundamentalGroupMulEquiv T g :=
    congrArg (fun F ↦ (F.map g.asHom : EdgePathGroup T)) eq
  have inj : Function.Injective enc := fun g h e ↦ (fundamentalGroupMulEquiv T).injective
    ((eval g).symm.trans ((congrArg ev e).trans (eval h)))
  exact IsFreeGroup.ofMulEquiv (MonoidHom.ofInjective inj).symm

assert_standard_axioms free_of_splits

end TopologyByExample.FinitePoset.SmallSplitting
