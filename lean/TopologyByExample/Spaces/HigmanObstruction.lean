/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HigmanRealization
public import TopologyByExample.Spaces.HigmanCocycle
public import TopologyByExample.Spaces.OrderOctahedron
import Mathlib.Tactic.TypeStar

/-!
# The acyclic order complex with Higman fundamental group is not aspherical

Lift the octahedron with pairs of vertices (20, 24), (55, 60) and (62, 80)
to the universal cover. The edge labels integrate to Higman group elements
on vertices. Alternating signs along an infinite cyclic subgroup turn the
twisted triangle weights into an ordinary cocycle modulo three. It evaluates
to one on the octahedral cycle, so the cover cannot be acyclic.

The covering argument is adapted from `FiniteT0SheetSigns` and `FiniteT0BubbleObstruction`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset.Pi1Cert.Examples.HigmanCocycle

open EdgePath GroupTheory TopologyByExample.FinitePoset.Octahedral

section Signs

open CategoryTheory

variable {P G : Type*} [PartialOrder P] [TopologicalSpace P] [Topology.IsUpperSet P]
  [SimplyConnectedSpace P] [Group G]

/-- Integrate edge labels from a chosen starting point. -/
private theorem integrate_labels (L : Edge P → G) (hL : IsCocycle L) (o : P) :
    ∃ q : P → G, q o = 1 ∧ ∀ (x y : P) (h : x < y), q y = q x * L ⟨(x,y), h⟩ := by
  let r (x : P) := FundamentalGroupoid.fromPath
    (Path.Homotopic.Quotient.mk (PathConnectedSpace.somePath o x))
  refine ⟨fun x ↦ ((holonomy hL).map (r x) : G)⁻¹, ?_, ?_⟩
  · have eq : r o = 𝟙 _ := Subsingleton.elim (α := Path.Homotopic.Quotient o o) _ _
    dsimp only
    rw [eq, CategoryTheory.Functor.map_id]
    exact inv_one
  intro x y h
  have e : r y = r x ≫ chartArrow x le_rfl h.le :=
    Subsingleton.elim (α := Path.Homotopic.Quotient o y) _ _
  have m : ((holonomy hL).map (r y) : G) =
      (show G from (holonomy hL).map (chartArrow x le_rfl h.le)) *
        (show G from (holonomy hL).map (r x)) := by
    rw [e, Functor.map_comp]
    rfl
  dsimp only
  rw [m, holonomy_map_chartArrow, eps_self, eps_of_lt L h]
  simp

/-- Weight just the sheets on the chosen infinite cyclic orbit. -/
private theorem alternating_orbit (g : G) (hg : ¬ IsOfFinOrder g) :
    ∃ w : G → ℤ, w 1 = 1 ∧ ∀ x, w (x * g) = -w x := by
  classical
  let f := fun x : G ↦ if h : ∃ n : ℤ, g ^ n = x then ↑((-1 : ℤˣ) ^ h.choose) else (0 : ℤ)
  have val (n : ℤ) : f (g ^ n) = ↑((-1 : ℤˣ) ^ n) := by
    have h : ∃ m : ℤ, g ^ m = g ^ n := ⟨n, rfl⟩
    have e : h.choose = n := injective_zpow_iff_not_isOfFinOrder.mpr hg h.choose_spec
    simp [f, h, e]
  refine ⟨f, by simpa using val 0, ?_⟩
  intro x
  by_cases h : ∃ n : ℤ, g ^ n = x
  · obtain ⟨n, rfl⟩ := h
    rw [← zpow_add_one, val, val, zpow_add_one]
    simp
  have hn : ¬ ∃ n : ℤ, g ^ n = x * g := by
    rintro ⟨n, hn⟩
    exact h ⟨n-1, by rw [zpow_sub_one, hn, mul_inv_cancel_right]⟩
  simp [f, h, hn]

end Signs

private theorem detect_cover {P : Type} [PartialOrder P] [TopologicalSpace P]
    [Topology.IsUpperSet P] [SimplyConnectedSpace P]
    (small : ∀ x : P, ∃ V : Set P, IsOpen V ∧ x ∈ V ∧ V.Finite)
    (π : P → acyclic84Code.Space) (h : OrderCover π) (sur : Function.Surjective π) :
    ¬ Subsingleton (SingularHomology ℤ P 2) := by
  let a (i : Bool) : acyclic84Code.Space := ⟨if i then 24 else 20, by cases i <;> decide⟩
  let b (i : Bool) : acyclic84Code.Space := ⟨if i then 60 else 55, by cases i <;> decide⟩
  let c (i : Bool) : acyclic84Code.Space := ⟨if i then 80 else 62, by cases i <;> decide⟩
  obtain ⟨A, B, C, ab, bc, pa, pb, pc⟩ := h.lift_octahedron sur a b c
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

end TopologyByExample.FinitePoset.Pi1Cert.Examples.HigmanCocycle

namespace TopologyByExample.HigmanRealization

open FinitePoset.Pi1Cert.Examples

/-- The acyclic 84-vertex complex has nonvanishing higher homotopy. -/
theorem asph : ¬AsphericalSpace Space := by
  intro h
  let : PartialOrder acyclic84Code.Space := specializationOrder acyclic84Code.Space
  let : Fintype acyclic84Code.Space := Fintype.ofFinite acyclic84Code.Space
  let : Topology.IsUpperSet acyclic84Code.Space :=
    FiniteT0.isUpperSet_specializationOrder acyclic84Code.Space
  let e := Topology.IsUpperSet.WithUpperSetHomeomorph (α := acyclic84Code.Space)
  apply HigmanCocycle.acyclic84_not_aspherical
  apply (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e.toHomotopyEquiv).mp
  exact (@McCord.Realization.asphericalSpace_iff acyclic84Code.Space
    (specializationOrder acyclic84Code.Space) (Fintype.ofFinite acyclic84Code.Space)).mp h

end TopologyByExample.HigmanRealization
