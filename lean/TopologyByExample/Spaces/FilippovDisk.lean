/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinSets
public import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.CompactnessVariants

/-!
# Filippov's blown-up disk under CH

Under the continuum hypothesis, fix a Luzin subset `L` of the open unit disk `B(0, 1) ⊆ ℂ`.
Replacing every point `p ∈ L` by the unit circle `S¹` of approach directions yields a closed
subspace `FilippovDisk hCH` of `D̄ × (L → S¹)`, where `D̄ = closedBall (0 : ℂ) 1`:
$$
F(L) = \bigl\{(q, \omega) \in \overline{D} \times (L \to S^1) :
  \forall p \in L,\; \|q - p\| \cdot \omega(p) = q - p\bigr\}.
$$

## Main results

* `TopologyByExample.FilippovDisk.compactSpace`, `t2Space`, `paracompactSpace`: `F(L)` is a closed
  subspace of a compact Hausdorff product.
* `TopologyByExample.FilippovDisk.not_metrizableSpace`: `F(L)` is not second countable (as `L` is
  uncountable), hence not metrizable.
* `TopologyByExample.FilippovDisk.hereditarilyLindelofSpace`,
  `TopologyByExample.FilippovDisk.perfectlyNormalSpace`: using the Luzin property of `L`, every
  open subspace of `F(L)` is Lindelöf, so `F(L)` is hereditarily Lindelöf and hence perfectly
  normal.
* `TopologyByExample.FilippovDisk.pathConnectedSpace`,
  `TopologyByExample.FilippovDisk.locallyPathConnectedSpace`,
  `TopologyByExample.FilippovDisk.connectedSpace`,
  `TopologyByExample.FilippovDisk.injectivelyPathConnectedSpace`,
  `TopologyByExample.FilippovDisk.locallyInjectivelyPathConnectedSpace`: every straight line segment
  in `D̄`
  meets `L` countably and lifts to a continuous path in `F(L)` traversing a semicircle on each
  encountered fibre, yielding path-connectedness and local path-connectedness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

namespace FilippovDiskConstructions

/-! ### Ambient spaces and Luzin set in the open unit disk -/

/-- The open unit disk in `ℂ`. -/
abbrev OpenDisk : Type := Metric.ball (0 : ℂ) 1

/-- The closed unit disk in `ℂ`. -/
abbrev ClosedDisk : Type := Metric.closedBall (0 : ℂ) 1

/-- The unit circle in `ℂ`. -/
abbrev S1 : Type := Metric.sphere (0 : ℂ) 1

theorem baireSpace_openDisk : BaireSpace OpenDisk := by
  refine ⟨fun U hUo hUd ↦ ?_⟩
  let V : ℕ → Set ℂ := fun n ↦
    (Subtype.val '' U n) ∪ (closure (Metric.ball (0 : ℂ) 1))ᶜ
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    (Metric.isOpen_ball.isOpenEmbedding_subtypeVal.isOpenMap _ (hUo n)).union
      isClosed_closure.isOpen_compl
  have hVd : ∀ n, Dense (V n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hWo hWne
    by_cases hhit : (W ∩ Metric.ball (0 : ℂ) 1).Nonempty
    · have hW'o : IsOpen (Subtype.val ⁻¹' W : Set OpenDisk) := hWo.preimage continuous_subtypeVal
      have hW'ne : (Subtype.val ⁻¹' W : Set OpenDisk).Nonempty := by
        obtain ⟨z, hzW, hzB⟩ := hhit
        exact ⟨⟨z, hzB⟩, hzW⟩
      obtain ⟨x, hxW, hxU⟩ := (dense_iff_inter_open.mp (hUd n)) _ hW'o hW'ne
      exact ⟨x.val, hxW, Or.inl ⟨x, hxU, rfl⟩⟩
    · have hdisj : Disjoint W (Metric.ball (0 : ℂ) 1) :=
        Set.disjoint_iff_inter_eq_empty.mpr (Set.not_nonempty_iff_eq_empty.mp hhit)
      have hdisj_cl : Disjoint W (closure (Metric.ball (0 : ℂ) 1)) :=
        hdisj.closure_right hWo
      obtain ⟨z, hzW⟩ := hWne
      exact ⟨z, hzW, Or.inr (disjoint_left.mp hdisj_cl hzW)⟩
  have hI : Dense (⋂ n, V n) := dense_iInter_of_isOpen hVo hVd
  rw [dense_iff_inter_open]
  intro W hWo hWne
  have hWo' : IsOpen (Subtype.val '' W) :=
    Metric.isOpen_ball.isOpenEmbedding_subtypeVal.isOpenMap _ hWo
  obtain ⟨z, ⟨x, hxW, rfl⟩, hzI⟩ := (dense_iff_inter_open.mp hI) _ hWo' (hWne.image _)
  refine ⟨x, hxW, mem_iInter.mpr fun n ↦ ?_⟩
  rcases mem_iInter.mp hzI n with ⟨y, hyU, hyx⟩ | hcompl
  · exact Subtype.ext hyx ▸ hyU
  · exact (hcompl (subset_closure x.property)).elim

theorem perfectSpace_openDisk : PerfectSpace OpenDisk := by
  refine ⟨fun x _ ↦ ?_⟩
  rw [accPt_iff_nhds]
  intro s hs
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hs
  have hxlt : ‖x.val‖ < 1 := by
    have h := Metric.mem_ball.mp x.property
    rwa [dist_zero_right] at h
  let δ : ℝ := min (ε / 2) ((1 - ‖x.val‖) / 2)
  have hδpos : 0 < δ := lt_min (by linarith) (by linarith)
  have hyB : x.val + (δ : ℂ) ∈ Metric.ball (0 : ℂ) 1 := by
    rw [Metric.mem_ball, dist_zero_right]
    have h1 : ‖x.val + (δ : ℂ)‖ ≤ ‖x.val‖ + ‖(δ : ℂ)‖ := norm_add_le _ _
    have h2 : ‖(δ : ℂ)‖ = δ := by rw [Complex.norm_real, Real.norm_of_nonneg hδpos.le]
    have h3 : δ ≤ (1 - ‖x.val‖) / 2 := min_le_right _ _
    linarith
  let y : OpenDisk := ⟨x.val + (δ : ℂ), hyB⟩
  refine ⟨y, ⟨hball ?_, trivial⟩, ?_⟩
  · change dist y.val x.val < ε
    rw [dist_eq_norm]
    have hsub : y.val - x.val = (δ : ℂ) := by simp only [add_sub_cancel_left, y]
    rw [hsub, Complex.norm_real, Real.norm_of_nonneg hδpos.le]
    calc δ ≤ ε / 2 := min_le_left _ _
      _ < ε := by linarith
  · intro hyx
    have : (δ : ℂ) = 0 := by
      have hval := congrArg Subtype.val hyx
      dsimp only [y] at hval
      linear_combination hval
    have hδ0 : δ = 0 := Complex.ofReal_eq_zero.mp this
    linarith

/-- A chosen Luzin subset of the open unit disk `OpenDisk` under CH. -/
def luzinOpenDisk (hCH : continuum.{0} = aleph 1) : Set OpenDisk :=
  have : BaireSpace OpenDisk := baireSpace_openDisk
  have : PerfectSpace OpenDisk := perfectSpace_openDisk
  have : Nonempty OpenDisk := ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩⟩
  (LuzinCH.exists_isLuzinSet (X := OpenDisk) hCH).choose

theorem isLuzinSet_luzinOpenDisk (hCH : continuum.{0} = aleph 1) :
    IsLuzinSet (luzinOpenDisk hCH) := by
  have : BaireSpace OpenDisk := baireSpace_openDisk
  have : PerfectSpace OpenDisk := perfectSpace_openDisk
  have : Nonempty OpenDisk := ⟨⟨0, Metric.mem_ball_self zero_lt_one⟩⟩
  exact (LuzinCH.exists_isLuzinSet (X := OpenDisk) hCH).choose_spec

/-- The Luzin subset viewed as a subset of `ℂ` inside `Metric.ball (0 : ℂ) 1`. -/
def luzinSet (hCH : continuum.{0} = aleph 1) : Set ℂ :=
  Subtype.val '' luzinOpenDisk hCH

theorem luzinSet_subset_ball (hCH : continuum.{0} = aleph 1) :
    luzinSet hCH ⊆ Metric.ball (0 : ℂ) 1 := by
  rintro _ ⟨x, _, rfl⟩
  exact x.property

theorem luzinSet_not_countable (hCH : continuum.{0} = aleph 1) :
    ¬(luzinSet hCH).Countable := fun hc ↦
  (isLuzinSet_luzinOpenDisk hCH).not_countable
    (countable_of_injective_of_countable_image Subtype.val_injective.injOn hc)

