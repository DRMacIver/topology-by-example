/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Order.UpperLowerSetTopology

/-!
# Homeomorphisms of lower set topologies

The open sets of `Topology.WithLowerSet P` are the lower sets of the partial order `P`. Its
homeomorphisms are the automorphisms of the order. If some element lies strictly below another
one, then the space is not strongly locally homogeneous: a homeomorphism that moves a point `a` to
a smaller point moves some point that is not below `a`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a library module by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LowerSetHomeo

variable {P : Type*} [PartialOrder P]

/-- In the lower set topology, `a` specialises to `b` exactly when `a ≤ b`. -/
theorem specializes_iff {a b : WithLowerSet P} : a ⤳ b ↔ a ≤ b :=
  Topology.IsLowerSet.specializes_iff_le

/-- A homeomorphism preserves and reflects the order. -/
theorem le_iff (h : WithLowerSet P ≃ₜ WithLowerSet P) {a b : WithLowerSet P} :
    h a ≤ h b ↔ a ≤ b := by
  rw [← specializes_iff, ← specializes_iff]
  exact h.isInducing.specializes_iff

/-- A homeomorphism of the lower set topology as an automorphism of the order. -/
@[expose] def toOrderIso (h : WithLowerSet P ≃ₜ WithLowerSet P) : P ≃o P where
  toEquiv := (WithLowerSet.toLowerSet.trans h.toEquiv).trans WithLowerSet.ofLowerSet
  map_rel_iff' := le_iff h

/-- An automorphism of the order as a homeomorphism of the lower set topology. -/
@[expose] def ofOrderIso (e : P ≃o P) : WithLowerSet P ≃ₜ WithLowerSet P where
  toEquiv := (WithLowerSet.ofLowerSet.trans e.toEquiv).trans WithLowerSet.toLowerSet
  continuous_toFun := Topology.IsLowerSet.monotone_iff_continuous.mp fun _ _ h ↦ e.monotone h
  continuous_invFun := Topology.IsLowerSet.monotone_iff_continuous.mp fun _ _ h ↦
    e.symm.monotone h

/-- The elements below a given one form an open set. -/
theorem isOpen_Iic (a : WithLowerSet P) : IsOpen (Iic a) :=
  Topology.IsLowerSet.isOpen_iff_isLowerSet.2 (IsLowerSet.Iic a)

/-- An open set contains all elements below its elements. -/
theorem mem_of_le {U : Set (WithLowerSet P)} (hU : IsOpen U) {a b : WithLowerSet P} (h : a ≤ b)
    (hb : b ∈ U) : a ∈ U := Topology.IsLowerSet.isOpen_iff_isLowerSet.1 hU h hb

/-- A set is dense if it has an element below every given one. -/
theorem dense_of_forall_exists_le {D : Set (WithLowerSet P)} (h : ∀ a, ∃ d ∈ D, d ≤ a) :
    Dense D := by
  refine fun a ↦ mem_closure_iff.2 fun U hU ha ↦ ?_
  obtain ⟨d, hd, hda⟩ := h a
  exact ⟨d, mem_of_le hU hda ha, hd⟩

/-- A dense set has an element below every given one. -/
theorem exists_le_of_dense {D : Set (WithLowerSet P)} (h : Dense D) (a : WithLowerSet P) :
    ∃ d ∈ D, d ≤ a := by
  obtain ⟨d, hda, hd⟩ := h.inter_open_nonempty _ (isOpen_Iic a) ⟨a, mem_Iic.2 le_rfl⟩
  exact ⟨d, hd, hda⟩

/-- Lower set topologies of partial orders are T₀. -/
theorem t0Space : T0Space (WithLowerSet P) :=
  ⟨fun _ _ hab ↦ le_antisymm (α := P) (specializes_iff.1 hab.specializes)
    (specializes_iff.1 hab.symm.specializes)⟩

/-- Two distinct comparable elements give a point that is not closed. -/
theorem not_t1Space {a b : P} (h : a < b) : ¬T1Space (WithLowerSet P) := by
  intro _
  have hs : WithLowerSet.toLowerSet a ⤳ WithLowerSet.toLowerSet b := specializes_iff.2 h.le
  exact h.ne (WithLowerSet.toLowerSet.injective hs.eq)

/-- If some element lies strictly below another one, then the lower set topology is not strongly
locally homogeneous. -/
theorem not_stronglyLocallyHomogeneousSpace {b a : P} (hba : b < a) :
    ¬StronglyLocallyHomogeneousSpace (WithLowerSet P) := by
  intro h
  let a' : WithLowerSet P := WithLowerSet.toLowerSet a
  let b' : WithLowerSet P := WithLowerSet.toLowerSet b
  obtain ⟨U, hU, haU, hUa, hmove⟩ := h.out a' (Iic a') (isOpen_Iic a') (mem_Iic.2 le_rfl)
  obtain ⟨f, hf, hfix⟩ := hmove a' haU b' (mem_of_le hU hba.le haU)
  have h1 : f.symm a' ∈ U := by
    by_contra h2
    have h3 := hfix _ h2
    rw [f.apply_symm_apply] at h3
    exact h2 (h3 ▸ haU)
  have h4 := (le_iff f).2 (hUa h1)
  rw [f.apply_symm_apply, hf] at h4
  exact hba.not_ge h4

/-- The lower set topology of an order without maximal elements, in which every two elements have
a common upper bound, is not compact. -/
theorem not_compactSpace [IsDirectedOrder P] [NoMaxOrder P] [Nonempty P] :
    ¬CompactSpace (WithLowerSet P) := by
  intro _
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover (fun a : WithLowerSet P ↦ Iic a)
    isOpen_Iic fun a _ ↦ mem_iUnion.2 ⟨a, mem_Iic.2 le_rfl⟩
  obtain ⟨m, hm⟩ := Finset.exists_le (α := P) s
  obtain ⟨n, hn⟩ := exists_gt m
  obtain ⟨a, ha, hna⟩ := mem_iUnion₂.1 (hs (mem_univ (WithLowerSet.toLowerSet n)))
  exact hn.not_ge (le_trans (α := P) hna (hm a ha))

/-- If every two elements of the order have a common upper bound, then the lower set topology is
connected. -/
theorem preconnectedSpace [IsDirectedOrder P] : PreconnectedSpace (WithLowerSet P) := by
  refine preconnectedSpace_of_forall_constant fun f hf x y ↦ ?_
  obtain ⟨z, hxz, hyz⟩ := exists_ge_ge (WithLowerSet.ofLowerSet x) (WithLowerSet.ofLowerSet y)
  have key {a b : WithLowerSet P} (h : a ≤ b) : f a = f b :=
    ((specializes_iff.2 h).map hf).eq
  exact (key (b := WithLowerSet.toLowerSet z) hxz).trans (key hyz).symm

end TopologyByExample.LowerSetHomeo
