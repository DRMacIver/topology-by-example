/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinConeChain

/-!
# Limits of strict tail chains

The coordinatewise supremum of a chain of length `ω_(n+1)` in stratum `n`
belongs to stratum `n+1`. Regularity bounds the later coordinates, and the
chain's cofinality forces its `n`th coordinate to attain its endpoint. Countably
many coordinate requirements can be satisfied at one stage of the chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- A strict tail chain of regular length has a supremum in the next stratum,
and that supremum belongs to the closure of the chain. -/
theorem exists_strict_tail_chain_limit {n : ℕ} (c : Index n → Space)
    (hc : ∀ a, c a ∈ stratum n)
    (hstrict : ∀ a b, a < b → TailLT n (c a).coord (c b).coord) :
    ∃ x ∈ stratum (n + 1),
      (∀ k, ordinal (x.coord k) = ⨆ a, ordinal ((c a).coord k)) ∧
      x ∈ closure (range c) := by
  classical
  let s : ℕ → Ordinal.{0} := fun k ↦ ⨆ a, ordinal ((c a).coord k)
  have hsle (k : ℕ) : s k ≤ Ordinal.omega (k + 1) :=
    Ordinal.iSup_le fun a ↦ ordinal_le _
  have hsearly (k : ℕ) (hk : k < n) : s k = Ordinal.omega (k + 1) := by
    simp only [s, fun a ↦ (hc a).1 k hk, top, ordinal_coordinate, ciSup_const]
  have hscof (k : ℕ) (hk : n ≤ k) : (s k).cof = Cardinal.aleph (n + 1) := by
    apply cof_iSup_index
    intro a b hab
    exact ordinal_lt_ordinal.2 (hstrict a b hab k hk)
  have hsindex : s n = Ordinal.omega (n + 1) := by
    apply (hsle n).eq_of_not_lt
    intro hlt
    have hcard : (s n).card < Cardinal.aleph (n + 1) :=
      Cardinal.lt_ord.1 (by simpa only [Cardinal.ord_aleph] using hlt)
    exact hcard.not_ge (by rw [← hscof n le_rfl]; exact Ordinal.cof_le_card _)
  have hslate (k : ℕ) (hk : n + 1 ≤ k) : s k < Ordinal.omega (k + 1) := by
    apply Ordinal.iSup_lt_of_lt_cof
    · rw [cardinal_index, Cardinal.cof_omega_add_one]
      exact Cardinal.aleph.strictMono (by exact_mod_cast (show n + 1 < k + 1 by omega))
    · intro a
      simpa only [top, ordinal_coordinate] using
        ordinal_lt_ordinal.2 ((hc a).2 k (by omega))
  let f : Ambient := fun k ↦ coordinate k (s k) (hsle k)
  have hfc : ∃ i : ℕ, ∀ k, ℵ₀ < (ordinal (f k)).cof ∧
      (ordinal (f k)).cof < Cardinal.aleph i := by
    refine ⟨n + 2, fun k ↦ ?_⟩
    simp only [f, ordinal_coordinate]
    by_cases hk : k < n
    · rw [hsearly k hk, Cardinal.cof_omega_add_one]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity),
        Cardinal.aleph.strictMono (by exact_mod_cast (show k + 1 < n + 2 by omega))⟩
    · rw [hscof k (Nat.le_of_not_gt hk)]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity),
        Cardinal.aleph.strictMono (by exact_mod_cast (show n + 1 < n + 2 by omega))⟩
  let x : Space := ⟨f, hfc⟩
  have hxord (k : ℕ) : ordinal (x.coord k) = s k := ordinal_coordinate k (s k) (hsle k)
  refine ⟨x, ⟨?_, ?_⟩, hxord, ?_⟩
  · intro k hk
    apply ordinal_injective
    rw [hxord, top, ordinal_coordinate]
    rcases lt_or_eq_of_le (Nat.le_of_lt_succ hk) with hkn | rfl
    · exact hsearly k hkn
    · exact hsindex
  · intro k hk
    apply ordinal_lt_ordinal.1
    simpa only [hxord, top, ordinal_coordinate] using hslate k hk
  · rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨l, hxl, hlU⟩ := exists_box_self_subset hUo hxU
    have hl : ∀ k, ∃ a, ordinal (l k) < ordinal ((c a).coord k) := by
      intro k
      apply Ordinal.lt_iSup_iff.1
      change ordinal (l k) < s k
      rw [← hxord k]
      exact ordinal_lt_ordinal.2 (hxl k).1
    choose a ha using hl
    have hcount : Cardinal.mk ℕ < Cardinal.aleph (n + 1) := by
      simp
    obtain ⟨b, hb⟩ := exists_index_above hcount a
    refine ⟨c b, hlU (fun k ↦ ⟨?_, ?_⟩), mem_range_self b⟩
    · by_cases hk : k < n
      · have he : (c (a k)).coord k = (c b).coord k :=
          ((hc (a k)).1 k hk).trans ((hc b).1 k hk).symm
        exact he ▸ ordinal_lt_ordinal.1 (ha k)
      · exact (ordinal_lt_ordinal.1 (ha k)).trans
          (hstrict (a k) b (hb k) k (Nat.le_of_not_gt hk))
    · apply ordinal_le_ordinal.1
      rw [hxord]
      exact Ordinal.le_iSup (fun a ↦ ordinal ((c a).coord k)) b

end TopologyByExample.RudinDowker
