/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Algebra.Group.TransferInstance
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Algebra.IsUniformGroup.Defs
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Constructions
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.UniformSpace.Uniformizable
public import TopologyByExample.Spaces.RealExtensions
public import TopologyByExample.Theorems.CountableShrinkingRefinement
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Katetov
public import TopologyByExample.Theorems.LocallyCompactCompression
public import TopologyByExample.Theorems.OrdinalCardinalities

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
