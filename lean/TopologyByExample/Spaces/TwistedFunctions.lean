/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import TopologyByExample.Operators.JonesChain
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Twisted cylinder functions

Let `K` be the real line or the group of integers. For a finite set `F` of real numbers, a function
`φ` on the finite sets of real numbers with values in `K` and a real number `t`, let `p` be a real
number that codes the triple `(F, φ, t)`. If `p` is not in `F`, consider the function on the
countable sets of real numbers whose value at `s` is `φ (F ∩ s)` if `p` is not in `s`, and
`φ (F ∩ s) + 1` if `p` is in `s`. The space `TwistedFunctions K` consists of these functions, with
the topology of pointwise convergence.

It is a dense subspace of the power of `K`, so it satisfies the countable chain condition. Its
compact sets are finite, it is metacompact and meagre in itself, and it is not countably tight.
The functions for `F = ∅` and `φ = 0` form a thick family. For the real line the space is connected
and locally connected, and for the integers it has a base of clopen sets.

## Main definitions

* `TopologyByExample.TwistedFunctions`: the space.
* `TopologyByExample.TwistedFunctions.chainBase`: the data for a chain of copies of the space.

## Main statements

* `TopologyByExample.TwistedFunctions.metacompactSpace`
* `TopologyByExample.TwistedFunctions.anticompactSpace`
* `TopologyByExample.TwistedFunctions.isThick_unit`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace TwistedFunctions

/-- The countable sets of real numbers. -/
abbrev Coord : Type := {s : Set ℝ // s.Countable}

/-- The triples of a finite set, a function on finite sets and a real number. -/
abbrev Data (K : Type) [Zero K] : Type := (Finset ℝ × (Finset ℝ →₀ K)) × ℝ

/-- The finite set of coordinates. -/
def finite (s : Finset ℝ) : Coord := ⟨s, s.finite_toSet.countable⟩

/-- The singletons as coordinates. -/
def single (p : ℝ) : Coord := ⟨{p}, countable_singleton p⟩

/-- The empty set as a coordinate. -/
def empty : Coord := ⟨∅, countable_empty⟩

open Classical in
/-- The part of a finite set in a countable set. -/
def cut (F : Finset ℝ) (s : Coord) : Finset ℝ := F.filter (· ∈ s.val)

/-- The elements of the part. -/
theorem mem_cut {F : Finset ℝ} {s : Coord} {p : ℝ} : p ∈ cut F s ↔ p ∈ F ∧ p ∈ s.val := by
  simp [cut]

/-- Two sets have the same part in a finite set if they contain the same elements of it. -/
theorem cut_eq_iff {F : Finset ℝ} {s t : Coord} :
    cut F s = cut F t ↔ ∀ p ∈ F, p ∈ s.val ↔ p ∈ t.val := by
  simp only [Finset.ext_iff, mem_cut]
  exact ⟨fun h a ha ↦ by simpa [ha] using h a, fun h a ↦ and_congr_right fun ha ↦ h a ha⟩

/-- The part in the empty set. -/
@[simp]
theorem cut_empty (F : Finset ℝ) : cut F empty = ∅ := by ext; simp [mem_cut, empty]

/-- The part in the set of one point outside the finite set. -/
theorem cut_single_of_notMem {F : Finset ℝ} {p : ℝ} (hp : p ∉ F) : cut F (single p) = ∅ := by
  ext q
  simp only [mem_cut, single, mem_singleton_iff, Finset.notMem_empty, iff_false, not_and]
  rintro hq rfl
  exact hp hq

/-- Finitely many countable sets are distinguished by their parts in a finite set. -/
theorem exists_injOn (s : Finset Coord) : ∃ F : Finset ℝ, InjOn (cut F) s := by
  classical
  have h (x y : Coord) : ∃ F : Finset ℝ, cut F x = cut F y → x = y := by
    by_cases hxy : x = y
    · exact ⟨∅, fun _ ↦ hxy⟩
    · obtain ⟨p, hp⟩ : ∃ p, ¬(p ∈ x.val ↔ p ∈ y.val) := by
        by_contra! h
        exact hxy (Subtype.ext (Set.ext h))
      exact ⟨{p}, fun h ↦ (hp (cut_eq_iff.1 h p (by simp))).elim⟩
  choose F hF using h
  refine ⟨s.biUnion fun x ↦ s.biUnion (F x), fun x hx y hy hxy ↦
    hF x y (cut_eq_iff.2 fun p hp ↦ ?_)⟩
  exact cut_eq_iff.1 hxy p (Finset.mem_biUnion.2 ⟨x, hx, Finset.mem_biUnion.2 ⟨y, hy, hp⟩⟩)

variable (K : Type)

/-- The size of the scalars is at most that of the continuum. -/
class SmallScalars : Prop where
  /-- The bound for the size. -/
  mk_le : #K ≤ 𝔠

instance : SmallScalars ℝ := ⟨mk_real.le⟩

instance : SmallScalars ℤ := ⟨by simpa using aleph0_le_continuum⟩

variable {K} [NormedRing K] [NormOneClass K] [SmallScalars K]

attribute [local instance] NormOneClass.nontrivial

/-- The set of the triples has the size of the continuum. -/
theorem mk_data : #(Data K) = 𝔠 := by
  have h : #(Finset ℝ →₀ K) = 𝔠 := by
    simp only [mk_finsupp_lift_of_infinite, mk_finset_of_infinite, mk_real, lift_id]
    exact max_eq_left SmallScalars.mk_le
  simp only [Data, mk_prod, h, mk_finset_of_infinite, mk_real, lift_id, continuum_mul_self]

/-- An injective code for the triples. -/
def code (x : Data K) : ℝ := (Cardinal.eq.1 (mk_data.trans mk_real.symm) : Nonempty _).some x

/-- Different triples have different codes. -/
theorem code_injective : Function.Injective (code : Data K → ℝ) := Equiv.injective _

open Classical in
/-- The function that belongs to a triple. -/
def val (x : Data K) (s : Coord) : K := x.1.2 (cut x.1.1 s) + if code x ∈ s.val then 1 else 0

/-- The value at the empty set. -/
theorem val_empty (x : Data K) : val x empty = x.1.2 ∅ := by
  rw [val, cut_empty]
  simp [empty]

/-- The space of the functions whose codes are outside the finite set. -/
def _root_.TopologyByExample.TwistedFunctions (K : Type) [NormedRing K] [NormOneClass K]
    [SmallScalars K] : Type :=
  {f : Coord → K | ∃ x : Data K, code x ∉ x.1.1 ∧ val x = f}

instance : CoeFun (TwistedFunctions K) fun _ ↦ Coord → K := ⟨Subtype.val⟩

/-- The function of an admissible triple. -/
def mk (x : Data K) (hx : code x ∉ x.1.1) : TwistedFunctions K := ⟨val x, x, hx, rfl⟩

/-- A triple for a function of the space. -/
def data (f : TwistedFunctions K) : Data K := f.property.choose

/-- The code lies outside the finite set. -/
theorem code_notMem (f : TwistedFunctions K) : code (data f) ∉ (data f).1.1 :=
  f.property.choose_spec.1

/-- The chosen triple gives the function. -/
theorem val_data (f : TwistedFunctions K) : val (data f) = f := f.property.choose_spec.2

/-- Different functions have different triples. -/
theorem data_injective : Function.Injective (data : TwistedFunctions K → Data K) :=
  fun f g h ↦ Subtype.ext (by rw [← val_data f, ← val_data g, h])

/-- Functions with the same values are equal. -/
@[ext]
theorem ext {f g : TwistedFunctions K} (h : ∀ s, f s = g s) : f = g := Subtype.ext (funext h)

/-- The finite set on which a function of the space depends. -/
def support (f : TwistedFunctions K) : Finset ℝ :=
  open Classical in insert (code (data f)) (data f).1.1

/-- The value depends only on the part of the set in the support. -/
theorem eq_of_support (f : TwistedFunctions K) {s t : Coord}
    (h : ∀ p ∈ support f, p ∈ s.val ↔ p ∈ t.val) : f s = f t := by
  classical
  rw [← val_data f, val, val, cut_eq_iff.2 fun p hp ↦ h p (Finset.mem_insert_of_mem hp)]
  simp only [h _ (Finset.mem_insert_self _ _)]

/-- The value at a point outside the support is the value at the empty set. -/
theorem single_eq_of_notMem (f : TwistedFunctions K) {p : ℝ} (hp : p ∉ support f) :
    f (single p) = f empty :=
  eq_of_support f fun q hq ↦ by
    have : q ≠ p := fun h ↦ hp (h ▸ hq)
    simp [single, empty, this]

/-- The value at the code. -/
theorem single_code (f : TwistedFunctions K) : f (single (code (data f))) = f empty + 1 := by
  rw [← val_data f, val_empty, val, cut_single_of_notMem (code_notMem f)]
  simp [single]

/-- The value at the code is not the value at the empty set. -/
theorem single_code_ne (f : TwistedFunctions K) : f (single (code (data f))) ≠ f empty := by
  rw [single_code]
  simp

/-- A value is changed by adding the code of a function to a set. -/
theorem apply_insert (f : TwistedFunctions K) {s t : Coord} (hs : code (data f) ∉ s.val)
    (ht : code (data f) ∈ t.val) (h : ∀ p ∈ (data f).1.1, p ∈ s.val ↔ p ∈ t.val) :
    f t = f s + 1 := by
  rw [← val_data f, val, val, cut_eq_iff.2 h]
  simp [hs, ht]

/-- All values on a countable set of coordinates can be given by a function of finite parts. -/
theorem exists_eq_cut (F : Finset ℝ) (φ : Finset ℝ → K) {J : Set Coord} (hJ : J.Countable) :
    ∃ f : TwistedFunctions K, ∀ s ∈ J, f s = φ (cut F s) := by
  classical
  let ψ : Finset ℝ →₀ K := Finsupp.onFinset F.powerset (fun S ↦ if S ⊆ F then φ S else 0)
    fun S hS ↦ by
      by_contra h
      exact hS (ite_eq_right fun h' ↦ h (Finset.mem_powerset.2 h'))
  have hψ (s : Coord) : ψ (cut F s) = φ (cut F s) :=
    ite_eq_left fun p hp ↦ (mem_cut.1 hp).1
  have hbad : (F ∪ (⋃ s ∈ J, s.val) : Set ℝ).Countable :=
    F.countable_toSet.union (hJ.biUnion fun s _ ↦ s.property)
  have hinj : Function.Injective fun t : ℝ ↦ code ((F, ψ), t) :=
    fun t t' h ↦ (Prod.ext_iff.1 (code_injective h)).2
  obtain ⟨t, ht⟩ : ∃ t : ℝ, code ((F, ψ), t) ∉ (F ∪ (⋃ s ∈ J, s.val) : Set ℝ) := by
    by_contra! h
    exact not_countable_univ (α := ℝ) ((hbad.preimage hinj).mono fun t _ ↦ h t)
  refine ⟨mk ((F, ψ), t) fun h ↦ ht (Or.inl h), fun s hs ↦ ?_⟩
  have h : code ((F, ψ), t) ∉ s.val := fun h ↦ ht (Or.inr (mem_iUnion₂.2 ⟨s, hs, h⟩))
  change ψ (cut F s) + (if code ((F, ψ), t) ∈ s.val then 1 else 0) = _
  rw [ite_eq_right h, add_zero, hψ]

