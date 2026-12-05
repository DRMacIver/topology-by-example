/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BingExampleH
public import TopologyByExample.Spaces.MillerAttachmentSpaces
public import TopologyByExample.Spaces.TodorcevicStrongS
public import TopologyByExample.Theorems.CompleteArcSpace
public import TopologyByExample.Theorems.CompleteBernsteinSpace
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.Paracompactness

/-!
# Perfectly normal non-paracompact spaces for the 30-property study

This module proves four general `PerfectlyNormalSpace` transfer theorems and instantiates four
perfectly normal, non-paracompact spaces for Cluster 3C of the 30-property extension:

* `TopologyByExample.CompleteArcSpace.perfectlyNormalSpace_of_gDeltaDiagonal`: `CompleteArcSpace X`
  is perfectly normal whenever `X` is perfectly normal and has a `G_δ`-diagonal sequence of open
  neighbourhoods.
* `TopologyByExample.CompleteBernsteinSpace.perfectlyNormalSpace_of_gDeltaDiagonal`: the analogous
  result for `CompleteBernsteinSpace X`.
* `TopologyByExample.KnasterDowkerBouquet.perfectlyNormalSpace`: `KnasterDowkerBouquet D` is
  perfectly normal whenever `D` is perfectly normal.
* `TopologyByExample.S2MillerRefinements.MillerAttach.perfectlyNormalSpace`: `MillerAttach hCH D`
  is perfectly normal whenever `D` is separable and perfectly normal.

Concrete spaces:

* `TopologyByExample.BingHArcSpace`: `CompleteArcSpace BingExampleH.Space` (ZFC; T₆, ¬paracompact,
  connected, path-connected, arc-connected, locally connected, locally path-connected, locally
  arc-connected).
* `TopologyByExample.BingHBernsteinSpace`: `CompleteBernsteinSpace BingExampleH.Space` (ZFC; T₆,
  ¬paracompact, connected, locally connected, totally path-disconnected).
* `TopologyByExample.KnasterBingHBouquet`: `KnasterDowkerBouquet BingExampleH.Space` (ZFC; T₆,
  ¬paracompact, dispersion point, biconnected, totally path-disconnected).
* `TopologyByExample.S2MillerRefinements.MillerTodorcevicStrongS`: Miller attachment of
  Todorčević's strong S-space under CH (T₆, ¬paracompact, biconnected, dispersion-free, totally
  path-disconnected).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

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
theorem arcConnectedSpace : ArcConnectedSpace BingHArcSpace := inferInstance

/-- `BingHArcSpace` is locally arc connected. -/
theorem locallyArcConnectedSpace : LocallyArcConnectedSpace BingHArcSpace := inferInstance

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
