/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LevelCone
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Baire.Lemmas
import TopologyByExample.Spaces.BaireSpace
import TopologyByExample.Theorems.SparseTwin044
import TopologyByExample.Theorems.LeafBundle030
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.MetricSpace.PiNat
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Spaces refined by a level function

Let `ℓ` be a function from a space `M` to the natural numbers whose fibres, the levels, are all
dense. We refine the topology of `M`: a neighbourhood of a point of even level need only contain
the nearby points of the same level, and a neighbourhood of a point of odd level the nearby points
of the same level and of the two adjacent levels.

Two such spaces are used for cones. `ThinLevels` is the countable set of eventually constant
sequences of natural numbers with the limit as the level. `ThickLevels` is the set of all sequences.
There the sequences that are not eventually constant have level zero, and those with the eventual
value `k` have level `k + 1`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

/-- The levels met by the neighbourhoods of a point of level `i`. -/
def NearLevel (i j : ℕ) : Prop := j = i ∨ i % 2 = 1 ∧ (j + 1 = i ∨ j = i + 1)

theorem NearLevel.refl (i : ℕ) : NearLevel i i := .inl rfl

theorem NearLevel.trans {i j k : ℕ} (h : NearLevel i j) (h' : NearLevel j k) : NearLevel i k := by
  unfold NearLevel at *
  omega

/-- The set `M` with the topology refined by the level function `ℓ`. -/
def LevelLine {M : Type*} (_ : M → ℕ) := M

namespace LevelLine

variable {M : Type*} [TopologicalSpace M] {ℓ : M → ℕ}

instance : TopologicalSpace (LevelLine ℓ) where
  IsOpen U := ∀ x ∈ U, ∃ V : Set M, IsOpen V ∧ x ∈ V ∧ ∀ y ∈ V, NearLevel (ℓ x) (ℓ y) → y ∈ U
  isOpen_univ := fun x _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter U V hU hV := by
    rintro x ⟨hx, hx'⟩
    obtain ⟨A, hA, hxA, h⟩ := hU x hx
    obtain ⟨B, hB, hxB, h'⟩ := hV x hx'
    exact ⟨A ∩ B, hA.inter hB, ⟨hxA, hxB⟩, fun y hy hn ↦ ⟨h y hy.1 hn, h' y hy.2 hn⟩⟩
  isOpen_sUnion S hS := by
    rintro x ⟨U, hU, hx⟩
    obtain ⟨A, hA, hxA, h⟩ := hS U hU x hx
    exact ⟨A, hA, hxA, fun y hy hn ↦ ⟨U, hU, h y hy hn⟩⟩

/-- The identity from the refined space to the original one. -/
def toBase (x : LevelLine ℓ) : M := x

omit [TopologicalSpace M] in
theorem toBase_injective : Function.Injective (toBase : LevelLine ℓ → M) := fun _ _ h ↦ h

theorem isOpen_iff {U : Set (LevelLine ℓ)} : IsOpen U ↔ ∀ x ∈ U, ∃ V : Set M, IsOpen V ∧
    toBase x ∈ V ∧ ∀ y : LevelLine ℓ, toBase y ∈ V → NearLevel (ℓ (toBase x)) (ℓ (toBase y)) →
      y ∈ U := Iff.rfl

theorem continuous_toBase : Continuous (toBase : LevelLine ℓ → M) :=
  ⟨fun U hU _ hx ↦ ⟨U, hU, hx, fun _ hy _ ↦ hy⟩⟩

/-- The points of an open set at the levels near `i`. -/
def box (ℓ : M → ℕ) (V : Set M) (i : ℕ) : Set (LevelLine ℓ) :=
  {y | toBase y ∈ V ∧ NearLevel i (ℓ (toBase y))}

theorem isOpen_box {V : Set M} (hV : IsOpen V) (i : ℕ) : IsOpen (box ℓ V i) :=
  isOpen_iff.2 fun _ hx ↦ ⟨V, hV, hx.1, fun _ hy hn ↦ ⟨hy, hx.2.trans hn⟩⟩

omit [TopologicalSpace M] in
theorem mem_box_self {V : Set M} {x : LevelLine ℓ} (h : toBase x ∈ V) :
    x ∈ box ℓ V (ℓ (toBase x)) := ⟨h, .refl _⟩

theorem mem_nhds_iff {x : LevelLine ℓ} {s : Set (LevelLine ℓ)} : s ∈ 𝓝 x ↔
    ∃ V : Set M, IsOpen V ∧ toBase x ∈ V ∧ box ℓ V (ℓ (toBase x)) ⊆ s := by
  rw [_root_.mem_nhds_iff]
  constructor
  · rintro ⟨U, hUs, hU, hx⟩
    obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.1 hU x hx
    exact ⟨V, hV, hxV, fun y hy ↦ hUs (h y hy.1 hy.2)⟩
  · rintro ⟨V, hV, hxV, h⟩
    exact ⟨_, h, isOpen_box hV _, mem_box_self hxV⟩

instance [SecondCountableTopology M] : SecondCountableTopology (LevelLine ℓ) := by
  refine (isTopologicalBasis_of_isOpen_of_nhds
    (s := range fun p : countableBasis M × ℕ ↦ box ℓ p.1 p.2) ?_ ?_).secondCountableTopology
    (countable_range _)
  · rintro _ ⟨p, rfl⟩
    exact isOpen_box (isOpen_of_mem_countableBasis p.1.property) _
  · intro x U hx hU
    obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.1 hU x hx
    obtain ⟨B, hB, hxB, hBV⟩ := (isBasis_countableBasis M).exists_subset_of_mem_open hxV hV
    exact ⟨_, ⟨(⟨B, hB⟩, ℓ (toBase x)), rfl⟩, mem_box_self hxB, fun y hy ↦ h y (hBV hy.1) hy.2⟩

instance [T25Space M] : T25Space (LevelLine ℓ) :=
  .of_injective_continuous toBase_injective continuous_toBase

instance [TotallySeparatedSpace M] : TotallySeparatedSpace (LevelLine ℓ) := by
  refine totallySeparatedSpace_iff_exists_isClopen.2 fun x y h ↦ ?_
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated (toBase_injective.ne h)
  exact ⟨_, hU.preimage continuous_toBase, hx, hy⟩

theorem isOpen_levels {P : ℕ → Prop} (h : ∀ i j, P i → NearLevel i j → P j) :
    IsOpen {x : LevelLine ℓ | P (ℓ (toBase x))} :=
  isOpen_iff.2 fun _ hx ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ hn ↦ h _ _ hx hn⟩

/-- All levels are dense. -/
class DenseLevels (ℓ : M → ℕ) : Prop where
  dense : ∀ n, Dense (ℓ ⁻¹' {n})

variable [hℓ : DenseLevels ℓ]

theorem exists_near {V : Set M} (hV : IsOpen V) (hne : V.Nonempty) (n : ℕ) :
    ∃ y ∈ V, ℓ y = n := by
  obtain ⟨y, hy, h⟩ := (hℓ.dense n).inter_open_nonempty V hV hne
  exact ⟨y, hy, h⟩

noncomputable instance [Nonempty M] : LevelledSpace (LevelLine ℓ) where
  level x := ℓ (toBase x)
  isOpen_even n := isOpen_levels (P := fun i ↦ 2 * n ≤ i) fun i j h h' ↦ by
    unfold NearLevel at h'; omega
  isClosed_odd n := by
    rw [← isOpen_compl_iff]
    exact isOpen_levels (P := fun i ↦ ¬2 * n + 1 ≤ i) fun i j h h' ↦ by
      unfold NearLevel at h'; omega
  climb n y hy := mem_closure_iff_nhds.2 fun s hs ↦ by
    obtain ⟨V, hV, hyV, h⟩ := mem_nhds_iff.1 hs
    obtain ⟨z, hz, hn⟩ := exists_near (ℓ := ℓ) hV ⟨_, hyV⟩ (2 * n + 2)
    exact ⟨z, h ⟨hz, .inr ⟨by omega, .inr (by rw [hy]; exact hn)⟩⟩, hn.ge⟩
  link n y hy W hW h := mem_closure_iff_nhds.2 fun s hs ↦ by
    obtain ⟨V, hV, hyV, hVs⟩ := mem_nhds_iff.1 hs
    obtain ⟨a, ha, han⟩ := exists_near (ℓ := ℓ) hV ⟨_, hyV⟩ (2 * n + 1)
    obtain ⟨V', hV', haV', hW'⟩ := isOpen_iff.1 hW a (h (show 2 * n + 1 ≤ ℓ a from han.ge))
    obtain ⟨z, hz, hzn⟩ := exists_near (ℓ := ℓ) (hV.inter hV') ⟨a, ha, haV'⟩ (2 * n)
    refine ⟨z, hVs ⟨hz.1, .inl (hzn.trans hy.symm)⟩, hW' z hz.2 (.inr ?_)⟩
    change ℓ a % 2 = 1 ∧ (ℓ z + 1 = ℓ a ∨ ℓ z = ℓ a + 1)
    omega
  exists_level n := (hℓ.dense n).nonempty

theorem level_eq [Nonempty M] (x : LevelLine ℓ) : LevelledSpace.level x = ℓ (toBase x) := rfl

/-- The interior of the closure of a box lies over the interior of the closure of its base, and
at the same levels. -/
theorem interior_closure_box {V : Set M} {i : ℕ} :
    interior (closure (box ℓ V i)) ⊆ box ℓ (closure V) i := by
  intro x hx
  obtain ⟨W, hW, hxW, h⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hx)
  have hb : ∀ y ∈ closure (box ℓ V i), toBase y ∈ closure V ∧
      ∃ j, NearLevel i j ∧ NearLevel (ℓ (toBase y)) j := fun y hy ↦ by
    have hc : IsClosed (toBase ⁻¹' closure V : Set (LevelLine ℓ)) :=
      isClosed_closure.preimage continuous_toBase
    have hs : box ℓ V i ⊆ toBase ⁻¹' closure V := fun z hz ↦
      subset_closure (s := V) (show toBase z ∈ V from hz.1)
    refine ⟨closure_minimal hs hc hy, ?_⟩
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.1 hy _
      ((isOpen_box isOpen_univ _).mem_nhds (mem_box_self (mem_univ _)))
    exact ⟨_, hz'.2, hz.2⟩
  have key : ∀ j, NearLevel (ℓ (toBase x)) j → ∃ k, NearLevel i k ∧ NearLevel j k := fun j hj ↦ by
    obtain ⟨y, hy, rfl⟩ := exists_near (ℓ := ℓ) hW ⟨_, hxW⟩ j
    exact (hb y (h ⟨hy, hj⟩)).2
  refine ⟨(hb x (interior_subset hx)).1, ?_⟩
  obtain ⟨k, hk, hk'⟩ := key _ (.refl _)
  by_cases hodd : ℓ (toBase x) % 2 = 1
  · obtain ⟨a, ha, ha'⟩ := key (ℓ (toBase x) + 1) (.inr ⟨hodd, .inr rfl⟩)
    obtain ⟨b, hb, hb'⟩ := key (ℓ (toBase x) - 1) (.inr ⟨hodd, .inl (by omega)⟩)
    unfold NearLevel at *
    omega
  · unfold NearLevel at *
    omega

instance [RegularSpace M] : SemiregularSpace (LevelLine ℓ) := by
  refine .of_nhds fun x U hU ↦ ?_
  obtain ⟨V, hV, hxV, h⟩ := mem_nhds_iff.1 hU
  obtain ⟨W, hW, hWc, hWV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hxV)
  refine ⟨_, (isOpen_box isOpen_interior _).mem_nhds
    (mem_box_self (mem_interior_iff_mem_nhds.2 hW)), interior_closure_box.trans fun y hy ↦
      h ⟨hWV (closure_minimal interior_subset hWc hy.1), hy.2⟩⟩

/-- A space with dense levels has no isolated points in the refined topology. -/
theorem not_isOpen_singleton [T1Space M] (x : LevelLine ℓ) : ¬IsOpen {x} := fun hx ↦ by
  obtain ⟨V, hV, hxV, h⟩ := isOpen_iff.1 hx x rfl
  obtain ⟨z, hz, hzx⟩ := exists_near (ℓ := ℓ) hV ⟨_, hxV⟩ (ℓ (toBase x) + 1)
  obtain ⟨y, hy, hyx⟩ := exists_near (ℓ := ℓ) (hV.sdiff (isClosed_singleton (x := toBase x)))
    ⟨z, hz, fun h ↦ by rw [mem_singleton_iff.1 h] at hzx; omega⟩ (ℓ (toBase x))
  exact hy.2 (congrArg toBase (h y hy.1 (.inl hyx)))

/-- If the points of positive level form a countable set in a Baire space, then the refined space
is of the second category. -/
theorem not_isMeagre_univ [T1Space M] [BaireSpace M] [Nonempty M] (hc : (ℓ ⁻¹' {0})ᶜ.Countable) :
    ¬IsMeagre (univ : Set (LevelLine ℓ)) := fun h ↦ by
  obtain ⟨S, hS, hSc, hSu⟩ := isMeagre_iff_countable_union_isNowhereDense.1 h
  have key : ∀ N ∈ S, IsNowhereDense (toBase '' N ∩ ℓ ⁻¹' {0}) := fun N hN ↦ by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨y, hy, hy0⟩ := exists_near (ℓ := ℓ) isOpen_interior ⟨x, hx⟩ 0
    have hd : ¬box ℓ (interior (closure (toBase '' N ∩ ℓ ⁻¹' {0}))) 0 ⊆ closure N := fun hs ↦ by
      have := interior_maximal hs (isOpen_box isOpen_interior 0) (a := y) ⟨hy, .inl hy0⟩
      rw [hS N hN] at this
      exact this
    obtain ⟨z, hz, hzN⟩ := not_subset.1 hd
    obtain ⟨V, hV, hzV, hVN⟩ := isOpen_iff.1 isClosed_closure.isOpen_compl z hzN
    obtain ⟨_, ⟨w, hw, rfl⟩, hwN, hw0⟩ := ((mem_closure_iff_nhds.1 (interior_subset hz.1)) V
      (hV.mem_nhds hzV)).imp fun a ha ↦ (⟨(⟨a, ha.1, rfl⟩ : a ∈ id '' V), ha.2.1, ha.2.2⟩ :
        a ∈ id '' V ∧ a ∈ toBase '' N ∧ ℓ a = 0)
    obtain ⟨w', hw', rfl⟩ := hwN
    refine hVN w' hw (.inl ?_) (subset_closure hw')
    have := hz.2
    unfold NearLevel at this
    exact hw0.trans (by omega)
  have : PerfectSpace M := perfectSpace_iff_forall_not_isolated.2 fun x ↦ by
    rw [neBot_iff, Ne, ← isOpen_singleton_iff_punctured_nhds]
    exact fun hx ↦ not_isOpen_singleton (ℓ := ℓ) x (hx.preimage continuous_toBase)
  refine not_isMeagre_of_isOpen (isOpen_univ (X := M)) univ_nonempty
    (((isMeagre_biUnion hSc fun N hN ↦ (key N hN).isMeagre).union
      (TopologyByExample.RearrangementNumber.isMeagre_of_countable hc)).mono fun x _ ↦ ?_)
  by_cases hx : ℓ x = 0
  · obtain ⟨N, hN, hxN⟩ := hSu (mem_univ (x : LevelLine ℓ))
    exact .inl (mem_biUnion hN ⟨⟨x, hxN, rfl⟩, hx⟩)
  · exact .inr hx

omit hℓ in
/-- The product of a metrizable space with a refinement of a metrizable space by levels is
metacompact. -/
theorem metacompactSpace_prod {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    [MetrizableSpace M] : MetacompactSpace (X × LevelLine ℓ) := by
  let π : X × LevelLine ℓ → X × M := Prod.map id toBase
  have hπ : Continuous π := continuous_id.prodMap continuous_toBase
  let near (i : ℕ) : Set (X × LevelLine ℓ) := {p | NearLevel i (ℓ (toBase p.2))}
  have hnear (i) : IsOpen (near i) :=
    (isOpen_levels (P := NearLevel i) fun _ _ ↦ NearLevel.trans).preimage continuous_snd
  refine ⟨fun U hUo hU ↦ ?_⟩
  let G (i : ℕ) : Set (Set (X × M)) := {g | IsOpen g ∧ ∃ u ∈ U, π ⁻¹' g ∩ near i ⊆ u}
  have hG (p : X × LevelLine ℓ) : π p ∈ ⋃₀ G (ℓ (toBase p.2)) := by
    obtain ⟨u, hu, hp⟩ := mem_sUnion.1 (hU ▸ mem_univ p)
    obtain ⟨A, B, hA, hpA, hB, hpB, h⟩ := mem_nhds_prod_iff'.1 ((hUo u hu).mem_nhds hp)
    obtain ⟨V, hV, hpV, hVB⟩ := isOpen_iff.1 hB _ hpB
    exact ⟨A ×ˢ V, ⟨hA.prod hV, u, hu, fun q hq ↦ h ⟨hq.1.1, hVB _ hq.1.2 hq.2⟩⟩, hpA, hpV⟩
  let := metrizableSpaceMetric (X × M)
  choose W hWo hWU hWf hWG using fun i ↦
    exists_pointFinite_refinement_of_metacompact_union (G i) fun g hg ↦ hg.1
  refine ⟨⋃ i, (fun w ↦ π ⁻¹' w ∩ near i) '' W i, ?_, ?_, fun p ↦ ?_, ?_⟩
  · simp only [mem_iUnion, mem_image]
    rintro _ ⟨i, w, hw, rfl⟩
    exact ((hWo i w hw).preimage hπ).inter (hnear i)
  · refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨w, hw, hpw⟩ := mem_sUnion.1 (hWU (ℓ (toBase p.2)) ▸ hG p)
    exact ⟨_, mem_iUnion.2 ⟨_, w, hw, rfl⟩, hpw, .refl _⟩
  · refine Finite.of_finite_image (f := Subtype.val) ?_ Subtype.val_injective.injOn
    refine ((finite_le_nat (ℓ (toBase p.2) + 1)).biUnion fun i _ ↦
      ((hWf i (π p)).image fun w ↦ π ⁻¹' w.val ∩ near i)).subset ?_
    rintro _ ⟨⟨v, hv⟩, hp, rfl⟩
    obtain ⟨i, w, hw, rfl⟩ := mem_iUnion.1 hv
    have hi : i ≤ ℓ (toBase p.2) + 1 := by
      have : NearLevel i (ℓ (toBase p.2)) := hp.2
      unfold NearLevel at this
      omega
    exact mem_biUnion (x := i) hi ⟨⟨w, hw⟩, hp.1, rfl⟩
  · simp only [mem_iUnion, mem_image]
    rintro _ ⟨i, w, hw, rfl⟩
    obtain ⟨g, ⟨-, u, hu, hgu⟩, hwg⟩ := hWG i w hw
    exact ⟨u, hu, (inter_subset_inter_left _ (preimage_mono hwg)).trans hgu⟩

end LevelLine

/-! ### Two spaces of sequences -/

/-- The sequences of natural numbers that are eventually constant. -/
abbrev EventuallyConstant := {x : ℕ → ℕ // ∃ k, ∀ᶠ n in atTop, x n = k}

/-- The eventual value of an eventually constant sequence. -/
noncomputable def eventualValue (x : EventuallyConstant) : ℕ := x.property.choose

theorem eventualValue_eq {x : EventuallyConstant} {k : ℕ} (h : ∀ᶠ n in atTop, x.val n = k) :
    eventualValue x = k := by
  obtain ⟨n, hn, hn'⟩ := (x.property.choose_spec.and h).exists
  exact hn.symm.trans hn'

open Classical in
/-- The level of a sequence: zero if it is not eventually constant, and otherwise one more than
its eventual value. -/
noncomputable def sequenceLevel (x : ℕ → ℕ) : ℕ :=
  if h : ∃ k, ∀ᶠ n in atTop, x n = k then eventualValue ⟨x, h⟩ + 1 else 0

/-- The sequence that agrees with `x` before `N` and with `t` from `N` on. -/
def splice (x t : ℕ → ℕ) (N : ℕ) : ℕ → ℕ := fun n ↦ if n < N then x n else t n

theorem tendsto_splice (x t : ℕ → ℕ) : Tendsto (splice x t) atTop (𝓝 x) := by
  refine tendsto_pi_nhds.2 fun n ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop n] with N hN
  simp [splice, hN]

theorem splice_eventually (x t : ℕ → ℕ) (N : ℕ) : ∀ᶠ n in atTop, splice x t N n = t n := by
  filter_upwards [eventually_ge_atTop N] with n hn
  simp [splice, hn.not_gt]

theorem splice_const (x : ℕ → ℕ) (k N : ℕ) : ∀ᶠ n in atTop, splice x (fun _ ↦ k) N n = k :=
  splice_eventually x _ N

instance : LevelLine.DenseLevels eventualValue where
  dense k x := by
    refine mem_closure_of_tendsto (f := fun N ↦ ⟨splice x.val (fun _ ↦ k) N, k, splice_const _ k N⟩)
      (b := atTop) (tendsto_subtype_rng.2 (tendsto_splice _ _)) (.of_forall fun N ↦ ?_)
    exact eventualValue_eq (splice_const _ k N)

instance : LevelLine.DenseLevels sequenceLevel where
  dense k x := by
    cases k with
    | zero =>
      refine mem_closure_of_tendsto (tendsto_splice x fun n ↦ n) (.of_forall fun N ↦ ?_)
      have h : ¬∃ k, ∀ᶠ n in atTop, splice x (fun n ↦ n) N n = k := fun ⟨k, hk⟩ ↦ by
        obtain ⟨n, ⟨h1, h2⟩, h3⟩ := ((hk.and (splice_eventually x (fun n ↦ n) N)).and
          (eventually_gt_atTop k)).exists
        omega
      exact dite_eq_right h
    | succ k =>
      refine mem_closure_of_tendsto (tendsto_splice x fun _ ↦ k) (.of_forall fun N ↦ ?_)
      have h : ∃ k', ∀ᶠ n in atTop, splice x (fun _ ↦ k) N n = k' := ⟨k, splice_const x k N⟩
      exact (dite_eq_left h).trans (congrArg (· + 1) (eventualValue_eq (splice_const x k N)))

instance : Countable EventuallyConstant := by
  have h (x : EventuallyConstant) : ∃ p : ℕ × List ℕ, ∀ n, x.val n = p.2.getD n p.1 := by
    obtain ⟨x, k, hk⟩ := x
    obtain ⟨N, hN⟩ := eventually_atTop.1 hk
    refine ⟨(k, (List.range N).map x), fun n ↦ ?_⟩
    rcases lt_or_ge n N with hn | hn
    · simp [List.getD, hn]
    · simp [List.getD, hn, hN n hn]
  choose p hp using h
  refine Function.Injective.countable (f := p) fun x y hxy ↦ Subtype.ext (funext fun n ↦ ?_)
  rw [hp, hp, hxy]

/-- The eventually constant sequences, refined by their eventual values. -/
abbrev ThinLevels := LevelLine eventualValue

/-- All sequences of natural numbers, refined by their levels. -/
abbrev ThickLevels := LevelLine sequenceLevel

instance : Nonempty EventuallyConstant := ⟨⟨fun _ ↦ 0, 0, .of_forall fun _ ↦ rfl⟩⟩

noncomputable example : LevelledSpace ThinLevels := inferInstance
theorem ThickLevels.not_isMeagre_univ : ¬IsMeagre (univ : Set ThickLevels) := by
  refine LevelLine.not_isMeagre_univ ((countable_range
    (Subtype.val : EventuallyConstant → ℕ → ℕ)).mono fun x hx ↦ ?_)
  by_contra h
  exact hx (by simpa [sequenceLevel] using h)

end TopologyByExample
