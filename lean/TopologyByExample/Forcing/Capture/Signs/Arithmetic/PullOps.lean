/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Projections.Basis
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Change
public import TopologyByExample.Forcing.Capture.Signs.Names.Ranked
public import TopologyByExample.Forcing.Capture.Signs.Names.Relations
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.Signals

/-!
# Early codes for pullbacks

For a fixed operation on parameters and a family of projections on
letters, there is a club of stages at which these operations
preserve the earlier test codes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices CaptureFrame CaptureGuides Program Filter

variable {f g z x y t l W E v r : ZFSet.{u}} {p q : ZFSet.{u} → ZFSet.{u}}

/-- The earlier codes of the collection are closed under substitution. -/
structure Pulls (S B E : ZFSet.{u}) (q p : ZFSet.{u} → ZFSet.{u}) : Prop where
  /-- Earlier tests of a letter. -/
  prior : ∀ g ∈ E, ∃ h ∈ E, ∀ t ∈ S, ∀ l ∈ ZFSet.omega, row h t l ↔ row g (q t) (p l)
  /-- Earlier arrays of variable names. -/
  array : ∀ f ∈ E, Array S B f → ∃ g ∈ E, Array S B g ∧
    ∀ t ∈ S, ∀ l ∈ ZFSet.omega, atLetter g t l = atLetter f (q t) (p l)
  /-- Earlier series. -/
  field : ∀ e ∈ E, ∃ g ∈ E, ∀ t ∈ S, ∀ l ∈ ZFSet.omega,
    series g (ZFSet.pair t l) = series e (ZFSet.pair (q t) (p l))

omit [TransitiveModel V] in
theorem Pulls.basis (F : Frame V S X B) (h : Pulls S B E q id) (hq : Expr S q)
    (hv : v ∈ E) (hw : Basis S B W v) :
    ∃ g ∈ E, Basis S B W g ∧ ∀ t ∈ S, seq g t = seq v (q t) := by
  obtain ⟨g, hg, hf, he⟩ := h.array v hv hw.toArray
  have hh t (ht : t ∈ S) : seq g t = seq v (q t) :=
    funext fun n ↦ he t ht _ (zfNat_mem_omega n)
  refine ⟨g, hg, ⟨hf, fun t ht ↦ ?_, fun t ht i ↦ ?_⟩, hh⟩
  · rw [hh t ht]
    exact hw.inj (hq.mem F.alg.toDomain ht)
  rw [hh t ht]
  exact hw.pool (hq.mem F.alg.toDomain ht) i

omit [TransitiveModel V] in
theorem change_test (F : Frame V S X B) (h : g ∈ B) (hq : Expr S q)
    (hmap : LetterMap S B p) :
    ∃ b ∈ B, ∀ t ∈ S, ∀ l ∈ ZFSet.omega, row b t l ↔ row g (q t) (p l) := by
  let R t l := ∃ j ∈ ZFSet.omega, (l ∈ ZFSet.omega ∧ p l = j) ∧ row g (q t) j
  have a := F.alg
  have hω := F.naturals
  have hr : Binary S B R := by
    unfold R
    trace_def a [hmap.graph, binary_row a h, term_at hq]
  refine ⟨_, hr.test, fun t ht l hl ↦ ?_⟩
  refine (row_code (Γ := R) a.toDomain ht (a.nat hl)).trans ?_
  exact ⟨fun ⟨_, _, ⟨_, he⟩, hh⟩ ↦ he.symm ▸ hh,
    fun h ↦ ⟨_, hmap.nat hl, ⟨hl, rfl⟩, h⟩⟩

theorem pull_closed (F : Frame V S X B) (hs : Stored V S B) (hr : Ranked V B r)
    {A : ZFSet.{u} → ZFSet.{u}} (ha : Growth V A)
    (hq : Expr S q) {p : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}}
    (hp : Definable3 V fun z l j ↦ p z l = j) :
    ∀ᶠ δ in clubs V, ∀ z ∈ A δ, LetterMap S B (p z) → Pulls S B (early B r δ) q (p z) := by
  let H (z g h : ZFSet.{u}) := ∀ t ∈ S, ∀ l ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    p z l = j → (row h t l ↔ row g (q t) j)
  let T (z e g : ZFSet.{u}) := ∀ t ∈ S, ∀ l ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    p z l = j → ∀ y ∈ S, row g (ZFSet.pair t l) y ↔ row e (ZFSet.pair (q t) j) y
  let N (z f g : ZFSet.{u}) := g ∈ arrays S B ∧ ∀ t ∈ S, ∀ l ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
    p z l = j → atLetter g t l = atLetter f (q t) j
  have hS := hs.domain
  have hω := omega_mem (M := V)
  have hA := arrays_mem hs
  have hq' := expr_internal hS hq
  have h₁ : Definable3 V H := by unfold H row; zfdef [hp, hq'.mem, hq'.defn]
  have h₂ : Definable3 V T := by unfold T row; zfdef [hp, hq'.mem, hq'.defn]
  have h₃ : Definable3 V N := by
    unfold N atLetter
    zfdef [hp, hq'.mem, hq'.defn, def_app, app_mem]
  have lift (R) (h : Definable3 V R) :
      ∀ᶠ δ in clubs V, ∀ z ∈ A δ, ∀ x ∈ early B r δ,
        (∃ y ∈ B, R z x y) → ∃ y ∈ early B r δ, R z x y := by
    have hh : Definable2 V fun a y ↦ R (unpack a).1 (unpack a).2 y := by
      zfdef [h, internal_left.mem, internal_left.defn, internal_right.mem, internal_right.defn]
    filter_upwards [hr.choose (ha.product hr.growth) hh] with δ e z hz x hx
    simpa only [unpack_pair] using e _ (ZFSet.pair_mem_prod.mpr ⟨hz, hx⟩)
  filter_upwards [lift H h₁, lift T h₂, lift N h₃] with δ hh ht hn z hz hm
  constructor
  · intro g hg
    obtain ⟨b, hb, he⟩ := change_test F (early_sub hg) hq hm
    obtain ⟨c, hc, hu⟩ := hh _ hz _ hg ⟨_, hb, fun t ht l hl _ _ e ↦ e ▸ he t ht l hl⟩
    exact ⟨c, hc, fun t ht l hl ↦ hu t ht l hl _ (hm.nat hl) rfl⟩
  · intro f hf hf'
    obtain ⟨g, hg, he⟩ := change_array F hf' hq hm
    obtain ⟨c, hc, hc', hu⟩ := hn _ hz _ hf ⟨_, hg.mem, mem_arrays.mpr hg,
      fun t ht l hl _ _ e ↦ e ▸ he t ht l hl⟩
    exact ⟨c, hc, mem_arrays.mp hc', fun t ht l hl ↦ hu t ht l hl _ (hm.nat hl) rfl⟩
  intro e he
  obtain ⟨g, hg, he'⟩ := change_table F (early_sub he) hq hm
  obtain ⟨c, hc, hu⟩ := ht _ hz _ he ⟨_, hg, fun t ht l hl _ _ e ↦ e ▸ he' t ht l hl⟩
  refine ⟨c, hc, fun t ht l hl ↦ ?_⟩
  funext s
  unfold series
  congr 1
  exact funext fun b ↦ propext (hu t ht l hl _ (hm.nat hl) rfl _ ((language F).arg (s,b)))

end Germ

end TopologyByExample.Forcing.CaptureSmall
