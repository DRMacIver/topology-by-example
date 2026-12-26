/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CofinalitySpectrum.Edges

/-!
# Preserving constraints when adding one edge

Future vertices are absent from the current word. For an old edge, adding a bound
at one of its ends is safe by the incidence requirement. When both bounds are new,
the edge has two named ends, so its threshold is controlled directly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.CofinalitySpectrum

universe u

open Set Cardinal

namespace Edges

variable {X I : Type u} [LinearOrder X] [LinearOrder I] {b : I → X} {q : I → I → X}
  {m n : I} {A : Set (Entry X)}

/-- A record with the current upper bound. -/
def edge (b : I → X) (q : I → I → X) (m i j : I) : Entry X :=
  ⟨b i, b j, q i j, b m⟩

theorem Ready.weak (h : Ready b q m A) (hb : StrictAnti b) (hmn : m < n) :
    Ready b q n A := by
  have prev {i : I} (h : b m ≤ b i) : i ≤ m := le_of_not_gt fun lt ↦ (hb lt).not_ge h
  refine ⟨h.safe, ?_, ?_, ?_⟩
  · intro r hr
    obtain ⟨hx, hy, hd⟩ := h.above r hr
    have lt := hb hmn
    exact ⟨lt.le.trans hx, lt.le.trans hy, lt.le.trans hd⟩
  · intro i _ r hr s hs he
    apply h.incident i _ r hr s hs he
    apply prev
    rcases he with ⟨hx, _⟩ | ⟨_, hy⟩
    · exact hx ▸ (h.above r hr).1
    exact hy ▸ (h.above r hr).2.1
  · intro i _ j _ r hr hx hy
    exact h.lim i (prev (hx ▸ (h.above r hr).1))
      j (prev (hy ▸ (h.above r hr).2.1)) r hr hx hy

theorem Ready.add_edge (h : Ready b q m A) (hb : StrictAnti b) (hq : ∀ i j, q i j ≤ b m)
    {i j : I} (hi : i ≤ m) (hj : j ≤ m) : Ready b q m (insert (edge b q m i j) A) := by
  have above : Above (b m) (insert (edge b q m i j) A) := by
    rintro r (rfl | hr)
    · exact ⟨hb.antitone hi, hb.antitone hj, le_rfl⟩
    exact h.above r hr
  refine ⟨?_, above, ?_, ?_⟩
  · rintro r hr s hs t ht hx hy
    rcases hr with rfl | hr
    · exact Or.inl ((hq i j).trans (above s hs).2.2)
    rcases hs with rfl | hs
    · rcases ht with rfl | ht
      · exact Or.inl ((h.lim i hi i hi r hr hx hy).trans (hq i i))
      exact Or.inr (h.incident i hi r hr t ht (.inl ⟨hx, hy⟩))
    rcases ht with rfl | ht
    · exact Or.inl (h.incident i hi r hr s hs (.inr ⟨hx, hy⟩))
    exact h.safe r hr s hs t ht hx hy
  · rintro k hk r hr s hs he
    rcases hr with rfl | hr
    · exact (hq i j).trans (above s hs).2.2
    rcases hs with rfl | hs
    · rcases he with ⟨hx, hy⟩ | ⟨hx, hy⟩
      · exact (h.lim k hk i hi r hr hx hy).trans (hq k i)
      exact (h.lim i hi k hk r hr hx hy).trans (hq i k)
    exact h.incident k hk r hr s hs he
  · rintro k hk l hl r (rfl | hr) hx hy
    · obtain rfl : i = k := hb.injective hx
      obtain rfl : j = l := hb.injective hy
      exact le_rfl
    exact h.lim k hk l hl r hr hx hy

end Edges

end TopologyByExample.CofinalitySpectrum
