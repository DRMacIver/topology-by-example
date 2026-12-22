/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.HomologyPairs
import all TopologyByExample.Theorems.PairLoops
import TopologyByExample.Spaces.BouquetCore
import Mathlib.Topology.Covering.FundamentalGroupCircle

/-!
# Loop powers and the power map on the circle

A loop defines a continuous map from the circle. Precomposing with the
power map raises its class to the same power, by the winding number of the
resulting parametrisation. When the power is trivial, a based nullhomotopy
of the loop descends to a free nullhomotopy of the circle map.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Topology unitInterval

namespace TopologyByExample.MonotoneLight

variable {X : Type*} [TopologicalSpace X]

private theorem null_of_loop {x : X} {p : Path x x} (g : C(Circle, X))
    (hg : ∀ t, g (Bouquet.unitToCircle t) = p t) (hp : p.Homotopic (Path.refl x)) :
    g.Nullhomotopic := by
  obtain ⟨H⟩ := hp
  let q : C(I × I, I × Circle) :=
    ⟨fun u ↦ (u.1, Bouquet.unitToCircle u.2),
      continuous_fst.prodMk (Bouquet.continuous_unitToCircle.comp continuous_snd)⟩
  have hq : IsQuotientMap q := by
    refine .of_surjective_continuous ?_ q.continuous
    rintro ⟨s, z⟩
    obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle z
    exact ⟨(s, t), rfl⟩
  have h : FactorsThrough H.toHomotopy.toContinuousMap q := by
    rintro ⟨s, t⟩ ⟨s', t'⟩ he
    obtain ⟨rfl, he'⟩ := Prod.mk.inj he
    change H (s, t) = H (s, t')
    rcases Bouquet.unitToCircle_eq_iff.mp he' with rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · exact (H.source s).trans (H.target s).symm
    · exact (H.target s).trans (H.source s).symm
  let G := hq.lift H.toHomotopy.toContinuousMap h
  have hG (s t : I) : G (s, Bouquet.unitToCircle t) = H (s, t) :=
    DFunLike.congr_fun (hq.lift_comp _ h) (s, t)
  refine ⟨x, ⟨⟨G, ?_, ?_⟩⟩⟩
  · intro z
    obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle z
    exact (hG 0 t).trans ((H.apply_zero t).trans (hg t).symm)
  · intro z
    obtain ⟨t, rfl⟩ := Bouquet.surjective_unitToCircle z
    exact (hG 1 t).trans (H.apply_one t)

private noncomputable def turns (n : ℕ) :
    Path ((0 : ℝ) : AddCircle (2 * Real.pi)) ((0 : ℝ) : AddCircle (2 * Real.pi)) :=
  AddCircle.zsmulLoop _ 0 n

private theorem turns_apply (n : ℕ) (t : I) :
    AddCircle.homeomorphCircle' (turns n t) = Bouquet.unitToCircle t ^ n := by
  change Circle.exp ((n : ℤ) • ((t : ℝ) * (2 * Real.pi)) + 0) = _
  rw [add_zero, natCast_zsmul, Circle.exp_nsmul, mul_comm (t : ℝ)]
  rfl

private theorem turns_pow (n : ℕ) :
    FundamentalGroup.fromPath (.mk (turns n)) =
      FundamentalGroup.fromPath (.mk (turns 1)) ^ n := by
  let j : AddCircle (2 * Real.pi) := (0 : ℝ)
  have : Fact (0 < 2 * Real.pi) := ⟨by positivity⟩
  have hw (m : ℕ) : (AddCircle.windingNumberIso j
      (FundamentalGroup.fromPath (.mk (turns m)))).toAdd = m :=
    AddCircle.windingNumber_zsmulLoop 0 m
  apply (AddCircle.windingNumberIso j).injective
  apply Multiplicative.toAdd.injective
  rw [map_pow, toAdd_pow, hw, hw]
  simp

private theorem pow_transfer {x y : X} (p : Path x x) (q : Path y y)
    (he : ∀ t, p t = q t) {n : ℕ}
    (h : FundamentalGroup.fromPath (.mk p) ^ n = 1) :
    FundamentalGroup.fromPath (.mk q) ^ n = 1 := by
  have hxy := p.source.symm.trans ((he 0).trans q.source)
  subst y
  rwa [← show p = q from Path.ext (funext he)]

/-- A torsion loop defines a circle map whose precomposition with the corresponding power
map is nullhomotopic. A free contraction of the original map kills the loop class. -/
theorem loopPower (x : X) (a : FundamentalGroup X x) (n : ℕ) (_hn : 0 < n) (h : a ^ n = 1) :
    ∃ f : C(Circle, X), (∃ g : C(Circle, X), (∀ z, g z = f (z ^ n)) ∧ g.Nullhomotopic) ∧
      (f.Nullhomotopic → a = 1) := by
  obtain ⟨p, hp⟩ := Path.Homotopic.Quotient.mk_surjective a.toPath
  have hp' : FundamentalGroup.fromPath (.mk p) = a := CategoryTheory.End.ext hp
  subst a
  obtain ⟨f, hf⟩ := LocalHomotopy.factor_loop p
  let F := f.comp AddCircle.homeomorphCircle'.toContinuousMap
  let q (m : ℕ) := (turns m).map F.continuous
  have hq (m : ℕ) (t : I) : q m t = f (Bouquet.unitToCircle t ^ m) :=
    congrArg f (turns_apply m t)
  have h1 (t : I) : p t = q 1 t := by rw [hq, pow_one, hf]
  refine ⟨f, ⟨⟨fun z ↦ f (z ^ n), by fun_prop⟩, fun z ↦ rfl, ?_⟩, ?_⟩
  · refine null_of_loop (p := q n) _ (fun t ↦ (hq n t).symm) ?_
    suffices ht : FundamentalGroup.map F _ (FundamentalGroup.fromPath (.mk (turns n))) = 1 by
      exact Path.Homotopic.Quotient.eq.mp (congrArg CategoryTheory.End.asHom ht)
    rw [turns_pow, map_pow]
    exact pow_transfer p (q 1) h1 h
  · intro hnull
    obtain ⟨z, ⟨H⟩⟩ := hnull.comp_left AddCircle.homeomorphCircle'.toContinuousMap
    have hc := LocalHomotopy.cancel_path (q 1) (H.evalAt _)
      (Path.Homotopic.map_trans_evalAt H (turns 1))
    apply CategoryTheory.End.ext
    exact Path.Homotopic.Quotient.eq.mpr (LocalHomotopy.contract_image _ p (ContinuousMap.id _)
      ((q 1).source.symm.trans ((h1 0).symm.trans p.source)) hc fun t ↦ (h1 t).symm)

end TopologyByExample.MonotoneLight