theorem luzinSet_countable_inter_isNowhereDense (hCH : continuum.{0} = aleph 1)
    {E : Set ℂ} (hE : IsNowhereDense E) :
    (luzinSet hCH ∩ E).Countable := by
  have hE' : IsNowhereDense (Subtype.val ⁻¹' E : Set OpenDisk) := by
    rw [IsNowhereDense]
    ext x
    simp only [mem_empty_iff_false, iff_false]
    intro hx
    have hsub : closure (Subtype.val ⁻¹' E : Set OpenDisk) ⊆ Subtype.val ⁻¹' closure E :=
      continuous_subtypeVal.closure_preimage_subset E
    have hx' : x ∈ interior (Subtype.val ⁻¹' closure E : Set OpenDisk) :=
      interior_mono hsub hx
    have hopen : IsOpen (Subtype.val '' interior (Subtype.val ⁻¹' closure E : Set OpenDisk)) :=
      Metric.isOpen_ball.isOpenEmbedding_subtypeVal.isOpenMap _ isOpen_interior
    have hsub2 :
        Subtype.val '' interior (Subtype.val ⁻¹' closure E : Set OpenDisk) ⊆ closure E := by
      rintro _ ⟨y, hy, rfl⟩
      exact (interior_subset hy : y ∈ Subtype.val ⁻¹' closure E)
    have hmem : x.val ∈ interior (closure E) :=
      interior_maximal hsub2 hopen ⟨x, hx', rfl⟩
    rw [hE] at hmem
    exact hmem
  have hc := (isLuzinSet_luzinOpenDisk hCH).countable_inter _ hE'.isMeagre
  have heq : luzinSet hCH ∩ E = Subtype.val '' (luzinOpenDisk hCH ∩ Subtype.val ⁻¹' E) := by
    ext z
    constructor
    · rintro ⟨⟨x, hxL, rfl⟩, hzE⟩
      exact ⟨x, ⟨hxL, hzE⟩, rfl⟩
    · rintro ⟨x, ⟨hxL, hxE⟩, rfl⟩
      exact ⟨⟨x, hxL, rfl⟩, hxE⟩
  rw [heq]
  exact hc.image _

/-! ### Unit-direction helper -/

/-- Unit direction `(q - p) / ‖q - p‖` in `S1` for `q ≠ p`. -/
def unitDir (p q : ℂ) (h : q ≠ p) : S1 :=
  ⟨(q - p) / ((‖q - p‖ : ℝ) : ℂ), by
    rw [Metric.mem_sphere, dist_zero_right, norm_div, Complex.norm_real,
      Real.norm_of_nonneg (norm_nonneg _)]
    exact div_self (norm_ne_zero_iff.mpr (sub_ne_zero.mpr h))⟩

@[simp]
theorem unitDir_val (p q : ℂ) (h : q ≠ p) :
    (unitDir p q h).val = (q - p) / ((‖q - p‖ : ℝ) : ℂ) := rfl

theorem norm_mul_unitDir (p q : ℂ) (h : q ≠ p) :
    ((‖q - p‖ : ℝ) : ℂ) * (unitDir p q h).val = q - p := by
  have hne : ((‖q - p‖ : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr h))
  simp only [unitDir, mul_div_cancel₀ _ hne]

theorem unitDir_eq_of_eq {p q : ℂ} {u : S1} (h : q ≠ p)
    (heq : ((‖q - p‖ : ℝ) : ℂ) * u.val = q - p) :
    u = unitDir p q h := by
  have hne : ((‖q - p‖ : ℝ) : ℂ) ≠ 0 :=
    Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr h))
  apply Subtype.ext
  rw [unitDir_val, eq_div_iff hne, mul_comm]
  exact heq

theorem unitDir_add_smul_pos (p : ℂ) (u : S1) {t : ℝ} (ht : 0 < t) :
    ∃ hne : p + (t : ℂ) * u.val ≠ p, unitDir p (p + (t : ℂ) * u.val) hne = u := by
  have hu : ‖u.val‖ = 1 := by simp only [norm_eq_of_mem_sphere]
  have hne : p + (t : ℂ) * u.val ≠ p := by
    intro heq
    have hmul : (t : ℂ) * u.val = 0 := by linear_combination heq
    rcases mul_eq_zero.mp hmul with ht0 | hu0
    · exact ht.ne' (Complex.ofReal_eq_zero.mp ht0)
    · rw [hu0, norm_zero] at hu; norm_num at hu
  refine ⟨hne, ?_⟩
  symm
  refine unitDir_eq_of_eq hne ?_
  have hsub : p + (t : ℂ) * u.val - p = (t : ℂ) * u.val := by ring
  rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.le, hu, mul_one]

/-- The point `1 : ℂ` on the unit circle `S1`. -/
def oneS1 : S1 := ⟨1, by simp only [mem_sphere_iff_norm, sub_zero, norm_one]⟩

/-- The boundary point `1 : ℂ` in `ClosedDisk`. -/
def oneDisk : ClosedDisk := ⟨1, by simp⟩

theorem oneDisk_notMem_ball : oneDisk.val ∉ Metric.ball (0 : ℂ) 1 := by
  simp only [oneDisk, Metric.mem_ball, dist_zero_right, norm_one, lt_self_iff_false,
      not_false_eq_true]

/-! ### The Filippov blown-up disk carrier -/

/-- The Filippov blown-up disk subset of `ClosedDisk × (L → S1)`. -/
def FilippovSet (L : Set ℂ) : Set (ClosedDisk × (L → S1)) :=
  { x | ∀ p : L, ((‖x.1.val - p.val‖ : ℝ) : ℂ) * (x.2 p).val = x.1.val - p.val }

theorem isClosed_filippovSet (L : Set ℂ) : IsClosed (FilippovSet L) := by
  have heq : FilippovSet L = ⋂ p : L,
      { x : ClosedDisk × (L → S1) |
        ((‖x.1.val - p.val‖ : ℝ) : ℂ) * (x.2 p).val = x.1.val - p.val } := by
    ext x
    simp only [FilippovSet, Subtype.forall, mem_ofPred_eq, iInter_coe_set, mem_iInter]
  rw [heq]
  refine isClosed_iInter fun p ↦ isClosed_eq ?_ ?_
  · exact (Complex.continuous_ofReal.comp
      ((continuous_subtypeVal.comp continuous_fst).sub continuous_const).norm).mul
      (continuous_subtypeVal.comp ((continuous_apply p).comp continuous_snd))
  · exact (continuous_subtypeVal.comp continuous_fst).sub continuous_const

/-- Lift a point `q ∈ ClosedDisk \ L` into `FilippovSet L`. -/
def liftOff {L : Set ℂ} (q : ClosedDisk) (hq : q.val ∉ L) : FilippovSet L :=
  ⟨(q, fun p ↦ unitDir p.val q.val (fun h ↦ hq (h ▸ p.property))),
    fun p ↦ norm_mul_unitDir p.val q.val (fun h ↦ hq (h ▸ p.property))⟩

/-- Lift a point `p ∈ L` with chosen direction `u ∈ S1` into `FilippovSet L`. -/
def liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) (p : L) (u : S1) : FilippovSet L := by
  classical
  let q : ClosedDisk := ⟨p.val, Metric.ball_subset_closedBall (hL p.property)⟩
  refine ⟨(q, fun p' ↦ if h : p' = p then u
    else unitDir p'.val p.val (fun heq ↦ h (Subtype.ext heq.symm))), fun p' ↦ ?_⟩
  by_cases h : p' = p
  · subst h
    simp only [sub_self, norm_zero, Complex.ofReal_zero, ↓reduceDIte, zero_mul, q]
  · simp only [dite_eq_right h, q]
    exact norm_mul_unitDir p'.val p.val (fun heq ↦ h (Subtype.ext heq.symm))

/-- Continuous projection `FilippovSet L → ClosedDisk`. -/
def proj {L : Set ℂ} (z : FilippovSet L) : ClosedDisk := z.val.1

theorem continuous_proj {L : Set ℂ} : Continuous (proj (L := L)) :=
  continuous_fst.comp continuous_subtypeVal

theorem coord_eq_unitDir {L : Set ℂ} (z : FilippovSet L) (p : L) (h : z.val.1.val ≠ p.val) :
    z.val.2 p = unitDir p.val z.val.1.val h :=
  unitDir_eq_of_eq h (z.property p)

/-- Two points of `FilippovSet L` with the same projection outside `L` are equal. -/
theorem eq_of_proj_eq_of_notMem {L : Set ℂ} {z₁ z₂ : FilippovSet L}
    (hproj : z₁.val.1 = z₂.val.1) (hL : z₁.val.1.val ∉ L) : z₁ = z₂ := by
  apply Subtype.ext
  apply Prod.ext hproj
  funext p
  have h1 : z₁.val.1.val ≠ p.val := fun h ↦ hL (h ▸ p.property)
  have h2 : z₂.val.1.val ≠ p.val := by rw [← hproj]; exact h1
  rw [coord_eq_unitDir z₁ p h1, coord_eq_unitDir z₂ p h2]
  apply Subtype.ext
  simp only [unitDir, hproj]

theorem eq_liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) {z : FilippovSet L}
    {p : L} (hz : z.val.1.val = p.val) :
    z = liftOn hL p (z.val.2 p) := by
  classical
  apply Subtype.ext
  apply Prod.ext
  · exact Subtype.ext hz
  · funext p'
    dsimp only [liftOn]
    by_cases h : p' = p
    · subst h; simp only [↓reduceDIte]
    · simp only [dite_eq_right h]
      have hne : z.val.1.val ≠ p'.val := by
        rw [hz]
        exact fun heq ↦ h (Subtype.ext heq.symm)
      rw [coord_eq_unitDir z p' hne]
      apply Subtype.ext
      simp only [unitDir, hz]

/-! ### Compactness, separation, non-metrizability -/

theorem compactSpace_filippovSet (L : Set ℂ) : CompactSpace (FilippovSet L) :=
  isCompact_iff_compactSpace.mp (isClosed_filippovSet L).isCompact

theorem not_secondCountable_filippovSet {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1)
    (hLunc : ¬L.Countable) : ¬SecondCountableTopology (FilippovSet L) := by
  intro _
  obtain ⟨ℬ, hℬcnt, -, hℬ⟩ := exists_countable_basis (FilippovSet L)
  let W : L → Set (FilippovSet L) := fun p ↦ { z | 0 < (z.val.2 p).val.re }
  have hWo : ∀ p : L, IsOpen (W p) := fun p ↦
    isOpen_lt continuous_const
      (Complex.continuous_re.comp
        (continuous_subtypeVal.comp ((continuous_apply p).comp
          (continuous_snd.comp continuous_subtypeVal))))
  have hxW : ∀ p : L, liftOn hL p oneS1 ∈ W p := fun p ↦ by
    classical
    change 0 < ((if h : p = p then oneS1 else _).val).re
    simp only [↓reduceDIte, oneS1, Complex.one_re, zero_lt_one]
  have hB : ∀ p : L, ∃ B ∈ ℬ, liftOn hL p oneS1 ∈ B ∧ B ⊆ W p := fun p ↦
    hℬ.isOpen_iff.mp (hWo p) _ (hxW p)
  choose B hBmem hxB hBW using hB
  have hBinj : Function.Injective B := by
    intro p₁ p₂ hB12
    by_contra hne
    have h1 : liftOn hL p₁ oneS1 ∈ W p₂ := hBW p₂ (hB12 ▸ hxB p₁)
    have h2 : liftOn hL p₂ oneS1 ∈ W p₁ := hBW p₁ (hB12.symm ▸ hxB p₂)
    have hp12 : p₁.val ≠ p₂.val := fun h ↦ hne (Subtype.ext h)
    have hval1 : ((liftOn hL p₁ oneS1).val.2 p₂).val =
        (p₁.val - p₂.val) / ((‖p₁.val - p₂.val‖ : ℝ) : ℂ) := by
      classical
      change (if h : p₂ = p₁ then oneS1 else unitDir p₂.val p₁.val _).val = _
      rw [dite_eq_right (Ne.symm hne)]
      rfl
    have hval2 : ((liftOn hL p₂ oneS1).val.2 p₁).val =
        (p₂.val - p₁.val) / ((‖p₂.val - p₁.val‖ : ℝ) : ℂ) := by
      classical
      change (if h : p₁ = p₂ then oneS1 else unitDir p₁.val p₂.val _).val = _
      rw [dite_eq_right hne]
      rfl
    change 0 < ((liftOn hL p₁ oneS1).val.2 p₂).val.re at h1
    change 0 < ((liftOn hL p₂ oneS1).val.2 p₁).val.re at h2
    rw [hval1, Complex.div_ofReal_re, Complex.sub_re] at h1
    rw [hval2, Complex.div_ofReal_re, Complex.sub_re] at h2
    have hpos1 : 0 < ‖p₁.val - p₂.val‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hp12)
    have hpos2 : 0 < ‖p₂.val - p₁.val‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hp12.symm)
    have hlt1 : 0 < p₁.val.re - p₂.val.re := (div_pos_iff_of_pos_right hpos1).mp h1
    have hlt2 : 0 < p₂.val.re - p₁.val.re := (div_pos_iff_of_pos_right hpos2).mp h2
    linarith
  have : Countable ℬ := hℬcnt.to_subtype
  have hLcnt : Countable L :=
    Function.Injective.countable (f := fun p : L ↦ (⟨B p, hBmem p⟩ : ℬ))
      (fun p₁ p₂ h ↦ hBinj (congrArg Subtype.val h))
  exact hLunc (countable_coe_iff.mp hLcnt)

/-! ### Open sectors and hereditary Lindelöfness -/

/-- Open sector neighbourhood of `{p} × A` of radius `r` in `FilippovSet L`. -/
def sectorNbhd {L : Set ℂ} (p : L) (A : Set S1) (r : ℝ) : Set (FilippovSet L) :=
  { z | z.val.1.val ∈ Metric.ball p.val r ∧ z.val.2 p ∈ A }

theorem isOpen_sectorNbhd {L : Set ℂ} (p : L) {A : Set S1} (hA : IsOpen A) (r : ℝ) :
    IsOpen (sectorNbhd p A r) :=
  (Metric.isOpen_ball.preimage (continuous_subtypeVal.comp continuous_proj)).inter
    (hA.preimage ((continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)))

/-- The corresponding open Euclidean sector in `ℂ` centred at `p`. -/
def planeSector (p : ℂ) (A : Set S1) (r : ℝ) : Set ℂ :=
  { q : ℂ | q ∈ Metric.ball p r ∧ ∃ h : q ≠ p, unitDir p q h ∈ A }

theorem isOpen_planeSector (p : ℂ) {A : Set S1} (hA : IsOpen A) (r : ℝ) :
    IsOpen (planeSector p A r) := by
  rw [isOpen_iff_mem_nhds]
  intro q ⟨hqB, hqne, hqA⟩
  have hcont : ContinuousAt (fun w : ℂ ↦ (w - p) / ((‖w - p‖ : ℝ) : ℂ)) q := by
    refine (continuousAt_id.sub continuousAt_const).div
      (Complex.continuous_ofReal.continuousAt.comp
        (continuousAt_id.sub continuousAt_const).norm) ?_
    exact Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr hqne))
  obtain ⟨V, hVo, hVA⟩ := isOpen_induced_iff.mp hA
  have hmemV : (q - p) / ((‖q - p‖ : ℝ) : ℂ) ∈ V := by
    have : unitDir p q hqne ∈ Subtype.val ⁻¹' V := hVA ▸ hqA
    exact this
  have hnhds1 : Metric.ball p r ∈ 𝓝 q := Metric.isOpen_ball.mem_nhds hqB
  have hnhds2 : ({p}ᶜ : Set ℂ) ∈ 𝓝 q := isClosed_singleton.isOpen_compl.mem_nhds hqne
  have hnhds3 : (fun w : ℂ ↦ (w - p) / ((‖w - p‖ : ℝ) : ℂ)) ⁻¹' V ∈ 𝓝 q :=
    hcont.preimage_mem_nhds (hVo.mem_nhds hmemV)
  refine Filter.mem_of_superset (Filter.inter_mem hnhds1 (Filter.inter_mem hnhds2 hnhds3)) ?_
  rintro w ⟨hwB, hwne, hwV⟩
  refine ⟨hwB, hwne, ?_⟩
  rw [← hVA]
  exact hwV

theorem mem_sectorNbhd_of_mem_planeSector {L : Set ℂ} {p : L} {A : Set S1} {r : ℝ}
    {z : FilippovSet L} (hz : z.val.1.val ∈ planeSector p.val A r) :
    z ∈ sectorNbhd p A r := by
  obtain ⟨hzB, hzne, hzA⟩ := hz
  refine ⟨hzB, ?_⟩
  rwa [coord_eq_unitDir z p hzne]

theorem planeSector_inter_ball_nonempty {p c : ℂ} {A : Set S1} {r δ : ℝ}
    (hA : A.Nonempty) (hr : 0 < r) (hp : p ∈ Metric.ball c δ) :
    (planeSector p A r ∩ Metric.ball c δ).Nonempty := by
  obtain ⟨u, huA⟩ := hA
  have hpc : dist p c < δ := Metric.mem_ball.mp hp
  let t : ℝ := min (r / 2) ((δ - dist p c) / 2)
  have ht : 0 < t := lt_min (by linarith) (by linarith)
  obtain ⟨hne, hdir⟩ := unitDir_add_smul_pos p u ht
  have hu : ‖u.val‖ = 1 := by simp only [norm_eq_of_mem_sphere]
  refine ⟨p + (t : ℂ) * u.val, ⟨⟨?_, hne, ?_⟩, ?_⟩⟩
  · rw [Metric.mem_ball, dist_eq_norm]
    have hsub : p + (t : ℂ) * u.val - p = (t : ℂ) * u.val := by ring
    rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.le, hu, mul_one]
    exact lt_of_le_of_lt (min_le_left _ _) (by linarith)
  · rw [hdir]; exact huA
  · rw [Metric.mem_ball]
    have hdp : dist (p + (t : ℂ) * u.val) p = t := by
      rw [dist_eq_norm]
      have hsub : p + (t : ℂ) * u.val - p = (t : ℂ) * u.val := by ring
      rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg ht.le, hu, mul_one]
    have htri := dist_triangle (p + (t : ℂ) * u.val) p c
    have htle : t ≤ (δ - dist p c) / 2 := min_le_right _ _
    linarith

