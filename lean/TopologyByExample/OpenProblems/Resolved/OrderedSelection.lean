/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Topology.Algebra.Indicator
import Mathlib.Topology.Order.IsLUB
import Mathlib.Order.Prod.Lex.Basic
import TopologyByExample.Spaces.SuslinLine
import TopologyByExample.Theorems.OrdinalCardinalities
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Order.Separable

/-!
# Ordered examples with a point-countable base and continuous separating family

We reconstruct the consistent examples of perfect nonmetrizable ordered spaces
with a point-countable base discussed in Bennett and Lutzer, *Open Problems in
Topology*, Chapter 13, Question 3. The same example bounds the local density
in the question in *Open Problems in Topology II*, Chapter 1, Question 1.

Under diamond, enumerate all intervals of a nowhere separable Souslin line in
order type ω₁. To each choice attach two sequences converging from opposite
sides. Choose the next point outside the closure of all earlier sequences and
choices. The resulting dense suborder inherits the order topology. Restricting
each countable local base to avoid earlier points gives a point-countable base.

For Bennett and Lutzer, *Recent Progress in General Topology II*, Question 5.22,
use the sequence terms omitted by the selection as clopen cuts. The indicator of
the first cut between distinct points is locally constant as a function of the pair.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Filter Topology TopologicalSpace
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
closure of countably many marks attached to each preceding choice. -/
public theorem selection {X : Type} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [Nontrivial X] (hc : #X = ℵ₁)
    (hn : ∀ c d : X, c < d → ¬ SeparableSpace (Ioo c d))
    (marks : X → Set X) (hmarks : ∀ z, (marks z).Countable) :
    ∃ x : OmegaOne → X, (∀ c d, c < d → ∃ a, x a ∈ Ioo c d) ∧
      ∀ a, x a ∉ closure (⋃ b ∈ Iio a, marks (x b)) := by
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
      ∃ z ∈ W a, z ∉ closure (⋃ b, marks (g b)) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact not_subset.mp fun hsub ↦ hn _ _ (q a).property
      (separableSpace_of_isOpen_isSeparable isOpen_Ioo
        ⟨_, countable_iUnion (fun b ↦ hmarks (g b)), hsub⟩)
  let x : OmegaOne → X := wellFounded_lt.fix fun a rec ↦
    (pick a fun b ↦ rec b.val b.property).choose
  have hx (a : OmegaOne) : x a ∈ W a ∧
      x a ∉ closure (⋃ b ∈ Iio a, marks (x b)) := by
    have he : x a = (pick a fun b ↦ x b.val).choose := by
      dsimp only [x]
      rw [WellFounded.fix_eq]
    have hs := (pick a fun b ↦ x b.val).choose_spec
    rw [← he] at hs
    refine ⟨hs.1, fun h ↦ hs.2 (closure_mono ?_ h)⟩
    intro z hz
    obtain ⟨b, hb, hz⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion.mpr ⟨⟨b, hb⟩, hz⟩
  refine ⟨x, ?_, fun a ↦ (hx a).2⟩
  intro c d hcd
  obtain ⟨a, ha⟩ := hq ⟨(c, d), hcd⟩
  exact ⟨a, by simpa only [W, ha] using (hx a).1⟩

/-- Select the first test on which two points differ. At each point we require
local constancy of all tests through some separating index simultaneously. -/
private theorem first_test {Y I : Type} [TopologicalSpace Y] [LinearOrder I] [WellFoundedLT I]
    [Inhabited I] (test : I → Y → ℝ) (hc : ∀ i, Continuous (test i))
    (hb : ∀ i y, 0 ≤ test i y ∧ test i y ≤ 1)
    (sep : ∀ x y : Y, x ≠ y → ∃ i, test i x ≠ test i y ∧
      ∃ U : Set Y, IsOpen U ∧ x ∈ U ∧ ∀ z ∈ U, ∀ j ≤ i, test j z = test j x) :
    RecentProgress2.HasContinuousSeparatingFamily Y := by
  classical
  let S (x y : Y) := {i | test i x ≠ test i y}
  have ne {x y : Y} (h : x ≠ y) : (S x y).Nonempty := by
    obtain ⟨i, hi, -⟩ := sep x y h
    exact ⟨i, hi⟩
  let r (x y : Y) := if h : x ≠ y then wellFounded_lt.min (S x y) (ne h) else default
  have diff {x y : Y} (h : x ≠ y) : test (r x y) x ≠ test (r x y) y := by
    simp only [r, dite_eq_left h]
    exact wellFounded_lt.min_mem (S x y) (ne h)
  have least {x y : Y} {i : I} (hi : test i x ≠ test i y) : r x y ≤ i := by
    have h : x ≠ y := fun he ↦ hi (congrArg _ he)
    simp only [r, dite_eq_left h]
    exact le_of_not_gt (wellFounded_lt.not_lt_min (S x y) hi)
  refine ⟨fun x y ↦ test (r x y), fun _ _ ↦ ⟨hc _, hb _⟩, fun _ _ h ↦ diff h, ?_⟩
  intro x y h ε hε
  obtain ⟨i, hi, U, ho, hx, hu⟩ := sep x y h
  obtain ⟨j, hj, V, hv, hy, hw⟩ := sep y x h.symm
  refine ⟨U, V, ho, hv, hx, hy, ?_⟩
  intro a ha b hbb z
  have same (k : I) (hk : k ≤ r x y) :
      test k a ≠ test k b ↔ test k x ≠ test k y := by
    rw [hu a ha k (hk.trans (least hi)), hw b hbb k (hk.trans (least hj.symm))]
  have hab := (same _ le_rfl).mpr (diff h)
  have hle := least hab
  have he : r a b = r x y :=
    le_antisymm hle (least ((same _ hle).mp (diff (fun h' ↦ hab (congrArg _ h')))))
  simpa only [he, sub_self, abs_zero] using hε

