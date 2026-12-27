/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Pullback
public import TopologyByExample.Theorems.MaltsevCompact.Winding
public import TopologyByExample.Theorems.MaltsevCompact.Reduction

/-!
# From an orbit retract to a central cyclic action

A retraction from a compact group to the orbit space would give a
compact connected group with a central element acting by a prescribed
scalar on a three-sphere valued map. The element is joined to the identity
by one path with zero winding against every character.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact

/-- A central cyclic action with a scalar-valued weight on a map to S³
and a path in the zero winding class. -/
def ScalarAction (G : Type) [TopologicalSpace G] [Group G] (m : ℕ) (u : Circle) : Prop :=
  ∃ c : G, c ^ m = 1 ∧ (∀ w, c * w = w * c) ∧ NoWinding c ∧
    ∃ F : G → Q, Continuous F ∧ ∀ w, F (c * w) = scalar u * F w

variable {G : Type} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
  [T2Space G] [CompactSpace G] {m : ℕ} {u : Circle}

open Pullback

private theorem pullback_action [ConnectedSpace G] (hm : 0 < m) (hu : u ^ m = 1)
    {e : Orbit m → G} {r : G → Orbit m} (he : Continuous e) (hr : Continuous r)
    (hre : LeftInverse r e) (he₁ : e (orbit m 1) = 1) :
    ∃ (W : Type) (_ : TopologicalSpace W) (_ : Group W), IsTopologicalGroup W ∧
      T2Space W ∧ CompactSpace W ∧ ConnectedSpace W ∧ ScalarAction W m u := by
  have := compact_Q
  have := connected_Q
  have := Pullback.compact hr
  let p : Power → pullback r := fun x ↦ ⟨(e (orbit m x), x 0), x, (hre _).symm, rfl⟩
  have hp : Continuous p := ((he.comp (continuous_orbit m)).prodMk
    (continuous_apply 0)).subtype_mk _
  let o := p 1
  have ho : base o = 1 := he₁
  have hq := regular r hm
  have hconn : ConnectedSpace (pullback r) := by
    apply hq.connected hp 1
    intro w hw
    obtain ⟨v, hv, h⟩ := fibre (hw.trans ho.symm)
    obtain ⟨a, ha, ha₀⟩ := coherent_first hm hv
    refine ⟨scalars a * 1, Pullback.ext ?_ ?_⟩
    · change e (orbit m (scalars a * 1)) = base w
      rw [orbit_mul ha, he₁, hw]
    · change scalar (a 0) * (1 : Q) = coord w
      rw [ha₀, h]
      rfl
  obtain ⟨g, tg, heo, hmul, hc, hd⟩ := hq.group ho
  let c := deck hm hu o
  have hc₀ : base c = 1 := ho
  have eq (w : pullback r) : deck hm hu w = c * w :=
    hd _ (continuous_deck _ _) (fun _ ↦ rfl) _
  have act (w : pullback r) : coord (c * w) = scalar u * coord w :=
    congrArg coord (eq w).symm
  refine ⟨pullback r, inferInstance, g, tg, inferInstance, inferInstance, hconn,
    c, ?_, hc _ hc₀, ?_, coord, continuous_coord, act⟩
  · have hx (n : ℕ) : base (c ^ n) = 1 ∧
        coord (c ^ n) = scalar (u ^ n) * coord (1 : pullback r) := by
      induction n with
      | zero =>
        rw [pow_zero, pow_zero, map_one, one_mul, heo]
        exact ⟨ho, rfl⟩
      | succ n ih =>
        rw [pow_succ', hmul, hc₀, ih.1, one_mul, act, ih.2, pow_succ', map_mul, mul_assoc]
        exact ⟨rfl, rfl⟩
    exact Pullback.ext ((hx m).1.trans ((congrArg base heo).trans ho).symm)
      ((hx m).2.trans (by rw [hu, map_one, one_mul]))
  · obtain ⟨a, ha, ha₀⟩ := coherent_first hm hu
    refine noWinding_of_scalars hp heo.symm a fun x ↦ ?_
    rw [← eq]
    refine Pullback.ext ?_ ?_
    · exact congrArg e (orbit_mul ha x)
    · exact congrArg (fun v ↦ scalar v * x 0) ha₀

/-- A compact group retraction would produce a central scalar action on a
compact connected group for each root of unity at the initial level. -/
theorem central_of_retract (hm : 0 < m) (hu : u ^ m = 1)
    {e : Orbit m → G} {r : G → Orbit m} (he : Continuous e) (hr : Continuous r)
    (hre : LeftInverse r e) :
    ∃ (W : Type) (_ : TopologicalSpace W) (_ : Group W), IsTopologicalGroup W ∧
      T2Space W ∧ CompactSpace W ∧ ConnectedSpace W ∧ ScalarAction W m u := by
  have := connected_orbit m
  let H := Subgroup.connectedComponentOfOne G
  have : CompactSpace H := isCompact_iff_compactSpace.mp
    (isClosed_connectedComponent (x := (1 : G))).isCompact
  have : ConnectedSpace H := isConnected_iff_connectedSpace.mp isConnected_connectedComponent
  obtain ⟨i, p, hi, hp, eq⟩ := component_retract he hr hre
  let a := i (orbit m 1)
  refine pullback_action hm hu (e := fun x ↦ a⁻¹ * i x) (r := fun g ↦ p (a * g))
    (continuous_const.mul hi) (hp.comp (continuous_const.mul continuous_id)) (fun x ↦ ?_)
    (inv_mul_cancel a)
  exact (congrArg p (mul_inv_cancel_left a _)).trans (eq x)

end TopologyByExample.MaltsevCompact
