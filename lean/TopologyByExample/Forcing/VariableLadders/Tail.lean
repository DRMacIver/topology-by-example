/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Many
public import TopologyByExample.Forcing.VariableLadders.Fusion

/-!
# Conditions above a fixed prefix of the generic filter

In the extension take the ground conditions strengthening a chosen
condition whose restriction before a belongs to the generic filter.
All strips from a onwards admit free finite additions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a p r s t U : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem prefix_legal (h : Run M D B) (ha : a ∈ aleph2In M.carrier) (hp : p ∈ h.order.P) :
    D.Legal M.carrier B a (part M.carrier p a) :=
  (h.legal.mp hp).prefix h.book.toTables (trans aleph2In_mem ha)
    (isOrdinal_aleph2In.mem ha) (isOrdinal_aleph2In.subset_of_mem ha)

theorem shorter (h : Run M D B) (ha : a ∈ aleph2In M.carrier) (hp : p ∈ h.order.P) :
    part M.carrier p a ∈ h.order.P :=
  h.legal.mpr ((h.prefix_legal ha hp).larger (isOrdinal_aleph2In.subset_of_mem ha))

theorem generic_prefix (h : Run M D B) (hG : IsGeneric h.order G)
    (ha : a ∈ aleph2In M.carrier) (hp : p ∈ G) : part M.carrier p a ∈ G :=
  let hm := h.shorter ha (hG.subset hp)
  hG.upward hp hm (h.le.mpr ⟨hG.subset hp, hm, part_sub⟩)

/-- The conditions admitted by the chosen prefix. -/
def tail (h : Run M D B) (G : Set ZFSet.{u}) (a p : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun r ↦ p ⊆ r ∧ part M.carrier r a ∈ genericSet h.order G) h.order.P

theorem mem_tail (h : Run M D B) (hG : IsGeneric h.order G) :
    r ∈ h.tail G a p ↔ r ∈ h.order.P ∧ p ⊆ r ∧ part M.carrier r a ∈ G := by
  rw [tail, ZFSet.mem_sep, mem_genericSet hG.subset]

theorem start_tail (h : Run M D B) (hG : IsGeneric h.order G)
    (ha : a ∈ aleph2In M.carrier) (hp : p ∈ G) : p ∈ h.tail G a p :=
  (h.mem_tail hG).mpr ⟨hG.subset hp, fun _ hx ↦ hx, h.generic_prefix hG ha hp⟩

theorem free (h : Run M D B) (hG : IsGeneric h.order G) (ha : a ∈ aleph2In M.carrier)
    (hp : p ∈ G) : FreeOn (M.extend _ hG).carrier (h.tail G a p)
      (aleph2In M.carrier) (aleph2In M.carrier \ a) := by
  have hs : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hm := hs aleph2In_mem
  have ham := trans hm ha
  have ht (r) (hr : r ∈ h.tail G a p) := h.legal.mp ((h.mem_tail hG).mp hr).1
  refine ⟨?_, hm, sdiff_mem hm ham, fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1, fun r hr ↦ ?_,
    fun r hr ↦ (ht _ hr).count.mono hs, fun r hr ↦ (ht _ hr).fn, ?_⟩
  · have hpm := hs (trans h.order.P_mem (hG.subset hp))
    have hg : genericSet h.order G ∈ (M.extend _ hG).carrier :=
      genericSet_mem_genericExtension _ hG.toIsFilter
    have hw := hs aleph1In_mem
    exact sep_mem_of_definable (by unfold part; zfdef) (hs h.order.P_mem)
  · unfold entries
    rw [h.aleph1 hG]
    exact (ht _ hr).sub
  intro r hr s hsf hst hf
  unfold entries at hst
  rw [h.aleph1 hG] at hst
  have hs' : s ⊆ entries M.carrier (aleph2In M.carrier \ a) := hst
  have hsl := h.valid.finite (B := B) (sdiff_mem aleph2In_mem (trans aleph2In_mem ha))
    hsf hs' (sub_function hf (right_union _ _))
  have hu := (ht _ hr).union (hsl.larger (fun _ hx ↦ (ZFSet.mem_sdiff.mp hx).1)) hf
  obtain ⟨-, hpr, hgr⟩ := (h.mem_tail hG).mp hr
  refine (h.mem_tail hG).mpr ⟨h.legal.mpr hu, fun _ hx ↦ left_union _ _ (hpr hx), ?_⟩
  rw [part_after (q := s) (a := a)
    (fun _ _ _ hx ↦ (ZFSet.mem_sdiff.mp (mem_entries.mp (hs' hx)).1.1).2)]
  exact hgr


theorem cover_prefixes (h : Run M D B) (hG : IsGeneric h.order G)
    (ha : a ∈ aleph2In M.carrier) (hu : U ∈ M.carrier) (hc : IsCountableIn M.carrier U)
    (hs : U ⊆ h.tail G a p) :
    ∃ q ∈ G, ∀ r ∈ U, part M.carrier r a ⊆ q := by
  have ham := trans aleph2In_mem ha
  obtain ⟨q, hq, he⟩ := h.many hG hu hc
    (R := fun r q ↦ part M.carrier r a ⊆ q ∨ ¬ IsFunction (q ∪ part M.carrier r a))
    (by unfold part; zfdef [Edges.def_fn]) (fun _ _ _ _ hsub ↦
      Or.imp (fun he _ hx ↦ hsub (he hx)) (fun he hf ↦ he
        (sub_function hf (union_inside (fun _ hx ↦ left_union _ _ (hsub hx))
          (right_union _ _))))) fun r hr q hq ↦ by
        by_cases hf : IsFunction (q ∪ part M.carrier r a)
        · have ht := h.shorter ha ((h.mem_tail hG).mp (hs hr)).1
          exact ⟨_, h.legal.mpr ((h.legal.mp hq).union (h.legal.mp ht) hf),
            left_union _ _, .inl (right_union _ _)⟩
        · exact ⟨_, hq, fun _ hx ↦ hx, .inr hf⟩
  exact ⟨q, hq, fun r hr ↦ (he r hr).resolve_right fun hn ↦
    hn (h.generic_fn hG hq ((h.mem_tail hG).mp (hs hr)).2.2)⟩

end Run

end TopologyByExample.Forcing.VariableLadders