/-- Every point `z ∈ W` of an open set `W ⊆ FilippovSet L` has either a disk preimage
neighbourhood (when `proj z ∉ L`) or a sector neighbourhood (when `proj z ∈ L`) inside `W`. -/
theorem exists_basic_nbhd_subset {L : Set ℂ} {W : Set (FilippovSet L)} (hW : IsOpen W)
    {z : FilippovSet L} (hz : z ∈ W) :
    (z.val.1.val ∉ L → ∃ r > 0, proj ⁻¹' (Subtype.val ⁻¹' Metric.ball z.val.1.val r) ⊆ W) ∧
    (∀ p : L, z.val.1.val = p.val →
      ∃ (A : Set S1) (r : ℝ), IsOpen A ∧ z.val.2 p ∈ A ∧ 0 < r ∧ sectorNbhd p A r ⊆ W) := by
  obtain ⟨U, hUo, hUW⟩ := isOpen_induced_iff.mp hW
  have hzU : z.val ∈ U := by rw [← mem_preimage, hUW]; exact hz
  rw [isOpen_prod_iff] at hUo
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hz₁, hz₂, hVsub⟩ := hUo z.val.1 z.val.2 hzU
  obtain ⟨r₀, hr₀, hr₀sub⟩ := Metric.isOpen_iff.mp hV₁o z.val.1 hz₁
  rw [isOpen_pi_iff] at hV₂o
  obtain ⟨I, T, hTo, hTsub⟩ := hV₂o z.val.2 hz₂
  have hother : ∀ p' : L, p' ∈ I → p'.val ≠ z.val.1.val →
      ∃ δ > 0, ∀ q : ℂ, q ∈ Metric.ball z.val.1.val δ →
        ∃ hq : q ≠ p'.val, unitDir p'.val q hq ∈ T p' := by
    intro p' hp'I hne
    have hcont : ContinuousAt
        (fun w : ℂ ↦ (w - p'.val) / ((‖w - p'.val‖ : ℝ) : ℂ)) z.val.1.val := by
      refine (continuousAt_id.sub continuousAt_const).div
        (Complex.continuous_ofReal.continuousAt.comp
          (continuousAt_id.sub continuousAt_const).norm) ?_
      exact Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr (Ne.symm hne)))
    obtain ⟨G, hGo, hGT⟩ := isOpen_induced_iff.mp (hTo p' hp'I).1
    have hzT : z.val.2 p' ∈ T p' := (hTo p' hp'I).2
    have hzG : (z.val.1.val - p'.val) / ((‖z.val.1.val - p'.val‖ : ℝ) : ℂ) ∈ G := by
      have h1 : unitDir p'.val z.val.1.val (Ne.symm hne) ∈ Subtype.val ⁻¹' G := by
        rw [hGT, ← coord_eq_unitDir z p' (Ne.symm hne)]
        exact hzT
      exact h1
    have hnhds : ({p'.val}ᶜ : Set ℂ) ∩
        ((fun w : ℂ ↦ (w - p'.val) / ((‖w - p'.val‖ : ℝ) : ℂ)) ⁻¹' G) ∈ 𝓝 z.val.1.val :=
      Filter.inter_mem (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
        (hcont.preimage_mem_nhds (hGo.mem_nhds hzG))
    obtain ⟨δ, hδ, hδsub⟩ := Metric.mem_nhds_iff.mp hnhds
    refine ⟨δ, hδ, fun q hq ↦ ?_⟩
    obtain ⟨hqne, hqG⟩ := hδsub hq
    refine ⟨hqne, ?_⟩
    rw [← hGT]
    exact hqG
  have hrad : ∀ S : Finset L, (∀ p' ∈ S, p' ∈ I ∧ p'.val ≠ z.val.1.val) →
      ∃ r > 0, r ≤ r₀ ∧ ∀ p' ∈ S, ∀ q : ℂ, q ∈ Metric.ball z.val.1.val r →
        ∃ hq : q ≠ p'.val, unitDir p'.val q hq ∈ T p' := by
    intro S
    classical
    induction S using Finset.induction with
    | empty => intro _; exact ⟨r₀, hr₀, le_rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
    | @insert a S ha ih =>
      intro hS
      obtain ⟨r₁, hr₁, hr₁le, hr₁spec⟩ := ih fun p' hp' ↦ hS p' (Finset.mem_insert_of_mem hp')
      obtain ⟨haI, hane⟩ := hS a (Finset.mem_insert_self a S)
      obtain ⟨δ, hδ, hδspec⟩ := hother a haI hane
      refine ⟨min r₁ δ, lt_min hr₁ hδ, (min_le_left _ _).trans hr₁le, fun p' hp' q hq ↦ ?_⟩
      rcases Finset.mem_insert.mp hp' with rfl | hp'S
      · exact hδspec q (Metric.ball_subset_ball (min_le_right _ _) hq)
      · exact hr₁spec p' hp'S q (Metric.ball_subset_ball (min_le_left _ _) hq)
  constructor
  · intro hznotL
    obtain ⟨r, hr, hrle, hrspec⟩ :=
      hrad I fun p' hp' ↦ ⟨hp', fun h ↦ hznotL (h ▸ p'.property)⟩
    refine ⟨r, hr, fun w hw ↦ ?_⟩
    rw [← hUW]
    refine hVsub (mk_mem_prod (hr₀sub (Metric.ball_subset_ball hrle hw)) (hTsub ?_))
    intro p' hp'
    obtain ⟨hqne, hqT⟩ := hrspec p' hp' w.val.1.val hw
    rwa [coord_eq_unitDir w p' hqne]
  · intro p hzp
    classical
    let S := I.erase p
    obtain ⟨r, hr, hrle, hrspec⟩ := hrad S fun p' hp' ↦ by
      obtain ⟨hp'ne, hp'I⟩ := Finset.mem_erase.mp hp'
      exact ⟨hp'I, fun h ↦ hp'ne (Subtype.ext (h.trans hzp))⟩
    let A : Set S1 := if hp : p ∈ I then T p else Set.univ
    have hAo : IsOpen A := by
      dsimp only [dite_eq_ite, A]; split_ifs with hp
      · exact (hTo p hp).1
      · exact isOpen_univ
    have hzA : z.val.2 p ∈ A := by
      dsimp only [dite_eq_ite, A]; split_ifs with hp
      · exact (hTo p hp).2
      · trivial
    refine ⟨A, r, hAo, hzA, hr, fun w hw ↦ ?_⟩
    have hwB : w.val.1.val ∈ Metric.ball z.val.1.val r := hzp.symm ▸ hw.1
    rw [← hUW]
    refine hVsub (mk_mem_prod (hr₀sub (Metric.ball_subset_ball hrle hwB)) (hTsub ?_))
    intro p' hp'
    by_cases hp'p : p' = p
    · subst hp'p
      have hwA : w.val.2 p' ∈ A := hw.2
      have hp'I : p' ∈ I := Finset.mem_coe.mp hp'
      dsimp only [dite_eq_ite, A] at hwA
      rw [ite_eq_left hp'I] at hwA
      exact hwA
    · obtain ⟨hqne, hqT⟩ := hrspec p' (Finset.mem_erase.mpr ⟨hp'p, hp'⟩) w.val.1.val hwB
      rwa [coord_eq_unitDir w p' hqne]

theorem hereditarilyLindelofSpace_filippovSet (hCH : continuum.{0} = aleph 1) :
    HereditarilyLindelofSpace (FilippovSet (luzinSet hCH)) := by
  classical
  set L := luzinSet hCH
  have hopen_cov : ∀ {ι : Type} (U : ι → Set (FilippovSet L)), (∀ i, IsOpen (U i)) →
      ∃ C : Set ι, C.Countable ∧ (⋃ i ∈ C, U i) = ⋃ i, U i := by
    intro ι U hUo
    obtain ⟨ℬ_S1, hℬS1_cnt, -, hℬS1⟩ := exists_countable_basis S1
    obtain ⟨ℬ_D, hℬD_cnt, -, hℬD⟩ := exists_countable_basis ClosedDisk
    let 𝒟 : Set (Set ClosedDisk) := { B ∈ ℬ_D | ∃ i, proj ⁻¹' B ⊆ U i }
    have h𝒟cnt : 𝒟.Countable := hℬD_cnt.mono fun _ h ↦ h.1
    choose iD hiD using fun B : 𝒟 ↦ B.property.2
    let C₁ : Set ι := range iD
    have hC₁cnt : C₁.Countable := by
      have : Countable 𝒟 := h𝒟cnt.to_subtype
      exact countable_range iD
    let 𝒜 : Set (Set S1) := { A ∈ ℬ_S1 | A.Nonempty }
    have h𝒜cnt : 𝒜.Countable := hℬS1_cnt.mono fun _ h ↦ h.1
    have hpair : ∀ (A : 𝒜) (k : ℕ),
        ∃ C : Set ι, C.Countable ∧
          ∀ p : L, (∃ i, sectorNbhd p A.val (1 / (k + 1 : ℝ)) ⊆ U i) →
            sectorNbhd p A.val (1 / (k + 1 : ℝ)) ⊆ ⋃ i ∈ C, U i := by
      intro A k
      let r : ℝ := 1 / (k + 1 : ℝ)
      have hr : 0 < r := by positivity
      have hAo : IsOpen A.val := hℬS1.isOpen A.property.1
      let M : Set L := { p : L | ∃ i, sectorNbhd p A.val r ⊆ U i }
      choose iM hiM using fun p : M ↦ p.property
      let G : Set ℂ := ⋃ p : M, planeSector p.val.val A.val r
      have hGlin : IsLindelof G := HereditarilyLindelofSpace.isLindelof G
      obtain ⟨C_M, hC_M_cnt, hC_M_cov⟩ :=
        hGlin.elim_countable_subcover (fun p : M ↦ planeSector p.val.val A.val r)
          (fun p ↦ isOpen_planeSector p.val.val hAo r) subset_rfl
      let E : Set ℂ := { q : ℂ | ∃ p : M, p.val.val = q ∧ q ∉ G }
      have hE_nd : IsNowhereDense E := by
        rw [IsNowhereDense]
        ext c
        simp only [mem_empty_iff_false, iff_false]
        intro hc
        obtain ⟨δ, hδ, hδsub⟩ := Metric.isOpen_iff.mp isOpen_interior c hc
        have hball_cl : Metric.ball c δ ⊆ closure E := hδsub.trans interior_subset
        obtain ⟨q, hqE, hqB⟩ :=
          (mem_closure_iff_nhds_basis Metric.nhds_basis_ball).mp
            (hball_cl (Metric.mem_ball_self hδ)) δ hδ
        obtain ⟨p, rfl, _⟩ := hqE
        obtain ⟨w, hwS, hwB⟩ := planeSector_inter_ball_nonempty A.property.2 hr hqB
        have hw_open : IsOpen (planeSector p.val.val A.val r ∩ Metric.ball c δ) :=
          (isOpen_planeSector p.val.val hAo r).inter Metric.isOpen_ball
        have hw_cl : w ∈ closure E := hball_cl hwB
        obtain ⟨e, heI, heE⟩ :=
          (mem_closure_iff_nhds.mp hw_cl) _ (hw_open.mem_nhds ⟨hwS, hwB⟩)
        obtain ⟨_, _, henotG⟩ := heE
        exact henotG (mem_iUnion.mpr ⟨p, heI.1⟩)
      have hE_subL : E ⊆ L := by rintro _ ⟨p, rfl, _⟩; exact p.val.property
      have hE_cnt : E.Countable := by
        have h := luzinSet_countable_inter_isNowhereDense hCH hE_nd
        rwa [inter_eq_right.mpr hE_subL] at h
      let M_rem : Set M := { p : M | p.val.val ∉ G }
      have hM_rem_cnt : M_rem.Countable := by
        have hinj : Function.Injective (fun p : M ↦ p.val.val) :=
          fun p₁ p₂ h ↦ Subtype.ext (Subtype.ext h)
        refine countable_of_injective_of_countable_image hinj.injOn ?_
        refine hE_cnt.mono ?_
        rintro _ ⟨p, hp, rfl⟩
        exact ⟨p, rfl, hp⟩
      let C : Set ι := (iM '' C_M) ∪ (iM '' M_rem)
      refine ⟨C, (hC_M_cnt.image _).union (hM_rem_cnt.image _), fun p hpM ↦ ?_⟩
      let pm : M := ⟨p, hpM⟩
      by_cases hpG : p.val ∈ G
      · intro z hz
        by_cases hzp : z.val.1.val = p.val
        · obtain ⟨p', hp'C, hp'sec⟩ := mem_iUnion₂.mp (hC_M_cov hpG)
          refine mem_iUnion₂.mpr ⟨iM p', Or.inl ⟨p', hp'C, rfl⟩, hiM p' ?_⟩
          exact mem_sectorNbhd_of_mem_planeSector (hzp.symm ▸ hp'sec)
        · have hz_sec : z.val.1.val ∈ planeSector p.val A.val r :=
            ⟨hz.1, hzp, by rw [← coord_eq_unitDir z p hzp]; exact hz.2⟩
          have hzG : z.val.1.val ∈ G := mem_iUnion.mpr ⟨pm, hz_sec⟩
          obtain ⟨p', hp'C, hp'sec⟩ := mem_iUnion₂.mp (hC_M_cov hzG)
          refine mem_iUnion₂.mpr ⟨iM p', Or.inl ⟨p', hp'C, rfl⟩, hiM p' ?_⟩
          exact mem_sectorNbhd_of_mem_planeSector hp'sec
      · refine subset_trans (hiM pm) ?_
        intro z hz
        exact mem_iUnion₂.mpr ⟨iM pm, Or.inr ⟨pm, hpG, rfl⟩, hz⟩
    choose C_Ak hC_Ak_cnt hC_Ak_cov using hpair
    let C : Set ι := C₁ ∪ ⋃ A : 𝒜, ⋃ k : ℕ, C_Ak A k
    have hCcnt : C.Countable := by
      have : Countable 𝒜 := h𝒜cnt.to_subtype
      exact hC₁cnt.union (countable_iUnion fun A ↦ countable_iUnion fun k ↦ hC_Ak_cnt A k)
    refine ⟨C, hCcnt, subset_antisymm (iUnion₂_subset fun i _ ↦ subset_iUnion U i) ?_⟩
    intro z hz
    obtain ⟨i, hzi⟩ := mem_iUnion.mp hz
    have hbasic := exists_basic_nbhd_subset (hUo i) hzi
    by_cases hzL : z.val.1.val ∈ L
    · let p : L := ⟨z.val.1.val, hzL⟩
      obtain ⟨A, r, hAo, hzA, hr, hsub⟩ := hbasic.2 p rfl
      obtain ⟨A₀, hA₀B, hzA₀, hA₀sub⟩ := hℬS1.isOpen_iff.mp hAo _ hzA
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hr
      let A' : 𝒜 := ⟨A₀, hA₀B, ⟨z.val.2 p, hzA₀⟩⟩
      have hsec_sub : sectorNbhd p A'.val (1 / (k + 1 : ℝ)) ⊆ U i := fun w hw ↦
        hsub ⟨Metric.ball_subset_ball hk.le hw.1, hA₀sub hw.2⟩
      have hz_sec : z ∈ sectorNbhd p A'.val (1 / (k + 1 : ℝ)) :=
        ⟨Metric.mem_ball_self (by positivity), hzA₀⟩
      obtain ⟨j, hjC, hzj⟩ := mem_iUnion₂.mp (hC_Ak_cov A' k p ⟨i, hsec_sub⟩ hz_sec)
      exact mem_iUnion₂.mpr ⟨j, Or.inr (mem_iUnion.mpr ⟨A', mem_iUnion.mpr ⟨k, hjC⟩⟩), hzj⟩
    · obtain ⟨r, hr, hsub⟩ := hbasic.1 hzL
      have hBo : IsOpen (Subtype.val ⁻¹' Metric.ball z.val.1.val r : Set ClosedDisk) :=
        Metric.isOpen_ball.preimage continuous_subtypeVal
      obtain ⟨B, hBB, hzB, hBsub⟩ := hℬD.isOpen_iff.mp hBo z.val.1 (Metric.mem_ball_self hr)
      have hB_sub : proj ⁻¹' B ⊆ U i := (preimage_mono hBsub).trans hsub
      let Bd : 𝒟 := ⟨B, hBB, ⟨i, hB_sub⟩⟩
      exact mem_iUnion₂.mpr ⟨iD Bd, Or.inl (mem_range_self Bd), hiD Bd hzB⟩
  exact .of_forall_isOpen fun W _ ↦ isLindelof_iff_countable_subcover.mpr fun U hUo hW ↦ by
    obtain ⟨C, hCcnt, hCeq⟩ := hopen_cov U hUo
    exact ⟨C, hCcnt, hCeq ▸ hW⟩

/-! ### Monotone Cantor-style reparametrisation for a countable subset of `(0, 1)` -/

/-- Helper constructing the left/right jump functions `hL_fn`, `hR_fn` for a countable
`S ⊆ (0, 1)` together with their monotonicity and one-sided approximation properties. -/
private theorem exists_jump_functions {S : Set ℝ} (hS01 : ∀ s ∈ S, 0 < s ∧ s < 1)
    (hScnt : S.Countable) :
    ∃ (M : ℝ) (w : S → ℝ) (hL_fn hR_fn : ℝ → ℝ),
      0 < M ∧
      (∀ s : S, 0 < w s) ∧
      hL_fn 0 = 0 ∧ hR_fn 0 = 0 ∧ hL_fn 1 = M ∧ hR_fn 1 = M ∧
      (∀ t, hL_fn t ≤ hR_fn t) ∧
      (∀ {t₁ t₂}, t₁ < t₂ → hR_fn t₁ < hL_fn t₂) ∧
      (∀ s : S, hR_fn s.val - hL_fn s.val = w s) ∧
      (∀ t₀ ∈ Set.Ioc (0 : ℝ) 1, ∀ ε > 0, ∃ t₁ ∈ Set.Ico (0 : ℝ) t₀, hL_fn t₀ - ε < hL_fn t₁) ∧
      (∀ t₀ ∈ Set.Ico (0 : ℝ) 1, ∀ ε > 0, ∃ t₁ ∈ Set.Ioc t₀ 1, hR_fn t₁ < hR_fn t₀ + ε) := by
  classical
  have : Countable S := hScnt.to_subtype
  obtain ⟨idx, hidx_inj⟩ := Countable.exists_injective_nat S
  let w : S → ℝ := fun s ↦ (1 / 2 : ℝ) ^ (idx s + 1)
  have hw_pos : ∀ s : S, 0 < w s := fun s ↦ by positivity
  have hw_sum : Summable w :=
    (summable_geometric_two.comp_injective Nat.succ_injective).comp_injective hidx_inj
  let ind : (S → Prop) → S → ℝ := fun P s ↦ if P s then w s else 0
  have hsum_ind : ∀ P : S → Prop, Summable (ind P) := fun P ↦
    Summable.of_nonneg_of_le
      (fun s ↦ by dsimp [ind]; by_cases h : P s <;> simp [h, (hw_pos s).le])
      (fun s ↦ by dsimp [ind]; by_cases h : P s <;> simp [h, (hw_pos s).le]) hw_sum
  let hL_fn : ℝ → ℝ := fun t ↦ t + ∑' s : S, ind (fun s ↦ s.val < t) s
  let hR_fn : ℝ → ℝ := fun t ↦ t + ∑' s : S, ind (fun s ↦ s.val ≤ t) s
  let M : ℝ := hR_fn 1
  have hL0 : hL_fn 0 = 0 := by
    simp only [hL_fn, zero_add]
    convert tsum_zero with s
    simp only [not_lt.mpr (hS01 s.val s.property).1.le, ↓reduceIte, ind]
  have hR0 : hR_fn 0 = 0 := by
    simp only [hR_fn, zero_add]
    convert tsum_zero with s
    simp only [not_le.mpr (hS01 s.val s.property).1, ↓reduceIte, ind]
  have hL1 : hL_fn 1 = M := by
    simp only [M, hL_fn, hR_fn]
    congr 1
    refine tsum_congr fun s ↦ ?_
    simp only [(hS01 s.val s.property).2, ↓reduceIte, (hS01 s.val s.property).2.le, ind]
  have hM_pos : 0 < M := by
    have hnn : (0 : ℝ) ≤ ∑' s : S, ind (fun s ↦ s.val ≤ 1) s :=
      tsum_nonneg fun s ↦ by dsimp [ind]; by_cases h : s.val ≤ 1 <;> simp [h, (hw_pos s).le]
    change 0 < 1 + _
    linarith
  have hL_le_R : ∀ t, hL_fn t ≤ hR_fn t := fun t ↦ by
    have hts : (∑' s : S, ind (fun s ↦ s.val < t) s) ≤
        ∑' s : S, ind (fun s ↦ s.val ≤ t) s :=
      (hsum_ind _).tsum_le_tsum (fun s ↦ by
        dsimp only [ind]
        by_cases h1 : s.val < t
        · simp only [h1, ↓reduceIte, h1.le, Std.le_refl]
        · by_cases h2 : s.val ≤ t <;> simp [h1, h2, (hw_pos s).le]) (hsum_ind _)
    change t + _ ≤ t + _
    linarith
  have hR_lt_L : ∀ {t₁ t₂}, t₁ < t₂ → hR_fn t₁ < hL_fn t₂ := fun {t₁ t₂} hlt ↦ by
    have hts : (∑' s : S, ind (fun s ↦ s.val ≤ t₁) s) ≤
        ∑' s : S, ind (fun s ↦ s.val < t₂) s :=
      (hsum_ind _).tsum_le_tsum (fun s ↦ by
        dsimp only [ind]
        by_cases h1 : s.val ≤ t₁
        · simp only [h1, ↓reduceIte, lt_of_le_of_lt h1 hlt, Std.le_refl]
        · by_cases h2 : s.val < t₂ <;> simp [h1, h2, (hw_pos s).le]) (hsum_ind _)
    change t₁ + _ < t₂ + _
    linarith
  have hR_sub_L : ∀ s : S, hR_fn s.val - hL_fn s.val = w s := fun s ↦ by
    have hdiff : hR_fn s.val - hL_fn s.val =
        ∑' s' : S, (ind (fun s' ↦ s'.val ≤ s.val) s' - ind (fun s' ↦ s'.val < s.val) s') := by
      have hts := (hsum_ind (fun s' : S ↦ s'.val ≤ s.val)).tsum_sub
        (hsum_ind (fun s' : S ↦ s'.val < s.val))
      change (s.val + _) - (s.val + _) = _
      linarith
    rw [hdiff, tsum_eq_single s]
    · simp only [Subtype.coe_le_coe, Std.le_refl, ↓reduceIte, Subtype.coe_lt_coe,
        lt_self_iff_false, sub_zero, ind]
    · intro s' hs'
      have hne : s'.val ≠ s.val := fun h ↦ hs' (Subtype.ext h)
      by_cases hlt : s'.val < s.val
      · dsimp only [ind]
        rw [ite_eq_left hlt.le, ite_eq_left hlt, sub_self]
      · have hnle : ¬s'.val ≤ s.val := fun h ↦ hlt (lt_of_le_of_ne h hne)
        dsimp only [ind]
        rw [ite_eq_right hnle, ite_eq_right hlt, sub_self]
  have htail_eps : ∀ ε > 0, ∃ F : Finset S, ∑' s : S, ind (fun s ↦ s ∉ F) s < ε := by
    intro ε hε
    obtain ⟨F, hF⟩ := Metric.tendsto_atTop.mp (hw_sum.hasSum) ε hε
    refine ⟨F, ?_⟩
    have hadd := (hsum_ind (fun s : S ↦ s ∈ F)).tsum_add (hsum_ind (fun s : S ↦ s ∉ F))
    have hsum_eq : (∑' s : S, (ind (fun s ↦ s ∈ F) s + ind (fun s ↦ s ∉ F) s)) = ∑' s : S, w s :=
      tsum_congr fun s ↦ by dsimp [ind]; by_cases hs : s ∈ F <;> simp [hs]
    have hfin : (∑' s : S, ind (fun s ↦ s ∈ F) s) = ∑ s ∈ F, w s := by
      rw [tsum_eq_sum (s := F) (fun s hs ↦ by simp only [hs, ↓reduceIte, ind])]
      exact Finset.sum_congr rfl fun s hs ↦ by simp only [hs, ↓reduceIte, ind]
    have hdist := hF F subset_rfl
    rw [Real.dist_eq, abs_lt] at hdist
    linarith
  refine ⟨M, w, hL_fn, hR_fn, hM_pos, hw_pos, hL0, hR0, hL1, rfl, hL_le_R, hR_lt_L, hR_sub_L,
    ?_, ?_⟩
  · intro t₀ ⟨ht₀0, _⟩ ε hε
    obtain ⟨F, hF⟩ := htail_eps (ε / 2) (by linarith)
    let F_lt := F.filter (fun s : S ↦ s.val < t₀)
    let m₀ : ℝ := if h : F_lt.Nonempty then F_lt.sup' h Subtype.val else 0
    have hm₀_nonneg : 0 ≤ m₀ := by
      dsimp only [m₀]; split_ifs with h
      · obtain ⟨s, hs⟩ := h
        exact le_trans (hS01 s.val s.property).1.le (Finset.le_sup' Subtype.val hs)
      · exact le_rfl
    have hm₀_lt : m₀ < t₀ := by
      dsimp only [m₀]; split_ifs with h
      · exact (Finset.sup'_lt_iff h).mpr fun s hs ↦ (Finset.mem_filter.mp hs).2
      · exact ht₀0
    let t₁ : ℝ := max ((m₀ + t₀) / 2) (t₀ - ε / 2)
    have ht₁_nonneg : 0 ≤ t₁ := le_trans (by linarith) (le_max_left _ _)
    have ht₁_lt : t₁ < t₀ := max_lt (by linarith) (by linarith)
    refine ⟨t₁, ⟨ht₁_nonneg, ht₁_lt⟩, ?_⟩
    have hts_sub := (hsum_ind (fun s : S ↦ s.val < t₀)).tsum_sub
      (hsum_ind (fun s : S ↦ s.val < t₁))
    have hts_le : (∑' s : S, (ind (fun s ↦ s.val < t₀) s - ind (fun s ↦ s.val < t₁) s)) ≤
        ∑' s : S, ind (fun s ↦ s ∉ F) s := by
      refine ((hsum_ind _).sub (hsum_ind _)).tsum_le_tsum (fun s ↦ ?_) (hsum_ind _)
      dsimp only [ind]
      by_cases hsF : s ∈ F
      · simp only [hsF, not_true_eq_false, ↓reduceIte]
        by_cases hst₀ : s.val < t₀
        · have hs_mem : s ∈ F_lt := Finset.mem_filter.mpr ⟨hsF, hst₀⟩
          have hs_le_m₀ : s.val ≤ m₀ := by
            dsimp only [m₀]; rw [dite_eq_left ⟨s, hs_mem⟩]
            exact Finset.le_sup' Subtype.val hs_mem
          have hst₁ : s.val < t₁ := lt_of_le_of_lt hs_le_m₀
            (lt_of_lt_of_le (by linarith) (le_max_left _ _))
          simp only [hst₀, ↓reduceIte, hst₁, sub_self, Std.le_refl]
        · have hst₁ : ¬s.val < t₁ := fun h ↦ hst₀ (h.trans ht₁_lt)
          simp only [hst₀, ↓reduceIte, hst₁, sub_self, Std.le_refl]
      · simp only [hsF, not_false_eq_true, ↓reduceIte]
        by_cases hst₀ : s.val < t₀ <;> by_cases hst₁ : s.val < t₁ <;>
          simp only [hst₀, hst₁, ↓reduceIte] <;> linarith [hw_pos s]
    have ht01 : t₀ - t₁ ≤ ε / 2 := by linarith [le_max_right ((m₀ + t₀) / 2) (t₀ - ε / 2)]
    change t₀ + _ - ε < t₁ + _
    linarith
  · intro t₀ ⟨_, ht₀1⟩ ε hε
    obtain ⟨F, hF⟩ := htail_eps (ε / 2) (by linarith)
    let F_gt := F.filter (fun s : S ↦ t₀ < s.val)
    let m₀ : ℝ := if h : F_gt.Nonempty then F_gt.inf' h Subtype.val else 1
    have hm₀_le : m₀ ≤ 1 := by
      dsimp only [m₀]; split_ifs with h
      · obtain ⟨s, hs⟩ := h
        exact le_trans (Finset.inf'_le Subtype.val hs) (hS01 s.val s.property).2.le
      · exact le_rfl
    have ht₀_lt : t₀ < m₀ := by
      dsimp only [m₀]; split_ifs with h
      · exact (Finset.lt_inf'_iff h).mpr fun s hs ↦ (Finset.mem_filter.mp hs).2
      · exact ht₀1
    let t₁ : ℝ := min ((t₀ + m₀) / 2) (t₀ + ε / 2)
    have ht₁_le : t₁ ≤ 1 := le_trans (min_le_left _ _) (by linarith)
    have ht₀_lt_t₁ : t₀ < t₁ := lt_min (by linarith) (by linarith)
    refine ⟨t₁, ⟨ht₀_lt_t₁, ht₁_le⟩, ?_⟩
    have hts_sub := (hsum_ind (fun s : S ↦ s.val ≤ t₁)).tsum_sub
      (hsum_ind (fun s : S ↦ s.val ≤ t₀))
    have hts_le : (∑' s : S, (ind (fun s ↦ s.val ≤ t₁) s - ind (fun s ↦ s.val ≤ t₀) s)) ≤
        ∑' s : S, ind (fun s ↦ s ∉ F) s := by
      refine ((hsum_ind _).sub (hsum_ind _)).tsum_le_tsum (fun s ↦ ?_) (hsum_ind _)
      dsimp only [ind]
      by_cases hsF : s ∈ F
      · simp only [hsF, not_true_eq_false, ↓reduceIte]
        by_cases hst₀ : s.val ≤ t₀
        · have hst₁ : s.val ≤ t₁ := hst₀.trans ht₀_lt_t₁.le
          simp only [hst₁, ↓reduceIte, hst₀, sub_self, Std.le_refl]
        · have hgt : t₀ < s.val := lt_of_not_ge hst₀
          have hs_mem : s ∈ F_gt := Finset.mem_filter.mpr ⟨hsF, hgt⟩
          have hm₀_le_s : m₀ ≤ s.val := by
            dsimp only [m₀]; rw [dite_eq_left ⟨s, hs_mem⟩]
            exact Finset.inf'_le Subtype.val hs_mem
          have hst₁ : ¬s.val ≤ t₁ := not_le.mpr
            (lt_of_le_of_lt (min_le_left _ _) (by linarith))
          simp only [hst₁, ↓reduceIte, hst₀, sub_self, Std.le_refl]
      · simp only [hsF, not_false_eq_true, ↓reduceIte]
        by_cases hst₁ : s.val ≤ t₁ <;> by_cases hst₀ : s.val ≤ t₀ <;>
          simp only [hst₁, hst₀, ↓reduceIte] <;> linarith [hw_pos s]
    have ht10 : t₁ - t₀ ≤ ε / 2 := by linarith [min_le_right ((t₀ + m₀) / 2) (t₀ + ε / 2)]
    change t₁ + _ < t₀ + _ + ε
    linarith

/-- Given a countable subset `S ⊆ (0, 1)`, there exist `M > 0`, positive weights `w : S → ℝ`,
left/right jump endpoints `hL_fn, hR_fn : ℝ → ℝ`, and a continuous surjection `τ : [0, M] → [0, 1]`
which is constant equal to `s` on `[hL_fn s, hR_fn s]` (of width `w s`) and strictly smaller/larger
outside it. -/
theorem exists_monotone_reparam {S : Set ℝ} (hS01 : ∀ s ∈ S, 0 < s ∧ s < 1) (hScnt : S.Countable) :
    ∃ (M : ℝ) (w : S → ℝ) (hL_fn hR_fn τ : ℝ → ℝ),
      0 < M ∧
      (∀ s : S, 0 < w s) ∧
      (∀ s : S, hR_fn s.val - hL_fn s.val = w s) ∧
      τ 0 = 0 ∧ τ M = 1 ∧
      (∀ x ∈ Set.Icc 0 M, τ x ∈ Set.Icc (0 : ℝ) 1) ∧
      (∀ x, 0 < x → x < M → 0 < τ x ∧ τ x < 1) ∧
      (∀ x ∈ Set.Icc 0 M, ∀ s : S, x < hL_fn s.val → τ x < s.val) ∧
      (∀ x ∈ Set.Icc 0 M, ∀ s : S, hR_fn s.val < x → s.val < τ x) ∧
      (∀ x ∈ Set.Icc 0 M, ∀ s : S, hL_fn s.val ≤ x → x ≤ hR_fn s.val → τ x = s.val) ∧
      ContinuousOn τ (Set.Icc 0 M) := by
  obtain ⟨M, w, hL_fn, hR_fn, hM_pos, hw_pos, hL0, hR0, hL1, hR1, hL_le_R, hR_lt_L,
      hR_sub_L, hL_left_approx, hR_right_approx⟩ := exists_jump_functions hS01 hScnt
  have hL_strictMono : StrictMono hL_fn := fun _ _ hlt ↦
    lt_of_le_of_lt (hL_le_R _) (hR_lt_L hlt)
  let τ : ℝ → ℝ := fun x ↦ sSup { t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x }
  have hτ_ne : ∀ {x}, 0 ≤ x → ({ t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x }).Nonempty :=
    fun hx ↦ ⟨0, ⟨⟨le_rfl, zero_le_one⟩, hL0.symm ▸ hx⟩⟩
  have hτ_bdd : ∀ x, BddAbove { t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x } :=
    fun _ ↦ ⟨1, fun _ ht ↦ ht.1.2⟩
  have hτ_mem_Icc : ∀ x ∈ Set.Icc 0 M, τ x ∈ Set.Icc (0 : ℝ) 1 := fun x hx ↦
    ⟨le_csSup (hτ_bdd x) ⟨⟨le_rfl, zero_le_one⟩, hL0.symm ▸ hx.1⟩,
     csSup_le (hτ_ne hx.1) fun _ ht ↦ ht.1.2⟩
  have hτ_lt_iff : ∀ {x}, x ∈ Set.Icc 0 M → ∀ {t₀}, t₀ ∈ Set.Icc (0 : ℝ) 1 →
      (τ x < t₀ ↔ x < hL_fn t₀) := by
    intro x hx t₀ ht₀
    constructor
    · intro hlt
      by_contra hge
      exact not_lt.mpr (le_csSup (hτ_bdd x) ⟨ht₀, not_lt.mp hge⟩) hlt
    · intro hlt
      have ht₀0 : 0 < t₀ := lt_of_le_of_ne ht₀.1 (fun h0 ↦ by
        rw [← h0, hL0] at hlt; linarith [hx.1])
      obtain ⟨t₁, ⟨_, ht₁_lt⟩, ht₁_approx⟩ :=
        hL_left_approx t₀ ⟨ht₀0, ht₀.2⟩ (hL_fn t₀ - x) (by linarith)
      have hle : τ x ≤ t₁ := csSup_le (hτ_ne hx.1) fun t ht ↦ by
        by_contra hgt
        have h1 : hL_fn t₁ < hL_fn t := hL_strictMono (lt_of_not_ge hgt)
        linarith [ht.2]
      exact lt_of_le_of_lt hle ht₁_lt
  have hlt_τ_iff : ∀ {x}, x ∈ Set.Icc 0 M → ∀ {t₀}, t₀ ∈ Set.Icc (0 : ℝ) 1 →
      (t₀ < τ x ↔ hR_fn t₀ < x) := by
    intro x hx t₀ ht₀
    constructor
    · intro hlt
      obtain ⟨t, ht, ht₀t⟩ := (lt_csSup_iff (hτ_bdd x) (hτ_ne hx.1)).mp hlt
      exact lt_of_lt_of_le (hR_lt_L ht₀t) ht.2
    · intro hlt
      have ht₀1 : t₀ < 1 := lt_of_le_of_ne ht₀.2 (fun h1 ↦ by
        rw [h1] at hlt; linarith [hx.2])
      obtain ⟨t₁, ⟨ht₀_lt_t₁, ht₁_le⟩, ht₁_approx⟩ :=
        hR_right_approx t₀ ⟨ht₀.1, ht₀1⟩ (x - hR_fn t₀) (by linarith)
      have ht₁_mem : t₁ ∈ { t : ℝ | t ∈ Set.Icc (0 : ℝ) 1 ∧ hL_fn t ≤ x } :=
        ⟨⟨le_trans ht₀.1 ht₀_lt_t₁.le, ht₁_le⟩, le_trans (hL_le_R t₁) (by linarith)⟩
      exact lt_of_lt_of_le ht₀_lt_t₁ (le_csSup (hτ_bdd x) ht₁_mem)
  have hτ_0 : τ 0 = 0 := by
    refine le_antisymm ?_ (hτ_mem_Icc 0 ⟨le_rfl, hM_pos.le⟩).1
    by_contra hpos
    have := (hlt_τ_iff ⟨le_rfl, hM_pos.le⟩ ⟨le_rfl, zero_le_one⟩).mp (lt_of_not_ge hpos)
    linarith [hR0]
  have hτ_M : τ M = 1 := by
    refine le_antisymm (hτ_mem_Icc M ⟨hM_pos.le, le_rfl⟩).2 ?_
    by_contra hlt
    have := (hτ_lt_iff ⟨hM_pos.le, le_rfl⟩ ⟨zero_le_one, le_rfl⟩).mp (lt_of_not_ge hlt)
    linarith [hL1]
  have hτ_open : ∀ x, 0 < x → x < M → 0 < τ x ∧ τ x < 1 := fun x hx0 hxM ↦
    ⟨(hlt_τ_iff ⟨hx0.le, hxM.le⟩ ⟨le_rfl, zero_le_one⟩).mpr (by linarith [hR0]),
     (hτ_lt_iff ⟨hx0.le, hxM.le⟩ ⟨zero_le_one, le_rfl⟩).mpr (by linarith [hL1])⟩
  have hτ_cont : ContinuousOn τ (Set.Icc 0 M) := by
    rw [Metric.continuousOn_iff]
    intro x hx ε hε
    have ht₀ : τ x ∈ Set.Icc (0 : ℝ) 1 := hτ_mem_Icc x hx
    have hlow : ∃ δ₁ > 0, ∀ y ∈ Set.Icc 0 M, x - δ₁ < y → τ x - ε < τ y := by
      by_cases h0 : τ x - ε / 2 ≤ 0
      · exact ⟨1, zero_lt_one, fun y hy _ ↦ by linarith [(hτ_mem_Icc y hy).1]⟩
      · have hpos : 0 < τ x - ε / 2 := lt_of_not_ge h0
        have hmem : τ x - ε / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨hpos.le, by linarith [ht₀.2]⟩
        have hRlt : hR_fn (τ x - ε / 2) < x := (hlt_τ_iff hx hmem).mp (by linarith)
        refine ⟨x - hR_fn (τ x - ε / 2), by linarith, fun y hy hylt ↦ ?_⟩
        have hygt : τ x - ε / 2 < τ y := (hlt_τ_iff hy hmem).mpr (by linarith)
        linarith
    have hhigh : ∃ δ₂ > 0, ∀ y ∈ Set.Icc 0 M, y < x + δ₂ → τ y < τ x + ε := by
      by_cases h1 : 1 ≤ τ x + ε / 2
      · exact ⟨1, zero_lt_one, fun y hy _ ↦ by linarith [(hτ_mem_Icc y hy).2]⟩
      · have hlt1 : τ x + ε / 2 < 1 := lt_of_not_ge h1
        have hmem : τ x + ε / 2 ∈ Set.Icc (0 : ℝ) 1 := ⟨by linarith [ht₀.1], hlt1.le⟩
        have hxlt : x < hL_fn (τ x + ε / 2) := (hτ_lt_iff hx hmem).mp (by linarith)
        refine ⟨hL_fn (τ x + ε / 2) - x, by linarith, fun y hy hylt ↦ ?_⟩
        have hylt' : τ y < τ x + ε / 2 := (hτ_lt_iff hy hmem).mpr (by linarith)
        linarith
    obtain ⟨δ₁, hδ₁, hlow_spec⟩ := hlow
    obtain ⟨δ₂, hδ₂, hhigh_spec⟩ := hhigh
    refine ⟨min δ₁ δ₂, lt_min hδ₁ hδ₂, fun y hy hydist ↦ ?_⟩
    rw [Real.dist_eq, abs_lt] at hydist ⊢
    exact ⟨by linarith [hlow_spec y hy (by linarith [min_le_left δ₁ δ₂])],
           by linarith [hhigh_spec y hy (by linarith [min_le_right δ₁ δ₂])]⟩
  refine ⟨M, w, hL_fn, hR_fn, τ, hM_pos, hw_pos, hR_sub_L, hτ_0, hτ_M, hτ_mem_Icc, hτ_open,
    fun x hx s hlt ↦
      (hτ_lt_iff hx ⟨(hS01 s.val s.property).1.le, (hS01 s.val s.property).2.le⟩).mpr hlt,
    fun x hx s hgt ↦
      (hlt_τ_iff hx ⟨(hS01 s.val s.property).1.le, (hS01 s.val s.property).2.le⟩).mpr hgt,
    fun x hx s hle1 hle2 ↦ ?_, hτ_cont⟩
  have hsIcc : s.val ∈ Set.Icc (0 : ℝ) 1 :=
    ⟨(hS01 s.val s.property).1.le, (hS01 s.val s.property).2.le⟩
  refine le_antisymm ?_ ?_
  · by_contra hgt'
    have := (hlt_τ_iff hx hsIcc).mp (lt_of_not_ge hgt')
    linarith
  · by_contra hlt'
    have := (hτ_lt_iff hx hsIcc).mp (lt_of_not_ge hlt')
    linarith

/-! ### Lifted straight-line segments and path/local path connectedness -/

/-- A straight line segment in `ℂ` is nowhere dense in `ℂ`. -/
theorem isNowhereDense_segment (a b : ℂ) : IsNowhereDense (segment ℝ a b) := by
  have hcl : IsClosed (segment ℝ a b) := by
    rw [segment_eq_image]
    have hcont : Continuous (fun t : ℝ ↦ (1 - t) • a + t • b) :=
      ((continuous_const.sub continuous_id).smul continuous_const).add
        (continuous_id.smul continuous_const)
    exact (isCompact_Icc.image hcont).isClosed
  rw [IsNowhereDense, hcl.closure_eq]
  ext z
  simp only [mem_empty_iff_false, iff_false]
  intro hz
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp isOpen_interior z hz
  have hsub : Metric.ball z ε ⊆ segment ℝ a b := hball.trans interior_subset
  by_cases hab : a = b
  · subst hab
    have hmem : z + ((ε / 2 : ℝ) : ℂ) ∈ segment ℝ a a := by
      apply hsub
      rw [Metric.mem_ball, dist_eq_norm]
      have h1 : z + ((ε / 2 : ℝ) : ℂ) - z = ((ε / 2 : ℝ) : ℂ) := by ring
      rw [h1, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
      linarith
    have hzmem : z ∈ segment ℝ a a := hsub (Metric.mem_ball_self hε)
    rw [segment_same, mem_singleton_iff] at hmem hzmem
    rw [hzmem] at hmem
    have : ((ε / 2 : ℝ) : ℂ) = 0 := by linear_combination hmem
    have : ε / 2 = 0 := Complex.ofReal_eq_zero.mp this
    linarith
  · let u : ℂ := (b - a) / ((‖b - a‖ : ℝ) : ℂ)
    have hu : ‖u‖ = 1 := by
      rw [norm_div, Complex.norm_real, Real.norm_of_nonneg (norm_nonneg _)]
      exact div_self (norm_ne_zero_iff.mpr (sub_ne_zero.mpr (Ne.symm hab)))
    let w : ℂ := z + ((ε / 2 : ℝ) : ℂ) * Complex.I * u
    have hw_mem : w ∈ segment ℝ a b := by
      apply hsub
      rw [Metric.mem_ball, dist_eq_norm]
      have h1 : w - z = ((ε / 2 : ℝ) : ℂ) * Complex.I * u := by simp only [Complex.ofReal_div,
          Complex.ofReal_ofNat, add_sub_cancel_left, w]
      rw [h1, norm_mul, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith),
        Complex.norm_I, hu, mul_one, mul_one]
      linarith
    have hz_mem : z ∈ segment ℝ a b := hsub (Metric.mem_ball_self hε)
    rw [segment_eq_image] at hw_mem hz_mem
    obtain ⟨t₁, _, ht₁⟩ := hz_mem
    obtain ⟨t₂, _, ht₂⟩ := hw_mem
    have hdiff : w - z = ((t₂ - t₁ : ℝ) : ℂ) * (b - a) := by
      rw [← ht₁, ← ht₂]
      simp only [Complex.real_smul, Complex.ofReal_sub]
      ring
    have hne : ((‖b - a‖ : ℝ) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr (Ne.symm hab)))
    have hba : b - a = ((‖b - a‖ : ℝ) : ℂ) * u := by
      simp only [mul_div_cancel₀ _ hne, u]
    have hune : u ≠ 0 := by intro h0; rw [h0, norm_zero] at hu; norm_num at hu
    have hmul : (((ε / 2 : ℝ) : ℂ) * Complex.I) * u =
        (((t₂ - t₁ : ℝ) : ℂ) * ((‖b - a‖ : ℝ) : ℂ)) * u := by
      calc (((ε / 2 : ℝ) : ℂ) * Complex.I) * u = w - z := by simp only [Complex.ofReal_div,
          Complex.ofReal_ofNat, add_sub_cancel_left, w]
        _ = ((t₂ - t₁ : ℝ) : ℂ) * (b - a) := hdiff
        _ = ((t₂ - t₁ : ℝ) : ℂ) * (((‖b - a‖ : ℝ) : ℂ) * u) :=
          congrArg (((t₂ - t₁ : ℝ) : ℂ) * ·) hba
        _ = (((t₂ - t₁ : ℝ) : ℂ) * ((‖b - a‖ : ℝ) : ℂ)) * u := by ring
    have heq := mul_right_cancel₀ hune hmul
    have him := congrArg Complex.im heq
    have hleft_im : ((((ε / 2 : ℝ) : ℂ) * Complex.I)).im = ε / 2 := by
      simp only [Complex.ofReal_div, Complex.ofReal_ofNat, Complex.mul_im, Complex.div_ofNat_re,
          Complex.ofReal_re, Complex.I_im, mul_one, Complex.div_ofNat_im, Complex.ofReal_im,
          zero_div, Complex.I_re, mul_zero, add_zero]
    have hright_im : (((t₂ - t₁ : ℝ) : ℂ) * ((‖b - a‖ : ℝ) : ℂ)).im = 0 := by
      rw [← Complex.ofReal_mul, Complex.ofReal_im]
    rw [hleft_im, hright_im] at him
    linarith

/-- Parametrised lift of the straight line segment `[a, b]` into `FilippovSet L`, assuming `L`
meets `segment ℝ a.val b.val` countably. -/
theorem exists_lifted_segment {L : Set ℂ} {a b : ClosedDisk} (hab : a ≠ b)
    (hcnt : (L ∩ segment ℝ a.val b.val).Countable) :
    ∃ γ : C(unitInterval, FilippovSet L),
      (γ 0).val.1 = a ∧
      (γ 1).val.1 = b ∧
      (∀ p : L, a.val = p.val →
        (γ 0).val.2 p = unitDir a.val b.val (Subtype.coe_ne_coe.mpr hab.symm)) ∧
      (∀ p : L, b.val = p.val →
        (γ 1).val.2 p = unitDir b.val a.val (Subtype.coe_ne_coe.mpr hab)) ∧
      (∀ t : unitInterval, (γ t).val.1.val ∈ segment ℝ a.val b.val) ∧
      (∀ t : unitInterval, 0 < (t : ℝ) → (t : ℝ) < 1 →
        (γ t).val.1.val ∈ openSegment ℝ a.val b.val) := by
  classical
  have hab_val : a.val ≠ b.val := Subtype.coe_ne_coe.mpr hab
  let u : S1 := unitDir a.val b.val hab_val.symm
  let segPt : ℝ → ℂ := fun t ↦ (1 - t) • a.val + t • b.val
  have hseg_inj : Function.Injective segPt := by
    intro t₁ t₂ h
    have hdiff : ((t₂ - t₁ : ℝ) : ℂ) * (b.val - a.val) = 0 := by
      simp only [segPt, Complex.real_smul, Complex.ofReal_sub] at h ⊢
      linear_combination -h
    rcases mul_eq_zero.mp hdiff with ht | hba
    · linarith [Complex.ofReal_eq_zero.mp ht]
    · exact (hab_val (sub_eq_zero.mp hba).symm).elim
  let S : Set ℝ := { t : ℝ | 0 < t ∧ t < 1 ∧ segPt t ∈ L }
  have hScnt : S.Countable := by
    refine countable_of_injective_of_countable_image hseg_inj.injOn ?_
    refine hcnt.mono ?_
    rintro _ ⟨t, ⟨ht0, ht1, htL⟩, rfl⟩
    exact ⟨htL, segment_eq_image (𝕜 := ℝ) (x := a.val) (y := b.val) ▸
      ⟨t, ⟨ht0.le, ht1.le⟩, rfl⟩⟩
  obtain ⟨M, w, hL_fn, hR_fn, τ, hM_pos, hw_pos, hR_sub_L, hτ_0, hτ_M,
      hτ_mem_Icc, hτ_open, hτ_lt, hτ_gt, hτ_eq, hτ_cont⟩ :=
    exists_monotone_reparam (S := S) (fun _ h ↦ ⟨h.1, h.2.1⟩) hScnt
  let xOf : unitInterval → ℝ := fun t ↦ M * (t : ℝ)
  have hxOf_mem : ∀ t : unitInterval, xOf t ∈ Set.Icc 0 M := fun t ↦
    ⟨mul_nonneg hM_pos.le t.property.1, by nlinarith [t.property.2, hM_pos]⟩
  have hxOf_cont : Continuous xOf := continuous_const.mul continuous_subtypeVal
  let tauU : unitInterval → ℝ := fun t ↦ τ (xOf t)
  have htauU_cont : Continuous tauU := hτ_cont.comp_continuous hxOf_cont hxOf_mem
  have htauU_mem : ∀ t : unitInterval, tauU t ∈ Set.Icc (0 : ℝ) 1 :=
    fun t ↦ hτ_mem_Icc (xOf t) (hxOf_mem t)
  let qU : unitInterval → ClosedDisk := fun t ↦
    ⟨segPt (tauU t), by
      have hconv : Convex ℝ (Metric.closedBall (0 : ℂ) 1) := convex_closedBall 0 1
      have hmem := htauU_mem t
      exact hconv a.property b.property (sub_nonneg.mpr hmem.2) hmem.1 (by ring)⟩
  have hqU_cont : Continuous qU := by
    refine Continuous.subtype_mk ?_ _
    exact ((continuous_const.sub htauU_cont).smul continuous_const).add
      (htauU_cont.smul continuous_const)
  have hnegU_mem : (-u.val) ∈ Metric.sphere (0 : ℂ) 1 := by simp
  let negU : S1 := ⟨-u.val, hnegU_mem⟩
  have hnegU_eq : negU = unitDir b.val a.val hab_val := by
    refine unitDir_eq_of_eq hab_val ?_
    have hnorm : ‖a.val - b.val‖ = ‖b.val - a.val‖ := norm_sub_rev _ _
    have hne : ((‖b.val - a.val‖ : ℝ) : ℂ) ≠ 0 :=
      Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr hab_val.symm))
    simp only [negU, u, unitDir_val, hnorm]
    rw [mul_neg, mul_div_cancel₀ _ hne]
    ring
  have hseg_sub : ∀ t s : ℝ, segPt t - segPt s = ((t - s : ℝ) : ℂ) * (b.val - a.val) := by
    intro t s
    simp only [segPt, Complex.real_smul, Complex.ofReal_sub]
    ring
  let ω : L → unitInterval → S1 := fun p t ↦
    if _ : p.val = a.val then u
    else if _ : p.val = b.val then negU
    else if hp : ∃ s : S, segPt s.val = p.val then
      let s := hp.choose
      let θ : ℝ := Real.pi * max 0 (min 1 ((xOf t - hL_fn s.val) / w s))
      ⟨(-u.val) * Complex.exp ((θ : ℂ) * Complex.I), by
        rw [Metric.mem_sphere, dist_zero_right, norm_mul, norm_neg,
          Complex.norm_exp_ofReal_mul_I, mul_one]
        simp only [norm_eq_of_mem_sphere]⟩
    else
      unitDir p.val (qU t).val (fun heq ↦ by
        have hmem := htauU_mem t
        have heq' : segPt (tauU t) = p.val := heq
        rcases eq_or_lt_of_le hmem.1 with h0 | h0
        · apply ‹p.val ≠ a.val›
          rw [← heq']; simp [segPt, ← h0]
        · rcases eq_or_lt_of_le hmem.2 with h1 | h1
          · apply ‹p.val ≠ b.val›
            rw [← heq']; simp [segPt, h1]
          · exact ‹¬∃ s : S, segPt s.val = p.val›
              ⟨⟨tauU t, h0, h1, heq'.symm ▸ p.property⟩, heq'⟩)
  have hω_cont : ∀ p : L, Continuous (ω p) := fun p ↦ by
    dsimp only [ω]
    split_ifs with hpa hpb hp
    · exact continuous_const
    · exact continuous_const
    · refine Continuous.subtype_mk ?_ _
      refine continuous_const.mul (Complex.continuous_exp.comp ?_)
      refine (Complex.continuous_ofReal.comp ?_).mul continuous_const
      refine continuous_const.mul (continuous_const.max (continuous_const.min ?_))
      exact (hxOf_cont.sub continuous_const).div_const _
    · refine Continuous.subtype_mk ?_ _
      refine ((continuous_subtypeVal.comp hqU_cont).sub continuous_const).div
        (Complex.continuous_ofReal.comp
          ((continuous_subtypeVal.comp hqU_cont).sub continuous_const).norm) ?_
      intro t
      refine Complex.ofReal_ne_zero.mpr (norm_ne_zero_iff.mpr (sub_ne_zero.mpr ?_))
      intro heq
      have hmem := htauU_mem t
      have heq' : segPt (tauU t) = p.val := heq
      rcases eq_or_lt_of_le hmem.1 with h0 | h0
      · exact hpa (by rw [← heq']; simp [segPt, ← h0])
      · rcases eq_or_lt_of_le hmem.2 with h1 | h1
        · exact hpb (by rw [← heq']; simp [segPt, h1])
        · exact hp ⟨⟨tauU t, h0, h1, heq'.symm ▸ p.property⟩, heq'⟩
  have hγ_mem : ∀ t : unitInterval, (qU t, fun p ↦ ω p t) ∈ FilippovSet L := fun t p ↦ by
    dsimp only [ω]
    split_ifs with hpa hpb hp
    · rw [hpa]
      have hsub : (qU t).val - a.val = ((tauU t : ℝ) : ℂ) * (b.val - a.val) := by
        simpa [qU, segPt] using hseg_sub (tauU t) 0
      rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg (htauU_mem t).1,
        Complex.ofReal_mul, mul_assoc, norm_mul_unitDir a.val b.val hab_val.symm]
    · rw [hpb]
      have hsub : (qU t).val - b.val = ((tauU t - 1 : ℝ) : ℂ) * (b.val - a.val) := by
        simpa [qU, segPt] using hseg_sub (tauU t) 1
      have hnorm : ‖(qU t).val - b.val‖ = (1 - tauU t) * ‖b.val - a.val‖ := by
        rw [hsub, norm_mul, Complex.norm_real, Real.norm_eq_abs,
          abs_of_nonpos (by linarith [(htauU_mem t).2]), neg_sub]
      rw [hnorm, Complex.ofReal_mul, mul_assoc]
      change ((1 - tauU t : ℝ) : ℂ) * (((‖b.val - a.val‖ : ℝ) : ℂ) * (-u.val)) = _
      rw [mul_neg, norm_mul_unitDir a.val b.val hab_val.symm, hsub]
      simp only [Complex.ofReal_sub, Complex.ofReal_one]
      ring
    · set s : S := hp.choose
      have hs_eq : segPt s.val = p.val := hp.choose_spec
      rw [← hs_eq]
      have hsub : (qU t).val - segPt s.val = ((tauU t - s.val : ℝ) : ℂ) * (b.val - a.val) :=
        hseg_sub (tauU t) s.val
      rcases lt_trichotomy (xOf t) (hL_fn s.val) with hlt | heq | hgt
      · have hτlt : tauU t < s.val := hτ_lt (xOf t) (hxOf_mem t) s hlt
        have hdiv_nonpos : (xOf t - hL_fn s.val) / w s ≤ 0 :=
          div_nonpos_of_nonpos_of_nonneg (by linarith) (hw_pos s).le
        have hclamp : max (0 : ℝ) (min 1 ((xOf t - hL_fn s.val) / w s)) = 0 := by
          rw [min_eq_right (by linarith), max_eq_left hdiv_nonpos]
        have hnorm : ‖(qU t).val - segPt s.val‖ = (s.val - tauU t) * ‖b.val - a.val‖ := by
          rw [hsub, norm_mul, Complex.norm_real, Real.norm_eq_abs,
            abs_of_nonpos (by linarith), neg_sub]
        dsimp only
        rw [hclamp, mul_zero, Complex.ofReal_zero, zero_mul, Complex.exp_zero, mul_one,
          hnorm, Complex.ofReal_mul, mul_assoc, mul_neg,
          norm_mul_unitDir a.val b.val hab_val.symm, hsub]
        simp only [Complex.ofReal_sub]
        ring
      · have hτeq : tauU t = s.val :=
          hτ_eq (xOf t) (hxOf_mem t) s heq.ge (by linarith [hR_sub_L s, hw_pos s])
        simp [qU, hτeq]
      · by_cases hleR : xOf t ≤ hR_fn s.val
        · have hτeq : tauU t = s.val := hτ_eq (xOf t) (hxOf_mem t) s hgt.le hleR
          simp [qU, hτeq]
        · have hgtR : hR_fn s.val < xOf t := lt_of_not_ge hleR
          have hτgt : s.val < tauU t := hτ_gt (xOf t) (hxOf_mem t) s hgtR
          have hdiv_ge : 1 ≤ (xOf t - hL_fn s.val) / w s := by
            rw [one_le_div (hw_pos s)]
            linarith [hR_sub_L s]
          have hclamp : max (0 : ℝ) (min 1 ((xOf t - hL_fn s.val) / w s)) = 1 := by
            rw [min_eq_left hdiv_ge, max_eq_right zero_le_one]
          have hnorm : ‖(qU t).val - segPt s.val‖ = (tauU t - s.val) * ‖b.val - a.val‖ := by
            rw [hsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg (by linarith)]
          dsimp only
          rw [hclamp, mul_one, Complex.exp_pi_mul_I, mul_neg_one, neg_neg,
            hnorm, Complex.ofReal_mul, mul_assoc,
            norm_mul_unitDir a.val b.val hab_val.symm, hsub]
    · exact norm_mul_unitDir p.val (qU t).val _
  let γ : C(unitInterval, FilippovSet L) :=
    ⟨fun t ↦ ⟨(qU t, fun p ↦ ω p t), hγ_mem t⟩,
     Continuous.subtype_mk (hqU_cont.prodMk (continuous_pi hω_cont)) _⟩
  refine ⟨γ, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · apply Subtype.ext
    change segPt (τ (M * (0 : ℝ))) = a.val
    simp [hτ_0, segPt]
  · apply Subtype.ext
    change segPt (τ (M * (1 : ℝ))) = b.val
    simp [hτ_M, segPt]
  · intro p hpa
    change ω p 0 = u
    dsimp only [ω]
    rw [dite_eq_left hpa.symm]
  · intro p hpb
    change ω p 1 = unitDir b.val a.val hab_val
    dsimp only [ω]
    rw [dite_eq_right (fun h ↦ hab_val (hpb.trans h).symm), dite_eq_left hpb.symm, hnegU_eq]
  · intro t
    rw [segment_eq_image]
    exact ⟨tauU t, htauU_mem t, rfl⟩
  · intro t ht0 ht1
    rw [openSegment_eq_image]
    have hx0 : 0 < xOf t := mul_pos hM_pos ht0
    have hxM : xOf t < M := by nlinarith [hM_pos]
    exact ⟨tauU t, hτ_open (xOf t) hx0 hxM, rfl⟩

/-- Every fibre `{p} × S1` embeds continuously into `FilippovSet L`. -/
theorem continuous_liftOn {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) (p : L) :
    Continuous (liftOn hL p) := by
  classical
  refine Continuous.subtype_mk (continuous_const.prodMk (continuous_pi fun p' ↦ ?_)) _
  change Continuous (fun u : S1 ↦ if h : p' = p then u
    else unitDir p'.val p.val (fun heq ↦ h (Subtype.ext heq.symm)))
  by_cases h : p' = p
  · subst h
    simp only [↓reduceDIte]
    exact continuous_id
  · simp only [dite_eq_right h]
    exact continuous_const

/-- `S1` is path-connected. -/
theorem pathConnectedSpace_S1 : PathConnectedSpace S1 := by
  let f : ℝ → S1 := fun t ↦
    ⟨Complex.exp ((t : ℂ) * Complex.I), by
      rw [Metric.mem_sphere, dist_zero_right, Complex.norm_exp_ofReal_mul_I]⟩
  have hsurj : Function.Surjective f := by
    intro u
    refine ⟨Complex.arg u.val, Subtype.ext ?_⟩
    have hu : ‖u.val‖ = 1 := by simp only [norm_eq_of_mem_sphere]
    have := Complex.norm_mul_exp_arg_mul_I u.val
    rw [hu, Complex.ofReal_one, one_mul] at this
    exact this
  have hcont : Continuous f :=
    Continuous.subtype_mk
      (Complex.continuous_exp.comp (Complex.continuous_ofReal.mul continuous_const)) _
  rw [pathConnectedSpace_iff_univ, ← hsurj.range_eq, ← image_univ]
  exact isPathConnected_univ.image' hcont.continuousOn

/-- Small open arcs around any `u ∈ S1` form a path-connected neighbourhood basis. -/
theorem exists_open_pathConnected_arc {u : S1} {A : Set S1} (hAo : IsOpen A) (huA : u ∈ A) :
    ∃ A₀ : Set S1, IsOpen A₀ ∧ u ∈ A₀ ∧ A₀ ⊆ A ∧ IsPathConnected A₀ := by
  let rot : ℝ → S1 := fun t ↦
    ⟨u.val * Complex.exp ((t : ℂ) * Complex.I), by
      rw [Metric.mem_sphere, dist_zero_right, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one]
      simp only [norm_eq_of_mem_sphere]⟩
  have hrot_cont : Continuous rot := Continuous.subtype_mk
    (continuous_const.mul (Complex.continuous_exp.comp
      (Complex.continuous_ofReal.mul continuous_const))) _
  have hrot0 : rot 0 = u := Subtype.ext (by simp [rot])
  have hpre_open : IsOpen (rot ⁻¹' A) := hAo.preimage hrot_cont
  obtain ⟨α, hαpos, hαsub⟩ := Metric.isOpen_iff.mp hpre_open 0 (by simpa [hrot0] using huA)
  let δ : ℝ := min α (Real.pi / 2)
  have hδpos : 0 < δ := lt_min hαpos (by positivity)
  have hδ_le_α : δ ≤ α := min_le_left _ _
  have hδ_lt_pi : δ < Real.pi := lt_of_le_of_lt (min_le_right _ _) (by linarith [Real.pi_pos])
  let A₀ : Set S1 := rot '' Set.Ioo (-δ) δ
  have hA₀_eq : A₀ = { v : S1 | Real.cos δ < (v.val * star u.val).re } := by
    have hu_norm : ‖u.val‖ = 1 := by simp only [norm_eq_of_mem_sphere]
    have hu_mul : u.val * star u.val = 1 := by
      rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, hu_norm]
      simp only [one_pow, Complex.ofReal_one]
    ext v
    constructor
    · rintro ⟨t, ⟨ht1, ht2⟩, rfl⟩
      change Real.cos δ < ((u.val * Complex.exp ((t : ℂ) * Complex.I)) * star u.val).re
      have hmul : (u.val * Complex.exp ((t : ℂ) * Complex.I)) * star u.val =
          Complex.exp ((t : ℂ) * Complex.I) := by
        calc (u.val * Complex.exp ((t : ℂ) * Complex.I)) * star u.val
            = (u.val * star u.val) * Complex.exp ((t : ℂ) * Complex.I) := by ring
          _ = Complex.exp ((t : ℂ) * Complex.I) := by rw [hu_mul, one_mul]
      rw [hmul, Complex.exp_ofReal_mul_I_re]
      have habs : |t| < δ := abs_lt.mpr ⟨ht1, ht2⟩
      rw [← Real.cos_abs t]
      exact Real.strictAntiOn_cos ⟨abs_nonneg t, (habs.trans hδ_lt_pi).le⟩
        ⟨hδpos.le, hδ_lt_pi.le⟩ habs
    · intro hv
      let w : ℂ := v.val * star u.val
      have hw_norm : ‖w‖ = 1 := by
        have hv_norm : ‖v.val‖ = 1 := by simp only [norm_eq_of_mem_sphere]
        simp only [RCLike.star_def, Complex.norm_mul, hv_norm, RCLike.norm_conj, hu_norm, mul_one,
            w]
      have hw_re : Real.cos δ < w.re := hv
      let t : ℝ := Complex.arg w
      have hw_eq : Complex.exp ((t : ℂ) * Complex.I) = w := by
        have := Complex.norm_mul_exp_arg_mul_I w
        rwa [hw_norm, Complex.ofReal_one, one_mul] at this
      have hcos_t : Real.cos t = w.re := by
        rw [← Complex.exp_ofReal_mul_I_re, hw_eq]
      have ht_abs_le : |t| ≤ Real.pi := by
        have harg := Complex.arg_mem_Ioc w
        exact abs_le.mpr ⟨by linarith [harg.1], harg.2⟩
      have ht_abs_lt : |t| < δ := by
        by_contra hge
        have hle : δ ≤ |t| := le_of_not_gt hge
        have hcos_le : Real.cos |t| ≤ Real.cos δ :=
          Real.strictAntiOn_cos.antitoneOn ⟨hδpos.le, hδ_lt_pi.le⟩
            ⟨abs_nonneg t, ht_abs_le⟩ hle
        rw [Real.cos_abs] at hcos_le
        linarith
      refine ⟨t, abs_lt.mp ht_abs_lt, Subtype.ext ?_⟩
      change u.val * Complex.exp ((t : ℂ) * Complex.I) = v.val
      rw [hw_eq]
      calc u.val * (v.val * star u.val) = v.val * (u.val * star u.val) := by ring
        _ = v.val := by rw [hu_mul, mul_one]
  refine ⟨A₀, ?_, ⟨0, ⟨by linarith, hδpos⟩, hrot0⟩, ?_, ?_⟩
  · rw [hA₀_eq]
    exact isOpen_lt continuous_const
      (Complex.continuous_re.comp (continuous_subtypeVal.mul continuous_const))
  · rintro _ ⟨t, ⟨ht1, ht2⟩, rfl⟩
    apply hαsub
    rw [Metric.mem_ball, Real.dist_eq, sub_zero, abs_lt]
    exact ⟨by linarith, by linarith⟩
  · exact ((convex_Ioo (-δ) δ).isPathConnected ⟨0, by linarith, hδpos⟩).image'
      hrot_cont.continuousOn

/-- Connecting two points in the same fibre inside any path-connected subset of `S1`. -/
theorem joinedIn_fibre {L : Set ℂ} (hL : L ⊆ Metric.ball (0 : ℂ) 1) {p : L}
    {A : Set S1} {u₁ u₂ : S1} (hj : JoinedIn A u₁ u₂) :
    JoinedIn (liftOn hL p '' A) (liftOn hL p u₁) (liftOn hL p u₂) :=
  hj.map (continuous_liftOn hL p).continuousOn

theorem pathConnectedSpace_filippovSet (hCH : continuum.{0} = aleph 1) :
    PathConnectedSpace (FilippovSet (luzinSet hCH)) := by
  set L := luzinSet hCH
  have hLsub : L ⊆ Metric.ball (0 : ℂ) 1 := luzinSet_subset_ball hCH
  have h1notL : oneDisk.val ∉ L := fun h ↦ oneDisk_notMem_ball (hLsub h)
  let basePt : FilippovSet L := liftOff oneDisk h1notL
  refine ⟨⟨basePt⟩, fun x y ↦ ?_⟩
  suffices hconn : ∀ z : FilippovSet L, Joined basePt z by
    exact (hconn x).symm.trans (hconn y)
  intro z
  by_cases hzq : z.val.1 = oneDisk
  · have hzeq : z = basePt := eq_of_proj_eq_of_notMem hzq (hzq.symm ▸ h1notL)
    rw [hzeq]
  · have hcnt : (L ∩ segment ℝ oneDisk.val z.val.1.val).Countable :=
      luzinSet_countable_inter_isNowhereDense hCH (isNowhereDense_segment _ _)
    obtain ⟨γ, hγ0, hγ1, _, _, _, _⟩ := exists_lifted_segment (Ne.symm hzq) hcnt
    have hstart : γ 0 = basePt := eq_of_proj_eq_of_notMem hγ0 (hγ0.symm ▸ h1notL)
    have hj1 : Joined basePt (γ 1) := ⟨⟨γ, hstart, rfl⟩⟩
    by_cases hzL : z.val.1.val ∈ L
    · let p : L := ⟨z.val.1.val, hzL⟩
      have hγ1_eq : γ 1 = liftOn hLsub p ((γ 1).val.2 p) := eq_liftOn hLsub (by rw [hγ1])
      have hz_eq : z = liftOn hLsub p (z.val.2 p) := eq_liftOn hLsub rfl
      have hS1 : Joined ((γ 1).val.2 p) (z.val.2 p) :=
        @PathConnectedSpace.joined _ _ pathConnectedSpace_S1 _ _
      have hj2 : Joined (γ 1) z := by
        rw [hγ1_eq, hz_eq]
        exact hS1.map (continuous_liftOn hLsub p)
      exact hj1.trans hj2
    · have hend : γ 1 = z := eq_of_proj_eq_of_notMem hγ1 (hγ1.symm ▸ hzL)
      exact hend ▸ hj1

theorem locallyPathConnectedSpace_filippovSet (hCH : continuum.{0} = aleph 1) :
    LocallyPathConnectedSpace (FilippovSet (luzinSet hCH)) := by
  set L := luzinSet hCH
  have hLsub : L ⊆ Metric.ball (0 : ℂ) 1 := luzinSet_subset_ball hCH
  constructor
  intro z
  rw [hasBasis_self]
  intro S hS
  obtain ⟨W, hWS, hWo, hzW⟩ := mem_nhds_iff.mp hS
  have hbasic := exists_basic_nbhd_subset hWo hzW
  by_cases hzL : z.val.1.val ∈ L
  · let p : L := ⟨z.val.1.val, hzL⟩
    obtain ⟨A, r, hAo, hzA, hr, hsub⟩ := hbasic.2 p rfl
    obtain ⟨A₀, hA₀o, hzA₀, hA₀sub, hA₀pc⟩ := exists_open_pathConnected_arc hAo hzA
    let V : Set (FilippovSet L) := sectorNbhd p A₀ r
    have hVo : IsOpen V := isOpen_sectorNbhd p hA₀o r
    have hzV : z ∈ V := ⟨Metric.mem_ball_self hr, hzA₀⟩
    have hVW : V ⊆ W := fun w hw ↦ hsub ⟨hw.1, hA₀sub hw.2⟩
    refine ⟨V, hVo.mem_nhds hzV, ?_, hVW.trans hWS⟩
    refine ⟨z, hzV, fun w hwV ↦ ?_⟩
    by_cases hwp : w.val.1.val = p.val
    · have hz_eq : z = liftOn hLsub p (z.val.2 p) := eq_liftOn hLsub rfl
      have hw_eq : w = liftOn hLsub p (w.val.2 p) := eq_liftOn hLsub hwp
      have hjA : JoinedIn A₀ (z.val.2 p) (w.val.2 p) := hA₀pc.joinedIn _ hzA₀ _ hwV.2
      have hsub_fib : liftOn hLsub p '' A₀ ⊆ V := by
        rintro _ ⟨u, huA₀, rfl⟩
        refine ⟨Metric.mem_ball_self hr, ?_⟩
        classical
        change (if h : p = p then u else _) ∈ A₀
        simpa only [↓reduceDIte] using huA₀
      rw [hz_eq, hw_eq]
      exact (joinedIn_fibre hLsub hjA).mono hsub_fib
    · have hne_disk : z.val.1 ≠ w.val.1 := fun h ↦ hwp (congrArg Subtype.val h).symm
      let v : S1 := unitDir p.val w.val.1.val hwp
      have hv_eq : v = w.val.2 p := (coord_eq_unitDir w p hwp).symm
      have hvA₀ : v ∈ A₀ := hv_eq ▸ hwV.2
      have hj1 : JoinedIn V z (liftOn hLsub p v) := by
        have hz_eq : z = liftOn hLsub p (z.val.2 p) := eq_liftOn hLsub rfl
        have hsub_fib : liftOn hLsub p '' A₀ ⊆ V := by
          rintro _ ⟨u, huA₀, rfl⟩
          refine ⟨Metric.mem_ball_self hr, ?_⟩
          classical
          change (if h : p = p then u else _) ∈ A₀
          simpa only [↓reduceDIte] using huA₀
        rw [hz_eq]
        exact (joinedIn_fibre hLsub (hA₀pc.joinedIn _ hzA₀ _ hvA₀)).mono hsub_fib
      have hcnt : (L ∩ segment ℝ z.val.1.val w.val.1.val).Countable :=
        luzinSet_countable_inter_isNowhereDense hCH (isNowhereDense_segment _ _)
      obtain ⟨γ, hγ0, hγ1, hγ0_dir, _, _, hγ_open⟩ :=
        exists_lifted_segment hne_disk hcnt
      have hγ0_eq : γ 0 = liftOn hLsub p v := by
        have h1 : (γ 0).val.1.val = p.val := congrArg Subtype.val hγ0
        rw [eq_liftOn hLsub h1]
        congr 1
        have hd := hγ0_dir p rfl
        exact hd.trans (Subtype.ext (by simp only [unitDir, v, p]))
      have hγ_in_V : ∀ t : unitInterval, γ t ∈ V := fun t ↦ by
        rcases eq_or_lt_of_le t.property.1 with ht0 | ht0
        · have ht_zero : t = 0 := Subtype.ext ht0.symm
          rw [ht_zero, hγ0_eq]
          refine ⟨Metric.mem_ball_self hr, ?_⟩
          classical
          change (if h : p = p then v else _) ∈ A₀
          simpa only [↓reduceDIte] using hvA₀
        · rcases eq_or_lt_of_le t.property.2 with ht1 | ht1
          · have ht_one : t = 1 := Subtype.ext ht1
            rw [ht_one]
            have h1val : (γ 1).val.1.val = w.val.1.val := congrArg Subtype.val hγ1
            refine ⟨h1val.symm ▸ hwV.1, ?_⟩
            rw [coord_eq_unitDir (γ 1) p (h1val.symm ▸ hwp)]
            have : unitDir p.val (γ 1).val.1.val (h1val.symm ▸ hwp) = v := by
              apply Subtype.ext; simp only [unitDir, h1val, v]
            exact this ▸ hvA₀
          · have hop := hγ_open t ht0 ht1
            rw [openSegment_eq_image] at hop
            obtain ⟨s, ⟨hs0, hs1⟩, hs_eq⟩ := hop
            have hqsub : (γ t).val.1.val - p.val = ((s : ℝ) : ℂ) * (w.val.1.val - p.val) := by
              change (γ t).val.1.val - z.val.1.val = ((s : ℝ) : ℂ) * (w.val.1.val - z.val.1.val)
              rw [← hs_eq]
              simp only [Complex.real_smul, Complex.ofReal_sub, Complex.ofReal_one]
              ring
            have hqne : (γ t).val.1.val ≠ p.val := by
              intro h0
              rw [h0, sub_self] at hqsub
              rcases mul_eq_zero.mp hqsub.symm with hs' | hw'
              · exact hs0.ne' (Complex.ofReal_eq_zero.mp hs')
              · exact hwp (sub_eq_zero.mp hw')
            refine ⟨?_, ?_⟩
            · rw [Metric.mem_ball, dist_eq_norm, hqsub, norm_mul, Complex.norm_real,
                Real.norm_of_nonneg hs0.le]
              have hwlt : ‖w.val.1.val - p.val‖ < r := by
                simpa only [Metric.mem_ball, dist_eq_norm] using hwV.1
              have hwpos : 0 < ‖w.val.1.val - p.val‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hwp)
              nlinarith
            · rw [coord_eq_unitDir (γ t) p hqne]
              have hdir_eq : unitDir p.val (γ t).val.1.val hqne = v := by
                symm
                refine unitDir_eq_of_eq hqne ?_
                rw [hqsub, norm_mul, Complex.norm_real, Real.norm_of_nonneg hs0.le,
                  Complex.ofReal_mul, mul_assoc, norm_mul_unitDir p.val w.val.1.val hwp]
              exact hdir_eq ▸ hvA₀
      have hj2 : JoinedIn V (liftOn hLsub p v) (γ 1) :=
        ⟨⟨γ, hγ0_eq, rfl⟩, hγ_in_V⟩
      by_cases hwL : w.val.1.val ∈ L
      · let p' : L := ⟨w.val.1.val, hwL⟩
        have hγ1_eq : γ 1 = liftOn hLsub p' ((γ 1).val.2 p') :=
          eq_liftOn hLsub (congrArg Subtype.val hγ1)
        have hw_eq : w = liftOn hLsub p' (w.val.2 p') := eq_liftOn hLsub rfl
        have hS1 : JoinedIn (Set.univ : Set S1) ((γ 1).val.2 p') (w.val.2 p') :=
          (pathConnectedSpace_iff_univ.mp pathConnectedSpace_S1).joinedIn _ trivial _ trivial
        have hsub_fib' : liftOn hLsub p' '' (Set.univ : Set S1) ⊆ V := by
          rintro _ ⟨u, _, rfl⟩
          refine ⟨hwV.1, ?_⟩
          have hp'ne : (liftOn hLsub p' u).val.1.val ≠ p.val := hwp
          rw [coord_eq_unitDir (liftOn hLsub p' u) p hp'ne]
          exact hvA₀
        have hj3 : JoinedIn V (γ 1) w := by
          rw [hγ1_eq, hw_eq]
          exact (joinedIn_fibre hLsub hS1).mono hsub_fib'
        exact (hj1.trans hj2).trans hj3
      · have hend : γ 1 = w :=
          eq_of_proj_eq_of_notMem hγ1 ((congrArg Subtype.val hγ1).symm ▸ hwL)
        exact hj1.trans (hend ▸ hj2)
  · obtain ⟨r, hr, hsub⟩ := hbasic.1 hzL
    let V : Set (FilippovSet L) := proj ⁻¹' (Subtype.val ⁻¹' Metric.ball z.val.1.val r)
    have hVo : IsOpen V :=
      (Metric.isOpen_ball.preimage continuous_subtypeVal).preimage continuous_proj
    have hzV : z ∈ V := Metric.mem_ball_self hr
    refine ⟨V, hVo.mem_nhds hzV, ?_, hsub.trans hWS⟩
    refine ⟨z, hzV, fun w hwV ↦ ?_⟩
    by_cases hzw : z.val.1 = w.val.1
    · rw [eq_of_proj_eq_of_notMem hzw.symm (hzw ▸ hzL)]
      exact JoinedIn.refl hzV
    · have hcnt : (L ∩ segment ℝ z.val.1.val w.val.1.val).Countable :=
        luzinSet_countable_inter_isNowhereDense hCH (isNowhereDense_segment _ _)
      obtain ⟨γ, hγ0, hγ1, _, _, hγ_seg, _⟩ := exists_lifted_segment hzw hcnt
      have hstart : γ 0 = z :=
        eq_of_proj_eq_of_notMem hγ0 ((congrArg Subtype.val hγ0).symm ▸ hzL)
      have hγ_in_V : ∀ t : unitInterval, γ t ∈ V := fun t ↦
        (convex_ball z.val.1.val r).segment_subset (Metric.mem_ball_self hr) hwV (hγ_seg t)
      have hj1 : JoinedIn V z (γ 1) := ⟨⟨γ, hstart, rfl⟩, hγ_in_V⟩
      by_cases hwL : w.val.1.val ∈ L
      · let p' : L := ⟨w.val.1.val, hwL⟩
        have hγ1_eq : γ 1 = liftOn hLsub p' ((γ 1).val.2 p') :=
          eq_liftOn hLsub (congrArg Subtype.val hγ1)
        have hw_eq : w = liftOn hLsub p' (w.val.2 p') := eq_liftOn hLsub rfl
        have hS1 : JoinedIn (Set.univ : Set S1) ((γ 1).val.2 p') (w.val.2 p') :=
          (pathConnectedSpace_iff_univ.mp pathConnectedSpace_S1).joinedIn _ trivial _ trivial
        have hsub_fib' : liftOn hLsub p' '' (Set.univ : Set S1) ⊆ V := by
          rintro _ ⟨u, _, rfl⟩
          exact hwV
        have hj2 : JoinedIn V (γ 1) w := by
          rw [hγ1_eq, hw_eq]
          exact (joinedIn_fibre hLsub hS1).mono hsub_fib'
        exact hj1.trans hj2
      · have hend : γ 1 = w :=
          eq_of_proj_eq_of_notMem hγ1 ((congrArg Subtype.val hγ1).symm ▸ hwL)
        exact hend ▸ hj1

end FilippovDiskConstructions

/-! ### Public API: `FilippovDisk` -/

/-- Filippov's blown-up disk under CH: compact, Hausdorff, perfectly normal, non-metrizable,
connected, path-connected, arc-connected, locally connected, locally path-connected, and locally
arc-connected. -/
def FilippovDisk (hCH : continuum.{0} = aleph 1) : Type :=
  FilippovDiskConstructions.FilippovSet (FilippovDiskConstructions.luzinSet hCH)

namespace FilippovDisk

open FilippovDiskConstructions

variable (hCH : continuum.{0} = aleph 1)

instance instTopologicalSpace : TopologicalSpace (FilippovDisk hCH) :=
  inferInstanceAs (TopologicalSpace (FilippovSet (luzinSet hCH)))

/-- `FilippovDisk hCH` is nonempty. -/
theorem nonempty : Nonempty (FilippovDisk hCH) :=
  ⟨liftOff oneDisk (fun h ↦ oneDisk_notMem_ball (luzinSet_subset_ball hCH h))⟩

/-- `FilippovDisk hCH` is nontrivial. -/
theorem nontrivial : Nontrivial (FilippovDisk hCH) := by
  have h1 : oneDisk.val ∉ luzinSet hCH :=
    fun h ↦ oneDisk_notMem_ball (luzinSet_subset_ball hCH h)
  let negOneDisk : ClosedDisk := ⟨-1, by simp [Metric.mem_closedBall]⟩
  have h2 : negOneDisk.val ∉ luzinSet hCH := fun h ↦ by
    have := luzinSet_subset_ball hCH h
    simp only [Metric.mem_ball, dist_zero_right, norm_neg, norm_one, lt_self_iff_false,
        negOneDisk] at this
  refine ⟨⟨liftOff oneDisk h1, liftOff negOneDisk h2, fun heq ↦ ?_⟩⟩
  have hval := congrArg (fun z : FilippovDisk hCH ↦ z.val.1.val) heq
  norm_num [liftOff, oneDisk, negOneDisk] at hval

/-- `FilippovDisk hCH` is Hausdorff. -/
theorem t2Space : T2Space (FilippovDisk hCH) :=
  inferInstanceAs (T2Space (FilippovSet (luzinSet hCH)))

/-- `FilippovDisk hCH` is compact. -/
theorem compactSpace : CompactSpace (FilippovDisk hCH) :=
  compactSpace_filippovSet (luzinSet hCH)

/-- `FilippovDisk hCH` is paracompact. -/
theorem paracompactSpace : ParacompactSpace (FilippovDisk hCH) := by
  have : CompactSpace (FilippovDisk hCH) := compactSpace hCH
  exact paracompactSpace_of_compactSpace

/-- `FilippovDisk hCH` is hereditarily Lindelöf. -/
theorem hereditarilyLindelofSpace : HereditarilyLindelofSpace (FilippovDisk hCH) :=
  hereditarilyLindelofSpace_filippovSet hCH

/-- `FilippovDisk hCH` is perfectly normal. -/
theorem perfectlyNormalSpace : PerfectlyNormalSpace (FilippovDisk hCH) := by
  have : CompactSpace (FilippovDisk hCH) := compactSpace hCH
  have : T2Space (FilippovDisk hCH) := t2Space hCH
  have : HereditarilyLindelofSpace (FilippovDisk hCH) := hereditarilyLindelofSpace hCH
  exact perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- `FilippovDisk hCH` is not second countable. -/
theorem not_secondCountableTopology : ¬SecondCountableTopology (FilippovDisk hCH) :=
  not_secondCountable_filippovSet (luzinSet_subset_ball hCH) (luzinSet_not_countable hCH)

/-- `FilippovDisk hCH` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace (FilippovDisk hCH) := fun h ↦ by
  have : CompactSpace (FilippovDisk hCH) := compactSpace hCH
  let := TopologicalSpace.metrizableSpaceMetric (FilippovDisk hCH)
  exact not_secondCountableTopology hCH inferInstance

/-- `FilippovDisk hCH` is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace (FilippovDisk hCH) :=
  pathConnectedSpace_filippovSet hCH

/-- `FilippovDisk hCH` is connected. -/
theorem connectedSpace : ConnectedSpace (FilippovDisk hCH) := by
  have : PathConnectedSpace (FilippovDisk hCH) := pathConnectedSpace hCH
  infer_instance

/-- `FilippovDisk hCH` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (FilippovDisk hCH) := by
  have : ConnectedSpace (FilippovDisk hCH) := connectedSpace hCH
  infer_instance

/-- `FilippovDisk hCH` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (FilippovDisk hCH) :=
  locallyPathConnectedSpace_filippovSet hCH

/-- `FilippovDisk hCH` is injectively path connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace (FilippovDisk hCH) := by
  have : T2Space (FilippovDisk hCH) := t2Space hCH
  have : PathConnectedSpace (FilippovDisk hCH) := pathConnectedSpace hCH
  exact injectivelyPathConnectedSpace_of_t2_pathPreconnected

/-- `FilippovDisk hCH` is locally injectively path connected. -/
theorem locallyInjectivelyPathConnectedSpace : LocallyInjectivelyPathConnectedSpace
    (FilippovDisk hCH) := by
  have : T2Space (FilippovDisk hCH) := t2Space hCH
  have : LocallyPathConnectedSpace (FilippovDisk hCH) := locallyPathConnectedSpace hCH
  exact locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

end FilippovDisk

end TopologyByExample
