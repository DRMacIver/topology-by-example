/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Reflection
public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Scenes

/-!
# Honouring a reservation in another realization

The table serving the actual pattern generic occurs among the
duties of the reference series. Each of its offers is possible
in the reference realization. A reservation accepted there gives
the actual witness by uniqueness of the entry and invariance of
clearance.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureMarks

open TransitiveModel PPointLimit TreePoset
open NoNewReals (Base Suits MeetsDense Agree names mem_names Ev EvR evR_iff pureDelta0_evR)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C D E F H I K L N Q R T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

namespace Scope.Reference

variable {S : Scope P C θ θ' K N g} {hg' : Suits P K N g G'} {hg : Suits P K N g G}
  (h : S.Reference hg' X Q)

include h

/-- Every acquired promise has a free witness for each actual pattern generic. -/
theorem honor (hR : S.Scene hg X R) (hj : IsGeneric (S.pat hg) J)
    (hζ : ζ ∈ names P K) (hZ : Promise (S.pat hg) (S.labels hg) (val G ζ))
    (hτ : τ ∈ X) (hz : Holds (val G τ) (val G ζ)) :
    ∃ s, ZFSet.pair (Model.height M.carrier K) s ∈
      CaptureEvents.eval (space (world hg)) (val G ζ) J ∧ Free s (marks R) := by
  obtain ⟨H, hH, hf, he⟩ := S.table hg (h.names_sub hτ) (h.conditions hg hτ) hj
  obtain ⟨p, hp, hf', hh⟩ := h.reserved H hH ζ hζ _ ((h.spec _).mp hτ).2
  have eligible (σ) (hσ : σ ∈ names P K) (heσ : val G' σ = p) :
      val G σ ∈ (S.order hg).P ∧ Holds (val G σ) (val G ζ) := by
    have hh := (S.further_iff hg' hg hσ (h.names_sub hτ)).mp
      (show Further (val G' σ) (val G' τ) by rw [heσ]; exact hf')
    exact ⟨h.conditions hg ((h.spec _).mpr ⟨hσ, heσ.symm ▸ hp⟩), hz.further hh⟩
  have possible : ∃ s ∈ b3FinSubsetsIn (world hg') (S.paths hg'), Request P K G' H ζ p s := by
    obtain ⟨σ, hσ, heσ⟩ := h.named hp
    have hσ' := h.names_sub hσ
    obtain ⟨hc, hz⟩ := eligible _ hσ' heσ
    obtain ⟨b, hb, hb', s, -, hev, hcl, v, -, hv⟩ := he _ hσ' _ hζ hc hz
    obtain ⟨t, ht, hev', hcl'⟩ :=
      S.guard hg hg' hσ' hc hb hev (hZ.within hv) (hZ.height hv) hcl
    exact ⟨_, ht, _, hσ', heσ, _, hb, hb', hev', heσ ▸ hcl'⟩
  obtain ⟨t, -, ⟨σ, hσ, heσ, b, hb, hb', hev, -⟩, hcl⟩ := hh possible
  obtain ⟨hc, hh⟩ := eligible _ hσ heσ
  obtain ⟨c, -, hc', s, -, hev', -, v, hv, he'⟩ := he _ hσ _ hζ hc hh
  obtain rfl := hf.2 _ _ _ hb' hc'
  refine ⟨_, hZ.toCode.eval_iff.mpr ⟨_, hv, he'⟩, hR.series.free fun r hr ↦ ?_⟩
  obtain ⟨π, hπ, rfl⟩ := (hR.spec _).mp hr
  exact S.clear hg' hg (h.names_sub hπ) (h.conditions hg' hπ) hb hev hev'
    (hcl _ ((h.spec _).mp hπ).2)

/-- Every interpretation admits the union condition. -/
theorem realize (hR : S.Scene hg X R) :
    Realized (S.pat hg) (S.labels hg) (Model.height M.carrier K) R := by
  have hs := S.inner_pool hg
  refine ⟨hR.series, hR.bound, hR.series.combine hs.family hs.height hR.bound fun Z hz ↦ ?_⟩
  obtain ⟨ζ, hζ, rfl, τ, hτ, hh⟩ := hR.acquired hz
  obtain ⟨a, F, hp, hz⟩ := hR.series.pledge hz
  have hZ := ((pack_mem hs.family).mp (hR.series.sub hp)).promise hz
  exact room_of_read hZ fun _ hj ↦ h.honor hR hj hζ hZ hτ hh

/-- A single condition below all the common names in this realization. -/
theorem lower (hg : Suits P K N g G) :
    ∃ p ∈ (S.order hg).P, ∀ σ ∈ X, (S.order hg).Le p (val G σ) := by
  obtain ⟨R, hR⟩ := h.scene hg
  have h' := h.realize hR
  exact ⟨_, h'.valid (S.sound _ hg.generic).mem,
    fun _ hσ ↦ h'.below ((hR.spec _).mpr ⟨_, hσ, rfl⟩)⟩

end Scope.Reference

end TopologyByExample.Forcing.CaptureMarks
