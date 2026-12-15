/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CompactHausdorffProperties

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
