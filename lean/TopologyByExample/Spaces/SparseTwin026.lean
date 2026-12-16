/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Bases
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.SparseTwin026`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CountableClosureDeleted
section _Consolidated_001

/-!
# An anticompact hereditarily separable space of cardinality `𝔠`

Let `Y` be a second countable Hausdorff space. The space `Deleted Y` is `Y` with the finer
topology in which a set `V` is open when each `y ∈ V` has a neighbourhood `U \ C ⊆ V` with `U`
open in `Y`, `y ∈ U`, `y ∉ C`, and `C` a set with countable closure in `Y`.

* An infinite compact set of `Deleted Y` is compact in `Y`, so it contains a convergent injective
  sequence together with its limit. That set is closed and countable in `Y`, so each of its
  subsets is closed in `Deleted Y`; it is then an infinite compact discrete set, which is absurd.
  So `Deleted Y` is anticompact.
* Given a subset `S`, take a countable `E ⊆ S` dense in `S` for the topology of `Y` and a countable
  base of `Y`. The set `D` formed by `E` together with the traces on `S` of the basic sets whose
  trace is countable is countable and dense in `S`: if a basic set `B` has uncountable trace on
  `S`, the trace lies in the closure of `E ∩ B`, so `E ∩ B` cannot lie in a set with countable
  closure. So `Deleted Y` is hereditarily separable.

Applied to the real line, this gives an anticompact hereditarily separable space of cardinality
`𝔠`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.CountableClosureDeleted

/-- The space `Y` refined by deleting sets with countable closure. -/
def Deleted (Y : Type) : Type := Y

namespace Deleted

variable {Y : Type} [TopologicalSpace Y]

/-- The identity map from `Deleted Y` to `Y`. -/
def toBase : Deleted Y ≃ Y := Equiv.refl _

/-- The topology of `Deleted Y`. -/
instance : TopologicalSpace (Deleted Y) where
  IsOpen V := ∀ y ∈ V, ∃ U C : Set Y, IsOpen U ∧ (closure C).Countable ∧ toBase y ∈ U ∧
    toBase y ∉ C ∧ ∀ z, toBase z ∈ U → toBase z ∉ C → z ∈ V
  isOpen_univ _ _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter V W hV hW y hy := by
    obtain ⟨U₁, C₁, hU₁, hC₁, hy₁, hyC₁, h₁⟩ := hV y hy.1
    obtain ⟨U₂, C₂, hU₂, hC₂, hy₂, hyC₂, h₂⟩ := hW y hy.2
    refine ⟨U₁ ∩ U₂, C₁ ∪ C₂, hU₁.inter hU₂, by rw [closure_union]; exact hC₁.union hC₂,
      ⟨hy₁, hy₂⟩, fun h ↦ h.elim hyC₁ hyC₂, fun z hz hzC ↦ ⟨?_, ?_⟩⟩
    · exact h₁ z hz.1 fun h ↦ hzC (Or.inl h)
    · exact h₂ z hz.2 fun h ↦ hzC (Or.inr h)
  isOpen_sUnion S hS := by
    rintro y ⟨V, hVS, hyV⟩
    obtain ⟨U, C, hU, hC, hy, hyC, h⟩ := hS V hVS y hyV
    exact ⟨U, C, hU, hC, hy, hyC, fun z hz hzC ↦ ⟨V, hVS, h z hz hzC⟩⟩

/-- The open sets of `Deleted Y`. -/
theorem isOpen_iff {V : Set (Deleted Y)} :
    IsOpen V ↔ ∀ y ∈ V, ∃ U C : Set Y, IsOpen U ∧ (closure C).Countable ∧ toBase y ∈ U ∧
      toBase y ∉ C ∧ ∀ z, toBase z ∈ U → toBase z ∉ C → z ∈ V := by
  rfl

/-- The identity map to `Y` is continuous. -/
theorem continuous_toBase : Continuous (toBase : Deleted Y → Y) := by
  refine continuous_def.2 fun V hV ↦ isOpen_iff.2 fun y hy ↦ ?_
  exact ⟨V, ∅, hV, by simp, hy, notMem_empty _, fun z hz _ ↦ hz⟩

/-- A set whose image has countable closure in `Y` is closed. -/
theorem isClosed_of_countable_closure {A : Set (Deleted Y)}
    (hA : (closure (toBase '' A)).Countable) : IsClosed A := by
  refine ⟨isOpen_iff.2 fun y hy ↦ ⟨univ, toBase '' A, isOpen_univ, hA, mem_univ _, ?_, ?_⟩⟩
  · rintro ⟨x, hx, hxy⟩
    exact hy (toBase.injective hxy ▸ hx)
  · intro z _ hz hzA
    exact hz ⟨z, hzA, rfl⟩

variable [SecondCountableTopology Y] [T2Space Y]

/-- `Deleted Y` is anticompact. -/
instance : TopologyByExample.AnticompactSpace (Deleted Y) := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have hK' : IsCompact (toBase '' K) := hK.image continuous_toBase
  have hinf' : (toBase '' K).Infinite := Set.Infinite.image toBase.injective.injOn hinf
  let x : ℕ → Y := fun n ↦ hinf'.natEmbedding _ n
  have hxK : ∀ n, x n ∈ toBase '' K := fun n ↦ (hinf'.natEmbedding _ n).property
  have hxinj : Function.Injective x :=
    fun m n h ↦ (hinf'.natEmbedding _).injective (Subtype.ext h)
  obtain ⟨a, haK, φ, hφ, hlim⟩ := hK'.tendsto_subseq hxK
  let B : Set Y := insert a (range (x ∘ φ))
  have hBcl : IsClosed B := hlim.isCompact_insert_range.isClosed
  have hBcount : B.Countable := (countable_range _).insert a
  have hBinf : B.Infinite :=
    (infinite_range_of_injective (hxinj.comp hφ.injective)).mono (subset_insert _ _)
  let B' : Set (Deleted Y) := toBase ⁻¹' B
  have hsub : ∀ A ⊆ B', IsClosed A := by
    intro A hA
    refine isClosed_of_countable_closure (hBcount.mono ?_)
    refine closure_minimal ?_ hBcl
    rintro _ ⟨z, hz, rfl⟩
    exact hA hz
  have hB'K : B' ⊆ K := by
    intro z hz
    have hzB : toBase z ∈ B := hz
    rcases hzB with h | ⟨n, hn⟩
    · obtain ⟨w, hw, hwz⟩ := haK
      rw [← h] at hwz
      exact toBase.injective hwz ▸ hw
    · obtain ⟨w, hw, hwz⟩ := hxK (φ n)
      rw [show x (φ n) = toBase z from hn] at hwz
      exact toBase.injective hwz ▸ hw
  have hB'compact : IsCompact B' := hK.of_isClosed_subset (hsub B' le_rfl) hB'K
  have hB'disc : IsDiscrete B' := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun y hy ↦
      ⟨(B' \ {y})ᶜ, (hsub _ sdiff_subset).isOpen_compl, ?_⟩
    ext z
    constructor
    · rintro ⟨hz, hzB⟩
      by_contra hzy
      exact hz ⟨hzB, hzy⟩
    · rintro rfl
      exact ⟨fun h ↦ h.2 rfl, hy⟩
  have hB'fin : B'.Finite := hB'compact.finite hB'disc
  have : toBase '' B' = B := toBase.image_preimage B
  exact hBinf (this ▸ hB'fin.image _)

/-- A subspace with a countable subset meeting every open set that meets the subspace is
separable. -/
theorem separableSpace_of_countable {X : Type} [TopologicalSpace X] {S D : Set X} (hDS : D ⊆ S)
    (hD : D.Countable) (h : ∀ V : Set X, IsOpen V → (V ∩ S).Nonempty → (V ∩ D).Nonempty) :
    SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective,
    dense_iff_inter_open.2 fun U hU ⟨x, hx⟩ ↦ ?_⟩⟩
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
  obtain ⟨d, hdV, hdD⟩ := h V hV ⟨x, hx, x.property⟩
  exact ⟨⟨d, hDS hdD⟩, hdV, hdD⟩

/-- `Deleted Y` is hereditarily separable. -/
instance : TopologyByExample.HereditarilySeparableSpace (Deleted Y) := by
  refine ⟨fun S ↦ ?_⟩
  let S' : Set Y := toBase '' S
  obtain ⟨E, hEc, hES, hSE⟩ := exists_countable_dense_subset S'
  obtain ⟨𝔅, h𝔅c, -, h𝔅⟩ := exists_countable_basis Y
  let D' : Set Y := E ∪ ⋃₀ ((fun B ↦ B ∩ S') '' {B | B ∈ 𝔅 ∧ (B ∩ S').Countable})
  have hD'c : D'.Countable := by
    have hsubc : {B | B ∈ 𝔅 ∧ (B ∩ S').Countable}.Countable := h𝔅c.mono fun _ hB ↦ hB.1
    refine hEc.union ((hsubc.image _).sUnion ?_)
    rintro _ ⟨B, hB, rfl⟩
    exact hB.2
  have hD'S : D' ⊆ S' := by
    rintro y (hy | ⟨_, ⟨B, -, rfl⟩, hy⟩)
    · exact hES hy
    · exact hy.2
  refine separableSpace_of_countable (S := S) (D := toBase ⁻¹' D') ?_
    (hD'c.preimage toBase.injective) ?_
  · intro y hy
    obtain ⟨z, hz, hzy⟩ := hD'S hy
    exact toBase.injective hzy ▸ hz
  rintro V hV ⟨y, hyV, hyS⟩
  obtain ⟨U, C, hU, hC, hyU, hyC, hUC⟩ := isOpen_iff.1 hV y hyV
  obtain ⟨B, hB, hyB, hBU⟩ := h𝔅.exists_subset_of_mem_open hyU hU
  have hyS' : toBase y ∈ S' := ⟨y, hyS, rfl⟩
  by_cases hBc : (B ∩ S').Countable
  · exact ⟨y, hyV, Or.inr ⟨B ∩ S', ⟨B, ⟨hB, hBc⟩, rfl⟩, hyB, hyS'⟩⟩
  · obtain ⟨e, ⟨heE, heB⟩, heC⟩ : ∃ e, e ∈ E ∩ B ∧ e ∉ C := by
      by_contra hcon
      push Not at hcon
      refine hBc (hC.mono ?_)
      calc B ∩ S' ⊆ B ∩ closure E := inter_subset_inter_right _ hSE
        _ ⊆ closure (B ∩ E) := (h𝔅.isOpen hB).inter_closure
        _ ⊆ closure C := closure_mono fun z hz ↦ hcon z ⟨hz.2, hz.1⟩
    refine ⟨toBase.symm e, hUC _ ?_ ?_, Or.inl ?_⟩
    · simpa using hBU heB
    · simpa using heC
    · simpa using heE

end Deleted

/-- The real line refined by deleting sets with countable closure has cardinality `𝔠`. -/
theorem mk_deleted_real : #(Deleted ℝ) = 𝔠 := by
  rw [mk_congr (Deleted.toBase (Y := ℝ)), mk_real]

end TopologyByExample.CountableClosureDeleted

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CountableClosureRefinedLine
section _Consolidated_002

/-!
# An anticompact hereditarily separable space of size continuum

Refine the topology of the real line by declaring open the sets `U \ C` with `U` open and `C` a
countable set whose closure is countable. These sets form a base of a finer topology.

* Every countable set with countable closure is closed. An infinite compact set is compact in the
  real line, so it contains a sequence of distinct points converging to one of its points; the
  range of such a sequence has countable closure, so all its subsets are closed, and it is an
  infinite compact discrete set, which is absurd. Hence compact sets are finite.
* Every subspace `Y` is separable: the points of `Y` having a rational interval around them that
  meets `Y` in a countable set form a countable set `Y₀`; add a countable subset `D` of `Y \ Y₀`
  dense in it for the usual topology. A basic set `U \ C` meeting `Y` at a point outside `Y₀`
  contains a rational interval meeting `Y` uncountably, hence a point of `Y \ Y₀` outside the
  closure of `C`, so it meets `D`.

The space has the cardinality of the continuum.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosureRefinedLine

/-- The underlying set: the real numbers. -/
def Space : Type := ℝ

/-- The identity map to the real line. -/
def toReal (x : Space) : ℝ := x

/-- The identity map from the real line. -/
def ofReal (x : ℝ) : Space := x

/-- The basic open sets `U \ C`, `U` open, `C` countable with countable closure. -/
def basis : Set (Set Space) :=
  {s | ∃ U C : Set ℝ, IsOpen U ∧ C.Countable ∧ (closure C).Countable ∧ s = toReal ⁻¹' (U \ C)}

/-- The refined topology. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a base. -/
theorem isTopologicalBasis : IsTopologicalBasis basis := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨U, C, hU, hC, hcC, rfl⟩ _ ⟨U', C', hU', hC', hcC', rfl⟩ x hx
    refine ⟨_, ⟨U ∩ U', C ∪ C', hU.inter hU', hC.union hC', ?_, rfl⟩, ?_, ?_⟩
    · rw [closure_union]; exact hcC.union hcC'
    · exact ⟨⟨hx.1.1, hx.2.1⟩, fun h => h.elim hx.1.2 hx.2.2⟩
    · exact fun y hy => ⟨⟨hy.1.1, fun h => hy.2 (Or.inl h)⟩, ⟨hy.1.2, fun h => hy.2 (Or.inr h)⟩⟩
  · exact sUnion_eq_univ_iff.2 fun x => ⟨_, ⟨univ, ∅, isOpen_univ, countable_empty,
      by simp, rfl⟩, by simp⟩

/-- A basic set is open. -/
theorem isOpen_basic {U C : Set ℝ} (hU : IsOpen U) (hC : C.Countable)
    (hcC : (closure C).Countable) :
    IsOpen (toReal ⁻¹' (U \ C)) :=
  isTopologicalBasis.isOpen ⟨U, C, hU, hC, hcC, rfl⟩

/-- The refined topology is finer than the usual one. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun U hU => by
    simpa using isOpen_basic hU countable_empty (by simp)

/-- A countable set with countable closure is closed. -/
theorem isClosed_of_countable {C : Set ℝ} (hC : C.Countable) (hcC : (closure C).Countable) :
    IsClosed (toReal ⁻¹' C) := by
  rw [← isOpen_compl_iff, ← preimage_compl, compl_eq_univ_sdiff]
  exact isOpen_basic isOpen_univ hC hcC

/-- Compact sets of the refined topology are finite. -/
theorem anticompactSpace : AnticompactSpace Space := by
  refine ⟨fun K hK => ?_⟩
  by_contra hinf
  have hK' : IsCompact (toReal '' K) := hK.image continuous_toReal
  have hinf' : (toReal '' K).Infinite := Set.Infinite.image (fun _ _ _ _ h => h) hinf
  obtain ⟨x, -, hx⟩ := hinf'.exists_accPt_of_subset_isCompact hK' subset_rfl
  have hxc : x ∈ closure (toReal '' K \ {x}) :=
    mem_closure_iff_clusterPt.2 (accPt_principal_iff_clusterPt.1 hx)
  obtain ⟨u, hu, hlim⟩ := mem_closure_iff_seq_limit.1 hxc
  have hrinf : (range u).Infinite := by
    intro hfin
    have hn : (range u)ᶜ ∈ 𝓝 x := hfin.isClosed.isOpen_compl.mem_nhds fun ⟨n, hn⟩ =>
      (hu n).2 hn
    obtain ⟨n, hn⟩ := (hlim.eventually hn).exists
    exact hn ⟨n, rfl⟩
  have hlim' : Tendsto u cofinite (𝓝 x) := Nat.cofinite_eq_atTop ▸ hlim
  have hcl : closure (range u) ⊆ insert x (range u) :=
    hlim'.isCompact_insert_range_of_cofinite.isClosed.closure_subset_iff.2 (subset_insert _ _)
  have hccl : ∀ F ⊆ range u, (closure F).Countable := fun F hF =>
    ((countable_range u).insert x).mono ((closure_mono hF).trans hcl)
  let E : Set Space := toReal ⁻¹' range u
  have hEK : E ⊆ K := by
    rintro y ⟨n, hn⟩
    obtain ⟨z, hz, hzn⟩ := (hu n).1
    have : z = y := hzn.trans hn
    exact this ▸ hz
  have hEc : IsCompact E :=
    hK.of_isClosed_subset (isClosed_of_countable (countable_range u) (hccl _ subset_rfl)) hEK
  have hEd : DiscreteTopology E := by
    refine discreteTopology_iff_isOpen_singleton.2 fun e => ?_
    have he : ({e} : Set E) =
        Subtype.val ⁻¹' (toReal ⁻¹' (range u \ {toReal e.val}))ᶜ := by
      ext y
      constructor
      · rintro rfl h
        exact h.2 rfl
      · intro h
        by_contra hne
        exact h ⟨y.property, fun h' => hne (Subtype.ext h')⟩
    rw [he]
    exact (isClosed_of_countable ((countable_range u).mono sdiff_subset)
      (hccl _ sdiff_subset)).isOpen_compl.preimage continuous_subtypeVal
  exact hrinf (((hEc.finite ⟨hEd⟩).image toReal).subset fun r hr => ⟨ofReal r, hr, rfl⟩)


/-- Every subspace of the refined line is separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace Space := by
  refine ⟨fun Y => ?_⟩
  let Z : Set ℝ := ofReal ⁻¹' Y
  let Y₀ : Set ℝ := {y ∈ Z | ∃ a b : ℚ, (a : ℝ) < y ∧ y < b ∧ (Z ∩ Ioo (a : ℝ) b).Countable}
  have hY₀ : Y₀.Countable := by
    have : Y₀ ⊆ ⋃ p ∈ {p : ℚ × ℚ | (Z ∩ Ioo (p.1 : ℝ) p.2).Countable}, Z ∩ Ioo (p.1 : ℝ) p.2 := by
      rintro y ⟨hy, a, b, hay, hyb, hc⟩
      exact mem_biUnion (x := (a, b)) hc ⟨hy, hay, hyb⟩
    exact (Set.Countable.biUnion (to_countable _) fun p hp => hp).mono this
  obtain ⟨D₁, hD₁sub, hD₁c, hD₁d⟩ :=
    (IsSeparable.of_separableSpace (Z \ Y₀)).exists_countable_dense_subset
  let D : Set ℝ := Y₀ ∪ D₁
  have hDZ : D ⊆ Z := union_subset (fun y hy => hy.1) (hD₁sub.trans sdiff_subset)
  have hDc : D.Countable := hY₀.union hD₁c
  have key : ∀ y ∈ Z, ofReal y ∈ closure (toReal ⁻¹' D) := by
    intro y hy
    rw [isTopologicalBasis.mem_closure_iff]
    rintro _ ⟨U, C, hU, hC, hcC, rfl⟩ ⟨hyU, hyC⟩
    by_cases hy₀ : y ∈ Y₀
    · exact ⟨ofReal y, ⟨hyU, hyC⟩, Or.inl hy₀⟩
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU y hyU
    obtain ⟨a, ha₁, ha₂⟩ := exists_rat_btwn (show y - ε < y by linarith)
    obtain ⟨b, hb₁, hb₂⟩ := exists_rat_btwn (show y < y + ε by linarith)
    have hIU : Ioo (a : ℝ) b ⊆ U := fun z hz => hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_sub_lt_iff]
      constructor <;> linarith [hz.1, hz.2])
    have hunc : ¬ (Z ∩ Ioo (a : ℝ) b).Countable := fun h => hy₀ ⟨hy, a, b, ha₂, hb₁, h⟩
    obtain ⟨w, hw⟩ : ((Z ∩ Ioo (a : ℝ) b) \ (Y₀ ∪ closure C)).Nonempty := by
      by_contra h
      refine hunc ((hY₀.union hcC).mono fun v hv => ?_)
      by_contra hv'
      exact h ⟨v, hv, hv'⟩
    have hwcl : w ∈ closure D₁ := hD₁d ⟨hw.1.1, fun h => hw.2 (Or.inl h)⟩
    obtain ⟨z, hzV, hzD⟩ := mem_closure_iff.1 hwcl (Ioo (a : ℝ) b \ closure C)
      (isOpen_Ioo.sdiff isClosed_closure) ⟨hw.1.2, fun h => hw.2 (Or.inr h)⟩
    exact ⟨ofReal z, ⟨hIU hzV.1, fun h => hzV.2 (subset_closure h)⟩, Or.inr hzD⟩
  refine ⟨⟨Subtype.val ⁻¹' (toReal ⁻¹' D),
    hDc.preimage (f := fun y : Y => toReal y.val) fun _ _ h => Subtype.ext h, ?_⟩⟩
  rw [IsInducing.subtypeVal.dense_iff]
  intro y
  refine closure_mono (fun d (hd : toReal d ∈ D) => ?_) (key _ y.property)
  exact ⟨⟨d, hDZ hd⟩, hd, rfl⟩

end TopologyByExample.CountableClosureRefinedLine

end
end _Consolidated_002
