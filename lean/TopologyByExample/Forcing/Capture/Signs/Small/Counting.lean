/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Ticket

/-!
# Finite counting formulas in a transitive model

A lower bound for a fraction can be expressed by the existence of an injection
between finite sets. All sublists and all prescriptions on finitely many columns
are represented in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

variable {α : Type*} {f : α → ZFSet.{u}} {s : Finset α} {P : ZFSet.{u} → Prop}
  {m n : ℕ}

theorem all_pack : (∀ x ∈ pack f s, P x) ↔ ∀ a ∈ s, P (f a) := by
  refine ⟨fun h a ha ↦ h _ (mem_pack_of_mem f ha), fun h x hx ↦ ?_⟩
  obtain ⟨a, ha, rfl⟩ := mem_pack.mp hx
  exact h a ha

theorem ex_pack : (∃ x ∈ pack f s, P x) ↔ ∃ a ∈ s, P (f a) := by
  refine ⟨?_, fun ⟨a, ha, hp⟩ ↦ ⟨_, mem_pack_of_mem f ha, hp⟩⟩
  rintro ⟨x, hx, hp⟩
  obtain ⟨a, ha, rfl⟩ := mem_pack.mp hx
  exact ⟨a, ha, hp⟩

theorem all_pos : (∀ x ∈ zfNat n, P x) ↔ ∀ a : Fin n, P (pos a) := by
  refine ⟨fun h a ↦ h _ (pos_mem a), fun h x hx ↦ ?_⟩
  obtain ⟨a, rfl⟩ := mem_pos.mp hx
  exact h a

theorem all_subsets (s : Finset (Fin n)) :
    (∀ x ∈ V, x ⊆ pack pos s → P x) ↔ ∀ t ⊆ s, P (pack pos t) := by
  refine ⟨fun h _ ht ↦ h _ (pack_pos_in _) (pack_mono pos ht), fun h x _ hx ↦ ?_⟩
  obtain ⟨t, ht, rfl⟩ := subset_pack hx
  exact h t ht

theorem ex_subset (s : Finset (Fin n)) :
    (∃ x ∈ V, x ⊆ pack pos s ∧ P x) ↔ ∃ t ⊆ s, P (pack pos t) := by
  refine ⟨?_, fun ⟨t, ht, hp⟩ ↦ ⟨_, pack_pos_in t, pack_mono pos ht, hp⟩⟩
  rintro ⟨x, _, hx, hp⟩
  obtain ⟨t, ht, rfl⟩ := subset_pack hx
  exact ⟨t, ht, hp⟩

theorem all_sub_nat :
    (∀ x ∈ V, x ⊆ zfNat n → P x) ↔ ∀ s : Finset (Fin n), P (pack pos s) := by
  refine ⟨fun h s ↦ h _ (pack_pos_in _) (pack_sub s), fun h x _ hx ↦ ?_⟩
  obtain ⟨s, rfl⟩ := subset_pos hx
  exact h s

theorem ex_sub_nat :
    (∃ x ∈ V, x ⊆ zfNat n ∧ P x) ↔ ∃ s : Finset (Fin n), P (pack pos s) := by
  refine ⟨?_, fun ⟨s, hp⟩ ↦ ⟨_, pack_pos_in s, pack_sub s, hp⟩⟩
  rintro ⟨x, _, hx, hp⟩
  obtain ⟨s, rfl⟩ := subset_pos hx
  exact ⟨s, hp⟩

theorem pack_le (hf : Function.Injective f) (hs : pack f s ∈ V) :
    HasInjectionIn V (pack f s) (zfNat n) ↔ s.card ≤ n := by
  rw [hasInjectionIn_iff_size hs (trans omega_mem (zfNat_mem_omega n)), pack_size hf,
    size_zfNat, Nat.cast_le]
  rw [size_zfNat]
  exact ENat.natCast_ne_top _

theorem le_pack_prod (s t : Finset (Fin n)) (k : ℕ) :
    HasInjectionIn V (pack pos s) (ZFSet.prod (pack pos t) (zfNat k)) ↔
      s.card ≤ t.card * k := by
  rw [hasInjectionIn_iff_size (pack_pos_in _) (prod_mem (pack_pos_in _)
    (trans omega_mem (zfNat_mem_omega k))), size_prod, pack_size pos_inj, pack_size pos_inj,
    size_zfNat, ← Nat.cast_mul, Nat.cast_le]
  rw [size_prod, pack_size pos_inj, size_zfNat, ← Nat.cast_mul]
  exact ENat.natCast_ne_top _

namespace Internal

variable (V) (u : Code (Fin m) (Fin n))

/-- A lower bound on the frequency of a prescription among the rows in `C`. -/
def Freq (U C Z S A : ZFSet.{u}) : Prop :=
  ∃ L ∈ V, L ⊆ C ∧ HasInjectionIn V C (ZFSet.prod L Z) ∧ ∀ i ∈ L, ∀ p ∈ S,
    (∃ W ∈ V, ZFSet.pair i W ∈ U ∧ p ∈ W) ↔ p ∈ A

/-- Frequency bounds for all short prescriptions off `D`. -/
def Reg (U C N Q Z D : ZFSet.{u}) : Prop :=
  ∀ S ∈ V, S ⊆ N → HasInjectionIn V S Q → (∀ p ∈ S, p ∉ D) →
    ∀ A ∈ V, A ⊆ S → Freq V U C Z S A

theorem freq (C : Finset (Fin m)) (k : ℕ) (S A : Finset (Fin n)) :
    Freq V u.graph (pack pos C) (zfNat k) (pack pos S) (pack pos A) ↔
      Code.Many C k (u.Fits S A) := by
  rw [Freq, ex_subset]
  have h (i : Fin m) (p : Fin n) :
      (∃ W ∈ V, ZFSet.pair (pos i) W ∈ u.graph ∧ pos p ∈ W) ↔ p ∈ u.row i := by
    simp only [Code.pair_graph_iff]
    refine ⟨?_, fun hp ↦ ⟨_, pack_pos_in _, rfl, mem_pack_of_mem pos hp⟩⟩
    rintro ⟨_, _, rfl, he⟩
    exact (mem_pack_iff pos_inj).mp he
  simp only [Code.Many, Code.Fits, all_pack, le_pack_prod, mem_pack_iff pos_inj, h]

theorem reg (C : Finset (Fin m)) (q : ℕ) (D : Finset (Fin n)) :
    Reg V u.graph (pack pos C) (zfNat n) (zfNat q) (zfNat (2 ^ (q + 1))) (pack pos D) ↔
      u.Regular q C D := by
  rw [Reg, all_sub_nat]
  simp only [pack_le pos_inj (pack_pos_in _), all_pack, mem_pack_iff pos_inj, all_subsets,
    freq, Code.Regular, Finset.disjoint_left]

end Internal

end TopologyByExample.Forcing.CaptureSmall
