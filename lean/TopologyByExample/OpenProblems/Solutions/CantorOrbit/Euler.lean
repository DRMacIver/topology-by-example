/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CantorOrbit.Chain

/-!
# A parity argument on products of hemispheres

A colouring for each character changes by that character under reflection.
Its coboundary is invariant. We multiply these coboundaries in order of increasing
largest support index and evaluate the product on the chain of top hemispheres.
At each step the boundary formula leaves just one term, the reflection in the
largest index of the first remaining character. The final value is one, so some
simplex has both colours for every character.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CantorOrbit

variable {α : Type} {n : ℕ}

private theorem twice_zero (a : ZMod 2) : a + a = 0 := by revert a; decide

private theorem pair_scale (c : List (List α)) (a : ZMod 2) (f : List α → ZMod 2) :
    pair c (fun l ↦ a * f l) = a * pair c f := by
  induction c with
  | nil => simp [pair]
  | cons l c ih =>
    simp only [pair, List.map_cons, List.sum_cons] at ih ⊢
    rw [ih, mul_add]

private theorem cob_cob (l : List α) (f : List α → ZMod 2) : cob (cob f) l = 0 := by
  induction l generalizing f with
  | nil => simp [cob, pair, faces]
  | cons x l ih =>
    rw [cob_head]
    simp_rw [cob_head f x]
    change cob f l + pair (faces l) (fun k ↦ f k + cob (fun a ↦ f (x :: a)) k) = 0
    rw [pair_plus]
    change cob f l + (cob f l + cob (cob (fun a ↦ f (x :: a))) l) = 0
    rw [ih, add_zero, twice_zero]

private def front (a : α → ZMod 2) (g : List α → ZMod 2) : List α → ZMod 2
  | [] => 0
  | x :: l => a x * g (x :: l)

private theorem cob_front (a : α → ZMod 2) (g : List α → ZMod 2)
    (hg : ∀ l, cob g l = 0) (x : α) (l : List α) :
    cob (front a g) (x :: l) = front a g l + a x * g l := by
  have h := hg (x :: l)
  rw [cob_head] at h
  have he : cob (fun k ↦ g (x :: k)) l = g l := by
    simpa only [← add_assoc, twice_zero, zero_add, add_zero] using
      congrArg (fun z ↦ g l + z) h
  rw [cob_head]
  change front a g l + pair (faces l) (fun k ↦ a x * g (x :: k)) = _
  rw [pair_scale]
  change front a g l + a x * cob (fun k ↦ g (x :: k)) l = _
  rw [he]

private def unitCochain (l : List α) : ZMod 2 :=
  cob (fun k ↦ if k.isEmpty then 1 else 0) l

private theorem unitCochain_cons (x : α) (l : List α) :
    unitCochain (x :: l) = if l.isEmpty then 1 else 0 := by
  rw [unitCochain, cob_head]
  simp [cob, pair]

private def peak (s : Supports n) : Fin n := s.val.max' s.property

private def multiplicity (S : Finset (Supports n)) (j : Fin n) : ℕ :=
  (S.filter (fun s ↦ peak s = j)).card

private theorem peak_mem (s : Supports n) : peak s ∈ s.val :=
  Finset.max'_mem _ _

