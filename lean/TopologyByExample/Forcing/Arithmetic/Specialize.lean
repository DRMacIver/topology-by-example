/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Uniform

/-!
# Specialising a uniform arithmetic definition

A uniform definition used as a recursion step also works when making arithmetic
choices inside the ground model. This avoids proving the same formula twice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PartitionTight

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {α : Type*} [Primcodable α]

/-- Fix both parameters to obtain an arithmetic definition in the model's reals. -/
theorem UAr.specialize {R : Set ℕ → Set ℕ → α → Prop} (h : UAr V R)
    {G U : Set ℕ} (hG : G ∈ reals V) (hU : U ∈ reals V) : Ar (reals V) (R G U) := by
  obtain ⟨P, hP, he⟩ := h
  change natSet G ∈ V at hG
  change natSet U ∈ V at hU
  exact mem_reals (P := P (natSet G) (natSet U)) (by zfdef [hP]) (he G U hG hU)

/-- The condition of having no repeated entries is uniform in the model. -/
theorem UAr.nodup : UAr V fun _ _ (L : List α) ↦ L.Nodup := by
  have h : UAr V fun _ _ (L : List α) ↦
      ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]? := by uarith
  exact h.of_iff fun _ _ L ↦ List.nodup_iff_getElem?_ne_getElem?.symm

/-- The same test works in an arbitrary arithmetically closed family. -/
theorem Ar.nodup {𝒩 : Set (Set ℕ)} (h𝒩 : ArithClosed 𝒩) :
    Ar 𝒩 fun L : List α ↦ L.Nodup := by
  have h : Ar 𝒩 fun L : List α ↦
      ∀ i j : ℕ, i < j → j < L.length → ¬ L[i]? = L[j]? := by arith h𝒩
  exact h.of_iff fun L ↦ List.nodup_iff_getElem?_ne_getElem?.symm

end TopologyByExample.Forcing.PartitionTight
