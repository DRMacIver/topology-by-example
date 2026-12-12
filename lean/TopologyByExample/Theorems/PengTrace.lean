/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.PengWalk

/-!
# Lower traces for the Peng–Wu ladder

Adapted from the lower-trace arguments in MooreLSpace.Walks. The ladder of a
successor consists only of its predecessor, so the initial segment may be empty.

The original file was written by Claude (Anthropic's AI model) working under the
direction of Lucas Wiman. This adaptation was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWu

theorem foot_mem_traceBelow {α β : Ω} (h : α < β) :
    foot α β ∈ traceBelow α β := by
  rw [trace_lt_eq h]
  exact Finset.mem_insert_self _ _

/-- The least element of the lower trace is `foot α β`. -/
theorem min_traceBelow {α β : Ω} (h : α < β) :
    ∀ x ∈ traceBelow α β, foot α β ≤ x := by
  rw [trace_lt_eq h]
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact le_rfl
  · exact (Finset.mem_filter.1 hx).2

theorem traceBelow_self (α : Ω) : traceBelow α α = ∅ :=
  trace_of_ge (lt_irrefl α)

theorem traceBelow_lt {α : Ω} (hα : ⊥ < α) (β : Ω) : ∀ ξ ∈ traceBelow α β, ξ < α := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    by_cases h : α < β
    · rw [trace_lt_eq h]
      intro ξ hξ
      rcases Finset.mem_insert.1 hξ with rfl | hξ
      · exact foot_lt hα h
      · exact ih _ (walk_lt h) ξ (Finset.mem_filter.1 hξ).1
    · simp [trace_of_ge h]

theorem traceBelow_nonempty {α β : Ω} (h : α < β) :
    (traceBelow α β).Nonempty :=
  ⟨_, foot_mem_traceBelow h⟩

/-- Moore's Fact 1 for `⊥ < α`: lower traces concatenate along `α ≤ β ≤ γ` when separated. -/
theorem traceBelow_concat_of_bot_lt {α β γ : Ω} (hα : ⊥ < α) (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ traceBelow β γ, ∀ y ∈ traceBelow α β, x < y) :
    traceBelow α γ = traceBelow α β ∪ traceBelow β γ := by
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    rcases hαβ.eq_or_lt with rfl | hαβ
    · rw [traceBelow_self, Finset.empty_union]
    rcases hβγ.eq_or_lt with rfl | hβγ
    · rw [traceBelow_self, Finset.union_empty]
    set m := foot β γ with hm
    have hmA : ∀ y ∈ traceBelow α β, m < y := hsep m (foot_mem_traceBelow hβγ)
    have hmα : m < α :=
      (hmA _ (foot_mem_traceBelow hαβ)).trans (foot_lt hα hαβ)
    -- `ladder γ` has no element in `[α, β)`.
    have hgap : ∀ c ∈ ladder γ, c < β → c < α := fun c hc hcβ ↦
      (le_foot hβγ hc hcβ).trans_lt hmα
    have hmax : foot α γ = m := by
      have he : ladder γ ∩ Iio α = ladder γ ∩ Iio β :=
        Subset.antisymm (inter_subset_inter_right _ (Iio_subset_Iio hαβ.le))
          (fun _ hx ↦ ⟨hx.1, hgap _ hx.1 hx.2⟩)
      unfold foot
      rw [he]
      rfl
    have hwalk : walk α γ = walk β γ := by
      have h1 := walk_mem (hαβ.trans hβγ)
      have h2 := walk_mem hβγ
      refine le_antisymm (walk_le h2.1 (hαβ.le.trans h2.2)) (walk_le h1.1 ?_)
      by_contra hlt
      exact (hgap _ h1.1 (not_le.1 hlt)).not_ge h1.2
    set γ₁ := walk β γ
    have hsep' : ∀ x ∈ traceBelow β γ₁, ∀ y ∈ traceBelow α β, x < y := by
      intro x hx y hy
      by_cases hxm : m ≤ x
      · refine hsep x ?_ y hy
        rw [trace_lt_eq hβγ]
        exact Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨hx, hxm⟩)
      · exact (not_le.1 hxm).trans (hmA y hy)
    have ih' := ih γ₁ (walk_lt hβγ) (le_walk hβγ) hsep'
    rw [trace_lt_eq (hαβ.trans hβγ), hmax, hwalk, ih', trace_lt_eq hβγ, ← hm]
    ext x
    simp only [Finset.mem_insert, Finset.mem_filter, Finset.mem_union]
    constructor
    · rintro (rfl | ⟨hx | hx, hmx⟩)
      · exact Or.inr (Or.inl rfl)
      · exact Or.inl hx
      · exact Or.inr (Or.inr ⟨hx, hmx⟩)
    · rintro (hx | rfl | ⟨hx, hmx⟩)
      · exact Or.inr ⟨Or.inl hx, (hmA x hx).le⟩
      · exact Or.inl rfl
      · exact Or.inr ⟨Or.inr hx, hmx⟩

/-- Moore's Fact 2: at a limit `δ`, the traces `L ξ δ` for `ξ` close to `δ` lie above `γ₀`. -/
theorem traceBelow_limit (δ : Ω) (hδ : IsSuccLimit δ) (γ₀ : Ω) (hγ₀ : γ₀ < δ) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ traceBelow ξ δ, γ₀ < x := by
  obtain ⟨c, hc, hsc⟩ := exists_ladder_ge (hδ.succ_lt hγ₀)
  refine ⟨c, ladder_subset (bot_le.trans_lt hγ₀) hc, fun ξ hcξ hξδ x hx ↦ ?_⟩
  exact (lt_succ γ₀).trans_le
    (hsc.trans ((le_foot hξδ hc hcξ).trans (min_traceBelow hξδ x hx)))

/-- Moore's Fact 1: lower traces concatenate along `α ≤ β ≤ γ` when separated. At `α = ⊥`
the separation hypothesis fails unless a piece is empty, since `traceBelow ⊥ β ⊆ {⊥}`. -/
theorem traceBelow_concat {α β γ : Ω} (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ traceBelow β γ, ∀ y ∈ traceBelow α β, x < y) :
    traceBelow α γ = traceBelow α β ∪ traceBelow β γ := by
  rcases (bot_le : ⊥ ≤ α).lt_or_eq with hα | rfl
  · exact traceBelow_concat_of_bot_lt hα hαβ hβγ hsep
  rcases hαβ.eq_or_lt with rfl | hαβ
  · rw [traceBelow_self, Finset.empty_union]
  rcases hβγ.eq_or_lt with rfl | hβγ
  · rw [traceBelow_self, Finset.union_empty]
  have hbot : foot ⊥ β = ⊥ := by simp [foot]
  have := hsep _ (foot_mem_traceBelow hβγ) _ (foot_mem_traceBelow hαβ)
  exact absurd (this.trans_eq hbot) not_lt_bot

/-- The lower trace satisfies the interface. -/
theorem traceBelowAxioms : LowerTraceAxioms traceBelow where
  self := traceBelow_self
  lt _ β hα := traceBelow_lt hα β
  nonempty _ _ _ h := traceBelow_nonempty h
  concat _ _ _ hαβ hβγ hsep := traceBelow_concat hαβ hβγ hsep
  limit := traceBelow_limit

end TopologyByExample.PengWu