/-- Finitely many values can be prescribed. -/
theorem exists_eqOn (s : Finset Coord) (g : Coord → K) :
    ∃ f : TwistedFunctions K, EqOn f g s := by
  classical
  obtain ⟨F, hF⟩ := exists_injOn s
  obtain ⟨f, hf⟩ := exists_eq_cut F
    (fun S ↦ if h : ∃ x ∈ s, cut F x = S then g h.choose else 0) s.countable_toSet
  refine ⟨f, fun x hx ↦ (hf x hx).trans ?_⟩
  have h : ∃ y ∈ s, cut F y = cut F x := ⟨x, hx, rfl⟩
  rw [dite_eq_left h, hF h.choose_spec.1 hx h.choose_spec.2]

/-- The function that belongs to the empty set, the function zero and a real number. -/
def unit (t : ℝ) : TwistedFunctions K := mk ((∅, 0), t) (by simp)

/-- The code of the function `unit t`. -/
def unitCode (K : Type) [NormedRing K] [NormOneClass K] [SmallScalars K] (t : ℝ) : ℝ :=
  code (((∅, 0), t) : Data K)

/-- Different numbers have different codes. -/
theorem unitCode_injective : Function.Injective (unitCode K) :=
  fun _ _ h ↦ (Prod.ext_iff.1 (code_injective h)).2

open Classical in
/-- The values of the function `unit t`. -/
theorem unit_apply (t : ℝ) (s : Coord) :
    (unit t : TwistedFunctions K) s = if unitCode K t ∈ s.val then 1 else 0 := by
  change (0 : Finset ℝ →₀ K) _ + _ = _
  rw [Finsupp.zero_apply, zero_add]
  rfl

