/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.MetricSpace.ProperSpace
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle03
public import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle13
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle01
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.General.Bundle02
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle06
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Spaces.RealAndMetric.Bundle02
public import TopologyByExample.Spaces.GroupsAndActions.Bundle06
public import TopologyByExample.Spaces.General.Bundle15
public import TopologyByExample.Theorems.CompactHausdorff.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle05
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle04
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.SetTheoretic.Bundle07

/-!
# `TopologyByExample.Theorems.Connectedness.Bundle06`

Consolidated from 18 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.ConnectedUltranormal
section _Consolidated_001

/-!
# Connected ultranormal spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- A clopen separator for disjoint point closures would disconnect the space. -/
theorem ultraconnected_of_connected_ultranormal {X : Type*} [TopologicalSpace X]
    [PreconnectedSpace X] [UltranormalSpace X] : UltraconnectedSpace X := by
  constructor
  intro x y
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := UltranormalSpace.out _ _ isClosed_closure isClosed_closure
    (Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp h))
  have hall := hu.eq_univ ⟨x, hx (subset_closure rfl)⟩
  exact hy (subset_closure (mem_singleton y)) (hall.symm ▸ mem_univ y)

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CutPointProduct
section _Consolidated_002

/-!
# Cut points in products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample

/-- A product with a cut point must have a subsingleton factor. -/
theorem subsingleton_factor_of_hasCutPoint {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (h : HasCutPoint (X × Y)) : Subsingleton X ∨ Subsingleton Y := by
  by_contra! hn
  let := hn.1
  let := hn.2
  obtain ⟨hx, hy⟩ := preconnectedSpace_prod_iff.mp h.toPreconnectedSpace
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (Spaces.RigidCompactCombAttachment.preconnected_punctured_product p)

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DispersionDoubleFixed
section _Consolidated_003

/-!
# Fixed-point property of the two-point double of the complete Erdős dispersion space

The two-point double `DispersionDouble.Space` is covered by two closed copies
`upper` and `lower` of the complete Erdős dispersion space `CompleteErdosInfinity`,
both sending its dispersion point `apex` to the common dispersion point `point`.
Since any continuous map from `CompleteErdosInfinity` into a `T₁` dispersion-point
space that moves the dispersion point must be constant, every continuous self-map
of `DispersionDouble.Space` has a fixed point.

This file was written by Gemini (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.DispersionDouble

/-- Every continuous self-map of the two-point double of the complete Erdős dispersion
space has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty Space :=
  CompleteErdosInfinity.fixed_of_branches isTotallyDisconnected_compl_point
    (fun b : Bool ↦ if b then upper else lower)
    (fun b ↦ by cases b <;> [exact continuous_lower; exact continuous_upper])
    (fun b ↦ by cases b <;> [exact lower_apex; rfl])
    (fun z ↦ by
      rcases eq_upper_or_lower z with h | h
      · exact ⟨true, projection z, h.symm⟩
      · exact ⟨false, projection z, h.symm⟩)

end TopologyByExample.DispersionDouble

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.DispersionTail
section _Consolidated_004

/-!
# The dispersion tail construction

Given any topological space `R`, `TopologyByExample.DispersionTail R` adjoins an isolated tail
`R × ℕ` converging coordinatewise to a closed copy of `R`, together with a single closed
dispersion point `apex` whose open neighbourhoods contain the entire isolated tail `R × ℕ`.

For every nonempty `T₁`, totally separated space `R`, `DispersionTail R` is a `T₀`, non-`T₁`,
non-normal, strongly connected space with a closed dispersion point that is neither locally
connected nor path connected. Moreover:

* `DispersionTail R` is scattered if and only if `R` is scattered.
* `DispersionTail R` is compact (hence countably metacompact) whenever `R` is compact.
* `DispersionTail R` fails to be countably metacompact whenever `R` fails to be countably
  metacompact (since `R` embeds as a closed subspace).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample

universe u

/-- The dispersion tail over a topological space `R`: an isolated tail `iso r n`, a closed copy
`lim r` of `R`, and a closed dispersion point `apex` lying in the closure of every `iso r n`. -/
inductive DispersionTail (R : Type u) : Type u where
  /-- Isolated tail point `(r, n)` converging to `lim r` as `n → ∞`. -/
  | iso (r : R) (n : ℕ)
  /-- Limit copy of `r ∈ R`. -/
  | lim (r : R)
  /-- The closed dispersion point. -/
  | apex

namespace DispersionTail

section Pure

variable {R : Type u}

instance : Nonempty (DispersionTail R) := ⟨apex⟩

instance [Nonempty R] : Nontrivial (DispersionTail R) :=
  ⟨⟨apex, lim (Classical.arbitrary R), fun h ↦ by cases h⟩⟩

/-- Lifting a subset `A ⊆ R` to `{lim r | r ∈ A} ∪ {iso r n | r ∈ A}`. -/
def liftSet (A : Set R) : Set (DispersionTail R) :=
  {x | match x with
    | iso r _ => r ∈ A
    | lim r => r ∈ A
    | apex => False}

/-- The preimage of `liftSet A` under `lim` is `A`. -/
@[simp]
theorem preimage_lim_liftSet (A : Set R) : lim ⁻¹' liftSet A = A := by
  ext r; rfl

/-- `lim : R → DispersionTail R` is injective. -/
theorem lim_injective : Function.Injective (lim : R → DispersionTail R) :=
  fun _ _ h ↦ by cases h; rfl

end Pure

variable {R : Type u} [TopologicalSpace R]

/-- The dispersion tail topology on `DispersionTail R`. -/
instance instTopologicalSpace : TopologicalSpace (DispersionTail R) where
  IsOpen U :=
    (∀ r : R, lim r ∈ U →
      ∃ V : Set R, IsOpen V ∧ r ∈ V ∧ (∀ r' ∈ V, lim r' ∈ U) ∧
        ∃ m : ℕ, ∀ r' ∈ V, ∀ k ≥ m, iso r' k ∈ U) ∧
    (apex ∈ U → ∀ (r : R) (n : ℕ), iso r n ∈ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ ↦ mem_univ _,
      0, fun _ _ _ _ ↦ mem_univ _⟩,
     fun _ _ _ ↦ mem_univ _⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    refine ⟨fun r hr ↦ ?_, fun h r n ↦ ⟨h₁.2 h.1 r n, h₂.2 h.2 r n⟩⟩
    obtain ⟨V₁, hV₁, hr₁, hlim₁, m₁, hiso₁⟩ := h₁.1 r hr.1
    obtain ⟨V₂, hV₂, hr₂, hlim₂, m₂, hiso₂⟩ := h₂.1 r hr.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hr₁, hr₂⟩,
      fun r' hr' ↦ ⟨hlim₁ r' hr'.1, hlim₂ r' hr'.2⟩, max m₁ m₂, fun r' hr' k hk ↦
        ⟨hiso₁ r' hr'.1 k ((le_max_left _ _).trans hk),
         hiso₂ r' hr'.2 k ((le_max_right _ _).trans hk)⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun r ⟨U, hUS, hrU⟩ ↦ ?_, fun ⟨U, hUS, hapexU⟩ r n ↦ ⟨U, hUS, (hS U hUS).2 hapexU r n⟩⟩
    obtain ⟨V, hV, hrV, hlim, m, hiso⟩ := (hS U hUS).1 r hrU
    exact ⟨V, hV, hrV, fun r' hr' ↦ ⟨U, hUS, hlim r' hr'⟩, m,
      fun r' hr' k hk ↦ ⟨U, hUS, hiso r' hr' k hk⟩⟩

/-- Characterisation of open sets in `DispersionTail R`. -/
theorem isOpen_iff {U : Set (DispersionTail R)} :
    IsOpen U ↔
      (∀ r : R, lim r ∈ U →
        ∃ V : Set R, IsOpen V ∧ r ∈ V ∧ (∀ r' ∈ V, lim r' ∈ U) ∧
          ∃ m : ℕ, ∀ r' ∈ V, ∀ k ≥ m, iso r' k ∈ U) ∧
      (apex ∈ U → ∀ (r : R) (n : ℕ), iso r n ∈ U) :=
  Iff.rfl

/-- Every tail point `iso r n` is isolated. -/
theorem isOpen_singleton_iso (r : R) (n : ℕ) :
    IsOpen ({iso r n} : Set (DispersionTail R)) := by
  rw [isOpen_iff]
  exact ⟨(fun _ h ↦ by cases h), (fun h ↦ by cases h)⟩

/-- The complement of `{apex}` is open, so `{apex}` is closed. -/
theorem isClosed_singleton_apex : IsClosed ({apex} : Set (DispersionTail R)) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  refine ⟨fun r _ ↦ ⟨univ, isOpen_univ, mem_univ r,
    (fun _ _ h ↦ by cases h), 0, (fun _ _ _ _ h ↦ by cases h)⟩,
    fun h ↦ (h rfl).elim⟩

/-- `DispersionTail R` always has a closed point (`apex`). -/
instance hasClosedPoint : HasClosedPoint (DispersionTail R) :=
  ⟨apex, isClosed_singleton_apex⟩

/-- Lifting an open set of `R` yields an open set of `DispersionTail R`. -/
theorem isOpen_liftSet {A : Set R} (hA : IsOpen A) : IsOpen (liftSet A) := by
  rw [isOpen_iff]
  exact ⟨fun r hr ↦ ⟨A, hA, hr, fun _ h ↦ h, 0, fun _ h _ _ ↦ h⟩, False.elim⟩

/-- The complement of `range lim` is open, so `range lim` is closed. -/
theorem isClosed_range_lim : IsClosed (range (lim : R → DispersionTail R)) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact ⟨fun r hr ↦ (hr ⟨r, rfl⟩).elim, fun _ r n ⟨r', h⟩ ↦ by cases h⟩

/-- `lim : R → DispersionTail R` is a closed embedding. -/
theorem isClosedEmbedding_lim : IsClosedEmbedding (lim : R → DispersionTail R) := by
  refine ⟨⟨?_, lim_injective⟩, isClosed_range_lim⟩
  refine ⟨?_⟩
  ext U
  rw [isOpen_induced_iff]
  constructor
  · intro hU
    exact ⟨liftSet U, isOpen_liftSet hU, preimage_lim_liftSet U⟩
  · rintro ⟨W, hW, rfl⟩
    rw [isOpen_iff_forall_mem_open]
    intro r hr
    obtain ⟨V, hV, hrV, hlim, _⟩ := (isOpen_iff.mp hW).1 r hr
    exact ⟨V, fun r' hr' ↦ hlim r' hr', hV, hrV⟩

/-- `DispersionTail R` is `T₀` whenever `R` is `T₀`. -/
instance t0Space [T0Space R] : T0Space (DispersionTail R) := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hiff := inseparable_iff_forall_isOpen.mp hxy
  cases x with
  | iso r n =>
    have hmem : iso r n ∈ ({iso r n} : Set (DispersionTail R)) := rfl
    exact ((hiff _ (isOpen_singleton_iso r n)).mp hmem).symm
  | apex =>
    cases y with
    | iso r n =>
      have hmem : iso r n ∈ ({iso r n} : Set (DispersionTail R)) := rfl
      exact (hiff _ (isOpen_singleton_iso r n)).mpr hmem
    | apex => rfl
    | lim r =>
      have hopen : IsOpen ((range (lim : R → DispersionTail R))ᶜ) :=
        isClosed_range_lim.isOpen_compl
      have hapex : apex ∈ (range (lim : R → DispersionTail R))ᶜ := fun ⟨_, h⟩ ↦ by cases h
      exact False.elim (((hiff _ hopen).mp hapex) ⟨r, rfl⟩)
  | lim r₁ =>
    cases y with
    | iso r n =>
      have hmem : iso r n ∈ ({iso r n} : Set (DispersionTail R)) := rfl
      exact (hiff _ (isOpen_singleton_iso r n)).mpr hmem
    | apex =>
      have hopen : IsOpen ((range (lim : R → DispersionTail R))ᶜ) :=
        isClosed_range_lim.isOpen_compl
      have hapex : apex ∈ (range (lim : R → DispersionTail R))ᶜ := fun ⟨_, h⟩ ↦ by cases h
      exact False.elim (((hiff _ hopen).mpr hapex) ⟨r₁, rfl⟩)
    | lim r₂ =>
      have hr : Inseparable r₁ r₂ := by
        rw [inseparable_iff_forall_isOpen]
        intro A hA
        exact hiff (liftSet A) (isOpen_liftSet hA)
      exact congrArg lim hr.eq

/-- Every open neighbourhood of `apex` contains `iso r n`, so `iso r n` specialises to `apex`. -/
theorem specializes_iso_apex (r : R) (n : ℕ) : iso r n ⤳ (apex : DispersionTail R) := by
  rw [specializes_iff_mem_closure, mem_closure_iff]
  intro U hU hapex
  exact ⟨iso r n, (isOpen_iff.mp hU).2 hapex r n, rfl⟩

/-- Whenever `R` is nonempty, `DispersionTail R` is not `T₁`. -/
theorem not_t1Space [Nonempty R] : ¬T1Space (DispersionTail R) := by
  intro hT1
  let r₀ := Classical.arbitrary R
  have hopen : IsOpen (({iso r₀ 0} : Set (DispersionTail R))ᶜ) :=
    isClosed_singleton.isOpen_compl
  have hapex : (apex : DispersionTail R) ∈ ({iso r₀ 0} : Set (DispersionTail R))ᶜ :=
    fun h ↦ by cases h
  exact (isOpen_iff.mp hopen).2 hapex r₀ 0 rfl

/-- Whenever `R` is nonempty, `DispersionTail R` is not normal: the disjoint closed sets `{apex}`
and `range lim` cannot be separated by disjoint open sets. -/
theorem not_normalSpace [Nonempty R] : ¬NormalSpace (DispersionTail R) := by
  intro hNorm
  have hdisj : Disjoint ({apex} : Set (DispersionTail R)) (range lim) := by
    rw [Set.disjoint_left]
    rintro _ rfl ⟨_, h⟩
    cases h
  obtain ⟨U, W, hU, hW, hapexU, hlimW, hUW⟩ :=
    normal_separation isClosed_singleton_apex isClosed_range_lim hdisj
  let r₀ := Classical.arbitrary R
  obtain ⟨V, _, hr₀V, _, m, hiso⟩ := (isOpen_iff.mp hW).1 r₀ (hlimW ⟨r₀, rfl⟩)
  have hmemU : iso r₀ m ∈ U := (isOpen_iff.mp hU).2 (hapexU rfl) r₀ m
  have hmemW : iso r₀ m ∈ W := hiso r₀ hr₀V m le_rfl
  exact Set.disjoint_left.mp hUW hmemU hmemW

/-- For each `r : R`, the sequence `n ↦ iso r n` converges to `lim r`. -/
theorem tendsto_iso_lim (r : R) :
    Tendsto (fun n : ℕ ↦ iso r n) atTop (𝓝 (lim r)) := by
  rw [tendsto_nhds]
  intro U hU hrU
  obtain ⟨V, _, hrV, _, m, hiso⟩ := (isOpen_iff.mp hU).1 r hrU
  exact Filter.eventually_atTop.mpr ⟨m, fun k hk ↦ hiso r hrV k hk⟩

/-- `DispersionTail R` is strongly connected (for any `R`). -/
instance stronglyConnectedSpace : StronglyConnectedSpace (DispersionTail R) := by
  refine ⟨fun f x y ↦ ?_⟩
  have hiso (r : R) (n : ℕ) : f (iso r n) = f apex :=
    ((specializes_iso_apex r n).map f.continuous).eq
  have hlim (r : R) : f (lim r) = f apex := by
    have ht1 : Tendsto (fun n : ℕ ↦ f (iso r n)) atTop (𝓝 (f (lim r))) :=
      (f.continuous.tendsto (lim r)).comp (tendsto_iso_lim r)
    have ht2 : Tendsto (fun n : ℕ ↦ f (iso r n)) atTop (𝓝 (f apex)) := by
      simp [hiso]
    exact tendsto_nhds_unique ht1 ht2
  have hconst (z : DispersionTail R) : f z = f apex := by
    cases z with
    | iso r n => exact hiso r n
    | lim r => exact hlim r
    | apex => rfl
  exact (hconst x).trans (hconst y).symm

/-- `DispersionTail R` is preconnected. -/
instance preconnectedSpace : PreconnectedSpace (DispersionTail R) := by
  refine ⟨fun U V hU hV hcov hneU hneV ↦ ?_⟩
  by_contra hdisj
  have hUV : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]
    ext z
    simp only [mem_empty_iff_false, iff_false]
    intro hz
    exact hdisj ⟨z, mem_univ z, hz⟩
  classical
  let fFun : DispersionTail R → ℝ := fun z ↦ if z ∈ U then (0 : ℝ) else 1
  have hcont : Continuous fFun := by
    rw [continuous_def]
    intro S _
    by_cases h0 : (0 : ℝ) ∈ S <;> by_cases h1 : (1 : ℝ) ∈ S
    · have : fFun ⁻¹' S = univ := by
        ext z; simp only [mem_preimage, mem_univ, iff_true, fFun]; split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · have : fFun ⁻¹' S = U := by
        ext z; simp only [mem_preimage, fFun]; split_ifs with hz <;> simp [h0, h1, hz]
      rw [this]; exact hU
    · have : fFun ⁻¹' S = V := by
        ext z; simp only [mem_preimage, fFun]
        by_cases hz : z ∈ U
        · have hzV : z ∉ V := Set.disjoint_left.mp hUV hz
          simp [hz, hzV, h0]
        · have hzV : z ∈ V := (hcov (mem_univ z)).resolve_left hz
          simp [hz, hzV, h1]
      rw [this]; exact hV
    · have : fFun ⁻¹' S = ∅ := by
        ext z; simp only [mem_preimage, mem_empty_iff_false, iff_false, fFun]
        split_ifs <;> assumption
      rw [this]; exact isOpen_empty
  obtain ⟨x, _, hxU⟩ := hneU
  obtain ⟨y, _, hyV⟩ := hneV
  have hyU : y ∉ U := Set.disjoint_right.mp hUV hyV
  have heq := stronglyConnectedSpace.apply_eq_apply ⟨fFun, hcont⟩ x y
  change fFun x = fFun y at heq
  simp [fFun, hxU, hyU] at heq

/-- Removing `apex` and a single tail point `iso r n` leaves an open subset of
`DispersionTail R`. -/
theorem isOpen_compl_apex_and_iso (r : R) (n : ℕ) :
    IsOpen ({x : DispersionTail R | x ≠ apex ∧ x ≠ iso r n}) := by
  rw [isOpen_iff]
  refine ⟨fun r' _ ↦ ⟨univ, isOpen_univ, mem_univ r',
    fun _ _ ↦ ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩,
    n + 1, fun _ _ k hk ↦ ⟨(fun h ↦ by cases h), (fun h ↦ by cases h; omega)⟩⟩,
    fun h ↦ (h.1 rfl).elim⟩

/-- When `R` is totally separated, the complement of `{apex}` is totally disconnected. -/
theorem isTotallyDisconnected_compl_apex [TotallySeparatedSpace R] :
    IsTotallyDisconnected (({apex} : Set (DispersionTail R))ᶜ) := by
  intro s hs hconn x hx y hy
  by_contra hxy
  have sep_iso (r : R) (n : ℕ) (h1 : iso r n ∈ s) (h2 : ∃ z ∈ s, z ≠ iso r n) : False := by
    let U : Set (DispersionTail R) := {iso r n}
    let V : Set (DispersionTail R) := {z | z ≠ apex ∧ z ≠ iso r n}
    have hsub : s ⊆ U ∪ V := fun z hz ↦ by
      by_cases h : z = iso r n
      · exact Or.inl h
      · exact Or.inr ⟨hs hz, h⟩
    obtain ⟨z, hzs, hzne⟩ := h2
    obtain ⟨w, _, hwU, hwV⟩ := hconn U V (isOpen_singleton_iso r n)
      (isOpen_compl_apex_and_iso r n) hsub ⟨iso r n, h1, rfl⟩ ⟨z, hzs, hs hzs, hzne⟩
    exact hwV.2 hwU
  cases x with
  | apex => exact (hs hx rfl).elim
  | iso r n => exact sep_iso r n hx ⟨y, hy, Ne.symm hxy⟩
  | lim r₁ =>
    cases y with
    | apex => exact (hs hy rfl).elim
    | iso r n => exact sep_iso r n hy ⟨lim r₁, hx, hxy⟩
    | lim r₂ =>
      have hr : r₁ ≠ r₂ := fun h ↦ hxy (congrArg lim h)
      obtain ⟨A, B, hA, hB, hr₁A, hr₂B, hcov, hdisj⟩ :=
        TotallySeparatedSpace.isTotallySeparated_univ (mem_univ r₁) (mem_univ r₂) hr
      have hsub : s ⊆ liftSet A ∪ liftSet B := fun z hz ↦ by
        cases z with
        | apex => exact (hs hz rfl).elim
        | iso r _ => exact hcov (mem_univ r)
        | lim r => exact hcov (mem_univ r)
      obtain ⟨w, _, hwA, hwB⟩ := hconn (liftSet A) (liftSet B) (isOpen_liftSet hA)
        (isOpen_liftSet hB) hsub ⟨lim r₁, hx, hr₁A⟩ ⟨lim r₂, hy, hr₂B⟩
      cases w with
      | apex => exact hwA
      | iso r _ => exact Set.disjoint_left.mp hdisj hwA hwB
      | lim r => exact Set.disjoint_left.mp hdisj hwA hwB

/-- When `R` is totally separated, `apex` is a dispersion point of `DispersionTail R`. -/
instance hasDispersionPoint [TotallySeparatedSpace R] :
    HasDispersionPoint (DispersionTail R) where
  exists_point := ⟨apex, isTotallyDisconnected_compl_apex⟩

/-- When `R` is nonempty and totally separated, `DispersionTail R` is not locally connected
(failing at every `lim r₀`). -/
theorem not_locallyConnectedSpace [Nonempty R] [TotallySeparatedSpace R] :
    ¬LocallyConnectedSpace (DispersionTail R) := by
  intro hLC
  let r₀ := Classical.arbitrary R
  have hopen : IsOpen (({apex} : Set (DispersionTail R))ᶜ) :=
    isClosed_singleton_apex.isOpen_compl
  have hmem : lim r₀ ∈ ({apex} : Set (DispersionTail R))ᶜ := fun h ↦ by cases h
  obtain ⟨U, hU_sub, hU_open, hr₀U, hU_conn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hLC (lim r₀) _ (hopen.mem_nhds hmem)
  obtain ⟨V, _, hr₀V, _, m, hiso⟩ := (isOpen_iff.mp hU_open).1 r₀ hr₀U
  have hisoU : iso r₀ m ∈ U := hiso r₀ hr₀V m le_rfl
  have hEq := isTotallyDisconnected_compl_apex U hU_sub hU_conn.isPreconnected hr₀U hisoU
  cases hEq

/-- When `R` is nonempty, `T₁`, and totally separated, `DispersionTail R` is not path connected
(no continuous path joins `lim r₀` to `apex`). -/
theorem not_pathPreconnectedSpace [Nonempty R] [T1Space R] [TotallySeparatedSpace R] :
    ¬PathPreconnectedSpace (DispersionTail R) := by
  intro hPC
  let r₀ := Classical.arbitrary R
  obtain ⟨γ⟩ := hPC.joined (lim r₀) apex
  let A : Set unitInterval := {t | γ t = lim r₀}
  have hcl_lim : IsClosed ({lim r₀} : Set (DispersionTail R)) := by
    have hEq : ({lim r₀} : Set (DispersionTail R)) = lim '' ({r₀} : Set R) := by simp
    rw [hEq]
    exact isClosedEmbedding_lim.isClosedMap _ isClosed_singleton
  have hA_closed : IsClosed A := hcl_lim.preimage γ.continuous
  have hA_open : IsOpen A := by
    rw [isOpen_iff_forall_mem_open]
    intro t ht
    have hpre_open : IsOpen (γ ⁻¹' ({apex} : Set (DispersionTail R))ᶜ) :=
      isClosed_singleton_apex.isOpen_compl.preimage γ.continuous
    have ht_mem : t ∈ γ ⁻¹' ({apex} : Set (DispersionTail R))ᶜ := by
      change γ t ≠ apex
      rw [ht]
      intro h; cases h
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hpre_open t ht_mem
    refine ⟨Metric.ball t ε, fun s hs ↦ ?_, Metric.isOpen_ball, Metric.mem_ball_self hε⟩
    have hball_conn : IsPreconnected (Metric.ball t ε) := by
      have hconv : Convex ℝ ((Subtype.val : unitInterval → ℝ) '' Metric.ball t ε) := by
        intro a ha b hb u v hu hv huv
        obtain ⟨x, hx, rfl⟩ := ha
        obtain ⟨y, hy, rfl⟩ := hb
        have hxI : (x : ℝ) ∈ Icc (0 : ℝ) 1 := x.property
        have hyI : (y : ℝ) ∈ Icc (0 : ℝ) 1 := y.property
        have hcomb_I : u • (x : ℝ) + v • (y : ℝ) ∈ Icc (0 : ℝ) 1 :=
          convex_Icc (0 : ℝ) 1 hxI hyI hu hv huv
        refine ⟨⟨u • (x : ℝ) + v • (y : ℝ), hcomb_I⟩, ?_, rfl⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq] at hx hy ⊢
        have heq : u • (x : ℝ) + v • (y : ℝ) - (t : ℝ) =
            u * ((x : ℝ) - (t : ℝ)) + v * ((y : ℝ) - (t : ℝ)) := by
          simp only [smul_eq_mul]
          calc u * (x : ℝ) + v * (y : ℝ) - (t : ℝ)
              = u * (x : ℝ) + v * (y : ℝ) - (u + v) * (t : ℝ) := by rw [huv, one_mul]
            _ = u * ((x : ℝ) - (t : ℝ)) + v * ((y : ℝ) - (t : ℝ)) := by ring
        rw [heq]
        calc |u * ((x : ℝ) - (t : ℝ)) + v * ((y : ℝ) - (t : ℝ))|
            ≤ |u * ((x : ℝ) - (t : ℝ))| + |v * ((y : ℝ) - (t : ℝ))| := abs_add_le _ _
          _ = u * |(x : ℝ) - (t : ℝ)| + v * |(y : ℝ) - (t : ℝ)| := by
              rw [abs_mul, abs_mul, abs_of_nonneg hu, abs_of_nonneg hv]
          _ < u * ε + v * ε := by
              rcases eq_or_lt_of_le hu with hu0 | hu_pos
              · have hv1 : v = 1 := by linarith
                rw [← hu0, hv1]; linarith
              · rcases eq_or_lt_of_le hv with hv0 | hv_pos
                · have hu1 : u = 1 := by linarith
                  rw [← hv0, hu1]; linarith
                · nlinarith
          _ = ε := by rw [← add_mul, huv, one_mul]
      have himg : IsPreconnected ((Subtype.val : unitInterval → ℝ) '' Metric.ball t ε) :=
        hconv.isPreconnected
      exact IsInducing.subtypeVal.isPreconnected_image.mp himg
    have hγ_conn : IsPreconnected (γ '' Metric.ball t ε) :=
      hball_conn.image γ γ.continuous.continuousOn
    have hγ_sub : γ '' Metric.ball t ε ⊆ ({apex} : Set (DispersionTail R))ᶜ := by
      rintro _ ⟨w, hw, rfl⟩
      exact hball hw
    have hEq := isTotallyDisconnected_compl_apex _ hγ_sub hγ_conn
      ⟨s, hs, rfl⟩ ⟨t, Metric.mem_ball_self hε, rfl⟩
    exact hEq.trans ht
  have hclopen : IsClopen A := ⟨hA_closed, hA_open⟩
  have hA_ne : A.Nonempty := ⟨0, γ.source⟩
  have hA_univ : A = univ := hclopen.eq_univ hA_ne
  have h1 : (1 : unitInterval) ∈ A := hA_univ ▸ mem_univ 1
  have hEq : (apex : DispersionTail R) = lim r₀ := γ.target.symm.trans h1
  cases hEq

/-- `DispersionTail R` is scattered if and only if `R` is scattered. -/
theorem scatteredSpace_iff : ScatteredSpace (DispersionTail R) ↔ ScatteredSpace R := by
  constructor
  · intro hS
    refine ⟨fun t ht ↦ ?_⟩
    have himg : Preperfect (lim '' t) := by
      rintro _ ⟨r, hr, rfl⟩
      rw [accPt_iff_nhds]
      intro U hU
      have hpre : lim ⁻¹' U ∈ 𝓝 r := isClosedEmbedding_lim.continuous.continuousAt hU
      obtain ⟨r', ⟨hr'U, hr't⟩, hr'ne⟩ := (accPt_iff_nhds.mp (ht r hr)) (lim ⁻¹' U) hpre
      exact ⟨lim r', ⟨hr'U, r', hr't, rfl⟩, fun h ↦ hr'ne (lim_injective h)⟩
    have hempty : lim '' t = ∅ := hS.eq_empty_of_preperfect _ himg
    exact image_eq_empty.mp hempty
  · intro hS
    refine ⟨fun s hs ↦ ?_⟩
    have hno_iso : ∀ r n, iso r n ∉ s := by
      intro r n hmem
      obtain ⟨y, ⟨hyU, _⟩, hyne⟩ :=
        (accPt_iff_nhds.mp (hs _ hmem)) {iso r n}
          ((isOpen_singleton_iso r n).mem_nhds rfl)
      exact hyne hyU
    have hno_apex : (apex : DispersionTail R) ∉ s := by
      intro hmem
      have hopen : IsOpen ((range (lim : R → DispersionTail R))ᶜ) :=
        isClosed_range_lim.isOpen_compl
      have hapex : (apex : DispersionTail R) ∈ (range (lim : R → DispersionTail R))ᶜ :=
        fun ⟨_, h⟩ ↦ by cases h
      obtain ⟨y, ⟨hyU, hys⟩, hyne⟩ :=
        (accPt_iff_nhds.mp (hs _ hmem)) _ (hopen.mem_nhds hapex)
      cases y with
      | iso r n => exact hno_iso r n hys
      | apex => exact hyne rfl
      | lim r => exact hyU ⟨r, rfl⟩
    let t : Set R := lim ⁻¹' s
    have ht : Preperfect t := by
      intro r hr
      rw [accPt_iff_nhds]
      intro V hV
      obtain ⟨O, hOV, hO, hrO⟩ := mem_nhds_iff.mp hV
      obtain ⟨y, ⟨hyO, hys⟩, hyne⟩ :=
        (accPt_iff_nhds.mp (hs _ hr)) (liftSet O) ((isOpen_liftSet hO).mem_nhds hrO)
      cases y with
      | iso r' n => exact (hno_iso r' n hys).elim
      | apex => exact (hno_apex hys).elim
      | lim r' => exact ⟨r', ⟨hOV hyO, hys⟩, fun h ↦ hyne (congrArg lim h)⟩
    have ht_empty : t = ∅ := hS.eq_empty_of_preperfect t ht
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    cases x with
    | iso r n => exact hno_iso r n hx
    | apex => exact hno_apex hx
    | lim r =>
      have : r ∈ t := hx
      rw [ht_empty] at this
      exact this

/-- When `R` is compact, `DispersionTail R` is compact. -/
instance compactSpace [CompactSpace R] : CompactSpace (DispersionTail R) := by
  refine ⟨isCompact_iff_finite_subcover.mpr fun {ι} U hUo hUcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_univ (apex : DispersionTail R)))
  have hRcov : univ ⊆ ⋃ i, lim ⁻¹' U i := fun r _ ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov (mem_univ (lim r)))
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover (fun i ↦ lim ⁻¹' U i)
    (fun i ↦ (hUo i).preimage isClosedEmbedding_lim.continuous) hRcov
  classical
  refine ⟨insert i₀ F, fun x _ ↦ ?_⟩
  cases x with
  | apex => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  | iso r n =>
    exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, (isOpen_iff.mp (hUo i₀)).2 hi₀ r n⟩
  | lim r =>
    obtain ⟨i, hiF, hri⟩ := mem_iUnion₂.mp (hF (mem_univ r))
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hiF, hri⟩

/-- When `R` is compact, `DispersionTail R` is countably metacompact. -/
theorem countablyMetacompactSpace [CompactSpace R] :
    CountablyMetacompactSpace (DispersionTail R) := by
  refine ⟨fun U _ hUo hUcov ↦ ?_⟩
  obtain ⟨F, hFU, hFfin, hFcov⟩ := isCompact_univ.elim_finite_subcover_image
    (fun u hu ↦ hUo u hu) (by rw [← sUnion_eq_biUnion]; exact hUcov.symm.subset)
  refine ⟨F, fun u hu ↦ hUo u (hFU hu), ?_, ?_, fun u hu ↦ ⟨u, hFU hu, Subset.rfl⟩⟩
  · apply eq_univ_of_forall
    intro x
    obtain ⟨u, huF, hxu⟩ := mem_iUnion₂.mp (hFcov (mem_univ x))
    exact mem_sUnion.mpr ⟨u, huF, hxu⟩
  · intro x
    have : Finite F := hFfin.to_subtype
    exact Set.toFinite _

/-- If `R` is not countably metacompact, neither is `DispersionTail R`. -/
theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace R) :
    ¬CountablyMetacompactSpace (DispersionTail R) := fun hCM ↦ by
  let _ := hCM
  exact h isClosedEmbedding_lim.countablyMetacompactSpace

