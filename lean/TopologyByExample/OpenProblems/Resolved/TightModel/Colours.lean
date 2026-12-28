/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Souslin.Levels
public import TopologyByExample.OpenProblems.Resolved.TightModel.ConeSteps

/-!
# Countably many colours on a dense set of tree nodes

Above one countable level, every cone admits a single colour which is
dense there. We need the same level for all restrictions of promises
that can occur during the run.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TreePromises

open TransitiveModel ProperIteration ENS

variable {V : Set ZFSet.{u}} [TransitiveModel V]

variable {T Z I b : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable cover of a dense set has one member dense in a subcone. -/
theorem dense_colour (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T) (hz : Z ∈ V)
    (hc : IsCountableIn V Z) (hr : Definable2 V R) (hb : b ∈ T)
    (h : ∀ x ∈ T, b ⊆ x → ∃ d ∈ T, x ⊆ d ∧ ∃ z ∈ Z, R z d) :
    ∃ y ∈ T, b ⊆ y ∧ ∃ z ∈ Z, ∀ x ∈ T, y ⊆ x → ∃ d ∈ T, x ⊆ d ∧ R z d := by
  by_contra! hn
  let P (z x : ZFSet.{u}) := (∀ d ∈ T, x ⊆ d → ¬ b ⊆ d) ∨
    ∀ d ∈ T, x ⊆ d → ¬ R z d
  have hv := trans hT hb
  have hf : Definable2 V P := by unfold P; zfdef [hr]
  have hm (i) (_ : i ∈ Z) (x) (_ : x ∈ T) (y) (_ : y ∈ T) (hs : x ⊆ y) (h : P i x) :
      P i y := h.imp (fun h d hd hy ↦ h d hd fun _ hx ↦ hy (hs hx))
        (fun h d hd hy ↦ h d hd fun _ hx ↦ hy (hs hx))
  have hd (i) (hi : i ∈ Z) (x) (hx : x ∈ T) : ∃ y ∈ T, x ⊆ y ∧ P i y := by
    by_cases he : ∃ d ∈ T, x ⊆ d ∧ b ⊆ d
    · obtain ⟨d, hd, hxd, hbd⟩ := he
      obtain ⟨y, hy, hdy, h⟩ := hn d hd hbd i hi
      exact ⟨y, hy, fun _ h ↦ hdy (hxd h), .inr h⟩
    exact ⟨x, hx, fun _ h ↦ h, .inl fun d hd hxd hbd ↦ he ⟨d, hd, hxd, hbd⟩⟩
  obtain ⟨x, hx, hbx, he⟩ := ht.exists_common hT hz hc hf hm hd hb
  obtain ⟨d, hd, hxd, z, hz, hr⟩ := h x hx hbx
  exact (he z hz).elim (fun h ↦ h x hx (fun _ h ↦ h) hbx) fun h ↦ h d hd hxd hr

/-- If a colour only has to work on the intersection of a cone with the
one above b, the resulting requirement is dense on the whole tree. -/
theorem cone_colour (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T) (hz : Z ∈ V)
    (hc : IsCountableIn V Z) (hne : ∃ z, z ∈ Z) (hr : Definable2 V R)
    (h : ∀ x ∈ T, b ⊆ x → ∃ d ∈ T, x ⊆ d ∧ ∃ z ∈ Z, R z d) (t) (ht' : t ∈ T) :
    ∃ y ∈ T, t ⊆ y ∧ ∃ z ∈ Z, ∀ x ∈ T, y ⊆ x → b ⊆ x →
      ∃ d ∈ T, x ⊆ d ∧ R z d := by
  by_cases he : ∃ x ∈ T, t ⊆ x ∧ b ⊆ x
  · obtain ⟨x, hx, htx, hbx⟩ := he
    obtain ⟨y, hy, hxy, z, hz, hu⟩ := dense_colour hT ht hz hc hr hx
      fun w hw hxw ↦ h w hw fun _ h ↦ hxw (hbx h)
    exact ⟨y, hy, fun _ h ↦ hxy (htx h), z, hz, fun d hd hdy _ ↦ hu d hd hdy⟩
  obtain ⟨z, hz⟩ := hne
  exact ⟨t, ht', fun _ h ↦ h, z, hz,
    fun x hx htx hbx ↦ (he ⟨x, hx, htx, hbx⟩).elim⟩

/-- A simultaneous bound for countably many dense upward closed sets. -/
theorem common_level (hT : T ∈ V) (ht : IsBinarySouslinTreeIn V T) (hi : I ∈ V)
    (hc : IsCountableIn V I) (hr : Definable2 V R)
    (hm : ∀ i ∈ I, ∀ y ∈ T, ∀ z ∈ T, y ⊆ z → R i y → R i z)
    (hd : ∀ i ∈ I, ∀ x ∈ T, ∃ y ∈ T, x ⊆ y ∧ R i y) :
    ∃ γ ∈ aleph1In V, ∀ i ∈ I, ∀ t ∈ T, γ ⊆ dom t → R i t := by
  have hs : Definable2 V (fun i γ ↦ ∀ t ∈ T, (∀ α ∈ γ, α ∈ dom t) → R i t) := by
    zfdef [hr]
  obtain ⟨γ, hγ, h⟩ := exists_countable_bound hi hc hs fun i h ↦
    ht.exists_level hT ((hr.spec (trans hi h)).of_iff fun _ _ ↦ Iff.rfl) (hm i h) (hd i h)
  refine ⟨γ, hγ, fun i h' t ht hs ↦ ?_⟩
  obtain ⟨α, hα, ha⟩ := h i h'
  exact ha t ht fun _ h ↦ hs ((isOrdinal_aleph1In.mem hγ).isTransitive _ hα h)

end TopologyByExample.Forcing.TreePromises
