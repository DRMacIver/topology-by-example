/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteTorus.Half
public import TopologyByExample.Theorems.CofiniteTorus.Compact
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.EMetricSpace.Paracompact
import Mathlib.Topology.NoetherianSpace
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Which compact deletions preserve paracompactness?

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

/-- The compact vertical fibre above the unique fixed point of halving. -/
def zeroFibre : Set Rational := range (fun t ↦ fold half ℕ (0, t))

/-- Compactness of the fixed fibre. -/
theorem compact_zeroFibre : IsCompact zeroFibre :=
  isCompact_range ((proper_fold half ℕ).continuous.comp (continuous_const.prodMk continuous_id))

private theorem half_zero : half 0 = 0 := zero_mul _

private theorem half_double (x : ℚ) : half (x * 2) = x := by
  change x * 2 * (1 / 2) = x
  ring

/-- Precisely the points represented at label zero lie in the fixed fibre. -/
theorem mem_zeroFibre (x : ℚ) (t : Height ℕ) : fold half ℕ (x, t) ∈ zeroFibre ↔ x = 0 := by
  refine ⟨?_, fun h ↦ h.symm ▸ mem_range_self t⟩
  rintro ⟨s, h⟩
  rcases (fold_eq half ℕ (0, s) (x, t)).mp h with h | ⟨_, h⟩ | ⟨_, h⟩
  · exact (congrArg Prod.fst h).symm
  · exact (congrArg Prod.fst h).symm.trans (half.symm_apply_eq.mpr half_zero.symm)
  · exact (congrArg Prod.fst h).symm.trans half_zero

private theorem compact_doubling {A : Set ℚ} (hk : IsCompact A) (hne : A.Nonempty)
    (hd : ∀ x ∈ A, x * 2 ∈ A) : A ⊆ {0} := by
  obtain ⟨x, hx, hm⟩ := hk.exists_isMaxOn hne (continuous_abs.continuousOn)
  have he := isMaxOn_iff.mp hm (x * 2) (hd x hx)
  rw [abs_mul, abs_of_pos (by norm_num : (0 : ℚ) < 2)] at he
  intro y hy
  have hu := isMaxOn_iff.mp hm y hy
  exact abs_eq_zero.mp (le_antisymm (by linarith) (abs_nonneg _))

/-- The fixed fibre is the only nonempty compact union of entire fibres. -/
theorem compact_saturated_iff {K : Set Rational} (hk : IsCompact K) :
    Saturated Kᶜ ↔ K = ∅ ∨ K = zeroFibre := by
  constructor
  · intro hs
    rcases K.eq_empty_or_nonempty with he | hn
    · exact Or.inl he
    right
    let A := Prod.fst '' (fold half ℕ ⁻¹' K)
    have ha : IsCompact A := (compact_iff half ℕ K).mp hk |>.1
    have he (x : ℚ) (t : Height ℕ) : fold half ℕ (x, t) ∈ K ↔ x ∈ A := by
      refine ⟨fun h ↦ ⟨(x, t), h, rfl⟩, ?_⟩
      rintro ⟨⟨x, u⟩, hu, rfl⟩
      exact by_contra fun h ↦ hs x t h u hu
    obtain ⟨p, hp⟩ := hn
    obtain ⟨⟨a, t⟩, rfl⟩ := surjective_fold half ℕ p
    have hm : a ∈ A := (he a t).mp hp
    have hd (x : ℚ) (hx : x ∈ A) : x * 2 ∈ A := by
      apply (he _ stop).mp
      rw [fold_stop, half_double]
      exact (he _ start).mpr hx
    have ht := compact_doubling ha ⟨a, hm⟩ hd
    ext p
    obtain ⟨⟨x, u⟩, rfl⟩ := surjective_fold half ℕ p
    rw [he, mem_zeroFibre]
    exact ⟨fun hx ↦ ht hx, fun hx ↦ (hx.trans (show a = 0 from ht hm).symm).symm ▸ hm⟩
  · rintro (rfl | rfl) x t ht u
    · exact fun h ↦ h
    · exact fun hu ↦ ht ((mem_zeroFibre x t).mpr ((mem_zeroFibre x u).mp hu))

/-- A compact deletion preserves either paracompactness or countable
paracompactness exactly for the empty set and the fixed fibre. -/
theorem compact_deletion {K : Set Rational} (hk : IsCompact K) :
    (CountablyParacompactSpace (Kᶜ : Set Rational) ↔ K = ∅ ∨ K = zeroFibre) ∧
    (ParacompactSpace (Kᶜ : Set Rational) ↔ K = ∅ ∨ K = zeroFibre) := by
  have := nowhere_rat
  have : HereditarilyParacompactSpace ℚ := ⟨fun _ ↦ inferInstance⟩
  obtain ⟨h₁, h₂⟩ := paracompact_criterion closed_character_rat (full_dense hk)
  exact ⟨h₁.trans (compact_saturated_iff hk), h₂.trans (compact_saturated_iff hk)⟩

/-- The fixed fibre is compact, and it is the only nonempty compact set whose
deletion preserves either paracompactness or countable paracompactness. -/
theorem compact_deletions : IsCompact zeroFibre ∧ ∀ K : Set Rational, IsCompact K →
    (CountablyParacompactSpace (Kᶜ : Set Rational) ↔ K = ∅ ∨ K = zeroFibre) ∧
    (ParacompactSpace (Kᶜ : Set Rational) ↔ K = ∅ ∨ K = zeroFibre) :=
  ⟨compact_zeroFibre, fun _ hk ↦ compact_deletion hk⟩

end TopologyByExample.CofiniteTorus
