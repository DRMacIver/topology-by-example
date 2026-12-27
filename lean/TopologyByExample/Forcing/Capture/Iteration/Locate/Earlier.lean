/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Capture.Frame.Events.Global
public import TopologyByExample.Forcing.Capture.Frame.Start.Fixed
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Regular values over an extension with no new countable sequences

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel

open CaptureEvents CaptureStart CaptureTraces

variable {M N : CTM.{u}} {G : Set ZFSet.{u}}
  {T A B D E F K p q r x t u i s f : ZFSet.{u}}

variable {P : ForcingPoset M.carrier}

/-- Openness persists over the larger model. -/
theorem lifted (h : M.carrier ⊆ N.carrier) (he : Code P T E) :
    Code (P.lift h) T E :=
  ⟨h he.mem, he.sub, he.down⟩

/-- Any new open set of conditions agrees with an old one on generics.
Take the downward closure of a countable maximal antichain. -/
theorem old_region (h : FixedCounts M.carrier N.carrier)
    (hc : HasCCC N.carrier (P.lift h.sub)) (hd : Region (P.lift h.sub) D) :
    ∃ A, Region P A ∧ ∀ G, IsGeneric (P.lift h.sub) G →
      ((∃ p ∈ G, p ∈ D) ↔ ∃ p ∈ G, p ∈ A) := by
  let Q := P.lift h.sub
  obtain ⟨B, hb, hs, hm⟩ := exists_max_antichain_in_subset Q hd.mem hd.sub
  obtain ⟨hb', ha⟩ := (mem_antichainsIn Q).mp hb
  have hv := h.old _ P.P_mem _ hb' ha.1 (hc _ hb' ha)
  let A := ZFSet.sep (fun p ↦ ∃ q ∈ B, P.Le p q) P.P
  have hv' : A ∈ M.carrier := sep_mem_of_definable (by zfdef [definable_le P]) P.P_mem
  have hA : Region P A := by
    refine ⟨hv', ZFSet.sep_subset, fun _ _ hl hp ↦ ?_⟩
    obtain ⟨-, q, hq, h⟩ := ZFSet.mem_sep.mp hp
    exact ZFSet.mem_sep.mpr ⟨hl.mem_left, _, hq, hl.trans h⟩
  refine ⟨A, hA, fun G hg ↦ ⟨?_, ?_⟩⟩
  · rintro ⟨p, hp, hd'⟩
    have hnv := h.sub hv'
    have he : Definable1 N.carrier fun p ↦ p ∈ A := by zfdef
    obtain ⟨r, hr, hr', -⟩ := hg.meets_definable_denseBelow hp he (by
      intro q hq hl
      obtain ⟨s, hs, r, hr, h₁, h₂⟩ := hm q (hd.down hl hd')
      exact ⟨_, hr, h₁, ZFSet.mem_sep.mpr ⟨hr, _, hs, h₂⟩⟩)
    exact ⟨_, hr, hr'⟩
  rintro ⟨p, hp, hh⟩
  obtain ⟨-, q, hq, hl⟩ := ZFSet.mem_sep.mp hh
  exact ⟨p, hp, hd.down hl (hs hq)⟩

variable (h : FixedCounts M.carrier N.carrier)
variable (hb : Basis M.carrier T K) (B₀ : Family P T K B)

/-- Equivalent codes on the larger model may be compared using its generics. -/
theorem same_happens {Q : ForcingPoset N.carrier} (ht : T ∈ N.carrier)
    (he : Code Q T E) (hf : Code Q T F) :
    Same Q T E F Q.one ↔
      ∀ G, IsGeneric Q G → ∀ t ∈ T, Happens E G t ↔ Happens F G t := by
  rw [same_iff ht he hf]
  constructor
  · intro hh G hg t _
    rw [← he.eval_iff, ← hf.eval_iff, hh _ hg]
  intro hh G hg
  ext t
  rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right (hh _ hg _)

include h hb B₀ in
/-- A countable union of events with old representatives has an old representative. -/
theorem old_join (hd : D ∈ N.carrier) (hc : IsCountableIn N.carrier D)
    (he : ∀ E ∈ D, Named (P.lift h.sub) T K E)
    (ih : ∀ E ∈ D, ∃ F ∈ B, Same (P.lift h.sub) T E F P.one) :
    ∃ F ∈ B, Same (P.lift h.sub) T (ZFSet.sUnion D) F P.one := by
  have ht := h.sub hb.domain
  have hp := h.sub P.one_mem
  have hh : Definable2 N.carrier fun E F ↦ Same (P.lift h.sub) T E F P.one := by
    zfdef [def_same (P.lift h.sub) ht]
  obtain ⟨f, hf, hff, hh⟩ := exists_selector_of_definable hd (h.sub B₀.mem) hh ih
  have hs : ran f ⊆ B := by
    intro x hx
    obtain ⟨i, hi, rfl⟩ := (CohenSymmetry.range_iff hff).mp hx
    exact apply_mem_codomain hff hi
  have hr := isCountableIn_ran hd hc hf hff
  have hm := h.old _ B₀.mem _ (ran_mem hf) hs hr
  have hF := B₀.join hb hm hs (h.down hm hr)
  refine ⟨_, hF, (same_happens ht (Code.union hd fun _ h ↦ (he _ h).toCode)
    (lifted h.sub (B₀.code hb hF))).mpr ?_⟩
  intro G hg t ht'
  have hiff E (hE : E ∈ D) := (same_happens ht (he _ hE).toCode
    (lifted h.sub (B₀.code hb (apply_mem_codomain hff hE)))).mp (hh _ hE) _ hg _ ht'
  rw [happens_union, happens_union]
  constructor
  · rintro ⟨E, hE, ha⟩
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff hE⟩, (hiff _ hE).mp ha⟩
  rintro ⟨F, hF, ha⟩
  obtain ⟨E, hE, rfl⟩ := (CohenSymmetry.range_iff hff).mp hF
  exact ⟨_, hE, (hiff _ hE).mpr ha⟩

end TopologyByExample.Forcing.CaptureLocate
