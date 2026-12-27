/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Admissions
public import TopologyByExample.Axioms.Independence.Diamond
import TopologyByExample.Cardinals.TinyBundle004
import TopologyByExample.OpenProblems.Resolved.NovakPrescribed

/-!
# Uncountable pseudocharacter in a countable modification of Novák's space

Assume the diamond principle. Then some legal selection in Novák's construction gives a space
whose countable modification has a point that is not a countable intersection of open sets.

Take a ladder system in which each uncountable set of countable ordinals contains a whole ladder.
Place distinct ultrafilters `x a` along the countable ordinals so that `x a` is in the closure of
the points on each ladder of a limit `d ≤ a`, and let `p` be in the closure of the points on every
ladder. Select all these points. If `{p}` were the intersection of open sets `U n`, then the
complements of the `U n` would contain uncountably many `x a` at one `n`, hence all points of a
ladder, hence `p`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Topology
open TopologyByExample.OrdinalCombinatorics TopologyByExample.NovakAccumulation

namespace TopologyByExample.OpenProblems.Resolved.NovakPseudocharacter

private theorem mk_omegaOne_lt :
    #LadderPoints.Stage < κ := by
  rw [RudinDowker.cardinal_index]
  simp only [Nat.cast_zero, zero_add]
  exact aleph_one_le_continuum.trans_lt (cantor _)

/-- **TBE-OP-11199**, negative side: under the diamond principle, some legal selection in Novák's
construction gives a countable modification of uncountable pseudocharacter. -/
theorem not_op11199 (h : Diamond) : ¬ FrontierMined.TightNovakCountablePseudocharacter := by
  classical
  intro hall
  obtain ⟨L⟩ := h.guessing_ladders
  obtain ⟨x, hx⟩ := LadderPoints.exists_points L
  obtain ⟨p, hpe, hpn, hpl⟩ := LadderPoints.exists_limit L hx
  have hxi : Function.Injective x := by
    intro a b hab
    rcases lt_trichotomy a b with hl | hl | hl
    · exact ((hx b).2.2.1 a hl hab.symm).elim
    · exact hl
    · exact ((hx a).2.2.1 b hl hab).elim
  have hcard : #(insert p (range x) : Set (Ultrafilter ℕ)) < κ :=
    (mk_insert_le).trans_lt (add_lt_of_lt aleph0_lt_kappa.le (mk_range_le.trans_lt mk_omegaOne_lt)
      (one_lt_aleph0.trans aleph0_lt_kappa))
  obtain ⟨f, hf, hP⟩ := NovakPrescribed.exists_selection hcard
    (insert_subset hpe (range_subset_iff.2 fun a ↦ (hx a).1))
    (by
      rintro _ (rfl | ⟨a, rfl⟩)
      · exact hpn
      · exact (hx a).2.1)
  have hpc := hall f hf
  dsimp only at hpc
  let X := ↥(principals ∪ range f)
  let T := CountableModification X
  let q : X := ⟨p, Or.inr (hP (mem_insert _ _))⟩
  let y : LadderPoints.Stage → X := fun a ↦
    ⟨x a, Or.inr (hP (mem_insert_of_mem _ (mem_range_self a)))⟩
  have hyi : Function.Injective y := fun a b hab ↦ hxi (congrArg Subtype.val hab)
  have hle : Cardinals.localPseudocharacter T (CountableModification.of q) ≤ ℵ₀ := by
    rw [← hpc]
    exact (le_ciSup (bddAbove_of_small) (CountableModification.of q)).trans
      (le_max_right _ _)
  obtain ⟨U, hUo, hUq, hUc⟩ := Cardinals.exists_sInter_eq_singleton_mk_eq_localPseudocharacter
    (CountableModification.of q : T)
  have hUcount : U.Countable := le_aleph0_iff_set_countable.1 (hUc.le.trans hle)
  have hcover : {a : LadderPoints.Stage | y a ≠ q} ⊆
      ⋃ V ∈ U, {a : LadderPoints.Stage | CountableModification.of (y a) ∉ V} := by
    intro a ha
    have h1 : CountableModification.of (y a) ∉ ⋂₀ U := by
      rw [hUq]
      exact fun h ↦ ha (CountableModification.of.injective h)
    obtain ⟨V, hV, h2⟩ := by simpa only [mem_sInter, not_forall] using h1
    exact mem_biUnion hV h2
  have hbig : ¬ {a : LadderPoints.Stage | y a ≠ q}.Countable := by
    intro hc
    have h1 : {a : LadderPoints.Stage | y a = q}.Countable :=
      Set.Subsingleton.countable fun a ha b hb ↦ hyi (ha.trans hb.symm)
    obtain ⟨b, hb⟩ := exists_bound_of_countable (hc.union h1)
    exact lt_irrefl b (hb (by
      by_cases h : y b = q
      · exact Or.inr h
      · exact Or.inl h))
  obtain ⟨V, hV, hunc⟩ : ∃ V ∈ U,
      ¬ {a : LadderPoints.Stage | CountableModification.of (y a) ∉ V}.Countable := by
    by_contra hc
    push Not at hc
    exact hbig ((hUcount.biUnion hc).mono hcover)
  obtain ⟨d, hd⟩ := L.guesses _ hunc
  have hclosed : IsClosed (Vᶜ : Set T) := (hUo V hV).isClosed_compl
  have h1 := CountableModification.isClosed_iff.1 hclosed
    (range fun n ↦ y ((L.ladder d).point n)) (countable_range _)
    (range_subset_iff.2 fun n ↦ hd (mem_range_self n))
  have h2 : q ∈ closure (range fun n ↦ y ((L.ladder d).point n)) := by
    rw [closure_subtype, ← range_comp]
    exact hpl d
  have h3 : CountableModification.of q ∈ ⋂₀ U := hUq ▸ mem_singleton _
  exact h1 h2 (h3 V hV)

/-- The diamond principle holds in some countable transitive model of ZFC. -/
@[expose] noncomputable def hypothesisConsistent : Forcing.ConsistentWithZFC Diamond :=
  Forcing.diamondIndependentOfZFC.toConsistentWithZFC

end TopologyByExample.OpenProblems.Resolved.NovakPseudocharacter
