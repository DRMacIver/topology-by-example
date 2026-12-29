/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrRank.Bounds
public import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Cardinality of the subgroup of multiples

Translate each coset into the subgroup supplied by the local theorem.
On the multiples the resulting values, together with a finite coset
label, retain injectivity.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrRank

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)
open BohrLocal

open Cardinal hiding univ

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {f : D → E}

theorem finite_labels {A B C : Type} [Infinite A] [Finite B] (e : A → B × C)
    (hi : Injective e) : #A ≤ #C := by
  have : Infinite C := by
    refine ⟨fun hf ↦ ?_⟩
    exact not_injective_infinite_finite e hi
  calc
    #A ≤ #(B × C) := mk_le_of_injective hi
    _ = #B * #C := by simp
    _ ≤ #C * #C := mul_le_mul' (mk_le_aleph0.trans (aleph0_le_mk C)) le_rfl
    _ = #C := mul_eq_self (aleph0_le_mk C)

omit [AddCommGroup E] in
theorem compare (hi : Injective f) (q : ℕ) [Infinite (multiplesOf D q)]
    (M : AddSubgroup D) [M.FiniteIndex] {S : Set E} (h : ∀ x ∈ M, f (q • x) ∈ S) :
    #(multiplesOf D q) ≤ #S := by
  classical
  let π := QuotientAddGroup.mk' M
  let a := surjInv (show Surjective π from QuotientAddGroup.mk'_surjective M)
  have ha : RightInverse a π := rightInverse_surjInv _
  have hx (x : multiplesOf D q) : ∃ y : D, q • y = x.val := x.property
  choose u hu using hx
  let b (x) := π (u x)
  let v (x) := u x - a (b x)
  have hv (x) : v x ∈ M := by
    apply (QuotientAddGroup.eq_zero_iff (v x)).mp
    change π (u x - a (b x)) = 0
    rw [map_sub, ha, sub_eq_zero]
  let e (x) : (D ⧸ M) × S := (b x, ⟨f (q • v x), h _ (hv x)⟩)
  apply finite_labels e
  intro x y he
  have hb : b x = b y := congrArg Prod.fst he
  have hp : q • v x = q • v y := hi (congrArg (fun z ↦ z.2.val) he)
  unfold v at hp
  rw [smul_sub, smul_sub, hu, hu, hb] at hp
  exact Subtype.ext (sub_left_inj.mp hp)

theorem centered (hf : Matches f) (a : D) : Matches (fun x ↦ f (a + x) - f a) := by
  intro b v
  obtain ⟨n, y, hy⟩ := hf b (a + v)
  exact ⟨n, y, fun x hx ↦ by simp only [map_sub, ← add_assoc, hy x hx]⟩

theorem cardinal_multiples {N : ℕ} [NeZero N] (hD : ∀ x : D, N • x = 0)
    (hE : ∀ x : E, N • x = 0) (hf : Matches f) (hi : Injective f)
    (q : ℕ) [Infinite (multiplesOf D q)] : #(multiplesOf D q) ≤ #(multiplesOf E q) := by
  obtain ⟨M, _, hm⟩ := local_multiples hD hE (centered hf 0) (by simp) q
  have hi' : Injective (fun x ↦ f (0 + x) - f 0) := by
    intro x y h
    exact add_left_cancel (hi (sub_left_inj.mp h))
  exact compare hi' q M hm

end TopologyByExample.OpenProblems.Resolved.BohrRank
