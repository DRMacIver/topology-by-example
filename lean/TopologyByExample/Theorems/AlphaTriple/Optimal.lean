/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTriple.Conditions
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Reading a profile from optimal selection

The two timing tests together with the α₄ criterion determine all
five selections in an optimal model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TallIdeal

namespace TopologyByExample.Alpha.Triple

open Choice Timing

variable {X : Type*} [TopologicalSpace X] {x : X} {P : Set ℕ → Prop}
  {B H T : Set (Set ℕ)}

/-- Full cofinite capture implies full infinite intersection. -/
theorem Nested.infinite_full (h : Nested B H T) (hb : B = univ) : H = univ :=
  eq_univ_of_forall fun _ ↦ h.first (hb.symm ▸ mem_univ _)

/-- Full infinite intersection implies full nonempty intersection. -/
theorem Nested.hit_full (h : Nested B H T) (hh : H = univ) : T = univ :=
  eq_univ_of_forall fun _ ↦ h.second (hh.symm ▸ mem_univ _)

/-- The mixed test with no passes when H and T are full. -/
theorem mixed_full : Mixed univ univ (· = univ) := by
  refine fun g b _ ↦ ⟨univ, mem_univ _, univ, mem_univ _, univ, rfl, fun n _ ↦ ?_⟩
  rcases (b n).finite_or_infinite with h | h
  · exact .inl ⟨h, mem_univ _⟩
  exact .inr (by rwa [inter_univ])

/-- The rule for tails is determined by the triple. -/
theorem Optimal.tails_iff (h : Optimal x B H T) :
    StaticTails x P ↔ TailTest B H P := ⟨h.displays.tails, h.tails _⟩

/-- The rule for infinite intersections is determined by the triple. -/
theorem Optimal.infinite_iff (h : Optimal x B H T) :
    InfiniteHits x P ↔ Mixed H T P := ⟨h.displays.mixed, h.infinite _⟩

/-- In a model attaining the bounds, a single disjoint array determines
the entire α-profile. -/
theorem Optimal.selects_iff (h : Optimal x B H T) (k : Kind) :
    Selects k x ↔ Supports B H T k := by
  have hc := h.displays.nested
  refine ⟨h.displays.supports, ?_⟩
  cases k with
  | one =>
    intro hb
    apply staticTails_all.mp
    apply h.tails
    refine .inr ⟨hc.infinite_full hb, fun _ _ _ ↦ ⟨univ, rfl, ?_⟩⟩
    exact (show B = univ from hb).symm ▸ mem_univ _
  | half => exact fun hh ↦ staticTails_infinite.mp (h.tails _ (.inr hh))
  | two =>
    intro hh
    have hp : H = univ := hh
    have hm : Mixed H T (· = univ) := by rw [hc.hit_full hp, hp]; exact mixed_full
    apply two_iff_full.mpr
    intro s hs _
    obtain ⟨E, he, rfl⟩ := h.infinite _ hm s hs
    exact rowIdeal.full_iff.mpr he
  | three =>
    exact fun h₃ ↦ infiniteHits_infinite.mp (h.infinite _
      ((mixed_infinite hc.infinite hc.hit).mpr h₃))
  | four => exact h.four

/-- A finite set of successful times is always available for tails. -/
theorem tails_finite {E : Set ℕ} (he : P E) (hf : E.Finite) : StaticTails x P :=
  staticTails_iff.mpr fun _ hs _ ↦ ⟨E, rowIdeal.finite hs hf, he⟩

/-- A finite set of successful times is always available for infinite
intersection. -/
theorem infinite_finite {E : Set ℕ} (he : P E) (hf : E.Finite) : InfiniteHits x P :=
  fun _ hs ↦ ⟨E, rowIdeal.finite hs hf, he⟩

end TopologyByExample.Alpha.Triple
