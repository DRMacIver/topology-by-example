/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.ConstructionsSemiregular
public import TopologyByExample.Slices.FiniteT0.UpperBoundBasic
public import TopologyByExample.Slices.FiniteT0.UpperBoundBasic2
public import TopologyByExample.Wip.FiniteT0FullCode

/-!
# Destroying semiregularity without changing the automorphism group

Put a single new point immediately above each maximal point. The old points
are precisely the nonmaximal points, so every automorphism restricts to one
of the original space. Its action there determines the new points as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.FastCap

open Decoration FiniteT0 Topology

/-- Add a unique successor to each maximal point. -/
abbrev Cap (X : Type*) [PartialOrder X] := Decoration X {x | IsMax x}

variable {X : Type*} [PartialOrder X]

private theorem old (x : X) : ¬ IsMax (of x : Cap X) := by
  intro h
  exact not_top_le_of ⟨x, fun _ hxy ↦ of_le_of.mp (h (of_le_of.mpr hxy))⟩ x
    (h (of_le_top.mpr le_rfl))

theorem not_semiregular [Finite X] [Nonempty X] : ¬ SemiregularSpace (Cap X) := by
  intro h
  obtain ⟨m, -, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True)
    (a := Classical.arbitrary X) trivial
  have hmax : IsMax m := fun _ hle ↦ hm.2 trivial hle
  let t : {x : X | IsMax x} := ⟨m, hmax⟩
  apply not_top_le_of t m
  apply semiregularSpace_iff_common_upper_bounds.mp h
  intro z hz
  refine ⟨top t, le_rfl, ?_⟩
  cases z with
  | of p => exact of_le_top.mpr (hmax (of_le_of.mp hz))
  | top p => exact top_le_top.mpr (Subtype.ext (hmax.eq_of_le (of_le_top.mp hz)).symm)

private def lift (f : Equiv.Perm X) (hf : PreservesOrder f) : Equiv.Perm (Cap X) :=
  extend f (isMax_apply_iff_of_preservesOrder hf)

private theorem preserves_lift {f : Equiv.Perm X} (hf : PreservesOrder f) :
    PreservesOrder (lift f hf) := preservesOrder_extend _ hf

private theorem maps_old {e : Equiv.Perm (Cap X)} (he : PreservesOrder e) (x : X) :
    ∃ y : X, e (of x) = of y := by
  cases h : e (of x) with
  | of y => exact ⟨y, rfl⟩
  | top t => exact (old x ((isMax_apply_iff_of_preservesOrder he _).mp
      (h.symm ▸ isMax_top t))).elim

private theorem restrict {e : Equiv.Perm (Cap X)} (he : PreservesOrder e) :
    ∃ (f : Equiv.Perm X) (hf : PreservesOrder f), e = lift f hf := by
  choose g hg using maps_old he
  choose j hj using maps_old he.symm
  let f : Equiv.Perm X := ⟨g, j,
    fun x ↦ of_injective (S := {x : X | IsMax x}) (by rw [← hj, ← hg, e.symm_apply_apply]),
    fun x ↦ of_injective (S := {x : X | IsMax x}) (by rw [← hg, ← hj, e.apply_symm_apply])⟩
  have hf : PreservesOrder f := by
    intro x y
    change g x ≤ g y ↔ x ≤ y
    rw [← of_le_of (S := {x : X | IsMax x}), ← hg, ← hg, he, of_le_of]
  refine ⟨f, hf, Equiv.ext fun z ↦ ?_⟩
  cases z with
  | of x => exact hg x
  | top t =>
    have hm := (isMax_apply_iff_of_preservesOrder he _).mpr (isMax_top t)
    have hl := (he _ _).mpr (of_le_top.mpr (le_refl t.val) : (of t.val : Cap X) ≤ top t)
    rw [hg] at hl
    cases h : e (top t) with
    | of y => exact (old y (h ▸ hm)).elim
    | top u =>
      rw [h] at hl
      exact congrArg top (Subtype.ext
        (((isMax_apply_iff_of_preservesOrder hf _).mpr t.property).eq_of_le
          (of_le_top.mp hl)).symm)

