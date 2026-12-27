/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Words

/-!
# Oscillation shifts from a deleting trace

When the lower trace has risen above all prefix points and all disagreements, deleting
a later trace imposes a circle condition at its prefix minimum with a fixed shift.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {a b t r x : Ω}

/-- Information that is constant after stationary thinning. -/
def profile (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (r b t : Ω) : Profile :=
  (L b t, restr e r t)

/-- Every prefix point and disagreement between the upper functions lies below `r`. -/
def Below (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω) (r b t : Ω) : Prop :=
  (∀ y ∈ L b t, y < r) ∧ ∀ y, r ≤ y → y < b → e t y = e b y

/-- The numerical effect of a prefix on a trace with fixed first coordinate and comparison. -/
theorem prepend (hL : LowerTraceAxioms L) (ha : ⊥ < a) (hab : a < b) (ht : b < t)
    (hb : Below e L r b t) (hs : ∀ y ∈ L a b, r < y)
    (hx : first (L a b) = x) {f : Ω → ℕ} (hf : ∀ y ≤ x, e a y = f y)
    {c : ℕ} (hc : e b x = c) :
    first (L a t) = first (profile e L r b t).1 ∧
      osc e L a t = osc e L a b + shift f x c (profile e L r b t) := by
  have hsep : ∀ u ∈ L b t, ∀ y ∈ L a b, u < y :=
    fun u hu y hy ↦ (hb.1 u hu).trans (hs y hy)
  have hcat : L a t = L b t ∪ L a b := by
    rw [hL.concat _ _ _ hab.le ht.le hsep, Finset.union_comm]
  have hne := hL.nonempty _ _ ha hab
  obtain ⟨l, hl⟩ := first_sort hne
  rw [hx] at hl
  have hxm : x ∈ L a b := hx ▸ first_mem hne
  have hgt := hs x hxm
  have hag : ∀ y ∈ L a b, e t y = e b y := fun y hy ↦
    hb.2 y (hs y hy).le ((hL.lt_of_mem ha hy).trans hab)
  refine ⟨by rw [hcat, first_union (hL.nonempty _ _ (ha.trans hab) ht) hsep]; rfl, ?_⟩
  unfold osc shift
  rw [hcat, sort_union_of_lt _ _ hsep, hl, split_word, Nat.add_comm]
  congr 1
  · apply oscList_congr (fun _ _ ↦ rfl)
    intro y hy
    exact hag y ((Finset.mem_sort _).mp (hl.symm ▸ hy))
  apply oscList_congr
  · intro y hy
    apply hf
    rcases List.mem_append.mp hy with hu | hy
    · exact ((hb.1 _ ((Finset.mem_sort _).mp hu)).trans hgt).le
    exact (List.mem_singleton.mp hy).le
  intro y hy
  rcases List.mem_append.mp hy with hu | hy
  · have h := hb.1 _ ((Finset.mem_sort _).mp hu)
    simp only [profile, restr, (h.trans hgt).ne, h, ↓reduceIte]
  have he := List.mem_singleton.mp hy
  subst y
  rw [ite_eq_left rfl, hag x hxm, hc]

end TopologyByExample.DowkerBounded
