/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.ContinuousGuide
import Mathlib.Tactic

/-!
# A preliminary scale respecting the guessing sets

At stage α, exceed the enumerated function and eventually exceed
every earlier function. For predecessors in the guessing set require
this inequality at every coordinate large enough for the whole set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Set Filter
open Cardinal hiding univ

namespace ScaleConstruction

/-- A cofinal preliminary sequence, strictly increasing modulo finite, with
the extra comparisons prescribed by the guide. -/
structure Seed (G : Guide) where
  /-- The functions at successive stages. -/
  f : Ordinal.{0} → ℕ → Ordinal.{0}
  below : ∀ α < lam.ord, ∀ n, f α n < (κ n).ord
  strict : ∀ α β, α < β → β < lam.ord → ∀ᶠ n in atTop, f α n < f β n
  rises : ∀ α β, α < β → β < lam.ord → α ∈ G.F β →
    ∀ n, #(G.F β) < lift.{1} (κ n) → f α n < f β n
  cofinal : ∀ g : ℕ → Ordinal.{0}, (∀ n, g n < (κ n).ord) →
    ∃ β < lam.ord, ∀ᶠ n in atTop, g n < f β n

private theorem step (G : Guide) (α : Ordinal.{0}) (v : Product) (old : Iio α → Product) :
    ∃ u : Product, α < lam.ord → (∀ n, v.val n < u.val n) ∧
      (∀ β, ∀ᶠ n in atTop, (old β).val n < u.val n) ∧
      ∀ β, β.val ∈ G.F α → ∀ n, #(G.F α) < lift.{1} (κ n) → (old β).val n < u.val n := by
  by_cases ha : α < lam.ord
  case neg => exact ⟨v, fun h ↦ (ha h).elim⟩
  obtain ⟨T, hT, hcover⟩ := layers ha
  let S (n : ℕ) := {β : Iio α | β.val ∈ G.F α ∧ #(G.F α) < lift.{1} (κ n)}
  have hs (n) : #(S n) < lift.{1} (κ n) := by
    rcases (S n).eq_empty_or_nonempty with h | ⟨β, hb⟩
    · rw [h, mk_eq_zero]
      exact aleph0_pos.trans (aleph0_lt_lift.mpr (uncountable n))
    refine lt_of_le_of_lt (b := #(G.F α)) ?_ hb.2
    refine mk_le_of_injective (f := fun x ↦ ⟨x.val.val, x.property.1⟩) ?_
    intro x y e
    have hval := congrArg Subtype.val e
    exact Subtype.ext (Subtype.ext hval)
  have bound (n : ℕ) : ∃ b < (κ n).ord, v.val n < b ∧
      ∀ β ∈ T n ∪ S n, (old β).val n < b := by
    have hsize := (mk_union_le (T n) (S n)).trans_lt
      (add_lt_of_lt (aleph0_lt_lift.mpr (uncountable n)).le (hT n) (hs n))
    obtain ⟨b, hb, hh⟩ := Scale.small_bound (reg n) hsize
      (fun β ↦ (old β.val).val n) fun β ↦ (old β.val).property n
    obtain ⟨c, hc, ht⟩ := (high_ord (reg n) (uncountable n)).gap (max_lt hb (v.property n))
    exact ⟨c, hc, (le_max_right _ _).trans_lt ht, fun β hβ ↦
      (hh ⟨β, hβ⟩).trans_lt ((le_max_left _ _).trans_lt ht)⟩
  choose b hb hv hdom using bound
  exact ⟨⟨b, hb⟩, fun _ ↦ ⟨hv, fun β ↦ (hcover β).mono fun n h ↦ hdom n β (Or.inl h),
    fun β hβ n hn ↦ hdom n β (Or.inr ⟨hβ, hn⟩)⟩⟩

theorem exists_seed (G : Guide) (h : 2 ^ μ = lam) : Nonempty (Seed G) := by
  obtain ⟨v, hv⟩ := enumerate h
  choose next hn using fun α old ↦ step G α (v α) old
  let f : Ordinal.{0} → Product := wellFounded_lt.fix
    (fun α rec ↦ next α (fun β ↦ rec β.val β.property))
  have he (α) : f α = next α (fun β ↦ f β.val) := wellFounded_lt.fix_eq _ α
  refine ⟨fun α ↦ (f α).val, fun α _ ↦ (f α).property, ?_, ?_, ?_⟩
  · intro α β hα hβ
    rw [he β]
    exact (hn β (fun i ↦ f i.val) hβ).2.1 ⟨α, hα⟩
  · intro α β hα hβ hmem
    rw [he β]
    exact (hn β (fun i ↦ f i.val) hβ).2.2 ⟨α, hα⟩ hmem
  intro g hg
  obtain ⟨α, hα, e⟩ := hv ⟨g, hg⟩
  refine ⟨α, hα, Eventually.of_forall fun n ↦ ?_⟩
  rw [he α]
  have hl := (hn α (fun i ↦ f i.val) hα).1 n
  rwa [e] at hl

end ScaleConstruction

end TopologyByExample.OpenProblems.Resolved.NormalRanks
