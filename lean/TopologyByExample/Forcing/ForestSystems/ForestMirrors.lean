/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.ForestSystems.Double
public import TopologyByExample.Forcing.ForestSystems.Forest
public import TopologyByExample.Forcing.ForestSystems.ForestIso
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Mirrors for the forest of side nodes

A system whose domain is the forest in the first submodel can be mirrored using the given
isomorphism. For each node of the system, a condition inside the submodel supplies its image
and all predecessors of that image.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel ProperIteration PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K₁ K₂ h p : ZFSet.{u}}

/-- The isomorphism mirrors a system whose domain consists of the forest nodes of the first
submodel, provided each of those nodes occurs in some system of that submodel. -/
theorem mirrors_forest (H : IsoPair V θ K₁ K₂ h)
    (hC : conds V (forestNodes V) (forestOrder V) ∈ K₁)
    (hfix : apply h (conds V (forestNodes V) (forestOrder V)) =
      conds V (forestNodes V) (forestOrder V))
    (hdom : ∀ x, InDom p x ↔ x ∈ forestNodes V ∧ x ∈ K₁)
    (hcover : ∀ x ∈ forestNodes V, x ∈ K₁ →
      ∃ q ∈ conds V (forestNodes V) (forestOrder V), q ∈ K₁ ∧ InDom q x) :
    Mirrors (forestNodes V) (forestOrder V) p h := by
  have hF : forestNodes V ∈ V := forestNodes_mem
  have hsystems {x} (hx : InDom p x) : ∃ q ∈ K₁,
      IsSys (forestNodes V) (forestOrder V) q ∧
      IsSys (forestNodes V) (forestOrder V) (apply h q) ∧ InDom q x := by
    obtain ⟨hxT, hxK⟩ := (hdom x).mp hx
    obtain ⟨q, hq, hqK, hqx⟩ := hcover x hxT hxK
    have hq' := hfix ▸ (H.mem_iff hqK hC).mp hq
    exact ⟨q, hqK, (mem_conds hF).mp hq |>.2, (mem_conds hF).mp hq' |>.2, hqx⟩
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro x hx
    obtain ⟨q, hqK, hq, hq', hqx⟩ := hsystems hx
    obtain ⟨j, E, a, hn, hxE⟩ := (isSys_inDom_map_iff H hF hqK hq).mpr ⟨x, hqx, rfl⟩
    exact hq'.sub hn hxE
  · intro x y hx hy he
    exact H.inj ((hdom x).mp hx).2 ((hdom y).mp hy).2 he
  · intro x y hx hy hxy
    obtain ⟨hxT, hxK⟩ := (hdom x).mp hx
    obtain ⟨hyT, hyK⟩ := (hdom y).mp hy
    exact mem_forestOrder.mpr ⟨hxT, hyT, (nodeLe_map_iff H hxK hyK).mpr
      (mem_forestOrder.mp hxy).2.2⟩
  · intro x y hx hy hxy
    obtain ⟨hxT, hxK⟩ := (hdom x).mp hx
    obtain ⟨hyT, hyK⟩ := (hdom y).mp hy
    exact nodeLe_cross_fix H (forestNodes_subset hxT) (forestNodes_subset hyT) hxK hyK
      (hxy.imp (fun h ↦ (mem_forestOrder.mp h).2.2) (fun h ↦ (mem_forestOrder.mp h).2.2))
  · intro x y hx hy hyx
    obtain ⟨q, hqK, hq, hq', hqx⟩ := hsystems hx
    have hxq := (isSys_inDom_map_iff H hF hqK hq).mpr ⟨x, hqx, rfl⟩
    obtain ⟨z, hz, he⟩ := (isSys_inDom_map_iff H hF hqK hq).mp (hq'.down hxq hy hyx)
    have hzK := inDom_mem_submodel H.model₁ hF hqK hq hz
    obtain ⟨j, E, a, hn, hzE⟩ := hz
    exact ⟨z, (hdom z).mpr ⟨hq.sub hn hzE, hzK⟩, he⟩

assert_standard_axioms mirrors_forest

end TopologyByExample.Forcing.CompactLSpaces
