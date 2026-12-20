/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCoarseningDimension
public import TopologyByExample.Theorems.MarkedCoarseningFiniteCircles
public import TopologyByExample.Theorems.MarkedCoarseningTests

/-!
# Two circles with one, two or three marks

Always mark 1 on the first circle. The empty set, a singleton and an
antipodal pair on the second give the three possible answers to the
two fixed point tests without changing any compact Hausdorff probes.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.MarkedCoarsening

open CompactTests

/-- A countable k-network for the old metrizable topology remains a
countable k-network after any marking. -/
theorem countableKNetwork {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    [h : CountableKNetwork X] {A : Set X} : CountableKNetwork (MarkedCoarsening A) := by
  obtain ⟨N, hn, hnet⟩ := h.out
  refine ⟨⟨(fun s ↦ val ⁻¹' s) '' N, hn.image _, fun K hk U ho hs ↦ ?_⟩⟩
  obtain ⟨F, hF, hf, hK, hU⟩ := hnet _ ((isCompact_val_image K).mpr hk) _ ho.1
    (by rintro _ ⟨x, hx, rfl⟩; exact hs hx)
  refine ⟨_, image_mono hF, hf.image (fun s ↦ val ⁻¹' s), fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨s, hs, hxs⟩ := hK (mem_image_of_mem val hx)
    exact mem_sUnion.mpr ⟨_, mem_image_of_mem _ hs, hxs⟩
  obtain ⟨_, ⟨s, hs, rfl⟩, hxs⟩ := hx
  exact hU (mem_sUnion.mpr ⟨s, hs, hxs⟩)

/-- Mark 1 on the first circle and the set S on the second. -/
def twoMarks (S : Set Circle) : Bool → Set Circle
  | false => {1}
  | true => S

/-- The marked space on two circles. -/
abbrev TwoCircles (S : Set Circle) := MarkedCoarsening (marks (twoMarks S))

namespace TwoCircles

variable (S : Set Circle)

/-- There is always a mark on the first circle. -/
theorem marked : (marks (twoMarks S)).Nonempty := ⟨(false, 1), rfl⟩

/-- The two circles are nonempty. -/
theorem nonempty : Nonempty (TwoCircles S) := inferInstance

/-- The two circles remain compact after marking. -/
theorem compact : CompactSpace (TwoCircles S) := MarkedCoarsening.compact

/-- Every marking gives the same family of maps from compactly generated spaces. -/
theorem probes {D : Type*} [TopologicalSpace D] [CompactlyGeneratedSpace D]
    (f : D → Bool × Circle) :
    Continuous (of (marks (twoMarks S)) ∘ f) ↔ Continuous f :=
  continuous_iff _

/-- The marked circles satisfy the compact coincidence test. -/
theorem kTwoHausdorff : KTwoHausdorff (TwoCircles S) := MarkedCoarsening.kTwoHausdorff

/-- The marked circles are coherent. -/
theorem coherent : CoherentSpace (TwoCircles S) := MarkedCoarsening.coherent

/-- The old countable basis is a countable k-network. -/
theorem countableKNetwork : CountableKNetwork (TwoCircles S) := by
  have := CountableKNetwork.of_secondCountable (X := Bool × Circle)
  exact MarkedCoarsening.countableKNetwork

/-- No marking of this form gives a weak Hausdorff space. -/
theorem not_weakHausdorff : ¬ WeakHausdorffSpace (TwoCircles S) := by
  intro h
  exact large_circles univ isOpen_univ univ_nonempty
    ((compact_separation_iff (marked S)).1.mp h univ isCompact_univ)

/-- The compactly generated topology is strictly finer. -/
theorem not_compactlyGenerated : ¬ CompactlyGeneratedSpace (TwoCircles S) := by
  intro h
  have hc := (compactlyGenerated_iff.mp h).resolve_left (marked S).ne_empty
  exact large_circles (ι := Bool) univ isOpen_univ univ_nonempty countable_univ

/-- The first mark forces connectedness. -/
theorem connected : PreconnectedSpace (TwoCircles S) :=
  (MarkedCoarsening.connected large_circles (marked S)).toPreconnectedSpace

/-- The resulting space is locally connected. -/
theorem locallyConnected : LocallyConnectedSpace (TwoCircles S) := by
  have := Circle.locallyPathConnectedSpace
  exact MarkedCoarsening.locallyConnected large_circles

/-- The original circles are exactly the path components. -/
theorem joined_iff (p q : TwoCircles S) : Joined p q ↔ p.val.1 = q.val.1 := by
  constructor
  · rintro ⟨γ⟩
    have hγ := (probes S (val ∘ γ)).mp γ.continuous
    have hs := (isPreconnected_range hγ.fst).subsingleton
    simpa using hs (mem_range_self 0) (mem_range_self 1)
  obtain ⟨⟨i, x⟩⟩ := p
  obtain ⟨⟨j, y⟩⟩ := q
  intro he
  change i = j at he
  subst j
  exact ((Circle.pathPreconnectedSpace.joined x y).map
    (continuous_const.prodMk continuous_id : Continuous (Prod.mk i))).map continuous_of

/-- The marked space is disconnected by the path test. -/
theorem not_pathConnected : ¬ PathPreconnectedSpace (TwoCircles S) := by
  intro h
  exact Bool.false_ne_true ((joined_iff S _ _).mp (h.joined (mk (false, 1)) (mk (true, 1))))

/-- The marking has cardinality one more than S. -/
theorem encard : (marks (twoMarks S)).encard = S.encard + 1 := by
  have h : marks (twoMarks S) = insert (false, 1) (Prod.mk true '' S) := by
    ext ⟨b, z⟩
    cases b <;> simp [marks, twoMarks]
  rw [h, encard_insert_of_notMem (by simp)]
  exact congrArg (· + 1) ((show Injective (Prod.mk true : Circle → Bool × Circle)
    from fun _ _ h ↦ congrArg Prod.snd h).encard_image S)

/-- Exact dimension of the marked space, also for infinite S. -/
theorem dimension (n : ℕ) : CoveringDimLe (TwoCircles S) n ↔ S.encard + 1 ≤ n := by
  rw [coveringDimLe_iff (marked S) large_circles, encard]

variable {S}

/-- A finite second marking gives finite covering dimension. -/
theorem finiteDimensional (h : S.Finite) : FiniteDimensionalSpace (TwoCircles S) := by
  refine ⟨S.ncard + 1, (dimension S _).mpr ?_⟩
  rw [← h.cast_ncard_eq, Nat.cast_add, Nat.cast_one]

private theorem finite_twoMarks (h : S.Finite) : ∀ i, (twoMarks S i).Finite
  | false => finite_singleton _
  | true => h

/-- Finite second markings give finitely many orbits. -/
theorem finitelyManyOrbits (h : S.Finite) : FinitelyManyOrbitsSpace (TwoCircles S) :=
  MarkedCoarsening.finitelyManyOrbits (finite_twoMarks h)

/-- The orbit of the first mark is never open for finite markings. -/
theorem not_openOrbits (h : S.Finite) : ¬ OpenOrbitsSpace (TwoCircles S) :=
  MarkedCoarsening.not_openOrbits (finite_twoMarks h) (marked _)

/-- Adding any positive finite number of marks destroys the fixed point property. -/
theorem fixed_iff (h : S.Finite) : FixedPointProperty (TwoCircles S) ↔ S = ∅ := by
  rw [(circles_fixed_iff (finite_twoMarks h)).1]
  simp [Bool.exists_bool, Bool.forall_bool, twoMarks]

/-- Adding exactly one further mark allows a fixed-point-free homeomorphism. -/
theorem homeomorphismFixed_iff (h : S.Finite) :
    HomeomorphismFixedPointProperty (TwoCircles S) ↔ S.ncard ≠ 1 := by
  rw [(circles_fixed_iff (finite_twoMarks h)).2]
  simp [ExistsUnique, Bool.exists_bool, Bool.forall_bool, twoMarks]

/-- The antipodal pair used on the second circle. -/
def pair : Set Circle := {1, -1}

/-- The two antipodes are a finite set. -/
theorem finite_pair : pair.Finite := (finite_singleton _).insert _

/-- The antipodal pair has size two. -/
theorem pair_ncard : pair.ncard = 2 := ncard_pair Circle.one_ne_neg_one

/-- The first example has covering dimension one. -/
theorem dimension_one : DimAtMostOneSpace (TwoCircles ∅) :=
  ⟨(dimension _ _).mpr (by simp)⟩

/-- The second example exceeds dimension one. -/
theorem dimension_two : ¬ DimAtMostOneSpace (TwoCircles {1}) :=
  by
    intro h
    have hh := (dimension _ _).mp h.out
    rw [encard_singleton] at hh
    norm_num at hh

/-- The third example exceeds dimension one. -/
theorem dimension_three : ¬ DimAtMostOneSpace (TwoCircles pair) := by
  intro h
  have hh := (dimension _ _).mp h.out
  rw [← finite_pair.cast_ncard_eq, pair_ncard] at hh
  norm_num at hh

/-- One mark on the first circle gives a fixed point for every continuous map. -/
theorem fixed_one : FixedPointProperty (TwoCircles ∅) := (fixed_iff finite_empty).mpr rfl

/-- The same space has the homeomorphism fixed point property. -/
theorem homeomorphismFixed_one : HomeomorphismFixedPointProperty (TwoCircles ∅) :=
  ⟨fun e ↦ fixed_one.out e e.continuous⟩

/-- One mark on each circle allows a continuous map without fixed points. -/
theorem not_fixed_two : ¬ FixedPointProperty (TwoCircles {1}) :=
  fun h ↦ (singleton_nonempty _).ne_empty ((fixed_iff (finite_singleton _)).mp h)

/-- Interchanging the singly marked circles gives a homeomorphism without fixed points. -/
theorem not_homeomorphismFixed_two : ¬ HomeomorphismFixedPointProperty (TwoCircles {1}) :=
  fun h ↦ (homeomorphismFixed_iff (finite_singleton _)).mp h (ncard_singleton _)

/-- Swap the circles, squaring on the way back to the singly marked circle. -/
def swapSquare (x : TwoCircles pair) : TwoCircles pair :=
  mk (!x.val.1, x.val.2 ^ (if x.val.1 then 2 else 1 : ℕ))

/-- The two marks on the second circle have the same square. -/
theorem swapSquare_spec : Continuous swapSquare ∧ ∀ x, swapSquare x ≠ x := by
  let n (b : Bool) : ℕ := if b then 2 else 1
  let f (p : Bool × Circle) := (!p.1, p.2 ^ n p.1)
  have hn (b : Bool) : 0 < n b := by cases b <;> decide
  have hm : MapsTo f (marks (twoMarks pair)) (marks (twoMarks pair)) := by
    rintro ⟨b, z⟩ h
    change z ∈ twoMarks pair b at h
    change z ^ n b ∈ twoMarks pair (!b)
    cases b
    · have hz : z = 1 := h
      simp [hz, twoMarks, pair]
    · rcases (show z = 1 ∨ z = -1 from h) with rfl | rfl <;> simp [n, twoMarks]
  refine ⟨continuous_of_mapsTo ?_ hm ?_, fun x hx ↦ ?_⟩
  · refine continuous_prod_of_discrete_left.mpr fun b ↦ ?_
    change Continuous (fun z : Circle ↦ (!b, z ^ n b))
    fun_prop
  · intro y
    refine ((finite_iUnion fun b ↦ (finite_power_fibre (hn b) y.2).image (Prod.mk b)).subset
      ?_).countable
    exact fun p h ↦ mem_iUnion.mpr ⟨p.1, p.2, congrArg Prod.snd h, rfl⟩
  · have he : (!x.val.1) = x.val.1 := congrArg (fun y : TwoCircles pair ↦ y.val.1) hx
    cases h : x.val.1 <;> simp [h] at he

/-- A singleton and an antipodal pair still allow a continuous map without fixed points. -/
theorem not_fixed_three : ¬ FixedPointProperty (TwoCircles pair) := by
  intro h
  obtain ⟨x, hx⟩ := h.out _ swapSquare_spec.1
  exact swapSquare_spec.2 x hx

/-- A singleton and an antipodal pair force a fixed point for every homeomorphism. -/
theorem homeomorphismFixed_three : HomeomorphismFixedPointProperty (TwoCircles pair) :=
  (homeomorphismFixed_iff finite_pair).mpr (by rw [pair_ncard]; decide)

end TwoCircles

end TopologyByExample.MarkedCoarsening
