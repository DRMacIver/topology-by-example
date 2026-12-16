/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.BranchLogRoot
public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecialFunctions.Complex.Log
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
public import Mathlib.Basic.Sign.Basic
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Finset.Max
public import Mathlib.Data.Nat.Find
public import Mathlib.Data.Rat.Encodable
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Filter.Finite
public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.SetTheory.Cardinal.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Connected.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.Instances.Sign
import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.MetricSpace.Basic
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Order.Basic
import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import TopologyByExample.Prelude
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.General.Bundle03`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.OscillatoryGraphApproach
section _Consolidated_001

/-!
# Approaching the selected values of the oscillatory graph

The graph approaches each of its points from both horizontal directions.
At every rational pole a second sequence approaches a different vertical
limit, proving discontinuity there.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OscillatoryGraph

/-- Positive displacements at which the singular sine vanishes. -/
def zeroStep (k : ℕ) : ℝ := (((k : ℝ) + 1) * Real.pi)⁻¹

/-- The displacements are strictly positive. -/
theorem zeroStep_pos (k : ℕ) : 0 < zeroStep k := by
  unfold zeroStep
  positivity

/-- The vanishing-sine displacements tend to zero. -/
theorem tendsto_zeroStep : Tendsto zeroStep atTop (𝓝 0) := by
  exact tendsto_inv_atTop_zero.comp
    ((tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds).atTop_mul_const Real.pi_pos)

/-- The singular summand vanishes on the right approach sequence. -/
theorem term_add_zeroStep (n k : ℕ) : term n (rational n + zeroStep k) = 0 := by
  simp only [term, add_sub_cancel_left, zeroStep, inv_inv]
  have h : (k : ℝ) + 1 = (k + 1 : ℕ) := by norm_cast
  rw [h, Real.sin_nat_mul_pi, mul_zero]

/-- The singular summand also vanishes on the left approach sequence. -/
theorem term_sub_zeroStep (n k : ℕ) : term n (rational n - zeroStep k) = 0 := by
  have he : rational n - zeroStep k - rational n = -zeroStep k := by ring
  rw [term, he, inv_neg, Real.sin_neg]
  simp only [zeroStep, inv_inv]
  have h : (k : ℝ) + 1 = (k + 1 : ℕ) := by norm_cast
  rw [h, Real.sin_nat_mul_pi, neg_zero, mul_zero]

/-- The graph approaches the selected value at a pole from the right. -/
theorem tendsto_oscillation_add_zeroStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n + zeroStep k)) atTop
      (𝓝 (oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n + zeroStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.add tendsto_zeroStep
  have hr := (continuousAt_remainder n).tendsto.comp hx
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_add_zeroStep, zero_add]
    rfl

/-- The graph approaches the selected value at a pole from the left. -/
theorem tendsto_oscillation_sub_zeroStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n - zeroStep k)) atTop
      (𝓝 (oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n - zeroStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.sub tendsto_zeroStep
  have hr := (continuousAt_remainder n).tendsto.comp hx
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_sub_zeroStep, zero_add]
    rfl

/-- Every graph point is approached from the right by other graph points. -/
theorem right_approach (x : ℝ) : ∃ u : ℕ → ℝ,
    (∀ n, x < u n) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x)) := by
  by_cases hx : ∃ n, x = rational n
  · obtain ⟨n, rfl⟩ := hx
    refine ⟨fun k ↦ rational n + zeroStep k, fun k ↦ lt_add_of_pos_right _ (zeroStep_pos k),
      ?_, tendsto_oscillation_add_zeroStep n⟩
    simpa using tendsto_const_nhds.add tendsto_zeroStep
  · have hc := continuousAt_oscillation (not_exists.mp hx)
    have ht : Tendsto (fun k ↦ x + zeroStep k) atTop (𝓝 x) := by
      simpa using tendsto_const_nhds.add tendsto_zeroStep
    exact ⟨fun k ↦ x + zeroStep k, fun k ↦ lt_add_of_pos_right _ (zeroStep_pos k),
      ht, hc.tendsto.comp ht⟩

/-- Every graph point is approached from the left by other graph points. -/
theorem left_approach (x : ℝ) : ∃ u : ℕ → ℝ,
    (∀ n, u n < x) ∧ Tendsto u atTop (𝓝 x) ∧
      Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x)) := by
  by_cases hx : ∃ n, x = rational n
  · obtain ⟨n, rfl⟩ := hx
    refine ⟨fun k ↦ rational n - zeroStep k, fun k ↦ sub_lt_self _ (zeroStep_pos k),
      ?_, tendsto_oscillation_sub_zeroStep n⟩
    simpa using tendsto_const_nhds.sub tendsto_zeroStep
  · have hc := continuousAt_oscillation (not_exists.mp hx)
    have ht : Tendsto (fun k ↦ x - zeroStep k) atTop (𝓝 x) := by
      simpa using tendsto_const_nhds.sub tendsto_zeroStep
    exact ⟨fun k ↦ x - zeroStep k, fun k ↦ sub_lt_self _ (zeroStep_pos k),
      ht, hc.tendsto.comp ht⟩

/-- Positive displacements at which the singular sine takes the value one. -/
def highStep (k : ℕ) : ℝ := (Real.pi / 2 + (k : ℝ) * (2 * Real.pi))⁻¹

/-- The second approach sequence also tends to the pole. -/
theorem tendsto_highStep : Tendsto highStep atTop (𝓝 0) := by
  exact tendsto_inv_atTop_zero.comp
    (tendsto_const_nhds.add_atTop
      (tendsto_natCast_atTop_atTop.atTop_mul_const (by positivity)))

/-- The singular summand equals its positive weight on the second sequence. -/
theorem term_add_highStep (n k : ℕ) :
    term n (rational n + highStep k) = weight n := by
  simp [term, highStep, Real.sin_add_nat_mul_two_pi, Real.sin_pi_div_two]

/-- The second sequence has a different vertical limit. -/
theorem tendsto_oscillation_add_highStep (n : ℕ) :
    Tendsto (fun k ↦ oscillation (rational n + highStep k)) atTop
      (𝓝 (weight n + oscillation (rational n))) := by
  have hx : Tendsto (fun k ↦ rational n + highStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.add tendsto_highStep
  have hr := (tendsto_const_nhds (x := weight n)).add
    ((continuousAt_remainder n).tendsto.comp hx)
  rw [← oscillation_at_pole] at hr
  exact hr.congr fun k ↦ by
    rw [oscillation_eq_term_add_remainder n, term_add_highStep]
    rfl

/-- The sum is discontinuous at every rational pole. -/
theorem not_continuousAt_oscillation_pole (n : ℕ) :
    ¬ContinuousAt oscillation (rational n) := by
  intro h
  have hx : Tendsto (fun k ↦ rational n + highStep k) atTop (𝓝 (rational n)) := by
    simpa using tendsto_const_nhds.add tendsto_highStep
  have he := tendsto_nhds_unique (h.tendsto.comp hx) (tendsto_oscillation_add_highStep n)
  have := weight_pos n
  linarith

end TopologyByExample.OscillatoryGraph

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ParaOrigins
section _Consolidated_002

/-!
# Paracompact powers of spaces with finitely many origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- If a compact parameter space continuously enumerates the fibres over a
paracompact base, the total space is paracompact. -/
theorem paracompact_of_compact_parameter {X Y K : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [TopologicalSpace K] [ParacompactSpace X] [CompactSpace K]
    (p : Y → X) (hp : Continuous p) (f : X × K → Y) (hf : Continuous f)
    (he : ∀ y, ∃ k, f (p y, k) = y) : ParacompactSpace Y := by
  classical
  constructor
  intro ι U ho hc
  have step (x : X) : ∃ F : Finset ι, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
      p ⁻¹' W ⊆ ⋃ i ∈ F, U i := by
    have hcov : {x} ×ˢ (univ : Set K) ⊆ ⋃ i, f ⁻¹' U i := by
      rw [← preimage_iUnion,hc,preimage_univ]; exact subset_univ _
    obtain ⟨F,hF⟩ := (isCompact_singleton.prod isCompact_univ).elim_finite_subcover _
      (fun i ↦ (ho i).preimage hf) hcov
    obtain ⟨A,B,ha,_,hx,hb,hs⟩ := generalized_tube_lemma isCompact_singleton isCompact_univ
      (isOpen_biUnion fun i _ ↦ (ho i).preimage hf) hF
    refine ⟨F,A,ha,hx (mem_singleton _),fun y hy ↦ ?_⟩
    obtain ⟨k,hk⟩ := he y
    obtain ⟨i,hi,hmem⟩ := mem_iUnion₂.mp (hs (show (p y, k) ∈ A ×ˢ B from ⟨hy,hb trivial⟩))
    exact mem_iUnion₂.mpr ⟨i,hi,hk ▸ (show f (p y, k) ∈ U i from hmem)⟩
  choose F W hw hx hs using step
  obtain ⟨V,hvo,hv,hf',hsub⟩ := precise_refinement W hw
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,hx x⟩)
  let G (i : ι) := U i ∩ p ⁻¹' (⋃ x, ⋃ (_ : i ∈ F x), V x)
  refine ⟨ι,G,fun i ↦ (ho i).inter ((isOpen_iUnion fun x ↦
    isOpen_iUnion fun _ ↦ hvo x).preimage hp), ?_, ?_, fun i ↦ ⟨i, inter_subset_left⟩⟩
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨x,hx⟩ := iUnion_eq_univ_iff.mp hv (p y)
    obtain ⟨i,hi,hyi⟩ := mem_iUnion₂.mp (hs x (show y ∈ p ⁻¹' W x from hsub x hx))
    exact mem_iUnion.mpr ⟨i,hyi,mem_iUnion₂.mpr ⟨x,hi,hx⟩⟩
  intro y
  obtain ⟨A,ha,hfin⟩ := hf' (p y)
  refine ⟨p ⁻¹' A,hp.continuousAt.preimage_mem_nhds ha,
    (hfin.biUnion fun x _ ↦ (F x).finite_toSet).subset ?_⟩
  rintro i ⟨z,⟨_,hz⟩,hza⟩
  obtain ⟨x,hi,hv⟩ := mem_iUnion₂.mp hz
  exact mem_iUnion₂.mpr ⟨x,⟨p z,hv,hza⟩,hi⟩

namespace WithOrigins

/-- Splitting a point finitely many times preserves paracompactness of a power. -/
theorem paracompact_power {X : Type*} [TopologicalSpace X] {I J : Type*} [Finite I]
    {p : X} [ParacompactSpace (J → X)] : ParacompactSpace (J → WithOrigins X p I) := by
  let _ : TopologicalSpace I := ⊥
  have : DiscreteTopology I := ⟨rfl⟩
  let P (y : J → WithOrigins X p I) := fun j ↦ proj (y j)
  let g (z : X × I) : WithOrigins X p I := mk z.1 z.2
  have hg : Continuous g := continuous_prod_of_discrete_right.mpr fun i ↦ continuous_chart i
  let f (z : (J → X) × (J → I)) := fun j ↦ g (z.1 j,z.2 j)
  have hp : Continuous P := continuous_pi fun j ↦ continuous_proj.comp (continuous_apply j)
  have hf : Continuous f := continuous_pi fun j ↦ hg.comp
    (((continuous_apply j).comp continuous_fst).prodMk ((continuous_apply j).comp continuous_snd))
  refine paracompact_of_compact_parameter P hp f hf fun y ↦ ?_
  choose x i h using fun j ↦ exists_mk (y j)
  refine ⟨i,funext fun j ↦ ?_⟩
  change mk (proj (y j)) (i j) = y j
  rw [← h j,proj_mk]

end WithOrigins

/-- The countable product of the line with two origins is paracompact. -/
theorem LineWithOrigins.paracompact_countable_power : ParacompactSpace (ℕ → LineWithOrigins Bool) :=
  have : ParacompactSpace (ℕ → ℝ) := paracompactSpace_of_pseudoMetrizableSpace
  WithOrigins.paracompact_power

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PortAdjunction
section _Consolidated_003

/-!
# An adjunction over a closed discrete set

A family of copies of a space is attached to a common space along specified
maps of its ports. The topology is final for the copies and the common space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample

/-- Attach copies of `Y`, indexed by `B`, to `Z` along the specified maps on `P`. -/
inductive PortAdjunction (B Z : Type*) {Y : Type*} (P : Set Y) (attach : B → P → Z)
  /-- A point of the common space. -/
  | spine (z : Z)
  /-- A point outside the ports in one copy. -/
  | bulk (b : B) (y : ↥Pᶜ)

namespace PortAdjunction

variable {B Z Y : Type*} {P : Set Y} {attach : B → P → Z}

local notation "W" => PortAdjunction B Z P attach

/-- The map from one of the copies into the adjunction. -/
def copy (b : B) (y : Y) : W := by
  classical
  exact if h : y ∈ P then spine (attach b ⟨y, h⟩) else bulk b ⟨y, h⟩

@[simp] theorem copy_port (b : B) (p : P) :
    copy (attach := attach) b p.val = spine (attach b p) := by simp [copy, p.property]

@[simp] theorem copy_nonport (b : B) (y : ↥Pᶜ) :
    copy (attach := attach) b y.val = bulk b y := by simp [copy, show y.val ∉ P from y.property]

variable [TopologicalSpace Z] [TopologicalSpace Y]

instance : TopologicalSpace W where
  IsOpen s := IsOpen (spine ⁻¹' s) ∧ ∀ b, IsOpen (copy b ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ hs ht := ⟨hs.1.inter ht.1, fun b ↦ (hs.2 b).inter (ht.2 b)⟩
  isOpen_sUnion S hS := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · intro b
      rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).2 b

/-- Openness can be tested on the common space and on each copy. -/
theorem isOpen_iff {s : Set W} :
    IsOpen s ↔ IsOpen (spine ⁻¹' s) ∧ ∀ b, IsOpen (copy b ⁻¹' s) := Iff.rfl

/-- Closedness can be tested on the same pieces. -/
theorem isClosed_iff {s : Set W} :
    IsClosed s ↔ IsClosed (spine ⁻¹' s) ∧ ∀ b, IsClosed (copy b ⁻¹' s) := by
  simp only [← isOpen_compl_iff, ← preimage_compl]
  rfl

/-- Inclusion of the common space is continuous. -/
@[fun_prop] theorem continuous_spine : Continuous (spine : Z → W) :=
  continuous_def.mpr fun _ hs ↦ hs.1

/-- Inclusion of each copy is continuous. -/
@[fun_prop] theorem continuous_copy (b : B) : Continuous (copy (attach := attach) b) :=
  continuous_def.mpr fun _ hs ↦ hs.2 b

/-- The universal property of the final topology. -/
theorem continuous_iff {T : Type*} [TopologicalSpace T] {f : W → T} :
    Continuous f ↔ Continuous (f ∘ spine) ∧ ∀ b, Continuous (f ∘ copy b) where
  mp h := ⟨h.comp continuous_spine, fun b ↦ h.comp (continuous_copy b)⟩
  mpr h := continuous_def.mpr fun _ hs ↦
    ⟨hs.preimage h.1, fun b ↦ hs.preimage (h.2 b)⟩

/-- The common space embeds as a closed subspace whenever every set of ports is closed. -/
theorem isClosedEmbedding_spine (hP : ∀ s ⊆ P, IsClosed s) :
    IsClosedEmbedding (spine : Z → W) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_spine
  · exact fun _ _ h ↦ spine.inj h
  · intro s hs
    apply isClosed_iff.mpr
    constructor
    · simpa only [preimage_image_eq _ (fun _ _ h ↦ spine.inj h)] using hs
    · intro b
      apply hP
      intro y hy
      by_contra hn
      obtain ⟨z, _, hz⟩ := hy
      rw [copy_nonport b (⟨y, hn⟩ : ↥Pᶜ)] at hz
      cases hz

/-- The nonport points in one copy form an open set. -/
theorem isOpen_range_bulk (hP : IsClosed P) (b : B) :
    IsOpen (range (bulk (attach := attach) b)) := by
  classical
  apply isOpen_iff.mpr
  constructor
  · convert isOpen_empty (X := Z) using 1
    ext z
    simp
  · intro d
    by_cases h : d = b
    · subst d
      convert hP.isOpen_compl using 1
      ext y
      by_cases hy : y ∈ P <;> simp [copy, hy]
    · convert isOpen_empty (X := Y) using 1
      ext y
      by_cases hy : y ∈ P <;> simp [copy, hy, Ne.symm h]

/-- Attaching along a closed discrete subset preserves the closedness of singletons. -/
theorem t1Space [T1Space Z] [T1Space Y] (hP : ∀ s ⊆ P, IsClosed s) : T1Space W where
  t1 x := by
    classical
    cases x with
    | spine z =>
      simpa only [image_singleton] using
        (isClosedEmbedding_spine (attach := attach) hP).isClosedMap {z} isClosed_singleton
    | bulk b y =>
      apply isClosed_iff.mpr
      constructor
      · convert isClosed_empty (X := Z) using 1
        ext z
        simp
      · intro d
        by_cases he : d = b
        · subst d
          convert isClosed_singleton (x := y.val) using 1
          ext t
          by_cases ht : t ∈ P
          · have hn : t ≠ y.val := fun h ↦ y.property (h ▸ ht)
            simp [copy, ht, hn]
          · simp [copy, ht, Subtype.ext_iff]
        · convert isClosed_empty (X := Y) using 1
          ext t
          by_cases ht : t ∈ P <;> simp [copy, ht, he]

end PortAdjunction

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PowerLowerBound
section _Consolidated_004

/-!
# Lower bound on countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

/-- A countable power has size less than the continuum exactly for subsingletons. -/
theorem cardinalityLessThanContinuum_pi_nat_iff {X : Type*} :
    #(ℕ → X) < 𝔠 ↔ Subsingleton X := by
  constructor
  · intro h
    contrapose! h
    rw [mk_arrow, mk_nat, lift_aleph0, lift_uzero, ← two_power_aleph0]
    exact power_le_power_right (two_le_iff.mpr
      (nontrivial_iff.mp h))
  · intro h
    exact mk_le_aleph0.trans_lt aleph0_lt_continuum

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PowerWeight
section _Consolidated_005

/-!
# Weight of powers

A power of a Hausdorff space with two points has weight at least the size of the index set: with
`b`, `a` separated by disjoint open sets `U ∋ a`, and `xⁱ` the point equal to `b` except for `a` at
coordinate `i`, a basic set containing `xⁱ` inside `{z | zᵢ ∈ U}` determines `i`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.PowerWeight

universe u

variable {I Y : Type u} [TopologicalSpace Y]

/-- A power of a Hausdorff space with two points has weight at least the size of the index. -/
theorem mk_le_of_isTopologicalBasis [T2Space Y] {a b : Y} (hab : a ≠ b)
    {B : Set (Set (I → Y))} (hB : IsTopologicalBasis B) : #I ≤ #B := by
  classical
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
  have hx : ∀ i, ∃ s ∈ B, update (fun _ => b) i a ∈ s ∧ s ⊆ (fun z : I → Y => z i) ⁻¹' U :=
    fun i => hB.exists_subset_of_mem_open (by simpa using haU)
      (hU.preimage (continuous_apply i))
  choose s hsB hxs hsU using hx
  refine Cardinal.mk_le_of_injective (f := fun i => (⟨s i, hsB i⟩ : B)) fun i j hij => ?_
  by_contra hne
  have hs : s i = s j := congrArg Subtype.val hij
  have h := hsU i (hs ▸ hxs j)
  simp only [mem_preimage, update_of_ne hne] at h
  exact hUV.le_bot ⟨h, hbV⟩

end TopologyByExample.PowerWeight

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PrueferPart01
section _Consolidated_006

/-!
# Prüfer attachment and corridor theorems (part 1)

Consolidated module combining the following components:
- `PrueferAttachment`: An explicit planar attachment along a slit
- `PrueferAttachmentCharts`: Plane charts for the slit attachment
- `PrueferAttachmentEnvelope`: Compact fibre envelopes with clopen origin traces
- `PrueferAttachmentFamilies`: Locally finite families of controlled fibre envelopes
- `PrueferAttachmentLadder`: A planar target for compact fibre tails
- `PrueferAttachmentRelative`: A localized relative slit homeomorphism
- `PrueferAttachmentRelativeControl`: Support and boundary control for the relative slit map
- `PrueferAttachmentCompactTail`: Compact origin tails after attachment
- `PrueferAttachmentRay`: The new ray and its retained insertion chart

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## An explicit planar attachment along a slit -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- The new fibre, with its usual interval topology. -/
abbrev Fibre := Ico (0 : ℝ) 1

/-- The origin of the new fibre. -/
def fibreZero : Fibre := ⟨0, by simp⟩

/-- The half-open unit interval parametrizes the nonnegative half-line. -/
def fibreHalfLine : Fibre ≃ₜ Ici (0 : ℝ) where
  toFun t := ⟨t / (1 - t), div_nonneg t.property.1 (sub_pos.mpr t.property.2).le⟩
  invFun u := ⟨u / (1 + u), by
    have hu : 0 < 1 + (u : ℝ) := by linarith [show (0 : ℝ) ≤ u from u.property]
    exact ⟨div_nonneg u.property hu.le, (div_lt_one hu).mpr (by linarith)⟩⟩
  left_inv t := by
    apply Subtype.ext
    dsimp
    have ht : 1 - (t : ℝ) ≠ 0 := ne_of_gt (sub_pos.mpr t.property.2)
    field_simp [ht]
    ring
  right_inv u := by
    apply Subtype.ext
    dsimp
    have hu : 1 + (u : ℝ) ≠ 0 := by
      linarith [show (0 : ℝ) ≤ u from u.property]
    field_simp [hu]
    ring
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact continuous_subtypeVal.div (continuous_const.sub continuous_subtypeVal)
      (fun t ↦ ne_of_gt (sub_pos.mpr t.property.2))
  continuous_invFun := by
    apply Continuous.subtype_mk
    exact continuous_subtypeVal.div (continuous_const.add continuous_subtypeVal)
      (fun u ↦ ne_of_gt (by linarith [show (0 : ℝ) ≤ u from u.property]))

/-- The nonnegative half-line parametrizes the complement of the slit plane. -/
def halfLineSlitComplement : Ici (0 : ℝ) ≃ₜ (Complex.slitPlaneᶜ : Set ℂ) where
  toFun u := ⟨-((u : ℝ) : ℂ), by
    simp only [mem_compl_iff, Complex.mem_slitPlane_iff, Complex.neg_re,
      Complex.ofReal_re, Complex.neg_im, Complex.ofReal_im, neg_zero, ne_eq,
      not_true_eq_false, or_false, not_lt]
    exact neg_nonpos.mpr u.property⟩
  invFun z := ⟨-z.val.re, by
    have hz := z.property
    simp only [mem_compl_iff, Complex.mem_slitPlane_iff, not_or, not_lt, ne_eq,
      not_not] at hz
    exact neg_nonneg.mpr hz.1⟩
  left_inv u := by ext; simp
  right_inv z := by
    apply Subtype.ext
    apply Complex.ext
    · simp
    · have hz := z.property
      simp only [mem_compl_iff, Complex.mem_slitPlane_iff, not_or, not_lt, ne_eq,
        not_not] at hz
      simpa using hz.2.symm
  continuous_toFun := by fun_prop
  continuous_invFun := continuous_induced_rng.mpr
    (Complex.continuous_re.comp continuous_subtypeVal).neg

/-- The explicit parametrization of the deleted real ray. -/
def fibreSlitComplement : Fibre ≃ₜ (Complex.slitPlaneᶜ : Set ℂ) :=
  fibreHalfLine.trans halfLineSlitComplement

@[simp] theorem fibreSlitComplement_zero :
    (fibreSlitComplement fibreZero : ℂ) = 0 := by
  simp [fibreSlitComplement, fibreHalfLine, halfLineSlitComplement, fibreZero]

variable {X : Type*} [TopologicalSpace X]

/-- The carrier of one attachment. Its topology depends on the old-plane chart. -/
def Attached (_e : X ≃ₜ Complex.slitPlane) := X ⊕ Fibre

/-- The explicit bijection from the attachment carrier to the complex plane. -/
def coordinateEquiv (e : X ≃ₜ Complex.slitPlane) : Attached e ≃ ℂ := by
  classical
  exact (e.toEquiv.sumCongr fibreSlitComplement.toEquiv).trans
    (Equiv.Set.sumCompl Complex.slitPlane)

instance (e : X ≃ₜ Complex.slitPlane) : TopologicalSpace (Attached e) :=
  TopologicalSpace.induced (coordinateEquiv e) inferInstance

/-- The old stage inclusion. -/
def old (e : X ≃ₜ Complex.slitPlane) (x : X) : Attached e := Sum.inl x

/-- The newly attached fibre inclusion. -/
def fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) : Attached e := Sum.inr t

/-- The new fibre's origin. -/
def origin (e : X ≃ₜ Complex.slitPlane) : Attached e := fibre e fibreZero

/-- The attachment is a plane by the defining coordinate bijection. -/
def coordinate (e : X ≃ₜ Complex.slitPlane) : Attached e ≃ₜ ℂ :=
  (coordinateEquiv e).toHomeomorphOfIsInducing (.induced _)

@[simp] theorem coordinate_old (e : X ≃ₜ Complex.slitPlane) (x : X) :
    coordinate e (old e x) = (e x : ℂ) := rfl

@[simp] theorem coordinate_fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    coordinate e (fibre e t) = (fibreSlitComplement t : ℂ) := rfl

@[simp] theorem coordinate_origin (e : X ≃ₜ Complex.slitPlane) :
    coordinate e (origin e) = 0 := by
  simpa only [origin, coordinate_fibre] using fibreSlitComplement_zero

/-- The given old topology is preserved by an open embedding. -/
theorem isOpenEmbedding_old (e : X ≃ₜ Complex.slitPlane) : IsOpenEmbedding (old e) := by
  apply (coordinate e).isOpenEmbedding.of_comp
  exact Complex.isOpen_slitPlane.isOpenEmbedding_subtypeVal.comp e.isOpenEmbedding

/-- The new fibre is a closed embedded half-open interval. -/
theorem isClosedEmbedding_fibre (e : X ≃ₜ Complex.slitPlane) :
    IsClosedEmbedding (fibre e) := by
  apply IsClosedEmbedding.of_comp (hg := (coordinate e).isEmbedding)
  exact Complex.isOpen_slitPlane.isClosed_compl.isClosedEmbedding_subtypeVal.comp
    fibreSlitComplement.isClosedEmbedding

/-- Deleting the nonpositive real ray leaves a dense complex domain. -/
theorem dense_slitPlane : Dense Complex.slitPlane := by
  rw [Metric.dense_iff]
  intro z ε hε
  by_cases hz : z ∈ Complex.slitPlane
  · exact ⟨z, Metric.mem_ball_self hε, hz⟩
  · have him : z.im = 0 := by
      by_contra him
      exact hz (Or.inr him)
    let w := z + ((ε / 2 : ℝ) : ℂ) * Complex.I
    refine ⟨w, ?_, Or.inr ?_⟩
    · rw [Metric.mem_ball, dist_eq_norm]
      simp only [w, add_sub_cancel_left, norm_mul, Complex.norm_real, Real.norm_eq_abs,
        Complex.norm_I, mul_one, abs_of_pos (half_pos hε)]
      exact half_lt_self hε
    · simpa [w, him] using (ne_of_gt (half_pos hε))

/-- The old stage is dense in the completed attachment. -/
theorem denseRange_old (e : X ≃ₜ Complex.slitPlane) : DenseRange (old e) := by
  have hsub : DenseRange (Subtype.val : Complex.slitPlane → ℂ) := by
    simpa only [DenseRange, Subtype.range_coe] using dense_slitPlane
  have hchart := hsub.comp e.surjective.denseRange continuous_subtypeVal
  have hwhole := (coordinate e).symm.surjective.denseRange.comp hchart
    (coordinate e).symm.continuous
  convert hwhole using 1
  funext x
  apply (coordinate e).injective
  simp

/-- The closed coordinate disk of radius `r` at the new origin. -/
def originDisk (e : X ≃ₜ Complex.slitPlane) (r : ℝ) : Set (Attached e) :=
  coordinate e ⁻¹' Metric.closedBall 0 r

/-- Coordinate disks are compact. -/
theorem isCompact_originDisk (e : X ≃ₜ Complex.slitPlane) (r : ℝ) :
    IsCompact (originDisk e r) :=
  (coordinate e).isCompact_preimage.mpr (isCompact_closedBall (0 : ℂ) r)

/-- Every positive-radius coordinate disk is a neighborhood of the new origin. -/
theorem originDisk_mem_nhds (e : X ≃ₜ Complex.slitPlane) {r : ℝ} (hr : 0 < r) :
    originDisk e r ∈ 𝓝 (origin e) := by
  exact (coordinate e).continuous.continuousAt.preimage_mem_nhds
    (by simpa using Metric.closedBall_mem_nhds (0 : ℂ) hr)

/-- The old part of an origin disk is exactly its prescribed coordinate trace. -/
theorem old_preimage_originDisk (e : X ≃ₜ Complex.slitPlane) (r : ℝ) :
    old e ⁻¹' originDisk e r = {x | ‖(e x : ℂ)‖ ≤ r} := by
  ext x
  simp [originDisk, Metric.mem_closedBall, dist_zero_right]

/-- The positive real radius in the old chart approaches the new fibre's origin. -/
def incoming (e : X ≃ₜ Complex.slitPlane) (r : ℝ) : Attached e :=
  (coordinate e).symm (r : ℂ)

@[simp] theorem incoming_zero (e : X ≃ₜ Complex.slitPlane) :
    incoming e 0 = origin e := by
  apply (coordinate e).injective
  simp [incoming]

/-- The incoming radius, including its new endpoint, is continuous. -/
theorem continuous_incoming (e : X ≃ₜ Complex.slitPlane) : Continuous (incoming e) :=
  (coordinate e).symm.continuous.comp Complex.continuous_ofReal

/-- Positive parameters of the incoming radius belong to the old stage. -/
theorem incoming_pos (e : X ≃ₜ Complex.slitPlane) {r : ℝ} (hr : 0 < r) :
    incoming e r = old e (e.symm ⟨(r : ℂ), Or.inl hr⟩) := by
  apply (coordinate e).injective
  simp [incoming]

/-- The old incoming arc converges to the new origin. -/
theorem tendsto_incoming_zero (e : X ≃ₜ Complex.slitPlane) :
    Tendsto (incoming e) (𝓝[>] 0) (𝓝 (origin e)) := by
  simpa only [incoming_zero] using
    (continuous_incoming e).continuousAt (x := 0) |>.mono_left
      (nhdsWithin_le_nhds (s := Ioi (0 : ℝ)))

end TopologyByExample.PrueferAttachment
end

/-! ## Plane charts for the slit attachment -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- Doubling identifies the tangent interval with the logarithm interval. -/
def doubleAngle : Ioo (-(Real.pi / 2)) (Real.pi / 2) ≃o Ioo (-Real.pi) Real.pi where
  toFun x := ⟨2 * x, by constructor <;> linarith [x.property.1, x.property.2]⟩
  invFun x := ⟨x / 2, by constructor <;> linarith [x.property.1, x.property.2]⟩
  left_inv x := by ext; dsimp; ring
  right_inv x := by ext; dsimp; ring
  map_rel_iff' := by intro x y; change 2 * (x : ℝ) ≤ 2 * (y : ℝ) ↔ x ≤ y; simp

/-- A real coordinate for the imaginary part of the logarithm strip. -/
def angle : ℝ ≃ₜ Ioo (-Real.pi) Real.pi :=
  Real.tanOrderIso.symm.toHomeomorph.trans doubleAngle.toHomeomorph

/-- Cartesian coordinates identify the real plane with the logarithm strip. -/
def planeLogStrip : (ℝ × ℝ) ≃ₜ {z : ℂ | z.im ∈ Ioo (-Real.pi) Real.pi} where
  toFun p := ⟨⟨p.1, angle p.2⟩, (angle p.2).property⟩
  invFun z := (z.val.re, angle.symm ⟨z.val.im, z.property⟩)
  left_inv p := by simp
  right_inv z := by
    apply Subtype.ext
    apply Complex.ext
    · rfl
    · exact congrArg Subtype.val (angle.apply_symm_apply ⟨z.val.im, z.property⟩)
  continuous_toFun := by
    apply Continuous.subtype_mk
    exact Complex.equivRealProdCLM.symm.continuous.comp
      (continuous_fst.prodMk (angle.continuous.comp continuous_snd).subtypeVal)
  continuous_invFun := by
    exact (Complex.continuous_re.comp continuous_subtypeVal).prodMk
      (angle.symm.continuous.comp
        ((Complex.continuous_im.comp continuous_subtypeVal).subtype_mk _))

/-- The explicit exponential chart from the real plane onto the slit plane. -/
def planeSlit : (ℝ × ℝ) ≃ₜ Complex.slitPlane :=
  planeLogStrip.trans Complex.expOpenPartialHomeomorph.toHomeomorphSourceTarget

variable {X : Type*} [TopologicalSpace X]

/-- Every old-plane chart supplies an actual attachment chart. -/
def ofPlane (e : X ≃ₜ ℝ × ℝ) : X ≃ₜ Complex.slitPlane := e.trans planeSlit

/-- The completed attachment in real Cartesian coordinates. -/
def planeCoordinate (e : X ≃ₜ Complex.slitPlane) : Attached e ≃ₜ ℝ × ℝ :=
  (coordinate e).trans Complex.equivRealProdCLM.toHomeomorph

/-- The fibre half-line parametrization also preserves the order. -/
def fibreHalfLineOrder : Fibre ≃o Ici (0 : ℝ) where
  toEquiv := fibreHalfLine.toEquiv
  map_rel_iff' := by
    intro s t
    change (s : ℝ) / (1 - s) ≤ (t : ℝ) / (1 - t) ↔ s ≤ t
    rw [div_le_div_iff₀ (sub_pos.mpr s.property.2) (sub_pos.mpr t.property.2)]
    change _ ↔ (s : ℝ) ≤ t
    constructor <;> intro h <;> nlinarith

/-- Closed rectangular coordinate neighborhoods around an initial fibre segment. -/
def fibreTube (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (ε : ℝ) : Set (Attached e) :=
  planeCoordinate e ⁻¹'
    (Icc (-(fibreHalfLine t : ℝ) - ε) ε ×ˢ Icc (-ε) ε)

/-- The coordinate tube is compact, including at its two end caps. -/
theorem isCompact_fibreTube (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (ε : ℝ) :
    IsCompact (fibreTube e t ε) := by
  exact (planeCoordinate e).isCompact_preimage.mpr (isCompact_Icc.prod isCompact_Icc)

@[simp] theorem planeCoordinate_fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    planeCoordinate e (fibre e t) = (-(fibreHalfLine t : ℝ), 0) := by
  simp [planeCoordinate, fibreSlitComplement, halfLineSlitComplement]

/-- Every compact initial segment of the new fibre has an explicit compact tube. -/
theorem fibre_initial_subset_interior_tube (e : X ≃ₜ Complex.slitPlane)
    (t : Fibre) {ε : ℝ} (hε : 0 < ε) :
    fibre e '' Iic t ⊆ interior (fibreTube e t ε) := by
  rintro _ ⟨s, hs, rfl⟩
  have hst : (fibreHalfLine s : ℝ) ≤ fibreHalfLine t := by
    change (s : ℝ) / (1 - s) ≤ (t : ℝ) / (1 - t)
    rw [div_le_div_iff₀ (sub_pos.mpr s.property.2) (sub_pos.mpr t.property.2)]
    nlinarith [show (s : ℝ) ≤ t from hs]
  have hnonneg : (0 : ℝ) ≤ fibreHalfLine s := (fibreHalfLine s).property
  apply mem_interior_iff_mem_nhds.mpr
  apply (planeCoordinate e).continuous.continuousAt.preimage_mem_nhds
  rw [planeCoordinate_fibre]
  exact prod_mem_nhds
    (Icc_mem_nhds (by linarith) (by linarith)) (Icc_mem_nhds (by linarith) hε)

/-- A compact fibre head is a horizontal segment in the defining chart. -/
theorem image_initial_fibre (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    planeCoordinate e '' (fibre e '' Iic t) =
      Icc (-(fibreHalfLine t : ℝ)) 0 ×ˢ ({0} : Set ℝ) := by
  ext p
  constructor
  · rintro ⟨_, ⟨s, hs, rfl⟩, rfl⟩
    simp only [planeCoordinate_fibre, mem_prod, mem_Icc, mem_singleton_iff, and_true]
    exact ⟨neg_le_neg (fibreHalfLineOrder.monotone hs),
      neg_nonpos.mpr (fibreHalfLine s).property⟩
  · rintro ⟨⟨hp, hp'⟩, hzero⟩
    let u : Ici (0 : ℝ) := ⟨-p.1, neg_nonneg.mpr hp'⟩
    let s := fibreHalfLine.symm u
    have hsu : fibreHalfLine s = u := fibreHalfLine.apply_symm_apply u
    have hst : s ≤ t := fibreHalfLineOrder.le_iff_le.mp (by
      change (fibreHalfLine s : ℝ) ≤ fibreHalfLine t
      rw [hsu]
      dsimp [u]
      linarith)
    refine ⟨fibre e s, ⟨s, hst, rfl⟩, ?_⟩
    rw [planeCoordinate_fibre, hsu]
    apply Prod.ext
    · simp [u]
    · exact hzero.symm

/-- A rectangle of thickness `ε` around a horizontal segment lies in its metric thickening. -/
theorem rectangle_subset_cthickening {a ε : ℝ} (ha : a ≤ 0) (hε : 0 ≤ ε) :
    Icc (a - ε) ε ×ˢ Icc (-ε) ε ⊆
      Metric.cthickening ε (Icc a 0 ×ˢ ({0} : Set ℝ)) := by
  rintro p ⟨hp, hy⟩
  let q : ℝ × ℝ := (max a (min 0 p.1), 0)
  have hq : q ∈ Icc a 0 ×ˢ ({0} : Set ℝ) := by
    exact ⟨⟨le_max_left _ _, max_le ha (min_le_left _ _)⟩, rfl⟩
  apply Metric.mem_cthickening_of_dist_le p q ε _ hq
  rw [Prod.dist_eq, max_le_iff, Real.dist_eq, Real.dist_eq]
  constructor
  · dsimp [q]
    rw [abs_le]
    rcases le_total p.1 a with hpa | hap
    · rw [min_eq_right (hpa.trans ha), max_eq_left hpa]
      constructor <;> linarith [hp.1, hp.2]
    · rcases le_total p.1 0 with hp0 | h0p
      · rw [min_eq_right hp0, max_eq_right hap]
        simp [hε]
      · rw [min_eq_left h0p, max_eq_right ha]
        constructor <;> linarith [hp.1, hp.2]
  · simpa only [q, sub_zero, abs_le, mem_Icc] using hy

/-- The explicit tubes can be chosen inside every open neighborhood of a compact fibre head. -/
theorem exists_fibreTube_subset (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {U : Set (Attached e)} (hU : IsOpen U) (ht : fibre e '' Iic t ⊆ U) :
    ∃ ε : ℝ, 0 < ε ∧ fibreTube e t ε ⊆ U := by
  have hseg : Icc (-(fibreHalfLine t : ℝ)) 0 ×ˢ ({0} : Set ℝ) ⊆
      planeCoordinate e '' U := by
    rw [← image_initial_fibre e t]
    exact image_mono ht
  have hcompact : IsCompact (Icc (-(fibreHalfLine t : ℝ)) 0 ×ˢ ({0} : Set ℝ)) :=
    isCompact_Icc.prod isCompact_singleton
  obtain ⟨ε, hε, hsub⟩ := hcompact.exists_cthickening_subset_open
    ((planeCoordinate e).isOpenMap U hU) hseg
  refine ⟨ε, hε, fun p hp ↦ ?_⟩
  have hmem := hsub (rectangle_subset_cthickening
    (neg_nonpos.mpr (fibreHalfLine t).property) hε.le hp)
  exact (planeCoordinate e).injective.mem_set_image.mp hmem

end TopologyByExample.PrueferAttachment
end

/-! ## Compact fibre envelopes with clopen origin traces -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {X : Type*} [TopologicalSpace X]

/-- The rectangular distance to a compact initial fibre segment in its insertion chart. -/
def fibreGauge (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (p : Attached e) : ℝ :=
  max (max (-(fibreHalfLine t : ℝ) - (planeCoordinate e p).1)
    (planeCoordinate e p).1) |(planeCoordinate e p).2|

/-- The rectangular gauge is continuous. -/
theorem continuous_fibreGauge (e : X ≃ₜ Complex.slitPlane) (t : Fibre) :
    Continuous (fibreGauge e t) := by unfold fibreGauge; fun_prop

/-- Its closed sublevel sets are precisely the explicit fibre tubes. -/
theorem fibreTube_eq_sublevel (e : X ≃ₜ Complex.slitPlane) (t : Fibre) (ε : ℝ) :
    fibreTube e t ε = {p | fibreGauge e t p ≤ ε} := by
  ext p
  simp only [fibreTube, mem_preimage, mem_prod, mem_Icc, mem_ofPred_eq, fibreGauge,
    max_le_iff, abs_le]
  constructor
  · rintro ⟨⟨h₁, h₂⟩, h₃⟩
    exact ⟨⟨by linarith, h₂⟩, h₃⟩
  · rintro ⟨⟨h₁, h₂⟩, h₃⟩
    exact ⟨⟨by linarith, h₂⟩, h₃⟩

/-- Tube widths increase their enclosed sets. -/
theorem fibreTube_mono (e : X ≃ₜ Complex.slitPlane) (t : Fibre) {ε δ : ℝ}
    (hεδ : ε ≤ δ) : fibreTube e t ε ⊆ fibreTube e t δ := by
  simp only [fibreTube_eq_sublevel]
  exact fun _ hp ↦ hp.trans hεδ

/-- A strict increase in width places the whole smaller tube in the larger tube's interior. -/
theorem fibreTube_subset_interior (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {ε δ : ℝ} (hεδ : ε < δ) : fibreTube e t ε ⊆ interior (fibreTube e t δ) := by
  intro p hp
  have hlt : fibreGauge e t p < δ := by
    rw [fibreTube_eq_sublevel] at hp
    exact hp.trans_lt hεδ
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_of_superset
    ((isOpen_lt (continuous_fibreGauge e t) continuous_const).mem_nhds hlt)
  intro q hq
  rw [fibreTube_eq_sublevel]
  exact le_of_lt (show fibreGauge e t q < δ from hq)

/-- A countable family of forbidden widths cannot exhaust any nonempty real interval. -/
theorem exists_width_avoiding_interval {B : Set ℝ} (hB : B.Countable)
    {a b : ℝ} (hab : a < b) : ∃ ε ∈ Ioo a b, ε ∉ B := by
  have hnot : ¬Ioo a b ⊆ B := by
    intro h
    exact (Cardinal.Real.Ioo_countable_iff.mp (hB.mono h)).not_gt hab
  simpa only [not_subset] using hnot

/-- There is an arbitrarily small positive width avoiding a countable forbidden set. -/
theorem exists_width_avoiding {B : Set ℝ} (hB : B.Countable) {δ : ℝ} (hδ : 0 < δ) :
    ∃ ε ∈ Ioo (0 : ℝ) δ, ε ∉ B := exists_width_avoiding_interval hB hδ

/-- On the right-cap sector, the tube gauge is exactly the horizontal coordinate.
An open strip patch here therefore supplies gates for a whole interval of tube widths. -/
theorem fibreGauge_right_cap (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    (p : ℝ × ℝ) (hp : 0 ≤ p.1) (hpy : |p.2| ≤ p.1) :
    fibreGauge e t ((planeCoordinate e).symm p) = p.1 := by
  have hu : (0 : ℝ) ≤ fibreHalfLine t := (fibreHalfLine t).property
  simp only [fibreGauge, Homeomorph.apply_symm_apply]
  have hinner : max (-(fibreHalfLine t : ℝ) - p.1) p.1 = p.1 :=
    max_eq_right (by linarith)
  rw [hinner, max_eq_left hpy]

variable {Y : Type*} {A : Type*} [TopologicalSpace Y] [T2Space Y] [TopologicalSpace A] [Countable A]

omit [T2Space Y] in
/-- The image of an insertion-chart tube remains a compact neighborhood of its head. -/
theorem transported_fibreTube (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j) {ε : ℝ} (hε : 0 < ε) :
    IsCompact (j '' fibreTube e t ε) ∧
      (j ∘ fibre e) '' Iic t ⊆ interior (j '' fibreTube e t ε) := by
  refine ⟨(isCompact_fibreTube e t ε).image hj.continuous, ?_⟩
  rw [image_comp]
  exact (image_mono (fibre_initial_subset_interior_tube e t hε)).trans
    (hj.isOpenMap.image_interior_subset _)

/-- An old fibre head has arbitrarily small tame compact envelopes whose origin traces are
compact and clopen. The proof uses its retained insertion chart, not ambient straightening. -/
theorem exists_originEnvelope (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o)
    {U : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U) :
    ∃ ε : ℝ, 0 < ε ∧ j '' fibreTube e t ε ⊆ U ∧
      IsClopen (o ⁻¹' (j '' fibreTube e t ε)) ∧
      IsCompact (o ⁻¹' (j '' fibreTube e t ε)) := by
  have hpre : fibre e '' Iic t ⊆ j ⁻¹' U := by
    rintro _ ⟨s, hs, rfl⟩
    exact hhead ⟨s, hs, rfl⟩
  obtain ⟨δ, hδ, hδU⟩ := exists_fibreTube_subset e t (hU.preimage hj.continuous) hpre
  let B := fibreGauge e t '' (j ⁻¹' range o)
  have hB : B.Countable := ((countable_range o).preimage hj.injective).image _
  obtain ⟨ε, hε, hεB⟩ := exists_width_avoiding hB hδ
  have hcompact : IsCompact (j '' fibreTube e t ε) :=
    (isCompact_fibreTube e t ε).image hj.continuous
  have hsub : j '' fibreTube e t ε ⊆ U := by
    rintro _ ⟨p, hp, rfl⟩
    apply hδU
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans hε.2.le
  have htrace : o ⁻¹' (j '' fibreTube e t ε) =
      o ⁻¹' (j '' {p | fibreGauge e t p < ε}) := by
    ext a
    constructor
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      have hle : fibreGauge e t p ≤ ε := by rwa [fibreTube_eq_sublevel] at hp
      apply hle.lt_of_ne
      intro heq
      apply hεB
      exact ⟨p, ⟨a, hpa.symm⟩, heq⟩
    · rintro ⟨p, hp, hpa⟩
      refine ⟨p, ?_, hpa⟩
      rw [fibreTube_eq_sublevel]
      exact le_of_lt (show fibreGauge e t p < ε from hp)
  refine ⟨ε, hε.1, hsub, ⟨hcompact.isClosed.preimage ho.continuous, ?_⟩,
    ho.isCompact_preimage hcompact⟩
  rw [htrace]
  exact (hj.isOpenMap _ (isOpen_lt (continuous_fibreGauge e t) continuous_const)).preimage
    ho.continuous

/-- The envelope trace can refine any prescribed open origin neighborhood when the compact
head meets the origin subspace only at its own endpoint. -/
theorem exists_originEnvelope_refining (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o) (a : A)
    (hzero : o a = j (fibre e fibreZero))
    (hunique : ∀ s ∈ Iic t, ∀ b, j (fibre e s) = o b → b = a)
    {C : Set A} (hC : IsOpen C) (haC : a ∈ C)
    {U : Set Y} (hU : IsOpen U) (hhead : (j ∘ fibre e) '' Iic t ⊆ U) :
    ∃ ε : ℝ, 0 < ε ∧ j '' fibreTube e t ε ⊆ U ∧
      a ∈ o ⁻¹' (j '' fibreTube e t ε) ∧
      o ⁻¹' (j '' fibreTube e t ε) ⊆ C ∧
      IsClopen (o ⁻¹' (j '' fibreTube e t ε)) ∧
      IsCompact (o ⁻¹' (j '' fibreTube e t ε)) := by
  let W := U ∩ (o '' Cᶜ)ᶜ
  have hW : IsOpen W := hU.inter (ho.isClosedMap _ hC.isClosed_compl).isOpen_compl
  have hheadW : (j ∘ fibre e) '' Iic t ⊆ W := by
    rintro _ ⟨s, hs, rfl⟩
    refine ⟨hhead ⟨s, hs, rfl⟩, ?_⟩
    rintro ⟨b, hb, hbs⟩
    exact hb ((hunique s hs b hbs.symm) ▸ haC)
  obtain ⟨ε, hε, hsub, hclopen, hcompact⟩ :=
    exists_originEnvelope e t hj ho hW hheadW
  refine ⟨ε, hε, hsub.trans inter_subset_left, ?_, ?_, hclopen, hcompact⟩
  · rw [mem_preimage, hzero]
    apply interior_subset
    apply (transported_fibreTube e t hj hε).2
    exact ⟨fibreZero, (show (0 : ℝ) ≤ t from t.property.1), rfl⟩
  · intro b hb
    by_contra hbC
    exact (hsub hb).2 ⟨b, hbC, rfl⟩

omit [T2Space Y] [Countable A] in
/-- A tube whose boundary misses the closed origin subspace can be slightly enlarged without
changing its origin trace. This gives room for motions supported around the smaller tube. -/
theorem exists_larger_width_same_trace (e : X ≃ₜ Complex.slitPlane) (t : Fibre)
    {j : Attached e → Y} (hj : IsOpenEmbedding j)
    {o : A → Y} (ho : IsClosedEmbedding o) {ε δ : ℝ} (hεδ : ε < δ)
    (havoid : ε ∉ fibreGauge e t '' (j ⁻¹' range o)) :
    ∃ ε' : ℝ, ε < ε' ∧ ε' < δ ∧
      o ⁻¹' (j '' fibreTube e t ε) = o ⁻¹' (j '' fibreTube e t ε') := by
  let K := fibreTube e t δ ∩ j ⁻¹' range o
  have hK : IsCompact K :=
    (isCompact_fibreTube e t δ).inter_right (ho.isClosed_range.preimage hj.continuous)
  let B := fibreGauge e t '' K
  have hB : IsCompact B := hK.image (continuous_fibreGauge e t)
  have hεB : ε ∉ B := by
    rintro ⟨p, hp, heq⟩
    exact havoid ⟨p, hp.2, heq⟩
  obtain ⟨η, hη, hηB⟩ := Metric.mem_nhds_iff.mp (hB.isClosed.isOpen_compl.mem_nhds hεB)
  let r := min ((δ - ε) / 2) (η / 2)
  have hr : 0 < r := lt_min (half_pos (sub_pos.mpr hεδ)) (half_pos hη)
  have hrδ : r < δ - ε := (min_le_left _ _).trans_lt (half_lt_self (sub_pos.mpr hεδ))
  have hrη : r < η := (min_le_right _ _).trans_lt (half_lt_self hη)
  have hsmall : ε + r < δ := by linarith
  refine ⟨ε + r, by linarith, hsmall, ?_⟩
  ext a
  constructor
  · rintro ⟨p, hp, hpa⟩
    refine ⟨p, ?_, hpa⟩
    rw [fibreTube_eq_sublevel] at hp ⊢
    exact hp.trans (le_add_of_nonneg_right hr.le)
  · rintro ⟨p, hp, hpa⟩
    refine ⟨p, ?_, hpa⟩
    rw [fibreTube_eq_sublevel] at hp ⊢
    by_contra hle
    have hlt : ε < fibreGauge e t p := lt_of_not_ge hle
    have hpK : p ∈ K := by
      refine ⟨?_, ⟨a, hpa.symm⟩⟩
      rw [fibreTube_eq_sublevel]
      exact hp.trans hsmall.le
    apply hηB ?_ ⟨p, hpK, rfl⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_of_pos (sub_pos.mpr hlt)]
    linarith [show fibreGauge e t p ≤ ε + r from hp]

end TopologyByExample.PrueferAttachment
end

/-! ## Locally finite families of controlled fibre envelopes -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} {Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] [T2Space Z]

/-- Supports converging under a continuous blowdown to a missing boundary point are locally
finite in the old stage. No properness assumption on the blowdown is needed. -/
theorem locallyFinite_of_missing_limit {f : Y → Z} (hf : Continuous f) {z : Z}
    (hz : z ∉ range f) {D : ℕ → Set Y}
    (hD : ∀ V ∈ 𝓝 z, ∀ᶠ n : ℕ in atTop, D n ⊆ f ⁻¹' V) : LocallyFinite D := by
  intro y
  have hy : f y ≠ z := fun h ↦ hz ⟨y, h⟩
  obtain ⟨U, V, hU, hV, hUV⟩ := t2_separation_nhds hy
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hD V hV)
  refine ⟨f ⁻¹' U, hf.continuousAt.preimage_mem_nhds hU, (finite_Iio N).subset ?_⟩
  intro n hn
  obtain ⟨p, hpD, hpU⟩ := hn
  change n < N
  by_contra hnN
  exact disjoint_left.mp hUV hpU (hN n (le_of_not_gt hnN) hpD)

variable [T2Space Y]

/-- A locally finite family of compact envelopes has a closed union. -/
theorem isClosed_union_envelopes {D : ℕ → Set Y} (hD : LocallyFinite D)
    (hcompact : ∀ n, IsCompact (D n)) : IsClosed (⋃ n, D n) :=
  hD.isClosed_iUnion fun n ↦ (hcompact n).isClosed

variable {A : Type*} [TopologicalSpace A] [Countable A]
  {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]

/-- Retained insertion charts construct a disjoint locally finite sequence of compact fibre
envelopes inside specified open supports, with compact clopen traces on the origins. -/
theorem exists_originEnvelope_family (e : ∀ n, X n ≃ₜ Complex.slitPlane)
    (t : ℕ → Fibre) (j : ∀ n, Attached (e n) → Y)
    (hj : ∀ n, IsOpenEmbedding (j n)) {o : A → Y} (ho : IsClosedEmbedding o)
    (V : ℕ → Set Y) (hV : ∀ n, IsOpen (V n))
    (hhead : ∀ n, (j n ∘ fibre (e n)) '' Iic (t n) ⊆ V n)
    (hloc : LocallyFinite V) (hdisj : Pairwise fun m n ↦ Disjoint (V m) (V n)) :
    ∃ ε : ℕ → ℝ,
      (∀ n, 0 < ε n ∧ j n '' fibreTube (e n) (t n) (ε n) ⊆ V n ∧
        IsCompact (j n '' fibreTube (e n) (t n) (ε n)) ∧
        (j n ∘ fibre (e n)) '' Iic (t n) ⊆
          interior (j n '' fibreTube (e n) (t n) (ε n)) ∧
        IsClopen (o ⁻¹' (j n '' fibreTube (e n) (t n) (ε n))) ∧
        IsCompact (o ⁻¹' (j n '' fibreTube (e n) (t n) (ε n)))) ∧
      LocallyFinite (fun n ↦ j n '' fibreTube (e n) (t n) (ε n)) ∧
      Pairwise (fun m n ↦ Disjoint (j m '' fibreTube (e m) (t m) (ε m))
        (j n '' fibreTube (e n) (t n) (ε n))) := by
  choose ε hε hsub hclopen hcompact using
    fun n ↦ exists_originEnvelope (e n) (t n) (hj n) ho (hV n) (hhead n)
  refine ⟨ε, fun n ↦ ?_, hloc.subset hsub, ?_⟩
  · have htube := transported_fibreTube (e n) (t n) (hj n) (hε n)
    exact ⟨hε n, hsub n, htube.1, htube.2, hclopen n, hcompact n⟩
  · intro m n hmn
    exact (hdisj hmn).mono (hsub m) (hsub n)

end TopologyByExample.PrueferAttachment
end

/-! ## A planar target for compact fibre tails -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- Every compact subset of the half-open fibre is contained in an initial segment. -/
theorem compact_subset_initial {K : Set Fibre} (hK : IsCompact K) :
    ∃ t : Fibre, K ⊆ Iic t := by
  rcases K.eq_empty_or_nonempty with rfl | hne
  · exact ⟨fibreZero, empty_subset _⟩
  · obtain ⟨t, ht⟩ := hK.exists_isGreatest hne
    exact ⟨t, ht.2⟩

/-- The `n`th old fibre in logarithm coordinates. -/
def ladderChart (n : ℕ) (t : Fibre) : ℝ × ℝ :=
  ((fibreHalfLine t : ℝ) - n, n)

/-- The corresponding old fibre in the completed slit attachment. -/
def ladder (n : ℕ) (t : Fibre) : Attached planeSlit := old planeSlit (ladderChart n t)

/-- The old ladder fibres are pairwise disjoint. -/
theorem ladder_injective : Function.Injective (fun p : ℕ × Fibre ↦ ladder p.1 p.2) := by
  intro p q hpq
  have hchart : ladderChart p.1 p.2 = ladderChart q.1 q.2 := Sum.inl.inj hpq
  have hn : p.1 = q.1 := by
    have := congrArg Prod.snd hchart
    dsimp [ladderChart] at this
    exact_mod_cast this
  have ht : p.2 = q.2 := by
    apply fibreHalfLine.injective
    apply Subtype.ext
    have := congrArg Prod.fst hchart
    dsimp [ladderChart] at this
    rw [hn] at this
    linarith
  exact Prod.ext hn ht

/-- The size of a ladder point is explicitly exponential in its head coordinate. -/
theorem norm_coordinate_ladder (n : ℕ) (t : Fibre) :
    ‖coordinate planeSlit (ladder n t)‖ = Real.exp ((fibreHalfLine t : ℝ) - n) := by
  change ‖Complex.exp (planeLogStrip (ladderChart n t))‖ = _
  rw [Complex.norm_exp]
  rfl

/-- The compact origin disks have exactly the final-segment trace on ladder origins. -/
theorem ladder_origin_mem_disk_iff (j n : ℕ) :
    ladder n fibreZero ∈ originDisk planeSlit (Real.exp (-(j : ℝ))) ↔ j ≤ n := by
  simp only [originDisk, mem_preimage, Metric.mem_closedBall, dist_zero_right,
    norm_coordinate_ladder]
  have hz : (fibreHalfLine fibreZero : ℝ) = 0 := by simp [fibreHalfLine, fibreZero]
  rw [hz, zero_sub, Real.exp_le_exp, neg_le_neg_iff]
  exact_mod_cast Iff.rfl

/-- Every fixed compact initial fibre segment eventually lies in every positive origin disk. -/
theorem ladder_initial_eventually_disk (t : Fibre) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ladder n '' Iic t ⊆ originDisk planeSlit ε := by
  obtain ⟨N, hN⟩ := exists_nat_gt ((fibreHalfLine t : ℝ) - Real.log ε)
  filter_upwards [eventually_ge_atTop N] with n hn
  rintro _ ⟨s, hs, rfl⟩
  simp only [originDisk, mem_preimage, Metric.mem_closedBall, dist_zero_right,
    norm_coordinate_ladder]
  have hsn : (fibreHalfLine s : ℝ) - n < Real.log ε := by
    have hst : (fibreHalfLine s : ℝ) ≤ fibreHalfLine t := fibreHalfLineOrder.monotone hs
    have hNn : (N : ℝ) ≤ n := by exact_mod_cast hn
    linarith
  exact ((Real.exp_lt_exp.mpr hsn).trans_eq (Real.exp_log hε)).le

/-- Compact pieces of the old ladder fibres converge uniformly to the new origin. -/
theorem ladder_compact_eventually_subset {K : Set Fibre} (hK : IsCompact K)
    {U : Set (Attached planeSlit)} (hU : U ∈ 𝓝 (origin planeSlit)) :
    ∀ᶠ n : ℕ in atTop, ladder n '' K ⊆ U := by
  obtain ⟨t, hKt⟩ := compact_subset_initial hK
  have hzero : (coordinate planeSlit).symm (0 : ℂ) = origin planeSlit := by
    apply (coordinate planeSlit).injective
    simp
  have hpre : (coordinate planeSlit).symm ⁻¹' U ∈ 𝓝 (0 : ℂ) := by
    exact (coordinate planeSlit).symm.continuous.continuousAt.preimage_mem_nhds
      (by simpa only [hzero] using hU)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hpre
  filter_upwards [ladder_initial_eventually_disk t (half_pos hε)] with n hn
  intro p hp
  have hnorm : ‖coordinate planeSlit p‖ ≤ ε / 2 := by
    have := hn (image_mono hKt hp)
    simpa only [originDisk, mem_preimage, Metric.mem_closedBall, dist_zero_right] using this
  have hmem := hball (by
    simpa only [Metric.mem_ball, dist_zero_right] using hnorm.trans_lt (half_lt_self hε))
  simpa using hmem

end TopologyByExample.PrueferAttachment
end

/-! ## A localized relative slit homeomorphism -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- A continuous triangular map with strictly increasing vertical fibres is open. -/
theorem isOpenMap_triangular (φ : ℝ × ℝ → ℝ) (hφ : Continuous φ)
    (hmono : ∀ x, StrictMono fun y ↦ φ (x, y)) :
    IsOpenMap (fun p : ℝ × ℝ ↦ (p.1, φ p)) := by
  intro U hU
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨p, hp, rfl⟩
  obtain ⟨u, v, hu, hv, hpu, hpv, huv⟩ := isOpen_prod_iff.mp hU p.1 p.2 hp
  obtain ⟨a, b, hab, habv⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hv.mem_nhds hpv)
  let V : Set (ℝ × ℝ) := {q | q.1 ∈ u ∧ φ (q.1, a) < q.2 ∧ q.2 < φ (q.1, b)}
  have hV : IsOpen V := by
    exact (hu.preimage continuous_fst).inter
      ((isOpen_lt (hφ.comp (continuous_fst.prodMk continuous_const)) continuous_snd).inter
        (isOpen_lt continuous_snd (hφ.comp (continuous_fst.prodMk continuous_const))))
  have hpV : (p.1, φ p) ∈ V := ⟨hpu, hmono p.1 hab.1, hmono p.1 hab.2⟩
  apply mem_of_superset (hV.mem_nhds hpV)
  rintro q ⟨hqu, hqa, hqb⟩
  obtain ⟨y, hy, heq⟩ := intermediate_value_Ioo (hab.1.trans hab.2).le
    (hφ.comp (continuous_const.prodMk continuous_id)).continuousOn ⟨hqa, hqb⟩
  exact ⟨(q.1, y), huv ⟨hqu, habv hy⟩, Prod.ext rfl heq⟩

/-- The untruncated vertical coordinate used to open the slit. -/
def relativeCore (a y : ℝ) : ℝ :=
  y / (1 + max y 0) + a * (max y 0) ^ 2

/-- Truncation makes the slit-opening map the identity away from its central end. -/
def relativeHeight (a y : ℝ) : ℝ := min y (relativeCore a y)

/-- The relative slit height is jointly continuous in its coefficient and height. -/
theorem continuous_relativeHeight :
    Continuous (fun p : ℝ × ℝ ↦ relativeHeight p.1 p.2) := by
  unfold relativeHeight relativeCore
  apply continuous_snd.min
  apply Continuous.add
  · exact continuous_snd.div (continuous_const.add (continuous_snd.max continuous_const))
      (fun p ↦ ne_of_gt (by linarith [le_max_right p.2 0]))
  · fun_prop

/-- The untruncated coordinate fixes all nonpositive heights. -/
theorem relativeCore_of_nonpos (a : ℝ) {y : ℝ} (hy : y ≤ 0) : relativeCore a y = y := by
  simp [relativeCore, max_eq_right hy]

/-- The localized coordinate fixes the lower half-plane pointwise. -/
theorem relativeHeight_of_nonpos (a : ℝ) {y : ℝ} (hy : y ≤ 0) :
    relativeHeight a y = y := by simp [relativeHeight, relativeCore_of_nonpos a hy]

/-- A nonnegative coefficient gives a strictly increasing untruncated height. -/
theorem strictMono_relativeCore {a : ℝ} (ha : 0 ≤ a) : StrictMono (relativeCore a) := by
  intro y z hyz
  by_cases hz : z ≤ 0
  · rw [relativeCore_of_nonpos a (hyz.le.trans hz), relativeCore_of_nonpos a hz]
    exact hyz
  · have hzpos : 0 < z := lt_of_not_ge hz
    by_cases hy : y ≤ 0
    · rw [relativeCore_of_nonpos a hy]
      have hf : 0 < z / (1 + z) := div_pos hzpos (by linarith)
      have hg : 0 ≤ a * z ^ 2 := mul_nonneg ha (sq_nonneg z)
      simp only [relativeCore, max_eq_left hzpos.le]
      linarith
    · have hypos : 0 < y := lt_of_not_ge hy
      have hf : y / (1 + y) < z / (1 + z) := by
        rw [div_lt_div_iff₀ (by linarith : 0 < 1 + y) (by linarith : 0 < 1 + z)]
        nlinarith
      have hg : a * y ^ 2 ≤ a * z ^ 2 := by gcongr
      simpa only [relativeCore, max_eq_left hypos.le, max_eq_left hzpos.le] using
        add_lt_add_of_lt_of_le hf hg

/-- The localized vertical map is strictly increasing. -/
theorem strictMono_relativeHeight {a : ℝ} (ha : 0 ≤ a) : StrictMono (relativeHeight a) := by
  intro y z hyz
  exact lt_min ((min_le_left _ _).trans_lt hyz)
    ((min_le_right _ _).trans_lt (strictMono_relativeCore ha hyz))

/-- At coefficient zero the positive half-line is compressed below height one. -/
theorem relativeHeight_zero_coefficient (y : ℝ) :
    relativeHeight 0 y = y / (1 + max y 0) := by
  simp only [relativeHeight, relativeCore, zero_mul, add_zero]
  apply min_eq_right
  by_cases hy : y ≤ 0
  · simp [max_eq_right hy]
  · have hypos : 0 < y := lt_of_not_ge hy
    rw [max_eq_left hypos.le, div_le_iff₀ (by linarith : 0 < 1 + y)]
    nlinarith [sq_nonneg y]

/-- Every image height on a zero-coefficient line is strictly below one. -/
theorem relativeHeight_zero_lt_one (y : ℝ) : relativeHeight 0 y < 1 := by
  rw [relativeHeight_zero_coefficient]
  by_cases hy : y ≤ 0
  · simp only [max_eq_right hy, add_zero, div_one]
    linarith
  · rw [max_eq_left (le_of_not_ge hy), div_lt_one (by linarith : 0 < 1 + y)]
    linarith

/-- Every sufficiently high point on a positive-coefficient vertical line is fixed. -/
theorem relativeHeight_of_large {a y : ℝ} (hy : 0 ≤ y) (hay : 1 ≤ a * y) :
    relativeHeight a y = y := by
  apply min_eq_left
  have hf : 0 ≤ y / (1 + y) := div_nonneg hy (by linarith)
  have hg : y ≤ a * y ^ 2 := by nlinarith [mul_le_mul_of_nonneg_right hay hy]
  simp only [relativeCore, max_eq_left hy]
  linarith

/-- Positive coefficients give surjective vertical maps. -/
theorem surjective_relativeHeight {a : ℝ} (ha : 0 < a) :
    Function.Surjective (relativeHeight a) := by
  intro v
  by_cases hv : v ≤ 0
  · exact ⟨v, relativeHeight_of_nonpos a hv⟩
  · have hvpos : 0 < v := lt_of_not_ge hv
    let b := max v (1 / a)
    have hb : 0 ≤ b := hvpos.le.trans (le_max_left _ _)
    have hab : 1 ≤ a * b := by
      have := mul_le_mul_of_nonneg_left (le_max_right v (1 / a)) ha.le
      simpa [b, ha.ne'] using this
    have hbfix := relativeHeight_of_large hb hab
    obtain ⟨y, _, hy⟩ := intermediate_value_Icc hb
      (continuous_relativeHeight.comp (continuous_const.prodMk continuous_id)).continuousOn
      (show v ∈ Icc (relativeHeight a 0) (relativeHeight a b) from by
        rw [relativeHeight_of_nonpos a le_rfl, hbfix]
        exact ⟨hvpos.le, le_max_left _ _⟩)
    exact ⟨y, hy⟩

/-- The zero-coefficient map covers exactly the open lower half-line. -/
theorem exists_relativeHeight_zero {v : ℝ} (hv : v < 1) :
    ∃ y : ℝ, relativeHeight 0 y = v := by
  by_cases hv0 : v ≤ 0
  · exact ⟨v, relativeHeight_of_nonpos 0 hv0⟩
  · have hvpos : 0 < v := lt_of_not_ge hv0
    let y := v / (1 - v)
    have hy : 0 < y := div_pos hvpos (sub_pos.mpr hv)
    refine ⟨y, ?_⟩
    rw [relativeHeight_zero_coefficient, max_eq_left hy.le]
    dsimp [y]
    field_simp
    ring

/-- The target of the slit map for a nonnegative coefficient function. -/
def RelativeTarget (c : ℝ → ℝ) : Set (ℝ × ℝ) := {p | 0 < c p.1 ∨ p.2 < 1}

/-- The explicit relative slit map before restricting its range. -/
def relativeMap (c : ℝ → ℝ) (p : ℝ × ℝ) : ℝ × ℝ :=
  (p.1, relativeHeight (c p.1) p.2)

/-- The explicit map takes values in the stated slit domain. -/
theorem relativeMap_mem (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) (p : ℝ × ℝ) :
    relativeMap c p ∈ RelativeTarget c := by
  rcases (hc p.1).eq_or_lt with h | h
  · exact Or.inr (by simpa [relativeMap, h.symm] using relativeHeight_zero_lt_one p.2)
  · exact Or.inl h

/-- The relative slit map is injective. -/
theorem relativeMap_injective (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) :
    Function.Injective (relativeMap c) := by
  intro p q hpq
  have hx : p.1 = q.1 := by simpa only [relativeMap] using congrArg Prod.fst hpq
  have hy := congrArg Prod.snd hpq
  change relativeHeight (c p.1) p.2 = relativeHeight (c q.1) q.2 at hy
  rw [← hx] at hy
  exact Prod.ext hx ((strictMono_relativeHeight (hc p.1)).injective hy)

/-- Every point of the stated slit domain occurs. -/
theorem relativeMap_surjective (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) :
    SurjOn (relativeMap c) univ (RelativeTarget c) := by
  intro p hp
  obtain ⟨y, hy⟩ : ∃ y, relativeHeight (c p.1) y = p.2 := by
    rcases (hc p.1).eq_or_lt with h | h
    · have hp' : p.2 < 1 := hp.resolve_left (not_lt.mpr (by linarith))
      simpa only [h.symm] using exists_relativeHeight_zero hp'
    · exact surjective_relativeHeight h p.2
  exact ⟨(p.1, y), mem_univ _, Prod.ext rfl hy⟩

/-- The relative slit map is an actual homeomorphism onto its open target. -/
def relativeHomeomorph (c : ℝ → ℝ) (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) :
    (ℝ × ℝ) ≃ₜ RelativeTarget c := by
  let f : (ℝ × ℝ) → RelativeTarget c := fun p ↦ ⟨relativeMap c p, relativeMap_mem c hc p⟩
  have hinj : Function.Injective f := fun _ _ h ↦
    relativeMap_injective c hc (congrArg Subtype.val h)
  have hsurj : Function.Surjective f := by
    intro p
    obtain ⟨q, _, hq⟩ := relativeMap_surjective c hc p.property
    exact ⟨q, Subtype.ext hq⟩
  have hheight : Continuous (fun p : ℝ × ℝ ↦ relativeHeight (c p.1) p.2) :=
    continuous_relativeHeight.comp ((hcont.comp continuous_fst).prodMk continuous_snd)
  apply (Equiv.ofBijective f ⟨hinj, hsurj⟩).toHomeomorphOfContinuousOpen
  · exact (continuous_fst.prodMk hheight).subtype_mk _
  · exact (isOpenMap_triangular _ hheight (fun x ↦ strictMono_relativeHeight (hc x))).subtype_mk _

end TopologyByExample.PrueferAttachment
end

/-! ## Support and boundary control for the relative slit map -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

@[simp] theorem relativeHomeomorph_apply (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) (p : ℝ × ℝ) :
    (relativeHomeomorph c hcont hc p : ℝ × ℝ) = relativeMap c p := rfl

/-- The relative inverse preserves the horizontal coordinate exactly. -/
@[simp] theorem relativeHomeomorph_symm_fst (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) (p : RelativeTarget c) :
    ((relativeHomeomorph c hcont hc).symm p).1 = p.val.1 := by
  have h := congrArg (fun q : RelativeTarget c ↦ q.val.1)
    ((relativeHomeomorph c hcont hc).apply_symm_apply p)
  exact h

/-- The inverse height solves the explicit triangular equation. -/
theorem relativeHomeomorph_symm_height (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) (p : RelativeTarget c) :
    relativeHeight (c p.val.1) ((relativeHomeomorph c hcont hc).symm p).2 = p.val.2 := by
  have h := congrArg (fun q : RelativeTarget c ↦ q.val.2)
    ((relativeHomeomorph c hcont hc).apply_symm_apply p)
  change relativeHeight (c ((relativeHomeomorph c hcont hc).symm p).1)
    ((relativeHomeomorph c hcont hc).symm p).2 = p.val.2 at h
  simpa only [relativeHomeomorph_symm_fst] using h

/-- A moved point has positive height and lies below the coefficient-dependent cutoff. -/
theorem relativeHeight_ne_self {a y : ℝ} (h : relativeHeight a y ≠ y) :
    0 < y ∧ a * y < 1 := by
  have hy : 0 < y := by
    by_contra hy
    exact h (relativeHeight_of_nonpos a (le_of_not_gt hy))
  refine ⟨hy, ?_⟩
  by_contra hay
  exact h (relativeHeight_of_large hy.le (le_of_not_gt hay))

/-- Near a positive-coefficient longitude, a uniform upper strip is fixed pointwise. -/
theorem exists_fixed_upper_strip (c : ℝ → ℝ) (hcont : Continuous c)
    {x : ℝ} (hx : 0 < c x) :
    ∃ U : Set ℝ, IsOpen U ∧ x ∈ U ∧ ∃ R : ℝ, 0 < R ∧
      ∀ u ∈ U, ∀ y, R ≤ y → relativeMap c (u, y) = (u, y) := by
  let d := c x / 2
  have hd : 0 < d := half_pos hx
  let U := {u | d < c u}
  refine ⟨U, isOpen_lt continuous_const hcont, half_lt_self hx, 1 / d,
    one_div_pos.mpr hd, ?_⟩
  intro u hu y hy
  change (u, relativeHeight (c u) y) = (u, y)
  apply congrArg (Prod.mk u)
  apply relativeHeight_of_large ((one_div_pos.mpr hd).le.trans hy)
  have hmul := mul_le_mul_of_nonneg_left hy hd.le
  have hdy : 1 ≤ d * y := by simpa [hd.ne'] using hmul
  exact hdy.trans (mul_le_mul_of_nonneg_right (le_of_lt (show d < c u from hu))
    ((one_div_pos.mpr hd).le.trans hy))

/-- A nonnegative height is compressed by at most its vanishing coefficient error. -/
theorem relativeHeight_bounds {a y : ℝ} (ha : 0 ≤ a) (hy : 0 ≤ y) :
    y / (1 + y) ≤ relativeHeight a y ∧
      relativeHeight a y ≤ y / (1 + y) + a * y ^ 2 := by
  have hfrac : y / (1 + y) ≤ y := by
    rw [div_le_iff₀ (by linarith : 0 < 1 + y)]
    nlinarith [sq_nonneg y]
  simp only [relativeHeight, relativeCore, max_eq_left hy]
  exact ⟨le_min hfrac (le_add_of_nonneg_right (mul_nonneg ha (sq_nonneg y))),
    min_le_right _ _⟩

/-- Quantitative convergence to the new origin's height. -/
theorem relativeHeight_error {a y : ℝ} (ha : 0 ≤ a) (hy : 0 ≤ y) :
    |relativeHeight a y - 1| ≤ 1 / (1 + y) + a * y ^ 2 := by
  obtain ⟨hlower, hupper⟩ := relativeHeight_bounds ha hy
  have hden : 0 < 1 + y := by linarith
  have hsum : y / (1 + y) + 1 / (1 + y) = 1 := by field_simp; ring
  have hinv : 0 ≤ 1 / (1 + y) := (one_div_pos.mpr hden).le
  have herr : 0 ≤ a * y ^ 2 := mul_nonneg ha (sq_nonneg y)
  rw [abs_le]
  constructor <;> linarith

/-- Flat coefficients send heights escaping to infinity to the new origin's height. -/
theorem tendsto_relativeHeight_of_flat {ι : Type*} {l : Filter ι} {a y : ι → ℝ}
    (ha : ∀ i, 0 ≤ a i) (hy : Tendsto y l atTop)
    (hflat : Tendsto (fun i ↦ a i * (max (y i) 0) ^ 2) l (𝓝 0)) :
    Tendsto (fun i ↦ relativeHeight (a i) (y i)) l (𝓝 1) := by
  have hy' : Tendsto (fun i ↦ 1 + y i) l atTop :=
    tendsto_atTop_mono (fun i ↦ by linarith) hy
  have hinv : Tendsto (fun i ↦ 1 / (1 + y i)) l (𝓝 0) := by
    simpa only [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp hy'
  have hsum : Tendsto (fun i ↦ 1 / (1 + y i) + a i * (max (y i) 0) ^ 2) l (𝓝 0) := by
    simpa only [zero_add] using hinv.add hflat
  apply Metric.tendsto_nhds.mpr
  intro ε hε
  filter_upwards [hy.eventually (eventually_ge_atTop 0), hsum.eventually (gt_mem_nhds hε)]
    with i hyi hsum_i
  rw [Real.dist_eq]
  apply (relativeHeight_error (ha i) hyi).trans_lt
  simpa only [max_eq_left hyi] using hsum_i

/-- The central incoming line approaches the new origin. -/
theorem tendsto_relativeHeight_central : Tendsto (relativeHeight 0) atTop (𝓝 1) :=
  tendsto_relativeHeight_of_flat (fun _ ↦ le_rfl) tendsto_id
    (by simpa only [zero_mul] using (tendsto_const_nhds : Tendsto (fun _ : ℝ ↦ (0 : ℝ))
      atTop (𝓝 0)))

/-- Uniform horizontal, height and coefficient bounds give uniform convergence of whole
compact head images, not merely convergence of one chosen point on each head. -/
theorem relativeMap_eventually_subset (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (B : ℕ → Set (ℝ × ℝ))
    (hx : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, |p.1| < ε)
    (hy : ∀ R : ℝ, ∀ᶠ n : ℕ in atTop, ∀ p ∈ B n, R ≤ p.2)
    (hflat : ∀ ε : ℝ, 0 < ε → ∀ᶠ n : ℕ in atTop,
      ∀ p ∈ B n, c p.1 * (max p.2 0) ^ 2 < ε)
    {U : Set (ℝ × ℝ)} (hU : U ∈ 𝓝 ((0, 1) : ℝ × ℝ)) :
    ∀ᶠ n : ℕ in atTop, relativeMap c '' B n ⊆ U := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
  have hinv : Tendsto (fun y : ℝ ↦ 1 / (1 + y)) atTop (𝓝 0) := by
    have hy' : Tendsto (fun y : ℝ ↦ 1 + y) atTop atTop :=
      tendsto_atTop_mono (fun y ↦ by dsimp; linarith) tendsto_id
    simpa only [one_div, Function.comp_def] using tendsto_inv_atTop_zero.comp hy'
  obtain ⟨R, hR⟩ := eventually_atTop.mp (hinv.eventually (gt_mem_nhds (half_pos hε)))
  filter_upwards [hx ε hε, hy (max R 0), hflat (ε / 2) (half_pos hε)]
    with n hnx hny hnf
  rintro _ ⟨p, hp, rfl⟩
  apply hball
  have hp0 : 0 ≤ p.2 := (le_max_right R 0).trans (hny p hp)
  have hpR : R ≤ p.2 := (le_max_left R 0).trans (hny p hp)
  have hcorr : c p.1 * p.2 ^ 2 < ε / 2 := by
    simpa only [max_eq_left hp0] using hnf p hp
  have hheight : |relativeHeight (c p.1) p.2 - 1| < ε :=
    (relativeHeight_error (hc p.1) hp0).trans_lt (by linarith [hR p.2 hpR])
  simpa only [Metric.mem_ball, relativeMap, Prod.dist_eq, Real.dist_eq, sub_zero,
    max_lt_iff] using And.intro (hnx p hp) hheight

/-- Approaching a point of the omitted slit forces inverse heights to infinity. -/
theorem tendsto_inverse_height {ι : Type*} {l : Filter ι} (c : ℝ → ℝ)
    (hcont : Continuous c) (hc : ∀ x, 0 ≤ c x) {x v : ℝ} (hx : c x = 0)
    (hv : 1 ≤ v) {q : ι → RelativeTarget c}
    (hq : Tendsto (fun i ↦ (q i : ℝ × ℝ)) l (𝓝 (x, v))) :
    Tendsto (fun i ↦ ((relativeHomeomorph c hcont hc).symm (q i)).2) l atTop := by
  apply tendsto_atTop.2
  intro R
  have hlim : Tendsto (fun i ↦ relativeHeight (c (q i).val.1) R) l
      (𝓝 (relativeHeight 0 R)) := by
    have := continuous_relativeHeight.continuousAt.tendsto.comp
      ((hcont.continuousAt.tendsto.comp (hq.fst_nhds)).prodMk_nhds (tendsto_const_nhds (x := R)))
    simpa only [hx, Function.comp_def] using this
  have hlt : relativeHeight 0 R < v := (relativeHeight_zero_lt_one R).trans_le hv
  filter_upwards [hlim.eventually_lt (hq.snd_nhds) hlt] with i hi
  have heq := relativeHomeomorph_symm_height c hcont hc (q i)
  rw [← heq] at hi
  exact ((strictMono_relativeHeight (hc (q i).val.1)).lt_iff_lt.mp hi).le

end TopologyByExample.PrueferAttachment
end

/-! ## Compact origin tails after attachment -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

variable {Y : Type*} [TopologicalSpace Y]

/-- Compact sets converging uniformly to a point have compact union with that point. -/
theorem isCompact_adjoin_convergent_family (K : ℕ → Set Y) (hK : ∀ n, IsCompact (K n))
    (p : Y) (htail : ∀ U ∈ 𝓝 p, ∀ᶠ n : ℕ in atTop, K n ⊆ U) :
    IsCompact (insert p (⋃ n, K n)) := by
  classical
  apply isCompact_iff_finite_subcover.mpr
  intro ι U hU hcover
  obtain ⟨i, hpi⟩ := mem_iUnion.mp (hcover (mem_insert p _))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (htail (U i) ((hU i).mem_nhds hpi))
  have hfinite : IsCompact (⋃ n : Fin N, K n.val) := isCompact_iUnion fun n ↦ hK n.val
  obtain ⟨s, hs⟩ := hfinite.elim_finite_subcover U hU (by
    intro x hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hcover (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n.val, hn⟩)))
  refine ⟨insert i s, ?_⟩
  intro x hx
  rcases hx with rfl | hx
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hpi⟩
  · obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    by_cases hnN : n < N
    · obtain ⟨j, hjs, hxj⟩ := mem_iUnion₂.mp (hs (mem_iUnion.mpr ⟨⟨n, hnN⟩, hn⟩))
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hjs, hxj⟩
    · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n (le_of_not_gt hnN) hn⟩

/-- The new origin and all selected compact origin pieces form a closed set in a Hausdorff
stage once their envelopes converge uniformly to the new origin. -/
theorem isClosed_adjoin_convergent_family [T2Space Y] (K : ℕ → Set Y)
    (hK : ∀ n, IsCompact (K n)) (p : Y)
    (htail : ∀ U ∈ 𝓝 p, ∀ᶠ n : ℕ in atTop, K n ⊆ U) :
    IsClosed (insert p (⋃ n, K n)) :=
  (isCompact_adjoin_convergent_family K hK p htail).isClosed

end TopologyByExample.PrueferAttachment
end

/-! ## The new ray and its retained insertion chart -/

noncomputable section
open Set Topology Filter

namespace TopologyByExample.PrueferAttachment

/-- A quarter turn and translation from Cartesian coordinates to the new vertical ray. -/
def rayTurn : (ℝ × ℝ) ≃ₜ ℝ × ℝ where
  toFun p := (p.2, 1 - p.1)
  invFun q := (1 - q.2, q.1)
  left_inv p := by ext <;> simp
  right_inv q := by ext <;> simp
  continuous_toFun := by fun_prop
  continuous_invFun := by fun_prop

/-- The same rotation and translation in complex coordinates. -/
def rayPlane : ℂ ≃ₜ ℝ × ℝ := Complex.equivRealProdCLM.toHomeomorph.trans rayTurn

/-- The new fibre parametrizes the omitted vertical ray. -/
def verticalRay (t : Fibre) : ℝ × ℝ := (0, 1 + (fibreHalfLine t : ℝ))

@[simp] theorem rayPlane_fibre (t : Fibre) :
    rayPlane (fibreSlitComplement t) = verticalRay t := by
  simp [rayPlane, rayTurn, fibreSlitComplement, halfLineSlitComplement, verticalRay]

/-- The new fibre is a closed embedded half-open interval in the plane. -/
theorem isClosedEmbedding_verticalRay : IsClosedEmbedding verticalRay := by
  have h := rayPlane.isClosedEmbedding.comp
    (Complex.isOpen_slitPlane.isClosed_compl.isClosedEmbedding_subtypeVal.comp
      fibreSlitComplement.isClosedEmbedding)
  convert h using 1
  funext t
  exact (rayPlane_fibre t).symm

/-- The new fibre fills exactly the central vertical ray from height one upward. -/
theorem range_verticalRay : range verticalRay = {p : ℝ × ℝ | p.1 = 0 ∧ 1 ≤ p.2} := by
  ext p
  constructor
  · rintro ⟨t, rfl⟩
    exact ⟨rfl, le_add_of_nonneg_right (fibreHalfLine t).property⟩
  · rintro ⟨hx, hy⟩
    let u : Ici (0 : ℝ) := ⟨p.2 - 1, sub_nonneg.mpr hy⟩
    refine ⟨fibreHalfLine.symm u, ?_⟩
    simp only [verticalRay, Homeomorph.apply_symm_apply]
    apply Prod.ext
    · exact hx.symm
    · dsimp [u]
      ring

@[simp] theorem verticalRay_zero : verticalRay fibreZero = (0, 1) := by
  simp [verticalRay, fibreHalfLine, fibreZero]

/-- A fixed standard attachment chart maps its new fibre onto the vertical ray. -/
def verticalRayChart : Attached planeSlit ≃ₜ ℝ × ℝ := (coordinate planeSlit).trans rayPlane

@[simp] theorem verticalRayChart_fibre (t : Fibre) :
    verticalRayChart (fibre planeSlit t) = verticalRay t := by
  exact rayPlane_fibre t

/-- The range of the relative slit map is its explicit open target. -/
theorem range_relativeMap (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x) :
    range (relativeMap c) = RelativeTarget c := by
  apply subset_antisymm
  · rintro _ ⟨p, rfl⟩
    exact relativeMap_mem c hc p
  · intro p hp
    obtain ⟨q, _, hq⟩ := relativeMap_surjective c hc hp
    exact ⟨q, hq⟩

/-- The relative slit map is an open embedding into the ambient plane. -/
theorem isOpenEmbedding_relativeMap (c : ℝ → ℝ) (hcont : Continuous c)
    (hc : ∀ x, 0 ≤ c x) : IsOpenEmbedding (relativeMap c) := by
  have ht : IsOpen (RelativeTarget c) :=
    (isOpen_lt continuous_const (hcont.comp continuous_fst)).union
      (isOpen_lt continuous_snd continuous_const)
  exact ht.isOpenEmbedding_subtypeVal.comp (relativeHomeomorph c hcont hc).isOpenEmbedding

/-- A coefficient vanishing exactly at zero leaves precisely the new vertical fibre missing. -/
theorem verticalRay_complementary (c : ℝ → ℝ) (hc : ∀ x, 0 ≤ c x)
    (hzero : ∀ x, c x = 0 ↔ x = 0) : range verticalRay = (range (relativeMap c))ᶜ := by
  rw [range_verticalRay, range_relativeMap c hc]
  ext p
  simp only [RelativeTarget, mem_compl_iff, mem_ofPred_eq, not_or, not_lt]
  constructor
  · rintro ⟨hx, hy⟩
    exact ⟨(hzero p.1).mpr hx ▸ le_rfl, hy⟩
  · rintro ⟨hx, hy⟩
    exact ⟨(hzero p.1).mp (le_antisymm hx (hc p.1)), hy⟩

end TopologyByExample.PrueferAttachment
end

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.RankedCuts
section _Consolidated_007

/-!
# Connected sets in a topology generated by ranked cuts

Each cut has two open sides. A point on neither side cannot use this cut
in a basic neighbourhood. Suppose a set realizes all finite side assignments,
and one can also omit any one cut while prescribing sides at finitely many
other cuts of at least its rank. Then the set is connected. In a separation,
opposite basic neighbourhoods would have to disagree at arbitrarily high ranks.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set

namespace TopologyByExample.FilterCuts

variable {I X : Type} (c : I → X → Option Bool)

/-- A basic neighbourhood of `x` contained in `U`, using the cuts in `K`. -/
private def Patch (U : Set X) (x : X) (K : Finset I) : Prop :=
  (∀ i ∈ K, (c i x).isSome) ∧ ∀ y, (∀ i ∈ K, c i y = c i x) → y ∈ U

/-- The topology generated by the open sides of the cuts. -/
private abbrev cutTopology : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∃ K, Patch c U x K
  isOpen_univ _ _ := ⟨∅, by simp, fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    classical
    obtain ⟨K, hk, hku⟩ := hu x hx.1
    obtain ⟨L, hl, hlv⟩ := hv x hx.2
    refine ⟨K ∪ L, fun i hi ↦ (Finset.mem_union.mp hi).elim (hk i) (hl i), fun y hy ↦ ?_⟩
    exact ⟨hku y fun i hi ↦ hy i (Finset.mem_union.mpr (.inl hi)),
      hlv y fun i hi ↦ hy i (Finset.mem_union.mpr (.inr hi))⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hx
    obtain ⟨K, hk, hku⟩ := hu U hU x hxU
    exact ⟨K, hk, fun y hy ↦ mem_sUnion.mpr ⟨U, hU, hku y hy⟩⟩

private theorem side_open (i : I) (b : Bool) :
    @IsOpen X (cutTopology c) {x | c i x = some b} := by
  intro x hx
  change c i x = some b at hx
  refine ⟨{i}, ?_, fun y hy ↦ (hy i (Finset.mem_singleton_self i)).trans hx⟩
  simpa only [Finset.mem_singleton, forall_eq] using (show (c i x).isSome by simp [hx])

variable {c} {S U V : Set X}

/-- If the two patches agree where a prescription is required, one assignment
matches both of them there. -/
private theorem combine {x y : X} {K L : Finset I}
    (hx : Patch c U x K) (hy : Patch c V y L) (P : I → Prop)
    (h : ∀ i ∈ K, i ∈ L → P i → c i x = c i y) :
    ∃ v : I → Bool, (∀ i ∈ K, P i → some (v i) = c i x) ∧
      ∀ i ∈ L, P i → some (v i) = c i y := by
  classical
  have aux (a : Option Bool) (ha : a.isSome) : some (a.getD false) = a := by
    cases a <;> simp_all only [Option.isSome_none, Bool.false_eq_true, Option.getD_some]
  refine ⟨fun i ↦ (if i ∈ K then c i x else c i y).getD false, ?_, ?_⟩
  · intro i hi _
    simpa only [hi, ↓reduceIte] using aux _ (hx.1 i hi)
  · intro i hi hp
    by_cases hk : i ∈ K
    · simpa only [hk, ↓reduceIte, h i hk hi hp] using aux _ (hy.1 i hi)
    · simpa only [hk, ↓reduceIte] using aux _ (hy.1 i hi)

/-- Every pair of opposite patches disagrees somewhere in the specified region. -/
private def Conflict (c : I → X → Option Bool) (U V : Set X) (P : I → Prop) : Prop :=
  ∀ ⦃x y K L⦄, Patch c U x K → Patch c V y L → ∃ i ∈ K, i ∈ L ∧ P i ∧ c i x ≠ c i y

private theorem first_conflict
    (realize : ∀ (K : Finset I) (v : I → Bool), ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t))
    (hd : ¬(S ∩ (U ∩ V)).Nonempty) : Conflict c U V (fun _ ↦ True) := by
  classical
  intro x y K L hx hy
  by_contra! h
  obtain ⟨v, hv, hw⟩ := combine hx hy (fun _ ↦ True) h
  obtain ⟨z, hz, he⟩ := realize (K ∪ L) v
  exact hd ⟨z, hz, hx.2 z fun i hi ↦
    (he i (Finset.mem_union.mpr (.inl hi))).trans (hv i hi trivial),
    hy.2 z fun i hi ↦ (he i (Finset.mem_union.mpr (.inr hi))).trans (hw i hi trivial)⟩

variable {r : I → ℕ}

/-- Remove a cut of least available rank from the possible conflicts. -/
private theorem remove_cut (hu : @IsOpen X (cutTopology c) U)
    (hv : @IsOpen X (cutTopology c) V) (hs : S ⊆ U ∪ V)
    (skip : ∀ (i : I) (K : Finset I) (v : I → Bool), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
      ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t))
    {P : I → Prop} (hP : Conflict c U V P) (i : I) (hi : ∀ t, P t → r i ≤ r t) :
    Conflict c U V (fun t ↦ P t ∧ t ≠ i) := by
  classical
  intro x y K L hx hy
  by_contra! h
  let Q := fun t ↦ P t ∧ t ≠ i
  obtain ⟨v, hK, hL⟩ := combine hx hy Q h
  obtain ⟨z, hz, hzi, he⟩ := skip i ((K ∪ L).filter Q) v
    (fun he ↦ (Finset.mem_filter.mp he).2.2 rfl)
    (fun t ht ↦ hi t (Finset.mem_filter.mp ht).2.1)
  have free {t : I} (ht : (c t z).isSome) : t ≠ i := by
    rintro rfl
    simp [hzi] at ht
  rcases hs hz with hzu | hzv
  · obtain ⟨M, hm⟩ := hu z hzu
    obtain ⟨t, ht, hl, hp, hn⟩ := hP hm hy
    have hq : Q t := ⟨hp, free (hm.1 t ht)⟩
    exact hn ((he t (Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inr hl), hq⟩)).trans
      (hL t hl hq))
  · obtain ⟨M, hm⟩ := hv z hzv
    obtain ⟨t, hk, ht, hp, hn⟩ := hP hx hm
    have hq : Q t := ⟨hp, free (hm.1 t ht)⟩
    exact hn ((he t (Finset.mem_filter.mpr ⟨Finset.mem_union.mpr (.inl hk), hq⟩)).trans
      (hK t hk hq)).symm

private theorem preconnected (r : I → ℕ)
    (realize : ∀ (K : Finset I) (v : I → Bool), ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t))
    (skip : ∀ (i : I) (K : Finset I) (v : I → Bool), i ∉ K → (∀ t ∈ K, r i ≤ r t) →
      ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t)) :
    @IsPreconnected X (cutTopology c) S := by
  classical
  rintro U V hu hv hs ⟨x, -, hx⟩ ⟨y, -, hy⟩
  by_contra hd
  have high (n : ℕ) : Conflict c U V (fun t ↦ n ≤ r t) := by
    induction n with
    | zero => simpa only [Nat.zero_le] using first_conflict realize hd
    | succ n ih =>
      have avoid (E : Finset I) (he : ∀ i ∈ E, r i = n) :
          Conflict c U V (fun t ↦ n ≤ r t ∧ t ∉ E) := by
        induction E using Finset.induction_on with
        | empty => simpa using ih
        | @insert i E _ prev =>
          have hp := prev (fun j hj ↦ he j (Finset.mem_insert_of_mem hj))
          have hi := he i (Finset.mem_insert_self i E)
          have h := remove_cut hu hv hs skip hp i (fun t ht ↦ hi ▸ ht.1)
          simpa only [Finset.mem_insert, not_or, and_assoc, and_left_comm, and_comm] using h
      intro a b K L ha hb
      obtain ⟨t, hk, hl, ⟨ht, hn⟩, ne⟩ :=
        avoid (K.filter fun i ↦ r i = n) (fun _ h ↦ (Finset.mem_filter.mp h).2) ha hb
      exact ⟨t, hk, hl, lt_of_le_of_ne ht (fun h ↦ hn (Finset.mem_filter.mpr ⟨hk, h.symm⟩)), ne⟩
  obtain ⟨K, hk⟩ := hu x hx
  obtain ⟨L, hl⟩ := hv y hy
  obtain ⟨t, ht, -, hh, -⟩ := high (K.sup r + 1) hk hl
  exact Nat.not_succ_le_self _ (hh.trans (Finset.le_sup ht))

/-- The two finite pattern conditions make the members of the filter connected.
Cuts separating each nonmember give the converse for nondegenerate sets. -/
public theorem topology_of_cuts (c : I → X → Option Bool) (r : I → ℕ) (F : Filter X)
    (large : ∀ S ∈ F, Set.Nontrivial S)
    (realize : ∀ S ∈ F, ∀ (K : Finset I) (v : I → Bool),
      ∃ x ∈ S, ∀ t ∈ K, c t x = some (v t))
    (skip : ∀ S ∈ F, ∀ (i : I) (K : Finset I) (v : I → Bool),
      i ∉ K → (∀ t ∈ K, r i ≤ r t) → ∃ x ∈ S, c i x = none ∧ ∀ t ∈ K, c t x = some (v t))
    (sep : ∀ S ∉ F, ∀ x y, x ≠ y →
      ∃ i, c i x = some false ∧ c i y = some true ∧ ∀ z ∈ S, (c i z).isSome) :
    ∃ _ : TopologicalSpace X, T2Space X ∧ ∀ S : Set X, S ∈ F ↔ IsConnected S ∧ S.Nontrivial := by
  let := cutTopology c
  have disj (i : I) : Disjoint {x | c i x = some false} {x | c i x = some true} := by
    apply Set.disjoint_left.mpr
    intro x hx hy
    exact Bool.false_ne_true (Option.some.inj ((show c i x = some false from hx).symm.trans hy))
  refine ⟨cutTopology c, ⟨fun x y hxy ↦ ?_⟩, fun S ↦ ⟨fun hs ↦ ?_, fun h ↦ ?_⟩⟩
  · obtain ⟨i, hx, hy, -⟩ := sep ∅ (fun h ↦ (large _ h).nonempty.ne_empty rfl) x y hxy
    exact ⟨_, _, side_open c i false, side_open c i true, hx, hy, disj i⟩
  · exact ⟨⟨(large S hs).nonempty, preconnected r (realize S hs) (skip S hs)⟩, large S hs⟩
  · by_contra hs
    obtain ⟨x, hx, y, hy, hxy⟩ := h.2
    obtain ⟨i, hix, hiy, cover⟩ := sep S hs x y hxy
    have sub : S ⊆ {z | c i z = some false} ∪ {z | c i z = some true} := by
      intro z hz
      have he := cover z hz
      change c i z = some false ∨ c i z = some true
      cases hcz : c i z with
      | none => simp [hcz] at he
      | some b => cases b <;> simp
    obtain ⟨z, -, hz, hw⟩ := h.1.2 _ _ (side_open c i false) (side_open c i true) sub
      ⟨x, hx, hix⟩ ⟨y, hy, hiy⟩
    exact Set.disjoint_left.mp (disj i) hz hw

end TopologyByExample.FilterCuts

end _Consolidated_007

-- Source: TopologyByExample.Theorems.RationalCone
section _Consolidated_008

/-!
# Rational cones over spaces with a dispersion point

Let `F` be a metric space with a dispersion point `p` that is not isolated. The *rational cone*
over `(F, p)` is the subspace of `F × ℝ` of the points `(y, q · d(y, p))` with `q` rational. It is
the union of the copies `{(y, q · d(y, p))}` of `F`, one for each rational `q`, all passing through
`(p, 0)`, so it is connected. Off `(p, 0)` the point `(y, s)` is determined by `y ≠ p` and the
rational `s / d(y, p)`, and both depend continuously on the point, so `(p, 0)` is a dispersion
point. Each copy is closed and has empty interior, since `(y, r · d(y, p))` with `y ≠ p` and `r`
a rational near `q` other than `q` lies nearby and off the copy; hence the space is meagre. It is
metrizable, hence perfectly normal.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.RationalCone

/-- A preconnected set of reals consisting of rationals has at most one point. -/
theorem subsingleton_of_subset_range_ratCast {s : Set ℝ} (hs : IsPreconnected s)
    (hq : s ⊆ range ((↑) : ℚ → ℝ)) : s.Subsingleton := by
  intro a ha b hb
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨x, hx, hax, hxb⟩ := exists_irrational_btwn h
    exact hx (hq (hs.Icc_subset ha hb ⟨hax.le, hxb.le⟩))
  · obtain ⟨x, hx, hbx, hxa⟩ := exists_irrational_btwn h
    exact hx (hq (hs.Icc_subset hb ha ⟨hbx.le, hxa.le⟩))

variable {F : Type*} [MetricSpace F] (p : F)

/-- The points `(y, q · d(y, p))` of `F × ℝ`, `q` rational. -/
def coneSet : Set (F × ℝ) := {z | ∃ q : ℚ, z.2 = q * dist z.1 p}

/-- The rational cone over `(F, p)`. -/
abbrev Cone : Type _ := coneSet p

/-- The point `(y, q · d(y, p))` of the cone. -/
def incl (w : F × ℚ) : Cone p := ⟨(w.1, w.2 * dist w.1 p), w.2, rfl⟩

/-- The parametrisation of the cone is continuous. -/
theorem continuous_incl : Continuous (incl p) :=
  (continuous_fst.prodMk ((Rat.continuous_coe_real.comp continuous_snd).mul
    (continuous_fst.dist continuous_const))).subtype_mk _

/-- The vertex `(p, 0)` of the cone. -/
def vertex : Cone p := ⟨(p, 0), 0, by simp⟩

/-- Every copy of `F` passes through the vertex. -/
theorem incl_center (q : ℚ) : incl p (p, q) = vertex p :=
  Subtype.ext (by simp [incl, vertex])

/-- The cone is preconnected when `F` is. -/
theorem preconnectedSpace [PreconnectedSpace F] : PreconnectedSpace (Cone p) := by
  refine ⟨?_⟩
  have h : (univ : Set (Cone p)) = ⋃ q : ℚ, range fun y : F => incl p (y, q) := by
    refine (eq_univ_of_forall fun z => ?_).symm
    obtain ⟨q, hq⟩ := z.property
    exact mem_iUnion.2 ⟨q, z.val.1, Subtype.ext (Prod.ext rfl hq.symm)⟩
  rw [h]
  refine isPreconnected_iUnion ⟨vertex p, mem_iInter.2 fun q => ⟨p, incl_center p q⟩⟩
    fun q => isPreconnected_range ((continuous_incl p).comp (continuous_id.prodMk
      continuous_const))

/-- A point of the cone over `p` is the vertex. -/
theorem eq_vertex {z : Cone p} (h : z.val.1 = p) : z = vertex p := by
  obtain ⟨q, hq⟩ := z.property
  exact Subtype.ext (Prod.ext h (by simp [vertex, hq, h]))

/-- The vertex is a dispersion point of the cone when `p` is one of `F`. -/
theorem isTotallyDisconnected_compl_vertex (hF : IsTotallyDisconnected ({p}ᶜ : Set F)) :
    IsTotallyDisconnected ({vertex p}ᶜ : Set (Cone p)) := by
  intro t ht htc
  have h1 : (fun z : Cone p => z.val.1) '' t ⊆ {p}ᶜ := by
    rintro _ ⟨z, hz, rfl⟩ hzp
    exact ht hz (eq_vertex p hzp)
  have hs1 := hF _ h1 (htc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
  have hd : ∀ z ∈ t, dist (z : F × ℝ).1 p ≠ 0 := fun z hz =>
    dist_ne_zero.2 (h1 ⟨z, hz, rfl⟩)
  let r : Cone p → ℝ := fun z => z.val.2 / dist z.val.1 p
  have hcont : ContinuousOn r t :=
    (continuous_snd.comp continuous_subtypeVal).continuousOn.div
      ((continuous_fst.comp continuous_subtypeVal).dist continuous_const).continuousOn hd
  have hs2 : (r '' t).Subsingleton := by
    refine subsingleton_of_subset_range_ratCast (htc.image r hcont) ?_
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨q, hq⟩ := z.property
    exact ⟨q, by simp only [r, hq]; field_simp [hd z hz]⟩
  intro z hz w hw
  have e1 : z.val.1 = w.val.1 := hs1 ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  have e2 : r z = r w := hs2 ⟨z, hz, rfl⟩ ⟨w, hw, rfl⟩
  simp only [r, e1] at e2
  exact Subtype.ext (Prod.ext e1 ((div_left_inj₀ (e1 ▸ hd z hz)).1 e2))

/-- The copy of `F` of slope `q` in the cone. -/
def slice (q : ℚ) : Set (Cone p) := {z | z.val.2 = q * dist z.val.1 p}

/-- Each copy is nowhere dense when `p` is not isolated. -/
theorem isNowhereDense_slice [(𝓝[≠] p).NeBot] (q : ℚ) : IsNowhereDense (slice p q) := by
  have hcl : IsClosed (slice p q) :=
    isClosed_eq (continuous_snd.comp continuous_subtypeVal)
      (continuous_const.mul ((continuous_fst.comp continuous_subtypeVal).dist continuous_const))
  rw [hcl.isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro z hz
  obtain ⟨q₀, hq₀⟩ := z.property
  have hz' : incl p (z.val.1, q₀) = z := Subtype.ext (Prod.ext rfl hq₀.symm)
  have hU : incl p ⁻¹' interior (slice p q) ∈ 𝓝 (z.val.1, q₀) :=
    (continuous_incl p).continuousAt.preimage_mem_nhds
      (by rw [hz']; exact isOpen_interior.mem_nhds hz)
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_nhds_prod_iff.1 hU
  obtain ⟨y, hyA, hyp⟩ : ∃ y ∈ A, y ≠ p := by
    by_cases h : z.val.1 = p
    · rw [h] at hA
      obtain ⟨y, hyp, hyA⟩ := Filter.nonempty_of_mem (inter_mem_nhdsWithin {p}ᶜ hA)
      exact ⟨y, hyA, hyp⟩
    · exact ⟨_, mem_of_mem_nhds hA, h⟩
  have hq : ({q}ᶜ : Set ℚ) ∈ 𝓝[≠] q₀ := by
    by_cases h : q₀ = q
    · exact h ▸ self_mem_nhdsWithin
    · exact mem_nhdsWithin_of_mem_nhds (isClosed_singleton.isOpen_compl.mem_nhds h)
  obtain ⟨r, hrB, hrq⟩ := Filter.nonempty_of_mem (inter_mem (mem_nhdsWithin_of_mem_nhds hB) hq)
  have hmem := interior_subset (hAB (show (y, r) ∈ A ×ˢ B from ⟨hyA, hrB⟩))
  simp only [slice, incl, mem_ofPred_eq] at hmem
  exact hrq (Rat.cast_injective (mul_right_cancel₀ (dist_ne_zero.2 hyp) hmem))

/-- The cone is meagre in itself when `p` is not isolated. -/
theorem isMeagre_univ [(𝓝[≠] p).NeBot] : IsMeagre (univ : Set (Cone p)) := by
  have h : (univ : Set (Cone p)) = ⋃ q : ℚ, slice p q := by
    refine (eq_univ_of_forall fun z => ?_).symm
    obtain ⟨q, hq⟩ := z.property
    exact mem_iUnion.2 ⟨q, hq⟩
  rw [h]
  exact isMeagre_iUnion fun q => (isNowhereDense_slice p q).isMeagre

end TopologyByExample.RationalCone

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.RectangleChains
section _Consolidated_009

/-!
# Straight rectangular chains

Links centered at equally spaced points have horizontal radius three quarters
of their spacing. Consecutive links overlap, while all other distinct links
are disjoint. The half-spacing covering margin will permit closure refinements.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample.PseudoArcChains

/-- The rectangular link at the `i`th lattice position. -/
def rectangleLink (δ η : ℝ) (i : ℕ) : Set (ℝ × ℝ) :=
  Ioo (δ * i - 3 * δ / 4) (δ * i + 3 * δ / 4) ×ˢ Ioo (-η) η

/-- Each straight link is open. -/
theorem isOpen_rectangleLink (δ η : ℝ) (i : ℕ) : IsOpen (rectangleLink δ η i) :=
  isOpen_Ioo.prod isOpen_Ioo

/-- Closing a rectangular link changes its four strict bounds to weak bounds. -/
theorem closure_rectangleLink {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (i : ℕ) :
    closure (rectangleLink δ η i) =
      Icc (δ * i - 3 * δ / 4) (δ * i + 3 * δ / 4) ×ˢ Icc (-η) η := by
  rw [rectangleLink, closure_prod_eq, closure_Ioo (by linarith), closure_Ioo (by linarith)]

/-- Rectangular links intersect exactly when their indices are equal or adjacent. -/
theorem rectangleLink_inter_nonempty {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (i j : ℕ) :
    (rectangleLink δ η i ∩ rectangleLink δ η j).Nonempty ↔
      i ≤ j + 1 ∧ j ≤ i + 1 := by
  constructor
  · rintro ⟨⟨x, y⟩, ⟨hxi, hyi⟩, ⟨hxj, hyj⟩⟩
    constructor
    · by_contra! h
      have hij : (j : ℝ) + 2 ≤ i := by exact_mod_cast h
      have hmul := mul_le_mul_of_nonneg_left hij hδ.le
      dsimp at hxi hxj
      nlinarith [hxi.1, hxj.2]
    · by_contra! h
      have hji : (i : ℝ) + 2 ≤ j := by exact_mod_cast h
      have hmul := mul_le_mul_of_nonneg_left hji hδ.le
      dsimp at hxi hxj
      nlinarith [hxj.1, hxi.2]
  · rintro ⟨hij, hji⟩
    have hij' : (i : ℝ) ≤ j + 1 := by exact_mod_cast hij
    have hji' : (j : ℝ) ≤ i + 1 := by exact_mod_cast hji
    have hm₁ := mul_le_mul_of_nonneg_left hij' hδ.le
    have hm₂ := mul_le_mul_of_nonneg_left hji' hδ.le
    refine ⟨(δ * (i + j) / 2, 0), ?_, ?_⟩ <;>
      constructor <;> constructor <;> dsimp <;> nlinarith

/-- The straight chain with `n + 1` links at spacing `δ` and vertical radius `η`. -/
def rectangleChain (n : ℕ) (δ η : ℝ) (hδ : 0 < δ) (hη : 0 < η) : OpenChain (ℝ × ℝ) where
  length := n + 1
  length_pos := Nat.succ_pos n
  link i := rectangleLink δ η i.val
  isOpen_link i := isOpen_rectangleLink δ η i.val
  inter_nonempty i j := rectangleLink_inter_nonempty hδ hη i.val j.val

/-- A link contains its center. -/
theorem center_mem_rectangleLink {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) (i : ℕ) :
    (δ * i, 0) ∈ rectangleLink δ η i := by
  constructor <;> constructor <;> dsimp <;> linarith

/-- A straight chain retains its left endpoint. -/
theorem zero_mem_rectangleChain (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    (0, 0) ∈ (rectangleChain n δ η hδ hη).support := by
  apply mem_iUnion.mpr
  exact ⟨⟨0, Nat.succ_pos n⟩, by simpa [rectangleChain] using center_mem_rectangleLink hδ hη 0⟩

/-- A straight chain retains its right endpoint. -/
theorem end_mem_rectangleChain (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    (δ * n, 0) ∈ (rectangleChain n δ η hδ hη).support :=
  mem_iUnion.mpr ⟨⟨n, Nat.lt_succ_self n⟩, center_mem_rectangleLink hδ hη n⟩

/-- A point between the endpoint centers is within half a spacing of a center. -/
theorem exists_nearby_rectangle_center (n : ℕ) {δ x : ℝ} (hδ : 0 < δ)
    (hx : x ∈ Icc (0 : ℝ) (δ * n)) :
    ∃ i : Fin (n + 1), |x - δ * i.val| ≤ δ / 2 := by
  let t := x / δ + 1 / 2
  have ht : 0 ≤ t := by
    have hx₀ := hx.1
    dsimp [t]
    positivity
  have hupper : t < n + 1 := by
    have h : x / δ ≤ n := (div_le_iff₀ hδ).mpr (by nlinarith [hx.2])
    dsimp [t]
    nlinarith
  have hi : ⌊t⌋₊ < n + 1 := (Nat.floor_lt ht).mpr (by exact_mod_cast hupper)
  refine ⟨⟨⌊t⌋₊, hi⟩, ?_⟩
  have h₁ := Nat.floor_le ht
  have h₂ := Nat.lt_floor_add_one t
  have hmul₁ := mul_le_mul_of_nonneg_left h₁ hδ.le
  have hmul₂ := mul_lt_mul_of_pos_left h₂ hδ
  have he : δ * t = x + δ / 2 := by dsimp [t]; field_simp
  apply abs_le.mpr
  constructor <;> dsimp <;> nlinarith

/-- Straight chains cover the rectangle between their first and last centers. -/
theorem rectangle_subset_support (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    Icc (0 : ℝ) (δ * n) ×ˢ Ioo (-η) η ⊆ (rectangleChain n δ η hδ hη).support := by
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  obtain ⟨i, hi⟩ := exists_nearby_rectangle_center n hδ hx
  refine mem_iUnion.mpr ⟨i, ?_⟩
  have hi' := abs_le.mp hi
  exact ⟨⟨by dsimp; linarith [hi'.1], by dsimp; linarith [hi'.2]⟩, hy⟩

/-- Straight rectangular chains have a finite explicit mesh bound. -/
theorem rectangleChain_hasMesh (n : ℕ) {δ η : ℝ} (hδ : 0 < δ) (hη : 0 < η) :
    (rectangleChain n δ η hδ hη).HasMesh (2 * δ + 2 * η) := by
  rintro i x ⟨hx₁, hx₂⟩ y ⟨hy₁, hy₂⟩
  rw [Prod.dist_eq, Real.dist_eq, Real.dist_eq]
  apply max_lt
  · apply abs_lt.mpr
    constructor <;> linarith [hx₁.1, hx₁.2, hy₁.1, hy₁.2]
  · apply abs_lt.mpr
    constructor <;> linarith [hx₂.1, hx₂.2, hy₂.1, hy₂.2]

end TopologyByExample.PseudoArcChains

end
end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.RectangleIVT
section _Consolidated_010

/-!
# A two-dimensional intermediate value theorem

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.RectangleIVT

/-- The sign of a continuous nonzero real function agrees at the interval endpoints. -/
theorem sign_endpoints {f : unitInterval → ℝ} (hf : Continuous f)
    (hn : ∀ t, f t ≠ 0) : SignType.sign (f 0) = SignType.sign (f 1) :=
  isPreconnected_univ.sign_eq_of_continuousOn hf.continuousOn
    (fun t _ ↦ hn t) (mem_univ 0) (mem_univ 1)

/-- A nonvanishing complex function on the closed square has a continuous square root. -/
theorem exists_square_root (f : C(unitInterval × unitInterval, ℂ))
    (hn : ∀ z, f z ≠ 0) :
    ∃ r : C(unitInterval × unitInterval, ℂ), ∀ z, r z ^ 2 = f z := by
  let : ContractibleSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  let : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let : ContractibleSpace (univ : Set (unitInterval × unitInterval)) :=
    (Homeomorph.Set.univ _).contractibleSpace_iff.mpr inferInstance
  have hs : IsSimplyConnected (univ : Set (unitInterval × unitInterval)) := by
    unfold IsSimplyConnected
    infer_instance
  obtain ⟨r, hr, he⟩ := Complex.exists_continuousOn_pow_eq hs isOpen_univ
    f.continuous.continuousOn (by
      rintro ⟨z, _, hz⟩
      exact hn z hz) (n := 2) (by decide)
  exact ⟨⟨r, continuousOn_univ.mp hr⟩, he⟩

/-- Strict opposite signs of the real and imaginary parts on opposite square edges
force a zero in the closed square. -/
theorem exists_zero_of_strict_boundary_signs (f : C(unitInterval × unitInterval, ℂ))
    (hleft : ∀ t, (f (0, t)).re < 0) (hright : ∀ t, 0 < (f (1, t)).re)
    (hbottom : ∀ t, (f (t, 0)).im < 0) (htop : ∀ t, 0 < (f (t, 1)).im) :
    ∃ z, f z = 0 := by
  classical
  by_contra hn
  push Not at hn
  obtain ⟨r, hr⟩ := exists_square_root f hn
  have hre (z) : (r z).re ^ 2 - (r z).im ^ 2 = (f z).re := by
    simpa [pow_two, Complex.mul_re] using congrArg Complex.re (hr z)
  have him (z) : 2 * (r z).re * (r z).im = (f z).im := by
    have h := congrArg Complex.im (hr z)
    simp only [pow_two, Complex.mul_im] at h
    nlinarith
  have hb : ∀ t, (r (t, 0)).im ≠ 0 := by
    intro t he
    have := him (t, 0)
    have := hbottom t
    rw [he] at *
    linarith
  have hl : ∀ t, (r (0, t)).im ≠ 0 := by
    intro t he
    have := hre (0, t)
    have := hleft t
    rw [he] at *
    nlinarith [sq_nonneg (r (0, t)).re]
  have ht : ∀ t, (r (t, 1)).re ≠ 0 := by
    intro t he
    have := him (t, 1)
    have := htop t
    rw [he] at *
    linarith
  have hh : ∀ t, (r (1, t)).re ≠ 0 := by
    intro t he
    have := hre (1, t)
    have := hright t
    rw [he] at *
    nlinarith [sq_nonneg (r (1, t)).im]
  have sb := sign_endpoints (f := fun t ↦ (r (t, 0)).im) (by fun_prop) hb
  have sl := sign_endpoints (f := fun t ↦ (r (0, t)).im) (by fun_prop) hl
  have st := sign_endpoints (f := fun t ↦ (r (t, 1)).re) (by fun_prop) ht
  have sh := sign_endpoints (f := fun t ↦ (r (1, t)).re) (by fun_prop) hh
  have sr := sh.trans st.symm
  have si := sb.symm.trans sl
  have he : SignType.sign (f (1, 0)).im = SignType.sign (f (0, 1)).im := by
    rw [← him (1, 0), ← him (0, 1)]
    simp only [sign_mul, sr, si]
  rw [sign_neg (hbottom 1), sign_pos (htop 0)] at he
  contradiction

/-- A real function with opposite strict signs on the two vertical edges cannot
have a totally disconnected zero set in the square. -/
theorem not_totally_disconnected_zero_set (f : C(unitInterval × unitInterval, ℝ))
    (hleft : ∀ t, f (0, t) < 0) (hright : ∀ t, 0 < f (1, t)) :
    ¬ IsTotallyDisconnected {z | f z = 0} := by
  intro ht
  have hK : IsClosed {z | f z = 0} := isClosed_eq f.continuous continuous_const
  have hA : IsClosed {z : unitInterval × unitInterval | z.2 = 0} :=
    isClosed_eq continuous_snd continuous_const
  have hB : IsClosed {z : unitInterval × unitInterval | z.2 = 1} :=
    isClosed_eq continuous_snd continuous_const
  have hd : Disjoint {z : unitInterval × unitInterval | z.2 = 0} {z | z.2 = 1} := by
    apply Set.disjoint_left.mpr
    intro z hz0 hz1
    exact zero_ne_one (hz0.symm.trans hz1)
  obtain ⟨g, hgA, hgB, hgn⟩ := PlaneSeparation.exists_continuous_nonzero_on_compact
    hK.isCompact ht hA hB hd
  let h : C(unitInterval × unitInterval, ℂ) := ⟨fun z ↦ ⟨f z, g z⟩, by
    have hc : Continuous (fun z ↦ (f z : ℂ) + (g z : ℂ) * Complex.I) := by fun_prop
    convert hc using 1
    funext z
    apply Complex.ext <;> simp⟩
  obtain ⟨z, hz⟩ := exists_zero_of_strict_boundary_signs h hleft hright
    (fun t ↦ by change g (t, 0) < 0; rw [hgA rfl]; norm_num)
    (fun t ↦ by change 0 < g (t, 1); rw [hgB rfl]; norm_num)
  have hfz : f z = 0 := congrArg Complex.re hz
  have hgz : g z = 0 := congrArg Complex.im hz
  exact hgn z hfz hgz

/-- Opposite strict signs on vertical edges force a nondegenerate compact connected
subset of the zero set. -/
theorem exists_compact_connected_zeros (f : C(unitInterval × unitInterval, ℝ))
    (hleft : ∀ t, f (0, t) < 0) (hright : ∀ t, 0 < f (1, t)) :
    ∃ K : Set (unitInterval × unitInterval), IsCompact K ∧ IsPreconnected K ∧
      K.Nontrivial ∧ ∀ z ∈ K, f z = 0 := by
  have hn := not_totally_disconnected_zero_set f hleft hright
  obtain ⟨K, hK⟩ := not_forall.mp hn
  obtain ⟨hs, hK⟩ := not_imp.mp hK
  obtain ⟨hc, hK⟩ := not_imp.mp hK
  have hnt := (Set.not_subsingleton_iff.mp hK).mono subset_closure
  refine ⟨closure K, isClosed_closure.isCompact, hc.closure, hnt, ?_⟩
  exact closure_minimal hs (isClosed_eq f.continuous continuous_const)

end TopologyByExample.RectangleIVT

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.RelativeOpenEmbedding
section _Consolidated_011

/-!
# Extending a relative open embedding by the identity

An open embedding of an open subspace extends to an open embedding of the ambient
space when it is locally the identity at every boundary point. The embedding need
not be onto: its omitted set is exactly the omitted set inside the subspace.
This is the gluing step for inserting a slit in a retained strip chart.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.RelativeOpenEmbedding

variable {Y : Type*} {U : Set Y}

/-- Extend a self-map of a subspace by the identity on its complement. -/
def extend (g : U → U) (x : Y) : Y := by
  classical
  exact if hx : x ∈ U then (g ⟨x, hx⟩ : Y) else x

/-- On the subspace the extended map agrees with the given map. -/
@[simp] theorem extend_apply_mem (g : U → U) (x : U) :
    extend g x = (g x : Y) := by
  classical
  simp [extend, x.property]

/-- Every point outside the subspace is fixed. -/
theorem extend_apply_notMem (g : U → U) {x : Y} (hx : x ∉ U) :
    extend g x = x := by
  classical
  simp [extend, hx]

/-- The extension preserves membership of the subspace. -/
@[simp] theorem extend_mem_iff (g : U → U) (x : Y) : extend g x ∈ U ↔ x ∈ U := by
  by_cases hx : x ∈ U
  · rw [show extend g x = (g ⟨x, hx⟩ : Y) from extend_apply_mem g ⟨x, hx⟩]
    exact iff_of_true (g ⟨x, hx⟩).property hx
  · rw [extend_apply_notMem g hx]

/-- Injectivity on the open piece implies injectivity of the identity extension. -/
theorem injective_extend {g : U → U} (hg : Function.Injective g) :
    Function.Injective (extend g) := by
  intro x y hxy
  have hmem : x ∈ U ↔ y ∈ U := by
    rw [← extend_mem_iff g x, ← extend_mem_iff g y, hxy]
  by_cases hx : x ∈ U
  · have hy := hmem.mp hx
    have he : g ⟨x, hx⟩ = g ⟨y, hy⟩ := Subtype.ext (by
      rw [← extend_apply_mem g ⟨x, hx⟩, ← extend_apply_mem g ⟨y, hy⟩]
      exact hxy)
    exact congrArg Subtype.val (hg he)
  · have hy : y ∉ U := fun hy ↦ hx (hmem.mpr hy)
    simpa only [extend_apply_notMem g hx, extend_apply_notMem g hy] using hxy

variable [TopologicalSpace Y]

/-- Local identity near the boundary is stated in the ambient topology. -/
def BoundaryIdentity (g : U → U) : Prop :=
  ∀ x ∉ U, ∃ W ∈ 𝓝 x, ∀ p : U, p.val ∈ W → (g p : Y) = p.val

omit [TopologicalSpace Y] in
/-- The extension is the identity on every supplied boundary neighborhood. -/
theorem extend_eqOn {g : U → U} {W : Set Y}
    (hW : ∀ p : U, p.val ∈ W → (g p : Y) = p.val) : EqOn (extend g) id W := by
  intro y hy
  by_cases hyU : y ∈ U
  · exact (extend_apply_mem g ⟨y, hyU⟩).trans (hW ⟨y, hyU⟩ hy)
  · exact extend_apply_notMem g hyU

/-- Local identity at the boundary makes the extension continuous. -/
theorem continuous_extend (hU : IsOpen U) {g : U → U} (hg : Continuous g)
    (hfix : BoundaryIdentity g) : Continuous (extend g) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  by_cases hx : x ∈ U
  · have hc : ContinuousOn (extend g) U := by
      rw [continuousOn_iff_continuous_domRestrict]
      change Continuous (fun x : U ↦ extend g x)
      simp_rw [extend_apply_mem]
      exact continuous_subtypeVal.comp hg
    exact (hc x hx).continuousAt (hU.mem_nhds hx)
  · obtain ⟨W, hW, hfixed⟩ := hfix x hx
    apply continuousAt_id.congr_of_eventuallyEq
    filter_upwards [hW] with y hy
    exact extend_eqOn hfixed hy

/-- The extension is open, including at points outside the open piece. -/
theorem isOpenMap_extend (hU : IsOpen U) {g : U → U} (hg : IsOpenMap g)
    (hfix : BoundaryIdentity g) : IsOpenMap (extend g) := by
  intro V hV
  rw [isOpen_iff_forall_mem_open]
  rintro _ ⟨x, hxV, rfl⟩
  by_cases hxU : x ∈ U
  · let W : Set U := Subtype.val ⁻¹' V
    have hW : IsOpen W := hV.preimage continuous_subtypeVal
    refine ⟨Subtype.val '' (g '' W), ?_, hU.isOpenMap_subtypeVal _ (hg _ hW), ?_⟩
    · rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
      exact ⟨p.val, hp, extend_apply_mem g p⟩
    · exact ⟨g ⟨x, hxU⟩, ⟨⟨x, hxU⟩, hxV, rfl⟩,
        (extend_apply_mem g ⟨x, hxU⟩).symm⟩
  · obtain ⟨W, hW, hfixed⟩ := hfix x hxU
    obtain ⟨O, hOW, hO, hxO⟩ := mem_nhds_iff.mp hW
    refine ⟨O ∩ V, ?_, hO.inter hV, ?_⟩
    · intro y hy
      exact ⟨y, hy.2, extend_eqOn hfixed (hOW hy.1)⟩
    · rw [extend_apply_notMem g hxU]
      exact ⟨hxO, hxV⟩

/-- A relative open embedding with boundary identity extends to an ambient open embedding. -/
theorem isOpenEmbedding_extend (hU : IsOpen U) {g : U → U} (hg : IsOpenEmbedding g)
    (hfix : BoundaryIdentity g) : IsOpenEmbedding (extend g) :=
  .of_continuous_injective_isOpenMap (continuous_extend hU hg.continuous hfix)
    (injective_extend hg.injective) (isOpenMap_extend hU hg.isOpenMap hfix)

omit [TopologicalSpace Y] in
/-- The range consists exactly of the fixed complement and the range inside the open piece. -/
theorem range_extend (g : U → U) :
    range (extend g) = Uᶜ ∪ range (fun p : U ↦ (g p : Y)) := by
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    by_cases hx : x ∈ U
    · exact Or.inr ⟨⟨x, hx⟩, (extend_apply_mem g ⟨x, hx⟩).symm⟩
    · apply Or.inl
      rw [extend_apply_notMem g hx]
      exact hx
  · rintro (hy | ⟨x, rfl⟩)
    · exact ⟨y, extend_apply_notMem g hy⟩
    · exact ⟨x.val, extend_apply_mem g x⟩

omit [TopologicalSpace Y] in
/-- A parametrized complement inside the open piece remains the exact complement after
identity extension to the ambient space. -/
theorem complementary_range_extend {T : Type*} (g : U → U) (r : T → U)
    (hcomp : range r = (range g)ᶜ) :
    range (fun t ↦ (r t : Y)) = (range (extend g))ᶜ := by
  ext y
  constructor
  · rintro ⟨t, rfl⟩ ⟨x, hx⟩
    have hxU : x ∈ U := (extend_mem_iff g x).mp (hx.symm ▸ (r t).property)
    have htr : r t ∉ range g := show r t ∈ (range g)ᶜ from hcomp ▸ mem_range_self t
    apply htr
    refine ⟨⟨x, hxU⟩, Subtype.ext ?_⟩
    exact (extend_apply_mem g ⟨x, hxU⟩).symm.trans hx
  · intro hy
    have hyU : y ∈ U := by
      by_contra h
      exact hy ⟨y, extend_apply_notMem g h⟩
    have hng : (⟨y, hyU⟩ : U) ∉ range g := by
      rintro ⟨p, hp⟩
      exact hy ⟨p.val, (extend_apply_mem g p).trans (congrArg Subtype.val hp)⟩
    obtain ⟨t, ht⟩ := (show (⟨y, hyU⟩ : U) ∈ range r from hcomp.symm ▸ hng)
    exact ⟨t, congrArg Subtype.val ht⟩

end TopologyByExample.RelativeOpenEmbedding

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.SelectiveDiagonal
section _Consolidated_012

/-!
# Diagonal selection from selectivity

The constant-or-injective definition gives pseudointersections and sufficiently
spaced members. Together they give diagonal selection and the full finite
partition characterization.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- A selective ultrafilter has a member almost contained in every member of a
specified countable family. -/
theorem IsSelective.pseudointersection {U : Ultrafilter ℕ} (hU : IsSelective U)
    (A : ℕ → Set ℕ) (hA : ∀ n, A n ∈ U) :
    ∃ H ∈ U, ∀ n, (H \ A n).Finite := by
  classical
  by_cases hC : (⋂ n, A n) ∈ U
  · refine ⟨⋂ n, A n, hC, fun n ↦ ?_⟩
    have he : (⋂ n, A n) \ A n = ∅ := by
      apply sdiff_eq_empty.mpr
      exact iInter_subset A n
    rw [he]
    exact finite_empty
  let f : ℕ → ℕ := fun a ↦ if h : ∃ n, a ∉ A n then Nat.find h else 0
  obtain ⟨H, hH, hconst | hinj⟩ := hU f
  · obtain ⟨k, hk⟩ := hconst
    obtain ⟨a, ⟨haH, haC⟩, haA⟩ := Ultrafilter.nonempty_of_mem
      (inter_mem (inter_mem hH (Ultrafilter.compl_mem_iff_notMem.mpr hC)) (hA k))
    have hex : ∃ n, a ∉ A n := by
      simpa only [mem_compl_iff, mem_iInter, not_forall] using haC
    have hfk : Nat.find hex = k := by simpa only [f, dite_eq_left hex] using hk a haH
    exact False.elim (Nat.find_spec hex (hfk ▸ haA))
  · refine ⟨H, hH, fun n ↦ (finite_Iic n).of_injOn (f := f) ?_ ?_⟩
    · intro a ha
      have hex : ∃ k, a ∉ A k := ⟨n, ha.2⟩
      simpa only [f, dite_eq_left hex, mem_Iic] using Nat.find_min' hex ha.2
    · exact hinj.mono sdiff_subset

/-- A selective free ultrafilter contains a set on which any finite-to-one map
is injective. -/
theorem IsSelective.injOn_of_finite_fibres {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (f : ℕ → ℕ)
    (hf : ∀ k, (f ⁻¹' {k}).Finite) : ∃ H ∈ U, InjOn f H := by
  obtain ⟨H, hH, hconst | hinj⟩ := hU f
  · obtain ⟨k, hk⟩ := hconst
    have hfin : H.Finite := (hf k).subset hk
    exact False.elim ((U : Filter ℕ).compl_notMem hH (hfree hfin.compl_mem_cofinite))
  · exact ⟨H, hH, hinj⟩

/-- A selective free ultrafilter has a member whose successive points exceed
any prescribed natural-valued bound at the earlier point. -/
theorem IsSelective.spaced {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (t : ℕ → ℕ) :
    ∃ H ∈ U, ∀ n ∈ H, ∀ m ∈ H, n < m → t n < m := by
  classical
  let g : ℕ → ℕ := Nat.rec 0 fun _ b ↦
    max (b + 1) ((Finset.range (b + 1)).sup t + 1)
  have hgs (k : ℕ) : g k < g (k + 1) := by
    exact lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hgm : StrictMono g := strictMono_nat_of_lt_succ hgs
  have hgge (k : ℕ) : k ≤ g k := hgm.id_le k
  have hgt (k n : ℕ) (hn : n ≤ g k) : t n < g (k + 1) :=
    lt_of_lt_of_le (Nat.lt_succ_of_le (Finset.le_sup (Finset.mem_range.mpr
      (Nat.lt_succ_of_le hn)))) (le_max_right _ _)
  have hex (n : ℕ) : ∃ k, n < g (k + 1) := ⟨n, lt_of_lt_of_le
    (Nat.lt_succ_self n) (hgge (n + 1))⟩
  let b (n : ℕ) : ℕ := Nat.find (hex n)
  have hbhi (n : ℕ) : n < g (b n + 1) := Nat.find_spec (hex n)
  have hblo (n : ℕ) : g (b n) ≤ n := by
    by_cases hb : b n = 0
    · simp [hb, g]
    · have hmin := Nat.find_min (hex n) (show b n - 1 < b n by omega)
      have he : b n - 1 + 1 = b n := by omega
      rw [he] at hmin
      exact le_of_not_gt hmin
  have hbfin (k : ℕ) : (b ⁻¹' {k}).Finite :=
    (finite_Iio (g (k + 1))).subset (fun n hn ↦ by
      simpa only [mem_preimage, mem_singleton_iff] using hn ▸ hbhi n)
  obtain ⟨H, hH, hbinj⟩ := hU.injOn_of_finite_fibres hfree b hbfin
  obtain ⟨i, hi⟩ := exists_constant_member (fun n ↦ (⟨b n % 2, Nat.mod_lt _ (by decide)⟩ : Fin 2))
  refine ⟨H ∩ {n | (⟨b n % 2, Nat.mod_lt _ (by decide)⟩ : Fin 2) = i},
    inter_mem hH hi, fun n hn m hm hnm ↦ ?_⟩
  have hbnm : b n < b m := by
    have hne : b n ≠ b m := fun he ↦ (ne_of_lt hnm) (hbinj hn.1 hm.1 he)
    by_contra hnot
    have hbmn : b m + 1 ≤ b n := by omega
    have := (hbhi m).trans_le ((hgm.monotone hbmn).trans (hblo n))
    omega
  have hmod : b n % 2 = b m % 2 := congrArg Fin.val (hn.2.trans hm.2.symm)
  have hgap : b n + 2 ≤ b m := by omega
  exact (hgt (b n + 1) n (hbhi n).le).trans_le
    ((hgm.monotone hgap).trans (hblo m))

/-- Selectivity implies diagonal selection. -/
theorem IsSelective.diagonalSelection {U : Ultrafilter ℕ} (hU : IsSelective U) :
    HasDiagonalSelection U := by
  classical
  rcases U.le_cofinite_or_eq_pure with hfree | ⟨p, rfl⟩
  · intro A hA
    obtain ⟨H, hH, hHA⟩ := hU.pseudointersection A hA
    have hbound (n : ℕ) : ∃ t : ℕ, ∀ m ∈ H \ A n, m ≤ t :=
      (hHA n).bddAbove
    choose t ht using hbound
    obtain ⟨K, hK, hKt⟩ := hU.spaced hfree t
    refine ⟨H ∩ K, inter_mem hH hK, fun n hn m hm hnm ↦ ?_⟩
    by_contra hma
    exact (not_lt_of_ge (ht n m ⟨hm.1, hma⟩)) (hKt n hn.2 m hm.2 hnm)
  · intro A _
    refine ⟨{p}, by simp, ?_⟩
    intro n hn m hm hnm
    simp only [mem_singleton_iff] at hn hm
    omega

/-- The function and finite partition definitions of selectivity agree. -/
theorem isSelective_iff_finiteRamsey (U : Ultrafilter ℕ) :
    IsSelective U ↔ HasFiniteRamseyProperty U :=
  ⟨fun h ↦ h.diagonalSelection.finiteRamsey, fun h ↦ h.isSelective⟩

end TopologyByExample.UltrafilterProperties

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.MathiasCones
section _Consolidated_013

/-!
# Finite stems and selective fusion

Mathias cones consist of infinite subsets with a prescribed finite initial
segment and a tail in an ultrafilter member. The fusion lemma gives simultaneous
tail containment for all finite subsets of one selective-ultrafilter member.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.UltrafilterProperties

/-- Selective fusion for a family indexed by finite stems. -/
theorem IsSelective.fusion {U : Ultrafilter ℕ} (hU : IsSelective U)
    (A : Finset ℕ → Set ℕ) (hA : ∀ s, A s ∈ U) :
    ∃ H ∈ U, H ⊆ A ∅ ∧ ∀ s : Finset ℕ, (s : Set ℕ) ⊆ H →
      ∀ m ∈ H, s.sup Nat.succ ≤ m → m ∈ A s := by
  classical
  let B (n : ℕ) : Set ℕ := ⋂ s ∈ (Finset.range (n + 1)).powerset, A s
  have hB (n : ℕ) : B n ∈ U := by
    exact (Filter.biInter_finset_mem _).mpr (fun s _ ↦ hA s)
  obtain ⟨H, hH, hHB⟩ := hU.diagonalSelection B hB
  refine ⟨H ∩ A ∅, inter_mem hH (hA ∅), inter_subset_right, fun s hs m hm hsm ↦ ?_⟩
  rcases s.eq_empty_or_nonempty with he | hne
  · simpa only [he] using hm.2
  · let n := s.max' hne
    have hn : n ∈ s := Finset.max'_mem s hne
    have hnm : n < m := lt_of_lt_of_le
      (Nat.lt_succ_of_le (le_refl n)) ((Finset.le_sup hn).trans hsm)
    have hmB := hHB n (hs hn).1 m hm.1 hnm
    have hsB : s ∈ (Finset.range (n + 1)).powerset := by
      apply Finset.mem_powerset.mpr
      intro k hk
      exact Finset.mem_range.mpr (Nat.lt_succ_of_le (Finset.le_max' s k hk))
    exact mem_iInter₂.mp hmB s hsB

end TopologyByExample.UltrafilterProperties

namespace TopologyByExample.Mathias

/-- The first possible tail coordinate after a finite stem. -/
def cut (s : Finset ℕ) : ℕ := s.sup Nat.succ

/-- An infinite subset with initial segment `s` and remaining elements in `A`. -/
def cone (s : Finset ℕ) (A : Set ℕ) : Set (Set ℕ) :=
  {X | X.Infinite ∧ (s : Set ℕ) ⊆ X ∧ X ⊆ (s : Set ℕ) ∪ (A ∩ Ici (cut s))}

/-- Every element of a finite stem lies below its cut. -/
theorem lt_cut_of_mem {s : Finset ℕ} {n : ℕ} (hn : n ∈ s) : n < cut s :=
  lt_of_lt_of_le (Nat.lt_succ_self _) (Finset.le_sup hn)

/-- Adjoining a point at or above the cut moves the cut just beyond that point. -/
theorem cut_insert {s : Finset ℕ} {n : ℕ} (hn : cut s ≤ n) :
    cut (insert n s) = n + 1 := by
  classical
  simp only [cut, Finset.sup_insert]
  exact max_eq_left (hn.trans (Nat.le_succ _))

/-- A smaller tail gives a smaller cone. -/
theorem cone_mono (s : Finset ℕ) {A B : Set ℕ} (h : A ⊆ B) : cone s A ⊆ cone s B := by
  intro X hX
  exact ⟨hX.1, hX.2.1, hX.2.2.trans (union_subset_union_right _
    (inter_subset_inter_left _ h))⟩

/-- A free ultrafilter member is infinite. -/
theorem infinite_of_mem {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {A : Set ℕ} (hA : A ∈ U) : A.Infinite := by
  intro hfin
  exact (U : Filter ℕ).compl_notMem hA (hfree hfin.compl_mem_cofinite)

/-- Cutting off finitely many initial coordinates preserves membership in a free ultrafilter. -/
theorem tail_mem {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {A : Set ℕ} (hA : A ∈ U) (n : ℕ) : A ∩ Ici n ∈ U := by
  apply inter_mem hA
  apply hfree
  simpa only [compl_Iio] using (finite_Iio n).compl_mem_cofinite

/-- Every cone with a free-ultrafilter tail is inhabited. -/
theorem cone_nonempty {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    (s : Finset ℕ) {A : Set ℕ} (hA : A ∈ U) : (cone s A).Nonempty := by
  refine ⟨(s : Set ℕ) ∪ (A ∩ Ici (cut s)), ?_, subset_union_left, subset_rfl⟩
  exact (infinite_of_mem hfree (tail_mem hfree hA _)).mono subset_union_right

/-- Cones with the same stem have a common member when both tails belong to one free ultrafilter. -/
theorem cone_inter_nonempty {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    (s : Finset ℕ) {A B : Set ℕ} (hA : A ∈ U) (hB : B ∈ U) :
    (cone s A ∩ cone s B).Nonempty := by
  obtain ⟨X, hX⟩ := cone_nonempty hfree s (inter_mem hA hB)
  exact ⟨X, cone_mono s inter_subset_left hX, cone_mono s inter_subset_right hX⟩

/-- Choosing the next stem point from the tail refines a cone. -/
theorem cone_insert_subset {s : Finset ℕ} {A : Set ℕ} {n : ℕ}
    (hnA : n ∈ A) (hn : cut s ≤ n) : cone (insert n s) A ⊆ cone s A := by
  intro X hX
  refine ⟨hX.1, (by exact subset_trans (by simp) hX.2.1), ?_⟩
  intro m hm
  rcases hX.2.2 hm with hms | hmA
  · rcases Finset.mem_insert.mp hms with rfl | hms
    · exact Or.inr ⟨hnA, hn⟩
    · exact Or.inl hms
  · exact Or.inr ⟨hmA.1, hn.trans ((Nat.le_succ n).trans (by
      simpa only [cut_insert hn, mem_Ici] using hmA.2))⟩

/-- Only the part of a tail at or above the stem cut affects its cone. -/
theorem cone_mono_tail (s : Finset ℕ) {A B : Set ℕ}
    (h : A ∩ Ici (cut s) ⊆ B) : cone s A ⊆ cone s B := by
  intro X hX
  refine ⟨hX.1, hX.2.1, fun n hn ↦ ?_⟩
  rcases hX.2.2 hn with hs | ha
  · exact Or.inl hs
  · exact Or.inr ⟨h ha, ha.2⟩

/-- Every member of a cone has a next point after its finite stem. -/
theorem exists_next_of_mem_cone {s : Finset ℕ} {A X : Set ℕ} (hX : X ∈ cone s A) :
    ∃ n ∈ A, cut s ≤ n ∧ X ∈ cone (insert n s) A := by
  classical
  have hex : ∃ n, n ∈ X ∧ n ∉ s :=
    (hX.1.sdiff s.finite_toSet).nonempty
  let n := Nat.find hex
  have hnX : n ∈ X := (Nat.find_spec hex).1
  have hns : n ∉ s := (Nat.find_spec hex).2
  have hnA : n ∈ A ∩ Ici (cut s) := (hX.2.2 hnX).resolve_left hns
  refine ⟨n, hnA.1, hnA.2, hX.1, ?_, ?_⟩
  · simpa only [Finset.coe_insert, insert_subset_iff] using And.intro hnX hX.2.1
  · intro m hm
    by_cases hms : m ∈ s
    · exact Or.inl (Finset.mem_insert_of_mem hms)
    by_cases hmn : m = n
    · exact Or.inl (hmn ▸ Finset.mem_insert_self n s)
    · right
      have hnm : n ≤ m := Nat.find_min' hex ⟨hm, hms⟩
      have hmA := (hX.2.2 hm).resolve_left hms
      refine ⟨hmA.1, ?_⟩
      rw [mem_Ici, cut_insert hnA.2]
      omega

/-- An infinite member of a cone has arbitrarily long finite extensions of its stem. -/
theorem exists_long_extension {s : Finset ℕ} {A X : Set ℕ} (hX : X ∈ cone s A)
    (k : ℕ) : ∃ t : Finset ℕ, (t : Set ℕ) ⊆ X \ (s : Set ℕ) ∧
      k < cut t ∧ X ∈ cone (s ∪ t) A := by
  classical
  have hex : ∃ n ∈ X, max k (cut s) ≤ n := by
    by_contra! h
    exact hX.1 ((finite_Iio (max k (cut s))).subset h)
  obtain ⟨n, hnX, hkn⟩ := hex
  have hsn : cut s ≤ n := (le_max_right _ _).trans hkn
  have hnns : n ∉ s := fun hn ↦ (not_lt_of_ge hsn) (lt_cut_of_mem hn)
  let t := (Finset.range (n + 1)).filter (fun m ↦ m ∈ X ∧ m ∉ s)
  have hnt : n ∈ t := Finset.mem_filter.mpr
    ⟨Finset.mem_range.mpr (Nat.lt_succ_self _), hnX, hnns⟩
  have hct : cut t = n + 1 := by
    apply le_antisymm
    · exact Finset.sup_le fun m hm ↦ Nat.succ_le_succ
        (Nat.le_of_lt_succ (Finset.mem_range.mp (Finset.mem_filter.mp hm).1))
    · exact Finset.le_sup hnt
  have hcut : cut (s ∪ t) = n + 1 := by
    simp only [cut, Finset.sup_union]
    change max (cut s) (cut t) = n + 1
    rw [hct, max_eq_right (hsn.trans (Nat.le_succ _))]
  have htX : (t : Set ℕ) ⊆ X \ (s : Set ℕ) := fun m hm ↦
    (Finset.mem_filter.mp hm).2
  refine ⟨t, htX, ?_, hX.1, ?_, ?_⟩
  · rw [hct]
    exact Nat.lt_succ_of_le ((le_max_left _ _).trans hkn)
  · simpa only [Finset.coe_union] using union_subset hX.2.1 (htX.trans sdiff_subset)
  · intro m hmX
    by_cases hms : m ∈ s
    · exact Or.inl (Finset.mem_union_left _ hms)
    by_cases hmn : m < n + 1
    · exact Or.inl (Finset.mem_union_right _ (Finset.mem_filter.mpr
        ⟨Finset.mem_range.mpr hmn, hmX, hms⟩))
    · exact Or.inr ⟨((hX.2.2 hmX).resolve_left hms).1, by
        simpa only [hcut, mem_Ici] using le_of_not_gt hmn⟩

/-- A set of infinite subsets is completely Ramsey for an ultrafilter when each
cone has a homogeneous refinement with the same finite stem. -/
def CompletelyRamsey (U : Ultrafilter ℕ) (B : Set (Set ℕ)) : Prop :=
  ∀ s : Finset ℕ, ∀ A ∈ U, ∃ H ∈ U, H ⊆ A ∧
    (cone s H ⊆ B ∨ cone s H ⊆ Bᶜ)

/-- A Ramsey-null set can be avoided by refining the tail of every cone. -/
def RamseyNull (U : Ultrafilter ℕ) (B : Set (Set ℕ)) : Prop :=
  ∀ s : Finset ℕ, ∀ A ∈ U, ∃ H ∈ U, H ⊆ A ∧ cone s H ⊆ Bᶜ

/-- The completely Ramsey property is invariant under complementation. -/
theorem CompletelyRamsey.compl {U : Ultrafilter ℕ} {B : Set (Set ℕ)}
    (hB : CompletelyRamsey U B) : CompletelyRamsey U Bᶜ := by
  intro s A hA
  obtain ⟨H, hH, hHA, h⟩ := hB s A hA
  exact ⟨H, hH, hHA, by simpa only [compl_compl] using h.symm⟩

/-- Ramsey-null sets are completely Ramsey. -/
theorem RamseyNull.completelyRamsey {U : Ultrafilter ℕ} {B : Set (Set ℕ)}
    (hB : RamseyNull U B) : CompletelyRamsey U B := by
  intro s A hA
  obtain ⟨H, hH, hHA, h⟩ := hB s A hA
  exact ⟨H, hH, hHA, Or.inr h⟩

end TopologyByExample.Mathias

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.MathiasDecision
section _Consolidated_014

/-!
# Pure decisions for open partitions

Selective fusion stabilizes every decision that is available at a finite stem.
If a stem remains undecided, its undecided one-point extensions form an
ultrafilter member. A second fusion then handles open partitions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter
namespace TopologyByExample.Mathias
open UltrafilterProperties

/-- A set can be forced at a stem if one ultrafilter tail makes the cone homogeneous
in that set. -/
def CanForce (U : Ultrafilter ℕ) (s : Finset ℕ) (B : Set (Set ℕ)) : Prop :=
  ∃ A ∈ U, cone s A ⊆ B

/-- A stem is undecided if neither colour can be forced there. -/
def Undecided (U : Ultrafilter ℕ) (s : Finset ℕ) (B : Set (Set ℕ)) : Prop :=
  ¬CanForce U s B ∧ ¬CanForce U s Bᶜ

/-- Available decisions at all extensions of a fixed stem can be realized by one tail. -/
theorem exists_stabilizing_tail {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (B : Set (Set ℕ))
    {A : Set ℕ} (hA : A ∈ U) :
    ∃ T ∈ U, T ⊆ A ∩ Ici (cut s) ∧ ∀ t : Finset ℕ, (t : Set ℕ) ⊆ T →
      (CanForce U (s ∪ t) B → cone (s ∪ t) T ⊆ B) ∧
      (CanForce U (s ∪ t) Bᶜ → cone (s ∪ t) T ⊆ Bᶜ) := by
  classical
  have hchoose (D : Set (Set ℕ)) (t : Finset ℕ) :
      ∃ C ∈ U, CanForce U (s ∪ t) D → cone (s ∪ t) C ⊆ D := by
    by_cases h : CanForce U (s ∪ t) D
    · obtain ⟨C, hC, hc⟩ := h
      exact ⟨C, hC, fun _ ↦ hc⟩
    · exact ⟨univ, univ_mem, fun hc ↦ (h hc).elim⟩
  choose P hP hp using hchoose B
  choose N hN hn using hchoose Bᶜ
  obtain ⟨H, hH, _, hHA⟩ := hU.fusion (fun t ↦ P t ∩ N t)
    (fun t ↦ inter_mem (hP t) (hN t))
  let T := H ∩ (A ∩ Ici (cut s))
  have hT : T ∈ U := inter_mem hH (tail_mem hfree hA _)
  refine ⟨T, hT, inter_subset_right, fun t ht ↦ ?_⟩
  have htail : T ∩ Ici (cut (s ∪ t)) ⊆ P t ∩ N t := by
    intro m hm
    apply hHA t (ht.trans inter_subset_left) m hm.1.1
    exact (Finset.sup_mono Finset.subset_union_right).trans hm.2
  exact ⟨fun h ↦ (cone_mono_tail (s ∪ t) (htail.trans inter_subset_left)).trans
      (hp t h),
    fun h ↦ (cone_mono_tail (s ∪ t) (htail.trans inter_subset_right)).trans (hn t h)⟩

/-- If a colour cannot be forced at a stem, its forceable immediate extensions
cannot form an ultrafilter member once available decisions have been stabilized. -/
theorem notMem_forceable_extensions {U : Ultrafilter ℕ} {s t : Finset ℕ}
    {B : Set (Set ℕ)} {T : Set ℕ} (ht : (t : Set ℕ) ⊆ T)
    (hstab : ∀ v : Finset ℕ, (v : Set ℕ) ⊆ T →
      CanForce U (s ∪ v) B → cone (s ∪ v) T ⊆ B)
    (hno : ¬CanForce U (s ∪ t) B) :
    {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ CanForce U (s ∪ insert n t) B} ∉ U := by
  classical
  intro hD
  apply hno
  refine ⟨_, hD, fun X hX ↦ ?_⟩
  obtain ⟨n, hn, _, hnext⟩ := exists_next_of_mem_cone hX
  have hnt : (↑(insert n t) : Set ℕ) ⊆ T := by
    simpa only [Finset.coe_insert, insert_subset_iff] using And.intro hn.1 ht
  have hnextT : X ∈ cone (insert n (s ∪ t)) T :=
    cone_mono (insert n (s ∪ t))
      (A := {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ CanForce U (s ∪ insert n t) B})
      (fun _ h ↦ h.1) hnext
  have he : insert n (s ∪ t) = s ∪ insert n t := by ext; simp
  rw [he] at hnextT
  exact hstab _ hnt hn.2.2 hnextT

/-- At an undecided stem, undecided immediate extensions form an ultrafilter member. -/
theorem undecided_extensions_mem {U : Ultrafilter ℕ} (hfree : (U : Filter ℕ) ≤ cofinite)
    {s t : Finset ℕ} {B : Set (Set ℕ)} {T : Set ℕ} (hT : T ∈ U)
    (ht : (t : Set ℕ) ⊆ T)
    (hstab : ∀ v : Finset ℕ, (v : Set ℕ) ⊆ T →
      (CanForce U (s ∪ v) B → cone (s ∪ v) T ⊆ B) ∧
      (CanForce U (s ∪ v) Bᶜ → cone (s ∪ v) T ⊆ Bᶜ))
    (hno : Undecided U (s ∪ t) B) :
    {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ Undecided U (s ∪ insert n t) B} ∈ U := by
  have hp := Ultrafilter.compl_mem_iff_notMem.mpr
    (notMem_forceable_extensions ht (fun v hv ↦ (hstab v hv).1) hno.1)
  have hn := Ultrafilter.compl_mem_iff_notMem.mpr
    (notMem_forceable_extensions ht (fun v hv ↦ (hstab v hv).2) hno.2)
  filter_upwards [tail_mem hfree hT (cut (s ∪ t)), hp, hn] with n hnt hnp hnn
  exact ⟨hnt.1, hnt.2, fun h ↦ hnp ⟨hnt.1, hnt.2, h⟩,
    fun h ↦ hnn ⟨hnt.1, hnt.2, h⟩⟩

/-- If no decision is possible at the initial stem, a selective tail keeps every
finite extension undecided. -/
theorem exists_all_undecided {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (B : Set (Set ℕ))
    {T : Set ℕ} (hT : T ∈ U)
    (hstab : ∀ v : Finset ℕ, (v : Set ℕ) ⊆ T →
      (CanForce U (s ∪ v) B → cone (s ∪ v) T ⊆ B) ∧
      (CanForce U (s ∪ v) Bᶜ → cone (s ∪ v) T ⊆ Bᶜ))
    (hno : Undecided U s B) :
    ∃ H ∈ U, H ⊆ T ∧ ∀ t : Finset ℕ, (t : Set ℕ) ⊆ H →
      Undecided U (s ∪ t) B := by
  classical
  let E (t : Finset ℕ) : Set ℕ :=
    if (t : Set ℕ) ⊆ T ∧ Undecided U (s ∪ t) B then
      {n | n ∈ T ∧ cut (s ∪ t) ≤ n ∧ Undecided U (s ∪ insert n t) B}
    else T
  have hE (t : Finset ℕ) : E t ∈ U := by
    dsimp [E]
    split_ifs with h
    · exact undecided_extensions_mem hfree hT h.1 hstab h.2
    · exact hT
  obtain ⟨H, hH, _, hHE⟩ := hU.fusion E hE
  refine ⟨H ∩ T, inter_mem hH hT, inter_subset_right, fun t ↦ ?_⟩
  induction t using Finset.induction_on_max with
  | empty => simpa only [Finset.union_empty] using (fun _ ↦ hno)
  | insert n t hmax ih =>
    intro hnt
    have hn : n ∈ H ∩ T := hnt (Finset.mem_insert_self _ _)
    have ht : (t : Set ℕ) ⊆ H ∩ T := fun k hk ↦ hnt (Finset.mem_insert_of_mem hk)
    have htu := ih ht
    have hcut : cut t ≤ n := Finset.sup_le fun k hk ↦ Nat.succ_le_of_lt (hmax k hk)
    have hnE := hHE t (ht.trans inter_subset_left) n hn.1 hcut
    have he : (t : Set ℕ) ⊆ T ∧ Undecided U (s ∪ t) B :=
      ⟨ht.trans inter_subset_right, htu⟩
    simp only [E, ite_eq_left he] at hnE
    exact hnE.2.2

/-- A prefix-open family has arbitrarily long finite initial segments which
already determine membership of every infinite extension. -/
def PrefixOpen (B : Set (Set ℕ)) : Prop :=
  ∀ X ∈ B, X.Infinite → ∀ k : ℕ, ∃ t : Finset ℕ,
    X ∈ cone t univ ∧ k ≤ cut t ∧ cone t univ ⊆ B

/-- A pure decision exists if every positive member of a cone has a finite
extension at which the positive colour can be forced. -/
theorem canForce_or_compl_of_local {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) (s : Finset ℕ) (B : Set (Set ℕ))
    {A : Set ℕ} (hA : A ∈ U)
    (hlocal : ∀ X ∈ cone s A, X ∈ B → ∃ t : Finset ℕ,
      (t : Set ℕ) ⊆ X \ (s : Set ℕ) ∧ CanForce U (s ∪ t) B) :
    CanForce U s B ∨ CanForce U s Bᶜ := by
  classical
  by_contra! hno
  obtain ⟨T, hT, hTA, hstab⟩ := exists_stabilizing_tail hU hfree s B hA
  obtain ⟨H, hH, hHT, hHu⟩ := exists_all_undecided hU hfree s B hT hstab hno
  have hnot : ¬cone s H ⊆ Bᶜ := fun h ↦ hno.2 ⟨H, hH, h⟩
  obtain ⟨X, hX, hXB⟩ := Set.not_subset.mp hnot
  have hXB : X ∈ B := not_not.mp hXB
  obtain ⟨t, htX, htB⟩ := hlocal X (cone_mono s
    (hHT.trans (hTA.trans inter_subset_left)) hX) hXB
  have htH : (t : Set ℕ) ⊆ H := by
    intro n hn
    exact ((hX.2.2 (htX hn).1).resolve_left (htX hn).2).1
  exact (hHu t htH).1 htB

/-- Prefix-open partitions have pure decisions for selective free ultrafilters. -/
theorem PrefixOpen.completelyRamsey {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : Set (Set ℕ)} (hB : PrefixOpen B) :
    CompletelyRamsey U B := by
  classical
  intro s A hA
  obtain ⟨T, hT, hTA, hstab⟩ := exists_stabilizing_tail hU hfree s B hA
  have hdec : CanForce U s B ∨ CanForce U s Bᶜ := by
    by_contra! hno
    obtain ⟨H, hH, _, hHu⟩ := exists_all_undecided hU hfree s B hT hstab hno
    have hnot : ¬cone s H ⊆ Bᶜ := fun h ↦ hno.2 ⟨H, hH, h⟩
    obtain ⟨X, hX, hXB⟩ := Set.not_subset.mp hnot
    have hXB : X ∈ B := not_not.mp hXB
    obtain ⟨t, htX, hst, htB⟩ := hB X hXB hX.1 (cut s)
    have hstsub : s ⊆ t := by
      intro n hn
      rcases htX.2.2 (hX.2.1 hn) with hnt | hnt
      · exact hnt
      · exact False.elim (not_le_of_gt ((lt_cut_of_mem hn).trans_le hst) hnt.2)
    have htsH : (↑(t \ s) : Set ℕ) ⊆ H := by
      intro n hn
      have hh := Finset.mem_sdiff.mp hn
      exact ((hX.2.2 (htX.2.1 hh.1)).resolve_left hh.2).1
    have htu := hHu (t \ s) htsH
    have he : s ∪ (t \ s) = t := Finset.union_sdiff_of_subset hstsub
    rw [he] at htu
    exact htu.1 ⟨univ, univ_mem, htB⟩
  refine ⟨T, hT, hTA.trans inter_subset_left, ?_⟩
  have hs := hstab ∅ (by simp)
  simp only [Finset.union_empty] at hs
  exact hdec.imp hs.1 hs.2

end TopologyByExample.Mathias

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.SeparableCompression
section _Consolidated_015

/-!
# Separable metrizable compressions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Cardinal Function Set

namespace TopologyByExample

/-- Some coarser topology on the space is both separable and metrizable. -/
class SeparableCompression (X : Type*) [τ : TopologicalSpace X] : Prop where
  /-- The compression topology and its properties. -/
  exists_topology : ∃ t : TopologicalSpace X, τ ≤ t ∧ @MetrizableSpace X t ∧ @SeparableSpace X t

variable {X Y : Type*} [τ : TopologicalSpace X] [σ : TopologicalSpace Y]

namespace SeparableCompression

private theorem second_countable [MetrizableSpace X] [SeparableSpace X] :
    SecondCountableTopology X := by
  let := pseudoMetrizableSpaceUniformity X
  have := pseudoMetrizableSpaceUniformity_countably_generated X
  exact UniformSpace.secondCountable_of_separable X

private theorem of_homeomorph (e : X ≃ₜ Y) [h : SeparableCompression X] :
    SeparableCompression Y := by
  obtain ⟨t, ht, hm, hs⟩ := h.exists_topology
  let := τ
  let f : Y → X := e.symm
  have hf : Function.Injective f := e.symm.injective
  refine ⟨⟨t.induced e.symm, ?_, ?_⟩⟩
  · rw [← coinduced_le_iff_le_induced, e.symm.coinduced_eq]
    exact ht
  · let : TopologicalSpace X := t
    let : TopologicalSpace Y := t.induced f
    have he : IsEmbedding f := ⟨⟨rfl⟩, hf⟩
    have := @second_countable X t hm hs
    have := he.isInducing.secondCountableTopology
    exact ⟨he.metrizableSpace, inferInstance⟩

/-- A separable metrizable compression witnesses submetrizability. -/
theorem submetrizable [h : SeparableCompression X] : SubmetrizableSpace X := by
  obtain ⟨t, ht, hm, _⟩ := h.exists_topology
  let := τ
  exact ⟨t, ht, hm⟩

/-- A coarser topology preserves separability. -/
theorem of_separable [h : SubmetrizableSpace X] [SeparableSpace X] :
    SeparableCompression X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  exact ⟨t, ht, hm, @DenseRange.separableSpace X X τ _ t id
    (@Surjective.denseRange X t X id surjective_id) hc⟩

/-- A coarser topology preserves Lindelöfness, which implies separability for metric spaces. -/
theorem of_lindelof [h : SubmetrizableSpace X] [LindelofSpace X] :
    SeparableCompression X := by
  obtain ⟨t, ht, hm⟩ := h.exists_metrizable_le
  have hc := @continuous_id_of_le X τ t ht
  let := τ
  refine ⟨t, ht, hm, ?_⟩
  have := @LindelofSpace.of_continuous_surjective X X τ t id _ hc surjective_id
  let : TopologicalSpace X := t
  infer_instance

/-- Coding a point by the basic sets containing it gives the continuum bound. -/
theorem cardinality {Z : Type*} [TopologicalSpace Z] [h : SeparableCompression Z] :
    #Z ≤ 𝔠 := by
  obtain ⟨t, _, hm, hs⟩ := h.exists_topology
  let : TopologicalSpace Z := t
  have := @second_countable Z t hm hs
  obtain ⟨B, hB, _, hb⟩ := exists_countable_basis Z
  let : Countable B := hB.to_subtype
  let code : Z → Set B := fun x ↦ {U | x ∈ (U : Set Z)}
  have hi : Injective code := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, hu, hx, hsub⟩ := hb.mem_nhds_iff.mp (isOpen_compl_singleton.mem_nhds hne)
    exact hsub ((Set.ext_iff.mp hxy ⟨U, hu⟩).mp hx) rfl
  calc
    #Z ≤ #(Set B) := mk_le_of_injective hi
    _ = 2 ^ #B := mk_set
    _ ≤ 2 ^ ℵ₀ := power_le_power_left two_ne_zero mk_le_aleph0
    _ = 𝔠 := two_power_aleph0

end SeparableCompression

/-- Existence of a separable metrizable compression is invariant under homeomorphism. -/
theorem Homeomorph.separableCompression_iff (e : X ≃ₜ Y) :
    SeparableCompression X ↔ SeparableCompression Y :=
  ⟨fun _ ↦ SeparableCompression.of_homeomorph e,
    fun _ ↦ SeparableCompression.of_homeomorph e.symm⟩

end TopologyByExample

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.SeparableSubspace
section _Consolidated_016

/-!
# A separable subspace from a countable set dense in it

* `TopologyByExample.separableSpace_of_subset_closure`: a set that contains a countable set
  whose closure contains it is separable as a subspace.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A set `S` with a countable subset `D` such that `S ⊆ closure D` is separable as a
subspace. -/
theorem separableSpace_of_subset_closure {S D : Set X} (hD : D.Countable) (hDS : D ⊆ S)
    (h : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hD.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff, Subtype.image_preimage_coe, inter_eq_right.2 hDS]
  exact h

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.SeparatedSets
section _Consolidated_017

/-!
# Uniformly separated sets in metric spaces

A set `s` in a metric space is *`ε`-separated* if any two of its distinct points are at distance at
least `ε > 0`. Such a set is closed and discrete; if it is infinite, it lies in no compact set; and
if it is indexed injectively by the real line, it is a closed discrete set of cardinality `𝔠`.

## Main statements

* `TopologyByExample.isDiscrete_of_pairwise_le_dist`: a separated set is discrete.
* `TopologyByExample.not_subset_isCompact_of_pairwise_le_dist`: an infinite separated set lies in
  no compact set.
* `TopologyByExample.exists_closed_discrete_continuum_le_of_pairwise_le_dist`: an injective
  separated family indexed by `ℝ` gives a closed discrete set of cardinality `𝔠`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [MetricSpace X]

/-- A set whose distinct points are at distance at least `ε > 0` from each other is discrete. -/
theorem isDiscrete_of_pairwise_le_dist {s : Set X} {ε : ℝ} (hε : 0 < ε)
    (hs : s.Pairwise fun x y ↦ ε ≤ dist x y) : IsDiscrete s := by
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
  intro x
  refine Metric.isOpen_singleton_iff.2 ⟨ε, hε, fun y hy ↦ ?_⟩
  by_contra hne
  exact (hs y.property x.property (Subtype.coe_ne_coe.2 hne)).not_gt hy

/-- An infinite set whose distinct points are at distance at least `ε > 0` from each other lies in
no compact set. -/
theorem not_subset_isCompact_of_pairwise_le_dist {s K : Set X} {ε : ℝ} (hε : 0 < ε)
    (hs : s.Pairwise fun x y ↦ ε ≤ dist x y) (hinf : s.Infinite) (hK : IsCompact K) :
    ¬s ⊆ K := fun hsK ↦
  hinf ((hK.of_isClosed_subset (Metric.isClosed_of_pairwise_le_dist hε hs) hsK).finite
    (isDiscrete_of_pairwise_le_dist hε hs))

/-- If `f : ℝ → Y` is injective and its values are at distance at least `ε > 0` from each other,
then its range is a closed discrete set of cardinality `𝔠`. (The space is in the lowest universe,
where `𝔠` is the cardinality of `ℝ`.) -/
theorem exists_closed_discrete_continuum_le_of_pairwise_le_dist {Y : Type} [MetricSpace Y]
    {f : ℝ → Y} {ε : ℝ}
    (hε : 0 < ε) (hf : Function.Injective f) (hd : ∀ s t, s ≠ t → ε ≤ dist (f s) (f t)) :
    ∃ s : Set Y, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  have hs : (range f).Pairwise fun x y ↦ ε ≤ dist x y := by
    rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    exact hd s t fun h ↦ hst (h ▸ rfl)
  refine ⟨range f, Metric.isClosed_of_pairwise_le_dist hε hs,
    isDiscrete_of_pairwise_le_dist hε hs, ?_⟩
  rw [mk_range_eq f hf, mk_real]

/-! ### Two families of points in the plane -/

section Complex

open Complex

/-- The points `c + (c / (n + 1)) i`, for `c > 0`, have norm between `c` and `2 c`. -/
theorem norm_bounds_seq {c : ℝ} (hc : 0 < c) (n : ℕ) :
    c ≤ ‖((c : ℂ) + (c / (n + 1) : ℝ) * I)‖ ∧ ‖((c : ℂ) + (c / (n + 1) : ℝ) * I)‖ ≤ 2 * c := by
  have hre := Complex.abs_re_le_norm ((c : ℂ) + (c / (n + 1) : ℝ) * I)
  have hle := Complex.norm_le_abs_re_add_abs_im ((c : ℂ) + (c / (n + 1) : ℝ) * I)
  have h1 : c / (n + 1) ≤ c := div_le_self hc.le (by linarith [n.cast_nonneg (α := ℝ)])
  have h2 : 0 < c / (n + 1) := by positivity
  simp only [add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one, sub_self,
    add_zero, add_im, mul_im, zero_add] at hre hle
  rw [abs_of_pos hc] at hre hle
  rw [abs_of_pos h2] at hle
  exact ⟨hre, by linarith⟩

/-- The points `c + (c / (n + 1)) i`, for `c > 0`, are distinct. -/
theorem injective_seq {c : ℝ} (hc : 0 < c) :
    Function.Injective fun n : ℕ ↦ ((c : ℂ) + (c / (n + 1) : ℝ) * I) := by
  intro m n h
  have := congrArg Complex.im h
  simp only [add_im, ofReal_im, mul_im, ofReal_re, I_im, mul_one, I_re, mul_zero, add_zero,
    zero_add] at this
  rw [div_eq_div_iff (by positivity) (by positivity)] at this
  have : (m : ℝ) = n := by
    have h3 : c * ((m : ℝ) + 1 - (n + 1)) = 0 := by linarith
    rcases mul_eq_zero.1 h3 with h | h
    · exact absurd h hc.ne'
    · linarith
  exact_mod_cast this

/-- The points `1 + t i` have norm at least `1`. -/
theorem one_le_norm_one_add_mul_I (t : ℝ) : 1 ≤ ‖(1 + t * I : ℂ)‖ := by
  have := Complex.abs_re_le_norm (1 + t * I)
  simpa using this

/-- The points `1 + t i`, for real `t`, are distinct. -/
theorem injective_one_add_mul_I : Function.Injective fun t : ℝ ↦ (1 + t * I : ℂ) := fun s t h ↦ by
  have := congrArg Complex.im h
  simpa using this

end Complex

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.ShrinkingPatch
section _Consolidated_018

/-!
# Patching homeomorphisms on shrinking sets

At a moved point the patch agrees locally with one map. At a common fixed
point continuity reduces to finitely many maps and a tail estimate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function

variable {X : Type*} [TopologicalSpace X] {U : ℕ → Set X} {f : ℕ → X ≃ₜ X}

private noncomputable def patchMap (U : ℕ → Set X) (f : ℕ → X ≃ₜ X) (x : X) : X :=
  open Classical in
  if h : ∃ n, x ∈ U n then f h.choose x else x

private theorem patchMap_apply (hd : Pairwise (Disjoint on U)) (f : ℕ → X ≃ₜ X)
    {n : ℕ} {x : X} (hx : x ∈ U n) : patchMap U f x = f n x := by
  have h : ∃ n, x ∈ U n := ⟨n,hx⟩
  have e : h.choose = n := by
    by_contra hn
    exact disjoint_left.mp (hd hn) h.choose_spec hx
  rw [patchMap, dite_eq_left h, e]

private theorem patchMap_fixed {x : X} (h : ∀ n, f n x = x) : patchMap U f x = x := by
  unfold patchMap
  split
  · exact h _
  · rfl

private theorem maps_patch_piece (hf : ∀ n x, x ∉ U n → f n x = x)
    (n : ℕ) : MapsTo (f n) (U n) (U n) := by
  intro x hx
  by_contra hn
  exact hn (((f n).injective (hf n _ hn)).symm ▸ hx)

private theorem leftInverse_patchMap (hd : Pairwise (Disjoint on U))
    (hf : ∀ n x, x ∉ U n → f n x = x) :
    LeftInverse (patchMap U fun n ↦ (f n).symm) (patchMap U f) := by
  intro x
  by_cases h : ∃ n, x ∈ U n
  · obtain ⟨n,hx⟩ := h
    rw [patchMap_apply hd f hx, patchMap_apply hd _ (maps_patch_piece hf n hx)]
    exact (f n).symm_apply_apply x
  simp [patchMap, h]

private theorem continuous_patchMap [T2Space X] (p : X)
    (hd : Pairwise (Disjoint on U)) (hp : ∀ n, p ∉ U n)
    (ht : ∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V)
    (hf : ∀ n x, x ∉ U n → f n x = x) : Continuous (patchMap U f) := by
  refine continuous_iff_continuousAt.mpr fun x ↦ ?_
  by_cases h : x ≠ p ∧ ∃ n, f n x ≠ x
  · obtain ⟨-, n, hn⟩ := h
    apply (f n).continuous.continuousAt.congr
    filter_upwards [(isOpen_ne_fun (f n).continuous continuous_id).mem_nhds hn] with y hy
    have hny : y ∈ U n := by
      by_contra hh
      exact hy (hf n y hh)
    exact (patchMap_apply hd f hny).symm
  have hx (n : ℕ) : f n x = x := by
    by_cases e : x = p
    · subst x
      exact hf n p (hp n)
    by_contra he
    exact h ⟨e,n,he⟩
  rw [ContinuousAt, patchMap_fixed hx]
  refine tendsto_def.mpr fun V hv ↦ ?_
  have htail : ∃ N : ℕ, ∀ᶠ y in 𝓝 x, ∀ n ≥ N, y ∈ U n → f n y ∈ V := by
    by_cases e : x = p
    · subst x
      obtain ⟨N,hN⟩ := eventually_atTop.1 (ht V hv)
      exact ⟨N, Eventually.of_forall fun _ n hn hy ↦ hN n hn (maps_patch_piece hf n hy)⟩
    obtain ⟨A,B,ha,hb,hxa,hpb,hd'⟩ := t2_separation e
    obtain ⟨N,hN⟩ := eventually_atTop.1 (ht B (hb.mem_nhds hpb))
    refine ⟨N, ?_⟩
    filter_upwards [ha.mem_nhds hxa] with y hy n hn hny
    exact (disjoint_left.mp hd' hy (hN n hn hny)).elim
  obtain ⟨N,hN⟩ := htail
  have hhead : ∀ᶠ y in 𝓝 x, ∀ n ∈ Iio N, f n y ∈ V :=
    (eventually_all_finite (finite_Iio N)).mpr fun n _ ↦
      ((f n).continuous.tendsto x).eventually (by rwa [hx n])
  filter_upwards [hv, hhead, hN] with y hy he hl
  change patchMap U f y ∈ V
  unfold patchMap
  split
  next h' =>
    rcases lt_or_ge h'.choose N with hn | hn
    · exact he _ hn
    · exact hl _ hn h'.choose_spec
  exact hy

/-- Homeomorphisms supported on pairwise disjoint sets shrinking to an exterior point
can be patched together, even when the sets are not open. -/
theorem exists_shrinking_patch [T2Space X] (p : X) (U : ℕ → Set X)
    (hd : Pairwise (Disjoint on U)) (hp : ∀ n, p ∉ U n)
    (ht : ∀ V ∈ 𝓝 p, ∀ᶠ n in atTop, U n ⊆ V)
    (f : ℕ → X ≃ₜ X) (hf : ∀ n x, x ∉ U n → f n x = x) :
    ∃ g : X ≃ₜ X, ∀ n, EqOn g (f n) (U n) := by
  have hs : ∀ n x, x ∉ U n → (f n).symm x = x :=
    fun n x hx ↦ (f n).symm_apply_eq.mpr (hf n x hx).symm
  exact ⟨{
    toFun := patchMap U f
    invFun := patchMap U fun n ↦ (f n).symm
    left_inv := leftInverse_patchMap hd hf
    right_inv := leftInverse_patchMap hd (f := fun n ↦ (f n).symm) hs
    continuous_toFun := continuous_patchMap p hd hp ht hf
    continuous_invFun := continuous_patchMap p hd hp ht (f := fun n ↦ (f n).symm) hs
  }, fun _ _ hx ↦ patchMap_apply hd f hx⟩

end TopologyByExample.HomeoGroups

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.SiblingComposition
section _Consolidated_019

/-!
# Sibling pairs obstruct continuity of composition

A family of homeomorphisms indexed by tree nodes tends to the identity
along every path. If composition were continuous, sufficiently late nodes
on each path could be composed in pairs without sending a point of a
given compact set K to a fixed point x outside K. But some such pair
consists of siblings, whose composition does precisely that.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Topology Filter TopologyByExample.Spaces

namespace TopologyByExample.HomeoGroups

variable {X : Type} [TopologicalSpace X] [T1Space X]

/-- Joint continuity along each path forces convergence in the compact-open
topology. A sibling collision then contradicts continuity of composition. -/
theorem notCog_of_siblings (x : X) (K : Set X) (hk : IsCompact K) (hn : x ∉ K)
    (f : ℕ → X ≃ₜ X)
    (hc : ∀ p : Incidence.Tree.Path, Continuous (fun a : OnePoint ℕ × X ↦
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2))
    (hbad : ∀ i j, (i, j) ∈ Incidence.Tree.Bad → ((f i).trans (f j)).symm x ∈ K) :
    ¬ CompactOpenHomeoGroup X := by
  intro h
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  let e := Homeomorph.refl X
  let B := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g K {x}ᶜ}
  have ho : IsOpen B :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hk isClosed_singleton.isOpen_compl).preimage
      continuous_induced_dom
  have he : e.trans e ∈ B := by
    change MapsTo (fun y : X ↦ y) K {x}ᶜ
    exact fun y hy hxy ↦ hn ((show y = x from hxy) ▸ hy)
  have hm : (fun z : (X ≃ₜ X) × (X ≃ₜ X) ↦ z.1.trans z.2) ⁻¹' B ∈ 𝓝 (e, e) :=
    h.continuous_comp.continuousAt (ho.mem_nhds he)
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp hm
  have tail (p : Incidence.Tree.Path) : ∀ᶠ n in atTop, f (Incidence.Tree.node p n) ∈ U ∩ V := by
    let F (a : OnePoint ℕ) := a.elim e (fun n ↦ f (Incidence.Tree.node p n))
    have cont : Continuous F := continuous_induced_rng.mpr
      (ContinuousMap.continuous_of_continuous_uncurry _ (hc p))
    have ht := OnePoint.tendsto_coe_infty (X := ℕ)
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop] at ht
    exact ((cont.tendsto OnePoint.infty).comp ht) (inter_mem hu hv)
  choose N hN using fun p ↦ eventually_atTop.mp (tail p)
  obtain ⟨p, q, n, hp, hq, hb⟩ := Incidence.Tree.collision N
  let g := (f (Incidence.Tree.node p n)).trans (f (Incidence.Tree.node q n))
  have hg : MapsTo g K {x}ᶜ := hsub
    (show (f (Incidence.Tree.node p n), f (Incidence.Tree.node q n)) ∈ U ×ˢ V from
      ⟨(hN p n hp).1, (hN q n hq).2⟩)
  exact hg (hbad _ _ hb) (g.apply_symm_apply x)

/-- The same obstruction persists on taking a product with any nonempty
T₁ space, by fixing the first coordinate. -/
theorem notCog_of_siblings_prod (x : X) (K : Set X) (hk : IsCompact K) (hn : x ∉ K)
    (f : ℕ → X ≃ₜ X)
    (hc : ∀ p : Incidence.Tree.Path, Continuous (fun a : OnePoint ℕ × X ↦
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2))
    (hbad : ∀ i j, (i, j) ∈ Incidence.Tree.Bad → ((f i).trans (f j)).symm x ∈ K)
    (Y : Type) [TopologicalSpace Y] [T1Space Y] [Nonempty Y] :
    ¬ CompactOpenHomeoGroup (Y × X) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine notCog_of_siblings (y, x) ({y} ×ˢ K) (isCompact_singleton.prod hk)
    (fun h ↦ hn h.2) (fun n ↦ (Homeomorph.refl Y).prodCongr (f n)) ?_
    (fun i j h ↦ ⟨rfl, hbad i j h⟩)
  intro p
  have h : Continuous (fun a : OnePoint ℕ × (Y × X) ↦ (a.2.1,
      (a.1.elim (Homeomorph.refl X) (fun n ↦ f (Incidence.Tree.node p n))) a.2.2)) :=
    continuous_snd.fst.prodMk ((hc p).comp (continuous_fst.prodMk continuous_snd.snd))
  apply h.congr
  rintro ⟨a, z⟩
  cases a using OnePoint.rec <;> rfl

end TopologyByExample.HomeoGroups

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.SierpinskiProduct
section _Consolidated_020

/-!
# Products with the Sierpiński space

Let `X` be a nontrivial arc connected rigid T₁ space, and give `Prop` the Sierpiński topology,
in which `{True}` is the only nontrivial open set. The product `X × Prop` is
* arc connected: two points with distinct first coordinates are joined by an arc of `X` together
  with a suitable open set of parameters on which the second coordinate is `True`, and the two
  points over a single `a : X` are joined by running out along an arc of `X` with second
  coordinate `True` and back with second coordinate `False`;
* rigid: the closed points are exactly the points `(x, False)`, so every autohomeomorphism
  restricts to an autohomeomorphism of `X`, hence fixes these points, and then it fixes the
  points `(x, True)` because it preserves specialisation;
* not semiregular: a regular open set containing `(x, True)` also contains `(x, False)`, so the
  open set of points with second coordinate `True` contains no regular open neighbourhood of
  `(x, True)`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.SierpinskiProduct

variable {X : Type*} [TopologicalSpace X]

/-- In the Sierpiński space `Prop`, the point `True` specialises to every point. -/
theorem true_specializes (p : Prop) : True ⤳ p := by
  rw [Specializes, nhds_true]
  by_cases hp : p
  · rw [eq_true hp, nhds_true]
  · rw [eq_false hp, nhds_false]
    exact le_top

/-- In `X × Prop`, the point `(x, True)` specialises to `(x, p)`. -/
theorem specializes_true (x : X) (p : Prop) : (x, True) ⤳ (x, p) :=
  specializes_prod.2 ⟨specializes_rfl, true_specializes p⟩

/-- A point of `X × Prop` over a closed point of `X` is closed exactly when its second
coordinate is `False`. -/
theorem isClosed_singleton_iff [T1Space X] (z : X × Prop) :
    IsClosed ({z} : Set (X × Prop)) ↔ ¬z.2 := by
  obtain ⟨x, p⟩ := z
  change _ ↔ ¬p
  constructor
  · intro hz hp
    have hmem : (x, False) ∈ closure ({(x, p)} : Set (X × Prop)) := by
      rw [eq_true hp]
      exact specializes_iff_mem_closure.1 (specializes_true x False)
    rw [hz.closure_eq] at hmem
    have := congrArg Prod.snd hmem
    simp only at this
    exact (this ▸ hp)
  · intro hp
    have hF : IsClosed ({False} : Set Prop) := by
      have : ({False} : Set Prop) = {True}ᶜ := by
        ext q
        simp
      rw [this]
      exact isOpen_singleton_true.isClosed_compl
    have : ({(x, p)} : Set (X × Prop)) = {x} ×ˢ {False} := by
      rw [singleton_prod_singleton, eq_false hp]
    rw [this]
    exact isClosed_singleton.prod hF

/-- The point `(x, False)` of `X × Prop` is closed. -/
theorem isClosed_singleton_false [T1Space X] (x : X) : IsClosed ({(x, False)} : Set (X × Prop)) :=
  (isClosed_singleton_iff (x, False)).2 id

/-- The second coordinate of the image of `(x, False)` under an autohomeomorphism is `False`. -/
theorem snd_apply_false [T1Space X] (h : X × Prop ≃ₜ X × Prop) (x : X) : ¬(h (x, False)).2 := by
  rw [← isClosed_singleton_iff, ← image_singleton, h.isClosed_image]
  exact isClosed_singleton_false x

/-- An autohomeomorphism of `X × Prop` induces a self-map of `X` on the closed points. -/
def baseMap (h : X × Prop ≃ₜ X × Prop) (x : X) : X := (h (x, False)).1

/-- An autohomeomorphism of `X × Prop` maps `(x, False)` to `(baseMap h x, False)`. -/
theorem apply_false [T1Space X] (h : X × Prop ≃ₜ X × Prop) (x : X) :
    h (x, False) = (baseMap h x, False) :=
  Prod.ext rfl (eq_false (snd_apply_false h x))

/-- The base map of the inverse is a right inverse of the base map. -/
theorem baseMap_symm [T1Space X] (h : X × Prop ≃ₜ X × Prop) (x : X) :
    baseMap h (baseMap h.symm x) = x := by
  have h1 := apply_false h.symm x
  have h2 : h (baseMap h.symm x, False) = (x, False) := by
    rw [← h1, Homeomorph.apply_symm_apply]
  exact congrArg Prod.fst ((apply_false h _).symm.trans h2)

/-- The base map of an autohomeomorphism is continuous. -/
theorem continuous_baseMap (h : X × Prop ≃ₜ X × Prop) : Continuous (baseMap h) :=
  continuous_fst.comp (h.continuous.comp (continuous_id.prodMk continuous_const))

/-- The autohomeomorphism of `X` induced by an autohomeomorphism of `X × Prop`. -/
def baseHomeomorph [T1Space X] (h : X × Prop ≃ₜ X × Prop) : X ≃ₜ X where
  toFun := baseMap h
  invFun := baseMap h.symm
  left_inv x := by
    have := baseMap_symm h.symm x
    rwa [Homeomorph.symm_symm] at this
  right_inv x := baseMap_symm h x
  continuous_toFun := continuous_baseMap h
  continuous_invFun := continuous_baseMap h.symm

/-- If `X` is a rigid T₁ space, then so is `X × Prop`. -/
theorem rigidSpace [T1Space X] [RigidSpace X] : RigidSpace (X × Prop) := by
  refine ⟨fun h ↦ ?_⟩
  have hbase : ∀ x, baseMap h x = x := fun x ↦
    DFunLike.congr_fun (RigidSpace.out (baseHomeomorph h)) x
  have hfalse : ∀ x, h (x, False) = (x, False) := fun x ↦ by rw [apply_false, hbase]
  have htrue : ∀ x, h (x, True) = (x, True) := by
    intro x
    rcases hz : h (x, True) with ⟨y, s⟩
    have hsp := (specializes_true x False).map h.continuous
    rw [hz, hfalse] at hsp
    have hyx : y = x := (specializes_prod.1 hsp).1.eq
    subst hyx
    by_cases hs : s
    · rw [eq_true hs]
    · exfalso
      have : h (y, True) = h (y, False) := by rw [hz, hfalse, eq_false hs]
      have := congrArg Prod.snd (h.injective this)
      simp only at this
      exact this ▸ trivial
  ext z
  · obtain ⟨x, p⟩ := z
    by_cases hp : p
    · rw [eq_true hp, htrue]; rfl
    · rw [eq_false hp, hfalse]; rfl
  · obtain ⟨x, p⟩ := z
    by_cases hp : p
    · rw [eq_true hp, htrue]; rfl
    · rw [eq_false hp, hfalse]; rfl

/-- `X × Prop` is not semiregular when `X` is nonempty. -/
theorem not_semiregularSpace [Nonempty X] : ¬SemiregularSpace (X × Prop) := by
  intro hX
  obtain ⟨x⟩ := ‹Nonempty X›
  have hU : IsOpen {z : X × Prop | z.2} := continuous_Prop.1 continuous_snd
  obtain ⟨R, hR, hxR, hRU⟩ :=
    hX.isTopologicalBasis.exists_subset_of_mem_open (a := (x, True)) trivial hU
  have hR' : interior (closure R) = R := hR
  set V : Set X := {y | (y, True) ∈ R}
  have hRopen : IsOpen R := hR' ▸ isOpen_interior
  have hV : IsOpen V := hRopen.preimage (continuous_id.prodMk continuous_const)
  have hsub : V ×ˢ (univ : Set Prop) ⊆ closure R := by
    rintro ⟨y, p⟩ ⟨hy, -⟩
    exact closure_mono (singleton_subset_iff.2 (show (y, True) ∈ R from hy))
      (specializes_iff_mem_closure.1 (specializes_true y p))
  have hmem : (x, False) ∈ R := by
    rw [← hR']
    exact interior_maximal hsub (hV.prod isOpen_univ) ⟨hxR, mem_univ _⟩
  exact hRU hmem

/-- The tent map `t ↦ 1 - |1 - 2t|` of the unit interval. -/
noncomputable def tent (t : I) : I :=
  ⟨1 - |1 - 2 * (t : ℝ)|, by
    have h0 := t.property.1
    have h1 := t.property.2
    constructor
    · have : |1 - 2 * (t : ℝ)| ≤ 1 := abs_le.2 ⟨by linarith, by linarith⟩
      linarith
    · linarith [abs_nonneg (1 - 2 * (t : ℝ))]⟩

/-- The tent map is continuous. -/
theorem continuous_tent : Continuous tent :=
  Continuous.subtype_mk (continuous_const.sub
    ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).abs)) _

/-- The point `(a, True)` of `X × Prop` is joined to `(a, False)` by an injective path. -/
theorem exists_injective_path_true_false [Nontrivial X] [InjectivelyPathConnectedSpace X] (a : X) :
    ∃ p : Path ((a, True) : X × Prop) (a, False), Function.Injective p := by
  obtain ⟨c, hc⟩ := exists_ne a
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path a c hc.symm
  have hs : Continuous fun t : I ↦ (t : ℝ) < 1 / 2 :=
    continuous_Prop.2 (isOpen_lt continuous_subtypeVal continuous_const)
  refine ⟨{ toFun := fun t ↦ (γ (tent t), (t : ℝ) < 1 / 2)
            continuous_toFun := (γ.continuous.comp continuous_tent).prodMk hs
            source' := ?_
            target' := ?_ }, ?_⟩
  · have : tent 0 = 0 := by ext; simp [tent]
    norm_num [this]
  · have : tent 1 = 0 := by ext; norm_num [tent]
    norm_num [this]
  · intro t u htu
    obtain ⟨h1, h2'⟩ := Prod.mk.inj htu
    have h2 := iff_of_eq h2'
    have h3 := congrArg Subtype.val (hγ h1)
    simp only [tent] at h3
    ext
    by_cases ht : (t : ℝ) < 1 / 2
    · have hu : (u : ℝ) < 1 / 2 := h2.1 ht
      rw [abs_of_pos (by linarith), abs_of_pos (by linarith)] at h3
      linarith
    · have hu : ¬(u : ℝ) < 1 / 2 := fun hu ↦ ht (h2.2 hu)
      rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith)] at h3
      linarith

/-- If `X` is a nontrivial arc connected space, then so is `X × Prop`. -/
theorem injectivelyPathConnectedSpace [Nontrivial X] [InjectivelyPathConnectedSpace X] :
    InjectivelyPathConnectedSpace (X × Prop) := by
  refine ⟨fun ⟨a, p⟩ ⟨b, q⟩ hne ↦ ?_⟩
  by_cases hab : a = b
  · subst hab
    have hpq : p ≠ q := fun h ↦ hne (by rw [h])
    by_cases hp : p
    · have hq : ¬q := fun hq ↦ hpq (by rw [eq_true hp, eq_true hq])
      rw [eq_true hp, eq_false hq]
      exact exists_injective_path_true_false a
    · have hq : q := by
        by_contra hq
        exact hpq (by rw [eq_false hp, eq_false hq])
      rw [eq_false hp, eq_true hq]
      obtain ⟨γ, hγ⟩ := exists_injective_path_true_false (X := X) a
      refine ⟨γ.symm, fun t u htu ↦ ?_⟩
      rw [Path.symm_apply, Path.symm_apply] at htu
      simpa using congrArg σ (hγ htu)
  · obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    have hs : Continuous fun t : I ↦ (t ≠ 0 ∨ p) ∧ (t ≠ 1 ∨ q) :=
      continuous_Prop.2 ((isOpen_ne.union isOpen_const).inter (isOpen_ne.union isOpen_const))
    refine ⟨{ toFun := fun t ↦ (γ t, (t ≠ 0 ∨ p) ∧ (t ≠ 1 ∨ q))
              continuous_toFun := γ.continuous.prodMk hs
              source' := ?_
              target' := ?_ }, ?_⟩
    · simp
    · simp
    · intro t u htu
      exact hγ (congrArg Prod.fst htu)

end TopologyByExample.SierpinskiProduct

end

end _Consolidated_020
