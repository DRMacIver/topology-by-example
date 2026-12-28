/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofSigma
public import TopologyByExample.Theorems.CountableCompactSubsets
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A cardinal bound from a network modulo compact sets

In a T₁ space, the network sets containing a given cover member
determine that member. For a cover by countable compact sets,
one extra natural number then specifies a point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology Cardinal

namespace TopologyByExample.LindelofSigma

/-- A T₁ Lindelöf Σ-space in which all compact sets are countable
has cardinality at most the continuum. -/
theorem cardinality {X : Type*} [TopologicalSpace X] [T1Space X] (h : LindelofSigma X)
    (hc : CompactSetsCountable X) : #X ≤ 𝔠 := by
  classical
  obtain ⟨N, hn, h⟩ := h
  choose K hx hk href using h
  let code (x : X) : Set N := {U | K x ⊆ U.val}
  have hsub (x y : X) (he : code x = code y) : x ∈ K y := by
    by_contra hxy
    have hs : K y ⊆ ({x}ᶜ : Set X) := fun z hz hzx ↦ hxy ((show z = x from hzx) ▸ hz)
    obtain ⟨U, hu, hky, hux⟩ := href y _ (isClosed_singleton.isOpen_compl.mem_nhdsSet.mpr hs)
    have hm : (⟨U, hu⟩ : N) ∈ code x := he.symm ▸ (show (⟨U, hu⟩ : N) ∈ code y from hky)
    exact hux (hm (hx x)) rfl
  let D (x : X) := {y | code y = code x}
  have hd (x : X) : (D x).Countable := (hc _ (hk x)).mono fun y hy ↦ hsub y x hy
  choose! n hnum using fun S : Set X ↦
    (show S.Countable → ∃ n : X → ℕ, InjOn n S from fun hs ↦ countable_iff_exists_injOn.mp hs)
  let f (x : X) := (code x, n (D x) x)
  have inj : Injective f := by
    intro x y he
    obtain ⟨h₁, h₂⟩ := Prod.mk.inj he
    have hD : D x = D y := by simp only [D, h₁]
    apply hnum (D x) (hd x) (show x ∈ D x from rfl) (show y ∈ D x from h₁.symm)
    rwa [← hD] at h₂
  have : #N ≤ ℵ₀ := le_aleph0_iff_set_countable.mpr hn
  calc
    #X ≤ #(Set N × ℕ) := mk_le_of_injective inj
    _ = 2 ^ #N * ℵ₀ := by simp [mk_prod, mk_set]
    _ ≤ 2 ^ ℵ₀ * ℵ₀ := mul_le_mul_of_nonneg_right (power_le_power_left two_ne_zero this) bot_le
    _ = 𝔠 := by rw [two_power_aleph0, continuum_mul_aleph0]

end TopologyByExample.LindelofSigma
