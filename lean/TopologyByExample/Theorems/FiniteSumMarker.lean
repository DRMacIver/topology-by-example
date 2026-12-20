/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.ProjectionMarker
public import TopologyByExample.Theorems.ProjectionGroups
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Selecting summands with a prescribed fixed point behaviour

Record failure of each conjunctive property and success of each disjunctive property.
These changes combine by union under nonempty sums. Each requested change needs only
one summand that makes it and makes no forbidden change. The argument works within
any class closed under sums. In particular, finite and connected inputs allow us
to work within spaces having finitely many clopen sets, where the orbit and
compact-open coordinates also obey conjunction laws.

To preserve the fixed point property for homeomorphisms, distinguish one nontrivial
connected example with that property. Only supply changes still missing there. This
automatically discards every other copy of the distinguished example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
The product extension was written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

open Finset TopologicalSpace

namespace TopologyByExample.IndependentProjection

variable {X Y M : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace M]

/-- A clopen subset of a product contains whole fibres of the connected factor.
Every homeomorphism of that factor restricts to the subset by acting on its coordinate. -/
theorem not_hfpp_clopen_prod [ConnectedSpace Y] (hy : ¬ HomeomorphismFixedPointProperty Y)
    {S : Set (X × Y)} (hs : IsClopen S) : ¬ HomeomorphismFixedPointProperty S := by
  intro h
  refine hy ⟨fun f ↦ ?_⟩
  let e := (_root_.Homeomorph.refl X).prodCongr f
  have fibre (x : X) (y z : Y) (hxy : (x, y) ∈ S) : (x, z) ∈ S := by
    have hc : IsClopen ((fun w : Y ↦ (x, w)) ⁻¹' S) :=
      hs.preimage (continuous_const.prodMk continuous_id)
    exact Set.eq_univ_iff_forall.mp (hc.eq_univ ⟨y, hxy⟩) z
  have hi (p : X × Y) : p ∈ S ↔ e p ∈ S :=
    ⟨fibre p.1 p.2 (f p.2), fibre p.1 (f p.2) p.2⟩
  obtain ⟨p, hp⟩ := h.out (e.subtype hi)
  exact ⟨p.val.2, congrArg (fun q : S ↦ q.val.2) hp⟩

/-- A connected second factor failing HFPP rules out every clopen copy of an HFPP marker. -/
theorem MarkerAvoids.prod_right [HomeomorphismFixedPointProperty M] [ConnectedSpace Y]
    (hy : ¬ HomeomorphismFixedPointProperty Y) : MarkerAvoids M (X × Y) := by
  rintro S hs ⟨e⟩
  exact not_hfpp_clopen_prod hy hs (Homeomorph.homeomorphismFixedPointProperty_of_homeomorph e)

/-- Interchanging the factors gives the same exclusion for a connected first factor. -/
theorem MarkerAvoids.prod_left [HomeomorphismFixedPointProperty M] [ConnectedSpace X]
    (hx : ¬ HomeomorphismFixedPointProperty X) : MarkerAvoids M (X × Y) := by
  rintro S hs ⟨e⟩
  let c := _root_.Homeomorph.prodComm X Y
  exact MarkerAvoids.prod_right (M := M) hx (c '' S)
    ⟨c.isClosedMap _ hs.isClosed, c.isOpenMap _ hs.isOpen⟩ ⟨e.trans (c.image S)⟩

/-- A nontrivial connected space cannot occur in a totally disconnected space. -/
theorem MarkerAvoids.of_totallyDisconnected {M X : Type} [TopologicalSpace M]
    [TopologicalSpace X] [Nontrivial M] [ConnectedSpace M] [TotallyDisconnectedSpace X] :
    MarkerAvoids M X := by
  rintro S _ ⟨e⟩
  have hc : IsConnected S := isConnected_iff_connectedSpace.mpr
    (e.surjective.connectedSpace e.continuous)
  obtain ⟨x, y, hxy⟩ := exists_pair_ne M
  have h := hc.isPreconnected.subsingleton (e x).property (e y).property
  exact hxy (e.injective (Subtype.ext h))

/-- Finite spaces have only finitely many clopen subsets. -/
theorem finiteClopens_of_finite (X : Type*) [TopologicalSpace X] [Finite X] :
    Finite (Clopens X) :=
  Finite.of_injective (fun U : Clopens X ↦ (U : Set X)) SetLike.coe_injective

/-- A family of homeomorphism-invariant predicates that combine by disjunction on
nonempty sums. Negate a conjunctive property to use it as a coordinate. -/
structure SumCoordinates (ι : Type*) where
  /-- The class of spaces on which these sum laws hold. -/
  admissible (X : Type) [TopologicalSpace X] : Prop
  /-- The construction stays within the class. -/
  closed (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] :
    admissible X → admissible Y → admissible (X ⊕ Y)
  /-- The change recorded at each coordinate. -/
  changed (X : Type) [TopologicalSpace X] : ι → Prop
  /-- The coordinates depend only on the homeomorphism type. -/
  invariant {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) (i : ι) :
    changed X i ↔ changed Y i
  /-- The changes on a sum are the union of the changes on its summands. -/
  sum_iff (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y] [Nonempty X] [Nonempty Y]
    (_ : admissible X) (_ : admissible Y) (i : ι) : changed (X ⊕ Y) i ↔ changed X i ∨ changed Y i

namespace SumCoordinates

variable {ι : Type*} (p : SumCoordinates ι) (t : Finset ι)

/-- The space makes no change outside the target. -/
@[expose] def Fits (X : Type) [TopologicalSpace X] : Prop :=
  ∀ i, p.changed X i → i ∈ t

private theorem cover (C : ∀ (X : Type) [TopologicalSpace X], Prop)
    (inside : ∀ (X : Type) [TopologicalSpace X], C X → p.admissible X)
    (hsum : ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y], C X → C Y → C (X ⊕ Y))
    {Z : Type} [TopologicalSpace Z] [Nonempty Z] (hz : C Z) (fit : p.Fits t Z)
    (s : Finset ι) (supply : ∀ i ∈ s, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ C X ∧ p.Fits t X ∧ p.changed X i) :
    ∃ (X : Type) (_ : TopologicalSpace X), Nonempty X ∧ C X ∧ p.Fits t X ∧
      ∀ i ∈ s, p.changed X i := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    exact ⟨Z, inferInstance, inferInstance, hz, fit, fun i h ↦ (notMem_empty i h).elim⟩
  | @insert i s _ ih =>
    obtain ⟨X, tx, nx, hx, fx, hi⟩ := supply i (mem_insert_self _ _)
    obtain ⟨Y, ty, ny, hy, fy, tail⟩ := ih (fun j h ↦ supply j (mem_insert_of_mem h))
    refine ⟨X ⊕ Y, inferInstance, inferInstance, hsum X Y hx hy, ?_, ?_⟩
    · exact fun j h ↦ ((p.sum_iff X Y (inside X hx) (inside Y hy) j).mp h).elim (fx j) (fy j)
    · intro j hj
      apply (p.sum_iff X Y (inside X hx) (inside Y hy) j).mpr
      rcases mem_insert.mp hj with rfl | h
      · exact Or.inl hi
      · exact Or.inr (tail j h)

