/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sorted.Codes

/-!
# Coding a sorting witness

For a sorted relation on `ω₁`, it suffices to record sorts below their level.
This leaves the diagonal free to record the club.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Sorted

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {C R Y : ZFSet.{u}}
  {Cl : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {Bd : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The link property can be tested on arbitrary relations on triples supplied
with at least one entry for each index. -/
private theorem IsSorted.sortCode (h : IsSorted N (aleph1In N) R C Cl Bd)
    (hc : ∀ u ∈ aleph1In N, Marked Y ∅ u ↔ u ∈ C)
    (hs : ∀ u ∈ aleph1In N, ∀ p ∈ aleph1In N, ∀ ξ ∈ u, SortAt Y u p ξ ↔ Cl u p ξ)
    (hb : ∀ p ∈ aleph1In N, ∀ β ∈ aleph1In N, Entry Y ∅ p β ↔ Bd p β) :
    SortCode N ZFSet.omega (aleph1In N) R Y ∅ := by
  have hO := isOrdinal_aleph1In (M := N)
  have h₁ {p β t : ZFSet.{u}} (hp : p ∈ aleph1In N) (ht : t ∈ aleph1In N)
      (hβ : β ∈ t) : Entry Y ∅ p β ↔ Bd p β := hb _ hp _ (hO.isTransitive _ ht hβ)
  constructor
  · intro x hx
    obtain ⟨u, hu, hxu⟩ := h.club.2.1 x hx
    exact ⟨u, h.club.1 hu, (hc u (h.club.1 hu)).mpr hu, hxu⟩
  · intro u hu hn hl
    refine (hc _ hu).mpr (h.club.2.2 u hu hn fun v hv ↦ ?_)
    obtain ⟨t, ht, he, hvt, htu⟩ := hl v hv
    exact ⟨t, (hc t ht).mp he, hvt, htu⟩
  · intro u hu he p hp
    obtain ⟨ξ, hξ, hCl⟩ := h.exists_sort u ((hc u hu).mp he) p hp
    exact ⟨ξ, hξ, (hs _ hu _ hp _ hξ).mpr hCl⟩
  · intro p hp
    obtain ⟨β, hβ, hBd⟩ := h.exists_bound p hp
    exact ⟨β, hβ, (hb _ hp _ hβ).mpr hBd⟩
  intro ξ hξ
  obtain ⟨k, hk⟩ := h.link ξ hξ
  refine ⟨zfNat k, zfNat_mem_omega _, fun u hu he q hq hqs A _ ht ↦ ?_⟩
  choose! v hv p hp hA hearly using fun i (hi : i < k) ↦ ht.1 (zfNat i) (zfNat_mem_iff.mpr hi)
  have hlt (i j : ℕ) (hij : i < j) (hj : j < k) :=
    ht.2 (zfNat j) (zfNat_mem_iff.mpr hj) (zfNat i) (zfNat_mem_iff.mpr hij)
      _ (hv i (hij.trans hj)) _ (hp i (hij.trans hj)) _ (hv j hj) _ (hp j hj)
      (hA i (hij.trans hj)) (hA j hj)
  have hchain : IsChain (aleph1In N) R Bd v p k := by
    refine ⟨hp, fun i j hij hj ↦ (hlt i j hij hj).1, ?_,
      fun i j hij hj ↦ (hlt i j hij hj).2.2⟩
    intro i j hij hj
    obtain ⟨β, hβ, heβ⟩ := (hlt i j hij hj).2.1
    exact ⟨β, hβ, (h₁ (hp i (hij.trans hj)) (hv j hj) hβ).mp heβ⟩
  obtain ⟨i, hi, hm⟩ := hk v p u q hchain (fun i hi ↦ by
    obtain ⟨hvs, hvu, β, hβ, heβ⟩ := hearly i hi
    exact ⟨hv i hi, (hs _ (hv i hi) _ (hp i hi) _ hvs.1).mp hvs, hvu, β, hβ,
      (h₁ (hp i hi) hu hβ).mp heβ⟩) ((hc _ hu).mp he) hq ((hs _ hu _ hq _ hqs.1).mp hqs)
  exact ⟨_, zfNat_mem_iff.mpr hi, _, hv i hi, _, hp i hi, hA i hi, hm⟩

/-- Every sorted relation on `ω₁` has a sorting witness coded by a ternary relation on `ω₁`. -/
theorem IsSorted.exists_sortCode (h : IsSorted N (aleph1In N) R C Cl Bd) :
    ∃ Y ∈ N, Y ⊆ ZFSet.prod (ZFSet.prod (aleph1In N) (aleph1In N)) (aleph1In N) ∧
      SortCode N ZFSet.omega (aleph1In N) R Y ∅ := by
  let O := aleph1In N
  have hO : O ∈ N := aleph1In_mem
  have h₀ := empty_mem N
  have hz : ∅ ∈ O := omega_subset_aleph1In ZFSet.omega_zero
  have hC := h.club_mem
  have hCl := h.definable_sort
  have hBd := h.definable_bound
  let T (u p ξ : ZFSet.{u}) := u = ∅ ∧ Bd p ξ ∨ u ∈ C ∧ ξ = u ∨ ξ ∈ u ∧ Cl u p ξ
  let Y := ZFSet.sep (fun z ↦ ∃ u ∈ O, ∃ p ∈ O, ∃ ξ ∈ O,
    z = ZFSet.pair (ZFSet.pair u p) ξ ∧ T u p ξ) (ZFSet.prod (ZFSet.prod O O) O)
  have hY : Y ∈ N := sep_mem_of_definable (by unfold T; tvdef [hCl, hBd])
    (prod_mem (prod_mem hO hO) hO)
  have hE {u p ξ : ZFSet.{u}} (hu : u ∈ O) (hp : p ∈ O) (hξ : ξ ∈ O) :
      Entry Y u p ξ ↔ T u p ξ := by
    refine ⟨fun he ↦ ?_, fun he ↦ ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hp⟩, hξ⟩,
        _, hu, _, hp, _, hξ, rfl, he⟩⟩
    obtain ⟨v, -, q, -, η, -, heq, hT⟩ := (ZFSet.mem_sep.mp he).2
    obtain ⟨heq', rfl⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
    exact hT
  have hC₀ : ∅ ∉ C := by
    intro h₀
    obtain ⟨ξ, hξ, -⟩ := h.exists_sort _ h₀ _ hz
    exact ZFSet.notMem_empty ξ hξ
  refine ⟨Y, hY, ZFSet.sep_subset, h.sortCode ?_ ?_ ?_⟩
  · intro u hu
    constructor
    · rintro ⟨hn, he⟩
      rcases (hE hu hu hu).mp he with h | h | h
      · exact (hn h.1).elim
      · exact h.1
      · exact (ZFSet.mem_irrefl _ h.1).elim
    · intro hc
      exact ⟨fun he ↦ hC₀ (he ▸ hc), (hE hu hu hu).mpr (.inr (.inl ⟨hc, rfl⟩))⟩
  · intro u hu p hp ξ hξ
    have he := hE hu hp (isOrdinal_aleph1In.isTransitive _ hu hξ)
    refine ⟨fun h ↦ ?_, fun h ↦ ⟨hξ, he.mpr (.inr (.inr ⟨hξ, h⟩))⟩⟩
    rcases he.mp h.2 with ⟨rfl, -⟩ | ⟨-, rfl⟩ | h
    · exact (ZFSet.notMem_empty _ hξ).elim
    · exact (ZFSet.mem_irrefl _ hξ).elim
    · exact h.2
  intro p hp β hβ
  rw [hE hz hp hβ]
  simp [T, hC₀]

end TopologyByExample.Forcing.Sorted
