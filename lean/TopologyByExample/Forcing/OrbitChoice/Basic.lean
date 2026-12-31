/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Order
public import TopologyByExample.Forcing.HechlerSplitting.Transfer
public import TopologyByExample.Forcing.TowerQSet.Property

/-!
# The four possible factors in an orbit of forcing notions

Each factor is a preorder on the first uncountable ordinal, with zero as its
largest element. The enumeration witnessing the presentation need not be unique.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitChoice

open TransitiveModel

/-- Laver–Prikry forcing for an ultrafilter. Using the full relation in `Tower.Good`
makes its extra condition on functions automatic. -/
@[expose] def Prikry (V : Set ZFSet.{u}) [TransitiveModel V] (R : ZFSet.{u}) : Prop :=
  ∃ U ∈ V, Tower.Good V (ZFSet.prod (aleph1In V) ZFSet.omega) (aleph1In V) U ∧
    ∃ e ∈ V, Avoid.IsCopy (Tower.dual V U) R (aleph1In V) e

/-- A presentation of Hechler, Laver–Prikry, separation or free set forcing,
in that order. Only the last two have a prescribed parameter. -/
@[expose] def Kind (V : Set ZFSet.{u}) [TransitiveModel V] (k x R : ZFSet.{u}) : Prop :=
  R ∈ V ∧ R ⊆ ZFSet.prod (aleph1In V) (aleph1In V) ∧
    ((k = ∅ ∧ ∃ e ∈ V, Hechler.IsCopy V R (aleph1In V) e) ∨
      (k = zfNat 1 ∧ Prikry V R) ∨
      (k = zfNat 2 ∧ x ∈ V ∧ x ⊆ cantorRealsIn V ∧ ∃ e ∈ V, FreeQSet.Copy V x R e) ∨
      (k = zfNat 3 ∧ FreePoset.Thin V x ∧
        ∃ e ∈ V, FreePoset.IsCopy (FreePoset.freeParts V x) (FreePoset.promises V x)
          R (aleph1In V) e))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {k x R : ZFSet.{u}}

theorem Prikry.tower (h : Prikry V R) :
    Tower.Prikry V (ZFSet.prod (aleph1In V) ZFSet.omega) R (aleph1In V) := by
  obtain ⟨U, hU, hu, e, he, hc⟩ := h
  exact ⟨U, hU, hu.nonempty, hu.directed, fun _ ↦ hu, e, he, hc⟩

namespace Kind

theorem pre (h : Kind V k x R) : Hechler.IsPre (aleph1In V) R := by
  have h0 : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  obtain ⟨-, hs, ⟨-, _, -, hc⟩ | ⟨-, hp⟩ | ⟨-, hx, -, _, he, hc⟩ | ⟨-, -, _, -, hc⟩⟩ := h
  · refine ⟨hs, h0, fun _ ↦ hc.refl, fun _ ↦ hc.le_zero h0, fun _ _ _ h₁ h₂ ↦ ?_⟩
    obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hs h₁)
    exact hc.trans hi hj (ZFSet.pair_mem_prod.mp (hs h₂)).2 h₁ h₂
  · obtain ⟨hr, ht, hl⟩ := hp.tower.preorder hs
    exact ⟨hs, h0, hr, ht, hl⟩
  · have hp := hc.isCountablePreorder hx he
    refine ⟨hs, h0, hp.refl, hp.top, fun _ _ _ h₁ h₂ ↦ ?_⟩
    obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hs h₁)
    exact hp.trans _ hi _ hj _ (ZFSet.pair_mem_prod.mp (hs h₂)).2 h₁ h₂
  refine ⟨hs, h0, fun _ ↦ hc.refl, fun _ ↦ hc.le_zero, fun _ _ _ h₁ h₂ ↦ ?_⟩
  obtain ⟨hi, hj⟩ := ZFSet.pair_mem_prod.mp (hs h₁)
  exact hc.trans hi hj (ZFSet.pair_mem_prod.mp (hs h₂)).2 h₁ h₂

theorem hechler (h : Kind V ∅ x R) : ∃ e ∈ V, Hechler.IsCopy V R (aleph1In V) e := by
  simpa [← show zfNat.{u} 0 = ∅ from rfl, zfNat_injective.eq_iff] using h.2.2

theorem prikry (h : Kind V (zfNat 1) x R) : Prikry V R := by
  simpa [← show zfNat.{u} 0 = ∅ from rfl, zfNat_injective.eq_iff] using h.2.2

theorem separation (h : Kind V (zfNat 2) x R) : ∃ e ∈ V, FreeQSet.Copy V x R e := by
  suffices x ∈ V ∧ x ⊆ cantorRealsIn V ∧ ∃ e ∈ V, FreeQSet.Copy V x R e from this.2.2
  simpa [← show zfNat.{u} 0 = ∅ from rfl, zfNat_injective.eq_iff] using h.2.2

theorem free (h : Kind V (zfNat 3) x R) :
    ∃ e ∈ V, FreePoset.IsCopy (FreePoset.freeParts V x) (FreePoset.promises V x)
      R (aleph1In V) e := by
  suffices FreePoset.Thin V x ∧ ∃ e ∈ V, FreePoset.IsCopy (FreePoset.freeParts V x)
      (FreePoset.promises V x) R (aleph1In V) e from this.2
  simpa [← show zfNat.{u} 0 = ∅ from rfl, zfNat_injective.eq_iff] using h.2.2

end Kind

end TopologyByExample.Forcing.OrbitChoice
