/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Indexed
public import TopologyByExample.Forcing.Capture.Frame.Traces.Tests
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# The Borel algebra is the interpretation of the ground codes

The two inclusions use different inductions. From codes to tests, use
ground induction and interpretation of the connectives. In the other
direction, the interpretations form a σ-algebra even for new countable
families, by countable cover and conditional selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureEvents

open TransitiveModel CaptureVertices CaptureTraces

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {T A B C D E F K p t : ZFSet.{u}}

variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

namespace Family

variable (h : Family P T K B) (hb : Basis M.carrier T K)
include h hb

/-- Every code in the family interprets as a test in the extension. -/
theorem test (hg : IsGeneric P G) (he : E ∈ B) :
    eval T E G ∈ generated (M.extend P hg).carrier T K := by
  let W := M.extend P hg
  have hmw : M.carrier ⊆ W.carrier := subset_genericExtension P hg.one_mem
  have ht := hmw hb.domain
  have hw := generated_closed ht K
  refine h.induction (Q := fun E ↦ eval T E G ∈ generated W.carrier T K) he ?_ ?_ ?_ ?_
  · intro A ha
    have e : eval T (ZFSet.prod P.P A) G = A := by
      ext t
      rw [eval, ZFSet.mem_sep, happens_const hg.toIsFilter]
      exact ⟨And.right, fun h ↦ ⟨hb.sub _ ha h, h⟩⟩
    rw [e]
    exact (hb.mono hmw).starts ha
  · intro D hd F hf ih
    by_cases hm : ∃ p ∈ G, p ∈ D
    · have e : eval T (mask D T F) G = eval T F G := by
        ext t
        rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep, happens_mask hg.toIsFilter hd (h.code hb hf),
          and_iff_right hm]
      exact e.symm ▸ ih
    have e : eval T (mask D T F) G = ∅ := by
      ext t
      rw [eval, ZFSet.mem_sep, happens_mask hg.toIsFilter hd (h.code hb hf)]
      simp [hm]
    exact e.symm ▸ hw.empty
  · intro F hf ih
    have e : eval T (opposite P T F) G = neg T (eval T F G) := by
      ext t
      rw [eval, ZFSet.mem_sep, mem_neg, (h.code hb hf).eval_iff]
      exact and_congr_right fun ht ↦ happens_opposite hb.domain (h.code hb hf) hg ht
    rw [e]
    exact hw.compl _ ih
  · intro C hc hs hcnt ih
    have hgv : genericSet P G ∈ W.carrier := genericSet_mem_genericExtension P hg.toIsFilter
    have hd : Definable2 W.carrier fun E t ↦ Happens E G t := by
      have hh : Definable2 W.carrier fun E t ↦ ∃ p ∈ genericSet P G, At E p t := by
        zfdef [def_at]
      exact hh.of_iff fun _ _ ↦ by simp only [mem_genericSet hg.subset, Happens]
    obtain ⟨e, he, hi⟩ := hcnt
    have hh := hw.indexed ht (hmw hc) ⟨_, hmw he, hi⟩ hd ih
    have e : Happens (ZFSet.sUnion C) G = fun t ↦ ∃ i ∈ C, Happens i G t :=
      funext fun _ ↦ propext happens_union
    rw [eval, e]
    exact hh

/-- Under ccc the interpretations contain the entire generated algebra. -/
theorem represent (hc : HasCCC M.carrier P) (hg : IsGeneric P G)
    (ha : A ∈ generated (M.extend P hg).carrier T K) :
    ∃ E ∈ B, eval T E G = A := by
  let W := M.extend P hg
  have hmw : M.carrier ⊆ W.carrier := subset_genericExtension P hg.one_mem
  have ht := hmw hb.domain
  have hv := hmw h.mem
  have hgv : genericSet P G ∈ W.carrier := genericSet_mem_genericExtension P hg.toIsFilter
  have hd := def_eval ht hg.toIsFilter hgv
  refine (hb.mono hmw).induction (P := fun A ↦ ∃ E ∈ B, eval T E G = A) ?_ ?_ ?_ ha
  · intro A hA
    refine ⟨_, h.start hb hA, ?_⟩
    ext t
    rw [eval, ZFSet.mem_sep, happens_const hg.toIsFilter]
    exact ⟨And.right, fun h ↦ ⟨hb.sub _ hA h, h⟩⟩
  · rintro A _ ⟨E, he, rfl⟩
    refine ⟨_, h.inverse hb he, ?_⟩
    ext t
    rw [eval, ZFSet.mem_sep, mem_neg, (h.code hb he).eval_iff]
    exact and_congr_right fun ht ↦ happens_opposite hb.domain (h.code hb he) hg ht
  · intro C hC _ hcnt ih
    obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hC hv hd fun A hA ↦ by
      obtain ⟨E, he, e⟩ := ih A hA
      exact ⟨_, he, e.symm⟩
    have hs : ran f ⊆ B := by
      intro E he
      obtain ⟨A, hA, rfl⟩ := (CohenSymmetry.range_iff hff).mp he
      exact apply_mem_codomain hff hA
    obtain ⟨E, he, heq⟩ := h.merge hb hc hg (ran_mem hf) hs (isCountableIn_ran hC hcnt hf hff)
    refine ⟨_, he, ?_⟩
    ext t
    rw [(h.code hb he).eval_iff, heq, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨F, hf, ht⟩
      obtain ⟨A, hA, rfl⟩ := (CohenSymmetry.range_iff hff).mp hf
      exact ⟨A, hA, by rw [hh _ hA, (h.code hb (hs hf)).eval_iff]; exact ht⟩
    · rintro ⟨A, hA, ht⟩
      rw [hh _ hA, (h.code hb (apply_mem_codomain hff hA)).eval_iff] at ht
      exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hA⟩, ht⟩

end Family

end TopologyByExample.Forcing.CaptureEvents
