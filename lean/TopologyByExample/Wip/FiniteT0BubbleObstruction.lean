/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0BubbleFaces
public import TopologyByExample.Wip.FiniteT0LiftOctahedron
public import TopologyByExample.Theorems.OrderDuality.Criterion
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The 84-point acyclic order is not aspherical

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples

open Bubble TopologyByExample.FinitePoset.Dual GroupTheory EdgePath

private theorem detect_cover {P : Type} [PartialOrder P] [TopologicalSpace P]
    [Topology.IsUpperSet P] [SimplyConnectedSpace P]
    (small : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (π : P → acyclic84Code.Space) (h : OrderCover π) (sur : Function.Surjective π) :
    ¬ Subsingleton (SingularHomology ℤ P 2) := by
  let a (i : Bool) : acyclic84Code.Space := ⟨if i then 24 else 20, by cases i <;> decide⟩
  let b (i : Bool) : acyclic84Code.Space := ⟨if i then 60 else 55, by cases i <;> decide⟩
  let c (i : Bool) : acyclic84Code.Space := ⟨if i then 80 else 62, by cases i <;> decide⟩
  obtain ⟨A,B,C,ab,bc,pa,pb,pc⟩ := h.lift_octahedron sur a b c
    (fun i j ↦ lt_iff_ltb.mpr (octahedron i j false).1)
    (fun j k ↦ lt_iff_ltb.mpr (octahedron false j k).2.1)
  let L := fun e : Edge P ↦ label (π e.val.1).val (π e.val.2).val
  have hl : IsCocycle L := fun x y z xy yz ↦
    label_cocycle _ _ _ (h.strict xy) (h.strict yz)
  obtain ⟨q, start, move⟩ := integrate_labels L hl (B false)
  obtain ⟨f, unit, flip⟩ := alternating_orbit twist twist_infinite
  let w (g : HigmanGroup) : ZMod 3 := f g
  have neg (g) : w (g * twist) = -w g := by simp [w, flip]
  let v (x y z : P) := w (q x) * weight (π x).val (π y).val (π z).val
  apply OrderCover.detect small A B C ab bc v
  · intro x y z t xy yz zt
    unfold v
    rw [move _ _ xy]
    exact face _ _ _ _ (h.strict xy) (h.strict yz) (h.strict zt) w neg _
  · intro i j k
    have triv : L ⟨(A i, B false), ab i false⟩ = 1 := by
      change label (π (A i)).val (π (B false)).val = 1
      rw [pa, pb]
      exact empty_label (octahedron i false false).2.2.1
    have step := move _ _ (ab i false)
    rw [triv, mul_one, start] at step
    unfold v
    rw [pa, pb, pc, ← step, show w 1 = 1 by simp [w, unit], one_mul]
    have eq : weight (a i).val (b j).val (c k).val =
        (if i && j && k then 1 else 0) := (octahedron i j k).2.2.2.2
    rw [eq]
    push_cast
    rfl

/-- The universal cover has a two-cycle detected by the twisted cocycle. -/
theorem acyclic84_not_aspherical : ¬ AsphericalSpace acyclic84Code.Space := by
  intro hasp
  have := acyclic84_pathConnectedSpace
  let D := regularUniversalCoverOfFiniteT0 (acyclic84Tree.rootPoint acyclic84Tree_check)
  let E := D.TotalSpace
  have hp := D.isQuotientCoveringMap
  have inj : ∀ y, ∃ V ∈ 𝓝 y, InjOn D.proj V := by
    intro y
    obtain ⟨V, ho, hy, hi⟩ := hp.isCoveringMap.isLocalHomeomorph.isLocallyInjective y
    exact ⟨V, ho.mem_nhds hy, hi⟩
  have small := exists_finite_open_of_locallyInjective inj
  have : T0Space E := t0Space_of_locallyInjective hp.continuous inj
  have : AlexandrovDiscrete E := alexandrov_of_finite_open small
  have : SimplyConnectedSpace E := D.simplyConnectedSpace
  let : PartialOrder E := specializationOrder E
  have : Topology.IsUpperSet E := FiniteT0.isUpperSet_specializationOrder E
  exact detect_cover small D.proj (OrderCover.regular hp) hp.surjective
    ((TopologyByExample.acyclic_of_simplyConnected_aspherical D.asphericalSpace).vanish 2
      (by decide))

assert_standard_axioms acyclic84_not_aspherical

end TopologyByExample.FinitePoset.Pi1Cert.Examples
