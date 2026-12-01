/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RudinOrdinalIndex

/-!
# Strict tail chains in Rudin's strata

A subset cofinal in the strict tail order contains a chain of length
`ω_(n+1)` above any prescribed tail lower bound. The construction uses ordinary
well-founded recursion, and only smaller-cardinality initial segments are bounded
at each stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.RudinDowker

/-- Tail strict inequality is transitive. -/
theorem TailLT.trans {n : ℕ} {a b c : Ambient} (h : TailLT n a b) (h' : TailLT n b c) :
    TailLT n a c := fun k hk ↦ (h k hk).trans (h' k hk)

/-- A set meeting every strict tail cone contains a chain of the regular length
associated with that stratum, above a prescribed lower bound. -/
theorem exists_strict_tail_chain {n : ℕ} (hn : 1 ≤ n) {S : Set Space}
    (hS : S ⊆ stratum n)
    (hcofinal : ∀ g ∈ stratum n, ∃ x ∈ S, TailLT n g.coord x.coord)
    (lower : Ambient) (hlower : ∀ k, n ≤ k → lower k < top k) :
    ∃ c : Index n → S,
      (∀ a, TailLT n lower (c a).val.coord) ∧
      (∀ a b, a < b → TailLT n (c a).val.coord (c b).val.coord) := by
  classical
  have stage (a : Index n) (prev : ∀ b, b < a → S) :
      ∃ x : S, TailLT n lower x.val.coord ∧
        ∀ b (hb : b < a), TailLT n (prev b hb).val.coord x.val.coord := by
    let bounds : Option (Iio a) → ℕ → Ordinal := fun i k ↦
      match i with
      | none => ordinal (lower k)
      | some b => ordinal ((prev b.val b.property).val.coord k)
    have hsize : Cardinal.mk (Option (Iio a)) < Cardinal.aleph (n + 1) := by
      rw [Cardinal.mk_option]
      exact Cardinal.add_one_lt_of_lt (Cardinal.aleph0_le_aleph _) (cardinal_initial_lt a)
    have hbounds : ∀ i k, n ≤ k → bounds i k < Ordinal.omega (k + 1) := by
      intro i k hk
      cases i with
      | none => simpa only [bounds, top, ordinal_coordinate] using
          ordinal_lt_ordinal.2 (hlower k hk)
      | some b => simpa only [bounds, top, ordinal_coordinate] using
          ordinal_lt_ordinal.2 ((hS (prev b.val b.property).property).2 k hk)
    obtain ⟨g, hg, hgb⟩ := exists_stratum_above hn hsize bounds hbounds
    obtain ⟨x, hx, hgx⟩ := hcofinal g hg
    refine ⟨⟨x, hx⟩, ?_, ?_⟩
    · intro k hk
      exact (ordinal_lt_ordinal.1 (hgb none k hk)).trans (hgx k hk)
    · intro b hb k hk
      exact (ordinal_lt_ordinal.1 (hgb (some ⟨b, hb⟩) k hk)).trans (hgx k hk)
  let c : Index n → S := wellFounded_lt.fix fun a prev ↦ (stage a prev).choose
  have hc (a : Index n) :
      TailLT n lower (c a).val.coord ∧
        ∀ b, b < a → TailLT n (c b).val.coord (c a).val.coord := by
    have he : c a = (stage a (fun b _ ↦ c b)).choose := by
      dsimp only [c]
      rw [WellFounded.fix_eq]
    rw [he]
    exact (stage a (fun b _ ↦ c b)).choose_spec
  exact ⟨c, fun a ↦ (hc a).1, fun a b hab ↦ (hc b).2 a hab⟩

end TopologyByExample.RudinDowker
