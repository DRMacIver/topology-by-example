/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Uniform.Bounded

/-!
# Choosing a trace in the next model

A model containing the two orders and the trace parameters can
choose a uniformly extending trace. Its set of lower bounds is
then available in that model too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureNoNew

open TransitiveModel PPointLimit TreePoset
open CaptureCuts CaptureThreads CaptureMixed

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {M : CTM.{u}} {P Q R : ForcingPoset V}
  {A B C D E F H I K L N T U X Y Z : ZFSet.{u}}
  {a b c d e f g i j k l m n p q r s t u v w x y z α β γ δ η θ θ' ξ τ σ ζ π : ZFSet.{u}}
  {G G' J : Set ZFSet.{u}}

/-- An elementary model equipped with two forcing orders. -/
structure Equipped (P Q : ForcingPoset V) (θ N : ZFSet.{u}) : Prop where
  model : Model V θ N
  first : P.P ∈ N
  le : P.le ∈ N
  last : Q.P ∈ N
  relation : Q.le ∈ N

namespace Equipped

variable (h : Equipped P Q θ N)
include h

/-- Choose a successful trace inside the larger model. -/
theorem reflect (hk : K ∈ N) (ht : T ∈ N) (hg : g ∈ N) (hp : p ∈ N)
    (hpow : powersetIn V K ∈ N) (hh : ∃ f, Extends P Q K T g p f) :
    ∃ f ∈ N, Extends P Q K T g p f := by
  obtain ⟨f, hf⟩ := hh
  have hfk : f ∈ powersetIn V K := (mem_powersetIn (h.model.trans hk)).mpr
    ⟨hf.mem, fun _ h ↦ (hf.trace.sub _ h).2⟩
  let R y := Trace Q K y ∧ p ∈ y ∧ Projects P Q T g y
  obtain ⟨f', hf', -, h₁, h₂, h₃⟩ := h.model.witness hpow (P := R)
    ((pure_valid 3 4 5 0).and ((PureDelta0.mem 8 0).and (pure_extensible 1 2 3 4 6 7 0)))
    [P.P, P.le, Q.P, Q.le, K, T, g, p]
    (by simp [h.first, h.le, h.last, h.relation, hk, ht, hg, hp])
    (fun _ _ ↦ and_congr valid_iff (and_congr Iff.rfl extensible_iff))
    ⟨_, hfk, hf.trace, hf.start, hf.projects⟩
  exact ⟨_, hf', h.model.trans hf', h₁, h₂, h₃⟩

/-- The lower bounds of the new trace belong to the model. -/
theorem bounds_mem (hf : f ∈ N) : CaptureNoNew.bounds Q f ∈ N :=
  h.model.sep h.last (PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 3))
    [f, Q.le] (by simp [hf, h.relation]) (fun _ _ ↦ Iff.rfl)

end Equipped

/-- Compatibility expressed through carrier and relation. -/
def Compatible (B L p q : ZFSet.{u}) :=
  ∃ r ∈ B, ZFSet.pair r p ∈ L ∧ ZFSet.pair r q ∈ L

/-- A bounded compatibility test. -/
theorem pure_compatible (B L p q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Compatible (ρ B) (ρ L) (ρ p) (ρ q) :=
  .bex B ((PureDelta0.pair_mem 0 (p + 1) (L + 1)).and
    (PureDelta0.pair_mem 0 (q + 1) (L + 1)))

/-- The reduction test with explicit parameters. -/
def Reduction (B L Y J p q : ZFSet.{u}) :=
  ∀ r ∈ B, ZFSet.pair r p ∈ L → Compatible Y J r q

/-- Reductions are bounded. -/
theorem pure_reduction (B L Y J p q : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Reduction (ρ B) (ρ L) (ρ Y) (ρ J) (ρ p) (ρ q) :=
  .ball B ((PureDelta0.pair_mem 0 (p + 1) (L + 1)).imp
    (pure_compatible (Y + 1) (J + 1) 0 (q + 1)))

/-- Any specified shadow belongs to an elementary model containing its parameters. -/
theorem Equipped.shadow_mem (h : Equipped P Q θ N) (hq : q ∈ N) : CaptureCuts.shadow P Q q ∈ N := by
  have hs : ZFSet.sep (fun p ↦ Reduces P Q p q) P.P ∈ N :=
    h.model.sep h.first (pure_reduction 1 2 3 4 0 5) [P.P, P.le, Q.P, Q.le, q]
      (by simp [h.first, h.le, h.last, h.relation, hq]) fun _ _ ↦ Iff.rfl
  convert hs using 1
  ext p
  rw [mem_shadow, ZFSet.mem_sep]

end TopologyByExample.Forcing.CaptureNoNew
