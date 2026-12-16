/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Algebra.Group.Basic
import Mathlib.Topology.Algebra.Ring.Basic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactification.StoneCech
import Mathlib.Topology.Compactness.SigmaCompact
import Mathlib.Topology.Instances.Discrete
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.NatEmbedding
public import Mathlib.Topology.Sequences
import TopologyByExample.ForbiddenTriples.Cardinals
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Spaces.BranchTree
public import TopologyByExample.Spaces.CantorBranchRefinement
public import TopologyByExample.Spaces.CountableClosureRefinement
public import TopologyByExample.Spaces.CountableSupportGroup
public import TopologyByExample.Spaces.EventuallyConstantOmegaOneENat
public import TopologyByExample.Spaces.IntervalSuspension
public import TopologyByExample.Spaces.IrrationalWinding
public import TopologyByExample.Spaces.KnasterKuratowskiSheets
public import TopologyByExample.Spaces.LabelledOmegaOne
public import TopologyByExample.Spaces.RationalSlopeFan
public import TopologyByExample.Spaces.RemovableRefinement
public import TopologyByExample.Spaces.SectionIdeal
public import TopologyByExample.Spaces.SeparableRigidCW
public import TopologyByExample.Spaces.SigmaLevel
public import TopologyByExample.Spaces.SorgenfreyPlane
public import TopologyByExample.Spaces.Strands
public import TopologyByExample.Spaces.ThinDeletedReal
public import TopologyByExample.Spaces.UpperNatRigidSum
public import TopologyByExample.Theorems.ArcConnectedExamples
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.ArcJoining
public import TopologyByExample.Theorems.ArcPathTools
public import TopologyByExample.Theorems.BiconnectedWellFiltered
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableWellFiltered
public import TopologyByExample.Theorems.DSpaceNoConvergentSequence
public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.EventuallyConstantFunctionallyHausdorff
public import TopologyByExample.Theorems.HairyDendrite
public import TopologyByExample.Theorems.InjectivePathConcat
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.LocalArcBasics
public import TopologyByExample.Theorems.LowerSetWellOrder
public import TopologyByExample.Theorems.LutzerGDeltaDiagonal
import TopologyByExample.Theorems.PairDensity
public import TopologyByExample.Theorems.PolishSpacesExamples
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.RealPowerNotCompletelyNormal
public import TopologyByExample.Theorems.RectangleIVT
public import TopologyByExample.Theorems.RigidT0
public import TopologyByExample.Theorems.SeparablePSpaceLocallyConnected
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Theorems.SigmaCompactPerfectlyNormalWeight
public import TopologyByExample.Theorems.SmallSetTopology
public import TopologyByExample.Theorems.StronglyConnectedPower
public import TopologyByExample.Theorems.UltrafilterCardinalities
public import TopologyByExample.Theorems.UltrafilterCorkscrewTree
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.UniqueSequentialPaths
public import TopologyByExample.Theorems.UpperSetLinearOrder
public import TopologyByExample.Theorems.WeakOnePoint

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedCurated100Shard04`

Consolidated from 47 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp8393.lean
section _Consolidated_001

/-!
# A countably compact totally separated space that is not Baire (TBE-OP-8393)

Let `ω*` be the space of free ultrafilters on `ℕ`. Every infinite subset of `ω*` has more than
continuum many accumulation points: it contains a sequence with pairwise disjoint traces on `ℕ`,
and binding a free ultrafilter of indices along the sequence gives injectively many
accumulation points. Choose distinct points `x(n, E)`, one in each basic clopen set `E*` at each
level `n`; there are only continuum many of them. Refine the topology of `ω*` by declaring open
the tails `T k`, the chosen points of level greater than `k`. Each tail is dense, the tails have
empty intersection, so the refinement is not Baire. Clopen sets of `ω*` stay clopen, so it is
totally separated. Every infinite set has an accumulation point in `ω*` which was not chosen,
whose neighbourhoods are unchanged, so it is countably compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal Ordinal Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8393

namespace LayeredRemainder

/-- The free ultrafilters on `ℕ`: the remainder of the Stone–Čech compactification. -/
abbrev Rem : Type := {u : Ultrafilter ℕ // (u : Filter ℕ) ≤ cofinite}

/-- Membership in a bound ultrafilter. -/
theorem mem_bind {v : Ultrafilter ℕ} {a : ℕ → Ultrafilter ℕ} {E : Set ℕ} :
    E ∈ v.bind a ↔ {n | E ∈ a n} ∈ v :=
  Filter.mem_bind'

/-- A set in a free ultrafilter is infinite. -/
theorem infinite_of_mem {v : Ultrafilter ℕ} (hv : (v : Filter ℕ) ≤ cofinite) {E : Set ℕ}
    (hE : E ∈ v) : E.Infinite := by
  intro h
  exact Ultrafilter.compl_notMem_iff.mpr hE (hv h.compl_mem_cofinite)

section Bind

variable {a : ℕ → Ultrafilter ℕ} {B : ℕ → Set ℕ}

/-- Binding along ultrafilters with disjoint traces detects unions of traces. -/
theorem mem_bind_iUnion (hB : Pairwise (Disjoint on B)) (hBa : ∀ n, B n ∈ a n)
    (v : Ultrafilter ℕ) (S : Set ℕ) : (⋃ n ∈ S, B n) ∈ v.bind a ↔ S ∈ v := by
  rw [mem_bind]
  have : {n | (⋃ m ∈ S, B m) ∈ a n} = S := by
    ext n
    constructor
    · intro h
      by_contra hn
      have hdisj : Disjoint (B n) (⋃ m ∈ S, B m) := by
        refine Set.disjoint_iUnion₂_right.mpr fun m hm ↦ hB fun e ↦ hn (e ▸ hm)
      have := inter_mem (hBa n) h
      rw [hdisj.inter_eq] at this
      exact Ultrafilter.empty_notMem this
    · intro hn
      exact mem_of_superset (hBa n) (subset_biUnion_of_mem (u := B) hn)
  rw [this]

/-- Binding along ultrafilters with disjoint traces is injective. -/
theorem bind_injective (hB : Pairwise (Disjoint on B)) (hBa : ∀ n, B n ∈ a n) :
    Function.Injective fun v : Ultrafilter ℕ ↦ v.bind a := by
  intro v w h
  refine Ultrafilter.ext fun S ↦ ?_
  rw [← mem_bind_iUnion hB hBa v S, ← mem_bind_iUnion hB hBa w S]
  simp only at h
  rw [h]

/-- Binding a free ultrafilter along ultrafilters with disjoint traces is free. -/
theorem bind_le_cofinite (hB : Pairwise (Disjoint on B)) (hBa : ∀ n, B n ∈ a n)
    {v : Ultrafilter ℕ} (hv : (v : Filter ℕ) ≤ cofinite) :
    ((v.bind a : Ultrafilter ℕ) : Filter ℕ) ≤ cofinite := by
  intro E hE
  change E ∈ v.bind a
  rw [mem_bind]
  apply hv
  rw [mem_cofinite] at hE ⊢
  refine (hE.biUnion fun k _ ↦ (?_ : {n | k ∈ B n}.Finite)).subset ?_
  · refine Set.Subsingleton.finite fun n hn m hm ↦ ?_
    by_contra h
    exact Set.disjoint_left.mp (hB h) hn hm
  · intro n hn
    simp only [mem_compl_iff, mem_ofPred_eq] at hn
    by_contra h
    simp only [mem_iUnion, mem_ofPred_eq, exists_prop, not_exists, not_and] at h
    exact hn (mem_of_superset (hBa n) fun k hk ↦ by_contra fun hkE ↦ h k hkE hk)

end Bind

/-- There are more than continuum many free ultrafilters on `ℕ`. -/
theorem continuum_lt_mk_rem : 𝔠 < #Rem := by
  by_contra h
  push Not at h
  have hs := UltrafilterCardinalities.strong
  change #(ℕ ⊕ Rem) = 2 ^ 𝔠 at hs
  rw [mk_sum, Cardinal.lift_id, Cardinal.lift_id, mk_nat] at hs
  have : 2 ^ 𝔠 ≤ 𝔠 := by
    rw [← hs]
    exact (add_le_add aleph0_le_continuum h).trans (add_eq_self aleph0_le_continuum).le
  exact (cantor 𝔠).not_ge this

/-- The basic clopen set of free ultrafilters containing `E`. -/
def basic (E : Set ℕ) : Set Rem := {x | E ∈ x.val}

/-- Basic sets are open. -/
theorem isOpen_basic (E : Set ℕ) : IsOpen (basic E) :=
  (ultrafilter_isOpen_basic E).preimage continuous_subtypeVal

/-- The complement of a basic set is basic. -/
theorem compl_basic (E : Set ℕ) : (basic E)ᶜ = basic Eᶜ := by
  ext x
  simp [basic, Ultrafilter.compl_mem_iff_notMem]

/-- Every neighbourhood of a point of the remainder contains a basic neighbourhood. -/
theorem exists_basic_subset {x : Rem} {U : Set Rem} (hU : U ∈ 𝓝 x) :
    ∃ E ∈ x.val, basic E ⊆ U := by
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.mp hU
  obtain ⟨t, ht, rfl⟩ := isOpen_induced_iff.mp hV
  obtain ⟨_, ⟨E, rfl⟩, hxE, hEt⟩ := ultrafilterBasis_is_basis.exists_subset_of_mem_open hxV ht
  exact ⟨E, hxE, fun y hy ↦ hVU (hEt hy)⟩

/-- An infinite subset of the remainder contains a sequence with pairwise disjoint traces. -/
theorem exists_seq (s : Set Rem) (hs : s.Infinite) :
    ∃ (a : ℕ → Rem) (B : ℕ → Set ℕ), (∀ n, a n ∈ s) ∧ Pairwise (Disjoint on B) ∧
      ∀ n, B n ∈ (a n).val := by
  have : Infinite s := hs.to_subtype
  obtain ⟨U, hUi, hUo, hUd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint s
  choose b hb using fun n ↦ (hUi n).nonempty
  choose O hO hOU using fun n ↦ isOpen_induced_iff.mp (hUo n)
  have hbO : ∀ n, (b n).val ∈ O n := fun n ↦ by
    have := hb n
    rw [← hOU n] at this
    exact this
  choose E hE hEO using fun n ↦ exists_basic_subset ((hO n).mem_nhds (hbO n))
  have hEn : ∀ n m, m ≠ n → E n ∉ (b m).val.val := by
    intro n m hmn h
    have hm : b m ∈ U n := by
      rw [← hOU n]
      exact hEO n h
    exact Set.disjoint_left.mp (hUd hmn) (hb m) hm
  let B : ℕ → Set ℕ := fun n ↦ E n ∩ ⋂ k ∈ {k | k < n}, (E k)ᶜ
  refine ⟨fun n ↦ (b n).val, B, fun n ↦ (b n).property, ?_, fun n ↦ ?_⟩
  · intro n m hnm
    rcases lt_or_gt_of_ne hnm with h | h
    · exact Set.disjoint_left.mpr fun x hx hx' ↦
        (mem_iInter₂.mp hx'.right n h) hx.left
    · exact Set.disjoint_left.mpr fun x hx hx' ↦
        (mem_iInter₂.mp hx.right m h) hx'.left
  · refine inter_mem (hE n) ((biInter_mem (Set.finite_lt_nat n)).mpr fun k hk ↦ ?_)
    exact Ultrafilter.compl_mem_iff_notMem.mpr (hEn k n (Nat.ne_of_gt hk))

/-- Every infinite subset of the remainder has more than continuum many accumulation points. -/
theorem continuum_lt_mk_accPt (s : Set Rem) (hs : s.Infinite) :
    𝔠 < #{x : Rem | AccPt x (𝓟 s)} := by
  obtain ⟨a, B, has, hB, hBa⟩ := exists_seq s hs
  have hne : ∀ n m, n ≠ m → a n ≠ a m := by
    intro n m h e
    have h1 := hBa n
    rw [e] at h1
    have := inter_mem h1 (hBa m)
    rw [(hB h).inter_eq] at this
    exact Ultrafilter.empty_notMem this
  let F : Rem → Rem := fun v ↦
    ⟨v.val.bind (fun n ↦ (a n).val), bind_le_cofinite hB hBa v.property⟩
  have hF : Function.Injective F := fun v w h ↦
    Subtype.ext (bind_injective hB hBa (congrArg Subtype.val h))
  have hacc : ∀ v, AccPt (F v) (𝓟 s) := by
    intro v
    rw [accPt_iff_nhds]
    intro U hU
    obtain ⟨E, hE, hEU⟩ := exists_basic_subset hU
    have hN : {n | E ∈ (a n).val} ∈ v.val := mem_bind.mp hE
    obtain ⟨n, hn, m, hm, hnm⟩ := (infinite_of_mem v.property hN).nontrivial
    by_cases hx : a n = F v
    · exact ⟨a m, ⟨hEU hm, has m⟩, fun e ↦ hne n m hnm (hx.trans e.symm)⟩
    · exact ⟨a n, ⟨hEU hn, has n⟩, hx⟩
  exact continuum_lt_mk_rem.trans_le
    (mk_le_of_injective (f := fun v ↦ (⟨F v, hacc v⟩ : {x : Rem | AccPt x (𝓟 s)}))
      fun v w h ↦ hF (congrArg Subtype.val h))

/-- Each basic set of an infinite set contains at least continuum many free ultrafilters. -/
theorem continuum_le_mk_basic {E : Set ℕ} (hE : E.Infinite) : 𝔠 ≤ #(basic E) := by
  let e := hE.natEmbedding
  let a : ℕ → Ultrafilter ℕ := fun n ↦ pure (e n : ℕ)
  let B : ℕ → Set ℕ := fun n ↦ {(e n : ℕ)}
  have hB : Pairwise (Disjoint on B) := fun n m h ↦
    disjoint_singleton.mpr fun h' ↦ h (e.injective (Subtype.ext h'))
  have hBa : ∀ n, B n ∈ a n := fun n ↦ Ultrafilter.mem_pure.mpr rfl
  have hmem : ∀ v : Ultrafilter ℕ, E ∈ v.bind a := by
    intro v
    rw [mem_bind]
    have : {n | E ∈ a n} = Set.univ := by
      ext n
      simp only [mem_ofPred_eq, mem_univ, iff_true, a]
      exact Ultrafilter.mem_pure.mpr (e n).property
    rw [this]
    exact univ_mem
  let F : Rem → basic E := fun v ↦ ⟨⟨v.val.bind a, bind_le_cofinite hB hBa v.property⟩, hmem _⟩
  have hF : Function.Injective F := fun v w h ↦
    Subtype.ext (bind_injective hB hBa (congrArg (fun z ↦ z.val.val) h))
  exact continuum_lt_mk_rem.le.trans (mk_le_of_injective hF)

/-- Choose distinct points, one from each set of a family of at most continuum many sets of
size at least continuum. -/
theorem exists_injective_mem {I Y : Type} (hI : #I ≤ 𝔠) (C : I → Set Y)
    (hC : ∀ i, 𝔠 ≤ #(C i)) : ∃ g : I → Y, Function.Injective g ∧ ∀ i, g i ∈ C i := by
  rcases isEmpty_or_nonempty I with hI0 | hI0
  · exact ⟨isEmptyElim, fun a ↦ isEmptyElim a, fun a ↦ isEmptyElim a⟩
  let Idx : Type := (𝔠).ord.ToType
  have hIdx_card : #Idx = 𝔠 := mk_ord_toType _
  have hIdx_init : ∀ a : Idx, #(Iio a) < 𝔠 := fun a ↦ by
    have h : Cardinal.ord #Idx = typeLT Idx := by
      rw [hIdx_card, Ordinal.type_toType]
    simpa only [hIdx_card] using mk_Iio_lt a h
  obtain ⟨f⟩ := (Cardinal.le_def I Idx).mp (hI.trans_eq hIdx_card.symm)
  obtain ⟨e, he⟩ := f.injective.hasLeftInverse
  have step : ∀ (a : Idx) (old : ∀ b, b < a → Y),
      ∃ y ∈ C (e a), ∀ b (hb : b < a), y ≠ old b hb := by
    intro a old
    by_contra hn
    push Not at hn
    have hsub : C (e a) ⊆ range (fun b : Iio a ↦ old b b.property) := by
      intro y hy
      obtain ⟨b, hb, h⟩ := hn y hy
      exact ⟨⟨b, hb⟩, h.symm⟩
    exact ((hC (e a)).trans (mk_le_mk_of_subset hsub)).not_gt
      (mk_range_le.trans_lt (hIdx_init a))
  let q : Idx → Y := wellFounded_lt.fix fun a old ↦ (step a old).choose
  have hq : ∀ a, q a ∈ C (e a) ∧ ∀ b < a, q a ≠ q b := fun a ↦ by
    have hfix : q a = (step a (fun b _ ↦ q b)).choose := by
      dsimp only [q]
      rw [WellFounded.fix_eq]
    rw [hfix]
    exact (step a (fun b _ ↦ q b)).choose_spec
  refine ⟨fun i ↦ q (f i), fun i j h ↦ f.injective ?_, fun i ↦ ?_⟩
  · rcases lt_trichotomy (f i) (f j) with hl | he' | hl
    · exact ((hq (f j)).right _ hl h.symm).elim
    · exact he'
    · exact ((hq (f i)).right _ hl h).elim
  · have := (hq (f i)).left
    rwa [he i] at this

/-- Indices for the chosen points: a level and an infinite set of naturals. -/
abbrev Index : Type := ℕ × {E : Set ℕ // E.Infinite}

/-- There are at most continuum many indices. -/
theorem mk_index_le : #Index ≤ 𝔠 := by
  rw [mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_nat]
  calc ℵ₀ * #{E : Set ℕ // E.Infinite} ≤ ℵ₀ * 𝔠 := by
        gcongr
        exact (mk_subtype_le _).trans (by rw [mk_set, mk_nat, two_power_aleph0])
    _ = 𝔠 := aleph0_mul_continuum

/-- Distinct points can be chosen in the basic sets, one for each index. -/
theorem exists_choice :
    ∃ g : Index → Rem, Function.Injective g ∧ ∀ i, g i ∈ basic i.2.val :=
  exists_injective_mem mk_index_le (fun i ↦ basic i.2.val)
    fun i ↦ continuum_le_mk_basic i.2.property

/-- The chosen points. -/
noncomputable def choice : Index → Rem := exists_choice.choose

/-- The chosen points are distinct. -/
theorem choice_injective : Function.Injective choice := exists_choice.choose_spec.left

/-- Each chosen point lies in its basic set. -/
theorem choice_mem (i : Index) : choice i ∈ basic i.2.val := exists_choice.choose_spec.right i

/-- The chosen points of level greater than `k`. -/
noncomputable def tail (k : ℕ) : Set Rem := choice '' {i | k < i.1}

/-- The tails decrease. -/
theorem tail_antitone {j k : ℕ} (h : j ≤ k) : tail k ⊆ tail j := by
  rintro _ ⟨i, hi, rfl⟩
  exact ⟨i, lt_of_le_of_lt h hi, rfl⟩

/-- The tails have empty intersection. -/
theorem iInter_tail : (⋂ k, tail k) = ∅ := by
  ext x
  simp only [mem_iInter, mem_empty_iff_false, iff_false, not_forall]
  by_cases h : x ∈ tail 0
  · obtain ⟨i, -, rfl⟩ := h
    refine ⟨i.1, ?_⟩
    rintro ⟨j, hj, e⟩
    obtain rfl := choice_injective e
    exact absurd (show j.1 < j.1 from hj) (lt_irrefl _)
  · exact ⟨0, h⟩

/-- The topology generated by the tails. -/
noncomputable abbrev tailTopology : TopologicalSpace Rem := generateFrom (range tail)

/-- A point outside every tail lies in no open set of the tail topology except the whole space. -/
theorem tailTopology_open_eq_univ {U : Set Rem} (hU : IsOpen[tailTopology] U) {x : Rem}
    (hx : x ∉ tail 0) (hxU : x ∈ U) : U = Set.univ := by
  change GenerateOpen (range tail) U at hU
  induction hU with
  | basic s hs =>
    obtain ⟨k, rfl⟩ := hs
    exact (hx (tail_antitone (Nat.zero_le k) hxU)).elim
  | univ => rfl
  | inter s t _ _ ihs iht => rw [ihs hxU.left, iht hxU.right, univ_inter]
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hxU
    exact eq_univ_of_univ_subset ((ih s hs hxs).symm ▸ subset_sUnion_of_mem hs)

/-- A nonempty open set of the tail topology contains a tail. -/
theorem tailTopology_open_superset {U : Set Rem} (hU : IsOpen[tailTopology] U)
    (hne : U.Nonempty) : ∃ j, tail j ⊆ U := by
  change GenerateOpen (range tail) U at hU
  induction hU with
  | basic s hs =>
    obtain ⟨k, rfl⟩ := hs
    exact ⟨k, subset_rfl⟩
  | univ => exact ⟨0, subset_univ _⟩
  | inter s t _ _ ihs iht =>
    obtain ⟨j, hj⟩ := ihs (hne.mono inter_subset_left)
    obtain ⟨j', hj'⟩ := iht (hne.mono inter_subset_right)
    exact ⟨max j j', subset_inter ((tail_antitone (le_max_left j j')).trans hj)
      ((tail_antitone (le_max_right j j')).trans hj')⟩
  | sUnion S _ ih =>
    obtain ⟨x, s, hs, hxs⟩ := hne
    obtain ⟨j, hj⟩ := ih s hs ⟨x, hxs⟩
    exact ⟨j, hj.trans (subset_sUnion_of_mem hs)⟩

/-- The topology of the remainder refined by the tails. -/
noncomputable abbrev layered : TopologicalSpace Rem :=
  (inferInstance : TopologicalSpace Rem) ⊓ tailTopology

/-- Open sets of the remainder stay open. -/
theorem isOpen_of_rem {U : Set Rem} (h : IsOpen U) : IsOpen[layered] U :=
  h.mono inf_le_left

/-- The tails are open in the refined topology. -/
theorem isOpen_tail (k : ℕ) : IsOpen[layered] (tail k) :=
  (isOpen_generateFrom_of_mem ⟨k, rfl⟩ : IsOpen[tailTopology] (tail k)).mono inf_le_right

/-- Neighbourhoods in the refined topology. -/
theorem nhds_layered (x : Rem) :
    @nhds Rem layered x = 𝓝 x ⊓ @nhds Rem tailTopology x :=
  nhds_inf

/-- The refined topology is `T₁`. -/
theorem t1Space : @T1Space Rem layered :=
  @T1Space.mk Rem layered fun _ ↦ @IsClosed.mk Rem layered _ (isOpen_of_rem isOpen_compl_singleton)

/-- The refined topology is totally separated. -/
theorem totallySeparatedSpace : @TotallySeparatedSpace Rem layered := by
  let _ : TopologicalSpace Rem := layered
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  have hval : x.val ≠ y.val := fun h ↦ hxy (Subtype.ext h)
  obtain ⟨E, hEx, hEy⟩ : ∃ E, E ∈ x.val ∧ E ∉ y.val := by
    by_contra hn
    push Not at hn
    refine hval (Ultrafilter.ext fun E ↦ ⟨hn E, fun hy ↦ ?_⟩)
    by_contra hx
    exact Ultrafilter.compl_mem_iff_notMem.mp (hn Eᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hx))
      hy
  refine ⟨basic E, ⟨⟨?_⟩, isOpen_of_rem (isOpen_basic E)⟩, hEx, hEy⟩
  rw [compl_basic]
  exact isOpen_of_rem (isOpen_basic Eᶜ)

/-- At a point outside the tails, accumulation points are unchanged by the refinement. -/
theorem accPt_layered {x : Rem} (hx : x ∉ tail 0) {s : Set Rem} (h : AccPt x (𝓟 s)) :
    @AccPt Rem layered x (𝓟 s) := by
  have htop : @nhds Rem tailTopology x = ⊤ := by
    refine top_unique fun U hU ↦ ?_
    obtain ⟨V, hVU, hV, hxV⟩ := (@mem_nhds_iff Rem tailTopology x U).mp hU
    rw [mem_top, ← univ_subset_iff]
    exact (tailTopology_open_eq_univ hV hx hxV) ▸ hVU
  change NeBot (@nhds Rem layered x ⊓ 𝓟 {x}ᶜ ⊓ 𝓟 s)
  rw [nhds_layered, htop, inf_top_eq]
  exact h

/-- The refined topology is countably compact. -/
theorem countablyCompactSpace : @CountablyCompactSpace Rem layered := by
  refine @countablyCompactSpace_of_limitPointCompact Rem layered t1Space fun s hs ↦ ?_
  have h := continuum_lt_mk_accPt s hs
  have hrange : #(range choice) ≤ 𝔠 := mk_range_le.trans mk_index_le
  obtain ⟨x, hx, hxr⟩ : ∃ x ∈ {x : Rem | AccPt x (𝓟 s)}, x ∉ range choice := by
    by_contra hn
    push Not at hn
    exact h.not_ge ((mk_le_mk_of_subset hn).trans hrange)
  have hx0 : x ∉ tail 0 := fun ⟨i, _, e⟩ ↦ hxr ⟨i, e⟩
  exact ⟨x, accPt_layered hx0 hx⟩

/-- Each tail is dense in the refined topology. -/
theorem dense_tail (k : ℕ) : @Dense Rem layered (tail k) := by
  refine (@dense_iff_inter_open Rem layered (tail k)).mpr ?_
  rintro U hU ⟨x, hxU⟩
  have hU' : U ∈ @nhds Rem layered x := (@mem_nhds_iff Rem layered x U).mpr ⟨U, subset_rfl, hU, hxU⟩
  rw [nhds_layered, mem_inf_iff] at hU'
  obtain ⟨t₁, ht₁, t₂, ht₂, hU⟩ := hU'
  obtain ⟨V, hVt, hV, hxV⟩ := (@mem_nhds_iff Rem tailTopology x t₂).mp ht₂
  obtain ⟨j, hj⟩ := tailTopology_open_superset hV ⟨x, hxV⟩
  obtain ⟨E, hE, hEt⟩ := exists_basic_subset ht₁
  let i : Index := (max j k + 1, ⟨E, infinite_of_mem x.property hE⟩)
  have hi : choice i ∈ tail (max j k) := ⟨i, Nat.lt_succ_self _, rfl⟩
  refine ⟨choice i, ?_, tail_antitone (le_max_right j k) hi⟩
  rw [hU]
  exact ⟨hEt (choice_mem i), hVt (hj (tail_antitone (le_max_left j k) hi))⟩

/-- The refined topology is not Baire. -/
theorem not_baireSpace : ¬ @BaireSpace Rem layered := by
  let _ : TopologicalSpace Rem := layered
  intro hb
  have hd := dense_iInter_of_isOpen (f := fun k ↦ tail k) isOpen_tail dense_tail
  have : Nonempty Rem := ⟨choice (0, ⟨Set.univ, infinite_univ⟩)⟩
  obtain ⟨x, hx⟩ := hd.nonempty
  rw [iInter_tail] at hx
  exact hx

end LayeredRemainder

open LayeredRemainder in
/-- A countably compact, totally separated space that is not Baire. -/
theorem curated100Frontier8393 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8393 :=
  ⟨Rem, layered, countablyCompactSpace, totallySeparatedSpace, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8393

end
end _Consolidated_001

-- Source: TbeOp8422.lean
section _Consolidated_002

/-!
# A hereditarily Lindelöf refinement of the Cantor topology of weight above `𝔠` (TBE-OP-8422)

The witness and its properties are in `TopologyByExample.Spaces.CantorBranchRefinement`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace
open TopologyByExample.CantorBranchRefinement

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8422

/-- TBE-OP-8422: there is a hereditarily Lindelöf Hausdorff space whose weight exceeds `𝔠`. -/
theorem curated100Frontier8422 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8422 :=
  ⟨Node, inferInstance, inferInstance, inferInstance, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8422

end
end _Consolidated_002

-- Source: TbeOp8441.lean
section _Consolidated_003

/-!
# A realcompact space with a dispersion point that is not paracompact (TBE-OP-8441)

There is a realcompact space with a dispersion point that is not paracompact.

The witness is the Knaster–Kuratowski bouquet over the Sorgenfrey plane `D = ℝₗ × ℝₗ`: a copy of
the Knaster–Kuratowski fan is attached at each point of `D` and all the apexes are identified.

* `D` is totally disconnected, so the common apex is a dispersion point.
* `D` is not normal and embeds as a closed subspace, so the bouquet is not normal; being
  Hausdorff, it is not paracompact.
* Let `g : D → ℝ × ℝ` be the bounded continuous injection `(x, y) ↦ (arctan x, arctan y)`.
  Sending the point `z` of the fan over `d` to `(|z - apex| • g d, z)` is a continuous injection
  of the bouquet into a metric space of cardinality `𝔠`. So the bouquet is submetrizable and has
  at most `𝔠` points; being completely regular, it is realcompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8441

namespace SorgenfreyBouquet

open KnasterDowkerBouquet

/-- The Sorgenfrey plane. -/
abbrev D : Type := ℝₗ × ℝₗ

/-- The bouquet. -/
abbrev B : Type := KnasterDowkerBouquet D

/-- A bounded continuous injection of the Sorgenfrey plane into the plane. -/
def g (d : D) : ℝ × ℝ :=
  (Real.arctan (SorgenfreyLine.toReal d.1), Real.arctan (SorgenfreyLine.toReal d.2))

theorem continuous_g : Continuous g :=
  (Real.continuous_arctan.comp (SorgenfreyLine.continuous_toReal.comp continuous_fst)).prodMk
    (Real.continuous_arctan.comp (SorgenfreyLine.continuous_toReal.comp continuous_snd))

theorem g_injective : Function.Injective g := by
  intro a b h
  simp only [g, Prod.mk.injEq] at h
  exact Prod.ext (SorgenfreyLine.toReal.injective (Real.arctan_injective h.1))
    (SorgenfreyLine.toReal.injective (Real.arctan_injective h.2))

theorem norm_g_le (d : D) : ‖g d‖ ≤ 2 := by
  have h1 := Real.arctan_lt_pi_div_two (SorgenfreyLine.toReal d.1)
  have h2 := Real.neg_pi_div_two_lt_arctan (SorgenfreyLine.toReal d.1)
  have h3 := Real.arctan_lt_pi_div_two (SorgenfreyLine.toReal d.2)
  have h4 := Real.neg_pi_div_two_lt_arctan (SorgenfreyLine.toReal d.2)
  have hpi := Real.pi_le_four
  rw [Prod.norm_def, max_le_iff, Real.norm_eq_abs, Real.norm_eq_abs, abs_le, abs_le]
  refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> simp only [g] <;> linarith

/-- The continuous injection of the bouquet into a metric space. -/
def F : B → (ℝ × ℝ) × K
  | apex => (0, kApex)
  | base d => (d0 • g d, kBase)
  | petal d z => (dist z.val kApex • g d, z.val)

theorem F_injective : Function.Injective F := by
  intro x y h
  cases x with
  | apex =>
    cases y with
    | apex => rfl
    | base d => exact (kBase_ne_kApex (congrArg Prod.snd h).symm).elim
    | petal d z => exact (z.property.1 (congrArg Prod.snd h).symm).elim
  | base d =>
    cases y with
    | apex => exact (kBase_ne_kApex (congrArg Prod.snd h)).elim
    | base d' =>
      have h1 : d0 • g d = d0 • g d' := congrArg Prod.fst h
      rw [g_injective (smul_right_injective _ d0_pos.ne' h1)]
    | petal d' z => exact (z.property.2 (congrArg Prod.snd h).symm).elim
  | petal d z =>
    cases y with
    | apex => exact (z.property.1 (congrArg Prod.snd h)).elim
    | base d' => exact (z.property.2 (congrArg Prod.snd h)).elim
    | petal d' z' =>
      have hz : z = z' := Subtype.ext (congrArg Prod.snd h)
      subst hz
      have h1 : dist z.val kApex • g d = dist z.val kApex • g d' := congrArg Prod.fst h
      rw [g_injective (smul_right_injective _ (dist_kApex_pos z).ne' h1)]

theorem continuous_F : Continuous F := by
  refine ⟨fun W hW ↦ ⟨fun hapex ↦ ?_, fun d hd ↦ ?_, fun d ↦ ?_⟩⟩
  · obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 hW _ hapex
    refine ⟨ρ / 2, by positivity, fun d z hz ↦ hball ?_⟩
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
    refine ⟨?_, by change dist z.val kApex < ρ; linarith⟩
    change dist (dist z.val kApex • g d) 0 < ρ
    rw [dist_zero_right, norm_smul, Real.norm_of_nonneg dist_nonneg]
    nlinarith [norm_g_le d, dist_nonneg (x := z.val) (y := kApex)]
  · obtain ⟨ρ, hρ, hball⟩ := Metric.isOpen_iff.1 hW _ hd
    refine ⟨{x | d0 * ‖g x - g d‖ < ρ / 2}, isOpen_lt
      (continuous_const.mul ((continuous_g.sub continuous_const).norm)) continuous_const, ?_,
      ρ / 4, by positivity, fun x hx ↦ hball ?_, fun x hx z hz ↦ hball ?_⟩
    · change d0 * ‖g d - g d‖ < ρ / 2
      rw [sub_self, norm_zero, mul_zero]
      positivity
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      refine ⟨?_, by change dist kBase kBase < ρ; rw [dist_self]; exact hρ⟩
      change dist (d0 • g x) (d0 • g d) < ρ
      rw [dist_eq_norm, ← smul_sub, norm_smul, Real.norm_of_nonneg d0_pos.le]
      have : d0 * ‖g x - g d‖ < ρ / 2 := hx
      linarith
    · rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
      refine ⟨?_, by change dist z.val kBase < ρ; linarith⟩
      change dist (dist z.val kApex • g x) (d0 • g d) < ρ
      have hx' : d0 * ‖g x - g d‖ < ρ / 2 := hx
      have hφ : |dist z.val kApex - d0| ≤ dist z.val kBase := by
        rw [d0]
        exact abs_dist_sub_le _ _ _
      have hsplit : dist z.val kApex • g x - d0 • g d =
          (dist z.val kApex - d0) • g x + d0 • (g x - g d) := by
        rw [sub_smul, smul_sub]
        abel
      rw [dist_eq_norm, hsplit]
      calc ‖(dist z.val kApex - d0) • g x + d0 • (g x - g d)‖
          ≤ ‖(dist z.val kApex - d0) • g x‖ + ‖d0 • (g x - g d)‖ := norm_add_le _ _
        _ = |dist z.val kApex - d0| * ‖g x‖ + d0 * ‖g x - g d‖ := by
          rw [norm_smul, norm_smul, Real.norm_eq_abs, Real.norm_of_nonneg d0_pos.le]
        _ < ρ := by nlinarith [norm_g_le x, abs_nonneg (dist z.val kApex - d0)]
  · have hc : Continuous fun z : KInner ↦ F (petal d z) :=
      ((continuous_subtypeVal.dist continuous_const).smul continuous_const).prodMk
        continuous_subtypeVal
    exact hW.preimage hc

theorem submetrizableSpace : SubmetrizableSpace B := by
  refine ⟨_, continuous_iff_le_induced.mp continuous_F, ?_⟩
  let : TopologicalSpace B := induced F inferInstance
  exact (IsEmbedding.induced F_injective).metrizableSpace

theorem mk_le : Cardinal.mk B ≤ 2 ^ Cardinal.continuum := by
  refine (Cardinal.mk_le_of_injective F_injective).trans ?_
  have hK : Cardinal.mk K ≤ Cardinal.continuum := by
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]
  have hR : Cardinal.mk (ℝ × ℝ) = Cardinal.continuum := by
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, hR]
  calc Cardinal.continuum * Cardinal.mk K ≤ Cardinal.continuum * Cardinal.continuum :=
        by gcongr
    _ = Cardinal.continuum := Cardinal.continuum_mul_self
    _ ≤ 2 ^ Cardinal.continuum := (Cardinal.cantor _).le

theorem realcompactSpace : RealcompactSpace B := by
  have := submetrizableSpace
  exact realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    mk_le

theorem not_paracompactSpace : ¬ ParacompactSpace B := fun _ ↦
  not_normalSpace_of_not SorgenfreyLine.not_normalSpace_prod inferInstance

end SorgenfreyBouquet

/-- TBE-OP-8441: the Knaster–Kuratowski bouquet over the Sorgenfrey plane has a dispersion point
and is realcompact but not paracompact. -/
theorem curated100Frontier8441 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8441 :=
  ⟨SorgenfreyBouquet.B, inferInstance, inferInstance, SorgenfreyBouquet.realcompactSpace,
    SorgenfreyBouquet.not_paracompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8441

end
end _Consolidated_003

-- Source: TbeOp8465.lean
section _Consolidated_004

/-!
# A countable dense homogeneous, hereditarily separable, non-paracompact space (TBE-OP-8465)

The witness is the refined real line `RefinedReal`: the real line with the topology whose basic
neighbourhoods of `x` are the intervals around `x` minus a set not containing `x` with countable
closure. It is hereditarily separable. Every homeomorphism of the real line preserves the sets
with countable closure, hence is a homeomorphism of `RefinedReal`; a dense subset of
`RefinedReal` is dense in the real line; so `RefinedReal` inherits countable dense homogeneity from
the real line. It is Hausdorff but not normal: the closed set `{1 / (n + 1)}` and the point `0`
cannot be separated, because two intervals that meet still meet after deleting countably many
points. A paracompact Hausdorff space is normal, so `RefinedReal` is not paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8465

open TopologyByExample.CountableClosureRefinement

/-- TBE-OP-8465 has a positive answer: the refined real line. -/
theorem curated100Frontier8465 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8465 :=
  ⟨RefinedReal, inferInstance, RefinedReal.countableDenseHomogeneousSpace,
    Refined.hereditarilySeparableSpace Function.injective_id fun _ ↦ by simp,
    RefinedReal.notParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8465

end
end _Consolidated_004

-- Source: TbeOp8474.lean
section _Consolidated_005

/-!
# A meagre space with a dispersion point that is not strongly connected (TBE-OP-8474)

The union `S` of the rationally tilted sheets over the Knaster–Kuratowski fan has a dispersion
point. It is the countable union of its sheets, which are closed with empty interior, so it is
meagre in itself. The distance to the dispersion point is a nonconstant continuous real
function, so `S` is not strongly connected.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8474

open TopologyByExample.KnasterKuratowski TopologyByExample.KnasterKuratowskiSheets

/-- The space of sheets is meagre in itself. -/
theorem isMeagreUnivSheets : IsMeagre (univ : Set Sheets) := by
  rw [← iUnion_sheet]
  exact isMeagre_iUnion fun q ↦
    ((isClosed_sheet q).isNowhereDense_iff.2 (interior_sheet q)).isMeagre

/-- The space of sheets is not strongly connected. -/
theorem notStronglyConnectedSheets : ¬ StronglyConnectedSpace Sheets := by
  intro h
  obtain ⟨w, -, -⟩ := exists_toFan_near_apex baseParam (zero_lt_one' ℝ)
  have hwne : toFan w ≠ apexPt := fun h' ↦ (range_toFan.subset ⟨w, rfl⟩) h'
  let y : Sheets := ⟨sheetPt (toFan w) 0, ⟨(toFan w, 0), rfl⟩⟩
  have hyb : y ≠ base := by
    intro hyb
    have h1 := congrArg (fun x : Sheets ↦ x.val.1) hyb
    simp only [y, base, sheetPt] at h1
    exact hwne (Subtype.ext h1)
  have := h.apply_eq_apply ⟨fun x ↦ dist x base, continuous_id.dist continuous_const⟩ y base
  simp only [ContinuousMap.coe_mk, dist_self, dist_eq_zero] at this
  exact hyb this

/-- TBE-OP-8474 has a positive answer. -/
theorem curated100Frontier8474 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8474 :=
  ⟨Sheets, inferInstance, inferInstance, not_not.2 isMeagreUnivSheets, notStronglyConnectedSheets⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8474

end
end _Consolidated_005

-- Source: TbeOp8488.lean
section _Consolidated_006

/-!
# TBE-OP-8488

TBE-OP-8488: there is a completely regular space with a dispersion point that is not of second
category. The proof uses `TopologyByExample.Spaces.RationalSlopeFan`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologyByExample.KnasterKuratowski

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8488

/-- TBE-OP-8488: there is a completely regular space with a dispersion point that is not of
second category. -/
theorem curated100Frontier8488 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8488 := by
  have := RationalSlopeFan.preconnectedSpace
  exact ⟨RationalSlopeFan.Space, inferInstance, inferInstance,
    { exists_point := ⟨RationalSlopeFan.apex, RationalSlopeFan.isTotallyDisconnected_compl_apex⟩ },
    not_not.2 RationalSlopeFan.isMeagre_univ⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8488

end
end _Consolidated_006

-- Source: TbeOp8500.lean
section _Consolidated_007

/-!
# A separable rigid CW-complex that is not countable dense homogeneous (TBE-OP-8500)

The separable rigid CW-complex `TopologyByExample.SeparableRigidCW.Pt` is not countable dense
homogeneous.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8500

/-- TBE-OP-8500: a separable rigid CW-complex is not countable dense homogeneous. -/
theorem curated100Frontier8500 : Curated100Frontier8500 :=
  ⟨SeparableRigidCW.Pt, inferInstance, inferInstance, SeparableRigidCW.rigidSpace,
    SeparableRigidCW.notCountableDenseHomogeneousSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8500

end
end _Consolidated_007

-- Source: TbeOp8510.lean
section _Consolidated_008

/-!
# TBE-OP-8510

A rigid space without nontrivial convergent sequences is a
$d$-space.

The lemmas are in `TopologyByExample.RigidT0`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology
open TopologyByExample.RigidT0

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8510

/-- `Curated100Frontier8510` is false: a rigid space without nontrivial convergent sequences is a
$d$-space. -/
theorem not_curated100Frontier8510 :
    ¬OpenProblems.FrontierMined.Curated100Frontier8510 := by
  rintro ⟨X, _, hR, hD, hN⟩
  have := t0Space_of_rigidSpace (X := X)
  exact hD (dSpace_of_not_hasNontrivialConvergentSequence hN)

end TopologyByExample.OpenProblems.Solutions.TbeOp8510

end
end _Consolidated_008

-- Source: TbeOp8512.lean
section _Consolidated_009

/-!
# TBE-OP-8512

The sum of the library's rigid space containing `βℕ` with `ℕ`
under its topology of upper sets is rigid and contains `βℕ`, but is not a `d`-space.

The witness and lemmas are in `TopologyByExample.UpperNatRigidSum`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.UpperNatRigidSum Sum

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8512

/-- `Curated100Frontier8512` holds: the sum of the library's rigid space containing `βℕ` with `ℕ`
under its topology of upper sets is rigid and contains `βℕ`, but is not a `d`-space. -/
theorem curated100Frontier8512 : OpenProblems.FrontierMined.Curated100Frontier8512 :=
  ⟨S, inferInstance,
    ⟨⟨inl ∘ RigidBetaNat.emb, IsEmbedding.inl.comp RigidBetaNat.isEmbedding_emb⟩⟩,
    rigidSpace_S, not_dSpace_S⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8512

end
end _Consolidated_009

-- Source: TbeOp8520.lean
section _Consolidated_010

/-!
# A sequentially compact, totally separated space that is not a Baire space (TBE-OP-8520)

The functions `ℝ → (ℕ → Bool)` that are constant off a countable set, with the pointwise topology
refined by the level sets `L n` (`TopologyByExample.SigmaLevel.Pt`), form a sequentially compact,
totally separated space that is not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8520

/-- TBE-OP-8520 has a positive answer. -/
theorem curated100Frontier8520 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8520 :=
  ⟨SigmaLevel.Pt, inferInstance, SigmaLevel.seqCompactSpace, SigmaLevel.totallySeparatedSpace,
    SigmaLevel.notBaireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8520

end
end _Consolidated_010

-- Source: TbeOp8526.lean
section _Consolidated_011

/-!
# TBE-OP-8526

The irrational winding line is arc connected and homogeneous
but not locally arc connected.

The witness and lemmas are in `TopologyByExample.IrrationalWinding`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.IrrationalWinding

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8526

open TopologyByExample.IrrationalWinding in
/-- The winding map into the torus is injective, so the winding line is Hausdorff. -/
private instance : T2Space Wind := by
  refine T2Space.of_injective_continuous (f := F ∘ toR) ?_ continuous_F_toR
  intro s t h
  simp only [Function.comp, F, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.1 (QuotientAddGroup.eq_iff_sub_mem.1 h1)
  obtain ⟨m, hm⟩ := AddSubgroup.mem_zmultiples_iff.1 (QuotientAddGroup.eq_iff_sub_mem.1 h2)
  simp only [zsmul_eq_mul, mul_one] at hk hm
  by_contra hne
  have hk0 : k ≠ 0 := by
    rintro rfl
    exact hne (show toR s = toR t by simp at hk; linarith)
  exact (irrational_sqrt_two.mul_intCast hk0).ne_int m (by rw [hk]; rw [hm]; ring)

/-- `Curated100Frontier8526` holds: the irrational winding line is arc connected and homogeneous
but not locally arc connected. -/
theorem curated100Frontier8526 : OpenProblems.FrontierMined.Curated100Frontier8526 :=
  ⟨Wind, inferInstance, inferInstance, inferInstance, (fun hh ↦
      (not_locallyInjectivelyPathConnectedSpace)
      (@TopologyByExample.LocallyArcConnectedSpace.locallyInjectivelyPathConnectedSpace _ _ hh))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8526

end
end _Consolidated_011

-- Source: TbeOp8527.lean
section _Consolidated_012

/-!
# A completely normal ccc space of weight above the continuum (TBE-OP-8527)

The upper set topology on a well-order of cardinality `succ 𝔠` is completely normal and satisfies
the countable chain condition, but its weight exceeds `𝔠`
(`TopologyByExample.UpperSetLinearOrder`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8527

open TopologyByExample.UpperSetLinearOrder

/-- TBE-OP-8527 has a positive answer: the upper set topology on a well-order of cardinality
`succ 𝔠` is completely normal and satisfies the countable chain condition, but its weight
exceeds `𝔠`. -/
theorem curated100Frontier8527 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8527 := by
  let α := (Order.succ 𝔠).ord.ToType
  let _ : TopologicalSpace α := Topology.upperSet α
  refine ⟨α, inferInstance, completelyNormalSpace_of_isUpperSet, ccc_of_isUpperSet, ?_⟩
  rintro ⟨B, hB, hcard⟩
  have hα : #α = Order.succ 𝔠 := by rw [mk_toType, card_ord]
  have := (mk_le_of_isTopologicalBasis hB).trans hcard
  rw [hα] at this
  exact (Order.lt_succ 𝔠).not_ge this


end TopologyByExample.OpenProblems.Solutions.TbeOp8527

end
end _Consolidated_012

-- Source: TbeOp8540.lean
section _Consolidated_013

/-!
# A sequentially compact topological group that is not countably tight (TBE-OP-8540)

In the Boolean group `(ℝ → ZMod 2)`, written here with `Fin 2`, consider the subgroup `G` of
functions with countable support or with countable co-support (the set where they differ from
`1`), with the product topology. A sequence in `G` has a subsequence of a single kind; adding the
constant function `1` if necessary, all its terms have countable support, so they live on one
countable set `T` of coordinates. The countable product `T → Fin 2` is compact metrizable, so a
further subsequence converges there, and extending its limit by zero outside `T` gives a limit in
`G`. So `G` is sequentially compact.

The constant function `1` lies in the closure of the finitely supported functions, since a basic
neighbourhood constrains finitely many coordinates. Countably many functions with countable
support vanish at a common coordinate, and requiring the value `1` there gives a neighbourhood of
`1` that misses all of them. So `G` is not countably tight.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8540

/-- The support of a function to `Fin 2`. -/
def supp (x : ℝ → Fin 2) : Set ℝ := {i | x i ≠ 0}

/-- The co-support of a function to `Fin 2`: the coordinates where it is not `1`. -/
def cosupp (x : ℝ → Fin 2) : Set ℝ := {i | x i ≠ 1}

/-- The support of a sum lies in the union of the supports. -/
theorem supp_add_subset (x y : ℝ → Fin 2) : supp (x + y) ⊆ supp x ∪ supp y := by
  intro i hi
  simp only [supp, mem_ofPred_eq, mem_union, Pi.add_apply] at hi ⊢
  revert hi
  generalize x i = a
  generalize y i = b
  revert a b
  decide

/-- The support of a sum lies in the union of the co-supports. -/
theorem supp_add_subset' (x y : ℝ → Fin 2) : supp (x + y) ⊆ cosupp x ∪ cosupp y := by
  intro i hi
  simp only [supp, cosupp, mem_ofPred_eq, mem_union, Pi.add_apply] at hi ⊢
  revert hi
  generalize x i = a
  generalize y i = b
  revert a b
  decide

/-- The co-support of a sum lies in the union of a support and a co-support. -/
theorem cosupp_add_subset (x y : ℝ → Fin 2) : cosupp (x + y) ⊆ supp x ∪ cosupp y := by
  intro i hi
  simp only [supp, cosupp, mem_ofPred_eq, mem_union, Pi.add_apply] at hi ⊢
  revert hi
  generalize x i = a
  generalize y i = b
  revert a b
  decide

/-- Every function to `Fin 2` is its own negative. -/
theorem neg_eq (x : ℝ → Fin 2) : -x = x := by
  funext i
  simp only [Pi.neg_apply]
  generalize x i = a
  revert a
  decide

/-- The subgroup of functions with countable support or countable co-support. -/
def countableSupportGroup : AddSubgroup (ℝ → Fin 2) where
  carrier := {x | (supp x).Countable ∨ (cosupp x).Countable}
  zero_mem' := Or.inl (by simp [supp])
  add_mem' {x y} hx hy := by
    rcases hx with hx | hx <;> rcases hy with hy | hy
    · exact Or.inl ((hx.union hy).mono (supp_add_subset x y))
    · exact Or.inr ((hx.union hy).mono (cosupp_add_subset x y))
    · rw [add_comm]
      exact Or.inr ((hy.union hx).mono (cosupp_add_subset y x))
    · exact Or.inl ((hx.union hy).mono (supp_add_subset' x y))
  neg_mem' {x} hx := by rwa [neg_eq]

local notation "G" => countableSupportGroup

/-- The constant function `1`, as an element of the group. -/
def one : G := ⟨fun _ ↦ 1, Or.inr (by simp [cosupp])⟩

/-- A sequence of functions with countable support has a convergent subsequence. -/
theorem exists_tendsto_of_countable (y : ℕ → G) (hy : ∀ n, (supp (y n : ℝ → Fin 2)).Countable) :
    ∃ z : G, ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (y ∘ φ) atTop (𝓝 z) := by
  classical
  let T : Set ℝ := ⋃ n, supp (y n : ℝ → Fin 2)
  have hT : T.Countable := countable_iUnion hy
  have : Countable T := hT.to_subtype
  let r : ℕ → (T → Fin 2) := fun n i ↦ (y n : ℝ → Fin 2) i
  obtain ⟨w, -, φ, hφ, hw⟩ := (isCompact_univ (X := T → Fin 2)).tendsto_subseq
    (x := r) fun _ ↦ mem_univ _
  let z : ℝ → Fin 2 := fun i ↦ if h : i ∈ T then w ⟨i, h⟩ else 0
  have hz : (supp z).Countable := hT.mono fun i hi ↦ by
    by_contra h
    exact hi (by simp [z, h])
  refine ⟨⟨z, Or.inl hz⟩, φ, hφ, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro i
  by_cases hi : i ∈ T
  · have := ((continuous_apply (⟨i, hi⟩ : T)).tendsto w).comp hw
    simpa [z, hi, r] using this
  · have h0 : ∀ n, (y n : ℝ → Fin 2) i = 0 := fun n ↦ by
      by_contra h
      exact hi (mem_iUnion.2 ⟨n, h⟩)
    simp only [Function.comp_apply, h0, z, hi]
    exact tendsto_const_nhds

/-- The group is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace G := by
  refine ⟨fun x _ ↦ ?_⟩
  have hfreq : (∃ᶠ n in atTop, (supp (x n : ℝ → Fin 2)).Countable) ∨
      ∃ᶠ n in atTop, (cosupp (x n : ℝ → Fin 2)).Countable :=
    frequently_or_distrib.1 (Eventually.of_forall fun n ↦ (x n).property).frequently
  rcases hfreq with h | h
  · obtain ⟨ψ, hψ, hψx⟩ := extraction_of_frequently_atTop h
    obtain ⟨z, φ, hφ, hz⟩ := exists_tendsto_of_countable (x ∘ ψ) hψx
    exact ⟨z, mem_univ _, ψ ∘ φ, hψ.comp hφ, hz⟩
  · obtain ⟨ψ, hψ, hψx⟩ := extraction_of_frequently_atTop h
    have hc : ∀ n, (supp ((x (ψ n) + one : G) : ℝ → Fin 2)).Countable := fun n ↦
      (hψx n).mono fun i hi ↦ by
        simp only [supp, cosupp, mem_ofPred_eq, AddSubgroup.coe_add, Pi.add_apply, one] at hi ⊢
        exact (by decide : ∀ a : Fin 2, a + 1 ≠ 0 → a ≠ 1) _ hi
    obtain ⟨z, φ, hφ, hz⟩ := exists_tendsto_of_countable (fun n ↦ x (ψ n) + one) hc
    refine ⟨z + one, mem_univ _, ψ ∘ φ, hψ.comp hφ, ?_⟩
    have := hz.add_const one
    convert this using 2 with n
    simp only [Function.comp_apply, add_assoc]
    have : one + one = (0 : G) := by
      ext i
      simp [one]
    rw [this, add_zero]

/-- The constant function `1` lies in the closure of the finitely supported functions. -/
theorem one_mem_closure : one ∈ closure {x : G | (supp (x : ℝ → Fin 2)).Finite} := by
  classical
  rw [mem_closure_iff]
  intro U hU hoU
  obtain ⟨U', hU', rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨J, u, hu, hJ⟩ := isOpen_pi_iff.1 hU' _ hoU
  let f : ℝ → Fin 2 := fun i ↦ if i ∈ J then 1 else 0
  have hf : (supp f).Finite := J.finite_toSet.subset fun i hi ↦ by
    by_contra h
    exact hi (by simp [f, show i ∉ J from h])
  refine ⟨⟨f, show f ∈ G from Or.inl hf.countable⟩, hJ fun i hi ↦ ?_, hf⟩
  have : f i = 1 := by simp [f, show i ∈ J from hi]
  change f i ∈ u i
  rw [this]
  exact (hu i hi).2

/-- The group is not countably tight. -/
theorem not_countablyTightSpace : ¬ CountablyTightSpace G := by
  rintro ⟨h⟩
  obtain ⟨C, hCF, hC, h1C⟩ := h _ _ one_mem_closure
  have hT : (⋃ c ∈ C, supp (c : ℝ → Fin 2)).Countable :=
    hC.biUnion fun c hc ↦ (hCF hc).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ c ∈ C, supp (c : ℝ → Fin 2) := by
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real (hT.mono fun i _ ↦ h i)
  have hV : IsOpen ((fun x : G ↦ (x : ℝ → Fin 2) i) ⁻¹' {1}) :=
    (isOpen_discrete _).preimage ((continuous_apply i).comp continuous_subtypeVal)
  obtain ⟨c, hc1, hcC⟩ := mem_closure_iff.1 h1C _ hV rfl
  apply hi
  refine mem_biUnion hcC ?_
  simp only [supp, mem_ofPred_eq]
  rw [show (c : ℝ → Fin 2) i = 1 from hc1]
  decide

/-- `TBE-OP-8540` has a positive answer. -/
theorem curated100Frontier8540 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8540 :=
  ⟨Multiplicative G, inferInstance, ⟨⟨inferInstance, inferInstance⟩⟩, seqCompactSpace,
    not_countablyTightSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8540

end
end _Consolidated_013

-- Source: TbeOp8544.lean
section _Consolidated_014

/-!
# Perfectly normal σ-locally compact spaces have weight at most `𝔠` (TBE-OP-8544)

Every perfectly normal σ-compact space has a base of cardinality at most `𝔠`
(`TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace`);
a σ-locally compact space is σ-compact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8544

/-- `TBE-OP-8544` has a negative answer: every perfectly normal σ-locally compact space has
weight at most `𝔠`. -/
theorem not_curated100Frontier8544 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8544 := by
  rintro ⟨X, _, hP, ⟨hS, -⟩, hW⟩
  exact hW weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8544

end
end _Consolidated_014

-- Source: TbeOp8562.lean
section _Consolidated_015

/-!
# TBE-OP-8562

The upper-set topology on a large well-order (the lower-set
topology on its dual) is completely normal, hereditarily Lindelöf, and of weight above `𝔠`.

The witness and lemmas are in `TopologyByExample.LowerSetWellOrder`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8562

/-- `Curated100Frontier8562` holds: the upper-set topology on a large well-order (the lower-set
topology on its dual) is completely normal, hereditarily Lindelöf, and of weight above `𝔠`. -/
theorem curated100Frontier8562 : OpenProblems.FrontierMined.Curated100Frontier8562 := by
  let _ : TopologicalSpace Bigᵒᵈ := lowerTop Bigᵒᵈ
  have hX : ∀ U : Set Bigᵒᵈ, IsOpen U ↔ IsLowerSet U := fun _ ↦ Iff.rfl
  exact ⟨Bigᵒᵈ, _, completelyNormalSpace hX, hereditarilyLindelofSpace hX,
    not_weightAtMostContinuum hX continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8562

end
end _Consolidated_015

-- Source: TbeOp8564.lean
section _Consolidated_016

/-!
# Hereditarily paracompact sequentially discrete spaces are sober (TBE-OP-8564)

Constant sequences show that a sequentially discrete space is `T₁`. In an irreducible paracompact
space a locally finite family of nonempty open sets is finite, so the space is compact. Hence in a
hereditarily paracompact space every irreducible set `S` has all its relatively open subsets
compact, so `S` is a Noetherian space. If `S` had two points it would be infinite, and a minimal
infinite closed subset `Z` of `S` carries the cofinite topology; an injective sequence in `Z` then
converges to every point of `Z`, which sequential discreteness forbids. So irreducible sets are
singletons and the space is sober, and `TBE-OP-8564` has a negative answer.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8564

variable {X : Type*} [TopologicalSpace X]

/-- An irreducible paracompact space is compact: a locally finite family of nonempty open sets in
an irreducible space is finite. -/
theorem compactSpace_of_irreducible_paracompact [IrreducibleSpace X] [ParacompactSpace X] :
    CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov => ?_⟩
  obtain ⟨v, hvo, hvc, hvlf, hvu⟩ := precise_refinement U hU (univ_subset_iff.1 hcov)
  obtain ⟨x₀⟩ := (inferInstance : Nonempty X)
  obtain ⟨W, hW, hWfin⟩ := hvlf x₀
  obtain ⟨W', hW'W, hW'o, hx₀⟩ := mem_nhds_iff.1 hW
  have hF : {i | (v i).Nonempty}.Finite := hWfin.subset fun i hi =>
    (nonempty_preirreducible_inter (hvo i) hW'o hi ⟨x₀, hx₀⟩).mono
      (inter_subset_inter_right _ hW'W)
  refine ⟨hF.toFinset, fun x _ => ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hvc ▸ mem_univ x : x ∈ ⋃ i, v i)
  exact mem_biUnion (hF.mem_toFinset.2 ⟨x, hi⟩) (hvu i hi)

/-- In a hereditarily paracompact space every irreducible set is a Noetherian subspace. -/
theorem noetherianSpace_of_isIrreducible [HereditarilyParacompactSpace X] {S : Set X}
    (hS : IsIrreducible S) : NoetherianSpace S := by
  have : IrreducibleSpace S := Subtype.irreducibleSpace hS
  refine (noetherianSpace_iff_opens S).2 fun O => ?_
  rcases (O : Set S).eq_empty_or_nonempty with h | h
  · rw [h]
    exact isCompact_empty
  have hO : IsIrreducible (O : Set S) :=
    ⟨h, (IrreducibleSpace.isIrreducible_univ S).isPreirreducible.open_subset O.isOpen
      (subset_univ _)⟩
  have hT : IsIrreducible (((↑) : S → X) '' O) := hO.image _ continuous_subtypeVal.continuousOn
  have : IrreducibleSpace (((↑) : S → X) '' O) := Subtype.irreducibleSpace hT
  have : ParacompactSpace (((↑) : S → X) '' O) := HereditarilyParacompactSpace.out _
  have := compactSpace_of_irreducible_paracompact (X := ((↑) : S → X) '' O)
  exact Subtype.isCompact_iff.2 (isCompact_iff_compactSpace.2 inferInstance)

/-- In a sequentially discrete space, a `T₁` Noetherian subspace is finite. -/
theorem finite_of_noetherian [SequentiallyDiscreteSpace X] (S : Set X) [NoetherianSpace S] :
    S.Finite := by
  by_contra hinf
  have hSinf : (univ : Set S).Infinite := by
    have : Infinite S := Set.infinite_coe_iff.2 hinf
    exact infinite_univ
  obtain ⟨Z, hZ, hmin⟩ := (wellFounded_lt (α := Closeds S)).has_min
    {Z : Closeds S | (Z : Set S).Infinite} ⟨⊤, hSinf⟩
  have hZ' : (Z : Set S).Infinite := hZ
  obtain ⟨z, hz⟩ := hZ'.nonempty
  set u := hZ'.natEmbedding
  have hu : Tendsto (fun n => ((u n : S) : X)) atTop (𝓝 (z : X)) := by
    refine (continuous_subtypeVal.tendsto z).comp ?_
    refine tendsto_nhds.2 fun W hW hzW => ?_
    let C : Closeds S := ⟨(Z : Set S) \ W, Z.isClosed.sdiff hW⟩
    have hC : C < Z := lt_of_le_of_ne (fun y hy => hy.1) fun h =>
      (show z ∉ (C : Set S) from fun h' => h'.2 hzW) (h ▸ hz)
    have hCfin : ((C : Set S)).Finite := by
      by_contra h
      exact hmin C h hC
    have hfin : {n | (u n : S) ∉ W}.Finite :=
      (hCfin.preimage (Subtype.val_injective.comp u.injective).injOn).subset
        fun n hn => ⟨(u n).property, hn⟩
    rw [← Nat.cofinite_eq_atTop]
    exact Filter.eventually_cofinite.2 (by simpa using hfin)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hu)
  have : u N = u (N + 1) := Subtype.val_injective (Subtype.val_injective
    ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm))
  exact absurd (u.injective this) (Nat.ne_of_lt (Nat.lt_succ_self N))

/-- In a hereditarily paracompact sequentially discrete space every irreducible set is a
singleton. -/
theorem subsingleton_of_isIrreducible [HereditarilyParacompactSpace X]
    [SequentiallyDiscreteSpace X] {S : Set X} (hS : IsIrreducible S) : S.Subsingleton := by
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  have := noetherianSpace_of_isIrreducible hS
  have hfin := finite_of_noetherian S
  intro a ha b hb
  by_contra hab
  have hc := fun x => (hfin.subset (sdiff_subset (t := {x}))).isClosed.isOpen_compl
  obtain ⟨c, hcS, hca, hcb⟩ := hS.isPreirreducible _ _ (hc a) (hc b)
    ⟨a, ha, fun h => h.2 (mem_singleton a)⟩ ⟨b, hb, fun h => h.2 (mem_singleton b)⟩
  have h1 : c = a := by_contra fun h => hca ⟨hcS, h⟩
  have h2 : c = b := by_contra fun h => hcb ⟨hcS, h⟩
  exact hab (h1.symm.trans h2)

/-- A hereditarily paracompact sequentially discrete space is sober. -/
theorem soberSpace [HereditarilyParacompactSpace X] [SequentiallyDiscreteSpace X] :
    SoberSpace X := by
  have := SequentiallyDiscreteSpace.t1Space (X := X)
  refine { sober := fun {S} hS hSc => ?_ }
  obtain ⟨x, hx⟩ := hS.nonempty
  have hSx : S = {x} := (subsingleton_of_isIrreducible hS).eq_singleton_of_mem hx
  exact ⟨x, by rw [IsGenericPoint, closure_singleton, hSx]⟩

/-- `TBE-OP-8564` has a negative answer: every hereditarily paracompact sequentially discrete
space is sober. -/
theorem not_curated100Frontier8564 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8564 := by
  rintro ⟨X, _, hHP, hSD, hS⟩
  exact hS soberSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8564

end
end _Consolidated_016

-- Source: TbeOp8565.lean
section _Consolidated_017

/-!
# A countably compact space with a KC square that is not a Baire space (TBE-OP-8565)

There is a countably compact space with a KC square that is not a Baire space: the eventually
constant functions `ω₁ → ℕ∞`, with the pointwise topology refined by the open sets of functions
whose eventual value is a natural number at least `n`. It is sequentially compact and Hausdorff,
so its square is Hausdorff and compact subsets of the square are closed.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8565

open TopologyByExample.EventuallyConstantOmegaOneENat

/-- TBE-OP-8565: there is a countably compact space with a KC square that is not a Baire
space. -/
theorem curated100Frontier8565 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8565 := by
  have := seqCompactSpace
  have := t25Space
  exact ⟨Pt, inferInstance, inferInstance, kcSquare_of_t2Space, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8565

end
end _Consolidated_017

-- Source: TbeOp8576.lean
section _Consolidated_018

/-!
# Perfectly normal σ-compact spaces have weight at most `𝔠` (TBE-OP-8576)

Every perfectly normal σ-compact space has a base of cardinality at most `𝔠`
(`TopologyByExample.weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8576

