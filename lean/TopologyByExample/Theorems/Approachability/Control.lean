/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Approachability.StageReturn

/-!
# Approachability from closed record codes

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Approachability

open Set

open Record Expr CantorColouring

variable {L : Type} [LinearOrder L] [WellFoundedLT L] {f : Table L} {m a g d : L}

open Cardinal Order

/-- The input sets consist of finite words from the base interval. -/
def Inputs (m : L) (V : ℕ → Set (List (Record L))) (μ : Cardinal) : Prop :=
  (∀ n, #(V n) < μ) ∧ (∀ n, ∀ v ∈ V n, Inside (Iic (mark m)) v) ∧
    ∀ v, Inside (Iic (mark m)) v → ∃ n, v ∈ V n

variable {I : Index f m} {F : Set L → L} {V : ℕ → Set (List (Record L))}
    {μ : Cardinal}

/-- The set decoded by a particular record. -/
def Index.smallSet (I : Index f m) (V : ℕ → Set (List (Record L))) (d : L)
    (t : Record L) (n k : ℕ) : Set L :=
  extract (I.scale d) d k (V n) (fun x v ↦ (f t).answer (x :: v))

/-- Closure under the given function for all the decoded sets. -/
def Index.Controls (I : Index f m) (F : Set L → L) (V : ℕ → Set (List (Record L)))
    (a : L) : Prop :=
  ∀ d < a, ∀ t < mark a, ∀ n k, F (I.smallSet V d t n k) < a

theorem FirstStage.ready (h : FirstStage f m a g) (hf : Complete f)
    (hc : ∀ k : Tag, (Iic k).Countable) (hv : Inputs m V μ) (hi : I.Controls F V a) :
    Ready h.root (I.scale a) μ F V := by
  refine ⟨h.lt, keys_below, fun d hd _ ↦ (I.spec d hd).onto, hv.2.2, hv.1, ?_⟩
  intro d hd hl n k P hp
  obtain ⟨t, ht, he⟩ := h.graph hf hc hp
  have he' : extract (I.scale a) d k (V n) P = I.smallSet V d t n k := by
    ext y
    constructor
    · rintro ⟨x, hx, v, hmem, hu, hr, rfl⟩
      exact ⟨x, hx, v, hmem, hu, (he x hx v hu (hv.2.1 _ _ hmem)).mpr hr, rfl⟩
    · rintro ⟨x, hx, v, hmem, hu, hr, rfl⟩
      exact ⟨x, hx, v, hmem, hu, (he x hx v hu (hv.2.1 _ _ hmem)).mp hr, rfl⟩
  rw [he']
  exact hi _ hl _ ht n k

theorem FirstStage.approached (h : FirstStage f m a g) (hf : Complete f)
    (hc : ∀ k : Tag, (Iic k).Countable) (hv : Inputs m V μ)
    (ht : I.ClosedAt a) (hi : I.Controls F V a) (ha : ℵ₀ < cof (Iio a)) :
    Approached μ F a := by
  obtain ⟨p, hp, hr⟩ := h.returns hf ht
  have hg := of_returns (h.system hf hc) (d := mark g) Subset.rfl hp hr
  exact hg.approached (h.ready hf hc hv hi) ha

end TopologyByExample.Approachability
