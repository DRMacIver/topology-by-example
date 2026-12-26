/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.Eventual

/-!
# Enforcing ground witness choices by a tag

A finite list of closure requirements can be imposed by including
one parameter in the conditions. For witnesses use collection in
the transitive model and bounded elementarity in the submodel.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel PPointLimit ProperIteration PartitionTight ENS
variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A B X Y U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}

/-- One parameter in the submodel suffices to ensure the property. -/
def Tagged (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u} → Prop) :=
  ∃ t ∈ V, ∀ {θ K}, Model V θ K → t ∈ K → P K

namespace Tagged

variable {P Q : ZFSet.{u} → Prop}

/-- Membership of a specified set can be imposed. -/
theorem has (hx : x ∈ V) : Tagged V (fun K ↦ x ∈ K) :=
  ⟨x, hx, fun _ h ↦ h⟩

/-- Combine two tags. -/
theorem both (hp : Tagged V P) (hq : Tagged V Q) : Tagged V (fun K ↦ P K ∧ Q K) := by
  obtain ⟨x, hx, hp⟩ := hp
  obtain ⟨y, hy, hq⟩ := hq
  exact ⟨_, pair_mem hx hy, fun H h ↦ ⟨hp H (H.unpair h).1, hq H (H.unpair h).2⟩⟩

/-- Deduce a consequence within the submodel. -/
theorem imp (hp : Tagged V P) (h : ∀ {θ K}, Model V θ K → P K → Q K) : Tagged V Q := by
  obtain ⟨x, hx, hp⟩ := hp
  exact ⟨x, hx, fun H hx ↦ h H (hp H hx)⟩

/-- Close the submodel under witnesses of a definable relation on X. -/
theorem witness (hx : X ∈ V) {R : ZFSet.{u} → ZFSet.{u} → Prop} (hd : Definable2 V R) :
    Tagged V (fun K ↦ ∀ x ∈ X, x ∈ K → (∃ y ∈ V, R x y) → ∃ y ∈ K, R x y) := by
  let A := ZFSet.sep (fun x ↦ ∃ y ∈ V, R x y) X
  have ha : A ∈ V := sep_mem_of_definable (by zfdef [hd]) hx
  obtain ⟨B, hb, h⟩ := collection_of_definable hd ha fun _ h ↦ (ZFSet.mem_sep.mp h).2
  have hr := Chart.relation_mem hx hb hd
  apply ((has hb).both (has hr)).imp
  rintro θ K H ⟨hb', hr'⟩ x hx' hk he
  have hn : ∃ x, x ∈ K := ⟨x, hk⟩
  obtain ⟨y, hy, he⟩ := h x (ZFSet.mem_sep.mpr ⟨hx', he⟩)
  obtain ⟨z, hz, -, hp⟩ := pick_bounded H hb'
    (R := fun z ↦ ZFSet.pair x z ∈ Chart.relation X B R) (by bdef hn)
    ⟨y, hy, Chart.mem_relation.mpr ⟨hx', hy, he⟩⟩
  exact ⟨z, hz, (Chart.mem_relation.mp hp).2.2⟩

/-- Close the submodel under a unary ground operation. -/
theorem unary (hx : X ∈ V) {F : ZFSet.{u} → ZFSet.{u}}
    (hd : Definable2 V (fun z x ↦ z = F x)) :
    Tagged V (fun K ↦ ∀ x ∈ X, x ∈ K → F x ∈ V → F x ∈ K) := by
  apply (witness hx (R := fun x y ↦ y = F x) (by zfdef [hd])).imp
  intro θ K _ h x hx hk hv
  obtain ⟨_, hy, rfl⟩ := h x hx hk ⟨_, hv, rfl⟩
  exact hy

/-- Close the submodel under a binary ground operation. -/
theorem binary (hx : X ∈ V) (hy : Y ∈ V) {F : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hd : Definable3 V (fun z x y ↦ z = F x y)) :
    Tagged V (fun K ↦ ∀ x ∈ X, x ∈ K → ∀ y ∈ Y, y ∈ K → F x y ∈ V → F x y ∈ K) := by
  let R (p z : ZFSet.{u}) := ∃ x ∈ X, ∃ y ∈ Y, p = ZFSet.pair x y ∧ z = F x y
  have hr : Definable2 V R := by unfold R; zfdef [hd]
  apply (witness (prod_mem hx hy) hr).imp
  intro θ K H h x hx hk y hy hk' hv
  obtain ⟨z, hz, _, _, _, _, he, he'⟩ := h _ (ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩)
    (H.pair hk hk') ⟨_, hv, x, hx, y, hy, rfl, rfl⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  rwa [he'] at hz

end Tagged

end TopologyByExample.Forcing.LevelSelection