/-- The function `unit t` is zero at the empty set. -/
theorem unit_empty (t : ℝ) : (unit t : TwistedFunctions K) empty = 0 := by
  simp [unit_apply, empty]

/-! ### Topology -/

instance : TopologicalSpace (TwistedFunctions K) := instTopologicalSpaceSubtype

/-- The topology is that of pointwise convergence. -/
theorem isInducing_coe : IsInducing (fun f : TwistedFunctions K ↦ (f : Coord → K)) := ⟨rfl⟩

/-- The evaluations are continuous. -/
theorem continuous_apply (s : Coord) : Continuous fun f : TwistedFunctions K ↦ f s :=
  (_root_.continuous_apply s).comp continuous_subtypeVal

/-- The space is a subspace of the power. -/
theorem isEmbedding_coe : IsEmbedding (fun f : TwistedFunctions K ↦ (f : Coord → K)) :=
  ⟨isInducing_coe, Subtype.val_injective⟩

instance : T2Space (TwistedFunctions K) := isEmbedding_coe.t2Space

instance : CompletelyRegularSpace (TwistedFunctions K) := isInducing_coe.completelyRegularSpace

/-- Every neighbourhood contains the functions that are close at finitely many coordinates. -/
theorem exists_box {f : TwistedFunctions K} {U : Set (TwistedFunctions K)} (hU : U ∈ 𝓝 f) :
    ∃ (s : Finset Coord) (ε : Coord → ℝ), (∀ i, 0 < ε i) ∧
      ∀ g : TwistedFunctions K, (∀ i ∈ s, dist (g i) (f i) < ε i) → g ∈ U := by
  rw [isInducing_coe.nhds_eq_comap] at hU
  obtain ⟨W, hW, hWU⟩ := hU
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨s, A, hA, hs⟩ := hW
  choose ε hε hεA using fun i ↦ Metric.mem_nhds_iff.1 (hA i)
  exact ⟨s, ε, hε, fun g hg ↦ hWU (hs fun i hi ↦ hεA i (hg i hi))⟩

/-- A box is open. -/
theorem isOpen_box (s : Finset Coord) (ε : Coord → ℝ) (f : Coord → K) :
    IsOpen {g : TwistedFunctions K | ∀ i ∈ s, dist (g i) (f i) < ε i} := by
  have : {g : TwistedFunctions K | ∀ i ∈ s, dist (g i) (f i) < ε i} =
      ⋂ i ∈ s, {g | dist (g i) (f i) < ε i} := by ext; simp
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦
    isOpen_lt ((continuous_apply i).dist continuous_const) continuous_const

/-- The functions are dense in the power. -/
theorem denseRange_coe : DenseRange (fun f : TwistedFunctions K ↦ (f : Coord → K)) := by
  refine dense_iff_inter_open.2 fun U hU ⟨g, hg⟩ ↦ ?_
  obtain ⟨s, A, hA, hs⟩ := isOpen_pi_iff.1 hU g hg
  obtain ⟨f, hf⟩ := exists_eqOn s g
  exact ⟨f, hs fun i hi ↦ show f i ∈ A i from (hf hi).symm ▸ (hA i hi).2, f, rfl⟩

/-- The space satisfies the countable chain condition. -/
theorem countableChainCondition [SeparableSpace K] : ∀ S : Set (Set (TwistedFunctions K)),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  DenseProduct.countableChainCondition isInducing_coe denseRange_coe

/-- The functions whose value at a point is not that at the empty set form an open set. -/
theorem isOpen_ne (p : ℝ) : IsOpen {f : TwistedFunctions K | f (single p) ≠ f empty} :=
  isOpen_ne_fun (continuous_apply _) (continuous_apply _)

/-- Only finitely many points have a value other than that at the empty set. -/
theorem finite_ne (f : TwistedFunctions K) : {p | f (single p) ≠ f empty}.Finite :=
  (support f).finite_toSet.subset fun _ hp ↦ by_contra fun h ↦ hp (single_eq_of_notMem f h)

/-- The space is metacompact. -/
theorem metacompactSpace : MetacompactSpace (TwistedFunctions K) := by
  refine metacompactSpace_of_pointFinite_nhds
    (O := fun f ↦ {g | g (single (code (data f))) ≠ g empty})
    (fun f ↦ ⟨isOpen_ne _, single_code_ne f⟩) fun g ↦ ?_
  exact (finite_ne g).preimage (f := fun f ↦ code (data f))
    (code_injective.comp data_injective).injOn

/-! ### Compact sets -/

