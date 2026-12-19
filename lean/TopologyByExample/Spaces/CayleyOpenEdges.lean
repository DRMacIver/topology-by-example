/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyNetwork

/-!
# Recognising open edges in a metric network

The rigid square minus any two points of its left edge remains connected:
the part of the base to the right of that edge connects all tree roots.
The two endpoints can always be recovered by taking the closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval
open scoped UniformConvergence

namespace TopologyByExample.Cayley

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Plan

open RigidAttachmentsConstruction

/-- Twice punctured rigid square used for an open edge with label t. -/
def inside (t : I) : Set RigidSquare :=
  {x | x ≠ puncture t ∧ x ≠ puncture 0}

private def core : Set RigidSquare := {z | 0 < z.val.1.1}

private theorem core_subset (t : I) : core ⊆ inside t := by
  have h (s : I) : puncture s ∉ core := lt_irrefl (0 : I)
  exact fun _ hx ↦ ⟨fun he ↦ h t (he ▸ hx), fun he ↦ h 0 (he ▸ hx)⟩

private theorem core_facts : IsConnected core ∧ Dense core := by
  let b : I × I → RigidSquare := RigidAttachment.baseIncl
  let A : Set (I × I) := Ioi 0 ×ˢ univ
  have hb : Continuous b := RigidAttachment.isClosedEmbedding_baseIncl.continuous
  have hB := (isPreconnected_Ioi.prod (isPreconnected_univ (α := I))).image b hb.continuousOn
    (s := A)
  have hp (n : ℕ) : 0 < (squareDenseSeq n).1 :=
    RigidDendriteConstruction.dyadic_pos (Nat.unpair n).1
  have hs : b '' A ⊆ core := by
    rintro _ ⟨z, hz, rfl⟩
    exact hz.1
  have h0 : b (1, 0) ∈ b '' A := ⟨_, ⟨zero_lt_one, trivial⟩, rfl⟩
  constructor
  · refine ⟨⟨_, hs h0⟩, isPreconnected_of_forall (b (1, 0)) fun x hx ↦ ?_⟩
    rcases x.property with h | ⟨n, he, hz⟩
    · exact ⟨_, hs, h0, ⟨x.val.1, ⟨hx, trivial⟩, Subtype.ext (Prod.ext rfl h.symm)⟩, hB⟩
    let f (z : RigidSubtree n) : RigidSquare :=
      ⟨(squareDenseSeq n, z.val), Or.inr ⟨n, rfl, z.property⟩⟩
    have hc : Continuous f := (continuous_const.prodMk continuous_subtypeVal).subtype_mk _
    have hr : range f ⊆ core := by
      rintro _ ⟨z, rfl⟩
      exact hp n
    refine ⟨_, union_subset hs hr, Or.inl h0, Or.inr ?_, hB.union (b (squareDenseSeq n))
      ⟨_, ⟨hp n, trivial⟩, rfl⟩ ⟨RigidSubtree.root n, rfl⟩ (isPreconnected_range hc)⟩
    exact ⟨⟨x.val.2, hz⟩, Subtype.ext (Prod.ext he.symm rfl)⟩
  intro x
  rcases x.property with h | ⟨n, he, -⟩
  · refine closure_mono hs (image_closure_subset_closure_image hb ⟨x.val.1, ?_,
      Subtype.ext (Prod.ext rfl h.symm)⟩)
    rw [show A = Ioi 0 ×ˢ (univ : Set I) from rfl, closure_prod_eq,
      closure_Ioi' ⟨1, zero_lt_one⟩, closure_univ]
    exact ⟨x.val.1.1.property.1, trivial⟩
  exact subset_closure (show x ∈ core from by
    change 0 < x.val.1.1
    rw [he]
    exact hp n)

theorem connected_inside (t : I) : IsConnected (inside t) :=
  ⟨core_facts.1.nonempty.mono (core_subset t),
    core_facts.1.isPreconnected.subset_closure (core_subset t) (fun _ _ ↦ core_facts.2 _)⟩

theorem dense_inside (t : I) : Dense (inside t) := core_facts.2.mono (core_subset t)

variable {V E : Type} (P : Plan V E)

/-- The copy of a rigid square without the two endpoints. -/
def strip (e : E) := {z | P.signal e z ≠ 0}

theorem open_strip (e : E) : IsOpen (P.strip e) :=
  isOpen_compl_singleton.preimage (P.continuous_signal e)

theorem strip_eq (e : E) : P.strip e = P.put e '' inside (P.mark e) := by
  apply Subset.antisymm
  · rintro ⟨_, ⟨v, rfl⟩ | ⟨f, x, rfl⟩⟩ h
    · exact (h rfl).elim
    change P.put f x ∈ _
    by_cases he : e = f
    · subst f
      exact ⟨x, (P.signal_ne e x).mp h, rfl⟩
    exact (h (P.signal_other e f he x)).elim
  rintro _ ⟨x, hx, rfl⟩
  exact (P.signal_ne e x).mpr hx

theorem connected_strip (e : E) : IsConnected (P.strip e) := by
  rw [P.strip_eq]
  exact (connected_inside _).image _ (P.continuous_put e).continuousOn

theorem closure_strip (e : E) : closure (P.strip e) = range (P.put e) := by
  rw [P.strip_eq]
  refine Subset.antisymm (closure_minimal (image_subset_range _ _)
    (P.embeds e).isClosed_range) ?_
  rintro _ ⟨x, rfl⟩
  exact image_closure_subset_closure_image (P.continuous_put e)
    (mem_image_of_mem _ (dense_inside _ x))

theorem strip_unique (e f : E) {z : P.Space} (he : z ∈ P.strip e) (hf : z ∈ P.strip f) :
    e = f := by
  rw [P.strip_eq] at hf
  obtain ⟨x, -, rfl⟩ := hf
  exact by_contra fun hn ↦ he (P.signal_other e f hn x)

theorem not_vertex (e : E) {z : P.Space} (h : z ∈ P.strip e) : z ∉ range P.vertex := by
  rintro ⟨v, rfl⟩
  exact h (P.signal_vertex e v)

theorem cover {z : P.Space} (h : z ∉ range P.vertex) : ∃ e, z ∈ P.strip e := by
  rcases z with ⟨_, ⟨v, rfl⟩ | ⟨e, x, rfl⟩⟩
  · exact (h ⟨v, rfl⟩).elim
  refine ⟨e, (P.signal_ne e x).mpr ⟨?_, ?_⟩⟩
  · rintro rfl
    exact h ⟨_, (P.put_src e).symm⟩
  · rintro rfl
    exact h ⟨_, (P.put_dst e).symm⟩

theorem edge_cases (z : P.Space) : ∃ e x, P.put e x = z := by
  rcases z with ⟨_, ⟨v, rfl⟩ | ⟨e, x, rfl⟩⟩
  · obtain ⟨e, h | h⟩ := (P.many v).nonempty
    · exact ⟨e, _, (P.put_src e).trans (congrArg P.vertex h)⟩
    · exact ⟨e, _, (P.put_dst e).trans (congrArg P.vertex h)⟩
  exact ⟨e, x, rfl⟩

end Plan

end TopologyByExample.Cayley
