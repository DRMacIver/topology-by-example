/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.FillingSteps
public import TopologyByExample.Forcing.MixedIteration.Reserve
import TopologyByExample.Forcing.MixedIteration.Output

/-!
# Reserving stages for the filling axiom

At each reserved stage use the listed name if the resulting
two-step iteration is filling. Otherwise use the full relation.
This gives a filling iteration returning to each eligible name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel Filling

variable {M : CTM.{u}} {p : Plan M.carrier} {b : Book M} {f : ZFSet.{u}}

private theorem stages (h : Runs p b) (hf : f ∈ M.carrier) (hfi : IsFunction f)
    (hfill : Fills M.carrier (aleph1In M.carrier) f)
    (hs : ∀ d ∈ aleph2In M.carrier, d ∈ p.free → FillsRel M.carrier (aleph1In M.carrier) f
      (fsDomain M.carrier d) (fsIterLe M.carrier b.f d) →
      StageFills M.carrier f d (fsIterLe M.carrier b.f d) (apply b.f d)) :
    ∀ a, b.Index a → FillsRel M.carrier (aleph1In M.carrier) f
      (fsDomain M.carrier a) (fsIterLe M.carrier b.f a) := by
  intro a
  induction a using ZFSet.inductionOn with
  | _ a ih =>
    intro ha
    by_cases h0 : a = ∅
    · subst a
      exact fillsRel_zero b.mem b.func ha hfill
    by_cases hl : ∀ d ∈ a, insert d d ∈ a
    · exact fillsRel_limit b.mem b.func hfi ha h0 hl fun d hd ↦ ih d hd (b.index_of_mem ha hd)
    push Not at hl
    obtain ⟨d, hd, hn⟩ := hl
    have hd' := b.index_subset ha hd
    have hi := ih d hd (b.index_lt hd')
    have he := eq_succ_of_notMem (b.index_ordinal ha) hd hn
    subst a
    refine fillsRel_succ hd' hi fun _ ↦ ?_
    by_cases hr : d ∈ p.free
    · exact hs d hd' hr hi
    exact h.stage_fills hd' hr hf hi

/-- A neighbourhood iteration whose free stages visit the names for filling posets. -/
theorem Plan.exists_filling (p : Plan M.carrier) (hf : f ∈ M.carrier)
    (hfi : IsFunction f) (hfill : Fills M.carrier (aleph1In M.carrier) f) :
    ∃ b : Book M, Runs p b ∧
      (∀ a, b.Index a → FillsRel M.carrier (aleph1In M.carrier) f
        (fsDomain M.carrier a) (fsIterLe M.carrier b.f a)) ∧
      ∀ F ∈ fsNicePreorders M.carrier, ∀ a ∈ aleph2In M.carrier,
        (∀ d ∈ aleph2In M.carrier, a ∈ d →
          StageFills M.carrier f d (fsIterLe M.carrier b.f d) F) →
        ∃ d ∈ aleph2In M.carrier, a ∈ d ∧ apply b.f d = F := by
  let U : Book.Rule M := fun b _ F d _ ↦ StageFills M.carrier f d (fsIterLe M.carrier b.f d) F
  have hu : Book.IsRule U :=
    ⟨fun _ d l F ↦ d ∈ aleph2In M.carrier ∧ F ∈ fsNicePreorders M.carrier ∧
        StageFills M.carrier f d l F,
      (definable_stageFills hf).reindex (fun i ↦ i + 1),
      fun _ _ _ _ hF _ hd ↦ (and_iff_right hd).trans (and_iff_right hF)⟩
  have hw : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hr := Book.followable_constant (M := M) (prod_mem hw hw) (fun _ h ↦ h)
  obtain ⟨b, h, ha⟩ := p.exists_run (hr.keep hu)
  refine ⟨b, h, stages h hf hfi hfill ?_, ?_⟩
  · intro d hd hfree hi
    rcases ha d hd hfree with ⟨hu, he⟩ | ⟨-, hl⟩
    · rw [he]
      exact hu
    refine stageFills_of_fillsRel b.mem b.func hd fun K hk ↦ ?_
    have he := hl K hk
    change FillsRel _ _ _ _ (b.listed (b.index_lt hd) (apply b.f d) K)
    rw [he]
    have hw' := subset_genericExtension _ hk.one_mem hw
    exact fillsRel_full hw' hw' (omega_subset_aleph1In ZFSet.omega_zero)
      (fills_of_fillsRel M (b.poset (b.index_lt hd)) hw hf hi hk)
  intro F hF a ha' hh
  obtain ⟨d, hd, had, hfree, he⟩ := p.reserve F hF a ha'
  refine ⟨d, hd, had, ?_⟩
  rcases ha d hd hfree with ⟨-, he'⟩ | ⟨hn, -⟩
  · exact he'.trans he
  exact (hn (show StageFills M.carrier f d (fsIterLe M.carrier b.f d) (apply p.raw d)
    from he.symm ▸ hh _ hd had)).elim

end TopologyByExample.Forcing.DowCompacta
