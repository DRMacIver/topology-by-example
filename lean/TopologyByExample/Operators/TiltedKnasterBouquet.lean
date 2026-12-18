/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.KnasterDowkerBouquet
public import TopologyByExample.Theorems.LeafBundle031
public import TopologyByExample.Theorems.SparseTwin004
public import TopologyByExample.Theorems.SparseTwin005
public import TopologyByExample.Theorems.SparseTwin006
public import TopologyByExample.Theorems.SparseTwin007
public import TopologyByExample.Theorems.SparseTwin008
public import TopologyByExample.Theorems.SparseTwin009
public import TopologyByExample.Theorems.SparseTwin010
public import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin053
public import TopologyByExample.Theorems.SparseTwin059
public import TopologyByExample.Theorems.TinyBundle011
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.BouquetTransfers
public import TopologyByExample.Theorems.BouquetSequences
public import TopologyByExample.Theorems.BooleanIncidenceFactor
public import TopologyByExample.Theorems.BouquetClassical
public import TopologyByExample.Theorems.LeafBundle013
public import TopologyByExample.Theorems.LeafBundle014
public import TopologyByExample.Theorems.LeafBundle016
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.MengerNotHurewicz
public import TopologyByExample.Theorems.SequentialInverseLimit
public import TopologyByExample.Theorems.SparseTwin023
public import TopologyByExample.Theorems.SparseTwin048
public import TopologyByExample.Spaces.CompactCantorBiconnected
public import TopologyByExample.Spaces.IrregularLatticeBernsteinSpace
public import TopologyByExample.Spaces.KnasterKuratowskiSheets
public import TopologyByExample.Spaces.KnasterNonUrysohnBouquet
public import TopologyByExample.Spaces.OpenNatBernsteinIndiscrete
public import TopologyByExample.Spaces.OpenNatCantorIndiscrete
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.PositiveDispersionCantor
import TopologyByExample.Theorems.BiconnectedBridge
import TopologyByExample.Theorems.BiconnectedBridgeParacompact
import TopologyByExample.Theorems.BiconnectedBridgeTreeBasic
import TopologyByExample.Theorems.MillerPlaneContinuum
import TopologyByExample.Theorems.SparseTwin025

/-!
# Rationally tilted Knaster–Kuratowski bouquets

Given a topological space `D`, `TiltedKnasterBouquet D` is the subspace of
`KnasterDowkerBouquet D × ℝ` consisting of all pairs `(x, q * height x)` with
`q ∈ ℚ ∩ [0, 1]`, where `height` vanishes at `apex` and every `base d`, and
equals `min (dist z kApex) (dist z kBase)` at `petal d z`.

Because `0 ≤ q ≤ 1`, the projection `proj : TiltedKnasterBouquet D → KnasterDowkerBouquet D`
induces the exact neighbourhood bases at `(apex, 0)` and `(base d, 0)`. Consequently
`TiltedKnasterBouquet D` inherits `T2Space`, `RegularSpace`, `FirstCountableTopology`,
`ParacompactSpace`, `CompletelyNormalSpace`, and `HasDispersionPoint` (for totally
disconnected `D`), while the rational sheets decompose it into countably many closed
nowhere dense sets, making it meagre whenever `D` is nonempty.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.KnasterDowkerBouquet

namespace TopologyByExample

universe u

namespace TiltedKnasterBouquet

/-- Height function vanishing at `apex` and every `base d`, positive on every open petal. -/
def height {D : Type u} : KnasterDowkerBouquet D → ℝ
  | .apex => 0
  | .base _ => 0
  | .petal _ z => min (dist z.val kApex) (dist z.val kBase)

/-- `height` is nonnegative everywhere. -/
theorem height_nonneg {D : Type u} (x : KnasterDowkerBouquet D) : 0 ≤ height x := by
  cases x with
  | apex => exact le_rfl
  | base _ => exact le_rfl
  | petal _ z => exact le_min dist_nonneg dist_nonneg

/-- `height` is strictly positive on every open petal point. -/
theorem height_petal_pos {D : Type u} (d : D) (z : KInner) : 0 < height (petal d z) :=
  lt_min (dist_kApex_pos z) (dist_kBase_pos z)

/-- `height` is continuous on `KnasterDowkerBouquet D`. -/
theorem continuous_height {D : Type u} [TopologicalSpace D] :
    Continuous (height (D := D)) := by
  rw [continuous_iff_continuousAt]
  intro x
  rw [Metric.continuousAt_iff']
  intro ε hε
  cases x with
  | apex =>
    refine Filter.mem_of_superset
      ((isOpen_apexBall hε).mem_nhds (by trivial : (apex : KnasterDowkerBouquet D) ∈ apexBall ε)) ?_
    intro y hy
    cases y with
    | apex => simpa [height] using hε
    | base _ => exact False.elim hy
    | petal _ z =>
      change dist (height (petal _ z)) 0 < ε
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (height_nonneg _)]
      exact lt_of_le_of_lt (min_le_left _ _) hy
  | base d =>
    refine Filter.mem_of_superset
      ((isOpen_baseNbhd isOpen_univ hε).mem_nhds (mem_univ d : base d ∈ baseNbhd univ ε)) ?_
    intro y hy
    cases y with
    | apex => exact False.elim hy
    | base _ => simpa [height] using hε
    | petal _ z =>
      change dist (height (petal _ z)) 0 < ε
      rw [Real.dist_eq, sub_zero, abs_of_nonneg (height_nonneg _)]
      exact lt_of_le_of_lt (min_le_right _ _) hy.2
  | petal d z =>
    have hcont_inner : Continuous (fun w : KInner ↦ min (dist w.val kApex) (dist w.val kBase)) :=
      (continuous_subtypeVal.dist continuous_const).min
        (continuous_subtypeVal.dist continuous_const)
    have hopen : IsOpen ((fun w : KInner ↦ min (dist w.val kApex) (dist w.val kBase)) ⁻¹'
        Metric.ball (height (petal d z)) ε) := Metric.isOpen_ball.preimage hcont_inner
    have hmem : z ∈ (fun w : KInner ↦ min (dist w.val kApex) (dist w.val kBase)) ⁻¹'
        Metric.ball (height (petal d z)) ε := by simp [height, hε]
    refine Filter.mem_of_superset
      (((isOpenEmbedding_petal d).isOpenMap _ hopen).mem_nhds (mem_image_of_mem _ hmem)) ?_
    rintro _ ⟨w, hw, rfl⟩
    exact hw

/-- Carrier of the rationally tilted bouquet inside `KnasterDowkerBouquet D × ℝ`. -/
def carrier (D : Type u) : Set (KnasterDowkerBouquet D × ℝ) :=
  {p | ∃ q : ℚ, 0 ≤ q ∧ q ≤ 1 ∧ p.2 = (q : ℝ) * height p.1}

end TiltedKnasterBouquet

/-- The rationally tilted Knaster–Kuratowski bouquet over `D`. -/
abbrev TiltedKnasterBouquet (D : Type u) : Type u := TiltedKnasterBouquet.carrier D

namespace TiltedKnasterBouquet

variable {D : Type u}

/-- The distinguished global apex `(apex, 0)`. -/
def tApex : TiltedKnasterBouquet D :=
  ⟨(.apex, 0), ⟨0, le_rfl, zero_le_one, by simp [height]⟩⟩

/-- The embedded basepoint `(base d, 0)`. -/
def tBase (d : D) : TiltedKnasterBouquet D :=
  ⟨(.base d, 0), ⟨0, le_rfl, zero_le_one, by simp [height]⟩⟩

/-- A point on the `q`-th rational sheet over `petal d z`. -/
def tPetal (d : D) (z : KInner) (q : ℚ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) : TiltedKnasterBouquet D :=
  ⟨(.petal d z, (q : ℝ) * height (petal d z)), ⟨q, hq0, hq1, rfl⟩⟩

/-- The projection to the untitled bouquet `KnasterDowkerBouquet D`. -/
def proj (x : TiltedKnasterBouquet D) : KnasterDowkerBouquet D := x.val.1

/-- The `q`-th rational sheet embedding `KnasterDowkerBouquet D → TiltedKnasterBouquet D`. -/
def sheetMap (q : ℚ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) (x : KnasterDowkerBouquet D) :
    TiltedKnasterBouquet D :=
  ⟨(x, (q : ℝ) * height x), ⟨q, hq0, hq1, rfl⟩⟩

