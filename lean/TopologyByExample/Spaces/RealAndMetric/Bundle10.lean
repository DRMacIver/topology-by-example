/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Algebra.Group.TransferInstance
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Set.Card
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.UniformSpace.Uniformizable
public import Mathlib.Topology.UnitInterval
import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle08
public import TopologyByExample.Spaces.RealAndMetric.Bundle03
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle03
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle04
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle10`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BoxRealPower
section _Consolidated_001

/-!
# Countable box product of the reals and its properties

Consolidated module combining the following components:
- `BoxRealPower`: The countable box product of real lines
- `BoxRealGroup`: Complete regularity of the countable box product
- `BoxRealNabla`: Finite changes in the real box product
- `BoxRealObstructions`: Countability obstructions in the countable box product
- `BoxRealBaire`: The Baire property of the countable box product
- `BoxRealEventualBoxes`: Eventual boxes
- `BoxRealFibres`: Fibres of the real nabla quotient
- `BoxRealClosedMap`: Closedness of the real nabla projection
- `BoxRealNablaCH`: Clopen refinements of the nabla quotient under CH
- `BoxRealParacompact`: Paracompactness of the real box product under CH
- `BoxRealSplit`: Splitting the first coordinate of the countable box product
- `BoxRealPerfectNormal`: Failure of perfect normality in the real box product
- `BoxRealProperties`: Properties of the countable real box product

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## The countable box product of real lines -/

noncomputable section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample.BoxRealPower

/-- Real sequences carrying the box topology. -/
@[ext] structure Space where
  /-- The coordinates of the sequence. -/
  coord : ℕ → ℝ

/-- The box with prescribed coordinate sets. -/
def box (U : ℕ → Set ℝ) : Set Space := {x | ∀ n, x.coord n ∈ U n}

/-- The family of all open boxes. -/
def boxes : Set (Set Space) := {s | ∃ U, (∀ n, IsOpen (U n)) ∧ s = box U}

instance : TopologicalSpace Space := generateFrom boxes

instance : Inhabited Space := ⟨⟨fun _ ↦ 0⟩⟩

/-- Open boxes are open in the box topology. -/
theorem isOpen_box {U : ℕ → Set ℝ} (hU : ∀ n, IsOpen (U n)) : IsOpen (box U) :=
  isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

/-- The entire space is an open box. -/
theorem univ_mem_boxes : univ ∈ boxes := by
  refine ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, ?_⟩
  ext x
  simp [box]

/-- Intersections of two open boxes are open boxes. -/
theorem inter_mem_boxes {s t : Set Space} (hs : s ∈ boxes) (ht : t ∈ boxes) :
    s ∩ t ∈ boxes := by
  obtain ⟨U, hU, rfl⟩ := hs
  obtain ⟨V, hV, rfl⟩ := ht
  refine ⟨fun n ↦ U n ∩ V n, fun n ↦ (hU n).inter (hV n), ?_⟩
  ext x
  simp only [box, mem_inter_iff, mem_ofPred_eq, forall_and]

/-- Arbitrary products of real open sets form a basis. -/
theorem basis : IsTopologicalBasis boxes := by
  simpa only [insert_eq_of_mem univ_mem_boxes] using
    isTopologicalBasis_of_subbasis_of_inter (r := boxes) rfl (fun _ hs _ ht ↦ inter_mem_boxes hs ht)

/-- Each coordinate projection is continuous. -/
theorem continuous_coord (i : ℕ) : Continuous (fun x : Space ↦ x.coord i) := by
  apply continuous_def.mpr
  intro V hV
  have he : (fun x : Space ↦ x.coord i) ⁻¹' V =
      box (fun n ↦ if n = i then V else univ) := by
    ext x
    simp only [mem_preimage, box, mem_ofPred_eq]
    constructor
    · intro hx n
      split_ifs with hn
      · simpa [hn] using hx
      · trivial
    · intro hx
      simpa using hx i
  rw [he]
  apply isOpen_box
  intro n
  split_ifs
  · exact hV
  · exact isOpen_univ

/-- Forgetting the box topology gives a continuous map to the ordinary product. -/
theorem continuous_toProduct : Continuous Space.coord :=
  continuous_pi continuous_coord

/-- Vary one coordinate and keep all other coordinates fixed. -/
def coordinateLine (x : Space) (i : ℕ) (t : ℝ) : Space :=
  ⟨Function.update x.coord i t⟩

/-- A coordinate line is continuous for the box topology. -/
theorem continuous_coordinateLine (x : Space) (i : ℕ) : Continuous (coordinateLine x i) := by
  apply basis.continuous_iff.mpr
  rintro _ ⟨U, hU, rfl⟩
  by_cases hx : ∀ n, n ≠ i → x.coord n ∈ U n
  · have he : coordinateLine x i ⁻¹' box U = U i := by
      ext t
      simp only [mem_preimage, box, mem_ofPred_eq, coordinateLine]
      constructor
      · intro ht
        simpa using ht i
      · intro ht n
        by_cases hn : n = i
        · simpa [hn] using ht
        · simpa [Function.update_of_ne hn] using hx n hn
    rw [he]
    exact hU i
  · have he : coordinateLine x i ⁻¹' box U = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro t ht
      apply hx
      intro n hn
      simpa [coordinateLine, Function.update_of_ne hn] using ht n
    rw [he]
    exact isOpen_empty

/-- Bounded real sequences inside the box product. -/
def boundedSequences : Set Space := {x | ∃ r : ℝ, ∀ n, |x.coord n| < r}

/-- The open box of coordinatewise radius one about a sequence. -/
def unitBox (x : Space) : Set Space := box (fun n ↦ Ioo (x.coord n - 1) (x.coord n + 1))

/-- The radius-one box is open. -/
theorem isOpen_unitBox (x : Space) : IsOpen (unitBox x) :=
  isOpen_box (fun _ ↦ isOpen_Ioo)

/-- Each sequence lies in its radius-one box. -/
theorem mem_unitBox (x : Space) : x ∈ unitBox x := by
  intro n
  constructor <;> linarith

/-- Coordinatewise distance less than one is symmetric. -/
theorem mem_unitBox_symm {x y : Space} (h : y ∈ unitBox x) : x ∈ unitBox y := by
  intro n
  obtain ⟨hl, hu⟩ := h n
  constructor <;> linarith

/-- A sequence in a radius-one box about a bounded sequence is bounded. -/
theorem bounded_of_mem_unitBox {x y : Space} (hx : x ∈ boundedSequences)
    (hy : y ∈ unitBox x) : y ∈ boundedSequences := by
  obtain ⟨r, hr⟩ := hx
  refine ⟨r + 1, fun n ↦ abs_lt.mpr ?_⟩
  obtain ⟨hl, hu⟩ := abs_lt.mp (hr n)
  obtain ⟨hyl, hyu⟩ := hy n
  constructor <;> linarith

/-- Bounded sequences form an open subset of the box product. -/
theorem isOpen_boundedSequences : IsOpen boundedSequences := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  exact mem_of_superset ((isOpen_unitBox x).mem_nhds (mem_unitBox x))
    (fun _ hy ↦ bounded_of_mem_unitBox hx hy)

/-- Unbounded sequences also form an open subset. -/
theorem isOpen_compl_boundedSequences : IsOpen boundedSequencesᶜ := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  apply mem_of_superset ((isOpen_unitBox x).mem_nhds (mem_unitBox x))
  intro y hy hb
  exact hx (bounded_of_mem_unitBox hb (mem_unitBox_symm hy))

/-- Bounded sequences form a clopen subset. -/
theorem isClopen_boundedSequences : IsClopen boundedSequences :=
  ⟨isOpen_compl_iff.mp isOpen_compl_boundedSequences, isOpen_boundedSequences⟩

/-- The countable box product of real lines is disconnected. -/
theorem not_preconnected : ¬PreconnectedSpace Space := by
  intro h
  have hz : (⟨fun _ ↦ 0⟩ : Space) ∈ boundedSequences := ⟨1, by simp⟩
  have hu : (⟨fun n ↦ (n : ℝ)⟩ : Space) ∉ boundedSequences := by
    rintro ⟨r, hr⟩
    obtain ⟨n, hn⟩ := exists_nat_gt r
    have ht := hr n
    change |(n : ℝ)| < r at ht
    rw [abs_of_nonneg (Nat.cast_nonneg n)] at ht
    linarith
  rcases isClopen_iff.mp isClopen_boundedSequences with he | he
  · simp [he] at hz
  · exact hu (he ▸ mem_univ _)

/-- The underlying set has cardinality continuum. -/
theorem cardinality : Cardinal.mk Space = Cardinal.continuum := by
  let e : Space ≃ (ℕ → ℝ) := ⟨Space.coord, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  simp [Cardinal.mk_congr e, Cardinal.mk_real,
    Cardinal.continuum_power_aleph0]

/-- A sequence with constant linear growth rate. -/
def drift (r : ℝ) : Space := ⟨fun n ↦ (n : ℝ) * r⟩

/-- Different growth rates have disjoint radius-one boxes. -/
theorem disjoint_drift_boxes {r s : ℝ} (hrs : r ≠ s) :
    Disjoint (unitBox (drift r)) (unitBox (drift s)) := by
  suffices h : ∀ r s : ℝ, r < s → Disjoint (unitBox (drift r)) (unitBox (drift s)) by
    rcases lt_or_gt_of_ne hrs with hlt | hlt
    · exact h r s hlt
    · exact (h s r hlt).symm
  intro r s hrs
  apply disjoint_left.mpr
  intro x hx hy
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / (s - r))
  have hmul := (div_lt_iff₀ (sub_pos.mpr hrs)).mp hn
  have hupper : x.coord n < (n : ℝ) * r + 1 := (hx n).2
  have hlower : (n : ℝ) * s - 1 < x.coord n := (hy n).1
  nlinarith

/-- The family of radius-one boxes around the drift sequences is injectively indexed by ℝ. -/
theorem drift_boxes_injective : Function.Injective (fun r ↦ unitBox (drift r)) := by
  intro r s he
  change unitBox (drift r) = unitBox (drift s) at he
  by_contra hrs
  exact (disjoint_left.mp (disjoint_drift_boxes hrs)) (mem_unitBox (drift r))
    (by rw [← he]; exact mem_unitBox (drift r))

/-- The box product fails the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro h
  have hc := h (range fun r ↦ unitBox (drift r))
    (by rintro _ ⟨r, rfl⟩; exact ⟨isOpen_unitBox _, ⟨_, mem_unitBox _⟩⟩)
    (by
      rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
      exact disjoint_drift_boxes (fun he ↦ hne (he ▸ rfl)))
  apply not_countable_univ (α := ℝ)
  apply countable_of_injective_of_countable_image drift_boxes_injective.injOn
  simpa only [image_univ] using hc

/-- A coordinate line contains a nonconstant path. -/
theorem not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace Space := by
  intro h
  obtain ⟨γ⟩ := PathConnectedSpace.joined (0 : ℝ) 1
  have he := h.eq_of_joined _ _ ⟨γ.map (continuous_coordinateLine default 0)⟩
  have hc := congrArg (fun x : Space ↦ x.coord 0) he
  norm_num [coordinateLine] at hc

/-- The identity into the ordinary countable product makes the box product submetrizable. -/
theorem submetrizable : SubmetrizableSpace Space :=
  RealExtension.submetrizableSpace_of_continuous_injective continuous_toProduct
    (fun _ _ h ↦ Space.ext h)

/-- The first coordinate is an unbounded continuous real-valued function. -/
theorem not_pseudocompact : ¬PseudocompactSpace Space :=
  RealExtension.not_pseudocompactSpace_of_continuous_surjective (continuous_coord 0)
    (fun r ↦ ⟨⟨fun _ ↦ r⟩, rfl⟩)

/-- The drift sequences form a closed subset. -/
theorem isClosed_range_drift : IsClosed (range drift) := by
  have he : range drift = ⋂ n : ℕ, {x : Space | x.coord n = (n : ℝ) * x.coord 1} := by
    ext x
    simp only [mem_range, mem_iInter, mem_ofPred_eq]
    constructor
    · rintro ⟨r, rfl⟩ n
      simp [drift]
    · intro hx
      exact ⟨x.coord 1, Space.ext (funext fun n ↦ (hx n).symm)⟩
  rw [he]
  exact isClosed_iInter fun n ↦ isClosed_eq (continuous_coord n)
    (continuous_const.mul (continuous_coord 1))

/-- A radius-one box isolates its drift sequence among all drift sequences. -/
theorem isDiscrete_range_drift : IsDiscrete (range drift) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨r, rfl⟩
  refine ⟨unitBox (drift r), isOpen_unitBox _, ?_⟩
  ext x
  constructor
  · rintro ⟨hs, s, rfl⟩
    have he : r = s := by
      by_contra hne
      exact disjoint_left.mp (disjoint_drift_boxes hne) hs (mem_unitBox (drift s))
    simp [he]
  · rintro rfl
    exact ⟨mem_unitBox _, ⟨r, rfl⟩⟩

/-- The closed discrete drift family has cardinality continuum. -/
theorem closedDiscreteContinuum : ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧
    Cardinal.continuum ≤ Cardinal.mk s := by
  refine ⟨range drift, isClosed_range_drift, isDiscrete_range_drift, ?_⟩
  have hi : Function.Injective drift := by
    intro r s he
    have hc := congrArg (fun x : Space ↦ x.coord 1) he
    simpa [drift] using hc
  rw [← Cardinal.mk_real]
  exact Cardinal.mk_le_of_injective
    (f := fun r ↦ (⟨drift r, mem_range_self r⟩ : range drift))
    (fun _ _ he ↦ hi (congrArg Subtype.val he))

end TopologyByExample.BoxRealPower
end

/-! ## Complete regularity of the countable box product -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- Forget the wrapper around a real sequence. -/
def equivSequences : Space ≃ (ℕ → ℝ) :=
  ⟨Space.coord, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩

instance : AddCommGroup Space := equivSequences.addCommGroup

/-- Addition is continuous even when every coordinate is restricted. -/
theorem continuous_box_add : Continuous (fun p : Space × Space ↦ p.1 + p.2) := by
  apply basis.continuous_iff.mpr
  rintro _ ⟨U, hU, rfl⟩
  apply isOpen_prod_iff.mpr
  intro a b hab
  have hloc : ∀ n, ∃ u v : Set ℝ, IsOpen u ∧ IsOpen v ∧ a.coord n ∈ u ∧
      b.coord n ∈ v ∧ u ×ˢ v ⊆ (fun p : ℝ × ℝ ↦ p.1 + p.2) ⁻¹' U n := by
    intro n
    exact isOpen_prod_iff.mp ((hU n).preimage continuous_add)
      (a.coord n) (b.coord n) (hab n)
  choose V W hV hW ha hb hsub using hloc
  refine ⟨box V, box W, isOpen_box hV, isOpen_box hW, ha, hb, ?_⟩
  rintro ⟨x, y⟩ ⟨hx, hy⟩ n
  change x.coord n + y.coord n ∈ U n
  exact hsub n (show (x.coord n, y.coord n) ∈ V n ×ˢ W n from ⟨hx n, hy n⟩)

/-- Coordinatewise negation is continuous for the box topology. -/
theorem continuous_box_neg : Continuous (fun x : Space ↦ -x) := by
  apply basis.continuous_iff.mpr
  rintro _ ⟨U, hU, rfl⟩
  change IsOpen (box (fun n ↦ Neg.neg ⁻¹' U n))
  exact isOpen_box (fun n ↦ (hU n).preimage continuous_neg)

instance : IsTopologicalAddGroup Space where
  continuous_add := continuous_box_add
  continuous_neg := continuous_box_neg

/-- The box topology is induced by its topological-group uniformity. -/
theorem completelyRegular : CompletelyRegularSpace Space := by
  let _ : UniformSpace Space := IsTopologicalAddGroup.rightUniformSpace Space
  infer_instance

end TopologyByExample.BoxRealPower
end

/-! ## Finite changes in the real box product -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- Two sequences agree from some coordinate onwards. -/
def EventuallyEqual (x y : Space) : Prop :=
  ∃ N : ℕ, ∀ n, N ≤ n → x.coord n = y.coord n

/-- Membership is unchanged by altering finitely many coordinates. -/
def FiniteChangeInvariant (U : Set Space) : Prop :=
  ∀ x y, EventuallyEqual x y → x ∈ U → y ∈ U

/-- Eventual equality is the equivalence relation for the nabla quotient. -/
def eventualSetoid : Setoid Space where
  r := EventuallyEqual
  iseqv := ⟨fun _ ↦ ⟨0, fun _ _ ↦ rfl⟩, by
    rintro x y ⟨N, hN⟩
    exact ⟨N, fun n hn ↦ (hN n hn).symm⟩, by
    rintro x y z ⟨N, hN⟩ ⟨M, hM⟩
    exact ⟨max N M, fun n hn ↦ (hN n (le_trans (le_max_left _ _) hn)).trans
      (hM n (le_trans (le_max_right _ _) hn))⟩⟩

/-- Real sequences modulo finite coordinate changes, with the quotient topology. -/
def Nabla := Quotient eventualSetoid

instance : TopologicalSpace Nabla := inferInstanceAs (TopologicalSpace (Quotient eventualSetoid))

/-- The projection to eventual-equality classes. -/
def toNabla : Space → Nabla := Quotient.mk eventualSetoid

/-- The nabla topology is the quotient of the box topology. -/
theorem isQuotientMap_toNabla : IsQuotientMap toNabla := isQuotientMap_quotient_mk'

/-- Every eventual-equality class is closed in the box topology. -/
theorem isClosed_eventualClass (x : Space) : IsClosed {y | EventuallyEqual x y} := by
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  let V : ℕ → Set ℝ := fun n ↦ if y.coord n = x.coord n then univ else {x.coord n}ᶜ
  have hV : IsOpen (box V) := by
    apply isOpen_box
    intro n
    dsimp [V]
    split_ifs
    · exact isOpen_univ
    · exact isClosed_singleton.isOpen_compl
  have hyV : y ∈ box V := by
    intro n
    dsimp [V]
    split_ifs with hn
    · trivial
    · exact hn
  apply Filter.mem_of_superset (hV.mem_nhds hyV)
  intro z hz hzClass
  obtain ⟨N, hN⟩ := hzClass
  apply hy
  refine ⟨N, fun n hn ↦ ?_⟩
  by_contra hne
  have hzn : z.coord n ≠ x.coord n := by
    simpa [V, Ne.symm hne] using hz n
  exact hzn (hN n hn).symm

instance : T1Space Nabla where
  t1 q := by
    obtain ⟨x, rfl⟩ := isQuotientMap_toNabla.surjective q
    apply isQuotientMap_toNabla.isClosed_preimage.mp
    have he : toNabla ⁻¹' {toNabla x} = {y | EventuallyEqual x y} := by
      ext y
      change toNabla y = toNabla x ↔ EventuallyEqual x y
      rw [eq_comm]
      exact Quotient.eq
    rw [he]
    exact isClosed_eventualClass x

/-- A countable intersection of invariant open sets is open in the box topology. -/
theorem isOpen_iInter_of_finiteChangeInvariant (U : ℕ → Set Space)
    (hU : ∀ k, IsOpen (U k)) (hInv : ∀ k, FiniteChangeInvariant (U k)) :
    IsOpen (⋂ k, U k) := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hboxes : ∀ k, ∃ V : ℕ → Set ℝ,
      (∀ n, IsOpen (V n)) ∧ x ∈ box V ∧ box V ⊆ U k := by
    intro k
    obtain ⟨B, hB, hxB, hsub⟩ :=
      basis.exists_subset_of_mem_open (mem_iInter.mp hx k) (hU k)
    obtain ⟨V, hV, rfl⟩ := hB
    exact ⟨V, hV, hxB, hsub⟩
  choose V hV hxV hsub using hboxes
  let W : ℕ → Set ℝ := fun n ↦ ⋂ k : Fin (n + 1), V k n
  have hW : IsOpen (box W) := isOpen_box fun n ↦
    isOpen_iInter_of_finite fun k ↦ hV k n
  have hxW : x ∈ box W := by
    intro n
    exact mem_iInter.mpr fun k ↦ hxV k n
  apply Filter.mem_of_superset (hW.mem_nhds hxW)
  intro y hy
  apply mem_iInter.mpr
  intro k
  let z : Space := ⟨fun n ↦ if n < k then x.coord n else y.coord n⟩
  have hz : z ∈ box (V k) := by
    intro n
    change (if n < k then x.coord n else y.coord n) ∈ V k n
    split_ifs with hn
    · exact hxV k n
    · exact mem_iInter.mp (hy n) ⟨k, by omega⟩
  apply hInv k z y ?_ (hsub k hz)
  refine ⟨k, fun n hn ↦ ?_⟩
  simp [z, Nat.not_lt.mpr hn]

/-- Countable intersections of open subsets of the nabla quotient are open. -/
theorem nabla_isOpen_iInter (U : ℕ → Set Nabla) (hU : ∀ k, IsOpen (U k)) :
    IsOpen (⋂ k, U k) := by
  apply isQuotientMap_toNabla.isOpen_preimage.mp
  rw [preimage_iInter]
  apply isOpen_iInter_of_finiteChangeInvariant
  · intro k
    exact (hU k).preimage isQuotientMap_toNabla.continuous
  · intro k x y hxy hx
    change toNabla y ∈ U k
    have he : toNabla x = toNabla y := Quotient.sound hxy
    rw [← he]
    exact hx

/-- Every enumerated subset of the nabla quotient is closed. -/
theorem nabla_isClosed_range (f : ℕ → Nabla) : IsClosed (range f) := by
  rw [← isOpen_compl_iff]
  have he : (range f)ᶜ = ⋂ n, ({f n} : Set Nabla)ᶜ := by
    ext x
    simp [eq_comm]
  rw [he]
  exact nabla_isOpen_iInter _ fun _ ↦ isClosed_singleton.isOpen_compl

/-- The intersection assertion holds for every countable index type. -/
theorem nabla_isOpen_iInter_countable {ι : Type*} [Countable ι]
    (U : ι → Set Nabla) (hU : ∀ i, IsOpen (U i)) : IsOpen (⋂ i, U i) := by
  cases isEmpty_or_nonempty ι with
  | inl h => simp
  | inr h =>
    obtain ⟨f, hf⟩ := exists_surjective_nat ι
    rw [← hf.iInter_comp U]
    exact nabla_isOpen_iInter _ fun n ↦ hU (f n)

/-- Countable unions of clopen subsets of the quotient are clopen. -/
theorem nabla_isClopen_iUnion {ι : Type*} [Countable ι]
    (U : ι → Set Nabla) (hU : ∀ i, IsClopen (U i)) : IsClopen (⋃ i, U i) := by
  refine ⟨?_, isOpen_iUnion fun i ↦ (hU i).isOpen⟩
  rw [← isOpen_compl_iff, compl_iUnion]
  exact nabla_isOpen_iInter_countable _ fun i ↦ (hU i).isClosed.isOpen_compl

end TopologyByExample.BoxRealPower
end

/-! ## Countability obstructions in the countable box product -/

noncomputable section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample.BoxRealPower

/-- No countable family is a neighbourhood basis at the zero sequence. -/
theorem not_firstCountable : ¬FirstCountableTopology Space := by
  intro h
  let z : Space := ⟨fun _ ↦ 0⟩
  obtain ⟨U, hU, hB⟩ := (nhds_basis_opens z).exists_antitone_subbasis
  have hline (n : ℕ) : coordinateLine z n 0 = z := by
    apply Space.ext
    funext k
    simp [coordinateLine, z]
  have hpick : ∀ n, ∃ t : ℝ, t ≠ 0 ∧ coordinateLine z n t ∈ U n := by
    intro n
    have ho := (hU n).2.preimage (continuous_coordinateLine z n)
    have hz : 0 ∈ coordinateLine z n ⁻¹' U n := by
      simpa only [mem_preimage, hline] using (hU n).1
    obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hz)
    refine ⟨ε / 2, ne_of_gt (half_pos hε), hsub ?_⟩
    simp only [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
    linarith
  choose t ht hmem using hpick
  have ho : IsOpen (box (fun n ↦ ({t n} : Set ℝ)ᶜ)) :=
    isOpen_box (fun _ ↦ isClosed_singleton.isOpen_compl)
  have hz : z ∈ box (fun n ↦ ({t n} : Set ℝ)ᶜ) := by
    intro n
    simpa [z, eq_comm] using ht n
  obtain ⟨n, _, hn⟩ := hB.toHasBasis.mem_iff.mp (ho.mem_nhds hz)
  have hbad := hn (hmem n) n
  simp [coordinateLine] at hbad

/-- Multiply each coordinate by an independently chosen scalar. -/
def rescale (w : ℕ → ℝ) (x : Space) : Space := ⟨fun n ↦ w n * x.coord n⟩

/-- Coordinatewise rescaling is continuous in the box topology. -/
theorem continuous_rescale (w : ℕ → ℝ) : Continuous (rescale w) := by
  apply basis.continuous_iff.mpr
  rintro _ ⟨U, hU, rfl⟩
  change IsOpen (box (fun n ↦ (fun t : ℝ ↦ w n * t) ⁻¹' U n))
  exact isOpen_box (fun n ↦ (hU n).preimage (continuous_const.mul continuous_id))

/-- Every open box about zero contains a point separated from zero by a clopen set. -/
theorem not_open_components : ¬∀ x : Space, IsOpen (connectedComponent x) := by
  intro h
  let z : Space := ⟨fun _ ↦ 0⟩
  obtain ⟨B, hB, hz, hsub⟩ := basis.exists_subset_of_mem_open
    (show z ∈ connectedComponent z from mem_connectedComponent) (h z)
  obtain ⟨U, hU, rfl⟩ := hB
  have hpick : ∀ n, ∃ t : ℝ, t ≠ 0 ∧ t ∈ U n := by
    intro n
    obtain ⟨ε, hε, hεU⟩ := Metric.mem_nhds_iff.mp ((hU n).mem_nhds (hz n))
    refine ⟨ε / 2, ne_of_gt (half_pos hε), hεU ?_⟩
    change dist (ε / 2) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
    linarith
  choose t ht htU using hpick
  let y : Space := ⟨t⟩
  let w : ℕ → ℝ := fun n ↦ (n : ℝ) / t n
  have hy : y ∈ connectedComponent z := hsub htU
  have hc : IsClopen (rescale w ⁻¹' boundedSequences) :=
    isClopen_boundedSequences.preimage (continuous_rescale w)
  have hzc : z ∈ rescale w ⁻¹' boundedSequences := by
    refine ⟨1, ?_⟩
    intro n
    simp [rescale, z]
  obtain ⟨r, hr⟩ := hc.connectedComponent_subset hzc hy
  obtain ⟨n, hn⟩ := exists_nat_gt r
  have hnr := hr n
  change |((n : ℝ) / t n) * t n| < r at hnr
  rw [div_mul_cancel₀ _ (ht n), abs_of_nonneg (Nat.cast_nonneg n)] at hnr
  linarith

/-- Local connectedness would make all components open. -/
theorem not_locallyConnected : ¬LocallyConnectedSpace Space :=
  fun _ ↦ not_open_components fun _ ↦ isOpen_connectedComponent

/-- A compact neighbourhood would force first countability through the ordinary product. -/
theorem not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace Space := by
  intro h
  exact not_firstCountable
    (firstCountable_of_weaklyLocallyCompact_compression continuous_toProduct
      (fun _ _ he ↦ Space.ext he))

end TopologyByExample.BoxRealPower
end

/-! ## The Baire property of the countable box product -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- A box with finite, strictly separated endpoints in every coordinate. -/
structure Block where
  /-- Lower endpoints. -/
  lower : ℕ → ℝ
  /-- Upper endpoints. -/
  upper : ℕ → ℝ
  /-- Each coordinate interval has nonempty interior. -/
  lt : ∀ n, lower n < upper n

/-- The open box associated to a block. -/
def Block.openSet (b : Block) : Set Space := box (fun n ↦ Ioo (b.lower n) (b.upper n))

/-- The closed box, viewed in the ordinary product topology. -/
def Block.productSet (b : Block) : Set (ℕ → ℝ) :=
  Set.pi univ (fun n ↦ Icc (b.lower n) (b.upper n))

/-- The same closed box in the wrapped carrier. -/
def Block.closedSet (b : Block) : Set Space := Space.coord ⁻¹' b.productSet

/-- The open part of a block is open in the box topology. -/
theorem Block.isOpen (b : Block) : IsOpen b.openSet := isOpen_box (fun _ ↦ isOpen_Ioo)

/-- Every block has a point in its open part. -/
theorem Block.open_nonempty (b : Block) : b.openSet.Nonempty := by
  refine ⟨⟨fun n ↦ (b.lower n + b.upper n) / 2⟩, ?_⟩
  intro n
  have := b.lt n
  constructor <;> linarith

/-- The open part lies in the closed box. -/
theorem Block.open_subset_closed (b : Block) : b.openSet ⊆ b.closedSet := by
  intro x hx n _
  exact ⟨(hx n).1.le, (hx n).2.le⟩

/-- A block is compact when viewed in the ordinary product topology. -/
theorem Block.compact (b : Block) : IsCompact b.productSet :=
  isCompact_univ_pi (fun _ ↦ isCompact_Icc)

/-- Its closed box is nonempty. -/
theorem Block.product_nonempty (b : Block) : b.productSet.Nonempty :=
  ⟨b.lower, fun n _ ↦ ⟨le_rfl, (b.lt n).le⟩⟩

/-- Every open neighbourhood contains a closed block whose open part contains the point. -/
theorem exists_block_mem {W : Set Space} (hW : IsOpen W) {x : Space} (hx : x ∈ W) :
    ∃ b : Block, x ∈ b.openSet ∧ b.closedSet ⊆ W := by
  obtain ⟨B, hB, hxB, hBW⟩ := basis.exists_subset_of_mem_open hx hW
  obtain ⟨U, hU, rfl⟩ := hB
  have he : ∀ n, ∃ ε : ℝ, 0 < ε ∧ Metric.ball (x.coord n) ε ⊆ U n := by
    intro n
    exact Metric.mem_nhds_iff.mp ((hU n).mem_nhds (hxB n))
  choose ε hε hsub using he
  let b : Block := ⟨fun n ↦ x.coord n - ε n / 2,
    fun n ↦ x.coord n + ε n / 2, fun n ↦ by linarith [hε n]⟩
  refine ⟨b, ?_, fun y hy ↦ hBW ?_⟩
  · intro n
    change x.coord n - ε n / 2 < x.coord n ∧ x.coord n < x.coord n + ε n / 2
    constructor <;> linarith [hε n]
  intro n
  apply hsub n
  have hyl := (hy n (mem_univ n)).1
  have hyu := (hy n (mem_univ n)).2
  change x.coord n - ε n / 2 ≤ y.coord n at hyl
  change y.coord n ≤ x.coord n + ε n / 2 at hyu
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith [hε n]

/-- Every nonempty box-open set contains a closed block with nonempty open part. -/
theorem exists_block {W : Set Space} (hW : IsOpen W) (hne : W.Nonempty) :
    ∃ b : Block, b.closedSet ⊆ W := by
  obtain ⟨x, hx⟩ := hne
  obtain ⟨b, _, hb⟩ := exists_block_mem hW hx
  exact ⟨b, hb⟩

/-- Countable intersections of dense box-open sets are dense. -/
theorem baire : BaireSpace Space := by
  constructor
  intro G hGo hGd
  apply dense_iff_inter_open.mpr
  intro W hW hWne
  obtain ⟨b₀, hb₀⟩ := exists_block hW hWne
  have hnext : ∀ n (b : Block), ∃ c : Block, c.closedSet ⊆ b.openSet ∩ G n := by
    intro n b
    exact exists_block (b.isOpen.inter (hGo n))
      ((hGd n).inter_open_nonempty b.openSet b.isOpen b.open_nonempty)
  choose next hnext using hnext
  let b : ℕ → Block := fun n ↦ Nat.rec b₀ (fun n prev ↦ next n prev) n
  have hs (n : ℕ) : (b (n + 1)).closedSet ⊆ (b n).openSet ∩ G n := hnext n (b n)
  have hdesc : ∀ n, (b (n + 1)).productSet ⊆ (b n).productSet := by
    intro n x hx
    exact (b n).open_subset_closed (hs n hx).1
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (b n).productSet) hdesc (fun n ↦ (b n).product_nonempty)
    (b 0).compact (fun n ↦ (b n).compact.isClosed)
  refine ⟨⟨x⟩, hb₀ (mem_iInter.mp hx 0), mem_iInter.mpr ?_⟩
  intro n
  exact (hs n (mem_iInter.mp hx (n + 1))).2

end TopologyByExample.BoxRealPower
end

/-! ## Eventual boxes -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- Membership in the prescribed coordinate sets from some index onwards. -/
def eventualBox (U : ℕ → Set ℝ) : Set Space :=
  {x | ∃ N : ℕ, ∀ n, N ≤ n → x.coord n ∈ U n}

/-- An ordinary box is contained in its eventual box. -/
theorem box_subset_eventualBox (U : ℕ → Set ℝ) : box U ⊆ eventualBox U :=
  fun _ hx ↦ ⟨0, fun n _ ↦ hx n⟩

/-- Coordinatewise inclusion preserves eventual boxes. -/
theorem eventualBox_mono {U V : ℕ → Set ℝ} (h : ∀ n, U n ⊆ V n) :
    eventualBox U ⊆ eventualBox V := by
  rintro x ⟨N, hN⟩
  exact ⟨N, fun n hn ↦ h n (hN n hn)⟩

/-- Eventual boxes are invariant under finite coordinate changes. -/
theorem eventualBox_invariant (U : ℕ → Set ℝ) : FiniteChangeInvariant (eventualBox U) := by
  rintro x y ⟨N, hN⟩ ⟨M, hM⟩
  refine ⟨max N M, fun n hn ↦ ?_⟩
  rw [← hN n (le_trans (le_max_left _ _) hn)]
  exact hM n (le_trans (le_max_right _ _) hn)

/-- Eventual boxes with open coordinate sets are open. -/
theorem isOpen_eventualBox {U : ℕ → Set ℝ} (hU : ∀ n, IsOpen (U n)) :
    IsOpen (eventualBox U) := by
  apply isOpen_iff_mem_nhds.mpr
  rintro x ⟨N, hN⟩
  let V : ℕ → Set ℝ := fun n ↦ if N ≤ n then U n else univ
  have hV : IsOpen (box V) := by
    apply isOpen_box
    intro n
    dsimp [V]
    split_ifs
    · exact hU n
    · exact isOpen_univ
  have hxV : x ∈ box V := by
    intro n
    dsimp [V]
    split_ifs with hn
    · exact hN n hn
    · trivial
  apply Filter.mem_of_superset (hV.mem_nhds hxV)
  intro y hy
  exact ⟨N, fun n hn ↦ by simpa [V, hn] using hy n⟩

/-- Eventual boxes with closed coordinate sets are closed. -/
theorem isClosed_eventualBox {U : ℕ → Set ℝ} (hU : ∀ n, IsClosed (U n)) :
    IsClosed (eventualBox U) := by
  classical
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  let V : ℕ → Set ℝ := fun n ↦ if x.coord n ∈ U n then univ else (U n)ᶜ
  have hV : IsOpen (box V) := by
    apply isOpen_box
    intro n
    dsimp [V]
    split_ifs
    · exact isOpen_univ
    · exact (hU n).isOpen_compl
  have hxV : x ∈ box V := by
    intro n
    dsimp [V]
    split_ifs with hn
    · trivial
    · exact hn
  apply Filter.mem_of_superset (hV.mem_nhds hxV)
  rintro y hy ⟨N, hN⟩
  apply hx
  refine ⟨N, fun n hn ↦ ?_⟩
  by_contra hnot
  have hyNot : y.coord n ∉ U n := by simpa [V, hnot] using hy n
  exact hyNot (hN n hn)

/-- A saturated set containing a box contains its eventual box, when the box is nonempty. -/
theorem eventualBox_subset_of_invariant {S : Set Space} (hS : FiniteChangeInvariant S)
    {U : ℕ → Set ℝ} {x : Space} (hx : x ∈ box U) (hsub : box U ⊆ S) :
    eventualBox U ⊆ S := by
  rintro y ⟨N, hN⟩
  let z : Space := ⟨fun n ↦ if n < N then x.coord n else y.coord n⟩
  have hz : z ∈ box U := by
    intro n
    change (if n < N then x.coord n else y.coord n) ∈ U n
    split_ifs with hn
    · exact hx n
    · exact hN n (Nat.le_of_not_gt hn)
  apply hS z y ?_ (hsub hz)
  exact ⟨N, fun n hn ↦ by simp [z, Nat.not_lt.mpr hn]⟩

/-- Taking the quotient image of an invariant set introduces no new preimage points. -/
theorem preimage_image_toNabla {S : Set Space} (hS : FiniteChangeInvariant S) :
    toNabla ⁻¹' (toNabla '' S) = S := by
  ext x
  constructor
  · rintro ⟨y, hy, he⟩
    exact hS y x (Quotient.exact he) hy
  · intro hx
    exact ⟨x, hx, rfl⟩

/-- Preimages of quotient subsets are invariant under finite changes. -/
theorem preimage_toNabla_invariant (S : Set Nabla) :
    FiniteChangeInvariant (toNabla ⁻¹' S) := by
  intro x y hxy hx
  change toNabla y ∈ S
  rw [← (show toNabla x = toNabla y from Quotient.sound hxy)]
  exact hx

/-- Open invariant sets have open images in the quotient. -/
theorem isOpen_image_toNabla {S : Set Space} (hS : FiniteChangeInvariant S)
    (ho : IsOpen S) : IsOpen (toNabla '' S) := by
  apply isQuotientMap_toNabla.isOpen_preimage.mp
  rwa [preimage_image_toNabla hS]

/-- Closed invariant sets have closed images in the quotient. -/
theorem isClosed_image_toNabla {S : Set Space} (hS : FiniteChangeInvariant S)
    (hc : IsClosed S) : IsClosed (toNabla '' S) := by
  apply isQuotientMap_toNabla.isClosed_preimage.mp
  rwa [preimage_image_toNabla hS]

instance : RegularSpace Nabla := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro q S hS
  obtain ⟨W, hWS, hW, hqW⟩ := mem_nhds_iff.mp hS
  obtain ⟨x, rfl⟩ := isQuotientMap_toNabla.surjective q
  obtain ⟨b, hx, hb⟩ := exists_block_mem
    (hW.preimage isQuotientMap_toNabla.continuous) hqW
  let O : ℕ → Set ℝ := fun n ↦ Ioo (b.lower n) (b.upper n)
  let C : ℕ → Set ℝ := fun n ↦ Icc (b.lower n) (b.upper n)
  have hOC : ∀ n, O n ⊆ C n := fun _ ↦ Ioo_subset_Icc_self
  have hxO : x ∈ box O := hx
  have hCW : box C ⊆ toNabla ⁻¹' W := by
    intro y hy
    exact hb (fun n _ ↦ hy n)
  have hEW : eventualBox C ⊆ toNabla ⁻¹' W :=
    eventualBox_subset_of_invariant (preimage_toNabla_invariant W)
      (fun n ↦ hOC n (hxO n)) hCW
  refine ⟨toNabla '' eventualBox C, ?_,
    isClosed_image_toNabla (eventualBox_invariant C)
      (isClosed_eventualBox fun _ ↦ isClosed_Icc), ?_⟩
  · apply Filter.mem_of_superset
      ((isOpen_image_toNabla (eventualBox_invariant O)
        (isOpen_eventualBox fun _ ↦ isOpen_Ioo)).mem_nhds
          ⟨x, box_subset_eventualBox O hxO, rfl⟩)
    exact image_mono (eventualBox_mono hOC)
  · rintro _ ⟨y, hy, rfl⟩
    exact hWS (hEW hy)

/-- Every open neighbourhood in the nabla quotient contains a clopen neighbourhood. -/
theorem nabla_exists_isClopen_mem {q : Nabla} {W : Set Nabla} (hW : IsOpen W)
    (hq : q ∈ W) : ∃ C, IsClopen C ∧ q ∈ C ∧ C ⊆ W := by
  let A := {C : Set Nabla // C ∈ nhds q ∧ IsClosed C}
  have hstep : ∀ C : A, ∃ D : A, (D : Set Nabla) ⊆ interior (C : Set Nabla) := by
    intro C
    obtain ⟨D, hD, hDc, hsub⟩ :=
      exists_mem_nhds_isClosed_subset (interior_mem_nhds.mpr C.property.1)
    exact ⟨⟨D, hD, hDc⟩, hsub⟩
  choose step hstep using hstep
  obtain ⟨C, hC, hCc, hCW⟩ := exists_mem_nhds_isClosed_subset (hW.mem_nhds hq)
  let seq : ℕ → A := fun n ↦ (step^[n]) ⟨C, hC, hCc⟩
  have hnext (n : ℕ) : (seq (n + 1) : Set Nabla) ⊆ interior (seq n : Set Nabla) := by
    simpa only [seq, Function.iterate_succ_apply'] using hstep (seq n)
  have he : (⋂ n, (seq n : Set Nabla)) = ⋂ n, interior (seq n : Set Nabla) := by
    apply Subset.antisymm
    · intro y hy
      exact mem_iInter.mpr fun n ↦ hnext n (mem_iInter.mp hy (n + 1))
    · intro y hy
      exact mem_iInter.mpr fun n ↦ interior_subset (mem_iInter.mp hy n)
  refine ⟨⋂ n, (seq n : Set Nabla), ⟨isClosed_iInter fun n ↦ (seq n).property.2, ?_⟩,
    mem_iInter.mpr (fun n ↦ mem_of_mem_nhds (seq n).property.1), ?_⟩
  · rw [he]
    exact nabla_isOpen_iInter _ fun _ ↦ isOpen_interior
  · exact (iInter_subset _ 0).trans hCW

instance : ZeroDimensionalSpace Nabla := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (fun (s : Set Nabla) (h : IsClopen s) ↦ h.isOpen)
  intro q W hq hW
  exact nabla_exists_isClopen_mem hW hq

end TopologyByExample.BoxRealPower
end

/-! ## Fibres of the real nabla quotient -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- Replace the first N coordinates and retain the remaining coordinates. -/
def replacePrefix (N : ℕ) (v : Fin N → ℝ) (x : Space) : Space :=
  ⟨fun n ↦ if h : n < N then v ⟨n, h⟩ else x.coord n⟩

/-- Finite-prefix replacement is jointly continuous for the box topology. -/
theorem continuous_replacePrefix (N : ℕ) :
    Continuous (fun p : (Fin N → ℝ) × Space ↦ replacePrefix N p.1 p.2) := by
  apply basis.continuous_iff.mpr
  rintro B ⟨U, hU, rfl⟩
  let V : ℕ → Set ℝ := fun n ↦ if n < N then univ else U n
  have he : (fun p : (Fin N → ℝ) × Space ↦ replacePrefix N p.1 p.2) ⁻¹' box U =
      (Set.pi univ fun i : Fin N ↦ U i) ×ˢ box V := by
    ext p
    constructor
    · intro hp
      constructor
      · intro i _
        simpa [replacePrefix, i.isLt] using hp i
      · intro n
        dsimp [V]
        split_ifs with hn
        · trivial
        · simpa [replacePrefix, hn] using hp n
    · rintro ⟨hv, hx⟩ n
      change (if h : n < N then p.1 ⟨n, h⟩ else p.2.coord n) ∈ U n
      split_ifs with hn
      · exact hv ⟨n, hn⟩ (mem_univ _)
      · simpa [V, hn] using hx n
  rw [he]
  apply (isOpen_set_pi finite_univ fun (i : Fin N) _ ↦ hU i).prod
  apply isOpen_box
  intro n
  dsimp [V]
  split_ifs
  · exact isOpen_univ
  · exact hU n

/-- A finite-prefix replacement stays in the same eventual-equality class. -/
theorem eventuallyEqual_replacePrefix (N : ℕ) (v : Fin N → ℝ) (x : Space) :
    EventuallyEqual x (replacePrefix N v x) := by
  exact ⟨N, fun n hn ↦ by simp [replacePrefix, Nat.not_lt.mpr hn]⟩

/-- The class of a sequence is the union of all its finite-prefix replacement images. -/
theorem eventualClass_eq_iUnion_range (x : Space) :
    {y | EventuallyEqual x y} = ⋃ N, range (fun v ↦ replacePrefix N v x) := by
  ext y
  constructor
  · rintro ⟨N, hN⟩
    refine mem_iUnion.mpr ⟨N, (fun i : Fin N ↦ y.coord i), ?_⟩
    apply Space.ext
    funext n
    dsimp [replacePrefix]
    split_ifs with hn
    · rfl
    · exact hN n (Nat.le_of_not_gt hn)
  · intro hy
    obtain ⟨N, v, rfl⟩ := mem_iUnion.mp hy
    exact eventuallyEqual_replacePrefix N v x

/-- Eventual-equality classes are Lindelof in the box topology. -/
theorem isLindelof_eventualClass (x : Space) : IsLindelof {y | EventuallyEqual x y} := by
  rw [eventualClass_eq_iUnion_range]
  apply isLindelof_iUnion
  intro N
  exact isLindelof_range ((continuous_replacePrefix N).comp
    (continuous_id.prodMk continuous_const))

/-- Every fibre of the quotient projection is Lindelof. -/
theorem isLindelof_fibre_toNabla (q : Nabla) : IsLindelof (toNabla ⁻¹' {q}) := by
  obtain ⟨x, rfl⟩ := isQuotientMap_toNabla.surjective q
  have he : toNabla ⁻¹' {toNabla x} = {y | EventuallyEqual x y} := by
    ext y
    change toNabla y = toNabla x ↔ EventuallyEqual x y
    rw [eq_comm]
    exact Quotient.eq
  rw [he]
  exact isLindelof_eventualClass x

end TopologyByExample.BoxRealPower
end

/-! ## Closedness of the real nabla projection -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- An open set containing a whole fibre contains an open eventual box about it. -/
theorem exists_eventualBox_subset {x : Space} {G : Set Space} (hG : IsOpen G)
    (hclass : {y | EventuallyEqual x y} ⊆ G) :
    ∃ W : ℕ → Set ℝ, (∀ n, IsOpen (W n)) ∧ x ∈ box W ∧ eventualBox W ⊆ G := by
  have htube : ∀ N : ℕ, ∃ U : ℕ → Set ℝ, (∀ n, IsOpen (U n)) ∧ x ∈ box U ∧
      ∀ v : Fin N → ℝ, (∀ i, |v i - x.coord i| ≤ N + 1) →
        ∀ y ∈ box U, replacePrefix N v y ∈ G := by
    intro N
    let K : Set (Fin N → ℝ) := Set.pi univ
      (fun i ↦ Icc (x.coord i - (N + 1)) (x.coord i + (N + 1)))
    have hK : IsCompact K := isCompact_univ_pi fun _ ↦ isCompact_Icc
    have hsub : K ×ˢ {x} ⊆
        (fun p : (Fin N → ℝ) × Space ↦ replacePrefix N p.1 p.2) ⁻¹' G := by
      rintro ⟨v, y⟩ ⟨_, hy⟩
      have hyx : y = x := hy
      subst y
      exact hclass (eventuallyEqual_replacePrefix N v x)
    obtain ⟨A, B, _, hB, hKA, hxB, hAB⟩ := generalized_tube_lemma hK isCompact_singleton
      (hG.preimage (continuous_replacePrefix N)) hsub
    obtain ⟨D, hD, hxD, hDB⟩ := basis.exists_subset_of_mem_open (hxB (mem_singleton x)) hB
    obtain ⟨U, hU, rfl⟩ := hD
    refine ⟨U, hU, hxD, ?_⟩
    intro v hv y hy
    apply hAB (show (v, y) ∈ A ×ˢ B from ⟨hKA ?_, hDB hy⟩)
    intro i _
    have hi := abs_le.mp (hv i)
    constructor <;> linarith
  choose U hU hxU hsub using htube
  let W : ℕ → Set ℝ := fun n ↦ Ioo (x.coord n - 1) (x.coord n + 1) ∩
    ⋂ k : Fin (n + 1), U k n
  refine ⟨W, fun n ↦ isOpen_Ioo.inter
    (isOpen_iInter_of_finite fun k ↦ hU k n), ?_, ?_⟩
  · intro n
    exact ⟨⟨by linarith, by linarith⟩, mem_iInter.mpr fun k ↦ hxU k n⟩
  rintro z ⟨M, hM⟩
  obtain ⟨K, hK⟩ := exists_nat_gt (∑ i : Fin M, |z.coord i - x.coord i|)
  let N := max M K
  have hMN : M ≤ N := le_max_left _ _
  have hKN : (K : ℝ) ≤ N := by exact_mod_cast (le_max_right M K)
  have hv : ∀ i : Fin N, |z.coord i - x.coord i| ≤ N + 1 := by
    intro i
    by_cases hi : (i : ℕ) < M
    · have hs : |z.coord i - x.coord i| ≤ ∑ j : Fin M, |z.coord j - x.coord j| :=
        Finset.single_le_sum (fun (j : Fin M) _ ↦ abs_nonneg (z.coord j - x.coord j))
          (Finset.mem_univ (⟨i, hi⟩ : Fin M))
      linarith
    · have hz := (hM i (Nat.le_of_not_gt hi)).1
      have hn : (0 : ℝ) ≤ N := Nat.cast_nonneg N
      rw [abs_le]
      constructor <;> linarith [hz.1, hz.2]
  let y := replacePrefix N (fun i ↦ x.coord i) z
  have hy : y ∈ box (U N) := by
    intro n
    dsimp [y, replacePrefix]
    split_ifs with hn
    · exact hxU N n
    · exact mem_iInter.mp (hM n (hMN.trans (Nat.le_of_not_gt hn))).2
        ⟨N, by omega⟩
  have he : replacePrefix N (fun i ↦ z.coord i) y = z := by
    apply Space.ext
    funext n
    dsimp [y, replacePrefix]
    split_ifs <;> rfl
  rw [← he]
  exact hsub N _ hv y hy

/-- The real box-product projection to eventual-equality classes is closed. -/
theorem isClosedMap_toNabla : IsClosedMap toNabla := by
  intro F hF
  rw [← isOpen_compl_iff]
  apply isOpen_iff_mem_nhds.mpr
  intro q hq
  obtain ⟨x, rfl⟩ := isQuotientMap_toNabla.surjective q
  have hclass : {y | EventuallyEqual x y} ⊆ Fᶜ := by
    intro y hy hyF
    exact hq ⟨y, hyF, (Quotient.sound hy).symm⟩
  obtain ⟨W, hW, hxW, hWG⟩ := exists_eventualBox_subset hF.isOpen_compl hclass
  apply Filter.mem_of_superset
    ((isOpen_image_toNabla (eventualBox_invariant W) (isOpen_eventualBox hW)).mem_nhds
      ⟨x, box_subset_eventualBox W hxW, rfl⟩)
  rintro q ⟨y, hy, rfl⟩ ⟨z, hz, he⟩
  have hzy : EventuallyEqual z y := Quotient.exact he
  have hyz := eventualSetoid.iseqv.symm hzy
  exact hWG (eventualBox_invariant W y z hyz hy) hz

end TopologyByExample.BoxRealPower
end

/-! ## Clopen refinements of the nabla quotient under CH -/

noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.BoxRealPower

/-- Under CH the nabla quotient can be enumerated by omega one. -/
theorem nabla_enumeration (hCH : continuum.{0} = aleph 1) :
    ∃ e : OmegaOne → Nabla, Function.Surjective e := by
  have : Nonempty Nabla := ⟨toNabla default⟩
  have hc : #Nabla ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH]
    exact (Cardinal.mk_le_of_surjective isQuotientMap_toNabla.surjective).trans_eq cardinality
  obtain ⟨e⟩ := hc
  exact ⟨Function.invFun e, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Under CH every open cover of the nabla quotient has a disjoint clopen refinement. -/
theorem nabla_disjoint_clopen_refinement (hCH : continuum.{0} = aleph 1)
    {ι : Type*} (U : ι → Set Nabla) (hU : ∀ i, IsOpen (U i)) (hcover : ⋃ i, U i = Set.univ) :
    ∃ V : OmegaOne → Set Nabla, (∀ a, IsClopen (V a)) ∧
      (⋃ a, V a = Set.univ) ∧ Pairwise (fun a b ↦ Disjoint (V a) (V b)) ∧ ∀ a, ∃ i, V a ⊆ U i := by
  obtain ⟨e, he⟩ := nabla_enumeration hCH
  have hchoose : ∀ a, ∃ C : Set Nabla, IsClopen C ∧ e a ∈ C ∧ ∃ i, C ⊆ U i := by
    intro a
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ (e a))
    obtain ⟨C, hC, ha, hsub⟩ := nabla_exists_isClopen_mem (hU i) hi
    exact ⟨C, hC, ha, i, hsub⟩
  choose C hC heC hiC using hchoose
  let V : OmegaOne → Set Nabla := fun a ↦ C a \ ⋃ b : Iio a, C b
  have hV : ∀ a, IsClopen (V a) := by
    intro a
    let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact (hC a).diff (nabla_isClopen_iUnion _ fun b : Iio a ↦ hC b)
  have hd : Pairwise (fun a b ↦ Disjoint (V a) (V b)) := by
    intro a b hab
    apply disjoint_left.mpr
    intro x hxa hxb
    rcases lt_or_gt_of_ne hab with hab | hba
    · exact hxb.2 (mem_iUnion.mpr ⟨⟨a, hab⟩, hxa.1⟩)
    · exact hxa.2 (mem_iUnion.mpr ⟨⟨b, hba⟩, hxb.1⟩)
  refine ⟨V, hV, eq_univ_iff_forall.mpr ?_, hd, fun a ↦ ?_⟩
  · intro x
    obtain ⟨a, ha⟩ := he x
    have hne : {b | x ∈ C b}.Nonempty := ⟨a, ha ▸ heC a⟩
    obtain ⟨b, hb, hmin⟩ := wellFounded_lt.has_min {b | x ∈ C b} hne
    refine mem_iUnion.mpr ⟨b, hb, ?_⟩
    rintro hx
    obtain ⟨c, hc⟩ := mem_iUnion.mp hx
    exact hmin c hc c.property
  · obtain ⟨i, hi⟩ := hiC a
    exact ⟨i, fun _ hx ↦ hi hx.1⟩

/-- Under CH the nabla quotient is paracompact. -/
theorem nabla_paracompact (hCH : continuum.{0} = aleph 1) : ParacompactSpace Nabla := by
  constructor
  intro ι U hU hcover
  obtain ⟨V, hV, hcoverV, hd, href⟩ := nabla_disjoint_clopen_refinement hCH U hU hcover
  refine ⟨OmegaOne, V, fun a ↦ (hV a).isOpen, hcoverV, ?_, href⟩
  intro x
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hcoverV.symm ▸ mem_univ x)
  refine ⟨V a, (hV a).isOpen.mem_nhds ha, (finite_singleton a).subset ?_⟩
  intro b hb
  change b = a
  by_contra hne
  obtain ⟨y, hyb, hya⟩ := hb
  exact disjoint_left.mp (hd hne) hyb hya

end TopologyByExample.BoxRealPower
end

/-! ## Paracompactness of the real box product under CH -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- Under CH the countable box product of real lines is paracompact. -/
theorem paracompact_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ParacompactSpace Space := by
  classical
  let : CompletelyRegularSpace Space := completelyRegular
  constructor
  intro ι U hU hcover
  have hshrink : ∀ x : Space, ∃ A : Set Space, IsOpen A ∧ x ∈ A ∧
      ∃ i, closure A ⊆ U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
    obtain ⟨K, hK, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset ((hU i).mem_nhds hi)
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hK, i,
      (closure_minimal interior_subset hKc).trans hKU⟩
  choose A hA hxA idx hAU using hshrink
  have hAcov : ⋃ x, A x = univ := iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hxA x⟩
  have hseq : ∀ q : Nabla, ∃ e : ℕ → Space, toNabla ⁻¹' {q} ⊆ ⋃ n, A (e n) := by
    intro q
    obtain ⟨S, hSc, hS⟩ := (isLindelof_fibre_toNabla q).elim_countable_subcover A hA
      (hAcov.symm ▸ subset_univ _)
    have hne : S.Nonempty := by
      obtain ⟨x, hx⟩ := isQuotientMap_toNabla.surjective q
      obtain ⟨y, hy⟩ := mem_iUnion.mp (hS hx)
      obtain ⟨hyS, _⟩ := mem_iUnion.mp hy
      exact ⟨y, hyS⟩
    obtain ⟨e, he⟩ := hSc.exists_eq_range hne
    refine ⟨e, ?_⟩
    intro x hx
    obtain ⟨y, hy⟩ := mem_iUnion.mp (hS hx)
    obtain ⟨hyS, hxy⟩ := mem_iUnion.mp hy
    obtain ⟨n, rfl⟩ := he ▸ hyS
    exact mem_iUnion.mpr ⟨n, hxy⟩
  choose e he using hseq
  let H : Nabla → Set Nabla := fun q ↦ kernImage toNabla (⋃ n, A (e q n))
  have hH : ∀ q, IsOpen (H q) := fun q ↦
    isClosedMap_iff_kernImage.mp isClosedMap_toNabla (isOpen_iUnion fun n ↦ hA (e q n))
  have hqH : ∀ q, q ∈ H q := by
    intro q x hx
    exact he q hx
  obtain ⟨P, hP, hPcov, hPd, hPH⟩ := nabla_disjoint_clopen_refinement hCH H hH
    (iUnion_eq_univ_iff.mpr fun q ↦ ⟨q, hqH q⟩)
  choose q hq using hPH
  let C : OmegaOne → Set Space := fun a ↦ toNabla ⁻¹' P a
  have hC : ∀ a, IsClopen (C a) := fun a ↦
    (hP a).preimage isQuotientMap_toNabla.continuous
  have hCcov : ⋃ a, C a = univ := by
    simp only [C, ← preimage_iUnion, hPcov, preimage_univ]
  have hCd : Pairwise fun a b ↦ Disjoint (C a) (C b) := by
    intro a b hab
    exact (hPd hab).preimage toNabla
  have hlocal : ∀ a, ∃ V : ℕ → Set Space, (∀ n, IsOpen (V n)) ∧
      (⋃ n, V n = C a) ∧ LocallyFinite V ∧
      ∀ n, V n ⊆ C a ∩ U (idx (e (q a) n)) := by
    intro a
    apply clopen_countable_shrinking_refinement (hC a)
      (fun n ↦ A (e (q a) n)) (fun n ↦ U (idx (e (q a) n)))
      (fun n ↦ hA _) (fun n ↦ hU _) (fun n ↦ hAU _)
    intro x hx
    exact hq a hx rfl
  choose V hV hVcov hVlf hVU using hlocal
  refine ⟨OmegaOne × ℕ, fun p ↦ V p.1 p.2, fun p ↦ hV p.1 p.2, ?_,
    locallyFinite_of_disjoint_pieces C (fun a ↦ (hC a).isOpen) hCcov hCd V hVlf
      (fun a n ↦ (hVU a n).trans inter_subset_left), fun p ↦
        ⟨idx (e (q p.1) p.2), (hVU p.1 p.2).trans inter_subset_right⟩⟩
  apply iUnion_eq_univ_iff.mpr
  intro x
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hCcov.symm ▸ mem_univ x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hVcov a).symm ▸ ha)
  exact ⟨(a, n), hn⟩

end TopologyByExample.BoxRealPower
end

/-! ## Splitting the first coordinate of the countable box product -/

noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- Remove the first coordinate of a box-product point. -/
def tail (x : Space) : Space := ⟨fun n ↦ x.coord (n + 1)⟩

/-- Prepend one real coordinate to a box-product point. -/
def prepend (r : ℝ) (x : Space) : Space := ⟨fun n ↦ Nat.casesOn n r x.coord⟩

/-- The tail projection is continuous in the box topology. -/
theorem continuous_tail : Continuous tail := by
  apply basis.continuous_iff.mpr
  rintro _ ⟨U, hU, rfl⟩
  have he : tail ⁻¹' box U = box (fun n ↦ Nat.casesOn n univ U) := by
    ext x
    constructor
    · intro hx n
      cases n with
      | zero => trivial
      | succ n => exact hx n
    · intro hx n
      exact hx (n + 1)
  rw [he]
  apply isOpen_box
  intro n
  cases n with
  | zero => exact isOpen_univ
  | succ n => exact hU n

/-- Prepending is continuous for the ordinary product of one real line and the box product. -/
theorem continuous_prepend : Continuous (fun p : ℝ × Space ↦ prepend p.1 p.2) := by
  apply basis.continuous_iff.mpr
  rintro _ ⟨U, hU, rfl⟩
  have he : (fun p : ℝ × Space ↦ prepend p.1 p.2) ⁻¹' box U =
      U 0 ×ˢ box (fun n ↦ U (n + 1)) := by
    ext p
    constructor
    · intro hp
      exact ⟨hp 0, fun n ↦ hp (n + 1)⟩
    · rintro ⟨hr, hx⟩ n
      cases n with
      | zero => exact hr
      | succ n => exact hx n
  rw [he]
  exact (hU 0).prod (isOpen_box (fun n ↦ hU (n + 1)))

/-- A countable box product splits as its first real factor times its box-product tail. -/
def headTailHomeomorph : Space ≃ₜ ℝ × Space where
  toFun x := (x.coord 0, tail x)
  invFun p := prepend p.1 p.2
  left_inv x := by
    apply Space.ext
    funext n
    cases n <;> rfl
  right_inv p := by
    cases p
    rfl
  continuous_toFun := (continuous_coord 0).prodMk continuous_tail
  continuous_invFun := continuous_prepend

end TopologyByExample.BoxRealPower
end

/-! ## Failure of perfect normality in the real box product -/

noncomputable section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample.BoxRealPower

/-- The open set of strictly positive sequences. -/
def positiveSequences : Set Space := box (fun _ ↦ Ioi 0)

/-- Strict positivity in every coordinate is box-open. -/
theorem isOpen_positiveSequences : IsOpen positiveSequences :=
  isOpen_box (fun _ ↦ isOpen_Ioi)

/-- A finite-prefix point inside an open block, with zero tail beginning at `n`. -/
structure DiagonalState (n : ℕ) where
  /-- The current block. -/
  block : Block
  /-- A point with a finite initial segment of potentially nonzero coordinates. -/
  center : Space
  /-- All coordinates in the remaining tail vanish. -/
  zero_tail : ∀ i, n ≤ i → center.coord i = 0
  /-- The finite-prefix point remains inside the open block. -/
  mem_open : center ∈ block.openSet

/-- The initial block contains the zero sequence. -/
def initialDiagonal : DiagonalState 0 where
  block := ⟨fun _ ↦ -1, fun _ ↦ 1, fun _ ↦ by norm_num⟩
  center := ⟨fun _ ↦ 0⟩
  zero_tail := fun _ _ ↦ rfl
  mem_open := fun _ ↦ by constructor <;> norm_num

/-- Advance one positive coordinate while avoiding a prescribed closed subset of the
strictly positive sequences. -/
theorem diagonal_step {n : ℕ} (s : DiagonalState n) {F : Set Space}
    (hF : IsClosed F) (hFP : F ⊆ positiveSequences) :
    ∃ t : DiagonalState (n + 1), t.block.closedSet ⊆
      (s.block.openSet ∩ Fᶜ) ∩ {x : Space | 0 < x.coord n} := by
  have hzero : coordinateLine s.center n 0 = s.center := by
    apply Space.ext
    funext i
    by_cases hi : i = n
    · subst i
      simp [coordinateLine, s.zero_tail n le_rfl]
    · simp [coordinateLine, Function.update_of_ne hi]
  have ho := s.block.isOpen.preimage (continuous_coordinateLine s.center n)
  have hm : 0 ∈ coordinateLine s.center n ⁻¹' s.block.openSet := by
    simpa only [mem_preimage, hzero] using s.mem_open
  obtain ⟨ε, hε, hεsub⟩ := Metric.mem_nhds_iff.mp (ho.mem_nhds hm)
  let y := coordinateLine s.center n (ε / 2)
  have hy : y ∈ s.block.openSet := by
    apply hεsub
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_of_pos (half_pos hε)]
    linarith
  have hyzero : ∀ i, n + 1 ≤ i → y.coord i = 0 := by
    intro i hi
    have hin : i ≠ n := by omega
    simpa [y, coordinateLine, Function.update_of_ne hin] using s.zero_tail i (by omega)
  have hyF : y ∉ F := by
    intro hf
    have hp := hFP hf (n + 1)
    rw [hyzero (n + 1) le_rfl] at hp
    exact lt_irrefl _ hp
  have hypos : 0 < y.coord n := by simpa [y, coordinateLine] using half_pos hε
  have hpos : IsOpen {x : Space | 0 < x.coord n} :=
    isOpen_lt continuous_const (continuous_coord n)
  obtain ⟨b, hyb, hb⟩ := exists_block_mem
    ((s.block.isOpen.inter hF.isOpen_compl).inter hpos) ⟨⟨hy, hyF⟩, hypos⟩
  exact ⟨⟨b, y, hyzero, hyb⟩, hb⟩

/-- The positive sequences are not the union of any sequence of closed subsets. -/
theorem positive_not_countable_closed_union :
    ¬∃ F : ℕ → Set Space, (∀ n, IsClosed (F n)) ∧ positiveSequences = ⋃ n, F n := by
  rintro ⟨F, hF, hcover⟩
  have hFP (n : ℕ) : F n ⊆ positiveSequences := by
    rw [hcover]
    exact subset_iUnion F n
  have hs : ∀ n (s : DiagonalState n), ∃ t : DiagonalState (n + 1),
      t.block.closedSet ⊆ (s.block.openSet ∩ (F n)ᶜ) ∩ {x : Space | 0 < x.coord n} :=
    fun n s ↦ diagonal_step s (hF n) (hFP n)
  choose next hnext using hs
  let seq : (n : ℕ) → DiagonalState n :=
    fun n ↦ Nat.rec initialDiagonal (fun n s ↦ next n s) n
  have hstep (n : ℕ) : (seq (n + 1)).block.closedSet ⊆
      ((seq n).block.openSet ∩ (F n)ᶜ) ∩ {x : Space | 0 < x.coord n} := hnext n (seq n)
  have hdesc : ∀ n, (seq (n + 1)).block.productSet ⊆ (seq n).block.productSet := by
    intro n x hx
    exact (seq n).block.open_subset_closed (hstep n hx).1.1
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
    (fun n ↦ (seq n).block.productSet) hdesc (fun n ↦ (seq n).block.product_nonempty)
    (seq 0).block.compact (fun n ↦ (seq n).block.compact.isClosed)
  have hpos : (⟨x⟩ : Space) ∈ positiveSequences :=
    fun n ↦ (hstep n (mem_iInter.mp hx (n + 1))).2
  have hout : ∀ n, (⟨x⟩ : Space) ∉ F n :=
    fun n ↦ (hstep n (mem_iInter.mp hx (n + 1))).1.2
  rw [hcover] at hpos
  obtain ⟨n, hn⟩ := mem_iUnion.mp hpos
  exact hout n hn

/-- The real box product is not perfectly normal. -/
theorem not_perfectlyNormal : ¬PerfectlyNormalSpace Space := by
  intro h
  obtain ⟨U, hU, he⟩ := isOpen_positiveSequences.isClosed_compl.isGδ.eq_iInter_nat
  apply positive_not_countable_closed_union
  refine ⟨fun n ↦ (U n)ᶜ, fun n ↦ (hU n).isClosed_compl, ?_⟩
  have hc := congrArg compl he
  simpa only [compl_compl, compl_iInter] using hc

/-- Splitting off a real factor and applying Katětov's theorem rules out complete normality. -/
theorem not_completelyNormal : ¬CompletelyNormalSpace Space := by
  intro h
  let e : Space ≃ₜ Space × ℝ := headTailHomeomorph.trans (Homeomorph.prodComm ℝ Space)
  have hp : CompletelyNormalSpace (Space × ℝ) := e.symm.isInducing.completelyNormalSpace
  have ht : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (n + 1)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  exact not_completelyNormalSpace_prod not_perfectlyNormal ht
    (fun n ↦ ne_of_gt (by positivity)) hp

end TopologyByExample.BoxRealPower
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ComplementClosureIntervals
section _Consolidated_002

/-!
# Open intervals complementary to the fourteen-set closure

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology Filter
namespace TopologyByExample.ComplementClosureIntervals
open ClosureComplementSubsets ReciprocalSubsets

/-- Consecutive reciprocal points bound one component of the open complement. -/
def gap (n : ℕ) : Set ℝ := Ioo (reciprocal (n + 1)) (reciprocal n)

/-- Reciprocal points decrease strictly. -/
theorem reciprocal_strictAnti : StrictAnti reciprocal := by
  intro m n h
  unfold reciprocal
  apply one_div_lt_one_div_of_lt (by positivity)
  exact_mod_cast Nat.add_lt_add_right h 1

/-- A positive point below one, not on the reciprocal sequence, lies in a gap. -/
theorem exists_gap {x : ℝ} (hx : 0 < x) (h1 : x ≤ 1) (hn : x ∉ reciprocalSet) :
    ∃ n, x ∈ gap n := by
  have ht : Tendsto reciprocal atTop (𝓝 (0 : ℝ)) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have he : ∃ n, reciprocal n < x := ((tendsto_order.mp ht).2 x hx).exists
  let k := Nat.find he
  have hk : reciprocal k < x := Nat.find_spec he
  have hk0 : k ≠ 0 := by
    intro h
    simp [h, reciprocal, not_lt_of_ge h1] at hk
  obtain ⟨n, hnEq⟩ := Nat.exists_eq_succ_of_ne_zero hk0
  refine ⟨n, ?_, lt_of_le_of_ne ?_ ?_⟩
  · simpa only [hnEq, Nat.succ_eq_add_one] using hk
  · exact le_of_not_gt (Nat.find_min he (by change n < k; rw [hnEq]; omega))
  · intro h
    exact hn ⟨n, h.symm⟩

/-- The six components outside the reciprocal gaps. -/
def outer : Fin 6 → Set ℝ
  | 0 => Iio 0
  | 1 => Ioo 1 2
  | 2 => Ioo 4 (9 / 2)
  | 3 => Ioo (9 / 2) 5
  | 4 => Ioo 6 7
  | 5 => Ioi 8

/-- The entire countable family of complementary components. -/
def component : ℕ ⊕ Fin 6 → Set ℝ := Sum.elim gap outer

/-- Every component is open in the real line. -/
theorem isOpen_component (i : ℕ ⊕ Fin 6) : IsOpen (component i) := by
  cases i with
  | inl n => exact isOpen_Ioo
  | inr i => fin_cases i <;> simp [component, outer, isOpen_Ioo, isOpen_Iio, isOpen_Ioi]

/-- The reciprocal gaps lie strictly between zero and one. -/
theorem gap_subset (n : ℕ) : gap n ⊆ Ioo (0 : ℝ) 1 := by
  intro x hx
  exact ⟨(by have hp : 0 < reciprocal (n + 1) := by unfold reciprocal; positivity
             exact hp.trans hx.1), hx.2.trans_le (reciprocal_le_one n)⟩

/-- Distinct reciprocal gaps do not meet. -/
theorem disjoint_gap {m n : ℕ} (h : m ≠ n) : Disjoint (gap m) (gap n) := by
  wlog hmn : m < n generalizing m n
  · exact (this h.symm (lt_of_le_of_ne (le_of_not_gt hmn) h.symm)).symm
  apply Set.disjoint_left.mpr
  intro x hm hn
  have hh := reciprocal_strictAnti.antitone (Nat.succ_le_of_lt hmn)
  exact (not_lt_of_ge hh) (hm.1.trans hn.2)

/-- The harmonic sequence lies between zero and one. -/
theorem harmonic_bounds {x : ℝ} (hx : x ∈ FortSpaces.harmonicSet) : 0 ≤ x ∧ x ≤ 1 := by
  rcases hx with hx | ⟨n, rfl⟩
  · have hx' : x = 0 := hx
    subst x
    norm_num
  · exact ⟨by positivity, reciprocal_le_one n⟩

/-- No reciprocal point belongs to a gap. -/
theorem gap_avoids_harmonic {n : ℕ} {x : ℝ} (hx : x ∈ gap n) :
    x ∉ FortSpaces.harmonicSet := by
  rintro (h0 | ⟨k, rfl⟩)
  · have h0' : x = 0 := h0
    have hp := (gap_subset n hx).1
    rw [h0'] at hp
    exact lt_irrefl _ hp
  · have h1 := reciprocal_strictAnti.lt_iff_gt.mp hx.1
    have h2 := reciprocal_strictAnti.lt_iff_gt.mp hx.2
    omega

/-- Each reciprocal gap avoids the entire closed set. -/
theorem gap_subset_complement (n : ℕ) : gap n ⊆ (closure original)ᶜ := by
  intro x hx hc
  rw [closure_original] at hc
  have hb := gap_subset n hx
  rcases hc with ((hh | hp) | h78) | (h24 | h56)
  · exact gap_avoids_harmonic hx hh
  · have hp' : x = 9 / 2 := hp
    linarith [hb.2]
  · linarith [hb.2, h78.1]
  · linarith [hb.2, h24.1]
  · linarith [hb.2, h56.1]

/-- Each of the six outer components avoids the entire closed set. -/
theorem outer_subset_complement (i : Fin 6) : outer i ⊆ (closure original)ᶜ := by
  intro x hx hc
  rw [closure_original] at hc
  rcases hc with ((hh | hp) | h78) | (h24 | h56)
  · have hb := harmonic_bounds hh
    fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind
  · have hp' : x = 9 / 2 := hp
    subst x
    fin_cases i <;> norm_num [outer] at hx
  · fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind
  · fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind
  · fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hx <;>
      grind

/-- The countable family covers exactly the complement of the closure. -/
theorem union_components : (⋃ i, component i) = (closure original)ᶜ := by
  apply subset_antisymm
  · rintro x ⟨s, ⟨i, rfl⟩, hx⟩
    cases i with
    | inl n => exact gap_subset_complement n hx
    | inr i => exact outer_subset_complement i hx
  · intro x hx
    have hn : x ∉ FortSpaces.harmonicSet := fun h ↦ hx (by
      rw [closure_original]; exact Or.inl (Or.inl (Or.inl h)))
    by_cases h0 : x < 0
    · exact mem_iUnion.mpr ⟨Sum.inr 0, h0⟩
    by_cases h1 : x ≤ 1
    · have hp : 0 < x := lt_of_le_of_ne (le_of_not_gt h0)
        (fun he ↦ hn (Or.inl he.symm))
      have hr : x ∉ reciprocalSet := fun h ↦ hn (Or.inr h)
      obtain ⟨n, hg⟩ := exists_gap hp h1 hr
      exact mem_iUnion.mpr ⟨Sum.inl n, hg⟩
    · have h24 : x ∉ Icc (2 : ℝ) 4 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inr (Or.inl h))
      have h56 : x ∉ Icc (5 : ℝ) 6 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inr (Or.inr h))
      have h78 : x ∉ Icc (7 : ℝ) 8 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inl (Or.inr h))
      have h45 : x ≠ 9 / 2 := fun h ↦ hx (by
        rw [closure_original]; exact Or.inl (Or.inl (Or.inr h)))
      have he : x ∈ outer 1 ∨ x ∈ outer 2 ∨ x ∈ outer 3 ∨
          x ∈ outer 4 ∨ x ∈ outer 5 := by
        simp only [outer, mem_Ioo, mem_Ioi, mem_Icc] at *
        grind
      rcases he with h | h | h | h | h
      · exact mem_iUnion.mpr ⟨Sum.inr 1, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 2, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 3, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 4, h⟩
      · exact mem_iUnion.mpr ⟨Sum.inr 5, h⟩

/-- Distinct outer intervals do not meet. -/
theorem disjoint_outer {i j : Fin 6} (h : i ≠ j) : Disjoint (outer i) (outer j) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  fin_cases i <;> fin_cases j <;>
    simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at * <;> grind

/-- A reciprocal gap does not meet an outer interval. -/
theorem disjoint_gap_outer (n : ℕ) (i : Fin 6) : Disjoint (gap n) (outer i) := by
  apply Set.disjoint_left.mpr
  intro x hx hy
  have hb := gap_subset n hx
  fin_cases i <;> simp only [outer, mem_Iio, mem_Ioo, mem_Ioi] at hy <;> grind

/-- The open components are pairwise disjoint. -/
theorem pairwise_components : Pairwise (fun i j ↦ Disjoint (component i) (component j)) := by
  intro i j h
  cases i with
  | inl n =>
    cases j with
    | inl m => exact disjoint_gap (fun hn ↦ h (congrArg Sum.inl hn))
    | inr j => exact disjoint_gap_outer n j
  | inr i =>
    cases j with
    | inl n => exact (disjoint_gap_outer n i).symm
    | inr j => exact disjoint_outer (fun hi ↦ h (congrArg Sum.inr hi))

/-- Each outer component is homeomorphic to the real line. -/
def outerHomeomorph : (i : Fin 6) → outer i ≃ₜ ℝ
  | 0 => RealRaySums.lowerReal 0
  | 1 => SeparatedRealSubsets.intervalReal 1 2 (by norm_num)
  | 2 => SeparatedRealSubsets.intervalReal 4 (9 / 2) (by norm_num)
  | 3 => SeparatedRealSubsets.intervalReal (9 / 2) 5 (by norm_num)
  | 4 => SeparatedRealSubsets.intervalReal 6 7 (by norm_num)
  | 5 => RealRaySums.upperReal 8

/-- Each component is homeomorphic to the real line. -/
def componentHomeomorph (i : ℕ ⊕ Fin 6) : component i ≃ₜ ℝ := by
  cases i with
  | inl n => exact SeparatedRealSubsets.intervalReal _ _ (reciprocal_strictAnti (by omega))
  | inr i => exact outerHomeomorph i

/-- The open complement is the topological sum of its explicit components. -/
def complementSigma : ↥((closure original)ᶜ) ≃ₜ Σ i, component i :=
  (Homeomorph.setCongr union_components.symm).trans (Homeomorph.Set.iUnion
    (fun i ↦ ⟨component i, (isOpen_component i).mem_nhdsSet.mpr (subset_refl _),
      fun _ h ↦ pairwise_components h.symm⟩))

/-- Componentwise interval homeomorphisms identify the sum with copies of the real line. -/
def sigmaLines : (Σ i, component i) ≃ₜ (Σ _ : ℕ ⊕ Fin 6, ℝ) :=
  (IsHomeomorph.sigmaMap Function.bijective_id
    (fun i ↦ (componentHomeomorph i).isHomeomorph)).homeomorph _

/-- A sum of copies of the real line over a discrete index is its product with that index. -/
def sigmaProduct {I : Type*} [TopologicalSpace I] [DiscreteTopology I] :
    (Σ _ : I, ℝ) ≃ₜ I × ℝ :=
  (Equiv.sigmaEquivProd I ℝ).toHomeomorphOfContinuousOpen
    (continuous_sigma (fun _ ↦ continuous_const.prodMk continuous_id))
    (isOpenMap_sigma.mpr (fun i s hs ↦ by
      change IsOpen ((fun x : ℝ ↦ (i, x)) '' s)
      have he : (fun x : ℝ ↦ (i, x)) '' s = {i} ×ˢ s := by
        ext ⟨j, x⟩
        simp only [mem_image, Prod.mk.injEq, mem_prod, mem_singleton_iff]
        aesop
      rw [he]
      exact (isOpen_discrete _).prod hs))

/-- The exact complement of the closure is a countable sum of real lines. -/
def complementHomeomorph : ↥((closure original)ᶜ) ≃ₜ ℝ × ℕ := by
  let e : (ℕ ⊕ Fin 6) ≃ ℕ := Classical.choice nonempty_equiv_of_countable
  exact complementSigma.trans (sigmaLines.trans (sigmaProduct.trans
    (((Homeomorph.ofDiscrete e).prodCongr (Homeomorph.refl ℝ)).trans
      (Homeomorph.prodComm _ _))))

end TopologyByExample.ComplementClosureIntervals

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.DeletedFortCube
section _Consolidated_003

/-!
# TBE-OP-4910: a zero-dimensional space of covering dimension greater than one

We prove `disproved : ¬ SharpnessZeroDimensionalDimAtMostOneNoLindelof`. Let `K` be the one-point
compactification of an uncountable discrete space and `X` the cube `K³` with the point
`(∞, ∞, ∞)` removed. It has a base of clopen sets. The three open sets `{p | p i ≠ ∞}` cover `X`,
but every open shrinking of this cover has a point lying in all three members: a neighbourhood of
an axis point omits only finitely many values in each other coordinate, and an uncountable index
set leaves room for a triple avoiding all these finite sets. The witness is not normal (it
contains a closed copy of the square `K²` with its corner removed), and the question restricted to
normal or metrizable spaces is not addressed here.

The construction and proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/
open Set Topology TopologicalSpace OnePoint

namespace TopologyByExample.Spaces.DeletedFortCube

private theorem free_triple {D : Type} [Uncountable D] (F : D → Set D)
    (hF : ∀ a, (F a).Finite) :
    ∃ g : Fin 3 → D, ∀ i j, j ≠ i → g j ∉ F (g i) := by
  classical
  have large {S : Set D} (hS : S.Countable) : Sᶜ.Infinite := by
    intro h
    exact not_countable_univ (by simpa using hS.union h.countable)
  obtain ⟨A, -, hAc, hAi⟩ := (infinite_univ (α := D)).exists_subset_countable_infinite
  let S := ⋃ a ∈ A, F a
  have hS : S.Countable := hAc.biUnion fun a _ ↦ (hF a).countable
  obtain ⟨B, hB, hBc, hBi⟩ := (large hS).exists_subset_countable_infinite
  let T := ⋃ b ∈ B, F b
  have hT : T.Countable := hBc.biUnion fun b _ ↦ (hF b).countable
  obtain ⟨z, hz⟩ := (large (hS.union hT)).nonempty
  obtain ⟨y, hy, hyz⟩ := hBi.exists_notMem_finite (hF z)
  obtain ⟨x, hx, hxyz⟩ := hAi.exists_notMem_finite ((hF y).union (hF z))
  have hxy : x ∉ F y := fun h ↦ hxyz (Or.inl h)
  have hxz : x ∉ F z := fun h ↦ hxyz (Or.inr h)
  have hyx : y ∉ F x := fun h ↦ hB hy (mem_iUnion₂.mpr ⟨x, hx, h⟩)
  have hzx : z ∉ F x := fun h ↦ hz (Or.inl (mem_iUnion₂.mpr ⟨x, hx, h⟩))
  have hzy : z ∉ F y := fun h ↦ hz (Or.inr (mem_iUnion₂.mpr ⟨y, hy, h⟩))
  refine ⟨![x, y, z], ?_⟩
  intro i j hij
  fin_cases i <;> fin_cases j <;> first | exact (hij rfl).elim | assumption

/-- The cube `(OnePoint D)³` with `(∞, ∞, ∞)` removed. -/
public abbrev DeletedCube (D : Type) :=
  {p : Fin 3 → OnePoint D // ∃ i, p i ≠ ∞}

private def axis {D : Type} (i : Fin 3) (a : D) : DeletedCube D :=
  ⟨fun j ↦ if j = i then ↑a else ∞, i, by simp⟩

private def grid {D : Type} (g : Fin 3 → D) : DeletedCube D :=
  ⟨fun i ↦ ↑(g i), 0, by simp⟩

private theorem axis_box {D : Type} [TopologicalSpace D] [DiscreteTopology D]
    {i : Fin 3} {a : D} {V : Set (DeletedCube D)} (hV : IsOpen V) (ha : axis i a ∈ V) :
    ∃ F : Set D, F.Finite ∧ ∀ g : Fin 3 → D, g i = a →
      (∀ j, j ≠ i → g j ∉ F) → grid g ∈ V := by
  classical
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨B, hB, hBW⟩ := isOpen_pi_iff'.mp hW (axis i a).val ha
  let bad (j : Fin 3) : Set D := if j = i then ∅ else ((↑) ⁻¹' B j : Set D)ᶜ
  have hbad (j : Fin 3) : (bad j).Finite := by
    by_cases h : j = i
    · simp [bad, h]
    · have hm : ∞ ∈ B j := by simpa [axis, h] using (hB j).2
      simpa [bad, h] using
        ((OnePoint.isOpen_iff_of_mem hm).mp (hB j).1).2.finite_of_discrete
  refine ⟨⋃ j, bad j, finite_iUnion hbad, fun g hgi hg ↦ hBW ?_⟩
  intro j _
  by_cases h : j = i
  · subst j
    simpa [grid, hgi, axis] using (hB i).2
  · have hj : g j ∉ bad j := fun hc ↦ hg j h (mem_iUnion.mpr ⟨j, hc⟩)
    simpa [grid, bad, h] using hj

private theorem obstruction (D : Type) [TopologicalSpace D] [DiscreteTopology D]
    [Uncountable D] : ¬ DimAtMostOneSpace (DeletedCube D) := by
  classical
  intro h
  let U (i : Fin 3) : Set (DeletedCube D) := {p | p.val i ≠ ∞}
  have hU (i) : IsOpen (U i) :=
    isClosed_singleton.isOpen_compl.preimage ((continuous_apply i).comp continuous_subtypeVal)
  have hcov : (⋃ i, U i) = univ := iUnion_eq_univ_iff.mpr fun p ↦ p.property
  obtain ⟨V, hV, hVU, hcover, horder⟩ := h.out 3 U hU hcov
  have haxis (i : Fin 3) (a : D) : axis i a ∈ V i := by
    obtain ⟨j, hj⟩ := iUnion_eq_univ_iff.mp hcover (axis i a)
    have heq : j = i := by
      by_contra hn
      simpa [U, axis, hn] using hVU j hj
    exact heq ▸ hj
  choose E hE hbox using fun i a ↦ axis_box (hV i) (haxis i a)
  obtain ⟨g, hg⟩ := free_triple (fun a ↦ ⋃ i, E i a) fun a ↦ finite_iUnion fun i ↦ hE i a
  have hall (i : Fin 3) : grid g ∈ V i := hbox i (g i) g rfl fun j hj h ↦
    hg i j hj (mem_iUnion.mpr ⟨i, h⟩)
  have heq : {i : Fin 3 | grid g ∈ V i} = univ := eq_univ_of_forall hall
  simpa [heq] using horder (grid g)

/-- Discrete real numbers used as the uncountable index set of the deleted Fort cube. -/
public structure DiscreteReal where
  /-- The underlying real number. -/
  val : ℝ

public instance : TopologicalSpace DiscreteReal := ⊥

public instance : DiscreteTopology DiscreteReal := ⟨rfl⟩

private theorem uncountable_discreteReal : Uncountable DiscreteReal :=
  Function.Injective.uncountable (f := DiscreteReal.mk) (fun _ _ h ↦ congrArg DiscreteReal.val h)

/-- The cube `(OnePoint DiscreteReal)³` with the corner `(∞, ∞, ∞)` deleted. -/
public abbrev Space : Type := DeletedCube DiscreteReal

/-- The deleted Fort cube is zero-dimensional. -/
public theorem zeroDimensionalSpace : ZeroDimensionalSpace Space :=
  zeroDimensionalSpace_of_isInducing
    (IsInducing.subtypeVal (t := {p : Fin 3 → OnePoint DiscreteReal | ∃ i, p i ≠ ∞}))

/-- The deleted Fort cube has covering dimension greater than one. -/
public theorem not_dimAtMostOneSpace : ¬ DimAtMostOneSpace Space :=
  let : Uncountable DiscreteReal := uncountable_discreteReal
  obstruction DiscreteReal

end TopologyByExample.Spaces.DeletedFortCube

end _Consolidated_003

-- Source: TopologyByExample.Spaces.DiamondScatteredInterval
section _Consolidated_004

/-!
# Counterexamples to Conjectures 3a and 3b under the diamond principle

Assuming `Diamond`, we construct two perfectly normal, Hausdorff, scattered spaces that are not
zero-dimensional, by collapsing one or both endpoint fibres of the diamond scattered space
`BaseSpace h` over the unit interval `[0, 1]`:

* `SpaceTS h`: collapsing `proj⁻¹({0})` to a single point yields a Hausdorff, perfectly normal,
  totally separated, scattered, countably metacompact space that is not zero-dimensional.
* `SpaceNotTS h`: collapsing `proj⁻¹({0})` and `proj⁻¹({1})` to two distinct points yields a
  Hausdorff, perfectly normal, scattered, countably metacompact space that is neither totally
  separated nor zero-dimensional.

Both spaces refute Conjecture 3a (`PerfectlyNormal ∧ Scattered ⇒ ZeroDimensional`), Conjecture 3b
(`CompletelyNormal ∧ T₂ ∧ Scattered ⇒ ZeroDimensional`), and
`Normal ∧ T₂ ∧ Scattered ⇒ ZeroDimensional` under `Diamond`, and together witness both unresolved
perfectly normal rows in the 28-property study.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.Conj3ScatteredNormalZD

open OrdinalCombinatorics

/-! ### Instantiation from `Diamond` -/

/-- Fixed `DiamondData` chosen from `Diamond`. -/
def diamondData (h : Diamond) : DiamondData :=
  Classical.choice (Diamond.exists_diamondData h)

/-- The base diamond scattered space over `[0, 1]`. -/
abbrev BaseSpace (h : Diamond) : Type :=
  SpaceOf (diamondData h)

/-- The closed fibre over `0 ∈ [0, 1]`. -/
def zeroFibre (h : Diamond) : Set (BaseSpace h) :=
  projOf (diamondData h) ⁻¹' {(0 : I)}

/-- The closed fibre over `1 ∈ [0, 1]`. -/
def oneFibre (h : Diamond) : Set (BaseSpace h) :=
  projOf (diamondData h) ⁻¹' {(1 : I)}

theorem isClosed_zeroFibre (h : Diamond) : IsClosed (zeroFibre h) :=
  isClosed_singleton.preimage (continuous_projOf (diamondData h))

theorem isClosed_oneFibre (h : Diamond) : IsClosed (oneFibre h) :=
  isClosed_singleton.preimage (continuous_projOf (diamondData h))

theorem disjoint_zeroFibre_oneFibre (h : Diamond) : Disjoint (zeroFibre h) (oneFibre h) := by
  rw [Set.disjoint_left]
  intro p hp0 hp1
  exact zero_ne_one ((mem_singleton_iff.1 hp0).symm.trans (mem_singleton_iff.1 hp1))

theorem nonempty_zeroFibre (h : Diamond) : (zeroFibre h).Nonempty := by
  let ξ := (diamondData h).coord.symm (0 : I)
  let p0 : Point := ⟨ξ, ξ, 0, le_rfl⟩
  let p : BaseSpace h := p0
  exact ⟨p, (diamondData h).coord.apply_symm_apply (0 : I)⟩

theorem nonempty_oneFibre (h : Diamond) : (oneFibre h).Nonempty := by
  let ξ := (diamondData h).coord.symm (1 : I)
  let p0 : Point := ⟨ξ, ξ, 0, le_rfl⟩
  let p : BaseSpace h := p0
  exact ⟨p, (diamondData h).coord.apply_symm_apply (1 : I)⟩

/-! ### Space 1: Totally separated, perfectly normal, scattered, not zero-dimensional -/

/-- The quotient of `BaseSpace h` obtained by collapsing the zero fibre to a single point. -/
abbrev SpaceTS (h : Diamond) : Type :=
  CollapseOne (BaseSpace h) (zeroFibre h)

namespace SpaceTS

variable (h : Diamond)

instance instNonempty : Nonempty (SpaceTS h) := ⟨.pt⟩

instance instNontrivial : Nontrivial (SpaceTS h) := by
  obtain ⟨p, hp1⟩ := nonempty_oneFibre h
  have hp0 : p ∉ zeroFibre h := Set.disjoint_right.1 (disjoint_zeroFibre_oneFibre h) hp1
  exact ⟨⟨.pt, .of ⟨p, hp0⟩, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (SpaceTS h) :=
  t2Space_collapseOne (isClosed_zeroFibre h) (nonempty_zeroFibre h)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (SpaceTS h) :=
  perfectlyNormalSpace_collapseOne (isClosed_zeroFibre h) (nonempty_zeroFibre h)

instance instScatteredSpace : ScatteredSpace (SpaceTS h) :=
  scatteredSpace_collapseOne (isClosed_zeroFibre h)

instance instTotallySeparatedSpace : TotallySeparatedSpace (SpaceTS h) :=
  totallySeparatedSpace_collapseOne (isClosed_zeroFibre h)

theorem t0Space : T0Space (SpaceTS h) := inferInstance
theorem t1Space : T1Space (SpaceTS h) := inferInstance
theorem t2Space : T2Space (SpaceTS h) := inferInstance
theorem t25Space : T25Space (SpaceTS h) := inferInstance
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace (SpaceTS h) := inferInstance
theorem regularSpace : RegularSpace (SpaceTS h) := inferInstance
theorem completelyRegularSpace : CompletelyRegularSpace (SpaceTS h) := inferInstance
theorem normalSpace : NormalSpace (SpaceTS h) := inferInstance
theorem completelyNormalSpace : CompletelyNormalSpace (SpaceTS h) := inferInstance
theorem perfectlyNormalSpace : PerfectlyNormalSpace (SpaceTS h) := inferInstance
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace (SpaceTS h) := inferInstance
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (SpaceTS h) := inferInstance
theorem totallySeparatedSpace : TotallySeparatedSpace (SpaceTS h) := inferInstance
theorem scatteredSpace : ScatteredSpace (SpaceTS h) := inferInstance

theorem countablyMetacompactSpace : CountablyMetacompactSpace (SpaceTS h) :=
  inferInstance

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace (SpaceTS h) :=
  not_zeroDimensionalSpace_collapseOne (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (not_clopen_sep_zero_one (diamondData h))

theorem not_discreteTopology : ¬ DiscreteTopology (SpaceTS h) := fun _ ↦
  not_zeroDimensionalSpace h inferInstance

theorem not_metrizableSpace : ¬ MetrizableSpace (SpaceTS h) := fun _ ↦
  not_zeroDimensionalSpace h zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

theorem not_isCompletelyMetrizableSpace : ¬ IsCompletelyMetrizableSpace (SpaceTS h) := fun _ ↦
  not_metrizableSpace h inferInstance

theorem not_preconnectedSpace : ¬ PreconnectedSpace (SpaceTS h) := fun hpc ↦
  not_subsingleton (SpaceTS h)
    ⟨fun x y ↦ hpc.isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace (SpaceTS h) := fun _ ↦
  not_pathPreconnectedSpace h inferInstance

theorem not_biconnectedSpace : ¬ BiconnectedSpace (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h BiconnectedSpace.toPreconnectedSpace

theorem not_hasDispersionPoint : ¬ HasDispersionPoint (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h HasDispersionPoint.toPreconnectedSpace

theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace (SpaceTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace (SpaceTS h) := fun _ ↦ by
  have : DiscreteTopology (SpaceTS h) :=
    discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
      have hc : connectedComponent x = {x} :=
        (isPreconnected_connectedComponent.subsingleton).eq_singleton_of_mem
          mem_connectedComponent
      exact hc ▸ isOpen_connectedComponent
  exact not_discreteTopology h this

theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace (SpaceTS h) := fun _ ↦
  not_locallyConnectedSpace h inferInstance

theorem not_locallyInjectivelyPathConnectedSpace : ¬ LocallyInjectivelyPathConnectedSpace
    (SpaceTS h) := fun _ ↦
  not_locallyPathConnectedSpace h inferInstance

end SpaceTS

/-! ### Space 2: Not totally separated, perfectly normal, scattered, not zero-dimensional -/

/-- The quotient of `BaseSpace h` obtained by collapsing both endpoint fibres `0` and `1` to
distinct points. -/
abbrev SpaceNotTS (h : Diamond) : Type :=
  CollapseTwo (BaseSpace h) (zeroFibre h) (oneFibre h)

namespace SpaceNotTS

variable (h : Diamond)

instance instNonempty : Nonempty (SpaceNotTS h) := ⟨.ptA⟩

instance instNontrivial : Nontrivial (SpaceNotTS h) :=
  ⟨⟨.ptA, .ptB, by intro heq; cases heq⟩⟩

instance instT2Space : T2Space (SpaceNotTS h) :=
  t2Space_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (SpaceNotTS h) :=
  perfectlyNormalSpace_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)

instance instScatteredSpace : ScatteredSpace (SpaceNotTS h) :=
  scatteredSpace_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)

theorem t0Space : T0Space (SpaceNotTS h) := inferInstance
theorem t1Space : T1Space (SpaceNotTS h) := inferInstance
theorem t2Space : T2Space (SpaceNotTS h) := inferInstance
theorem t25Space : T25Space (SpaceNotTS h) := inferInstance
theorem functionallyHausdorffSpace : FunctionallyHausdorffSpace (SpaceNotTS h) := inferInstance
theorem regularSpace : RegularSpace (SpaceNotTS h) := inferInstance
theorem completelyRegularSpace : CompletelyRegularSpace (SpaceNotTS h) := inferInstance
theorem normalSpace : NormalSpace (SpaceNotTS h) := inferInstance
theorem completelyNormalSpace : CompletelyNormalSpace (SpaceNotTS h) := inferInstance
theorem perfectlyNormalSpace : PerfectlyNormalSpace (SpaceNotTS h) := inferInstance
theorem totallyDisconnectedSpace : TotallyDisconnectedSpace (SpaceNotTS h) := inferInstance
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace (SpaceNotTS h) := inferInstance
theorem scatteredSpace : ScatteredSpace (SpaceNotTS h) := inferInstance
theorem countablyMetacompactSpace : CountablyMetacompactSpace (SpaceNotTS h) := inferInstance

theorem not_totallySeparatedSpace : ¬ TotallySeparatedSpace (SpaceNotTS h) :=
  not_totallySeparatedSpace_collapseTwo (disjoint_zeroFibre_oneFibre h)
    (not_clopen_sep_zero_one (diamondData h))

theorem not_zeroDimensionalSpace : ¬ ZeroDimensionalSpace (SpaceNotTS h) :=
  not_zeroDimensionalSpace_collapseTwo (isClosed_zeroFibre h) (isClosed_oneFibre h)
    (disjoint_zeroFibre_oneFibre h) (nonempty_zeroFibre h) (nonempty_oneFibre h)
    (not_clopen_sep_zero_one (diamondData h))

theorem not_discreteTopology : ¬ DiscreteTopology (SpaceNotTS h) := fun _ ↦
  not_zeroDimensionalSpace h inferInstance

theorem not_metrizableSpace : ¬ MetrizableSpace (SpaceNotTS h) := fun _ ↦
  not_zeroDimensionalSpace h zeroDimensionalSpace_of_scatteredSpace_of_metrizableSpace

theorem not_isCompletelyMetrizableSpace : ¬ IsCompletelyMetrizableSpace (SpaceNotTS h) := fun _ ↦
  not_metrizableSpace h inferInstance

theorem not_preconnectedSpace : ¬ PreconnectedSpace (SpaceNotTS h) := fun hpc ↦
  not_subsingleton (SpaceNotTS h)
    ⟨fun x y ↦ hpc.isPreconnected_univ.subsingleton (mem_univ x) (mem_univ y)⟩

theorem not_pathPreconnectedSpace : ¬ PathPreconnectedSpace (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_injectivelyPathConnectedSpace : ¬ InjectivelyPathConnectedSpace (SpaceNotTS h)
    := fun _ ↦
  not_pathPreconnectedSpace h inferInstance

theorem not_biconnectedSpace : ¬ BiconnectedSpace (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h BiconnectedSpace.toPreconnectedSpace

theorem not_hasDispersionPoint : ¬ HasDispersionPoint (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h HasDispersionPoint.toPreconnectedSpace

theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace (SpaceNotTS h) := fun _ ↦
  not_preconnectedSpace h inferInstance

theorem not_locallyConnectedSpace : ¬ LocallyConnectedSpace (SpaceNotTS h) := fun _ ↦ by
  have : DiscreteTopology (SpaceNotTS h) :=
    discreteTopology_iff_isOpen_singleton.2 fun x ↦ by
      have hc : connectedComponent x = {x} :=
        (isPreconnected_connectedComponent.subsingleton).eq_singleton_of_mem
          mem_connectedComponent
      exact hc ▸ isOpen_connectedComponent
  exact not_discreteTopology h this

theorem not_locallyPathConnectedSpace : ¬ LocallyPathConnectedSpace (SpaceNotTS h) := fun _ ↦
  not_locallyConnectedSpace h inferInstance

theorem not_locallyInjectivelyPathConnectedSpace : ¬ LocallyInjectivelyPathConnectedSpace
    (SpaceNotTS h) := fun _ ↦
  not_locallyPathConnectedSpace h inferInstance

end SpaceNotTS

/-! ### Explicit refutation of Conjectures 3a and 3b under `Diamond` -/

/-- Under `Diamond`, there exists a perfectly normal, Hausdorff, scattered space that is not
zero-dimensional (refuting Conjecture 3a and Conjecture 3b). -/
theorem exists_perfectlyNormal_t2_scattered_not_zeroDimensional (h : Diamond) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      PerfectlyNormalSpace X ∧ T2Space X ∧ ScatteredSpace X ∧ ¬ ZeroDimensionalSpace X :=
  ⟨SpaceTS h, inferInstance, inferInstance, inferInstance, inferInstance,
    SpaceTS.not_zeroDimensionalSpace h⟩

end TopologyByExample.Conj3ScatteredNormalZD

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.FiniteRealIntervalSums
section _Consolidated_005

/-!
# Finite interval sums in the closure–complement example

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.FiniteRealIntervalSums
open SeparatedRealSubsets ClosureComplementSubsets

/-- Two ordered open intervals, even with touching omitted endpoints, form two real lines. -/
def twoOpen (a b c d : ℝ) (hab : a < b) (hbc : b ≤ c) (hcd : c < d) :
    (Ioo a b ∪ Ioo c d : Set ℝ) ≃ₜ ℝ ⊕ ℝ :=
  (cutHomeomorph (Ioo a b) (Ioo c d) ((b + c) / 2)
    (by intro x hx; change x < (b + c) / 2; linarith [hx.2])
    (by intro x hx; change (b + c) / 2 < x; linarith [hx.1])).trans
    ((intervalReal a b hab).sumCongr (intervalReal c d hcd))

/-- Three ordered open intervals form three real lines. -/
def threeOpen (a b c d e f : ℝ) (hab : a < b) (hbc : b ≤ c) (hcd : c < d)
    (hde : d ≤ e) (hef : e < f) :
    ((Ioo a b ∪ Ioo c d) ∪ Ioo e f : Set ℝ) ≃ₜ (ℝ ⊕ ℝ) ⊕ ℝ :=
  (cutHomeomorph (Ioo a b ∪ Ioo c d) (Ioo e f) ((d + e) / 2)
    (by
      rintro x (hx | hx) <;> change x < (d + e) / 2 <;> linarith [hx.2])
    (by intro x hx; change (d + e) / 2 < x; linarith [hx.1])).trans
    ((twoOpen a b c d hab hbc hcd).sumCongr (intervalReal e f hef))

/-- Two separated nondegenerate closed intervals form two unit intervals. -/
def twoClosed (a b c d : ℝ) (hab : a < b) (hbc : b < c) (hcd : c < d) :
    (Icc a b ∪ Icc c d : Set ℝ) ≃ₜ unitInterval ⊕ unitInterval :=
  (cutHomeomorph (Icc a b) (Icc c d) ((b + c) / 2)
    (by intro x hx; change x < (b + c) / 2; linarith [hx.2])
    (by intro x hx; change (b + c) / 2 < x; linarith [hx.1])).trans
    ((iccHomeoI a b hab).sumCongr (iccHomeoI c d hcd))

/-- Three separated nondegenerate closed intervals form three unit intervals. -/
def threeClosed (a b c d e f : ℝ) (hab : a < b) (hbc : b < c) (hcd : c < d)
    (hde : d < e) (hef : e < f) :
    ((Icc a b ∪ Icc c d) ∪ Icc e f : Set ℝ) ≃ₜ
      (unitInterval ⊕ unitInterval) ⊕ unitInterval :=
  (cutHomeomorph (Icc a b ∪ Icc c d) (Icc e f) ((d + e) / 2)
    (by
      rintro x (hx | hx) <;> change x < (d + e) / 2 <;> linarith [hx.2])
    (by intro x hx; change (d + e) / 2 < x; linarith [hx.1])).trans
    ((twoClosed a b c d hab hbc hcd).sumCongr (iccHomeoI e f hef))

/-- The interior of the original subset is three real lines. -/
def interiorHomeomorph : interior original ≃ₜ (ℝ ⊕ ℝ) ⊕ ℝ :=
  (Homeomorph.setCongr interior_original).trans
    (threeOpen 2 3 3 4 5 6 (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num))

/-- The interior of the closure is also three real lines. -/
def interiorClosureHomeomorph : interior (closure original) ≃ₜ (ℝ ⊕ ℝ) ⊕ ℝ :=
  (Homeomorph.setCongr interior_closure_original).trans
    (threeOpen 2 4 5 6 7 8 (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num))

/-- Closing the interior gives two closed intervals. -/
def closureInteriorHomeomorph : closure (interior original) ≃ₜ unitInterval ⊕ unitInterval :=
  (Homeomorph.setCongr closure_interior_original).trans
    (twoClosed 2 4 5 6 (by norm_num) (by norm_num) (by norm_num))

/-- Closing the interior of the closure gives three closed intervals. -/
def closureInteriorClosureHomeomorph : closure (interior (closure original)) ≃ₜ
    (unitInterval ⊕ unitInterval) ⊕ unitInterval :=
  (Homeomorph.setCongr closure_interior_closure_original).trans
    (threeClosed 2 4 5 6 7 8 (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num))

/-- The interior of the closed interior is the existing two-real-line type. -/
def interiorClosureInteriorHomeomorph : interior (closure (interior original)) ≃ₜ ℝ ⊕ ℝ :=
  (Homeomorph.setCongr interior_closure_interior_original).trans
    (twoOpen 2 4 5 6 (by norm_num) (by norm_num) (by norm_num))

end TopologyByExample.FiniteRealIntervalSums

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.FourteenRealSubsets
section _Consolidated_006

/-!
# Fourteen distinct closure–complement sets in the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.FourteenRealSubsets
open ClosureComplementSubsets ClosureComplementWords ReciprocalSubsets

/-- Zero is missing from the original subset. -/
theorem zero_not_mem_original : (0 : ℝ) ∉ original := by
  rintro (((⟨n, hn⟩ | hp) | hq) | ((h23 | h34) | h56))
  · have h : 0 < reciprocal n := by unfold reciprocal; positivity
    rw [hn] at h
    exact lt_irrefl _ h
  · norm_num at hp
  · have h := hq.2.1; norm_num at h
  · have h := h23.1; norm_num at h
  · have h := h34.1; norm_num at h
  · have h := h56.1; norm_num at h

/-- Two is missing from the original subset. -/
theorem two_not_mem_original : (2 : ℝ) ∉ original := by
  rintro (((⟨n, hn⟩ | hp) | hq) | ((h23 | h34) | h56))
  · have h := reciprocal_le_one n
    rw [hn] at h
    norm_num at h
  · norm_num at hp
  · have h := hq.2.1; norm_num at h
  · exact lt_irrefl _ h23.1
  · have h := h34.1; norm_num at h
  · have h := h56.1; norm_num at h

/-- The included rational left endpoint is a useful distinguishing point. -/
theorem seven_mem_original : (7 : ℝ) ∈ original :=
  Or.inl (Or.inr ⟨⟨7, by norm_num⟩, by norm_num, by norm_num⟩)

/-- An interior rational point distinguishes the final two open words. -/
theorem sevenHalf_mem_original : (15 / 2 : ℝ) ∈ original :=
  Or.inl (Or.inr ⟨⟨15 / 2, by norm_num⟩, by norm_num, by norm_num⟩)

/-- Five points separate the seven positive words. -/
def witness : Fin 5 → ℝ
  | 0 => 0 | 1 => 2 | 2 => 3 | 3 => 7 | 4 => 15 / 2

/-- Their membership patterns. -/
def pattern (i : Fin 7) (j : Fin 5) : Bool :=
  match i with
  | 0 => j == 3 || j == 4
  | 1 => true
  | 2 => false
  | 3 => j == 1 || j == 2
  | 4 => j == 2 || j == 4
  | 5 => j != 0
  | 6 => j == 2

/-- The finite patterns are all different. -/
theorem pattern_injective : Function.Injective pattern := by decide

/-- Membership in the original set at the five test points. -/
theorem original_witness (j : Fin 5) : witness j ∈ original ↔ pattern 0 j = true := by
  fin_cases j <;> simp [witness, pattern, zero_not_mem_original, two_not_mem_original,
    three_not_mem_original, seven_mem_original, sevenHalf_mem_original]

/-- The patterns are the actual memberships in the positive words. -/
theorem positive_witness (i : Fin 7) (j : Fin 5) :
    witness j ∈ positive original i ↔ pattern i j = true := by
  fin_cases i
  · exact original_witness j
  · fin_cases j <;> norm_num [positive, closure_original, witness, pattern,
      FortSpaces.harmonicSet]
  · fin_cases j <;> norm_num [positive, interior_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, closure_interior_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, interior_closure_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, closure_interior_closure_original, witness, pattern]
  · fin_cases j <;> norm_num [positive, interior_closure_interior_original, witness, pattern]

/-- All seven positive words are distinct. -/
theorem positive_injective : Function.Injective (positive original) := by
  intro i j h
  apply pattern_injective
  funext k
  apply Bool.eq_iff_iff.mpr
  rw [← positive_witness, ← positive_witness, h]

/-- The original subset contains only nonnegative points. -/
theorem original_nonneg : original ⊆ Ici (0 : ℝ) := by
  rintro x (((⟨n, rfl⟩ | hp) | hq) | ((h23 | h34) | h56))
  · change 0 ≤ reciprocal n
    unfold reciprocal
    positivity
  · have hx : x = 9 / 2 := hp
    rw [hx]
    norm_num
  · have h := hq.2.1
    change 0 ≤ x
    linarith
  · have h := h23.1
    change 0 ≤ x
    linarith
  · have h := h34.1
    change 0 ≤ x
    linarith
  · have h := h56.1
    change 0 ≤ x
    linarith

/-- All seven positive words contain only nonnegative points. -/
theorem positive_nonneg (i : Fin 7) : positive original i ⊆ Ici (0 : ℝ) := by
  have hc := closure_minimal original_nonneg isClosed_Ici
  have hi := interior_subset.trans original_nonneg
  have hci := closure_minimal hi isClosed_Ici
  have hic := interior_subset.trans hc
  fin_cases i
  · exact original_nonneg
  · exact hc
  · exact hi
  · exact hci
  · exact hic
  · exact closure_minimal hic isClosed_Ici
  · exact interior_subset.trans hci

/-- The negative test point is absent from every positive word. -/
theorem negative_not_mem_positive (i : Fin 7) : (-1 : ℝ) ∉ positive original i := by
  intro h
  have hn : (0 : ℝ) ≤ -1 := positive_nonneg i h
  norm_num at hn

/-- All fourteen closure–complement words are distinct. -/
theorem word_injective : Function.Injective (word original) := by
  rintro ⟨i, b⟩ ⟨j, c⟩ h
  cases b <;> cases c <;> simp only [word, Bool.false_eq_true, ↓reduceIte] at h
  · exact Prod.ext (positive_injective h) rfl
  · have hn : (-1 : ℝ) ∈ positive original i := by
      rw [h]
      exact negative_not_mem_positive j
    exact (negative_not_mem_positive i hn).elim
  · have hn : (-1 : ℝ) ∈ positive original j := by
      rw [← h]
      exact negative_not_mem_positive i
    exact (negative_not_mem_positive j hn).elim
  · exact Prod.ext (positive_injective (compl_inj_iff.mp h)) rfl

/-- The exact number of sets obtained by closure and complement is fourteen. -/
theorem card_reachable : Nat.card {B : Set ℝ // Reachable original B} = 14 := by
  have he : {B : Set ℝ | Reachable original B} = range (word original) := by
    ext B
    exact reachable_iff original B
  change Nat.card ↥{B : Set ℝ | Reachable original B} = 14
  rw [he, ← Nat.card_congr (Equiv.ofInjective (word original) word_injective)]
  norm_num

end TopologyByExample.FourteenRealSubsets

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.KInterval
section _Consolidated_007

/-!
# The K-topology on a closed interval

The closed interval `[-2, 2]` with the subspace topology of the K-topology on `ℝ` is Hausdorff,
second countable and submetrizable, but not regular. It is pseudocompact: a function continuous for
the K-topology is continuous for the usual topology of `[-2, 2]` (at `0` the values on `K` are
limits of values off `K`), so it is bounded.

The arguments are standard; nothing here is claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.KTopology

namespace TopologyByExample

/-- The closed interval `[-2, 2]` with the K-topology. -/
abbrev KInterval : Type := ↥(toReal ⁻¹' Icc (-2 : ℝ) 2 : Set TopologyByExample.KTopology)

namespace KInterval

theorem t2Space : T2Space KInterval := inferInstance

theorem secondCountableTopology : SecondCountableTopology KInterval := inferInstance

/-- The real coordinate of a point. -/
def coord (x : KInterval) : ℝ := toReal x.val

theorem continuous_coord : Continuous coord := continuous_toReal.comp continuous_subtypeVal

theorem coord_injective : Function.Injective coord := fun _ _ h ↦
  Subtype.ext (toReal.injective h)

theorem submetrizableSpace : SubmetrizableSpace KInterval :=
  ⟨⟨induced coord inferInstance, continuous_iff_le_induced.1 continuous_coord,
    @IsEmbedding.metrizableSpace KInterval ℝ (induced coord inferInstance) _ _ coord
      (@IsEmbedding.mk KInterval ℝ (induced coord inferInstance) _ coord
        (@IsInducing.induced KInterval ℝ _ coord) coord_injective)⟩⟩

/-- The point with real coordinate `y`. -/
def mk (y : Icc (-2 : ℝ) 2) : KInterval := ⟨toReal.symm y, by simp⟩

theorem nhds_eq (x : KInterval) : 𝓝 x = comap Subtype.val (𝓝 x.val) := nhds_induced _ x

theorem not_regularSpace : ¬ RegularSpace KInterval := by
  intro hreg
  have h0mem : toReal (toReal.symm (0 : ℝ)) ∈ Icc (-2 : ℝ) 2 := by simp
  let z0 : KInterval := ⟨toReal.symm 0, h0mem⟩
  let C : Set KInterval := Subtype.val ⁻¹' (toReal ⁻¹' kSet)
  have hC : IsClosed C := isClosed_kSet.preimage continuous_subtypeVal
  have hz0 : z0 ∉ C := fun h ↦ toReal_symm_zero_notMem h
  have hdisj : Disjoint (𝓝ˢ C) (𝓝 z0) := disjoint_nhdsSet_nhds.2 (by rwa [hC.closure_eq])
  rw [Filter.disjoint_iff] at hdisj
  obtain ⟨W, hW, V, hV, hWV⟩ := hdisj
  rw [nhds_eq] at hV
  obtain ⟨V', hV', hVV'⟩ := mem_comap.1 hV
  obtain ⟨ε, hε, hεV⟩ := (nhds_basis_of_notMem toReal_symm_zero_notMem).mem_iff.1 hV'
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hε one_pos)
  rw [one_div] at hn
  have hpos : (0 : ℝ) < ((n : ℝ) + 1)⁻¹ := inv_pos.2 n.cast_add_one_pos
  have hle1 : ((n : ℝ) + 1)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [n.cast_nonneg (α := ℝ)])
  have hxmem : toReal (toReal.symm ((n : ℝ) + 1)⁻¹) ∈ Icc (-2 : ℝ) 2 := by
    simp only [Equiv.apply_symm_apply, mem_Icc]
    constructor <;> linarith
  let zk : KInterval := ⟨toReal.symm ((n : ℝ) + 1)⁻¹, hxmem⟩
  have hx : toReal zk.val ∈ kSet := by simpa [zk] using inv_natCast_add_one_mem_kSet n
  have hWk : W ∈ 𝓝 zk := mem_nhdsSet_iff_forall.1 hW zk hx
  rw [nhds_eq] at hWk
  obtain ⟨W', hW', hWW'⟩ := mem_comap.1 hWk
  obtain ⟨δ, hδ, hδW⟩ := (nhds_basis_of_mem hx).mem_iff.1 hW'
  have hεn : ((n : ℝ) + 1)⁻¹ < ε := hn.trans_le (min_le_left _ _)
  have hm1 := min_le_right ε 1
  have hmε := min_le_left ε 1
  obtain ⟨z, ⟨hzδ, hzε⟩, hzK⟩ := (Set.Countable.dense_compl ℝ countable_kSet).inter_open_nonempty
    (Ioo (((n : ℝ) + 1)⁻¹ - δ) (((n : ℝ) + 1)⁻¹ + δ) ∩ Ioo (0 - min ε 1) (0 + min ε 1))
    (isOpen_Ioo.inter isOpen_Ioo)
    ⟨((n : ℝ) + 1)⁻¹, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  have hzI : toReal (toReal.symm z) ∈ Icc (-2 : ℝ) 2 := by
    simp only [Equiv.apply_symm_apply, mem_Icc]
    constructor <;> linarith [hzε.1, hzε.2]
  let w : KInterval := ⟨toReal.symm z, hzI⟩
  refine Set.disjoint_left.1 hWV (show w ∈ W from hWW' (hδW ?_)) (hVV' (hεV ?_))
  · simp only [w, zk, mem_preimage, Equiv.apply_symm_apply] at hzδ ⊢
    exact hzδ
  · simp only [w, mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff, mem_Ioo]
    exact ⟨⟨by simp; linarith [hzε.1], by simp; linarith [hzε.2]⟩, hzK⟩

/-- The function on the usual interval `[-2, 2]` induced by a function on `KInterval`. -/
def lift (f : C(KInterval, ℝ)) (y : Icc (-2 : ℝ) 2) : ℝ := f (mk y)

theorem continuousAt_mk {y : Icc (-2 : ℝ) 2} (hy : (y : ℝ) ≠ 0) : ContinuousAt mk y := by
  have h1 : ContinuousAt (fun y : Icc (-2 : ℝ) 2 ↦ toReal.symm (y : ℝ)) y :=
    (continuousAt_toReal_symm hy).comp continuous_subtypeVal.continuousAt
  exact tendsto_subtype_rng.2 h1

theorem continuousAt_lift_of_ne (f : C(KInterval, ℝ)) {y : Icc (-2 : ℝ) 2}
    (hy : (y : ℝ) ≠ 0) : ContinuousAt (lift f) y :=
  f.continuous.continuousAt.comp (continuousAt_mk hy)

theorem continuousAt_lift_zero (f : C(KInterval, ℝ)) :
    ContinuousAt (lift f) ⟨0, by norm_num, by norm_num⟩ := by
  set y0 : Icc (-2 : ℝ) 2 := ⟨0, by norm_num, by norm_num⟩
  rw [Metric.continuousAt_iff]
  intro ε hε
  -- continuity of `f` at the origin, off `K`
  have h0 : toReal (mk y0).val ∉ kSet := by simpa [mk, y0] using zero_notMem_kSet
  have hf0 : Tendsto f (comap Subtype.val (𝓝 (mk y0).val)) (𝓝 (f (mk y0))) := by
    rw [← nhds_eq]
    exact f.continuous.continuousAt
  obtain ⟨δ, hδ, hδf⟩ := (((nhds_basis_of_notMem h0).comap Subtype.val).tendsto_iff
    Metric.nhds_basis_ball).1 hf0 (ε / 2) (half_pos hε)
  simp only [mk, y0, Equiv.apply_symm_apply] at hδf
  refine ⟨δ, hδ, fun {y} hy ↦ ?_⟩
  have hyδ : |(y : ℝ)| < δ := by
    simpa [Subtype.dist_eq, y0, Real.dist_eq] using hy
  have off : ∀ z : Icc (-2 : ℝ) 2, |(z : ℝ)| < δ → (z : ℝ) ∉ kSet →
      dist (lift f z) (lift f y0) < ε / 2 := by
    intro z hz hzK
    have := @hδf (mk z) (by
      simp only [mk, mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff, mem_Ioo]
      exact ⟨⟨by linarith [neg_abs_le (z : ℝ)], by linarith [le_abs_self (z : ℝ)]⟩, hzK⟩)
    simp only [lift]
    exact this
  by_cases hyK : (y : ℝ) ∈ kSet
  · -- approximate `y ∈ K` by points off `K`
    have hy0 : (y : ℝ) ≠ 0 := fun h ↦ zero_notMem_kSet (h ▸ hyK)
    have hc := continuousAt_lift_of_ne f hy0
    rw [Metric.continuousAt_iff] at hc
    obtain ⟨η, hη, hηf⟩ := hc (ε / 2) (half_pos hε)
    have hyI : (y : ℝ) ∈ Ioo (-2 : ℝ) 2 := by
      obtain ⟨k, hk⟩ := hyK
      rw [← hk]
      have : (0 : ℝ) < ((k : ℝ) + 1)⁻¹ := inv_pos.2 k.cast_add_one_pos
      have : ((k : ℝ) + 1)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [k.cast_nonneg (α := ℝ)])
      constructor <;> linarith
    set r := min η (min (δ - |(y : ℝ)|) (min ((y : ℝ) + 2) (2 - (y : ℝ)))) with hr
    have hrpos : 0 < r := lt_min hη (lt_min (by linarith) (lt_min (by linarith [hyI.1])
      (by linarith [hyI.2])))
    obtain ⟨z, hzr, hzK⟩ := (Set.Countable.dense_compl ℝ countable_kSet).inter_open_nonempty
      (Ioo ((y : ℝ) - r) ((y : ℝ) + r)) isOpen_Ioo ⟨y, by linarith, by linarith⟩
    have hr1 := min_le_left η (min (δ - |(y : ℝ)|) (min ((y : ℝ) + 2) (2 - (y : ℝ))))
    have hr2 : r ≤ δ - |(y : ℝ)| := (min_le_right _ _).trans (min_le_left _ _)
    have hr3 : r ≤ (y : ℝ) + 2 :=
      (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
    have hr4 : r ≤ 2 - (y : ℝ) :=
      (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
    let zz : Icc (-2 : ℝ) 2 := ⟨z, by linarith [hzr.1], by linarith [hzr.2]⟩
    have hzy : dist zz y < η := by
      rw [Subtype.dist_eq, Real.dist_eq, abs_lt]
      exact ⟨by simp [zz]; linarith [hzr.1], by simp [zz]; linarith [hzr.2]⟩
    have hzδ : |(zz : ℝ)| < δ := by
      have : |(zz : ℝ)| ≤ |(y : ℝ)| + |(zz : ℝ) - y| := by
        have := abs_add_le ((y : ℝ)) ((zz : ℝ) - y)
        simpa using this
      have : |(zz : ℝ) - y| < r := by
        rw [abs_lt]; exact ⟨by simp [zz]; linarith [hzr.1], by simp [zz]; linarith [hzr.2]⟩
      linarith
    have e1 := hηf hzy
    have e2 := off zz hzδ hzK
    calc dist (lift f y) (lift f y0) ≤ dist (lift f y) (lift f zz) + dist (lift f zz) (lift f y0) :=
          dist_triangle _ _ _
      _ < ε / 2 + ε / 2 := by rw [dist_comm] at e1; exact add_lt_add e1 e2
      _ = ε := add_halves ε
  · exact (off y hyδ hyK).trans (half_lt_self hε)

theorem continuous_lift (f : C(KInterval, ℝ)) : Continuous (lift f) := by
  rw [continuous_iff_continuousAt]
  intro y
  by_cases hy : (y : ℝ) = 0
  · have : y = ⟨0, by norm_num, by norm_num⟩ := Subtype.ext hy
    rw [this]
    exact continuousAt_lift_zero f
  · exact continuousAt_lift_of_ne f hy

theorem surjective_mk : Function.Surjective mk := by
  intro x
  refine ⟨⟨toReal x.val, x.property⟩, ?_⟩
  apply Subtype.ext
  simp [mk]

theorem pseudocompactSpace : PseudocompactSpace KInterval := by
  refine ⟨fun f ↦ ?_⟩
  have hc := isCompact_range (continuous_lift f)
  have hr : range f = range (lift f) := by
    ext t
    constructor
    · rintro ⟨x, rfl⟩
      obtain ⟨y, rfl⟩ := surjective_mk x
      exact ⟨y, rfl⟩
    · rintro ⟨y, rfl⟩
      exact ⟨mk y, rfl⟩
  rw [hr]
  exact ⟨hc.bddAbove, hc.bddBelow⟩

/-- Every continuous self-map has a fixed point: in the real coordinate it is a continuous
self-map of the usual interval `[-2, 2]`. -/
theorem fixedPointProperty : FixedPointProperty KInterval := by
  refine ⟨fun f hf ↦ ?_⟩
  have : Nonempty (Icc (-2 : ℝ) 2) := ⟨⟨0, by norm_num, by norm_num⟩⟩
  have : PreconnectedSpace (Icc (-2 : ℝ) 2) := Subtype.preconnectedSpace isPreconnected_Icc
  have hI : FixedPointProperty (Icc (-2 : ℝ) 2) := fixedPoint_of_order
  let c : C(KInterval, ℝ) := ⟨fun x ↦ coord (f x), continuous_coord.comp hf⟩
  let F : Icc (-2 : ℝ) 2 → Icc (-2 : ℝ) 2 := fun y ↦ ⟨coord (f (mk y)), (f (mk y)).property⟩
  have hF : Continuous F := (continuous_lift c).subtype_mk _
  obtain ⟨y, hy⟩ := hI.out F hF
  refine ⟨mk y, coord_injective ?_⟩
  have h1 : coord (f (mk y)) = y := congrArg Subtype.val hy
  rw [h1]
  simp [coord, mk]

end KInterval

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.ScatteredDoubleInterval
section _Consolidated_008

/-!
# The scattered double of the unit interval

This file defines the generic construction `TopologyByExample.ScatteredDouble Y` on `Y × Bool`
and instantiates it at the unit interval as `TopologyByExample.ScatteredDoubleInterval`.

A subset `U` of `ScatteredDouble Y` is open iff whenever `(y, true) ∈ U`, there is an open
neighbourhood `V ⊆ Y` of `y` such that `V × {false} ⊆ U`. Every lower point `(y, false)` is
isolated and the upper layer `Y × {true}` is closed and discrete, so `ScatteredDouble Y` is
always scattered. Whenever `Y` is connected, `ScatteredDouble Y` is connected.

For `Y = [0, 1]`, the horizontal projection gives a non-constant continuous real-valued function,
the rational and irrational subsets of the upper layer are disjoint closed sets with no disjoint
open neighbourhoods (so the space is not normal), disjoint vertical specialization pairs rule out
biconnectedness, and a decreasing sequence of dense closed subsets of the upper layer with empty
intersection rules out countable metacompactness via Baire category on `[0, 1]`.

## Main statements

* `TopologyByExample.ScatteredDouble`: the scattered double of a topological space `Y`.
* `TopologyByExample.ScatteredDoubleInterval`: `ScatteredDouble unitInterval`.
* `TopologyByExample.ScatteredDoubleInterval.scatteredSpace`
* `TopologyByExample.ScatteredDoubleInterval.preconnectedSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_normalSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_stronglyConnectedSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_biconnectedSpace`
* `TopologyByExample.ScatteredDoubleInterval.not_countablyMetacompactSpace`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample

/-! ### Generic `ScatteredDouble` construction -/

/-- The scattered double of a space `Y`: two copies of `Y`, where the lower copy (`upper = false`)
consists of isolated points and open neighbourhoods of `(y, true)` contain `V × {false}` for some
open neighbourhood `V` of `y` in `Y`. -/
@[ext]
structure ScatteredDouble (Y : Type*) : Type _ where
  /-- The base coordinate in `Y`. -/
  coord : Y
  /-- `false` for the open discrete lower layer, `true` for the closed discrete upper layer. -/
  upper : Bool

namespace ScatteredDouble

variable {Y : Type*} [TopologicalSpace Y]

/-- Topology on `ScatteredDouble Y`: a set `U` is open iff every upper point `(y, true) ∈ U` has
an open neighbourhood `V ⊆ Y` of `y` whose lower copy lies inside `U`. -/
instance instTopologicalSpace : TopologicalSpace (ScatteredDouble Y) where
  IsOpen U :=
    ∀ y : Y, ⟨y, true⟩ ∈ U → ∃ V : Set Y, IsOpen V ∧ y ∈ V ∧ ∀ z ∈ V, ⟨z, false⟩ ∈ U
  isOpen_univ := fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _⟩
  isOpen_inter := fun U₁ U₂ h₁ h₂ y hy ↦ by
    obtain ⟨V₁, hV₁, hy₁, hsub₁⟩ := h₁ y hy.1
    obtain ⟨V₂, hV₂, hy₂, hsub₂⟩ := h₂ y hy.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hy₁, hy₂⟩, fun z hz ↦ ⟨hsub₁ z hz.1, hsub₂ z hz.2⟩⟩
  isOpen_sUnion := fun S hS y ⟨U, hUS, hyU⟩ ↦ by
    obtain ⟨V, hV, hyV, hsub⟩ := hS U hUS y hyU
    exact ⟨V, hV, hyV, fun z hz ↦ ⟨U, hUS, hsub z hz⟩⟩

instance instNonempty [Nonempty Y] : Nonempty (ScatteredDouble Y) :=
  ⟨⟨Classical.arbitrary Y, false⟩⟩

instance instNontrivial [Nonempty Y] : Nontrivial (ScatteredDouble Y) :=
  ⟨⟨⟨Classical.arbitrary Y, false⟩, ⟨Classical.arbitrary Y, true⟩, fun h ↦ by
    have hbool := congrArg ScatteredDouble.upper h
    exact Bool.false_ne_true hbool⟩⟩

/-- Projection to the base space `Y` is continuous. -/
theorem continuous_coord : Continuous (ScatteredDouble.coord (Y := Y)) := by
  rw [continuous_def]
  intro W hW y hy
  exact ⟨W, hW, hy, fun _ hz ↦ hz⟩

/-- Every subset of the upper layer is closed in `ScatteredDouble Y`. -/
theorem isClosed_upper (A : Set Y) :
    IsClosed {p : ScatteredDouble Y | p.upper = true ∧ p.coord ∈ A} := by
  rw [← isOpen_compl_iff]
  intro y _
  exact ⟨univ, isOpen_univ, mem_univ y, fun z _ hz ↦ Bool.false_ne_true hz.1⟩

/-- Every lower point `(y, false)` specializes to the corresponding upper point `(y, true)`. -/
theorem specializes_false_true (y : Y) :
    (⟨y, false⟩ : ScatteredDouble Y) ⤳ ⟨y, true⟩ := by
  rw [specializes_iff_forall_open]
  intro U hU hyU
  obtain ⟨V, -, hyV, hsub⟩ := hU y hyU
  exact hsub y hyV

/-- `ScatteredDouble Y` is scattered for every topological space `Y`: lower points are open
singletons, and upper points are isolated within the upper layer. -/
theorem scatteredSpace : ScatteredSpace (ScatteredDouble Y) := by
  rw [scatteredSpace_iff_exists_isolated]
  intro S hS
  by_cases hlow : ∃ y : Y, ⟨y, false⟩ ∈ S
  · obtain ⟨y, hyS⟩ := hlow
    have hopen : IsOpen ({⟨y, false⟩} : Set (ScatteredDouble Y)) := fun z hz ↦ by
      have hbool := congrArg ScatteredDouble.upper (mem_singleton_iff.mp hz)
      exact (Bool.false_ne_true hbool.symm).elim
    refine ⟨⟨y, false⟩, hyS, {⟨y, false⟩}, hopen.mem_nhds rfl, ?_⟩
    rintro p ⟨hp, -⟩
    exact hp
  · push Not at hlow
    obtain ⟨p, hpS⟩ := hS
    cases hb : p.upper with
    | false => exact (hlow p.coord (by rwa [← hb])).elim
    | true =>
      let U : Set (ScatteredDouble Y) := {p} ∪ {q | q.upper = false}
      have hopen : IsOpen U := fun z _ ↦
        ⟨univ, isOpen_univ, mem_univ z, fun w _ ↦ Or.inr rfl⟩
      refine ⟨p, hpS, U, hopen.mem_nhds (Or.inl rfl), ?_⟩
      rintro q ⟨hqU, hqS⟩
      rcases hqU with hq | hqfalse
      · exact hq
      · exact (hlow q.coord (by rwa [← hqfalse])).elim

/-- If `Y` is connected, then `ScatteredDouble Y` is connected. -/
theorem preconnectedSpace [PreconnectedSpace Y] : PreconnectedSpace (ScatteredDouble Y) := by
  rw [preconnectedSpace_iff_univ]
  rintro U V hU hV hcov ⟨⟨py, pb⟩, -, hpU⟩ ⟨⟨qy, qb⟩, -, hqV⟩
  let U₀ : Set Y := {y | ⟨y, false⟩ ∈ U}
  let V₀ : Set Y := {y | ⟨y, false⟩ ∈ V}
  have hU₀ : U₀.Nonempty := by
    cases pb with
    | false => exact ⟨py, hpU⟩
    | true =>
      obtain ⟨W, -, hpW, hsub⟩ := hU py hpU
      exact ⟨py, hsub py hpW⟩
  have hV₀ : V₀.Nonempty := by
    cases qb with
    | false => exact ⟨qy, hqV⟩
    | true =>
      obtain ⟨W, -, hqW, hsub⟩ := hV qy hqV
      exact ⟨qy, hsub qy hqW⟩
  have hcl_cov : (univ : Set Y) ⊆ closure U₀ ∪ closure V₀ := by
    intro y _
    rcases hcov (mem_univ ⟨y, false⟩) with hyU | hyV
    · exact Or.inl (subset_closure hyU)
    · exact Or.inr (subset_closure hyV)
  have hcl_meet : (closure U₀ ∩ closure V₀).Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    have hdisj : Disjoint (closure U₀) (closure V₀) := disjoint_iff_inter_eq_empty.mpr hempty
    have hcompl : (closure U₀)ᶜ = closure V₀ := by
      ext y
      constructor
      · intro hy
        exact (hcl_cov (mem_univ y)).resolve_left hy
      · intro hy hyU
        exact hdisj.le_bot ⟨hyU, hy⟩
    have hclopen : IsClopen (closure U₀) :=
      ⟨isClosed_closure, isClosed_compl_iff.mp (hcompl ▸ isClosed_closure)⟩
    rcases isClopen_iff.mp hclopen with h0 | h1
    · obtain ⟨y, hy⟩ := hU₀
      exact (h0 ▸ subset_closure hy : y ∈ (∅ : Set Y))
    · obtain ⟨y, hy⟩ := hV₀
      exact hdisj.le_bot ⟨h1.symm ▸ mem_univ y, subset_closure hy⟩
  obtain ⟨y, hyU₀, hyV₀⟩ := hcl_meet
  rcases hcov (mem_univ ⟨y, true⟩) with hU1 | hV1
  · obtain ⟨W, hW, hyW, hsub⟩ := hU y hU1
    obtain ⟨z, hzW, hzV⟩ := mem_closure_iff.mp hyV₀ W hW hyW
    exact ⟨⟨z, false⟩, mem_univ _, hsub z hzW, hzV⟩
  · obtain ⟨W, hW, hyW, hsub⟩ := hV y hV1
    obtain ⟨z, hzW, hzU⟩ := mem_closure_iff.mp hyU₀ W hW hyW
    exact ⟨⟨z, false⟩, mem_univ _, hzU, hsub z hzW⟩

end ScatteredDouble

/-! ### `ScatteredDoubleInterval` -/

/-- The scattered double of the unit interval `[0, 1]`. -/
abbrev ScatteredDoubleInterval : Type := ScatteredDouble unitInterval

namespace ScatteredDoubleInterval

/-- `ScatteredDoubleInterval` is scattered. -/
theorem scatteredSpace : ScatteredSpace ScatteredDoubleInterval :=
  ScatteredDouble.scatteredSpace

/-- `ScatteredDoubleInterval` is connected. -/
theorem preconnectedSpace : PreconnectedSpace ScatteredDoubleInterval :=
  ScatteredDouble.preconnectedSpace

/-- The projection to `[0, 1]` yields a non-constant continuous real-valued function. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace ScatteredDoubleInterval := by
  intro h
  let f : C(ScatteredDoubleInterval, ℝ) :=
    ⟨fun p ↦ (p.coord : ℝ), continuous_subtypeVal.comp ScatteredDouble.continuous_coord⟩
  have heq := h.apply_eq_apply f ⟨0, false⟩ ⟨1, false⟩
  change ((0 : unitInterval) : ℝ) = ((1 : unitInterval) : ℝ) at heq
  norm_num at heq

/-- Disjoint specialization pairs over `0` and `1` obstruct biconnectedness. -/
theorem not_biconnectedSpace : ¬ BiconnectedSpace ScatteredDoubleInterval := by
  have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
  apply not_biconnected_of_specialization_pairs
    (ScatteredDouble.specializes_false_true (0 : unitInterval))
    (ScatteredDouble.specializes_false_true (1 : unitInterval))
  simp [ScatteredDouble.ext_iff, h01]

/-- `ScatteredDoubleInterval` is not normal: the rational and irrational subsets of the upper
layer are disjoint closed sets with no disjoint open neighbourhoods. -/
theorem not_normalSpace : ¬ NormalSpace ScatteredDoubleInterval := by
  intro h
  let Q : Set unitInterval := {t | ∃ q : ℚ, (q : ℝ) = t.val}
  let F₁ : Set ScatteredDoubleInterval := {p | p.upper = true ∧ p.coord ∈ Q}
  let F₂ : Set ScatteredDoubleInterval := {p | p.upper = true ∧ p.coord ∈ Qᶜ}
  have hF₁ : IsClosed F₁ := ScatteredDouble.isClosed_upper Q
  have hF₂ : IsClosed F₂ := ScatteredDouble.isClosed_upper Qᶜ
  have hdisj : Disjoint F₁ F₂ := by
    rw [Set.disjoint_left]
    intro p hp₁ hp₂
    exact hp₂.2 hp₁.2
  obtain ⟨U, V, hU, hV, hsubU, hsubV, hUV⟩ := normal_separation hF₁ hF₂ hdisj
  let OU : Set unitInterval := interior {t | ⟨t, false⟩ ∈ U}
  let OV : Set unitInterval := interior {t | ⟨t, false⟩ ∈ V}
  have hcov : (univ : Set unitInterval) ⊆ OU ∪ OV := by
    intro t _
    by_cases ht : t ∈ Q
    · obtain ⟨W, hW, htW, hsub⟩ := hU t (hsubU ⟨rfl, ht⟩)
      exact Or.inl (mem_interior.mpr ⟨W, hsub, hW, htW⟩)
    · obtain ⟨W, hW, htW, hsub⟩ := hV t (hsubV ⟨rfl, ht⟩)
      exact Or.inr (mem_interior.mpr ⟨W, hsub, hW, htW⟩)
  have hOU_ne : OU.Nonempty := by
    have h0Q : (0 : unitInterval) ∈ Q := ⟨0, by simp⟩
    obtain ⟨W, hW, h0W, hsub⟩ := hU 0 (hsubU ⟨rfl, h0Q⟩)
    exact ⟨0, mem_interior.mpr ⟨W, hsub, hW, h0W⟩⟩
  have hOV_ne : OV.Nonempty := by
    have hmem : Real.sqrt 2 / 2 ∈ Icc (0 : ℝ) 1 := by
      constructor
      · positivity
      · have hsq : Real.sqrt 2 ≤ 2 := by
          rw [Real.sqrt_le_left (by positivity)]
          norm_num
        linarith
    let t₁ : unitInterval := ⟨Real.sqrt 2 / 2, hmem⟩
    have ht₁Q : t₁ ∉ Q := by
      rintro ⟨q, hq⟩
      apply irrational_sqrt_two
      refine ⟨2 * q, ?_⟩
      have hq' : (q : ℝ) = Real.sqrt 2 / 2 := hq
      push_cast
      linarith
    obtain ⟨W, hW, htW, hsub⟩ := hV t₁ (hsubV ⟨rfl, ht₁Q⟩)
    exact ⟨t₁, mem_interior.mpr ⟨W, hsub, hW, htW⟩⟩
  obtain ⟨s, -, hsU, hsV⟩ :=
    isPreconnected_univ OU OV isOpen_interior isOpen_interior hcov
      (by simpa using hOU_ne) (by simpa using hOV_ne)
  exact hUV.le_bot ⟨interior_subset (s := {t | ⟨t, false⟩ ∈ U}) hsU,
    interior_subset (s := {t | ⟨t, false⟩ ∈ V}) hsV⟩

/-- For any real shift `c`, the shifted rationals `{t ∈ [0, 1] | ∃ q : ℚ, t = q + c}` are dense
in `[0, 1]`. -/
private theorem dense_shifted_rat (c : ℝ) :
    Dense {t : unitInterval | ∃ q : ℚ, t.val = (q : ℝ) + c} := by
  rw [dense_iff_inter_open]
  intro W hW hWne
  obtain ⟨t₀, ht₀W⟩ := hWne
  obtain ⟨W', hW'open, rfl⟩ := isOpen_induced_iff.mp hW
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hW'open t₀.val ht₀W
  have hstep : ∃ a b : ℝ, a < b ∧ Ioo a b ⊆ Icc (0 : ℝ) 1 ∩ Metric.ball t₀.val ε := by
    by_cases hlt : t₀.val < 1
    · refine ⟨t₀.val, min 1 (t₀.val + ε), lt_min hlt (by linarith), fun r hr ↦ ?_⟩
      refine ⟨⟨t₀.property.1.trans hr.1.le, hr.2.le.trans (min_le_left _ _)⟩, ?_⟩
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hr.1, hr.2, min_le_right (1 : ℝ) (t₀.val + ε)]
    · have ht1 : t₀.val = 1 := le_antisymm t₀.property.2 (not_lt.mp hlt)
      refine ⟨max 0 (1 - ε), 1, max_lt zero_lt_one (by linarith), fun r hr ↦ ?_⟩
      refine ⟨⟨(le_max_left _ _).trans hr.1.le, hr.2.le⟩, ?_⟩
      rw [Metric.mem_ball, Real.dist_eq, ht1, abs_lt]
      constructor <;> linarith [hr.1, hr.2, le_max_right (0 : ℝ) (1 - ε)]
  obtain ⟨a, b, hab, hIoo⟩ := hstep
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn (show a - c < b - c by linarith)
  have hmem : (q : ℝ) + c ∈ Ioo a b := ⟨by linarith, by linarith⟩
  have hIcc : (q : ℝ) + c ∈ Icc (0 : ℝ) 1 := (hIoo hmem).1
  refine ⟨⟨(q : ℝ) + c, hIcc⟩, hball (hIoo hmem).2, ⟨q, rfl⟩⟩

/-- `ScatteredDoubleInterval` is not countably metacompact: the sets
`F n = {⟨t, true⟩ | ∃ m ≥ n, ∃ q : ℚ, t = q + m √2}` form a decreasing sequence of closed sets
with empty intersection, while any open superset of `F n` has dense interior on the lower layer,
contradicting Baire category on `[0, 1]`. -/
theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace ScatteredDoubleInterval := by
  let D : ℕ → Set unitInterval :=
    fun n ↦ {t | ∃ m ≥ n, ∃ q : ℚ, t.val = (q : ℝ) + (m : ℝ) * Real.sqrt 2}
  let F : ℕ → Set ScatteredDoubleInterval := fun n ↦ {p | p.upper = true ∧ p.coord ∈ D n}
  refine not_countablyMetacompactSpace_of_dense_interiors
    (fun t : unitInterval ↦ (⟨t, false⟩ : ScatteredDoubleInterval)) F
    (fun n ↦ ScatteredDouble.isClosed_upper (D n))
    (fun n₁ n₂ hle p hp ↦ ⟨hp.1, let ⟨m, hm, q, hq⟩ := hp.2; ⟨m, hle.trans hm, q, hq⟩⟩)
    ?_ ?_
  · apply eq_empty_iff_forall_notMem.mpr
    intro p hp
    obtain ⟨-, m₀, -, q₀, hq₀⟩ := mem_iInter.mp hp 0
    obtain ⟨-, m₁, hm₁, q₁, hq₁⟩ := mem_iInter.mp hp (m₀ + 1)
    have hdiff_pos : (0 : ℝ) < ((m₁ : ℝ) - (m₀ : ℝ)) := by
      have hlt : (m₀ : ℝ) < (m₁ : ℝ) := by exact_mod_cast Nat.lt_of_succ_le hm₁
      linarith
    have hdiff_ne : ((m₁ : ℝ) - (m₀ : ℝ)) ≠ 0 := ne_of_gt hdiff_pos
    apply irrational_sqrt_two
    refine ⟨(q₀ - q₁) / ((m₁ : ℚ) - (m₀ : ℚ)), ?_⟩
    have hq_eq : (q₀ : ℝ) + (m₀ : ℝ) * Real.sqrt 2 = (q₁ : ℝ) + (m₁ : ℝ) * Real.sqrt 2 :=
      hq₀.symm.trans hq₁
    push_cast
    rw [div_eq_iff hdiff_ne]
    linarith
  · intro n U hU hFU
    have hsub : {t : unitInterval | ∃ q : ℚ, t.val = (q : ℝ) + (n : ℝ) * Real.sqrt 2} ⊆
        interior ((fun t : unitInterval ↦ (⟨t, false⟩ : ScatteredDoubleInterval)) ⁻¹' U) := by
      intro t ⟨q, hq⟩
      have htU : (⟨t, true⟩ : ScatteredDoubleInterval) ∈ U := hFU ⟨rfl, n, le_rfl, q, hq⟩
      obtain ⟨V, hV, htV, hVsub⟩ := hU t htU
      exact mem_interior.mpr ⟨V, hVsub, hV, htV⟩
    exact (dense_shifted_rat ((n : ℝ) * Real.sqrt 2)).mono hsub

end ScatteredDoubleInterval

end TopologyByExample

end

end _Consolidated_008
