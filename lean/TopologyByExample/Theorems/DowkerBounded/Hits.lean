/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Obstruction

/-!
# Club hits with local deletion budgets

A single minimum must carry enough distinct shifts to cover the circle. Consequently a
budget at each possible minimum suffices, with no global bound on the size of a deletion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

/-- Every tail meets the test set, even after an allowed finite deletion. -/
def HitsIf (A : Ω → Set Ω) (ok : Ω → Finset Ω → Prop) (b : Ω) (U : Set Ω) : Prop :=
  ∀ θ < b, ∀ F : Finset Ω, (∀ t ∈ F, b < t) → ok b F →
    ∃ a ∈ U, θ < a ∧ a ∈ A b ∧ ∀ t ∈ F, a ∉ A t

/-- The fixed global budget. -/
def HitsUpTo (A : Ω → Set Ω) (k : ℕ) (b : Ω) (U : Set Ω) : Prop :=
  HitsIf A (fun _ F ↦ F.card ≤ k) b U

/-- Arbitrarily many later traces may be deleted, provided there are only finitely many. -/
def Hits (A : Ω → Set Ω) (b : Ω) (U : Set Ω) : Prop :=
  ∀ θ < b, ∀ F : Finset Ω, (∀ t ∈ F, b < t) →
    ∃ a ∈ U, θ < a ∧ a ∈ A b ∧ ∀ t ∈ F, a ∉ A t

/-- A club of nonzero limits with the stated property. -/
def OnClub (P : Ω → Prop) : Prop := ∃ C : Set Ω, IsClub C ∧ ∀ b ∈ C, IsSuccLimit b ∧ P b

theorem OnClub.mono {P Q : Ω → Prop} (h : OnClub P) (hs : ∀ b, P b → Q b) :
    OnClub Q := by
  obtain ⟨C, hc, hu⟩ := h
  exact ⟨C, hc, fun b hb ↦ ⟨(hu b hb).1, hs b (hu b hb).2⟩⟩

theorem OnClub.all {ι : Type} [Countable ι] {P : ι → Ω → Prop} (h : ∀ i, OnClub (P i)) :
    OnClub fun b ↦ ∀ i, P i b := by
  choose C hc hu using h
  exact ⟨_, limit_club.inter cof_ne (IsClub.iInter_of_countable cof_ne hc),
    fun b hb ↦ ⟨hb.1, fun i ↦ (hu i b (mem_iInter.mp hb.2 i)).2⟩⟩

theorem club_hits {A : Ω → Set Ω} {U : Set Ω} {ok : Ω → Finset Ω → Prop}
    (h : ¬IsStationary {b | Failure (fun b θ F ↦ ok b F ∧ Covered A U b θ F) b}) :
    OnClub fun b ↦ HitsIf A ok b U := by
  obtain ⟨C, hc, hd⟩ := not_isStationary_iff.mp h
  refine ⟨_, limit_club.inter cof_ne hc, fun b hb ↦ ⟨hb.1, ?_⟩⟩
  intro θ hθ F ht hf
  by_contra! hn
  exact disjoint_left.mp hd ⟨hb.1, θ, hθ, F, ht, hf, hn⟩ hb.2

/-- Restrict separately the number of later traces sharing each initial coordinate. -/
def LocalBudget (L : Ω → Ω → Finset Ω) (k : Ω → ℕ) (b : Ω) (F : Finset Ω) : Prop :=
  ∀ y, (F.filter fun t ↦ first (L b t) = y).card ≤ k y

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {I : Ω → Set UnitAddCircle}
    {z : Ω → UnitAddCircle} {U : Set Ω} {k : Ω → ℕ}

theorem LocalBudget.offsets_le {F : Finset Ω} {b : Ω} (h : LocalBudget L k b F)
    (e : Ω → Ω → ℕ) (r : Ω) (s : Profile → ℕ) (y : Ω) :
    (offsets (profiles e L r b F) s y).card ≤ k y := by
  classical
  let T := F.filter fun t ↦ first (L b t) = y
  refine le_trans ?_ (show T.card ≤ k y from h y)
  refine (Finset.card_le_card ?_).trans (Finset.card_image_le
    (f := fun t ↦ s (profile e L r b t)) (s := T))
  intro i hi
  obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hi
  obtain ⟨hp, he⟩ := Finset.mem_filter.mp hp
  obtain ⟨t, ht, rfl⟩ := mem_profiles.mp hp
  exact Finset.mem_image_of_mem _ (Finset.mem_filter.mpr ⟨ht, he⟩)

/-- The selected traces meet an arbitrary unbounded set on a club, even after deletions
bounded separately at each first coordinate. -/
theorem local_hits (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hg : ∀ y, Gaps (I y) (k y)) (hu : ¬BddAbove U) :
    OnClub fun b ↦ HitsIf (selected e L z I) (LocalBudget L k) b U := by
  apply club_hits
  intro hs
  obtain ⟨r, q, P, hp⟩ := prepare he hL hs
  obtain ⟨a, _, _, x, _, c, hbad⟩ := obstruction (P := P) (q := q) (r := r)
    he hL hz ho hn hu (unbounded hp) (by
      rintro b ⟨F, hF, hP, θ, ht, _, hc⟩
      exact ⟨F, hF, hP, fun a ha hq ↦ hc a ha (ht.trans_lt hq)⟩)
  obtain ⟨b, F, _, hP, _, _, hbudget, _⟩ := hp.nonempty
  apply hbad
  rw [← hP]
  exact room_of_gaps hg (hbudget.offsets_le e r _)

end TopologyByExample.DowkerBounded