/-- `TBE-OP-8576` has a negative answer: every perfectly normal σ-compact space has weight at
most `𝔠`. -/
theorem not_curated100Frontier8576 :
    ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8576 := by
  rintro ⟨X, _, hP, hS, hW⟩
  exact hW weightAtMostContinuum_of_sigmaCompactSpace_of_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8576

end
end _Consolidated_018

-- Source: TbeOp8591.lean
section _Consolidated_019

/-!
# A countably compact Hausdorff space that is not a Baire space (TBE-OP-8591)

The functions `ℝ → (ℕ → Bool)` that are constant off a countable set, with the pointwise topology
refined by the level sets `L n` (`TopologyByExample.SigmaLevel.Pt`), form a sequentially compact,
totally separated space that is not a Baire space; it is therefore countably compact and Hausdorff.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8591

/-- TBE-OP-8591 has a positive answer. -/
theorem curated100Frontier8591 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8591 := by
  have := SigmaLevel.seqCompactSpace
  exact ⟨SigmaLevel.Pt, inferInstance, inferInstance, SigmaLevel.t2Space,
    SigmaLevel.notBaireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8591

end
end _Consolidated_019

-- Source: TbeOp8600.lean
section _Consolidated_020

/-!
# A countable dense homogeneous, hereditarily separable, non-paracompact space (TBE-OP-8600)

