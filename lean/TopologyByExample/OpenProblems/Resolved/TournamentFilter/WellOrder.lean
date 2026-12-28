/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TournamentFilter.Choose
public import TopologyByExample.OpenProblems.Opit2Ch01To17
import Mathlib.Order.WellFounded

/-!
# A continuous zero-selection without a weaker well-order

A continuous injection into an ordinal space would give a weaker well-order,
which would put both arms below the attachment point in some neighbourhood.
Even requiring a least member of every nonempty closed set rules out infinite
descent, since countable sets here are closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function

namespace TopologyByExample.OpenProblems.Resolved.TournamentFilter

open X RecentProgress3Part2

private theorem impossible {I : Type} [TopologicalSpace I] [Zero I]
    [LinearOrder (X I)] [WellFoundedLT (X I)]
    (hr : ∀ x : X I, IsOpen (Iio x) ∧ IsOpen (Ioi x)) : False := by
  let p : X I := base 0
  have ho : IsOpen (Iic p) := by
    rcases (Ioi p).eq_empty_or_nonempty with h | h
    · rw [← compl_Ioi, h, compl_empty]
      exact isOpen_univ
    obtain ⟨q, hq, hm⟩ := wellFounded_lt.has_min _ h
    have he : Iic p = Iio q := by
      ext x
      exact ⟨fun hx ↦ lt_of_le_of_lt hx hq, fun hx ↦ le_of_not_gt fun h ↦ hm x h hx⟩
    rw [he]
    exact (hr _).1
  exact no_upper_bound (fun x ↦ (hr x).2) ho le_rfl
    (fun _ h ↦ lt_of_le_of_ne h (by simp)) (fun _ h ↦ lt_of_le_of_ne h (by simp))

private theorem no_injection :
    ¬ ∃ (L : Type) (tL : TopologicalSpace L) (f : Z → L),
        @IsOrdinalSpace L tL ∧ @Continuous Z L _ tL f ∧ Injective f := by
  rintro ⟨L, t, f, ⟨o, hw, ht⟩, hc, hi⟩
  let _ := LinearOrder.lift' f hi
  have : WellFoundedLT Z := InvImage.wf f wellFounded_lt
  exact impossible fun x ↦ ⟨(isOpen_Iio (a := f x)).preimage hc,
    (isOpen_Ioi (a := f x)).preimage hc⟩

private theorem no_closed_minima : ¬ Opit2Ch01To17.IsSorgenfreyWellOrderable Z := by
  rintro ⟨o, ho, hm, -⟩
  have : WellFoundedLT Z := by
    refine wellFounded_iff_isEmpty_descending_chain.mpr ⟨?_⟩
    rintro ⟨f, hf⟩
    have hc : IsClosed (range f) :=
      closed_countable (countable_range f) (Set.toFinite _).isClosed
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hm _ hc (range_nonempty _)
    exact (hf n).not_ge (hn _ (mem_range_self (n + 1)))
  exact impossible ho

/-- TBE-OP-4089. Even a normal Hausdorff example with a continuous zero-selection
need not admit a continuous injection into an ordinal. -/
public theorem op4089 : ¬ ArticoTychonoffZeroSelectionInjectsOrdinal :=
  fun h ↦ no_injection (h Z inferInstance selection)

/-- TBE-OP-4280. The same obstruction answers the Hausdorff version. -/
public theorem op4280 : ¬ ArticoHausdorffZeroSelectionInjectsOrdinal :=
  fun h ↦ no_injection (h Z inferInstance selection)

/-- TBE-OP-0504. A continuous Vietoris selection need not give a Sorgenfrey well-order. -/
public theorem op0504 :
    ¬ Opit2Ch01To17.GutevNoguraVietorisSelectionImpliesSorgenfreyWellOrderable := by
  intro h
  obtain ⟨f, hf, hsel⟩ := selection
  have hi : Infinite Z := Infinite.of_injective low (fun _ _ e ↦ low.inj e)
  exact no_closed_minima (h Z hi inferInstance ⟨f, hf, fun F ↦ (hsel F).1⟩)

end TopologyByExample.OpenProblems.Resolved.TournamentFilter
