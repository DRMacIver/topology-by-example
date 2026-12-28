/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerLimit
public import TopologyByExample.Spaces.SplitPowerSchedule

/-!
# A matching criterion using binary coordinates

Local moves suffice for matching two dense sets in a compact space
if the separating coordinates have a schedule of joint local constancy
at the points available for the moves.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

variable {X J : Type} [TopologicalSpace X] {T : Tests X J} {c : Control T}
  {D E W : Set X} {P : X → X → Prop}

namespace Match

variable {s : ℕ → Match c W D E P}

theorem stable (h : ∀ n, Next n (s n) (s (n + 1))) :
    T.Stable (fun n ↦ (s n).h) ∧ T.Stable (fun n ↦ (s n).h.symm) := by
  constructor
  · intro j
    refine ⟨c.time j, fun n hn x ↦ ?_⟩
    induction hn with
    | refl => rfl
    | @step n hn ih => exact ((h n).forwards j hn x).trans ih
  intro j
  refine ⟨c.time j, fun n hn x ↦ ?_⟩
  induction hn with
  | refl => rfl
  | @step n hn ih => exact ((h n).backwards j hn x).trans ih

theorem fixed [T2Space X] (h : ∀ n, Next n (s n) (s (n + 1)))
    {f : X ≃ₜ X} (hf : ∀ x, Tendsto (fun n ↦ (s n).h x) atTop (𝓝 (f x)))
    {n : ℕ} {x : X} (hx : x ∈ (s n).K) : f x = (s n).h x := by
  refine tendsto_nhds_unique_of_eventuallyEq (hf x) tendsto_const_nhds ?_
  filter_upwards [eventually_ge_atTop n] with m hm
  have he : x ∈ (s m).K ∧ (s m).h x = (s n).h x := by
    induction hm with
    | refl => exact ⟨hx, rfl⟩
    | @step m _ ih => exact ⟨(h m).keep ih.1, ((h m).agrees ih.1).trans ih.2⟩
  exact he.2

end Match

/-- Matching with a prescribed support and dense sets of permitted partners. -/
theorem Control.match_local [CompactSpace X] [T2Space X] (c : Control T)
    (hd : D ⊆ c.H) (he : E ⊆ c.H) (ho : IsOpen W) (hw : D ⊆ W) (hv : E ⊆ W)
    (hp : Flexible W D E P) (hq : Flexible W E D (fun x y ↦ P y x))
    (hc : D.Countable) (hc' : E.Countable) :
    ∃ f : X ≃ₜ X, EqOn f id Wᶜ ∧ (∀ x ∈ D, P x (f x)) ∧ f '' D = E := by
  rcases D.eq_empty_or_nonempty with rfl | hn
  · have hz : E = ∅ := eq_empty_of_forall_notMem fun y hy ↦ by
      simpa using hq y hy (hv hy)
    exact ⟨Homeomorph.refl _, fun _ _ ↦ rfl, fun _ h ↦ h.elim, by simp [hz]⟩
  obtain ⟨s, hs, hx, hy⟩ := Match.run hn hd he ho hw hv hp hq hc hc'
  obtain ⟨h₁, h₂⟩ := Match.stable hs
  obtain ⟨f, hf⟩ := T.homeomorphism (e := fun n ↦ (s n).h) h₁ h₂
  refine ⟨f, ?_, ?_, Subset.antisymm ?_ ?_⟩
  · intro x h
    refine tendsto_nhds_unique_of_eventuallyEq (hf x) tendsto_const_nhds ?_
    exact Eventually.of_forall fun n ↦ (s n).outside h
  · intro x h
    obtain ⟨n, hn⟩ := hx x h
    rw [Match.fixed hs hf hn]
    exact (s n).allowed x hn
  · rintro _ ⟨x, h, rfl⟩
    obtain ⟨n, hn⟩ := hx x h
    rw [Match.fixed hs hf hn]
    exact (s n).target hn
  intro y h
  obtain ⟨n, x, hn, rfl⟩ := hy y h
  exact ⟨x, (s n).source hn, Match.fixed hs hf hn⟩

/-- Matching countable dense sets in a common set of movable points. -/
theorem Control.match_dense [CompactSpace X] [T2Space X] (c : Control T)
    (hd : D ⊆ c.H) (he : E ⊆ c.H) (hD : Dense D) (hE : Dense E)
    (hc : D.Countable) (hc' : E.Countable) : ∃ f : X ≃ₜ X, f '' D = E := by
  have hp : Flexible univ D E (fun _ _ ↦ True) := by
    intro _ _ y _
    simpa using hE y
  have hq : Flexible univ E D (fun _ _ ↦ True) := by
    intro _ _ y _
    simpa using hD y
  obtain ⟨f, _, _, hf⟩ := c.match_local hd he isOpen_univ (subset_univ _)
    (subset_univ _) hp hq hc hc'
  exact ⟨f, hf⟩

end TopologyByExample.SplitPower
