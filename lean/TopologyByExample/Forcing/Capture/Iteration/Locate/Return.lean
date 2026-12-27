/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Events.Induction
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Earlier

/-!
# Returning Borel names to the smaller model

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLocate

open TransitiveModel

open CaptureEvents CaptureStart CapturePatterns CaptureTraces
open CaptureVertices (def_app app_mem graph countable_range)

variable {M N : CTM.{u}} {G H J : Set ZFSet.{u}}
  {X T A B D E F K L Y p q r x y z t u w a b c i j k n m s f g ξ η α β δ d e U : ZFSet.{u}}

variable {P : ForcingPoset M.carrier}

/-- Every name for a Borel test over an old order which stays ccc has
an old representative, provided the two models agree on countable sets. -/
theorem old_named (h : FixedCounts M.carrier N.carrier)
    (hc : HasCCC N.carrier (P.lift h.sub)) (hb : Basis M.carrier T K)
    (he : Named (P.lift h.sub) T K E) :
    ∃ F, Named P T K F ∧ Same P T E F P.one := by
  obtain ⟨B, B₀⟩ := family P hb
  let Q := P.lift h.sub
  have ht := h.sub hb.domain
  have good (F) (hf : F ∈ B) := lifted (N := N) h.sub (B₀.code hb hf)
  suffices ∃ F ∈ B, Same Q T E F P.one by
    obtain ⟨F, hf, hh⟩ := this
    exact ⟨F, B₀.named hb hf, hh⟩
  refine he.induction hc (hb.mono h.sub) ?_ ?_ ?_ (fun _ hd ↦ old_join h hb B₀ hd) ?_
  · intro A ha
    have hf := B₀.start hb ha
    exact ⟨_, hf, (same_happens ht (good _ hf) (good _ hf)).mpr fun _ _ _ _ ↦ Iff.rfl⟩
  · rintro D hd E he ⟨F, hf, hh⟩
    obtain ⟨A, ha, eq⟩ := old_region h hc hd
    have ha' : Region Q A := ⟨h.sub ha.mem, ha.sub, ha.down⟩
    have hg := B₀.masking hb ha hf
    refine ⟨_, hg, (same_happens ht (mask_code ht hd he.toCode) (good _ hg)).mpr ?_⟩
    intro G hG t ht'
    rw [happens_mask hG.toIsFilter hd he.toCode, happens_mask hG.toIsFilter ha' (good _ hf)]
    exact and_congr (eq _ hG) ((same_happens ht he.toCode (good _ hf)).mp hh _ hG _ ht')
  · rintro E he ⟨F, hf, hh⟩
    have hg := B₀.inverse hb hf
    refine ⟨_, hg, (same_happens ht (opposite_code Q ht he.mem) (good _ hg)).mpr ?_⟩
    intro G hG t ht'
    change _ ↔ Happens (opposite Q T F) G t
    rw [happens_opposite ht he.toCode hG ht', happens_opposite ht (good _ hf) hG ht']
    exact not_congr ((same_happens ht he.toCode (good _ hf)).mp hh _ hG _ ht')
  rintro F hf hEF ⟨D, hd, hFD⟩
  refine ⟨_, hd, (same_happens ht he.toCode (good _ hd)).mpr ?_⟩
  intro G hg t ht'
  exact ((same_happens ht he.toCode hf.toCode).mp hEF _ hg _ ht').trans
    ((same_happens ht hf.toCode (good _ hd)).mp hFD _ hg _ ht')

end TopologyByExample.Forcing.CaptureLocate
