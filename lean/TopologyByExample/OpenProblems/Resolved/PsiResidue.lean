/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.PsiLocal
import TopologyByExample.OpenProblems.Resolved.PsiCard
import Mathlib.Tactic.Linarith

/-!
# A minimal supply of labels for successive compact sets

For each compact H, collect the labels available on the compact pieces
after requiring the tests to vanish on H. Minimize the cardinality of
this collection. At the minimizing H there are enough labels to encode
all functions vanishing on H. No subsequent enlargement to a compact set
can decrease that cardinality.

To code these functions, map X into a product by all of them at once.
The image is again Lindelöf Σ, so the separating-family bound applies
without any need to identify the quotient topology.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.PsiLift

variable {X I A : Type} [TopologicalSpace X]

/-- The part of a continuous function still to be encoded after fixing
its values on H. -/
public abbrev Residue (H : Set X) := {f : CpSpace X // ∀ x ∈ H, f.val x = 0}

private theorem sigma_image {Y : Type} [TopologicalSpace Y] [T35Space Y]
    (h : IsLindelofSigmaSpace X) {f : X → Y} (hf : Continuous f) (hs : Function.Surjective f) :
    IsLindelofSigmaSpace Y := by
  obtain ⟨-, K, M, tK, tM, F, φ, hK, hT, hM, hm, hF, hp, ho⟩ := h
  exact ⟨inferInstance, K, M, tK, tM, F, f ∘ φ, hK, hT, hM, hm, hF, hf.comp hp, hs.comp ho⟩

private theorem encode_residue [Infinite I] (hx : IsLindelofSigmaSpace X)
    (H : Set X) (v : I → Residue H)
    (h : ∀ x y, (∀ i, (v i).val.val x = (v i).val.val y) →
      ∀ r : Residue H, r.val.val x = r.val.val y) :
    Nonempty (Residue H ↪ (ℕ → I) × ℝ) := by
  let e (x : X) (r : Residue H) := r.val.val x
  have he : Continuous e := continuous_pi fun r ↦ r.val.property
  have hs : IsLindelofSigmaSpace (range e) :=
    sigma_image hx he.rangeFactorization rangeFactorization_surjective
  let f (r : Residue H) : CpSpace (range e) :=
    ⟨fun z ↦ z.val r, (continuous_apply r).comp continuous_subtypeVal⟩
  have hf : Function.Injective f := by
    intro r s heq
    exact Subtype.ext (Subtype.ext (funext fun x ↦
      congrArg (fun g : CpSpace (range e) ↦ g.val (rangeFactorization e x)) heq))
  have sep : ∀ x y : range e, (∀ i, (f (v i)).val x = (f (v i)).val y) → x = y := by
    rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩ heq
    exact Subtype.ext (funext (h x y heq))
  obtain ⟨c⟩ := PsiLabels.card_bound hs (fun i ↦ (f (v i)).val) (fun i ↦ (f (v i)).property) sep
  exact ⟨(⟨f, hf⟩ : Residue H ↪ CpSpace (range e)).trans c⟩

variable (K : A → Set X) (F : ∀ H : Piece X, ∀ a, Local H.val (K a))

private theorem code [Nonempty A] (hx : IsLindelofSigmaSpace X)
    (hv : ∀ x y, ∃ a, x ∈ K a ∧ y ∈ K a) (H : Piece X) :
    Nonempty (Residue H.val ↪ (ℕ → Alphabet K F H) × ℝ) := by
  obtain ⟨a⟩ := ‹Nonempty A›
  obtain ⟨b, -⟩ := (F H a).approx ⟨fun _ ↦ 0, continuous_const⟩ (fun _ _ ↦ rfl) 1 zero_lt_one
  have : Infinite (Alphabet K F H) :=
    Infinite.of_injective (fun n : ℕ ↦ (⟨a, n, b⟩ : Alphabet K F H))
      fun _ _ he ↦ congrArg (fun j : Alphabet K F H ↦ j.2.1) he
  let v (j : Alphabet K F H) : Residue H.val :=
    ⟨(F H j.1).eval j.2.2, (F H j.1).zero j.2.2⟩
  apply encode_residue hx H.val v
  intro x y he r
  obtain ⟨i, hi, hj⟩ := hv x y
  by_contra hn
  have hu := abs_pos.mpr (sub_ne_zero.mpr hn)
  obtain ⟨d, hd⟩ := (F H i).approx r.val r.property (|r.val.val x - r.val.val y| / 3)
    (by positivity)
  have eq : ((F H i).eval d).val x = ((F H i).eval d).val y := he ⟨i, 0, d⟩
  have h₁ := hd x hi
  have h₂ := hd y hj
  rw [eq] at h₁
  have ht := abs_sub_le (r.val.val x) (((F H i).eval d).val y) (r.val.val y)
  rw [abs_sub_comm (((F H i).eval d).val y)] at ht
  linarith

/-- Choose the initial compact set so that subsequent stages always
have enough labels for an injective encoding. -/
public theorem smallest [Nonempty A] (hx : IsLindelofSigmaSpace X)
    (hv : ∀ x y, ∃ a, x ∈ K a ∧ y ∈ K a) :
    ∃ H : Piece X, (∀ B : Piece X, #(Alphabet K F H) ≤ #(Alphabet K F B)) ∧
      Nonempty (Residue H.val ↪ (ℕ → Alphabet K F H) × ℝ) := by
  let S := range fun H : Piece X ↦ #(Alphabet K F H)
  have hn : S.Nonempty := ⟨_, mem_range_self (⟨∅, isCompact_empty⟩ : Piece X)⟩
  obtain ⟨H, he⟩ := csInf_mem hn
  exact ⟨H, fun B ↦ he.trans_le (csInf_le' (show #(Alphabet K F B) ∈ S from
    mem_range_self _)), code K F hx hv H⟩

end TopologyByExample.OpenProblems.Resolved.PsiLift
