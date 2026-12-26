/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Reserve

/-!
# A uniform trace for one marking stage

A set of names in the inner model can be fixed in the ground
model so that, in every suitable generic extension sharing the
prefix trace, their values meet all dense sets of the lifted inner
model and have a common lower bound.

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

/-- Density among a set of marking conditions. -/
def DenseAmong (C D : ZFSet.{u}) := D ⊆ C ∧ ∀ p ∈ C, ∃ q ∈ D, Further q p

/-- Density is a bounded test on a named order. -/
theorem pure_denseAmong : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ DenseAmong (ρ 0) (ρ 1) :=
  (PureDelta0.subset 1 0).and (.ball 0 (.bex 2 (pure_further 0 1)))

/-- The bounded test expresses density. -/
theorem denseAmong_iff {R : ForcingPoset V} {ha : A ∈ V} :
    DenseAmong (conditions R A) D ↔ D ⊆ (poset R ha).P ∧ (poset R ha).IsDense D := by
  refine and_congr_right fun hs ↦ ⟨fun h p hp ↦ ?_, fun h p hp ↦ ?_⟩
  · obtain ⟨q, hq, hf⟩ := h p hp
    exact ⟨_, hq, poset_le.mpr ⟨hs hq, hp, hf⟩⟩
  obtain ⟨q, hq, hf⟩ := h p hp
  exact ⟨_, hq, (poset_le.mp hf).2.2⟩

namespace Scope

variable (S : Scope P C θ θ' K N g)

include S

/-- A name of a dense set has that property in every interpretation. -/
theorem density (hg : Suits P K N g G) (hg' : Suits P K N g G')
    (hτ : τ ∈ names P K) (hs : val G τ ⊆ (S.order hg).P)
    (hd : (S.order hg).IsDense (val G τ)) :
    val G' τ ⊆ (S.order hg').P ∧ (S.order hg').IsDense (val G' τ) := by
  have hc := mem_names.mpr ⟨S.inner.name_mem, S.name⟩
  have h : DenseAmong (val G C) (val G τ) ↔ DenseAmong (val G' C) (val G' τ) :=
    S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets) pure_denseAmong
      [C, τ] (by simp [hc, hτ])
  rw [S.val_eq _ hg.generic, S.val_eq _ hg'.generic] at h
  exact denseAmong_iff.mp (h.mp (denseAmong_iff.mpr ⟨hs, hd⟩))

omit S in
/-- The common names meet every dense set in each realization. -/
theorem Reference.meets {S : Scope P C θ θ' K N g} {hg' : Suits P K N g G'}
    (h : S.Reference hg' X Q) (hg : Suits P K N g G) (hD : D ∈ genericSubmodel P K G)
    (hs : D ⊆ (S.order hg).P) (hd : (S.order hg).IsDense D) :
    ∃ σ ∈ X, val G σ ∈ D := by
  obtain ⟨τ, hτ, rfl⟩ := represented hg hD
  obtain ⟨hs', hd'⟩ := S.density hg hg' hτ hs hd
  obtain ⟨q, hq, -, hq'⟩ := h.full _ (value hg' hτ) hs' hd'
  obtain ⟨σ, hσ, rfl⟩ := h.named hq'
  have hh : val G σ ∈ val G τ ↔ val G' σ ∈ val G' τ :=
    S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets) (PureDelta0.mem 0 1)
      [σ, τ] (by simp [h.names_sub hσ, hτ])
  exact ⟨_, hσ, hh.mpr hq⟩

/-- A common set of names, full and bounded in each realization. -/
theorem common (hg' : Suits P K N g G') (hσ : σ ∈ names P K)
    (hp : val G' σ ∈ (S.order hg').P) :
    ∃ X ∈ M.carrier, X ⊆ names P K ∧ σ ∈ X ∧
      (∀ G (hg : Suits P K N g G), ∀ x ∈ X, val G x ∈ (S.order hg).P) ∧
      (∀ G (hg : Suits P K N g G), ∀ D ∈ genericSubmodel P K G,
        D ⊆ (S.order hg).P → (S.order hg).IsDense D → ∃ x ∈ X, val G x ∈ D) ∧
      ∀ G (hg : Suits P K N g G), ∃ r ∈ (S.order hg).P,
        ∀ x ∈ X, (S.order hg).Le r (val G x) := by
  obtain ⟨X, Q, h, hσ⟩ := S.reference hg' hσ hp
  exact ⟨_, h.names_mem, h.names_sub, hσ, fun _ hg _ hx ↦ h.conditions hg hx,
    fun _ hg _ hd ↦ h.meets hg hd, fun _ hg ↦ h.lower hg⟩

end Scope

end TopologyByExample.Forcing.CaptureMarks
