/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomFree.Proposals
public import TopologyByExample.Forcing.RandomFree.Columns

/-!
# The union of labels in a stage filter

Every finite subset of the union of the labels on a directed filter
occurs in one label. High labels are dense, so the union is cofinal
in the first uncountable ordinal.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

local notation "W" => aleph1In V

variable {T R S H : ZFSet.{u}}

private theorem common_label {l : ZFSet.{u}} (hH : H ⊆ W) (h0 : ∅ ∈ H)
    (hd : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hm : ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair η ξ ∈ R → ∀ x ∈ W,
      ZFSet.pair ξ x ∈ l → ZFSet.pair η x ∈ l)
    {s : Set ZFSet.{u}} (hs : s.Finite) (hx : ∀ x ∈ s, x ∈ W ∧ ∃ ξ ∈ H, ZFSet.pair ξ x ∈ l) :
    ∃ ξ ∈ H, ∀ x ∈ s, ZFSet.pair ξ x ∈ l := by
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨∅, h0, by simp⟩
  | @insert x s _ _ ih =>
    obtain ⟨hxW, ξ, hξ, hξx⟩ := hx x (.inl rfl)
    obtain ⟨η, hη, hηs⟩ := ih fun y hy ↦ hx y (.inr hy)
    obtain ⟨ζ, hζ, h₁, h₂⟩ := hd ξ hξ η hη
    refine ⟨ζ, hζ, fun y hy ↦ ?_⟩
    rcases hy with rfl | hy
    · exact hm _ (hH hξ) _ (hH hζ) h₁ _ hxW hξx
    · exact hm _ (hH hη) _ (hH hζ) h₂ _ (hx y (.inr hy)).1 (hηs y hy)

/-- The union of the labels of a stage-generic filter is unbounded and has
only good finite subsets in the final model. -/
theorem read_labels {N : Set ZFSet.{u}} [TransitiveModel N] (hsub : N ⊆ V) (hw : W ∈ N)
    (hl : Labelled N W R S)
    (hs : ∀ β ∈ W, ∀ s : ZFSet.{u}, s ⊆ W → (∀ x ∈ s, ZFSet.pair β x ∈ S) → Good V T s)
    (hh : H ∈ V) (hH : H ⊆ W) (h0 : ∅ ∈ H)
    (hd : ∀ ξ ∈ H, ∀ η ∈ H, ∃ ζ ∈ H, ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R)
    (hgen : ∀ D ∈ N, (∀ ξ ∈ W, ∃ η ∈ D, η ∈ W ∧ ZFSet.pair η ξ ∈ R) → ∃ ξ ∈ H, ξ ∈ D) :
    ∃ X ∈ V, X ⊆ W ∧ IsCofinalAleph1In V X ∧ ∀ s ∈ finSubsetsIn V W, s ⊆ X → Good V T s := by
  obtain ⟨l, hl, ht, hm, hu⟩ := hl
  have hlv := hsub hl
  let X := ZFSet.sep (fun x ↦ ∃ ξ ∈ H, ZFSet.pair ξ x ∈ l) W
  have hv : X ∈ V := sep_mem_of_definable (by zfdef) aleph1In_mem
  refine ⟨X, hv, ZFSet.sep_subset, ?_, ?_⟩
  · intro γ hγ
    have hγn := trans hw hγ
    let D := ZFSet.sep (fun ξ ↦ ∃ x ∈ W, γ ∈ x ∧ ZFSet.pair ξ x ∈ l) W
    have hD : D ∈ N := sep_mem_of_definable (by zfdef) hw
    obtain ⟨ξ, hξ, hh⟩ := hgen D hD fun ρ hρ ↦ by
      obtain ⟨η, hη, h, hx⟩ := hu γ hγ ρ hρ
      exact ⟨η, ZFSet.mem_sep.mpr ⟨hη, hx⟩, hη, h⟩
    obtain ⟨-, x, hx, hγx, hξx⟩ := ZFSet.mem_sep.mp hh
    exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, ξ, hξ, hξx⟩, hγx⟩
  · intro s hfin hsx
    obtain ⟨hss, hsf⟩ := (mem_finSubsetsIn_iff aleph1In_mem).mp hfin
    obtain ⟨ξ, hξ, hξs⟩ := common_label hH h0 hd hm hsf fun _ hx ↦ ZFSet.mem_sep.mp (hsx hx)
    obtain ⟨β, hβ, hβξ⟩ := ht _ (hH hξ)
    exact hs β hβ s hss fun x hx ↦ hβξ x (hss hx) (hξs x hx)

end TopologyByExample.Forcing.RandomFree