end DispersionTail

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.LocalCountabilityObstructions
section _Consolidated_005

/-!
# Obstructions to local countability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

/-- The Baire property forces an isolated point in any nonempty countable open set. -/
theorem isolated_of_baire_locallyCountable {X : Type*} [TopologicalSpace X] [T1Space X]
    [BaireSpace X] [h : LocallyCountableSpace X] [Nonempty X] : HasIsolatedPoint X := by
  by_contra hn
  have hp : PerfectSpace X := by_contra fun h ↦ hn (hasIsolatedPoint_iff_not_perfectSpace.mpr h)
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨s, hs, hc⟩ := h.out x
  have := hc.to_subtype
  have hd : Dense (⋂ y : s, ({y.val} : Set X)ᶜ) :=
    dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton) fun y ↦ dense_compl_singleton y.val
  obtain ⟨y, hy, hy'⟩ := hd.inter_open_nonempty (interior s) isOpen_interior
    ⟨x, mem_interior_iff_mem_nhds.mpr hs⟩
  exact (mem_iInter.mp hy' ⟨y, interior_subset hy⟩) rfl

namespace PostOfficeMetric

/-- Each neighbourhood of the origin contains a nondegenerate real interval. -/
theorem not_locallyCountable : ¬LocallyCountableSpace PostOfficeMetric := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (toPO 0)
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp hs
  apply hr.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply (hc.image (fun x ↦ (toPO.symm x).re)).mono
  intro t ht
  refine ⟨toPO t, hb ?_, by simp⟩
  rw [Metric.mem_ball, dist_zero, Complex.norm_real, Real.norm_eq_abs, abs_of_pos ht.1]
  exact ht.2

end PostOfficeMetric

namespace MysiorPlane

/-- A vertical interval witnesses failure of local countability. -/
theorem not_locallyCountable : ¬LocallyCountableSpace MysiorPlane := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (axis 0)
  obtain ⟨r, hr, hb⟩ := (hasBasis_axis 0).mem_iff.mp hs
  apply hr.not_ge
  apply Cardinal.Real.Ioo_countable_iff.mp
  apply (hc.image vertical).mono
  intro t ht
  exact ⟨(0,t), hb (.inl ⟨rfl, (abs_of_pos ht.1).trans_lt ht.2⟩), rfl⟩

end MysiorPlane

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.LocalInversion
section _Consolidated_006

/-!
# Compact-open inversion with locally Hausdorff charts

Inside a Hausdorff neighbourhood the image of a compact neighbourhood
is closed. By keeping its boundary away from a connected open set,
one forces this image to contain the whole connected set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem relative_complement (H : Set X) [T2Space H] {K : Set X}
    (hc : IsCompact K) (hs : K ⊆ H) :
    ∃ W : Set X, IsOpen W ∧ ∀ x ∈ H, x ∈ W ↔ x ∉ K := by
  have hk : IsCompact ((Subtype.val : H → X) ⁻¹' K) :=
    IsInducing.subtypeVal.isCompact_preimage' hc (by rwa [Subtype.range_val])
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp hk.isClosed.isOpen_compl
  exact ⟨W, hw, fun x hx ↦ Set.ext_iff.mp he ⟨x, hx⟩⟩

private theorem covers_connected {H K V W : Set X} [T2Space H]
    (f : X ≃ₜ X) (hc : IsCompact K) (hv : IsConnected V) (hs : V ⊆ H)
    (hd : ∀ x ∈ V, x ∉ W) (hm : MapsTo f K H)
    (hb : MapsTo f (K \ interior K) W) (hne : (V ∩ f '' interior K).Nonempty) :
    V ⊆ f '' interior K := by
  obtain ⟨O, ho, he⟩ := relative_complement H (hc.image f.continuous) hm.image_subset
  have hcov : V ⊆ (f '' interior K) ∪ O := by
    intro x hx
    by_cases hx' : x ∈ f '' K
    · obtain ⟨z, hz, rfl⟩ := hx'
      exact Or.inl ⟨z, by_contra fun h ↦ hd _ hx (hb ⟨hz, h⟩), rfl⟩
    exact Or.inr ((he x (hs hx)).mpr hx')
  have hdis : Disjoint (f '' interior K) O := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨z, hz, rfl⟩ hz'
    exact (he _ (hm (interior_subset hz))).mp hz' ⟨z, interior_subset hz, rfl⟩
  exact hv.2.subset_left_of_subset_union (f.isOpenMap _ isOpen_interior) ho hdis hcov hne

/-- Local Hausdorffness suffices for compact-open inversion on a locally connected,
locally compact space. -/
theorem compactOpen_of_locallyHausdorff [LocallyCompactSpace X] [LocallyConnectedSpace X]
    [LocallyHausdorffSpace X] : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  have basic {K U : Set X} (hc : IsCompact K) (ho : IsOpen U) :
      IsOpen {g : X ≃ₜ X | MapsTo g K U} :=
    (ContinuousMap.isOpen_setOfPred_mapsTo hc ho).preimage
      (show Continuous (_root_.Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hx
  let p := f.symm x
  have fp : f p = x := f.apply_symm_apply x
  obtain ⟨H, hh, ht⟩ := LocallyHausdorffSpace.out x
  have hp : p ∈ f ⁻¹' interior H := mem_interior_iff_mem_nhds.mpr (by rwa [fp])
  obtain ⟨K, hk, hku, hkc⟩ := LocallyCompactSpace.local_compact_nhds p _
    ((hu.inter (isOpen_interior.preimage f.continuous)).mem_nhds ⟨hx, hp⟩)
  have hkf : MapsTo f K (interior H) := fun _ h ↦ (hku h).2
  have hpf : x ∈ f '' interior K := ⟨p, mem_interior_iff_mem_nhds.mpr hk, fp⟩
  obtain ⟨J, hj, hjs, hjc⟩ := LocallyCompactSpace.local_compact_nhds x _
    ((f.isOpenMap _ isOpen_interior).mem_nhds hpf)
  have hjh : J ⊆ H := hjs.trans ((image_mono interior_subset).trans
    (hkf.image_subset.trans interior_subset))
  obtain ⟨W, hw, hwe⟩ := relative_complement H hjc hjh
  obtain ⟨V, ⟨hv, hxv, hvc⟩, hvj⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hj
  have hbd : IsCompact (K \ interior K) := hkc.inter_right isOpen_interior.isClosed_compl
  have hfw : MapsTo f (K \ interior K) W := by
    intro z hz
    apply (hwe _ (interior_subset (hkf hz.1))).mpr
    intro hm
    obtain ⟨w, hw', he⟩ := hjs hm
    exact hz.2 (f.injective he ▸ hw')
  let N := {g : X ≃ₜ X | MapsTo g K (interior H)} ∩
    {g : X ≃ₜ X | MapsTo g (K \ interior K) W} ∩ {g : X ≃ₜ X | MapsTo g {p} V}
  have hn : IsOpen N := ((basic hkc isOpen_interior).inter (basic hbd hw)).inter
    (basic isCompact_singleton hv)
  refine ⟨N ×ˢ V, ?_, hn.prod hv, ⟨⟨⟨hkf, hfw⟩, mapsTo_singleton.mpr (fp.symm ▸ hxv)⟩, hxv⟩⟩
  rintro ⟨g, y⟩ ⟨⟨⟨hgm, hgw⟩, hgv⟩, hy⟩
  have hs := covers_connected g hkc hvc (hvj.trans hjh)
    (fun z hz h ↦ ((hwe z (hjh (hvj hz))).mp h) (hvj hz))
    (fun _ hz ↦ interior_subset (hgm hz)) hgw
    ⟨g p, mapsTo_singleton.mp hgv, p, mem_interior_iff_mem_nhds.mpr hk, rfl⟩
  obtain ⟨z, hz, rfl⟩ := hs hy
  change g.symm (g z) ∈ U
  rw [g.symm_apply_apply]
  exact (hku (interior_subset hz)).1

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.LocalMoreCompact
section _Consolidated_007

/-!
# Local compactness from neighbourhood bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


private theorem lift_compact {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [LocallyCompactSpace X] {f : X → Y} (hf : IsOpenEmbedding f) (x : X)
    (s : Set Y) (h : s ∈ 𝓝 (f x)) : ∃ K ∈ 𝓝 (f x), K ⊆ s ∧ IsCompact K := by
  obtain ⟨K, hK, hs, hc⟩ := local_compact_nhds (hf.continuous.tendsto x h)
  exact ⟨_, hf.image_mem_nhds.mpr hK, image_subset_iff.mpr hs, hc.image hf.continuous⟩

/-- Each point lies on a compact Hausdorff sheet. -/
theorem modifiedFort {X : Type*} : LocallyCompactSpace (ModifiedFort X) := by
  let _ : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  constructor
  intro x
  induction x using ModifiedFort.rec with
  | coe y => exact lift_compact (ModifiedFort.isOpenEmbedding_ofOnePoint false) (y : OnePoint X)
  | infty b => exact lift_compact (ModifiedFort.isOpenEmbedding_ofOnePoint b) OnePoint.infty

/-- Use the compact ordinal interval on either sheet. -/
theorem doubled : LocallyCompactSpace OmegaOnePlusOneDoubledEndpoint := by
  constructor
  intro x
  obtain ⟨a, i, rfl⟩ := WithOrigins.exists_mk x
  exact lift_compact (WithOrigins.isOpenEmbedding_chart i) a

/-- Compact principal upper sets refine the open rays. -/
theorem upper {X : Type*} [LinearOrder X] : LocallyCompactSpace (WithUpper X) where
  local_compact_nhds x s hs := by
    rcases IsUpper.exists_Ioi_subset_of_mem_nhds hs with ⟨a, ha, h⟩ | rfl
    · by_cases h' : ∃ y, a < y ∧ y < x
      · obtain ⟨y, hy, hyx⟩ := h'
        exact ⟨Ici y, mem_of_superset (isOpen_Ioi.mem_nhds hyx) Ioi_subset_Ici_self,
          fun _ hz ↦ h (hy.trans_le hz), IsUpper.isCompact_Ici y⟩
      · have hh : Ioi a ⊆ Ici x := fun y hy ↦ le_of_not_gt fun hlt ↦ h' ⟨y, hy, hlt⟩
        exact ⟨Ici x, mem_of_superset (isOpen_Ioi.mem_nhds ha) hh,
          fun _ hz ↦ h (ha.trans_le hz), IsUpper.isCompact_Ici x⟩
    · have : WeaklyLocallyCompactSpace (WithUpper X) := IsUpper.weaklyLocallyCompactSpace
      obtain ⟨K, hc, hk⟩ := exists_compact_mem_nhds x
      exact ⟨K, hk, subset_univ _, hc⟩

/-- Product with the discrete real line. -/
theorem upper_product : LocallyCompactSpace (WithUpper ℝ × WithDiscreteTopology ℝ) := by
  have := upper (X := ℝ)
  infer_instance

section

open CompactComplement

private theorem compact_closed {K : Set CompactComplement}
    (hc : IsClosed (ofReal ⁻¹' K)) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_of_finite_subcover fun U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover hx)
  have hk : IsCompact ((U i)ᶜ ∩ K) := by
    have hh := ((isCompact_compl_of_isOpen (hU i) ⟨_, hi⟩).inter_right hc).image continuous_ofReal
    rwa [← preimage_inter, image_preimage_eq _ ofReal_surjective] at hh
  obtain ⟨t, ht⟩ := hk.elim_finite_subcover U hU (inter_subset_right.trans hcover)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨h, hy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

/-- Enlarge the excluded compact set slightly in the ordinary topology. -/
theorem compact_complement : LocallyCompactSpace CompactComplement where
  local_compact_nhds x s hs := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    have hc := isCompact_compl_of_isOpen ho ⟨x, hx⟩
    obtain ⟨L, hl, hsub, hL⟩ := exists_compact_between hc
      (isOpen_compl_singleton (x := toReal x)) (fun _ hy he ↦ hy (he.symm ▸ hx))
    have hm : IsOpen (toReal ⁻¹' Lᶜ) := by
      apply CompactComplement.isOpen_iff.mpr
      right
      rwa [← preimage_compl, compl_compl]
    refine ⟨toReal ⁻¹' (interior L)ᶜ, mem_of_superset
      (hm.mem_nhds (show toReal x ∉ L from fun h ↦ hL h rfl))
      (preimage_mono (compl_subset_compl.mpr interior_subset)), ?_, ?_⟩
    · exact fun y hy ↦ hu (by_contra fun h ↦ hy (hsub (show toReal y ∈ ofReal ⁻¹' Uᶜ from h)))
    · exact compact_closed (show IsClosed (interior L)ᶜ from isOpen_interior.isClosed_compl)

end

section

open OverlappingInterval

private theorem shrink {s : Set OverlappingInterval} (hs : IsOpen s) {x} (hx : x ∈ s) :
    ∃ t ∈ 𝓝 x, t ⊆ s ∧ IsClosed (toIcc.symm ⁻¹' t) := by
  have h : GenerateOpen subbasis s := hs
  clear hs
  induction h with
  | basic s hs =>
    rcases hs with ⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩
    · obtain ⟨c, h₁, h₂⟩ := exists_between (max_lt hb (show toReal x < b from hx))
      obtain ⟨hc, hx'⟩ := max_lt_iff.mp h₁
      exact ⟨{y | toReal y ≤ c}, mem_of_superset ((isOpen_lt hc).mem_nhds hx')
        (fun y h ↦ (show toReal y < c from h).le), fun y h ↦ (show toReal y ≤ c from h).trans_lt h₂,
        isClosed_le continuous_subtypeVal continuous_const⟩
    · obtain ⟨c, h₁, h₂⟩ := exists_between (lt_min ha (show a < toReal x from hx))
      obtain ⟨hc, hx'⟩ := lt_min_iff.mp h₂
      exact ⟨{y | c ≤ toReal y}, mem_of_superset ((isOpen_gt hc).mem_nhds hx')
        (fun y h ↦ (show c < toReal y from h).le), fun y h ↦ h₁.trans_le (show c ≤ toReal y from h),
        isClosed_le continuous_const continuous_subtypeVal⟩
  | univ => exact ⟨univ, univ_mem, subset_rfl, isClosed_univ⟩
  | inter _ _ _ _ h₁ h₂ =>
    obtain ⟨V, hv, hsv, hcv⟩ := h₁ hx.1
    obtain ⟨W, hw, hsw, hcw⟩ := h₂ hx.2
    exact ⟨_, inter_mem hv hw, inter_subset_inter hsv hsw, hcv.inter hcw⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := hx
    obtain ⟨V, hv, hsv, hcv⟩ := ih s hs hxs
    exact ⟨V, hv, hsv.trans (subset_sUnion_of_mem hs), hcv⟩

/-- Subbasic rays can be shrunk to ordinary closed rays. -/
theorem overlapping : LocallyCompactSpace OverlappingInterval where
  local_compact_nhds x s hs := by
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hs
    obtain ⟨V, hv, hsub, hc⟩ := shrink ho hx
    have : CompactSpace (Icc (-1 : ℝ) 1) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hh := hc.isCompact.image continuous_ofIcc
    rw [image_preimage_eq _ toIcc.symm.surjective] at hh
    exact ⟨V, hv, hsub.trans hu, hh⟩

end

open TwoLimitLattice

/-- A compact neighbourhood avoiding the other limit cannot contain a full column. -/
theorem lattice : ¬LocallyCompactSpace TwoLimitLattice := by
  intro h
  obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds ((isOpen_limNhd false 0).mem_nhds
    (show lim false ∈ limNhd false 0 from rfl))
  obtain ⟨n, -, hn⟩ := (hasBasis_nhds_lim false).mem_iff.mp hk
  have hd : IsDiscrete (K ∩ (limNhd false (n + 1))ᶜ) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro (⟨a, b⟩ | i) hx
    · exact ⟨_, isOpen_singleton_pt a b, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
    · exact (hx.2 (lim_mem_limNhd.mpr (lim_mem_limNhd.mp (hs hx.1)))).elim
  have hf := (hc.inter_right (isOpen_limNhd false (n + 1)).isClosed_compl).finite hd
  exact (infinite_range_of_injective (f := pt n) (fun _ _ he ↦ (pt.inj he).2)).not_finite
    (hf.subset (by rintro _ ⟨m, rfl⟩; exact ⟨hn (by simp), by simp⟩))

end TopologyByExample.LocalMore

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.LocalMoreMetric
section _Consolidated_008

/-!
# Metrizable neighbourhoods in nonmetrizable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LocalMore


variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem projected [MetrizableSpace Y] {s : Set X}
    {f : X → Y} (hf : Continuous f) (hi : InjOn f s)
    (h : ∀ x ∈ s, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 (f x), ∀ z ∈ s, f z ∈ V → z ∈ U) :
    MetrizableSpace s := by
  suffices IsEmbedding (fun x : s ↦ f x) from this.metrizableSpace
  refine ⟨isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (((hf.comp continuous_subtypeVal).tendsto x).le_comap) ?_, fun a b he ↦
      Subtype.ext (hi a.property b.property he)⟩
  rw [nhds_subtype_eq_comap]
  intro t ht
  obtain ⟨U, hu, hs⟩ := mem_comap.mp ht
  obtain ⟨V, hv, hv'⟩ := h _ x.property U hu
  exact mem_comap.mpr ⟨V, hv, fun y hy ↦ hs (hv' _ y.property hy)⟩

open PointedExtension in
/-- Keep the distinguished set and just one extra point. -/
theorem pointed {D : Set ℝ} : LocallyMetrizableSpace (PointedExtension D) := by
  constructor
  intro x
  let s := insert x (toReal ⁻¹' D)
  have hs : s ∈ 𝓝 x := mem_nhds_iff'.mpr ⟨.inl rfl, univ, univ_mem, fun _ h ↦ .inr h.1⟩
  refine ⟨s, hs, projected continuous_toReal (toReal.injective.injOn) ?_⟩
  intro y _ U hU
  obtain ⟨hy, V, hv, hV⟩ := mem_nhds_iff'.mp hU
  by_cases he : y = x
  · subst y
    refine ⟨V, hv, ?_⟩
    rintro z (rfl | hz) h
    · exact hy
    · exact hV ⟨hz, h⟩
  refine ⟨V ∩ {toReal x}ᶜ, inter_mem hv
    (isClosed_singleton.compl_mem_nhds (fun e ↦ he (toReal.injective e))), ?_⟩
  rintro z (rfl | hz) h
  · exact (h.2 rfl).elim
  · exact hV ⟨hz, h.1⟩

open HalfDisc in
/-- The upper half-plane with any single axis point has its ordinary metric topology. -/
theorem half_disc : LocallyMetrizableSpace HalfDisc := by
  constructor
  intro x
  let s := insert x axisᶜ
  have hs : s ∈ 𝓝 x := by
    by_cases h : x ∈ axis
    · have he := eq_axisPt h
      refine mem_of_superset ((isOpen_insert_disc x.toPlane.1 zero_lt_one).mem_nhds
        (.inl he)) ?_
      rw [← he]
      exact insert_subset_insert fun _ hy ↦ (pos_of_mem_disc hy).ne'
    · exact mem_of_superset (isOpen_compl_axis.mem_nhds h) (subset_insert _ _)
  refine ⟨s, hs, projected continuous_toPlane toPlane_injective.injOn ?_⟩
  intro y hy U hU
  by_cases h : y ∈ axis
  · have he : y = x := hy.resolve_right (fun hn ↦ hn h)
    subst x
    obtain ⟨a, rfl⟩ : ∃ a, y = axisPt a := ⟨_, eq_axisPt h⟩
    obtain ⟨r, hr, hsub⟩ := (hasBasis_nhds_axisPt a).mem_iff.mp hU
    let V := {z : ℝ × ℝ | (z.1 - a)^2 + z.2^2 < r^2}
    have ho : IsOpen V := isOpen_lt (by fun_prop) continuous_const
    refine ⟨V, ho.mem_nhds (by simp only [V, mem_ofPred_eq, toPlane_axisPt, sub_self, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, add_zero]; positivity), ?_⟩
    rintro z (rfl | hz) hv
    · exact hsub (.inl rfl)
    · exact hsub (.inr ⟨hv, lt_of_le_of_ne z.snd_nonneg (Ne.symm hz)⟩)
  · rw [nhds_of_ne_zero h] at hU
    obtain ⟨V, hv, hsub⟩ := mem_comap.mp hU
    exact ⟨V, hv, fun _ _ h ↦ hsub h⟩

private theorem regular_part (s : Set X)
    (h : ∀ y ∈ s, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, ∀ z ∈ s, z ∈ closure V → z ∈ U) :
    RegularSpace s := by
  apply ((regularSpace_tfae s).out 1 4).mpr
  intro y t ht
  rw [nhds_subtype_eq_comap] at ht
  obtain ⟨U, hu, hsub⟩ := mem_comap.mp ht
  obtain ⟨V, hv, hh⟩ := h _ y.property U hu
  exact ⟨_, continuous_subtypeVal.continuousAt (mem_of_superset hv subset_closure),
    isClosed_closure.preimage continuous_subtypeVal, fun z hz ↦ hsub (hh _ z.property hz)⟩

private theorem metric_countable [T2Space X] [FirstCountableTopology X] {s : Set X}
    (hc : s.Countable) (x : X)
    (h : ∀ y ∈ s, ∀ U ∈ 𝓝 y, ∃ V ∈ 𝓝 y, ∀ z ∈ s, z ≠ x → z ∈ closure V → z ∈ U) :
    MetrizableSpace s := by
  have : Countable s := hc.to_subtype
  have : RegularSpace s := by
    apply regular_part
    intro y hy U hU
    obtain ⟨V, hv, hh⟩ := h y hy U hU
    by_cases hx : x ∈ U
    · exact ⟨V, hv, fun z hz hc ↦ by
        by_cases he : z = x
        · rwa [he]
        exact hh z hz he hc⟩
    obtain ⟨A, B, ha, hb, hy', hx', hd⟩ := t2_separation
      (show y ≠ x from fun he ↦ hx (he ▸ mem_of_mem_nhds hU))
    refine ⟨V ∩ A, inter_mem hv (ha.mem_nhds hy'), fun z hz hc ↦
      hh z hz ?_ (closure_mono inter_subset_left hc)⟩
    rintro rfl
    obtain ⟨t, ht, -, ht'⟩ := mem_closure_iff.mp hc B hb hx'
    exact disjoint_left.mp hd ht' ht
  infer_instance


private theorem isolated_rest [T2Space X] [FirstCountableTopology X] {s : Set X}
    (hc : s.Countable) (x : X) (h : ∀ y ∈ s, y ≠ x → IsOpen ({y} : Set X)) :
    MetrizableSpace s := by
  apply metric_countable hc x
  intro _ _ U hu
  refine ⟨U, hu, fun z hz he hc ↦ ?_⟩
  obtain ⟨_, rfl, hd⟩ := mem_closure_iff.mp hc _ (h _ hz he) (mem_singleton _)
  exact hd

open TwoLimitLattice in
/-- Delete one of the limits to obtain a countable metrizable neighbourhood. -/
theorem lattice_metric : LocallyMetrizableSpace TwoLimitLattice := by
  constructor
  rintro (⟨m, n⟩ | i)
  · exact ⟨_, (isOpen_singleton_pt m n).mem_nhds (mem_singleton _), by infer_instance⟩
  refine ⟨_, (isOpen_limNhd i 0).mem_nhds (lim_mem_limNhd.mpr rfl), ?_⟩
  let s := limNhd i 0
  have : RegularSpace s := by
    apply regular_part
    intro y hy U hu
    have hi (z) (hz : z ∈ s) (he : z ≠ lim i) : IsOpen ({z} : Set TwoLimitLattice) := by
      cases z with
      | pt m n => exact isOpen_singleton_pt _ _
      | lim j => exact (he (congrArg lim (lim_mem_limNhd.mp hz))).elim
    by_cases he : y = lim i
    · subst y
      refine ⟨U, hu, fun z hz h ↦ ?_⟩
      by_cases hz' : z = lim i
      · exact hz'.symm ▸ mem_of_mem_nhds hu
      obtain ⟨_, rfl, hd⟩ := mem_closure_iff.mp h _ (hi z hz hz') (mem_singleton _)
      exact hd
    · exact ⟨{y}, (hi y hy he).mem_nhds (mem_singleton _), fun _ _ h ↦
        singleton_subset_iff.mpr (mem_of_mem_nhds hu) (isClosed_singleton.closure_subset_iff.mpr
          subset_rfl h)⟩
  infer_instance

open RationalExtensionPlane in
/-- The rational points together with any one point are metrizable. -/
theorem rational_plane : LocallyMetrizableSpace RationalExtensionPlane := by
  constructor
  intro x
  have ho := isOpen_preimage_insert isOpen_univ (mem_univ (toPlane x))
  refine ⟨_, ho.mem_nhds (mem_insert _ _), isolated_rest
    (((countable_rationalPoints.mono inter_subset_left).insert _).preimage toPlane.injective) x ?_⟩
  intro y hy he
  exact isOpen_singleton ((hy.resolve_left (fun h ↦ he (toPlane.injective h))).1)

open IrrationalSlope in
/-- Only one point off the axis is needed in a neighbourhood. -/
theorem irrational : LocallyMetrizableSpace IrrationalSlope := by
  constructor
  intro p
  refine ⟨nhd p 1, (isOpen_nhd _ zero_lt_one).mem_nhds (mem_nhd_self _ _),
    metric_countable (to_countable _) p ?_⟩
  intro y _ U hu
  obtain ⟨r, hr, hs⟩ := (hasBasis_nhds y).mem_iff.mp hu
  have hh := half_pos hr
  refine ⟨_, (isOpen_nhd y hh).mem_nhds (mem_nhd_self _ _), ?_⟩
  intro z hz he hc
  have h₀ := (hz.resolve_left he).1
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (isOpen_nhd z hh) (mem_nhd_self _ _)
  rw [nhd_of_y_eq_zero h₀ _ hh] at hw
  apply hs
  obtain ⟨i, hi⟩ : ∃ i, |(w.x : ℝ) - y.proj i| < r / 2 := by
    rcases hw' with rfl | ⟨-, i, hi⟩
    · exact ⟨false, by simpa [proj_of_y_eq_zero hw.1] using hh⟩
    · exact ⟨i, hi⟩
  refine .inr ⟨h₀, i, ?_⟩
  rw [abs_lt] at hi ⊢
  have hd := abs_lt.mp hw.2
  constructor <;> linarith


open Gustin in
private theorem word_closed (x : Gustin) (k : ℕ) (s : Word)
    (hc : word s ∈ closure (basic x k)) : word s ∈ basic x k := by
  let M := (trunks x).sup fun t ↦ t.toFinset.sup (fun a ↦ a.val)
  have hm {t : List ℕ+} (ht : t ∈ trunks x) {a : ℕ+} (ha : a ∈ t) : a.val ≤ M :=
    (Finset.le_sup (f := fun b : ℕ+ ↦ b.val) (List.mem_toFinset.mpr ha)).trans
      (Finset.le_sup (f := fun t : List ℕ+ ↦ t.toFinset.sup (fun b ↦ b.val)) ht)
  have h : word s ∈ basic (word s) (M + 1) :=
    ⟨s.val, by simp [trunks], [], by simp⟩
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hc _ (isOpen_basic _ _) h
  cases w with
  | inr i => cases (show satellite i = word s from hw)
  | inl w =>
    obtain ⟨t, ht, r, hr, h₁⟩ := hw'
    obtain ⟨u, hu, v, hv, h₂⟩ := hw
    have he : u = s.val := by simpa [trunks] using hu
    subst u
    refine ⟨t, ht, ?_⟩
    rcases List.append_eq_append_iff.mp (hr.symm.trans hv) with ⟨a, ha, h'⟩ | ⟨a, ha, h'⟩
    · exact ⟨a, ha, fun b hb ↦ h₁ b (by rw [h']; simp [hb])⟩
    · cases a with
      | nil => exact ⟨[], by simp [ha]⟩
      | cons b bs =>
        exact (Nat.not_succ_le_self _ ((h₂ b (by rw [h']; simp)).trans
          (hm ht (by rw [ha]; simp)))).elim

open Gustin in
/-- The word points plus one satellite have a countable regular neighbourhood base. -/
theorem gustin : LocallyMetrizableSpace Gustin := by
  constructor
  intro x
  have hx := (nhds_basis x).mem_of_mem (i := 0) trivial
  refine ⟨_, hx, metric_countable (to_countable _) x ?_⟩
  intro y _ U hu
  obtain ⟨k, -, hk⟩ := (nhds_basis y).mem_iff.mp hu
  refine ⟨_, (nhds_basis y).mem_of_mem (i := k) trivial, ?_⟩
  rintro (s | i) hz he hc
  · exact hk (word_closed y k s hc)
  · exact (he hz).elim

private theorem sheet_metric [MetrizableSpace Y] {U : Set X} {V : Set Y}
    {f : X → Y} {g : Y → X} (hf : Continuous f) (hg : ContinuousOn g V)
    (h : ∀ x ∈ U, f x ∈ V ∧ g (f x) = x) : MetrizableSpace U := by
  apply projected hf
  · exact fun x hx y hy he ↦ (h x hx).2.symm.trans ((congrArg g he).trans (h y hy).2)
  intro x hx A ha
  have hh := hg _ (h x hx).1
  rw [ContinuousWithinAt, (h x hx).2] at hh
  exact ⟨_, mem_inf_principal.mp (hh ha), fun z hz hn ↦
    (h z hz).2 ▸ hn (h z hz).1⟩

open DoubleOriginPlane in
/-- At each origin keep only the corresponding half-plane. -/
theorem double_origin : LocallyMetrizableSpace DoubleOriginPlane := by
  constructor
  intro x
  rcases eq_origin'_or_eq_pt x with rfl | ⟨z, rfl⟩
  · refine ⟨_, isOpen_lower.mem_nhds origin'_mem_lower,
      sheet_metric continuous_proj continuousOn_ptLower_lowerPlane ?_⟩
    rintro _ (rfl | ⟨z, rfl, hz⟩)
    · exact ⟨.inl rfl, by simp [ptLower]⟩
    · have hn : z ≠ 0 := fun he ↦ hz.ne (he ▸ rfl)
      exact ⟨.inr hz, by simp [ptLower, hn]⟩
  by_cases h : z = 0
  · subst z
    refine ⟨_, isOpen_upper.mem_nhds (pt_mem_upper.mpr (.inl rfl)),
      sheet_metric continuous_proj continuousOn_pt_upperPlane ?_⟩
    rintro _ ⟨z, rfl, hz⟩
    exact ⟨hz, rfl⟩
  · refine ⟨_, isOpenEmbedding_away.isOpen_range.mem_nhds
      (show pt z ∈ range away from ⟨⟨z, h⟩, rfl⟩),
      sheet_metric continuous_proj continuousOn_pt_punctured ?_⟩
    rintro _ ⟨w, rfl⟩
    exact ⟨w.property, rfl⟩


private theorem second_insert [FirstCountableTopology X] [SecondCountableTopology Y]
    {f : Y → X} (hf : IsOpenEmbedding f) (x : X) :
    SecondCountableTopology (insert x (range f) : Set X) := by
  let s := insert x (range f)
  obtain ⟨U, hu, hb⟩ := (nhds_basis_opens x).exists_antitone_subbasis
  let B := range U ∪ (fun V ↦ f '' V) '' countableBasis Y
  have hc : B.Countable := (countable_range _).union ((countable_countableBasis _).image _)
  refine IsTopologicalBasis.secondCountableTopology ?_
    (hc.image (fun A ↦ (Subtype.val : s → X) ⁻¹' A))
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨A, (⟨n, rfl⟩ | ⟨V, hv, rfl⟩), rfl⟩
    · exact (hu n).2.preimage continuous_subtypeVal
    · exact (hf.isOpenMap _ ((isBasis_countableBasis Y).isOpen hv)).preimage continuous_subtypeVal
  intro y t hy ht
  have hm := ht.mem_nhds hy
  rw [nhds_subtype_eq_comap] at hm
  obtain ⟨W, hw, hW⟩ := mem_comap.mp hm
  rcases y with ⟨y, rfl | ⟨z, rfl⟩⟩
  · obtain ⟨n, hn⟩ := hb.mem_iff.mp hw
    exact ⟨_, ⟨U n, .inl ⟨n, rfl⟩, rfl⟩, (hu n).1, (preimage_mono hn).trans hW⟩
  · obtain ⟨V, hv, hz, hV⟩ :=
      (isBasis_countableBasis Y).mem_nhds_iff.mp (hf.continuous.tendsto z hw)
    exact ⟨_, ⟨f '' V, .inr ⟨V, hv, rfl⟩, rfl⟩, ⟨z, hz, rfl⟩,
      (preimage_mono (image_subset_iff.mpr hV)).trans hW⟩

open Niemytzki in
/-- A countable base on the open half-plane and a countable base at a single
boundary point suffice for a metrizable neighbourhood. -/
theorem niemytzki : LocallyMetrizableSpace Niemytzki := by
  constructor
  intro x
  have h := second_insert isOpenEmbedding_ofUpper x
  rw [range_ofUpper] at h
  refine ⟨insert x axisᶜ, ?_, by infer_instance⟩
  by_cases hx : x ∈ axis
  · have he := eq_axisPt hx
    refine mem_of_superset ((isOpen_insert_disc x.toPlane.1 zero_lt_one).mem_nhds (.inl he)) ?_
    rw [← he]
    exact insert_subset_insert fun _ hy ↦ (pos_of_mem_disc hy).ne'
  · exact mem_of_superset (isOpen_compl_axis.mem_nhds hx) (subset_insert _ _)

end TopologyByExample.LocalMore

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.LocalSeparation
section _Consolidated_009

/-!
# Local separation near exceptional points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter OnePoint

namespace TopologyByExample.LocallyHausdorffSpace

variable {X : Type*} [TopologicalSpace X]

/-- Deleting one of the two exceptional points gives a Hausdorff neighbourhood. -/
theorem two [T1Space X] (p q : X) (h : ∀ x : X, x ≠ p → x ≠ q → IsOpen ({x} : Set X)) :
    LocallyHausdorffSpace X := by
  have aux (U : Set X) (a : X) (ha : a ∈ U)
      (hu : ∀ x ∈ U, x ≠ a → IsOpen ({x} : Set X)) : T2Space U := by
    have : CompletelyNormalSpace U := by
      apply completelyNormalSpace_of_forall_ne_isOpen_singleton ⟨a, ha⟩
      intro x hx
      have ho := (hu x x.property (fun e ↦ hx (Subtype.ext e))).preimage
        (continuous_subtypeVal (p := (· ∈ U)))
      rwa [show (Subtype.val ⁻¹' {x.val} : Set U) = {x} from
        Set.ext fun _ ↦ Subtype.val_injective.eq_iff] at ho
    infer_instance
  by_cases he : p = q
  · subst q
    have : CompletelyNormalSpace X :=
      completelyNormalSpace_of_forall_ne_isOpen_singleton p fun x hx ↦ h x hx hx
    exact of_t2
  constructor
  intro x
  by_cases hx : x = q
  · subst x
    exact ⟨{p}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm he),
      aux _ q (Ne.symm he) fun y hy hn ↦ h y hy hn⟩
  exact ⟨{q}ᶜ, isClosed_singleton.isOpen_compl.mem_nhds hx,
    aux _ p he fun y hy hn ↦ h y hn hy⟩

/-- Only the original exceptional point and infinity can fail to be isolated. -/
theorem opc (_ : T1Space X) (_ : AlmostDiscreteSpace X) : LocallyHausdorffSpace (OnePoint X) := by
  obtain ⟨p, _, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  apply two (p : OnePoint X) ∞
  intro x hx hi
  induction x using OnePoint.rec with
  | infty => exact (hi rfl).elim
  | coe x =>
    simpa using isOpen_image_coe.mpr (hp x (fun he ↦ hx (by rw [he])))

omit [TopologicalSpace X] in
/-- The exceptional pair consists of the two points at infinity. -/
theorem modified : LocallyHausdorffSpace (ModifiedFort X) := by
  apply two (ModifiedFort.infty false) (ModifiedFort.infty true)
  intro x hx hy
  cases x with
  | coe y => exact ModifiedFort.isOpen_singleton_some y
  | infty b => cases b <;> contradiction

private theorem open_chart [h : LocallyHausdorffSpace X] (x : X) :
    ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ T2Space U := by
  obtain ⟨s, hs, ht⟩ := h.out x
  exact ⟨interior s, isOpen_interior, mem_interior_iff_mem_nhds.mpr hs,
    (IsEmbedding.inclusion interior_subset).t2Space⟩

private theorem separate {U : Set X} (ho : IsOpen U) [T2Space U] {x y : X}
    (hx : x ∈ U) (hy : y ∈ U) (hn : x ≠ y) : Disjoint (𝓝 x) (𝓝 y) := by
  have h := disjoint_nhds_nhds.mpr (show (⟨x, hx⟩ : U) ≠ ⟨y, hy⟩ from
    fun he ↦ hn (congrArg Subtype.val he))
  rw [← ho.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨x, hx⟩,
    ← ho.isOpenEmbedding_subtypeVal.map_nhds_eq ⟨y, hy⟩]
  exact (disjoint_map Subtype.val_injective).mpr h

/-- A point with only dense neighbourhoods prevents local Hausdorffness. -/
theorem dense [Nontrivial X] {x : X} (hd : ∀ U ∈ 𝓝 x, Dense U) :
    ¬LocallyHausdorffSpace X := by
  intro h
  have := t1 (X := X)
  obtain ⟨U, ho, hx, ht⟩ := open_chart x
  obtain ⟨y, hy, hn⟩ := (hd U (ho.mem_nhds hx)).inter_open_nonempty _
    (isClosed_singleton (x := x)).isOpen_compl (nonempty_compl.mpr (singleton_ne_univ x))
  obtain ⟨V, hv, W, hw, hdis⟩ := Filter.disjoint_iff.mp (separate ho hx hn (Ne.symm hy))
  obtain ⟨z, hz, hz'⟩ := (hd V hv).inter_open_nonempty _ isOpen_interior
    ⟨y, mem_interior_iff_mem_nhds.mpr hw⟩
  exact disjoint_left.mp hdis hz' (interior_subset hz)

/-- All neighbourhoods at infinity are dense. -/
theorem rationals : ¬LocallyHausdorffSpace (OnePoint ℚ) :=
  dense fun _ ↦ OpcRationals.dense_of_mem_nhds_infty

/-- Removing a countable set leaves a dense set of reals. -/
theorem reals : ¬LocallyHausdorffSpace RealsCocountablePoint := by
  have : Nontrivial RealsCocountablePoint := ⟨⟨_, _, RealsCocountablePoint.ofReal_ne_infty 0⟩⟩
  exact dense fun _ ↦ RealsCocountablePoint.dense_of_mem_nhds_infty

open ConvergingSequenceNonHausdorff in
/-- Every neighbourhood of the last point contains a whole non-Hausdorff copy. -/
theorem sequence : ¬LocallyHausdorffSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  intro h
  obtain ⟨U, hU, hT⟩ := h.out ∞
  obtain ⟨n, _, hn⟩ := ConvergingSequenceNonHausdorff.hasBasis_nhds_infty.mem_iff.mp hU
  let f : OnePoint SequentialFan → U := fun x ↦ ⟨incl n x, hn (coe_mem_tail.mpr le_rfl)⟩
  have hc : Continuous f := (continuous_incl n).subtype_mk _
  have hi : Function.Injective f := fun _ _ e ↦ incl_injective n (congrArg Subtype.val e)
  have : T2Space (OnePoint SequentialFan) := T2Space.of_injective_continuous hi hc
  exact DomainTheorySeedValues.opcSequentialFan_not_locallyCompactSpace inferInstance

open CofiniteLeftRayOmegaOne in
/-- A countable increasing sequence of infinite ordinals has an upper bound. -/
theorem left : ¬LocallyHausdorffSpace CofiniteLeftRayOmegaOne := by
  intro h
  obtain ⟨a, ha⟩ := exists_forall_nat_lt
  let f (n : ℕ) := Order.succ^[n] a
  have hf : StrictMono f := strictMono_nat_of_lt_succ fun n ↦ by
    simp only [f, Function.iterate_succ_apply']
    exact Order.lt_succ _
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range f)
  obtain ⟨U, ho, hu, ht⟩ := open_chart (show CofiniteLeftRayOmegaOne from b)
  obtain ⟨F, hF, _, hFU⟩ := CofiniteLeftRayOmegaOne.mem_nhds_iff.mp (ho.mem_nhds hu)
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := ((infinite_range_of_injective hf.injective).sdiff hF).nonempty
  have hl : f n < b := (hf n.lt_succ_self).trans_le (hb (mem_range_self _))
  have hn' (m : ℕ) : nat m < f n := (ha m).trans_le (hf.monotone n.zero_le)
  exact not_disjoint_nhds hn' (fun m ↦ (hn' m).trans hl)
    (separate ho (hFU ⟨hl.le, hn⟩) hu hl.ne)

end TopologyByExample.LocallyHausdorffSpace

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.MichaelLocal
section _Consolidated_010

/-!
# Neighbourhoods of rational points on the Michael line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.MichaelLine

/-- The point corresponding to zero has no countable neighbourhood. -/
theorem not_locallyCountable : ¬ LocallyCountableSpace MichaelLine := by
  intro h
  obtain ⟨s, hs, hc⟩ := h.out (toReal.symm 0)
  obtain ⟨t, ht, hts⟩ := (mem_nhds_of_not_irrational (by simp)).mp hs
  obtain ⟨a, b, h0, hab⟩ := mem_nhds_iff_exists_Ioo_subset.mp ht
  have hi : (Set.Ioo a b).Countable := by
    apply (hc.image toReal).mono
    intro x hx
    exact ⟨toReal.symm x, hts (by simpa using hab hx), toReal.apply_symm_apply x⟩
  exact (not_le.mpr (h0.1.trans h0.2)) (Cardinal.Real.Ioo_countable_iff.mp hi)

end TopologyByExample.MichaelLine

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.MillerLocalSubcontinua
section _Consolidated_011

/-!
# Local subcontinua of closed connected sets

Boundary bumping only needs compactness of the part outside the chosen open
set. In a proper metric space this gives a compact nondegenerate connected
piece through any point of a nondegenerate closed connected set, inside any
prescribed neighborhood.

The boundary-bumping argument is adapted from the canonical Sierpiński module,
written by Claude (Anthropic's AI model). This file was written by Codex
(OpenAI's AI model) working under the direction of David R. MacIver, who reviews
it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Topology

namespace TopologyByExample.MillerTheory

variable {X : Type*} [TopologicalSpace X]

/-- Boundary bumping with compactness required only for the complementary part. -/
theorem connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff [T2Space X]
    {D U : Set X} (hDc : IsPreconnected D) (hD : IsCompact (D \ U))
    (hDU : (D ∩ U).Nonempty) {x : X} (hx : x ∈ D \ U) :
    (connectedComponentIn (D \ U) x ∩ closure U).Nonempty := by
  by_contra hK
  rw [not_nonempty_iff_eq_empty] at hK
  have : CompactSpace (D \ U : Set X) := isCompact_iff_compactSpace.1 hD
  set T : Set (D \ U : Set X) := (↑) ⁻¹' closure U
  have hT : IsClosed T := isClosed_closure.preimage continuous_subtypeVal
  -- The component of `x` in `D \ U` is the intersection of the clopen sets containing it, so
  -- finitely many of them already miss the compact set `T`.
  let ι := {s : Set (D \ U : Set X) // IsClopen s ∧ ⟨x, hx⟩ ∈ s}
  have h : Disjoint T (⋂ s : ι, s.val) := by
    rw [← connectedComponent_eq_iInter_isClopen, Set.disjoint_left]
    intro z hzT hzK
    have hz : (z : X) ∈ connectedComponentIn (D \ U) x := by
      rw [connectedComponentIn_eq_image hx]
      exact mem_image_of_mem _ hzK
    exact (eq_empty_iff_forall_notMem.1 hK) z ⟨hz, hzT⟩
  obtain ⟨u, hu⟩ := hT.isCompact.elim_finite_subfamily_closed (fun s : ι ↦ s.val)
    (fun s ↦ s.property.1.1) h
  set W : Set (D \ U : Set X) := ⋂ i ∈ u, i.val
  have hW : IsClopen W := isClopen_biInter_finset fun i _ ↦ i.property.1
  have hxW : (⟨x, hx⟩ : (D \ U : Set X)) ∈ W := mem_iInter₂.2 fun i _ ↦ i.property.2
  have hWT : ∀ z ∈ W, (z : X) ∉ closure U := fun z hzW hzT ↦ hu.notMem_of_mem_left hzT hzW
  obtain ⟨O, hO, hOW⟩ := isOpen_induced_iff.1 hW.isOpen
  have hWc : IsClosed (((↑) : (D \ U : Set X) → X) '' W) :=
    (hW.isClosed.isCompact.image continuous_subtypeVal).isClosed
  -- The image of `W` is relatively clopen in `D`, so it is all of `D`; but `D` meets `U`.
  have hcov : D ⊆ O \ closure U ∪ (((↑) : (D \ U : Set X) → X) '' W)ᶜ := by
    intro z hzD
    by_cases hz : z ∈ ((↑) : (D \ U : Set X) → X) '' W
    · obtain ⟨w, hwW, rfl⟩ := hz
      refine Or.inl ⟨?_, hWT w hwW⟩
      rwa [← hOW] at hwW
    · exact Or.inr hz
  have hdisj : D ∩ ((O \ closure U) ∩ (((↑) : (D \ U : Set X) → X) '' W)ᶜ) = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    rintro z ⟨hzD, ⟨hzO, hzU⟩, hzW⟩
    have hzDU : z ∈ D \ U := ⟨hzD, fun h ↦ hzU (subset_closure h)⟩
    refine hzW ⟨⟨z, hzDU⟩, ?_, rfl⟩
    rwa [← hOW]
  rcases isPreconnected_iff_subset_of_disjoint.1 hDc _ _ (hO.sdiff isClosed_closure)
      hWc.isOpen_compl hcov hdisj with hDO | hDW
  · obtain ⟨z, hzD, hzU⟩ := hDU
    exact (hDO hzD).2 (subset_closure hzU)
  · exact hDW hx.1 (mem_image_of_mem _ hxW)

/-- A nontrivial closed connected set has a compact nontrivial connected piece
through each of its points inside every neighborhood, in a proper metric space. -/
theorem exists_local_subcontinuum {X : Type*} [MetricSpace X] [ProperSpace X]
    {B : Set X} (hB : IsClosed B) (hBc : IsPreconnected B) (hBn : ¬ B.Subsingleton)
    {x : X} (hx : x ∈ B) {O : Set X} (hO : O ∈ 𝓝 x) :
    ∃ R : Set X, x ∈ R ∧ R ⊆ B ∩ O ∧ IsCompact R ∧ IsPreconnected R ∧
      ¬ R.Subsingleton := by
  obtain ⟨y, hy, hxy⟩ : ∃ y ∈ B, x ≠ y := by
    by_contra! h
    exact hBn (fun u hu v hv ↦ (h u hu).symm.trans (h v hv))
  obtain ⟨ε, hε, hεO⟩ := Metric.nhds_basis_closedBall.mem_iff.mp hO
  let r := min ε (dist x y / 2)
  have hd : 0 < dist x y := dist_pos.mpr hxy
  have hr : 0 < r := lt_min hε (half_pos hd)
  have hry : r < dist x y := (min_le_right _ _).trans_lt (half_lt_self hd)
  have hrO : Metric.closedBall x r ⊆ O :=
    (Metric.closedBall_subset_closedBall (min_le_left _ _)).trans hεO
  let U := (Metric.closedBall x r)ᶜ
  have hU : IsOpen U := Metric.isClosed_closedBall.isOpen_compl
  have hyU : y ∈ U := by simpa [U, Metric.mem_closedBall, dist_comm] using hry
  have hxD : x ∈ B \ U := ⟨hx, by simp [U, hr.le]⟩
  have hDc : IsCompact (B \ U) := by
    simpa [U] using (isCompact_closedBall x r).inter_left hB
  obtain ⟨z, hzR, hzU⟩ :=
    connectedComponentIn_diff_inter_closure_nonempty_of_compact_diff
      hBc hDc ⟨y, hy, hyU⟩ hxD
  let R := connectedComponentIn (B \ U) x
  have hRD : R ⊆ B \ U := connectedComponentIn_subset _ _
  have hRb : R ⊆ Metric.closedBall x r := by
    intro p hp
    simpa [U] using (hRD hp).2
  have hznot : z ∉ Metric.ball x r := by
    apply closure_minimal (s := U) (t := (Metric.ball x r)ᶜ) _
      Metric.isOpen_ball.isClosed_compl hzU
    exact compl_subset_compl.mpr Metric.ball_subset_closedBall
  refine ⟨R, mem_connectedComponentIn hxD,
    fun p hp ↦ ⟨(hRD hp).1, hrO (hRb hp)⟩,
    hDc.of_isClosed_subset (isClosed_connectedComponentIn_of_isClosed (hB.sdiff hU) x) hRD,
    isPreconnected_connectedComponentIn, ?_⟩
  intro hs
  have he : z = x := hs hzR (mem_connectedComponentIn hxD)
  exact hznot (he ▸ Metric.mem_ball_self hr)

end TopologyByExample.MillerTheory

end
end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.MillerPlaneContinuum
section _Consolidated_012

/-!
# An actual planar indecomposable continuum with a literal Cantor strip

Binary inverse-branch coding is onto the tent inverse limit. Its quotient
property descends the explicit polygonal-arch parametrization to a closed
plane embedding. The resulting homeomorphism proves that the compact plane
carrier is nondegenerate, connected and indecomposable, while retaining its
exact rectangular Cantor strip.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample

/-- Indecomposability of compact connected covers is preserved by a homeomorphism. -/
theorem IndecomposableSpace.of_homeomorph {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (hX : IndecomposableSpace X) (e : X ≃ₜ Y) :
    IndecomposableSpace Y := by
  intro A B hAc hA hBc hB hcover
  have hcov : e ⁻¹' A ∪ e ⁻¹' B = univ := by rw [← preimage_union, hcover, preimage_univ]
  rcases hX _ _ (e.isCompact_preimage.mpr hAc) (e.isPreconnected_preimage.mpr hA)
      (e.isCompact_preimage.mpr hBc) (e.isPreconnected_preimage.mpr hB) hcov with h | h
  · left
    exact eq_univ_of_forall fun y ↦ by
      obtain ⟨x, rfl⟩ := e.surjective y
      exact show x ∈ e ⁻¹' A from h ▸ mem_univ x
  · right
    exact eq_univ_of_forall fun y ↦ by
      obtain ⟨x, rfl⟩ := e.surjective y
      exact show x ∈ e ⁻¹' B from h ▸ mem_univ x

namespace BucketHandle

/-- Every actual inverse-limit point has a binary inverse-branch code. -/
theorem surjective_binaryCoding : Function.Surjective binaryCoding := by
  intro x
  let s : ℕ → Bool := fun n ↦ decide (1 / 2 < (x.val (n + 1) : ℝ))
  have hcoord (n : ℕ) : binaryCoordinate n (s, x.val 0) = x.val n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      change (if s n then rightBranch (binaryCoordinate n (s, x.val 0))
        else leftBranch (binaryCoordinate n (s, x.val 0))) = _
      rw [ih, ← x.property n]
      exact branch_selected (x.val (n + 1))
  exact ⟨(s, x.val 0), Subtype.ext (funext hcoord)⟩

/-- Compact binary coding is a quotient map onto the actual tent inverse limit. -/
theorem isQuotientMap_binaryCoding : IsQuotientMap binaryCoding :=
  IsQuotientMap.of_surjective_continuous surjective_binaryCoding binaryCoding.continuous

end BucketHandle

namespace MillerPlane

open BucketHandle

/-- A chosen binary code for each point of the inverse limit. -/
def codeSection (x : BucketHandle.Space) : (ℕ → Bool) × I := (surjective_binaryCoding x).choose

/-- The chosen code represents exactly its specified inverse-limit point. -/
theorem binaryCoding_codeSection (x : BucketHandle.Space) : binaryCoding (codeSection x) = x :=
  (surjective_binaryCoding x).choose_spec

/-- The descended actual plane map from the tent inverse limit. -/
def embeddingMap (x : BucketHandle.Space) : ℝ × ℝ := parameterMap (codeSection x)

/-- Descending the parametrization retains every original plane value. -/
theorem embeddingMap_binaryCoding (p : (ℕ → Bool) × I) :
    embeddingMap (binaryCoding p) = parameterMap p :=
  parameterMap_eq_of_binaryCoding_eq (binaryCoding_codeSection (binaryCoding p))

/-- The descended plane map is continuous by the actual quotient property. -/
theorem continuous_embeddingMap : Continuous embeddingMap := by
  apply isQuotientMap_binaryCoding.continuous_iff.mpr
  have he : embeddingMap ∘ binaryCoding = parameterMap := funext embeddingMap_binaryCoding
  rw [he]
  exact parameterMap.continuous

/-- The exact fibre theorem makes the descended map injective. -/
theorem injective_embeddingMap : Function.Injective embeddingMap := by
  intro x y he
  have h := binaryCoding_eq_of_parameterMap_eq he
  simpa only [binaryCoding_codeSection] using h

/-- The descended map has exactly the explicit compact plane carrier as range. -/
theorem range_embeddingMap : range embeddingMap = carrier := by
  apply Subset.antisymm
  · rintro z ⟨x, rfl⟩
    exact ⟨codeSection x, rfl⟩
  · rintro z ⟨p, rfl⟩
    exact ⟨binaryCoding p, embeddingMap_binaryCoding p⟩

/-- The tent inverse limit is actually embedded as a closed subset of the plane. -/
theorem isClosedEmbedding_embeddingMap : IsClosedEmbedding embeddingMap :=
  continuous_embeddingMap.isClosedEmbedding injective_embeddingMap

/-- The explicit planar carrier is homeomorphic to the actual tent inverse limit. -/
def carrierHomeomorph : BucketHandle.Space ≃ₜ carrier :=
  isClosedEmbedding_embeddingMap.isEmbedding.toHomeomorph.trans
    (Homeomorph.setCongr range_embeddingMap)

instance : CompactSpace carrier := carrierHomeomorph.compactSpace

instance : Nontrivial carrier := carrierHomeomorph.symm.toEquiv.nontrivial

instance : ConnectedSpace carrier :=
  carrierHomeomorph.surjective.connectedSpace carrierHomeomorph.continuous

/-- The actual plane carrier is a connected compact subset. -/
theorem isConnected_carrier : IsConnected carrier :=
  isConnected_iff_connectedSpace.mpr inferInstance

/-- The actual plane carrier is indecomposable. -/
theorem indecomposable_carrier : IndecomposableSpace carrier :=
  BucketHandle.indecomposable.of_homeomorph carrierHomeomorph

end MillerPlane
end TopologyByExample

end
end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.MillerWideConnected
section _Consolidated_013

/-!
# Wide connectedness from countable composant intersections

A widely connected space is preconnected and every nondegenerate connected
subset is dense. A connected subset of a compact Hausdorff space whose
intersection with each composant is countable has this property. Nontrivial
widely connected T1 spaces remain connected after removal of one point and
therefore have no dispersion point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Every nondegenerate connected subset of a widely connected space is dense. -/
class WidelyConnectedSpace (X : Type*) [TopologicalSpace X] : Prop
    extends PreconnectedSpace X where
  /-- The density requirement applies only to sets with at least two points. -/
  dense_of_preconnected : ∀ S : Set X, IsPreconnected S → ¬S.Subsingleton → Dense S

variable {X : Type*} [TopologicalSpace X]

/-- Countable intersections with composants force a nondegenerate connected subset to be dense. -/
theorem dense_of_countable_composant_intersections [CompactSpace X] [T2Space X]
    {M S : Set X} (hM : ∀ x : X, (M ∩ composant x).Countable)
    (hSM : S ⊆ M) (hS : IsPreconnected S) (hSn : ¬S.Subsingleton) : Dense S := by
  rw [dense_iff_closure_eq]
  by_contra hproper
  obtain ⟨x, hx, y, hy, hxy⟩ := Set.not_subsingleton_iff.mp hSn
  have hsub : S ⊆ M ∩ composant x := by
    intro z hz
    exact ⟨hSM hz, closure S, isClosed_closure.isCompact, hS.closure, hproper,
      subset_closure hx, subset_closure hz⟩
  exact hxy ((hM x).isTotallyDisconnected S hsub hS hx hy)

/-- A connected subspace meeting each composant countably is widely connected. -/
theorem widelyConnectedSpace_of_countable_composant_intersections
    [CompactSpace X] [T2Space X] {M : Set X} (hMc : IsPreconnected M)
    (hM : ∀ x : X, (M ∩ composant x).Countable) : WidelyConnectedSpace M where
  isPreconnected_univ := (isPreconnected_iff_preconnectedSpace.mp hMc).isPreconnected_univ
  dense_of_preconnected S hS hSn := by
    apply IsInducing.subtypeVal.dense_iff.mpr
    have hnon : ¬(Subtype.val '' S : Set X).Subsingleton := by
      intro hs
      apply hSn
      intro x hx y hy
      exact Subtype.ext (hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    have hd := dense_of_countable_composant_intersections hM
      (show (Subtype.val '' S : Set X) ⊆ M from by rintro _ ⟨x, _, rfl⟩; exact x.property)
      (hS.image Subtype.val continuous_subtypeVal.continuousOn) hnon
    exact fun x ↦ hd x.val

/-- Removing one point from a widely connected T1 space leaves a connected set. -/
theorem WidelyConnectedSpace.isPreconnected_puncture [T1Space X] [WidelyConnectedSpace X]
    (p : X) : IsPreconnected ({p}ᶜ : Set X) := by
  rw [isPreconnected_closed_iff]
  intro U V hU hV hcover hUne hVne
  by_contra hdis
  obtain ⟨u, hup, hu⟩ := hUne
  obtain ⟨v, hvp, hv⟩ := hVne
  have huv : ∀ x ∈ U ∩ V, x = p := by
    intro x hx
    by_contra hxp
    exact hdis ⟨x, hxp, hx⟩
  have hcov : insert p U ∪ insert p V = (univ : Set X) := by
    apply eq_univ_of_forall
    intro x
    by_cases hxp : x = p
    · exact Or.inl (Or.inl hxp)
    · exact (hcover hxp).imp Or.inr Or.inr
  have hinter : (insert p U ∩ insert p V).Subsingleton := by
    intro x hx y hy
    have hpoint (z : X) (hz : z ∈ insert p U ∩ insert p V) : z = p := by
      rcases hz.1 with he | hu'
      · exact he
      rcases hz.2 with he | hv'
      · exact he
      exact huv z ⟨hu', hv'⟩
    exact (hpoint x hx).trans (hpoint y hy).symm
  have hconn : IsPreconnected (insert p U) :=
    isPreconnected_left_of_closed_cover (isClosed_singleton.union hU)
      (isClosed_singleton.union hV) hcov
      hinter.isPreconnected
  have hnon : ¬(insert p U).Subsingleton := fun hs ↦
    hup (hs (Or.inr hu) (Or.inl rfl))
  have hd := WidelyConnectedSpace.dense_of_preconnected (insert p U) hconn hnon
  have hUc : IsClosed (insert p U) := isClosed_singleton.union hU
  have hvU : v ∈ insert p U := hUc.closure_eq ▸ hd v
  rcases hvU with he | hvU
  · exact hvp he
  · exact hvp (huv v ⟨hvU, hv⟩)

/-- A nontrivial widely connected T1 space has no dispersion point. -/
theorem WidelyConnectedSpace.not_hasDispersionPoint [T1Space X] [Nontrivial X]
    [WidelyConnectedSpace X] : ¬HasDispersionPoint X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  have hsub := hp _ subset_rfl (WidelyConnectedSpace.isPreconnected_puncture p)
  have hfin : (univ : Set X).Finite := (hsub.finite.insert p).subset (by
    intro x _
    by_cases hx : x = p
    · exact Or.inl hx
    · exact Or.inr hx)
  have hall := isPreconnected_univ.isDiscrete_iff_subsingleton.mp hfin.isDiscrete
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  exact hxy (hall (mem_univ x) (mem_univ y))

end TopologyByExample

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.NonPPointClopenSequence
section _Consolidated_014

/-!
# Countable clopen sequences approaching a non-P-point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace Cardinal
namespace TopologyByExample.ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]

/-- Failure of the P-point property is witnessed by a countable union of clopens
whose closure contains the point although the union omits it. -/
theorem exists_clopen_sequence_of_not_pPoint {p : X} (hp : ¬SpecialPoints.IsPPoint p) :
    ∃ A : ℕ → Clopens X, p ∈ closure (⋃ n, (A n : Set X)) ∧ ∀ n, p ∉ A n := by
  classical
  by_contra hn
  apply hp
  constructor
  intro S hc hSn
  let : Countable S := hc.to_subtype
  have hex (U : S) : ∃ D : Clopens X, p ∈ D ∧ (D : Set X) ⊆ U.val := by
    obtain ⟨V, hVU, hV, hpV⟩ := mem_nhds_iff.mp (hSn U.val U.property)
    obtain ⟨D, hD, hpD, hDV⟩ := exists_isClopen_mem_of_isOpen hV hpV
    exact ⟨⟨D, hD⟩, hpD, hDV.trans hVU⟩
  choose D hpD hDU using hex
  let E : Option S → Clopens X := fun i ↦ i.elim ⊥ (fun U ↦ (D U)ᶜ)
  obtain ⟨e, he⟩ := exists_surjective_nat (Option S)
  let A : ℕ → Clopens X := E ∘ e
  have hpA (n) : p ∉ A n := by
    change p ∉ E (e n)
    cases h : e n with
    | none => exact notMem_empty _
    | some U => exact fun h ↦ h (hpD U)
  have hpcl : p ∉ closure (⋃ n, (A n : Set X)) := fun h ↦ hn ⟨A, h, hpA⟩
  apply mem_of_superset (isClosed_closure.isOpen_compl.mem_nhds hpcl)
  intro x hx
  apply mem_sInter.mpr
  intro U hU
  by_contra hxU
  obtain ⟨n, hn⟩ := he (some ⟨U, hU⟩)
  have hxA : x ∈ A n := by
    change x ∈ E (e n)
    rw [hn]
    exact fun hxD ↦ hxU (hDU ⟨U, hU⟩ hxD)
  exact hx (subset_closure (mem_iUnion.mpr ⟨n, hxA⟩))

variable {X : Type} [TopologicalSpace X]

/-- CH enumerates the clopen neighborhoods of a given point in omega-one stages. -/
theorem exists_clopen_nhds_enumeration_of_ch [CompactSpace X]
    (hCH : continuum.{0} = aleph 1) (hw : WeightAtMost X continuum) (p : X) :
    ∃ C : OmegaOne → Clopens X, (∀ a, p ∈ C a) ∧
      ∀ U : Clopens X, p ∈ U → ∃ a, C a = U := by
  classical
  obtain ⟨A, hA⟩ := exists_clopen_enumeration_of_ch hCH hw
  let C (a : OmegaOne) : Clopens X := if p ∈ A a then A a else ⊤
  refine ⟨C, fun a ↦ ?_, ?_⟩
  · dsimp [C]
    split_ifs with h
    · exact h
    · exact mem_univ _
  · intro U hpU
    obtain ⟨a, rfl⟩ := hA U
    exact ⟨a, ite_eq_left hpU⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.OnePointCompactificationRealTvsArcs
section _Consolidated_015

/-!
# Local connectedness by embedded arcs of one-point compactifications of real TVSs

If `E` is a Hausdorff real topological vector space that is not locally compact, then its
one-point compactification `OnePoint E` is locally connected by embedded arcs.

* At finite points `x : E`, balanced open neighbourhoods of `0` translate to star-shaped open
  neighbourhoods of `x` in `E` (open in `OnePoint E`), which are connected by embedded arcs
  using one or two line segments.
* At `∞`, every open neighbourhood `U = (E \ C) ∪ {∞}` (with `C ⊆ E` compact) is itself
  connected by embedded arcs: because `E` is not locally compact, from any `p ∉ C` there is a
  ray `{p + s • v : s ≥ 0}` avoiding `C`. Such a ray together with `∞` is an embedded arc in
  `OnePoint E`. Two finite points of `U` are joined either by two segments in `E \ C` (if their
  rays meet) or by the concatenation of their two rays through `∞` (if their rays are disjoint).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology OnePoint

namespace TopologyByExample.SatW1

section RealTVS

variable {E : Type*} [TopologicalSpace E] [AddCommGroup E] [Module ℝ E]
  [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

omit [IsTopologicalAddGroup E] in
/-- Every neighbourhood of `0` in a real topological vector space contains a balanced open
neighbourhood of `0`. -/
private theorem exists_balanced_open_nhds {U : Set E} (hU : U ∈ 𝓝 (0 : E)) :
    ∃ B : Set E, IsOpen B ∧ (0 : E) ∈ B ∧ B ⊆ U ∧
      ∀ r : ℝ, |r| ≤ 1 → ∀ x ∈ B, r • x ∈ B := by
  have hcont : ContinuousAt (fun p : ℝ × E ↦ p.1 • p.2) (0, 0) :=
    continuous_smul.continuousAt
  have hpre : (fun p : ℝ × E ↦ p.1 • p.2) ⁻¹' U ∈ 𝓝 ((0 : ℝ), (0 : E)) := by
    apply hcont
    simpa only [zero_smul] using hU
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
  obtain ⟨A, hA, V, hV, hAV⟩ := hpre
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hA
  obtain ⟨W, hWV, hWo, h0W⟩ := mem_nhds_iff.mp hV
  let B : Set E := ⋃ (r : ℝ) (_ : 0 < |r| ∧ |r| < δ), (fun x : E ↦ r • x) '' W
  refine ⟨B, ?_, ?_, ?_, ?_⟩
  · refine isOpen_iUnion fun r ↦ isOpen_iUnion fun hr ↦ ?_
    have hr0 : r ≠ 0 := abs_pos.mp hr.1
    exact (Homeomorph.smulOfNeZero r hr0).isOpenMap W hWo
  · refine mem_iUnion.mpr ⟨δ / 2, mem_iUnion.mpr ⟨⟨by
      rw [abs_of_pos (half_pos hδ)]; exact half_pos hδ,
      by rw [abs_of_pos (half_pos hδ)]; exact half_lt_self hδ⟩, 0, h0W, smul_zero _⟩⟩
  · rintro y hy
    obtain ⟨r, hr⟩ := mem_iUnion.mp hy
    obtain ⟨hrb, w, hwW, rfl⟩ := mem_iUnion.mp hr
    have hrA : r ∈ A := hball (by simpa [Metric.mem_ball, Real.dist_eq] using hrb.2)
    exact hAV (show (r, w) ∈ A ×ˢ V from ⟨hrA, hWV hwW⟩)
  · intro a ha x hx
    by_cases ha0 : a = 0
    · subst ha0
      rw [zero_smul]
      exact mem_iUnion.mpr ⟨δ / 2, mem_iUnion.mpr ⟨⟨by
        rw [abs_of_pos (half_pos hδ)]; exact half_pos hδ,
        by rw [abs_of_pos (half_pos hδ)]; exact half_lt_self hδ⟩, 0, h0W, smul_zero _⟩⟩
    · obtain ⟨r, hr⟩ := mem_iUnion.mp hx
      obtain ⟨⟨hr1, hr2⟩, w, hwW, rfl⟩ := mem_iUnion.mp hr
      refine mem_iUnion.mpr ⟨a * r, mem_iUnion.mpr ⟨⟨?_, ?_⟩, w, hwW, mul_smul a r w⟩⟩
      · rw [abs_mul]
        exact mul_pos (abs_pos.mpr ha0) hr1
      · rw [abs_mul]
        calc |a| * |r| ≤ 1 * |r| := mul_le_mul_of_nonneg_right ha (abs_nonneg r)
          _ = |r| := one_mul _
          _ < δ := hr2

/-- A closed line segment `[a, b]` inside `S` gives an injective path from `a` to `b`. -/
private theorem exists_injective_path_segment {S : Set E} {a b : E}
    (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b)
    (hseg : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • a + t • b ∈ S) :
    ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, Function.Injective γ := by
  let f : unitInterval → S := fun t ↦ ⟨(1 - t.val) • a + t.val • b, hseg t.val t.property⟩
  have hf : Continuous f :=
    (((continuous_const.sub continuous_subtypeVal).smul continuous_const).add
      (continuous_subtypeVal.smul continuous_const)).subtype_mk _
  refine ⟨⟨⟨f, hf⟩, Subtype.ext (by simp [f]), Subtype.ext (by simp [f])⟩, fun s t hst ↦ ?_⟩
  have hval : (1 - s.val) • a + s.val • b = (1 - t.val) • a + t.val • b :=
    congrArg Subtype.val hst
  have hdiff : (s.val - t.val) • (b - a) = 0 := by
    have h1 : (s.val - t.val) • (b - a) =
        ((1 - s.val) • a + s.val • b) - ((1 - t.val) • a + t.val • b) := by module
    rw [h1, hval, sub_self]
  rcases smul_eq_zero.mp hdiff with h0 | h0
  · exact Subtype.ext (sub_eq_zero.mp h0)
  · exact False.elim (hab (sub_eq_zero.mp h0).symm)

/-- If a subset `S` of a Hausdorff real TVS contains the two closed segments `[x₀, a]` and
`[x₀, b]`, then `a` and `b` (when distinct) are joined by an embedded arc in `S`. -/
private theorem exists_embedded_arc_two_segments [T2Space E] {S : Set E}
    {x₀ a b : E} (ha : a ∈ S) (hb : b ∈ S) (hab : a ≠ b)
    (hsegA : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • a ∈ S)
    (hsegB : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • b ∈ S) :
    ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, IsEmbedding γ := by
  suffices h : ∃ γ : Path (⟨a, ha⟩ : S) ⟨b, hb⟩, Function.Injective γ by
    obtain ⟨γ, hγ⟩ := h
    exact ⟨γ, (γ.continuous.isClosedEmbedding hγ).isEmbedding⟩
  by_cases hax : a = x₀
  · subst hax; exact exists_injective_path_segment ha hb hab hsegB
  · by_cases hbx : b = x₀
    · subst hbx
      refine exists_injective_path_segment ha hb hab fun t ht ↦ ?_
      have := hsegA (1 - t) ⟨sub_nonneg.mpr ht.2, sub_le_self 1 ht.1⟩
      simpa [sub_sub_cancel, add_comm] using this
    · by_cases hcol : ∃ c : ℝ, 0 < c ∧ b - x₀ = c • (a - x₀)
      · obtain ⟨c, hcpos, hc⟩ := hcol
        have hcne : c ≠ 1 := by
          intro h1
          rw [h1, one_smul] at hc
          exact hab (sub_left_injective hc).symm
        let g : unitInterval → E := fun t ↦ x₀ + ((1 - t.val) + t.val * c) • (a - x₀)
        have hgS : ∀ t : unitInterval, g t ∈ S := fun t ↦ by
          set lam : ℝ := (1 - t.val) + t.val * c
          have hlam_pos : 0 < lam := by
            have ht0 := t.property.1
            have ht1 := t.property.2
            by_cases h : t.val = 0
            · simp [lam, h]
            · have : 0 < t.val := lt_of_le_of_ne ht0 (Ne.symm h)
              nlinarith
          by_cases hlam1 : lam ≤ 1
          · have hmem := hsegA lam ⟨hlam_pos.le, hlam1⟩
            have heq : g t = (1 - lam) • x₀ + lam • a := by
              change x₀ + lam • (a - x₀) = (1 - lam) • x₀ + lam • a
              module
            rw [heq]
            exact hmem
          · have h1lt : 1 < (1 - t.val) + t.val * c := not_le.mp hlam1
            have hlam_le_c : lam ≤ c := by
              change (1 - t.val) + t.val * c ≤ c
              have ht0 := t.property.1
              have ht1 := t.property.2
              have hc1 : 1 < c := by nlinarith
              nlinarith
            have hdiv : lam / c ∈ Icc (0 : ℝ) 1 :=
              ⟨div_nonneg hlam_pos.le hcpos.le, (div_le_one hcpos).mpr hlam_le_c⟩
            have hmem := hsegB (lam / c) hdiv
            have heq : g t = (1 - lam / c) • x₀ + (lam / c) • b := by
              change x₀ + lam • (a - x₀) = (1 - lam / c) • x₀ + (lam / c) • b
              have h1 : (lam / c) • (b - x₀) = lam • (a - x₀) := by
                rw [hc, smul_smul, div_mul_cancel₀ _ hcpos.ne']
              rw [← h1]
              module
            rw [heq]
            exact hmem
        let f : unitInterval → S := fun t ↦ ⟨g t, hgS t⟩
        have hf : Continuous f :=
          (continuous_const.add
            (((continuous_const.sub continuous_subtypeVal).add
              (continuous_subtypeVal.mul continuous_const)).smul continuous_const)).subtype_mk _
        refine ⟨⟨⟨f, hf⟩, Subtype.ext ?_, Subtype.ext ?_⟩, fun s t hst ↦ ?_⟩
        · change x₀ + ((1 - (0 : ℝ)) + 0 * c) • (a - x₀) = a
          simp
        · change x₀ + ((1 - (1 : ℝ)) + 1 * c) • (a - x₀) = b
          simp [← hc]
        · have hval : g s = g t := congrArg Subtype.val hst
          have hdiff : ((s.val - t.val) * (c - 1)) • (a - x₀) = 0 := by
            have h1 : ((s.val - t.val) * (c - 1)) • (a - x₀) = g s - g t := by
              dsimp only [g]
              module
            rw [h1, hval, sub_self]
          rcases smul_eq_zero.mp hdiff with h0 | h0
          · rcases mul_eq_zero.mp h0 with hst' | hc1
            · exact Subtype.ext (sub_eq_zero.mp hst')
            · exact False.elim (hcne (sub_eq_zero.mp hc1))
          · exact False.elim (hax (sub_eq_zero.mp h0))
      · let g : unitInterval → E := fun t ↦
          if t.val ≤ 1 / 2 then (2 * t.val) • x₀ + (1 - 2 * t.val) • a
          else (2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b
        have hg_cont : Continuous g := by
          refine Continuous.if_le
            (((continuous_const.mul continuous_subtypeVal).smul continuous_const).add
              ((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).smul
                continuous_const))
            (((continuous_const.sub (continuous_const.mul continuous_subtypeVal)).smul
              continuous_const).add
              (((continuous_const.mul continuous_subtypeVal).sub continuous_const).smul
                continuous_const))
            continuous_subtypeVal continuous_const fun t ht ↦ ?_
          rw [ht]
          norm_num
        have hgS : ∀ t : unitInterval, g t ∈ S := fun t ↦ by
          dsimp only [g]
          split_ifs with h
          · have := hsegA (1 - 2 * t.val) ⟨by linarith, by linarith [t.property.1]⟩
            have heq : (2 * t.val) • x₀ + (1 - 2 * t.val) • a =
                (1 - (1 - 2 * t.val)) • x₀ + (1 - 2 * t.val) • a := by module
            rw [heq]
            exact this
          · have := hsegB (2 * t.val - 1) ⟨by linarith, by linarith [t.property.2]⟩
            have heq : (2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b =
                (1 - (2 * t.val - 1)) • x₀ + (2 * t.val - 1) • b := by module
            rw [heq]
            exact this
        let f : unitInterval → S := fun t ↦ ⟨g t, hgS t⟩
        have hf : Continuous f := hg_cont.subtype_mk _
        refine ⟨⟨⟨f, hf⟩, Subtype.ext ?_, Subtype.ext ?_⟩, fun s t hst ↦ ?_⟩
        · change g 0 = a
          simp [g]
        · change g 1 = b
          have h1 : ¬ ((1 : ℝ) ≤ 1 / 2) := by norm_num
          have hcoe : (1 : unitInterval).val = 1 := rfl
          simp only [g, hcoe, h1, ↓reduceIte]
          norm_num
        · have hval : g s = g t := congrArg Subtype.val hst
          by_cases hs : s.val ≤ 1 / 2 <;> by_cases ht : t.val ≤ 1 / 2
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hdiff : (2 * (t.val - s.val)) • (a - x₀) = 0 := by
              have h1 : (2 * (t.val - s.val)) • (a - x₀) =
                  ((2 * s.val) • x₀ + (1 - 2 * s.val) • a) -
                  ((2 * t.val) • x₀ + (1 - 2 * t.val) • a) := by module
              rw [h1, hval, sub_self]
            rcases smul_eq_zero.mp hdiff with h0 | h0
            · exact Subtype.ext (by linarith)
            · exact False.elim (hax (sub_eq_zero.mp h0))
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have ht' : 1 / 2 < t.val := not_le.mp ht
            have hrel : (2 * t.val - 1) • (b - x₀) = (1 - 2 * s.val) • (a - x₀) := by
              have h1 : (2 * t.val - 1) • (b - x₀) - (1 - 2 * s.val) • (a - x₀) =
                  ((2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b) -
                  ((2 * s.val) • x₀ + (1 - 2 * s.val) • a) := by module
              rw [← hval, sub_self] at h1
              exact sub_eq_zero.mp h1
            by_cases hs' : s.val = 1 / 2
            · rw [hs'] at hrel
              have h0 : (2 * t.val - 1) • (b - x₀) = 0 := by simpa using hrel
              rcases smul_eq_zero.mp h0 with h1 | h1
              · linarith
              · exact False.elim (hbx (sub_eq_zero.mp h1))
            · have hslt : s.val < 1 / 2 := lt_of_le_of_ne hs hs'
              refine False.elim (hcol ⟨(1 - 2 * s.val) / (2 * t.val - 1),
                div_pos (by linarith) (by linarith), ?_⟩)
              have h2 : (2 * t.val - 1) ≠ 0 := by linarith
              calc b - x₀ = (2 * t.val - 1)⁻¹ • ((2 * t.val - 1) • (b - x₀)) := by
                    rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
                _ = (2 * t.val - 1)⁻¹ • ((1 - 2 * s.val) • (a - x₀)) := by rw [hrel]
                _ = ((1 - 2 * s.val) / (2 * t.val - 1)) • (a - x₀) := by
                    rw [smul_smul, div_eq_inv_mul]
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hs' : 1 / 2 < s.val := not_le.mp hs
            have hrel : (2 * s.val - 1) • (b - x₀) = (1 - 2 * t.val) • (a - x₀) := by
              have h1 : (2 * s.val - 1) • (b - x₀) - (1 - 2 * t.val) • (a - x₀) =
                  ((2 - 2 * s.val) • x₀ + (2 * s.val - 1) • b) -
                  ((2 * t.val) • x₀ + (1 - 2 * t.val) • a) := by module
              rw [hval, sub_self] at h1
              exact sub_eq_zero.mp h1
            by_cases ht' : t.val = 1 / 2
            · rw [ht'] at hrel
              have h0 : (2 * s.val - 1) • (b - x₀) = 0 := by simpa using hrel
              rcases smul_eq_zero.mp h0 with h1 | h1
              · linarith
              · exact False.elim (hbx (sub_eq_zero.mp h1))
            · have htlt : t.val < 1 / 2 := lt_of_le_of_ne ht ht'
              refine False.elim (hcol ⟨(1 - 2 * t.val) / (2 * s.val - 1),
                div_pos (by linarith) (by linarith), ?_⟩)
              have h2 : (2 * s.val - 1) ≠ 0 := by linarith
              calc b - x₀ = (2 * s.val - 1)⁻¹ • ((2 * s.val - 1) • (b - x₀)) := by
                    rw [smul_smul, inv_mul_cancel₀ h2, one_smul]
                _ = (2 * s.val - 1)⁻¹ • ((1 - 2 * t.val) • (a - x₀)) := by rw [hrel]
                _ = ((1 - 2 * t.val) / (2 * s.val - 1)) • (a - x₀) := by
                    rw [smul_smul, div_eq_inv_mul]
          · simp only [g, hs, ht, ↓reduceIte] at hval
            have hdiff : (2 * (s.val - t.val)) • (b - x₀) = 0 := by
              have h1 : (2 * (s.val - t.val)) • (b - x₀) =
                  ((2 - 2 * s.val) • x₀ + (2 * s.val - 1) • b) -
                  ((2 - 2 * t.val) • x₀ + (2 * t.val - 1) • b) := by module
              rw [h1, hval, sub_self]
            rcases smul_eq_zero.mp hdiff with h0 | h0
            · exact Subtype.ext (by linarith)
            · exact False.elim (hbx (sub_eq_zero.mp h0))

/-- In a Hausdorff real TVS that is not locally compact, from any point outside a compact set
there is a nonzero direction whose ray misses the compact set. -/
private theorem exists_ray_disjoint_compact [T2Space E] (hnlc : ¬ LocallyCompactSpace E)
    {C : Set E} (hC : IsCompact C) {p : E} (hp : p ∉ C) :
    ∃ v : E, v ≠ 0 ∧ ∀ s : ℝ, 0 ≤ s → p + s • v ∉ C := by
  by_cases hCe : C = ∅
  · subst hCe
    have hnt : Nontrivial E := by
      by_contra h
      rw [not_nontrivial_iff_subsingleton] at h
      exact hnlc inferInstance
    obtain ⟨v, hv⟩ := exists_ne (0 : E)
    exact ⟨v, hv, fun _ _ h ↦ h⟩
  · obtain ⟨c₀, hc₀⟩ := Set.ne_empty_iff_nonempty.mp hCe
    by_contra hcon
    push Not at hcon
    let C' : Set E := (fun x ↦ x - p) '' C
    have hC' : IsCompact C' := hC.image (continuous_id.sub continuous_const)
    have h0C' : (0 : E) ∉ C' := by
      rintro ⟨c, hc, hcp⟩
      exact hp (sub_eq_zero.mp hcp ▸ hc)
    obtain ⟨B, hBo, h0B, hBC', hBbal⟩ :=
      exists_balanced_open_nhds (hC'.isClosed.isOpen_compl.mem_nhds h0C')
    let K : Set E := (fun q : ℝ × E ↦ q.1 • q.2) '' (Icc (0 : ℝ) 1 ×ˢ C')
    have hKcomp : IsCompact K := (isCompact_Icc.prod hC').image continuous_smul
    have hBK : B ⊆ K := by
      intro y hyB
      by_cases hy0 : y = 0
      · subst hy0
        exact ⟨(0, c₀ - p), ⟨⟨le_rfl, zero_le_one⟩, ⟨c₀, hc₀, rfl⟩⟩, zero_smul ℝ _⟩
      · obtain ⟨s, hs0, hsC⟩ := hcon y hy0
        have hsC' : s • y ∈ C' := ⟨p + s • y, hsC, by simp⟩
        have hspos : 0 < s := by
          rcases lt_or_eq_of_le hs0 with h | h
          · exact h
          · subst h; rw [zero_smul] at hsC'; exact False.elim (h0C' hsC')
        have hsgt : 1 < s := by
          by_contra hle
          push Not at hle
          have hmem : s • y ∈ B := hBbal s (by rw [abs_of_pos hspos]; exact hle) y hyB
          exact hBC' hmem hsC'
        refine ⟨(s⁻¹, s • y), ⟨⟨inv_nonneg.mpr hspos.le, inv_le_one_of_one_le₀ hsgt.le⟩, hsC'⟩, ?_⟩
        dsimp only
        rw [smul_smul, inv_mul_cancel₀ hspos.ne', one_smul]
    have hKnhds : K ∈ 𝓝 (0 : E) := mem_of_superset (hBo.mem_nhds h0B) hBK
    have : WeaklyLocallyCompactSpace E :=
      ⟨fun x ↦ ⟨(Homeomorph.addLeft x) '' K, hKcomp.image (continuous_const.add continuous_id), by
        simpa using (Homeomorph.addLeft x).isOpenMap.image_mem_nhds hKnhds⟩⟩
    exact hnlc inferInstance

/-- In a Hausdorff real TVS, a nonzero ray `{p + s • v : s ≥ 0}` eventually leaves every compact
set. -/
private theorem eventually_ray_not_mem_compact [T2Space E] {p v : E} (hv : v ≠ 0)
    {K : Set E} (hK : IsCompact K) :
    ∃ M : ℝ, 0 < M ∧ ∀ s : ℝ, M < s → p + s • v ∉ K := by
  let K' : Set E := (fun x ↦ x - p) '' K
  have hK' : IsCompact K' := hK.image (continuous_id.sub continuous_const)
  have hU : ({v}ᶜ : Set E) ∈ 𝓝 (0 : E) := isClosed_singleton.isOpen_compl.mem_nhds hv.symm
  have hcover : ∀ x ∈ K', ∃ δ : ℝ, 0 < δ ∧ ∃ W : Set E, IsOpen W ∧ x ∈ W ∧
      ∀ r : ℝ, |r| < δ → ∀ y ∈ W, r • y ≠ v := by
    intro x _
    have hpre : (fun q : ℝ × E ↦ q.1 • q.2) ⁻¹' {v}ᶜ ∈ 𝓝 ((0 : ℝ), x) := by
      apply continuous_smul.continuousAt
      simpa only [zero_smul] using hU
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
    obtain ⟨A, hA, V, hV, hAV⟩ := hpre
    obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.mp hA
    obtain ⟨W, hWV, hWo, hxW⟩ := mem_nhds_iff.mp hV
    refine ⟨δ, hδ, W, hWo, hxW, fun r hr y hyW ↦ ?_⟩
    have hrA : r ∈ A := hball (by simpa [Metric.mem_ball, Real.dist_eq] using hr)
    exact hAV (show (r, y) ∈ A ×ˢ V from ⟨hrA, hWV hyW⟩)
  choose! δ hδ W hWo hxW hW using hcover
  obtain ⟨F, hcov⟩ := hK'.elim_finite_subcover (fun x : K' ↦ W x.val)
    (fun x ↦ hWo x.val x.property) fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, hxW x hx⟩
  by_cases hFe : F.Nonempty
  · let δ₀ : ℝ := F.inf' hFe (fun x : K' ↦ δ x.val)
    have hδ₀ : 0 < δ₀ := (Finset.lt_inf'_iff hFe).mpr fun x _ ↦ hδ x.val x.property
    refine ⟨1 / δ₀, one_div_pos.mpr hδ₀, fun s hs hmem ↦ ?_⟩
    have hspos : 0 < s := (one_div_pos.mpr hδ₀).trans hs
    have hmem' : s • v ∈ K' := ⟨p + s • v, hmem, by simp⟩
    obtain ⟨x, hxF, hxW'⟩ := mem_iUnion₂.mp (hcov hmem')
    have hinv_lt : |s⁻¹| < δ x.val := by
      rw [abs_of_pos (inv_pos.mpr hspos)]
      calc s⁻¹ < δ₀ := (inv_lt_comm₀ hspos hδ₀).mpr (by simpa [one_div] using hs)
        _ ≤ δ x.val := Finset.inf'_le (fun y : K' ↦ δ y.val) hxF
    have hne := hW x.val x.property s⁻¹ hinv_lt (s • v) hxW'
    rw [smul_smul, inv_mul_cancel₀ hspos.ne', one_smul] at hne
    exact hne rfl
  · rw [Finset.not_nonempty_iff_eq_empty] at hFe
    refine ⟨1, zero_lt_one, fun s _ hmem ↦ ?_⟩
    have hmem' : s • v ∈ K' := ⟨p + s • v, hmem, by simp⟩
    have := hcov hmem'
    simp [hFe] at this

/-- In a Hausdorff real TVS, every nonzero ray `{p + s • v : s ≥ 0}` is closed. -/
private theorem isClosed_ray [T2Space E] (p : E) {v : E} (hv : v ≠ 0) :
    IsClosed ((fun s : ℝ ↦ p + s • v) '' Ici (0 : ℝ)) := by
  let f : ℝ → E := fun s ↦ p + s • v
  have hf : Continuous f := continuous_const.add (continuous_id.smul continuous_const)
  rw [← closure_subset_iff_isClosed]
  intro x hx
  have hpre : (fun q : E × E ↦ q.1 + q.2) ⁻¹' {v}ᶜ ∈ 𝓝 ((0 : E), (0 : E)) := by
    apply continuous_add.continuousAt
    simpa only [add_zero] using isClosed_singleton.isOpen_compl.mem_nhds hv.symm
  rw [nhds_prod_eq, Filter.mem_prod_iff] at hpre
  obtain ⟨U₁, hU₁, U₂, hU₂, hU₁₂⟩ := hpre
  obtain ⟨B, hBo, h0B, hBU, hBbal⟩ := exists_balanced_open_nhds (inter_mem hU₁ hU₂)
  let N : Set E := (fun y ↦ x + y) '' B
  have hNo : IsOpen N := (Homeomorph.addLeft x).isOpenMap B hBo
  have hxN : x ∈ N := ⟨0, h0B, add_zero x⟩
  obtain ⟨y₁, hy₁N, ⟨s₁, hs₁, rfl⟩⟩ := mem_closure_iff.mp hx N hNo hxN
  have hsub : N ∩ f '' Ici (0 : ℝ) ⊆ f '' Icc (0 : ℝ) (s₁ + 1) := by
    rintro _ ⟨⟨b, hbB, hbx⟩, ⟨s, hs0, rfl⟩⟩
    obtain ⟨b₁, hb₁B, hb₁x⟩ := hy₁N
    have hlt : |s - s₁| < 1 := by
      by_contra hge
      push Not at hge
      have hne : s - s₁ ≠ 0 := by
        intro h0; rw [h0, abs_zero] at hge; linarith
      have hinv1 : |(s - s₁)⁻¹| ≤ 1 := by
        rw [abs_inv]; exact inv_le_one_of_one_le₀ hge
      have hinv2 : |-(s - s₁)⁻¹| ≤ 1 := by
        rw [abs_neg]; exact hinv1
      have h1 : (s - s₁)⁻¹ • b ∈ U₁ := (hBU (hBbal _ hinv1 b hbB)).1
      have h2 : (-(s - s₁)⁻¹) • b₁ ∈ U₂ := (hBU (hBbal _ hinv2 b₁ hb₁B)).2
      have hsum : (s - s₁)⁻¹ • b + (-(s - s₁)⁻¹) • b₁ = v := by
        have hb_eq : b = f s - x := eq_sub_of_add_eq' hbx
        have hb₁_eq : b₁ = f s₁ - x := eq_sub_of_add_eq' hb₁x
        have hdiff : b - b₁ = (s - s₁) • v := by
          rw [hb_eq, hb₁_eq]
          dsimp only [f]
          module
        calc (s - s₁)⁻¹ • b + (-(s - s₁)⁻¹) • b₁
            = (s - s₁)⁻¹ • (b - b₁) := by module
          _ = (s - s₁)⁻¹ • ((s - s₁) • v) := by rw [hdiff]
          _ = v := by rw [smul_smul, inv_mul_cancel₀ hne, one_smul]
      exact hU₁₂ (show (_, _) ∈ U₁ ×ˢ U₂ from ⟨h1, h2⟩) hsum
    exact ⟨s, ⟨hs0, by linarith [(abs_lt.mp hlt).2]⟩, rfl⟩
  have hcl : IsClosed (f '' Icc (0 : ℝ) (s₁ + 1)) := (isCompact_Icc.image hf).isClosed
  have hxcl : x ∈ closure (f '' Icc (0 : ℝ) (s₁ + 1)) := by
    rw [mem_closure_iff]
    intro O hOo hxO
    obtain ⟨z, hz, hzO⟩ := mem_closure_iff.mp hx (O ∩ N) (hOo.inter hNo) ⟨hxO, hxN⟩
    exact ⟨z, hz.1, hsub ⟨hz.2, hzO⟩⟩
  rw [hcl.closure_eq] at hxcl
  obtain ⟨s, hs, rfl⟩ := hxcl
  exact ⟨s, hs.1, rfl⟩

/-- Around any point on a nonzero line `s ↦ p + s • v` in a Hausdorff real TVS, there is an open
neighbourhood in `E` whose preimage on the line lies inside any prescribed open interval. -/
private theorem exists_open_nhds_ray_param [T2Space E] (p : E) {v : E} (hv : v ≠ 0)
    (s₀ : ℝ) {η : ℝ} (hη : 0 < η) :
    ∃ W : Set E, IsOpen W ∧ p + s₀ • v ∈ W ∧ ∀ s : ℝ, p + s • v ∈ W → |s - s₀| < η := by
  have hne : η • v ≠ 0 := smul_ne_zero hη.ne' hv
  obtain ⟨B, hBo, h0B, hBsub, hBbal⟩ :=
    exists_balanced_open_nhds (isClosed_singleton.isOpen_compl.mem_nhds hne.symm)
  let W : Set E := (fun y ↦ (p + s₀ • v) + y) '' B
  refine ⟨W, (Homeomorph.addLeft (p + s₀ • v)).isOpenMap B hBo, ⟨0, h0B, add_zero _⟩, ?_⟩
  rintro s ⟨b, hbB, hbeq⟩
  by_contra hge
  push Not at hge
  have hdiff_ne : s - s₀ ≠ 0 := by
    intro h0; rw [h0, abs_zero] at hge; linarith
  have hb_eq : b = (s - s₀) • v := by
    have h1 : b = (p + s • v) - (p + s₀ • v) := eq_sub_of_add_eq' hbeq
    rw [h1]
    module
  have hle : |η / (s - s₀)| ≤ 1 := by
    rw [abs_div, abs_of_pos hη]
    exact (div_le_one (hη.trans_le hge)).mpr hge
  have hmem : (η / (s - s₀)) • b ∈ B := hBbal _ hle b hbB
  rw [hb_eq, smul_smul, div_mul_cancel₀ _ hdiff_ne] at hmem
  exact hBsub hmem rfl

/-- Helper: a ray `p + (t / (1 - t)) • v` (for `t < 1`) together with `∞` at `t = 1` is an
embedded arc in `OnePoint E`. -/
private theorem exists_embedded_arc_ray_to_infty [T2Space E] (p : E) {v : E} (hv : v ≠ 0) :
    ∃ γ : Path (p : OnePoint E) ∞, IsEmbedding γ ∧
      ∀ t : unitInterval, t.val < 1 → γ t = (p + (t.val / (1 - t.val)) • v : E) := by
  let f : unitInterval → OnePoint E := fun t ↦
    if t.val < 1 then (p + (t.val / (1 - t.val)) • v : E) else ∞
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht : t.val < 1
    · have hopen : IsOpen {s : unitInterval | s.val < 1} :=
        isOpen_lt continuous_subtypeVal continuous_const
      have hcont_on : ContinuousOn (fun s : unitInterval ↦
          (p + (s.val / (1 - s.val)) • v : OnePoint E)) {s : unitInterval | s.val < 1} := by
        refine continuous_coe.comp_continuousOn ?_
        refine continuousOn_const.add ?_
        refine ContinuousOn.smul ?_ continuousOn_const
        refine continuous_subtypeVal.continuousOn.div
          (continuousOn_const.sub continuous_subtypeVal.continuousOn) fun s hs ↦ ?_
        exact sub_ne_zero.mpr (ne_of_gt hs)
      have heq : f =ᶠ[𝓝 t] fun s : unitInterval ↦ (p + (s.val / (1 - s.val)) • v : OnePoint E) :=
        Filter.eventuallyEq_of_mem (hopen.mem_nhds ht) fun s hs ↦ by
          change (if s.val < 1 then _ else _) = _
          simp only [show s.val < 1 from hs, ↓reduceIte]
      exact (hcont_on.continuousAt (hopen.mem_nhds ht)).congr heq.symm
    · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
      subst ht1
      rw [ContinuousAt, show f 1 = ∞ by simp [f]]
      rw [tendsto_nhds]
      intro U hUo hUinf
      have hK : IsCompact (((↑) ⁻¹' U : Set E)ᶜ) := ((isOpen_iff_of_mem hUinf).mp hUo).2
      obtain ⟨M, hM, hMray⟩ := eventually_ray_not_mem_compact (p := p) hv hK
      have hlt : M / (1 + M) < 1 := by
        rw [div_lt_one (by linarith)]
        linarith
      refine mem_of_superset ((isOpen_lt continuous_const continuous_subtypeVal).mem_nhds hlt)
        fun s hs ↦ ?_
      change M / (1 + M) < s.val at hs
      change f s ∈ U
      by_cases hs1 : s.val < 1
      · simp only [f, hs1, ↓reduceIte]
        have hgt : M < s.val / (1 - s.val) := by
          rw [lt_div_iff₀ (by linarith)]
          have h1 : M < s.val * (1 + M) := (div_lt_iff₀ (by linarith)).mp hs
          linarith
        exact not_not.mp (hMray _ hgt)
      · simp only [f, hs1, ↓reduceIte]
        exact hUinf
  have hf_inj : Function.Injective f := by
    intro a b hab
    by_cases ha : a.val < 1 <;> by_cases hb : b.val < 1
    · simp only [f, ha, hb, ↓reduceIte] at hab
      have hval := OnePoint.coe_injective hab
      have hdiff : (a.val / (1 - a.val) - b.val / (1 - b.val)) • v = 0 := by
        have h1 : (a.val / (1 - a.val) - b.val / (1 - b.val)) • v =
            (p + (a.val / (1 - a.val)) • v) - (p + (b.val / (1 - b.val)) • v) := by module
        rw [h1, hval, sub_self]
      have hrat : a.val / (1 - a.val) = b.val / (1 - b.val) :=
        sub_eq_zero.mp ((smul_eq_zero.mp hdiff).resolve_right hv)
      have h1a : 1 - a.val ≠ 0 := by linarith
      have h1b : 1 - b.val ≠ 0 := by linarith
      rw [div_eq_div_iff h1a h1b] at hrat
      exact Subtype.ext (by linarith)
    · simp only [f, ha, hb, ↓reduceIte] at hab
      exact False.elim (OnePoint.coe_ne_infty _ hab)
    · simp only [f, ha, hb, ↓reduceIte] at hab
      exact False.elim (OnePoint.coe_ne_infty _ hab.symm)
    · exact Subtype.ext (le_antisymm a.property.2 (not_lt.mp ha) |>.trans
        (le_antisymm b.property.2 (not_lt.mp hb)).symm)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro t
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    by_cases ht : t.val < 1
    · let s₀ := t.val / (1 - t.val)
      have hcont_inv : ContinuousAt (fun s : ℝ ↦ s / (1 + s)) s₀ :=
        continuousAt_id.div (continuousAt_const.add continuousAt_id) (by
          have : 0 ≤ s₀ := div_nonneg t.property.1 (by linarith)
          linarith)
      have hinv_eq : s₀ / (1 + s₀) = t.val := by
        have h1t : 1 - t.val ≠ 0 := by linarith
        dsimp only [s₀]
        field_simp
        ring
      obtain ⟨η, hη, hηball⟩ := Metric.continuousAt_iff.mp hcont_inv ε hε
      obtain ⟨W, hWo, hs₀W, hWparam⟩ := exists_open_nhds_ray_param p hv s₀ hη
      refine ⟨((↑) : E → OnePoint E) '' W,
        (isOpenEmbedding_coe.isOpenMap W hWo).mem_nhds ?_, fun r hr ↦ hball ?_⟩
      · simp only [f, ht, ↓reduceIte]
        exact mem_image_of_mem _ hs₀W
      · change f r ∈ ((↑) : E → OnePoint E) '' W at hr
        by_cases hr1 : r.val < 1
        · simp only [f, hr1, ↓reduceIte] at hr
          obtain ⟨w, hwW, hweq⟩ := hr
          have hw : p + (r.val / (1 - r.val)) • v ∈ W := OnePoint.coe_injective hweq ▸ hwW
          have hdist : dist (r.val / (1 - r.val)) s₀ < η := by
            rw [Real.dist_eq]; exact hWparam _ hw
          have hlt := hηball hdist
          have hreq : (r.val / (1 - r.val)) / (1 + r.val / (1 - r.val)) = r.val := by
            have h1r : 1 - r.val ≠ 0 := by linarith
            field_simp
            ring
          rw [hreq, hinv_eq] at hlt
          simpa [Metric.mem_ball, Subtype.dist_eq] using hlt
        · simp only [f, hr1, ↓reduceIte] at hr
          obtain ⟨w, -, hweq⟩ := hr
          exact False.elim (OnePoint.coe_ne_infty w hweq)
    · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
      subst ht1
      let t₀ : ℝ := max 0 (1 - ε / 2)
      have ht₀_lt : t₀ < 1 := max_lt zero_lt_one (by linarith)
      let K : Set E := (fun s : ℝ ↦ p + s • v) '' Icc 0 (t₀ / (1 - t₀))
      have hKcomp : IsCompact K :=
        isCompact_Icc.image (continuous_const.add (continuous_id.smul continuous_const))
      let W : Set (OnePoint E) := (((↑) : E → OnePoint E) '' K)ᶜ
      have hWo : IsOpen W := by
        rw [isOpen_iff_of_mem (by simp [W])]
        have hpre : (((↑) : E → OnePoint E) ⁻¹' W)ᶜ = K := by
          ext x; simp [W, OnePoint.coe_injective.eq_iff]
        rw [hpre]
        exact ⟨hKcomp.isClosed, hKcomp⟩
      refine ⟨W, hWo.mem_nhds (by simp [W, f]), fun r hr ↦ hball ?_⟩
      change f r ∈ W at hr
      by_cases hr1 : r.val < 1
      · simp only [f, hr1, ↓reduceIte] at hr
        have hrgt : t₀ < r.val := by
          by_contra hle
          push Not at hle
          apply hr
          refine ⟨p + (r.val / (1 - r.val)) • v, ⟨r.val / (1 - r.val),
            ⟨div_nonneg r.property.1 (by linarith), ?_⟩, rfl⟩, rfl⟩
          rw [div_le_div_iff₀ (by linarith) (by linarith)]
          nlinarith
        have hcoe : (1 : unitInterval).val = 1 := rfl
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hcoe,
          abs_of_neg (by linarith [r.property.2])]
        have : 1 - ε / 2 ≤ t₀ := le_max_right _ _
        linarith
      · have hr_eq : r = 1 := Subtype.ext (le_antisymm r.property.2 (not_lt.mp hr1))
        subst hr_eq
        exact Metric.mem_ball_self hε
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩, fun t ht ↦ by
    change f t = _
    simp only [f, ht, ↓reduceIte]⟩
  · change f 0 = (p : OnePoint E)
    simp [f]
  · change f 1 = ∞
    simp [f]

/-- Helper: two disjoint rays `p + s • v_p` and `q + s • v_q` (`s ≥ 0`) concatenate through `∞`
to form an embedded arc from `p` to `q` in `OnePoint E`. -/
private theorem exists_embedded_arc_two_rays_via_infty [T2Space E]
    (p q : E) {vp vq : E} (hvp : vp ≠ 0) (hvq : vq ≠ 0)
    (hdisj : Disjoint ((fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ))
      ((fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ))) :
    ∃ γ : Path (p : OnePoint E) (q : OnePoint E), IsEmbedding γ ∧
      (∀ t : unitInterval, t.val < 1 / 2 → γ t = (p + (2 * t.val / (1 - 2 * t.val)) • vp : E)) ∧
      (∀ t : unitInterval, t.val = 1 / 2 → γ t = ∞) ∧
      (∀ t : unitInterval, 1 / 2 < t.val →
        γ t = (q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq : E)) := by
  obtain ⟨γp, hγp_emb, hγp_eq⟩ := exists_embedded_arc_ray_to_infty p hvp
  obtain ⟨γq, hγq_emb, hγq_eq⟩ := exists_embedded_arc_ray_to_infty q hvq
  let h₁ : unitInterval → unitInterval := fun t ↦
    ⟨min 1 (2 * t.val), le_min zero_le_one (by linarith [t.property.1]), min_le_left _ _⟩
  let h₂ : unitInterval → unitInterval := fun t ↦
    ⟨min 1 (2 * (1 - t.val)), le_min zero_le_one (by linarith [t.property.2]), min_le_left _ _⟩
  have hh₁ : Continuous h₁ :=
    (continuous_const.min (continuous_const.mul continuous_subtypeVal)).subtype_mk _
  have hh₂ : Continuous h₂ :=
    (continuous_const.min
      (continuous_const.mul (continuous_const.sub continuous_subtypeVal))).subtype_mk _
  let f : unitInterval → OnePoint E := fun t ↦
    if t.val ≤ 1 / 2 then γp (h₁ t) else γq (h₂ t)
  have hf_cont : Continuous f := by
    refine Continuous.if_le (γp.continuous.comp hh₁) (γq.continuous.comp hh₂)
      continuous_subtypeVal continuous_const fun t ht ↦ ?_
    have h1 : h₁ t = 1 := Subtype.ext (by simp [h₁, ht])
    have h2 : h₂ t = 1 := Subtype.ext (by simp [h₂, ht]; norm_num)
    rw [h1, h2, γp.target, γq.target]
  have hf_lt : ∀ t : unitInterval, t.val < 1 / 2 →
      f t = (p + (2 * t.val / (1 - 2 * t.val)) • vp : E) := fun t ht ↦ by
    have h1val : (h₁ t).val = 2 * t.val := min_eq_right (by linarith)
    have h1lt : (h₁ t).val < 1 := by linarith
    simp only [f, ht.le, ↓reduceIte]
    rw [hγp_eq (h₁ t) h1lt, h1val]
  have hf_eq : ∀ t : unitInterval, t.val = 1 / 2 → f t = ∞ := fun t ht ↦ by
    have h1 : h₁ t = 1 := Subtype.ext (by simp [h₁, ht])
    simp only [f, ht.le, ↓reduceIte, h1, γp.target]
  have hf_gt : ∀ t : unitInterval, 1 / 2 < t.val →
      f t = (q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq : E) := fun t ht ↦ by
    have h2val : (h₂ t).val = 2 * (1 - t.val) := min_eq_right (by linarith)
    have h2lt : (h₂ t).val < 1 := by linarith
    simp only [f, not_le.mpr ht, ↓reduceIte]
    rw [hγq_eq (h₂ t) h2lt, h2val]
    have hsub : 1 - 2 * (1 - t.val) = 2 * t.val - 1 := by ring
    rw [hsub]
  have hf_inj : Function.Injective f := by
    intro a b hab
    rcases lt_trichotomy a.val (1 / 2) with ha | ha | ha <;>
    rcases lt_trichotomy b.val (1 / 2) with hb | hb | hb
    · have h2 := congrArg Subtype.val (hγp_emb.injective
        (by simpa only [f, ha.le, hb.le, ↓reduceIte] using hab))
      exact Subtype.ext (by
        have ha' : (h₁ a).val = 2 * a.val := min_eq_right (by linarith)
        have hb' : (h₁ b).val = 2 * b.val := min_eq_right (by linarith); linarith)
    · rw [hf_lt a ha, hf_eq b hb] at hab; exact absurd hab (OnePoint.coe_ne_infty _)
    · rw [hf_lt a ha, hf_gt b hb] at hab
      exact absurd (⟨_, div_nonneg (by linarith [b.property.2]) (by linarith),
        (OnePoint.coe_injective hab).symm⟩) (disjoint_left.mp hdisj
        ⟨_, div_nonneg (by linarith [a.property.1]) (by linarith), rfl⟩)
    · rw [hf_eq a ha, hf_lt b hb] at hab; exact absurd hab.symm (OnePoint.coe_ne_infty _)
    · exact Subtype.ext (ha.trans hb.symm)
    · rw [hf_eq a ha, hf_gt b hb] at hab; exact absurd hab.symm (OnePoint.coe_ne_infty _)
    · rw [hf_gt a ha, hf_lt b hb] at hab
      exact absurd (⟨_, div_nonneg (by linarith [a.property.2]) (by linarith),
        OnePoint.coe_injective hab⟩) (disjoint_left.mp hdisj
        ⟨_, div_nonneg (by linarith [b.property.1]) (by linarith), rfl⟩)
    · rw [hf_gt a ha, hf_eq b hb] at hab; exact absurd hab (OnePoint.coe_ne_infty _)
    · have h2 := congrArg Subtype.val (hγq_emb.injective
        (by simpa only [f, not_le.mpr ha, not_le.mpr hb, ↓reduceIte] using hab))
      exact Subtype.ext (by
        have ha' : (h₂ a).val = 2 * (1 - a.val) := min_eq_right (by linarith)
        have hb' : (h₂ b).val = 2 * (1 - b.val) := min_eq_right (by linarith); linarith)
  have hf_ind : IsInducing f := by
    rw [isInducing_iff_nhds]
    intro t
    refine le_antisymm hf_cont.continuousAt.tendsto.le_comap ?_
    intro U hU
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hU
    rw [Filter.mem_comap]
    rcases lt_trichotomy t.val (1 / 2) with ht | ht | ht
    · -- t < 1/2: intersect γp's open neighbourhood with the complement of the closed ray R_q
      let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
      let Rq : Set E := (fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ)
      have hRq_cl : IsClosed Rq := isClosed_ray q hvq
      have h1val : (h₁ t).val = 2 * t.val := min_eq_right (by linarith)
      have h1_ball : Metric.ball (h₁ t) (min (2 * ε) (1 - 2 * t.val)) ∈ 𝓝 (h₁ t) :=
        Metric.ball_mem_nhds _ (lt_min (by linarith) (by linarith))
      rw [hγp_emb.isInducing.nhds_eq_comap, Filter.mem_comap] at h1_ball
      obtain ⟨V₁, hV₁nhds, hV₁sub⟩ := h1_ball
      have hft_not_Rq : p + (2 * t.val / (1 - 2 * t.val)) • vp ∉ Rq :=
        disjoint_left.mp hdisj
          ⟨2 * t.val / (1 - 2 * t.val), div_nonneg (by linarith [t.property.1]) (by linarith), rfl⟩
      let V₂ : Set (OnePoint E) := ((↑) : E → OnePoint E) '' Rqᶜ
      have hV₂o : IsOpen V₂ := isOpenEmbedding_coe.isOpenMap _ hRq_cl.isOpen_compl
      have hV₂nhds : V₂ ∈ 𝓝 (f t) := by
        rw [hf_lt t ht]
        exact hV₂o.mem_nhds (mem_image_of_mem _ hft_not_Rq)
      have hV₁nhds' : V₁ ∈ 𝓝 (f t) := by
        have : f t = γp (h₁ t) := by simp only [f, ht.le, ↓reduceIte]
        rw [this]
        exact hV₁nhds
      refine ⟨V₁ ∩ V₂, inter_mem hV₁nhds' hV₂nhds, fun r ⟨hr1, hr2⟩ ↦ hball ?_⟩
      rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
      · have hfr : γp (h₁ r) ∈ V₁ := by
          rwa [show f r = γp (h₁ r) by simp only [f, hr.le, ↓reduceIte]] at hr1
        have hdist := hV₁sub hfr
        have hr1val : (h₁ r).val = 2 * r.val := min_eq_right (by linarith)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hr1val, h1val] at hdist
        have hlt : |2 * r.val - 2 * t.val| < 2 * ε := hdist.trans_le (min_le_left _ _)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        rw [show 2 * r.val - 2 * t.val = 2 * (r.val - t.val) by ring,
          abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
        linarith
      · rw [hf_eq r hr] at hr2
        obtain ⟨w, -, hweq⟩ := hr2; exact absurd hweq (OnePoint.coe_ne_infty w)
      · rw [hf_gt r hr] at hr2
        obtain ⟨w, hw, hweq⟩ := hr2
        exact False.elim (hw (OnePoint.coe_injective hweq ▸
          ⟨_, div_nonneg (by linarith [r.property.2]) (by linarith), rfl⟩))
    · have hε' : 0 < min (2 * ε) 1 := lt_min (by linarith) zero_lt_one
      have hp_nhds : Metric.ball (1 : unitInterval) (min (2 * ε) 1) ∈ 𝓝 (1 : unitInterval) :=
        Metric.ball_mem_nhds _ hε'
      have hq_nhds := hp_nhds
      rw [hγp_emb.isInducing.nhds_eq_comap, γp.target, Filter.mem_comap] at hp_nhds
      rw [hγq_emb.isInducing.nhds_eq_comap, γq.target, Filter.mem_comap] at hq_nhds
      obtain ⟨Vp, hVp, hVpsub⟩ := hp_nhds
      obtain ⟨Vq, hVq, hVqsub⟩ := hq_nhds
      refine ⟨Vp ∩ Vq, ?_, fun r ⟨hrp, hrq⟩ ↦ hball ?_⟩
      · rw [hf_eq t ht]; exact inter_mem hVp hVq
      · rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, ht]
        rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
        · have hfr : γp (h₁ r) ∈ Vp := by
            rwa [show f r = γp (h₁ r) by simp only [f, hr.le, ↓reduceIte]] at hrp
          have hdist := hVpsub hfr
          have hr1val : (h₁ r).val = 2 * r.val := min_eq_right (by linarith)
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
            show (1 : unitInterval).val = 1 from rfl, hr1val] at hdist
          have hlt : |2 * r.val - 1| < 2 * ε := hdist.trans_le (min_le_left _ _)
          rw [show 2 * r.val - 1 = 2 * (r.val - 1 / 2) by ring,
            abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
          linarith
        · rw [hr, sub_self, abs_zero]; exact hε
        · have hfr : γq (h₂ r) ∈ Vq := by
            rwa [show f r = γq (h₂ r) by simp only [f, not_le.mpr hr, ↓reduceIte]] at hrq
          have hdist := hVqsub hfr
          have hr2val : (h₂ r).val = 2 * (1 - r.val) := min_eq_right (by linarith)
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq,
            show (1 : unitInterval).val = 1 from rfl, hr2val] at hdist
          have hlt : |2 * (1 - r.val) - 1| < 2 * ε := hdist.trans_le (min_le_left _ _)
          rw [show 2 * (1 - r.val) - 1 = -(2 * (r.val - 1 / 2)) by ring,
            abs_neg, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
          linarith
    · -- t > 1/2: symmetric, intersect γq's neighbourhood with complement of closed ray R_p
      let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
      have hRp_cl : IsClosed Rp := isClosed_ray p hvp
      have h2val : (h₂ t).val = 2 * (1 - t.val) := min_eq_right (by linarith)
      have h2_ball : Metric.ball (h₂ t) (min (2 * ε) (2 * t.val - 1)) ∈ 𝓝 (h₂ t) :=
        Metric.ball_mem_nhds _ (lt_min (by linarith) (by linarith))
      rw [hγq_emb.isInducing.nhds_eq_comap, Filter.mem_comap] at h2_ball
      obtain ⟨V₁, hV₁nhds, hV₁sub⟩ := h2_ball
      have hft_not_Rp : q + (2 * (1 - t.val) / (2 * t.val - 1)) • vq ∉ Rp :=
        disjoint_right.mp hdisj
          ⟨2 * (1 - t.val) / (2 * t.val - 1),
            div_nonneg (by linarith [t.property.2]) (by linarith), rfl⟩
      let V₂ : Set (OnePoint E) := ((↑) : E → OnePoint E) '' Rpᶜ
      have hV₂o : IsOpen V₂ := isOpenEmbedding_coe.isOpenMap _ hRp_cl.isOpen_compl
      have hV₂nhds : V₂ ∈ 𝓝 (f t) := by
        rw [hf_gt t ht]
        exact hV₂o.mem_nhds (mem_image_of_mem _ hft_not_Rp)
      have hV₁nhds' : V₁ ∈ 𝓝 (f t) := by
        have : f t = γq (h₂ t) := by simp only [f, not_le.mpr ht, ↓reduceIte]
        rw [this]
        exact hV₁nhds
      refine ⟨V₁ ∩ V₂, inter_mem hV₁nhds' hV₂nhds, fun r ⟨hr1, hr2⟩ ↦ hball ?_⟩
      rcases lt_trichotomy r.val (1 / 2) with hr | hr | hr
      · rw [hf_lt r hr] at hr2
        obtain ⟨w, hw, hweq⟩ := hr2
        exact False.elim (hw (OnePoint.coe_injective hweq ▸
          ⟨_, div_nonneg (by linarith [r.property.1]) (by linarith), rfl⟩))
      · rw [hf_eq r hr] at hr2
        obtain ⟨w, -, hweq⟩ := hr2
        exact False.elim (OnePoint.coe_ne_infty w hweq)
      · have hfr : γq (h₂ r) ∈ V₁ := by
          rwa [show f r = γq (h₂ r) by simp only [f, not_le.mpr hr, ↓reduceIte]] at hr1
        have hdist := hV₁sub hfr
        have hr2val : (h₂ r).val = 2 * (1 - r.val) := min_eq_right (by linarith)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hr2val, h2val] at hdist
        have hlt : |2 * (1 - r.val) - 2 * (1 - t.val)| < 2 * ε :=
          hdist.trans_le (min_le_left _ _)
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
        have hrew : 2 * (1 - r.val) - 2 * (1 - t.val) = -(2 * (r.val - t.val)) := by ring
        rw [hrew, abs_neg, abs_mul, abs_of_pos (by norm_num : (0 : ℝ) < 2)] at hlt
        linarith
  refine ⟨⟨⟨f, hf_cont⟩, ?_, ?_⟩, ⟨hf_ind, hf_inj⟩, hf_lt, hf_eq, hf_gt⟩
  · change f 0 = (p : OnePoint E)
    rw [hf_lt 0 (by norm_num)]
    simp
  · change f 1 = (q : OnePoint E)
    rw [hf_gt 1 (by norm_num)]
    simp

/-- Helper: reverse an embedded path. -/
private theorem isEmbedding_path_symm {Y : Type*} [TopologicalSpace Y] {a b : Y}
    {γ : Path a b} (hγ : IsEmbedding γ) : IsEmbedding γ.symm := by
  have hcont : Continuous (unitInterval.symm : unitInterval → unitInterval) :=
    (continuous_const.sub continuous_subtypeVal).subtype_mk _
  let hsymm : Homeomorph unitInterval unitInterval :=
    { toFun := unitInterval.symm
      invFun := unitInterval.symm
      left_inv := unitInterval.symm_symm
      right_inv := unitInterval.symm_symm
      continuous_toFun := hcont
      continuous_invFun := hcont }
  have heq : (γ.symm : unitInterval → Y) = γ ∘ hsymm := funext fun t ↦ Path.symm_apply γ t
  rw [heq]
  exact hγ.comp hsymm.isEmbedding

/-- Lift an embedded path in `Y` whose image lies in `U` to an embedded path in the subtype `U`. -/
private theorem lift_embedded_path {Y : Type*} [TopologicalSpace Y] {U : Set Y}
    {a b : U} {γ : Path a.val b.val} (hγ : IsEmbedding γ) (hU : ∀ t, γ t ∈ U) :
    ∃ γ' : Path a b, IsEmbedding γ' := by
  let γ' : Path a b :=
    { toFun := fun t ↦ ⟨γ t, hU t⟩
      continuous_toFun := γ.continuous.subtype_mk hU
      source' := Subtype.ext γ.source
      target' := Subtype.ext γ.target }
  exact ⟨γ', IsEmbedding.of_comp γ'.continuous continuous_subtypeVal hγ⟩

/-- The one-point compactification of a non-locally-compact Hausdorff real TVS is locally
connected by embedded arcs. -/
private theorem local_onePoint_tvs [T2Space E] (hnlc : ¬ LocallyCompactSpace E) :
    LocallyArcConnectedSpace (OnePoint E) := by
  refine ⟨fun z U hUo hzU ↦ ?_⟩
  cases z with
  | coe x =>
    have hU0 : ((↑) : E → OnePoint E) ⁻¹' U ∈ 𝓝 x :=
      (hUo.preimage continuous_coe).mem_nhds hzU
    have hU0' : (fun y ↦ x + y) ⁻¹' (((↑) : E → OnePoint E) ⁻¹' U) ∈ 𝓝 (0 : E) := by
      have hcont : ContinuousAt (fun y : E ↦ x + y) 0 :=
        (continuous_const.add continuous_id).continuousAt
      apply hcont
      simpa using hU0
    obtain ⟨B, hBo, h0B, hBsub, hBbal⟩ := exists_balanced_open_nhds hU0'
    let V₀ : Set E := (fun y ↦ x + y) '' B
    have hV₀o : IsOpen V₀ := (Homeomorph.addLeft x).isOpenMap B hBo
    have hxV₀ : x ∈ V₀ := ⟨0, h0B, add_zero x⟩
    have hV₀sub : ((↑) : E → OnePoint E) '' V₀ ⊆ U := by
      rintro _ ⟨_, ⟨b, hbB, rfl⟩, rfl⟩
      exact hBsub hbB
    have hV₀star : ∀ y ∈ V₀, ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x + t • y ∈ V₀ := by
      rintro _ ⟨b, hbB, rfl⟩ t ⟨ht0, ht1⟩
      refine ⟨t • b, hBbal t (by rw [abs_of_nonneg ht0]; exact ht1) b hbB, ?_⟩
      module
    have hV₀conn : ArcConnectedSpace V₀ := by
      refine ⟨fun a b hab ↦ ?_⟩
      exact exists_embedded_arc_two_segments a.property b.property
        (fun h ↦ hab (Subtype.ext h)) (hV₀star a.val a.property) (hV₀star b.val b.property)
    let e : V₀ ≃ₜ (((↑) : E → OnePoint E) '' V₀) :=
      isOpenEmbedding_coe.isEmbedding.homeomorphImage V₀
    exact ⟨((↑) : E → OnePoint E) '' V₀, isOpenEmbedding_coe.isOpenMap V₀ hV₀o,
      mem_image_of_mem _ hxV₀, hV₀sub, (EmbeddedArcs.connected_iff e).mp hV₀conn⟩
  | infty =>
    -- U itself is connected by embedded arcs!
    let C : Set E := (((↑) : E → OnePoint E) ⁻¹' U)ᶜ
    have hCcomp : IsCompact C := ((isOpen_iff_of_mem hzU).mp hUo).2
    refine ⟨U, hUo, hzU, Subset.rfl, ⟨fun u w huw ↦ ?_⟩⟩
    rcases u with ⟨u, huU⟩
    rcases w with ⟨w, hwU⟩
    cases u with
    | infty =>
      cases w with
      | infty => exact False.elim (huw rfl)
      | coe q =>
        have hqC : q ∉ C := fun h ↦ h hwU
        obtain ⟨vq, hvq, hrayQ⟩ := exists_ray_disjoint_compact hnlc hCcomp hqC
        obtain ⟨γ, hγ_emb, hγ_eq⟩ := exists_embedded_arc_ray_to_infty q hvq
        have hγU : ∀ t : unitInterval, γ t ∈ U := fun t ↦ by
          by_cases ht : t.val < 1
          · rw [hγ_eq t ht]
            exact not_not.mp (hrayQ _ (div_nonneg t.property.1 (by linarith)))
          · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
            rw [ht1, γ.target]
            exact hzU
        exact lift_embedded_path (isEmbedding_path_symm hγ_emb) fun t ↦ hγU (unitInterval.symm t)
    | coe p =>
      cases w with
      | infty =>
        have hpC : p ∉ C := fun h ↦ h huU
        obtain ⟨vp, hvp, hrayP⟩ := exists_ray_disjoint_compact hnlc hCcomp hpC
        obtain ⟨γ, hγ_emb, hγ_eq⟩ := exists_embedded_arc_ray_to_infty p hvp
        have hγU : ∀ t : unitInterval, γ t ∈ U := fun t ↦ by
          by_cases ht : t.val < 1
          · rw [hγ_eq t ht]
            exact not_not.mp (hrayP _ (div_nonneg t.property.1 (by linarith)))
          · have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (not_lt.mp ht))
            rw [ht1, γ.target]
            exact hzU
        exact lift_embedded_path hγ_emb hγU
      | coe q =>
        have hpq : p ≠ q := fun h ↦ huw (Subtype.ext (congrArg OnePoint.some h))
        have hpC : p ∉ C := fun h ↦ h huU
        have hqC : q ∉ C := fun h ↦ h hwU
        obtain ⟨vp, hvp, hrayP⟩ := exists_ray_disjoint_compact hnlc hCcomp hpC
        obtain ⟨vq, hvq, hrayQ⟩ := exists_ray_disjoint_compact hnlc hCcomp hqC
        let Rp : Set E := (fun s : ℝ ↦ p + s • vp) '' Ici (0 : ℝ)
        let Rq : Set E := (fun s : ℝ ↦ q + s • vq) '' Ici (0 : ℝ)
        by_cases hdisj : Disjoint Rp Rq
        · obtain ⟨γ, hγ_emb, hlt, heq, hgt⟩ :=
            exists_embedded_arc_two_rays_via_infty p q hvp hvq hdisj
          refine lift_embedded_path hγ_emb fun t ↦ ?_
          rcases lt_trichotomy t.val (1 / 2) with ht | ht | ht
          · rw [hlt t ht]
            exact not_not.mp (hrayP _ (div_nonneg (by linarith [t.property.1]) (by linarith)))
          · rw [heq t ht]
            exact hzU
          · rw [hgt t ht]
            exact not_not.mp (hrayQ _ (div_nonneg (by linarith [t.property.2]) (by linarith)))
        · rw [Set.not_disjoint_iff] at hdisj
          obtain ⟨x₀, ⟨s₀, hs₀, hx₀p⟩, ⟨t₀, ht₀, hx₀q⟩⟩ := hdisj
          have hsegP : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • p ∈ Cᶜ := fun t ⟨ht1, ht2⟩ ↦ by
            have heq : (1 - t) • x₀ + t • p = p + ((1 - t) * s₀) • vp := by
              rw [← hx₀p]; module
            rw [heq]
            exact hrayP _ (mul_nonneg (sub_nonneg.mpr ht2) hs₀)
          have hsegQ : ∀ t ∈ Icc (0 : ℝ) 1, (1 - t) • x₀ + t • q ∈ Cᶜ := fun t ⟨ht1, ht2⟩ ↦ by
            have heq : (1 - t) • x₀ + t • q = q + ((1 - t) * t₀) • vq := by
              rw [← hx₀q]; module
            rw [heq]
            exact hrayQ _ (mul_nonneg (sub_nonneg.mpr ht2) ht₀)
          obtain ⟨γ₀, hγ₀_emb⟩ := exists_embedded_arc_two_segments hpC hqC hpq hsegP hsegQ
          let γ : Path (p : OnePoint E) (q : OnePoint E) :=
            (γ₀.map continuous_subtypeVal).map continuous_coe
          have hγ_emb : IsEmbedding γ :=
            isOpenEmbedding_coe.isEmbedding.comp (IsEmbedding.subtypeVal.comp hγ₀_emb)
          exact lift_embedded_path hγ_emb fun t ↦ not_not.mp (γ₀ t).property

end RealTVS

/-- The one-point compactification of a non-locally-compact Hausdorff real topological vector space
is locally connected by embedded arcs. -/
theorem locallyArcConnected_onePoint_of_realVectorTopologySpace
    {X : Type*} [TopologicalSpace X] [h : RealVectorTopologySpace X] [T2Space X]
    (hnlc : ¬ LocallyCompactSpace X) :
    LocallyArcConnectedSpace (OnePoint X) := by
  obtain ⟨_, _, _, _⟩ := h.out
  exact local_onePoint_tvs hnlc

end TopologyByExample.SatW1

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PContinuumPointHomogeneity
section _Consolidated_016

/-!
# `P_κ`-points and Rudin's homogeneity theorem under CH

A point `p` is a `P_κ`-point when every intersection of fewer than `κ` open neighbourhoods of `p`
is again a neighbourhood of `p`. For `κ > ℵ₀` such a point is a P-point
(`SpecialPoints.isPPoint_of_interior_sInter`). Under CH, `𝔠 = ℵ₁`, so the `P_𝔠`-points of
`ℕ* = βℕ \ ℕ` are exactly its P-points, and W. Rudin's theorem that any two P-points of `ℕ*` are
related by an autohomeomorphism (`StoneCechRemainder.exists_homeomorph_pPoints`) applies to them
(`StoneCechRemainder.exists_homeomorph_of_pContinuumPoint_of_ch`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.SpecialPoints

variable {X : Type} [TopologicalSpace X]

/-- A point at which every intersection of fewer than `κ` open neighbourhoods is a neighbourhood,
for some `κ > ℵ₀`, is a P-point. -/
theorem isPPoint_of_interior_sInter {p : X} {κ : Cardinal.{0}} (hκ : ℵ₀ < κ)
    (h : ∀ 𝒰 : Set (Set X), #𝒰 < κ → (∀ U ∈ 𝒰, IsOpen U ∧ p ∈ U) → p ∈ interior (⋂₀ 𝒰)) :
    IsPPoint p := by
  refine ⟨fun S hS hSn ↦ ?_⟩
  have hU : ∀ s ∈ S, ∃ U ⊆ s, IsOpen U ∧ p ∈ U := fun s hs ↦ mem_nhds_iff.1 (hSn s hs)
  choose! U hUs hUo hpU using hU
  have hcount : (U '' S).Countable := hS.image U
  have hlt : #(U '' S) < κ := lt_of_le_of_lt (le_aleph0_iff_set_countable.2 hcount) hκ
  have hp := h (U '' S) hlt (by
    rintro _ ⟨s, hs, rfl⟩
    exact ⟨hUo s hs, hpU s hs⟩)
  refine mem_of_superset (mem_interior_iff_mem_nhds.1 hp) ?_
  intro x hx
  simp only [mem_sInter, forall_mem_image] at hx
  exact mem_sInter.2 fun s hs ↦ hUs s hs (hx hs)

/-- P-points are preserved by homeomorphisms. -/
theorem IsPPoint.map_homeomorph {Y : Type} [TopologicalSpace Y] (e : X ≃ₜ Y) {p : X}
    (hp : IsPPoint p) : IsPPoint (e p) := by
  refine ⟨fun S hS hSn ↦ ?_⟩
  have hpre : ∀ s ∈ S, e ⁻¹' s ∈ 𝓝 p := fun s hs ↦ by
    rw [← e.map_nhds_eq] at hSn
    exact hSn s hs
  have hinter : ⋂₀ ((e ⁻¹' ·) '' S) ∈ 𝓝 p :=
    @CountableInterFilter.countable_sInter_mem _ _ hp _ (hS.image _)
      (by rintro _ ⟨s, hs, rfl⟩; exact hpre s hs)
  rw [← e.map_nhds_eq]
  refine Filter.mem_map.2 (mem_of_superset hinter ?_)
  intro x hx
  simp only [mem_sInter, forall_mem_image, mem_preimage] at hx
  exact mem_sInter.2 fun s hs ↦ hx hs

end TopologyByExample.SpecialPoints

namespace TopologyByExample.StoneCechRemainder

/-- **Rudin's theorem for `P_𝔠`-points under CH.** Assuming `𝔠 = ℵ₁`, any two `P_𝔠`-points of the
remainder `ℕ*` are related by an autohomeomorphism of `ℕ*`. -/
theorem exists_homeomorph_of_pContinuumPoint_of_ch (hCH : continuum.{0} = aleph 1) {p q : Carrier}
    (hp : ∀ 𝒰 : Set (Set Carrier), #𝒰 < 𝔠 → (∀ U ∈ 𝒰, IsOpen U ∧ p ∈ U) → p ∈ interior (⋂₀ 𝒰))
    (hq : ∀ 𝒰 : Set (Set Carrier), #𝒰 < 𝔠 → (∀ U ∈ 𝒰, IsOpen U ∧ q ∈ U) → q ∈ interior (⋂₀ 𝒰)) :
    ∃ h : Carrier ≃ₜ Carrier, h p = q := by
  have hκ : ℵ₀ < 𝔠 := aleph0_lt_continuum
  let e := cofiniteHomeomorph.symm
  have hp' := (SpecialPoints.isPPoint_of_interior_sInter hκ hp).map_homeomorph e
  have hq' := (SpecialPoints.isPPoint_of_interior_sInter hκ hq).map_homeomorph e
  obtain ⟨g, hg⟩ := exists_homeomorph_pPoints hCH hp' hq'
  refine ⟨(e.trans g).trans e.symm, ?_⟩
  simp [hg]

end TopologyByExample.StoneCechRemainder

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.SeparatedFamilyLocal
section _Consolidated_017

/-!
# Local remainder models from countable subfamilies

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns

universe u v

variable {X : Type u} {ι : Type v} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Away from a closed tail, a separated family's remainder has an open model
in a countable subfamily's remainder. -/
theorem exists_local_remainder_model (hS : CountableSeparation X)
    (f : ι → X) (U : ι → Clopens X) (hf : ∀ i, f i ∈ U i)
    (hU : Pairwise fun i j ↦ Disjoint (U i : Set X) (U j : Set X))
    {J : Set ι} (hJ : J.Countable) (C : Clopens X) (htail : ∀ i ∉ J, f i ∈ C)
    (x : ↥(closure (range f) \ range f)) (hxC : x.val ∉ C) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (g : Y → ↥(closure (range f) \ range f)),
      IsOpenEmbedding g ∧ InfiniteGdeltaInterior Y ∧ x ∈ range g := by
  let R := closure (range f) \ range f
  let Q := closure (f '' J) \ f '' J
  have hlocal : R ∩ (C : Set X)ᶜ = Q ∩ (C : Set X)ᶜ :=
    local_remainder_eq f U hf hU C.isClosed htail
  have hxQ : x.val ∈ Q := by
    have hx : x.val ∈ R ∩ (C : Set X)ᶜ := ⟨x.property, hxC⟩
    exact (hlocal ▸ hx).1
  let : Countable J := hJ.to_subtype
  have hJinf : Infinite J := by
    rcases finite_or_infinite J with h | h
    · let : Finite J := h
      have hfin : (f '' J).Finite := by
        rw [← range_subfamily f J]
        exact finite_range _
      exact (hxQ.2 (hfin.isClosed.closure_eq ▸ hxQ.1)).elim
    · exact h
  let : Infinite J := hJinf
  have hpair : Pairwise fun i j : J ↦ Disjoint (U i.val : Set X) (U j.val : Set X) :=
    fun _ _ h ↦ hU (Subtype.val_injective.ne h)
  obtain ⟨e⟩ := exists_homeomorph_countable_remainder hS (fun j : J ↦ f j.val)
    (fun j : J ↦ U j.val) (fun j ↦ hf j.val) hpair
  have he : closure (range (fun j : J ↦ f j.val)) \ range (fun j : J ↦ f j.val) = Q := by
    rw [range_subfamily]
  let eQ : StoneCechRemainder ≃ₜ Q := e.trans (Homeomorph.setCongr he)
  have hGQ : InfiniteGdeltaInterior Q :=
    StoneCechRemainder.infiniteGdeltaInterior.of_isOpenEmbedding eQ.symm.isOpenEmbedding
  let O := Q ∩ (C : Set X)ᶜ
  have hOQ : O ⊆ Q := inter_subset_left
  have hOR : O ⊆ R := fun y hy ↦ subfamily_remainder_subset f U hf hU J hy.1
  have hopenQ : IsOpen ((Subtype.val : Q → X) ⁻¹' O) := by
    have heq : (Subtype.val : Q → X) ⁻¹' O = Subtype.val ⁻¹' (C : Set X)ᶜ := by
      ext y
      exact and_iff_right y.property
    rw [heq]
    exact C.isClopen.compl.isOpen.preimage continuous_subtypeVal
  have hopenR : IsOpen ((Subtype.val : R → X) ⁻¹' O) := by
    have heq : (Subtype.val : R → X) ⁻¹' O = Subtype.val ⁻¹' (C : Set X)ᶜ := by
      ext y
      constructor
      · exact fun h ↦ h.2
      · intro hy
        change y.val ∈ Q ∩ (C : Set X)ᶜ
        rw [← hlocal]
        exact ⟨y.property, hy⟩
    rw [heq]
    exact C.isClopen.compl.isOpen.preimage continuous_subtypeVal
  have hiQ : IsOpenEmbedding (inclusion hOQ) := IsOpenEmbedding.inclusion hOQ hopenQ
  have hiR : IsOpenEmbedding (inclusion hOR) := IsOpenEmbedding.inclusion hOR hopenR
  refine ⟨↥O, inferInstance, inclusion hOR, hiR, hGQ.of_isOpenEmbedding hiQ, ?_⟩
  exact ⟨⟨x.val, hxQ, hxC⟩, Subtype.ext rfl⟩

end TopologyByExample.ClopenPatterns

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.SumOpenPathComponents
section _Consolidated_018

/-!
# Open path components

A space has open path components (here: every point has a path connected neighbourhood) if and
only if both summands of its disjoint sum do. A totally path disconnected space with this property
is discrete, since a path connected set in a totally path disconnected space is a subsingleton.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A path connected subset of a sum containing a point of the left summand lies in it. -/
theorem subset_range_inl_of_isPathConnected {s : Set (X ⊕ Y)} (hs : IsPathConnected s) {a : X}
    (ha : Sum.inl a ∈ s) : s ⊆ range (Sum.inl : X → X ⊕ Y) :=
  hs.isConnected.isPreconnected.subset_left_of_subset_union isOpen_range_inl isOpen_range_inr
    isCompl_range_inl_range_inr.disjoint
    (by rw [isCompl_range_inl_range_inr.sup_eq_top]; exact subset_univ _) ⟨_, ha, ⟨a, rfl⟩⟩

/-- A path connected subset of a sum containing a point of the right summand lies in it. -/
theorem subset_range_inr_of_isPathConnected {s : Set (X ⊕ Y)} (hs : IsPathConnected s) {b : Y}
    (hb : Sum.inr b ∈ s) : s ⊆ range (Sum.inr : Y → X ⊕ Y) :=
  hs.isConnected.isPreconnected.subset_left_of_subset_union isOpen_range_inr isOpen_range_inl
    isCompl_range_inl_range_inr.disjoint.symm
    (by rw [sup_comm, isCompl_range_inl_range_inr.sup_eq_top]; exact subset_univ _)
    ⟨_, hb, ⟨b, rfl⟩⟩

/-- A disjoint sum has open path components iff both summands do. -/
theorem openPathComponents_sum_iff :
    LocalHomotopy.OpenPathComponents (X ⊕ Y) ↔
      LocalHomotopy.OpenPathComponents X ∧ LocalHomotopy.OpenPathComponents Y := by
  unfold LocalHomotopy.OpenPathComponents LocalHomotopy.Around
  constructor
  · intro h
    refine ⟨fun a ↦ ?_, fun b ↦ ?_⟩
    · obtain ⟨s, hs, hp⟩ := h (Sum.inl a)
      have hsub := subset_range_inl_of_isPathConnected hp (mem_of_mem_nhds hs)
      refine ⟨Sum.inl ⁻¹' s, continuous_inl.continuousAt.preimage_mem_nhds hs, ?_⟩
      rw [(IsEmbedding.inl (X := X) (Y := Y)).isInducing.isPathConnected_iff,
        image_preimage_eq_of_subset hsub]
      exact hp
    · obtain ⟨s, hs, hp⟩ := h (Sum.inr b)
      have hsub := subset_range_inr_of_isPathConnected hp (mem_of_mem_nhds hs)
      refine ⟨Sum.inr ⁻¹' s, continuous_inr.continuousAt.preimage_mem_nhds hs, ?_⟩
      rw [(IsEmbedding.inr (X := X) (Y := Y)).isInducing.isPathConnected_iff,
        image_preimage_eq_of_subset hsub]
      exact hp
  · rintro ⟨hX, hY⟩ (a | b)
    · obtain ⟨s, hs, hp⟩ := hX a
      exact ⟨Sum.inl '' s, IsOpenEmbedding.inl.isOpenMap.image_mem_nhds hs,
        hp.image continuous_inl⟩
    · obtain ⟨s, hs, hp⟩ := hY b
      exact ⟨Sum.inr '' s, IsOpenEmbedding.inr.isOpenMap.image_mem_nhds hs,
        hp.image continuous_inr⟩

/-- A path connected subset of a totally path disconnected space is a subsingleton. -/
theorem subsingleton_of_isPathConnected [TotallyPathDisconnectedSpace X] {s : Set X}
    (hs : IsPathConnected s) : s.Subsingleton := by
  intro x hx y hy
  obtain ⟨z, _, hzs⟩ := hs
  have h1 := TotallyPathDisconnectedSpace.eq_of_joined z x (hzs hx).joined
  have h2 := TotallyPathDisconnectedSpace.eq_of_joined z y (hzs hy).joined
  exact h1.symm.trans h2

/-- A totally path disconnected space in which every point has a path connected neighbourhood is
discrete. -/
theorem discreteTopology_of_openPathComponents [TotallyPathDisconnectedSpace X]
    (h : LocalHomotopy.OpenPathComponents X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  unfold LocalHomotopy.OpenPathComponents LocalHomotopy.Around at h
  obtain ⟨s, hs, hp⟩ := h x
  have hsub := subsingleton_of_isPathConnected hp
  have : s = {x} := hsub.eq_singleton_of_mem (mem_of_mem_nhds hs)
  rw [← this]
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ by
    have : y = x := hsub hy (mem_of_mem_nhds hs)
    subst this
    exact hs

end TopologyByExample.SatX2

end

end _Consolidated_018
