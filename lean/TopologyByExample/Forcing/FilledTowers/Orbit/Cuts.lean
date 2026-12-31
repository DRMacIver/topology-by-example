/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Finite changes of blocks of bits

Each block allows either finitely many changes or a flip with finitely many exceptions.
The flag at zero requests a flip of the entire block. The flag at the successor of `n`
requests a change at position `n`. Composition of changes is symmetric difference.
A row reads all blocks up to and including its index.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

variable {O C g h a b x i j n : ZFSet.{u}}

/-- The possible sets of flags, with one block for each element of `O`. -/
structure Blocks (O C : ZFSet.{u}) : Prop where
  ord : ZFSet.IsOrdinal O
  mem : ∀ {g}, g ∈ C ↔ g ⊆ ZFSet.prod O ZFSet.omega ∧ {x | x ∈ g}.Finite

theorem blocks_fin {N : Set ZFSet.{u}} [TransitiveModel N] (ho : O ∈ N) (h : ZFSet.IsOrdinal O) :
    Blocks O (finSubsetsIn N (ZFSet.prod O ZFSet.omega)) :=
  ⟨h, mem_finSubsetsIn_iff (prod_mem ho omega_mem)⟩

/-- Composition of two changes. -/
def mix (g h : ZFSet.{u}) := (g \ h) ∪ (h \ g)

theorem mem_mix : x ∈ mix g h ↔ ¬ (x ∈ g ↔ x ∈ h) := by
  by_cases he : x ∈ h <;> simp only [mix, ZFSet.mem_union, ZFSet.mem_sdiff, he,
    not_true_eq_false, and_false, false_and, false_or, true_and, iff_true, not_false_eq_true,
    and_true, or_false, iff_false, not_not]

theorem mix_comm (g h : ZFSet.{u}) : mix g h = mix h g := ZFSet.ext fun _ ↦ by
  rw [mem_mix, mem_mix, iff_comm (a := _ ∈ g)]

theorem mix_empty (g : ZFSet.{u}) : mix g ∅ = g := ZFSet.ext fun _ ↦ by
  simp only [mem_mix, ZFSet.notMem_empty, iff_false, not_not]

theorem empty_mix (g : ZFSet.{u}) : mix ∅ g = g := (mix_comm _ _).trans (mix_empty g)

theorem mix_self (g : ZFSet.{u}) : mix g g = ∅ := ZFSet.ext fun _ ↦ by
  simp only [mem_mix, iff_self, not_true_eq_false, ZFSet.notMem_empty]

private theorem parity_assoc (a b c : Prop) :
    ¬ (¬ (a ↔ b) ↔ c) ↔ ¬ (a ↔ ¬ (b ↔ c)) := by
  by_cases hb : b <;> by_cases hc : c <;>
    simp only [hb, hc, iff_true, iff_false, not_true_eq_false,
      not_false_eq_true, not_not]

theorem mix_assoc (g h a : ZFSet.{u}) : mix (mix g h) a = mix g (mix h a) :=
  ZFSet.ext fun _ ↦ by simp only [mem_mix, parity_assoc]

theorem mix_cancel (g h : ZFSet.{u}) : mix (mix g h) h = g := by
  rw [mix_assoc, mix_self, mix_empty]

