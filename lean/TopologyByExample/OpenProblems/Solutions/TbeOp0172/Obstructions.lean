/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Relation
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Independent
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2

/-!
# Obstructions from two independent circle maps

Dependence of all pairs of circle maps passes from a quotient to its domain
when every map on the domain is a pullback up to a continuous real angle.
In particular the graph quotient cannot map in this way to a solenoid.
A circle map without a continuous real angle is essential by homotopy lifting.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every pair of circle maps satisfies a nonzero integral relation modulo
exponentials of continuous real functions. -/
def DependentPairs (X : Type) [TopologicalSpace X] : Prop :=
  ∀ f g : X → Circle, Continuous f → Continuous g →
    ∃ (a b : ℤ) (F : X → ℝ), (a ≠ 0 ∨ b ≠ 0) ∧ Continuous F ∧
      ∀ x, Circle.exp (F x) = f x ^ a * g x ^ b

theorem dependent_of_solenoid (h : PearlTopologyProceedings1.IsSolenoid X) :
    DependentPairs X := by
  obtain ⟨m, hm, ⟨e⟩⟩ := h
  intro f g hf hg
  obtain ⟨a, b, F, hab, hF, he⟩ := Solenoid.relation m hm (f ∘ e.symm) (g ∘ e.symm)
    (hf.comp e.symm.continuous) (hg.comp e.symm.continuous)
  exact ⟨a, b, F ∘ e, hab, hF.comp e.continuous, fun x ↦ by simpa using he (e x)⟩

theorem dependent_of_pullback (p : X → Y) (hp : Continuous p)
    (h : ∀ f : X → Circle, Continuous f →
      ∃ (g : Y → Circle) (F : X → ℝ), Continuous g ∧ Continuous F ∧
        ∀ x, f x = g (p x) * Circle.exp (F x)) (hy : DependentPairs Y) :
    DependentPairs X := by
  intro f g hf hg
  obtain ⟨u, U, hu, hU, heu⟩ := h f hf
  obtain ⟨v, V, hv, hV, hev⟩ := h g hg
  obtain ⟨a, b, F, hab, hF, he⟩ := hy u v hu hv
  refine ⟨a, b, fun x ↦ F (p x) + (a • U x + b • V x), hab,
    (hF.comp hp).add ((hU.const_smul a).add (hV.const_smul b)), fun x ↦ ?_⟩
  simp only [heu, hev, Circle.exp_add, he, Circle.exp_zsmul, mul_zpow]
  ac_rfl

/-- Lift a reversed contraction, starting at a constant real angle. -/
theorem angle_of_null {f : X → Circle} (h : PearlTopologyProceedings2.IsNullHomotopic f) :
    ∃ F : X → ℝ, Continuous F ∧ ∀ x, Circle.exp (F x) = f x := by
  obtain ⟨c, H, hH, h₀, h₁⟩ := h
  let K : C(unitInterval × X, Circle) :=
    ⟨fun p ↦ H (p.2, unitInterval.symm p.1),
      hH.comp (continuous_snd.prodMk (unitInterval.continuous_symm.comp continuous_fst))⟩
  let u : C(X, ℝ) := ContinuousMap.const _ (Complex.arg c)
  have hu (x : X) : K (0, x) = Circle.exp (u x) := by
    change H (x, unitInterval.symm 0) = Circle.exp (Complex.arg c)
    rw [unitInterval.symm_zero, h₁, Circle.exp_arg]
  let L := Circle.isCoveringMap_exp.liftHomotopy K u hu
  refine ⟨fun x ↦ L (1, x), L.continuous.comp (continuous_const.prodMk continuous_id), ?_⟩
  intro x
  have he := congrFun (Circle.isCoveringMap_exp.liftHomotopy_lifts K u hu) (1, x)
  change Circle.exp (L (1, x)) = H (x, unitInterval.symm 1) at he
  rw [unitInterval.symm_one, h₀] at he
  exact he

namespace CoverTower

variable {T : Tower} (C : CoverTower T) [T2Space X] [NormalSpace X]
  (hT : T.Generic) (h0 : Subsingleton (T.obj 0).V) (q : C.seq.Point → X)
  (hq : IsQuotientMap q) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)

include hT h0 hq he

theorem not_dependent : ¬DependentPairs X := by
  intro h
  obtain ⟨f, g, hf, hg, hi⟩ := C.exists_independent hT h0 q hq he
  obtain ⟨a, b, F, hab, hF, hr⟩ := h f g hf hg
  exact hab.elim (fun h ↦ h (hi a b F hF hr).1) (fun h ↦ h (hi a b F hF hr).2)

theorem not_solenoid : ¬PearlTopologyProceedings1.IsSolenoid X :=
  mt dependent_of_solenoid (C.not_dependent hT h0 q hq he)

theorem without_angle :
    ∃ f : X → Circle, Continuous f ∧ ¬∃ F : X → ℝ, Continuous F ∧ ∀ x, Circle.exp (F x) = f x := by
  obtain ⟨f, g, hf, -, hi⟩ := C.exists_independent hT h0 q hq he
  refine ⟨f, hf, ?_⟩
  rintro ⟨F, hF, he⟩
  exact one_ne_zero (hi 1 0 F hF fun x ↦ by simp [he]).1

theorem essential :
    ∃ f : X → Circle, Continuous f ∧ ¬PearlTopologyProceedings2.IsNullHomotopic f := by
  obtain ⟨f, hf, h⟩ := C.without_angle hT h0 q hq he
  exact ⟨f, hf, mt angle_of_null h⟩

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
