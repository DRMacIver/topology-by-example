/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.ContinuaAndDimension
public import TopologyByExample.OpenProblems.Resolved.ClosedUnions
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Metrizable.Basic
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.Theorems.MarkedSheetsSections
import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.Theorems.PolishSpacesCore
import Mathlib.Topology.Category.LightProfinite.Sequence
import Mathlib.Tactic

/-!
# A cube with two dense sequences of isolated points

The block consists of a compact space `S` and of isolated points `pt j`, `j ∈ ℕ`, where `pt j`
approaches the point `q j` of `S`. The numbers are coloured with two colours, such that the points
of each colour accumulate at each point of `S`. A convergent sequence of points `z j → d` of a space
`K` gives a map of the block to `K` which sends `S` to `d` and `pt j` to `z j`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Resolved.ThresholdBlock

open ClosedUnions

variable {S : Type}

/-- The block. -/
def carrier (q : ℕ → S) : Set (S × OnePoint ℕ) := {p | ∀ j : ℕ, p.2 = (j : OnePoint ℕ) → p.1 = q j}

/-- The block as a space. -/
abbrev Block (q : ℕ → S) : Type := carrier q

variable (q : ℕ → S)

/-- The points of `S`. -/
def inf (s : S) : Block q := ⟨(s, OnePoint.infty), fun _ h ↦ (OnePoint.infty_ne_coe _ h).elim⟩

/-- The isolated points. -/
def pt (j : ℕ) : Block q :=
  ⟨(q j, (j : OnePoint ℕ)), fun _ h ↦ congrArg q (OnePoint.coe_injective h)⟩

theorem cases (p : Block q) : (∃ s, p = inf q s) ∨ ∃ j, p = pt q j := by
  obtain ⟨⟨s, t⟩, hp⟩ := p
  induction t using OnePoint.rec with
  | infty => exact Or.inl ⟨s, rfl⟩
  | coe j =>
    obtain rfl : s = q j := hp j rfl
    exact Or.inr ⟨j, rfl⟩

variable {K : Type}

/-- The map given by a sequence and its limit. -/
def toBase (z : ℕ → K) (d : K) (p : Block q) : K := p.val.2.elim d z

@[simp] theorem toBase_inf (z : ℕ → K) (d : K) (s : S) : toBase q z d (inf q s) = d := rfl

@[simp] theorem toBase_pt (z : ℕ → K) (d : K) (j : ℕ) : toBase q z d (pt q j) = z j := rfl

variable [TopologicalSpace S]

theorem continuous_inf : Continuous (inf q) := (continuous_id.prodMk continuous_const).subtype_mk _

omit [TopologicalSpace S] in
theorem inf_injective : Function.Injective (inf q) := fun _ _ h ↦
  congrArg (fun p : Block q ↦ p.val.1) h