The real line refined by removable sets, `TopologyByExample.RemovableRefinement.Refined`,
is countable dense homogeneous and hereditarily separable but not regular, hence not
hereditarily paracompact.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8600

/-- `TBE-OP-8600`: a countable dense homogeneous, hereditarily separable space that is not
hereditarily paracompact. -/
theorem curated100Frontier8600 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8600 :=
  ⟨RemovableRefinement.Refined, inferInstance,
    RemovableRefinement.countableDenseHomogeneousSpace,
    RemovableRefinement.hereditarilySeparableSpace,
    RemovableRefinement.notHereditarilyParacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8600

end
end _Consolidated_020

-- Source: TbeOp8613.lean
section _Consolidated_021

/-!
# A semiregular space that is not well-filtered

The space has a lower point `lo n` and an upper point `up n` for each `n : ℕ`; call
`{lo n, up n}` the `n`-th column. A set `U` is open if, whenever it contains a lower point `lo n`,
it contains `up n` and all but finitely many whole columns. So each `up n` is an open point, and
the smallest neighbourhoods of `lo n` are the unions of the `n`-th column with cofinitely many
other columns.

The singletons `{up n}` and the unions of cofinitely many columns are regular open and form a
base, so the space is semiregular. The union `tail n` of the columns with index at least `n` is
open, hence saturated, and compact. These sets decrease to the empty set, which is open, and none
of them is empty. So the space is not well-filtered, which answers TBE-OP-8613.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8613

