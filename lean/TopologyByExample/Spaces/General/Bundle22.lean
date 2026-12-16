/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman
-/
module

import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Clopen
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Spaces.General.Bundle13
public import TopologyByExample.Spaces.General.Bundle21
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.CompleteBiconnectedPart07
public import TopologyByExample.Theorems.Connectedness.Bundle07
import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle14
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
public import TopologyByExample.Theorems.Polish.Bundle12
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01
import TopologyByExample.Theorems.Separation.Bundle02
public import TopologyByExample.Theorems.SetTheoretic.Bundle10

/-!
# `TopologyByExample.Spaces.General.Bundle22`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.BingPart02
section _Consolidated_001

/-!
# Bing's Examples G and H and derived spaces (part 2)

Consolidated module combining the following components:
- `BingHConnectedSpaces`: Perfectly normal non-paracompact spaces for the 30-property study
- `BingPositiveCovers`: Positive covering properties of Bing's example and Michael's subspace
- `BingSeparation`: Separation and support strata in Bing's example
- `BingCardinality`: Cardinalities and local bases in Bing's examples
- `BingBasicProperties`: Discrete subsets and separation obstructions in Bing's spaces
- `BingFinalProperties`: Remaining covering obstructions for Bing's space
- `BingExtremal`: Two open colours accumulating at the principal points

