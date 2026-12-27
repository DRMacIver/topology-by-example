/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Compare
public import TopologyByExample.Forcing.Capture.Signs.Small.NumericalTests
public import TopologyByExample.Forcing.Capture.Signs.Small.Recognize

/-!
# Initial segments closed under tests on the levels

Choose stages simultaneously closed under the two numberings, the
lifting operations between levels, and all bounds on numerical fields.
An initial segment of a schedule decides every instance of an earlier
test on a club of stages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Levels

open Germ Program CaptureGuides CaptureVertices CaptureFrame Filter

variable {Ω π D I α β γ δ ε i j k f g h x y z E Q r w c s t a L : ZFSet.{u}} {P : Size.{u}}
  {R : ZFSet.{u} → Prop}

open Diagram

variable {C D' E' Q' c' q e d n m : ZFSet.{u}} {N : Device.{u}}

/-- An array index is earlier precisely when both components are earlier. -/
def Aligned (S B Ω r s δ : ZFSet.{u}) :=
  ∀ i ∈ indices S B Ω, i ∈ early (indices S B Ω) s δ ↔ height i ∈ δ ∧ array i ∈ early B r δ

/-- Earlier numerical codes can be tested by earlier decisions. -/
def Checks (S L : ZFSet.{u}) (G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) :=
  ∀ e ∈ L, ∀ t ∈ S, ∀ d ∈ ZFSet.omega, ∃ x ∈ S, Old L (fun l ↦ G e t l d) x

/-- The finite operations needed at one initial segment. -/
structure Monitor (S B Ω π r s δ : ZFSet.{u}) (N : Device.{u}) (q : ZFSet.{u}) : Prop where
  /-- Closure of test codes. -/
  ops : Ops S B (early B r δ)
  /-- Closure of array codes. -/
  align : Aligned S B Ω r s δ
  /-- Pullback to higher levels. -/
  raise : ∀ α ∈ Ω, α ∈ δ → ∀ β ∈ Ω, β ∈ δ → α ⊆ β →
    Pulls S B (early B r δ) id (down π β α)
  /-- Degree and weight tests. -/
  bounds : Checks S (early B r δ) (N.bounded q)
  /-- Coefficient tests. -/
  sizes : Checks S (early B r δ) (N.faint q)

theorem aligned (T : CaptureGuides.Levels V Ω π) (hr : Ranked V B r)
    (hs : Ranked V (indices S B Ω) s) :
    ∀ᶠ δ in clubs V, Aligned S B Ω r s δ := by
  have hh := hr.choose hs.growth (R := fun i f ↦ f = array i)
    (by unfold array; zfdef [internal_right.mem, internal_right.defn])
  have hd := hs.growth.reflect (R := fun i a ↦ a = height i)
    (by unfold height; zfdef [internal_left.mem, internal_left.defn])
    (fun _ _ _ hi ↦ ⟨_, T.small (components (early_sub hi)).1, rfl⟩)
  have he := hs.choose ((Growth.ord V).product hr.growth) (R := Eq) (by zfdef)
  filter_upwards [hh, hd, he] with δ h₁ h₂ h₃ i hi
  constructor
  · intro h
    obtain ⟨_, h, rfl⟩ := h₁ i h ⟨_, (components hi).2.mem, rfl⟩
    obtain ⟨_, h', rfl⟩ := h₂ i ‹i ∈ early (indices S B Ω) s δ›
    exact ⟨h', h⟩
  rintro ⟨ha, hf⟩
  have hp : i ∈ ZFSet.prod δ (early B r δ) := by
    obtain ⟨a, -, f, -, rfl⟩ := ZFSet.mem_prod.mp hi
    simp only [height, array, unpack_pair] at ha hf
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hf⟩
  obtain ⟨_, h, rfl⟩ := h₃ i hp ⟨_, hi, rfl⟩
  exact h

theorem checks (F : Frame V S X B) (hr : Ranked V B r)
    {G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hd : Definable2 V fun e g ↦ ∀ t ∈ S, ∀ l ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) l ↔ G e t l n)
    (h : ∀ e ∈ B, ∃ g ∈ B, ∀ t ∈ S, ∀ l ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega,
      row g (ZFSet.pair t n) l ↔ G e t l n) :
    ∀ᶠ δ in clubs V, Checks S (early B r δ) G := by
  filter_upwards [hr.choose hr.growth hd] with δ h' e he t ht n hn
  obtain ⟨g, hg, hh⟩ := h' e he (h e (early_sub he))
  exact ⟨_, F.alg.pair ht (F.alg.nat hn), _, hg, fun l hl ↦ hh _ ht l hl n hn⟩

theorem monitor (K : Context V S X B Ω π P I) (hr : Ranked V B r)
    (hs : Ranked V (indices S B Ω) s) (hq : q ∈ V) (hn : N.Correct q) :
    ∀ᶠ δ in clubs V, Monitor S B Ω π r s δ N q := by
  let F := K.frame
  let _ := Language.numerical F K.stored
  have hω := omega_mem (M := V)
  have hS := K.stored.domain
  have hb := checks F hr (G := N.bounded q) (by
    unfold row Device.bounded input
    zfdef [N.first.defn (V := V),
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn])
    (fun _ he ↦ Device.sizes (m := language F) hn he)
  have hh := checks F hr (G := N.faint q) (by
    unfold row Device.faint input
    zfdef [N.second.defn (V := V),
      internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn])
    (fun _ he ↦ Device.smalls (m := language F) hn he)
  filter_upwards [ops F K.stored hr, aligned K.levels hr hs,
    early_raise F K.stored hr K.levels, hb, hh] with δ h₁ h₂ h₃ h₄ h₅
  exact ⟨h₁, h₂, h₃, h₄, h₅⟩

end Levels

end TopologyByExample.Forcing.CaptureSmall
