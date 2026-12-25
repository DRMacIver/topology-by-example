/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Preparation.Fresh
public import TopologyByExample.Forcing.Cichon.Preparation.Support

/-!
# Long escape sequences from the two directions of the matrix

A name is already present before some round and below some row. A Cohen
coordinate in every round, or in every row, therefore gives a sequence
escaping the name eventually for all four relations.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Cardinal

namespace TopologyByExample.Forcing.Preparation.Engine

variable {I L : Type u} [Zero L] {α β : Cardinal.{u}}
variable {D : Schedule I α.ord.ToType β.ord.ToType}
variable (E : Engine D.layout L) (hc : BooleanCCC (E.Val ⊤))
variable (ha : α.IsRegular) (hu : ℵ₀ < α) (hb : β.IsRegular) (hab : α ≤ β)

include hc ha hu hb hab

theorem escape_rounds (f : α.ord.ToType → I) (hf : ∀ i, D.age (f i) = i)
    (c : ∀ i, E.Cohen (f i)) (j : Fin 4) :
    Thinning.Escape (escape j) α (Set.univ : Set (RealName (E.Val ⊤))) := by
  refine ⟨fun i => (c i).read (show f i ∈ (⊤ : Window D.layout) from trivial),
    fun _ => trivial, ?_⟩
  intro x _
  obtain ⟨a, _, y, _, rfl, _⟩ := E.singleton_support hc ha hu hb hab x
  refine ⟨a, fun i hi => (c i).fresh le_top ?_ _ _ _⟩
  exact fun hm => hi.not_gt ((hf i) ▸ (show D.age (f i) < a from hm))

theorem escape_rows (f : β.ord.ToType → I) (hf : ∀ i, D.row (f i) = i)
    (c : ∀ i, E.Cohen (f i)) (j : Fin 4) :
    Thinning.Escape (escape j) β (Set.univ : Set (RealName (E.Val ⊤))) := by
  refine ⟨fun i => (c i).read (show f i ∈ (⊤ : Window D.layout) from trivial),
    fun _ => trivial, ?_⟩
  intro x _
  obtain ⟨_, r, _, y, _, rfl⟩ := E.singleton_support hc ha hu hb hab x
  refine ⟨r, fun i hi => (c i).fresh le_top ?_ _ _ _⟩
  exact fun hm => hi.not_gt ((hf i) ▸ (show D.row (f i) < r from hm))

end TopologyByExample.Forcing.Preparation.Engine