This file was written by Codex (OpenAI's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

/-! ## Perfectly normal non-paracompact spaces for the 30-property study -/

noncomputable section
open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-! ### Helper: `G_δ` closed subsets in metric spaces as antitone open sequences -/

private theorem exists_antitone_isOpen_iInter_eq {M : Type*} [PseudoMetricSpace M]
    {F : Set M} (hF : IsClosed F) :
    ∃ O : ℕ → Set M, (∀ n, IsOpen (O n)) ∧ Antitone O ∧ (⋂ n, O n) = F := by
  refine ⟨fun n ↦ Metric.thickening (1 / (n + 1 : ℝ)) F,
    fun n ↦ Metric.isOpen_thickening, ?_, ?_⟩
  · intro m n hmn
    exact Metric.thickening_mono (by gcongr) F
  · ext x
    simp only [mem_iInter]
    constructor
    · intro hx
      rw [← hF.closure_eq, Metric.mem_closure_iff]
      intro ε hε
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      obtain ⟨y, hyF, hxy⟩ := Metric.mem_thickening_iff.mp (hx n)
      exact ⟨y, hyF, hxy.trans hn⟩
    · intro hx n
      exact Metric.self_subset_thickening (by positivity) F hx

/-! ### 1. Perfect normality of `CompleteArcSpace X` under a `G_δ`-diagonal -/

namespace CompleteArcSpace

/-- If `X` is perfectly normal and admits an antitone sequence of open neighbourhood assignments
`N : ℕ → X → Set X` separating every pair of distinct points (a `G_δ`-diagonal witness), then
`CompleteArcSpace X` is perfectly normal. -/
theorem perfectlyNormalSpace_of_gDeltaDiagonal {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X]
    (N : ℕ → X → Set X)
    (hN_open : ∀ n x, IsOpen (N n x))
    (hN_mem : ∀ n x, x ∈ N n x)
    (hN_anti : ∀ x, Antitone (fun n ↦ N n x))
    (hN_sep : ∀ u v : X, u ≠ v → ∃ n, ∀ x, ¬(u ∈ N n x ∧ v ∈ N n x)) :
    PerfectlyNormalSpace (CompleteArcSpace X) := by
  have : NormalSpace (CompleteArcSpace X) := inferInstance
  refine ⟨fun F hF ↦ ?_⟩
  have hFX_closed : IsClosed (vertex ⁻¹' F) := hF.preimage continuous_vertex
  obtain ⟨U, hU_open, hU_eq⟩ :=
    (isGδ_iff_eq_iInter_nat.mp hFX_closed.isGδ)
  have hFe_closed : ∀ e : Edge X, IsClosed (edgePt e ⁻¹' F) :=
    fun e ↦ hF.preimage (continuous_edgePt e)
  choose O hO_open hO_anti hO_eq using fun e ↦ exists_antitone_isOpen_iInter_eq (hFe_closed e)
  let W : ℕ → Set (CompleteArcSpace X) := fun n ↦
    halfEdgeNbhd (U n) (fun x ↦ U n ∩ N n x) (fun _ _ ↦ 1 / (n + 1 : ℝ)) ∪
      ⋃ e : Edge X, edgePt e '' O e n
  have hW_open : ∀ n, IsOpen (W n) := fun n ↦
    (isOpen_halfEdgeNbhd (hU_open n)
      (fun x _ ↦ (hU_open n).inter (hN_open n x))
      (fun x hx ↦ ⟨hx, hN_mem n x⟩)
      (fun _ _ ↦ inter_subset_left)
      (fun _ _ _ _ ↦ by positivity)).union
      (isOpen_iUnion fun e ↦ (isOpenEmbedding_edgePt e).isOpenMap _ (hO_open e n))
  have hF_eq : F = ⋂ n, W n := by
    ext z
    simp only [mem_iInter]
    constructor
    · intro hz n
      cases z with
      | inl x =>
        left
        have hx : x ∈ ⋂ k, U k := hU_eq ▸ hz
        exact mem_iInter.mp hx n
      | inr p =>
        rcases p with ⟨e, t⟩
        right
        refine mem_iUnion.mpr ⟨e, t, ?_, rfl⟩
        have ht : t ∈ ⋂ k, O e k := (hO_eq e) ▸ hz
        exact mem_iInter.mp ht n
    · intro hz
      cases z with
      | inl x =>
        have hx : x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ by
          rcases hz n with h1 | h2
          · exact h1
          · obtain ⟨e, t, _, hteq⟩ := mem_iUnion.mp h2
            exact (vertex_ne_edgePt x e t hteq.symm).elim
        change x ∈ vertex ⁻¹' F
        rwa [hU_eq]
      | inr p =>
        rcases p with ⟨e, t⟩
        obtain ⟨n₁, hn₁⟩ := exists_nat_one_div_lt t.property.1
        obtain ⟨n₂, hn₂⟩ := exists_nat_one_div_lt (sub_pos.mpr t.property.2)
        obtain ⟨n₃, hn₃⟩ := hN_sep e.val.1 e.val.2 e.property
        have ht : t ∈ ⋂ k, O e k := mem_iInter.mpr fun k ↦ by
          let m := max k (max n₁ (max n₂ n₃))
          have hmk : k ≤ m := le_max_left _ _
          have hmn₁ : n₁ ≤ m := (le_max_left _ _).trans (le_max_right _ _)
          have hmn₂ : n₂ ≤ m :=
            ((le_max_left _ _).trans (le_max_right _ _)).trans (le_max_right _ _)
          have hmn₃ : n₃ ≤ m :=
            ((le_max_right _ _).trans (le_max_right _ _)).trans (le_max_right _ _)
          have hm1 : 1 / (m + 1 : ℝ) < t.val :=
            lt_of_le_of_lt (by gcongr) hn₁
          have hm2 : 1 / (m + 1 : ℝ) < 1 - t.val :=
            lt_of_le_of_lt (by gcongr) hn₂
          rcases hz m with h1 | h2
          · rcases h1 with ⟨x, _, h1x, h2x⟩ | ⟨_, hlt⟩ | ⟨_, hgt⟩
            · exact (hn₃ x ⟨hN_anti x hmn₃ h1x.2, hN_anti x hmn₃ h2x.2⟩).elim
            · linarith
            · linarith
          · obtain ⟨e', t', ht', heq⟩ := mem_iUnion.mp h2
            obtain ⟨rfl, rfl⟩ := edgePt_eq_iff.mp heq
            exact hO_anti e' hmk ht'
        change t ∈ edgePt e ⁻¹' F
        rwa [← hO_eq e]
  rw [hF_eq]
  exact IsGδ.iInter_of_isOpen hW_open

end CompleteArcSpace

/-! ### 2. Perfect normality of `CompleteBernsteinSpace X` under a `G_δ`-diagonal -/

namespace CompleteBernsteinSpace

/-- If `X` is perfectly normal and admits an antitone sequence of open neighbourhood assignments
`N : ℕ → X → Set X` separating every pair of distinct points (a `G_δ`-diagonal witness), then
`CompleteBernsteinSpace X` is perfectly normal. -/
theorem perfectlyNormalSpace_of_gDeltaDiagonal {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X]
    (N : ℕ → X → Set X)
    (hN_open : ∀ n x, IsOpen (N n x))
    (hN_mem : ∀ n x, x ∈ N n x)
    (hN_anti : ∀ x, Antitone (fun n ↦ N n x))
    (hN_sep : ∀ u v : X, u ≠ v → ∃ n, ∀ x, ¬(u ∈ N n x ∧ v ∈ N n x)) :
    PerfectlyNormalSpace (CompleteBernsteinSpace X) := by
  have : NormalSpace (CompleteBernsteinSpace X) := inferInstance
  refine ⟨fun F hF ↦ ?_⟩
  have hFX_closed : IsClosed (vertex ⁻¹' F) := hF.preimage continuous_vertex
  obtain ⟨U, hU_open, hU_eq⟩ :=
    (isGδ_iff_eq_iInter_nat.mp hFX_closed.isGδ)
  have hFe_closed : ∀ e : Edge X, IsClosed (edgePt e ⁻¹' F) :=
    fun e ↦ hF.preimage (continuous_edgePt e)
  choose O hO_open hO_anti hO_eq using fun e ↦ exists_antitone_isOpen_iInter_eq (hFe_closed e)
  let W : ℕ → Set (CompleteBernsteinSpace X) := fun n ↦
    halfEdgeNbhd (U n) (fun x ↦ U n ∩ N n x) (fun _ _ ↦ 1 / (n + 1 : ℝ)) ∪
      ⋃ e : Edge X, edgePt e '' O e n
  have hW_open : ∀ n, IsOpen (W n) := fun n ↦
    (isOpen_halfEdgeNbhd (hU_open n)
      (fun x _ ↦ (hU_open n).inter (hN_open n x))
      (fun x hx ↦ ⟨hx, hN_mem n x⟩)
      (fun _ _ ↦ inter_subset_left)
      (fun _ _ _ _ ↦ by positivity)).union
      (isOpen_iUnion fun e ↦ (isOpenEmbedding_edgePt e).isOpenMap _ (hO_open e n))
  have hF_eq : F = ⋂ n, W n := by
    ext z
    simp only [mem_iInter]
    constructor
    · intro hz n
      cases z with
      | inl x =>
        left
        have hx : x ∈ ⋂ k, U k := hU_eq ▸ hz
        exact mem_iInter.mp hx n
      | inr p =>
        rcases p with ⟨e, s⟩
        right
        refine mem_iUnion.mpr ⟨e, s, ?_, rfl⟩
        have hs : s ∈ ⋂ k, O e k := (hO_eq e) ▸ hz
        exact mem_iInter.mp hs n
    · intro hz
      cases z with
      | inl x =>
        have hx : x ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ by
          rcases hz n with h1 | h2
          · exact h1
          · obtain ⟨e, s, _, hseq⟩ := mem_iUnion.mp h2
            exact (vertex_ne_edgePt x e s hseq.symm).elim
        change x ∈ vertex ⁻¹' F
        rwa [hU_eq]
      | inr p =>
        rcases p with ⟨e, s⟩
        obtain ⟨n₁, hn₁⟩ := exists_nat_one_div_lt (dist_pos.mpr s.property.1)
        obtain ⟨n₂, hn₂⟩ := exists_nat_one_div_lt (dist_pos.mpr s.property.2)
        obtain ⟨n₃, hn₃⟩ := hN_sep e.val.1 e.val.2 e.property
        have hs : s ∈ ⋂ k, O e k := mem_iInter.mpr fun k ↦ by
          let m := max k (max n₁ (max n₂ n₃))
          have hmk : k ≤ m := le_max_left _ _
          have hmn₁ : n₁ ≤ m := (le_max_left _ _).trans (le_max_right _ _)
          have hmn₂ : n₂ ≤ m :=
            ((le_max_left _ _).trans (le_max_right _ _)).trans (le_max_right _ _)
          have hmn₃ : n₃ ≤ m :=
            ((le_max_right _ _).trans (le_max_right _ _)).trans (le_max_right _ _)
          have hm1 : 1 / (m + 1 : ℝ) < dist s.val p₀ :=
            lt_of_le_of_lt (by gcongr) hn₁
          have hm2 : 1 / (m + 1 : ℝ) < dist s.val p₁ :=
            lt_of_le_of_lt (by gcongr) hn₂
          rcases hz m with h1 | h2
          · rcases h1 with ⟨x, _, h1x, h2x⟩ | ⟨_, hlt⟩ | ⟨_, hgt⟩
            · exact (hn₃ x ⟨hN_anti x hmn₃ h1x.2, hN_anti x hmn₃ h2x.2⟩).elim
            · linarith
            · linarith
          · obtain ⟨e', s', hs', heq⟩ := mem_iUnion.mp h2
            obtain ⟨rfl, rfl⟩ := edgePt_eq_iff.mp heq
            exact hO_anti e' hmk hs'
        change s ∈ edgePt e ⁻¹' F
        rwa [← hO_eq e]
  rw [hF_eq]
  exact IsGδ.iInter_of_isOpen hW_open

end CompleteBernsteinSpace

/-! ### 3. Perfect normality of `KnasterDowkerBouquet D` -/

namespace KnasterDowkerBouquet

/-- `KnasterDowkerBouquet D` is perfectly normal whenever `D` is perfectly normal. -/
theorem perfectlyNormalSpace {D : Type*} [TopologicalSpace D] [PerfectlyNormalSpace D] :
    PerfectlyNormalSpace (KnasterDowkerBouquet D) := by
  classical
  have : NormalSpace (KnasterDowkerBouquet D) := inferInstance
  refine ⟨fun F hF ↦ ?_⟩
  have hFD_closed : IsClosed (base ⁻¹' F) := hF.preimage isClosedEmbedding_base.continuous
  obtain ⟨U, hU_open, hU_eq⟩ := isGδ_iff_eq_iInter_nat.mp hFD_closed.isGδ
  have hFd_closed : ∀ d : D, IsClosed (petal d ⁻¹' F) :=
    fun d ↦ hF.preimage (isOpenEmbedding_petal d).continuous
  choose O hO_open hO_anti hO_eq using fun d ↦ exists_antitone_isOpen_iInter_eq (hFd_closed d)
  let W : ℕ → Set (KnasterDowkerBouquet D) := fun n ↦
    (if apex ∈ F then apexBall (1 / (n + 1 : ℝ)) else ∅) ∪
      baseNbhd (U n) (1 / (n + 1 : ℝ)) ∪
      ⋃ d : D, petal d '' O d n
  have hW_open : ∀ n, IsOpen (W n) := fun n ↦ by
    have h1 : IsOpen (if apex ∈ F then apexBall (D := D) (1 / (n + 1 : ℝ)) else ∅) := by
      split_ifs
      · exact isOpen_apexBall (by positivity)
      · exact isOpen_empty
    exact (h1.union (isOpen_baseNbhd (hU_open n) (by positivity))).union
      (isOpen_iUnion fun d ↦ (isOpenEmbedding_petal d).isOpenMap _ (hO_open d n))
  have hF_eq : F = ⋂ n, W n := by
    ext x
    simp only [mem_iInter]
    constructor
    · intro hx n
      cases x with
      | apex =>
        left; left
        rw [ite_eq_left hx]
        exact mem_apexBall_apex _
      | base d =>
        left; right
        have hd : d ∈ ⋂ k, U k := hU_eq ▸ hx
        exact mem_iInter.mp hd n
      | petal d z =>
        right
        refine mem_iUnion.mpr ⟨d, z, ?_, rfl⟩
        have hz : z ∈ ⋂ k, O d k := (hO_eq d) ▸ hx
        exact mem_iInter.mp hz n
    · intro hx
      cases x with
      | apex =>
        rcases hx 0 with (h1 | h2) | h3
        · by_contra hnot
          rw [ite_eq_right hnot] at h1
          exact h1
        · exact (not_mem_baseNbhd_apex _ _ h2).elim
        · obtain ⟨d, z, _, hdz⟩ := mem_iUnion.mp h3
          cases hdz
      | base d =>
        have hd : d ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ by
          rcases hx n with (h1 | h2) | h3
          · split_ifs at h1 with hF_apex
            · exact (not_mem_apexBall_base _ d h1).elim
            · exact h1.elim
          · exact h2
          · obtain ⟨d', z, _, hdz⟩ := mem_iUnion.mp h3
            cases hdz
        change d ∈ base ⁻¹' F
        rwa [hU_eq]
      | petal d z =>
        obtain ⟨n₁, hn₁⟩ := exists_nat_one_div_lt (dist_kApex_pos z)
        obtain ⟨n₂, hn₂⟩ := exists_nat_one_div_lt (dist_kBase_pos z)
        have hz : z ∈ ⋂ k, O d k := mem_iInter.mpr fun k ↦ by
          let m := max k (max n₁ n₂)
          have hmk : k ≤ m := le_max_left _ _
          have hmn₁ : n₁ ≤ m := (le_max_left _ _).trans (le_max_right _ _)
          have hmn₂ : n₂ ≤ m := (le_max_right _ _).trans (le_max_right _ _)
          have hm1 : 1 / (m + 1 : ℝ) < dist z.val kApex := lt_of_le_of_lt (by gcongr) hn₁
          have hm2 : 1 / (m + 1 : ℝ) < dist z.val kBase := lt_of_le_of_lt (by gcongr) hn₂
          rcases hx m with (h1 | h2) | h3
          · split_ifs at h1 with hF_apex
            · exact (not_lt.mpr hm1.le h1).elim
            · exact h1.elim
          · exact (not_lt.mpr hm2.le h2.2).elim
          · obtain ⟨d', z', hz', hdz⟩ := mem_iUnion.mp h3
            injection hdz with hd' hz'eq
            subst hd'
            subst hz'eq
            exact hO_anti d' hmk hz'
        change z ∈ petal d ⁻¹' F
        rwa [← hO_eq d]
  rw [hF_eq]
  exact IsGδ.iInter_of_isOpen hW_open

end KnasterDowkerBouquet

/-! ### 4. Perfect normality of `MillerAttach hCH D` for any separable perfectly normal `D` -/

namespace S2MillerRefinements.MillerAttach

/-- `MillerAttach hCH D` is perfectly normal whenever `D` is separable and perfectly normal. -/
theorem perfectlyNormalSpace {hCH : continuum.{0} = aleph 1} {D : Type*}
    [TopologicalSpace D] [SeparableSpace D] [PerfectlyNormalSpace D] :
    PerfectlyNormalSpace (MillerAttach hCH D) := by
  have : NormalSpace (MillerAttach hCH D) := normalSpace
  refine ⟨fun F hF ↦ ?_⟩
  have hFD_closed : IsClosed (MillerAttach.rem ⁻¹' F) :=
    hF.preimage isClosedEmbedding_rem.continuous
  obtain ⟨U, hU_open, hU_eq⟩ := isGδ_iff_eq_iInter_nat.mp hFD_closed.isGδ
  have hFold_closed : IsClosed (MillerAttach.old ⁻¹' F) :=
    hF.preimage isOpenEmbedding_old.continuous
  obtain ⟨O, hO_open, hO_anti, hO_eq⟩ := exists_antitone_isOpen_iInter_eq hFold_closed
  let W : ℕ → Set (MillerAttach hCH D) := fun n ↦
    collar (hCH := hCH) (U n) (1 / (n + 1 : ℝ)) 1 ∪ MillerAttach.old '' O n
  have hW_open : ∀ n, IsOpen (W n) := fun n ↦
    (isOpen_collar (hU_open n) (by positivity) zero_lt_one le_rfl).union
      (isOpenEmbedding_old.isOpenMap _ (hO_open n))
  have hF_eq : F = ⋂ n, W n := by
    ext w
    simp only [mem_iInter]
    constructor
    · intro hw n
      cases w with
      | rem d =>
        left
        have hd : d ∈ ⋂ k, U k := hU_eq ▸ hw
        exact mem_iInter.mp hd n
      | old z =>
        right
        refine ⟨z, ?_, rfl⟩
        have hz : z ∈ ⋂ k, O k := hO_eq ▸ hw
        exact mem_iInter.mp hz n
    · intro hw
      cases w with
      | rem d =>
        have hd : d ∈ ⋂ n, U n := mem_iInter.mpr fun n ↦ by
          rcases hw n with h1 | h2
          · exact h1
          · obtain ⟨z, _, hz⟩ := h2
            cases hz
        change d ∈ MillerAttach.rem ⁻¹' F
        rwa [hU_eq]
      | old z =>
        obtain ⟨n₁, hn₁⟩ := exists_nat_one_div_lt (dist_pos.mpr z.property)
        have hz : z ∈ ⋂ k, O k := mem_iInter.mpr fun k ↦ by
          let m := max k n₁
          have hmk : k ≤ m := le_max_left _ _
          have hmn₁ : n₁ ≤ m := le_max_right _ _
          have hm1 : 1 / (m + 1 : ℝ) < dist z.val (millerOffSeedPoint hCH) :=
            lt_of_le_of_lt (by gcongr) hn₁
          rcases hw m with h1 | h2
          · exact (not_lt.mpr hm1.le (Metric.mem_ball.mp h1.1)).elim
          · obtain ⟨z', hz', hzeq⟩ := h2
            injection hzeq with hzeq'
            subst hzeq'
            exact hO_anti hmk hz'
        change z ∈ MillerAttach.old ⁻¹' F
        rwa [← hO_eq]
  rw [hF_eq]
  exact IsGδ.iInter_of_isOpen hW_open

end S2MillerRefinements.MillerAttach

/-! ### 5. `BingExampleH` has a `G_δ`-diagonal and is not paracompact -/

namespace BingExampleH

/-- Explicit antitone open neighbourhood assignment witnessing a `G_δ`-diagonal on
`BingExampleH.Space`. -/
def diagNbhd (n : ℕ) (x : Space) : Set Space :=
  basic x (∅, n)

theorem isOpen_diagNbhd (n : ℕ) (x : Space) : IsOpen (diagNbhd n x) :=
  isOpen_basic x (∅, n)

theorem mem_diagNbhd_self (n : ℕ) (x : Space) : x ∈ diagNbhd n x :=
  mem_basic_self x (∅, n)

theorem antitone_diagNbhd (x : Space) : Antitone (fun n ↦ diagNbhd n x) :=
  fun _ _ hmn ↦ basic_anti x subset_rfl hmn

theorem diagNbhd_sep (u v : Space) (huv : u ≠ v) :
    ∃ n, ∀ x, ¬(u ∈ diagNbhd n x ∧ v ∈ diagNbhd n x) := by
  by_cases hu : u ∈ range point
  · obtain ⟨p, rfl⟩ := hu
    by_cases hv : v ∈ range point
    · obtain ⟨q, rfl⟩ := hv
      refine ⟨0, fun x ⟨hu', hv'⟩ ↦ ?_⟩
      by_cases hx : x ∈ range point
      · obtain ⟨r, rfl⟩ := hx
        rw [diagNbhd, basic_point] at hu' hv'
        have hp := (point_mem_spike_iff _ _ _ p).mp hu'
        have hq := (point_mem_spike_iff _ _ _ q).mp hv'
        exact huv (hp.trans hq.symm)
      · rw [diagNbhd, basic_other hx] at hu' hv'
        exact huv (hu'.trans hv'.symm)
    · refine ⟨v.value ∅, fun x ⟨hu', hv'⟩ ↦ ?_⟩
      by_cases hx : x ∈ range point
      · obtain ⟨r, rfl⟩ := hx
        rw [diagNbhd, basic_point] at hv'
        rcases hv' with rfl | htail
        · exact hv (mem_range_self r)
        · have := htail.1 ∅
          omega
      · rw [diagNbhd, basic_other hx] at hu' hv'
        exact huv (hu'.trans hv'.symm)
  · refine ⟨u.value ∅, fun x ⟨hu', hv'⟩ ↦ ?_⟩
    by_cases hx : x ∈ range point
    · obtain ⟨r, rfl⟩ := hx
      rw [diagNbhd, basic_point] at hu'
      rcases hu' with rfl | htail
      · exact hu (mem_range_self r)
      · have := htail.1 ∅
        omega
    · rw [diagNbhd, basic_other hx] at hu' hv'
      exact huv (hu'.trans hv'.symm)

/-- `BingExampleH.Space` is not paracompact (since a normal paracompact space is fully T₄). -/
theorem not_paracompactSpace : ¬ParacompactSpace Space := fun h ↦
  not_fullyT4Space (@fullyT4Space_of_normalSpace_of_paracompactSpace Space _ inferInstance h)

end BingExampleH

/-! ### 6. Concrete ZFC spaces over `BingExampleH.Space` -/

/-- The complete arc space over Bing's Example H (ZFC; Row 13). -/
abbrev BingHArcSpace : Type := CompleteArcSpace BingExampleH.Space

namespace BingHArcSpace

/-- `BingHArcSpace` is nonempty. -/
theorem nonempty : Nonempty BingHArcSpace := inferInstance

/-- `BingHArcSpace` is nontrivial. -/
theorem nontrivial : Nontrivial BingHArcSpace := inferInstance

/-- `BingHArcSpace` is Hausdorff. -/
theorem t2Space : T2Space BingHArcSpace := inferInstance

/-- `BingHArcSpace` is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace BingHArcSpace :=
  CompleteArcSpace.perfectlyNormalSpace_of_gDeltaDiagonal
    BingExampleH.diagNbhd BingExampleH.isOpen_diagNbhd BingExampleH.mem_diagNbhd_self
    BingExampleH.antitone_diagNbhd BingExampleH.diagNbhd_sep

/-- `BingHArcSpace` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace BingHArcSpace := fun h ↦ by
  have : ParacompactSpace BingHArcSpace := h
  exact BingExampleH.not_paracompactSpace CompleteArcSpace.isClosedEmbedding_vertex.paracompactSpace

/-- `BingHArcSpace` is connected. -/
theorem connectedSpace : ConnectedSpace BingHArcSpace := inferInstance

/-- `BingHArcSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace BingHArcSpace := inferInstance

/-- `BingHArcSpace` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace BingHArcSpace := inferInstance

/-- `BingHArcSpace` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace BingHArcSpace := inferInstance

/-- `BingHArcSpace` is locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace BingHArcSpace
    := inferInstance

end BingHArcSpace

/-- The complete Bernstein space over Bing's Example H (ZFC; Row 11). -/
abbrev BingHBernsteinSpace : Type := CompleteBernsteinSpace BingExampleH.Space

namespace BingHBernsteinSpace

/-- `BingHBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty BingHBernsteinSpace := inferInstance

/-- `BingHBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial BingHBernsteinSpace := inferInstance

/-- `BingHBernsteinSpace` is Hausdorff. -/
theorem t2Space : T2Space BingHBernsteinSpace := inferInstance

/-- `BingHBernsteinSpace` is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace BingHBernsteinSpace :=
  CompleteBernsteinSpace.perfectlyNormalSpace_of_gDeltaDiagonal
    BingExampleH.diagNbhd BingExampleH.isOpen_diagNbhd BingExampleH.mem_diagNbhd_self
    BingExampleH.antitone_diagNbhd BingExampleH.diagNbhd_sep

/-- `BingHBernsteinSpace` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace BingHBernsteinSpace := fun h ↦ by
  have : ParacompactSpace BingHBernsteinSpace := h
  exact BingExampleH.not_paracompactSpace
    CompleteBernsteinSpace.isClosedEmbedding_vertex.paracompactSpace

/-- `BingHBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace BingHBernsteinSpace := inferInstance

/-- `BingHBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace BingHBernsteinSpace := inferInstance

/-- `BingHBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace BingHBernsteinSpace := inferInstance

/-- `BingHBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace BingHBernsteinSpace :=
  inferInstance

/-- `BingHBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace BingHBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

/-- `BingHBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace BingHBernsteinSpace :=
  CompleteBernsteinSpace.not_stronglyConnectedSpace

end BingHBernsteinSpace

/-- The Knaster–Kuratowski bouquet over Bing's Example H (ZFC; Row 9). -/
abbrev KnasterBingHBouquet : Type := KnasterDowkerBouquet BingExampleH.Space

namespace KnasterBingHBouquet

/-- `KnasterBingHBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterBingHBouquet := inferInstance

/-- `KnasterBingHBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterBingHBouquet := inferInstance

/-- `KnasterBingHBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterBingHBouquet := inferInstance

/-- `KnasterBingHBouquet` is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace KnasterBingHBouquet :=
  KnasterDowkerBouquet.perfectlyNormalSpace

/-- `KnasterBingHBouquet` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace KnasterBingHBouquet := fun h ↦ by
  have : ParacompactSpace KnasterBingHBouquet := h
  exact BingExampleH.not_paracompactSpace
    KnasterDowkerBouquet.isClosedEmbedding_base.paracompactSpace

/-- `KnasterBingHBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterBingHBouquet := by
  have : TotallySeparatedSpace BingExampleH.Space := inferInstance
  exact inferInstance

/-- `KnasterBingHBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterBingHBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterBingHBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterBingHBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterBingHBouquet

/-! ### 7. Miller attachment of Todorčević's strong S-space under CH (Row 8) -/

namespace S2MillerRefinements

/-- Wrapper carrying the CH-conditional instances of `TodorcevicStrongSSpace`. -/
def TodorcevicStrongSCH (_hCH : continuum.{0} = aleph 1) : Type :=
  TodorcevicStrongSSpace

namespace TodorcevicStrongSCH

variable {hCH : continuum.{0} = aleph 1}

instance instTopologicalSpace : TopologicalSpace (TodorcevicStrongSCH hCH) :=
  inferInstanceAs (TopologicalSpace TodorcevicStrongSSpace)

instance instNonempty : Nonempty (TodorcevicStrongSCH hCH) :=
  inferInstanceAs (Nonempty TodorcevicStrongSSpace)

instance instSeparableSpace : SeparableSpace (TodorcevicStrongSCH hCH) :=
  TodorcevicStrongSSpace.separableSpace (TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch hCH)

instance instT2Space : T2Space (TodorcevicStrongSCH hCH) :=
  TodorcevicStrongSSpace.t2Space (TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch hCH)

instance instZeroDimensionalSpace : ZeroDimensionalSpace (TodorcevicStrongSCH hCH) :=
  TodorcevicStrongSSpace.zeroDimensionalSpace
    (TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch hCH)

instance instPerfectlyNormalSpace : PerfectlyNormalSpace (TodorcevicStrongSCH hCH) :=
  TodorcevicStrongSSpace.perfectlyNormalSpace
    (TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch hCH)

theorem not_paracompactSpace : ¬ParacompactSpace (TodorcevicStrongSCH hCH) := fun h ↦
  TodorcevicStrongSSpace.not_fullyT4Space (TodorcevicStrongS.boundingNumber_eq_aleph_one_of_ch hCH)
    (@fullyT4Space_of_normalSpace_of_paracompactSpace (TodorcevicStrongSCH hCH) _ inferInstance h)

end TodorcevicStrongSCH

/-- Miller attachment of Todorčević's strong S-space under CH (Row 8). -/
def MillerTodorcevicStrongS (hCH : continuum.{0} = aleph 1) : Type :=
  MillerAttach hCH (TodorcevicStrongSCH hCH)

namespace MillerTodorcevicStrongS

variable (hCH : continuum.{0} = aleph 1)

instance instTopologicalSpace : TopologicalSpace (MillerTodorcevicStrongS hCH) :=
  inferInstanceAs (TopologicalSpace (MillerAttach hCH (TodorcevicStrongSCH hCH)))

/-- `MillerTodorcevicStrongS` is nonempty. -/
theorem nonempty : Nonempty (MillerTodorcevicStrongS hCH) :=
  MillerAttach.instNonempty

/-- `MillerTodorcevicStrongS` is nontrivial. -/
theorem nontrivial : Nontrivial (MillerTodorcevicStrongS hCH) :=
  MillerAttach.nontrivial

/-- `MillerTodorcevicStrongS` is Hausdorff. -/
theorem t2Space : T2Space (MillerTodorcevicStrongS hCH) :=
  MillerAttach.t2Space

/-- `MillerTodorcevicStrongS` is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (MillerTodorcevicStrongS hCH) :=
  MillerAttach.perfectlyNormalSpace

/-- `MillerTodorcevicStrongS` is not paracompact. -/
theorem not_paracompactSpace : ¬ParacompactSpace (MillerTodorcevicStrongS hCH) := fun h ↦ by
  have : ParacompactSpace (MillerAttach hCH (TodorcevicStrongSCH hCH)) := h
  exact TodorcevicStrongSCH.not_paracompactSpace (hCH := hCH)
    MillerAttach.isClosedEmbedding_rem.paracompactSpace

/-- `MillerTodorcevicStrongS` is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace (MillerTodorcevicStrongS hCH) :=
  MillerAttach.biconnectedSpace

/-- `MillerTodorcevicStrongS` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (MillerTodorcevicStrongS hCH) :=
  MillerAttach.not_hasDispersionPoint

end MillerTodorcevicStrongS

end S2MillerRefinements

end TopologyByExample
end

/-! ## Positive covering properties of Bing's example and Michael's subspace -/

noncomputable section
open Set Filter TopologicalSpace Topology
open scoped Topology
namespace TopologyByExample.BingExampleG

private theorem locallyFinite_partition {X : Type*} [TopologicalSpace X] {V : Set (Set X)}
    (ho : ∀ v ∈ V, IsOpen v) (hc : ⋃₀ V = univ)
    (hp : ∀ u ∈ V, ∀ v ∈ V, (u ∩ v).Nonempty → u = v) :
    LocallyFinite (fun v : V ↦ v.val) := by
  intro x
  obtain ⟨v, hv, hx⟩ := mem_sUnion.1 (hc ▸ mem_univ x)
  refine ⟨v, (ho v hv).mem_nhds hx, (finite_singleton (⟨v, hv⟩ : V)).subset ?_⟩
  exact fun u hu ↦ Subtype.ext (hp u u.property v hv hu)

instance : CountablyParacompactSpace Space := by
  classical
  refine ⟨fun U hcnt ho hc ↦ ?_⟩
  have hcover (x : Space) : ∃ u : U, x ∈ u.val := by
    obtain ⟨u, hu, hx⟩ := mem_sUnion.1 (hc ▸ mem_univ x)
    exact ⟨⟨u, hu⟩, hx⟩
  choose a ha using fun r ↦ hcover (point r)
  have := hcnt.to_subtype
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat U
  let C (n : ℕ) : Coord := {r | code (a r) = n}
  let D (u : U) := (u.val ∩ yes (C (code u))) ∩ ⋂ j ∈ Finset.range (code u), (yes (C j))ᶜ
  have hDo (u : U) : IsOpen (D u) := ((ho _ u.property).inter (isClopen_yes _).isOpen).inter
    (isOpen_biInter_finset fun _ _ ↦ (isClopen_yes _).isClosed.isOpen_compl)
  have hD (r : ℝ) : point r ∈ D (a r) := by
    refine ⟨⟨ha r, rfl⟩, mem_iInter₂.2 fun j hj he ↦ ?_⟩
    exact (Finset.mem_range.1 hj).ne (show code (a r) = j from he).symm
  have hsep {u v : U} {x : Space} (hu : x ∈ D u) (hv : x ∈ D v) : u = v := by
    apply hcode
    rcases lt_trichotomy (code u) (code v) with h | h | h
    · exact ((mem_iInter₂.1 hv.2 _ (Finset.mem_range.2 h)) hu.1.2).elim
    · exact h
    · exact ((mem_iInter₂.1 hu.2 _ (Finset.mem_range.2 h)) hv.1.2).elim
  let Z : Set Space := (⋃ u, D u)ᶜ
  let V : Set (Set Space) := range D ∪ (fun x : Space ↦ {x}) '' Z
  have hVo (v : Set Space) (hv : v ∈ V) : IsOpen v := by
    obtain (⟨u, rfl⟩ | ⟨x, hx, rfl⟩) := hv
    · exact hDo u
    · apply isOpen_singleton_of_not_principal
      rintro ⟨r, rfl⟩
      exact hx (mem_iUnion.2 ⟨a r, hD r⟩)
  have hVc : ⋃₀ V = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ ⋃ u, D u
    · obtain ⟨u, hu⟩ := mem_iUnion.1 hx
      exact mem_sUnion.2 ⟨D u, Or.inl (mem_range_self u), hu⟩
    · exact mem_sUnion.2 ⟨{x}, Or.inr ⟨x, hx, rfl⟩, rfl⟩
  refine ⟨V, hVo, hVc, locallyFinite_partition hVo hVc ?_, ?_⟩
  · rintro _ (⟨u, rfl⟩ | ⟨x, hx, rfl⟩) _ (⟨v, rfl⟩ | ⟨y, hy, rfl⟩) ⟨z, hzu, hzv⟩
    · exact congrArg D (hsep hzu hzv)
    · exact (hy (mem_iUnion.2 ⟨u, (show z = y from hzv) ▸ hzu⟩)).elim
    · exact (hx (mem_iUnion.2 ⟨v, (show z = x from hzu) ▸ hzv⟩)).elim
    · exact congrArg singleton ((show z = x from hzu).symm.trans hzv)
  · rintro _ (⟨u, rfl⟩ | ⟨x, _, rfl⟩)
    · exact ⟨u, u.property, fun _ h ↦ h.1.1⟩
    · obtain ⟨u, hu⟩ := hcover x
      exact ⟨u, u.property, singleton_subset_iff.2 hu⟩

/-- In Michael's subspace each point belongs to the true singleton-coordinate cylinders for only
finitely many real labels. -/
theorem finite_true_singletons (x : Michael) : {r : ℝ | ({r} : Coord) ∈ x.val.support}.Finite := by
  rcases x.property with ⟨r, hr⟩ | h
  · apply (finite_singleton r).subset
    intro s hs
    rw [← hr] at hs
    exact (show r = s from hs).symm
  · exact h.preimage (fun _ _ _ _ he ↦ singleton_injective he)

instance : MetacompactSpace Michael := by
  classical
  let A (x : Michael) := if h : x.val ∈ range point then
    (Subtype.val ⁻¹' yes {h.choose} : Set Michael) else {x}
  apply metacompactSpace_of_closed_image_of_pointFinite_neighbourhoods
    id (fun s hs ↦ by simpa using hs) Function.surjective_id A
  · intro x
    dsimp [A]
    split_ifs with h
    · exact (isClopen_yes _).isOpen.preimage continuous_subtypeVal
    · have he : (Subtype.val ⁻¹' {x.val} : Set Michael) = {x} := by
        ext y
        simp only [mem_preimage, mem_singleton_iff, Subtype.val_inj]
      rw [← he]
      exact (isOpen_singleton_of_not_principal h).preimage continuous_subtypeVal
  · intro x
    dsimp [A]
    split_ifs with h
    · change ({h.choose} : Coord) ∈ x.val.support
      have hp : ({h.choose} : Coord) ∈ (point h.choose).support := rfl
      simpa only [h.choose_spec] using hp
    · rfl
  · intro x
    apply ((finite_singleton x).union ((finite_true_singletons x).image mPoint)).subset
    intro y hy
    change x ∈ A y at hy
    dsimp [A] at hy
    split_ifs at hy with h
    · exact Or.inr ⟨h.choose, hy, Subtype.ext h.choose_spec⟩
    · exact Or.inl (show x = y from hy).symm

end TopologyByExample.BingExampleG
end

/-! ## Separation and support strata in Bing's example -/

noncomputable section
open Set Filter TopologicalSpace Topology
open scoped Topology Cardinal
namespace TopologyByExample.BingExampleG

instance : CompletelyNormalSpace Space := by
  refine ⟨fun {s t} hst hts ↦ SeparatedNhds.disjoint_nhdsSet ?_⟩
  let H := yes (point ⁻¹' s)
  have hH : IsClopen H := isClopen_yes _
  have hd : Disjoint s t := hst.mono_left subset_closure
  refine ⟨(H \ closure t) ∪ (s \ range point), (Hᶜ \ closure s) ∪ (t \ range point),
    (hH.isOpen.sdiff isClosed_closure).union (isOpen_of_disjoint_principals disjoint_sdiff_left),
    (hH.isClosed.isOpen_compl.sdiff isClosed_closure).union
      (isOpen_of_disjoint_principals disjoint_sdiff_left), ?_, ?_, ?_⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨hx, Set.disjoint_left.1 hts hx⟩
    · exact Or.inr ⟨hx, h⟩
  · intro x hx
    by_cases h : x ∈ range point
    · obtain ⟨r, rfl⟩ := h
      exact Or.inl ⟨Set.disjoint_left.1 hd.symm hx, Set.disjoint_left.1 hst.symm hx⟩
    · exact Or.inr ⟨hx, h⟩
  · apply Set.disjoint_left.2
    intro x h₁ h₂
    rcases h₁ with h₁ | h₁ <;> rcases h₂ with h₂ | h₂
    · exact h₂.1 h₁.1
    · exact h₁.2 (subset_closure h₂.1)
    · exact h₂.2 (subset_closure h₁.1)
    · exact Set.disjoint_left.1 hd h₁.1 h₂.1

/-- All binary vectors with at most `n` nonzero coordinates. -/
def level (n : ℕ) : Set Space :=
  {x | ∀ f : Finset Coord, ↑f ⊆ x.support → f.card ≤ n}

/-- A fixed finite support bound excludes all principal evaluations. -/
theorem level_disjoint_principals (n : ℕ) : Disjoint (level n) (range point) := by
  apply Set.disjoint_left.2
  rintro _ hn ⟨r, rfl⟩
  obtain ⟨f, hf, he⟩ := (show (point r).support.Infinite from
    fun h ↦ not_countable_support_point r h.countable).exists_subset_card_eq (n + 1)
  have := hn f hf
  omega

/-- The vectors with a fixed finite bound on their support size form a closed set. -/
theorem isClosed_level (n : ℕ) : IsClosed (level n) := by
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  change ¬∀ f : Finset Coord, ↑f ⊆ x.support → f.card ≤ n at hx
  push Not at hx
  obtain ⟨f, hf, hn⟩ := hx
  refine (nhds_basis x).mem_iff.2 ⟨f, trivial, fun y hy hyl ↦ hn.not_ge (hyl f ?_)⟩
  exact fun q hq ↦ (basic_subset_cyl x f hy q hq).2 (hf hq)

/-- The vectors with bounded finite support form a discrete subspace. -/
theorem isDiscrete_level (n : ℕ) : IsDiscrete (level n) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.2
  intro x hx
  exact ⟨{x}, isOpen_singleton_of_not_principal
    (Set.disjoint_left.1 (level_disjoint_principals n) hx),
    inter_eq_left.2 (singleton_subset_iff.2 hx)⟩

/-- Every finite support belongs to some bounded support level. -/
theorem finite_mem_level {x : Space} (hx : x.support.Finite) : ∃ n, x ∈ level n := by
  classical
  refine ⟨hx.toFinset.card, fun f hf ↦ Finset.card_le_card fun q hq ↦ ?_⟩
  exact hx.mem_toFinset.2 (hf hq)

/-- Every subset of Michael's space is a countable intersection of open sets. -/
theorem isGδ_michael (s : Set Michael) : IsGδ s := by
  let E := Subtype.val '' sᶜ
  let F := fun n ↦ (E ∩ range point) ∪ (E ∩ level n)
  have hc (n : ℕ) : IsClosed (F n) :=
    (isClosed_of_subset_discrete_closed inter_subset_right isDiscrete_principals
      isClosed_principals).union
      (isClosed_of_subset_discrete_closed inter_subset_right
        (isDiscrete_level n) (isClosed_level n))
  have he : s = ⋂ n, (Subtype.val ⁻¹' (F n)ᶜ : Set Michael) := by
    ext x
    simp only [mem_iInter]
    constructor
    · intro hx n hn
      have hE : x.val ∈ E := hn.elim And.left And.left
      obtain ⟨y, hy, he⟩ := hE
      exact hy (Subtype.ext he ▸ hx)
    · intro hx
      by_contra h
      have hxE : x.val ∈ E := ⟨x, h, rfl⟩
      rcases x.property with hM | hf
      · exact hx 0 (Or.inl ⟨hxE, hM⟩)
      · obtain ⟨n, hn⟩ := finite_mem_level hf
        exact hx n (Or.inr ⟨hxE, hn⟩)
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ (hc n).isOpen_compl.preimage continuous_subtypeVal

instance : PerfectlyNormalSpace Michael where
  closed_gdelta := fun {_} _ ↦ isGδ_michael _

instance : ScatteredSpace Space := by
  apply scatteredSpace_iff_exists_isolated.2
  intro s hs
  by_cases h : s ⊆ range point
  · obtain ⟨x, hx⟩ := hs
    obtain ⟨U, hU, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 isDiscrete_principals x (h hx)
    have hxU : x ∈ U := (show x ∈ U ∩ range point from he ▸ mem_singleton x).1
    exact ⟨x, hx, U, hU.mem_nhds hxU, he ▸ inter_subset_inter_right _ h⟩
  · obtain ⟨x, hx, hM⟩ := not_subset.1 h
    exact ⟨x, hx, {x}, (isOpen_singleton_of_not_principal hM).mem_nhds rfl, inter_subset_left⟩

end TopologyByExample.BingExampleG
end

/-! ## Cardinalities and local bases in Bing's examples -/

noncomputable section
open Set Filter TopologicalSpace Cardinal
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- The full space has the cardinality of the double power set of the reals. -/
theorem cardinality : #Space = 2 ^ ((2 : Cardinal) ^ 𝔠) := by
  let e : Space ≃ Set (Set ℝ) := ⟨Space.support, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  simpa [mk_real] using Cardinal.mk_congr e

/-- Bing's full space exceeds the book's largest cardinality bound. -/
theorem not_cardinality_atMost : ¬ #Space ≤ 2 ^ 𝔠 := by
  rw [cardinality]
  exact (cantor _).not_ge

/-- A finite support, considered as a point of Michael's subspace. -/
def finitePoint (f : Finset Coord) : Michael := ⟨⟨↑f⟩, Or.inr f.finite_toSet⟩

/-- Every point in Michael's space is principal or has a finite support. -/
theorem sum_surjective : Function.Surjective (Sum.elim mPoint finitePoint) := by
  classical
  intro x
  rcases x.property with ⟨r, hr⟩ | hf
  · exact ⟨Sum.inl r, Subtype.ext hr⟩
  · exact ⟨Sum.inr hf.toFinset, Subtype.ext (Space.ext hf.coe_toFinset)⟩

/-- A singleton support determines its unique coordinate. -/
theorem singleton_support_injective : Function.Injective
    (fun q : Coord ↦ finitePoint {q}) := by
  intro q r h
  have h' := congrArg (fun x : Michael ↦ x.val.support) h
  simpa [finitePoint] using h'

/-- Michael's space has cardinality two to the continuum. -/
theorem michael_cardinality : #Michael = 2 ^ 𝔠 := by
  apply le_antisymm
  · have h := mk_le_of_surjective sum_surjective
    have hc : #Coord = 2 ^ 𝔠 := by simp [Coord, mk_real]
    simp only [mk_sum, mk_real, mk_finset_of_infinite, hc, lift_id] at h
    rw [
      add_eq_right (aleph0_le_continuum.trans (cantor 𝔠).le) (cantor 𝔠).le] at h
    exact h
  · simpa [Coord, mk_real] using mk_le_of_injective singleton_support_injective

/-- Michael's space does not have cardinality continuum. -/
theorem michael_not_cardinality_continuum : #Michael ≠ 𝔠 := by
  rw [michael_cardinality]
  exact (cantor 𝔠).ne'

/-- Michael's space satisfies the upper cardinality bound in the charts. -/
theorem michael_cardinality_atMost : #Michael ≤ 2 ^ 𝔠 := michael_cardinality.le

/-- Countably many finite coordinate restrictions cannot form a local basis at a principal point. -/
theorem michael_not_firstCountableTopology : ¬ FirstCountableTopology Michael := by
  classical
  intro h
  let := h
  obtain ⟨U, hU⟩ := (𝓝 (mPoint 0)).exists_antitone_basis
  have hb (n : ℕ) := (nhds_mPoint 0).mem_iff.1 (hU.mem n)
  choose f _ hf using hb
  have hc : (⋃ n, (f n : Set Coord)).Countable :=
    countable_iUnion fun n ↦ (f n).finite_toSet.countable
  obtain ⟨q, hq, hqf⟩ : ∃ q ∈ (point 0).support, q ∉ ⋃ n, (f n : Set Coord) := by
    by_contra hn
    push Not at hn
    exact not_countable_support_point 0 (hc.mono hn)
  have hn : (Subtype.val ⁻¹' yes q : Set Michael) ∈ 𝓝 (mPoint 0) :=
    ((isClopen_yes q).isOpen.preimage continuous_subtypeVal).mem_nhds hq
  obtain ⟨n, -, hn⟩ := hU.toHasBasis.mem_iff.1 hn
  have hy := hn (hf n (truncate_mem_cyl (point 0) (f := f n) (Finset.Subset.refl _)))
  exact hqf (mem_iUnion.2 ⟨n, hy.2⟩)

/-- The full space is not first countable, since Michael's subspace is not. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Space := by
  intro h
  let := h
  exact michael_not_firstCountableTopology
    (firstCountableTopology_induced Michael Space Subtype.val)

end TopologyByExample.BingExampleG
end

/-! ## Discrete subsets and separation obstructions in Bing's spaces -/

noncomputable section
open Set Filter TopologicalSpace Cardinal
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- Finite-support points are never principal evaluations. -/
theorem not_principal_of_finite {x : Space} (hx : x.support.Finite) : x ∉ range point := by
  rintro ⟨r, rfl⟩
  exact not_countable_support_point r hx.countable

/-- Every finite-support point is isolated. -/
theorem isOpen_singleton_finite (f : Finset Coord) :
    IsOpen ({(finitePoint f).val} : Set Space) :=
  isOpen_singleton_of_not_principal (not_principal_of_finite f.finite_toSet)

/-- Finite-support points remain isolated in Michael's subspace. -/
theorem michael_isOpen_singleton_finite (f : Finset Coord) :
    IsOpen ({finitePoint f} : Set Michael) := by
  have he : (Subtype.val ⁻¹' {(finitePoint f).val} : Set Michael) = {finitePoint f} := by
    ext x
    exact Subtype.val_inj
  rw [← he]
  exact (isOpen_singleton_finite f).preimage continuous_subtypeVal

/-- The principal evaluations form a closed discrete subset of size continuum. -/
theorem closed_discrete_continuum :
    ∃ s : Set Space, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨range point, isClosed_principals, isDiscrete_principals, ?_⟩
  rw [← mk_real]
  exact mk_le_of_injective (f := fun r ↦ (⟨point r, mem_range_self _⟩ : range point))
    (fun _ _ h ↦ point_injective (congrArg Subtype.val h))

/-- The principal evaluations give the same obstruction in Michael's subspace. -/
theorem michael_closed_discrete_continuum :
    ∃ s : Set Michael, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  refine ⟨Subtype.val ⁻¹' range point, isClosed_principals.preimage continuous_subtypeVal,
    isDiscrete_principals.preimage continuous_subtypeVal.continuousOn Subtype.val_injective, ?_⟩
  rw [← mk_real]
  exact mk_le_of_injective
    (f := fun r ↦ (⟨mPoint r, mem_range_self _⟩ : Subtype.val ⁻¹' range point))
    (fun _ _ h ↦ mPoint_injective (congrArg Subtype.val h))

private theorem not_ccc_of_isolated_reals {X : Type*} [TopologicalSpace X]
    (e : ℝ → X) (he : Function.Injective e) (ho : ∀ r, IsOpen ({e r} : Set X)) :
    ¬ ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : ℝ → Set X := fun r ↦ {e r}
  have hf : Function.Injective f := fun _ _ hh ↦ he (singleton_injective hh)
  have hc := h (range f) (by
    rintro _ ⟨r, rfl⟩
    exact ⟨ho r, singleton_nonempty _⟩) (by
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
    exact disjoint_singleton.mpr (fun hh ↦ hne (congrArg singleton hh)))
  exact not_countable_univ (countable_of_injective_of_countable_image hf.injOn
    (by simpa only [image_univ] using hc))

/-- Michael's space contains uncountably many isolated points. -/
theorem michael_not_countableChainCondition :
    ¬ ∀ S : Set (Set Michael), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_isolated_reals (fun r ↦ finitePoint {({r} : Coord)})
    (singleton_support_injective.comp singleton_injective)
    (fun _ ↦ michael_isOpen_singleton_finite _)

/-- Bing's full space contains uncountably many isolated points. -/
theorem not_countableChainCondition :
    ¬ ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable :=
  not_ccc_of_isolated_reals (fun r ↦ (finitePoint {({r} : Coord)}).val)
    (fun _ _ h ↦ singleton_injective (singleton_support_injective (Subtype.ext h)))
    (fun _ ↦ isOpen_singleton_finite _)

/-- A principal singleton is not a countable intersection of open sets in the full cube. -/
theorem not_isGδ_singleton_point (r : ℝ) : ¬ IsGδ ({point r} : Set Space) := by
  intro h
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  have hp (n : ℕ) : point r ∈ U n := mem_iInter.1 (he ▸ mem_singleton _) n
  have hb (n : ℕ) := (nhds_point r).mem_iff.1 ((ho n).mem_nhds (hp n))
  choose f _ hf using hb
  let x : Space := ⟨(point r).support ∩ ⋃ n, (f n : Set Coord)⟩
  have hx : x ∈ ⋂ n, U n := mem_iInter.2 fun n ↦ hf n (fun q hq ↦
    ⟨And.left, fun hh ↦ ⟨hh, mem_iUnion.2 ⟨n, hq⟩⟩⟩)
  have hxr : x = point r := mem_singleton_iff.1 (he.symm ▸ hx)
  have hc : x.support.Countable :=
    (countable_iUnion fun n ↦ (f n).finite_toSet.countable).mono inter_subset_right
  exact not_countable_support_point r (hxr ▸ hc)

/-- Bing's full space is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬ PerfectlyNormalSpace Space := by
  intro h
  let := h
  exact not_isGδ_singleton_point 0 isClosed_singleton.isGδ

instance : ScatteredSpace Michael :=
  ScatteredSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- Both examples have a principal point. -/
instance : Nonempty Space := ⟨point 0⟩

instance : Nonempty Michael := ⟨mPoint 0⟩

instance : Nontrivial Space := point_injective.nontrivial

instance : Nontrivial Michael := mPoint_injective.nontrivial

/-- Michael's cardinality is not smaller than the continuum. -/
theorem michael_not_cardinality_less : ¬ #Michael < 𝔠 := by
  rw [michael_cardinality]
  exact (cantor 𝔠).le.not_gt

end TopologyByExample.BingExampleG
end

/-! ## Remaining covering obstructions for Bing's space -/

noncomputable section
open Set Filter TopologicalSpace Cardinal
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- Michael's space is not weakly locally compact. -/
theorem michael_not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Michael := by
  intro h
  let := h
  exact michael_not_firstCountableTopology
    firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace

/-- The full space inherits the local compactness obstruction from its closed subspace. -/
theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  let := h
  exact michael_not_weaklyLocallyCompactSpace
    isClosed_michael.isClosedEmbedding_subtypeVal.weaklyLocallyCompactSpace

/-- Bing's space is not fully T₄, because Michael's closed subspace is not. -/
theorem not_fullyT4Space : ¬ FullyT4Space Space := by
  intro h
  let := h
  exact michael_not_fullyT4Space
    (fullyT4Space_of_isClosedEmbedding isClosed_michael.isClosedEmbedding_subtypeVal)

end TopologyByExample.BingExampleG
end

/-! ## Two open colours accumulating at the principal points -/

noncomputable section
open Set Filter TopologicalSpace Cardinal
open scoped Topology
namespace TopologyByExample.BingExampleG

/-- Finite supports are determined by their points. -/
theorem finitePoint_injective : Function.Injective finitePoint := by
  intro f g h
  exact Finset.coe_injective (congrArg (fun x : Michael ↦ x.val.support) h)

/-- Every finite coordinate specification extends to a finite support of either parity. -/
theorem exists_finitePoint_parity (x : Space) (f : Finset Coord) (b : ℕ) (hb : b < 2) :
    ∃ g : Finset Coord, (finitePoint g).val ∈ cyl x f ∧ g.card % 2 = b := by
  classical
  let a := f.filter (· ∈ x.support)
  have ha : (finitePoint a).val ∈ cyl x f := by
    intro q hq
    simp [finitePoint, a, hq]
  obtain ⟨q, hq⟩ := Infinite.exists_notMem_finset f
  have hqa : q ∉ a := fun h ↦ hq (Finset.mem_filter.1 h).1
  have hai : (finitePoint (insert q a)).val ∈ cyl x f := by
    intro p hp
    have hpq : p ≠ q := fun h ↦ hq (h ▸ hp)
    simpa [finitePoint, hpq] using ha p hp
  by_cases h : a.card % 2 = b
  · exact ⟨a, ha, h⟩
  · refine ⟨insert q a, hai, ?_⟩
    rw [Finset.card_insert_of_notMem hqa]
    omega

/-- Finite-support vectors coloured by the parity of their support size. -/
def colour (b : ℕ) : Set Space :=
  {x | ∃ f : Finset Coord, f.card % 2 = b ∧ (finitePoint f).val = x}

/-- Each colour is open, since it consists of isolated points. -/
theorem isOpen_colour (b : ℕ) : IsOpen (colour b) := by
  apply isOpen_iff_forall_mem_open.2
  rintro x ⟨f, hf, rfl⟩
  exact ⟨_, singleton_subset_iff.2 ⟨f, hf, rfl⟩, isOpen_singleton_finite f, rfl⟩

/-- The two colours are disjoint. -/
theorem disjoint_colours : Disjoint (colour 0) (colour 1) := by
  apply Set.disjoint_left.2
  rintro x ⟨f, hf, hfx⟩ ⟨g, hg, hgx⟩
  have he := finitePoint_injective (Subtype.ext (hfx.trans hgx.symm))
  subst g
  omega

/-- Both colours accumulate at each principal point of the full space. -/
theorem point_mem_closure_colour (r : ℝ) (b : ℕ) (hb : b < 2) :
    point r ∈ closure (colour b) := by
  apply (mem_closure_iff_nhds_basis (nhds_point r)).2
  intro f _
  obtain ⟨g, hg, hgb⟩ := exists_finitePoint_parity (point r) f b hb
  exact ⟨(finitePoint g).val, ⟨g, hgb, rfl⟩, hg⟩

/-- Both colours also accumulate at each principal point inside Michael's subspace. -/
theorem mPoint_mem_closure_colour (r : ℝ) (b : ℕ) (hb : b < 2) :
    mPoint r ∈ closure (Subtype.val ⁻¹' colour b : Set Michael) := by
  apply (mem_closure_iff_nhds_basis (nhds_mPoint r)).2
  intro f _
  obtain ⟨g, hg, hgb⟩ := exists_finitePoint_parity (point r) f b hb
  exact ⟨finitePoint g, ⟨g, hgb, rfl⟩, hg⟩

/-- Bing's full space is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected Space := by
  intro h
  let := h
  exact Set.disjoint_left.1
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen disjoint_colours
      (isOpen_colour 0) (isOpen_colour 1))
    (point_mem_closure_colour 0 0 (by decide)) (point_mem_closure_colour 0 1 (by decide))

/-- Michael's subspace is not extremally disconnected. -/
theorem michael_not_extremallyDisconnected : ¬ ExtremallyDisconnected Michael := by
  intro h
  let := h
  exact Set.disjoint_left.1
    (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
      (disjoint_colours.preimage Subtype.val)
      ((isOpen_colour 0).preimage continuous_subtypeVal)
      ((isOpen_colour 1).preimage continuous_subtypeVal))
    (mPoint_mem_closure_colour 0 0 (by decide)) (mPoint_mem_closure_colour 0 1 (by decide))

end TopologyByExample.BingExampleG
end

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ClopenTransversalSeed
section _Consolidated_002

/-!
# A Polish totally disconnected space with a compact clopen transversal

The unthinned upper part of the completed-row strip has a compact Cantor
section meeting every nonempty clopen subset. The section is obtained by
applying the radial transformation to a horizontal input level avoiding all
row levels. Binary functions factor through the horizontal projection, by
constancy on generic fibers and density.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.ClopenTransversalSeed

open Conj5ThinSeed Conj5CantorCenters

/-- The explicit completed-row data. -/
abbrev data : StripData := actualStripData

/-- The unthinned upper seed retains all upper fibers and the boundary ports. -/
def carrier : Set Ambient := data.ports 0 ∪ (data.strip ∩ data.upperDomain)

/-- The unthinned upper seed, with its subspace topology. -/
abbrev Space := ↥carrier

/-- The upper seed is a G-delta subset of the Cantor strip. -/
theorem isGδ_carrier : IsGδ carrier :=
  (isGδ_of_isDiscrete (data.isDiscrete_ports 0)).union
    (data.isGδ_strip.inter data.isOpen_upperDomain.isGδ)

instance : PolishSpace Space := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact isGδ_carrier.polishSpace

/-- Every point of the upper seed belongs to the full residual strip. -/
theorem carrier_subset_strip : carrier ⊆ data.strip := by
  rintro x (⟨k, rfl⟩ | hx)
  · exact data.port_mem_strip (0, k)
  · exact hx.1

instance : TotallyDisconnectedSpace Space :=
  totallyDisconnectedSpace_subtype_iff.mpr
    (fun S hS ↦ data.isTotallyDisconnected_strip S (hS.trans carrier_subset_strip))

/-- The horizontal projection. -/
def projection (x : Space) : Horizontal := x.val.1

/-- The horizontal projection is continuous. -/
theorem continuous_projection : Continuous projection :=
  continuous_fst.comp continuous_subtypeVal

/-- The thinned seed sits in the unthinned seed. -/
theorem thin_subset_carrier : data.thin ⊆ carrier := by
  rintro x (hx | hx)
  · exact Or.inl hx
  · exact Or.inr hx.1

/-- Inclusion of the thinned seed. -/
def thinInclusion (x : data.Space) : Space := ⟨x.val, thin_subset_carrier x.property⟩

/-- The thinned-seed inclusion is continuous. -/
theorem continuous_thinInclusion : Continuous thinInclusion :=
  continuous_subtypeVal.subtype_mk _

/-- There is an input level above the boundary avoiding every completed row. -/
theorem exists_section_level : ∃ q : ℝ, rowHeight 0 < q ∧ q ∉ range rowHeight := by
  obtain ⟨q, hq, hgt⟩ := ((countable_range rowHeight).dense_compl (𝕜 := ℝ)).exists_mem_open
    isOpen_Ioi (show (Ioi (rowHeight 0)).Nonempty from ⟨rowHeight 0 + 1, by simp⟩)
  exact ⟨q, hgt, hq⟩

/-- A fixed input level for the compact section. -/
def sectionLevel : ℝ := exists_section_level.choose

/-- The section level lies above the boundary level. -/
theorem sectionLevel_gt : rowHeight 0 < sectionLevel := exists_section_level.choose_spec.1

/-- The section level is not a row level. -/
theorem sectionLevel_ne (n : ℕ) : sectionLevel ≠ rowHeight n := by
  intro h
  exact exists_section_level.choose_spec.2 ⟨n, h.symm⟩

/-- The input graph of the section. -/
def sectionInput (c : Horizontal) : ℝ × ℝ := (c, sectionLevel + cantorTilt c)

/-- The input graph is continuous. -/
theorem continuous_sectionInput : Continuous sectionInput :=
  continuous_subtypeVal.prodMk (continuous_const.add continuous_cantorTilt)

/-- The input graph misses every singular center. -/
theorem sectionInput_ne (c : Horizontal) (j : ℕ) : sectionInput c ≠ actualCenter j := by
  intro h
  have hc : c = centerFamily (Nat.unpair j) := Subtype.ext (congrArg Prod.fst h)
  have ht := congrArg Prod.snd h
  have he : sectionLevel = rowHeight (Nat.unpair j).1 := by
    simpa only [sectionInput, actualCenter, actualBase, cantorTilt, toInterval, hc,
      add_left_inj] using ht
  exact sectionLevel_ne _ he

/-- The output height of the compact section. -/
def sectionHeight (c : Horizontal) : ℝ :=
  heightTransform actualCenter actualWeight (sectionInput c)

/-- The output section is continuous because its inputs miss all singular centers. -/
theorem continuous_sectionHeight : Continuous sectionHeight := by
  apply continuous_iff_continuousAt.mpr
  intro c
  exact (continuousAt_heightTransform actualCenter actualWeight_nonneg summable_actualWeight
    (fun j ↦ Or.inr (sectionInput_ne c j))).comp continuous_sectionInput.continuousAt

/-- The section misses every completed row. -/
theorem section_notMem_row (c : Horizontal) (n : ℕ) :
    (c, sectionHeight c) ∉ data.row n := by
  intro hp
  change actualLower n c ≤ sectionHeight c ∧ sectionHeight c ≤ actualUpper n c at hp
  rcases lt_or_gt_of_ne (sectionLevel_ne n) with hlt | hgt
  · have h := upperHeight_lt_lowerHeight actualCenter actualWeight_nonneg
      summable_actualWeight (c : ℝ)
      (t := sectionLevel + cantorTilt c) (u := rowHeight n + cantorTilt c) (by linarith)
    change upperHeight actualCenter actualWeight (sectionInput c) < actualLower n c at h
    rw [upperHeight_eq_of_ne actualCenter actualWeight (sectionInput_ne c)] at h
    exact (not_lt_of_ge hp.1) h
  · have h := upperHeight_lt_lowerHeight actualCenter actualWeight_nonneg
      summable_actualWeight (c : ℝ)
      (t := rowHeight n + cantorTilt c) (u := sectionLevel + cantorTilt c) (by linarith)
    change actualUpper n c < lowerHeight actualCenter actualWeight (sectionInput c) at h
    rw [lowerHeight_eq_of_ne actualCenter actualWeight (sectionInput_ne c)] at h
    exact (not_lt_of_ge hp.2) h

/-- The section lies in the open upper residual strip. -/
theorem section_mem_upper (c : Horizontal) :
    (c, sectionHeight c) ∈ data.strip ∩ data.upperDomain := by
  refine ⟨?_, ?_⟩
  · intro h
    obtain ⟨n, hn, _⟩ := mem_iUnion.mp h
    exact section_notMem_row c n hn
  · have h := upperHeight_lt_lowerHeight actualCenter actualWeight_nonneg
      summable_actualWeight (c : ℝ)
      (t := rowHeight 0 + cantorTilt c) (u := sectionLevel + cantorTilt c)
      (by linarith [sectionLevel_gt])
    change actualUpper 0 c < lowerHeight actualCenter actualWeight (sectionInput c) at h
    rw [lowerHeight_eq_of_ne actualCenter actualWeight (sectionInput_ne c)] at h
    exact h

/-- A continuous Cantor section of the horizontal projection. -/
def sectionMap (c : Horizontal) : Space := ⟨(c, sectionHeight c), Or.inr (section_mem_upper c)⟩

/-- The Cantor section is continuous. -/
theorem continuous_sectionMap : Continuous sectionMap :=
  (continuous_id.prodMk continuous_sectionHeight).subtype_mk _

/-- Projecting the section recovers its parameter. -/
@[simp] theorem projection_sectionMap (c : Horizontal) : projection (sectionMap c) = c := rfl

/-- The generic actual points are dense in the unthinned seed. -/
theorem dense_generic : Dense {x : Space | x.val ∈ data.genericPoints ∅} := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  have he : (Subtype.val : Space → Ambient) ''
      {x : Space | x.val ∈ data.genericPoints ∅} = data.genericPoints ∅ := by
    ext p
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact hx
    · intro hp
      exact ⟨⟨p, thin_subset_carrier (data.genericPoints_subset hp).1⟩, hp, rfl⟩
  rw [he]
  intro x
  rcases x.property with hx | hx
  · exact data.thin_subset_closure_genericPoints countable_empty (Or.inl hx)
  · exact data.upperDomain_subset_closure_genericPoints countable_empty hx.2

/-- Every continuous binary function factors through the compact Cantor section. -/
theorem binary_factor (f : Space → Bool) (hf : Continuous f) (x : Space) :
    f x = f (sectionMap (projection x)) := by
  have he : EqOn f (fun z ↦ f (sectionMap (projection z)))
      {z : Space | z.val ∈ data.genericPoints ∅} := by
    intro z hz
    let a : data.Space := ⟨z.val, (data.genericPoints_subset hz).1⟩
    let b : data.Space := ⟨(z.val.1, sectionHeight z.val.1), Or.inr
      ⟨section_mem_upper _, fun h ↦ hz.2.2 (Or.inl (by
        obtain ⟨k, hk⟩ := h
        exact ⟨(0, k), hk⟩))⟩⟩
    exact data.generic_ray_constant_empty (f ∘ thinInclusion)
      (hf.comp continuous_thinInclusion) a b hz.2.2 rfl
  exact he.closure hf (hf.comp (continuous_sectionMap.comp continuous_projection))
    (dense_generic x)

/-- The compact Cantor transversal. -/
def transversal : Set Space := range sectionMap

/-- The transversal is compact. -/
theorem isCompact_transversal : IsCompact transversal := by
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  exact isCompact_range continuous_sectionMap

/-- Every nonempty clopen subset meets the compact transversal. -/
theorem clopen_meets_transversal {U : Set Space} (hU : IsClopen U) (hne : U.Nonempty) :
    (U ∩ transversal).Nonempty := by
  classical
  obtain ⟨x, hx⟩ := hne
  refine ⟨sectionMap (projection x), ?_, ⟨projection x, rfl⟩⟩
  apply (U.mem_iff_boolIndicator _).mpr
  rw [← binary_factor U.boolIndicator ((continuous_boolIndicator_iff_isClopen U).mpr hU) x]
  exact (U.mem_iff_boolIndicator x).mp hx

/-- The zeroth boundary port is outside the compact transversal. -/
theorem boundary_notMem_transversal : thinInclusion (data.boundaryPort 0) ∉ transversal := by
  rintro ⟨c, hc⟩
  have hp : (c, sectionHeight c) ∈ data.row 0 := by
    have he := congrArg Subtype.val hc
    change (sectionMap c).val ∈ data.row 0
    rw [he]
    exact data.port_mem_row (0, 0)
  exact section_notMem_row c 0 hp

/-- A boundary point outside the transversal. -/
def pointOutsideTransversal : Space := thinInclusion (data.boundaryPort 0)

/-- The chosen boundary point lies outside the transversal. -/
theorem pointOutsideTransversal_notMem : pointOutsideTransversal ∉ transversal :=
  boundary_notMem_transversal

/-- The compact clopen transversal is a proper subset. -/
theorem transversal_ne_univ : transversal ≠ univ := by
  intro h
  exact boundary_notMem_transversal (h.symm ▸ mem_univ _)

/-- The compact transversal is homeomorphic to the middle-thirds Cantor set. -/
def transversalHomeomorph : Horizontal ≃ₜ transversal where
  toFun c := ⟨sectionMap c, mem_range_self c⟩
  invFun x := projection x.val
  left_inv _ := rfl
  right_inv x := by
    obtain ⟨c, hc⟩ := x.property
    apply Subtype.ext
    change sectionMap (projection x.val) = x.val
    rw [← hc]
    rfl
  continuous_toFun := continuous_sectionMap.subtype_mk _
  continuous_invFun := continuous_projection.comp continuous_subtypeVal

instance : Nonempty Space := ⟨thinInclusion (data.boundaryPort 0)⟩

instance : Nontrivial Space := by
  refine ⟨⟨thinInclusion (data.boundaryPort 0),
    sectionMap (projection (thinInclusion (data.boundaryPort 0))), ?_⟩⟩
  intro h
  exact boundary_notMem_transversal ⟨_, h.symm⟩

/-- The boundary port and its section point cannot be separated by a clopen set. -/
theorem not_totallySeparatedSpace : ¬TotallySeparatedSpace Space := by
  intro h
  let := h
  let x := thinInclusion (data.boundaryPort 0)
  have hne : x ≠ sectionMap (projection x) := by
    intro he
    exact boundary_notMem_transversal ⟨_, he.symm⟩
  obtain ⟨U, hU, hx, hy⟩ := exists_isClopen_of_totally_separated hne
  have he := binary_factor U.boolIndicator ((continuous_boolIndicator_iff_isClopen U).mpr hU) x
  apply hy
  apply (U.mem_iff_boolIndicator _).mpr
  rw [← he]
  exact (U.mem_iff_boolIndicator _).mp hx

/-- The seed has a proper compact Cantor subset meeting every nonempty clopen. -/
theorem exists_compact_cantor_transversal :
    ∃ K : Set Space, IsCompact K ∧ K ≠ univ ∧ Nonempty (Horizontal ≃ₜ K) ∧
      ∀ U : Set Space, IsClopen U → U.Nonempty → (U ∩ K).Nonempty :=
  ⟨transversal, isCompact_transversal, transversal_ne_univ, ⟨transversalHomeomorph⟩,
    fun _ ↦ clopen_meets_transversal⟩

end TopologyByExample.ClopenTransversalSeed

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SeqCompactTychonoffCorkscrew
section _Consolidated_003

/-!
# Regular spaces that are not completely regular: first countable and sequentially compact
corkscrews

Helpers for problems TBE-OP-4868, TBE-OP-4869 and TBE-OP-4834. The double Jones construction
(`TopologyByExample.DoubleJones`) glues integer-indexed copies of a space alternately along two
disjoint closed sets and adds two ideal ends.

* The quotient map from the two-ended sum is closed with finite fibres, so the construction
  preserves first countability (`firstCountableTopology_of_isClosedMap`). It also preserves
  sequential compactness: a sequence either meets some level infinitely often or has a
  subsequence running off to one of the ends.
* `SquareCorkscrew.Corkscrew` applies the construction to the deleted ordinal square
  `[0, ω₁]² \ {(ω₁, ω₁)}`, glued along its top and right edges. The deleted square is
  sequentially compact, because a sequence of countable ordinals cannot converge to `ω₁`, and a
  continuous real function on it is eventually constant on both edges with one and the same value
  (`SquareCorkscrew.Plank.exists_edge_values`, by a staircase converging to a diagonal point). As
  for the Tychonoff corkscrew, every continuous real function then agrees at the two ends, so the
  corkscrew is regular and `T₁` but not completely regular, and it is sequentially compact.

The corkscrew is the Tychonoff corkscrew of Steen and Seebach (Example 90) with the deleted
Tychonoff plank replaced by the deleted square `[0, ω₁]² \ {(ω₁, ω₁)}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular

/-- The image of a first countable space under a continuous closed surjection with finite fibres
is first countable. -/
theorem firstCountableTopology_of_isClosedMap {X Z : Type*} [TopologicalSpace X]
    [TopologicalSpace Z] [FirstCountableTopology X] {q : X → Z} (hc : Continuous q)
    (hs : Function.Surjective q) (hq : IsClosedMap q) (hf : ∀ z, (q ⁻¹' {z}).Finite) :
    FirstCountableTopology Z := by
  refine ⟨fun x ↦ ?_⟩
  choose u hu using fun r : X ↦ (𝓝 r).exists_antitone_basis
  set F := (hf x).toFinset
  let V : ℕ → Set Z := fun k ↦ kernImage q (⋃ r ∈ F, interior (u r k))
  refine (show (𝓝 x).HasBasis (fun _ : ℕ ↦ True) V from ⟨fun t ↦ ?_⟩).isCountablyGenerated
  constructor
  · intro ht
    have hr (r : X) (hr : r ∈ F) : ∃ k, u r k ⊆ q ⁻¹' t := by
      have hqr : q r = x := (hf x).mem_toFinset.1 hr
      obtain ⟨k, -, hk⟩ := (hu r).toHasBasis.mem_iff.1
        (hc.continuousAt.preimage_mem_nhds (hqr ▸ ht))
      exact ⟨k, hk⟩
    choose! k hk using hr
    refine ⟨F.sup k, trivial, fun w hw ↦ ?_⟩
    obtain ⟨r, rfl⟩ := hs w
    obtain ⟨s, hsF, hs'⟩ := mem_iUnion₂.1 (hw rfl)
    exact hk s hsF ((hu s).antitone (Finset.le_sup hsF) (interior_subset hs'))
  · rintro ⟨k, -, hk⟩
    refine mem_of_superset ((isClosedMap_iff_kernImage.1 hq
      (isOpen_biUnion fun _ _ ↦ isOpen_interior)).mem_nhds ?_) hk
    intro r hr
    exact mem_iUnion₂.2 ⟨r, (hf x).mem_toFinset.2 hr,
      mem_interior_iff_mem_nhds.2 ((hu r).mem k)⟩

namespace DoubleJones

open TopologyByExample.DoubleJones

variable {Y : Type*} [TopologicalSpace Y]

/-- The neighbourhoods of the upper end of the two-ended sum are generated by the upper tails. -/
theorem hasBasis_nhds_pos :
    (𝓝 (Raw.pos : Raw Y)).HasBasis (fun _ : ℤ ↦ True) Raw.upper := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨N, _, hN⟩ ↦
    mem_of_superset ((Raw.isClopen_upper N).2.mem_nhds trivial) hN⟩⟩
  obtain ⟨O, hOt, hO, hpos⟩ := mem_nhds_iff.1 ht
  obtain ⟨N, hN⟩ := (Raw.isOpen_iff.1 hO).2.2 hpos
  refine ⟨N, trivial, fun p hp ↦ hOt ?_⟩
  rcases p with _ | _ | ⟨n, y⟩
  · exact hp.elim
  · exact hpos
  · exact hN n hp y

/-- The neighbourhoods of the lower end of the two-ended sum are generated by the lower tails. -/
theorem hasBasis_nhds_neg :
    (𝓝 (Raw.neg : Raw Y)).HasBasis (fun _ : ℤ ↦ True) Raw.lower := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨N, _, hN⟩ ↦
    mem_of_superset ((Raw.isClopen_lower N).2.mem_nhds trivial) hN⟩⟩
  obtain ⟨O, hOt, hO, hneg⟩ := mem_nhds_iff.1 ht
  obtain ⟨N, hN⟩ := (Raw.isOpen_iff.1 hO).2.1 hneg
  refine ⟨N, trivial, fun p hp ↦ hOt ?_⟩
  rcases p with _ | _ | ⟨n, y⟩
  · exact hneg
  · exact hp.elim
  · exact hN n hp y

/-- Each level of the two-ended sum is an open embedding. -/
theorem isOpenEmbedding_layer (n : ℤ) : IsOpenEmbedding (Raw.layer (Y := Y) n) :=
  .of_continuous_injective_isOpenMap (Raw.continuous_layer n)
    (fun _ _ h ↦ (Raw.layer.inj h).2) (Raw.isOpenMap_layer n)

/-- The two-ended sum of first countable spaces is first countable. -/
instance instFirstCountableTopologyRaw [FirstCountableTopology Y] :
    FirstCountableTopology (Raw Y) := by
  refine ⟨fun p ↦ ?_⟩
  rcases p with _ | _ | ⟨n, y⟩
  · exact hasBasis_nhds_neg.isCountablyGenerated
  · exact hasBasis_nhds_pos.isCountablyGenerated
  · rw [← (isOpenEmbedding_layer n).map_nhds_eq]
    infer_instance

/-- The double Jones space over a first countable space is first countable. -/
instance instFirstCountableTopologySpace (d : Data Y) [FirstCountableTopology Y] :
    FirstCountableTopology (Space d) :=
  firstCountableTopology_of_isClosedMap d.isQuotientMap.continuous d.surjective_quotient
    d.isClosedMap d.finite_fibre

end DoubleJones

/-! ### Sequential compactness of the two-ended sum -/

namespace DoubleJones

open TopologyByExample.DoubleJones

variable {Y : Type*} [TopologicalSpace Y]

/-- A subsequence of the two-ended sum that stays in an upper tail and leaves every level
converges to the upper end. -/
theorem tendsto_pos_of_forall_eventually {x : ℕ → Raw Y}
    (hx : ∀ m : ℤ, ∀ᶠ n in atTop, ∀ y, x n ≠ Raw.layer m y) {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (hup : ∀ k, x (φ k) ∈ Raw.upper (0 : ℤ)) : Tendsto (x ∘ φ) atTop (𝓝 Raw.pos) := by
  refine hasBasis_nhds_pos.tendsto_right_iff.2 fun N _ ↦ ?_
  have h := (Filter.eventually_all_finset (Finset.Ico (0 : ℤ) N)).2 fun m _ ↦ hx m
  filter_upwards [hφ.tendsto_atTop.eventually h] with k hk
  have h0 := hup k
  change x (φ k) ∈ Raw.upper N
  revert hk h0
  rcases x (φ k) with _ | _ | ⟨m, y⟩
  · exact fun _ h ↦ h.elim
  · exact fun _ _ ↦ trivial
  · intro hk h0
    change 0 ≤ m at h0
    change N ≤ m
    by_contra hm
    exact hk m (Finset.mem_Ico.2 ⟨h0, not_le.1 hm⟩) y rfl

/-- A subsequence of the two-ended sum that stays in a lower tail and leaves every level
converges to the lower end. -/
theorem tendsto_neg_of_forall_eventually {x : ℕ → Raw Y}
    (hx : ∀ m : ℤ, ∀ᶠ n in atTop, ∀ y, x n ≠ Raw.layer m y) {φ : ℕ → ℕ} (hφ : StrictMono φ)
    (hlow : ∀ k, x (φ k) ∈ Raw.lower (0 : ℤ)) : Tendsto (x ∘ φ) atTop (𝓝 Raw.neg) := by
  refine hasBasis_nhds_neg.tendsto_right_iff.2 fun N _ ↦ ?_
  have h := (Filter.eventually_all_finset (Finset.Ioc N 0)).2 fun m _ ↦ hx m
  filter_upwards [hφ.tendsto_atTop.eventually h] with k hk
  have h0 := hlow k
  change x (φ k) ∈ Raw.lower N
  revert hk h0
  rcases x (φ k) with _ | _ | ⟨m, y⟩
  · exact fun _ _ ↦ trivial
  · exact fun _ h ↦ h.elim
  · intro hk h0
    change m ≤ 0 at h0
    change m ≤ N
    by_contra hm
    exact hk m (Finset.mem_Ioc.2 ⟨not_le.1 hm, h0⟩) y rfl

/-- The two-ended sum of sequentially compact spaces is sequentially compact. -/
instance instSeqCompactSpaceRaw [SeqCompactSpace Y] : SeqCompactSpace (Raw Y) := by
  refine ⟨fun x _ ↦ ?_⟩
  by_cases hlev : ∃ m : ℤ, ∃ᶠ n in atTop, ∃ y, x n = Raw.layer m y
  · obtain ⟨m, hm⟩ := hlev
    obtain ⟨φ, hφ, hφm⟩ := extraction_of_frequently_atTop hm
    choose y hy using hφm
    obtain ⟨a, ψ, hψ, hlim⟩ := SeqCompactSpace.tendsto_subseq y
    refine ⟨Raw.layer m a, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
    have he : x ∘ (φ ∘ ψ) = Raw.layer m ∘ (y ∘ ψ) := funext fun k ↦ hy (ψ k)
    rw [he]
    exact ((Raw.continuous_layer m).tendsto a).comp hlim
  simp only [not_exists, not_frequently] at hlev
  have hx (m : ℤ) : ∀ᶠ n in atTop, ∀ y, x n ≠ Raw.layer m y := hlev m
  by_cases hup : ∃ᶠ n in atTop, x n ∈ Raw.upper (0 : ℤ)
  · obtain ⟨φ, hφ, hφu⟩ := extraction_of_frequently_atTop hup
    exact ⟨Raw.pos, mem_univ _, φ, hφ, tendsto_pos_of_forall_eventually hx hφ hφu⟩
  · have hlow : ∃ᶠ n in atTop, x n ∈ Raw.lower (0 : ℤ) := by
      refine (not_frequently.1 hup).frequently.mono fun n hn ↦ ?_
      revert hn
      rcases x n with _ | _ | ⟨m, y⟩
      · exact fun _ ↦ trivial
      · exact fun h ↦ (h trivial).elim
      · intro h
        change ¬0 ≤ m at h
        change m ≤ 0
        omega
    obtain ⟨φ, hφ, hφl⟩ := extraction_of_frequently_atTop hlow
    exact ⟨Raw.neg, mem_univ _, φ, hφ, tendsto_neg_of_forall_eventually hx hφ hφl⟩

/-- The double Jones space over a sequentially compact space is sequentially compact. -/
instance instSeqCompactSpaceSpace (d : Data Y) [SeqCompactSpace Y] : SeqCompactSpace (Space d) := by
  refine ⟨?_⟩
  rw [← d.surjective_quotient.range_eq, ← image_univ]
  exact isSeqCompact_univ.image d.isQuotientMap.continuous.seqContinuous

end DoubleJones

/-! ### The closed ordinal space `[0, ω₁]` -/

namespace OmegaOnePlusOne

/-- In `[0, ω₁]`, the countable ordinals converge to `ω₁`. -/
theorem tendsto_coe_atTop :
    Tendsto ((↑) : OmegaOne → OnePoint OmegaOne) atTop (𝓝 ∞) := fun N hN ↦ by
  obtain ⟨b, hb⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty hN
  exact mem_atTop_sets.2 ⟨Order.succ b, fun j hj ↦ hb j ((Order.lt_succ b).trans_le hj)⟩

/-- A continuous map from `[0, ω₁]` to a metric space takes its value at `ω₁` at every countable
ordinal beyond some countable ordinal. -/
theorem exists_forall_ge_apply_eq_infty {M : Type*} [MetricSpace M] {g : OnePoint OmegaOne → M}
    (hg : Continuous g) : ∃ β : OmegaOne, ∀ b ≥ β, g b = g ∞ := by
  obtain ⟨β, hβ⟩ := TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq
    (hg.comp continuous_coe)
  refine ⟨β, fun b hb ↦ (hβ b hb).trans ?_⟩
  refine tendsto_nhds_unique (tendsto_const_nhds.congr' ?_) ((hg.tendsto ∞).comp tendsto_coe_atTop)
  filter_upwards [eventually_ge_atTop β] with b hb using (hβ b hb).symm

/-- Every sequence in `[0, ω₁]` has a convergent subsequence, and one converging to `ω₁` may be
taken to be constantly equal to `ω₁`. -/
theorem exists_tendsto_subseq (s : ℕ → OnePoint OmegaOne) :
    ∃ (a : OnePoint OmegaOne) (φ : ℕ → ℕ), StrictMono φ ∧ Tendsto (s ∘ φ) atTop (𝓝 a) ∧
      (a = ∞ → ∀ k, s (φ k) = ∞) := by
  by_cases h : ∃ᶠ n in atTop, s n = ∞
  · obtain ⟨φ, hφ, hφs⟩ := extraction_of_frequently_atTop h
    refine ⟨∞, φ, hφ, ?_, fun _ ↦ hφs⟩
    have he : s ∘ φ = fun _ ↦ ∞ := funext hφs
    rw [he]
    exact tendsto_const_nhds
  · obtain ⟨φ, hφ, hφs⟩ := extraction_of_frequently_atTop (not_frequently.1 h).frequently
    let t : ℕ → OmegaOne := fun k ↦ (s (φ k)).elim ⊥ id
    have ht (k : ℕ) : (t k : OnePoint OmegaOne) = s (φ k) := by
      obtain ⟨x, hx⟩ := OnePoint.ne_infty_iff_exists.1 (hφs k)
      simp only [t, ← hx]
      rfl
    obtain ⟨a, ψ, hψ, hlim⟩ := SeqCompactSpace.tendsto_subseq t
    refine ⟨a, φ ∘ ψ, hφ.comp hψ, ?_, fun h ↦ (coe_ne_infty a h).elim⟩
    have he : s ∘ (φ ∘ ψ) = (↑) ∘ (t ∘ ψ) := funext fun k ↦ (ht (ψ k)).symm
    rw [he]
    exact (continuous_coe.tendsto a).comp hlim

end OmegaOnePlusOne

/-! ### The deleted ordinal square and its corkscrew -/

namespace SquareCorkscrew

/-- The square `[0, ω₁] × [0, ω₁]` with its corner `(ω₁, ω₁)` removed. -/
abbrev Plank : Type := ↥({(∞, ∞)}ᶜ : Set (OnePoint OmegaOne × OnePoint OmegaOne))

namespace Plank

/-- The point `(a, b)` for countable ordinals `a` and `b`. -/
def pt (a b : OmegaOne) : Plank := ⟨((a : OnePoint OmegaOne), (b : OnePoint OmegaOne)), by simp⟩

/-- The point `(a, ω₁)` of the top edge. -/
def top (a : OmegaOne) : Plank := ⟨((a : OnePoint OmegaOne), ∞), by simp⟩

/-- The point `(ω₁, b)` of the right edge. -/
def right (b : OmegaOne) : Plank := ⟨(∞, (b : OnePoint OmegaOne)), by simp⟩

/-- The column over a countable ordinal `a`. -/
def col (a : OmegaOne) (b : OnePoint OmegaOne) : Plank := ⟨((a : OnePoint OmegaOne), b), by simp⟩

/-- The row at a countable ordinal `b`. -/
def row (b : OmegaOne) (a : OnePoint OmegaOne) : Plank := ⟨(a, (b : OnePoint OmegaOne)), by simp⟩

/-- The map `(a, b) ↦ (a, b)` from `ω₁ × ω₁` to the deleted square is continuous. -/
theorem continuous_pt : Continuous fun p : OmegaOne × OmegaOne ↦ pt p.1 p.2 :=
  ((continuous_coe.comp continuous_fst).prodMk (continuous_coe.comp continuous_snd)).subtype_mk _

/-- The top edge is a continuous image of `ω₁`. -/
theorem continuous_top : Continuous top :=
  (continuous_coe.prodMk continuous_const).subtype_mk _

/-- The right edge is a continuous image of `ω₁`. -/
theorem continuous_right : Continuous right :=
  (continuous_const.prodMk continuous_coe).subtype_mk _

/-- Each column is continuous. -/
theorem continuous_col (a : OmegaOne) : Continuous (col a) :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Each row is continuous. -/
theorem continuous_row (b : OmegaOne) : Continuous (row b) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The deleted square is sequentially compact: a sequence has a subsequence converging in the
full square, and the limit is not the corner, since a sequence of countable ordinals cannot
converge to `ω₁`. -/
instance instSeqCompactSpace : SeqCompactSpace Plank := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨a₁, φ₁, hφ₁, h₁, h₁i⟩ := OmegaOnePlusOne.exists_tendsto_subseq fun n ↦ (x n).val.1
  obtain ⟨a₂, φ₂, hφ₂, h₂, h₂i⟩ :=
    OmegaOnePlusOne.exists_tendsto_subseq fun n ↦ (x (φ₁ n)).val.2
  have hne : (a₁, a₂) ≠ (∞, ∞) := by
    intro h
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
    exact (x (φ₁ (φ₂ 0))).property (Prod.ext (h₁i rfl _) (h₂i rfl _))
  refine ⟨⟨(a₁, a₂), hne⟩, mem_univ _, φ₁ ∘ φ₂, hφ₁.comp hφ₂, ?_⟩
  rw [tendsto_subtype_rng]
  exact (h₁.comp hφ₂.tendsto_atTop).prodMk_nhds h₂

/-- **The two edges carry the same eventual value.** A continuous map from the deleted square to
a metric space is eventually constant along the top edge and along the right edge, with the same
value. The proof follows a staircase of points alternately close to the top edge and close to the
right edge, converging to a diagonal point. -/
theorem exists_edge_values {M : Type*} [MetricSpace M] {f : Plank → M} (hf : Continuous f) :
    ∃ c α, (∀ a ≥ α, f (top a) = c) ∧ ∀ b ≥ α, f (right b) = c := by
  obtain ⟨α₁, h₁⟩ := TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq
    (hf.comp continuous_top)
  obtain ⟨α₂, h₂⟩ := TopologyByExample.OmegaOnePlusOne.exists_forall_ge_apply_eq
    (hf.comp continuous_right)
  choose βc hβc using fun a ↦
    OmegaOnePlusOne.exists_forall_ge_apply_eq_infty (hf.comp (continuous_col a))
  choose βr hβr using fun b ↦
    OmegaOnePlusOne.exists_forall_ge_apply_eq_infty (hf.comp (continuous_row b))
  let s : ℕ → OmegaOne := fun n ↦
    Nat.rec (max α₁ α₂) (fun _ x ↦ max x (max (βc x) (βr x))) n
  have hs (n : ℕ) : s (n + 1) = max (s n) (max (βc (s n)) (βr (s n))) := rfl
  have hmono : Monotone s := monotone_nat_of_le_succ fun n ↦ hs n ▸ le_max_left _ _
  have hbdd : BddAbove (range s) := OmegaOne.bddAbove_of_countable (countable_range s)
  have hlim : Tendsto s atTop (𝓝 (⨆ n, s n)) := tendsto_atTop_ciSup hmono hbdd
  have hlim' : Tendsto (fun n ↦ s (n + 1)) atTop (𝓝 (⨆ n, s n)) :=
    hlim.comp (tendsto_add_atTop_nat 1)
  have hge (n : ℕ) : max α₁ α₂ ≤ s n := hmono (Nat.zero_le n)
  have hT (n : ℕ) : f (pt (s n) (s (n + 1))) = f (top α₁) := by
    have hc : βc (s n) ≤ s (n + 1) := hs n ▸ (le_max_left _ _).trans (le_max_right _ _)
    rw [show pt (s n) (s (n + 1)) = col (s n) (s (n + 1)) from rfl]
    refine (hβc (s n) _ hc).trans ?_
    exact h₁ _ ((le_max_left _ _).trans (hge n))
  have hR (n : ℕ) : f (pt (s (n + 1)) (s n)) = f (right α₂) := by
    have hr : βr (s n) ≤ s (n + 1) := hs n ▸ (le_max_right _ _).trans (le_max_right _ _)
    rw [show pt (s (n + 1)) (s n) = row (s n) (s (n + 1)) from rfl]
    refine (hβr (s n) _ hr).trans ?_
    exact h₂ _ ((le_max_right _ _).trans (hge n))
  have hcT : Tendsto (fun n ↦ f (pt (s n) (s (n + 1)))) atTop
      (𝓝 (f (pt (⨆ n, s n) (⨆ n, s n)))) :=
    ((hf.comp continuous_pt).tendsto _).comp (hlim.prodMk_nhds hlim')
  have hcR : Tendsto (fun n ↦ f (pt (s (n + 1)) (s n))) atTop
      (𝓝 (f (pt (⨆ n, s n) (⨆ n, s n)))) :=
    ((hf.comp continuous_pt).tendsto _).comp (hlim'.prodMk_nhds hlim)
  simp only [hT, hR] at hcT hcR
  have heq : f (top α₁) = f (right α₂) :=
    (tendsto_nhds_unique tendsto_const_nhds hcT).trans
      (tendsto_nhds_unique tendsto_const_nhds hcR).symm
  refine ⟨f (top α₁), max α₁ α₂, fun a ha ↦ h₁ a ((le_max_left _ _).trans ha), fun b hb ↦ ?_⟩
  exact (h₂ b ((le_max_right _ _).trans hb)).trans heq.symm

end Plank

open Plank

/-- The top and right edges of the deleted square are closed and disjoint. -/
def gluing : TopologyByExample.DoubleJones.Data Plank where
  H := {y | y.val.2 = ∞}
  K := {y | y.val.1 = ∞}
  closedH := isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  closedK := isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  disjoint := disjoint_left.mpr fun y hH hK ↦ y.property (Prod.ext hK hH)

/-- The ordinal-square corkscrew: deleted squares `[0, ω₁]² \ {(ω₁, ω₁)}` indexed by the
integers, glued alternately along their top and right edges, with two ideal ends. -/
abbrev Corkscrew : Type := TopologyByExample.DoubleJones.Space gluing

private theorem eq_top (n : ℤ) (hn : n % 2 = 0) (a : OmegaOne) :
    gluing.chart n (top a) = gluing.chart (n + 1) (top a) := by
  simp only [TopologyByExample.DoubleJones.Data.chart, TopologyByExample.DoubleJones.Data.slot,
    gluing, mem_ofPred_eq, top, ↓reduceIte, TopologyByExample.DoubleJones.Space.point.injEq,
    and_true]
  omega

private theorem eq_right (n : ℤ) (hn : n % 2 ≠ 0) (b : OmegaOne) :
    gluing.chart n (right b) = gluing.chart (n + 1) (right b) := by
  simp only [TopologyByExample.DoubleJones.Data.chart, TopologyByExample.DoubleJones.Data.slot,
    gluing, mem_ofPred_eq, right, coe_ne_infty, ↓reduceIte,
    TopologyByExample.DoubleJones.Space.point.injEq, and_true]
  omega

/-- Every continuous map from the corkscrew to a metric space takes the same value at both
ends. -/
theorem ideal_values_eq {M : Type*} [MetricSpace M] {f : Corkscrew → M} (hf : Continuous f) :
    f .neg = f .pos := by
  let F (n : ℤ) := f ∘ gluing.chart n
  have hF (n : ℤ) : Continuous (F n) := hf.comp (gluing.continuous_chart n)
  choose c a hc using fun n ↦ exists_edge_values (hF n)
  have hstep (n : ℤ) : c n = c (n + 1) := by
    let b := max (a n) (a (n + 1))
    by_cases hn : n % 2 = 0
    · rw [← (hc n).1 b (le_max_left ..), ← (hc (n + 1)).1 b (le_max_right ..)]
      exact congrArg f (eq_top n hn b)
    · rw [← (hc n).2 b (le_max_left ..), ← (hc (n + 1)).2 b (le_max_right ..)]
      exact congrArg f (eq_right n hn b)
  have hconst (n : ℤ) : c n = c 0 := by
    induction n using Int.induction_on with
    | zero => rfl
    | succ n ih => exact (hstep _).symm.trans ih
    | pred n ih => exact (hstep _).trans (by simpa using ih)
  have he (n : ℤ) : f (gluing.chart n (top (a n))) = c 0 := ((hc n).1 _ le_rfl).trans (hconst n)
  have hneg := (hf.tendsto _).comp (gluing.tendsto_neg (fun n ↦ top (a n)))
  have hpos := (hf.tendsto _).comp (gluing.tendsto_pos (fun n ↦ top (a n)))
  simp only [Function.comp_def, he] at hneg hpos
  exact (tendsto_nhds_unique hneg tendsto_const_nhds).trans
    (tendsto_nhds_unique tendsto_const_nhds hpos)

/-- The ordinal-square corkscrew is not first countable, because the top point of column `⊥`
in chart `0` has uncountable character. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Corkscrew := by
  intro hfc
  let p : Corkscrew := gluing.chart 0 (top ⊥)
  have hcb : (𝓝 p).IsCountablyGenerated := hfc.nhds_generated_countable p
  obtain ⟨U, hU⟩ := Filter.exists_antitone_basis (𝓝 p)
  have hcol_cont : Continuous (gluing.chart 0 ∘ col ⊥) :=
    (gluing.continuous_chart 0).comp (Continuous.subtype_mk
      (continuous_const.prodMk continuous_id) _)
  have hmem (n : ℕ) : (gluing.chart 0 ∘ col ⊥) ⁻¹' U n ∈ 𝓝 (∞ : OnePoint OmegaOne) :=
    hcol_cont.continuousAt (x := ∞) (hU.mem n)
  choose β hβ using fun n ↦ TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty (hmem n)
  obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  let δ : OmegaOne := Order.succ γ
  have hne : gluing.chart 0 (pt ⊥ δ) ≠ p := by
    intro heq
    have hpt_val : (pt ⊥ δ).val.2 = (δ : OnePoint OmegaOne) := rfl
    have htop_val : (top ⊥).val.2 = ∞ := rfl
    simp only [p, TopologyByExample.DoubleJones.Data.chart, TopologyByExample.DoubleJones.Data.slot,
      gluing, mem_ofPred_eq, hpt_val, htop_val, coe_ne_infty, ↓reduceIte,
      TopologyByExample.DoubleJones.Space.point.injEq] at heq
    exact OnePoint.coe_ne_infty δ (congrArg (fun x : Plank ↦ x.val.2) heq.2)
  have hcompl : ({gluing.chart 0 (pt ⊥ δ)}ᶜ : Set Corkscrew) ∈ 𝓝 p :=
    isClosed_singleton.isOpen_compl.mem_nhds hne.symm
  obtain ⟨n, hn⟩ := hU.mem_iff.mp hcompl
  exact hn (hβ n δ (lt_of_le_of_lt (hγ ⟨n, rfl⟩) (Order.lt_succ γ))) rfl

/-- The corkscrew is regular. -/
theorem regularSpace : RegularSpace Corkscrew := inferInstance

/-- The corkscrew is `T₁`. -/
theorem t1Space : T1Space Corkscrew := inferInstance

/-- The corkscrew is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace Corkscrew := inferInstance

/-- The corkscrew is not completely regular: the upper end cannot be separated by a continuous
function from the closed set consisting of the lower end. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace Corkscrew := by
  intro h
  obtain ⟨f, hf, hf0, hf1⟩ := h.completely_regular .pos {.neg} isClosed_singleton
    (by simp)
  have := ideal_values_eq hf
  rw [hf0, hf1 rfl] at this
  exact one_ne_zero this

end SquareCorkscrew

end TopologyByExample.OpenProblems.Solutions.RegularNotCompletelyRegular

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.Swingle
section _Consolidated_004

/-!
# A metrizable widely connected space

In the bucket-handle continuum, start with a countable dense set. For each closed
connected planar separator missing this set, select a point on it in a distinct
composant. The resulting subspace meets every separator and is connected. It has
at most countably many points in each composant, so its nondegenerate connected
subsets are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Swingle

open MillerPlane MillerCH

/-- An assignment of distinct composants to the separators missing the seed. -/
def assignment : GoodSeparator ↪ indecomposable_carrier.Composants :=
  ((Cardinal.le_def _ _).mp (cardinal_goodSeparator.trans
    (continuum_le_composants indecomposable_carrier))).some

/-- Each separator meets its assigned composant. -/
theorem exists_point (B : GoodSeparator) :
    ∃ p : carrier, p.val ∈ B.val ∧
      Quotient.mk indecomposable_carrier.composantSetoid p = assignment B := by
  let q : carrier := (assignment B).out
  obtain ⟨p, hp, hq⟩ := B.property.2.2.1.inter_nonempty
    (MillerTheory.isPreconnected_composant q) (dense_composant q)
  exact ⟨p, hp, (Quotient.sound (s := indecomposable_carrier.composantSetoid) hq).symm.trans
    (Quotient.out_eq _)⟩

/-- The point where a separator meets its assigned composant. -/
def point (B : GoodSeparator) : carrier := (exists_point B).choose

/-- A countable dense seed together with one point from each chosen separator. -/
def underlyingSet : Set carrier := seed ∪ range point

/-- The widely connected subspace of the bucket-handle continuum. -/
abbrev Space := underlyingSet

private theorem countable_inter (q : carrier) : (underlyingSet ∩ composant q).Countable := by
  rw [underlyingSet, union_inter_distrib_right]
  refine (seed_countable.mono inter_subset_left).union ?_
  apply Set.Subsingleton.countable
  rintro _ ⟨⟨A, rfl⟩, hA⟩ _ ⟨⟨B, rfl⟩, hB⟩
  have heq := Quotient.sound (s := indecomposable_carrier.composantSetoid)
    (indecomposable_carrier.mem_composant_trans (mem_composant_symm hA) hB)
  exact congrArg point (assignment.injective
    ((exists_point A).choose_spec.2.symm.trans (heq.trans (exists_point B).choose_spec.2)))

private theorem preconnected : IsPreconnected underlyingSet := by
  apply isPreconnected_of_inter_closed_connected_separators isCompact_carrier
  intro B hBc hBp hBs
  by_cases hdis : Disjoint B seedPlane
  · let S : GoodSeparator := ⟨B, hBc, hBp, hBs, hdis⟩
    exact ⟨point S, Or.inr (mem_range_self S), (exists_point S).choose_spec.1⟩
  · rw [not_disjoint_iff] at hdis
    obtain ⟨_, hp, p, hseed, rfl⟩ := hdis
    exact ⟨p, Or.inl hseed, hp⟩

instance instWidelyConnected : WidelyConnectedSpace Space :=
  widelyConnectedSpace_of_countable_composant_intersections preconnected countable_inter

instance instNontrivial : Nontrivial Space := by
  apply Set.nontrivial_coe_sort.mpr
  apply Set.not_subsingleton_iff.mp
  intro hs
  have hd : Dense underlyingSet := seed_dense.mono subset_union_left
  have hc := subsingleton_closure.mpr hs
  rw [hd.closure_eq] at hc
  exact Set.nontrivial_univ.not_subsingleton hc

end TopologyByExample.Swingle

end
end

end _Consolidated_004
