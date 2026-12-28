/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelCount
import TopologyByExample.Forcing.Arithmetic.Choice

/-!
# Refining a single row of a Silver product

Add an arithmetic pattern to the free places at one coordinate. The
spare positions ensure that this is still a condition, and every generic
real through it follows the prescribed pattern.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {M G : Set ZFSet.{u}} [TransitiveModel M] {κ i p q g : ZFSet.{u}}
  {W X : Set ℕ} {a c t : ℕ → ℕ}

/-- The real read from an internal subset of ω. -/
def read (x : ZFSet.{u}) : Set ℕ := {n | zfNat n ∈ x}

/-- A subset of ω in the model gives a real of the model. -/
theorem read_mem {x : ZFSet.{u}} (hx : x ∈ M) : read x ∈ reals M :=
  mem_reals (P := fun y ↦ y ∈ x) (by zfdef) (fun _ ↦ Iff.rfl)

/-- The free places and the existing ones in a row. -/
structure Row (p i : ZFSet.{u}) (W X : Set ℕ) : Prop where
  /-- Free places. -/
  holes : ∀ k, k ∈ W ↔ Free p i (zfNat k)
  /-- Ones. -/
  bits : ∀ k, k ∈ X ↔ pair i (pair (zfNat k) (zfNat 1)) ∈ p

/-- Membership in each of the two sets is arithmetic over the model. -/
theorem row (hk : κ ∈ M) (hi : i ∈ κ) (hp : Cond M κ p) :
    ∃ W X, Row p i W X ∧ Ar (reals M) (· ∈ W) ∧ Ar (reals M) (· ∈ X) ∧
      ∀ n : ℕ, ∃ k > n, k ∈ W := by
  have hiM := trans hk hi
  have hpM := hp.mem
  have h₁ := trans (omega_mem (M := M)) (zfNat_mem_omega 1)
  have h₂ := trans (omega_mem (M := M)) (zfNat_mem_omega 2)
  refine ⟨{n | Free p i (zfNat n)}, {n | pair i (pair (zfNat n) (zfNat 1)) ∈ p},
    ⟨fun _ ↦ Iff.rfl, fun _ ↦ Iff.rfl⟩, ?_, ?_, fun n ↦ ?_⟩
  · exact RandomGuess.ar_mem (mem_reals (P := Free p i) (by unfold Free; zfdef)
      (fun _ ↦ Iff.rfl))
  · exact RandomGuess.ar_mem (mem_reals (P := fun k ↦ pair i (pair k (zfNat 1)) ∈ p)
      (by zfdef) (fun _ ↦ Iff.rfl))
  obtain ⟨k, hk, hlt, hf⟩ := hp.free i _ (zfNat_mem_omega n)
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
  exact ⟨k, zfNat_mem_iff.mp hlt, hf⟩

/-- The description of a row is unchanged by decisions taken off the coordinate. -/
theorem Row.congr (hr : Row p i W X) (he : ∀ d, pair i d ∈ q ↔ pair i d ∈ p) :
    Row q i W X :=
  ⟨fun k ↦ by simp only [hr.holes, Free, he], fun k ↦ (hr.bits k).trans (he _).symm⟩

