/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleStar
public import TopologyByExample.Theorems.SpecializationContractions
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Analysis.Real.Cardinality

/-!
# Contraction and discrete layers of the doubled star

The tips collapse to the leaves. Each arm can then move to its edge,
and every edge specializes to the centre. Separating the four kinds of
points and the two copies gives a finite cover by discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal

namespace TopologyByExample.DoubleStar

open Point SpecializationContractions

private def foldTips : Point → Point
  | tip r => leaf r
  | p => p

private def toEdge : Point → Point
  | hub => hub
  | leaf r | edge r | tip r => edge r

private def liftMap (f : Point → Point) (h : ∀ p q, Above p q → Above (f p) (f q)) :
    C(Space, Space) :=
  ⟨fun x ↦ ⟨f x.val, false⟩, continuous_def.mpr fun _ hu x hx y hy ↦
    hu _ hx _ (h x.val y.val hy)⟩

/-- Three pointwise specialization homotopies contract the space to the centre. -/
theorem contractible : ContractibleSpace Space := by
  let f := liftMap foldTips (by
    intro p q
    cases p <;> cases q <;> simp [Above, foldTips])
  let g := liftMap toEdge (by
    intro p q
    cases p <;> cases q <;> simp [Above, toEdge])
  let c : Space := ⟨hub, false⟩
  have hf : (ContinuousMap.id Space).Homotopic f := by
    apply homotopic_of_specializes
    rintro ⟨(_ | r | r | r), b⟩ <;> apply spec_iff.mpr <;> simp [f, liftMap, foldTips, Above]
  have hg : g.Homotopic f := by
    apply homotopic_of_specializes
    rintro ⟨(_ | r | r | r), b⟩ <;> apply spec_iff.mpr <;>
      simp [f, g, liftMap, foldTips, toEdge, Above]
  have hc : g.Homotopic (ContinuousMap.const Space c) := by
    apply homotopic_of_specializes
    rintro ⟨(_ | r | r | r), b⟩ <;> apply spec_iff.mpr <;> simp [c, g, liftMap, toEdge, Above]
  exact (contractible_iff_id_nullhomotopic _).mpr ⟨c, (hf.trans hg.symm).trans hc⟩

private def kind : Point → ℕ
  | hub => 0
  | leaf _ => 1
  | edge _ => 2
  | tip _ => 3

private def arm : Point → ℝ
  | hub => 0
  | leaf r | edge r | tip r => r

private def layer (x : Space) := Encodable.encode (kind x.val, x.copy)

private theorem same_layer {x y : Space} (h : layer x = layer y) :
    kind x.val = kind y.val ∧ x.copy = y.copy :=
  Prod.mk.inj (Encodable.encode_injective h)

private theorem same_point {x y : Space} (h : layer x = layer y) (he : x.val = y.val) :
    x = y := by
  have hb := (same_layer h).2
  cases x
  cases y
  simp_all

private theorem above_kind (p q : Point) (h : kind p = kind q) (ha : Above p q) : p = q := by
  cases p <;> cases q <;> simp_all [kind, Above]

/-- Within a layer given by kind and copy the stars isolate the individual points. -/
theorem countableDimensional : CountableDimensionalSpace Space := by
  let A (n : ℕ) := {x | layer x = n}
  refine ⟨A, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨layer x, rfl⟩, fun n ↦ ?_⟩
  have : DiscreteTopology (A n) := by
    rw [← isDiscrete_iff_discreteTopology]
    refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
      ⟨star x.val, star_open _, Set.ext fun y ↦ ?_⟩
    constructor
    · rintro ⟨hy, hn⟩
      have h : layer x = layer y := (show layer x = n from hx).trans (Eq.symm hn)
      exact (same_point h (above_kind _ _ (same_layer h).1 hy)).symm
    · rintro rfl
      exact ⟨mem_star _, hx⟩
  infer_instance

private theorem kind_arm (p q : Point) (h : kind p = kind q) (ha : arm p = arm q) : p = q := by
  cases p <;> cases q <;> simp_all [kind, arm]

/-- A natural number recording the layer and a real arm index suffice. -/
theorem cardinal : #Space ≤ 𝔠 := by
  have hi : Function.Injective (fun x : Space ↦ (layer x, arm x.val)) := by
    intro x y he
    obtain ⟨h, ha⟩ := Prod.mk.inj he
    exact same_point h (kind_arm _ _ (same_layer h).1 ha)
  refine (mk_le_of_injective hi).trans_eq ?_
  rw [mk_prod, mk_nat, mk_real, lift_id, lift_id]
  exact Cardinal.mul_eq_right aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero

end TopologyByExample.DoubleStar
