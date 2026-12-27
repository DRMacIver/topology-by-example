/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PinchedCylinders
public import TopologyByExample.Theorems.CutPoints
public import TopologyByExample.Theorems.FiniteComponentRange
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RadialMore

/-!
# Dense and closed path components of pinched cylinders

A dense marking precludes any nontrivial countable closed partition.
An uncountable totally separated base also gives infinitely many closed
path components and rules out finite generation in degree zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.PinchedCylinder

variable {X : Type*} [TopologicalSpace X] (d : ℕ → X)

/-- A closed piece containing the first mark contains every marked line. -/
theorem sigmaConnected (hd : DenseRange d) : RadialMore.SigmaConnected (Space d) := by
  refine ⟨fun f hf x y ↦ ?_⟩
  have hc (z : Space d) : f z = f (mk d (d 0, 0)) := by
    apply closure_minimal _ (hf (f (mk d (d 0, 0)))) (dense_marked d hd z)
    intro w hw
    obtain ⟨n, t, rfl⟩ := mem_iUnion.mp hw
    exact (RadialMore.along hf (joined_mark d n t)).symm
  exact (hc x).trans (hc y).symm

/-- Compact neighbourhoods in the quotient give compact neighbourhoods in the base. -/
theorem nowhereLocallyCompactSpace [T1Space X] [NowhereLocallyCompactSpace X] :
    NowhereLocallyCompactSpace (Space d) := by
  constructor
  intro K hK
  have h := (isProperMap_mk d).isCompact_preimage hK
  have he := NowhereLocallyCompactSpace.out _ (h.image continuous_fst)
  apply eq_empty_of_forall_notMem
  intro y hy
  obtain ⟨p, rfl⟩ := surjective_mk d y
  have ho := isOpenMap_fst _ ((isOpen_interior (s := K)).preimage (continuous_mk d))
  have hp : p.1 ∈ interior (Prod.fst '' (mk d ⁻¹' K)) :=
    interior_maximal (image_mono (preimage_mono interior_subset)) ho ⟨p, hy, rfl⟩
  rw [he] at hp
  exact hp

variable [TotallySeparatedSpace X] [Uncountable X]

omit [TopologicalSpace X] [TotallySeparatedSpace X] in
private theorem infinite_unmarked : (range d)ᶜ.Infinite := by
  intro h
  apply not_countable_univ (α := X)
  rw [← union_compl_self (range d)]
  exact (countable_range _).union h.countable

/-- Distinct unmarked lines determine distinct path components. -/
theorem infinite_components : Infinite (ZerothHomotopy (Space d)) := by
  have : Infinite ↥((range d)ᶜ) := (infinite_unmarked d).to_subtype
  apply Infinite.of_injective (fun x : ↥((range d)ᶜ) ↦ ZerothHomotopy.mk (mk d (x.val, 0)))
  intro a b h
  exact Subtype.ext (eq_of_joined_unmarked d a.property (Quotient.exact h))

/-- Zeroth integral homology is not finitely generated. -/
theorem not_finitelyGeneratedHomology : ¬FinitelyGeneratedHomologySpace (Space d) := by
  intro h
  have := infinite_components d
  have := FiniteComponentRange.finite_of_finiteH0 ℤ (h.fg 0)
  exact _root_.not_finite (ZerothHomotopy (Space d))

/-- The zeroth rational Betti number fails to be finite. -/
theorem not_eulerCharacteristicZero : ¬EulerCharacteristicZeroSpace (Space d) := by
  intro h
  have := infinite_components d
  obtain ⟨_, _, hf, _⟩ := h.out
  have := FiniteComponentRange.finite_of_finiteH0 ℚ (hf 0)
  exact _root_.not_finite (ZerothHomotopy (Space d))

/-- A dense path component cannot be mapped onto a closed unmarked line. -/
theorem not_homogeneous (hd : DenseRange d) : ¬HomogeneousSpace (Space d) := by
  intro h
  obtain ⟨x, hx⟩ := (infinite_unmarked d).nonempty
  obtain ⟨e, he⟩ := h.out (mk d (d 0, 0)) (mk d (x, 0))
  have hc := isClosedMap_mk d _ ((isClosed_singleton (x := x)).prod
    (isClosed_univ (X := ℝ)))
  have hd' := e.surjective.denseRange.dense_image e.continuous (dense_marked d hd)
  have hm : mk d (d 0, 0) ∈ mk d '' ({x} ×ˢ (univ : Set ℝ)) := by
    apply closure_minimal _ hc (hd' _)
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨n, t, rfl⟩ := mem_iUnion.mp hz
    have hj := (joined_mark d n t).map e.continuous
    rw [he] at hj
    obtain ⟨⟨y, s⟩, hy⟩ := surjective_mk d (e (mk d (d n, t)))
    rw [← hy] at hj
    exact ⟨(y, s), ⟨(eq_of_joined_unmarked d hx hj).symm, mem_univ _⟩, hy⟩
  obtain ⟨⟨z, t⟩, ⟨hz, _⟩, heq⟩ := hm
  change z = x at hz
  subst z
  exact hx ⟨0, (eq_of_joined_unmarked d hx (heq ▸ Joined.refl _ :
    Joined (mk d (x, t)) (mk d (d 0, 0)))).symm⟩

/-- Removing an unmarked point leaves the dense connected set of marked lines intact. -/
theorem not_cutPointSpace (hd : DenseRange d) : ¬CutPointSpace (Space d) := by
  intro h
  obtain ⟨x, hx⟩ := (infinite_unmarked d).nonempty
  apply h.cut (mk d (x, 0))
  have hc := IsPreconnected.iUnion_of_chain
    (fun n ↦ isPreconnected_range (continuous_line d (d n)))
    (fun n ↦ ⟨_, ⟨(n : ℝ), rfl⟩, (n : ℝ), (pinch d n).symm⟩)
  refine hc.subset_closure ?_ (fun z _ ↦ dense_marked d hd z)
  intro z hz he
  obtain ⟨n, t, rfl⟩ := mem_iUnion.mp hz
  change mk d (d n, t) = mk d (x, 0) at he
  have hj : Joined (mk d (x, 0)) (mk d (d n, t)) := by rw [he]
  exact hx ⟨n, (eq_of_joined_unmarked d hx hj).symm⟩

end TopologyByExample.PinchedCylinder
