/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBranch.Link

/-!
# Definability of the map from the quotient to the region forcing

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBranch

open TransitiveModel

open CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {G H K : Set ZFSet.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X a b c x t s T E F Y S L D : ZFSet.{u}}

namespace Link

variable {I : C.Iter f (insert j j)} (B : Link I U X)

open RandomGuess (checks checks_mem mem_checks)

/-- Evaluate membership in a pool name using only the prefix filter as
an internal set. -/
theorem mem_val {P : ForcingPoset M.carrier} (ho : P.one = ∅) (hg : IsGeneric P G)
    (ha : a ∈ pool M.carrier P.P) :
    x ∈ val G a ↔ ∃ u ∈ genericSet P G, ZFSet.pair (check ∅ x) u ∈ a := by
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  have h := prod_mem (checks_mem (empty_mem M.carrier) (nodes_mem aleph1In_mem)) P.P_mem
  have hs := ((mem_powersetIn h).mp ha).2
  constructor
  · intro h
    obtain ⟨c, u, hu, hug, he⟩ := Forcing.mem_val.mp h
    obtain ⟨t, -, rfl⟩ := mem_checks.mp (ZFSet.pair_mem_prod.mp (hs hu)).1
    rw [val_check h0] at he
    exact ⟨_, (mem_genericSet hg.subset).mpr hug, he ▸ hu⟩
  rintro ⟨u, hug, hu⟩
  exact Forcing.mem_val.mpr ⟨_, _, hu, (mem_genericSet hg.subset).mp hug, val_check h0 x⟩

include B

/-- The graph of the final coordinate map is definable in the prefix
extension. -/
theorem graph (hg : IsGeneric I.prev.poset G) : Definable2 (M.extend _ hg).carrier
    (fun p t ↦ p ∈ (I.quotient I.prev hg).P ∧ t = lastRegion M G X j p) := by
  let V := (M.extend _ hg).carrier
  have h : M.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hP := (I.quotient I.prev hg).P_mem
  have hF : genericSet I.prev.poset G ∈ V := genericSet_mem_genericExtension _ hg.toIsFilter
  have hj := h I.prev.mem
  have hX := h B.table.mem
  have hS := h (nodes_mem aleph1In_mem)
  have hck : Definable2 V (fun y x ↦ y = check ∅ x) :=
    ((definable2_check (M := V) (empty_mem V)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ V, check ∅ x ∈ V := fun _ hx ↦ check_mem (empty_mem _) hx
  have hd : Definable2 V (fun p t ↦ p ∈ (I.quotient I.prev hg).P ∧
      (j ∉ dom p → t = nodes (aleph1In M.carrier)) ∧
      (j ∈ dom p → ∀ x ∈ V, x ∈ t ↔ ∃ u ∈ genericSet I.prev.poset G,
        ZFSet.pair (check ∅ x) u ∈ apply X (apply p j))) := by
    zfdef [hck, hcm, apply_def (V := V), apply_internal (V := V)]
  refine hd.of_iff fun ρ hρ ↦ and_congr_right fun hp ↦ ?_
  by_cases hmem : j ∈ dom (ρ 0)
  · have hp' := ((I.mem_quotient I.prev hg).mp hp).1
    have hn := apply_mem_codomain B.table.indexes.1 (hp'.entry hmem)
    have hv := (B.table.name (hp'.entry hmem)).value hg
    rw [last_of_mem hmem, internal_ext (hρ 1) hv]
    refine ⟨fun h x hx ↦ (h.2 hmem x hx).trans (mem_val rfl hg hn).symm,
      fun h ↦ ⟨fun hn ↦ (hn hmem).elim, fun _ x hx ↦ (h x hx).trans (mem_val rfl hg hn)⟩⟩
  rw [last_of_notMem hmem]
  exact ⟨fun h ↦ h.1 hmem, fun h ↦ ⟨fun _ ↦ h, fun hm ↦ (hmem hm).elim⟩⟩

end Link


end TopologyByExample.Forcing.CaptureBranch
