/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Reference

/-!
# Realizing the names in a second extension

Each interpretation of the common names is again a directed
series in the corresponding lifted model. Every promise carried
by some member of the series is represented in the reference
realization by its name.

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

namespace Scope

variable {S : Scope P C θ θ' K N g} {hg' : Suits P K N g G'}

/-- The series interpreted in another extension. -/
structure Scene (S : Scope P C θ θ' K N g) (hg : Suits P K N g G) (X R : ZFSet.{u}) : Prop where
  series : Series (S.pat hg) (S.labels hg) R
  sub : R ⊆ genericSubmodel P K G
  spec : ∀ p, p ∈ R ↔ ∃ σ ∈ X, val G σ = p

namespace Reference

variable (h : S.Reference hg' X Q)
include h

/-- The common names belong to the inner model. -/
theorem names_sub : X ⊆ names P K := fun _ hx ↦ ((h.spec _).mp hx).1

/-- Each reference condition is named. -/
theorem named (hp : p ∈ Q) : ∃ σ ∈ X, val G' σ = p := by
  obtain ⟨σ, hσ, rfl⟩ := represented hg' (h.sub hp)
  exact ⟨_, (h.spec _).mpr ⟨hσ, hp⟩, rfl⟩

/-- The common set of names is interpreted as conditions in every realization. -/
theorem conditions (hg : Suits P K N g G) (hσ : σ ∈ X) : val G σ ∈ (S.order hg).P :=
  (S.condition_iff hg' hg (h.names_sub hσ)).mp (h.series.sub ((h.spec _).mp hσ).2)

/-- The interpreted conditions form a series. -/
theorem scene (hg : Suits P K N g G) : ∃ R, S.Scene hg X R := by
  obtain ⟨e, hen, he⟩ := S.evaluation hg
  let R := ZFSet.sep (fun p ↦ ∃ σ ∈ X, ZFSet.pair σ p ∈ e) (genericSubmodel P K G)
  have hk := S.model hg
  have hr : R ∈ world hg := by
    have hx := (S.quiet _ hg.generic).sub h.names_mem
    have hev := (S.larger hg).trans hen
    refine sep_mem_of_definable ?_ hk.elem.1
    zfdef
  have spec (p) : p ∈ R ↔ ∃ σ ∈ X, val G σ = p := by
    rw [ZFSet.mem_sep]
    refine ⟨fun ⟨_, σ, hσ, hh⟩ ↦ ⟨_, hσ, (he.pair.mp hh).2⟩, ?_⟩
    rintro ⟨σ, hσ, rfl⟩
    exact ⟨value hg (h.names_sub hσ), _, hσ, he.pair.mpr ⟨h.names_sub hσ, rfl⟩⟩
  refine ⟨R, ⟨⟨hr, isCountableIn_of_subset hr hk.elem.1 ZFSet.sep_subset hk.elem.2.1,
    ?_, ?_⟩, ZFSet.sep_subset, spec⟩⟩
  · intro p hp
    obtain ⟨σ, hσ, rfl⟩ := (spec p).mp hp
    exact h.conditions hg hσ
  intro p hp q hq
  obtain ⟨σ, hσ, rfl⟩ := (spec p).mp hp
  obtain ⟨τ, hτ, rfl⟩ := (spec q).mp hq
  obtain ⟨r, hr, h₁, h₂⟩ := h.series.directed _ ((h.spec _).mp hσ).2 _ ((h.spec _).mp hτ).2
  obtain ⟨π, hπ, rfl⟩ := h.named hr
  exact ⟨_, (spec _).mpr ⟨_, hπ, rfl⟩,
    (S.further_iff hg' hg (h.names_sub hπ) (h.names_sub hσ)).mp h₁,
    (S.further_iff hg' hg (h.names_sub hπ) (h.names_sub hτ)).mp h₂⟩

end Reference

namespace Scene

variable {hg : Suits P K N g G} (hR : S.Scene hg X R)
include hR

/-- Each interpreted condition lies in the pool at the critical height. -/
theorem pool_sub : R ⊆ S.poolSet hg :=
  fun _ hp ↦ ZFSet.mem_inter.mpr ⟨hR.series.sub hp, hR.sub hp⟩

/-- The entire series is bounded by the common height. -/
theorem bound : Bound (marks R) (Model.height M.carrier K) := by
  intro c hc
  obtain ⟨a, F, hp, hh⟩ := hR.series.mark hc
  exact ((S.inner_pool hg).room (hR.pool_sub hp)).1 _ hh

/-- Each promise in the series has both a name and a holder whose name is chosen. -/
theorem acquired (hz : Z ∈ pledges R) :
    ∃ ζ ∈ names P K, val G ζ = Z ∧ ∃ σ ∈ X, Holds (val G σ) Z := by
  obtain ⟨a, F, hp, hZ⟩ := hR.series.pledge hz
  obtain ⟨ζ, hζ, he⟩ := represented hg ((S.inner_pool hg).known (hR.pool_sub hp) hZ)
  obtain ⟨σ, hσ, hh⟩ := (hR.spec _).mp hp
  exact ⟨_, hζ, he.symm, _, hσ, hh.symm ▸ holds_pack.mpr hZ⟩

end Scene

end Scope

end TopologyByExample.Forcing.CaptureMarks
