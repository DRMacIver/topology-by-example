/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeHechler.Early
public import TopologyByExample.Forcing.FreeHechler.Tests
public import TopologyByExample.Forcing.CoherentNormality.Prediction
import TopologyByExample.Forcing.Unpredictable.Principle
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Unpredictability in the free set and Hechler iteration

Given a stationary set and an answer relation, place the test bits after an initial
segment determining both. At a suitable cut in the stationary set, the two generics agree
on all earlier values of the predictor. They therefore give the same prediction, although
they disagree on the bit at the cut.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel CoherentNormality ForcingPoset

variable {M : CTM.{u}} {B : Book M} {A : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The same mixed iteration forces the unpredictability principle. -/
theorem HasPresentations.unpredictability (h : B.HasPresentations A)
    (good : ∀ β ∈ aleph2In M.carrier, B.Good β) (hg : IsGeneric (B.poset B.index_top) G) :
    UnpredictabilityPrincipleIn (M.extend _ hg).carrier := by
  let P := B.poset B.index_top
  let W := aleph1In M.carrier
  intro E hE hs hst Q hQ
  rw [B.aleph1_stage _ hg] at hs hst ⊢
  obtain ⟨γ, hγ, σ, τ, hrel, hval⟩ := early_relation hg hE hs hQ
  obtain ⟨T, hT, tests⟩ := h.tests good hg hγ
  refine ⟨_, T.eval_mem hg, hT, fun r hr hrf f hf hff ↦ ?_⟩
  refine Unpredictable.failsBelow_congr hrel hrf ?_
  obtain ⟨ρ, rfl⟩ := (Name.mem_extension_iff hg).mp hr
  obtain ⟨ν, rfl⟩ := (Name.mem_extension_iff hg).mp hf
  by_contra hno
  have hforce := P.cone_of_bounded
    [ρ, ν, τ, σ, T, P.checkName aleph1In_mem, P.checkName omega_mem]
    ((PureDelta0.isFunc 5 5 0).and ((PureDelta0.isFunc 5 5 1).and
      (failsBelow_def 5 6 2 3 4 0 1).not)) hg
  simp only [forcing_simps, (hval _ hg rfl).2] at hforce
  obtain ⟨c, hc, hforce⟩ := hforce ⟨hrf, hff, hno⟩
  obtain ⟨z, hz, hzf, hpair⟩ := tests c hc [ρ, ν]
  obtain ⟨d, hd, hde, hcl⟩ := hst z hz hzf
  obtain ⟨L, R, hl, hr, hcl', hcr, el, er, same, -, flip⟩ :=
    hpair d hd hcl d hd (ZFSet.mem_irrefl _) c hc (P.le_refl _ (hg.subset hc))
  have left := hforce L hl hcl'
  have right := hforce R hr hcr
  rw [(hval _ hl el).2, (hval _ hl el).1] at left
  rw [(hval _ hr er).2, (hval _ hr er).1] at right
  have hρ := same ρ (.head _) (isFunction_of_isFunc left.1) (isFunction_of_isFunc right.1)
  have hν := same ν (.tail _ (.head _)) (isFunction_of_isFunc left.2.1)
    (isFunction_of_isFunc right.2.1)
  have cl : ClosedUnder W (ν.eval hl) d := ⟨hcl.1, fun a ha i hi ↦ (hν a ha i hi).2⟩
  have cr : ClosedUnder W (ν.eval hr) d := ⟨hcl.1,
    fun a ha i hi hp ↦ (hν a ha i hi).2 ((hν a ha i hi).1.mpr hp)⟩
  exact flip (mem_iff_of_predictions (fun hp ↦ left.2.2 ⟨d, hd, hde, cl, hp⟩)
    (fun hp ↦ right.2.2 ⟨d, hd, hde, cr, hp⟩) (fun a ha i hi ↦ (hρ a ha i hi).1)
    (fun _ _ _ _ _ _ _ ↦ Iff.rfl))

end TopologyByExample.Forcing.Book
