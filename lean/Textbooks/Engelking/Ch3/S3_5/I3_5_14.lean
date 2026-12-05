import Engelking.Glossary.Ch3
import Engelking.Ch1.S1_4.I1_4_20
import Engelking.Ch3.S3_1.I3_1_26
import Engelking.Ch3.S3_1.I3_1_27
import Engelking.Ch3.S3_1.I3_1_25_c
open Set Topology
namespace Engelking

universe u

/-! Auxiliary lemmas (all private). -/
private lemma isEmbedding_of_leftInverseOn {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (c : X → Y) (G : Y → X) (U : Set Y) (hU : IsOpen U) (hG : ContinuousOn G U) (hc : Continuous c)
    (hcU : ∀ x, c x ∈ U) (hGc : ∀ x, G (c x) = x) : IsEmbedding c := by
  refine ⟨⟨le_antisymm (continuous_iff_le_induced.1 hc) ?_⟩, fun a b h => ?_⟩
  · rw [TopologicalSpace.le_def]
    intro s hs
    rw [isOpen_induced_iff]
    refine ⟨U ∩ G ⁻¹' s, hG.isOpen_inter_preimage hU hs, ?_⟩
    ext x
    simp [hcU x, hGc x]
  · have := congrArg G h
    simpa [hGc] using this

private lemma unitSphere_isCompact (n : ℕ) : IsCompact (unitSphere n) := by
  refine Metric.isCompact_of_isClosed_isBounded (isClosed_eq ?_ continuous_const) ?_
  · fun_prop
  · refine (Metric.isBounded_iff_subset_closedBall 0).2 ⟨1, fun x hx => ?_⟩
    have hx' : ∑ i, x i ^ 2 = 1 := hx
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg zero_le_one]
    intro i
    have h1 : x i ^ 2 ≤ 1 := by
      have := Finset.single_le_sum (f := fun j => x j ^ 2) (fun j _ => sq_nonneg (x j))
        (Finset.mem_univ i)
      linarith
    rw [Real.norm_eq_abs]
    exact (sq_le_one_iff_abs_le_one _).1 h1

private lemma unitSphere_compactSpace (n : ℕ) : CompactSpace (unitSphere n) :=
  isCompact_iff_compactSpace.1 (unitSphere_isCompact n)

private noncomputable def stereoVec (n : ℕ) (x : Fin n → ℝ) : Fin (n + 1) → ℝ :=
  Fin.snoc (α := fun _ => ℝ) (fun i => 2 * x i / (∑ j, x j ^ 2 + 1))
    ((∑ j, x j ^ 2 - 1) / (∑ j, x j ^ 2 + 1))

private lemma stereoVec_mem (n : ℕ) (x : Fin n → ℝ) : stereoVec n x ∈ unitSphere n := by
  show ∑ i, stereoVec n x i ^ 2 = 1
  rw [Fin.sum_univ_castSucc]
  simp only [stereoVec, Fin.snoc_castSucc, Fin.snoc_last]
  have hs : (0 : ℝ) ≤ ∑ j, x j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  set s := ∑ j, x j ^ 2 with hsdef
  have hne : s + 1 ≠ 0 := by positivity
  have h1 : ∑ i, (2 * x i / (s + 1)) ^ 2 = 4 * s / (s + 1) ^ 2 := by
    simp only [div_pow, mul_pow]
    rw [← Finset.sum_div, ← Finset.mul_sum]
    norm_num
    rw [hsdef]
  rw [h1]
  field_simp
  ring

private noncomputable def stereoSph (n : ℕ) (x : Fin n → ℝ) : unitSphere n :=
  ⟨stereoVec n x, stereoVec_mem n x⟩

private lemma stereoVec_continuous (n : ℕ) : Continuous (stereoVec n) := by
  have hsum : Continuous fun x : Fin n → ℝ => ∑ j, x j ^ 2 := by fun_prop
  have hpos : ∀ x : Fin n → ℝ, ∑ j, x j ^ 2 + 1 ≠ 0 := fun x => by positivity
  refine continuous_pi fun j => ?_
  induction j using Fin.lastCases with
  | last =>
    simp only [stereoVec, Fin.snoc_last]
    exact (hsum.sub continuous_const).div (hsum.add continuous_const) hpos
  | cast i =>
    simp only [stereoVec, Fin.snoc_castSucc]
    exact (continuous_const.mul (continuous_apply i)).div (hsum.add continuous_const) hpos

private lemma stereoSph_continuous (n : ℕ) : Continuous (stereoSph n) :=
  Continuous.subtype_mk (stereoVec_continuous n) _

private noncomputable def stereoInv (n : ℕ) (z : unitSphere n) : Fin n → ℝ :=
  fun i => z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))

private lemma stereoInv_continuousOn (n : ℕ) :
    ContinuousOn (stereoInv n) {z : unitSphere n | z.1 (Fin.last n) ≠ 1} := by
  refine continuousOn_pi.2 fun i => ?_
  refine ContinuousOn.div ?_ ?_ ?_
  · exact (((continuous_apply _).comp continuous_subtype_val).comp continuous_id).continuousOn
  · exact (continuous_const.sub ((continuous_apply _).comp continuous_subtype_val)).continuousOn
  · intro z hz
    exact sub_ne_zero.2 (Ne.symm hz)

private lemma stereoInv_stereoSph (n : ℕ) (x : Fin n → ℝ) : stereoInv n (stereoSph n x) = x := by
  funext i
  have hs : (0 : ℝ) ≤ ∑ j, x j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
  have hne : ∑ j, x j ^ 2 + 1 ≠ 0 := by positivity
  simp only [stereoInv, stereoSph, stereoVec, Fin.snoc_castSucc, Fin.snoc_last]
  field_simp
  ring

private lemma stereoSph_last_ne (n : ℕ) (x : Fin n → ℝ) :
    (stereoSph n x).1 (Fin.last n) ≠ 1 := by
  have hne : ∑ j, x j ^ 2 + 1 ≠ 0 := by
    have hs : (0 : ℝ) ≤ ∑ j, x j ^ 2 := Finset.sum_nonneg fun j _ => sq_nonneg _
    positivity
  intro h
  simp only [stereoSph, stereoVec, Fin.snoc_last] at h
  rw [div_eq_one_iff_eq hne] at h
  linarith

private lemma stereoSph_isEmbedding (n : ℕ) : IsEmbedding (stereoSph n) :=
  isEmbedding_of_leftInverseOn (stereoSph n) (stereoInv n) {z : unitSphere n | z.1 (Fin.last n) ≠ 1}
    (isOpen_ne_fun ((continuous_apply _).comp continuous_subtype_val) continuous_const)
    (stereoInv_continuousOn n) (stereoSph_continuous n)
    (fun x => stereoSph_last_ne n x) (stereoInv_stereoSph n)

/-- the point of `Sⁿ` omitted by the stereographic projection -/
private noncomputable def northPole (n : ℕ) : unitSphere n :=
  ⟨(Pi.single (Fin.last n) (1 : ℝ) : Fin (n + 1) → ℝ), by
    show ∑ i, (Pi.single (Fin.last n) (1 : ℝ) : Fin (n + 1) → ℝ) i ^ 2 = 1
    rw [Finset.sum_eq_single (Fin.last n)]
    · simp
    · intro b _ hb
      simp [hb]
    · intro h
      exact absurd (Finset.mem_univ _) h⟩

private lemma range_stereoSph (n : ℕ) : range (stereoSph n) = {northPole n}ᶜ := by
  ext z
  simp only [mem_compl_iff, mem_singleton_iff]
  constructor
  · rintro ⟨x, rfl⟩ hz
    apply stereoSph_last_ne n x
    rw [hz]
    simp [northPole]
  · intro hz
    have hzl : z.1 (Fin.last n) ≠ 1 := by
      intro h1
      apply hz
      have hsum : ∑ i, z.1 i ^ 2 = 1 := z.2
      rw [Fin.sum_univ_castSucc, h1] at hsum
      have hzero : ∑ i : Fin n, z.1 (Fin.castSucc i) ^ 2 = 0 := by linarith
      have hz0 : ∀ i : Fin n, z.1 (Fin.castSucc i) = 0 := fun i => by
        have := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg _)).1 hzero i
          (Finset.mem_univ i)
        exact pow_eq_zero_iff two_ne_zero |>.1 this
      apply Subtype.ext
      funext j
      induction j using Fin.lastCases with
      | last => simp [northPole, h1]
      | cast i => simp [northPole, hz0 i]
    refine ⟨stereoInv n z, ?_⟩
    have hb : (1 - z.1 (Fin.last n)) ≠ 0 := sub_ne_zero.2 (Ne.symm hzl)
    have hsq : ∑ i : Fin n, z.1 (Fin.castSucc i) ^ 2 = 1 - z.1 (Fin.last n) ^ 2 := by
      have hsum : ∑ i, z.1 i ^ 2 = 1 := z.2
      rw [Fin.sum_univ_castSucc] at hsum
      linarith
    have hs2 : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) *
        (1 - z.1 (Fin.last n)) ^ 2 = 1 - z.1 (Fin.last n) ^ 2 := by
      rw [Finset.sum_mul]
      simp only [div_pow, div_mul_cancel₀ _ (pow_ne_zero 2 hb)]
      exact hsq
    have hs1 : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) *
        (1 - z.1 (Fin.last n)) = 1 + z.1 (Fin.last n) := by
      apply mul_right_cancel₀ hb
      linear_combination hs2
    have hne1 : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) + 1 ≠ 0 := by
      positivity
    apply Subtype.ext
    funext j
    induction j using Fin.lastCases with
    | last =>
      simp only [stereoSph, stereoVec, stereoInv, Fin.snoc_last]
      rw [div_eq_iff hne1]
      linear_combination hs1
    | cast i =>
      simp only [stereoSph, stereoVec, stereoInv, Fin.snoc_castSucc]
      generalize hS : (∑ i : Fin n, (z.1 (Fin.castSucc i) / (1 - z.1 (Fin.last n))) ^ 2) = s at hs1 hne1 ⊢
      rw [div_eq_iff hne1]
      field_simp
      linear_combination (-z.1 (Fin.castSucc i)) * hs1