/-- For a sequence of functions whose codes are new there is a countable set of codes at which all
of them differ from their value at the empty set. -/
theorem exists_coord (u : ℕ → TwistedFunctions K)
    (hu : ∀ k j, k < j → code (data (u j)) ∉ support (u k)) :
    ∃ s : Coord, s.val ⊆ range (fun k ↦ code (data (u k))) ∧
      ∀ k, 1 / 2 ≤ ‖u k s - u k empty‖ := by
  classical
  let p (k : ℕ) : ℝ := code (data (u k))
  let S : ℕ → Finset ℝ := Nat.rec ∅ fun k S ↦
    if 1 / 2 ≤ ‖u k (finite S) - u k empty‖ then S else insert (p k) S
  have hS (k) : S (k + 1) = if 1 / 2 ≤ ‖u k (finite (S k)) - u k empty‖ then S k
    else insert (p k) (S k) := rfl
  have hsub (k) : S k ⊆ S (k + 1) := by
    rw [hS]; split_ifs
    exacts [Subset.rfl, Finset.subset_insert _ _]
  have hmem (k) : ∀ q ∈ S (k + 1), q ∈ S k ∨ q = p k := by
    intro q hq
    rw [hS] at hq; split_ifs at hq
    exacts [Or.inl hq, (Finset.mem_insert.1 hq).symm]
  have hmono : Monotone S := monotone_nat_of_le_succ hsub
  have hr (k) : ∀ q ∈ S k, ∃ j < k, q = p j := by
    induction k with
    | zero => exact fun q hq ↦ (Finset.notMem_empty q hq).elim
    | succ k ih =>
      intro q hq
      rcases hmem k q hq with hq | hq
      · obtain ⟨j, hj, h⟩ := ih q hq
        exact ⟨j, hj.trans (Nat.lt_succ_self k), h⟩
      · exact ⟨k, Nat.lt_succ_self k, hq⟩
  have hp (k) : p k ∈ support (u k) := Finset.mem_insert_self _ _
  have hnot (k) : p k ∉ S k := fun h ↦ by
    obtain ⟨j, hj, h⟩ := hr k _ h
    exact hu j k hj (show p k ∈ support (u j) from h ▸ hp j)
  have hstay (k j) (hkj : k + 1 ≤ j) : ∀ q ∈ support (u k), q ∈ S j → q ∈ S (k + 1) := by
    induction j, hkj using Nat.le_induction with
    | base => exact fun _ _ h ↦ h
    | succ j hj ih =>
      intro q hq hqS
      rcases hmem j q hqS with h | rfl
      · exact ih q hq h
      · exact (hu k j hj hq).elim
  have hSc : (⋃ k : ℕ, {q | q ∈ S k}).Countable := by
    refine countable_iUnion fun k ↦ ?_
    exact (S k).finite_toSet.countable
  let s : Coord := ⟨_, hSc⟩
  refine ⟨s, iUnion_subset fun k q hq ↦ ?_, fun k ↦ ?_⟩
  · obtain ⟨j, -, h⟩ := hr k q hq
    exact ⟨j, h.symm⟩
  · have h : u k s = u k (finite (S (k + 1))) := by
      refine eq_of_support _ fun q hq ↦ ⟨fun h ↦ ?_, fun h ↦ mem_iUnion.2 ⟨k + 1, h⟩⟩
      obtain ⟨j, hj⟩ := mem_iUnion.1 h
      exact hstay k _ (le_max_right j (k + 1)) q hq (hmono (le_max_left _ _) hj)
    rw [h, hS]
    split_ifs with hc
    · exact hc
    · have h1 : u k (finite (insert (p k) (S k))) = u k (finite (S k)) + 1 := by
        refine apply_insert _ (hnot k) (Finset.mem_insert_self _ _) fun q hq ↦ ?_
        have : q ≠ p k := fun h ↦
          code_notMem (u k) (show p k ∈ _ from h ▸ hq)
        simp [finite, this]
      have h2 : ‖(1 : K)‖ ≤ ‖u k (finite (S k)) + 1 - u k empty‖ +
          ‖u k (finite (S k)) - u k empty‖ := by
        refine le_trans (le_of_eq ?_) (norm_sub_le _ _)
        congr 1; abel
      rw [norm_one] at h2
      rw [h1]
      linarith

/-- The compact sets are finite. -/
theorem anticompactSpace : AnticompactSpace (TwistedFunctions K) := by
  refine ⟨fun C hC ↦ by_contra fun hinf ↦ ?_⟩
  obtain ⟨u, huC, hu⟩ := exists_seq_of_forall_finset_exists (fun f ↦ f ∈ C)
    (fun f g : TwistedFunctions K ↦ code (data g) ∉ support f) fun T hT ↦ by
      have hfin : {g : TwistedFunctions K | ∃ f ∈ T, code (data g) ∈ support f}.Finite := by
        have : {g : TwistedFunctions K | ∃ f ∈ T, code (data g) ∈ support f} =
            (fun g ↦ code (data g)) ⁻¹' ⋃ f ∈ T, support f := by ext; simp
        rw [this]
        exact (T.finite_toSet.biUnion fun f _ ↦ (support f).finite_toSet).preimage
          (code_injective.comp data_injective).injOn
      obtain ⟨g, hg, hgT⟩ := (show C.Infinite from hinf).exists_notMem_finite hfin
      exact ⟨g, hg, fun f hf h ↦ hgT ⟨f, hf, h⟩⟩
  have hinj : Function.Injective fun k ↦ code (data (u k)) := by
    have key (k j : ℕ) (hkj : k < j) : code (data (u k)) ≠ code (data (u j)) := fun h ↦
      hu k j hkj (h ▸ Finset.mem_insert_self _ _)
    intro k j h
    rcases lt_trichotomy k j with hkj | hkj | hkj
    exacts [(key k j hkj h).elim, hkj, (key j k hkj h.symm).elim]
  choose s hs hsu using fun m ↦ exists_coord (fun k ↦ u (k + m))
    fun k j hkj ↦ hu _ _ (Nat.add_lt_add_right hkj m)
  obtain ⟨y, -, hy⟩ := hC (f := map u atTop)
    (le_principal_iff.2 (mem_map.2 (Eventually.of_forall huC)))
  obtain ⟨m, hm⟩ := ((support y).finite_toSet.preimage hinj.injOn).bddAbove
  have h1 : y (s (m + 1)) = y empty := eq_of_support y fun q hq ↦ by
    refine ⟨fun h ↦ ?_, fun h ↦ h.elim⟩
    obtain ⟨k, rfl⟩ := hs (m + 1) h
    have : k + (m + 1) ≤ m := hm hq
    omega
  have hO : {f : TwistedFunctions K | ‖f (s (m + 1)) - f empty‖ < 1 / 2} ∈ 𝓝 y := by
    refine (isOpen_lt ((continuous_apply _).sub (continuous_apply _)).norm
      continuous_const).mem_nhds ?_
    simp [h1]
  have h2 : ∃ᶠ k in atTop, ‖u k (s (m + 1)) - u k empty‖ < 1 / 2 :=
    (mapClusterPt_iff_frequently.1 hy) _ hO
  obtain ⟨k, hk, hk'⟩ := (h2.and_eventually (eventually_ge_atTop (m + 1))).exists
  have h3 := hsu (m + 1) (k - (m + 1))
  rw [Nat.sub_add_cancel hk'] at h3
  exact h3.not_gt hk

/-! ### The thick family -/

/-- The functions `unit t` form a thick family. -/
theorem isThick_unit [SecondCountableTopology K] :
    IsThick (unit : ℝ → TwistedFunctions K) where
  injective t t' h := by
    have h1 := congrArg (fun f : TwistedFunctions K ↦ f (single (unitCode K t))) h
    simp only [unit_apply, single, mem_singleton_iff, ite_true] at h1
    by_contra hne
    rw [ite_eq_right fun h ↦ hne (unitCode_injective h).symm] at h1
    exact one_ne_zero h1
  uncountable := inferInstance
  isClosed := by
    refine isClosed_image_of_subsingleton fun f ↦
      ⟨_, (isOpen_ne (K := K) (code (data f))).mem_nhds (single_code_ne f), ?_⟩
    have h (t) (ht : (unit t : TwistedFunctions K) ∈
        {g : TwistedFunctions K | g (single (code (data f))) ≠ g empty}) :
        unitCode K t = code (data f) := by
      by_contra hne
      refine ht ?_
      rw [unit_empty, unit_apply]
      exact ite_eq_right hne
    rintro _ ⟨ht, t, rfl⟩ _ ⟨ht', t', rfl⟩
    rw [unitCode_injective ((h t ht).trans (h t' ht').symm)]
  closure U hU hc := by
    refine DenseProduct.closure_of_const isInducing_coe denseRange_coe (fun J hJ ↦ ?_) hU hc
    refine ⟨fun _ ↦ 0, ((hJ.biUnion fun s _ ↦ s.property).preimage
      (unitCode_injective (K := K))).mono fun t ht ↦ ?_⟩
    by_contra h
    refine ht fun s hs ↦ ?_
    dsimp only
    rw [unit_apply]
    exact ite_eq_right fun h' ↦ h (mem_iUnion₂.2 ⟨s, hs, h'⟩)

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace [SecondCountableTopology K] :
    ¬CountablyParacompactSpace (TwistedFunctions K) := isThick_unit.not_countablyParacompactSpace