theorem rigid_iff : OrderRigid (Cap X) ↔ OrderRigid X := by
  constructor
  · exact fun h f hf x ↦ of_injective (h _ (preserves_lift hf) (of x))
  · intro h e he
    obtain ⟨f, hf, rfl⟩ := restrict he
    rintro (x | t)
    · exact congrArg of (h f hf x)
    · exact congrArg top (Subtype.ext (h f hf t))

theorem abelian_iff : OrderAutomorphismsCommute (Cap X) ↔ OrderAutomorphismsCommute X := by
  constructor
  · intro h f g hf hg x
    exact of_injective (h _ _ (preserves_lift hf) (preserves_lift hg) (of x))
  · intro h e d he hd
    obtain ⟨f, hf, rfl⟩ := restrict he
    obtain ⟨g, hg, rfl⟩ := restrict hd
    rintro (x | t)
    · exact congrArg of (h f g hf hg x)
    · exact congrArg top (Subtype.ext (h f g hf hg t))

theorem hfpp_iff : OrderAutomorphismFixedPointProperty (Cap X) ↔
    OrderAutomorphismFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨x | t, hx⟩ := h _ (preserves_lift hf)
    · exact ⟨x, of_injective hx⟩
    · exact ⟨t, congrArg Subtype.val (Decoration.top.inj hx)⟩
  · intro h e he
    obtain ⟨f, hf, rfl⟩ := restrict he
    obtain ⟨x, hx⟩ := h f hf
    exact ⟨of x, congrArg of hx⟩

/-- A monotone retraction whose composite with the inclusion is comparable with the identity. -/
structure ComparableRetraction (Y X : Type*) [PartialOrder Y] [PartialOrder X] where
  /-- Projection onto the smaller order. -/
  r : Y → X
  /-- Embedding of the smaller order. -/
  i : X → Y
  mr : Monotone r
  mi : Monotone i
  fix : ∀ x, r (i x) = x
  comparable : (∀ y, i (r y) ≤ y) ∨ (∀ y, y ≤ i (r y))

namespace ComparableRetraction

variable {Y : Type*} [PartialOrder Y] (d : ComparableRetraction Y X)

include d in
theorem fpp [Finite Y] : OrderFixedPointProperty Y ↔ OrderFixedPointProperty X := by
  constructor
  · intro h f hf
    obtain ⟨y, hy⟩ := h (fun y ↦ d.i (f (d.r y))) (fun _ _ h ↦ d.mi (hf _ _ (d.mr h)))
    exact ⟨d.r y, (d.fix _).symm.trans (congrArg d.r hy)⟩
  · intro h f hf
    obtain ⟨x, hx⟩ := h (fun x ↦ d.r (f (d.i x))) (fun _ _ h ↦ d.mr (hf _ _ (d.mi h)))
    rcases d.comparable with h | h
    · exact exists_apply_eq_of_le_apply (fun _ _ h ↦ hf _ _ h) (a := d.i x)
        ((congrArg d.i hx).symm.le.trans (h _))
    · exact exists_apply_eq_of_apply_le (fun _ _ h ↦ hf _ _ h) (a := d.i x)
        ((h _).trans (congrArg d.i hx).le)

/-- Restrict to the full preimage of a set in the smaller order. -/
def onSet (s : Set X) : ComparableRetraction (d.r ⁻¹' s) s where
  r y := ⟨d.r y, y.property⟩
  i x := ⟨d.i x, show d.r (d.i x) ∈ s by rw [d.fix]; exact x.property⟩
  mr := fun _ _ h ↦ d.mr h
  mi := fun _ _ h ↦ d.mi h
  fix x := Subtype.ext (d.fix x)
  comparable := d.comparable.imp (fun h y ↦ h y) (fun h y ↦ h y)

variable [TopologicalSpace X] [Topology.IsUpperSet X] [TopologicalSpace Y]
  [Topology.IsUpperSet Y]

/-- The inequalities give a homotopy between the composite and the identity. -/
def equiv : ContinuousMap.HomotopyEquiv Y X where
  toFun := ⟨d.r, Topology.IsUpperSet.monotone_iff_continuous.mp d.mr⟩
  invFun := ⟨d.i, Topology.IsUpperSet.monotone_iff_continuous.mp d.mi⟩
  left_inv := by
    rcases d.comparable with h | h
    · exact (homotopicRel_of_le (fun y ↦ h y)).homotopic.symm
    · exact (homotopicRel_of_le (fun y ↦ h y)).homotopic
  right_inv := (homotopicRel_of_le (fun x ↦ (d.fix x).le)).homotopic.symm

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
theorem clopen {s : Set Y} (hs : IsClopen s) : d.r ⁻¹' (d.i ⁻¹' s) = s := by
  ext y
  change d.i (d.r y) ∈ s ↔ y ∈ s
  have mem {a b : Y} (hab : a ≤ b) : a ∈ s ↔ b ∈ s :=
    ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.2 hab,
     fun h ↦ Classical.byContradiction fun hn ↦
       Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hs.1.isOpen_compl hab hn h⟩
  exact d.comparable.elim (fun h ↦ mem (h y)) (fun h ↦ (mem (h y)).symm)

