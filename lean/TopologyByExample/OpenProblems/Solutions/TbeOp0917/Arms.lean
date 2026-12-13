/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0917.Geometry
public import TopologyByExample.OpenProblems.Solutions.DoubleMidset.Reduction

/-!
# Families of subcontinua with one common point

Count the nondegenerate subcontinua meeting pairwise only at the center.
A mark has one incident sheet for the parent and one for each child.
The corresponding subcontinua can be chosen in any open neighborhood
by boundary bumping.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.RigidPseudoArcTree TopologyByExample.RigidPseudoArcTree.Schedule

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0917

noncomputable section

/-- Index type for a family of size `n + 2`. -/
abbrev Branches (n : ℕ) := Option (Fin (n + 1))

/-- The point `p` belongs to `n + 2` nondegenerate subcontinua in `U`
that are otherwise disjoint. -/
def Arms (p : Space) (U : Set Space) (n : ℕ) : Prop :=
  ∃ K : Branches n → Set Space,
    (∀ a, K a ⊆ U ∧ IsCompact (K a) ∧ IsPreconnected (K a) ∧ (K a).Nontrivial ∧ p ∈ K a) ∧
      ∀ a b, a ≠ b → ∀ x ∈ K a, x ∈ K b → x = p

variable {U V : Set Space} {p : Space} {n : ℕ}

theorem Arms.image {g : Space → Space} (h : Arms p U n)
    (hg : ContinuousOn g U) (hi : InjOn g U) (hm : MapsTo g U V) : Arms (g p) V n := by
  obtain ⟨K, hk, hd⟩ := h
  refine ⟨fun i ↦ g '' K i, fun i ↦ ?_, ?_⟩
  · obtain ⟨hs, hc, hp, hn, h⟩ := hk i
    exact ⟨image_subset_iff.mpr (fun _ hx ↦ hm (hs hx)), hc.image_of_continuousOn (hg.mono hs),
      hp.image g (hg.mono hs), hn.image_of_injOn (hi.mono hs), mem_image_of_mem _ h⟩
  · rintro a b hab _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain rfl := hi ((hk b).1 hy) ((hk a).1 hx) he
    exact congrArg g (hd a b hab _ hx hy)

/-- Every neighborhood of a point in a nondegenerate metric continuum contains
a nondegenerate subcontinuum through the point. -/
theorem small_continuum {X : Type} [TopologicalSpace X] [MetrizableSpace X]
    [CompactSpace X] [ConnectedSpace X] [Nontrivial X]
    {O : Set X} (ho : IsOpen O) {x : X} (hx : x ∈ O) :
    ∃ K ⊆ O, IsCompact K ∧ IsPreconnected K ∧ K.Nontrivial ∧ x ∈ K := by
  let := metrizableSpaceMetric X
  obtain ⟨y, hy⟩ := exists_ne x
  obtain ⟨A, ha, hc, hs⟩ := exists_mem_nhds_isClosed_subset
    ((ho.sdiff isClosed_singleton).mem_nhds (show x ∈ O \ {y} from ⟨hx, hy.symm⟩))
  have hx' := mem_interior_iff_mem_nhds.mpr ha
  have hne : interior A ≠ univ := by
    intro he
    exact (hs (interior_subset (he.symm.subset (mem_univ y)))).2 rfl
  obtain ⟨z, hz, hz'⟩ := DoubleMidset.boundary_bumping_open isOpen_interior hne hx'
  have hx'' := subset_closure (mem_connectedComponentIn hx')
  refine ⟨_, ?_, isClosed_closure.isCompact, isPreconnected_connectedComponentIn.closure,
    ⟨_, hx'', _, hz, fun h ↦ hz' (h ▸ hx')⟩, hx''⟩
  exact (closure_minimal ((connectedComponentIn_subset _ _).trans interior_subset) hc).trans
    (hs.trans sdiff_subset)

/-- One index for the original sheet, one for each attached sheet. -/
def node (i k : ℕ) : Branches (Nat.pair i k) → ℕ
  | none => i
  | some j => (childEquiv i k j).val

theorem node_lt (i k : ℕ) (j : Fin (Nat.pair i k + 1)) : i < node i k (some j) := by
  have h := (childEquiv i k j).property
  exact h.2.1.symm.trans_lt (parent_lt _ h.1)

theorem node_injective (i k : ℕ) : Injective (node i k) := by
  rintro (_ | a) (_ | b) h
  · rfl
  · exact ((node_lt i k b).ne h).elim
  · exact ((node_lt i k a).ne' h).elim
  · exact congrArg some ((childEquiv i k).injective (Subtype.ext h))

theorem node_base (i k : ℕ) {a : Branches (Nat.pair i k)} (h : a ≠ none) :
    sheet (node i k a) base = markPoint i k := by
  obtain _ | j := a
  · contradiction
  have hj := (childEquiv i k j).property
  exact (stagePieceBase_eq_mark_iff hj.1).mpr hj.2

theorem common_node (i k : ℕ) {a b : Branches (Nat.pair i k)}
    (h : node i k a < node i k b) {x : Space}
    (ha : x ∈ range (sheet (node i k a))) (hb : x ∈ range (sheet (node i k b))) :
    x = markPoint i k := by
  have hn : b ≠ none := by
    rintro rfl
    cases a with
    | none => exact lt_irrefl _ h
    | some j => exact (node_lt i k j).not_gt h
  obtain ⟨u, hu⟩ := ha
  obtain ⟨v, rfl⟩ := hb
  have hv : v = base := by
    have he := stagePiece_mem (o := base) (attachment := attachment)
      parent_lt (node i k a) u (node i k b) h
    unfold sheet at hu
    rw [hu, stagePiece_self] at he
    exact he
  rw [hv, node_base i k hn]

/-- All incident sheets give nondegenerate subcontinua in every neighborhood
of the mark. -/
theorem arms_at_mark (i k : ℕ) (ho : IsOpen U) (hp : markPoint i k ∈ U) :
    Arms (markPoint i k) U (Nat.pair i k) := by
  have hex (a : Branches (Nat.pair i k)) :
      ∃ t, sheet (node i k a) t = markPoint i k := by
    by_cases ha : a = none
    · subst a
      exact ⟨marks k, rfl⟩
    exact ⟨base, node_base i k ha⟩
  choose t ht using hex
  let s (a) := sheet (node i k a)
  have hc (a) : Continuous (s a) := continuous_stagePiece parent_lt _
  choose K hs hk hpc hn ht' using fun a ↦ small_continuum (ho.preimage (hc a))
    (show t a ∈ s a ⁻¹' U by simpa [s, ht] using hp)
  refine ⟨fun a ↦ s a '' K a, fun a ↦ ?_, ?_⟩
  · exact ⟨image_subset_iff.mpr (hs a), (hk a).image (hc a),
      (hpc a).image _ (hc a).continuousOn, (hn a).image (stagePiece_injective parent_lt _),
      ⟨_, ht' a, ht a⟩⟩
  intro a b hab x hx hy
  rcases lt_or_gt_of_ne ((node_injective i k).ne hab) with h | h
  · exact common_node i k h (image_subset_range _ _ hx) (image_subset_range _ _ hy)
  · exact common_node i k h (image_subset_range _ _ hy) (image_subset_range _ _ hx)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0917