/-- The underlying set: a lower and an upper point for each natural number. -/
structure Space where
  /-- The index of the column of the point. -/
  index : ℕ
  /-- Whether the point is the upper point of its column. -/
  isUpper : Bool

/-- The lower point of the `n`-th column. -/
abbrev lo (n : ℕ) : Space := ⟨n, false⟩

/-- The upper point of the `n`-th column. -/
abbrev up (n : ℕ) : Space := ⟨n, true⟩

/-- The indices `m` whose whole column `{lo m, up m}` lies in `U`. -/
def columns (U : Set Space) : Set ℕ := {m | lo m ∈ U ∧ up m ∈ U}

/-- A set is open if, whenever it contains a lower point `lo n`, it contains `up n` and all but
finitely many whole columns. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ n, lo n ∈ U → up n ∈ U ∧ (columns U)ᶜ.Finite
  isOpen_univ := fun _ _ ↦ ⟨trivial, finite_empty.subset fun _ hm ↦ hm ⟨trivial, trivial⟩⟩
  isOpen_inter := fun U V hU hV n hn ↦ ⟨⟨(hU n hn.1).1, (hV n hn.2).1⟩,
    ((hU n hn.1).2.union (hV n hn.2).2).subset fun m hm ↦ by
      by_contra hcon
      simp only [mem_union, mem_compl_iff, not_or, not_not] at hcon
      exact hm ⟨⟨hcon.1.1, hcon.2.1⟩, ⟨hcon.1.2, hcon.2.2⟩⟩⟩
  isOpen_sUnion := fun S hS n ⟨U, hUS, hnU⟩ ↦ ⟨⟨U, hUS, (hS U hUS n hnU).1⟩,
    (hS U hUS n hnU).2.subset fun _ hm hmU ↦ hm ⟨⟨U, hUS, hmU.1⟩, ⟨U, hUS, hmU.2⟩⟩⟩

/-- The definition of the topology. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ n, lo n ∈ U → up n ∈ U ∧ (columns U)ᶜ.Finite :=
  Iff.rfl

/-- Each upper point is open. -/
theorem isOpen_singleton_up (n : ℕ) : IsOpen ({up n} : Set Space) :=
  isOpen_iff.2 fun _ hm ↦ absurd (congrArg Space.isUpper hm) Bool.false_ne_true

/-- An upper point in the closure of a set belongs to the set. -/
theorem mem_of_up_mem_closure {S : Set Space} {n : ℕ} (h : up n ∈ closure S) : up n ∈ S := by
  obtain ⟨x, hx, hxS⟩ := mem_closure_iff.1 h _ (isOpen_singleton_up n) rfl
  obtain rfl : x = up n := hx
  exact hxS

/-- An open set containing a point contains the upper point of its column. -/
theorem up_mem_of_mem {W : Set Space} (hW : IsOpen W) {x : Space} (hx : x ∈ W) :
    up x.index ∈ W := by
  obtain ⟨m, b⟩ := x
  cases b
  · exact (isOpen_iff.1 hW m hx).1
  · exact hx

/-- The singleton of an upper point is regular open. -/
theorem interior_closure_singleton_up (n : ℕ) :
    interior (closure ({up n} : Set Space)) = {up n} := by
  refine subset_antisymm (fun x hx ↦ ?_) (interior_maximal subset_closure (isOpen_singleton_up n))
  have key : ∀ y ∈ interior (closure ({up n} : Set Space)), y.index = n := fun y hy ↦
    congrArg Space.index
      (mem_of_up_mem_closure (interior_subset (up_mem_of_mem isOpen_interior hy)))
  obtain ⟨m, b⟩ := x
  obtain rfl : m = n := key _ hx
  cases b
  · exfalso
    have hfin := (isOpen_iff.1 isOpen_interior m hx).2
    obtain ⟨k, hk⟩ := (hfin.union (finite_singleton m)).infinite_compl.nonempty
    simp only [mem_compl_iff, mem_union, mem_singleton_iff, not_or, not_not] at hk
    exact hk.2 (key _ hk.1.1)
  · rfl

/-- The union of the columns contained in `U`. -/
def core (U : Set Space) : Set Space := {x | x.index ∈ columns U}

/-- The union of the columns contained in `U` is a subset of `U`. -/
theorem core_subset (U : Set Space) : core U ⊆ U := by
  rintro ⟨m, b⟩ hx
  cases b
  · exact hx.1
  · exact hx.2

/-- The columns contained in the union of the columns contained in `U` are those contained in
`U`. -/
theorem columns_core (U : Set Space) : columns (core U) = columns U := by
  ext m
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, h⟩⟩

/-- If `U` contains all but finitely many columns, the union of the columns it contains is
open. -/
theorem isOpen_core {U : Set Space} (hfin : (columns U)ᶜ.Finite) : IsOpen (core U) :=
  isOpen_iff.2 fun _ hn ↦ ⟨hn, by rwa [columns_core]⟩

/-- If `U` contains all but finitely many columns, the union of the columns it contains is
regular open. -/
theorem interior_closure_core {U : Set Space} (hfin : (columns U)ᶜ.Finite) :
    interior (closure (core U)) = core U :=
  subset_antisymm
    (fun _ hx ↦ mem_of_up_mem_closure (interior_subset (up_mem_of_mem isOpen_interior hx)))
    (interior_maximal subset_closure (isOpen_core hfin))

/-- The regular open sets form a base. -/
theorem semiregularSpace : SemiregularSpace Space := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) fun a u ha hu ↦ ?_⟩
  · have h : interior (closure s) = s := hs
    rw [← h]
    exact isOpen_interior
  · obtain ⟨m, b⟩ := a
    cases b
    · have h := isOpen_iff.1 hu m ha
      exact ⟨core u, interior_closure_core h.2, ⟨ha, h.1⟩, core_subset u⟩
    · exact ⟨{up m}, interior_closure_singleton_up m, rfl, singleton_subset_iff.2 ha⟩

/-- The union of the columns with index at least `n`. -/
def tail (n : ℕ) : Set Space := {x | n ≤ x.index}

/-- Membership in the union of the columns with index at least `n`. -/
theorem mem_tail {n : ℕ} {x : Space} : x ∈ tail n ↔ n ≤ x.index :=
  Iff.rfl

/-- The columns contained in `tail n` are those with index at least `n`. -/
theorem columns_tail (n : ℕ) : columns (tail n) = Ici n := by
  ext m
  exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, h⟩⟩

/-- The union of the columns with index at least `n` is open. -/
theorem isOpen_tail (n : ℕ) : IsOpen (tail n) := by
  refine isOpen_iff.2 fun _ hm ↦ ⟨hm, ?_⟩
  rw [columns_tail]
  exact (finite_Iio n).subset fun _ hk ↦ mem_Iio.2 (not_le.1 hk)

/-- The union of the columns with index at least `n` is compact: an open set containing `lo n`
leaves only finitely many points uncovered. -/
theorem isCompact_tail (n : ℕ) : IsCompact (tail n) := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hUo hU ↦ ?_
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hU (mem_tail.2 le_rfl : lo n ∈ tail n))
  have hc := (isOpen_iff.1 (hUo i₀) n hi₀).2
  have hfin : (tail n \ U i₀).Finite := by
    refine ((hc.image lo).union (hc.image up)).subset ?_
    rintro ⟨m, b⟩ ⟨-, hx⟩
    have hm : m ∈ (columns (U i₀))ᶜ := fun hcol ↦ hx (by cases b; exacts [hcol.1, hcol.2])
    cases b
    · exact Or.inl ⟨m, hm, rfl⟩
    · exact Or.inr ⟨m, hm, rfl⟩
  obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo (sdiff_subset.trans hU)
  refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
  by_cases hx₀ : x ∈ U i₀
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self _ _, hx₀⟩
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht ⟨hx, hx₀⟩)
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hxi⟩

/-- The sets `tail n` are compact, saturated and nonempty, and decrease to the empty set, so
the space is not well-filtered. -/
theorem not_wellFilteredSpace : ¬WellFilteredSpace Space := by
  intro h
  have hdir : DirectedOn (· ⊇ ·) (range tail) := by
    rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
    exact ⟨tail (max a b), mem_range_self _,
      fun _ hx ↦ mem_tail.2 ((le_max_left a b).trans (mem_tail.1 hx)),
      fun _ hx ↦ mem_tail.2 ((le_max_right a b).trans (mem_tail.1 hx))⟩
  have hcs : ∀ K ∈ range tail, IsCompact K ∧ IsSaturated K := by
    rintro _ ⟨n, rfl⟩
    exact ⟨isCompact_tail n, IsOpen.isSaturated (isOpen_tail n)⟩
  have hint : ⋂₀ range tail ⊆ (∅ : Set Space) := fun x hx ↦
    absurd (mem_tail.1 (hx (tail (x.index + 1)) (mem_range_self _)))
      (Nat.not_succ_le_self x.index)
  obtain ⟨K, ⟨n, rfl⟩, hK⟩ := h.exists_subset_of_sInter_subset (range tail)
    (range_nonempty tail) hdir hcs ∅ isOpen_empty hint
  exact hK (mem_tail.2 le_rfl : lo n ∈ tail n)

/-- TBE-OP-8613. There is a semiregular space that is not well-filtered. -/
theorem op8613 : FrontierMined.Curated100Frontier8613 :=
  ⟨Space, inferInstance, semiregularSpace, not_wellFilteredSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8613

end
end _Consolidated_021

-- Source: TbeOp8641.lean
section _Consolidated_022

/-!
# Every biconnected space is well-filtered