theorem isOpen_pt (j : ℕ) : IsOpen ({pt q j} : Set (Block q)) := by
  have h : IsOpen ({(j : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {j})
  have hs : Continuous fun p : Block q ↦ p.val.2 := continuous_subtypeVal.snd
  convert h.preimage hs using 1
  ext p
  refine ⟨fun h ↦ by rw [mem_singleton_iff.1 h]; rfl, fun h ↦ ?_⟩
  exact Subtype.ext (Prod.ext (p.property j h) h)

theorem isClosed_carrier [T1Space S] : IsClosed (carrier q) := by
  have h : carrier q = ⋂ j : ℕ, ({p | p.2 ∈ ({(j : OnePoint ℕ)}ᶜ : Set (OnePoint ℕ))} ∪
      {p | p.1 ∈ ({q j} : Set S)}) := by
    ext p
    simp only [carrier, mem_ofPred_eq, mem_iInter, mem_union, mem_compl_iff, mem_singleton_iff,
      imp_iff_not_or]
  rw [h]
  refine isClosed_iInter fun j ↦ IsClosed.union ?_ (isClosed_singleton.preimage continuous_fst)
  have h1 : IsOpen ({(j : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
    simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete {j})
  exact h1.isClosed_compl.preimage continuous_snd

theorem compactSpace [CompactSpace S] [T1Space S] : CompactSpace (Block q) :=
  isCompact_iff_compactSpace.1 (isClosed_carrier q).isCompact

theorem metrizableSpace [MetrizableSpace S] : MetrizableSpace (Block q) := by
  have := LightProfinite.isClosedEmbedding_natUnionInftyEmbedding.metrizableSpace
  infer_instance

/-- The preimage of a neighbourhood of the limit is clopen. -/
theorem isClopen_preimage {z : ℕ → K} {d : K} [TopologicalSpace K] (h : Tendsto z atTop (𝓝 d))
    {M : Set K} (hM : M ∈ 𝓝 d) : IsClopen (toBase q z d ⁻¹' M) := by
  have hc : Continuous (toBase q z d) := by
    have h1 : Continuous fun t : OnePoint ℕ ↦ t.elim d z := (OnePoint.continuous_iff_from_nat _).2 h
    exact h1.comp continuous_subtypeVal.snd
  constructor
  · refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun p hp ↦ ?_)
    rcases cases q p with ⟨s, rfl⟩ | ⟨j, rfl⟩
    · exact (hp (mem_of_mem_nhds hM : d ∈ M)).elim
    · exact mem_of_superset ((isOpen_pt q j).mem_nhds rfl) (singleton_subset_iff.2 hp)
  · refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
    rcases cases q p with ⟨s, rfl⟩ | ⟨j, rfl⟩
    · exact hc.continuousAt.preimage_mem_nhds hM
    · exact mem_of_superset ((isOpen_pt q j).mem_nhds rfl) (singleton_subset_iff.2 hp)

theorem continuous_toBase {z : ℕ → K} {d : K} [TopologicalSpace K] (h : Tendsto z atTop (𝓝 d)) :
    Continuous (toBase q z d) := by
  have h1 : Continuous fun t : OnePoint ℕ ↦ t.elim d z := (OnePoint.continuous_iff_from_nat _).2 h
  exact h1.comp continuous_subtypeVal.snd

/-- A set which contains all isolated points of one colour is dense near `S`. -/
theorem inf_mem_closure {col : ℕ → Bool} {b : Bool}
    (hq : ∀ O : Set S, IsOpen O → O.Nonempty → ∀ M, ∃ j ≥ M, col j = b ∧ q j ∈ O)
    {G : Set (Block q)} (hG : ∀ j, col j = b → pt q j ∈ G) (s : S) : inf q s ∈ closure G := by
  rw [mem_closure_iff]
  intro O hO hs
  obtain ⟨O', hO', rfl⟩ := isOpen_induced_iff.1 hO
  obtain ⟨V, T, hV, hT, hsV, hT', hVT⟩ := isOpen_prod_iff.1 hO' s OnePoint.infty hs
  have hz : Tendsto (fun j : ℕ ↦ (j : OnePoint ℕ)) atTop (𝓝 OnePoint.infty) :=
    (OnePoint.continuous_iff_from_nat id).1 continuous_id
  obtain ⟨M, hM⟩ := eventually_atTop.1 (hz.eventually (hT.mem_nhds hT'))
  obtain ⟨j, hj, hjb, hjV⟩ := hq V hV ⟨s, hsV⟩ M
  exact ⟨pt q j, hVT ⟨hjV, hM j hj⟩, hG j hjb⟩

/-- There is a sequence with a colouring such that the terms of each colour are dense. -/
theorem exists_seq (S : Type) [TopologicalSpace S] [SeparableSpace S] [Nonempty S] :
    ∃ (q : ℕ → S) (col : ℕ → Bool), ∀ b, ∀ O : Set S, IsOpen O → O.Nonempty → ∀ M,
      ∃ j ≥ M, col j = b ∧ q j ∈ O := by
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ℕ × ℕ × Bool) := nonempty_equiv_of_countable
  refine ⟨fun j ↦ denseSeq S (e j).1, fun j ↦ (e j).2.2, fun b O hO hne M ↦ ?_⟩
  obtain ⟨x, hx, n, rfl⟩ := (denseRange_denseSeq S).inter_open_nonempty O hO hne
  have hi : Function.Injective fun k : ℕ ↦ e.symm (n, k, b) := fun k l h ↦ by
    simpa using e.symm.injective h
  obtain ⟨_, ⟨k, rfl⟩, hk⟩ := (infinite_range_of_injective hi).exists_gt M
  exact ⟨_, hk.le, by simp, by simpa using hx⟩

/-- The dimension of the block over a cube. -/
theorem cut_univ {m : ℕ} (q : ℕ → Fin m → unitInterval) : Cut (m + 1) (univ : Set (Block q)) := by
  have he := LightProfinite.isClosedEmbedding_natUnionInftyEmbedding
  have : MetrizableSpace (OnePoint ℕ) := he.metrizableSpace
  have : MetrizableSpace (Block q) := metrizableSpace q
  have : CompactSpace (Block q) := compactSpace q
  have : CompactSpace (univ : Set (Block q)) := isCompact_iff_compactSpace.1 isCompact_univ
  let _ : MetricSpace (univ : Set (Block q)) := metrizableSpaceMetric _
  have : ZeroDimensionalSpace (OnePoint ℕ) :=
    PolishSpaces.zeroDimensional_of_embedding_real_dense_compl he.isEmbedding
      ((countable_range _).dense_compl ℝ)
  refine (GeneralPosition.cut_iff_covering isClosed_univ).2 ?_
  exact MarkedSheets.coveringDimLe_cube (e := fun p : (univ : Set (Block q)) ↦ p.val.val)
    (IsInducing.subtypeVal.comp IsInducing.subtypeVal)

/-- The dimension of the cube. -/
theorem cut_cube (m : ℕ) : Cut (m + 1) (univ : Set (Fin m → unitInterval)) := by
  refine (GeneralPosition.cut_iff_covering isClosed_univ).2 ?_
  refine MarkedSheets.coveringDimLe_cube (Y := Unit)
    (e := fun p : (univ : Set (Fin m → unitInterval)) ↦ (p.val, ())) ?_
  exact IsInducing.of_comp (by fun_prop) continuous_fst IsInducing.subtypeVal

/-- The small inductive dimension of a subspace. -/
theorem small_of_isInducing {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {f : Y → X}
    (hf : IsInducing f) {n : ℕ} (h : SmallInductiveDimLe n X) : SmallInductiveDimLe n Y := by
  induction n generalizing X Y with
  | zero =>
    intro y U hU hy
    obtain ⟨U', hU', rfl⟩ := hf.isOpen_iff.1 hU
    obtain ⟨V, hV, hyV, hVU, hfr⟩ := h (f y) U' hU' hy
    refine ⟨f ⁻¹' V, hV.preimage hf.continuous, hyV, preimage_mono hVU, ?_⟩
    exact subset_empty_iff.1 ((hf.continuous.frontier_preimage_subset V).trans (by simp [hfr]))
  | succ n ih =>
    intro y U hU hy
    obtain ⟨U', hU', rfl⟩ := hf.isOpen_iff.1 hU
    obtain ⟨V, hV, hyV, hVU, hfr⟩ := h (f y) U' hU' hy
    refine ⟨f ⁻¹' V, hV.preimage hf.continuous, hyV, preimage_mono hVU, ?_⟩
    have hm : MapsTo f (frontier (f ⁻¹' V)) (frontier V) :=
      hf.continuous.frontier_preimage_subset V
    refine ih (f := hm.restrict f _ _) ?_ hfr
    refine IsInducing.of_comp (hf.continuous.continuousOn.mapsToRestrict hm)
      continuous_subtypeVal ?_
    exact hf.comp IsInducing.subtypeVal

end TopologyByExample.OpenProblems.Resolved.ThresholdBlock
