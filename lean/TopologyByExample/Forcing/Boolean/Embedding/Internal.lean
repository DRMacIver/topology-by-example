/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Embedding.Codes

/-!
# Restriction to the internal Boolean algebras

The induced Boolean map is itself coded in the model. Its restriction is
a bounded lattice embedding between the internal algebras. Joins of
families coded in the model are least upper bounds in both algebras.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel ForcingPoset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q R : ForcingPoset M}
  (i : CompleteEmbedding P Q) {X Y s : ZFSet.{u}}

/-- Graph of the code map, restricted to specified carriers. -/
def graph (X Y : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun s t ↦ t = i.mapCode s) X Y

theorem graph_mem (hX : X ∈ M) (hY : Y ∈ M) : i.graph X Y ∈ M :=
  pairSep_mem i.mapCode_definable hX hY

theorem graph_isFunc (h : ∀ {s}, s ∈ X → i.mapCode s ∈ Y) :
    ZFSet.IsFunc X Y (i.graph X Y) := by
  constructor
  · intro _ hz
    obtain ⟨s, hs, t, ht, rfl, _⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩
  · intro s hs
    refine ⟨_, ZFSet.mem_pairSep.mpr ⟨s, hs, _, h hs, rfl, rfl⟩, fun _ ht ↦ ?_⟩
    obtain ⟨_, _, _, _, he, h'⟩ := ZFSet.mem_pairSep.mp ht
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h'

theorem graph_apply (h : ∀ {s}, s ∈ X → i.mapCode s ∈ Y) (hs : s ∈ X) :
    apply (i.graph X Y) s = i.mapCode s :=
  apply_eq_of_mem (isFunction_of_isFunc (i.graph_isFunc h))
    (ZFSet.mem_pairSep.mpr ⟨_, hs, _, h hs, rfl, rfl⟩)

/-- The full graph on the internal Boolean algebras belongs to the ground model. -/
theorem regular_graph_mem : i.graph P.regularCodes Q.regularCodes ∈ M :=
  i.graph_mem P.regularCodes_mem Q.regularCodes_mem

theorem regular_graph_injection :
    IsInjection P.regularCodes Q.regularCodes (i.graph P.regularCodes Q.regularCodes) := by
  refine isInjection_of_apply_inj (i.graph_isFunc i.mapCode_regular) ?_
  intro s hs t ht h
  rw [i.graph_apply i.mapCode_regular hs, i.graph_apply i.mapCode_regular ht] at h
  obtain ⟨a, _, rfl⟩ := P.mem_regularCodes.mp hs
  obtain ⟨b, _, rfl⟩ := P.mem_regularCodes.mp ht
  rw [mapCode_openCode, mapCode_openCode] at h
  exact congrArg P.openCode (i.values_injective (Q.openCode_injective h))

/-- The map induced on regular opens belonging to the ground model. -/
def internalHom : BoundedLatticeHom P.completion Q.completion where
  toFun a := ⟨i.values a.val, i.values_mem a.property⟩
  map_bot' := Subtype.ext (map_bot i.values)
  map_top' := Subtype.ext (map_top i.values)
  map_inf' _ _ := Subtype.ext (map_inf i.values _ _)
  map_sup' _ _ := Subtype.ext (map_sup i.values _ _)

@[simp]
theorem internalHom_val (a : P.completion) : (i.internalHom a).val = i.values a.val := rfl

theorem internalHom_injective : Function.Injective i.internalHom :=
  fun _ _ h ↦ Subtype.ext (i.values_injective (congrArg Subtype.val h))

@[simp]
theorem internalHom_id (P : ForcingPoset M) :
    (id P).internalHom = BoundedLatticeHom.id P.completion := by
  refine BoundedLatticeHom.ext fun a ↦ Subtype.ext ?_
  rw [internalHom_val, values_id, CompleteLatticeHom.id_apply]
  rfl

@[simp]
theorem internalHom_comp (j : CompleteEmbedding Q R) :
    (j.comp i).internalHom = j.internalHom.comp i.internalHom := by
  refine BoundedLatticeHom.ext fun a ↦ Subtype.ext ?_
  rw [internalHom_val, values_comp, CompleteLatticeHom.comp_apply]
  rfl

/-- Every coded family has a least upper bound preserved by the internal embedding. -/
theorem internalHom_join {S : Set P.completion} {F : ZFSet.{u}} (hFM : F ∈ M)
    (hF : ∀ s, s ∈ F ↔ ∃ a ∈ S, P.openCode a.val = s) :
    ∃ a : P.completion, IsLUB S a ∧ IsLUB (i.internalHom '' S) (i.internalHom a) := by
  let U : Set P.Values := Subtype.val '' S
  have hu (s) : s ∈ F ↔ ∃ a ∈ U, P.openCode a = s := by
    rw [hF, Set.exists_mem_image]
  let b : P.completion := ⟨_, sSup_mem_completion hFM hu⟩
  have hb : IsLUB S b := by
    constructor
    · intro a ha
      change a.val ≤ sSup U
      exact le_sSup (Set.mem_image_of_mem _ ha)
    · intro c hc
      change sSup U ≤ c.val
      apply sSup_le
      rintro _ ⟨_, ha, rfl⟩
      exact hc ha
  refine ⟨b, hb, ?_, ?_⟩
  · rintro _ ⟨a, ha, rfl⟩
    exact OrderHomClass.mono i.internalHom (hb.1 ha)
  intro c hc
  change i.values (sSup U) ≤ c.val
  rw [map_sSup]
  apply sSup_le
  rintro _ ⟨_, ⟨a, ha, rfl⟩, rfl⟩
  exact hc (Set.mem_image_of_mem _ ha)

end TopologyByExample.Forcing.CompleteEmbedding