/-- Two changes use the same flags in the indicated block. -/
def Same (j g h : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ZFSet.pair j n ∈ g ↔ ZFSet.pair j n ∈ h

theorem Same.refl (j g : ZFSet.{u}) : Same j g g := fun _ _ ↦ Iff.rfl

theorem Same.symm (h : Same j a b) : Same j b a := fun n hn ↦ (h n hn).symm

theorem Same.trans (h : Same j a b) (h' : Same j b g) : Same j a g :=
  fun n hn ↦ (h n hn).trans (h' n hn)

theorem same_mix_iff : Same j (mix a g) (mix b g) ↔ Same j a b := by
  unfold Same
  refine forall₂_congr fun n _ ↦ ?_
  by_cases e : ZFSet.pair j n ∈ g <;>
    simp only [mem_mix, e, iff_true, iff_false, not_not, not_iff_not]

theorem same_mix_empty_iff : Same j (mix a g) a ↔ Same j g ∅ := by
  simpa only [mix_comm g a, empty_mix] using
    (same_mix_iff (j := j) (a := g) (b := ∅) (g := a))

/-- The only block on which two changes may differ is `j`. -/
def Only (O j g h : ZFSet.{u}) : Prop := ∀ i ∈ O, i ≠ j → Same i g h

/-- The flags agree on all blocks read in row `i`. -/
def Agree (i g h : ZFSet.{u}) : Prop := ∀ j ∈ insert i i, Same j g h

theorem Agree.refl (i g : ZFSet.{u}) : Agree i g g := fun _ _ ↦ Same.refl _ _

theorem Agree.symm (h : Agree i a b) : Agree i b a := fun j hj ↦ (h j hj).symm

theorem Agree.trans (h : Agree i a b) (h' : Agree i b g) : Agree i a g :=
  fun j hj ↦ (h j hj).trans (h' j hj)

theorem agree_mix_iff : Agree i (mix a g) (mix b g) ↔ Agree i a b :=
  forall₂_congr fun _ _ ↦ same_mix_iff

private theorem parity_interchange (a b c d : Prop) :
    ¬ (¬ (a ↔ b) ↔ ¬ (c ↔ d)) ↔ ¬ (¬ (a ↔ c) ↔ ¬ (b ↔ d)) := by
  rw [parity_assoc a b, parity_assoc a c, ← parity_assoc b c, ← parity_assoc c b,
    iff_comm (a := b) (b := c)]

/-- Whether a change toggles the bit at `n` in block `i`. -/
def Toggle (g i n : ZFSet.{u}) :=
  ¬ (ZFSet.pair i ∅ ∈ g ↔ ZFSet.pair i (insert n n) ∈ g)

theorem toggle_mix : Toggle (mix g h) i n ↔ ¬ (Toggle g i n ↔ Toggle h i n) := by
  simp only [Toggle, mem_mix]
  exact parity_interchange _ _ _ _

theorem Same.toggle (e : Same i g h) (hn : n ∈ ZFSet.omega) : Toggle g i n ↔ Toggle h i n := by
  rw [Toggle, Toggle, e ∅ ZFSet.omega_zero, e _ (ZFSet.omega_succ hn)]

theorem toggle_empty : ¬ Toggle ∅ i n :=
  fun h ↦ h (iff_of_false (ZFSet.notMem_empty _) (ZFSet.notMem_empty _))

namespace Blocks

variable (hc : Blocks O C)
include hc

theorem empty : ∅ ∈ C := hc.mem.mpr ⟨ZFSet.empty_subset _, by simp⟩

theorem add (hg : g ∈ C) (hh : h ∈ C) : mix g h ∈ C := by
  obtain ⟨sg, fg⟩ := hc.mem.mp hg
  obtain ⟨sh, fh⟩ := hc.mem.mp hh
  refine hc.mem.mpr ⟨?_, (fg.union fh).subset ?_⟩
  · intro x hx
    exact (ZFSet.mem_union.mp hx).elim (fun h ↦ sg (ZFSet.mem_sdiff.mp h).1)
      (fun h ↦ sh (ZFSet.mem_sdiff.mp h).1)
  intro x hx
  exact (ZFSet.mem_union.mp hx).imp (fun h ↦ (ZFSet.mem_sdiff.mp h).1)
    (fun h ↦ (ZFSet.mem_sdiff.mp h).1)

theorem ext (hg : g ∈ C) (hh : h ∈ C) (he : ∀ i ∈ O, Same i g h) : g = h := by
  have f {a b : ZFSet.{u}} (ha : a ∈ C) (he : ∀ i ∈ O, Same i a b) : a ⊆ b := by
    intro x hx
    obtain ⟨i, hi, n, hn, rfl⟩ := ZFSet.mem_prod.mp ((hc.mem.mp ha).1 hx)
    exact (he i hi n hn).mp hx
  exact (f hg he).antisymm (f hh fun i hi ↦ (he i hi).symm)

theorem same_of_toggle (hg : g ∈ C) (hh : h ∈ C)
    (he : ∀ n ∈ ZFSet.omega, Toggle g i n ↔ Toggle h i n) : Same i g h := by
  have hf := (hc.mem.mp (hc.add hg hh)).2
  let f (n : ℕ) := ZFSet.pair i (zfNat (n + 1))
  have hfi : Function.Injective f := fun _ _ e ↦
    Nat.succ.inj (zfNat_injective (ZFSet.pair_inj.mp e).2)
  obtain ⟨k, hk⟩ := (hf.preimage hfi.injOn).exists_notMem
  have e {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i ∅ ∈ mix g h ↔ ZFSet.pair i (insert n n) ∈ mix g h :=
    by_contra fun hx ↦ (toggle_mix.mp hx) (he _ hn)
  have h0 : ZFSet.pair i ∅ ∉ mix g h := fun h ↦ hk ((e (zfNat_mem_omega k)).mp h)
  intro n hn
  refine by_contra fun hx ↦ ?_
  have he' := mem_mix.mpr hx
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  cases n with
  | zero => exact h0 he'
  | succ n => exact h0 ((e (zfNat_mem_omega n)).mpr he')

end Blocks

end TopologyByExample.Forcing.MixedTower.Orbit
