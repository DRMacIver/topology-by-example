/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Solutions.MooreLSpace.Interface

/-!
# Walks on the countable ordinals and the lower trace

We fix a C-sequence on `Ω = ω₁`: `cSeq α` consists of `⊥` and the running maxima of an
enumeration of the ordinals below `α`. It lies below `α` (for `⊥ < α`), is cofinal in `α`, and
meets every initial segment `Iio γ`, `γ < α`, in a finite set. The walk from `β` down to `α < β`
steps to `step α β`, the least element of `cSeq β` that is at least `α`. The lower trace
`lowerTrace α β` collects, along the walk, the maxima `maxBelow α β` of `cSeq β` below `α`,
keeping only those not exceeded later; it satisfies `LowerTraceAxioms`.

## Main results

* `lowerTrace_of_lt`: the unfolding equation of `lowerTrace`.
* `lowerTraceAxioms`: the lower trace satisfies `LowerTraceAxioms`.
* `coherentFTO_coherentSeq`: the library's coherent sequence satisfies `CoherentFTO`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Order

namespace TopologyByExample.OpenProblems.Solutions.MooreLSpace

open TopologyByExample.OmegaOne

/-- The library's coherent sequence satisfies the interface. -/
theorem coherentFTO_coherentSeq : CoherentFTO coherentSeq :=
  ⟨finite_coherentSeq_le, fun _ _ h ↦ finite_coherentSeq_ne h⟩

/-- The running maxima of the enumeration `enumIio α`. -/
noncomputable def runMax (α : Ω) (n : ℕ) : Ω :=
  (Finset.range (n + 1)).sup' (by simp) (fun j ↦ enumIio α j)

theorem enumIio_le_runMax (α : Ω) {j n : ℕ} (h : j ≤ n) : enumIio α j ≤ runMax α n :=
  Finset.le_sup' (fun j ↦ enumIio α j) (Finset.mem_range.2 (Nat.lt_succ_of_le h))

theorem runMax_mono (α : Ω) : Monotone (runMax α) := fun _ _ h ↦
  Finset.sup'_mono _ (Finset.range_subset_range.2 (Nat.succ_le_succ h)) _

/-- A C-sequence: `⊥` together with the running maxima of an enumeration of `Iio α`. -/
noncomputable def cSeq (α : Ω) : Set Ω :=
  insert ⊥ (range (runMax α))

/-- The C-sequence of `α` lies below `α`, for `⊥ < α`. -/
theorem cSeq_subset {α : Ω} (hα : ⊥ < α) : cSeq α ⊆ Iio α := by
  rintro _ (rfl | ⟨n, rfl⟩)
  · exact hα
  · exact (Finset.sup'_lt_iff _).2 fun j _ ↦ enumIio_lt ⟨⊥, hα⟩ j

/-- The C-sequence of `β` is cofinal below `β`. -/
theorem exists_cSeq_ge {α β : Ω} (h : α < β) : ∃ c ∈ cSeq β, α ≤ c := by
  obtain ⟨j, hj⟩ := exists_enumIio_eq h
  exact ⟨runMax β j, mem_insert_of_mem _ (mem_range_self j), hj ▸ enumIio_le_runMax β le_rfl⟩

/-- The C-sequence of `α` meets each initial segment `Iio γ`, `γ < α`, in a finite set. -/
theorem finite_cSeq_inter {α γ : Ω} (h : γ < α) : (cSeq α ∩ Iio γ).Finite := by
  obtain ⟨j, hj⟩ := exists_enumIio_eq h
  refine ((Finset.range j).finite_toSet.image (runMax α)).insert ⊥ |>.subset ?_
  rintro _ ⟨rfl | ⟨k, rfl⟩, hk⟩
  · exact mem_insert _ _
  · refine mem_insert_of_mem _ ⟨k, Finset.mem_range.2 ?_, rfl⟩
    by_contra hjk
    exact (hj ▸ enumIio_le_runMax α le_rfl |>.trans (runMax_mono α (not_lt.1 hjk))).not_gt hk

/-- `⊥` belongs to every C-sequence. -/
theorem bot_mem_cSeq (α : Ω) : ⊥ ∈ cSeq α := mem_insert _ _

/-- One step of the walk from `β` down to `α`: `min (C β \ α)`. -/
noncomputable def step (α β : Ω) : Ω := sInf {c ∈ cSeq β | α ≤ c}

theorem step_mem {α β : Ω} (h : α < β) : step α β ∈ {c ∈ cSeq β | α ≤ c} :=
  csInf_mem (exists_cSeq_ge h)

theorem step_le {α β c : Ω} (hc : c ∈ cSeq β) (hac : α ≤ c) : step α β ≤ c :=
  csInf_le (OrderBot.bddBelow _) ⟨hc, hac⟩

/-- A step of the walk goes strictly down. -/
theorem step_lt {α β : Ω} (h : α < β) : step α β < β :=
  cSeq_subset (bot_le.trans_lt h) (step_mem h).1

/-- A step of the walk towards `α` does not go below `α`. -/
theorem le_step {α β : Ω} (h : α < β) : α ≤ step α β :=
  (step_mem h).2

/-- `max (C β ∩ α)` (for `⊥ < α`; junk value `⊥` otherwise). -/
noncomputable def maxBelow (α β : Ω) : Ω := sSup (cSeq β ∩ Iio α)

theorem maxBelow_mem {α β : Ω} (hα : ⊥ < α) (h : α < β) : maxBelow α β ∈ cSeq β ∩ Iio α :=
  Set.Nonempty.csSup_mem ⟨⊥, bot_mem_cSeq β, hα⟩ (finite_cSeq_inter h)

theorem le_maxBelow {α β c : Ω} (h : α < β) (hc : c ∈ cSeq β) (hca : c < α) :
    c ≤ maxBelow α β :=
  le_csSup (finite_cSeq_inter h).bddAbove ⟨hc, hca⟩

/-- The lower trace of the walk from `β` to `α`, by well-founded recursion on `β`. -/
noncomputable def lowerTrace : Ω → Ω → Finset Ω := fun α ↦
  wellFounded_lt.fix fun β rec ↦
    if h : α < β then
      have hs : step α β < β := step_lt h
      insert (maxBelow α β) ((rec (step α β) hs).filter (maxBelow α β ≤ ·))
    else ∅

/-- The unfolding equation of the lower trace. -/
theorem lowerTrace_of_lt {α β : Ω} (h : α < β) :
    lowerTrace α β =
      insert (maxBelow α β) ((lowerTrace α (step α β)).filter (maxBelow α β ≤ ·)) := by
  rw [lowerTrace, WellFounded.fix_eq, dite_eq_left_iff.mpr fun h' ↦ (h' h).elim]