/-- Countably many marks around a point suffice to separate it from every
other point even after restriction to an arbitrary neighbourhood. -/
private theorem marks_around {X : Type} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] [NoMinOrder X] [NoMaxOrder X] [DenselyOrdered X]
    [FirstCountableTopology X] (x : X) :
    ∃ m : ℕ → X, ∀ U ∈ 𝓝 x, ∀ y : X, x ≠ y →
      ∃ n, m n ∈ U ∧ (x < m n ∧ m n < y ∨ y < m n ∧ m n < x) := by
  obtain ⟨l, -, hl, tl⟩ := exists_seq_strictMono_tendsto x
  obtain ⟨r, -, hr, tr⟩ := exists_seq_strictAnti_tendsto x
  obtain ⟨m, hm⟩ := ((countable_range l).union (countable_range r)).exists_eq_range
    ⟨_, Or.inl (mem_range_self 0)⟩
  refine ⟨m, ?_⟩
  intro U hu y hy
  rcases lt_or_gt_of_ne hy with h | h
  · obtain ⟨k, hk, hk'⟩ := (tr.eventually
      (show ∀ᶠ z in 𝓝 x, z ∈ U ∩ Iio y from Filter.inter_mem hu (isOpen_Iio.mem_nhds h))).exists
    obtain ⟨n, hn⟩ := (show r k ∈ range m by rw [← hm]; exact Or.inr (mem_range_self k))
    exact ⟨n, hn.symm ▸ hk, Or.inl (hn.symm ▸ And.intro (hr k) hk')⟩
  obtain ⟨k, hk, hk'⟩ := (tl.eventually
    (show ∀ᶠ z in 𝓝 x, z ∈ U ∩ Ioi y from Filter.inter_mem hu (isOpen_Ioi.mem_nhds h))).exists
  obtain ⟨n, hn⟩ := (show l k ∈ range m by rw [← hm]; exact Or.inl (mem_range_self k))
  exact ⟨n, hn.symm ▸ hk, Or.inr (hn.symm ▸ And.intro hk' (hl k))⟩

/-- Use the marked cuts in lexicographic order. A mark that is itself selected
is discarded. At a selected point, all earlier cuts are avoided by one open
interval, and only finitely many cuts in the current block need be considered. -/
private theorem separating {X : Type} [TopologicalSpace X] [LinearOrder X]
    [OrderTopology X] (m : X → ℕ → X)
    (hm : ∀ z, ∀ U ∈ 𝓝 z, ∀ y : X, z ≠ y →
      ∃ n, m z n ∈ U ∧ (z < m z n ∧ m z n < y ∨ y < m z n ∧ m z n < z))
    (x : OmegaOne → X)
    (ha : ∀ a, x a ∉ closure (⋃ b ∈ Iio a, insert (x b) (range (m (x b))))) :
    RecentProgress2.HasContinuousSeparatingFamily (range x) := by
  classical
  let c (i : OmegaOne ×ₗ ℕ) := m (x (ofLex i).1) (ofLex i).2
  let A (i : OmegaOne ×ₗ ℕ) : Set (range x) :=
    if c i ∈ range x then ∅ else Subtype.val ⁻¹' Iio (c i)
  let test (i : OmegaOne ×ₗ ℕ) := (A i).indicator (fun _ ↦ (1 : ℝ))
  have ho (i) : IsClopen (A i) := by
    by_cases h : c i ∈ range x
    · simp only [A, ite_eq_left h]; exact isClopen_empty
    simp only [A, ite_eq_right h]
    refine ⟨isOpen_compl_iff.mp ?_, isOpen_Iio.preimage continuous_subtypeVal⟩
    have he : ((Subtype.val : range x → X) ⁻¹' Iio (c i))ᶜ = Subtype.val ⁻¹' Ioi (c i) := by
      ext z
      simp only [mem_compl_iff, mem_preimage, mem_Iio, mem_Ioi, not_lt]
      exact ⟨fun hl ↦ lt_of_le_of_ne hl (fun he ↦ h (he.symm ▸ z.property)), le_of_lt⟩
    rw [he]
    exact isOpen_Ioi.preimage continuous_subtypeVal
  let : Inhabited (OmegaOne ×ₗ ℕ) := ⟨toLex (⊥, 0)⟩
  refine first_test test (fun i ↦ continuous_indicator (by simp [ho i])
    continuous_const.continuousOn) ?_ ?_
  · intro i y
    by_cases hy : y ∈ A i <;> simp [test, hy]
  rintro ⟨_, a, rfl⟩ y hy
  let B := ⋃ b ∈ Iio a, insert (x b) (range (m (x b)))
  obtain ⟨n, hn, hbetween⟩ := hm (x a) (closure B)ᶜ
    (isClosed_closure.isOpen_compl.mem_nhds (ha a)) y.val (fun h ↦ hy (Subtype.ext h))
  let i := toLex (a, n)
  have hmiss : m (x a) n ∉ range x := by
    rintro ⟨b, hb⟩
    rcases lt_trichotomy b a with hlt | rfl | hgt
    · exact hn (subset_closure (mem_iUnion₂.mpr ⟨b, hlt, Or.inl hb.symm⟩))
    · rcases hbetween with h | h
      · exact h.1.ne hb
      exact h.2.ne hb.symm
    exact ha b (subset_closure (mem_iUnion₂.mpr ⟨a, hgt, Or.inr ⟨n, hb.symm⟩⟩))
  refine ⟨i, ?_, ?_⟩
  · rcases hbetween with ⟨h₁, h₂⟩ | ⟨h₁, h₂⟩ <;>
      simp [test, A, i, c, -Set.mem_range, hmiss, h₁, h₂.not_gt]
  let F := m (x a) '' Iic n \ range x
  have hF : IsClosed F := (((finite_Iic n).image _).subset sdiff_subset).isClosed
  have hx : x a ∈ (closure B)ᶜ ∩ Fᶜ := ⟨ha a, fun hf ↦ hf.2 (mem_range_self a)⟩
  obtain ⟨V, hV, hv, hxa, hs⟩ := exists_isOpen_ordConnected_mem_subset
    (isClosed_closure.isOpen_compl.inter hF.isOpen_compl) hx
  refine ⟨Subtype.val ⁻¹' V, hV.preimage continuous_subtypeVal, hxa, ?_⟩
  intro z hz j hj
  by_cases hc : c j ∈ range x
  · simp [test, A, -Set.mem_range, hc]
  have hnot : c j ∉ V := by
    intro hmV
    rcases Prod.Lex.le_iff.mp hj with hl | ⟨he, hle⟩
    · exact (hs hmV).1 (subset_closure (mem_iUnion₂.mpr
        ⟨(ofLex j).1, hl, Or.inr ⟨(ofLex j).2, rfl⟩⟩))
    change (ofLex j).1 = a at he
    exact (hs hmV).2 ⟨⟨(ofLex j).2, hle, by simp [c, he]⟩, hc⟩
  have he : z.val < c j ↔ x a < c j :=
    ⟨fun h ↦ lt_of_not_ge fun hg ↦ hnot (hv.out hz hxa ⟨h.le, hg⟩),
      fun h ↦ lt_of_not_ge fun hg ↦ hnot (hv.out hxa hz ⟨h.le, hg⟩)⟩
  simp [test, A, -Set.mem_range, hc, Set.indicator, he]

private theorem witness (h : OrdinalCombinatorics.Diamond) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), GeneralAndOrdered.IsLOTS Y ∧
      IsGOSpace Y ∧ GeneralAndOrdered.IsPerfectTopSpace Y ∧
      Opit2Ch01To17.HasLocalDensityLe Y (Cardinal.aleph 2) ∧ HasPointCountableBase Y ∧
      RecentProgress2.HasContinuousSeparatingFamily Y ∧ ¬ MetrizableSpace Y := by
  let ht := SetTheory.existsBinarySouslinTree_of_diamond h
  let L := SuslinLine.chosenLine ht
  have hc : #L.Reduced = ℵ₁ := (show #L.Reduced = 𝔠 from L.cardinality_continuum).trans
    (SetTheory.ch_of_diamond h)
  choose m hm using fun z : L.Reduced ↦ marks_around z
  obtain ⟨x, hit, havoid⟩ := selection hc L.reduced_interval_nonseparable
    (fun z ↦ insert z (range (m z))) (fun z ↦ (countable_range (m z)).insert z)
  have hs (a) : x a ∉ closure (x '' Iio a) := by
    intro hz
    refine havoid a (closure_mono ?_ hz)
    rintro _ ⟨b, hb, rfl⟩
    exact mem_iUnion₂.mpr ⟨b, hb, Or.inl rfl⟩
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
    ?_, base_of_selection x hs, separating m hm x havoid, ?_⟩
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
  obtain ⟨X, t, _, hg, hp, _, hb, _, hn⟩ := witness h
  exact ⟨X, t, hg, hp, hb, hn⟩

/-- TBE-OP-1373. The order on the selection induces its subspace topology. -/
public theorem op1373 (h : OrdinalCombinatorics.Diamond) :
    GeneralAndOrdered.BennettLutzerPerfectLOTSPCBNonMetrizable := by
  obtain ⟨X, t, ho, _, hp, _, hb, _, hn⟩ := witness h
  exact ⟨X, t, ho, hp, hb, hn⟩

/-- TBE-OP-0804. The selection has at most ℵ₁ points, hence meets the local bound. -/
public theorem not_op0804 (h : OrdinalCombinatorics.Diamond) :
    ¬ Opit2Ch01To17.BennettLutzerPerfectGOLocalDensityPointCountableBaseMetrizable := by
  obtain ⟨X, t, _, hg, hp, hd, hb, _, hn⟩ := witness h
  exact fun he ↦ hn (he X hg hp hd hb)

/-- TBE-OP-2709. The least separating cut varies locally constantly off the diagonal. -/
public theorem op2709 (h : OrdinalCombinatorics.Diamond) :
    RecentProgress2.BennettLutzerZfcNonmetrizablePerfectLotsContinuousSeparatingFamily := by
  obtain ⟨X, t, ho, _, hp, _, _, hc, hn⟩ := witness h
  exact ⟨X, t, ho, hp, hc, hn⟩

end TopologyByExample.OpenProblems.Resolved.OrderedSelection
