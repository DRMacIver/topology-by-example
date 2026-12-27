/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UltrafilterScalePair
public import TopologyByExample.Spaces.UltrafilterScaleSplit
public import TopologyByExample.Spaces.UltrafilterScaleFree
public import TopologyByExample.Spaces.UltrafilterScaleThin

/-!
# Simultaneous construction of complementary Michael families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.MichaelScale

open CardinalCharacteristics

/-- Realise a prescribed sequence of bounds on two free ultrafilters,
using complementary subsets at every stage. -/
theorem complementary (hd : dominatingNumber = ℵ₁) (g : BoundingIndex → ℕ → ℕ) :
    ∃ (U V : Ultrafilter ℕ) (f e : BoundingIndex → ℕ → ℕ),
      (U : Filter ℕ) ≤ atTop ∧ (V : Filter ℕ) ≤ atTop ∧
      ∀ a, StrictMono (f a) ∧ StrictMono (e a) ∧ range (e a) = (range (f a))ᶜ ∧
        (∀ᶠ n in U, g a n < f a n) ∧ ∀ᶠ n in V, g a n < e a n := by
  let P (a : BoundingIndex) (s : Bool → Set ℕ) :=
    ∃ f e : ℕ → ℕ, StrictMono f ∧ StrictMono e ∧ range e = (range f)ᶜ ∧
      (∀ n ∈ s false, g a n < f n) ∧ (∀ n ∈ s true, g a n < e n)
  have step (a) (r : Bool → Set ℕ) (hr : ∀ i, (r i).Infinite) :
      ∃ s, (∀ i, (s i : Set ℕ).Infinite ∧ s i ⊆ r i) ∧ P a s := by
    obtain ⟨p, q, hi, hj, hp, hq, h⟩ := split (hr false) (hr true) (g a)
    exact ⟨fun i ↦ if i then q else p,
      by
        rintro (_ | _)
        · exact ⟨hi, hp⟩
        · exact ⟨hj, hq⟩, h⟩
  obtain ⟨q, hq⟩ := ladder hd P step
  have hx : ∀ a, P a (q a) := fun a ↦ (hq a).1
  unfold P at hx
  choose f e hf he hc h₁ h₂ using hx
  obtain ⟨U, hu, hm⟩ := free_extension (fun a ↦ q a false) (fun a ↦ (hq a).2 false)
  obtain ⟨V, hv, hn⟩ := free_extension (fun a ↦ q a true) (fun a ↦ (hq a).2 true)
  exact ⟨U, V, f, e, hu, hv, fun a ↦ ⟨hf a, he a, hc a,
    mem_of_superset (hm a) (h₁ a ·), mem_of_superset (hn a) (h₂ a ·)⟩⟩

end TopologyByExample.MichaelScale
