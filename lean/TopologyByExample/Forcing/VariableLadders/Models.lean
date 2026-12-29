/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Elementary
import TopologyByExample.Forcing.TreePoset.Promise

/-!
# Closure under sections of a relation

Fixing one parameter suffices to ensure closure under all sections
of a given relation. The domain of the section is then available
for a test, and any successful request in the model has its own
witness in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

/-- A property of all countable elementary submodels containing some parameter. -/
def WithParameter (V : Set ZFSet.{u}) [TransitiveModel V] (P : ZFSet.{u} → Prop) : Prop :=
  ∃ x ∈ V, ∀ θ K, Model V θ K → x ∈ K → P K

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y Z x θ K R : ZFSet.{u}}
variable {P Q : ZFSet.{u} → Prop}

theorem WithParameter.and (hp : WithParameter V P) (hq : WithParameter V Q) :
    WithParameter V (fun K ↦ P K ∧ Q K) := by
  obtain ⟨x, hx, h⟩ := hp
  obtain ⟨y, hy, g⟩ := hq
  exact ⟨_, pair_mem hx hy, fun θ K hm hk ↦
    ⟨h θ K hm (hm.unpair hk).1, g θ K hm (hm.unpair hk).2⟩⟩

theorem WithParameter.imp (hp : WithParameter V P)
    (h : ∀ θ K, Model V θ K → P K → Q K) : WithParameter V Q := by
  obtain ⟨x, hx, hp⟩ := hp
  exact ⟨x, hx, fun θ K hm hk ↦ h θ K hm (hp θ K hm hk)⟩

theorem WithParameter.sections (hX : X ∈ V) (hY : Y ∈ V)
    {A : ZFSet.{u} → ZFSet.{u} → Prop} (ha : Definable2 V A) :
    WithParameter V fun K ↦ ∀ x ∈ X, x ∈ K → ZFSet.sep (A x) Y ∈ K := by
  refine ⟨_, pair_mem hY (pairSep_mem ha hX hY), fun _ _ hm hk x hx hxK ↦ ?_⟩
  obtain ⟨hy, ht⟩ := hm.unpair hk
  have he : ZFSet.sep (A x) Y =
      ZFSet.sep (fun y ↦ ZFSet.pair x y ∈ ZFSet.pairSep A X Y) Y := by
    ext y
    simp [hx]
  rw [he]
  exact hm.section_mem hy ht hxK

theorem WithParameter.reflects (hX : X ∈ V) (hY : Y ∈ V)
    {A : ZFSet.{u} → ZFSet.{u} → Prop} (ha : Definable2 V A) :
    WithParameter V fun K ↦ ∀ x ∈ X, x ∈ K →
      (∃ y ∈ Y, A x y) → ∃ y ∈ K, y ∈ Y ∧ A x y := by
  apply (WithParameter.sections hX hY ha).imp
  rintro _ _ hm hs x hx hxK ⟨y, hy, h⟩
  obtain ⟨z, hz, hz'⟩ := hm.pick (hs _ hx hxK) ⟨y, ZFSet.mem_sep.mpr ⟨hy, h⟩⟩
  exact ⟨z, hz, ZFSet.mem_sep.mp hz'⟩

theorem domain_mem (hK : Model V θ K) (hR : R ∈ K) : dom R ∈ K :=
  TreePoset.model_dom_mem hK hR

theorem witness_in_model (hK : Model V θ K) (hR : R ∈ K) (hx : x ∈ K) (h : x ∈ dom R) :
    ∃ y ∈ K, ZFSet.pair x y ∈ R := by
  obtain ⟨y, hy⟩ := mem_dom.mp h
  obtain ⟨z, hz, hz'⟩ := hK.pick (hK.section_mem (hK.sUnion_mem (hK.sUnion_mem hR)) hR hx)
    ⟨y, ZFSet.mem_sep.mpr ⟨snd_mem_sUnion_sUnion hy, hy⟩⟩
  exact ⟨z, hz, (ZFSet.mem_sep.mp hz').2⟩

end TopologyByExample.Forcing.VariableLadders
