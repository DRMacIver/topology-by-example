/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundaryGerms.Near
public import Mathlib.Topology.MetricSpace.Perfect
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Tactic.TypeStar

/-!
# Continuum many common closure points

In a Polish coordinate space an uncountable closed set
contains continuum many disjoint uncountable compact sets.
Each contains the image of a common limit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

namespace Coordinates

open UltrafilterRows Cardinal

private abbrev C := ℕ → Bool

theorem cantor_size : #(ℕ → Bool) = 𝔠 := by
  rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat]
  rfl

private def doubled : C × C ≃ₜ C :=
  Homeomorph.sumArrowHomeomorphProdArrow.symm.trans
    (Homeomorph.piCongrLeft (Y := fun _ ↦ Bool) Equiv.natSumNatEquivNat)

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] [PolishSpace Y]
  {e : X → Y}

theorem large (h : CommonClosure e) (hi : Injective e) (he : Continuous e)
    (A : ℕ → Set X) (hu : ¬ (⋂ n, closure (e '' A n)).Countable) :
    𝔠 ≤ #(⋂ n, closure (A n)) := by
  obtain ⟨f, hs, hf, hfi⟩ := (isClosed_iInter fun n ↦
    (show IsClosed (closure (e '' A n)) from isClosed_closure)
    ).exists_nat_bool_injection_of_not_countable hu
  let g (a b : C) := f (doubled (a, b))
  have hg (a : C) : Injective (g a) := fun _ _ h ↦
    congrArg Prod.snd (doubled.injective (hfi h))
  have pick (a : C) : ∃ x, e x ∈ range (g a) ∧ ∀ n, x ∈ closure (A n) := by
    have hc : Continuous (g a) := hf.comp (doubled.continuous.comp
      (continuous_const.prodMk continuous_id))
    apply near h hi he A (isCompact_range hc).isClosed
    · intro hn
      have hm := le_aleph0_iff_set_countable.mpr
        ((hn.preimage (hg a)).mono
          (show (univ : Set C) ⊆ g a ⁻¹' range (g a) from fun b _ ↦ mem_range_self b))
      rw [mk_univ, show #C = 𝔠 from cantor_size] at hm
      exact aleph0_lt_continuum.not_ge hm
    rintro n _ ⟨b, rfl⟩
    exact mem_iInter.mp (hs (mem_range_self _)) n
  choose x hx hm using pick
  have hall (a) : x a ∈ ⋂ n, closure (A n) := mem_iInter.mpr (hm a)
  let q (a : C) : (⋂ n, closure (A n) : Set X) := ⟨x a, hall a⟩
  have hq : Injective q := by
    intro a b hab
    have he : x a = x b := congrArg Subtype.val hab
    obtain ⟨u, hu⟩ := hx a
    obtain ⟨v, hv⟩ := hx b
    exact congrArg Prod.fst (doubled.injective (hfi
      (hu.trans ((congrArg e he).trans hv.symm))))
  have hl := lift_mk_le_lift_mk_of_injective hq
  rwa [show #C = 𝔠 from cantor_size, lift_continuum, lift_uzero] at hl

end Coordinates

end TopologyByExample.BoundaryGerms
