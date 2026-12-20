/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CofinitePointSwaps
public import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import Mathlib.Order.Interval.Set.Nat

/-!
# Finite chains with independent swaps

Take one finite upper-set chain of each positive size. The sum of this space
and its cofinite-point extension has as homeomorphism group the finite
subsets of the natural numbers under symmetric difference. Both summands
are rigid, but there are infinitely many clopen traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open scoped symmDiff

namespace TopologyByExample.ChainSwaps

open IndependentProjection CofinitePoint HomeoGroups

/-- The sum of upper-set chains of all positive finite sizes. -/
abbrev Y := UpperSetSigma ℕ

/-- The compact summand, with one point added at the cofinite filter. -/
abbrev X := CofinitePoint Y

/-- The sum on which we compute the full homeomorphism group. -/
abbrev Z := X ⊕ Y

/-- A chosen point of each fibre. -/
def top (n : ℕ) : Y := ⟨n, ⟨n, mem_Iic.mpr le_rfl⟩⟩

/-- The chain indexed by an integer. -/
def fibre (n : ℕ) := {p : Y | p.idx = n}

private theorem top_injective : Injective top :=
  fun _ _ e ↦ congrArg UpperSetSigma.idx e

/-- The original space is infinite. -/
theorem infinite_Y : Infinite Y := Infinite.of_injective top top_injective

/-- The original space is countable. -/
theorem countable_Y : Countable Y := by
  apply Injective.countable (f := fun p : Y ↦ (p.idx, p.el.val))
  exact fun _ _ h ↦ UpperSetSigma.ext (congrArg Prod.fst h) (congrArg Prod.snd h)

/-- Each fibre is a clopen connected component. -/
theorem fibre_clopen (n : ℕ) : IsClopen (fibre n) :=
  ⟨UpperSetSigma.isClosed_fiber n, UpperSetSigma.isOpen_fiber n⟩

/-- The fibre of the index map is the connected component. -/
theorem component (p : Y) : connectedComponent p = fibre p.idx :=
  UpperSetSigma.connectedComponent_eq_fiber p

private def fibreEquiv (n : ℕ) : fibre n ≃ Iic n where
  toFun p := ⟨p.val.el.val, mem_Iic.mpr ((mem_Iic.mp p.val.el.property).trans
    (show p.val.idx = n from p.property).le)⟩
  invFun q := ⟨⟨n, q⟩, rfl⟩
  left_inv p := Subtype.ext (UpperSetSigma.ext (show p.val.idx = n from p.property).symm rfl)
  right_inv _ := rfl

/-- The fibre indexed by n has n + 1 elements. -/
theorem fibre_ncard (n : ℕ) : (fibre n).ncard = n + 1 := by
  rw [← Nat.card_coe_set_eq, Nat.card_congr (fibreEquiv n), Nat.card_coe_set_eq]
  exact ncard_Iic_nat n

/-- Each component is finite. -/
theorem fibre_finite (n : ℕ) : (fibre n).Finite :=
  Set.finite_coe_iff.mp (Finite.of_equiv _ (fibreEquiv n).symm)

/-- Every point has a finite clopen neighbourhood. -/
theorem cover : FiniteClopenCover Y :=
  fun p ↦ ⟨fibre p.idx, rfl, fibre_clopen _, fibre_finite _⟩

/-- The infinite family of disjoint open components precludes compactness. -/
theorem not_compact_Y : ¬CompactSpace Y := by
  intro _
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover fibre
    (fun n ↦ @UpperSetSigma.isOpen_fiber ℕ _ n) (fun p _ ↦ mem_iUnion.mpr ⟨p.idx, rfl⟩)
  apply infinite_univ (α := ℕ)
  apply s.finite_toSet.subset
  intro n _
  obtain ⟨i, hi, he⟩ := mem_iUnion₂.mp (hs (mem_univ (top n)))
  exact (show n = i from he).symm ▸ hi

/-- The cofinite-point extension is compact. -/
theorem compact_X : CompactSpace X := CofinitePoint.compactSpace

/-- Distinct chain lengths and rigidity of finite linear orders give rigidity. -/
theorem rigid_Y : RigidSpace Y := UpperSetSigma.rigidSpace

attribute [local instance] rigid_Y infinite_Y countable_Y compact_X

/-- Its cofinite-point extension is also rigid. -/
theorem rigid_X : RigidSpace X := rigid_of_finiteClopenCover cover

attribute [local instance] rigid_X