TBE-OP-8641 asks for a biconnected space that is not well-filtered. There is none
(`TopologyByExample.BiconnectedSpace.wellFilteredSpace`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8641

/-- TBE-OP-8641. A biconnected space is well-filtered. -/
theorem op8641 : ¬FrontierMined.Curated100Frontier8641 := by
  rintro ⟨X, _, _, h⟩
  exact h BiconnectedSpace.wellFilteredSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp8641

end
end _Consolidated_022

-- Source: TbeOp8654.lean
section _Consolidated_023

/-!
# A countably compact functionally Hausdorff space that is not Baire (TBE-OP-8654)

The space `TopologyByExample.EventuallyConstantOmegaOneENat.Pt` of eventually constant functions
`ω₁ → ℕ∞` is sequentially compact (hence countably compact) and not Baire. It is functionally
Hausdorff, since the identity onto the topology of pointwise convergence, a subspace of a product
of copies of the completely regular space `ℕ∞`, is a continuous injection.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.EventuallyConstantOmegaOneENat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8654

/-- `Curated100Frontier8654` holds: the space of eventually constant functions `ω₁ → ℕ∞` is
countably compact, functionally Hausdorff, and not Baire. -/
theorem curated100Frontier8654 : OpenProblems.FrontierMined.Curated100Frontier8654 := by
  have := seqCompactSpace
  exact ⟨Pt, inferInstance, inferInstance, functionallyHausdorffSpace, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8654

end
end _Consolidated_023

-- Source: TbeOp8655.lean
section _Consolidated_024

/-!
# A countably compact Urysohn space that is not Baire (TBE-OP-8655)

The witness and its properties are in `TopologyByExample.Spaces.EventuallyConstantOmegaOneENat`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.EventuallyConstantOmegaOneENat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8655

/-- `TBE-OP-8655` has a positive answer. -/
theorem curated100Frontier8655 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8655 := by
  have := seqCompactSpace
  exact ⟨Pt, inferInstance, inferInstance, t25Space, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8655

end
end _Consolidated_024

-- Source: TbeOp8676.lean
section _Consolidated_025

/-!
# TBE-OP-8676

A large power of a Hausdorff strongly connected space is
Hausdorff, strongly connected, and of cardinality above `2 ^ 𝔠`.

The witness and lemmas are in `TopologyByExample.StronglyConnectedPower`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal
open TopologyByExample.StronglyConnectedPower

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8676

/-- `Curated100Frontier8676` holds: a large power of a Hausdorff strongly connected space is
Hausdorff, strongly connected, and of cardinality above `2 ^ 𝔠`. -/
theorem curated100Frontier8676 : OpenProblems.FrontierMined.Curated100Frontier8676 := by
  have := HewittBernsteinTPD.stronglyConnectedSpace
  have := HewittBernsteinTPD.t2Space
  exact ⟨Power, inferInstance, stronglyConnectedSpace_pi, inferInstance,
    not_le.2 two_pow_continuum_lt_mk_power⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8676

end
end _Consolidated_025

-- Source: TbeOp8685.lean
section _Consolidated_026

/-!
# A locally arc connected space with unique sequential limits that is not KC (TBE-OP-8685)

The suspension `TopologyByExample.IntervalSuspension.Pt` of continuum many open intervals is
locally arc connected and has unique sequential limits, but is not KC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.IntervalSuspension

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8685

/-- `Curated100Frontier8685` holds: the suspension of uncountably many spines, with countable
exceptions at the bottom pole and finite exceptions at the top pole, is locally arc connected,
has unique sequential limits, and is not KC. -/
theorem curated100Frontier8685 : OpenProblems.FrontierMined.Curated100Frontier8685 :=
  ⟨Pt, inferInstance, locallyArcConnectedSpace, uniqueSequentialLimitsSpace, notKCSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8685

end
end _Consolidated_026

-- Source: TbeOp8686.lean
section _Consolidated_027

/-!
# A locally path connected space with unique sequential limits that is not KC (TBE-OP-8686)

The strand space (`TopologyByExample.Strands`) is locally path connected, has unique
sequential limits, and is not KC.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8686

/-- `Curated100Frontier8686` holds: the strand space is locally path connected, has unique
sequential limits, and is not KC. -/
theorem curated100Frontier8686 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8686 :=
  ⟨Strands, inferInstance, inferInstance, inferInstance, Strands.not_kcSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8686

end
end _Consolidated_027

-- Source: TbeOp8692.lean
section _Consolidated_028

/-!
# A KC, locally arc connected space that is not Hausdorff (TBE-OP-8692)

The space is the one-point compactification of `E = ℕ → ℝ` with the product topology.

* `E` is first countable and Hausdorff, so its one-point compactification is KC.
* A compact neighbourhood of `0` in `E` would contain a line `c ↦ c • eₙ` in a coordinate `n`
  outside a finite set, which is unbounded in that coordinate; so `E` is not locally compact and
  `∞` cannot be separated from `0`.
* Near a point of `E`, products of balls in finitely many coordinates are convex, hence arc
  connected (segments are injective paths).
* A neighbourhood of `∞` is `{∞} ∪ (E \ K)` with `K` compact and closed. From a point `y ∉ K`, the
  ray that moves only coordinate `m` stays out of `K` once `m` avoids a finite set of coordinates
  determining a neighbourhood of `y` missing `K`, and it tends to `∞` because `K` is bounded in
  coordinate `m`. Two such rays in different coordinates, chosen away from a coordinate where
  their starting points differ, meet only at `∞`; joining them gives an injective path.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology OnePoint unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8692

open TopologyByExample.InjectivePathConcat

/-- The countable power of the real line. -/
abbrev E : Type := ℕ → ℝ

/-! ### Rays to infinity -/

/-- The ray from `y` moving coordinate `m` by `t`. -/
def ray (y : E) (m : ℕ) (t : ℝ) : E := Function.update y m (y m + t)

theorem ray_apply_of_ne {y : E} {m i : ℕ} (h : i ≠ m) (t : ℝ) : ray y m t i = y i :=
  Function.update_of_ne h _ _

theorem ray_apply_self (y : E) (m : ℕ) (t : ℝ) : ray y m t m = y m + t :=
  Function.update_self _ _ _

theorem continuous_ray (y : E) (m : ℕ) : Continuous (ray y m) :=
  continuous_const.update m (continuous_const.add continuous_id)

/-- The reparametrisation `[0, 1) → [0, ∞)`. -/
noncomputable def stretch (s : ℝ) : ℝ := s / (1 - s)

/-- The ray from `y` in coordinate `m`, parametrised by the unit interval and ending at `∞`. -/
noncomputable def rayFun (y : E) (m : ℕ) (s : I) : OnePoint E :=
  if (s : ℝ) = 1 then ∞ else ↑(ray y m (stretch s))

theorem continuous_rayFun (y : E) (m : ℕ) : Continuous (rayFun y m) := by
  refine continuous_iff_continuousAt.2 fun s ↦ ?_
  by_cases hs : (s : ℝ) = 1
  · have hs1 : s = 1 := Subtype.ext hs
    subst hs1
    have hval : rayFun y m 1 = ∞ := by simp [rayFun]
    rw [ContinuousAt, hval]
    refine (hasBasis_nhds_infty).tendsto_right_iff.2 fun C ⟨_, hCk⟩ ↦ ?_
    obtain ⟨B, hB⟩ := (hCk.image (continuous_apply m)).bddAbove
    set R : ℝ := max (B - y m) 0 + 1 with hR
    have hRpos : 0 < R := by positivity
    have hc : R / (R + 1) < 1 := by
      rw [div_lt_one (by linarith)]
      linarith
    filter_upwards [(continuous_subtypeVal.tendsto (1 : I)).eventually (lt_mem_nhds hc)]
      with s hs'
    by_cases h1 : (s : ℝ) = 1
    · simp [rayFun, h1]
    · refine Or.inl ⟨ray y m (stretch s), fun hC ↦ ?_, by simp [rayFun, h1]⟩
      have hle := hB ⟨_, hC, rfl⟩
      simp only [ray_apply_self] at hle
      have hs1 : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 h1
      have hpos : 0 < 1 - (s : ℝ) := by linarith
      have hstr : R < stretch s := by
        rw [stretch, lt_div_iff₀ hpos]
        rw [div_lt_iff₀ (by linarith)] at hs'
        linarith
      have : B - y m ≤ max (B - y m) 0 := le_max_left _ _
      linarith
  · have hopen : IsOpen {t : I | (t : ℝ) ≠ 1} :=
      (isClosed_singleton.preimage continuous_subtypeVal).isOpen_compl
    have heq : (fun t : I ↦ (↑(ray y m (stretch t)) : OnePoint E)) =ᶠ[𝓝 s] rayFun y m := by
      filter_upwards [hopen.mem_nhds hs] with t ht
      simp [rayFun, ht]
    refine ContinuousAt.congr ?_ heq
    refine continuous_coe.continuousAt.comp ((continuous_ray y m).continuousAt.comp ?_)
    exact continuousAt_subtypeVal.div (continuousAt_const.sub continuousAt_subtypeVal)
      (sub_ne_zero.2 (Ne.symm hs))

/-- The ray from `y` in coordinate `m`, as a path ending at `∞`. -/
noncomputable def rayPath (y : E) (m : ℕ) : Path (↑y : OnePoint E) ∞ where
  toFun := rayFun y m
  continuous_toFun := continuous_rayFun y m
  source' := by simp [rayFun, ray, stretch]
  target' := by simp [rayFun]

theorem rayFun_eq_infty {y : E} {m : ℕ} {s : I} : rayFun y m s = ∞ ↔ s = 1 := by
  constructor
  · intro h
    by_contra hs
    have hs' : (s : ℝ) ≠ 1 := fun h' ↦ hs (Subtype.ext h')
    simp [rayFun, hs'] at h
  · rintro rfl
    simp [rayFun]

theorem rayPath_injective (y : E) (m : ℕ) : Function.Injective (rayPath y m) := by
  intro s t hst
  change rayFun y m s = rayFun y m t at hst
  by_cases hs : (s : ℝ) = 1
  · exact (Subtype.ext hs).trans (rayFun_eq_infty.1 (hst ▸ rayFun_eq_infty.2 (Subtype.ext hs))).symm
  by_cases ht : (t : ℝ) = 1
  · exact absurd (rayFun_eq_infty.1 (hst.symm ▸ rayFun_eq_infty.2 (Subtype.ext ht) :
      rayFun y m s = ∞)) fun h ↦ hs (congrArg Subtype.val h)
  simp only [rayFun, hs, ht, ite_false] at hst
  have := congrFun (OnePoint.coe_injective hst) m
  simp only [ray_apply_self, add_right_inj, stretch] at this
  have hs1 : 0 < 1 - (s : ℝ) := by linarith [lt_of_le_of_ne s.property.2 hs]
  have ht1 : 0 < 1 - (t : ℝ) := by linarith [lt_of_le_of_ne t.property.2 ht]
  rw [div_eq_div_iff hs1.ne' ht1.ne'] at this
  exact Subtype.ext (by linarith)

/-- A point outside a closed set has a neighbourhood, determined by finitely many coordinates,
missing the set. -/
theorem exists_finite_avoid {K : Set E} (hK : IsClosed K) {y : E} (hy : y ∉ K) :
    ∃ J : Set ℕ, J.Finite ∧ ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ K := by
  have h := hK.isOpen_compl.mem_nhds hy
  rw [nhds_pi, Filter.mem_pi] at h
  obtain ⟨J, hJ, t, ht, hsub⟩ := h
  refine ⟨J, hJ, fun z hz ↦ hsub fun i hi ↦ ?_⟩
  rw [hz i hi]
  exact mem_of_mem_nhds (ht i)

/-- A ray in a coordinate outside such a finite set stays out of the closed set. -/
theorem rayFun_mem {U : Set (OnePoint E)} (hU : ∞ ∈ U) {y : E} {J : Set ℕ}
    (hJ : ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ (((↑) : E → OnePoint E) ⁻¹' U)ᶜ) {m : ℕ}
    (hm : m ∉ J) (s : I) : rayFun y m s ∈ U := by
  by_cases hs : (s : ℝ) = 1
  · simpa [rayFun, hs] using hU
  · simp only [rayFun, hs, ite_false]
    have := hJ (ray y m (stretch s)) fun i hi ↦ ray_apply_of_ne (fun (h : i = m) ↦ hm (h ▸ hi)) _
    simpa using this

/-! ### The space -/

/-- Every neighbourhood of `∞` that is open is injectively path connected. -/
theorem injectivelyPathConnectedSpace_of_infty {U : Set (OnePoint E)} (hUo : IsOpen U)
    (hU : ∞ ∈ U) :
    TopologyByExample.InjectivelyPathConnectedSpace U := by
  have hK : IsClosed (((↑) : E → OnePoint E) ⁻¹' U)ᶜ := ((isOpen_iff_of_mem hU).1 hUo).1
  have havoid : ∀ y : E, (y : OnePoint E) ∈ U → ∃ J : Set ℕ, J.Finite ∧
      ∀ z : E, (∀ i ∈ J, z i = y i) → z ∉ (((↑) : E → OnePoint E) ⁻¹' U)ᶜ :=
    fun y hy ↦ exists_finite_avoid hK (by simpa using hy)
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  induction p using OnePoint.rec with
  | infty =>
    induction q using OnePoint.rec with
    | infty => exact (hpq rfl).elim
    | coe b =>
      obtain ⟨J, hJ, hJb⟩ := havoid b hq
      obtain ⟨m, hm⟩ := hJ.infinite_compl.nonempty
      refine ⟨toSub (p := ⟨(∞ : OnePoint E), hp⟩) (q := ⟨(b : OnePoint E), hq⟩) (rayPath b m).symm
        (fun s ↦ rayFun_mem hU hJb hm _), toSub_injective _ ?_⟩
      exact (rayPath_injective b m).comp symm_involutive.injective
  | coe a =>
    induction q using OnePoint.rec with
    | infty =>
      obtain ⟨J, hJ, hJa⟩ := havoid a hp
      obtain ⟨m, hm⟩ := hJ.infinite_compl.nonempty
      exact ⟨toSub (p := ⟨(a : OnePoint E), hp⟩) (q := ⟨(∞ : OnePoint E), hq⟩) (rayPath a m)
        (fun s ↦ rayFun_mem hU hJa hm _), toSub_injective _ (rayPath_injective a m)⟩
    | coe b =>
      have hab : a ≠ b := fun h ↦ hpq (by subst h; rfl)
      obtain ⟨j, hj⟩ : ∃ j, a j ≠ b j := by
        by_contra h
        push Not at h
        exact hab (funext h)
      obtain ⟨Ja, hJa, hJa'⟩ := havoid a hp
      obtain ⟨Jb, hJb, hJb'⟩ := havoid b hq
      obtain ⟨m, hm⟩ := (hJa.insert j).infinite_compl.nonempty
      obtain ⟨m', hm'⟩ := (hJb.insert j).infinite_compl.nonempty
      have hm1 : m ∉ Ja := fun h ↦ hm (Or.inr h)
      have hm2 : m ≠ j := fun h ↦ hm (Or.inl h)
      have hm1' : m' ∉ Jb := fun h ↦ hm' (Or.inr h)
      have hm2' : m' ≠ j := fun h ↦ hm' (Or.inl h)
      let γ := (rayPath a m).trans (rayPath b m').symm
      have hγU : ∀ s, γ s ∈ U := by
        intro s
        simp only [γ, Path.trans_apply]
        split_ifs
        · exact rayFun_mem hU hJa' hm1 _
        · exact rayFun_mem hU hJb' hm1' _
      refine ⟨toSub (p := ⟨(a : OnePoint E), hp⟩) (q := ⟨(b : OnePoint E), hq⟩) γ hγU,
        toSub_injective _ ?_⟩
      refine TopologyByExample.InjectivePathConcat.injective_trans _ _ (rayPath_injective a m)
        ((rayPath_injective b m').comp symm_involutive.injective) fun s t hst ↦ ?_
      change rayFun a m s = rayFun b m' (σ t) at hst
      by_cases hs : (s : ℝ) = 1
      · have hs1 : s = 1 := Subtype.ext hs
        refine ⟨hs1, ?_⟩
        have h1 : rayFun b m' (σ t) = ∞ := hst ▸ rayFun_eq_infty.2 hs1
        have := rayFun_eq_infty.1 h1
        rw [← symm_zero] at this
        exact symm_involutive.injective this
      · by_cases ht : ((σ t : I) : ℝ) = 1
        · exact absurd (rayFun_eq_infty.1 (hst ▸ rayFun_eq_infty.2 (Subtype.ext ht))) fun h ↦
            hs (congrArg Subtype.val h)
        · simp only [rayFun, hs, ht, ite_false] at hst
          have := congrFun (OnePoint.coe_injective hst) j
          rw [ray_apply_of_ne (Ne.symm hm2), ray_apply_of_ne (Ne.symm hm2')] at this
          exact (hj this).elim

/-- Products of finitely many coordinate balls are injectively path connected. -/
theorem injectivelyPathConnectedSpace_pi {J : Set ℕ} {x : E} {ε : ℕ → ℝ} :
    TopologyByExample.InjectivelyPathConnectedSpace
      (((↑) : E → OnePoint E) '' J.pi fun i ↦ Metric.ball (x i) (ε i)) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  obtain ⟨_, a, ha, rfl⟩ := p
  obtain ⟨_, b, hb, rfl⟩ := q
  have hab : b - a ≠ 0 := sub_ne_zero.2 fun h ↦ hpq (by subst h; rfl)
  let γ : Path (↑a : OnePoint E) ↑b :=
    { toFun := fun s ↦ ↑(a + (s : ℝ) • (b - a))
      continuous_toFun := continuous_coe.comp (by fun_prop)
      source' := by simp
      target' := by simp }
  refine ⟨toSub γ (fun s ↦ ⟨_, fun i hi ↦ ?_, rfl⟩), toSub_injective _ ?_⟩
  · simpa using (convex_ball (x i) (ε i)).add_smul_sub_mem (ha i hi) (hb i hi) s.property
  · intro s t hst
    have h := OnePoint.coe_injective hst
    simp only [add_right_inj] at h
    exact Subtype.ext (smul_left_injective ℝ hab h)

/-- The one-point compactification of `E` is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace :
    TopologyByExample.LocallyInjectivelyPathConnectedSpace (OnePoint E) := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty => exact ⟨U, hU, hx, subset_rfl, injectivelyPathConnectedSpace_of_infty hU hx⟩
  | coe x =>
    have h : ((↑) : E → OnePoint E) ⁻¹' U ∈ 𝓝 x := (hU.preimage continuous_coe).mem_nhds hx
    rw [nhds_pi, Filter.mem_pi] at h
    obtain ⟨J, hJ, t, ht, hsub⟩ := h
    have hε : ∀ i, ∃ ε > 0, Metric.ball (x i) ε ⊆ t i := fun i ↦ Metric.mem_nhds_iff.1 (ht i)
    choose ε hεpos hεt using hε
    refine ⟨_, isOpen_image_coe.2 (isOpen_set_pi hJ fun i _ ↦ Metric.isOpen_ball),
      ⟨x, fun i _ ↦ Metric.mem_ball_self (hεpos i), rfl⟩, ?_, injectivelyPathConnectedSpace_pi⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hsub fun i hi ↦ hεt i (hz i hi)

/-- The one-point compactification of `E` is not Hausdorff. -/
theorem not_t2Space : ¬ T2Space (OnePoint E) := by
  intro _
  have : LocallyCompactSpace E := OnePoint.locallyCompactSpace_of_onePoint
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (0 : E)
  rw [nhds_pi, Filter.mem_pi] at hKn
  obtain ⟨J, hJ, t, ht, hsub⟩ := hKn
  obtain ⟨n, hn⟩ := hJ.infinite_compl.nonempty
  obtain ⟨B, hB⟩ := (hK.image (continuous_apply n)).bddAbove
  have hmem : (Pi.single n (B + 1) : E) ∈ K := hsub fun i hi ↦ by
    rw [Pi.single_eq_of_ne (fun (h : i = n) ↦ hn (h ▸ hi))]
    exact mem_of_mem_nhds (ht i)
  have := hB ⟨_, hmem, rfl⟩
  simp at this
  linarith

/-- TBE-OP-8692 has a positive answer. -/
theorem curated100Frontier8692 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8692 :=
  have : KCSpace (OnePoint E) := TopologyByExample.OnePoint.kcSpace_of_t2_of_firstCountable
  ⟨OnePoint E, inferInstance, this, .of_kcSpace locallyInjectivelyPathConnectedSpace, not_t2Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8692

end
end _Consolidated_028

-- Source: TbeOp8697.lean
section _Consolidated_029

/-!
# A locally arc connected space with unique sequential limits without KC square (TBE-OP-8697)

There is a locally arc connected space with unique sequential limits that does not have a KC
square.

Let `H ⊆ ℂ` consist of `0` and the open segments `{t (1 + i / (n + 1)) | 0 < t < 1}`, `n ∈ ℕ`: a
fan of spines whose directions converge to the missing spine along the real axis. The space is the
one-point compactification `H ∪ {∞}`.

* `H` is not locally compact at `0`: the points `c (1 + i / (n + 1))` of a small neighbourhood
  of `0` converge in `ℂ` to the point `c ∉ H`. Hence the compact space `H ∪ {∞}` is not Hausdorff,
  and so its square is not KC.
* `H` is Hausdorff, hence KC, so its one-point compactification has unique sequential limits.
* Local arc connectedness. At `0`, the traces of the balls on `H` are unions of segments through
  `0`; at another point, a small convex neighbourhood meets `H` in an open segment of its spine. At
  `∞`, a neighbourhood contains the complement of a compact `K ⊆ H`; enlarge `K` to the compact
  set `{s z | z ∈ K ∪ {0}, 0 ≤ s ≤ 1}`. The rest of `H` is then closed upwards along each spine,
  so each of its points runs up its spine to `∞`, and two points on different spines are joined
  through `∞`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8697

namespace SpineFan

/-- The point at parameter `t` of the `n`th spine. -/
def sp (n : ℕ) (t : ℝ) : ℂ := ⟨t, t / (n + 1)⟩

@[simp] theorem sp_re (n : ℕ) (t : ℝ) : (sp n t).re = t := rfl

@[simp] theorem sp_im (n : ℕ) (t : ℝ) : (sp n t).im = t / (n + 1) := rfl

theorem sp_eq_smul (n : ℕ) (t : ℝ) : sp n t = t • sp n 1 := by
  apply Complex.ext <;> simp [sp, div_eq_mul_inv]

theorem sp_zero (n : ℕ) : sp n 0 = 0 := by
  apply Complex.ext <;> simp [sp]

theorem sp_inj {n m : ℕ} {t s : ℝ} (ht : 0 < t) (h : sp n t = sp m s) : n = m ∧ t = s := by
  have hre : t = s := by simpa using congrArg Complex.re h
  subst hre
  have him : t / (n + 1) = t / (m + 1) := by simpa using congrArg Complex.im h
  rw [div_eq_div_iff (by positivity) (by positivity)] at him
  have : (n : ℝ) = m := by nlinarith
  exact ⟨by exact_mod_cast this, rfl⟩

theorem continuous_sp (n : ℕ) : Continuous (sp n) := by
  have : sp n = fun t : ℝ ↦ t • sp n 1 := funext (sp_eq_smul n)
  rw [this]
  exact continuous_id.smul continuous_const

/-- The underlying set: `0` and the open spines. -/
def Hs : Set ℂ := {z | z = 0 ∨ ∃ n : ℕ, ∃ t : ℝ, 0 < t ∧ t < 1 ∧ z = sp n t}

theorem mem_Hs_iff {z : ℂ} : z ∈ Hs ↔ ∃ n : ℕ, ∃ t : ℝ, 0 ≤ t ∧ t < 1 ∧ z = sp n t := by
  constructor
  · rintro (rfl | ⟨n, t, ht0, ht1, rfl⟩)
    · exact ⟨0, 0, le_rfl, one_pos, (sp_zero 0).symm⟩
    · exact ⟨n, t, ht0.le, ht1, rfl⟩
  · rintro ⟨n, t, ht0, ht1, rfl⟩
    rcases ht0.eq_or_lt with h | h
    · exact Or.inl (h ▸ sp_zero n)
    · exact Or.inr ⟨n, t, h, ht1, rfl⟩

theorem sp_mem {n : ℕ} {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t < 1) : sp n t ∈ Hs :=
  mem_Hs_iff.2 ⟨n, t, ht0, ht1, rfl⟩

theorem smul_mem {z : ℂ} (hz : z ∈ Hs) {s : ℝ} (hs0 : 0 ≤ s) (hs1 : s ≤ 1) : s • z ∈ Hs := by
  obtain ⟨n, t, ht0, ht1, rfl⟩ := mem_Hs_iff.1 hz
  rw [sp_eq_smul, smul_smul, ← sp_eq_smul]
  exact sp_mem (mul_nonneg hs0 ht0) (by nlinarith)

/-- The fan. -/
abbrev H : Type := ↥Hs

/-- The origin of the fan. -/
def o : H := ⟨0, Or.inl rfl⟩

/-! ### Failure of local compactness and of the KC square -/

theorem norm_sp_le {n : ℕ} {t : ℝ} (ht : 0 ≤ t) : ‖sp n t‖ ≤ 2 * t := by
  have h1 : ‖sp n t‖ ≤ |(sp n t).re| + |(sp n t).im| := Complex.norm_le_abs_re_add_abs_im _
  have h2 : |t / (n + 1)| ≤ t := by
    rw [abs_of_nonneg (by positivity)]
    exact div_le_self ht (by linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)])
  simp only [sp_re, sp_im, abs_of_nonneg ht] at h1
  linarith

theorem tendsto_sp (c : ℝ) : Tendsto (fun n : ℕ ↦ sp n c) atTop (𝓝 (c : ℂ)) := by
  rw [tendsto_iff_norm_sub_tendsto_zero]
  have he (n : ℕ) : ‖sp n c - c‖ = |c| / (n + 1) := by
    have : sp n c - c = ((c / (n + 1) : ℝ) : ℂ) * Complex.I := by
      apply Complex.ext
      · simp only [sp, Complex.sub_re, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
          Complex.I_re, Complex.I_im]
        ring
      · simp only [sp, Complex.sub_im, Complex.ofReal_im, sub_zero, Complex.mul_im,
          Complex.ofReal_re, Complex.I_im, mul_one, Complex.I_re, mul_zero, add_zero]
    rw [this, norm_mul, Complex.norm_I, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_div,
      abs_of_pos (by positivity : (0 : ℝ) < n + 1)]
  simp_rw [he]
  have h := (tendsto_const_div_atTop_nhds_zero_nat |c|).comp (tendsto_add_atTop_nat 1)
  refine h.congr fun n ↦ ?_
  simp

theorem real_notMem {c : ℝ} (hc : c ≠ 0) : (c : ℂ) ∉ Hs := by
  intro h
  obtain ⟨n, t, ht0, -, he⟩ := mem_Hs_iff.1 h
  have hre : c = t := by simpa using congrArg Complex.re he
  have him : (0 : ℝ) = t / (n + 1) := by simpa using congrArg Complex.im he
  rw [eq_comm, div_eq_zero_iff] at him
  rcases him with h0 | h0
  · exact hc (hre.trans h0)
  · linarith [(n.cast_nonneg : (0 : ℝ) ≤ n)]

theorem not_t2Space : ¬ T2Space (OnePoint H) := by
  intro _
  obtain ⟨U, V, hU, hV, h0U, hinfV, hUV⟩ := t2_separation (coe_ne_infty o)
  rw [isOpen_iff_of_mem hinfV] at hV
  have hUK : ((↑) ⁻¹' U : Set H) ⊆ ((↑) ⁻¹' V : Set H)ᶜ := fun x hx hxV ↦
    hUV.le_bot ⟨hx, hxV⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (hU.preimage continuous_coe) o h0U
  set c : ℝ := min (ε / 4) (1 / 2)
  have hc0 : 0 < c := lt_min (by positivity) (by norm_num)
  have hc1 : c < 1 := (min_le_right _ _).trans_lt (by norm_num)
  have hK : IsCompact (Subtype.val '' ((↑) ⁻¹' V : Set H)ᶜ) := hV.2.image continuous_subtypeVal
  have hmem (n : ℕ) : sp n c ∈ Subtype.val '' ((↑) ⁻¹' V : Set H)ᶜ := by
    refine ⟨⟨sp n c, sp_mem hc0.le hc1⟩, hUK (hball ?_), rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist (sp n c) 0 < ε
    rw [dist_zero_right]
    calc ‖sp n c‖ ≤ 2 * c := norm_sp_le hc0.le
      _ ≤ 2 * (ε / 4) := by gcongr; exact min_le_left _ _
      _ < ε := by linarith
  have hlim := hK.isClosed.mem_of_tendsto (tendsto_sp c) (Eventually.of_forall hmem)
  obtain ⟨y, -, hy⟩ := hlim
  exact real_notMem hc0.ne' (hy ▸ y.property)

theorem not_kcSquare : ¬ KCSquare (OnePoint H) := fun _ ↦
  not_t2Space (t2Space_of_compactSpace_of_kcSquare)

theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace (OnePoint H) := by
  have : KCSpace H := kcSpace_of_t2Space
  exact uniqueSequentialLimitsSpace_onePoint_of_kcSpace

/-! ### Local arc connectedness of the fan -/

/-- Near the origin, the fan is star-shaped. -/
theorem exists_origin {U : Set H} (hU : IsOpen U) (hx : o ∈ U) :
    ∃ V : Set H, IsOpen V ∧ o ∈ V ∧ V ⊆ U ∧ ArcConnectedSpace V := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU o hx
  refine ⟨Metric.ball o ε, Metric.isOpen_ball, Metric.mem_ball_self hε, hball, ?_⟩
  have hstar : StarConvex ℝ 0 (Subtype.val '' Metric.ball o ε) := by
    intro y hy c d _ hd hcd
    obtain ⟨w, hw, rfl⟩ := hy
    have he : c • (0 : ℂ) + d • w.val = d • w.val := by simp
    rw [he]
    refine ⟨⟨d • w.val, smul_mem w.property hd (by linarith)⟩, ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq] at hw ⊢
    change dist w.val 0 < ε at hw
    change dist (d • w.val) 0 < ε
    rw [dist_zero_right] at hw ⊢
    rw [norm_smul, Real.norm_of_nonneg hd]
    nlinarith [norm_nonneg w.val]
  have := injectivelyPathConnectedSpace_of_starConvex hstar
  exact (Homeomorph.arcConnectedSpace_iff (IsEmbedding.subtypeVal.homeomorphImage _)).mpr
    .of_injectivelyPathConnectedSpace

/-- Near a point of a spine, the fan is an open segment of that spine. -/
theorem exists_window {n : ℕ} {s : ℝ} (hs0 : 0 < s) (hs1 : s < 1) {U : Set H} (hU : IsOpen U)
    (hx : (⟨sp n s, sp_mem hs0.le hs1⟩ : H) ∈ U) :
    ∃ V : Set H, IsOpen V ∧ (⟨sp n s, sp_mem hs0.le hs1⟩ : H) ∈ V ∧ V ⊆ U ∧
      ArcConnectedSpace V := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hx
  obtain ⟨δ, hδ, hδε⟩ := Metric.continuous_iff.1 (continuous_sp n) s ε hε
  set a := max (s / 2) (s - δ / 2) with ha
  set b := min ((1 + s) / 2) (s + δ / 2) with hb
  have ha0 : 0 < a := lt_max_of_lt_left (by linarith)
  have hb1 : b < 1 := min_lt_of_left_lt (by linarith)
  have has : a < s := max_lt (by linarith) (by linarith)
  have hsb : s < b := lt_min (by linarith) (by linarith)
  let O : Set ℂ := {z | ((n : ℝ) + 1 / 2) * z.im < z.re ∧ z.re < ((n : ℝ) + 3 / 2) * z.im ∧
    a < z.re ∧ z.re < b}
  have hO : IsOpen O := by
    simp only [O, ofPred_and]
    exact (isOpen_lt (by fun_prop) (by fun_prop)).inter ((isOpen_lt (by fun_prop)
      (by fun_prop)).inter ((isOpen_lt (by fun_prop) (by fun_prop)).inter
      (isOpen_lt (by fun_prop) (by fun_prop))))
  have hsp (t : ℝ) (hat : a < t) (htb : t < b) : sp n t ∈ O := by
    have ht : 0 < t := ha0.trans hat
    have hn : (0 : ℝ) < n + 1 := by positivity
    refine ⟨?_, ?_, hat, htb⟩
    · rw [sp_im, sp_re, mul_div_assoc', div_lt_iff₀ hn]
      nlinarith
    · rw [sp_im, sp_re, mul_div_assoc', lt_div_iff₀ hn]
      nlinarith
  have hchar (z : ℂ) (hz : z ∈ Hs) (hzO : z ∈ O) : ∃ t, a < t ∧ t < b ∧ z = sp n t := by
    obtain ⟨h1, h2, hza, hzb⟩ := hzO
    rcases hz with rfl | ⟨m, t, ht0, -, rfl⟩
    · simp only [Complex.zero_re] at hza
      linarith
    have hm : (0 : ℝ) < m + 1 := by positivity
    rw [sp_im, sp_re, mul_div_assoc', div_lt_iff₀ hm] at h1
    rw [sp_im, sp_re, mul_div_assoc', lt_div_iff₀ hm] at h2
    have h3 : (n : ℝ) < m + 1 := by nlinarith
    have h4 : (m : ℝ) < n + 1 := by nlinarith
    have h5 : n < m + 1 := by exact_mod_cast h3
    have h6 : m < n + 1 := by exact_mod_cast h4
    have hnm : m = n := by omega
    subst hnm
    exact ⟨t, hza, hzb, rfl⟩
  refine ⟨Subtype.val ⁻¹' O, hO.preimage continuous_subtypeVal, hsp s has hsb, ?_, ?_⟩
  · intro z hz
    obtain ⟨t, hat, htb, he⟩ := hchar z.val z.property hz
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq]
    change dist z.val (sp n s) < ε
    rw [he]
    refine hδε t ?_
    rw [Real.dist_eq, abs_lt]
    constructor
    · linarith [le_max_right (s / 2) (s - δ / 2)]
    · linarith [min_le_right ((1 + s) / 2) (s + δ / 2)]
  · have heq : Subtype.val '' (Subtype.val ⁻¹' O : Set H) =
        LinearMap.toSpanSingleton ℝ ℂ (sp n 1) '' Ioo a b := by
      rw [Subtype.image_preimage_coe]
      ext z
      constructor
      · rintro ⟨hz, hzO⟩
        obtain ⟨t, hat, htb, rfl⟩ := hchar z hz hzO
        exact ⟨t, ⟨hat, htb⟩, (sp_eq_smul n t).symm⟩
      · rintro ⟨t, ⟨hat, htb⟩, rfl⟩
        have he : LinearMap.toSpanSingleton ℝ ℂ (sp n 1) t = sp n t :=
          (sp_eq_smul n t).symm
        rw [he]
        exact ⟨sp_mem (ha0.trans hat).le (htb.trans hb1), hsp t hat htb⟩
    have hconv : Convex ℝ (Subtype.val '' (Subtype.val ⁻¹' O : Set H)) := by
      rw [heq]
      exact (convex_Ioo a b).linear_image _
    have := injectivelyPathConnectedSpace_of_convex hconv
    exact (Homeomorph.arcConnectedSpace_iff (IsEmbedding.subtypeVal.homeomorphImage _)).mpr
      .of_injectivelyPathConnectedSpace

/-- The fan is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace H := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases x.property with h0 | ⟨n, s, hs0, hs1, he⟩
  · have hxo : x = o := Subtype.ext h0
    subst hxo
    exact exists_origin hU hx
  · have hxs : x = ⟨sp n s, sp_mem hs0.le hs1⟩ := Subtype.ext he
    subst hxs
    exact exists_window hs0 hs1 hU hx

/-! ### Arcs through the point at infinity -/

/-- The `n`th spine in the one-point compactification, reaching `∞` at time `1`. -/
def g (n : ℕ) (t : ℝ) : OnePoint H :=
  if h : t < 1 then ((⟨sp n (max t 0), sp_mem (le_max_right _ _) (max_lt h one_pos)⟩ : H) :
    OnePoint H) else ∞

theorem g_of_lt {n : ℕ} {t : ℝ} (h0 : 0 ≤ t) (h : t < 1) :
    g n t = ((⟨sp n t, sp_mem h0 h⟩ : H) : OnePoint H) := by
  simp only [g, h, ↓reduceDIte, max_eq_left h0]

theorem g_eq_infty_iff {n : ℕ} {t : ℝ} : g n t = ∞ ↔ 1 ≤ t := by
  unfold g
  split_ifs with h
  · simp only [coe_ne_infty, false_iff, not_le]
    exact h
  · simp only [true_iff]
    exact not_lt.1 h

theorem g_one (n : ℕ) : g n 1 = ∞ := g_eq_infty_iff.2 le_rfl

theorem sp_one_notMem (n : ℕ) : sp n 1 ∉ Hs := by
  intro h
  obtain ⟨m, t, -, ht1, he⟩ := mem_Hs_iff.1 h
  exact ht1.ne (sp_inj one_pos he).2.symm

theorem continuous_g (n : ℕ) : Continuous (g n) := by
  have hc : Continuous fun t : ℝ ↦ sp n (max t 0) :=
    (continuous_sp n).comp (continuous_id.max continuous_const)
  rw [continuous_iff_continuousAt]
  intro t
  rcases lt_trichotomy t 1 with ht | rfl | ht
  · have hon : ContinuousOn (g n) (Iio 1) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have he : (Iio (1 : ℝ)).domRestrict (g n) = fun u ↦ ((⟨sp n (max u.val 0),
          sp_mem (le_max_right _ _) (max_lt u.property one_pos)⟩ : H) : OnePoint H) := by
        funext u
        have hu : (u : ℝ) < 1 := u.property
        change g n u = _
        simp only [g, hu, ↓reduceDIte]
      rw [he]
      exact continuous_coe.comp ((hc.comp continuous_subtypeVal).subtype_mk _)
    exact hon.continuousAt (isOpen_Iio.mem_nhds ht)
  · rw [ContinuousAt, g_one, hasBasis_nhds_infty.tendsto_right_iff]
    rintro K ⟨-, hK⟩
    have hKc : IsClosed (Subtype.val '' K) := (hK.image continuous_subtypeVal).isClosed
    have hnot : sp n 1 ∉ Subtype.val '' K := fun ⟨z, _, hz⟩ ↦ sp_one_notMem n (hz ▸ z.property)
    have h1 : ∀ᶠ t in 𝓝 (1 : ℝ), sp n t ∈ (Subtype.val '' K)ᶜ :=
      (continuous_sp n).continuousAt.eventually (hKc.isOpen_compl.mem_nhds hnot)
    have h2 : ∀ᶠ t in 𝓝 (1 : ℝ), (0 : ℝ) < t := lt_mem_nhds one_pos
    filter_upwards [h1, h2] with t ht1 ht2
    by_cases ht : t < 1
    · rw [g_of_lt ht2.le ht]
      exact Or.inl ⟨_, fun hK' ↦ ht1 ⟨_, hK', rfl⟩, rfl⟩
    · rw [g_eq_infty_iff.2 (not_lt.1 ht)]
      exact Or.inr rfl
  · have he : g n =ᶠ[𝓝 t] fun _ ↦ ∞ := by
      filter_upwards [lt_mem_nhds ht] with u hu
      exact g_eq_infty_iff.2 hu.le
    exact continuousAt_const.congr he.symm

/-- Two points of different spines, or of a spine and `∞`, only agree at `∞`. -/
theorem g_eq_g {n m : ℕ} {u v : ℝ} (hu : 0 < u) (hu1 : u < 1) (h : g n u = g m v) : n = m := by
  rw [g_of_lt hu.le hu1] at h
  have hv1 : v < 1 := by
    by_contra hv
    rw [g_eq_infty_iff.2 (not_lt.1 hv)] at h
    exact coe_ne_infty _ h
  unfold g at h
  simp only [hv1, ↓reduceDIte, coe_eq_coe, Subtype.mk.injEq] at h
  exact (sp_inj hu h).1

theorem g_injOn (n : ℕ) : InjOn (g n) (Icc 0 1) := by
  intro u hu v hv h
  rcases hu.2.lt_or_eq with hu1 | rfl
  · have hv1 : v < 1 := by
      by_contra hv'
      rw [g_eq_infty_iff.2 (not_lt.1 hv'), g_eq_infty_iff] at h
      linarith
    rw [g_of_lt hu.1 hu1, g_of_lt hv.1 hv1, coe_eq_coe, Subtype.mk.injEq] at h
    simpa using congrArg Complex.re h
  · rw [g_one, eq_comm, g_eq_infty_iff] at h
    exact le_antisymm hv.2 h |>.symm

theorem segment_mem_uIcc (a b : ℝ) (t : unitInterval) : Path.segment a b t ∈ uIcc a b := by
  rw [← segment_eq_uIcc, ← Path.range_segment]
  exact mem_range_self t

/-- The arc of the `n`th spine between the parameters `a` and `b`. -/
def seg (n : ℕ) (a b : ℝ) : Path (g n a) (g n b) := (Path.segment a b).map (continuous_g n)

theorem seg_apply (n : ℕ) (a b : ℝ) (t : unitInterval) : seg n a b t = g n (Path.segment a b t) :=
  rfl

theorem seg_injective {n : ℕ} {a b : ℝ} (ha : a ∈ Icc (0 : ℝ) 1) (hb : b ∈ Icc (0 : ℝ) 1)
    (hab : a ≠ b) : Function.Injective (seg n a b) := by
  intro s t h
  rw [seg_apply, seg_apply] at h
  have hsub : uIcc a b ⊆ Icc 0 1 := uIcc_subset_Icc ha hb
  exact Path.segment_injective_of_ne hab
    (g_injOn n (hsub (segment_mem_uIcc a b s)) (hsub (segment_mem_uIcc a b t)) h)

/-- An injective path whose values lie in a subspace gives an injective path of the subspace. -/
theorem exists_path_subtype {Y : Type*} [TopologicalSpace Y] {S : Set Y} {x y : S}
    (p : Path (x : Y) y) (hp : Function.Injective p) (h : ∀ t, p t ∈ S) :
    ∃ q : Path x y, Function.Injective q :=
  ⟨{ toFun := fun t ↦ ⟨p t, h t⟩
     continuous_toFun := p.continuous.subtype_mk h
     source' := Subtype.ext p.source
     target' := Subtype.ext p.target },
   fun _ _ e ↦ hp (congrArg Subtype.val e)⟩

/-- An injective path in `OnePoint H` is a closed embedding. -/
theorem isClosedEmbedding_of_injective_path {x y : OnePoint H} (p : Path x y)
    (hp : Function.Injective p) : IsClosedEmbedding p := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨p.continuous, hp, fun C hC ↦ ?_⟩
  have hK : IsCompact (p '' C) := hC.isCompact.image p.continuous
  have hpreClosed : IsClosed (((↑) : H → OnePoint H) ⁻¹' (p '' C)) := by
    rw [← isSeqClosed_iff_isClosed]
    intro u z hu hz
    choose t htC htu using hu
    obtain ⟨t₀, ht₀C, φ, hφ, hφt⟩ := hC.isCompact.isSeqCompact htC
    have h1 : Tendsto (fun n ↦ p (t (φ n))) atTop (𝓝 (p t₀)) :=
      (p.continuous.tendsto t₀).comp hφt
    have h2 : Tendsto (fun n ↦ p (t (φ n))) atTop (𝓝 (z : OnePoint H)) := by
      have : (fun n ↦ p (t (φ n))) = fun n ↦ (u (φ n) : OnePoint H) := funext fun n ↦ htu (φ n)
      rw [this]
      exact (continuous_coe.tendsto z).comp (hz.comp hφ.tendsto_atTop)
    exact ⟨t₀, ht₀C, uniqueSequentialLimitsSpace.eq_of_tendsto h1 h2⟩
  rw [← isOpen_compl_iff]
  by_cases hinf : ∞ ∈ p '' C
  · exact (isOpen_iff_of_notMem (not_not.mpr hinf)).mpr (by simpa using hpreClosed.isOpen_compl)
  · refine (isOpen_iff_of_mem hinf).mpr ⟨by simpa using hpreClosed.isOpen_compl, ?_⟩
    have hsub : p '' C ⊆ range ((↑) : H → OnePoint H) := fun w hw ↦
      OnePoint.ne_infty_iff_exists.mp fun h ↦ hinf (h ▸ hw)
    rw [preimage_compl, compl_compl]
    exact isOpenEmbedding_coe.isInducing.isCompact_iff.mpr (by
      rwa [image_preimage_eq_iff.mpr hsub])

/-- A set whose finite points run up their spines inside the set is arc connected. -/
theorem arcConnectedSpace_of_upward {V : Set (OnePoint H)}
    (hV : ∀ x ∈ V, x ≠ ∞ → ∃ n a, 0 < a ∧ a < 1 ∧ x = g n a ∧ ∀ b, a ≤ b → g n b ∈ V) :
    ArcConnectedSpace V := by
  have hseg {n : ℕ} {a b c : ℝ} (hc : ∀ d, c ≤ d → g n d ∈ V) (hca : c ≤ a) (hcb : c ≤ b)
      (t : unitInterval) : seg n a b t ∈ V := by
    rw [seg_apply]
    apply hc
    have := segment_mem_uIcc a b t
    exact le_trans (le_min hca hcb) this.1
  have hto (y : OnePoint H) (hy : y ∈ V) (hy' : y ≠ ∞) :
      ∃ p : Path ∞ y, Function.Injective p ∧ ∀ t, p t ∈ V := by
    obtain ⟨n, b, hb0, hb1, rfl, hup⟩ := hV y hy hy'
    refine ⟨(seg n 1 b).cast (g_one n).symm rfl,
      seg_injective ⟨zero_le_one, le_rfl⟩ ⟨hb0.le, hb1.le⟩ hb1.ne', ?_⟩
    exact hseg hup hb1.le le_rfl
  have main (x y : OnePoint H) (hx : x ∈ V) (hy : y ∈ V) (hxy : x ≠ y) :
      ∃ p : Path x y, Function.Injective p ∧ ∀ t, p t ∈ V := by
    by_cases hxi : x = ∞
    · subst hxi
      exact hto y hy (Ne.symm hxy)
    by_cases hyi : y = ∞
    · subst hyi
      obtain ⟨p, hp, hpV⟩ := hto x hx hxi
      exact ⟨p.symm, hp.comp unitInterval.symm_bijective.injective, fun t ↦ hpV _⟩
    obtain ⟨n, a, ha0, ha1, rfl, hupa⟩ := hV x hx hxi
    obtain ⟨m, b, hb0, hb1, rfl, hupb⟩ := hV y hy hyi
    have hIa : a ∈ Icc (0 : ℝ) 1 := ⟨ha0.le, ha1.le⟩
    have hIb : b ∈ Icc (0 : ℝ) 1 := ⟨hb0.le, hb1.le⟩
    by_cases hnm : n = m
    · subst hnm
      have hab : a ≠ b := fun h ↦ hxy (h ▸ rfl)
      refine ⟨seg n a b, seg_injective hIa hIb hab, ?_⟩
      rcases le_total a b with h | h
      · exact hseg hupa le_rfl h
      · exact hseg hupb h le_rfl
    let p := (seg n a 1).cast rfl (g_one n).symm
    let q := (seg m 1 b).cast (g_one m).symm rfl
    have hp : Function.Injective p := seg_injective hIa ⟨zero_le_one, le_rfl⟩ ha1.ne
    have hq : Function.Injective q := seg_injective ⟨zero_le_one, le_rfl⟩ hIb hb1.ne'
    have hmeet : ∀ s t, p s = q t → s = 1 ∧ t = 0 := by
      intro s t h
      change seg n a 1 s = seg m 1 b t at h
      rw [seg_apply, seg_apply] at h
      have hu := segment_mem_uIcc a 1 s
      have hv := segment_mem_uIcc 1 b t
      rw [uIcc_of_le ha1.le] at hu
      rw [uIcc_of_ge hb1.le] at hv
      rcases hu.2.lt_or_eq with hu1 | hu1
      · exact (hnm (g_eq_g (ha0.trans_le hu.1) hu1 h)).elim
      rcases hv.2.lt_or_eq with hv1 | hv1
      · exact (hnm (g_eq_g (hb0.trans_le hv.1) hv1 h.symm).symm).elim
      constructor
      · exact Path.segment_injective_of_ne ha1.ne (hu1.trans (Path.segment a 1).target.symm)
      · exact Path.segment_injective_of_ne hb1.ne' (hv1.trans (Path.segment 1 b).source.symm)
    refine ⟨p.trans q, injective_path_trans p q hp hq hmeet, fun t ↦ ?_⟩
    rw [Path.trans_apply]
    split_ifs
    · exact hseg hupa le_rfl ha1.le _
    · exact hseg hupb hb1.le le_rfl _
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp, hpV⟩ := main x y x.property y.property (fun h ↦ hxy (Subtype.ext h))
  let q : Path x y :=
    { toFun := fun t ↦ ⟨p t, hpV t⟩
      continuous_toFun := p.continuous.subtype_mk hpV
      source' := Subtype.ext p.source
      target' := Subtype.ext p.target }
  exact ⟨q, IsEmbedding.of_comp q.continuous continuous_subtypeVal
    (isClosedEmbedding_of_injective_path p hp).isEmbedding⟩

/-- Scaling points of the fan towards the origin. -/
def scale (q : H × unitInterval) : H :=
  ⟨(q.2 : ℝ) • q.1.val, smul_mem q.1.property q.2.property.1 q.2.property.2⟩

theorem continuous_scale : Continuous scale :=
  ((continuous_subtypeVal.comp continuous_snd).smul
    (continuous_subtypeVal.comp continuous_fst)).subtype_mk _

/-- Small arc-connected neighbourhoods of `∞`. -/
theorem exists_infty {U : Set (OnePoint H)} (hU : IsOpen U) (hx : ∞ ∈ U) :
    ∃ V : Set (OnePoint H), IsOpen V ∧ ∞ ∈ V ∧ V ⊆ U ∧ ArcConnectedSpace V := by
  obtain ⟨-, hK⟩ := (isOpen_iff_of_mem hx).1 hU
  set K : Set H := ((↑) ⁻¹' U : Set H)ᶜ
  set L : Set H := scale '' (insert o K ×ˢ univ)
  have hL : IsCompact L := ((hK.insert o).prod isCompact_univ).image continuous_scale
  have hV : IsOpen ((↑) '' L : Set (OnePoint H))ᶜ :=
    (isClosed_image_coe.2 ⟨hL.isClosed, hL⟩).isOpen_compl
  have hoL : o ∈ L := ⟨(o, 1), ⟨mem_insert o K, mem_univ _⟩, Subtype.ext (one_smul ℝ _)⟩
  refine ⟨_, hV, fun ⟨z, _, hz⟩ ↦ coe_ne_infty z hz, ?_, ?_⟩
  · intro x hxV
    by_contra hxU
    induction x using OnePoint.rec with
    | infty => exact hxU hx
    | coe z =>
      exact hxV ⟨z, ⟨(z, 1), ⟨mem_insert_of_mem o hxU, mem_univ _⟩,
        Subtype.ext (one_smul ℝ _)⟩, rfl⟩
  · apply arcConnectedSpace_of_upward
    intro x hxV hxi
    induction x using OnePoint.rec with
    | infty => exact (hxi rfl).elim
    | coe z =>
      have hzL : z ∉ L := fun h ↦ hxV ⟨z, h, rfl⟩
      rcases z.property with h0 | ⟨n, a, ha0, ha1, he⟩
      · exact (hzL (by rwa [show z = o from Subtype.ext h0])).elim
      refine ⟨n, a, ha0, ha1, ?_, fun b hab ↦ ?_⟩
      · rw [g_of_lt ha0.le ha1]
        exact congrArg _ (Subtype.ext he)
      by_cases hb1 : b < 1
      · have hb0 : 0 < b := ha0.trans_le hab
        rw [g_of_lt hb0.le hb1]
        rintro ⟨w, ⟨⟨y, c⟩, ⟨hy, -⟩, hyc⟩, hw⟩
        rw [coe_eq_coe] at hw
        subst hw
        apply hzL
        have hc : a / b * c ∈ unitInterval :=
          ⟨mul_nonneg (div_nonneg ha0.le hb0.le) c.property.1,
            (mul_le_mul ((div_le_one hb0).2 hab) c.property.2 c.property.1
              zero_le_one).trans_eq (one_mul 1)⟩
        refine ⟨(y, ⟨a / b * c, hc⟩), ⟨hy, mem_univ _⟩, Subtype.ext ?_⟩
        have hval : (c : ℝ) • y.val = sp n b := congrArg Subtype.val hyc
        change (a / b * c) • y.val = z.val
        rw [he, mul_smul, hval, sp_eq_smul n b, smul_smul, div_mul_cancel₀ a hb0.ne',
          ← sp_eq_smul]
      · rw [g_eq_infty_iff.2 (not_lt.1 hb1)]
        exact fun ⟨w, _, hw⟩ ↦ coe_ne_infty w hw

/-- The one-point compactification of the fan is locally arc connected. -/
theorem locallyArcConnectedSpace_onePoint : LocallyArcConnectedSpace (OnePoint H) := by
  have := locallyArcConnectedSpace
  refine ⟨fun x U hU hx ↦ ?_⟩
  induction x using OnePoint.rec with
  | infty => exact exists_infty hU hx
  | coe z =>
    obtain ⟨W, hWo, hzW, hWU, hWarc⟩ := LocallyArcConnectedSpace.exists_open z
      (((↑) : H → OnePoint H) ⁻¹' U) (hU.preimage continuous_coe) hx
    exact ⟨((↑) : H → OnePoint H) '' W, isOpenEmbedding_coe.isOpenMap W hWo,
      mem_image_of_mem _ hzW, image_subset_iff.mpr hWU,
      (Homeomorph.arcConnectedSpace_iff (isOpenEmbedding_coe.isEmbedding.homeomorphImage W)).mp
        hWarc⟩

end SpineFan

/-- TBE-OP-8697: the one-point compactification of a fan of segments converging to a missing
segment is locally arc connected and has unique sequential limits, but its square is not KC. -/
theorem curated100Frontier8697 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8697 :=
  ⟨OnePoint SpineFan.H, inferInstance, SpineFan.locallyArcConnectedSpace_onePoint,
    SpineFan.uniqueSequentialLimitsSpace, SpineFan.not_kcSquare⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8697

end
end _Consolidated_029

-- Source: TbeOp8712.lean
section _Consolidated_030

/-!
# A metrizable rigid space that is not a Baire space (TBE-OP-8712)

A comb of hairs over a countable dense set of the rigid dendrite (`TopologyByExample.HairyDendrite`)
is metrizable and rigid but not a Baire space.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.HairyDendrite

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8712

/-- TBE-OP-8712: a metrizable rigid space that is not a Baire space. -/
theorem curated100Frontier8712 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8712 := by
  have : SeparableSpace RigidDendrite := RigidDendrite.separableSpace
  obtain ⟨B, hBc, hB⟩ := exists_countable_dense RigidDendrite
  have : MetrizableSpace RigidDendrite := RigidDendrite.metrizableSpace
  have : LocallyConnectedSpace RigidDendrite := RigidDendrite.locallyConnectedSpace
  have : ConnectedSpace RigidDendrite := RigidDendrite.connectedSpace
  have : RigidSpace RigidDendrite := RigidDendrite.rigidSpace
  have hiso : ∀ x : RigidDendrite, ¬IsOpen ({x} : Set RigidDendrite) := fun x hx ↦
    RigidDendrite.not_hasIsolatedPoint ⟨x, hx⟩
  exact ⟨X B RigidDendrite.root, inferInstance, inferInstance, rigidSpace hB hBc hiso,
    not_baireSpace hB hBc hiso⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8712

end
end _Consolidated_030

-- Source: TbeOp8713.lean
section _Consolidated_031

/-!
# TBE-OP-8713

A well-order of cardinality `2 ^ 2 ^ 𝔠` with the co-small
topology is hereditarily separable and sequentially discrete.

The witness and lemmas are in `TopologyByExample.SmallSetTopology`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SmallSetTopology TopologyByExample.LowerSetWellOrder

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8713

/-- `Curated100Frontier8713` holds: a well-order of cardinality `2 ^ 2 ^ 𝔠` with the co-small
topology is hereditarily separable and sequentially discrete. -/
theorem curated100Frontier8713 : OpenProblems.FrontierMined.Curated100Frontier8713 := by
  let _ : TopologicalSpace Big := coSmallTop Big
  have hX : ∀ U : Set Big, IsOpen U ↔ (U = ∅ ∨ IsSmall Uᶜ) := fun _ ↦ Iff.rfl
  exact ⟨Big, _, hereditarilySeparableSpace_coSmall hX, sequentiallyDiscreteSpace_coSmall hX,
    not_le.2 two_pow_continuum_lt_mk_big⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8713

end
end _Consolidated_031

-- Source: TbeOp8726.lean
section _Consolidated_032

/-!
# A hereditarily separable, sequentially discrete space that is not Lindelöf (TBE-OP-8726)

The space `TopologyByExample.LabelledOmegaOne.Space` (initial segments of `ω₁` minus sets whose
Cantor-set labels have countable closure) is hereditarily separable and sequentially discrete
but not Lindelöf.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8726

open TopologyByExample.LabelledOmegaOne

/-- TBE-OP-8726 has a positive answer. -/
theorem curated100Frontier8726 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8726 :=
  ⟨Space, inferInstance, hereditarilySeparableSpace, sequentiallyDiscreteSpace,
    not_lindelofSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8726

end
end _Consolidated_032

-- Source: TbeOp8744.lean
section _Consolidated_033

/-!
# A hereditarily Lindelöf totally separated space of weight greater than `𝔠` (TBE-OP-8744)

The witness is `TopologyByExample.BranchTree.Node`: binary strings of length below the least
cardinal `κ` with `𝔠 < 2 ^ κ`, topologised by path complements and Cantor-set code cylinders.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8744

open TopologyByExample.BranchTree

/-- TBE-OP-8744 has a positive answer: the branch tree is hereditarily Lindelöf and
totally separated, and does not have weight at most `𝔠`. -/
theorem curated100Frontier8744 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8744 :=
  ⟨Node, inferInstance, hereditarilyLindelofSpace, totallySeparatedSpace, not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8744

end
end _Consolidated_033

-- Source: TbeOp8771.lean
section _Consolidated_034

/-!
# A sequentially compact functionally Hausdorff space that is not Baire (TBE-OP-8771)

The space `TopologyByExample.EventuallyConstantOmegaOneENat.Pt` of eventually constant functions
`ω₁ → ℕ∞` is sequentially compact (hence countably compact) and not Baire. It is functionally
Hausdorff, since the identity onto the topology of pointwise convergence, a subspace of a product
of copies of the completely regular space `ℕ∞`, is a continuous injection.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open TopologyByExample.EventuallyConstantOmegaOneENat

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8771

/-- `Curated100Frontier8771` holds: the space of eventually constant functions `ω₁ → ℕ∞` is
functionally Hausdorff, sequentially compact, and not Baire. -/
theorem curated100Frontier8771 : OpenProblems.FrontierMined.Curated100Frontier8771 :=
  ⟨Pt, inferInstance, functionallyHausdorffSpace, seqCompactSpace, not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8771

end
end _Consolidated_034

-- Source: TbeOp8781.lean
section _Consolidated_035

/-!
# A simply connected topological group that is not completely normal (TBE-OP-8781)

The power `ℝ^I` (`I` the unit interval) is a topological vector space, so it is contractible and
its addition makes it a topological group; it is not completely normal
(`TopologyByExample.not_completelyNormalSpace_realPower`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8781

/-- TBE-OP-8781 has a positive answer: `ℝ^𝔠` is a simply connected topological group that is
not completely normal. -/
theorem curated100Frontier8781 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8781 :=
  ⟨I → ℝ, inferInstance, PolishSpaces.admitsTopologicalGroupStructure_of_addGroup, inferInstance,
    not_completelyNormalSpace_realPower⟩


end TopologyByExample.OpenProblems.Solutions.TbeOp8781

end
end _Consolidated_035

-- Source: TbeOp8799.lean
section _Consolidated_036

/-!
# Countable spaces with unique sequential limits are well-filtered (TBE-OP-8799)

Every countable space with unique sequential limits is well-filtered
(`TopologyByExample.wellFilteredSpace_of_countable`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8799

/-- `TBE-OP-8799`: there is no countable space with unique sequential limits that is not
well-filtered. -/
theorem not_curated100Frontier8799 : ¬ OpenProblems.FrontierMined.Curated100Frontier8799 := by
  rintro ⟨X, _, _, _, h⟩
  exact h wellFilteredSpace_of_countable

end TopologyByExample.OpenProblems.Solutions.TbeOp8799

end
end _Consolidated_036

-- Source: TbeOp8806.lean
section _Consolidated_037

/-!
# Hereditarily paracompact KC-spaces are sober (TBE-OP-8806)

An irreducible paracompact space is compact: in an irreducible space every nonempty open set
meets every neighbourhood of a point, so a locally finite open cover has only finitely many
nonempty members. Let `S` be an irreducible closed set of a hereditarily paracompact KC-space and
`p ∈ S`. If `S \ {p}` were nonempty it would be irreducible, hence compact, hence closed; but it is
dense in `S`, so it would contain `p`. Thus `S = {p}`, and `p` is its generic point. Since a
KC-space is `T₁`, the space is sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8806

/-- An irreducible paracompact space is compact. -/
theorem compactSpaceOfIrreducibleParacompact {Y : Type} [TopologicalSpace Y] [ParacompactSpace Y]
    [IrreducibleSpace Y] : CompactSpace Y := by
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hU hcov
  obtain ⟨v, hvo, hvc, hvl, hvU⟩ := precise_refinement U hU (univ_subset_iff.1 hcov)
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨t, ht, hfin⟩ := hvl y
  refine ⟨hfin.toFinset, ?_⟩
  intro z _
  have hz : z ∈ ⋃ i, v i := hvc ▸ mem_univ z
  obtain ⟨i, hi⟩ := mem_iUnion.1 hz
  have hmem : i ∈ {i | (v i ∩ t).Nonempty} := by
    obtain ⟨w, hw⟩ := nonempty_preirreducible_inter (hvo i) isOpen_interior ⟨z, hi⟩
      ⟨y, mem_interior_iff_mem_nhds.2 ht⟩
    exact ⟨w, hw.1, interior_subset hw.2⟩
  exact mem_biUnion (hfin.mem_toFinset.2 hmem) (hvU i hi)

variable {X : Type} [TopologicalSpace X]

/-- In a hereditarily paracompact KC-space every irreducible set is a singleton. -/
theorem eqSingletonOfIrreducible (hP : HereditarilyParacompactSpace X) (hK : KCSpace X)
    {S : Set X} (hS : IsIrreducible S) {p : X} (hp : p ∈ S) : S = {p} := by
  have hT1 : T1Space X :=
    ⟨fun x => hK.isClosed_of_isCompact _ isCompact_singleton⟩
  by_contra hne
  set T : Set X := S \ {p} with hTdef
  have hTne : T.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact hne (Subset.antisymm h (singleton_subset_iff.2 hp))
  have hTirr : IsIrreducible T := by
    refine ⟨hTne, ?_⟩
    intro u v hu hv ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
    obtain ⟨c, hcS, hcu, hcv⟩ := hS.2 (u ∩ {p}ᶜ) (v ∩ {p}ᶜ) (hu.inter isOpen_compl_singleton)
      (hv.inter isOpen_compl_singleton) ⟨a, ha.1, hau, ha.2⟩ ⟨b, hb.1, hbv, hb.2⟩
    exact ⟨c, ⟨hcS, hcu.2⟩, hcu.1, hcv.1⟩
  have hTc : IsCompact T := by
    rw [isCompact_iff_compactSpace]
    have := Subtype.irreducibleSpace hTirr
    have := hP.out T
    exact compactSpaceOfIrreducibleParacompact
  have hTclosed : IsClosed T := hK.isClosed_of_isCompact T hTc
  have hpT : p ∈ closure T := by
    rw [mem_closure_iff]
    intro o ho hpo
    obtain ⟨a, ha⟩ := hTne
    obtain ⟨c, hcS, hco, hcp⟩ := hS.2 o {p}ᶜ ho isOpen_compl_singleton ⟨p, hp, hpo⟩
      ⟨a, ha.1, ha.2⟩
    exact ⟨c, hco, hcS, hcp⟩
  rw [hTclosed.closure_eq] at hpT
  exact hpT.2 rfl

/-- Every hereditarily paracompact KC-space is sober. -/
theorem soberSpaceOfHereditarilyParacompactKC (hP : HereditarilyParacompactSpace X)
    (hK : KCSpace X) : SoberSpace X := by
  have : T1Space X := ⟨fun x => hK.isClosed_of_isCompact _ isCompact_singleton⟩
  refine { sober := ?_ }
  intro S hS _
  obtain ⟨p, hp⟩ := hS.nonempty
  refine ⟨p, ?_⟩
  rw [isGenericPoint_def, closure_singleton, eqSingletonOfIrreducible hP hK hS hp]

/-- TBE-OP-8806 has a negative answer: every hereditarily paracompact KC-space is sober. -/
theorem not_curated100Frontier8806 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8806 := by
  rintro ⟨X, _, hP, hK, hS⟩
  exact hS (soberSpaceOfHereditarilyParacompactKC hP hK)

end TopologyByExample.OpenProblems.Solutions.TbeOp8806

end
end _Consolidated_037

-- Source: TbeOp8810.lean
section _Consolidated_038

/-!
# Submetrizable linearly ordered spaces are metrizable (TBE-OP-8810)

A submetrizable space has a `Gδ` diagonal, and a linearly ordered space with a `Gδ` diagonal is
metrizable (`TopologyByExample.LutzerGDeltaDiagonal.metrizableSpace`). So no submetrizable linearly
ordered space fails to be metrizable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8810

/-- `Curated100Frontier8810` fails: a submetrizable linearly ordered space is metrizable. -/
theorem not_curated100Frontier8810 : ¬ OpenProblems.FrontierMined.Curated100Frontier8810 := by
  rintro ⟨X, t, ⟨o, ho⟩, hsub, hnm⟩
  let := o
  exact hnm (LutzerGDeltaDiagonal.metrizableSpace (gdeltaDiagonal_of_submetrizable))

end TopologyByExample.OpenProblems.Solutions.TbeOp8810

end
end _Consolidated_038

-- Source: TbeOp8834.lean
section _Consolidated_039

/-!
# The real line with thin sets removable (TBE-OP-8834)

The witness and its properties are in `TopologyByExample.Spaces.ThinDeletedReal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace
open TopologyByExample.ThinDeletedReal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8834

/-- TBE-OP-8834 holds: there is a hereditarily separable space with no nontrivial convergent
sequence that is not σ-compact. -/
theorem curated100Frontier8834 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8834 :=
  ⟨Space, inferInstance, hereditarilySeparable, not_hasNontrivialConvergentSequence,
    not_sigmaCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8834

end
end _Consolidated_039

-- Source: TbeOp8837.lean
section _Consolidated_040

/-!
# A sequentially compact topological group that is not radial (TBE-OP-8837)

In the product `ℝ → ZMod 2`, let `H` be the subgroup of vectors `f` such that either `f` or
`f + 1` has countable support. It is a topological group.

* `H` is sequentially compact. A sequence in `H` has a subsequence lying in one of the two classes;
  adding `1` if necessary, all its terms have support in one countable set `J`. The restrictions to
  `J` lie in the compact metrizable space `J → ZMod 2`, so a further subsequence converges there,
  and then in the product to a vector supported in `J`.
* The vector `1` lies in the closure of the vectors of finite support, since a basic neighbourhood
  of `1` prescribes finitely many coordinates. But no subset `S` of finitely supported vectors,
  under any linear order, converges to `1`. If some countable subset of `S` is cofinal, its
  supports miss a coordinate `i`, while eventually the `i`-th coordinate equals `1`. Otherwise
  the countably many thresholds after which the coordinates `0, 1, 2, …` equal `1` are bounded
  by some element of `S`, which then has infinite support.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8837

/-- The support of a vector of the product. -/
def supp (f : ℝ → ZMod 2) : Set ℝ := {i | f i ≠ 0}

/-- The support of a sum lies in the union of the supports of two vectors whenever the
coordinates satisfy the corresponding implication. -/
theorem supp_subset {f g h : ℝ → ZMod 2} (hp : ∀ i, h i ≠ 0 → f i ≠ 0 ∨ g i ≠ 0) :
    supp h ⊆ supp f ∪ supp g := fun i hi ↦ hp i hi

/-- The subgroup of vectors `f` such that `f` or `f + 1` has countable support. -/
def H : AddSubgroup (ℝ → ZMod 2) where
  carrier := {f | (supp f).Countable ∨ (supp (f + 1)).Countable}
  zero_mem' := Or.inl (by simp [supp])
  add_mem' {f g} hf hg := by
    rcases hf with hf | hf <;> rcases hg with hg | hg
    · have key : ∀ a b : ZMod 2, a + b ≠ 0 → a ≠ 0 ∨ b ≠ 0 := by decide
      refine Or.inl ((hf.union hg).mono (supp_subset (f := f) (g := g) fun i ↦ ?_))
      simp only [Pi.add_apply]
      exact key _ _
    · have key : ∀ a b : ZMod 2, a + b + 1 ≠ 0 → a ≠ 0 ∨ b + 1 ≠ 0 := by decide
      refine Or.inr ((hf.union hg).mono (supp_subset (f := f) (g := g + 1) fun i ↦ ?_))
      simp only [Pi.add_apply, Pi.one_apply]
      exact key _ _
    · have key : ∀ a b : ZMod 2, a + b + 1 ≠ 0 → a + 1 ≠ 0 ∨ b ≠ 0 := by decide
      refine Or.inr ((hf.union hg).mono (supp_subset (f := f + 1) (g := g) fun i ↦ ?_))
      simp only [Pi.add_apply, Pi.one_apply]
      exact key _ _
    · have key : ∀ a b : ZMod 2, a + b ≠ 0 → a + 1 ≠ 0 ∨ b + 1 ≠ 0 := by decide
      refine Or.inl ((hf.union hg).mono (supp_subset (f := f + 1) (g := g + 1) fun i ↦ ?_))
      simp only [Pi.add_apply, Pi.one_apply]
      exact key _ _
  neg_mem' {f} hf := by
    have : -f = f := by
      have key : ∀ a : ZMod 2, -a = a := by decide
      ext i
      exact key _
    simpa [this] using hf

/-- A sequence of vectors whose supports lie in a countable set has a convergent subsequence,
whose limit is supported in that set. -/
theorem exists_tendsto_subseq (u : ℕ → ℝ → ZMod 2) (J : Set ℝ) (hJ : J.Countable)
    (hu : ∀ n, supp (u n) ⊆ J) :
    ∃ ℓ : ℝ → ZMod 2, supp ℓ ⊆ J ∧ ∃ φ : ℕ → ℕ, StrictMono φ ∧
      Tendsto (u ∘ φ) atTop (𝓝 ℓ) := by
  classical
  have : Countable J := hJ.to_subtype
  let r : ℕ → J → ZMod 2 := fun n j ↦ u n j
  obtain ⟨L, -, φ, hφ, hL⟩ := isSeqCompact_univ (X := J → ZMod 2) (x := r) fun _ ↦ trivial
  refine ⟨fun i ↦ if h : i ∈ J then L ⟨i, h⟩ else 0, fun i hi ↦ ?_, φ, hφ, ?_⟩
  · by_contra h
    exact hi (dite_eq_right_iff.2 fun h' ↦ (h h').elim)
  · refine tendsto_pi_nhds.2 fun i ↦ ?_
    by_cases h : i ∈ J
    · simp only [h, dite_true]
      exact (tendsto_pi_nhds.1 hL) ⟨i, h⟩
    · simp only [h, dite_false]
      refine tendsto_const_nhds.congr fun n ↦ ?_
      by_contra hne
      exact h (hu (φ n) (Ne.symm hne))

/-- The subgroup is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace H := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases hfreq : ∃ᶠ n in atTop, (supp (x n : ℝ → ZMod 2)).Countable
  · obtain ⟨ψ, hψ, hP⟩ := extraction_of_frequently_atTop hfreq
    obtain ⟨ℓ, hℓ, φ, hφ, hlim⟩ := exists_tendsto_subseq (fun n ↦ (x (ψ n) : ℝ → ZMod 2))
      (⋃ n, supp (x (ψ n) : ℝ → ZMod 2)) (countable_iUnion hP)
      fun n ↦ subset_iUnion (fun n ↦ supp (x (ψ n) : ℝ → ZMod 2)) n
    refine ⟨⟨ℓ, Or.inl ((countable_iUnion hP).mono hℓ)⟩, trivial, ψ ∘ φ, hψ.comp hφ, ?_⟩
    exact tendsto_subtype_rng.2 hlim
  · have hfreq' : ∃ᶠ n in atTop, (supp ((x n : ℝ → ZMod 2) + 1)).Countable := by
      rw [not_frequently] at hfreq
      exact (hfreq.mono fun n hn ↦ (x n).property.resolve_left hn).frequently
    obtain ⟨ψ, hψ, hP⟩ := extraction_of_frequently_atTop hfreq'
    obtain ⟨ℓ, hℓ, φ, hφ, hlim⟩ := exists_tendsto_subseq
      (fun n ↦ (x (ψ n) : ℝ → ZMod 2) + 1)
      (⋃ n, supp ((x (ψ n) : ℝ → ZMod 2) + 1)) (countable_iUnion hP)
      fun n ↦ subset_iUnion (fun n ↦ supp ((x (ψ n) : ℝ → ZMod 2) + 1)) n
    have hmem : ℓ + 1 ∈ H := by
      refine Or.inr ((countable_iUnion hP).mono ?_)
      have : ℓ + 1 + 1 = ℓ := by
        ext i
        have key : ∀ a : ZMod 2, a + 1 + 1 = a := by decide
        simp only [Pi.add_apply, Pi.one_apply]
        exact key _
      rw [this]
      exact hℓ
    refine ⟨⟨ℓ + 1, hmem⟩, trivial, ψ ∘ φ, hψ.comp hφ, tendsto_subtype_rng.2 ?_⟩
    have := hlim.add_const (1 : ℝ → ZMod 2)
    refine this.congr fun n ↦ ?_
    ext i
    have key : ∀ a : ZMod 2, a + 1 + 1 = a := by decide
    simp only [Function.comp_apply, Pi.add_apply, Pi.one_apply]
    exact key _

/-- The all-ones vector, an element of the subgroup. -/
def one : H := ⟨1, Or.inr (by
  have h : (1 : ZMod 2) + 1 = 0 := by decide
  simp [supp, h])⟩

/-- The finitely supported vectors of the subgroup. -/
def finSupp : Set H := {f | (supp (f : ℝ → ZMod 2)).Finite}

/-- The all-ones vector lies in the closure of the finitely supported vectors. -/
theorem one_mem_closure : one ∈ closure finSupp := by
  classical
  refine mem_closure_iff_nhds.2 fun t ht ↦ ?_
  obtain ⟨u, hu, hut⟩ := (mem_nhds_subtype _ _ _).1 ht
  rw [nhds_pi, Filter.mem_pi] at hu
  obtain ⟨I, hI, s, hs, hIs⟩ := hu
  let a : ℝ → ZMod 2 := fun i ↦ if i ∈ I then 1 else 0
  have hsupp : supp a ⊆ I := fun i hi ↦ by
    by_contra h
    exact hi (by simp [a, h])
  refine ⟨⟨a, Or.inl (hI.subset hsupp).countable⟩, hut ?_, hI.subset hsupp⟩
  refine hIs fun i hi ↦ ?_
  have h1 : a i = 1 := by simp [a, hi]
  change a i ∈ s i
  rw [h1]
  exact mem_of_mem_nhds (hs i)

/-- The subgroup is not radial. -/
theorem not_radialSpace : ¬ RadialSpace H := by
  classical
  intro h
  obtain ⟨S, hne, hlin, -, hSA, hlim⟩ := h.out finSupp one one_mem_closure
  have hev : ∀ i : ℝ, ∀ᶠ s : S in atTop, ((s : H) : ℝ → ZMod 2) i = 1 := by
    intro i
    have h1 : Tendsto (fun s : S ↦ ((s : H) : ℝ → ZMod 2) i) atTop (𝓝 1) :=
      (continuous_apply i |>.comp continuous_subtypeVal).continuousAt.tendsto.comp hlim
    exact h1 (isOpen_discrete {(1 : ZMod 2)} |>.mem_nhds rfl)
  choose θ hθ using fun i ↦ eventually_atTop.1 (hev i)
  by_cases hcof : ∃ C : Set S, C.Countable ∧ ∀ s : S, ∃ c ∈ C, s ≤ c
  · obtain ⟨C, hCc, hC⟩ := hcof
    have hJ : (⋃ c ∈ C, supp (((c : S) : H) : ℝ → ZMod 2)).Countable :=
      hCc.biUnion fun c _ ↦ (hSA c.property).countable
    obtain ⟨i, hi⟩ : ∃ i : ℝ, i ∉ ⋃ c ∈ C, supp (((c : S) : H) : ℝ → ZMod 2) := by
      by_contra hall
      push Not at hall
      exact Cardinal.not_countable_real (hJ.mono fun i _ ↦ hall i)
    obtain ⟨c, hcC, hc⟩ := hC (θ i)
    have h1 := hθ i c hc
    exact hi (mem_iUnion₂.2 ⟨c, hcC, by
      change _ ≠ (0 : ZMod 2)
      rw [h1]
      decide⟩)
  · push Not at hcof
    obtain ⟨s, hs⟩ := hcof (range fun k : ℕ ↦ θ k) (countable_range _)
    have hinf : (range ((↑) : ℕ → ℝ)) ⊆ supp (((s : S) : H) : ℝ → ZMod 2) := by
      rintro _ ⟨k, rfl⟩
      have := hθ k s (hs _ ⟨k, rfl⟩).le
      change _ ≠ (0 : ZMod 2)
      rw [this]
      decide
    exact infinite_range_of_injective Nat.cast_injective ((hSA s.property).subset hinf)

/-- TBE-OP-8837 holds: there is a sequentially compact space admitting a topological group
structure that is not radial. -/
theorem curated100Frontier8837 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8837 :=
  ⟨H, inferInstance, ⟨(inferInstance : Group (Multiplicative H)),
    (inferInstance : IsTopologicalGroup (Multiplicative H))⟩, seqCompactSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8837

end
end _Consolidated_040

-- Source: TbeOp8838.lean
section _Consolidated_041

/-!
# TBE-OP-8838

The group of functions `ℝ → ZMod 2` constant off a countable
set is sequentially compact but not sequential.

The witness and lemmas are in `TopologyByExample.CountableSupportGroup`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.CountableSupportGroup

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8838

/-- `Curated100Frontier8838` holds: the group of functions `ℝ → ZMod 2` constant off a countable
set is sequentially compact but not sequential. -/
theorem curated100Frontier8838 : OpenProblems.FrontierMined.Curated100Frontier8838 :=
  ⟨H, inferInstance,
    ⟨⟨inferInstanceAs (Group (Multiplicative H)),
      inferInstanceAs (IsTopologicalGroup (Multiplicative H))⟩⟩,
    inferInstance, not_sequentialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8838

end
end _Consolidated_041

-- Source: TbeOp8866.lean
section _Consolidated_042

/-!
# A sequentially compact group that is not Fréchet–Urysohn (TBE-OP-8866)

In the group `(ℤ/2)^ℝ` with the product topology, let `H` be the subgroup of vectors that are
constant outside a countable set.

* `H` is sequentially compact: given a sequence, infinitely many terms share the same value `b`
  off their countable exceptional sets; on the countable union `C` of these exceptional sets a
  further subsequence converges (the cube `(ℤ/2)^C` is compact metrizable), and the limit, extended
  by `b` off `C`, lies in `H` and is the coordinatewise limit of the subsequence.
* `H` is not Fréchet–Urysohn: the constant vector `1` lies in the closure of the finitely
  supported vectors, but a sequence of finitely supported vectors vanishes off a countable set of
  coordinates, so it cannot converge to `1`.

This settles TBE-OP-8866 positively.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8866

/-- In `ℤ/2` every element is its own negative. -/
theorem neg_fin2 (a : Fin 2) : -a = a := by fin_cases a <;> decide

/-- The vectors that are constant outside a countable set. -/
def H : AddSubgroup (ℝ → Fin 2) where
  carrier := {x | ∃ b : Fin 2, {i | x i ≠ b}.Countable}
  zero_mem' := ⟨0, by simp⟩
  add_mem' := by
    rintro x y ⟨b, hb⟩ ⟨c, hc⟩
    refine ⟨b + c, (hb.union hc).mono fun i hi ↦ ?_⟩
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h
    exact hi (by simp [h.1, h.2])
  neg_mem' := by
    rintro x ⟨b, hb⟩
    exact ⟨b, by simpa [neg_fin2] using hb⟩

/-- Basic neighbourhoods in `H` are determined by finitely many coordinates. -/
theorem exists_finset_of_isOpen {U : Set H} (hU : IsOpen U) {h : H} (hh : h ∈ U) :
    ∃ D : Finset ℝ, ∀ g : H, (∀ i ∈ D, g.val i = h.val i) → g ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨D, u, hu, hsub⟩ := isOpen_pi_iff.1 hV h.val hh
  refine ⟨D, fun g hg ↦ hsub fun i hi ↦ ?_⟩
  rw [hg i hi]
  exact (hu i hi).2

/-- `H` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace H := by
  refine ⟨fun u _ ↦ ?_⟩
  classical
  choose b E using fun n ↦ (show ∃ b : Fin 2, {i | (u n).val i ≠ b}.Countable from
    (u n).property)
  have : Infinite ℕ := inferInstance
  obtain ⟨c, hc⟩ := Finite.exists_infinite_fiber b
  obtain ⟨ψ, hψ, hψc⟩ := extraction_of_frequently_atTop
    (Nat.frequently_atTop_iff_infinite.2 (Set.infinite_coe_iff.1 hc))
  set C : Set ℝ := ⋃ n, {i | (u n).val i ≠ b n}
  have hC : C.Countable := countable_iUnion fun n ↦ E n
  have : Countable C := hC.to_subtype
  let v : ℕ → C → Fin 2 := fun k i ↦ (u (ψ k)).val i
  obtain ⟨yl, φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq v
  let a : ℝ → Fin 2 := fun i ↦ if hi : i ∈ C then yl ⟨i, hi⟩ else c
  have haH : a ∈ H := ⟨c, hC.mono fun i hi ↦ by
    by_contra hiC
    exact hi (by simp [a, hiC])⟩
  refine ⟨⟨a, haH⟩, mem_univ _, ψ ∘ φ, hψ.comp hφ, ?_⟩
  rw [tendsto_subtype_rng]
  refine tendsto_pi_nhds.2 fun i ↦ ?_
  by_cases hi : i ∈ C
  · have := (tendsto_pi_nhds.1 hlim) ⟨i, hi⟩
    simpa [a, hi, v] using this
  · have hval : ∀ k, (u ((ψ ∘ φ) k)).val i = a i := fun k ↦ by
      have h1 : (u (ψ (φ k))).val i = b (ψ (φ k)) := by
        by_contra h
        exact hi (mem_iUnion.2 ⟨ψ (φ k), h⟩)
      have h2 : b (ψ (φ k)) = c := hψc (φ k)
      simp [a, hi, h1, h2]
    simp only [comp_apply] at hval ⊢
    simp only [hval]
    exact tendsto_const_nhds

/-- The constant vector `1`. -/
def one : H := ⟨fun _ ↦ 1, ⟨1, by simp⟩⟩

/-- `H` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬ FrechetUrysohnSpace H := by
  intro hFU
  classical
  set A : Set H := {x | {i | x.val i ≠ 0}.Finite}
  have hcl : one ∈ closure A := by
    rw [mem_closure_iff]
    intro U hU hone
    obtain ⟨D, hD⟩ := exists_finset_of_isOpen hU hone
    let z : ℝ → Fin 2 := fun i ↦ if i ∈ D then 1 else 0
    have hzf : {i | z i ≠ 0}.Finite := D.finite_toSet.subset fun i hi ↦ by
      by_contra h; exact hi (by simp [z, show i ∉ D from h])
    have hzH : z ∈ H := ⟨0, hzf.countable⟩
    exact ⟨⟨z, hzH⟩, hD _ fun i hi ↦ by simp [z, hi, one], hzf⟩
  obtain ⟨s, hsA, hs⟩ := FrechetUrysohnSpace.closure_subset_seqClosure A hcl
  have hS : (⋃ n, {i | (s n).val i ≠ 0}).Countable :=
    countable_iUnion fun n ↦ (hsA n).countable
  obtain ⟨i, hi⟩ : ∃ i, i ∉ ⋃ n, {i | (s n).val i ≠ 0} := by
    by_contra h
    push Not at h
    exact Cardinal.not_countable_real (hS.mono fun i _ ↦ h i)
  have hti : Tendsto (fun n ↦ (s n).val i) atTop (𝓝 (one.val i)) :=
    ((continuous_apply i).comp continuous_subtypeVal).continuousAt.tendsto.comp hs
  rw [nhds_discrete, tendsto_pure] at hti
  obtain ⟨n, hn⟩ := hti.exists
  have h0 : (s n).val i = 0 := by
    by_contra h
    exact hi (mem_iUnion.2 ⟨n, h⟩)
  rw [h0] at hn
  exact absurd hn (by simp [one])

/-- TBE-OP-8866 holds: there is a sequentially compact topological group that is not
Fréchet–Urysohn. -/
theorem curated100Frontier8866 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8866 :=
  ⟨Multiplicative H, inferInstance, ⟨inferInstance, inferInstance⟩, seqCompactSpace,
    not_frechetUrysohnSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8866

end
end _Consolidated_042

-- Source: TbeOp8867.lean
section _Consolidated_043

/-!
# TBE-OP-8867

The irrational winding line is arc connected and homogeneous
but not locally connected.

The witness and lemmas are in `TopologyByExample.IrrationalWinding`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.IrrationalWinding

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8867

open TopologyByExample.IrrationalWinding in
/-- The winding map into the torus is injective, so the winding line is Hausdorff. -/
private instance : T2Space Wind := by
  refine T2Space.of_injective_continuous (f := F ∘ toR) ?_ continuous_F_toR
  intro s t h
  simp only [Function.comp, F, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  obtain ⟨k, hk⟩ := AddSubgroup.mem_zmultiples_iff.1 (QuotientAddGroup.eq_iff_sub_mem.1 h1)
  obtain ⟨m, hm⟩ := AddSubgroup.mem_zmultiples_iff.1 (QuotientAddGroup.eq_iff_sub_mem.1 h2)
  simp only [zsmul_eq_mul, mul_one] at hk hm
  by_contra hne
  have hk0 : k ≠ 0 := by
    rintro rfl
    exact hne (show toR s = toR t by simp at hk; linarith)
  exact (irrational_sqrt_two.mul_intCast hk0).ne_int m (by rw [hk]; rw [hm]; ring)

/-- `Curated100Frontier8867` holds: the irrational winding line is arc connected and homogeneous
but not locally connected. -/
theorem curated100Frontier8867 : OpenProblems.FrontierMined.Curated100Frontier8867 :=
  ⟨Wind, inferInstance, inferInstance, inferInstance, not_locallyConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8867

end
end _Consolidated_043

-- Source: TbeOp8876.lean
section _Consolidated_044

/-!
# TBE-OP-8876

TBE-OP-8876: there is a separable, countable dense homogeneous space that is not countably
metacompact. The proof uses `TopologyByExample.Spaces.SectionIdeal`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8876

/-- TBE-OP-8876: there is a separable, countable dense homogeneous space that is not countably
metacompact. -/
theorem curated100Frontier8876 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8876 :=
  ⟨SectionIdeal.Space, inferInstance, SectionIdeal.countableDenseHomogeneousSpace,
    SectionIdeal.separableSpace, SectionIdeal.not_countablyMetacompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp8876

end
end _Consolidated_044

-- Source: TbeOp8887.lean
section _Consolidated_045

/-!
# A strongly connected Urysohn space of cardinality above `2 ^ 𝔠` (TBE-OP-8887)

The ultrafilter corkscrew tree over a discrete space `B` is Urysohn and strongly connected, and
it contains a copy of `B`. Taking for `B` the discrete space on `Set (Set ℝ)`, of cardinality
`2 ^ 2 ^ 𝔠`, gives a space of cardinality above `2 ^ 𝔠` by Cantor's theorem.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8887

open OpenProblems.FrontierMined

/-- TBE-OP-8887: some strongly connected Urysohn space has cardinality above `2 ^ 𝔠`. -/
theorem curated100Frontier8887 : Curated100Frontier8887 := by
  let : TopologicalSpace (Set (Set ℝ)) := ⊥
  have : DiscreteTopology (Set (Set ℝ)) := ⟨rfl⟩
  refine ⟨UltrafilterCorkscrewTree (Set (Set ℝ)), inferInstance,
    UltrafilterCorkscrewTree.stronglyConnectedSpace, UltrafilterCorkscrewTree.t25Space, ?_⟩
  intro hle
  have hB : #(Set (Set ℝ)) ≤ #(UltrafilterCorkscrewTree (Set (Set ℝ))) :=
    mk_le_of_injective UltrafilterCorkscrewTree.base_injective
  rw [mk_set, mk_set, mk_real] at hB
  exact (cantor (2 ^ 𝔠)).not_ge (hB.trans hle)

end TopologyByExample.OpenProblems.Solutions.TbeOp8887

end
end _Consolidated_045

-- Source: TbeOp8898.lean
section _Consolidated_046

/-!
# Separable P-spaces are locally connected (TBE-OP-8898)

The theorem is in `TopologyByExample.Theorems.SeparablePSpaceLocallyConnected`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace
open TopologyByExample.SeparablePSpaceLocallyConnected

namespace TopologyByExample.OpenProblems.Solutions.TbeOp8898

/-- TBE-OP-8898 is false: every separable P-space is locally connected. -/
theorem not_curated100Frontier8898 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8898 := by
  rintro ⟨X, _, hP, hS, hL⟩
  exact hL locallyConnectedSpace_of_pSpace_of_separable

end TopologyByExample.OpenProblems.Solutions.TbeOp8898

end
end _Consolidated_046

-- Source: UpperOrdinalWeight.lean
section _Consolidated_047

/-!
# Weight of a well order with the upper topology

Upper sets of a well order are nested and compact. The initial ordinal of the
successor of the continuum has no dense subset of size at most continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.UpperOrdinalWeight

open FrontierMined

/-- Complete normality and the countable chain condition allow weight above the continuum. -/
theorem op8527 : Curated100Frontier8527 :=
  (by
    have := UpperSetSupercontinuumOrdinal.hereditarilyConnected
    exact ⟨UpperSetSupercontinuumOrdinal.Space, inferInstance, inferInstance,
      countableChainCondition_of_preirreducibleSpace,
      fun hw ↦ ForbiddenTriples.c2_1 _ hw UpperSetSupercontinuumOrdinal.not_smallDensity⟩)

end TopologyByExample.OpenProblems.Solutions.UpperOrdinalWeight

end
end _Consolidated_047
