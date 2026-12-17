/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.SparseTwin012
public import TopologyByExample.Spaces.SparseTwin051
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CantorBendixsonRank
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin038
public import TopologyByExample.Theorems.TinyBundle002
import Mathlib.Topology.Order.T5
import Mathlib.Topology.Separation.GDelta

/-!
# `TopologyByExample.Theorems.TinyBundle016`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OrdinalPerfectNormality
section _Consolidated_001

/-!
# Ordinal obstructions to perfect normality

Copies of the countable ordinals occur among the cuts of a Bell ladder graph
and as an initial segment of the countable-cofinality space. Perfectly normal
orderable spaces are first countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- In an order topology, countable intersections of open sets isolating
single points give countable neighbourhood bases. -/
theorem firstCountable_of_linearlyOrderable_perfectlyNormal {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    FirstCountableTopology X := by
  obtain ⟨o,ht⟩ := h
  constructor
  intro x
  obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := x)).isGδ.eq_iInter_nat
  let V (n : ℕ) := ordConnectedComponent (U n) x
  let F := ⨅ W ∈ range V, 𝓟 W
  have hle : 𝓝 x ≤ F := by
    apply le_iInf₂
    rintro _ ⟨n,rfl⟩
    exact le_principal_iff.mpr (ordConnectedComponent_mem_nhds.mpr
      ((ho n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton _) n)))
  have aux (b : X) (hb : b ≠ x) : ∀ᶠ y in F, b ∉ uIcc x y := by
    obtain ⟨n,hn⟩ := not_forall.mp (fun h ↦ hb (show b ∈ ({x} : Set X) from
      he.symm ▸ mem_iInter.mpr h))
    have hm : V n ∈ F := le_principal_iff.mp (iInf₂_le (V n) (mem_range_self n))
    exact eventually_of_mem hm fun _ hy h ↦ hn (mem_ordConnectedComponent.mp hy h)
  have htend : Tendsto id F (𝓝 x) := by
    refine tendsto_order.mpr ⟨fun b hb ↦ ?_,fun b hb ↦ ?_⟩
    · exact (aux b hb.ne).mono fun _ hy ↦ lt_of_not_ge fun h ↦
        hy (mem_uIcc.mpr (.inr ⟨h,hb.le⟩))
    exact (aux b hb.ne').mono fun _ hy ↦ lt_of_not_ge fun h ↦
      hy (mem_uIcc.mpr (.inl ⟨hb.le,h⟩))
  rw [le_antisymm hle (tendsto_id'.mp htend)]
  exact isCountablyGenerated_biInf_principal (countable_range V)

namespace OpenProblems.Solutions.CountableCofinalityOrdinals

open Ordinal Cardinal

/-- The initial block is homeomorphic to the countable ordinals. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace Space := by
  intro h
  have : PerfectlyNormalSpace Big := homeomorph.symm.isInducing.perfectlyNormalSpace
  have hs : Iio (ω₁ : Ordinal.{0}) ⊆ carrierSet := by
    intro a ha
    refine ⟨le_trans (le_of_lt ha) ?_,(Ordinal.cof_le_card _).trans ?_⟩
    · exact Ordinal.le_mul_left _ omega0_pos
    rw [Ordinal.card_le_iff, succ_aleph0, ord_aleph]
    exact ha
  have : PerfectlyNormalSpace (Iio (ω₁ : Ordinal.{0})) :=
    (IsEmbedding.inclusion hs).isInducing.perfectlyNormalSpace
  exact OmegaOne.not_perfectlyNormalSpace
    OmegaOne.mk.symm.toHomeomorph.isInducing.perfectlyNormalSpace

end OpenProblems.Solutions.CountableCofinalityOrdinals

namespace BellLadder

private noncomputable def pathOfCuts (a : OmegaOne) : boundedSet :=
  ⟨cut (graph ∅) a,cut_mem_boundedSet (subset_closure (mem_range_self _)) _⟩

private theorem cuts_continuous : Continuous pathOfCuts := by
  rw [continuous_induced_rng]
  apply continuous_pi
  rintro (d|⟨b,s⟩)
  · exact continuous_const
  change Continuous fun a : OmegaOne ↦
    if (b : OmegaOne) < a then graph ∅ (Sum.inr (b,s)) else false
  have hc (b : OmegaOne) : IsClopen (Ioi b) :=
    ⟨by simpa using (OmegaOne.isOpen_Iic b).isClosed_compl,isOpen_Ioi⟩
  exact Continuous.if (by
    have he := (hc b).frontier_eq
    intro a ha
    exact (notMem_empty a (he ▸ ha)).elim) continuous_const continuous_const

private theorem bit (a b : OmegaOne) :
    (pathOfCuts a).val (.inr (b,∅)) = true ↔ b < a := by
  have h : graph ∅ (.inr (b,∅)) = true := (graph_positive ∅ b ∅).mpr fun _ _ ↦ rfl
  change (if b < a then graph ∅ (.inr (b,∅)) else false) = true ↔ _
  simp [h]

/-- The truncations of the graph with no zeros embed the countable ordinals. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace BoundedSpace := by
  intro h
  have : PerfectlyNormalSpace boundedSet := h
  apply OmegaOne.not_perfectlyNormalSpace
  apply IsInducing.perfectlyNormalSpace (e := pathOfCuts)
  rw [isInducing_iff_nhds]
  intro a
  refine le_antisymm (map_le_iff_le_comap.mp cuts_continuous.continuousAt) ?_
  have agree (b : OmegaOne) :
      ∀ᶠ c in comap pathOfCuts (𝓝 (pathOfCuts a)), b < c ↔ b < a := by
    let ev : boundedSet → Bool := fun z ↦ z.val (.inr (b,∅))
    have he : Continuous ev := (continuous_apply _).comp continuous_subtypeVal
    have hm := (isOpen_discrete {ev (pathOfCuts a)}).preimage he
    filter_upwards [preimage_mem_comap (hm.mem_nhds (show pathOfCuts a ∈ _ from rfl))]
      with c hc
    rw [← bit,← bit,show (pathOfCuts c).val _ = (pathOfCuts a).val _ from hc]
  apply tendsto_id'.mp
  exact tendsto_order.mpr ⟨fun b hb ↦ (agree b).mono fun _ hc ↦ hc.mpr hb,
    fun b hb ↦ (agree a).mono fun _ hc ↦ (le_of_not_gt (mt hc.mp (lt_irrefl a))).trans_lt hb⟩

end BellLadder

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClopenBackAndForth
section _Consolidated_002

/-!
# Back-and-forth on countable clopen correspondences

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable partial matching, retaining all finite Boolean pattern information. -/
structure State (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The matched clopen pairs. -/
  pairs : Set (Clopens X × Clopens Y)
  /-- Only countably many pairs have been used. -/
  countable : pairs.Countable
  /-- Every finite Boolean pattern is preserved. -/
  corresponds : Corresponds pairs

namespace State

variable [Nonempty X] [Nonempty Y]

/-- The initial empty partial correspondence. -/
def empty : State X Y := ⟨∅, countable_empty, corresponds_empty⟩

omit [Nonempty X] [Nonempty Y] in
/-- Two successive extension steps include one prescribed clopen on each side. -/
theorem exists_extend [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (S : State X Y) (U : Clopens X) (V : Clopens Y) :
    ∃ T : State X Y, S.pairs ⊆ T.pairs ∧
      (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs) := by
  obtain ⟨V', hV'⟩ := S.corresponds.extend_left hSY hGY S.countable U
  obtain ⟨U', hU'⟩ := hV'.extend_right hSX hGX (S.countable.insert _) V
  refine ⟨⟨insert (U', V) (insert (U, V') S.pairs),
    (S.countable.insert _).insert _, hU'⟩, ?_, ?_, ?_⟩
  · exact (subset_insert _ _).trans (subset_insert _ _)
  · exact ⟨V', mem_insert_of_mem _ (mem_insert _ _)⟩
  · exact ⟨U', mem_insert _ _⟩

end State

namespace BackAndForth

variable [Nonempty X] [Nonempty Y]

/-- A history is coherent when each later state contains the earlier states. -/
def Good {a : OmegaOne} (old : Iio a → State X Y) : Prop :=
  ∀ b c, b.val < c.val → (old b).pairs ⊆ (old c).pairs

/-- Include an empty state so that the family preceding stage zero is inhabited. -/
def pastSets {a : OmegaOne} (old : Iio a → State X Y) :
    Option (Iio a) → Set (Clopens X × Clopens Y) :=
  fun i ↦ i.elim ∅ (fun b ↦ (old b).pairs)

omit [Nonempty X] [Nonempty Y] in
/-- A coherent history gives a directed family of partial correspondences. -/
theorem directed_past {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old) :
    Directed (· ⊆ ·) (pastSets old) := by
  intro i j
  cases i with
  | none => exact ⟨j, empty_subset _, subset_rfl⟩
  | some b =>
    cases j with
    | none => exact ⟨some b, subset_rfl, empty_subset _⟩
    | some c =>
      rcases lt_trichotomy b.val c.val with hbc | hbc | hcb
      · exact ⟨some c, hg b c hbc, subset_rfl⟩
      · have he : b = c := Subtype.ext hbc
        subst c
        exact ⟨some b, subset_rfl, subset_rfl⟩
      · exact ⟨some b, subset_rfl, hg c b hcb⟩

/-- The union of a coherent countable history is again a countable state. -/
def past {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old) : State X Y := by
  let := (OmegaOne.countable_Iio a).to_subtype
  refine ⟨⋃ i, pastSets old i, countable_iUnion ?_, Corresponds.iUnion ?_ (directed_past old hg)⟩
  · intro i
    cases i with
    | none => exact countable_empty
    | some b => exact (old b).countable
  · intro i
    cases i with
    | none => exact corresponds_empty
    | some b => exact (old b).corresponds

/-- An extension contains the past and includes the scheduled clopen on each side. -/
def StepSpec {a : OmegaOne} (old : Iio a → State X Y)
    (U : Clopens X) (V : Clopens Y) (T : State X Y) : Prop :=
  (∀ b, (old b).pairs ⊆ T.pairs) ∧
    (∃ W, (U, W) ∈ T.pairs) ∧ (∃ W, (W, V) ∈ T.pairs)

variable [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]

/-- Every coherent history can be extended to satisfy both scheduled requirements. -/
theorem exists_step (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    {a : OmegaOne} (old : Iio a → State X Y) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) : ∃ T, StepSpec old U V T := by
  obtain ⟨T, hT, hU, hV⟩ := (past old hg).exists_extend hSX hGX hSY hGY U V
  refine ⟨T, fun b ↦ ?_, hU, hV⟩
  exact (subset_iUnion (pastSets old) (some b)).trans hT

/-- Choose the next state for a coherent history, with an irrelevant fallback otherwise. -/
def next (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (a : OmegaOne) (old : Iio a → State X Y) (U : Clopens X) (V : Clopens Y) : State X Y := by
  classical
  exact if hg : Good old then (exists_step hSX hGX hSY hGY old hg U V).choose else State.empty

/-- The chosen extension has its full specification whenever the history is coherent. -/
theorem next_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (a : OmegaOne) (old : Iio a → State X Y) (hg : Good old)
    (U : Clopens X) (V : Clopens Y) :
    StepSpec old U V (next hSX hGX hSY hGY a old U V) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hSX hGX hSY hGY old hg U V).choose_spec

/-- The actual omega-one sequence of partial correspondences. -/
def stages (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → State X Y :=
  wellFounded_lt.fix fun a old ↦ next hSX hGX hSY hGY a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Transfinite induction verifies the entire construction; the fallback is never used. -/
theorem stages_spec (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hSX hGX hSY hGY A B b.val)
      (A a) (B a) (stages hSX hGX hSY hGY A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : Good (fun b : Iio a ↦ stages hSX hGX hSY hGY A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hSX hGX hSY hGY a _ hg (A a) (B a)

/-- The union of all stages preserves every finite pattern. -/
theorem corresponds_union (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hSX hGX hSY hGY A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hSX hGX hSY hGY A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hSX hGX hSY hGY A B a).1 ⟨b, hba⟩

end BackAndForth

/-- Two compact zero-dimensional spaces with the countable extension properties
and omega-one enumerations of their clopens are homeomorphic. -/
theorem nonempty_homeomorph_of_enumerations [Nonempty X] [Nonempty Y]
    [CompactSpace X] [CompactSpace Y] [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y]
    [T2Space X] [T2Space Y]
    (hSX : CountableSeparation X) (hGX : InfiniteGdeltaInterior X)
    (hSY : CountableSeparation Y) (hGY : InfiniteGdeltaInterior Y)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y)
    (hA : Function.Surjective A) (hB : Function.Surjective B) : Nonempty (X ≃ₜ Y) := by
  let R := ⋃ a, (BackAndForth.stages hSX hGX hSY hGY A B a).pairs
  have hr : Corresponds R := BackAndForth.corresponds_union hSX hGX hSY hGY A B
  apply hr.samePatterns.nonempty_homeomorph
  · intro U
    obtain ⟨a, rfl⟩ := hA U
    obtain ⟨V, hV⟩ := (BackAndForth.stages_spec hSX hGX hSY hGY A B a).2.1
    exact ⟨⟨(A a, V), mem_iUnion.mpr ⟨a, hV⟩⟩, rfl⟩
  · intro V
    obtain ⟨a, rfl⟩ := hB V
    obtain ⟨U, hU⟩ := (BackAndForth.stages_spec hSX hGX hSY hGY A B a).2.2
    exact ⟨⟨(U, B a), mem_iUnion.mpr ⟨a, hU⟩⟩, rfl⟩

end TopologyByExample.ClopenPatterns
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SpaceProperties.MysiorCantorBendixson
section _Consolidated_003

/-!
# A regular space of finite Cantor–Bendixson rank that is not zero-dimensional

We disprove `TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal`:
normality cannot be dropped from the theorem that a regular, normal `T₁` space of finite
Cantor–Bendixson rank is zero-dimensional.

The counterexample is Mysior's space `TopologyByExample.Mysior`, a regular `T₁` space that is not
completely regular, hence not zero-dimensional. Its points `(x, y)` with `y > 0` are isolated; each
point `(x, 0)` of the base line has the clopen wedge at `x` as a neighbourhood, which contains no
other point of the base line and not the extra point `infty`. So the first derived set lies in the
base line together with `infty`, the second derived set lies in `{infty}`, and the third is empty.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set Topology

namespace TopologyByExample.SpaceProperties.MysiorCantorBendixson

open TopologyByExample.Mysior

/-- A point of the derived set of `s` has, in each of its open neighbourhoods, a point of `s` other
than itself. -/
theorem exists_mem_of_mem_cbDerivedSet {X : Type*} [TopologicalSpace X] {s U : Set X} {x : X}
    (hx : x ∈ cbDerivedSet s) (hU : IsOpen U) (hxU : x ∈ U) : ∃ y ∈ U, y ∈ s ∧ y ≠ x := by
  obtain ⟨y, hyU, hys, hyx⟩ := mem_closure_iff.1 hx.2 U hU hxU
  exact ⟨y, hyU, hys, hyx⟩

/-- Mysior's space has Cantor–Bendixson rank at most `3`. -/
theorem cbDerivedSetIter_three : cbDerivedSetIter 3 (univ : Set Mysior) = ∅ := by
  -- the first derived set consists of points of the base line and `infty`
  have h1 : ∀ p ∈ cbDerivedSetIter 1 (univ : Set Mysior), ∀ x y, p = mk x y → y = 0 := by
    rintro p hp x y rfl
    by_contra hy
    obtain ⟨q, hq, -, hqp⟩ := exists_mem_of_mem_cbDerivedSet hp (isOpen_singleton_mk hy) rfl
    exact hqp hq
  -- the second derived set is contained in `{infty}`
  have h2 : ∀ p ∈ cbDerivedSetIter 2 (univ : Set Mysior), p = infty := by
    intro p hp
    rcases p with ⟨x, y⟩ | _
    · have hy : y = 0 := h1 _ hp.1 x y rfl
      subst hy
      obtain ⟨q, hq, hq1, hqp⟩ :=
        exists_mem_of_mem_cbDerivedSet hp (isOpen_wedge x) (mk_mem_wedge_self x)
      rcases q with ⟨a, b⟩ | _
      · have hb : b = 0 := h1 _ hq1 a b rfl
        subst hb
        exact (hqp (by rw [mk_zero_mem_wedge.1 hq])).elim
      · exact (infty_notMem_wedge x hq).elim
    · rfl
  ext p
  simp only [mem_empty_iff_false, iff_false]
  intro hp
  obtain ⟨q, -, hq2, hqp⟩ := exists_mem_of_mem_cbDerivedSet hp isOpen_univ (mem_univ p)
  exact hqp ((h2 q hq2).trans (h2 p hp.1).symm)

/-- Mysior's space has finite Cantor–Bendixson rank. -/
theorem finiteCantorBendixsonRankSpace : FiniteCantorBendixsonRankSpace Mysior :=
  ⟨⟨3, cbDerivedSetIter_three⟩⟩

end TopologyByExample.SpaceProperties.MysiorCantorBendixson
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.StoneCechRemainder
section _Consolidated_004

/-!
# Countable intersections in the Stone–Čech remainder

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.StoneCechRemainder

/-- A member of a free ultrafilter is infinite. -/
theorem infinite_of_mem {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite)
    {A : Set ℕ} (hA : A ∈ p) : A.Infinite := by
  intro hf
  exact (Ultrafilter.compl_mem_iff_notMem.mp (hp hf.compl_mem_cofinite)) hA

/-- Almost inclusion preserves membership in a free ultrafilter. -/
theorem mem_of_almostSubset {p : Ultrafilter ℕ} (hp : (p : Filter ℕ) ≤ cofinite)
    {A B : Set ℕ} (hA : A ∈ p) (hAB : AlmostSubset A B) : B ∈ p := by
  have hc : (A \ B)ᶜ ∈ p := hp hAB.compl_mem_cofinite
  exact mem_of_superset (inter_mem hA hc) fun _ hx ↦ by
    by_contra hn
    exact hx.2 ⟨hx.1, hn⟩

/-- Countably many basic neighbourhoods of a free ultrafilter contain a common
nonempty basic open subset of the remainder. The subset need not contain that point. -/
theorem exists_infinite_common_support {p : Ultrafilter ℕ}
    (hp : (p : Filter ℕ) ≤ cofinite) {A : ℕ → Set ℕ} (hA : ∀ n, A n ∈ p) :
    ∃ B : Set ℕ, B.Infinite ∧ ∀ q : Ultrafilter ℕ,
      (q : Filter ℕ) ≤ cofinite → B ∈ q → ∀ n, A n ∈ q := by
  have hi : ∀ n, (⋂ k ≤ n, A k).Infinite := by
    intro n
    apply infinite_of_mem hp
    exact (biInter_mem (finite_Iic n)).mpr (fun k _ ↦ hA k)
  obtain ⟨B, hB, hBA⟩ := exists_infinite_forall_almostSubset_of_nat hi
  exact ⟨B, hB, fun q hq hBq n ↦ mem_of_almostSubset hq hBq (hBA n)⟩

/-- Two countable families whose cross-intersections are finite can be separated
modulo finite sets by a single subset of the naturals. -/
theorem exists_almost_separator (A B : ℕ → Set ℕ)
    (h : ∀ n m, (A n ∩ B m).Finite) :
    ∃ C : Set ℕ, (∀ n, AlmostSubset (A n) C) ∧
      ∀ m, AlmostSubset (B m) Cᶜ := by
  classical
  let C : Set ℕ := ⋃ n, A n \ ⋃ k ≤ n, B k
  refine ⟨C, ?_, ?_⟩
  · intro n
    have hf : (⋃ k ∈ Iic n, A n ∩ B k).Finite :=
      (finite_Iic n).biUnion (fun k _ ↦ h n k)
    apply hf.subset
    rintro x ⟨hx, hxc⟩
    have hm : x ∈ ⋃ k ≤ n, B k := by
      by_contra hn
      exact hxc (mem_iUnion.mpr ⟨n, hx, hn⟩)
    obtain ⟨k, hk, hxb⟩ := mem_iUnion₂.mp hm
    exact mem_iUnion₂.mpr ⟨k, hk, hx, hxb⟩
  · intro m
    have hf : (⋃ n ∈ Iio m, A n ∩ B m).Finite :=
      (finite_Iio m).biUnion (fun n _ ↦ h n m)
    apply hf.subset
    rintro x ⟨hxb, hxc⟩
    have hxc' : x ∈ C := Classical.not_not.mp hxc
    obtain ⟨n, hxa, hxnot⟩ := mem_iUnion.mp hxc'
    have hnm : n < m := by
      by_contra hn
      exact hxnot (mem_iUnion₂.mpr ⟨m, Nat.le_of_not_gt hn, hxb⟩)
    exact mem_iUnion₂.mpr ⟨n, hnm, hxa, hxb⟩

/-- The free-ultrafilter remainder of beta N. -/
abbrev Carrier := {p : Ultrafilter ℕ // (p : Filter ℕ) ≤ cofinite}

/-- A basic clopen subset of the remainder. -/
def basic (A : Set ℕ) : Set Carrier := {p | A ∈ p.val}

/-- The basic sets in the remainder are clopen. -/
theorem isClopen_basic (A : Set ℕ) : IsClopen (basic A) :=
  ⟨(ultrafilter_isClosed_basic A).preimage continuous_subtypeVal,
    (ultrafilter_isOpen_basic A).preimage continuous_subtypeVal⟩

/-- An infinite support gives a nonempty basic set in the remainder. -/
theorem basic_nonempty_iff (A : Set ℕ) : (basic A).Nonempty ↔ A.Infinite := by
  constructor
  · rintro ⟨p, hp⟩
    exact infinite_of_mem p.property hp
  · intro hA
    have := hA.cofinite_inf_principal_neBot
    let p := Ultrafilter.of (cofinite ⊓ 𝓟 A)
    have hp : (p : Filter ℕ) ≤ cofinite ⊓ 𝓟 A := Ultrafilter.of_le _
    exact ⟨⟨p, hp.trans inf_le_left⟩, (hp.trans inf_le_right) (mem_principal_self A)⟩

/-- Finite cross-intersections characterize disjoint basic sets in the remainder. -/
theorem disjoint_basic_iff (A B : Set ℕ) :
    Disjoint (basic A) (basic B) ↔ (A ∩ B).Finite := by
  constructor
  · intro hd
    by_contra hi
    obtain ⟨p, hp⟩ := (basic_nonempty_iff (A ∩ B)).mpr hi
    exact disjoint_left.mp hd (mem_of_superset hp inter_subset_left)
      (mem_of_superset hp inter_subset_right)
  · intro hf
    apply disjoint_left.mpr
    intro p hA hB
    exact infinite_of_mem p.property (inter_mem hA hB) hf

/-- Countable disjoint unions of basic sets admit a clopen separator. -/
theorem exists_clopen_separator (A B : ℕ → Set ℕ)
    (hd : Disjoint (⋃ n, basic (A n)) (⋃ n, basic (B n))) :
    ∃ C : Set Carrier, IsClopen C ∧ (⋃ n, basic (A n)) ⊆ C ∧
      (⋃ n, basic (B n)) ⊆ Cᶜ := by
  have hi : ∀ n m, (A n ∩ B m).Finite := by
    intro n m
    apply (disjoint_basic_iff (A n) (B m)).mp
    exact hd.mono (subset_iUnion (fun k ↦ basic (A k)) n)
      (subset_iUnion (fun k ↦ basic (B k)) m)
  obtain ⟨C, hAC, hBC⟩ := exists_almost_separator A B hi
  refine ⟨basic C, isClopen_basic C, ?_, ?_⟩
  · rintro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    exact mem_of_almostSubset p.property hn (hAC n)
  · rintro p hp
    obtain ⟨n, hn⟩ := mem_iUnion.mp hp
    exact Ultrafilter.compl_mem_iff_notMem.mp (mem_of_almostSubset p.property hn (hBC n))

end TopologyByExample.StoneCechRemainder
end

end _Consolidated_004