private theorem add_bits {hk : κ ∈ M} (hi : i ∈ κ) (hp : Cond M κ p) (hr : Row p i W X)
    {E B : ℕ → Prop} (hw : Ar (reals M) (· ∈ W)) (he : Ar (reals M) E)
    (hb : Ar (reals M) B) (hs : ∀ n : ℕ, ∃ k > n, k ∈ W ∧ E k) :
    ∃ q, (product hk).Le q p ∧ ∀ k, k ∈ W → ¬ E k →
      ∃ b, pair i (pair (zfNat k) b) ∈ q ∧ (b = zfNat 1 ↔ B k) := by
  let P (k b : ℕ) := k ∈ W ∧ ¬ E k ∧ ((B k ∧ b = 1) ∨ (¬ B k ∧ b = 0))
  let T := ZFSet.prod ({i} : ZFSet.{u}) (pairs P)
  have h := arithClosed_reals (V := M)
  have hT : T ∈ M := prod_mem (singleton_mem (trans hk hi))
    (pairs_mem (by unfold P; arith h [hw, he, hb]))
  have hm := union_mem hp.mem hT
  have tr {j n b} (hx : pair j (pair n b) ∈ T) :
      j = i ∧ ∃ k y : ℕ, n = zfNat k ∧ b = zfNat y ∧ P k y := by
    obtain ⟨hj, hx⟩ := ZFSet.pair_mem_prod.mp hx
    obtain ⟨k, y, e, hy⟩ := mem_pairs.mp hx
    exact ⟨ZFSet.mem_singleton.mp hj, k, y, (ZFSet.pair_inj.mp e).1, (ZFSet.pair_inj.mp e).2, hy⟩
  have excl {j n b b'} (hx : pair j (pair n b) ∈ T) (hy : pair j (pair n b') ∈ p) : False := by
    obtain ⟨rfl, k, _, rfl, _, hk', -⟩ := tr hx
    exact ((hr.holes k).mp hk') _
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hp.sub hy)).2).2 hy
  have hq : Cond M κ (p ∪ T) := by
    refine ⟨hm, ?_, ?_, ?_, ?_⟩
    · intro x hx
      rcases ZFSet.mem_union.mp hx with hx | hx
      · exact hp.sub hx
      obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp hx
      obtain ⟨k, y, rfl, -, -, hy⟩ := mem_pairs.mp hv
      have hy' : y < 2 := by rcases hy with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> decide
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mp hj ▸ hi,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega _, zfNat_mem_iff.mpr hy'⟩⟩
    · have hsub : dom (p ∪ T) ⊆ insert i (dom p) := by
        intro j hj
        obtain ⟨d, hd⟩ := mem_dom.mp hj
        rcases ZFSet.mem_union.mp hd with h | h
        · exact ZFSet.mem_insert_of_mem _ (mem_dom.mpr ⟨_, h⟩)
        exact ZFSet.mem_insert_iff.mpr (.inl (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).1))
      exact isCountableIn_of_subset (dom_mem hm) (insert_mem (trans hk hi) (dom_mem hp.mem))
        hsub (isCountableIn_insert (trans hk hi) (dom_mem hp.mem) hp.count)
    · intro j n b b' h₁ h₂
      rcases ZFSet.mem_union.mp h₁ with h₁ | h₁ <;> rcases ZFSet.mem_union.mp h₂ with h₂ | h₂
      · exact hp.unique h₁ h₂
      · exact (excl h₂ h₁).elim
      · exact (excl h₁ h₂).elim
      obtain ⟨-, k, y, rfl, rfl, -, -, hy⟩ := tr h₁
      obtain ⟨-, l, z, e, rfl, -, -, hz⟩ := tr h₂
      have := Forcing.zfNat_injective e
      subst l
      rcases hy with ⟨h, rfl⟩ | ⟨h, rfl⟩ <;> rcases hz with ⟨h', rfl⟩ | ⟨h', rfl⟩ <;> tauto
    · intro j m hm
      by_cases hj : j = i
      · subst j
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
        obtain ⟨k, hl, hw, he⟩ := hs m
        refine ⟨_, zfNat_mem_omega k, zfNat_mem_iff.mpr hl, fun b hb hx ↦ ?_⟩
        rcases ZFSet.mem_union.mp hx with hx | hx
        · exact (hr.holes k).mp hw _ hb hx
        obtain ⟨-, l, _, e, _, -, hnot, -⟩ := tr hx
        exact hnot (Forcing.zfNat_injective e ▸ he)
      obtain ⟨k, hk, hl, hf⟩ := hp.free j m hm
      exact ⟨k, hk, hl, fun b hb hx ↦ (ZFSet.mem_union.mp hx).elim
        (hf b hb) fun h ↦ hj (tr h).1⟩
  refine ⟨_, (product_le hk).mpr ⟨hq, hp, fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩,
    fun k hw he ↦ ?_⟩
  have aux (y : ℕ) (hy : P k y) : pair i (pair (zfNat k) (zfNat y)) ∈ p ∪ T :=
    ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
      MeasuredModel.pair_mem.mpr hy⟩))
  by_cases h : B k
  · exact ⟨_, aux 1 ⟨hw, he, .inl ⟨h, rfl⟩⟩, iff_of_true rfl h⟩
  exact ⟨_, aux 0 ⟨hw, he, .inr ⟨h, rfl⟩⟩, iff_of_false
    (fun e ↦ (by decide : 0 ≠ 1) (Forcing.zfNat_injective e)) h⟩

/-- All generics containing the new condition follow the same pattern on the given row. -/
theorem refine_row {hk : κ ∈ M} (hi : i ∈ κ) (hp : Cond M κ p) (hr : Row p i W X)
    (hw : Ar (reals M) (· ∈ W)) (hb : Blocks (reals M) W g a c)
    (ht : Graph (reals M) t) (hs : ∀ n, t n ≤ t (n + 1) ∧ t (n + 1) ≤ t n + modulus n) :
    ∃ q, (product hk).Le q p ∧ ∀ G, IsGeneric (product hk) G → q ∈ G →
      Follows W X (read (real hk G i)) a c t := by
  have h := arithClosed_reals (V := M)
  have he : Ar (reals M) (spare W a c t) := ar_mark h hw hb ht (by arith h)
  have ho : Ar (reals M) (ones W a c t) := ar_mark h hw hb ht (by arith h)
  obtain ⟨q, hq, hbits⟩ := add_bits (hk := hk) hi hp hr hw he ho (spares hb hs)
  refine ⟨_, hq, fun G hg hqG ↦ ⟨fun k hkw ↦ ?_, fun k hk hX ↦ ?_, fun k hk hne ↦ ?_⟩⟩
  · rw [hr.holes] at hkw
    unfold Free at hkw
    push Not at hkw
    obtain ⟨b, _, hb⟩ := hkw
    have hpG := hg.upward hqG hq.mem_right hq
    exact (bit hg hpG (zfNat_mem_omega k) hb).trans
      ⟨fun e ↦ (hr.bits k).mpr (e ▸ hb), fun hx ↦ hp.unique hb ((hr.bits k).mp hx)⟩
  · exact (hr.holes k).mp hk _ (zfNat_mem_iff.mpr (show 1 < 2 by decide)) ((hr.bits k).mp hX)
  · obtain ⟨b, hq, he⟩ := hbits k hk hne
    exact (bit hg hqG (zfNat_mem_omega k) hq).trans he

end TopologyByExample.OpenProblems.Resolved.Silver