include d in
theorem connected : PreconnectedSpace Y ↔ PreconnectedSpace X := by
  rw [preconnectedSpace_iff_clopen, preconnectedSpace_iff_clopen]
  constructor
  · intro h s hs
    have he : d.i ⁻¹' (d.r ⁻¹' s) = s := by
      ext x
      change d.r (d.i x) ∈ s ↔ x ∈ s
      rw [d.fix]
    rw [← he]
    rcases h _ (hs.preimage d.equiv.toFun.continuous) with h | h <;>
      change d.r ⁻¹' s = _ at h <;> simp [h]
  · intro h s hs
    rw [← d.clopen hs]
    rcases h _ (hs.preimage d.equiv.invFun.continuous) with h | h <;>
      change d.i ⁻¹' s = _ at h <;> simp [h]

private theorem h_iff [Finite X] :
    AdmitsHSpaceStructure X ↔ ∃ s : Set X, IsClopen s ∧ ContractibleSpace s := by
  classical
  constructor
  · intro h
    obtain ⟨x, hx⟩ := exists_contractible_pathComponent h
    exact ⟨_, isClopen_pathComponent x, hx⟩
  · rintro ⟨s, hs, hc⟩
    let := Fintype.ofFinite s
    obtain ⟨e, he⟩ := contractibleSpace_iff_exists_dismantles.mp hc
    obtain ⟨⟨h⟩⟩ := admitsHSpaceStructure_of_dismantles he
    exact ⟨⟨hSpaceOfClopenSubtype hs h⟩⟩

include d in
theorem hSpace [Finite X] [Finite Y] : AdmitsHSpaceStructure Y ↔ AdmitsHSpaceStructure X := by
  rw [h_iff, h_iff]
  constructor
  · rintro ⟨s, hs, hc⟩
    refine ⟨d.i ⁻¹' s, hs.preimage d.equiv.invFun.continuous,
      (d.onSet _).equiv.contractibleSpace_iff.mp ?_⟩
    rwa [d.clopen hs]
  · rintro ⟨s, hs, hc⟩
    exact ⟨d.r ⁻¹' s, hs.preimage d.equiv.toFun.continuous,
      (d.onSet s).equiv.contractibleSpace_iff.mpr hc⟩

end ComparableRetraction

/-- Collapse every new point to the point supporting it. -/
def collapse (S : Set X) : ComparableRetraction (Decoration X S) X where
  r
    | of x => x
    | top t => t
  i := of
  mr := by
    rintro (x | t) (y | u) h
    · exact of_le_of.mp h
    · exact of_le_top.mp h
    · exact (not_top_le_of t y h).elim
    · cases top_le_top.mp h
      exact le_rfl
  mi := fun _ _ h ↦ of_le_of.mpr h
  fix _ := rfl
  comparable := Or.inl (by
    rintro (x | t)
    · exact le_rfl
    · exact of_le_top.mpr le_rfl)

