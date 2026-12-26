/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Alephs.Spacing
public import TopologyByExample.Forcing.Cichon.Alephs.Criterion
public import TopologyByExample.Forcing.Cichon.SmallChange.Profile

/-!
# Which patterns can be assigned to a finite partial order?

Within a ccc diagram CH descends along every comparison. This is
the only restriction when only the nine gaps are specified. All
nonconstant patterns can have the same final continuum, so they
can be placed in any relative order.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Cichon

universe u

open Thinning Reflection

variable {M N : CTM.{u}} {P : ForcingPoset M.carrier} {I : Type} [PartialOrder I]

theorem PatternIn.ch_iff {e : Pattern 4} (h : PatternIn M.carrier e) :
    CHIn M.carrier ↔ e = ⊥ := by
  obtain ⟨v, hv, hg⟩ := h
  rw [hv.ch_iff, ← hv.index_iff hg 9]
  exact (Indices.consecutive e).last_eq_one_iff.trans
    (congrArg (· = ⊥) (Indices.pattern_consecutive e)).to_iff

theorem PatternIn.downward {e f : Pattern 4} (h : PatternIn M.carrier e)
    (k : PatternIn N.carrier f) (t : CTM.Step M N) (hc : HasCCC M.carrier t.poset)
    (hf : f = ⊥) : e = ⊥ := by
  apply h.ch_iff.mp
  obtain ⟨v, hv, hg⟩ := h
  obtain ⟨w, hw, hl⟩ := k
  have he := (hw.index_iff hl 9).mp (show Pattern.index f 9 = 1 from
    (Indices.consecutive f).last_eq_one_iff.mpr ((Indices.pattern_consecutive f).trans hf))
  have hi : IsCardinalIn N.carrier (v 9) :=
    t.endpoint ▸ ccc_preserves_cardinals M _ hc t.generic hv.continuum.1 hv.continuum.2.1
  have hj : aleph1In N.carrier = aleph1In M.carrier :=
    t.endpoint ▸ ccc_aleph1In_eq M _ hc t.generic
  have hu := hv.continuum.le t.subset hi hw.continuum
  rw [he, hj] at hu
  have hlo := entry_mono hv hg (show (0 : Fin 10) ≤ 9 by decide)
  rw [hv.one] at hlo
  exact hv.ch_iff.mpr (ZFSet.ext fun _ => ⟨fun hx => hu hx, fun hx => hlo hx⟩)

/-- Exact inclusions and prescribed gaps for every run of a diagram over P. -/
def Displays (P : ForcingPoset M.carrier) (p : I → Pattern 4) : Prop :=
  ∃ D : ForcingDiagram M I, D.full = P ∧ D.CCC ∧ ∀ G, ∀ hg : IsGeneric D.full G,
    ∃ v, Configuration M (D.model hg) v ∧ ∀ i, Gaps (v i) (p i)

/-- Only the vertices satisfying CH must form a lower set. -/
theorem Master.displays_iff [Finite I] (h : Master P) (p : I → Pattern 4) :
    Displays P p ↔ IsLowerSet {i | p i = ⊥} := by
  constructor
  · rintro ⟨D, -, hc, hd⟩ j i hij hj
    obtain ⟨G, hg, -⟩ := exists_generic M D.full D.full.one_mem_P
    obtain ⟨v, hv, he⟩ := hd G hg
    have ht (k : I) : PatternIn (D.model hg k).carrier (p k) := ⟨v k, hv.exactIn k, he k⟩
    exact (ht i).downward (ht j) (D.step hg hij) (D.ccc_step hc hg hij) hj
  intro hl
  have hm : Monotone (Indices.last ∘ Indices.commonLast ∘ p) := by
    intro i j hij
    simp only [Function.comp_apply, Indices.last_commonLast]
    by_cases hj : p j = ⊥
    · have hi : p i = ⊥ := hl hij hj
      simp [hi, hj]
    rw [ite_eq_right hj]
    split <;> decide
  obtain ⟨D, he, hv⟩ := h.supports I (Indices.commonLast ∘ p) hm
  refine ⟨D, he, hv.1, fun G hg => ⟨_, hv.2 G hg, fun i => ?_⟩⟩
  simpa only [Function.comp_apply, Indices.pattern_commonLast] using
    Indices.gaps M.carrier (Indices.commonLast (p i))

end TopologyByExample.Forcing.Cichon