/-- A nonempty admissible space, even for the empty target, and a supplier of each
requested change suffice to realise the target without the homeomorphism fixed point
property. Interchange the two copies of the resulting sum. -/
theorem realise_without_hfpp {Z : Type} [TopologicalSpace Z] [Nonempty Z]
    (hz : p.admissible Z) (fit : p.Fits t Z)
    (supply : ∀ i ∈ t, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧ p.Fits t X ∧ p.changed X i) :
    ∃ (X : Type) (_ : TopologicalSpace X), ¬ HomeomorphismFixedPointProperty X ∧
      ∀ i, p.changed X i ↔ i ∈ t := by
  obtain ⟨X, tx, nx, ha, fx, hx⟩ :=
    p.cover t p.admissible (fun _ _ h ↦ h) p.closed hz fit t supply
  refine ⟨X ⊕ X, inferInstance, not_hfpp_double X, fun i ↦ ?_⟩
  rw [p.sum_iff X X ha ha, or_self]
  exact ⟨fx i, hx i⟩

/-- A nontrivial connected marker controls the homeomorphism fixed point property.
For each requested change missing on the marker, a connected supplier must be
non-homeomorphic to the marker, and a totally disconnected one cannot contain it.
Alternatively a supplier may directly exclude clopen copies, as in
`MarkerAvoids.prod_right` and `MarkerAvoids.prod_left`. -/
theorem realise_with_hfpp {M : Type} [TopologicalSpace M] [Nontrivial M] [ConnectedSpace M]
    [HomeomorphismFixedPointProperty M] (hm : p.admissible M) (fit : p.Fits t M)
    (supply : ∀ i ∈ t, ¬ p.changed M i → ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ p.admissible X ∧
        (ConnectedSpace X ∨ TotallyDisconnectedSpace X ∨ MarkerAvoids M X) ∧
        p.Fits t X ∧ p.changed X i) :
    ∃ (X : Type) (_ : TopologicalSpace X), HomeomorphismFixedPointProperty X ∧
      ∀ i, p.changed X i ↔ i ∈ t := by
  classical
  let s := t.filter fun i ↦ ¬ p.changed M i
  have hs : ∀ i ∈ s, ∃ (X : Type) (_ : TopologicalSpace X),
      Nonempty X ∧ (p.admissible X ∧ MarkerAvoids M X) ∧ p.Fits t X ∧ p.changed X i := by
    intro i hi
    obtain ⟨hit, hmi⟩ := mem_filter.mp hi
    obtain ⟨X, tx, nx, ha, h, fx, hx⟩ := supply i hit hmi
    refine ⟨X, tx, nx, ⟨ha, ?_⟩, fx, hx⟩
    rcases h with hc | hd | havoid
    · apply MarkerAvoids.of_connected
      rintro ⟨e⟩
      exact hmi ((p.invariant e i).mpr hx)
    · exact MarkerAvoids.of_totallyDisconnected
    · exact havoid
  by_cases h : s.Nonempty
  · obtain ⟨i, hi⟩ := h
    obtain ⟨Z, tz, nz, hz, fz, _⟩ := hs i hi
    obtain ⟨X, tx, nx, hx, fx, tail⟩ :=
      p.cover t (fun X _ ↦ p.admissible X ∧ MarkerAvoids M X) (fun _ _ h ↦ h.1)
        (fun X Y _ _ a b ↦ ⟨p.closed X Y a.1 b.1, a.2.sum b.2⟩) hz fz s hs
    refine ⟨M ⊕ X, inferInstance, HomeoGroups.sum_hfpp_of_left_of_inv hx.2.invariant,
      fun j ↦ ?_⟩
    rw [p.sum_iff M X hm hx.1]
    refine ⟨fun hj ↦ hj.elim (fit j) (fx j), fun hj ↦ ?_⟩
    exact or_iff_not_imp_left.mpr fun hmiss ↦ tail j (mem_filter.mpr ⟨hj, hmiss⟩)
  · refine ⟨M, inferInstance, inferInstance, fun i ↦ ⟨fit i, fun hi ↦ ?_⟩⟩
    by_contra hmi
    exact h ⟨i, mem_filter.mpr ⟨hi, hmi⟩⟩

end SumCoordinates

end TopologyByExample.IndependentProjection