open UpperBound in
theorem negative {A : Type} [TopologicalSpace A] [Finite A] [T0Space A]
    (hn : ¬ NormalSpace A) (he : ¬ ExtremallyDisconnected A) :
    ¬ DiscreteTopology A ∧ ¬ IndiscreteTopology A ∧ ¬ IsEmpty A ∧ Nat.card A ≠ 1 ∧
    ¬ AlmostDiscreteSpace A ∧ ¬ UniquelyHomogeneousSpace A ∧ ¬ CompletelyNormalSpace A ∧
    ¬ HereditarilyConnectedSpace A ∧ ¬ PreirreducibleSpace A ∧ ¬ UltraconnectedSpace A ∧
    ¬ BiconnectedSpace A ∧ ¬ HasDispersionPoint A := by
  have h0 := clause_discrete_extremallyDisconnected A
  have h1 := clause_indiscrete_uniquelyHomogeneous A
  have h2 := clause_empty_indiscrete A
  have h3 := clause_sizeOne_indiscrete A
  have h4 := clause_almostDiscrete_completelyNormal A
  have h5 := clause_uniquelyHomogeneous_discrete A
  have h9 := clause_completelyNormal_normal A
  have h14 := clause_hereditarilyConnected_completelyNormal A
  have h15 := clause_hyperconnected_extremallyDisconnected A
  have h16 := clause_ultraconnected_normal A
  have h17 := clause_biconnected_almostDiscrete_extremallyDisconnected A
  have h18 := clause_dispersion_biconnected A
  simp only [exists_mem_clause_cons, List.not_mem_nil, false_and, exists_false, or_false,
    litHolds_true, litHolds_false] at h0 h1 h2 h3 h4 h5 h9 h14 h15 h16 h17 h18
  have nd := h0.resolve_right he
  have nu := h5.resolve_left nd
  have ni := h1.resolve_right nu
  have nc := h9.resolve_left hn
  have na := h4.resolve_right nc
  have nb := (h17.resolve_left na).resolve_left he
  exact ⟨nd, ni, h2.resolve_left ni, h3.resolve_left ni, na, nu, nc, h14.resolve_left nc,
    h15.resolve_left he, h16.resolve_left hn, nb, h18.resolve_left nb⟩

/-- Coordinates of a decoration of a space that is neither normal nor extremally
disconnected, given the four values determined by the chosen decoration. -/
def decoratedRow (r : Slices.Row 32) (rig ab semi hf : Bool) : Slices.Row 32 :=
  ![false, false, false, false, false, false, rig, ab, false, false, semi, false, r 12,
    r 13, false, false, false, false, false, r 19, hf, r 21, r 22, r 23, r 24, r 25,
    r 26, r 27, r 28, r 29, r 30, r 31]

theorem ComparableRetraction.row {A B : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] [PartialOrder B] [TopologicalSpace B]
    [Topology.IsUpperSet B] [Finite B] (d : ComparableRetraction B A)
    {r : Slices.Row 32} {rig ab semi hf : Bool}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true)
    (nn : ¬ NormalSpace B) (ne : ¬ ExtremallyDisconnected B)
    (dim : DimAtMostOneSpace B ↔ r 12 = true)
    (hr : OrderRigid B ↔ rig = true)
    (ha : OrderAutomorphismsCommute B ↔ ab = true)
    (hs : SemiregularSpace B ↔ semi = true)
    (hfpp : OrderAutomorphismFixedPointProperty B ↔ hf = true) :
    ∀ i, (coordinate i).holds B ↔ decoratedRow r rig ab semi hf i = true := by
  have := t0Space_of_isUpperSet (α := B)
  obtain ⟨n0, n1, n2, n3, n4, n5, n9, n14, n15, n16, n17, n18⟩ := negative nn ne
  have hx : (⟨r 22, r 23, r 24, r 25, r 26, r 27, r 28, r 29, r 30⟩ :
      HomotopyValues).Agrees A := ⟨h 22, h 23, h 24, h 25, h 26, h 27, h 28, h 29, h 30⟩
  have hh := hx.of_homotopyEquiv d.equiv
  intro i
  fin_cases i
  exacts [iff_of_false n0 Bool.false_ne_true, iff_of_false n1 Bool.false_ne_true,
    iff_of_false n2 Bool.false_ne_true, iff_of_false n3 Bool.false_ne_true,
    iff_of_false n4 Bool.false_ne_true, iff_of_false n5 Bool.false_ne_true,
    rigidSpace_iff.trans hr, abelianHomeomorphismGroup_iff.trans ha,
    iff_of_false nn Bool.false_ne_true, iff_of_false n9 Bool.false_ne_true,
    hs, iff_of_false ne Bool.false_ne_true, dim,
    d.connected.trans (h 13), iff_of_false n14 Bool.false_ne_true,
    iff_of_false n15 Bool.false_ne_true, iff_of_false n16 Bool.false_ne_true,
    iff_of_false n17 Bool.false_ne_true, iff_of_false n18 Bool.false_ne_true,
    fixedPointProperty_iff.trans (d.fpp.trans (fixedPointProperty_iff.symm.trans (h 19))),
    homeomorphismFixedPointProperty_iff.trans hfpp, d.hSpace.trans (h 21),
    hh.simplyConnected, hh.aspherical, hh.abelianFundamentalGroup, hh.finiteFundamentalGroup,
    hh.torsionFreeFundamentalGroup, hh.acyclic, hh.rationallyAcyclic, hh.torsionFreeHomology,
    hh.trivialFirstHomology,
    (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv d.equiv).trans (h 31)]

