/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureLists.Cells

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
open PartitionForcing CaptureEvents
open Capture.Trace (Alphabet Budget Numbering Large)
open Filter (atTop)

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {X Y H S A B U J K L E F T m n p q r z t x y a b i j k l s u v : ZFSet.{u}}
  {R G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {c w d : ℕ → ℕ}

open Capture.Trace (Matrix entry)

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

/-- A single matrix records the numbered letters for all tuples and all rows. -/
theorem Rows.matrix (hr : Rows V X m H R) (h : Base V X S) (hs : Sections V X)
    (hm : m ∈ ZFSet.omega) (hy : Y ∈ V) (hh : H ∈ V) (hg : Numbering V Y H c G) :
    ∃ e, Matrix S (tests V X S) c e ∧ ∀ t ∈ S, ∀ l ∈ ZFSet.omega,
      ∀ j ∈ ZFSet.omega, ∀ a ∈ ZFSet.omega, entry e t l j a ↔
        t ∈ tuples V X m ∧ ∃ y ∈ Y, ZFSet.pair j y ∈ H ∧ G j y a ∧ R l (ZFSet.pair j y) t := by
  have ht := tuples_mem _ h.mem_X _ (trans omega_mem hm)
  let I := ZFSet.prod ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega.{u})
  have hω := omega_mem (M := V)
  have hi : I ∈ V := prod_mem hω (prod_mem hω hω)
  have hc : IsCountableIn V I := isCountableIn_prod hω (prod_mem hω hω)
    isCountableIn_omega hasInjectionIn_omega_prod_omega
  have hd : Definable2 V (cell (tuples V X m) Y H R G) := by
    unfold cell
    zfdef [hr.defn, hg.defn]
  have hb := h.closed.indexed h.mem_S hi hc hd (by
    intro z hz
    obtain ⟨l, hl, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
    obtain ⟨j, hj, a, ha, rfl⟩ := ZFSet.mem_prod.mp hq
    exact cell_test h hs hm hg hr.test hl hj ha)
  suffices ∃ e ∈ tests V X S, ∀ t ∈ S, ∀ l ∈ ZFSet.omega,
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
    (hd.nat ha))) (hd.nat hl))]
  constructor
  · rintro ⟨z, -, l', -, j', -, a', -, -, y, hy, hh, hg, t', ht', hr', he⟩
    obtain ⟨e₁, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, e₂⟩ := ZFSet.pair_inj.mp e₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
    exact ⟨ht', y, hy, hh, hg, hr'⟩
  rintro ⟨ht', y, hy, hh, hg, hr'⟩
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hl, ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩⟩, l, hl, j, hj, a, ha,
    rfl, y, hy, hh, hg, t, ht', hr', rfl⟩

end TopologyByExample.Forcing.CaptureLists
