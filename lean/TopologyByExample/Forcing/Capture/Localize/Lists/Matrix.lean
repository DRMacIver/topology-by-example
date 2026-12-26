/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Localize.Lists.Cells

/-!
# A common matrix for Borel rows of alternatives

The letter numbers encode a column of a Borel array by one test on
all configurations. The code has no entries outside the parameter
space. Uniqueness at each index is enough, so some entries may be
missing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureLists

open TransitiveModel CaptureVertices CaptureTraces CaptureFrame
open PartitionForcing
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X Y H S A B U J K L E F T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

open Capture.Trace (Matrix entry)

variable {D : ZFSet.{u}}

/-- Rows of partial Borel words on the specified alphabet. -/
structure Rows (V : Set ZFSet.{u}) [TransitiveModel V] (X m H : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The entries are given by a single internal predicate. -/
  defn : Definable3 V R
  /-- Membership is Borel for each row and letter. -/
  test : ∀ l ∈ ZFSet.omega, ∀ p ∈ H, Test V X m (R l p)
  /-- For each tuple at most one letter is read at a given coordinate. -/
  unique : ∀ l ∈ ZFSet.omega, ∀ t ∈ tuples V X m, ∀ j ∈ ZFSet.omega, ∀ x y,
    ZFSet.pair j x ∈ H → ZFSet.pair j y ∈ H →
    R l (ZFSet.pair j x) t → R l (ZFSet.pair j y) t → x = y

/-- Countably many Borel rows give a joint test by taking a countable union. -/
theorem Rows.joint (hr : Rows V X m H R) (h : Base V X S) (hs : Sections V X)
    (hm : m ∈ ZFSet.omega) (hh : H ∈ V) : JointRows V X S m ZFSet.omega H R := by
  refine ⟨omega_mem, h.domain.nat, hr.defn, ?_, hr.unique⟩
  intro p hp
  have ht := tuples_mem _ h.mem_X _ (trans omega_mem hm)
  have hpv := trans hh hp
  let Q l w := ∃ t ∈ tuples V X m, R l p t ∧ w = ZFSet.pair t l
  have hd : Definable2 V Q := by unfold Q; zfdef [hr.defn]
  have he : ZFSet.pairSep (fun t l ↦ R l p t) (tuples V X m) ZFSet.omega =
      ZFSet.sep (fun w ↦ ∃ l ∈ ZFSet.omega, Q l w) S := by
    ext w
    rw [ZFSet.mem_pairSep, ZFSet.mem_sep]
    constructor
    · rintro ⟨t, ht, l, hl, rfl, hR⟩
      exact ⟨h.domain.pair (h.tuples_sub hm ht) (h.domain.nat hl), l, hl, t, ht, hR, rfl⟩
    rintro ⟨_, l, hl, t, ht, hR, hw⟩
    exact ⟨t, ht, l, hl, hw, hR⟩
  rw [he]
  refine h.closed.indexed h.mem_S omega_mem isCountableIn_omega hd fun l hl ↦ ?_
  have ha := h.algebra hs
  have hls := h.domain.nat hl
  have hq := h.lift_tuples hs hm (hr.test _ hl _ hp)
  have hu : Capture.Trace.Unary S (tests V X S) fun w ↦ ∃ t ∈ S,
      t ∈ ZFSet.sep (R l p) (tuples V X m) ∧ w = ZFSet.pair t l := by trace_def ha
  refine hu.test.of_iff fun w _ ↦ ?_
  exact ⟨fun ⟨t, _, ht, hw⟩ ↦ ⟨t, (ZFSet.mem_sep.mp ht).1, (ZFSet.mem_sep.mp ht).2, hw⟩,
    fun ⟨t, ht, hr, hw⟩ ↦ ⟨t, h.tuples_sub hm ht, ZFSet.mem_sep.mpr ⟨ht, hr⟩, hw⟩⟩

/-- A single matrix records the numbered letters for all tuples and all rows. -/
theorem JointRows.matrix (hr : JointRows V X S m D H R) (h : Base V X S) (hs : Sections V X)
    (hm : m ∈ ZFSet.omega) (hy : Y ∈ V) (hh : H ∈ V) (hg : Numbering V Y H c G) :
    ∃ e, Matrix S (tests V X S) c e D ∧ ∀ t ∈ S, ∀ l ∈ D,
      ∀ j ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, entry e t l j a ↔
        t ∈ tuples V X m ∧ ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧ R l (ZFSet.pair j y) t := by
  have ht := tuples_mem _ h.mem_X _ (trans omega_mem hm)
  have hD := hr.mem
  have hω := omega_mem (M := V)
  have hd : Definable2 V (cell (tuples V X m) D Y H R G) := by
    unfold cell
    zfdef [hr.defn, hg.defn]
  have hb := h.closed.indexed h.mem_S (prod_mem hω hω) hasInjectionIn_omega_prod_omega hd (by
    intro z hz
    obtain ⟨j, hj, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
    exact cell_test h hs hm hg hr hj ha)
  suffices ∃ e ∈ tests V X S, ∀ t ∈ S, ∀ l ∈ D,
      ∀ j ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, entry e t l j a ↔
        t ∈ tuples V X m ∧ ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧ R l (ZFSet.pair j y) t by
    obtain ⟨e, he, eq⟩ := this
    refine ⟨e, ⟨he, ?_, ?_⟩, eq⟩
    · intro t ht l hl n a ha h'
      obtain ⟨-, y, -, -, h₁, -⟩ := (eq _ ht _ hl _ (zfNat_mem_omega n) _ ha).mp h'
      exact hg.bound n y a h₁
    intro t ht l hl j hj a ha b hb ha' hb'
    obtain ⟨hc, x, -, hx, h₁, h₁'⟩ := (eq _ ht _ hl _ hj _ ha).mp ha'
    obtain ⟨-, y, -, hy, h₂, h₂'⟩ := (eq _ ht _ hl _ hj _ hb).mp hb'
    obtain rfl := hr.unique _ hl _ hc _ hj _ _ hx hy h₁' h₂'
    exact hg.unique _ hj _ _ _ h₁ h₂
  refine ⟨_, hb, fun t ht l hl j hj a ha ↦ ?_⟩
  have hd := (h.algebra hs).toDomain
  unfold Capture.Trace.entry Capture.Trace.row
  rw [ZFSet.mem_sep, and_iff_right (hd.pair (hd.pair ht (hd.pair (hd.nat hj)
    (hd.nat ha))) (hr.sub hl))]
  constructor
  · rintro ⟨z, -, j', -, a', -, rfl, y, hy, hh, hg, t', ht', l', -, hr', he⟩
    obtain ⟨e₁, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, e₂⟩ := ZFSet.pair_inj.mp e₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
    exact ⟨ht', y, hy, hh, hg, hr'⟩
  rintro ⟨ht', y, hy, hh, hg, hr'⟩
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩, j, hj, a, ha, rfl, y, hy, hh, hg, t, ht',
    l, hl, hr', rfl⟩

/-- Specialization to countably many Borel rows. -/
theorem Rows.matrix (hr : Rows V X m H R) (h : Base V X S) (hs : Sections V X)
    (hm : m ∈ ZFSet.omega) (hy : Y ∈ V) (hh : H ∈ V) (hg : Numbering V Y H c G) :
    ∃ e, Matrix S (tests V X S) c e ∧ ∀ t ∈ S, ∀ l ∈ ZFSet.omega,
      ∀ j ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, entry e t l j a ↔
        t ∈ tuples V X m ∧ ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧ R l (ZFSet.pair j y) t :=
  (hr.joint h hs hm hh).matrix h hs hm hy hh hg

end TopologyByExample.Forcing.CaptureLists