/-- The value at the empty set is an unbounded function if the scalars are unbounded. -/
theorem not_bddAbove (hK : ∀ r : ℝ, ∃ k : K, r < ‖k‖) :
    ¬BddAbove (range fun f : TwistedFunctions K ↦ ‖f empty‖) := by
  rintro ⟨r, hr⟩
  obtain ⟨k, hk⟩ := hK r
  obtain ⟨f, hf⟩ := exists_eqOn {empty} fun _ ↦ k
  have h1 : f empty = k := hf (by simp)
  exact (h1 ▸ hr ⟨f, rfl⟩ : ‖k‖ ≤ r).not_gt hk

/-- The space is not pseudocompact if the scalars are unbounded. -/
theorem not_pseudocompactSpace (hK : ∀ r : ℝ, ∃ k : K, r < ‖k‖) :
    ¬PseudocompactSpace (TwistedFunctions K) := fun h ↦
  not_bddAbove hK (h.bddAbove_and_bddBelow_range ⟨_, (continuous_apply empty).norm⟩).1

/-! ### Size, category and tightness -/

/-- The space has the size of the continuum. -/
theorem mk_eq [SecondCountableTopology K] : #(TwistedFunctions K) = 𝔠 := by
  refine le_antisymm ?_ ?_
  · exact mk_data (K := K) ▸ mk_le_of_injective data_injective
  · exact mk_real ▸ mk_le_of_injective (isThick_unit (K := K)).injective

/-- The space is not separable. -/
theorem not_separableSpace : ¬SeparableSpace (TwistedFunctions K) := by
  rintro ⟨D, hD, hd⟩
  obtain ⟨p, hp⟩ : ∃ p, p ∉ ⋃ f ∈ D, {p | f (single p) ≠ f empty} := by
    by_contra! h
    exact not_countable_univ (α := ℝ) ((hD.biUnion fun f _ ↦ (finite_ne f).countable).mono
      fun p _ ↦ h p)
  classical
  obtain ⟨f, hf⟩ := exists_eqOn {single p, empty} fun s ↦ if s = empty then (0 : K) else 1
  have hne : single p ≠ empty := fun h ↦ by
    simpa [single, empty] using congrArg Subtype.val h
  have h1 : f (single p) = 1 := (hf (by simp)).trans (ite_eq_right hne)
  have h0 : f empty = 0 := (hf (by simp)).trans (ite_eq_left rfl)
  obtain ⟨g, hg, hgD⟩ := hd.inter_open_nonempty _ (isOpen_ne (K := K) p)
    ⟨f, show f _ ≠ f _ by simp [h0, h1]⟩
  exact hp (mem_biUnion hgD hg)

/-- Different points give different singletons. -/
theorem single_injective : Function.Injective single := fun p q h ↦ by
  simpa [single] using congrArg Subtype.val h

