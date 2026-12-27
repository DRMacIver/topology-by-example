/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScaleFree
public import TopologyByExample.Spaces.UltrafilterScaleThin

/-!
# Catching every eventual bound with one free ultrafilter

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

variable {F : Set (ℕ → ℕ)}

/-- Restricting to an infinite set of coordinates preserves unboundedness
for a family of increasing functions. -/
theorem surpass (hm : ∀ f ∈ F, StrictMono f) (he : IsUnbounded F)
    {s : Set ℕ} (hs : s.Infinite) (g : ℕ → ℕ) :
    ∃ f ∈ F, {n ∈ s | g n < f n}.Infinite := by
  choose p hp h using fun n : ℕ ↦ hs.exists_gt n
  by_contra! H
  refine he ⟨fun n ↦ g (p n), fun f hf ↦ ?_⟩
  have ht : Tendsto p atTop atTop := tendsto_atTop_mono (fun n ↦ (h n).le) tendsto_id
  have hn : ∀ᶠ n in atTop, n ∉ {k ∈ s | g k < f k} := by
    rw [← Nat.cofinite_eq_atTop]
    exact (H f hf).eventually_cofinite_notMem
  filter_upwards [ht.eventually hn] with n hn'
  exact (hm f hf).monotone (h n).le |>.trans
    (le_of_not_gt fun hlt ↦ hn' ⟨hp n, hlt⟩)

/-- Under 𝔡 = ℵ₁, a family of increasing enumerations unbounded for
eventual domination is unbounded modulo at least one free ultrafilter. -/
theorem capture (hd : dominatingNumber = ℵ₁) (hm : ∀ f ∈ F, StrictMono f)
    (he : IsUnbounded F) : ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ atTop ∧ Escapes U F := by
  obtain ⟨d, hd'⟩ := dominating_rows hd
  let P (a : BoundingIndex) (s : Bool → Set ℕ) :=
    ∃ f ∈ F, ∀ n ∈ s true, d a n < f n
  have step (a) (r : Bool → Set ℕ) (hr : ∀ i, (r i).Infinite) :
      ∃ s, (∀ i, (s i : Set ℕ).Infinite ∧ s i ⊆ r i) ∧ P a s := by
    obtain ⟨f, hf, h⟩ := surpass hm he (hr true) (d a)
    refine ⟨fun i ↦ if i then {n ∈ r true | d a n < f n} else r false,
      ?_, f, hf, fun _ hn ↦ hn.2⟩
    rintro (_ | _)
    · exact ⟨hr false, Subset.rfl⟩
    · exact ⟨h, fun _ hn ↦ hn.1⟩
  obtain ⟨q, hq⟩ := ladder hd P step
  obtain ⟨U, hu, h⟩ := free_extension (fun a ↦ q a true) (fun a ↦ (hq a).2 true)
  refine ⟨U, hu, ?_⟩
  rintro ⟨g, hg⟩
  obtain ⟨_, ⟨a, rfl⟩, ha⟩ := hd' g
  obtain ⟨f, hf, hn⟩ := (hq a).1
  have hlt : ∀ᶠ n in U, d a n < f n := mem_of_superset (h a) (hn ·)
  obtain ⟨n, h₁, h₂⟩ := (hlt.and ((hg f hf).trans (ha.filter_mono hu))).exists
  exact (not_lt_of_ge h₂) h₁

end TopologyByExample.MichaelScale
