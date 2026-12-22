/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableCoarsening
public import TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Topology.Baire.Lemmas

/-!
# Recovering a pointed space from a cocountable coarsening

For uncountable compact metrizable spaces the original homeomorphisms carrying
one chosen point to the other correspond to all homeomorphisms between the two
coarsenings. In the self-map case this identifies the homeomorphism group with
the stabiliser of the chosen point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.CocountableAt

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {p : Nonempty X → X} {q : Nonempty Y → Y}

/-- Away from the distinguished point the old neighbourhoods are unchanged. -/
theorem nhds_eq [T1Space X] [a : Nonempty X] {x : CocountableAt X p} (hx : x.val ≠ p a) :
    𝓝 x = map (includeX p) (𝓝 x.val) := by
  refine le_antisymm (fun s hs ↦ ?_) ((includeX p).continuous.tendsto x.val)
  obtain ⟨U, hU, ho, hu⟩ := mem_nhds_iff.mp (show (includeX p) ⁻¹' s ∈ 𝓝 x.val from hs)
  have hopen : IsOpen (val ⁻¹' (U \ {p a}) : Set (CocountableAt X p)) :=
    ⟨ho.sdiff isClosed_singleton, fun _ hm ↦ (hm.2 rfl).elim⟩
  exact mem_of_superset (hopen.mem_nhds ⟨hu, hx⟩) fun _ h ↦ hU h.1

/-- A pointed homeomorphism acts continuously on the two coarsenings. -/
theorem continuous_pointed [a : Nonempty X] [b : Nonempty Y] (e : X ≃ₜ Y)
    (he : e (p a) = q b) :
    Continuous (fun x : CocountableAt X p ↦ (mk (e x.val) : CocountableAt Y q)) := by
  refine continuous_def.mpr fun U hU ↦ ⟨hU.1.preimage e.continuous, fun _ hp ↦ ?_⟩
  have hq : mk (q b) ∈ U := by rw [← he]; exact hp
  exact (hU.2 b hq).preimage e.injective

/-- A homeomorphism preserving the chosen points acts on the two coarsenings. -/
def coarsen [a : Nonempty X] [b : Nonempty Y] (e : X ≃ₜ Y) (he : e (p a) = q b) :
    CocountableAt X p ≃ₜ CocountableAt Y q where
  toFun x := mk (e x.val)
  invFun y := mk (e.symm y.val)
  left_inv x := congrArg mk (e.symm_apply_apply x.val)
  right_inv y := congrArg mk (e.apply_symm_apply y.val)
  continuous_toFun := continuous_pointed e he
  continuous_invFun := continuous_pointed e.symm (by rw [← he, e.symm_apply_apply])

variable [CompactSpace X] [MetrizableSpace X] [CompactSpace Y] [MetrizableSpace Y]

/-- Every homeomorphism of coarsenings is a homeomorphism of the original spaces. -/
def restore (e : CocountableAt X p ≃ₜ CocountableAt Y q) : X ≃ₜ Y where
  toFun x := (e (mk x)).val
  invFun y := (e.symm (mk y)).val
  left_inv x := congrArg val (e.symm_apply_apply (mk x))
  right_inv y := congrArg val (e.apply_symm_apply (mk y))
  continuous_toFun := continuous_val_comp (e.continuous.comp (includeX p).continuous)
  continuous_invFun := continuous_val_comp (e.symm.continuous.comp (includeX q).continuous)

/-- For an uncountable compact metrizable space, first countability fails precisely
at the chosen point of the coarsening. -/
theorem firstCountable_iff [Uncountable X] (x : CocountableAt X p) :
    IsCountablyGenerated (𝓝 x) ↔ x.val ≠ p inferInstance := by
  constructor
  · intro hc he
    apply not_countable (α := X)
    apply countable_of_gdelta (p := p)
    intro y
    have : IsCountablyGenerated (𝓝 y) := by
      by_cases hy : y.val = p inferInstance
      · rw [show y = x from congrArg mk (hy.trans he.symm)]
        exact hc
      · rw [nhds_eq hy]
        infer_instance
    have : UniqueSequentialLimitsSpace (CocountableAt X p) := uniqueSequentialLimits
    have : T1Space (CocountableAt X p) := t1Space_of_uniqueSequentialLimitsSpace
    obtain ⟨U, ho, hb⟩ := (nhds_basis_opens y).exists_antitone_subbasis
    rw [← biInter_basis_nhds hb.toHasBasis]
    exact .biInter (to_countable {_n : ℕ | True}) fun n _ ↦ (ho n).2.isGδ
  · intro hx
    rw [nhds_eq hx]
    infer_instance

variable [Uncountable X] [Uncountable Y]

/-- Homeomorphisms between coarsenings preserve the chosen point. -/
theorem restore_point (e : CocountableAt X p ≃ₜ CocountableAt Y q) :
    restore e (p inferInstance) = q inferInstance := by
  let x : CocountableAt X p := mk (p inferInstance)
  by_contra h
  have : IsCountablyGenerated (𝓝 (e x)) := (firstCountable_iff (e x)).mpr h
  have hc : IsCountablyGenerated (map e.symm (𝓝 (e x))) := inferInstance
  rw [e.symm_map_nhds_eq] at hc
  exact (firstCountable_iff x).mp hc rfl

/-- The coarsenings are homeomorphic precisely when the pointed spaces are. -/
theorem homeomorphic_iff :
    Nonempty (CocountableAt X p ≃ₜ CocountableAt Y q) ↔
      ∃ e : X ≃ₜ Y, e (p inferInstance) = q inferInstance :=
  ⟨fun ⟨e⟩ ↦ ⟨restore e, restore_point e⟩, fun ⟨e, he⟩ ↦ ⟨coarsen e he⟩⟩

/-- The subgroup of homeomorphisms fixing a point. -/
def stabiliser (x : X) : Subgroup (X ≃ₜ X) where
  carrier := {e | e x = x}
  one_mem' := rfl
  mul_mem' {e f} he hf := (congrArg e (show f x = x from hf)).trans he
  inv_mem' {e} he := e.symm_apply_eq.mpr (Eq.symm he)

/-- The homeomorphism group of the coarsening identifies, on the same points,
with the original stabiliser. -/
def stabiliserEquiv (p : Nonempty X → X) :
    (CocountableAt X p ≃ₜ CocountableAt X p) ≃* stabiliser (p inferInstance) where
  toFun e := ⟨restore e, restore_point e⟩
  invFun e := coarsen e.val e.property
  left_inv e := by ext; rfl
  right_inv e := by apply Subtype.ext; ext; rfl
  map_mul' _ _ := by apply Subtype.ext; ext; rfl

/-- The stabiliser acts by the very same permutations. -/
theorem stabiliserEquiv_apply (e : CocountableAt X p ≃ₜ CocountableAt X p) (x : X) :
    (stabiliserEquiv p e).val x = (e (mk x)).val := rfl

end TopologyByExample.CocountableAt