/-- The closed spine `{tApex} ∪ range tBase`. -/
def spine (D : Type u) : Set (TiltedKnasterBouquet D) :=
  {x | proj x = .apex ∨ ∃ d : D, proj x = .base d}

/-- The open petal over `d : D`. -/
def openPetal (d : D) : Set (TiltedKnasterBouquet D) :=
  proj ⁻¹' (petal d '' Set.univ)

instance instNonempty : Nonempty (TiltedKnasterBouquet D) := ⟨tApex⟩

instance instNontrivial [Nonempty D] : Nontrivial (TiltedKnasterBouquet D) :=
  ⟨⟨tApex, tBase (Classical.arbitrary D), fun h ↦ by
    have := congrArg (fun x : TiltedKnasterBouquet D ↦ x.val.1) h
    cases this⟩⟩

theorem tBase_injective : Function.Injective (tBase (D := D)) := fun _ _ h ↦
  base_injective (congrArg (fun x : TiltedKnasterBouquet D ↦ x.val.1) h)

theorem sheetMap_injective (q : ℚ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    Function.Injective (sheetMap (D := D) q hq0 hq1) := fun _ _ h ↦
  congrArg (fun x : TiltedKnasterBouquet D ↦ x.val.1) h

theorem snd_bounds (x : TiltedKnasterBouquet D) : 0 ≤ x.val.2 ∧ x.val.2 ≤ height x.val.1 := by
  obtain ⟨q, hq0, hq1, hq⟩ := x.property
  have h0 : (0 : ℝ) ≤ (q : ℝ) := by exact_mod_cast hq0
  have h1 : (q : ℝ) ≤ 1 := by exact_mod_cast hq1
  rw [hq]
  exact ⟨mul_nonneg h0 (height_nonneg _),
    (mul_le_mul_of_nonneg_right h1 (height_nonneg _)).trans_eq (one_mul _)⟩

theorem snd_eq_zero_of_height_eq_zero {x : TiltedKnasterBouquet D} (h : height x.val.1 = 0) :
    x.val.2 = 0 := by
  obtain ⟨h0, h1⟩ := snd_bounds x
  linarith

theorem eq_tApex_of_proj_eq_apex {x : TiltedKnasterBouquet D} (h : proj x = .apex) :
    x = tApex := by
  apply Subtype.ext
  apply Prod.ext h
  exact snd_eq_zero_of_height_eq_zero (by simp [proj] at h; simp [h, height])

theorem eq_tBase_of_proj_eq_base {x : TiltedKnasterBouquet D} {d : D} (h : proj x = .base d) :
    x = tBase d := by
  apply Subtype.ext
  apply Prod.ext h
  exact snd_eq_zero_of_height_eq_zero (by simp [proj] at h; simp [h, height])

theorem eq_of_proj_eq_of_mem_spine {x y : TiltedKnasterBouquet D}
    (hx : x ∈ spine D) (h : proj x = proj y) : x = y := by
  rcases hx with h1 | ⟨d, h1⟩
  · exact (eq_tApex_of_proj_eq_apex h1).trans (eq_tApex_of_proj_eq_apex (h.symm.trans h1)).symm
  · exact (eq_tBase_of_proj_eq_base h1).trans (eq_tBase_of_proj_eq_base (h.symm.trans h1)).symm

theorem openPetal_disjoint {d₁ d₂ : D} (h : d₁ ≠ d₂) :
    Disjoint (openPetal d₁) (openPetal d₂) := by
  rw [Set.disjoint_left]
  rintro x ⟨z₁, -, h1⟩ ⟨z₂, -, h2⟩
  exact h (petal.inj (h1.trans h2.symm)).1

theorem openPetal_nonempty (d : D) : (openPetal d).Nonempty :=
  ⟨tPetal d witnessInner 0 le_rfl zero_le_one, witnessInner, mem_univ _, rfl⟩

/-- Exact cardinality formula `#(TiltedKnasterBouquet D) = max #D 𝔠` for nonempty `D`. -/
theorem card [Nonempty D] : #(TiltedKnasterBouquet D) = max #D (𝔠 : Cardinal.{u}) := by
  apply le_antisymm
  · have hbd : #(KnasterDowkerBouquet D) = max #D (𝔠 : Cardinal.{u}) :=
      KnasterDowkerBouquet.card
    let Q := {q : ℚ // 0 ≤ q ∧ q ≤ 1}
    have hQ : #Q ≤ ℵ₀ := mk_le_aleph0_iff.mpr inferInstance
    have hprop (x : TiltedKnasterBouquet D) :
        ∃ q : ℚ, 0 ≤ q ∧ q ≤ 1 ∧ x.val.2 = (q : ℝ) * height x.val.1 := x.property
    choose qfun hq0 hq1 hqeq using hprop
    let enc (x : TiltedKnasterBouquet D) : KnasterDowkerBouquet D × Q :=
      (x.val.1, ⟨qfun x, hq0 x, hq1 x⟩)
    have hinj : Function.Injective enc := fun x y h ↦ by
      have h1 : x.val.1 = y.val.1 := congrArg (fun p : KnasterDowkerBouquet D × Q ↦ p.1) h
      have hq : qfun x = qfun y := congrArg (fun p : KnasterDowkerBouquet D × Q ↦ p.2.val) h
      exact Subtype.ext (Prod.ext h1 (by rw [hqeq x, hqeq y, h1, hq]))
    have hmul : #(KnasterDowkerBouquet D × Q) =
        #(KnasterDowkerBouquet D) * Cardinal.lift.{u} #Q := by
      rw [mk_prod]; simp
    have hQlift : Cardinal.lift.{u} #Q ≤ (ℵ₀ : Cardinal.{u}) := by
      simpa only [Cardinal.lift_aleph0] using Cardinal.lift_le.{u}.mpr hQ
    calc #(TiltedKnasterBouquet D) ≤ #(KnasterDowkerBouquet D × Q) := mk_le_of_injective hinj
      _ = max #D 𝔠 * Cardinal.lift.{u} #Q := by rw [hmul, hbd]
      _ ≤ max #D 𝔠 * ℵ₀ := by gcongr
      _ ≤ max #D 𝔠 := mul_le_of_le (aleph0_le_continuum.trans (le_max_right _ _))
        le_rfl (aleph0_le_continuum.trans (le_max_right _ _))
  · rw [← KnasterDowkerBouquet.card (D := D)]
    exact mk_le_of_injective (sheetMap_injective 0 le_rfl zero_le_one)

variable [TopologicalSpace D]

theorem continuous_proj : Continuous (proj (D := D)) :=
  continuous_fst.comp continuous_subtypeVal

theorem continuous_sheetMap (q : ℚ) (hq0 : 0 ≤ q) (hq1 : q ≤ 1) :
    Continuous (sheetMap (D := D) q hq0 hq1) :=
  (continuous_id.prodMk (continuous_const.mul continuous_height)).subtype_mk _

theorem isOpen_openPetal (d : D) : IsOpen (openPetal d) :=
  ((isOpenEmbedding_petal d).isOpenMap _ isOpen_univ).preimage continuous_proj

/-- At `tApex`, every neighbourhood contains the preimage of some `apexBall r`. -/
theorem exists_apexBall_subset_of_mem_nhds {U : Set (TiltedKnasterBouquet D)}
    (hU : U ∈ 𝓝 (tApex : TiltedKnasterBouquet D)) :
    ∃ r : ℝ, 0 < r ∧ proj ⁻¹' apexBall r ⊆ U := by
  rw [nhds_subtype_eq_comap] at hU
  obtain ⟨W, hW, hWU⟩ := mem_comap.mp hU
  rw [nhds_prod_eq] at hW
  obtain ⟨W₁, hW₁, W₂, hW₂, hW12⟩ := Filter.mem_prod_iff.mp hW
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hW₂
  obtain ⟨V₁, hV₁W, hV₁o, hV₁a⟩ := mem_nhds_iff.mp hW₁
  obtain ⟨r₁, hr₁, hr₁sub⟩ := hV₁o.1 hV₁a
  let r := min r₁ ε
  have hr : 0 < r := lt_min hr₁ hε
  refine ⟨r, hr, fun x hx ↦ hWU (hW12 ⟨?_, ?_⟩)⟩
  · apply hV₁W
    cases hx1 : x.val.1 with
    | apex => exact hV₁a
    | base _ => simp [proj, apexBall, hx1] at hx
    | petal d z =>
      simp only [proj, apexBall, mem_preimage, mem_ofPred_eq, hx1] at hx
      exact hr₁sub d z (lt_of_lt_of_le hx (min_le_left _ _))
  · apply hball
    rw [Metric.mem_ball, Real.dist_eq, show (tApex (D := D)).val.2 = 0 from rfl,
      sub_zero, abs_of_nonneg (snd_bounds x).1]
    have hle : height x.val.1 < r := by
      cases hx1 : x.val.1 with
      | apex => simpa [height] using hr
      | base _ => simp [proj, apexBall, hx1] at hx
      | petal d z =>
        simp only [proj, apexBall, mem_preimage, mem_ofPred_eq, hx1] at hx
        exact lt_of_le_of_lt (min_le_left _ _) hx
    exact lt_of_le_of_lt (snd_bounds x).2 (lt_of_lt_of_le hle (min_le_right _ _))

/-- At `tBase d`, every neighbourhood contains the preimage of some `baseNbhd V r`. -/
theorem exists_baseNbhd_subset_of_mem_nhds {d : D} {U : Set (TiltedKnasterBouquet D)}
    (hU : U ∈ 𝓝 (tBase d)) :
    ∃ (V : Set D) (r : ℝ), IsOpen V ∧ d ∈ V ∧ 0 < r ∧ proj ⁻¹' baseNbhd V r ⊆ U := by
  rw [nhds_subtype_eq_comap] at hU
  obtain ⟨W, hW, hWU⟩ := mem_comap.mp hU
  rw [nhds_prod_eq] at hW
  obtain ⟨W₁, hW₁, W₂, hW₂, hW12⟩ := Filter.mem_prod_iff.mp hW
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hW₂
  obtain ⟨V₁, hV₁W, hV₁o, hV₁d⟩ := mem_nhds_iff.mp hW₁
  obtain ⟨V, hVo, hdV, r₁, hr₁, hbase, hpet⟩ := hV₁o.2.1 d hV₁d
  let r := min r₁ ε
  have hr : 0 < r := lt_min hr₁ hε
  refine ⟨V, r, hVo, hdV, hr, fun x hx ↦ hWU (hW12 ⟨?_, ?_⟩)⟩
  · apply hV₁W
    cases hx1 : x.val.1 with
    | apex => simp [proj, baseNbhd, hx1] at hx
    | base e =>
      simp only [proj, baseNbhd, mem_preimage, mem_ofPred_eq, hx1] at hx
      exact hbase e hx
    | petal e z =>
      simp only [proj, baseNbhd, mem_preimage, mem_ofPred_eq, hx1] at hx
      exact hpet e hx.1 z (lt_of_lt_of_le hx.2 (min_le_left _ _))
  · apply hball
    rw [Metric.mem_ball, Real.dist_eq, show (tBase d).val.2 = 0 from rfl,
      sub_zero, abs_of_nonneg (snd_bounds x).1]
    have hle : height x.val.1 < r := by
      cases hx1 : x.val.1 with
      | apex => simp [proj, baseNbhd, hx1] at hx
      | base _ => simpa [height] using hr
      | petal e z =>
        simp only [proj, baseNbhd, mem_preimage, mem_ofPred_eq, hx1] at hx
        exact lt_of_le_of_lt (min_le_right _ _) hx.2
    exact lt_of_le_of_lt (snd_bounds x).2 (lt_of_lt_of_le hle (min_le_right _ _))

/-- At any spine point, every neighbourhood contains `proj ⁻¹' W` for an open `W` in the bouquet. -/
theorem exists_proj_preimage_of_mem_spine {x : TiltedKnasterBouquet D} (hx : x ∈ spine D)
    {U : Set (TiltedKnasterBouquet D)} (hU : U ∈ 𝓝 x) :
    ∃ W : Set (KnasterDowkerBouquet D), IsOpen W ∧ proj x ∈ W ∧ proj ⁻¹' W ⊆ U := by
  rcases hx with h | ⟨d, h⟩
  · have hx' : x = tApex := eq_tApex_of_proj_eq_apex h
    subst hx'
    obtain ⟨r, hr, hsub⟩ := exists_apexBall_subset_of_mem_nhds hU
    exact ⟨apexBall r, isOpen_apexBall hr, trivial, hsub⟩
  · have hx' : x = tBase d := eq_tBase_of_proj_eq_base h
    subst hx'
    obtain ⟨V, r, hVo, hdV, hr, hsub⟩ := exists_baseNbhd_subset_of_mem_nhds hU
    exact ⟨baseNbhd V r, isOpen_baseNbhd hVo hr, hdV, hsub⟩

theorem isClosedEmbedding_tBase : IsClosedEmbedding (tBase (D := D)) := by
  have hcont : Continuous (tBase (D := D)) :=
    (continuous_base.prodMk continuous_const).subtype_mk _
  refine ⟨⟨?_, tBase_injective⟩, ?_⟩
  · rw [isInducing_iff_nhds]
    intro d
    apply le_antisymm
    · exact hcont.tendsto d |>.le_comap
    · intro U hU
      rw [Filter.mem_comap]
      obtain ⟨V, hVU, hVo, hdV⟩ := mem_nhds_iff.mp hU
      refine ⟨proj ⁻¹' baseNbhd V 1, (isOpen_baseNbhd hVo zero_lt_one).preimage continuous_proj
        |>.mem_nhds hdV, fun e he ↦ hVU he⟩
  · have heq : range (tBase (D := D)) = proj ⁻¹' range (base (D := D)) := by
      ext x
      constructor
      · rintro ⟨d, rfl⟩; exact ⟨d, rfl⟩
      · rintro ⟨d, hd⟩; exact ⟨d, (eq_tBase_of_proj_eq_base hd.symm).symm⟩
    rw [heq]
    exact isClosedEmbedding_base.isClosed_range.preimage continuous_proj

private theorem isClosed_singleton_apex :
    IsClosed ({.apex} : Set (KnasterDowkerBouquet D)) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun h ↦ (h rfl).elim, fun d _ ↦ ⟨univ, isOpen_univ, mem_univ d, d0, d0_pos,
    fun e _ h ↦ by simp at h, fun e _ z _ h ↦ by simp at h⟩, fun d ↦ ?_⟩
  convert isOpen_univ
  ext z; simp

theorem isClosed_spine : IsClosed (spine D) := by
  have heq : spine D = proj ⁻¹' ({.apex} ∪ range (base (D := D))) := by
    ext x; simp [spine, proj, eq_comm]
  rw [heq]
  exact (isClosed_singleton_apex.union isClosedEmbedding_base.isClosed_range).preimage
    continuous_proj

/-- `TiltedKnasterBouquet D` is connected as a union of rational sheets meeting at `tApex`. -/
instance instConnectedSpace : ConnectedSpace (TiltedKnasterBouquet D) := by
  let Q := {q : ℚ // 0 ≤ q ∧ q ≤ 1}
  have hcov : (Set.univ : Set (TiltedKnasterBouquet D)) =
      ⋃ q : Q, range (sheetMap q.val q.property.1 q.property.2) := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    obtain ⟨q, hq0, hq1, hq⟩ := x.property
    refine mem_iUnion.mpr ⟨⟨q, hq0, hq1⟩, x.val.1, Subtype.ext (Prod.ext rfl hq.symm)⟩
  have hpre : IsPreconnected (Set.univ : Set (TiltedKnasterBouquet D)) := by
    rw [hcov]
    refine isPreconnected_iUnion (s := fun q : Q ↦ range (sheetMap q.val q.property.1 q.property.2))
      ⟨tApex, mem_iInter.mpr fun q ↦
        ⟨.apex, Subtype.ext (by simp [sheetMap, tApex, height])⟩⟩ fun q ↦ ?_
    exact isPreconnected_range (continuous_sheetMap q.val q.property.1 q.property.2)
  exact { isPreconnected_univ := hpre, toNonempty := inferInstance }

/-- When `D` is totally disconnected, `tApex` is a dispersion point. -/
instance hasDispersionPoint [TotallyDisconnectedSpace D] :
    HasDispersionPoint (TiltedKnasterBouquet D) where
  toPreconnectedSpace := inferInstance
  exists_point := by
    refine ⟨tApex, fun T hT hTc ↦ ?_⟩
    have hne : ∀ x ∈ T, proj x ≠ .apex := fun x hx h ↦ hT hx (eq_tApex_of_proj_eq_apex h)
    have hproj_sub : (proj '' T).Subsingleton := by
      have hsub : proj '' T ⊆ ({.apex} : Set (KnasterDowkerBouquet D))ᶜ := by
        rintro _ ⟨x, hx, rfl⟩; exact hne x hx
      exact isTotallyDisconnected_compl_apex _ hsub (hTc.image _ continuous_proj.continuousOn)
    intro x hx y hy
    have hpeq : proj x = proj y := hproj_sub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    cases hx1 : proj x with
    | apex => exact absurd hx1 (hne x hx)
    | base d =>
      exact (eq_tBase_of_proj_eq_base hx1).trans
        (eq_tBase_of_proj_eq_base (hpeq.symm.trans hx1)).symm
    | petal d z =>
      have hpos : 0 < height (.petal d z) := height_petal_pos d z
      let slope (u : TiltedKnasterBouquet D) : ℝ := u.val.2 / height (.petal d z)
      have hscont : Continuous slope :=
        (continuous_snd.comp continuous_subtypeVal).div_const _
      have hsQ : slope '' T ⊆ range ((↑) : ℚ → ℝ) := by
        rintro _ ⟨u, hu, rfl⟩
        have hup : proj u = .petal d z := (hproj_sub ⟨u, hu, rfl⟩ ⟨x, hx, rfl⟩).trans hx1
        obtain ⟨q, -, -, hq⟩ := u.property
        refine ⟨q, ?_⟩
        change (q : ℝ) = u.val.2 / height (.petal d z)
        rw [hq, show u.val.1 = .petal d z from hup, mul_div_cancel_right₀ _ hpos.ne']
      have hss := KnasterKuratowskiSheets.subsingleton_of_subset_range_rat
        (hTc.image slope hscont.continuousOn) hsQ
      have heq2 : x.val.2 / height (.petal d z) = y.val.2 / height (.petal d z) :=
        hss ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
      have hsnd : x.val.2 = y.val.2 := by
        have := congrArg (· * height (.petal d z)) heq2
        simpa [div_mul_cancel₀ _ hpos.ne'] using this
      exact Subtype.ext (Prod.ext hpeq hsnd)

/-- There exist points of `KInner` arbitrarily close to `kApex`. -/
private theorem exists_kInner_near_kApex {r : ℝ} (hr : 0 < r) :
    ∃ z : KInner, dist z.val kApex < r := by
  let r' := min r d0
  have hr' : 0 < r' := lt_min hr d0_pos
  obtain ⟨q, -, hq⟩ := KnasterKuratowski.exists_toFan_near_apex KnasterKuratowski.baseParam hr'
  have hne_apex : KnasterKuratowski.toFan q ≠ kApex := by
    have h : KnasterKuratowski.toFan q ∈ range KnasterKuratowski.toFan := ⟨q, rfl⟩
    rw [KnasterKuratowski.range_toFan] at h
    exact h
  have hne_base : KnasterKuratowski.toFan q ≠ kBase := fun h ↦ by
    have hlt : dist kBase kApex < d0 := h ▸ lt_of_lt_of_le hq (min_le_right _ _)
    exact hlt.ne rfl
  exact ⟨⟨KnasterKuratowski.toFan q, hne_apex, hne_base⟩, lt_of_lt_of_le hq (min_le_left _ _)⟩

/-- There exist points of `KInner` arbitrarily close to `kBase`. -/
private theorem exists_kInner_near_kBase {r : ℝ} (hr : 0 < r) :
    ∃ z : KInner, dist z.val kBase < r := by
  let r' := min r d0
  have hr' : 0 < r' := lt_min hr d0_pos
  have hnot_open : ¬IsOpen ({kBase} : Set K) := fun ho ↦ by
    have hpre : KnasterKuratowski.toFan ⁻¹' ({kBase} : Set K) = {KnasterKuratowski.baseParam} := by
      ext q
      simp [kBase, KnasterKuratowski.isEmbedding_toFan.injective.eq_iff]
    exact KnasterKuratowski.not_isOpen_singleton_params KnasterKuratowski.baseParam
      (hpre ▸ ho.preimage KnasterKuratowski.continuous_toFan)
  have hex : ∃ w : K, w ∈ Metric.ball kBase r' ∧ w ≠ kBase := by
    by_contra hall
    push Not at hall
    apply hnot_open
    rw [Metric.isOpen_iff]
    rintro _ rfl
    exact ⟨r', hr', fun w hw ↦ hall w hw⟩
  obtain ⟨w, hwball, hwne⟩ := hex
  have hne_apex : w ≠ kApex := fun h ↦ by
    have hlt : dist kApex kBase < d0 :=
      h ▸ lt_of_lt_of_le (Metric.mem_ball.mp hwball) (min_le_right _ _)
    rw [dist_comm] at hlt
    exact hlt.ne rfl
  exact ⟨⟨w, hne_apex, hwne⟩, lt_of_lt_of_le (Metric.mem_ball.mp hwball) (min_le_left _ _)⟩

/-- Every rational sheet has empty interior and is closed, so `TiltedKnasterBouquet D` is meagre
whenever `D` is nonempty. -/
theorem isMeagre [Nonempty D] : IsMeagre (Set.univ : Set (TiltedKnasterBouquet D)) := by
  let Q := {q : ℚ // 0 ≤ q ∧ q ≤ 1}
  let F (q : Q) : Set (TiltedKnasterBouquet D) := {x | x.val.2 = (q.val : ℝ) * height x.val.1}
  have hcov : (Set.univ : Set (TiltedKnasterBouquet D)) = ⋃ q : Q, F q := by
    refine (eq_univ_of_forall fun x ↦ ?_).symm
    obtain ⟨q, hq0, hq1, hq⟩ := x.property
    exact mem_iUnion.mpr ⟨⟨q, hq0, hq1⟩, hq⟩
  rw [hcov]
  refine isMeagre_iUnion fun q ↦ IsNowhereDense.isMeagre ?_
  have hcl : IsClosed (F q) :=
    isClosed_eq (continuous_snd.comp continuous_subtypeVal)
      (continuous_const.mul (continuous_height.comp continuous_proj))
  rw [IsNowhereDense, hcl.closure_eq]
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  have hnhds : F q ∈ 𝓝 x := mem_interior_iff_mem_nhds.mp hx
  let q' : ℚ := if q.val = 0 then 1 else 0
  have hq'0 : 0 ≤ q' := by dsimp [q']; split_ifs <;> norm_num
  have hq'1 : q' ≤ 1 := by dsimp [q']; split_ifs <;> norm_num
  have hq'ne : q' ≠ q.val := by
    dsimp [q']; split_ifs with h
    · rw [h]; norm_num
    · exact Ne.symm h
  cases hx1 : proj x with
  | apex =>
    have hx' := eq_tApex_of_proj_eq_apex hx1
    subst hx'
    obtain ⟨r, hr, hsub⟩ := exists_apexBall_subset_of_mem_nhds hnhds
    obtain ⟨z, hz⟩ := exists_kInner_near_kApex hr
    let d₀ : D := Classical.arbitrary D
    have hmem : tPetal d₀ z q' hq'0 hq'1 ∈ F q := hsub hz
    change (q' : ℝ) * height (petal d₀ z) = (q.val : ℝ) * height (petal d₀ z) at hmem
    exact hq'ne (Rat.cast_injective (mul_right_cancel₀ (height_petal_pos d₀ z).ne' hmem))
  | base d =>
    have hx' := eq_tBase_of_proj_eq_base hx1
    subst hx'
    obtain ⟨V, r, -, hdV, hr, hsub⟩ := exists_baseNbhd_subset_of_mem_nhds hnhds
    obtain ⟨z, hz⟩ := exists_kInner_near_kBase hr
    have hmem : tPetal d z q' hq'0 hq'1 ∈ F q := hsub ⟨hdV, hz⟩
    change (q' : ℝ) * height (petal d z) = (q.val : ℝ) * height (petal d z) at hmem
    exact hq'ne (Rat.cast_injective (mul_right_cancel₀ (height_petal_pos d z).ne' hmem))
  | petal d z =>
    rw [nhds_subtype_eq_comap] at hnhds
    obtain ⟨W, hW, hWF⟩ := mem_comap.mp hnhds
    rw [nhds_prod_eq] at hW
    obtain ⟨W₁, hW₁, W₂, hW₂, hW12⟩ := Filter.mem_prod_iff.mp hW
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hW₂
    have hpos : 0 < height (petal d z) := height_petal_pos d z
    have hxf : x.val.2 = (q.val : ℝ) * height (petal d z) := by
      have := mem_of_mem_nhds (mem_interior_iff_mem_nhds.mp hx)
      simpa [F, show x.val.1 = petal d z from hx1] using this
    obtain ⟨n, hn⟩ := exists_nat_gt (height (petal d z) / ε)
    let step : ℚ := 1 / (n + 1 : ℕ)
    have hstep_pos : (0 : ℚ) < step := by dsimp [step]; positivity
    let r' : ℚ := if q.val < 1 then min 1 (q.val + step) else max 0 (q.val - step)
    have hr'0 : 0 ≤ r' := by
      dsimp [r']; split_ifs
      · exact le_min zero_le_one (by linarith [q.property.1])
      · exact le_max_left _ _
    have hr'1 : r' ≤ 1 := by
      dsimp [r']; split_ifs
      · exact min_le_left _ _
      · exact max_le zero_le_one (by linarith [q.property.2])
    have hr'ne : r' ≠ q.val := by
      dsimp [r']; split_ifs with hlt
      · intro h
        have : min 1 (q.val + step) > q.val := lt_min hlt (by linarith)
        linarith
      · intro h
        have hq1 : q.val = 1 := le_antisymm q.property.2 (not_lt.mp hlt)
        have : max 0 (q.val - step) < q.val := max_lt (by linarith) (by linarith)
        linarith
    have hdiff : |(r' : ℝ) - (q.val : ℝ)| ≤ (step : ℝ) := by
      have hq' : |(r' - q.val : ℚ)| ≤ step := by
        dsimp [r']; split_ifs with hlt
        · rw [abs_le]
          constructor
          · linarith [le_min hlt.le (show q.val ≤ q.val + step by linarith)]
          · linarith [min_le_right (1 : ℚ) (q.val + step)]
        · rw [abs_le]
          constructor
          · linarith [le_max_right (0 : ℚ) (q.val - step)]
          · have hq1 : q.val = 1 := le_antisymm q.property.2 (not_lt.mp hlt)
            linarith [max_le (show (0 : ℚ) ≤ q.val by linarith)
              (show q.val - step ≤ q.val by linarith)]
      exact_mod_cast hq'
    have hdist : dist ((r' : ℝ) * height (petal d z)) x.val.2 < ε := by
      rw [hxf, Real.dist_eq, ← sub_mul, abs_mul, abs_of_pos hpos]
      have hstep_lt : (step : ℝ) * height (petal d z) < ε := by
        have hstep_real : (step : ℝ) = 1 / ((n : ℝ) + 1) := by simp [step]
        rw [hstep_real, one_div_mul_eq_div, div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)]
        have h1 : height (petal d z) < (n : ℝ) * ε := (div_lt_iff₀ hε).mp hn
        linarith
      exact lt_of_le_of_lt (mul_le_mul_of_nonneg_right hdiff hpos.le) hstep_lt
    have hmem : tPetal d z r' hr'0 hr'1 ∈ F q := by
      apply hWF
      refine hW12 ⟨?_, hball hdist⟩
      change petal d z ∈ W₁
      rw [← (show x.val.1 = petal d z from hx1)]
      exact mem_of_mem_nhds hW₁
    change (r' : ℝ) * height (petal d z) = (q.val : ℝ) * height (petal d z) at hmem
    exact hr'ne (Rat.cast_injective (mul_right_cancel₀ hpos.ne' hmem))

private abbrev SheetInner : Type :=
  {p : KInner × ℝ // ∃ q : ℚ, 0 ≤ q ∧ q ≤ 1 ∧
    p.2 = (q : ℝ) * min (dist p.1.val kApex) (dist p.1.val kBase)}

private def petalMap (d : D) (s : SheetInner) : TiltedKnasterBouquet D :=
  ⟨(.petal d s.val.1, s.val.2), s.property⟩

private theorem isOpenEmbedding_petalMap (d : D) : IsOpenEmbedding (petalMap d) := by
  have hinj : Function.Injective (petalMap d) := fun s₁ s₂ h ↦ by
    have h1 := congrArg (fun x : TiltedKnasterBouquet D ↦ x.val.1) h
    have h2 := congrArg (fun x : TiltedKnasterBouquet D ↦ x.val.2) h
    exact Subtype.ext (Prod.ext (petal_injective d h1) h2)
  have hcont : Continuous (petalMap d) :=
    (((continuous_petal d).comp (continuous_fst.comp continuous_subtypeVal)).prodMk
      (continuous_snd.comp continuous_subtypeVal)).subtype_mk _
  have hrange : range (petalMap d) = openPetal d := by
    ext x
    constructor
    · rintro ⟨s, rfl⟩; exact ⟨s.val.1, mem_univ _, rfl⟩
    · rintro ⟨z, -, hz⟩
      have hx1 : x.val.1 = petal d z := hz.symm
      refine ⟨⟨(z, x.val.2), ?_⟩, Subtype.ext (Prod.ext hx1.symm rfl)⟩
      obtain ⟨q, hq0, hq1, hq⟩ := x.property
      rw [hx1] at hq
      exact ⟨q, hq0, hq1, hq⟩
  have hopen : IsOpenMap (petalMap d) := by
    intro U hU
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hU
    have hopen_prod : IsOpen ((Prod.map (petal d) id) '' W) :=
      ((isOpenEmbedding_petal d).prodMap IsOpenEmbedding.id).isOpenMap W hWo
    have heq : petalMap d '' (Subtype.val ⁻¹' W) =
        Subtype.val ⁻¹' ((Prod.map (petal d) id) '' W) := by
      ext x
      constructor
      · rintro ⟨s, hs, rfl⟩
        exact ⟨s.val, hs, rfl⟩
      · rintro ⟨⟨z, t⟩, hzt, heq⟩
        have hx1 : x.val.1 = petal d z := (congrArg Prod.fst heq).symm
        have hx2 : x.val.2 = t := (congrArg Prod.snd heq).symm
        obtain ⟨q, hq0, hq1, hq⟩ := x.property
        rw [hx1, hx2] at hq
        refine ⟨⟨(z, t), ⟨q, hq0, hq1, hq⟩⟩, hzt,
          Subtype.ext (Prod.ext hx1.symm hx2.symm)⟩
    rw [heq]
    exact hopen_prod.preimage continuous_subtypeVal
  refine ⟨⟨isInducing_iff_nhds.mpr fun s ↦ le_antisymm (hcont.tendsto s |>.le_comap)
    (fun U hU ↦ ?_), hinj⟩, hrange ▸ isOpen_openPetal d⟩
  obtain ⟨V, hVU, hVo, hsV⟩ := mem_nhds_iff.mp hU
  exact Filter.mem_comap.mpr ⟨petalMap d '' V,
    (hopen V hVo).mem_nhds (mem_image_of_mem _ hsV),
    fun t ht ↦ by obtain ⟨u, hu, he⟩ := ht; exact hVU (hinj he ▸ hu)⟩

/-- A paracompact Hausdorff index space gives a paracompact tilted bouquet. -/
theorem paracompactSpace [ParacompactSpace D] [T2Space D] :
    ParacompactSpace (TiltedKnasterBouquet D) := by
  classical
  apply paracompactSpace_of_sigma_locallyFinite
  intro U ho hc
  obtain ⟨A, hAU, hAt⟩ := mem_sUnion.mp (hc ▸ mem_univ (tApex : TiltedKnasterBouquet D))
  have charts (d : D) : ∃ V : Set D, IsOpen V ∧ d ∈ V ∧ ∃ r : ℝ, 0 < r ∧ r ≤ d0 / 3 ∧
      ∃ u ∈ U, proj ⁻¹' baseNbhd V r ⊆ u := by
    obtain ⟨u, huU, hdu⟩ := mem_sUnion.mp (hc ▸ mem_univ (tBase d))
    obtain ⟨V, r, hVo, hdV, hr, hsub⟩ :=
      exists_baseNbhd_subset_of_mem_nhds ((ho u huU).mem_nhds hdu)
    refine ⟨V, hVo, hdV, min r (d0 / 3), lt_min hr (by linarith [d0_pos]), min_le_right _ _,
      u, huU, fun x hx ↦ hsub ?_⟩
    cases hx1 : x.val.1 with
    | apex => simp [proj, baseNbhd, hx1] at hx
    | base e => simpa [proj, baseNbhd, hx1] using hx
    | petal e z =>
      simp only [proj, baseNbhd, mem_preimage, mem_ofPred_eq, hx1] at hx ⊢
      exact ⟨hx.1, lt_of_lt_of_le hx.2 (min_le_left _ _)⟩
  choose V hVo hdV r hr hr' hsub using charts
  obtain ⟨W, hWo, hWcov, hWfin, hWV⟩ := precise_refinement V hVo
    (iUnion_eq_univ_iff.mpr fun d ↦ ⟨d, hdV d⟩)
  let Away (B : Set SheetInner) : Prop := ∃ ρ : ℝ, 0 < ρ ∧
    ∀ s ∈ B, ρ ≤ dist s.val.1.val kBase ∧ ρ ≤ dist s.val.1.val kApex
  obtain ⟨B, hB⟩ := exists_seq_basis SheetInner
  let F (n : ℕ) := {v : Set (TiltedKnasterBouquet D) | Away (B n) ∧
    v ∈ range (fun d : D ↦ petalMap d '' B n) ∧ ∃ u ∈ U, v ⊆ u}
  let G := range fun d : D ↦ proj ⁻¹' baseNbhd (W d) (r d)
  let H : ℕ → Set (Set (TiltedKnasterBouquet D))
    | 0 => {A}
    | 1 => G
    | n + 2 => F n
  have hcollars : LocallyFinite (fun d : D ↦ proj ⁻¹' baseNbhd (W d) (r d)) := by
    intro x
    have hlf : LocallyFinite (fun d : D ↦ baseNbhd (W d) (r d)) := by
      intro y
      have aux (d : D) : ∃ O : Set D, IsOpen O ∧ d ∈ O ∧
          {i | (baseNbhd (W i) (r i) ∩ strip O).Nonempty}.Finite := by
        obtain ⟨s, hs, hf⟩ := hWfin d
        obtain ⟨O, hOs, hOo, hdO⟩ := mem_nhds_iff.mp hs
        refine ⟨O, hOo, hdO, hf.subset ?_⟩
        rintro i ⟨z, hz, hz'⟩
        cases z with
        | apex => exact False.elim hz
        | base e => exact ⟨e, hz, hOs hz'⟩
        | petal e _ => exact ⟨e, hz.1, hOs hz'⟩
      cases y with
      | apex =>
        refine ⟨apexBall (d0 / 3), (isOpen_apexBall (by linarith [d0_pos])).mem_nhds trivial,
          Set.finite_empty.subset ?_⟩
        rintro i ⟨z, hz, hz'⟩
        cases z with
        | apex => exact False.elim hz
        | base _ => exact False.elim hz'
        | petal _ w =>
          have ht : d0 ≤ dist w.val kBase + dist w.val kApex := dist_triangle_left _ _ _
          have h1 : dist w.val kBase < r i := hz.2
          have h2 : dist w.val kApex < d0 / 3 := hz'
          exact False.elim (by linarith [hr' i, d0_pos])
      | base d =>
        obtain ⟨O, hOo, hdO, hf⟩ := aux d
        exact ⟨strip O, (isOpen_strip hOo).mem_nhds hdO, hf⟩
      | petal d _ =>
        obtain ⟨O, hOo, hdO, hf⟩ := aux d
        exact ⟨strip O, (isOpen_strip hOo).mem_nhds hdO, hf⟩
    obtain ⟨N, hN, hf⟩ := hlf (proj x)
    refine ⟨proj ⁻¹' N, continuous_proj.continuousAt hN, hf.subset ?_⟩
    rintro i ⟨z, hz1, hz2⟩
    exact ⟨proj z, hz1, hz2⟩
  have hinners (n : ℕ) (hA : Away (B n)) :
      LocallyFinite (fun d : D ↦ petalMap d '' B n) := by
    obtain ⟨ρ, hρ, hρb⟩ := hA
    intro x
    cases hx1 : proj x with
    | apex =>
      refine ⟨proj ⁻¹' apexBall ρ,
        ((isOpen_apexBall hρ).preimage continuous_proj).mem_nhds
          (by change proj x ∈ apexBall ρ; rw [hx1]; trivial),
        Set.finite_empty.subset ?_⟩
      rintro d ⟨_, ⟨s, hs, rfl⟩, hy⟩
      exact ((hρb s hs).2.not_gt hy).elim
    | base d =>
      refine ⟨proj ⁻¹' baseNbhd univ ρ,
        ((isOpen_baseNbhd isOpen_univ hρ).preimage continuous_proj).mem_nhds
          (by change proj x ∈ baseNbhd univ ρ; rw [hx1]; exact mem_univ d),
        Set.finite_empty.subset ?_⟩
      rintro e ⟨_, ⟨s, hs, rfl⟩, hy⟩
      exact ((hρb s hs).1.not_gt hy.2).elim
    | petal d z =>
      refine ⟨openPetal d,
        (isOpen_openPetal d).mem_nhds ⟨z, mem_univ _, hx1.symm⟩,
        (Set.finite_singleton d).subset ?_⟩
      rintro e ⟨y, ⟨s, -, rfl⟩, w, -, hw⟩
      exact (petal.inj hw).1.symm
  refine ⟨H, ?_, eq_univ_of_forall ?_, ?_, ?_⟩
  · rintro (_ | _ | n) v hv
    · exact (show v = A from hv) ▸ ho A hAU
    · obtain ⟨d, rfl⟩ := (show v ∈ G from hv)
      exact (isOpen_baseNbhd (hWo d) (hr d)).preimage continuous_proj
    · obtain ⟨-, ⟨d, rfl⟩, -⟩ := (show v ∈ F n from hv)
      exact (isOpenEmbedding_petalMap d).isOpenMap _ (hB.isOpen (mem_range_self n))
  · intro x
    apply mem_iUnion.mpr
    cases hx1 : proj x with
    | apex =>
      exact ⟨0, mem_sUnion.mpr ⟨A, rfl, (eq_tApex_of_proj_eq_apex hx1).symm ▸ hAt⟩⟩
    | base d =>
      obtain ⟨e, he⟩ := iUnion_eq_univ_iff.mp hWcov d
      refine ⟨1, mem_sUnion.mpr ⟨proj ⁻¹' baseNbhd (W e) (r e), ⟨e, rfl⟩, ?_⟩⟩
      change proj x ∈ baseNbhd (W e) (r e)
      rw [hx1]
      exact he
    | petal d z =>
      obtain ⟨u, huU, hxu⟩ := mem_sUnion.mp (hc ▸ mem_univ x)
      have hx1' : x.val.1 = petal d z := hx1
      let s : SheetInner := ⟨(z, x.val.2), by
        obtain ⟨q, hq0, hq1, hq⟩ := x.property
        rw [hx1'] at hq
        exact ⟨q, hq0, hq1, hq⟩⟩
      have hsx : petalMap d s = x := Subtype.ext (Prod.ext hx1'.symm rfl)
      let ρ := min (dist z.val kBase) (dist z.val kApex) / 2
      have hp := lt_min (dist_kBase_pos z) (dist_kApex_pos z)
      have hρ : 0 < ρ := half_pos hp
      have hb' : ρ < dist z.val kBase := (half_lt_self hp).trans_le (min_le_left _ _)
      have ha' : ρ < dist z.val kApex := (half_lt_self hp).trans_le (min_le_right _ _)
      let O : Set SheetInner := (petalMap d ⁻¹' u) ∩
        {t | ρ < dist t.val.1.val kBase} ∩ {t | ρ < dist t.val.1.val kApex}
      have hOo : IsOpen O :=
        (((ho u huU).preimage (isOpenEmbedding_petalMap d).continuous).inter
          (isOpen_lt continuous_const
            ((continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)).dist
              continuous_const))).inter
        (isOpen_lt continuous_const
          ((continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)).dist
            continuous_const))
      have hsO : s ∈ O := ⟨⟨by simpa [hsx] using hxu, hb'⟩, ha'⟩
      obtain ⟨_, ⟨n, rfl⟩, hsn, hnO⟩ := hB.exists_subset_of_mem_open hsO hOo
      refine ⟨n + 2, mem_sUnion.mpr
        ⟨petalMap d '' B n, ?_, hsx ▸ mem_image_of_mem _ hsn⟩⟩
      exact ⟨⟨ρ, hρ, fun t ht ↦ ⟨(hnO ht).1.2.le, (hnO ht).2.le⟩⟩, ⟨d, rfl⟩, u, huU,
        image_subset_iff.mpr fun t ht ↦ (hnO ht).1.1⟩
  · rintro (_ | _ | n)
    · exact locallyFinite_of_finite (fun v : ({A} : Set (Set _)) ↦ v.val)
    · exact hcollars.on_range
    · intro x
      by_cases hA : Away (B n)
      · obtain ⟨s, hs, hf⟩ := (hinners n hA).on_range x
        refine ⟨s, hs, ?_⟩
        exact (hf.image Subtype.val).preimage (f := fun v : F n ↦ v.val)
          Subtype.val_injective.injOn |>.subset fun v h ↦ ⟨⟨v.val, v.property.2.1⟩, h, rfl⟩
      · exact ⟨univ, univ_mem, Set.finite_empty.subset fun v _ ↦ (hA v.property.1).elim⟩
  · rintro (_ | _ | n) v hv
    · exact ⟨A, hAU, (show v = A from hv).subset⟩
    · obtain ⟨d, rfl⟩ := (show v ∈ G from hv)
      obtain ⟨u, huU, hdu⟩ := hsub d
      refine ⟨u, huU, fun x hx ↦ hdu ?_⟩
      cases hx1 : x.val.1 with
      | apex => simp [proj, baseNbhd, hx1] at hx
      | base e =>
        simp only [proj, baseNbhd, mem_preimage, mem_ofPred_eq, hx1] at hx ⊢
        exact hWV d hx
      | petal e z =>
        simp only [proj, baseNbhd, mem_preimage, mem_ofPred_eq, hx1] at hx ⊢
        exact ⟨hWV d hx.1, hx.2⟩
    · exact (show v ∈ F n from hv).2.2

/-- Complete normality passes from `D` to `TiltedKnasterBouquet D`. -/
instance instCompletelyNormalSpace [CompletelyNormalSpace D] :
    CompletelyNormalSpace (TiltedKnasterBouquet D) where
  completely_normal A B hAB hBA := by
    classical
    have hsep_spine : ∀ X Y : Set (TiltedKnasterBouquet D),
        Disjoint (closure X) Y → Disjoint X (closure Y) →
        Disjoint (closure (proj '' (X ∩ spine D))) (proj '' Y) ∧
        Disjoint (proj '' (X ∩ spine D)) (closure (proj '' Y)) := by
      intro X Y hXY hYX
      constructor
      · rw [Set.disjoint_left]
        rintro w hw ⟨y, hyY, rfl⟩
        have hsp_cl : IsClosed (proj '' (spine D)) := by
          have heq : proj '' (spine D) = {.apex} ∪ range (base (D := D)) := by
            ext z
            constructor
            · rintro ⟨x, hx | ⟨d, hx⟩, rfl⟩
              · exact Or.inl hx
              · exact Or.inr ⟨d, hx.symm⟩
            · rintro (rfl | ⟨d, rfl⟩)
              · exact ⟨tApex, Or.inl rfl, rfl⟩
              · exact ⟨tBase d, Or.inr ⟨d, rfl⟩, rfl⟩
          rw [heq]
          exact isClosed_singleton_apex.union isClosedEmbedding_base.isClosed_range
        have hysp : y ∈ spine D := by
          have hmem : proj y ∈ proj '' (spine D) :=
            closure_minimal (image_mono inter_subset_right) hsp_cl hw
          obtain ⟨z, hz, hzy⟩ := hmem
          exact (eq_of_proj_eq_of_mem_spine hz hzy) ▸ hz
        have hycl : y ∈ closure X := by
          rw [mem_closure_iff]
          intro U hUo hyU
          obtain ⟨W, hWo, hpyW, hWsub⟩ :=
            exists_proj_preimage_of_mem_spine hysp (hUo.mem_nhds hyU)
          obtain ⟨_, hW, ⟨x, ⟨hxX, -⟩, rfl⟩⟩ := mem_closure_iff.mp hw W hWo hpyW
          exact ⟨x, hWsub hW, hxX⟩
        exact Set.disjoint_left.mp hXY hycl hyY
      · rw [Set.disjoint_left]
        rintro _ ⟨x, ⟨hxX, hxsp⟩, rfl⟩ hcl
        have hxcl : x ∈ closure Y := by
          rw [mem_closure_iff]
          intro U hUo hxU
          obtain ⟨W, hWo, hpxW, hWsub⟩ :=
            exists_proj_preimage_of_mem_spine hxsp (hUo.mem_nhds hxU)
          obtain ⟨_, hW, ⟨y, hyY, rfl⟩⟩ := mem_closure_iff.mp hcl W hWo hpxW
          exact ⟨y, hWsub hW, hyY⟩
        exact Set.disjoint_left.mp hYX hxX hxcl
    obtain ⟨h1, h2⟩ := hsep_spine A B hAB hBA
    obtain ⟨h3, h4⟩ := hsep_spine B A hBA.symm hAB.symm
    obtain ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    obtain ⟨V₀', U₀', hV₀'o, hU₀'o, hBV₀', hAU₀', hVU₀'⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h3 h4)
    let UE := proj ⁻¹' (U₀ ∩ U₀')
    let VE := proj ⁻¹' (V₀ ∩ V₀')
    have hUEo : IsOpen UE := (hU₀o.inter hU₀'o).preimage continuous_proj
    have hVEo : IsOpen VE := (hV₀o.inter hV₀'o).preimage continuous_proj
    have hUEVE : Disjoint UE VE := by
      rw [Set.disjoint_left]
      intro x hU hV
      exact Set.disjoint_left.mp hUV₀ hU.1 hV.1
    have hclUE_B : Disjoint (closure UE) B := by
      have hcl_sub : closure UE ⊆ proj ⁻¹' closure U₀ :=
        (closure_mono (preimage_mono inter_subset_left)).trans
          (continuous_proj.closure_preimage_subset _)
      have hdisj : Disjoint (closure U₀) V₀ := hUV₀.closure_left hV₀o
      rw [Set.disjoint_left]
      intro x hxU hxB
      exact Set.disjoint_left.mp hdisj (hcl_sub hxU) (hBV₀ ⟨x, hxB, rfl⟩)
    have hclVE_A : Disjoint (closure VE) A := by
      have hcl_sub : closure VE ⊆ proj ⁻¹' closure V₀' :=
        (closure_mono (preimage_mono inter_subset_right)).trans
          (continuous_proj.closure_preimage_subset _)
      have hdisj : Disjoint (closure V₀') U₀' := hVU₀'.closure_left hU₀'o
      rw [Set.disjoint_left]
      intro x hxV hxA
      exact Set.disjoint_left.mp hdisj (hcl_sub hxV) (hAU₀' ⟨x, hxA, rfl⟩)
    have hpet_sep (d : D) : ∃ Ud Vd : Set (TiltedKnasterBouquet D),
        IsOpen Ud ∧ IsOpen Vd ∧ Ud ⊆ openPetal d ∧ Vd ⊆ openPetal d ∧
        A ∩ openPetal d ⊆ Ud ∧ B ∩ openPetal d ⊆ Vd ∧ Disjoint Ud Vd := by
      let Ad := petalMap d ⁻¹' A
      let Bd := petalMap d ⁻¹' B
      have hAdBd : Disjoint (closure Ad) Bd := by
        rw [Set.disjoint_left]
        intro s hsA hsB
        have hcl : petalMap d s ∈ closure A :=
          closure_mono (image_preimage_subset _ _)
            (image_closure_subset_closure_image (isOpenEmbedding_petalMap d).continuous
              ⟨s, hsA, rfl⟩)
        exact Set.disjoint_left.mp hAB hcl hsB
      have hBdAd : Disjoint Ad (closure Bd) := by
        rw [Set.disjoint_left]
        intro s hsA hsB
        have hcl : petalMap d s ∈ closure B :=
          closure_mono (image_preimage_subset _ _)
            (image_closure_subset_closure_image (isOpenEmbedding_petalMap d).continuous
              ⟨s, hsB, rfl⟩)
        exact Set.disjoint_left.mp hBA hsA hcl
      obtain ⟨U', V', hU'o, hV'o, hAU', hBV', hUV'⟩ :=
        separatedNhds_iff_disjoint.2 (completely_normal hAdBd hBdAd)
      refine ⟨petalMap d '' U', petalMap d '' V',
        (isOpenEmbedding_petalMap d).isOpenMap _ hU'o,
        (isOpenEmbedding_petalMap d).isOpenMap _ hV'o,
        by rintro _ ⟨s, _, rfl⟩; exact ⟨s.val.1, mem_univ _, rfl⟩,
        by rintro _ ⟨s, _, rfl⟩; exact ⟨s.val.1, mem_univ _, rfl⟩, ?_, ?_, ?_⟩
      · rintro x ⟨hxA, z, -, hz⟩
        have hx1 : x.val.1 = petal d z := hz.symm
        let s : SheetInner := ⟨(z, x.val.2), by
          obtain ⟨q, hq0, hq1, hq⟩ := x.property
          rw [hx1] at hq
          exact ⟨q, hq0, hq1, hq⟩⟩
        have hsx : petalMap d s = x := Subtype.ext (Prod.ext hx1.symm rfl)
        exact ⟨s, hAU' (by simpa [Ad, hsx] using hxA), hsx⟩
      · rintro x ⟨hxB, z, -, hz⟩
        have hx1 : x.val.1 = petal d z := hz.symm
        let s : SheetInner := ⟨(z, x.val.2), by
          obtain ⟨q, hq0, hq1, hq⟩ := x.property
          rw [hx1] at hq
          exact ⟨q, hq0, hq1, hq⟩⟩
        have hsx : petalMap d s = x := Subtype.ext (Prod.ext hx1.symm rfl)
        exact ⟨s, hBV' (by simpa [Bd, hsx] using hxB), hsx⟩
      · rw [Set.disjoint_left]
        rintro _ ⟨s₁, hs₁, rfl⟩ ⟨s₂, hs₂, heq⟩
        exact Set.disjoint_left.mp hUV' hs₁ ((isOpenEmbedding_petalMap d).injective heq ▸ hs₂)
    choose Ud Vd hUdo hVdo hUdsub hVdsub hAUd hBVd hUVd using hpet_sep
    let UP := ⋃ d : D, Ud d
    let VP := ⋃ d : D, Vd d
    have hUPo : IsOpen UP := isOpen_iUnion hUdo
    have hVPo : IsOpen VP := isOpen_iUnion hVdo
    have hUPVP : Disjoint UP VP := by
      rw [Set.disjoint_left]
      intro x hxU hxV
      obtain ⟨d₁, hxd₁⟩ := mem_iUnion.mp hxU
      obtain ⟨d₂, hxd₂⟩ := mem_iUnion.mp hxV
      by_cases h : d₁ = d₂
      · subst h; exact Set.disjoint_left.mp (hUVd d₁) hxd₁ hxd₂
      · exact Set.disjoint_left.mp (openPetal_disjoint h) (hUdsub d₁ hxd₁) (hVdsub d₂ hxd₂)
    refine separatedNhds_iff_disjoint.1
      ⟨UE ∪ (UP \ closure VE), VE ∪ (VP \ closure UE),
        hUEo.union (hUPo.sdiff isClosed_closure), hVEo.union (hVPo.sdiff isClosed_closure),
        ?_, ?_, ?_⟩
    · intro x hxA
      by_cases hsp : x ∈ spine D
      · exact Or.inl ⟨hAU₀ ⟨x, ⟨hxA, hsp⟩, rfl⟩, hAU₀' ⟨x, hxA, rfl⟩⟩
      · right
        refine ⟨?_, fun hcl ↦ Set.disjoint_left.mp hclVE_A hcl hxA⟩
        cases hx1 : proj x with
        | apex => exact (hsp (Or.inl hx1)).elim
        | base d => exact (hsp (Or.inr ⟨d, hx1⟩)).elim
        | petal d z => exact mem_iUnion.mpr ⟨d, hAUd d ⟨hxA, z, mem_univ _, hx1.symm⟩⟩
    · intro x hxB
      by_cases hsp : x ∈ spine D
      · exact Or.inl ⟨hBV₀ ⟨x, hxB, rfl⟩, hBV₀' ⟨x, ⟨hxB, hsp⟩, rfl⟩⟩
      · right
        refine ⟨?_, fun hcl ↦ Set.disjoint_left.mp hclUE_B hcl hxB⟩
        cases hx1 : proj x with
        | apex => exact (hsp (Or.inl hx1)).elim
        | base d => exact (hsp (Or.inr ⟨d, hx1⟩)).elim
        | petal d z => exact mem_iUnion.mpr ⟨d, hBVd d ⟨hxB, z, mem_univ _, hx1.symm⟩⟩
    · rw [Set.disjoint_left]
      rintro x (hxU | ⟨hxUP, hxnotV⟩) (hxV | ⟨hxVP, hxnotU⟩)
      · exact Set.disjoint_left.mp hUEVE hxU hxV
      · exact hxnotU (subset_closure hxU)
      · exact hxnotV (subset_closure hxV)
      · exact Set.disjoint_left.mp hUPVP hxUP hxVP

/-- If `D` is not perfectly normal, neither is `TiltedKnasterBouquet D`. -/
theorem not_perfectlyNormalSpace_of_not (h : ¬PerfectlyNormalSpace D) :
    ¬PerfectlyNormalSpace (TiltedKnasterBouquet D) := fun _ ↦
  h (isClosedEmbedding_tBase.isInducing.perfectlyNormalSpace)

/-- If `D` is not Lindelöf, neither is `TiltedKnasterBouquet D`. -/
theorem not_lindelofSpace_of_not (h : ¬LindelofSpace D) :
    ¬LindelofSpace (TiltedKnasterBouquet D) := fun _ ↦
  h (isLindelof_univ_iff.mp (by
    have hc : IsLindelof (range (tBase (D := D))) :=
      isClosedEmbedding_tBase.isClosed_range.isLindelof
    have heq : tBase ⁻¹' range (tBase (D := D)) = Set.univ := by
      ext d; simp
    rw [← heq]
    exact isClosedEmbedding_tBase.isLindelof_preimage hc))

/-- If `D` is uncountable, `TiltedKnasterBouquet D` fails the countable chain condition. -/
theorem not_ccc_of_uncountable (h : ¬Countable D) :
    ¬(∀ S : Set (Set (TiltedKnasterBouquet D)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  have hinj : Function.Injective (openPetal (D := D)) := fun d₁ d₂ heq ↦ by
    by_contra hne
    obtain ⟨x, hx⟩ := openPetal_nonempty d₁
    exact Set.disjoint_left.mp (openPetal_disjoint hne) hx (heq ▸ hx)
  have hcnt : (range (openPetal (D := D))).Countable := hccc (range openPetal)
    (by rintro _ ⟨d, rfl⟩; exact ⟨isOpen_openPetal d, openPetal_nonempty d⟩)
    (by rintro _ ⟨d₁, rfl⟩ _ ⟨d₂, rfl⟩ hne
        exact openPetal_disjoint (fun h ↦ hne (congrArg openPetal h)))
  have huniv : (Set.univ : Set D).Countable :=
    (hcnt.preimage hinj).mono fun d _ ↦ by simp
  exact h (Set.countable_univ_iff.mp huniv)

/-- First countability transfers from `D` to `TiltedKnasterBouquet D`. -/
instance instFirstCountableTopology [FirstCountableTopology D] :
    FirstCountableTopology (TiltedKnasterBouquet D) := by
  have : FirstCountableTopology (KnasterDowkerBouquet D) := KnasterDowkerBouquet.first
  infer_instance

end TiltedKnasterBouquet
end TopologyByExample
