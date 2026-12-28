/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Counting
import Mathlib.Data.Fintype.Powerset

/-!
# Recognizing finite certificates

The shape conditions identify the coded finite objects. Once the rows have been
decoded, the group and regularity conditions can be read directly as formulas with
quantified finite sets and injections.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}

open CreatureQSet

namespace Internal

variable {m n q d j : ℕ} {E H U C : ZFSet.{u}}

/-- Structural conditions on a list, alphabet and designated sets. -/
def Shape (N M E H U C : ZFSet.{u}) : Prop :=
  E ⊆ N ∧ (∀ A ∈ H, A ⊆ N) ∧ ZFSet.IsFunc M H U ∧ C ⊆ M

private theorem decode_group (hh : ∀ A ∈ H, A ⊆ zfNat n) :
    ∃ h : Finset (Finset (Fin n)), pack (pack pos) h = H := by
  classical
  refine ⟨Finset.univ.filter fun A ↦ pack pos A ∈ H, ZFSet.ext fun A ↦ ?_⟩
  rw [mem_pack]
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact (Finset.mem_filter.mp ha).2
  intro ha
  obtain ⟨a, rfl⟩ := subset_pos (hh A ha)
  exact ⟨_, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ha⟩, rfl⟩

theorem decode (h : Shape (zfNat (Num.P j)) (zfNat (w q j)) E H U C) :
    ∃ u : Ticket q j, pack pos u.exc = E ∧ u.group = H ∧ u.graph = U ∧
      pack pos u.live = C ∧ ∀ i, u.row i ∈ u.book := by
  obtain ⟨he, hh, hf, hc⟩ := h
  obtain ⟨e, rfl⟩ := subset_pos he
  obtain ⟨c, rfl⟩ := subset_pos hc
  obtain ⟨b, rfl⟩ := decode_group hh
  have hr (i : Index q j) : ∃ A ∈ b, ZFSet.pair (pos i) (pack pos A) ∈ U := by
    obtain ⟨a, ha, _⟩ := hf.2 _ (pos_mem i)
    obtain ⟨A, hA, rfl⟩ := mem_pack.mp (ZFSet.pair_mem_prod.mp (hf.1 ha)).2
    exact ⟨A, hA, ha⟩
  choose r hr hmem using hr
  let u : Ticket q j := ⟨⟨b, r, c⟩, e⟩
  refine ⟨u, rfl, rfl, ZFSet.ext fun z ↦ ?_, rfl, hr⟩
  constructor
  · intro hz
    obtain ⟨i, _, rfl⟩ := mem_pack.mp hz
    exact hmem i
  intro hz
  obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
  obtain ⟨i, rfl⟩ := mem_pos.mp hx
  exact u.pair_graph_iff.mpr ((isFunction_of_isFunc hf).2 _ _ _ hz (hmem i))

/-- Addition in the group of all binary assignments. -/
def Closed (N H : ZFSet.{u}) : Prop :=
  ∀ A ∈ H, ∀ B ∈ H, ∃ C ∈ H, ∀ a ∈ N, a ∈ C ↔ ¬ (a ∈ A ↔ a ∈ B)

theorem closed (u : Code (Fin m) (Fin n)) :
    Closed (zfNat.{u} n) u.group ↔
      ∀ A ∈ u.book, ∀ B ∈ u.book, ∃ C ∈ u.book, ∀ a, a ∈ C ↔ ¬ (a ∈ A ↔ a ∈ B) := by
  simp only [Closed, Code.group, all_pack, ex_pack, all_pos, mem_pack_iff pos_inj]

variable (V)

/-- The conditions on a sublist and a proposed set of exceptions. -/
def Admits (U C N Q Z R D : ZFSet.{u}) : Prop :=
  D ⊆ N ∧ HasInjectionIn V D R ∧ Reg V U C N Q Z D

/-- All numerical tests for a given certificate. -/
def Tests (N Q W T R Z E H U C : ZFSet.{u}) : Prop :=
  HasInjectionIn V H W ∧ ∅ ∈ H ∧ Closed N H ∧ (∃ _i ∈ C, True) ∧
    (∀ L ∈ V, L ⊆ C → HasInjectionIn V C (ZFSet.prod L T) →
      ∃ D ∈ V, Admits V U L N Q Z R D) ∧ Admits V U C N Q Z R E

theorem admits (u : Code (Fin m) (Fin n)) (c : Finset (Fin m)) (q r : ℕ)
    (e : Finset (Fin n)) :
    Admits V u.graph (pack pos c) (zfNat n) (zfNat q) (zfNat (2 ^ (q + 1))) (zfNat r)
      (pack pos e) ↔ e.card ≤ r ∧ u.Regular q c e := by
  rw [Admits, and_iff_right (pack_sub e), pack_le pos_inj (pack_pos_in _), reg]

theorem has_exceptions (u : Code (Fin m) (Fin n)) (c : Finset (Fin m)) (q r : ℕ) :
    (∃ D ∈ V, Admits V u.graph (pack pos c) (zfNat n) (zfNat q)
      (zfNat (2 ^ (q + 1))) (zfNat r) D) ↔ ∃ e, e.card ≤ r ∧ u.Regular q c e := by
  constructor
  · rintro ⟨D, _, hD⟩
    obtain ⟨e, rfl⟩ := subset_pos hD.1
    exact ⟨_, (admits V _ _ _ _ _).mp hD⟩
  · rintro ⟨e, he⟩
    exact ⟨_, pack_pos_in e, (admits V _ _ _ _ _).mpr he⟩

theorem tests (u : Ticket q j) (d : ℕ) (hu : ∀ i, u.row i ∈ u.book) :
    Tests V (zfNat (Num.P j)) (zfNat q) (zfNat (volume q j)) (zfNat (w d j))
      (zfNat (q * w 4 j)) (zfNat (2 ^ (q + 1))) (pack pos u.exc) u.group u.graph
      (pack pos u.live) ↔ u.Valid d := by
  have h₁ : (∅ : ZFSet.{u}) ∈ u.group ↔ ∅ ∈ u.book := by
    simpa using u.mem_group_iff.{u} (s := ∅)
  have h₂ : (∃ _i ∈ pack pos.{u} u.live, True) ↔ u.live.Nonempty := by
    simpa only [and_true] using (pack_nonempty (f := pos.{u}) (s := u.live))
  have h₃ : HasInjectionIn V u.group (zfNat (volume q j)) ↔ u.book.card ≤ volume q j :=
    pack_le (pack_inj pos_inj) u.group_in
  simp only [Tests, h₃, h₁, closed, h₂, all_subsets, le_pack_prod, has_exceptions, admits]
  exact ⟨fun ⟨h₁, h₂, h₃, h₄, h₅, h₆, h₇⟩ ↦ ⟨⟨h₁, h₂, h₃, hu, h₄, h₅⟩, h₆, h₇⟩,
    fun h ↦ ⟨h.good.size, h.good.zero, h.good.add, h.good.nonempty, h.good.regular, h.bound,
      h.regular⟩⟩

end Internal

end TopologyByExample.Forcing.CaptureSmall