/-- The lower trace is empty unless `α < β`. -/
theorem lowerTrace_of_not_lt {α β : Ω} (h : ¬α < β) : lowerTrace α β = ∅ := by
  rw [lowerTrace, WellFounded.fix_eq, dite_eq_right_iff.mpr fun h' ↦ (h h').elim]

theorem maxBelow_mem_lowerTrace {α β : Ω} (h : α < β) :
    maxBelow α β ∈ lowerTrace α β := by
  rw [lowerTrace_of_lt h]
  exact Finset.mem_insert_self _ _

/-- The least element of the lower trace is `maxBelow α β`. -/
theorem min_lowerTrace {α β : Ω} (h : α < β) :
    ∀ x ∈ lowerTrace α β, maxBelow α β ≤ x := by
  rw [lowerTrace_of_lt h]
  intro x hx
  rcases Finset.mem_insert.1 hx with rfl | hx
  · exact le_rfl
  · exact (Finset.mem_filter.1 hx).2

theorem lowerTrace_self (α : Ω) : lowerTrace α α = ∅ :=
  lowerTrace_of_not_lt (lt_irrefl α)

theorem lowerTrace_lt {α : Ω} (hα : ⊥ < α) (β : Ω) : ∀ ξ ∈ lowerTrace α β, ξ < α := by
  induction β using WellFoundedLT.induction with
  | _ β ih =>
    by_cases h : α < β
    · rw [lowerTrace_of_lt h]
      intro ξ hξ
      rcases Finset.mem_insert.1 hξ with rfl | hξ
      · exact (maxBelow_mem hα h).2
      · exact ih _ (step_lt h) ξ (Finset.mem_filter.1 hξ).1
    · simp [lowerTrace_of_not_lt h]

theorem lowerTrace_nonempty {α β : Ω} (h : α < β) :
    (lowerTrace α β).Nonempty :=
  ⟨_, maxBelow_mem_lowerTrace h⟩

