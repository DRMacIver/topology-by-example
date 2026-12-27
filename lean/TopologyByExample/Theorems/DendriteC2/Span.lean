/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Leaves

/-!
# A connected set without branching spans an arc

For any finite list of points one can enlarge an arc to include the next
point. Compactness then supplies two endpoints in the closure spanning
the entire connected set. Every point strictly between these endpoints
already lies in the set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] [Tree X] {S : Set X} {p x y : X}

/-- With the middle point fixed, betweenness is closed in the endpoints. -/
theorem closed_between (p : X) : IsClosed {z : X × X | p ∈ arcHull z.1 z.2} := by
  apply isOpen_compl_iff.mp
  rw [isOpen_iff_mem_nhds]
  rintro ⟨a, b⟩ h
  have hb : b ∈ side p a := side_iff.mpr h
  have ha := side_self (side_ne (side_swap hb))
  have ho := side_open p a
  refine mem_of_superset ((ho.prod ho).mem_nhds (show (a, b) ∈ side p a ×ˢ side p a
    from ⟨ha, hb⟩)) ?_
  rintro ⟨u, v⟩ ⟨hu, hv⟩
  exact side_iff.mp (show v ∈ side p u from side_eq hu ▸ hv)

/-- An interior point of an arc between closure points belongs to the connected set. -/
theorem interior_mem (hs : IsPreconnected S) (hx : x ∈ closure S) (hy : y ∈ closure S)
    (hp : p ∈ arcHull x y) (hpx : p ≠ x) (hpy : p ≠ y) : p ∈ S := by
  obtain ⟨a, ha, ha'⟩ := mem_closure_iff.mp hx _ (side_open p x) (side_self hpx.symm)
  obtain ⟨b, hb, hb'⟩ := mem_closure_iff.mp hy _ (side_open p y) (side_self hpy.symm)
  have h := separates hp hb
  rw [arcHull_comm] at h
  exact arcHull_subset hs hb' ha' (separates h ha)

/-- Finite subsets of a connected set avoiding all branch points lie on
single arcs between points of the set. -/
theorem finite_span (hs : IsConnected S) (hn : ∀ z ∈ S, z ∉ branches X) (u : Finset S) :
    ∃ a ∈ S, ∃ b ∈ S, ∀ z ∈ u, z.val ∈ arcHull a b := by
  classical
  induction u using Finset.induction_on with
  | empty =>
    obtain ⟨x, hx⟩ := hs.nonempty
    exact ⟨x, hx, x, hx, by simp⟩
  | insert z u _ ih =>
    obtain ⟨a, ha, b, hb, h⟩ := ih
    have step (x y : X) (hx : x ∈ S) (hy : y ∈ S) (hz : z.val ∈ arcHull x y)
        (he : arcHull a b ⊆ arcHull x y) :
        ∃ a ∈ S, ∃ b ∈ S, ∀ e ∈ insert z u, e.val ∈ arcHull a b := by
      refine ⟨x, hx, y, hy, ?_⟩
      intro e he'
      rcases Finset.mem_insert.mp he' with rfl | hu
      · exact hz
      · exact he (h e hu)
    rcases between_three hs.isPreconnected hn ha hb z.val with h | h | h
    · exact step b z hb z.property (right_mem_arcHull _ _) (subarc h (left_mem_arcHull _ _))
    · exact step a z ha z.property (right_mem_arcHull _ _) (subarc (left_mem_arcHull _ _) h)
    · exact step a b ha hb h subset_rfl

/-- The closure of any nonempty connected branch-free set is an arc,
possibly reduced to a point. -/
theorem span (hs : IsConnected S) (hn : ∀ z ∈ S, z ∉ branches X) :
    ∃ a b, closure S = arcHull a b := by
  let C (z : S) := {t : X × X | z.val ∈ arcHull t.1 t.2}
  have hc : IsCompact (closure S) := isClosed_closure.isCompact
  obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, he⟩ :=
    (hc.prod hc).inter_iInter_nonempty C (fun z ↦ closed_between z.val) (by
      intro u
      obtain ⟨a, ha, b, hb, hab⟩ := finite_span hs hn u
      exact ⟨(a, b), ⟨subset_closure ha, subset_closure hb⟩,
        mem_iInter₂.mpr fun z hz ↦ hab z hz⟩)
  exact ⟨a, b, (closure_minimal (fun x hx ↦
    (mem_iInter.mp he ⟨x, hx⟩ : x ∈ arcHull a b)) (arc_compact a b).isClosed).antisymm
    (arcHull_subset hs.closure.isPreconnected ha hb)⟩

/-- If all but one point of a connected set lie in S, and it meets S,
then the remaining point is in the closure as well. -/
theorem closure_of_punctured {K : Set X} (hk : IsPreconnected K) (hp : p ∈ K)
    (hs : (K ∩ S).Nonempty) (h : ∀ x ∈ K, x ≠ p → x ∈ S) : p ∈ closure S := by
  obtain ⟨x, hx, hx'⟩ := hs
  obtain ⟨y, -, hy, hy'⟩ := isPreconnected_closed_iff.mp hk {p} (closure S)
    isClosed_singleton isClosed_closure (fun z hz ↦
      or_iff_not_imp_left.mpr fun e ↦ subset_closure (h z hz e))
    ⟨p, hp, rfl⟩ ⟨x, hx, subset_closure hx'⟩
  exact (show y = p from hy) ▸ hy'

end TopologyByExample.DendriteC2
