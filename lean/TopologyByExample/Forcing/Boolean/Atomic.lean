/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Generics through an atomic condition

When all extensions of a condition are pairwise compatible, the
generic containing it is exactly the set of conditions compatible
with it. In particular the generic extension is the original model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {p q : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The principal Boolean value of `p` is an atom. -/
def ForcingPoset.AtomicBelow (P : ForcingPoset V) (p : ZFSet.{u}) : Prop :=
  ∀ ⦃q r⦄, P.Le q p → P.Le r p → P.Compat q r

/-- Membership in a generic containing an atom is equivalent to compatibility
with the atom. -/
theorem IsGeneric.mem_iff_compat_of_atom (hg : IsGeneric P G) (hp : p ∈ G)
    (h : P.AtomicBelow p) : q ∈ G ↔ P.Compat q p := by
  refine ⟨fun hq ↦ hg.compat hq hp, ?_⟩
  rintro ⟨u, _, huq, hup⟩
  refine hg.mem_of_compat huq.mem_right fun r hr ↦ ?_
  obtain ⟨v, -, hvr, hvp⟩ := hg.directed hr hp
  obtain ⟨w, hw, hwv, hwu⟩ := h hvp hup
  exact ⟨w, hw, hwv.trans hvr, hwu.trans huq⟩

/-- A generic extension through an atom adds no sets. -/
theorem IsGeneric.extension_of_atom (hg : IsGeneric P G) (hp : p ∈ G)
    (h : P.AtomicBelow p) : genericExtension V P.P G = V := by
  have hd : Definable1 V (fun q ↦ P.Compat q p) :=
    ((P.delta0_compat 1 0).spec (trans P.P_mem (hg.subset hp))).toDefinable
  have he : genericSet P G = ZFSet.sep (fun q ↦ P.Compat q p) P.P := by
    ext q
    rw [mem_genericSet hg.subset, ZFSet.mem_sep, hg.mem_iff_compat_of_atom hp h]
    exact ⟨fun hc ↦ ⟨hg.subset ((hg.mem_iff_compat_of_atom hp h).mpr hc), hc⟩, And.right⟩
  refine Set.Subset.antisymm (genericExtension_subset_of_mem P hg.subset
    (Set.Subset.refl V) ?_) (subset_genericExtension _ hg.one_mem)
  rw [he]
  exact sep_mem_of_definable hd P.P_mem

end TopologyByExample.Forcing