private lemma alex_of_embedding {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    [CompactSpace Y] (c : X → Y) (hc : IsEmbedding c) (y : Y) (hy : range c = {y}ᶜ) :
    ∃ h : OnePoint X ≃ₜ Y, ∀ x : X, h (x : OnePoint X) = c x :=
  ⟨OnePoint.equivOfIsEmbeddingOfRangeEq y c hc hy,
    fun x => OnePoint.equivOfIsEmbeddingOfRangeEq_apply_coe y c hc hy x⟩

private lemma dense_of_alex {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [NoncompactSpace X]
    (c : X → Y) (h : OnePoint X ≃ₜ Y) (hc : ∀ x : X, h (x : OnePoint X) = c x) : DenseRange c := by
  have hfun : c = fun x : X => h (x : OnePoint X) := funext fun x => (hc x).symm
  rw [hfun]
  exact DenseRange.comp h.surjective.denseRange OnePoint.denseRange_coe h.continuous
private lemma unitSphere_alexandroff_facts (n : ℕ) :
    IsCompactSpace (unitSphere n) ∧ ∃ c : (Fin n → ℝ) → unitSphere n, IsEmbedding c ∧
      range c = {northPole n}ᶜ := by
  exact ⟨⟨inferInstance, unitSphere_compactSpace n⟩, stereoSph n, stereoSph_isEmbedding n, range_stereoSph n⟩

private noncomputable def lineToFin1 : ℝ ≃ₜ (Fin 1 → ℝ) := (Homeomorph.funUnique (Fin 1) ℝ).symm

private lemma circle_embedding_facts :
    IsEmbedding (fun t : ℝ => stereoSph 1 (lineToFin1 t)) ∧
      range (fun t : ℝ => stereoSph 1 (lineToFin1 t)) = {northPole 1}ᶜ := by
  refine ⟨(stereoSph_isEmbedding 1).comp lineToFin1.isEmbedding, ?_⟩
  have hsurj : Function.Surjective (lineToFin1) := lineToFin1.surjective
  rw [show (fun t : ℝ => stereoSph 1 (lineToFin1 t)) = (stereoSph 1) ∘ lineToFin1 from rfl,
    hsurj.range_comp, range_stereoSph]

/-- the open-interval parametrisation `ℝ → (0,1)` -/
private noncomputable def halfLine (t : ℝ) : ℝ := (1 + t / (1 + |t|)) / 2

private lemma abs_div_one_add_abs_lt (t : ℝ) : |t / (1 + |t|)| < 1 := by
  rw [abs_div, abs_of_pos (by positivity : (0:ℝ) < 1 + |t|), div_lt_one (by positivity)]
  linarith

private lemma halfLine_mem (t : ℝ) : halfLine t ∈ Set.Icc (0:ℝ) 1 ∧ halfLine t ≠ 0 ∧ halfLine t ≠ 1 := by
  have h := abs_lt.1 (abs_div_one_add_abs_lt t)
  have hpos : (0:ℝ) < 1 + |t| := by positivity
  unfold halfLine
  refine ⟨⟨by linarith [h.1], by linarith [h.2]⟩, ?_, ?_⟩
  · intro h0; have := h.1; have : t / (1 + |t|) = -1 := by linarith
    linarith [h.1]
  · intro h1; linarith [h.2]

private noncomputable def halfUI (t : ℝ) : unitInterval :=
  ⟨halfLine t, (halfLine_mem t).1⟩

private lemma halfUI_continuous : Continuous halfUI := by
  have hne : ∀ t : ℝ, 1 + |t| ≠ 0 := fun t => by positivity
  have hcont : Continuous fun t : ℝ => t / (1 + |t|) :=
    continuous_id.div (continuous_const.add continuous_abs) hne
  exact Continuous.subtype_mk ((continuous_const.add hcont).div_const 2) _

private noncomputable def unitIntervalInv (s : unitInterval) : ℝ :=
  (2 * (s : ℝ) - 1) / (1 - |2 * (s : ℝ) - 1|)

private lemma unitIntervalInv_continuousOn :
    ContinuousOn unitIntervalInv {s : unitInterval | (s : ℝ) ≠ 0 ∧ (s : ℝ) ≠ 1} := by
  have hc : Continuous fun s : unitInterval => (s : ℝ) := continuous_subtype_val
  refine ContinuousOn.div ?_ ?_ ?_
  · exact ((hc.const_mul 2).sub continuous_const).continuousOn
  · exact (continuous_const.sub (((hc.const_mul 2).sub continuous_const).abs)).continuousOn
  · intro s hs
    have h0 : 0 < (s : ℝ) := lt_of_le_of_ne s.2.1 (Ne.symm hs.1)
    have h1 : (s : ℝ) < 1 := lt_of_le_of_ne s.2.2 hs.2
    have hu : |2 * (s : ℝ) - 1| < 1 := abs_lt.2 ⟨by linarith, by linarith⟩
    exact (sub_pos.2 hu).ne'

private lemma unitIntervalInv_halfUI (t : ℝ) : unitIntervalInv (halfUI t) = t := by
  have hpos : (0:ℝ) < 1 + |t| := by positivity
  unfold unitIntervalInv halfUI halfLine
  simp only
  have hu : (2 * ((1 + t / (1 + |t|)) / 2) - 1) = t / (1 + |t|) := by ring
  rw [hu, abs_div, abs_of_pos hpos]
  have h1 : 1 - |t| / (1 + |t|) = 1 / (1 + |t|) := by
    field_simp
    ring
  rw [h1]
  field_simp

private lemma halfLine_unitIntervalInv (s : ℝ) (h0 : 0 < s) (h1 : s < 1) :
    halfLine ((2 * s - 1) / (1 - |2 * s - 1|)) = s := by
  have hu : |2 * s - 1| < 1 := abs_lt.2 ⟨by linarith, by linarith⟩
  have hp : 0 < 1 - |2 * s - 1| := by linarith
  unfold halfLine
  rw [abs_div, abs_of_pos hp]
  have hB : (1 - |2 * s - 1|) ≠ 0 := hp.ne'
  have key : (2 * s - 1) / (1 - |2 * s - 1|) /
      (1 + |2 * s - 1| / (1 - |2 * s - 1|)) = 2 * s - 1 := by
    field_simp
    ring
  rw [key]
  ring

private lemma halfUI_isEmbedding : IsEmbedding halfUI :=
  isEmbedding_of_leftInverseOn halfUI unitIntervalInv
    {s : unitInterval | (s : ℝ) ≠ 0 ∧ (s : ℝ) ≠ 1}
    (IsOpen.inter (isOpen_ne_fun continuous_subtype_val continuous_const)
      (isOpen_ne_fun continuous_subtype_val continuous_const))
    unitIntervalInv_continuousOn halfUI_continuous
    (fun t => ⟨(halfLine_mem t).2.1, (halfLine_mem t).2.2⟩) unitIntervalInv_halfUI

private lemma unitInterval_denseRange_halfUI : DenseRange halfUI := by
  have hd0 : Dense ({(0 : unitInterval)}ᶜ : Set unitInterval) := dense_compl_singleton _
  have hd1 : Dense ({(1 : unitInterval)}ᶜ : Set unitInterval) := dense_compl_singleton _
  have hdense : Dense ({(0 : unitInterval)}ᶜ ∩ {(1 : unitInterval)}ᶜ : Set unitInterval) :=
    hd0.inter_of_isOpen_left hd1 (isOpen_compl_singleton)
  have hrange : range halfUI = ({(0 : unitInterval)}ᶜ ∩ {(1 : unitInterval)}ᶜ) := by
    ext s
    constructor
    · rintro ⟨t, rfl⟩
      exact ⟨fun h => (halfLine_mem t).2.1 (congrArg Subtype.val h),
        fun h => (halfLine_mem t).2.2 (congrArg Subtype.val h)⟩
    · rintro ⟨hs0, hs1⟩
      refine ⟨unitIntervalInv s, ?_⟩
      have hs0' : (s : ℝ) ≠ 0 := fun h => hs0 (Subtype.ext (by simpa using h))
      have hs1' : (s : ℝ) ≠ 1 := fun h => hs1 (Subtype.ext (by simpa using h))
      apply Subtype.ext
      exact halfLine_unitIntervalInv _ (lt_of_le_of_ne s.2.1 (Ne.symm hs0'))
        (lt_of_le_of_ne s.2.2 hs1')
  unfold DenseRange
  rw [hrange]
  exact hdense

private lemma embedding_of_discrete_open {X Y : Type*} [TopologicalSpace X] [DiscreteTopology X]
    [TopologicalSpace Y] (c : X → Y) (hinj : Function.Injective c)
    (hopen : ∀ s : Set X, IsOpen (c '' s)) : IsEmbedding c := by
  refine ⟨⟨DiscreteTopology.eq_bot.trans (le_antisymm bot_le ?_)⟩, hinj⟩
  rw [TopologicalSpace.le_def]
  intro s _
  rw [isOpen_induced_iff]
  exact ⟨c '' s, hopen s, hinj.preimage_image s⟩

private lemma aSpace_exists_some_mem (m : Cardinal.{u}) [Infinite (DiscreteSpace m)]
    {V : Set (ASpace m)} (hV : IsOpen V) (hn : (none : ASpace m) ∈ V) :
    ∃ a : DiscreteSpace m, (some a : ASpace m) ∈ V := by
  by_contra hcon
  have hcon' : ∀ a : DiscreteSpace m, (some a : ASpace m) ∉ V := fun a h => hcon ⟨a, h⟩
  have hfin := ((isOpen_aSpace_iff m V).1 hV).resolve_left (not_not.2 hn)
  have hsub : Set.range (fun a : DiscreteSpace m => (some a : ASpace m)) ⊆ Vᶜ := by
    rintro _ ⟨a, rfl⟩
    exact hcon' a
  exact (Set.infinite_range_of_injective (fun a b h => Option.some_injective _ h)) (hfin.subset hsub)

private def aSome (m : Cardinal.{u}) (x : DiscreteSpace m) : ASpace m := (some x : ASpace m)

private lemma aSome_injective (m : Cardinal.{u}) : Function.Injective (aSome m) :=
  fun _ _ h => Option.some_injective _ h

private lemma aSome_range (m : Cardinal.{u}) : Set.range (aSome m) = {none}ᶜ := by
  ext y
  constructor
  · rintro ⟨a, rfl⟩
    exact Option.some_ne_none a
  · intro hy
    cases y with
    | none => exact absurd rfl hy
    | some a => exact ⟨a, rfl⟩

private lemma aSome_isEmbedding (m : Cardinal.{u}) : IsEmbedding (aSome m) :=
  embedding_of_discrete_open _ (aSome_injective m) (fun s => by
    refine (isOpen_aSpace_iff m _).2 (Or.inl ?_)
    rintro ⟨x, _, hx⟩
    exact Option.some_ne_none x hx)

private lemma discrete_sum_card (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (k : ℕ) (hk : 1 ≤ k) :
    Cardinal.mk (DiscreteSpace m × Fin k) = Cardinal.mk (DiscreteSpace m) := by
  rw [Cardinal.mk_prod, Cardinal.mk_fin, mk_discreteSpace]
  simp only [Cardinal.lift_uzero, Cardinal.lift_natCast]
  have hk1 : (k : Cardinal.{u}) ≠ 0 := by exact_mod_cast (by omega : k ≠ 0)
  have hkm : (k : Cardinal.{u}) ≤ m := le_trans Cardinal.natCast_le_aleph0 hm
  exact Cardinal.mul_eq_left hm hkm hk1

/-! ### The ordinal space `W` -/

private lemma ordinalW_limit : Order.IsSuccLimit (Ordinal.omega 1) := Cardinal.isSuccLimit_omega 1

private noncomputable def ordinalWTop : OrdinalW := ⟨Ordinal.omega 1, Set.mem_Iic.2 le_rfl⟩

private lemma le_ordinalWTop (z : OrdinalW) : z ≤ ordinalWTop := by
  show z.1 ≤ Ordinal.omega 1
  exact Set.mem_Iic.1 z.2

private lemma ordinalWZero_le (z : OrdinalW) : ordinalWZero ≤ z := by
  show (0 : Ordinal) ≤ z.1
  exact zero_le

private lemma ordinalWZero_ne_top : ordinalWZero ≠ ordinalWTop := by
  intro h
  have h1 : (0 : Ordinal) = Ordinal.omega 1 := congrArg Subtype.val h
  exact ordinalW_limit.not_isMin (h1 ▸ isMin_bot)

private instance ordinalW_wellFoundedLT : WellFoundedLT OrdinalW :=
  inferInstanceAs (WellFoundedLT (Set.Iic (Ordinal.omega 1)))

private lemma ordinalW_finite_cover {ι : Type*} (V : ι → Set OrdinalW) (hV : ∀ i, IsOpen (V i))
    (hcov : ∀ x, ∃ i, x ∈ V i) (x : OrdinalW) :
    ∃ F : Finset ι, ∀ z, z ≤ x → ∃ i ∈ F, z ∈ V i := by
  classical
  induction x using WellFoundedLT.induction with
  | _ x ih =>
    obtain ⟨i₀, hi₀⟩ := hcov x
    by_cases hx0 : x = ordinalWZero
    · refine ⟨{i₀}, fun z hz => ⟨i₀, Finset.mem_singleton_self _, ?_⟩⟩
      have hz0 : z = ordinalWZero := le_antisymm (hx0 ▸ hz) (ordinalWZero_le z)
      rw [hz0]
      rw [hx0] at hi₀
      exact hi₀
    · obtain ⟨B, hB, hxB, hBsub⟩ :=
        (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).exists_subset_of_mem_open hi₀ (hV i₀)
      rcases hB with ⟨y, x', _, rfl⟩ | hB0
      · have hyx : y < x := hxB.1
        obtain ⟨F, hF⟩ := ih y hyx
        refine ⟨insert i₀ F, fun z hz => ?_⟩
        by_cases hzy : z ≤ y
        · obtain ⟨i, hi, hzi⟩ := hF z hzy
          exact ⟨i, Finset.mem_insert_of_mem hi, hzi⟩
        · exact ⟨i₀, Finset.mem_insert_self _ _, hBsub ⟨lt_of_not_ge hzy, le_trans hz hxB.2⟩⟩
      · rw [Set.mem_singleton_iff.1 hB0, Set.mem_singleton_iff] at hxB
        exact absurd hxB hx0

private lemma ordinalW_compactSpace : CompactSpace OrdinalW := by
  refine ⟨isCompact_iff_finite_subcover.2 fun {ι} V hV hcov => ?_⟩
  obtain ⟨F, hF⟩ := ordinalW_finite_cover V hV
    (fun x => Set.mem_iUnion.1 (hcov (Set.mem_univ x))) ordinalWTop
  refine ⟨F, fun z _ => ?_⟩
  obtain ⟨i, hi, hzi⟩ := hF z (le_ordinalWTop z)
  exact Set.mem_iUnion₂.2 ⟨i, hi, hzi⟩


/-- Engelking 3.5.14: the circle `S¹` is a compactification of `ℝ`. It is compact (Hausdorff and quasi-compact),
and there is an embedding of `ℝ` into it with dense image. -/
theorem circle_isCompactification_real :
    IsCompactSpace Circle ∧ ∃ c : ℝ → Circle, IsEmbedding c ∧ DenseRange c := by
  have hK : CompactSpace (unitSphere 1) := unitSphere_compactSpace 1
  have hcpt : IsCompactSpace Circle := ⟨inferInstance, hK⟩
  obtain ⟨hc, hr⟩ := circle_embedding_facts
  obtain ⟨h, hh⟩ := alex_of_embedding _ hc (northPole 1) hr
  exact ⟨hcpt, _, hc, dense_of_alex _ h hh⟩


/-- Engelking 3.5.14: the closed interval `I` is a compactification of `ℝ`. It is compact, and there is an embedding
of `ℝ` into it with dense image. -/
theorem unitInterval_isCompactification_real :
    IsCompactSpace unitInterval ∧ ∃ c : ℝ → unitInterval, IsEmbedding c ∧ DenseRange c := by
  exact
    ⟨⟨inferInstance, inferInstance⟩, halfUI, halfUI_isEmbedding, unitInterval_denseRange_halfUI⟩


/-- Engelking 3.5.14: the circle `S¹` is the Alexandroff compactification of `ℝ`. Its compactification map is the
embedding `c` and it is identified with the one-point compactification `OnePoint ℝ` by a homeomorphism `h`
that is `c` on `ℝ`. -/
theorem circle_isAlexandroffCompactification_real :
    IsCompactSpace Circle ∧ ∃ c : ℝ → Circle, IsEmbedding c ∧ DenseRange c ∧
      ∃ h : OnePoint ℝ ≃ₜ Circle, ∀ x : ℝ, h (x : OnePoint ℝ) = c x := by
  have hK : CompactSpace (unitSphere 1) := unitSphere_compactSpace 1
  have hcpt : IsCompactSpace Circle := ⟨inferInstance, hK⟩
  obtain ⟨hc, hr⟩ := circle_embedding_facts
  obtain ⟨h, hh⟩ := alex_of_embedding _ hc (northPole 1) hr
  exact ⟨hcpt, _, hc, dense_of_alex _ h hh, h, hh⟩


/-- Engelking 3.5.14: for `n ≥ 1`, the `n`-sphere `Sⁿ` is a compactification of the Euclidean space `ℝⁿ`. It is
compact, and there is an embedding of `ℝⁿ` into it with dense image. The hypothesis `1 ≤ n` is the degenerate-case
convention of `docs/DECISIONS.md` D7: for `n = 0` the sphere is two points, and a single point is not dense in it. -/
theorem sphere_isCompactification_euclidean (n : ℕ) (hn : 1 ≤ n) :
    IsCompactSpace ↥(unitSphere n) ∧
      ∃ c : (Fin n → ℝ) → ↥(unitSphere n), IsEmbedding c ∧ DenseRange c := by
  obtain ⟨hcpt, c, hc, hr⟩ := unitSphere_alexandroff_facts n
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have : NoncompactSpace (Fin n → ℝ) := inferInstance
  have : CompactSpace (unitSphere n) := unitSphere_compactSpace n
  have hcpt : IsCompactSpace (unitSphere n) := ⟨inferInstance, unitSphere_compactSpace n⟩
  obtain ⟨h, hh⟩ := alex_of_embedding c hc (northPole n) hr
  exact ⟨hcpt, c, hc, dense_of_alex c h hh⟩


/-- Engelking 3.5.14: for every `n`, the `n`-cube `Iⁿ` is a compactification of the Euclidean space `ℝⁿ`. It is
compact, and there is an embedding of `ℝⁿ` into it with dense image. -/
theorem cube_isCompactification_euclidean (n : ℕ) :
    IsCompactSpace (Fin n → unitInterval) ∧
      ∃ c : (Fin n → ℝ) → (Fin n → unitInterval), IsEmbedding c ∧ DenseRange c := by
  exact
    ⟨⟨inferInstance, inferInstance⟩, Pi.map (fun _ : Fin n => halfUI),
      IsEmbedding.piMap (fun _ => halfUI_isEmbedding),
      DenseRange.piMap (fun _ => unitInterval_denseRange_halfUI)⟩


/-- Engelking 3.5.14: for every `n`, the `n`-sphere `Sⁿ` is the Alexandroff compactification of `ℝⁿ`. It is compact,
and its compactification map `c` is identified with the one-point compactification `OnePoint (Fin n → ℝ)` by a
homeomorphism `h` that is `c` on `ℝⁿ`. (For `n = 0` both sides are two-point spaces, so this holds without a
restriction on `n`.) -/
theorem sphere_isAlexandroffCompactification_euclidean (n : ℕ) (hn : 1 ≤ n) :
    IsCompactSpace ↥(unitSphere n) ∧
      ∃ c : (Fin n → ℝ) → ↥(unitSphere n), IsEmbedding c ∧ DenseRange c ∧
        ∃ h : OnePoint (Fin n → ℝ) ≃ₜ ↥(unitSphere n),
          ∀ x : Fin n → ℝ, h (x : OnePoint (Fin n → ℝ)) = c x := by
  obtain ⟨hcpt, c, hc, hr⟩ := unitSphere_alexandroff_facts n
  have : Nonempty (Fin n) := ⟨⟨0, hn⟩⟩
  have : NoncompactSpace (Fin n → ℝ) := inferInstance
  have : CompactSpace (unitSphere n) := unitSphere_compactSpace n
  obtain ⟨h, hh⟩ := alex_of_embedding c hc (northPole n) hr
  exact ⟨hcpt, c, hc, dense_of_alex c h hh, h, hh⟩

/-- Engelking 3.5.14: the ordinal space `W` is the Alexandroff compactification of its subspace `W₀ = W ∖ {ω₁}`.
It is compact, the inclusion of `W₀` is a dense embedding, and the one-point compactification of `W₀` is
identified with `W` by a homeomorphism that restricts to the inclusion. -/
theorem ordinalW_isAlexandroffCompactification_ordinalW0 :
    IsCompactSpace OrdinalW ∧
      IsEmbedding (Subtype.val : ↥ordinalW0 → OrdinalW) ∧
      DenseRange (Subtype.val : ↥ordinalW0 → OrdinalW) ∧
      ∃ h : OnePoint ↥ordinalW0 ≃ₜ OrdinalW, ∀ x : ↥ordinalW0, h (x : OnePoint ↥ordinalW0) = x.1 := by
  have hT2 : T2Space OrdinalW := ordinalW_t2Space
  have hcpt : CompactSpace OrdinalW := ordinalW_compactSpace
  have hemb : IsEmbedding (Subtype.val : ↥ordinalW0 → OrdinalW) := Topology.IsEmbedding.subtypeVal
  have hrange : Set.range (Subtype.val : ↥ordinalW0 → OrdinalW) = {ordinalWTop}ᶜ := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩ hx
      exact y.2 (congrArg Subtype.val hx)
    · intro hx
      exact ⟨⟨x, fun h => hx (Subtype.ext h)⟩, rfl⟩
  have hdense : DenseRange (Subtype.val : ↥ordinalW0 → OrdinalW) := by
    unfold DenseRange
    rw [dense_iff_inter_open]
    rintro U hU ⟨y, hy⟩
    by_cases hyt : y = ordinalWTop
    · obtain ⟨B, hB, hyB, hBU⟩ :=
        (isBase_iff_isTopologicalBasis.1 ordinalWBase_isBase).exists_subset_of_mem_open hy hU
      rcases hB with ⟨a, b, hab, rfl⟩ | hB0
      · have hay : a < y := hyB.1
        have hay' : a.1 < Ordinal.omega 1 := by
          rw [hyt] at hay
          exact hay
        have hsucc : Order.succ a.1 < Ordinal.omega 1 := ordinalW_limit.succ_lt hay'
        let z : OrdinalW := ⟨Order.succ a.1, Set.mem_Iic.2 hsucc.le⟩
        have hz0 : z.1 ≠ Ordinal.omega 1 := hsucc.ne
        have hazz : a < z := by
          show a.1 < Order.succ a.1
          exact Order.lt_succ_of_not_isMax (not_isMax_of_lt hay')
        have hzy : z ≤ b := by
          have h1 : z ≤ ordinalWTop := le_ordinalWTop z
          have h2 : ordinalWTop ≤ b := by
            rw [← hyt]
            exact hyB.2
          exact le_trans h1 h2
        exact ⟨z, hBU ⟨hazz, hzy⟩, ⟨⟨z, hz0⟩, rfl⟩⟩
      · have hB' := Set.mem_singleton_iff.1 hB0
        subst hB'
        have hy0 : y = ordinalWZero := Set.mem_singleton_iff.1 hyB
        exact absurd (hyt.symm.trans hy0) (fun h => ordinalWZero_ne_top h.symm)
    · exact ⟨y, hy, ⟨⟨y, fun h => hyt (Subtype.ext h)⟩, rfl⟩⟩
  obtain ⟨h, hh⟩ := alex_of_embedding (Subtype.val : ↥ordinalW0 → OrdinalW) hemb ordinalWTop hrange
  exact ⟨⟨hT2, hcpt⟩, hemb, hdense, h, hh⟩


/-- Engelking 3.5.14: for an infinite cardinal `m`, the space `A(m)` is the Alexandroff compactification of the
discrete space `D(m)`. It is compact, the map sending each point of `D(m)` to the same point of `A(m)` is a dense
embedding, and the one-point compactification of `D(m)` is identified with `A(m)` by a homeomorphism restricting to
that map. -/
theorem aSpace_isAlexandroffCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) :
    IsCompactSpace (ASpace m) ∧
      ∃ c : DiscreteSpace m → ASpace m, (∀ x : DiscreteSpace m, c x = (some x : ASpace m)) ∧
        IsEmbedding c ∧ DenseRange c ∧
        ∃ h : OnePoint (DiscreteSpace m) ≃ₜ ASpace m,
          ∀ x : DiscreteSpace m, h (x : OnePoint (DiscreteSpace m)) = c x := by
  have hinf : Infinite (DiscreteSpace m) := Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact hm)
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.1 (isCompactSpace_aSpace m hm)
  have hc := aSome_isEmbedding m
  obtain ⟨h, hh⟩ := alex_of_embedding (aSome m) hc none (aSome_range m)
  have hdense : DenseRange (aSome m) := by
    unfold DenseRange
    rw [dense_iff_inter_open]
    rintro U hU ⟨y, hy⟩
    cases y with
    | none =>
      obtain ⟨a, ha⟩ := aSpace_exists_some_mem m hU hy
      exact ⟨aSome m a, ha, a, rfl⟩
    | some a => exact ⟨aSome m a, hy, a, rfl⟩
  exact ⟨isCompactSpace_aSpace m hm, aSome m, fun x => rfl, hc, hdense, h, fun x => hh x⟩


/-- Engelking 3.5.14: for an infinite cardinal `m` and every finite number `k ≥ 1` of summands, the topological sum
`A(m) ⊕ … ⊕ A(m)` (`k` copies) is a compactification of the discrete space `D(m)`. -/
theorem sum_aSpace_isCompactification_discreteSpace (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m)
    (k : ℕ) (hk : 1 ≤ k) :
    IsCompactSpace (Σ _ : Fin k, ASpace m) ∧
      ∃ c : DiscreteSpace m → (Σ _ : Fin k, ASpace m), IsEmbedding c ∧ DenseRange c := by
  have hinf : Infinite (DiscreteSpace m) := Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact hm)
  obtain ⟨hT2, hC⟩ := isCompactSpace_iff.1 (isCompactSpace_aSpace m hm)
  have hsum : IsCompactSpace (Σ _ : Fin k, ASpace m) := ⟨inferInstance, inferInstance⟩
  obtain ⟨e⟩ := Cardinal.eq.1 (discrete_sum_card m hm k hk).symm
  let c : DiscreteSpace m → (Σ _ : Fin k, ASpace m) := fun x => ⟨(e x).2, aSome m (e x).1⟩
  have hkey : ∀ (x : DiscreteSpace m) (i : Fin k), c x ≠ ⟨i, none⟩ := fun x i h => by
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 h).2
    exact Option.some_ne_none _ h2
  have hinj : Function.Injective c := by
    intro x y hxy
    have h1 := (Sigma.mk.inj_iff.1 hxy).1
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 hxy).2
    have h3 : (e x).1 = (e y).1 := aSome_injective m h2
    exact e.injective (Prod.ext h3 h1)
  have hc : IsEmbedding c := by
    refine embedding_of_discrete_open c hinj (fun s => ?_)
    rw [isOpen_sigma_iff]
    intro i
    refine (isOpen_aSpace_iff m _).2 (Or.inl ?_)
    rintro ⟨x, _, hx⟩
    exact hkey x i hx
  refine ⟨hsum, c, hc, ?_⟩
  unfold DenseRange
  rw [dense_iff_inter_open]
  rintro U hU ⟨⟨i, y⟩, hy⟩
  have hpt : ∀ (a : DiscreteSpace m), c (e.symm (a, i)) = ⟨i, aSome m a⟩ := fun a => by
    simp [c]
  cases y with
  | none =>
    have hV : IsOpen ((fun z : ASpace m => (⟨i, z⟩ : Σ _ : Fin k, ASpace m)) ⁻¹' U) :=
      hU.preimage continuous_sigmaMk
    obtain ⟨a, ha⟩ := aSpace_exists_some_mem m hV hy
    exact ⟨c (e.symm (a, i)), by rw [hpt]; exact ha, e.symm (a, i), rfl⟩
  | some a => exact ⟨c (e.symm (a, i)), by rw [hpt]; exact hy, e.symm (a, i), rfl⟩


/-! ### Helpers for the Alexandroff double circle (Engelking 3.1.26) -/

private lemma dc_nbhd_axioms : NbhdSystemAxioms doubleCircleNbhd :=
  ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
    alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩

private lemma dc_t2 : T2Space AlexandroffDoubleCircle := alexandroffDoubleCircle_openNbhd_t2Space

private lemma dc_isOpen_iff {U : Set AlexandroffDoubleCircle} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V ∈ doubleCircleNbhd x, V ⊆ U := by
  constructor
  · intro hU x hx
    obtain ⟨A, hA, rfl⟩ := dc_nbhd_axioms.isOpen_topologyOfNbhdSystem_iff.1 hU
    obtain ⟨W, hWA, hxW⟩ := Set.mem_sUnion.1 hx
    obtain ⟨y, hy⟩ := Set.mem_iUnion.1 (hA hWA)
    obtain ⟨V, hV, hVW⟩ := dc_nbhd_axioms.trans x y W hxW hy
    exact ⟨V, hV, hVW.trans (Set.subset_sUnion_of_mem hWA)⟩
  · intro h
    rw [dc_nbhd_axioms.isOpen_topologyOfNbhdSystem_iff]
    refine ⟨{W | W ∈ ⋃ x, doubleCircleNbhd x ∧ W ⊆ U}, fun W hW => hW.1, ?_⟩
    apply Set.Subset.antisymm
    · intro x hx
      obtain ⟨V, hV, hVU⟩ := h x hx
      exact Set.mem_sUnion.2 ⟨V, ⟨Set.mem_iUnion.2 ⟨x, hV⟩, hVU⟩, dc_nbhd_axioms.mem x V hV⟩
    · rintro x ⟨W, ⟨_, hWU⟩, hxW⟩
      exact hWU hxW

private lemma dc_mem_C2 {z : AlexandroffDoubleCircle} (h : z.1 ∈ circleC2) :
    ({z} : Set AlexandroffDoubleCircle) ∈ doubleCircleNbhd z :=
  Or.inr ⟨h, rfl⟩

private lemma dc_isOpen_singleton {q : AlexandroffDoubleCircle} (hq : q.1 ∈ circleC2) :
    IsOpen ({q} : Set AlexandroffDoubleCircle) := by
  rw [dc_isOpen_iff]
  rintro x rfl
  exact ⟨{x}, dc_mem_C2 hq, subset_rfl⟩

private lemma dc_mem_cases (q : AlexandroffDoubleCircle) : q.1 ∈ circleC1 ∨ q.1 ∈ circleC2 := q.2

private lemma dc_C1_C2 {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private noncomputable def dcPsi (t : ℝ) : ℝ × ℝ := (Real.cos t, Real.sin t)

private lemma dcPsi_mem (t : ℝ) : dcPsi t ∈ circleC1 := Real.cos_sq_add_sin_sq t

private lemma projC1ToC2_mem {w : ℝ × ℝ} (hw : w ∈ circleC1) : projC1ToC2 w ∈ circleC2 := by
  have h : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  show (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = 2
  have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  have e : (projC1ToC2 w).1 ^ 2 + (projC1ToC2 w).2 ^ 2 = (Real.sqrt 2 ^ 2) * (w.1 ^ 2 + w.2 ^ 2) := by
    simp only [projC1ToC2, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
    ring
  rw [e, h2, h]
  norm_num

private def dcOfC1 (p : ℝ × ℝ) (hp : p ∈ circleC1) : AlexandroffDoubleCircle :=
  (⟨p, Or.inl hp⟩ : ↥(circleC1 ∪ circleC2))

private def dcOfC2 (p : ℝ × ℝ) (hp : p ∈ circleC2) : AlexandroffDoubleCircle :=
  (⟨p, Or.inr hp⟩ : ↥(circleC1 ∪ circleC2))

private lemma dc_ext {p q : AlexandroffDoubleCircle} (h : p.1 = q.1) : p = q := Subtype.ext h

/-- the point `ψ(t) = (cos t, sin t)` of `C₁` -/
private noncomputable def dcPt (t : ℝ) : AlexandroffDoubleCircle := dcOfC1 (dcPsi t) (dcPsi_mem t)

/-- the point `p(ψ(t)) = √2 · ψ(t)` of `C₂` -/
private noncomputable def dcPt2 (t : ℝ) : AlexandroffDoubleCircle :=
  dcOfC2 (projC1ToC2 (dcPsi t)) (projC1ToC2_mem (dcPsi_mem t))

private lemma dcPsi_eq_rot (s t : ℝ) : dcPsi t = rotPlane (t - s) (dcPsi s) := by
  simp only [dcPsi, rotPlane]
  have h1 : t - s + s = t := by ring
  rw [Prod.mk.injEq]
  constructor
  · rw [← Real.cos_add, h1]
  · rw [← Real.sin_add, h1]

private lemma dc_arc_of_close (s t : ℝ) (j : ℕ+) (h : |t - s| < 1 / (2 * ((j : ℕ) : ℝ))) :
    dcPsi t ∈ arcOfC1 (dcPsi s) j :=
  ⟨t - s, h, dcPsi_eq_rot s t⟩

private lemma dc_mem_arc_nbhd {s t : ℝ} {j : ℕ+} (h : |t - s| < 1 / (2 * ((j : ℕ) : ℝ))) :
    dcPt t ∈ doubleCircleU (dcPt s) j :=
  Set.mem_union_left _ (dc_arc_of_close s t j h)

private lemma dc_mem_proj_nbhd {s t : ℝ} {j : ℕ+} (h : |t - s| < 1 / (2 * ((j : ℕ) : ℝ)))
    (hne : dcPsi t ≠ dcPsi s) : dcPt2 t ∈ doubleCircleU (dcPt s) j :=
  Set.mem_union_right _ ⟨dcPsi t, ⟨dc_arc_of_close s t j h, hne⟩, rfl⟩

private lemma dcPsi_ne (s ε : ℝ) (hε : 0 < ε) (hε2 : ε < 2 * Real.pi) : dcPsi (s + ε) ≠ dcPsi s := by
  intro h
  simp only [dcPsi, Prod.mk.injEq] at h
  obtain ⟨h1, h2⟩ := h
  have hc := Real.cos_sub (s + ε) s
  rw [add_sub_cancel_left, h1, h2] at hc
  have hcos1 : Real.cos ε = 1 := by
    rw [hc]
    have := Real.sin_sq_add_cos_sq s
    nlinarith
  exact hε.ne' ((Real.cos_eq_one_iff_of_lt_of_lt (by linarith [Real.pi_pos]) hε2).1 hcos1)

private lemma dcPsi_param (w : ℝ × ℝ) (hw : w ∈ circleC1) :
    ∃ t ∈ Set.Icc (0:ℝ) (2 * Real.pi), w = dcPsi t := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  obtain ⟨x, y⟩ := w
  simp only at hw'
  have hx1 : -1 ≤ x := by nlinarith [sq_nonneg y, sq_nonneg (x + 1)]
  have hx2 : x ≤ 1 := by nlinarith [sq_nonneg y, sq_nonneg (x - 1)]
  have hcos : Real.cos (Real.arccos x) = x := Real.cos_arccos hx1 hx2
  have hsin : Real.sin (Real.arccos x) = |y| := by
    rw [Real.sin_arccos, show 1 - x ^ 2 = y ^ 2 by linarith, Real.sqrt_sq_eq_abs]
  have ha0 : 0 ≤ Real.arccos x := Real.arccos_nonneg x
  have haπ : Real.arccos x ≤ Real.pi := Real.arccos_le_pi x
  rcases le_or_gt 0 y with hy | hy
  · refine ⟨Real.arccos x, ⟨ha0, by linarith [Real.pi_pos]⟩, ?_⟩
    simp only [dcPsi]
    rw [hcos, hsin, abs_of_nonneg hy]
  · refine ⟨2 * Real.pi - Real.arccos x, ⟨by linarith [Real.pi_pos], by linarith [Real.pi_pos]⟩, ?_⟩
    simp only [dcPsi]
    rw [Real.cos_two_pi_sub, Real.sin_two_pi_sub, hcos, hsin, abs_of_neg hy]
    simp

private lemma dc_exists_C2_in (y : AlexandroffDoubleCircle) (hy : y.1 ∈ circleC1) (j : ℕ+) :
    ∃ z ∈ doubleCircleU y j, z.1 ∈ circleC2 := by
  obtain ⟨s, -, hs⟩ := dcPsi_param y.1 hy
  have hjpos : (0:ℝ) < ((j : ℕ) : ℝ) := by exact_mod_cast j.pos
  have hj1 : (1:ℝ) ≤ ((j : ℕ) : ℝ) := by exact_mod_cast j.pos
  have hδpos : 0 < 1 / (2 * ((j : ℕ) : ℝ)) := by positivity
  have hδle : 1 / (2 * ((j : ℕ) : ℝ)) ≤ 1 := by
    rw [div_le_one (by positivity)]
    linarith
  have hεpos : 0 < 1 / (2 * ((j : ℕ) : ℝ)) / 2 := by positivity
  have hεlt : 1 / (2 * ((j : ℕ) : ℝ)) / 2 < 2 * Real.pi := by linarith [Real.pi_gt_three]
  have hdist : |(s + 1 / (2 * ((j : ℕ) : ℝ)) / 2) - s| < 1 / (2 * ((j : ℕ) : ℝ)) := by
    rw [add_sub_cancel_left, abs_of_pos hεpos]
    linarith
  refine ⟨dcPt2 (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2), ?_, projC1ToC2_mem (dcPsi_mem _)⟩
  have hz : (dcPt2 (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2)).1 = projC1ToC2 (dcPsi (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2)) := rfl
  refine Set.mem_union_right _ ⟨dcPsi (s + 1 / (2 * ((j : ℕ) : ℝ)) / 2), ⟨?_, ?_⟩, hz.symm⟩
  · rw [hs]
    exact dc_arc_of_close s _ j hdist
  · rw [hs]
    exact dcPsi_ne s _ hεpos hεlt

/-- Compactness of the double circle, via the open arcs around `C₁`-points (3.1.26). -/
private lemma dc_compactSpace : CompactSpace AlexandroffDoubleCircle := by
  classical
  refine ⟨isCompact_iff_finite_subcover.2 fun {ι} V hV hcov => ?_⟩
  have hC1 : ∀ s : ℝ, ∃ i : ι, ∃ j : ℕ+, dcPt s ∈ V i ∧ doubleCircleU (dcPt s) j ⊆ V i := by
    intro s
    obtain ⟨i, hi⟩ := Set.mem_iUnion.1 (hcov (Set.mem_univ (dcPt s)))
    obtain ⟨W, hW, hWV⟩ := dc_isOpen_iff.1 (hV i) (dcPt s) hi
    rcases hW with ⟨_, j, rfl⟩ | ⟨hC2, _⟩
    · exact ⟨i, j, hi, hWV⟩
    · exact (dc_C1_C2 (dcPsi_mem s) hC2).elim
  have hC2 : ∀ s : ℝ, ∃ k : ι, dcPt2 s ∈ V k := fun s => Set.mem_iUnion.1 (hcov (Set.mem_univ _))
  choose I J hI hJ using hC1
  choose K hK using hC2
  obtain ⟨T, hT⟩ := isCompact_Icc.elim_finite_subcover
    (fun s : ℝ => Set.Ioo (s - 1 / (2 * ((J s : ℕ) : ℝ))) (s + 1 / (2 * ((J s : ℕ) : ℝ))))
    (fun s => isOpen_Ioo)
    (fun t _ => Set.mem_iUnion.2 ⟨t, by
      have : (0:ℝ) < 1 / (2 * ((J t : ℕ) : ℝ)) := by
        have : (0:ℝ) < ((J t : ℕ) : ℝ) := by exact_mod_cast (J t).pos
        positivity
      exact ⟨by linarith, by linarith⟩⟩)
  have hcover : ∀ q : AlexandroffDoubleCircle, ∃ s ∈ T, q ∈ V (I s) ∨ q ∈ V (K s) := by
    intro q
    rcases dc_mem_cases q with hq1 | hq2
    · obtain ⟨t, ht, hqt⟩ := dcPsi_param q.1 hq1
      obtain ⟨s, hsT, hts⟩ := Set.mem_iUnion₂.1 (hT ht)
      have hclose : |t - s| < 1 / (2 * ((J s : ℕ) : ℝ)) :=
        abs_sub_lt_iff.2 ⟨by linarith [hts.2], by linarith [hts.1]⟩
      have hq : q = dcPt t := dc_ext hqt
      exact ⟨s, hsT, Or.inl (hJ s (by rw [hq]; exact dc_mem_arc_nbhd hclose))⟩
    · have hr : 0 < Real.sqrt 2 := by positivity
      have hw1 : (q.1.1 / Real.sqrt 2) ^ 2 + (q.1.2 / Real.sqrt 2) ^ 2 = 1 := by
        have h2 : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
        have hq2' : q.1.1 ^ 2 + q.1.2 ^ 2 = 2 := hq2
        rw [div_pow, div_pow, ← add_div, hq2', h2]
        norm_num
      obtain ⟨t, ht, hwt⟩ := dcPsi_param (q.1.1 / Real.sqrt 2, q.1.2 / Real.sqrt 2) hw1
      have hqeq : q.1 = projC1ToC2 (dcPsi t) := by
        rw [← hwt]
        ext
        · simp only [projC1ToC2, Prod.smul_fst, smul_eq_mul]
          field_simp
        · simp only [projC1ToC2, Prod.smul_snd, smul_eq_mul]
          field_simp
      obtain ⟨s, hsT, hts⟩ := Set.mem_iUnion₂.1 (hT ht)
      have hclose : |t - s| < 1 / (2 * ((J s : ℕ) : ℝ)) :=
        abs_sub_lt_iff.2 ⟨by linarith [hts.2], by linarith [hts.1]⟩
      by_cases heq : dcPsi t = dcPsi s
      · have hq : q = dcPt2 s := dc_ext (by
          show q.1 = projC1ToC2 (dcPsi s)
          rw [hqeq, heq])
        exact ⟨s, hsT, Or.inr (by rw [hq]; exact hK s)⟩
      · have hq : q = dcPt2 t := dc_ext hqeq
        exact ⟨s, hsT, Or.inl (hJ s (by rw [hq]; exact dc_mem_proj_nbhd hclose heq))⟩
  refine ⟨T.image I ∪ T.image K, ?_⟩
  intro q _
  obtain ⟨s, hsT, h⟩ := hcover q
  rcases h with h | h
  · exact Set.mem_iUnion₂.2 ⟨I s, Finset.mem_union_left _ (Finset.mem_image_of_mem I hsT), h⟩
  · exact Set.mem_iUnion₂.2 ⟨K s, Finset.mem_union_right _ (Finset.mem_image_of_mem K hsT), h⟩

private lemma dc_card_C2 :
    Cardinal.mk {q : AlexandroffDoubleCircle // q.1 ∈ circleC2} = Cardinal.continuum.{0} := by
  apply le_antisymm
  · have hinj : Function.Injective (fun q : {q : AlexandroffDoubleCircle // q.1 ∈ circleC2} => q.1.1) :=
      fun a b h => Subtype.ext (Subtype.ext h)
    calc Cardinal.mk {q : AlexandroffDoubleCircle // q.1 ∈ circleC2}
        ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_le_of_injective hinj
      _ = Cardinal.continuum := by
        rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_real, Cardinal.continuum_mul_self]
  · rw [← Cardinal.mk_Ioo_real (show (-1:ℝ) < 1 by norm_num)]
    have hmem : ∀ x : Set.Ioo (-1:ℝ) 1, ((x.1, Real.sqrt (2 - x.1 ^ 2)) : ℝ × ℝ) ∈ circleC2 := by
      intro x
      have h1 : (0:ℝ) ≤ 2 - x.1 ^ 2 := by nlinarith [x.2.1, x.2.2]
      show x.1 ^ 2 + (Real.sqrt (2 - x.1 ^ 2)) ^ 2 = 2
      rw [Real.sq_sqrt h1]
      ring
    refine Cardinal.mk_le_of_injective (f := fun x : Set.Ioo (-1:ℝ) 1 =>
      (⟨dcOfC2 _ (hmem x), hmem x⟩ : {q : AlexandroffDoubleCircle // q.1 ∈ circleC2})) ?_
    intro a b h
    have h2 := congrArg (fun q : {q : AlexandroffDoubleCircle // q.1 ∈ circleC2} => q.1.1.1) h
    exact Subtype.ext h2

private lemma c1_exists : ∃ c : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle,
    IsEmbedding c ∧ DenseRange c ∧ (∀ x, (c x).1 ∈ circleC2) ∧
      ∀ q : AlexandroffDoubleCircle, q.1 ∈ circleC2 → ∃ x, c x = q := by
  obtain ⟨e⟩ := Cardinal.eq.1 ((mk_discreteSpace _).trans dc_card_C2.symm)
  have hsurj : ∀ q : AlexandroffDoubleCircle, q.1 ∈ circleC2 → ∃ x, (e x).1 = q :=
    fun q hq => ⟨e.symm ⟨q, hq⟩, by simp⟩
  refine ⟨fun x => (e x).1, ?_, ?_, fun x => (e x).2, hsurj⟩
  · refine embedding_of_discrete_open _ (fun a b h => e.injective (Subtype.ext h)) ?_
    intro s
    rw [dc_isOpen_iff]
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨{(e x).1}, dc_mem_C2 (e x).2, Set.singleton_subset_iff.2 ⟨x, hx, rfl⟩⟩
  · rw [DenseRange, dense_iff_inter_open]
    rintro U hU ⟨y, hy⟩
    rcases dc_mem_cases y with hy1 | hy2
    · obtain ⟨V, hV, hVU⟩ := dc_isOpen_iff.1 hU y hy
      rcases hV with ⟨_, j, rfl⟩ | ⟨hC2, _⟩
      · obtain ⟨z, hzV, hz2⟩ := dc_exists_C2_in y hy1 j
        obtain ⟨x, hx⟩ := hsurj z hz2
        exact ⟨z, hVU hzV, x, hx⟩
      · exact (dc_C1_C2 hy1 hC2).elim
    · obtain ⟨x, hx⟩ := hsurj y hy2
      exact ⟨y, hy, x, hx⟩

/-- Engelking 3.5.14: the Alexandroff double circle is a compactification of the discrete space `D(𝔠)`, where `𝔠`
is the continuum. It is compact, and there is an embedding of `D(𝔠)` into it with dense image. -/
theorem alexandroffDoubleCircle_isCompactification_discreteContinuum :
    IsCompactSpace AlexandroffDoubleCircle ∧
      ∃ c : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle,
        IsEmbedding c ∧ DenseRange c := by
  obtain ⟨c, hc1, hc2, -, -⟩ := c1_exists
  exact ⟨⟨dc_t2, dc_compactSpace⟩, c, hc1, hc2⟩

/-! ### Helpers for the incomparability statement (Engelking 3.5.14, double circle vs `A ⊕ A`) -/

private lemma dc_delta_pos (j : ℕ+) : (0:ℝ) < 1 / (2 * ((j : ℕ) : ℝ)) := by
  have : (0:ℝ) < ((j : ℕ) : ℝ) := by exact_mod_cast j.pos
  positivity

private lemma dc_continuous_param : Continuous (fun t : ℝ => dcPt t) := by
  rw [continuous_iff_continuousAt]
  intro s
  unfold ContinuousAt
  rw [tendsto_nhds]
  intro U hU hsU
  obtain ⟨V, hV, hVU⟩ := dc_isOpen_iff.1 hU (dcPt s) hsU
  rcases hV with ⟨_, j, rfl⟩ | ⟨hC2, _⟩
  · filter_upwards [Metric.ball_mem_nhds s (dc_delta_pos j)] with t ht
    apply hVU
    apply dc_mem_arc_nbhd
    rw [Metric.mem_ball, Real.dist_eq] at ht
    exact ht
  · exact (dc_C1_C2 (dcPsi_mem s) hC2).elim

private lemma dc_fiber_open (P : Fin 2 → Prop) :
    IsOpen {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | P p.1} := by
  rw [isOpen_sigma_iff]
  intro k
  by_cases hk : P k
  · simp [hk]
  · simp [hk]

private lemma dc_fiber_clopen (j : Fin 2) :
    IsClopen {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = j} := by
  refine ⟨?_, dc_fiber_open (fun k => k = j)⟩
  have hcomp : {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = j} =
      {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 ≠ j}ᶜ := by
    ext p
    simp
  rw [hcomp]
  exact (dc_fiber_open (fun k => k ≠ j)).isClosed_compl

private lemma sum_aSpace_exists (m : Cardinal.{u}) (hm : Cardinal.aleph0 ≤ m) (k : ℕ) (hk : 1 ≤ k) :
    ∃ c : DiscreteSpace m → (Σ _ : Fin k, ASpace m), IsEmbedding c ∧ DenseRange c ∧
      ∀ (i : Fin k) (a : DiscreteSpace m), ∃ x, c x = ⟨i, aSome m a⟩ := by
  have hinf : Infinite (DiscreteSpace m) :=
    Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact hm)
  obtain ⟨e⟩ := Cardinal.eq.1 (discrete_sum_card m hm k hk).symm
  let c : DiscreteSpace m → (Σ _ : Fin k, ASpace m) := fun x => ⟨(e x).2, aSome m (e x).1⟩
  have hkey : ∀ (x : DiscreteSpace m) (i : Fin k), c x ≠ ⟨i, none⟩ := fun x i h => by
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 h).2
    exact Option.some_ne_none _ h2
  have hinj : Function.Injective c := by
    intro x y hxy
    have h1 := (Sigma.mk.inj_iff.1 hxy).1
    have h2 := eq_of_heq (Sigma.mk.inj_iff.1 hxy).2
    have h3 : (e x).1 = (e y).1 := aSome_injective m h2
    exact e.injective (Prod.ext h3 h1)
  have hc : IsEmbedding c := by
    refine embedding_of_discrete_open c hinj (fun s => ?_)
    rw [isOpen_sigma_iff]
    intro i
    refine (isOpen_aSpace_iff m _).2 (Or.inl ?_)
    rintro ⟨x, _, hx⟩
    exact hkey x i hx
  have hpt : ∀ (a : DiscreteSpace m) (i : Fin k), c (e.symm (a, i)) = ⟨i, aSome m a⟩ :=
    fun a i => by simp [c]
  refine ⟨c, hc, ?_, fun i a => ⟨e.symm (a, i), hpt a i⟩⟩
  unfold DenseRange
  rw [dense_iff_inter_open]
  rintro U hU ⟨⟨i, y⟩, hy⟩
  cases y with
  | none =>
    have hV : IsOpen ((fun z : ASpace m => (⟨i, z⟩ : Σ _ : Fin k, ASpace m)) ⁻¹' U) :=
      hU.preimage continuous_sigmaMk
    obtain ⟨a, ha⟩ := aSpace_exists_some_mem m hV hy
    exact ⟨c (e.symm (a, i)), by rw [hpt]; exact ha, e.symm (a, i), rfl⟩
  | some a => exact ⟨c (e.symm (a, i)), by rw [hpt]; exact hy, e.symm (a, i), rfl⟩

private lemma no_f (c1 : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle)
    (c2 : DiscreteSpace Cardinal.continuum.{0} → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}))
    (hc1d : DenseRange c1) (hc1C2 : ∀ x, (c1 x).1 ∈ circleC2)
    (hc2s : ∀ (i : Fin 2) (a : DiscreteSpace Cardinal.continuum.{0}), ∃ x, c2 x = ⟨i, some a⟩) :
    ¬ ∃ f : (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}) → AlexandroffDoubleCircle,
        Continuous f ∧ ∀ x, f (c2 x) = c1 x := by
  rintro ⟨f, hf, hfc⟩
  have := dc_t2
  have : CompactSpace (ASpace Cardinal.continuum.{0}) :=
    (isCompactSpace_iff.1 (isCompactSpace_aSpace _ Cardinal.aleph0_le_continuum)).2
  have hclosed : IsClosed (Set.range f) := (isCompact_range hf).isClosed
  have hsurj : ∀ q : AlexandroffDoubleCircle, ∃ p, f p = q := by
    intro q
    have hsub : closure (Set.range c1) ⊆ Set.range f :=
      closure_minimal (by rintro _ ⟨x, rfl⟩; exact ⟨c2 x, hfc x⟩) hclosed
    have hq : q ∈ closure (Set.range c1) := by
      rw [hc1d.closure_range]
      trivial
    exact hsub hq
  have hC2img : ∀ p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0}, p.2 ≠ none → (f p).1 ∈ circleC2 := by
    rintro ⟨i, y⟩ hy
    cases y with
    | none => exact absurd rfl hy
    | some a =>
      obtain ⟨x, hx⟩ := hc2s i a
      have h := hfc x
      rw [hx] at h
      rw [h]
      exact hc1C2 x
  have hcase : ∀ q : AlexandroffDoubleCircle, q.1 ∈ circleC1 → q = f ⟨0, none⟩ ∨ q = f ⟨1, none⟩ := by
    intro q hq
    obtain ⟨⟨i, y⟩, hp⟩ := hsurj q
    cases y with
    | none =>
      rw [← hp]
      fin_cases i
      · exact Or.inl rfl
      · exact Or.inr rfl
    | some a =>
      have h2 := hC2img ⟨i, some a⟩ (Option.some_ne_none a)
      rw [hp] at h2
      exact (dc_C1_C2 hq h2).elim
  have h01 : dcPt 0 ≠ dcPt (Real.pi / 2) := by
    intro h
    have h' := congrArg (fun q : AlexandroffDoubleCircle => q.1.1) h
    norm_num [dcPt, dcPsi, dcOfC1] at h'
  have h02 : dcPt 0 ≠ dcPt Real.pi := by
    intro h
    have h' := congrArg (fun q : AlexandroffDoubleCircle => q.1.1) h
    norm_num [dcPt, dcPsi, dcOfC1] at h'
  have h12 : dcPt (Real.pi / 2) ≠ dcPt Real.pi := by
    intro h
    have h' := congrArg (fun q : AlexandroffDoubleCircle => q.1.1) h
    norm_num [dcPt, dcPsi, dcOfC1] at h'
  rcases hcase (dcPt 0) (dcPsi_mem 0) with a | a <;>
    rcases hcase (dcPt (Real.pi / 2)) (dcPsi_mem _) with b | b <;>
    rcases hcase (dcPt Real.pi) (dcPsi_mem _) with c | c <;>
    first
    | exact h01 (a.trans b.symm)
    | exact h02 (a.trans c.symm)
    | exact h12 (b.trans c.symm)

private lemma no_g (c1 : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle)
    (c2 : DiscreteSpace Cardinal.continuum.{0} → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}))
    (hc1i : Function.Injective c1)
    (hc2s : ∀ (i : Fin 2) (a : DiscreteSpace Cardinal.continuum.{0}), ∃ x, c2 x = ⟨i, some a⟩) :
    ¬ ∃ g : AlexandroffDoubleCircle → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}),
        Continuous g ∧ ∀ x, g (c1 x) = c2 x := by
  rintro ⟨g, hg, hgc⟩
  have := dc_compactSpace
  have : Infinite (DiscreteSpace Cardinal.continuum.{0}) :=
    Cardinal.infinite_iff.2 (by rw [mk_discreteSpace]; exact Cardinal.aleph0_le_continuum)
  -- `C₁` is connected, so `g` maps it into a single clopen piece of the sum
  have hconst : ∀ t : ℝ, (g (dcPt t)).1 = (g (dcPt 0)).1 := by
    intro t
    have hcl : IsClopen ((fun t : ℝ => g (dcPt t)) ⁻¹'
        {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = (g (dcPt 0)).1}) :=
      (dc_fiber_clopen (g (dcPt 0)).1).preimage (hg.comp dc_continuous_param)
    rcases isClopen_iff.1 hcl with h | h
    · have h0 : (0:ℝ) ∈ ((fun t : ℝ => g (dcPt t)) ⁻¹'
          {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = (g (dcPt 0)).1}) := rfl
      rw [h] at h0
      simp at h0
    · have ht : t ∈ ((fun t : ℝ => g (dcPt t)) ⁻¹'
          {p : Σ _ : Fin 2, ASpace Cardinal.continuum.{0} | p.1 = (g (dcPt 0)).1}) := by
        rw [h]; trivial
      exact ht
  obtain ⟨j, hj⟩ : ∃ j : Fin 2, j ≠ (g (dcPt 0)).1 := by
    have hex : ∀ i : Fin 2, ∃ j : Fin 2, j ≠ i := fun i => by
      fin_cases i
      · exact ⟨1, by decide⟩
      · exact ⟨0, by decide⟩
    exact hex _
  -- the points sent into the other piece form a closed, compact, discrete, infinite set
  set Y : Set AlexandroffDoubleCircle := {q | (g q).1 = j} with hYdef
  have hYclosed : IsClosed Y := (dc_fiber_clopen j).isClosed.preimage hg
  have hYC2 : ∀ q ∈ Y, q.1 ∈ circleC2 := by
    intro q hq
    rcases dc_mem_cases q with h1 | h2
    · exfalso
      obtain ⟨t, -, ht⟩ := dcPsi_param q.1 h1
      have hq' : q = dcPt t := dc_ext ht
      have hq2 : (g q).1 = (g (dcPt 0)).1 := by rw [hq']; exact hconst t
      exact hj (hq2 ▸ (show (g q).1 = j from hq)).symm
    · exact h2
  have hYcpt : IsCompact Y := hYclosed.isCompact
  obtain ⟨F, hFY, hFfin, hcov⟩ := hYcpt.elim_finite_subcover_image
    (b := Y) (c := fun q : AlexandroffDoubleCircle => ({q} : Set AlexandroffDoubleCircle))
    (fun q hq => dc_isOpen_singleton (hYC2 q hq))
    (fun q hq => Set.mem_iUnion₂.2 ⟨q, hq, rfl⟩)
  have hYfin : Y.Finite := hFfin.subset (fun q hq => by
    obtain ⟨i, hi, hqi⟩ := Set.mem_iUnion₂.1 (hcov hq)
    rw [Set.mem_singleton_iff.1 hqi]
    exact hi)
  have hsel : ∀ a : DiscreteSpace Cardinal.continuum.{0}, ∃ x, c2 x = ⟨j, some a⟩ :=
    fun a => hc2s j a
  choose xa hxa using hsel
  have hYinf : Y.Infinite := by
    apply Set.infinite_of_injective_forall_mem (f := fun a => c1 (xa a))
    · intro a b hab
      have h1 : xa a = xa b := hc1i hab
      have h2 : c2 (xa a) = c2 (xa b) := by rw [h1]
      rw [hxa a, hxa b] at h2
      exact Option.some_injective _ (eq_of_heq (Sigma.mk.inj_iff.1 h2).2)
    · intro a
      show (g (c1 (xa a))).1 = j
      rw [hgc, hxa a]
  exact hYinf hYfin

/-- Engelking 3.5.14: the Alexandroff double circle compactification of `D(𝔠)` and the compactification
`A(𝔠) ⊕ A(𝔠)` of `D(𝔠)` are incomparable for the order of compactifications: there are dense embeddings `c₁`
and `c₂` of `D(𝔠)` into them such that neither compactification maps continuously onto the other while fixing
`D(𝔠)` pointwise. Here the order is `K₁ ≤ K₂` iff some continuous `f : K₂ → K₁` satisfies `f ∘ c₂ = c₁`. -/
theorem alexandroffDoubleCircle_and_aSpaceSum_incomparable :
    ∃ (c₁ : DiscreteSpace Cardinal.continuum.{0} → AlexandroffDoubleCircle)
      (c₂ : DiscreteSpace Cardinal.continuum.{0} → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0})),
      IsEmbedding c₁ ∧ DenseRange c₁ ∧ IsEmbedding c₂ ∧ DenseRange c₂ ∧
        ¬ (∃ f : (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}) → AlexandroffDoubleCircle,
            Continuous f ∧ ∀ x : DiscreteSpace Cardinal.continuum.{0}, f (c₂ x) = c₁ x) ∧
        ¬ (∃ g : AlexandroffDoubleCircle → (Σ _ : Fin 2, ASpace Cardinal.continuum.{0}),
            Continuous g ∧ ∀ x : DiscreteSpace Cardinal.continuum.{0}, g (c₁ x) = c₂ x) := by
  obtain ⟨c1, hc1e, hc1d, hc1C2, hc1s⟩ := c1_exists
  obtain ⟨c2, hc2e, hc2d, hc2s⟩ :=
    sum_aSpace_exists Cardinal.continuum.{0} Cardinal.aleph0_le_continuum 2 (by norm_num)
  exact ⟨c1, c2, hc1e, hc1d, hc2e, hc2d, no_f c1 c2 hc1d hc1C2 hc2s,
    no_g c1 c2 hc1e.injective hc2s⟩

end Engelking
