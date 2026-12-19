/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedLine
public import Mathlib.Topology.Separation.GDelta
import TopologyByExample.Theorems.LeafBundle028
import TopologyByExample.Theorems.ForcingBaseTwin092

/-!
# A marked line at the square of the compactified rationals

The countable attached square gives Gδ points. Its compact diagonal
remains nonclosed after adding the line, although retracts are closed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.MarkedLineSquare

/-- The square of the one-point compactification of the rationals. -/
abbrev Square := OnePoint ℚ × OnePoint ℚ

/-- Every point of the square occurs as a label. -/
def pattern : MarkedLine.Pattern where
  Y := Square
  weak := by
    have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
    have : WeakHausdorffSpace (OnePoint ℚ) := weakHausdorff_of_kc
    exact weakHausdorff_prod
  label := (exists_surjective_nat Square).choose
  constant := fun hg x ↦ ((PathConnectedSpace.joined x 0).map hg).eq_of_countable
  hits := by
    intro U _ y hy
    obtain ⟨i,hi⟩ := (exists_surjective_nat Square).choose_spec y
    exact ⟨i,hi.symm ▸ hy⟩
  separates := by
    intro y z h
    refine ⟨{y},isClosed_singleton,h.symm,?_⟩
    obtain ⟨i,hi⟩ := (exists_surjective_nat Square).choose_spec y
    exact fun U _ hy ↦ ⟨i,hi.symm ▸ hy,hi⟩

/-- The real line marked by the countable square. -/
abbrev Space := MarkedLine.Pattern.Carrier pattern

/-- Compact Hausdorff images are closed. -/
theorem weak : WeakHausdorffSpace Space := pattern.weak_space

/-- All retracts are closed. -/
theorem closed_retracts : ClosedRetracts Space := pattern.closed_retracts

open MarkedLine.Pattern.Carrier

/-- The compact nonclosed diagonal in the attached square still prevents KC. -/
theorem not_kc : ¬ KCSpace Space := by
  intro h
  apply CantorDoubleLimits.rationalSquare
  constructor
  intro K hk
  exact pattern.attach.isClosed_iff_image_isClosed.mpr
    (h.isClosed_of_isCompact _ (hk.image pattern.attach.continuous))

/-- Each point is Gδ, using bounded intervals to exhaust the line and countability
to exclude the remaining points of the attached square. -/
theorem gdelta (p : Space) : IsGδ ({p} : Set Space) := by
  have h : WeakHausdorffSpace Space := weak
  have h₁ : T1Space Space := t1_of_weakHausdorff
  cases p with
  | line x =>
    obtain ⟨V,hv,he⟩ := (isClosed_singleton (x := x)).isGδ.eq_iInter_nat
    have h' : ({line x} : Set Space) = ⋂ i, line '' V i := by
      ext p
      cases p with
      | tip y => simp
      | line y =>
        simp only [mem_singleton_iff, line.injEq, mem_iInter, pattern.embed.injective.mem_set_image]
        rw [← mem_singleton_iff, he, mem_iInter]
    rw [h']
    exact IsGδ.iInter_of_isOpen fun i ↦ pattern.embed.isOpenMap _ (hv i)
  | tip y =>
    have ht : IsGδ (range (@tip pattern)) := by
      have he : range (@tip pattern) =
          ⋂ n : ℕ, (line '' Icc (-(n : ℝ)) n)ᶜ := by
        ext p
        cases p with
        | tip z => simp
        | line x =>
          have hx : line x ∉ range (@tip pattern) := by simp
          rw [iff_of_false hx]
          obtain ⟨n,hn⟩ := exists_nat_gt |x|
          exact fun hh ↦ mem_iInter.mp hh n (mem_image_of_mem _ (abs_le.mp hn.le))
      rw [he]
      exact IsGδ.iInter_of_isOpen fun _ ↦ (pattern.line_interval _ _).isOpen_compl
    have : Countable pattern.Y := inferInstanceAs (Countable Square)
    have h' : (range (@tip pattern) \ {tip y}).Countable :=
      (countable_range (@tip pattern)).mono sdiff_subset
    have he : ({tip y} : Set Space) =
        range (@tip pattern) ∩ (range (@tip pattern) \ {tip y})ᶜ := by
      ext p
      exact ⟨fun hp ↦ ⟨(show p = tip y from hp).symm ▸ mem_range_self _,
        fun hh ↦ hh.2 hp⟩, fun hp ↦ by_contra fun hn ↦ hp.2 ⟨hp.1,hn⟩⟩
    rw [he]
    exact ht.inter h'.isGδ_compl

end TopologyByExample.MarkedLineSquare
