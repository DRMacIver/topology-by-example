/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Hits

/-!
# Why fixed windows cannot give unrestricted club hits

At a closed limit run Moore's chain long enough to hit the window at the common minimum.
The finitely many upper traces then cover every sufficiently late point with the same
restriction of its lower function. Stationary thinning fixes this restriction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {I : Ω → Set UnitAddCircle}
    {z : Ω → UnitAddCircle} {U B S : Set Ω} {d : Ω}

/-- A finite family of later traces covers every sufficiently late point with a
given restriction of the coherent function. -/
def Trap (e : Ω → Ω → ℕ) (A : Ω → Set Ω) (U B : Set Ω) (d r : Ω) (f : Ω → ℕ) : Prop :=
  (∃ a ∈ U, d ≤ a ∧ restr e r a = f) ∧ ∃ q < d, ∃ F : Finset Ω,
    (∀ t ∈ F, d < t ∧ t ∈ B) ∧ ∀ a, q < a → a < d → restr e r a = f → ∃ t ∈ F, a ∈ A t

theorem Run.trap (R : Run e L U B d) (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hd : IsSuccLimit d) :
    ∃ r < d, ∃ f ∈ range (restr e r), Trap e (selected e L z I) U B d r f := by
  obtain ⟨N, hN⟩ := uniform_hits hz {R.x} I (fun y _ ↦ ho y) (fun y _ ↦ hn y)
  obtain ⟨r, hr, q, hq, hp⟩ := R.patch he hL hd N
  refine ⟨r, hr, _, restr_mem_range e r (R.a N 0), ⟨R.a N 0, (R.good N).1,
    (R.good N).2.1 0, rfl⟩, q, hq, (Finset.range (N + 1)).image R.b, ?_, ?_⟩
  · intro t ht
    obtain ⟨m, _, rfl⟩ := Finset.mem_image.mp ht
    exact ⟨R.above hL m, (R.good m).2.2.1⟩
  intro a ha had hf
  obtain ⟨_, n, hv⟩ := hp a ha had (fun _ hy ↦ eq_of_restr_eq hf hy)
  obtain ⟨m, hm, hh⟩ := hN n
  obtain ⟨hx, ht⟩ := hv m hm
  exact ⟨R.b m, Finset.mem_image_of_mem _ (Finset.mem_range.mpr (Nat.lt_succ_of_le hm)),
    bot_le.trans_lt ha, had.trans (R.above hL m),
    by rw [hx, ht]; exact hh R.x (Finset.mem_singleton_self _)⟩

/-- A stationary family of parents can be blocked by deleting finitely many traces from
any fixed unbounded upper family. Only the traces in that upper family are prescribed. -/
theorem collision_on (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hu : ¬BddAbove U) (hb : ¬BddAbove B) (hs : IsStationary S) :
    ∃ V ⊆ U, ¬BddAbove V ∧ ∃ T ⊆ S, IsStationary T ∧
      ∀ A : Ω → Set Ω, (∀ d, A d ⊆ Iio d) →
        (∀ b ∈ B, selected e L z I b ⊆ A b) → ∀ d ∈ T, ¬Hits A d V := by
  obtain ⟨C, hc, hv⟩ := club_runs he hL hu hb
  obtain ⟨r, hr⟩ := press (stationary_inter hs hc) (fun d hd ↦ by
    obtain ⟨hl, ⟨R⟩, _⟩ := hv d hd.2
    exact R.trap he hL hz ho hn hl)
  obtain ⟨f, _, hf⟩ := thin hr (countable_range_restr he r) fun d hd ↦ hd.2.2
  let V := {a ∈ U | restr e r a = f}
  refine ⟨V, fun _ ha ↦ ha.1, ?_, _, ?_, hf, ?_⟩
  · rw [not_bddAbove_iff]
    intro b
    obtain ⟨d, hd, hbd⟩ := not_bddAbove_iff.mp (unbounded hf) b
    obtain ⟨a, ha, had, hfa⟩ := hd.2.1
    exact ⟨a, ⟨ha, hfa⟩, hbd.trans_le had⟩
  · exact fun _ hd ↦ hd.1.1.1
  intro A hA hB d hd hhit
  obtain ⟨q, hq, F, hF, hcov⟩ := hd.2.2
  obtain ⟨a, ha, hqa, had, hexc⟩ := hhit q hq F fun t ht ↦ (hF t ht).1
  obtain ⟨t, ht, hm⟩ := hcov a hqa (hA d had) ha.2
  exact hexc t ht (hB t (hF t ht).2 hm)

/-- Variable nonempty open windows still fail the unrestricted club conclusion. -/
theorem collision (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hu : ¬BddAbove U) (hs : IsStationary S) :
    ∃ V ⊆ U, ¬BddAbove V ∧ ∃ T ⊆ S, IsStationary T ∧
      ∀ d ∈ T, ¬Hits (selected e L z I) d V := by
  obtain ⟨V, hv, hu', T, ht, hs', h⟩ := collision_on he hL hz ho hn hu (unbounded hs) hs
  exact ⟨V, hv, hu', T, ht, hs', h _ (fun _ _ ha ↦ ha.2.1) (fun _ _ ↦ Subset.rfl)⟩

end TopologyByExample.DowkerBounded