/-- Each clopen subset is specified by a set of indices. -/
theorem clopen_indices (S : Set Y) (hs : IsClopen S) :
    S = UpperSetSigma.idx ⁻¹' (top ⁻¹' S) := by
  ext p
  constructor
  · intro hp
    apply hs.connectedComponent_subset hp
    rw [component]
    rfl
  intro hp
  apply hs.connectedComponent_subset (show top p.idx ∈ S from hp)
  rw [component]
  rfl

/-- Record the indices of the chains interchanged by a homeomorphism. -/
def indices (h : Z ≃ₜ Z) : Set ℕ := top ⁻¹' swapSupport h

/-- A whole chain moves exactly when its index belongs to the support. -/
theorem support_indices (h : Z ≃ₜ Z) :
    swapSupport h = UpperSetSigma.idx ⁻¹' indices h :=
  clopen_indices _ (swapSupport_clopen h)

/-- The set of interchanged indices determines the homeomorphism. -/
theorem indices_injective : Injective indices := by
  intro f g he
  apply swapSupport_injective cover
  rw [support_indices f, support_indices g, he]

/-- Every finite combination of swaps occurs, and only these. -/
theorem range_indices : range indices = {s : Set ℕ | s.Finite} := by
  ext s
  constructor
  · rintro ⟨h, rfl⟩
    exact (swapSupport_finite cover h).preimage top_injective.injOn
  intro hs
  change s.Finite at hs
  have he : (UpperSetSigma.idx : Y → ℕ) ⁻¹' s = ⋃ n ∈ s, fibre n := by
    ext p
    simp [fibre]
  have hc : IsClopen ((UpperSetSigma.idx : Y → ℕ) ⁻¹' s) := by
    rw [he]
    exact hs.isClopen_biUnion fun n _ ↦ fibre_clopen n
  have hf : ((UpperSetSigma.idx : Y → ℕ) ⁻¹' s).Finite := by
    rw [he]
    exact hs.biUnion fun n _ ↦ fibre_finite n
  obtain ⟨h, hh⟩ := exists_swapSupport hc hf
  exact ⟨h, by rw [indices, hh]; rfl⟩

/-- In these coordinates the group law is symmetric difference. -/
theorem indices_mul (h k : Z ≃ₜ Z) : indices (h * k) = indices h ∆ indices k := by
  rw [indices, swapSupport_mul cover]
  rfl

/-- The homeomorphism group of this sum is countable. -/
theorem countable_group : CountableHomeomorphismGroup Z :=
  countableHomeomorphismGroup_sum cover

/-- The homeomorphism group of this sum is infinite. -/
theorem not_finite_group : ¬FiniteHomeomorphismGroup Z :=
  not_finiteHomeomorphismGroup_sum cover

/-- The left summand has countably infinitely many distinct inverse images. -/
theorem traces :
    Countable (range (summandTrace (X := X) (Y := Y))) ∧
    ¬Finite (range (summandTrace (X := X) (Y := Y))) := by
  refine ⟨((countableHomeomorphismGroup_sum_iff_countable_traces X Y).mp
    countable_group).2.2, fun hf ↦ ?_⟩
  exact not_finite_group ((finiteHomeomorphismGroup_sum_iff_finite_traces X Y).mpr
    ⟨rigid_finiteHomeomorphismGroup, rigid_finiteHomeomorphismGroup, hf⟩)

attribute [local instance] compactOpenHomeoTopology

/-- The compact-open topology is discrete. -/
theorem discrete_group : DiscreteTopology (Z ≃ₜ Z) :=
  discreteTopology_sum_of_rigid X Y

/-- A compact and a noncompact rigid space whose sum has countably infinitely
many self-homeomorphisms, parametrised by finite subsets of the naturals. -/
theorem classification :
    CompactSpace X ∧ ¬CompactSpace Y ∧ RigidSpace X ∧ RigidSpace Y ∧
      CountableHomeomorphismGroup Z ∧ ¬FiniteHomeomorphismGroup Z ∧
      DiscreteTopology (Z ≃ₜ Z) ∧ Injective indices ∧
      range indices = {s : Set ℕ | s.Finite} ∧
      ∀ h k : Z ≃ₜ Z, indices (h * k) = indices h ∆ indices k :=
  ⟨compact_X, not_compact_Y, rigid_X, rigid_Y, countable_group, not_finite_group,
    discrete_group, indices_injective, range_indices, indices_mul⟩

end TopologyByExample.ChainSwaps
