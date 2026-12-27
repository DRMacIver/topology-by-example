/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames

/-!
# Countable products of spaces of binary functions with countable supports

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.PointGames

/-- Countably many binary functions of countable support together define
one point of a real Σ-product, with the same subspace topology. -/
theorem binary_product {J I : Type} [Countable J] (X : J → Set (I → Bool))
    (hs : ∀ j, ∀ x ∈ X j, {i | x i = true}.Countable) :
    EmbedsInWGroup (∀ j, ↥(X j)) := by
  let f : (∀ j, ↥(X j)) → J × I → Bool := fun x d ↦ (x d.1).val d.2
  have he : IsEmbedding f :=
    _root_.Homeomorph.piCurry.symm.isEmbedding.comp
      (IsEmbedding.piMap (fun _ ↦ IsEmbedding.subtypeVal))
  let bit : Bool → ℝ := fun b ↦ if b then 1 else 0
  have hb : IsEmbedding bit :=
    (continuous_of_discreteTopology : Continuous bit).isClosedEmbedding
      (by intro a b; cases a <;> cases b <;> simp [bit]) |>.isEmbedding
  let g := fun x d ↦ bit (f x d)
  have hg : IsEmbedding g := (IsEmbedding.piMap fun _ ↦ hb).comp he
  have hsmall (x) : {d | g x d ≠ 0}.Countable := by
    refine (countable_iUnion fun j ↦
      (hs j (x j).val (x j).property).image (Prod.mk j)).mono ?_
    rintro ⟨j, i⟩ hi
    exact mem_iUnion.mpr ⟨j, i, by simpa [g, f, bit] using hi, rfl⟩
  obtain ⟨e, he⟩ := lift_sigma hg hsmall
  have := sigma_wgroup (Γ := J × I)
  exact EmbedsInWGroup.of_embedding he

end TopologyByExample.PointGames