/-- Any finite set of values can be prescribed together with any number of singletons at which the
value differs from that at the empty set. -/
theorem exists_many (f : TwistedFunctions K) (s : Finset Coord) (n : ℕ) :
    ∃ g : TwistedFunctions K, EqOn g f s ∧ ∃ J : Finset ℝ, J.card = n ∧
      ↑J ⊆ {p | g (single p) ≠ g empty} := by
  classical
  have hfin : (single ⁻¹' (↑(insert empty s) : Set Coord)).Finite :=
    (Finset.finite_toSet _).preimage single_injective.injOn
  obtain ⟨J, hJ, hJn⟩ := hfin.infinite_compl.exists_subset_card_eq n
  obtain ⟨g, hg⟩ := exists_eqOn (insert empty s ∪ J.image single)
    fun x ↦ if x ∈ insert empty s then f x else f empty + 1
  have h0 : g empty = f empty := (hg (by simp)).trans (ite_eq_left (by simp))
  refine ⟨g, fun x hx ↦ (hg (by simp [Finset.mem_coe.1 hx])).trans (ite_eq_left (by simp
    [Finset.mem_coe.1 hx])), J, hJn, fun p hp ↦ ?_⟩
  have h1 : g (single p) = f empty + 1 := (hg (Finset.mem_coe.2 (Finset.mem_union_right _
    (Finset.mem_image_of_mem _ hp)))).trans
    (ite_eq_right (hJ hp))
  change g (single p) ≠ g empty
  rw [h0, h1]
  simp

/-- The space is meagre in itself. -/
theorem meagre : IsMeagre (univ : Set (TwistedFunctions K)) := by
  have hc (n : ℕ) : IsClosed {f : TwistedFunctions K | ¬∃ J : Finset ℝ, J.card = n ∧
      ↑J ⊆ {p | f (single p) ≠ f empty}} := by
    refine isOpen_compl_iff.1 (isOpen_iff_forall_mem_open.2 fun f hf ↦ ?_)
    obtain ⟨J, hJ, hf⟩ := not_not.1 hf
    refine ⟨⋂ p ∈ J, {f : TwistedFunctions K | f (single p) ≠ f empty}, fun h hh ↦ not_not.2
      ⟨J, hJ, fun p hp ↦ mem_iInter₂.1 hh p hp⟩,
      isOpen_biInter_finset fun p _ ↦ isOpen_ne p, mem_iInter₂.2 fun p hp ↦ hf hp⟩
  have hu : (univ : Set (TwistedFunctions K)) = ⋃ n : ℕ, {f : TwistedFunctions K |
      ¬∃ J : Finset ℝ, J.card = n ∧ ↑J ⊆ {p | f (single p) ≠ f empty}} := by
    refine (eq_univ_of_forall fun f ↦ mem_iUnion.2 ⟨(finite_ne f).toFinset.card + 1, ?_⟩).symm
    rintro ⟨J, hJ, hf⟩
    have := Finset.card_le_card (show J ⊆ (finite_ne f).toFinset from fun a ha ↦ by
      simpa using hf ha)
    omega
  rw [hu]
  refine isMeagre_iUnion fun n ↦ ?_
  refine IsNowhereDense.isMeagre ?_
  rw [(hc n).isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun f hf ↦ ?_
  obtain ⟨s, ε, hε, hs⟩ := exists_box (mem_interior_iff_mem_nhds.1 hf)
  obtain ⟨g, hg, hJ⟩ := exists_many f s n
  exact hs g (fun i hi ↦ by simp [hg hi, hε i]) hJ

/-- The space is not countably tight. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace (TwistedFunctions K) := by
  classical
  intro hT
  let p₀ : ℝ := unitCode K 0
  let x (t : ℝ) : Data K := (({p₀}, Finsupp.single {p₀} 1), t)
  have hx (t) : code (x t) ≠ p₀ := fun h ↦ by
    have := congrArg (fun x : Data K ↦ x.1.1) (code_injective h)
    simp [x] at this
  let a (t : ℝ) : TwistedFunctions K := mk (x t) (by simpa [x] using hx t)
  have ha (t) (s : Coord) : a t s = unit 0 s + if code (x t) ∈ s.val then 1 else 0 := by
    change (Finsupp.single {p₀} (1 : K) : Finset ℝ →₀ K) (cut {p₀} s) + _ = _
    congr 1
    rw [unit_apply]
    by_cases h : p₀ ∈ s.val
    · have : cut {p₀} s = {p₀} := by ext q; simp only [mem_cut, Finset.mem_singleton]; grind
      rw [this, Finsupp.single_eq_same]
      exact (ite_eq_left h).symm
    · have : cut {p₀} s = ∅ := by ext q; simp only [mem_cut, Finset.mem_singleton]; grind
      rw [this, Finsupp.single_apply]
      simp [show unitCode K 0 ∉ s.val from h]
  have hinj : Function.Injective fun t ↦ code (x t) :=
    fun t t' h ↦ (Prod.ext_iff.1 (code_injective h)).2
  have hcl : (unit 0 : TwistedFunctions K) ∈ closure (range a) := by
    refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨s, ε, hε, hs⟩ := exists_box hU
    obtain ⟨t, ht⟩ : ∃ t : ℝ, code (x t) ∉ ⋃ i ∈ s, i.val := by
      by_contra! h
      exact not_countable_univ (α := ℝ) (((s.countable_toSet.biUnion
        fun i _ ↦ i.property).preimage hinj).mono fun t _ ↦ h t)
    refine ⟨a t, hs _ fun i hi ↦ ?_, mem_range_self t⟩
    have : code (x t) ∉ i.val := fun h ↦ ht (mem_iUnion₂.2 ⟨i, hi, h⟩)
    simp [ha, this, hε i]
  obtain ⟨C, hCa, hC, hcC⟩ := hT.out _ _ hcl
  obtain ⟨T, hT, rfl⟩ : ∃ T : Set ℝ, T.Countable ∧ a '' T = C := by
    have hainj : Function.Injective a := fun t t' h ↦ by
      by_contra hne
      have h1 := congrArg (fun f : TwistedFunctions K ↦ f (single (code (x t)))) h
      have h2 : code (x t') ≠ code (x t) := fun h ↦ hne (hinj h).symm
      simp [ha, single, h2] at h1
    obtain ⟨T, rfl⟩ := subset_range_iff_exists_image_eq.1 hCa
    exact ⟨T, countable_of_injective_of_countable_image hainj.injOn hC, rfl⟩
  let s : Coord := ⟨(fun t ↦ code (x t)) '' T, hT.image _⟩
  have hs0 : (unit 0 : TwistedFunctions K) s = 0 := by
    rw [unit_apply]
    exact ite_eq_right fun ⟨t, _, ht⟩ ↦ hx t ht
  obtain ⟨_, h1, t, ht, rfl⟩ := mem_closure_iff_nhds.1 hcC {f | f s ≠ 1}
    ((isOpen_ne_fun (continuous_apply s) continuous_const).mem_nhds (by simp [hs0]))
  refine h1 ?_
  rw [ha, hs0, zero_add]
  exact ite_eq_left ⟨t, ht, rfl⟩

/-! ### The data for a chain -/

/-- The differences between the values at singletons and at the empty set. -/
def diff (f : TwistedFunctions K) (p : ℝ) : K := f (single p) - f empty

/-- The differences are continuous. -/
theorem continuous_diff : Continuous (diff : TwistedFunctions K → ℝ → K) :=
  continuous_pi fun _ ↦ (continuous_apply _).sub (continuous_apply _)

/-- The filter of the sets that contain all functions with small differences at finitely many
singletons. -/
def small (K : Type) [NormedRing K] [NormOneClass K] [SmallScalars K] :
    Filter (TwistedFunctions K) := comap diff (𝓝 0)

/-- The complement of a point belongs to the filter. -/
theorem compl_singleton_mem (f : TwistedFunctions K) : {f}ᶜ ∈ small K := by
  have h : diff f ≠ 0 := fun h ↦ single_code_ne f (sub_eq_zero.1 (congrFun h _))
  exact ⟨{diff f}ᶜ, isOpen_compl_singleton.mem_nhds h.symm, fun g hg hgf ↦ hg (congrArg diff hgf)⟩

/-- The complement of a finite set belongs to the filter. -/
theorem compl_mem {A : Set (TwistedFunctions K)} (hA : A.Finite) : Aᶜ ∈ small K := by
  rw [← biUnion_of_singleton A, compl_iUnion₂]
  exact (biInter_mem hA).2 fun f _ ↦ compl_singleton_mem f

/-- Every member of the filter contains all but finitely many of the functions `unit t`. -/
theorem finite_unit {O : Set (TwistedFunctions K)} (hO : O ∈ small K) :
    {t | (unit t : TwistedFunctions K) ∉ O}.Finite := by
  obtain ⟨U, hU, hUO⟩ := hO
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨P, A, hA, hP⟩ := hU
  refine (P.finite_toSet.preimage (unitCode_injective (K := K)).injOn).subset fun t ht ↦ ?_
  by_contra h
  refine ht (hUO (hP fun p hp ↦ ?_))
  have : diff (unit t : TwistedFunctions K) p = 0 := by
    rw [diff, unit_empty, unit_apply, sub_zero]
    refine ite_eq_right fun h' ↦ h ?_
    have h' : unitCode K t = p := h'
    exact show unitCode K t ∈ (P : Set ℝ) from h' ▸ hp
  exact this ▸ mem_of_mem_nhds (hA p)

/-- An injection of two copies of the real line into the real line. -/
def pair : ℝ × Bool ↪ ℝ :=
  (show Nonempty _ from (by simp [mk_real, continuum_mul_ofNat] : #(ℝ × Bool) ≤ #ℝ)).some

/-- The data for a chain of copies of the space. -/
def chainBase (K : Type) [NormedRing K] [NormOneClass K] [SmallScalars K]
    [SecondCountableTopology K] : ChainBase where
  Z := TwistedFunctions K
  ι := ℝ
  e x := unit (pair x)
  thick := isThick_unit.comp pair.injective
  F := small K
  interior_mem O hO := by
    obtain ⟨U, hU, hUO⟩ := hO
    exact ⟨interior U, interior_mem_nhds.2 hU, interior_maximal
      ((preimage_mono interior_subset).trans hUO) (isOpen_interior.preimage continuous_diff)⟩
  exists_closure O hO := by
    obtain ⟨U, hU, hUO⟩ := hO
    obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset hU
    exact ⟨diff ⁻¹' V, preimage_mem_comap hV, (closure_minimal Subset.rfl
      (hVc.preimage continuous_diff)).trans ((preimage_mono hVU).trans hUO)⟩
  prune O hO := by
    refine compl_mem (Finite.image _ ?_)
    refine ((finite_unit hO).preimage (f := fun x : ℝ × Bool ↦ pair (x.1, !x.2)) ?_)
    refine (pair.injective.comp fun x y h ↦ ?_).injOn
    simpa [Prod.ext_iff] using h
  countable O hO := ((finite_unit hO).preimage pair.injective.injOn).countable

/-! ### Integers and real numbers -/

/-- The space for the integers has a base of clopen sets. -/
theorem exists_isClopen (f : TwistedFunctions ℤ) (U : Set (TwistedFunctions ℤ)) (hU : U ∈ 𝓝 f) :
    ∃ V, IsClopen V ∧ f ∈ V ∧ V ⊆ U := by
  obtain ⟨s, ε, hε, hs⟩ := exists_box hU
  refine ⟨⋂ i ∈ s, (fun g : TwistedFunctions ℤ ↦ g i) ⁻¹' {f i}, isClopen_biInter_finset
    fun i _ ↦ (isClopen_discrete _).preimage (continuous_apply i), by simp, fun g hg ↦ hs g ?_⟩
  intro i hi
  have : g i = f i := mem_iInter₂.1 hg i hi
  simp [this, hε i]

/-- The space for the integers is zero-dimensional. -/
theorem zeroDimensional : ZeroDimensionalSpace (TwistedFunctions ℤ) :=
  zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (s := {V | IsClopen V}) (fun _ h ↦ h.2) fun f U hf hU ↦ by
      obtain ⟨V, hV, hfV, hVU⟩ := exists_isClopen f U (hU.mem_nhds hf)
      exact ⟨V, hV, hfV, hVU⟩)

/-- An open set of the space for the real line is connected if it is given by a convex set of
functions that depends on finitely many coordinates. -/
theorem isPreconnected_of_convex {G : Set (Coord → ℝ)} (hG : Convex ℝ G) (s : Finset Coord)
    (hs : ∀ f g : Coord → ℝ, EqOn f g s → f ∈ G → g ∈ G)
    (hN : IsOpen {f : TwistedFunctions ℝ | (f : Coord → ℝ) ∈ G}) :
    IsPreconnected {f : TwistedFunctions ℝ | (f : Coord → ℝ) ∈ G} := by
  classical
  refine DenseProduct.isPreconnected isInducing_coe denseRange_coe hN fun J hJ f hf g hg ↦ ?_
  have key (F : Finset ℝ) (h : TwistedFunctions ℝ) (hF : support h ⊆ F) :
      (h : Coord → ℝ) = (fun S ↦ h (finite S)) ∘ cut F := funext fun t ↦
    eq_of_support h fun q hq ↦ by simp [finite, mem_cut, hF hq]
  refine ⟨{k | (∃ φ : Finset ℝ → ℝ, k = φ ∘ cut (support f ∪ support g)) ∧ k ∈ G}, ?_,
    ⟨⟨_, key _ f Finset.subset_union_left⟩, hf⟩, ⟨⟨_, key _ g Finset.subset_union_right⟩, hg⟩, ?_⟩
  · refine (Convex.inter (s := {k | ∃ φ : Finset ℝ → ℝ, k = φ ∘ cut (support f ∪ support g)})
      ?_ hG).isPreconnected
    rintro _ ⟨φ, rfl⟩ _ ⟨ψ, rfl⟩ a b - - -
    exact ⟨a • φ + b • ψ, rfl⟩
  · rintro _ ⟨⟨φ, rfl⟩, hk⟩
    obtain ⟨z, hz⟩ := exists_eq_cut (support f ∪ support g) φ (hJ.union s.countable_toSet)
    exact ⟨z, hs _ _ (fun i hi ↦ (hz i (Or.inr hi)).symm) hk, fun i hi ↦ (hz i (Or.inl hi)).symm⟩

instance : ConnectedSpace (TwistedFunctions ℝ) where
  isPreconnected_univ := by
    simpa using isPreconnected_of_convex convex_univ ∅ (fun _ _ _ _ ↦ trivial) (by simp)
  toNonempty := ⟨unit 0⟩

instance : LocallyConnectedSpace (TwistedFunctions ℝ) := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun f U hU ↦ ?_
  obtain ⟨s, ε, hε, hs⟩ := exists_box hU
  refine ⟨_, (isOpen_box s ε f).mem_nhds fun i _ ↦ by simp [hε i], ?_, hs⟩
  refine isPreconnected_of_convex (G := {g | ∀ i ∈ s, dist (g i) (f i) < ε i}) ?_ s
    (fun g h hgh hg i hi ↦ hgh hi ▸ hg i hi) (isOpen_box s ε f)
  intro g hg h hh a b ha hb hab i hi
  exact convex_ball (f i) (ε i) (hg i hi) (hh i hi) ha hb hab

/-- The filter for the apices of a chain has a base of connected sets. -/
theorem exists_isPreconnected (O : Set (TwistedFunctions ℝ)) (hO : O ∈ small ℝ) :
    ∃ P ∈ small ℝ, P ⊆ O ∧ IsPreconnected P := by
  classical
  obtain ⟨U, hU, hUO⟩ := hO
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨P, A, hA, hP⟩ := hU
  choose ε hε hεA using fun p ↦ Metric.mem_nhds_iff.1 (hA p)
  have hB : (P : Set ℝ).pi (fun p ↦ Metric.ball (0 : ℝ) (ε p)) ∈ 𝓝 (0 : ℝ → ℝ) :=
    set_pi_mem_nhds P.finite_toSet fun p _ ↦ Metric.ball_mem_nhds _ (hε p)
  refine ⟨diff ⁻¹' (P : Set ℝ).pi fun p ↦ Metric.ball (0 : ℝ) (ε p), preimage_mem_comap hB,
    (preimage_mono fun f hf ↦ hP fun p hp ↦ hεA p ((mem_pi.1 hf) p hp)).trans hUO, ?_⟩
  refine isPreconnected_of_convex (G := {g | ∀ p ∈ P, g (single p) - g empty ∈
    Metric.ball (0 : ℝ) (ε p)}) ?_ (insert empty (P.image single)) ?_ ?_
  · intro g hg h hh a b ha hb hab p hp
    have := convex_ball (0 : ℝ) (ε p) (hg p hp) (hh p hp) ha hb hab
    convert this using 1
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    ring
  · intro g h hgh hg p hp
    have h1 := hgh (x := single p) (Finset.mem_coe.2 (Finset.mem_insert_of_mem
      (Finset.mem_image_of_mem _ hp)))
    have h2 := hgh (x := empty) (by simp)
    change h (single p) - h empty ∈ _
    rw [← h1, ← h2]
    exact hg p hp
  · exact (isOpen_set_pi P.finite_toSet fun p _ ↦ Metric.isOpen_ball).preimage continuous_diff

/-- The space for the real line has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet (TwistedFunctions ℝ) := by
  classical
  rintro ⟨D, hD, hd⟩
  obtain ⟨p, hp⟩ : ∃ p, p ∉ ⋃ f ∈ D, {p | f (single p) ≠ f empty} := by
    by_contra! h
    exact not_countable_univ (α := ℝ) ((hD.biUnion fun f _ ↦ (finite_ne f).countable).mono
      fun p _ ↦ h p)
  have hne (q) : single q ≠ empty := fun h ↦ by
    simpa [single, empty] using congrArg Subtype.val h
  have h0 : IsOpen {f : TwistedFunctions ℝ | (f : Coord → ℝ) ∈
      {g : Coord → ℝ | g (single p) ∈ Ioi 0 ∧ g empty ∈ Iio 0}} :=
    (isOpen_Ioi.preimage (continuous_apply _)).inter (isOpen_Iio.preimage (continuous_apply _))
  have h1 := isPreconnected_of_convex (s := {single p, empty}) ?_ ?_ h0
  · have h2 := hd _ (fun f hf hfD ↦ hp (mem_biUnion hfD ?_)) h1
    · obtain ⟨q, hq⟩ := exists_ne p
      have hqp : single q ≠ single p := fun h ↦ hq (single_injective h)
      have h3 (c : ℝ) : ∃ f : TwistedFunctions ℝ, f (single p) = 1 ∧ f empty = -1 ∧
          f (single q) = c := by
        obtain ⟨f, hf⟩ := exists_eqOn {single p, empty, single q}
          fun s ↦ if s = single p then 1 else if s = empty then -1 else c
        refine ⟨f, (hf (by simp)).trans (by simp), (hf (by simp)).trans (by simp [(hne p).symm]),
          (hf (by simp)).trans (by simp [hqp, hne q])⟩
      obtain ⟨f, hf1, hf2, hf3⟩ := h3 0
      obtain ⟨g, hg1, hg2, hg3⟩ := h3 1
      have := h2 (show f ∈ {f : TwistedFunctions ℝ | _} from ⟨by simp [hf1], by simp [hf2]⟩)
        (show g ∈ {f : TwistedFunctions ℝ | _} from ⟨by simp [hg1], by simp [hg2]⟩)
      exact zero_ne_one (hf3.symm.trans (this ▸ hg3))
    · exact ((show f empty < 0 from hf.2).trans hf.1).ne'
  · exact (convex_Ioi (0 : ℝ)).is_linear_preimage (LinearMap.proj (R := ℝ)
      (φ := fun _ : Coord ↦ ℝ) (single p)).isLinear |>.inter
        ((convex_Iio (0 : ℝ)).is_linear_preimage (LinearMap.proj (R := ℝ)
          (φ := fun _ : Coord ↦ ℝ) empty).isLinear)
  · intro f g hfg hf
    have h1 := hfg (x := single p) (by simp)
    have h2 := hfg (x := empty) (by simp)
    exact ⟨h1 ▸ hf.1, h2 ▸ hf.2⟩

/-- Density properties of the space. -/
theorem density : ¬SeparableSpace (TwistedFunctions K) ∧ ¬CountablyTightSpace (TwistedFunctions K) ∧
    (SeparableSpace K → ∀ S : Set (Set (TwistedFunctions K)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) :=
  ⟨not_separableSpace, not_countablyTightSpace, fun _ ↦ countableChainCondition⟩

/-- Properties of the filter of small differences: the interiors and some closed subsets of its
members are members, the complements of finite sets are members, and every member contains all but
finitely many of the functions `unit t`. -/
theorem small_properties : (∀ O ∈ small K, interior O ∈ small K) ∧
    (∀ O ∈ small K, ∃ P ∈ small K, closure P ⊆ O) ∧
    (∀ A : Set (TwistedFunctions K), A.Finite → Aᶜ ∈ small K) ∧
    ∀ O ∈ small K, {t | (unit t : TwistedFunctions K) ∉ O}.Finite := by
  refine ⟨fun O ⟨U, hU, hUO⟩ ↦ ?_, fun O ⟨U, hU, hUO⟩ ↦ ?_, fun A ↦ compl_mem, fun O ↦ finite_unit⟩
  · exact ⟨interior U, interior_mem_nhds.2 hU, interior_maximal
      ((preimage_mono interior_subset).trans hUO) (isOpen_interior.preimage continuous_diff)⟩
  · obtain ⟨V, hV, hVc, hVU⟩ := exists_mem_nhds_isClosed_subset hU
    exact ⟨diff ⁻¹' V, preimage_mem_comap hV, (closure_minimal Subset.rfl
      (hVc.preimage continuous_diff)).trans ((preimage_mono hVU).trans hUO)⟩

/-- The space for the real line is connected and locally connected and has no countable dispersion
set. -/
theorem connectedness : ConnectedSpace (TwistedFunctions ℝ) ∧
    LocallyConnectedSpace (TwistedFunctions ℝ) ∧ ¬HasCountableDispersionSet (TwistedFunctions ℝ) :=
  ⟨inferInstance, inferInstance, not_hasCountableDispersionSet⟩

end TwistedFunctions

end TopologyByExample
