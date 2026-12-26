/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Pictures.Ground

/-!
# Invariance of the inner order

Two generic realizations of the same trace agree on bounded tests
of values of inner names. This determines membership in the marking
forcing, the ordering and the labels of trees. For an individual
mark the sequence belongs to the ground model and can be named by
its check name.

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

/-- The tag of a condition designates the tree as a target. -/
def Designates (p T : ZFSet.{u}) :=
  ∃ z u, p = ZFSet.pair z u ∧ ∃ x y, z = ZFSet.pair x y ∧
    ∃ A F, y = ZFSet.pair A F ∧ T ∈ A

/-- A particular node is marked. -/
def Marked (p T x : ZFSet.{u}) :=
  ∃ z u, p = ZFSet.pair z u ∧ ∃ a F, u = ZFSet.pair a F ∧ ZFSet.pair T x ∈ a

/-- The label test on packed conditions. -/
theorem designates_pack {R : ForcingPoset V} :
    Designates (pack R A a F) T ↔ T ∈ A := by
  refine ⟨fun ⟨_, _, h, _, _, h', _, _, h'', hh⟩ ↦ ?_,
    fun h ↦ ⟨_, _, rfl, _, _, rfl, _, _, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h''
  exact hh

/-- The mark test on packed conditions. -/
theorem marked_pack {R : ForcingPoset V} :
    Marked (pack R A a F) T x ↔ ZFSet.pair T x ∈ a := by
  refine ⟨fun ⟨_, _, h, _, _, h', hh⟩ ↦ ?_, fun h ↦ ⟨_, _, rfl, _, _, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h'
  exact hh

namespace Scope

variable (S : Scope P C θ θ' K N g) (hg : Suits P K N g G) (hg' : Suits P K N g G')
include S hg hg'

/-- A name represents a condition independently of the realization. -/
theorem condition_iff (hσ : σ ∈ names P K) :
    val G σ ∈ conditions (S.pat hg) (S.labels hg) ↔
    val G' σ ∈ conditions (S.pat hg') (S.labels hg') := by
  have hc := mem_names.mpr ⟨S.inner.name_mem, S.name⟩
  have he := S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets)
    (PureDelta0.mem 0 1) [σ, C] (by simp [hσ, hc])
  rw [← S.val_eq G hg.generic, ← S.val_eq G' hg'.generic]
  exact he

/-- The extension relation is independent of the picture. -/
theorem further_iff (hσ : σ ∈ names P K) (hτ : τ ∈ names P K) :
    Further (val G σ) (val G τ) ↔ Further (val G' σ) (val G' τ) :=
  S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets)
    (pure_further 0 1) [σ, τ] (by simp [hσ, hτ])

/-- Acquisition of a promise is independent of the picture. -/
theorem holds_iff (hσ : σ ∈ names P K) (hζ : ζ ∈ names P K) :
    Holds (val G σ) (val G ζ) ↔ Holds (val G' σ) (val G' ζ) :=
  S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets)
    (pure_holds 0 1) [σ, ζ] (by simp [hσ, hζ])

/-- Target membership agrees in the two pictures. -/
theorem target_iff (hσ : σ ∈ names P K)
    (hp : val G σ ∈ conditions (S.pat hg) (S.labels hg)) (hτ : τ ∈ names P K) :
    val G τ ∈ S.labels hg ↔ val G' τ ∈ S.labels hg' := by
  have hd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Designates (ρ 0) (ρ 1) :=
    (PureDelta0.bex_pair 0 (.bex_pair 1 (.bex_pair 0 (PureDelta0.mem 7 1)))).of_iff
      fun _ ↦ Iff.rfl
  have he : Designates (val G σ) (val G τ) ↔ Designates (val G' σ) (val G' τ) :=
    S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets) hd [σ, τ]
      (by simp [hσ, hτ])
  obtain ⟨a, F, hf⟩ := unpack ((S.condition_iff hg hg' hσ).mp hp)
  obtain ⟨b, E, hb⟩ := unpack hp
  rwa [hb, hf, designates_pack, designates_pack] at he

/-- Membership of an old sequence in a named tree transfers. -/
theorem tree_iff (hτ : τ ∈ names P K) (hx : x ∈ K) : x ∈ val G τ ↔ x ∈ val G' τ := by
  have he : val G (check P.one x) ∈ val G τ ↔ val G' (check P.one x) ∈ val G' τ :=
    S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets)
      (PureDelta0.mem 0 1) [check P.one x, τ] (by simp [S.inner.check_mem hx, hτ])
  rwa [val_check hg.generic.one_mem, val_check hg'.generic.one_mem] at he

/-- Membership of an old sequence in the marked part transfers. -/
theorem marked_iff (hσ : σ ∈ names P K) (hτ : τ ∈ names P K) (hx : x ∈ K) :
    Marked (val G σ) (val G τ) x ↔ Marked (val G' σ) (val G' τ) x := by
  have hd : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Marked (ρ 0) (ρ 1) (ρ 2) :=
    (PureDelta0.bex_pair 0 (.bex_pair 0 (PureDelta0.pair_mem 5 6 1))).of_iff fun _ ↦ Iff.rfl
  have he : Marked (val G σ) (val G τ) (val G (check P.one x)) ↔
      Marked (val G' σ) (val G' τ) (val G' (check P.one x)) :=
    S.inner.transfer hg.generic hg'.generic (hg.agree hg' S.meets)
      hd [σ, τ, check P.one x] (by simp [S.inner.check_mem hx, hσ, hτ])
  rwa [val_check hg.generic.one_mem, val_check hg'.generic.one_mem] at he

end Scope

end TopologyByExample.Forcing.CaptureMarks