theorem decorated {A : Type} [PartialOrder A] [TopologicalSpace A] [Topology.IsUpperSet A]
    [Finite A] {S : Set A} {r : Slices.Row 32} {rig ab semi hf : Bool}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false)
    (hr : OrderRigid (Decoration A S) ↔ rig = true)
    (ha : OrderAutomorphismsCommute (Decoration A S) ↔ ab = true)
    (hs : SemiregularSpace (Decoration A S) ↔ semi = true)
    (hfpp : OrderAutomorphismFixedPointProperty (Decoration A S) ↔ hf = true) :
    ∀ i, (coordinate i).holds (Decoration A S) ↔ decoratedRow r rig ab semi hf i = true := by
  have nn : ¬ NormalSpace (Decoration A S) := by
    intro h'
    apply Bool.false_ne_true (hn.symm.trans ((h 8).mp ?_))
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b a' b' ax bx
    exact of_injective (normalSpace_iff_unique_minimum_below.mp h' (of x) _ _
      (isMin_of.mpr a') (isMin_of.mpr b') (of_le_of.mpr ax) (of_le_of.mpr bx))
  have ne : ¬ ExtremallyDisconnected (Decoration A S) := by
    intro h'
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b a' b' xa xb
    let d := collapse S
    obtain ⟨p, hp, hpm⟩ := Finite.exists_le_maximal (p := fun _ : Decoration A S ↦ True)
      (a := of a) trivial
    obtain ⟨q, hq, hqm⟩ := Finite.exists_le_maximal (p := fun _ : Decoration A S ↦ True)
      (a := of b) trivial
    have eq := extremallyDisconnected_iff_unique_maximum_above.mp h' (of x) p q
      (fun _ hle ↦ hpm.2 trivial hle) (fun _ hle ↦ hqm.2 trivial hle)
      ((of_le_of.mpr xa).trans hp) ((of_le_of.mpr xb).trans hq)
    exact (a'.eq_of_le (d.mr hp)).trans ((congrArg d.r eq).trans (b'.eq_of_le (d.mr hq)).symm)
  exact (collapse S).row h nn ne (Decoration.dimAtMostOneSpace_iff.trans (h 12)) hr ha hs hfpp

/-- The cap leaves the symmetry coordinates unchanged. -/
def capRow (r : Slices.Row 32) := decoratedRow r (r 6) (r 7) false (r 20)

theorem cap_agrees {A : Type} [PartialOrder A] [TopologicalSpace A]
    [Topology.IsUpperSet A] [Finite A] {r : Slices.Row 32}
    (h : ∀ i, (coordinate i).holds A ↔ r i = true) (hn : r 8 = false)
    (he : r 11 = false) :
    ∀ i, (coordinate i).holds (Cap A) ↔ capRow r i = true := by
  have : Nonempty A := by
    by_contra! hem
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace A))))
  exact decorated (r := r) h hn he
      (rigid_iff.trans (rigidSpace_iff.symm.trans (h 6)))
      (abelian_iff.trans (abelianHomeomorphismGroup_iff.symm.trans (h 7)))
      (iff_of_false not_semiregular Bool.false_ne_true)
      (hfpp_iff.trans (homeomorphismFixedPointProperty_iff.symm.trans (h 20)))

theorem cap_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) : capRow r ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact ⟨Cap A, inferInstance, inferInstance, inferInstance,
    cap_agrees h hn he⟩

theorem cap_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hn : w.testBit 8 = false) (he : w.testBit 11 = false)
    (hc : ∀ i, capRow (wordRow32 w) i = wordRow32 v i) : wordRow32 v ∈ realisedRows :=
  (funext hc) ▸ cap_mem hw hn he

end TopologyByExample.FinitePoset.FastCap
