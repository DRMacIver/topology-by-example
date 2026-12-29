/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Duplicate

/-!
# Omitting all high rows simultaneously

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel Elementary

variable {M : CTM.{u}} {B : Book M} {α β R e T A θ K δ ξ m i t : ZFSet.{u}}
  {ι : Type} {G : ι → Set ZFSet.{u}} {c : ι → Bool} {p q : ι → ZFSet.{u}}

variable {hα : B.Index α}

/-- Weak realisation for arbitrary finite families suffices to exclude all high rows
from the other models. The list of names is countable in the ambient universe. -/
theorem Weak.fresh [Finite ι] [Nonempty ι] (hw : Weak B e T A K ξ m hα)
    (h : Setup B R e T A) (hpos : ∅ ∈ α)
    (hp : ∀ i, p i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c p) :
    ∃ G, Realises B e T A K ξ m c hα p G ∧ Fresh B T K α G := by
  let J := ι × ι × M.carrier × M.carrier
  let _ : Countable M.carrier := M.countable.to_subtype
  let _ : Countable J := by unfold J; infer_instance
  let D (k : J) (q : ι → ZFSet.{u}) : Prop :=
    k.1 ≠ k.2.1 → k.2.2.1.val ∈ aleph1In M.carrier → k.2.2.1.val ∉ K →
      IsName (fsDomain M.carrier α) k.2.2.2.val →
        Avoid B T hα k.2.2.1.val k.2.2.2.val (q k.1) (q k.2.1)
  have dense (x) (hx : ∀ i, x i ∈ fsDomain M.carrier α) (ha : Aligned B e T A K ξ m c x)
      (k : J) : ∃ y, (∀ i, (B.poset hα).Le (y i) (x i)) ∧ Aligned B e T A K ξ m c y ∧ D k y := by
    rcases k with ⟨i, j, ⟨η, -⟩, ⟨τ, ht⟩⟩
    by_cases good : i ≠ j ∧ η ∈ aleph1In M.carrier ∧ η ∉ K ∧ IsName (fsDomain M.carrier α) τ
    · obtain ⟨hij, hη, hk, hn⟩ := good
      obtain ⟨y, hy, hal, hav⟩ := hw.avoid h hpos hx ha hij hη hk ht hn
      exact ⟨y, hy, hal, fun _ _ _ _ ↦ hav⟩
    exact ⟨x, fun i ↦ (B.poset hα).le_refl _ (hx i), ha, fun hij hη hk hn ↦
      (good ⟨hij, hη, hk, hn⟩).elim⟩
  obtain ⟨G, hg, hD⟩ := (hw.tests c).realise D dense hp ha
  refine ⟨G, hg, fun i j hij η hη hk x hx hr hx' ↦ ?_⟩
  obtain ⟨τ, ht, hn, rfl⟩ := hx'
  obtain ⟨q, hq, hv⟩ := hD (i, j, ⟨η, trans aleph1In_mem hη⟩, ⟨τ, ht⟩)
  exact hv hij hη hk hn _ _ (hg.generic i) (hg.generic j) (hq i) (hq j) hx hr

end TopologyByExample.Forcing.FreeQSet
