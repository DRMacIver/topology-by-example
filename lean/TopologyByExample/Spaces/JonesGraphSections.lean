/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.JonesGraphBasic
public import TopologyByExample.Spaces.CDHBernsteinOpen

/-!
# Bernstein sections and the size of open subsets

On each horizontal line the graph meets every uncountable closed
set of first coordinates. Testing at another height shows that the
complement on that line has the same property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.JonesGraph

open Cardinal CDHBernstein

namespace Example

variable (A : Example)

/-- First coordinates at the given height. -/
def level (y : ℝ) : Set ℝ := {x | (x, y) ∈ A.graph}

private theorem level_meets (y : ℝ) {F : Set ℝ} (hc : IsClosed F) (hu : ¬F.Countable) :
    (F ∩ A.level y).Nonempty := by
  have hp : F ⊆ Prod.fst '' (F ×ˢ {y}) := fun x hx ↦ ⟨(x, y), ⟨hx, rfl⟩, rfl⟩
  obtain ⟨⟨x, z⟩, hx, hf, hz⟩ := A.hits _ (hc.prod isClosed_singleton) (fun h ↦ hu (h.mono hp))
  change z = y at hz
  subst z
  exact ⟨x, hf, hx⟩

theorem level_bernstein (y : ℝ) : Bernstein (A.level y) := by
  intro F hc hu
  refine ⟨A.level_meets y hc hu, ?_⟩
  obtain ⟨x, hx, hz⟩ := A.level_meets (y + 1) hc hu
  refine ⟨x, hx, fun hm ↦ ?_⟩
  have he : y + 1 = y + 0 :=
    (congrArg Prod.snd (A.single hz hm rfl)).trans (add_zero _).symm
  exact one_ne_zero (add_left_cancel he)

/-- A horizontal section is closed in the graph. -/
theorem level_embedding (y : ℝ) : ∃ e : A.level y → A.graph, IsClosedEmbedding e := by
  let e (x : A.level y) : A.graph := ⟨(x.val, y), x.property⟩
  have he : Continuous e := (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  refine ⟨e, IsEmbedding.of_comp he A.continuous_axis IsEmbedding.subtypeVal, ?_⟩
  have hr : range e = {x : A.graph | x.val.2 = y} := by
    ext x
    constructor
    · rintro ⟨x, rfl⟩
      rfl
    · intro h
      have ht : (x.val.1, y) = x.val := Prod.ext rfl (Eq.symm h)
      exact ⟨⟨x.val.1, ht.symm ▸ x.property⟩, Subtype.ext ht⟩
  rw [hr]
  exact isClosed_eq continuous_subtypeVal.snd continuous_const

theorem card : #A.graph = 𝔠 := (mk_congr A.axis).trans mk_real

theorem open_card {U : Set A.graph} (ho : IsOpen U) (hu : U.Nonempty) : #U = 𝔠 := by
  obtain ⟨x, hx⟩ := hu
  let f (t : A.level x.val.2) : A.graph := ⟨(t.val, x.val.2), t.property⟩
  have hf : Continuous f := (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  have hi : Injective f := fun _ _ h ↦ Subtype.ext (congrArg A.axis h)
  have hn : (f ⁻¹' U).Nonempty := ⟨⟨x.val.1, x.property⟩, hx⟩
  have hm := (A.level_bernstein _).open_card (ho.preimage hf) hn
  exact ((mk_set_le _).trans_eq A.card).antisymm
    (hm.symm.trans_le ((mk_image_eq_of_injOn f _ hi.injOn).symm.trans_le
      (mk_le_mk_of_subset (image_preimage_subset f U))))

end Example

end TopologyByExample.JonesGraph
