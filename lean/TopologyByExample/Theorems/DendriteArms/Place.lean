/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteArms.Directions
import Mathlib.Order.CountableDenseLinearOrder

/-!
# Fitting the cut orders of pruned directions into retained ones

A simple direction has a countable linear order of cuts, which fits
inside any nondegenerate rooted arc. From a countable sequence of
branching directions the tree comparison theorem extracts an increasing
subsequence of cut orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites TopologyByExample.DendriteIsolation

namespace TopologyByExample.DendriteArms

variable {X : Type} [TopologicalSpace X] [DendriteC2.Tree X] {p : X} {D E : Direction p}
  {A : Set X}

/-- Every countable linear order fits strictly inside a nondegenerate
interval in the rooted order. -/
theorem place_interval (I : Type) [LinearOrder I] [Countable I] {x y : X}
    (h : Strict p x y) :
    ∃ e : I → X, Placed p e ∧ ∀ i, Strict p x (e i) ∧ Strict p (e i) y := by
  let S := {z | Strict p x z ∧ Strict p z y}
  let L := Position p S
  have hle (u v : L) : u ≤ v ∨ v ≤ u := u.property.2.le.chain v.property.2.le
  let : LinearOrder L :=
    { (inferInstance : PartialOrder L) with
      le_total := hle
      toDecidableLE := Classical.decRel _ }
  have hp := Position.placed p S
  have : DenselyOrdered L := by
    constructor
    intro u v huv
    obtain ⟨z, hz, hz'⟩ := ((hp.lt _ _).mp huv).between
    let w : L := ⟨z, u.property.1.trans hz, hz'.trans v.property.2⟩
    exact ⟨w, (hp.lt _ _).mpr hz, (hp.lt _ _).mpr hz'⟩
  have : Nontrivial L := by
    obtain ⟨u, hu, hu'⟩ := h.between
    obtain ⟨v, hv, hv'⟩ := hu'.between
    exact ⟨⟨⟨u, hu, hu'⟩, ⟨v, hu.trans hv, hv'⟩, fun he ↦ hv.ne (congrArg Position.val he)⟩⟩
  obtain ⟨f⟩ := Order.embedding_from_countable_to_dense I L
  exact ⟨_, hp.comp f, fun i ↦ (f i).property⟩

/-- A placement of the cuts from D inside the target direction E. -/
def Fits (A : Set X) (D E : Direction p) : Prop :=
  ∃ e : Position p (A ∩ D.val) → X, Placed p e ∧ ∀ x, e x ∈ E.val

/-- A direction fits into itself. -/
theorem Fits.refl (A : Set X) (D : Direction p) : Fits A D D :=
  ⟨_, Position.placed _ _, fun x ↦ x.property.2⟩

/-- The cuts in a simple direction fit into any other direction. -/
theorem Fits.simple (hc : A.Countable) (h : ¬ Branching D) (E : Direction p) : Fits A D E := by
  let I := Position p (A ∩ D.val)
  have : Countable I := Position.countable p (hc.mono inter_subset_left)
  have hle (u v : I) : u ≤ v ∨ v ≤ u := Direction.total h u.property.2 v.property.2
  let : LinearOrder I :=
    { (inferInstance : PartialOrder I) with
      le_total := hle
      toDecidableLE := Classical.decRel _ }
  obtain ⟨x, hx⟩ := E.nonempty
  obtain ⟨e, he, hm⟩ := place_interval I (show Strict p p x from
    ⟨Under.root _ _, (Direction.ne hx).symm⟩)
  exact ⟨e, he, fun i ↦ Direction.ancestor hx (hm i).1.ne.symm (hm i).2.le⟩

/-- Every sequence of branching directions has an increasing subsequence
for the relation of fitting the designated cuts. -/
theorem fits_subsequence (hc : A.Countable) {d : ℕ → Direction p}
    (hi : Injective d) (hb : ∀ n, Branching (d n)) :
    ∃ a : ℕ → Direction p, Injective a ∧ (∀ n, Branching (a n)) ∧
      ∀ i j, i ≤ j → Fits A (a i) (a j) := by
  let I (n) := Position p (A ∩ (d n).val)
  have : ∀ i, Countable (I i) := fun _ ↦ Position.countable _ (hc.mono inter_subset_left)
  let R (m n : ℕ) := Nonempty (I m ↪o I n)
  have : IsPreorder ℕ R := {
    refl _ := ⟨OrderEmbedding.ofMapLEIff id fun _ _ ↦ Iff.rfl⟩
    trans _ _ _ h g := ⟨h.some.trans g.some⟩ }
  have hw : WellQuasiOrdered R :=
    (TreeEmbedding.Semilinear.family (T := I) fun _ ↦ Position.semilinear _ _).wellQuasiOrdered
  obtain ⟨g, hg⟩ := hw.exists_monotone_subseq id
  refine ⟨d ∘ g, hi.comp g.injective, fun _ ↦ hb _, fun i j h ↦ ?_⟩
  obtain ⟨e⟩ := hg i j h
  exact ⟨_, (Position.placed _ _).comp e, fun x ↦ (e x).property.2⟩

end TopologyByExample.DendriteArms
