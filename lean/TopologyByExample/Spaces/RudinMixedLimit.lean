/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinLowCofinality

/-!
# Simultaneous limits of paired coordinate chains

The low-cofinality coordinates use recurrent cofinal parameters. On the
remaining coordinates both sequences increase together; their common supremum
has the regular indexing cofinality. Every neighbourhood of the resulting point
contains both members of some pair, as required in Rudin's Lemma 6.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Paired chains with recurrent low-coordinate parameters have a common
adherence point, with both members of one pair in every neighbourhood. -/
theorem exists_mixed_pair_limit (n : ℕ) (t : Ambient)
    (ht : ∀ k, ℵ₀ < (ordinal (t k)).cof)
    (r : Index n → CofinalityTuple n)
    (hr : ∀ a b, ∃ c, a < c ∧ r c = b)
    (q : Index n → Bool → Space)
    (hbound : ∀ a c k, (q a c).coord k ≤ t k)
    (hcof : ∀ a c k, (ordinal ((q a c).coord k)).cof ≤ Cardinal.aleph (n + 1))
    (hstrict : ∀ a b, a < b → ∀ c d k, ¬LowCofinality n t k →
      (q a c).coord k < (q b d).coord k)
    (hlow : ∀ a c k (hk : LowCofinality n t k),
      coordinateSequence t k (cofinalityClass n t ht k hk).val
        (r a (cofinalityClass n t ht k hk)) < ordinal ((q a c).coord k)) :
    ∃ x : Space, ∀ U : Set Space, IsOpen U → x ∈ U → ∃ a, ∀ c, q a c ∈ U := by
  classical
  let s : ℕ → Ordinal.{0} := fun k ↦ ⨆ a, ordinal ((q a false).coord k)
  have hpoint_lt (a : Index n) (c : Bool) (k : ℕ) (hk : ¬LowCofinality n t k) :
      ordinal ((q a c).coord k) < ordinal (t k) := by
    apply lt_of_le_of_ne (ordinal_le_ordinal.2 (hbound a c k))
    intro he
    exact hk (by simpa only [LowCofinality, he] using hcof a c k)
  have hslt (k : ℕ) (hk : ¬LowCofinality n t k) : s k < ordinal (t k) := by
    apply Ordinal.iSup_lt_of_lt_cof
    · rw [cardinal_index]
      exact lt_of_not_ge hk
    · exact fun a ↦ hpoint_lt a false k hk
  have hscof (k : ℕ) (hk : ¬LowCofinality n t k) :
      (s k).cof = Cardinal.aleph (n + 1) := by
    apply cof_iSup_index
    intro a b hab
    exact ordinal_lt_ordinal.2 (hstrict a b hab false false k hk)
  let f : Ambient := fun k ↦ if hk : LowCofinality n t k then t k
    else coordinate k (s k) ((hslt k hk).le.trans (ordinal_le _))
  have hflow (k : ℕ) (hk : LowCofinality n t k) : f k = t k := by
    simp only [f, dite_eq_left hk]
  have hfhigh (k : ℕ) (hk : ¬LowCofinality n t k) : ordinal (f k) = s k := by
    simp only [f, dite_eq_right hk, ordinal_coordinate]
  have hfc : ∃ i : ℕ, ∀ k, ℵ₀ < (ordinal (f k)).cof ∧
      (ordinal (f k)).cof < Cardinal.aleph i := by
    refine ⟨n + 2, fun k ↦ ?_⟩
    have haleph : Cardinal.aleph (n + 1) < Cardinal.aleph (↑(n + 2)) :=
      Cardinal.aleph.strictMono (by exact_mod_cast (show n + 1 < n + 2 by omega))
    by_cases hk : LowCofinality n t k
    · rw [hflow k hk]
      exact ⟨ht k, hk.trans_lt haleph⟩
    · rw [hfhigh k hk, hscof k hk]
      exact ⟨Cardinal.aleph0_lt_aleph.2 (by positivity), haleph⟩
  let x : Space := ⟨f, hfc⟩
  have hxle (k : ℕ) : x.coord k ≤ t k := by
    by_cases hk : LowCofinality n t k
    · exact (hflow k hk).le
    · apply ordinal_le_ordinal.1
      change ordinal (f k) ≤ _
      rw [hfhigh k hk]
      exact (hslt k hk).le
  have hqx (a : Index n) (c : Bool) (k : ℕ) : (q a c).coord k ≤ x.coord k := by
    by_cases hk : LowCofinality n t k
    · change _ ≤ f k
      rw [hflow k hk]
      exact hbound a c k
    · apply ordinal_le_ordinal.1
      change _ ≤ ordinal (f k)
      rw [hfhigh k hk]
      obtain ⟨b, hab⟩ := exists_gt a
      exact (ordinal_lt_ordinal.2 (hstrict a b hab c false k hk)).le.trans
        (Ordinal.le_iSup (fun a ↦ ordinal ((q a false).coord k)) b)
  refine ⟨x, ?_⟩
  intro U hU hxU
  obtain ⟨lower, hxl, hlU⟩ := exists_box_self_subset hU hxU
  obtain ⟨tuple, htuple⟩ := exists_cofinalityTuple_above n t lower ht
    (fun k ↦ (hxl k).1.trans_le (hxle k))
  have stage_exists (k : ℕ) : ∃ a : Index n,
      ¬LowCofinality n t k → ordinal (lower k) < ordinal ((q a false).coord k) := by
    by_cases hk : LowCofinality n t k
    · exact ⟨Classical.choice inferInstance, fun h ↦ False.elim (h hk)⟩
    · have hl : ordinal (lower k) < s k := by
        rw [← hfhigh k hk]
        exact ordinal_lt_ordinal.2 (hxl k).1
      obtain ⟨a, ha⟩ := Ordinal.lt_iSup_iff.1 hl
      exact ⟨a, fun _ ↦ ha⟩
  choose a ha using stage_exists
  obtain ⟨b, hb⟩ := exists_index_above (by simp) a
  obtain ⟨c, hbc, hrc⟩ := hr b tuple
  refine ⟨c, fun d ↦ hlU (fun k ↦ ⟨?_, hqx c d k⟩)⟩
  by_cases hk : LowCofinality n t k
  · apply ordinal_lt_ordinal.1
    have h := hlow c d k hk
    rw [hrc] at h
    exact (htuple k hk).trans h
  · exact (ordinal_lt_ordinal.1 (ha k hk)).trans
      (hstrict (a k) c ((hb k).trans hbc) false d k hk)

end TopologyByExample.RudinDowker