private theorem multiplicity_univ (j : Fin n) :
    multiplicity Finset.univ j = 2 ^ j.val := by
  suffices multiplicity Finset.univ j = (Finset.Iio j).powerset.card by simpa using this
  unfold multiplicity
  apply Finset.card_bij (fun s _ ↦ s.val.erase j)
  · intro s hs
    have he := (Finset.mem_filter.mp hs).2
    apply Finset.mem_powerset.mpr
    intro i hi
    obtain ⟨hne, hmem⟩ := Finset.mem_erase.mp hi
    exact Finset.mem_Iio.mpr (lt_of_le_of_ne
      ((show i ≤ peak s from Finset.le_max' _ i hmem).trans_eq he) hne)
  · intro s hs t ht hst
    have hsj : j ∈ s.val := (Finset.mem_filter.mp hs).2 ▸ peak_mem s
    have htj : j ∈ t.val := (Finset.mem_filter.mp ht).2 ▸ peak_mem t
    apply Subtype.ext
    simpa only [Finset.insert_erase hsj, Finset.insert_erase htj] using
      congrArg (insert j) hst
  · intro t ht
    have hlt : ∀ i ∈ t, i < j :=
      fun _ hi ↦ Finset.mem_Iio.mp (Finset.mem_powerset.mp ht hi)
    let s : Supports n := ⟨insert j t, Finset.insert_nonempty j t⟩
    refine ⟨s, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, ?_⟩
    · apply le_antisymm
      · apply Finset.max'_le
        intro i hi
        rcases Finset.mem_insert.mp hi with rfl | h
        · exact le_rfl
        · exact (hlt i h).le
      · exact Finset.le_max' _ j (Finset.mem_insert_self _ _)
    · exact Finset.erase_insert (fun hj ↦ (hlt j hj).false)

private theorem multiplicity_erase (S : Finset (Supports n)) (s : Supports n) (hs : s ∈ S) :
    multiplicity (S.erase s) = dec (multiplicity S) (peak s) := by
  funext j
  unfold multiplicity dec
  rw [Finset.filter_erase]
  by_cases h : j = peak s
  · rw [ite_eq_left h, Finset.card_erase_of_mem (Finset.mem_filter.mpr ⟨hs, h.symm⟩)]
  · rw [ite_eq_right h, Finset.erase_eq_of_notMem (by simp [Ne.symm h])]

private theorem multiplicity_le (S : Finset (Supports n)) (j : Fin n) :
    multiplicity S j ≤ 2 ^ j.val := by
  rw [← multiplicity_univ]
  exact Finset.card_le_card (Finset.filter_subset_filter _ (Finset.subset_univ S))

variable (b : Supports n → Block n → ZMod 2)

/-- The cochain for a set of characters is invariant, is a cocycle and vanishes
whenever one of these characters has constant colour on the simplex. -/
private structure ColourCocycle (S : Finset (Supports n)) (g : List (Block n) → ZMod 2) : Prop where
  closed : ∀ l, cob g l = 0
  empty : g [] = 0
  fixed : ∀ j l, g (l.map (flip j)) = g l
  vanishes : ∀ s ∈ S, ∀ l, (∀ x ∈ l, ∀ y ∈ l, b s x = b s y) → g l = 0

private theorem unit_colourCocycle : ColourCocycle b ∅ unitCochain := by
  refine ⟨fun l ↦ cob_cob l _, by simp [unitCochain, cob, faces, pair], ?_, by simp⟩
  intro j l
  cases l with
  | nil => rfl
  | cons x l => simp [unitCochain_cons]

variable (hb : ∀ s j x, b s (flip j x) = b s x + if j ∈ s.val then 1 else 0)

include hb in
private theorem front_flip {S : Finset (Supports n)} {g : List (Block n) → ZMod 2}
    (hg : ColourCocycle b S g) (s : Supports n) (j : Fin n) (l : List (Block n)) :
    front (b s) g (l.map (flip j)) =
      front (b s) g l + (if j ∈ s.val then 1 else 0) * g l := by
  cases l with
  | nil => simp [front, hg.empty]
  | cons x l =>
    change b s (flip j x) * g ((x :: l).map (flip j)) =
      b s x * g (x :: l) + _ * g (x :: l)
    rw [hb, hg.fixed, add_mul]

include hb in
private theorem step_colourCocycle (S : Finset (Supports n)) (s : Supports n)
    {g : List (Block n) → ZMod 2} (hg : ColourCocycle b (S.erase s) g) :
    ColourCocycle b S (cob (front (b s) g)) := by
  refine ⟨fun l ↦ cob_cob l _, by simp [cob, faces, pair], ?_, ?_⟩
  · intro j l
    cases l with
    | nil => rfl
    | cons x l =>
      rw [List.map_cons, cob_front _ _ hg.closed, cob_front _ _ hg.closed,
        front_flip b hb hg, hb, hg.fixed, add_mul, add_add_add_comm, twice_zero, add_zero]
  · intro t ht l hc
    cases l with
    | nil => simp [cob, faces, pair]
    | cons x l =>
      rw [cob_front _ _ hg.closed]
      cases l with
      | nil => simp [front, hg.empty]
      | cons y l =>
        rw [front]
        by_cases h : t = s
        · subst t
          rw [hc x (by simp) y (by simp), twice_zero]
        · have hz := hg.vanishes t (Finset.mem_erase.mpr ⟨h, ht⟩) (y :: l)
            (fun a ha c hc' ↦ hc a (List.mem_cons_of_mem x ha) c (List.mem_cons_of_mem x hc'))
          simp [hz]

variable (C : ChainSystem n)

include hb in
private theorem step_evaluation (S : Finset (Supports n)) (s : Supports n) (hs : s ∈ S)
    (hmin : ∀ t ∈ S, peak s ≤ peak t)
    {g : List (Block n) → ZMod 2} (hg : ColourCocycle b (S.erase s) g) :
    pair (C.chain (multiplicity S)) (cob (front (b s) g)) =
      pair (C.chain (multiplicity (S.erase s))) g := by
  have hm : 0 < multiplicity S (peak s) :=
    Finset.card_pos.mpr ⟨s, Finset.mem_filter.mpr ⟨hs, rfl⟩⟩
  have hn : multiplicity S ≠ 0 := fun h ↦ hm.ne' (congrFun h (peak s))
  rw [C.boundary _ (multiplicity_le S) hn, Finset.sum_eq_single (peak s)]
  · rw [ite_eq_left hm, multiplicity_erase S s hs]
    simp_rw [front_flip b hb hg, ite_eq_left (peak_mem s), one_mul]
    rw [pair_plus, ← add_assoc, twice_zero, zero_add]
  · intro j _ hj
    by_cases hjp : 0 < multiplicity S j
    · obtain ⟨t, ht⟩ := Finset.card_pos.mp hjp
      obtain ⟨htS, he⟩ := Finset.mem_filter.mp ht
      have hjn : j ∉ s.val := by
        intro hmem
        exact hj (le_antisymm (Finset.le_max' _ j hmem) ((hmin t htS).trans_eq he))
      rw [ite_eq_left hjp]
      simp_rw [front_flip b hb hg, ite_eq_right hjn, zero_mul, add_zero]
      rw [twice_zero]
    · rw [ite_eq_right hjp]
  · simp

include hb in
private theorem exists_colourCocycle (S : Finset (Supports n)) :
    ∃ g, ColourCocycle b S g ∧ pair (C.chain (multiplicity S)) g = 1 := by
  induction S using Finset.strongInductionOn with
  | _ S ih =>
    rcases S.eq_empty_or_nonempty with h | h
    · subst S
      obtain ⟨x, hx⟩ := C.base
      have he : multiplicity (∅ : Finset (Supports n)) = 0 := by
        ext j
        simp [multiplicity]
      exact ⟨unitCochain, unit_colourCocycle b, by simp [he, hx, pair, unitCochain_cons]⟩
    · obtain ⟨s, hs, hmin⟩ := Finset.exists_min_image S peak h
      obtain ⟨g, hg, he⟩ := ih (S.erase s) (Finset.erase_ssubset hs)
      exact ⟨_, step_colourCocycle b hb S s hg, (step_evaluation b hb C S s hs hmin hg).trans he⟩

/-- For every equivariant family of binary colours there is a top simplex
on which each colour takes both values. -/
theorem exists_rainbow {n : ℕ} (C : ChainSystem n) (b : Supports n → Block n → ZMod 2)
    (hb : ∀ s j x, b s (flip j x) = b s x + if j ∈ s.val then 1 else 0) :
    ∃ l ∈ C.chain (fun j ↦ 2 ^ j.val), ∀ s, ∃ x ∈ l, ∃ y ∈ l, b s x ≠ b s y := by
  obtain ⟨g, hg, he⟩ := exists_colourCocycle b hb C Finset.univ
  rw [show multiplicity (Finset.univ : Finset (Supports n)) = (fun j ↦ 2 ^ j.val)
    from funext multiplicity_univ] at he
  by_contra! h
  have hz : ∀ l ∈ C.chain (fun j ↦ 2 ^ j.val), g l = 0 := by
    intro l hl
    obtain ⟨s, hs⟩ := h l hl
    exact hg.vanishes s (Finset.mem_univ _) l hs
  have hzero : pair (C.chain (fun j ↦ 2 ^ j.val)) g = 0 := by
    unfold pair
    apply List.sum_eq_zero
    intro a ha
    obtain ⟨l, hl, rfl⟩ := List.mem_map.mp ha
    exact hz l hl
  exact zero_ne_one (hzero.symm.trans he)

end TopologyByExample.OpenProblems.Solutions.CantorOrbit