/-- Moore's Fact 1 for `⊥ < α`: lower traces concatenate along `α ≤ β ≤ γ` when separated. -/
theorem lowerTrace_concat_of_bot_lt {α β γ : Ω} (hα : ⊥ < α) (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ lowerTrace β γ, ∀ y ∈ lowerTrace α β, x < y) :
    lowerTrace α γ = lowerTrace α β ∪ lowerTrace β γ := by
  induction γ using WellFoundedLT.induction with
  | _ γ ih =>
    rcases hαβ.eq_or_lt with rfl | hαβ
    · rw [lowerTrace_self, Finset.empty_union]
    rcases hβγ.eq_or_lt with rfl | hβγ
    · rw [lowerTrace_self, Finset.union_empty]
    have hβ : ⊥ < β := hα.trans hαβ
    set m := maxBelow β γ with hm
    have hmA : ∀ y ∈ lowerTrace α β, m < y := hsep m (maxBelow_mem_lowerTrace hβγ)
    have hmα : m < α :=
      (hmA _ (maxBelow_mem_lowerTrace hαβ)).trans (maxBelow_mem hα hαβ).2
    have hmem := maxBelow_mem hβ hβγ
    -- `cSeq γ` has no element in `[α, β)`.
    have hgap : ∀ c ∈ cSeq γ, c < β → c < α := fun c hc hcβ ↦
      (le_maxBelow hβγ hc hcβ).trans_lt hmα
    have hmax : maxBelow α γ = m :=
      le_antisymm (le_maxBelow hβγ (maxBelow_mem hα (hαβ.trans hβγ)).1
          ((maxBelow_mem hα (hαβ.trans hβγ)).2.trans hαβ))
        (le_maxBelow (hαβ.trans hβγ) hmem.1 hmα)
    have hstep : step α γ = step β γ := by
      have h1 := step_mem (hαβ.trans hβγ)
      have h2 := step_mem hβγ
      refine le_antisymm (step_le h2.1 (hαβ.le.trans h2.2)) (step_le h1.1 ?_)
      by_contra hlt
      exact (hgap _ h1.1 (not_le.1 hlt)).not_ge h1.2
    set γ₁ := step β γ
    have hsep' : ∀ x ∈ lowerTrace β γ₁, ∀ y ∈ lowerTrace α β, x < y := by
      intro x hx y hy
      by_cases hxm : m ≤ x
      · refine hsep x ?_ y hy
        rw [lowerTrace_of_lt hβγ]
        exact Finset.mem_insert_of_mem (Finset.mem_filter.2 ⟨hx, hxm⟩)
      · exact (not_le.1 hxm).trans (hmA y hy)
    have ih' := ih γ₁ (step_lt hβγ) (le_step hβγ) hsep'
    rw [lowerTrace_of_lt (hαβ.trans hβγ), hmax, hstep, ih', lowerTrace_of_lt hβγ, ← hm]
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
theorem lowerTrace_limit (δ : Ω) (hδ : IsSuccLimit δ) (γ₀ : Ω) (hγ₀ : γ₀ < δ) :
    ∃ γ < δ, ∀ ξ, γ < ξ → ξ < δ → ∀ x ∈ lowerTrace ξ δ, γ₀ < x := by
  obtain ⟨c, hc, hsc⟩ := exists_cSeq_ge (hδ.succ_lt hγ₀)
  refine ⟨c, cSeq_subset (bot_le.trans_lt hγ₀) hc, fun ξ hcξ hξδ x hx ↦ ?_⟩
  exact (lt_succ γ₀).trans_le
    (hsc.trans ((le_maxBelow hξδ hc hcξ).trans (min_lowerTrace hξδ x hx)))

/-- Moore's Fact 1: lower traces concatenate along `α ≤ β ≤ γ` when separated. At `α = ⊥`
the separation hypothesis fails unless a piece is empty, since `lowerTrace ⊥ β ⊆ {⊥}`. -/
theorem lowerTrace_concat {α β γ : Ω} (hαβ : α ≤ β) (hβγ : β ≤ γ)
    (hsep : ∀ x ∈ lowerTrace β γ, ∀ y ∈ lowerTrace α β, x < y) :
    lowerTrace α γ = lowerTrace α β ∪ lowerTrace β γ := by
  rcases (bot_le : ⊥ ≤ α).lt_or_eq with hα | rfl
  · exact lowerTrace_concat_of_bot_lt hα hαβ hβγ hsep
  rcases hαβ.eq_or_lt with rfl | hαβ
  · rw [lowerTrace_self, Finset.empty_union]
  rcases hβγ.eq_or_lt with rfl | hβγ
  · rw [lowerTrace_self, Finset.union_empty]
  have hbot : maxBelow ⊥ β = ⊥ := by simp [maxBelow]
  have := hsep _ (maxBelow_mem_lowerTrace hβγ) _ (maxBelow_mem_lowerTrace hαβ)
  exact absurd (this.trans_eq hbot) not_lt_bot

/-- The lower trace satisfies the interface. -/
theorem lowerTraceAxioms : LowerTraceAxioms lowerTrace where
  self := lowerTrace_self
  lt _ β hα := lowerTrace_lt hα β
  nonempty _ _ _ h := lowerTrace_nonempty h
  concat _ _ _ hαβ hβγ hsep := lowerTrace_concat hαβ hβγ hsep
  limit := lowerTrace_limit

end TopologyByExample.OpenProblems.Solutions.MooreLSpace
