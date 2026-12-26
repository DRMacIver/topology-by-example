/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiFull.Late
public import TopologyByExample.Forcing.HitSystems.Basic
import TopologyByExample.Forcing.HechlerIteration.Ground
import TopologyByExample.Forcing.Layer008
import TopologyByExample.Forcing.PartitionForcing.Width

/-!
# A criterion for keeping systems with hits

If each table of a narrow family can be settled below each condition which forces the family to be
unbounded, then a system of neighbourhoods has hits of the same width in the extension.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SubOstaszewski

open TransitiveModel PartitionForcing

variable {w : ℕ∞}

section Ground

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The finite sets of size at most `k`. -/
theorem exists_narrow_ground {N : Set ZFSet.{u}} [TransitiveModel N]
    (h1 : aleph1In N = aleph1In V) {Y : ZFSet.{u}} (hYs : Y ⊆ finSets N) (hY : Narrow w N Y) :
    ∃ A ∈ V, A ⊆ finSets V ∧ Narrow w V A ∧ Y ⊆ A := by
  rw [finSets_congr h1] at hYs
  rcases (narrow_congr h1).mp hY with ⟨hw, β, hβ, h⟩ | ⟨k, hkw, h⟩
  · have hβV := trans aleph1In_mem hβ
    exact ⟨ZFSet.sep (fun F ↦ F ⊆ β) (finSets V), sep_mem_of_definable (by zfdef) finSets_mem,
      ZFSet.sep_subset, .inl ⟨hw, β, hβ, fun F hF ↦ (ZFSet.mem_sep.mp hF).2⟩,
      fun F hF ↦ ZFSet.mem_sep.mpr ⟨hYs hF, h F hF⟩⟩
  · have hk : zfNat.{u} k ∈ V := trans omega_mem (zfNat_mem_omega k)
    have hi {F : ZFSet.{u}} (hF : F ∈ V) :
        HasInjectionIn V F (zfNat k) ↔ {x | x ∈ F}.encard ≤ k := by
      rw [hasInjectionIn_iff_size hF hk (size_zfNat k ▸ ENat.natCast_ne_top k), size_zfNat, size]
    refine ⟨ZFSet.sep (fun F ↦ HasInjectionIn V F (zfNat k)) (finSets V),
      sep_mem_of_definable (by unfold HasInjectionIn IsInjection; zfdef) finSets_mem,
      ZFSet.sep_subset, .inr ⟨k, hkw, fun F hF ↦ ?_⟩, fun F hF ↦ ZFSet.mem_sep.mpr ⟨hYs hF, ?_⟩⟩
    · obtain ⟨hF, h⟩ := ZFSet.mem_sep.mp hF
      exact (hi (trans finSets_mem hF)).mp h
    · exact (hi (trans finSets_mem (hYs hF))).mpr (h F hF)

end Ground

variable {M : CTM.{u}} {T : ZFSet.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-- **Criterion.** If below each condition which forces a family of members of a small set to be
unbounded the family can be settled, then the system is full in the extension. -/
theorem isHitIn_extend (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier) (hT : T ∈ M.carrier)
    (h : ∀ A ∈ M.carrier, A ⊆ finSets M.carrier → Narrow w M.carrier A → ∀ D, IsFamily P A D →
      ∀ p ∈ P.P, LateFam T P A D p →
        ∃ q, P.Le q p ∧ ∃ β ∈ aleph1In M.carrier, SettledFam T P A D q β) :
    IsHitIn w (M.extend P hG).carrier T := by
  intro Y hY hYs hYm hYu
  obtain ⟨A, hA, hAs, hAm, hYA⟩ := exists_narrow_ground h1 hYs hYm
  exact hasLimits_extend hG h1 hT hA (h A hA hAs hAm) hY hYA hYu

end TopologyByExample.Forcing.SubOstaszewski
