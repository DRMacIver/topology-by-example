/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NoetherianBase.CardinalLimits
public import TopologyByExample.Theorems.NoetherianBase.LevelBases

/-!
# Combining trace levels below the first inaccessible

We handle all finite trace levels by countable compression. Even two disjoint
regular open cells may share a boundary point, so one cannot assume that a finite
local trace has size one. On a tail of the levels below a limit cardinal, local
regular open cardinalities suffice for compression along a cofinal sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Cardinal hiding univ
open Set Function

namespace TopologyByExample.NoetherianBase


open Order

namespace Decomposition

variable {X : Type} [TopologicalSpace X] (G : Decomposition X)

/-- Nonisolated points with trace size strictly below a given bound. -/
def below (κ : Cardinal.{0}) := {x | x ∉ isolated univ ∧ G.traceAt x < κ}

variable [RegularSpace X] [T1Space X]

theorem finite_outer : HasOuter (G.below ℵ₀) := by
  apply combine_outer le_rfl mk_nat.le (fun n : ℕ ↦ G.level n) (fun n ↦ G.level_outer n)
  · rintro x ⟨hx, ht⟩
    obtain ⟨n, hn⟩ := lt_aleph0.mp ht
    exact mem_iUnion.mpr ⟨n, hx, hn⟩
  · rintro U hu ⟨x, hx, hn, _⟩
    exact (colorSize_infinite _).trans (G.rich_level (G.traceAt x) U hu ⟨x, hx, hn, rfl⟩)

private theorem limit_outer {κ : Cardinal.{0}} (hk : ℵ₀ < κ) (hl : IsSuccPrelimit κ)
    (hi : ¬IsInaccessible κ) (ih : ∀ ν < κ, HasOuter (G.below ν)) : HasOuter (G.below κ) := by
  obtain ⟨ν, hν, I, hi, g, hg, hc⟩ := limit_bounds hk hl hi
  let Y := G.below κ \ G.below ν
  have hY : HasOuter Y := by
    apply combine_outer (colorSize_infinite ν) (hi.trans (le_max_right _ _))
      (fun i ↦ G.below (g i)) (fun i ↦ ih _ (hg i))
    · rintro x ⟨⟨hx, ht⟩, _⟩
      obtain ⟨i, h⟩ := hc _ ht
      exact mem_iUnion.mpr ⟨i, hx, h⟩
    · rintro U hu ⟨x, hx, ⟨hn, _⟩, he⟩
      have hv : ν ≤ G.traceAt x := not_lt.mp (fun h ↦ he ⟨hn, h⟩)
      exact (colorSize_mono hv).trans (G.rich_level _ U hu ⟨x, hx, hn, rfl⟩)
  exact ((ih _ hν).union hY).mono fun x hx ↦
    (em _).elim Or.inl fun h ↦ Or.inr ⟨hx, h⟩

/-- Noetherian outer bases for initial segments of the trace levels. -/
theorem below_outer (κ : Cardinal.{0}) (hκ : ∀ μ, IsInaccessible μ → κ < μ) :
    HasOuter (G.below κ) := by
  have hw : WellFounded ((· < ·) : Cardinal.{0} → Cardinal.{0} → Prop) := wellFounded_lt
  induction κ using hw.induction with
  | h κ ih =>
    have h (ν : Cardinal.{0}) (hν : ν < κ) : HasOuter (G.below ν) :=
      ih ν hν fun μ hμ ↦ hν.trans (hκ μ hμ)
    rcases le_or_gt κ ℵ₀ with hk | hk
    · exact G.finite_outer.mono fun _ hx ↦ ⟨hx.1, hx.2.trans_le hk⟩
    rcases mem_range_succ_or_isSuccPrelimit κ with ⟨ν, rfl⟩ | hl
    · apply ((h ν (lt_succ ν)).union (G.level_outer ν)).mono
      rintro x ⟨hx, ht⟩
      rcases (lt_succ_iff.mp ht).lt_or_eq with hlt | he
      · exact Or.inl ⟨hx, hlt⟩
      · exact Or.inr ⟨hx, he⟩
    · exact G.limit_outer hk hl (fun hi ↦ (hκ κ hi).false) h

end Decomposition


end TopologyByExample.NoetherianBase
