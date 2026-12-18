/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Spaces.SuslinLine
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Order.Separable

/-!
# Ordered examples with a point-countable base

We reconstruct the consistent examples of perfect nonmetrizable ordered spaces
with a point-countable base discussed in Bennett and Lutzer, *Open Problems in
Topology*, Chapter 13, Question 3. The same example bounds the local density
in the question in *Open Problems in Topology II*, Chapter 1, Question 1.

Under diamond, enumerate all intervals of a nowhere separable Souslin line in
order type ω₁, choosing a point in each interval outside the closure of the earlier
choices. The resulting dense suborder inherits the order topology. Restricting
each countable local base to avoid earlier points gives a point-countable base.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrderedSelection

/-- A left-separated sequence of length ω₁ in a first-countable space
has a point-countable base on its range. -/
private theorem base_of_selection {X : Type} [TopologicalSpace X] [FirstCountableTopology X]
    (x : OmegaOne → X) (h : ∀ a, x a ∉ closure (x '' Iio a)) :
    HasPointCountableBase (range x) := by
  let y (a : OmegaOne) : range x := ⟨x a, mem_range_self a⟩
  choose B hb hB using fun a ↦ (nhds_basis_opens (y a)).exists_antitone_subbasis
  let U (a : OmegaOne) (n : ℕ) :=
    B a n ∩ (Subtype.val ⁻¹' (closure (x '' Iio a))ᶜ : Set (range x))
  refine ⟨⋃ a, range (U a), isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · intro V hv
    obtain ⟨a, n, rfl⟩ := mem_iUnion.mp hv
    exact (hb a n).2.inter (isClosed_closure.isOpen_compl.preimage continuous_subtypeVal)
  · rintro ⟨_, a, rfl⟩ V hy hv
    obtain ⟨n, hn⟩ := (hB a).mem_iff.mp (hv.mem_nhds hy)
    exact ⟨U a n, mem_iUnion.mpr ⟨a, mem_range_self n⟩, ⟨(hb a n).1, h a⟩,
      inter_subset_left.trans hn⟩
  rintro ⟨_, b, rfl⟩
  refine ((OmegaOne.countable_Iic b).biUnion fun a _ ↦ countable_range (U a)).mono ?_
  rintro V ⟨hv, hm⟩
  obtain ⟨a, n, rfl⟩ := mem_iUnion.mp hv
  exact mem_iUnion₂.mpr ⟨a, show a ≤ b from le_of_not_gt fun hab ↦
    hm.2 (subset_closure (mem_image_of_mem x (show b ∈ Iio a from hab))), mem_range_self n⟩

/-- Enumerate the nonempty intervals and make each choice outside the
closure of all the preceding choices. -/
private theorem selection {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [Nontrivial X] (hc : #X = ℵ₁)
    (hn : ∀ c d : X, c < d → ¬ SeparableSpace (Ioo c d)) :
    ∃ x : OmegaOne → X, (∀ c d, c < d → ∃ a, x a ∈ Ioo c d) ∧
      ∀ a, x a ∉ closure (x '' Iio a) := by
  classical
  let P := {p : X × X // p.1 < p.2}
  have : Nonempty P := by
    obtain ⟨c, d, hcd⟩ := exists_pair_lt X
    exact ⟨⟨(c, d), hcd⟩⟩
  have hcard : #P ≤ #OmegaOne := by
    refine (Cardinal.mk_subtype_le _).trans ?_
    rw [Cardinal.mk_prod, Cardinal.lift_id, hc, OrdinalCardinalities.omegaOne,
      Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)]
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hcard
  let q : OmegaOne → P := Function.invFun e
  have hq : Function.Surjective q :=
    Function.LeftInverse.surjective (Function.leftInverse_invFun e.injective)
  let W (a : OmegaOne) := Ioo (q a).val.1 (q a).val.2
  have pick (a : OmegaOne) (g : Iio a → X) :
      ∃ z ∈ W a, z ∉ closure (range g) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact not_subset.mp fun hsub ↦ hn _ _ (q a).property
      (separableSpace_of_isOpen_isSeparable isOpen_Ioo ⟨_, countable_range g, hsub⟩)
  let x : OmegaOne → X := wellFounded_lt.fix fun a rec ↦
    (pick a fun b ↦ rec b.val b.property).choose
  have hx (a : OmegaOne) : x a ∈ W a ∧ x a ∉ closure (x '' Iio a) := by
    have he : x a = (pick a fun b ↦ x b.val).choose := by
      dsimp only [x]
      rw [WellFounded.fix_eq]
    have hs := (pick a fun b ↦ x b.val).choose_spec
    rw [← he] at hs
    refine ⟨hs.1, fun h ↦ hs.2 (closure_mono ?_ h)⟩
    rintro _ ⟨b, hb, rfl⟩
    exact ⟨⟨b, hb⟩, rfl⟩
  refine ⟨x, ?_, fun a ↦ (hx a).2⟩
  intro c d hcd
  obtain ⟨a, ha⟩ := hq ⟨(c, d), hcd⟩
  exact ⟨a, by simpa only [W, ha] using (hx a).1⟩

private theorem witness (h : OrdinalCombinatorics.Diamond) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), GeneralAndOrdered.IsLOTS Y ∧
      IsGOSpace Y ∧ GeneralAndOrdered.IsPerfectTopSpace Y ∧
      Opit2Ch01To17.HasLocalDensityLe Y (Cardinal.aleph 2) ∧ HasPointCountableBase Y ∧
      ¬ MetrizableSpace Y := by
  let ht := SetTheory.existsBinarySouslinTree_of_diamond h
  let L := SuslinLine.chosenLine ht
  have hc : #L.Reduced = ℵ₁ := (show #L.Reduced = 𝔠 from L.cardinality_continuum).trans
    (SetTheory.ch_of_diamond h)
  obtain ⟨x, hit, hs⟩ := selection hc L.reduced_interval_nonseparable
  have hd : Dense (range x) := by
    refine dense_iff_exists_between.mpr fun c d hcd ↦ ?_
    obtain ⟨a, ha⟩ := hit c d hcd
    exact ⟨x a, mem_range_self a, ha⟩
  have : OrderTopology (range x) := by
    refine induced_orderTopology (Subtype.val : range x → L.Reduced) Iff.rfl ?_
    intro c d hcd
    obtain ⟨a, ha⟩ := hit c d hcd
    exact ⟨⟨x a, mem_range_self a⟩, ha⟩
  have : HereditarilyLindelofSpace L.Reduced :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  have : PerfectlyNormalSpace (range x) :=
    perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace
  refine ⟨range x, inferInstance, ⟨inferInstance, inferInstance⟩,
    ⟨inferInstance, inferInstance, _, isTopologicalBasis_isOpen_ordConnected,
      fun _ hV ↦ hV.2⟩, fun _ hF ↦ PerfectlyNormalSpace.closed_gdelta hF,
    ?_, base_of_selection x hs, ?_⟩
  · intro y
    refine ⟨univ, isOpen_univ, mem_univ y, ?_⟩
    calc topDensity (univ : Set (range x)) ≤ #(univ : Set (range x)) :=
           csInf_le' ⟨univ, dense_univ, Cardinal.mk_univ⟩
         _ = #(range x) := Cardinal.mk_univ
         _ ≤ #OmegaOne := Cardinal.mk_range_le
         _ = ℵ₁ := OrdinalCardinalities.omegaOne
         _ ≤ Cardinal.aleph 2 := Cardinal.aleph_le_aleph.mpr (by norm_num)
  intro hm
  obtain ⟨D, hD, hDense⟩ := (inferInstance : SeparableSpace (range x))
  exact L.reduced_nonseparable ⟨_, hD.image Subtype.val,
    hd.denseRange_subtypeVal.dense_image continuous_subtypeVal hDense⟩

/-- TBE-OP-0614. The selected order gives a perfect GO-space. -/
public theorem op0614 (h : OrdinalCombinatorics.Diamond) :
    Opit1MobiOrderedCpMauldin.HeathPerfectGoPointCountableBaseNonMetrizable := by
  obtain ⟨X, t, _, hg, hp, _, hb, hn⟩ := witness h
  exact ⟨X, t, hg, hp, hb, hn⟩

/-- TBE-OP-1373. The order on the selection induces its subspace topology. -/
public theorem op1373 (h : OrdinalCombinatorics.Diamond) :
    GeneralAndOrdered.BennettLutzerPerfectLOTSPCBNonMetrizable := by
  obtain ⟨X, t, ho, _, hp, _, hb, hn⟩ := witness h
  exact ⟨X, t, ho, hp, hb, hn⟩

/-- TBE-OP-0804. The selection has at most ℵ₁ points, hence meets the local bound. -/
public theorem not_op0804 (h : OrdinalCombinatorics.Diamond) :
    ¬ Opit2Ch01To17.BennettLutzerPerfectGOLocalDensityPointCountableBaseMetrizable := by
  obtain ⟨X, t, _, hg, hp, hd, hb, hn⟩ := witness h
  exact fun he ↦ hn (he X hg hp hd hb)

end TopologyByExample.OpenProblems.Resolved.OrderedSelection
