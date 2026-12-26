/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.JointPositions
public import TopologyByExample.Forcing.Capture.Signs.Small.EarlyOps

/-!
# Bundling parameters of tests on configurations

Keep the letter fixed and replace the parameter by an expression
in a larger parameter. On a club, this substitution preserves the
earlier codes for tests, arrays, bases and coefficient tables.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Germ

open TransitiveModel Capture.Trace CaptureFrame CaptureVertices Program Filter

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {S X B E r f g x y : ZFSet.{u}} {q : ZFSet.{u} → ZFSet.{u}}

/-- Closure under replacing the first argument of a binary test. -/
def RowPull (S E : ZFSet.{u}) (q : ZFSet.{u} → ZFSet.{u}) :=
  ∀ g ∈ E, ∃ h ∈ E, ∀ t ∈ S, ∀ z ∈ S, row h t z ↔ row g (q t) z

omit [TransitiveModel V] in
/-- A row pullback also gives a pullback of numerical series. -/
theorem RowPull.series (F : Frame V S X B) (h : RowPull S E q) (he : f ∈ E) :
    ∃ g ∈ E, ∀ t ∈ S, Program.series g t = Program.series f (q t) := by
  obtain ⟨g, hg, hh⟩ := h f he
  refine ⟨g, hg, fun t ht ↦ ?_⟩
  funext s
  unfold Program.series
  congr 1
  exact funext fun b ↦ propext (hh t ht _ ((language F).arg (s,b)))

/-- Pull a binary test back along any configuration expression. -/
theorem row_pull (a : Algebra S B) (hq : Expr S q) (hf : f ∈ B) :
    ∃ g ∈ B, ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ row f (q t) z := by
  have ht : Binary S B fun t z ↦ row f (q t) z :=
    (binary_row a hf).app (term_at hq (.var 0)) (.var 1)
  exact ⟨_, ht.test, fun _ ht _ hz ↦ row_code (Γ := fun t z ↦ row f (q t) z) a.toDomain ht hz⟩

theorem early_row_pull (a : Algebra S B) (hs : Stored V S B) (hr : Ranked V B r)
    (hq : Expr S q) : ∀ᶠ δ in clubs V, RowPull S (early B r δ) q := by
  have hS := hs.domain
  have he := expr_internal hS hq
  have hd : Definable2 V fun f g ↦ ∀ t ∈ S, ∀ z ∈ S, row g t z ↔ row f (q t) z := by
    unfold row
    zfdef [he.mem, he.defn]
  filter_upwards [hr.choose hr.growth hd] with δ hh f hf
  exact hh f hf (row_pull a hq (early_sub hf))

/-- All natural columns of all earlier coefficient arrays are earlier. -/
theorem early_columns (a : Algebra S B) (hs : Stored V S B) (hr : Ranked V B r) :
    ∀ᶠ δ in clubs V, ∀ n ∈ ZFSet.omega, RowPull S (early B r δ) (fun x ↦ ZFSet.pair x n) := by
  have hS := hs.domain
  have hd : Definable2 V fun p g ↦ ∀ t ∈ S, ∀ z ∈ S, row g t z ↔
      row (unpack p).1 (ZFSet.pair t (unpack p).2) z := by
    unfold row
    zfdef [internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
  filter_upwards [hr.choose (hr.growth.product (Growth.nat V)) hd] with δ hh n hn f hf
  have hw := hh _ (ZFSet.pair_mem_prod.mpr ⟨hf, hn⟩)
  simp only [unpack_pair] at hw
  exact hw (row_pull a (.pair .var (.const (a.nat hn))) (early_sub hf))

/-- The substitutions needed to adjoin one parameter on either side. -/
structure JointPull (S B E : ZFSet.{u}) (q : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- The original countable basis. -/
  natural : Pulls S B E q id
  /-- Conditions already required of the letter. -/
  prior : RowPull S E q
  /-- The graphs of variable arrays. -/
  array : ∀ f ∈ E, f ∈ arraysOn S B S → ∃ g ∈ E, g ∈ arraysOn S B S ∧
    ∀ t ∈ S, ∀ z ∈ S, atLetter g t z = atLetter f (q t) z
  /-- The numerical fields. -/
  field : ∀ e ∈ E, ∃ g ∈ E, ∀ t ∈ S, ∀ z ∈ S,
    series g (ZFSet.pair t z) = series e (ZFSet.pair (q t) z)

theorem joint_pull (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r)
    (hq : Expr S q) : ∀ᶠ δ in clubs V, JointPull S B (early B r δ) q := by
  have a := F.alg
  have hS := hs.domain
  have he := expr_internal hS hq
  have ha := arraysOn_mem hs hS
  have hd : Definable2 V fun f g ↦ g ∈ arraysOn S B S ∧
      ∀ t ∈ S, ∀ z ∈ S, atLetter g t z = atLetter f (q t) z := by
    unfold atLetter
    zfdef [he.mem, he.defn, def_app, app_mem]
  have hp := Expr.pair (hq.comp (.left .var)) (Expr.right .var)
  filter_upwards [early_pull F hs hr hq, early_row_pull a hs hr hq, hr.choose hr.growth hd,
    early_row_pull a hs hr hp] with δ hn hh hc ht
  refine ⟨hn, hh, ?_, ?_⟩
  · intro f hf hv
    apply hc _ hf
    let R t z y := row f (ZFSet.pair (q t) z) y
    have hR : Ternary S B R := (binary_row a (early_sub hf)).app
      (.pair (term_at hq (.var 0)) (.var 1)) (.var 2)
    have he t (ht : t ∈ S) z (hz : z ∈ S) y : R t z y ↔ atLetter f (q t) z = y :=
      row_atLetter hv (hq.mem a.toDomain ht) hz
    obtain ⟨g, hg, h⟩ := joint_array a hR (fun t ht z hz ↦ ⟨_,
      ⟨atLetter_mem hv (hq.mem a.toDomain ht) hz, (he _ ht _ hz _).mpr rfl⟩,
      fun _ h ↦ ((he _ ht _ hz _).mp h.2).symm⟩)
    exact ⟨g, (ZFSet.mem_sep.mp hg).1, hg, fun _ ht _ hz ↦
      ((he _ ht _ hz _).mp (h _ ht _ hz)).symm⟩
  intro e he
  obtain ⟨g, hg, h⟩ := ht.series F he
  exact ⟨g, hg, fun _ ht _ hz ↦ by simpa only [unpack_pair] using h _ (a.pair ht hz)⟩

end TopologyByExample.Forcing.CaptureSmall.Germ
