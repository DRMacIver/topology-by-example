/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import all TopologyByExample.OpenProblems.Resolved.SorgenfreyExtension
import Mathlib.Topology.Separation.PerfectlyNormal

/-!
# Extending functions from subspaces of the Michael line times Baire space

We study the ordinary closed set left by the failure of a cozero cover of the zeros
of a denominator. Continuity along the rational fibres and a category argument force
large function values in every ordinary patch, on sets of horizontal coordinates
which cannot be covered by countably many closed sets of irrationals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.MichaelExtension

open Set Filter Topology TopologicalSpace MichaelLine

private abbrev M := MichaelLine
private abbrev Y := ℕ → ℕ
private abbrev X := M × Y
private abbrev E := ℝ × Y

private def π (x : X) : E := (toReal x.1, x.2)
private def R : Set M := {x | ¬ Irrational (toReal x)}

private theorem cont : Continuous π := (continuous_toReal.comp continuous_fst).prodMk continuous_snd

private theorem π_inj : Function.Injective π := fun _ _ e ↦
  Prod.ext (toReal.injective (congrArg Prod.fst e)) (congrArg Prod.snd e)

/-- A cozero set separates the indicated set from the given subspace. -/
private def Good {T : Type} [TopologicalSpace T] (A B : Set T) :=
  ∃ h : C(T, ℝ), (∀ x ∈ A, h x = 0) ∧ ∀ x ∈ B, h x ≠ 0

private theorem Good.mono {T : Type} [TopologicalSpace T] {A B D : Set T}
    (h : Good A B) (hd : D ⊆ B) : Good A D := by
  obtain ⟨f, hf, hb⟩ := h
  exact ⟨f, hf, fun x hx ↦ hb x (hd hx)⟩

private theorem good_iUnion {T I : Type} [TopologicalSpace T] [Countable I] {A : Set T}
    {B : I → Set T} (h : ∀ i, Good A (B i)) : Good A (⋃ i, B i) := by
  choose f hf hg using h
  let F (x : T) (i : I) := f i x
  have hc : Continuous F := continuous_pi fun i ↦ (f i).continuous
  let _ := metrizableSpaceMetric (I → ℝ)
  refine ⟨⟨fun x ↦ dist (F x) 0, hc.dist continuous_const⟩,
    fun x hx ↦ dist_eq_zero.mpr (funext fun i ↦ hf i x hx), fun x hx he ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hx
  exact hg i x hi (congrFun (show F x = 0 from dist_eq_zero.mp he) i)

private theorem Good.union {T : Type} [TopologicalSpace T] {A B D : Set T}
    (h : Good A B) (k : Good A D) : Good A (B ∪ D) := by
  let F (b : Bool) := if b then B else D
  have hf : ∀ b, Good A (F b) := by intro b; cases b <;> assumption
  exact (good_iUnion hf).mono fun _ hx ↦ hx.elim (fun hb ↦ mem_iUnion.mpr ⟨true, hb⟩)
    (fun hd ↦ mem_iUnion.mpr ⟨false, hd⟩)

private theorem zero_fn {T : Type} [TopologicalSpace T] [PerfectlyNormalSpace T]
    {A : Set T} (ha : IsClosed A) :
    ∃ f : C(T, ℝ), (∀ x, f x = 0 ↔ x ∈ A) ∧ ∀ x, 0 ≤ f x := by
  obtain ⟨f, he, hn⟩ := perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    inferInstance A ha
  exact ⟨f, fun x ↦ by rw [he]; rfl, fun x ↦ (hn x).1⟩

private theorem vertical_cont {x : X} (hx : x.1 ∉ R) {f : X → ℝ}
    (hf : Continuous (fun y ↦ f (x.1, y))) : ContinuousAt f x := by
  have hi : ∀ᶠ z in 𝓝 x, z.1 = x.1 :=
    (continuous_fst.continuousAt (x := x)) ((isOpen_singleton (not_not.mp hx)).mem_nhds rfl)
  exact (hf.comp continuous_snd).continuousAt.congr (hi.mono fun z hz ↦ by
    change f (x.1, z.2) = f z
    rw [← hz])

private theorem rational_mem {A : Set X} (ha : IsClosed A) {x : X} (hr : x.1 ∈ R)
    (hx : π x ∈ closure (π '' A)) : x ∈ A := by
  by_contra hn
  obtain ⟨U, hu, V, hv, hsub⟩ := mem_nhds_prod_iff.mp (ha.isOpen_compl.mem_nhds hn)
  obtain ⟨W, hw, hwu⟩ := (mem_nhds_of_not_irrational hr).mp hu
  obtain ⟨_, hy, y, hya, rfl⟩ := mem_closure_iff_nhds.mp hx (W ×ˢ V)
    (mem_nhds_prod_iff.mpr ⟨W, hw, V, hv, Subset.rfl⟩)
  exact hsub ⟨hwu hy.1, hy.2⟩ hya

/-- Horizontal exceptions can be handled independently on the isolated fibres. -/
private theorem strip {A : Set X} (ha : IsClosed A) {K : Set M} (hk : Good R K) :
    Good A {x | x ∉ A ∧ x.1 ∈ K} := by
  obtain ⟨g, hg, hK⟩ := hk
  choose f he hb using fun m : M ↦ perfectlyNormalSpace_iff_forall_isClosed_preimage_zero.mp
    inferInstance _ (ha.preimage
      (show Continuous (fun y : Y ↦ (m, y)) from continuous_const.prodMk continuous_id))
  let u (x : X) := |g x.1| * f x.1 x.2
  have hc : Continuous u := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : x.1 ∈ R
    · have h₀ : u x = 0 := by simp [u, hg _ hx]
      have h₁ : Tendsto (fun z : X ↦ |g z.1|) (𝓝 x) (𝓝 0) := by
        simpa [hg _ hx] using (g.continuous.comp continuous_fst).abs.tendsto x
      rw [ContinuousAt, h₀]
      exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h₁
        (fun z ↦ mul_nonneg (abs_nonneg _) (hb _ _).1)
        (fun z ↦ mul_le_of_le_one_right (abs_nonneg _) (hb _ _).2)
    · exact vertical_cont hx ((continuous_const (y := |g x.1|)).mul (f x.1).continuous)
  have hf (x : X) : f x.1 x.2 = 0 ↔ x ∈ A :=
    (Set.ext_iff.mp (he x.1) x.2).symm
  refine ⟨⟨u, hc⟩, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · change u x = 0
    simp [u, (hf x).mpr hx]
  · exact mul_ne_zero (abs_ne_zero.mpr (hK _ hx.2)) (mt (hf x).mp hx.1)

/-- A bounded extension property forces closedness here. -/
private theorem closed {A : Set X} (ha : IsCStarEmbedded A) : IsClosed A := by
  apply isClosed_of_closure_subset
  intro x hx
  by_contra hn
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  let _ := metrizableSpaceMetric E
  let d (a : A) := dist (π a) (π x)
  have hd (a : A) : 0 < d a := dist_pos.mpr fun h ↦ hn (π_inj h ▸ a.property)
  let f : C(A, ℝ) := ⟨fun a ↦ 1 / d a, continuous_const.div
    ((cont.comp continuous_subtypeVal).dist continuous_const) fun a ↦ (hd a).ne'⟩
  let D (n : ℕ) := (Subtype.val : A → X) ⁻¹' U n
  have hlarge (n : ℕ) (N : ℝ) : ∃ a ∈ D n, N < |f a| := by
    have hpos : 0 < |N| + 1 := by positivity
    have hb : (π ⁻¹' Metric.ball (π x) (1 / (|N| + 1))) ∈ 𝓝 x :=
      cont.continuousAt (Metric.ball_mem_nhds _ (by positivity))
    obtain ⟨z, ⟨hz, hbz⟩, hza⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem (hu.mem n) hb)
    let a : A := ⟨z, hza⟩
    have hl := one_div_lt_one_div_of_lt (hd a) (show d a < 1 / (|N| + 1) from hbz)
    rw [one_div_one_div] at hl
    exact ⟨a, hz, ((le_abs_self N).trans_lt ((lt_add_one _).trans hl)).trans_le (le_abs_self _)⟩
  obtain ⟨g, hg, he⟩ := SorgenfreyExtension.alternate f D hlarge
  obtain ⟨G, hG⟩ := ha g ⟨1, fun a ↦ (abs_of_nonneg (hg a).1).le.trans (hg a).2⟩
  obtain ⟨n, _, hn⟩ := hu.toHasBasis.mem_iff.mp
    (G.continuous.continuousAt (x := x) (Metric.ball_mem_nhds _ (show 0 < (1 : ℝ) / 3 by norm_num)))
  obtain ⟨⟨a, ha, h₀⟩, ⟨b, hb, h₁⟩⟩ := he n
  have h₀' : dist (G a) (G x) < 1 / 3 := hn ha
  have h₁' : dist (G b) (G x) < 1 / 3 := hn hb
  rw [Real.dist_eq, hG, h₀] at h₀'
  rw [Real.dist_eq, hG, h₁] at h₁'
  linarith [(abs_lt.mp h₀').1, (abs_lt.mp h₁').2]

private def test (A : Set X) (K : Set ℝ) (U : Set E) : Set X :=
  {x ∈ A | toReal x.1 ∈ K ∧ π x ∈ closure U}

/-- At rational points the denominator can vanish only away from the ordinary
closure of the subspace. At irrational points the horizontal coordinate is isolated. -/
private theorem good_patch {A Z : Set X} (ha : IsClosed A) (hz : ∀ x ∈ Z, x ∉ A)
    {K : Set ℝ} (hk : IsClosed K) {U : Set E} (ho : IsOpen U)
    (hs : Good R (Prod.fst '' test A K U)) :
    Good A {x ∈ Z | toReal x.1 ∈ K ∧ π x ∈ U} := by
  classical
  obtain ⟨g, hg, hs⟩ := hs
  obtain ⟨f, hf, hf₀⟩ := zero_fn hk
  obtain ⟨v, hv, hv₀⟩ := zero_fn (isClosed_closure (s := π '' A))
  obtain ⟨w, hw, _⟩ := zero_fn ho.isClosed_compl
  let u (m : M) := f (toReal m) + |g m|
  have hu : Continuous u := (f.continuous.comp continuous_toReal).add g.continuous.abs
  have hp (m : M) : 0 ≤ u m := add_nonneg (hf₀ _) (abs_nonneg _)
  have hu₀ (m : M) : u m = 0 ↔ toReal m ∈ K ∧ g m = 0 := by
    unfold u
    rw [add_eq_zero_iff_of_nonneg (hf₀ _) (abs_nonneg _), abs_eq_zero, hf]
  let d (x : X) := if u x.1 = 0 then 1 else min 1 (v (π x) / u x.1)
  let F (x : X) := w (π x) * d x
  have hc : Continuous F := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases hx : π x ∈ closure U
    · apply (w.continuous.comp cont).continuousAt.mul
      by_cases hu' : u x.1 = 0
      · by_cases hr : x.1 ∈ R
        · have hv' : 0 < v (π x) := (hv₀ _).lt_of_ne' fun he ↦ by
            have hxa := rational_mem ha hr ((hv _).mp he)
            have hxm := (hu₀ _).mp hu'
            exact hs _ ⟨x, ⟨hxa, hxm.1, hx⟩, rfl⟩ hxm.2
          have he : ∀ᶠ y in 𝓝 x, u y.1 < v (π y) :=
            (isOpen_lt (hu.comp continuous_fst) (v.continuous.comp cont)).mem_nhds
              (show u x.1 < v (π x) by rwa [hu'])
          apply (continuousAt_const (y := (1 : ℝ))).congr
          filter_upwards [he] with y hy
          unfold d
          split
          · rfl
          · rename_i hn
            exact (min_eq_left ((one_le_div ((hp _).lt_of_ne' hn)).mpr hy.le)).symm
        · apply vertical_cont hr
          simp only [d, ite_eq_left hu']
          exact continuous_const
      · have hh := (v.continuous.comp cont).continuousAt.div
          (hu.comp continuous_fst).continuousAt hu'
        have hcont : ContinuousAt (fun y ↦ min (1 : ℝ) (v (π y) / u y.1)) x :=
          (continuousAt_const (y := (1 : ℝ))).min hh
        apply hcont.congr
        filter_upwards [(isOpen_ne_fun (hu.comp continuous_fst) continuous_const).mem_nhds
          hu'] with y hy
        exact (ite_eq_right (show u y.1 ≠ 0 from hy)).symm
    · apply (continuousAt_const (y := (0 : ℝ))).congr
      filter_upwards [(isClosed_closure.isOpen_compl.preimage cont).mem_nhds hx] with y hy
      have h : w (π y) = 0 := (hw _).mpr fun h ↦ hy (subset_closure h)
      simp [F, h]
  have H : Good A {x | F x ≠ 0} := by
    refine ⟨⟨F, hc⟩, fun x hx ↦ ?_, fun _ h ↦ h⟩
    change F x = 0
    by_cases h : π x ∈ U
    · have hn : u x.1 ≠ 0 := fun he ↦
        hs _ ⟨x, ⟨hx, ((hu₀ _).mp he).1, subset_closure h⟩, rfl⟩ ((hu₀ _).mp he).2
      have hv' := (hv (π x)).mpr (subset_closure (mem_image_of_mem _ hx))
      simp [F, d, hn, hv']
    · simp [F, (hw _).mpr h]
  have HG : Good R {m | g m ≠ 0} := ⟨g, hg, fun _ h ↦ h⟩
  apply (H.union (strip ha HG)).mono
  rintro x ⟨hx, hk, hU⟩
  by_cases h : g x.1 = 0
  · have hu' := (hu₀ _).mpr ⟨hk, h⟩
    have hw' : w (π x) ≠ 0 := fun h ↦ (hw _).mp h hU
    exact Or.inl (show F x ≠ 0 by simpa only [F, d, ite_eq_left hu', mul_one] using hw')
  · exact Or.inr ⟨hz x hx, h⟩

private def horiz (g : C(X, ℝ)) (D : Set ℝ) (V : Set Y) : Set ℝ :=
  toReal '' {m | ∀ y ∈ V, g (m, y) ∈ D}

private theorem exceptions (g : C(X, ℝ)) {D : Set ℝ} (hd : IsClosed D) (V : Set Y) :
    Good R {m | toReal m ∈ closure (horiz g D V) ∧ ∃ y ∈ V, g (m, y) ∉ D} := by
  classical
  let K := closure (horiz g D V)
  have rat (m : M) (hr : m ∈ R) (hk : toReal m ∈ K) (y : Y) (hy : y ∈ V) :
      g (m, y) ∈ D := by
    by_contra hn
    have hc : Continuous (fun z ↦ g (z, y)) :=
      g.continuous.comp (continuous_id.prodMk continuous_const)
    obtain ⟨U, hu, hs⟩ := (mem_nhds_of_not_irrational hr).mp
      ((hd.isOpen_compl.preimage hc).mem_nhds hn)
    obtain ⟨_, hU, w, hw, rfl⟩ := mem_closure_iff_nhds.mp hk U hu
    exact hs hU (hw y hy)
  obtain ⟨f, hf, hf₀⟩ := zero_fn hd
  obtain ⟨S, hs, hden⟩ := exists_countable_dense V
  have : Countable S := hs.to_subtype
  let L (p : S × ℕ) := {m : M | toReal m ∈ K ∧ 1 / ((p.2 : ℝ) + 1) ≤ f (g (m, p.1.val.val))}
  have hl (p : S × ℕ) : Good R (L p) := by
    have hn (m : M) (hm : m ∈ L p) : m ∉ R := by
      intro hr
      have h := hm.2
      rw [(hf _).mpr (rat m hr hm.1 _ p.1.val.property)] at h
      exact (by positivity : 0 < 1 / ((p.2 : ℝ) + 1)).not_ge h
    have hcl : IsClopen (L p) :=
      ⟨(isClosed_closure.preimage continuous_toReal).inter
        (isClosed_le continuous_const (f.continuous.comp
          (g.continuous.comp (continuous_id.prodMk continuous_const)))),
        isOpen_of_forall_irrational fun m hm ↦ not_not.mp (hn m hm)⟩
    refine ⟨⟨_, hcl.continuous_indicator (continuous_const (y := (1 : ℝ)))⟩,
      fun m hr ↦ indicator_of_notMem (mt (hn m) (not_not.mpr hr)) (fun _ ↦ (1 : ℝ)),
      fun m hm ↦ ?_⟩
    exact (indicator_of_mem hm (fun _ ↦ (1 : ℝ))).trans_ne one_ne_zero
  apply (good_iUnion hl).mono
  rintro m ⟨hm, y, hy, hn⟩
  have hc : Continuous (fun z : V ↦ g (m, z.val)) :=
    g.continuous.comp (continuous_const.prodMk continuous_subtypeVal)
  obtain ⟨z, hz, hn'⟩ := hden.exists_mem_open (hd.isOpen_compl.preimage hc) ⟨⟨y, hy⟩, hn⟩
  have hpos : 0 < f (g (m, z.val)) := (hf₀ _).lt_of_ne' fun h ↦ hn' ((hf _).mp h)
  obtain ⟨n, hl⟩ := exists_nat_one_div_lt hpos
  exact mem_iUnion.mpr ⟨(⟨z, hz⟩, n), hm, hl.le⟩

private def proj (C U : Set E) : Set ℝ := closure (Prod.fst '' (C ∩ U))

private theorem smaller {T : Type} [TopologicalSpace T] [RegularSpace T]
    [SecondCountableTopology T] {x : T} {U : Set T} (hu : U ∈ 𝓝 x) :
    ∃ b : countableBasis T, x ∈ b.val ∧ closure b.val ⊆ U := by
  obtain ⟨V, hv, ho, hs⟩ := exists_mem_nhds_isClosed_subset hu
  obtain ⟨B, hb, hx, hB⟩ := (isBasis_countableBasis T).exists_subset_of_mem_open
    (mem_interior_iff_mem_nhds.mpr hv) isOpen_interior
  exact ⟨⟨B, hb⟩, hx, (closure_minimal (hB.trans interior_subset) ho).trans hs⟩

/-- An ordinary patch and its closed horizontal projection admit one uniform
alternative outside a small set of horizontal coordinates. -/
private theorem patch {C U : Set E} (hc : IsClosed C) (ho : IsOpen U)
    (hu : (C ∩ U).Nonempty) (g : C(X, ℝ))
    (D : Bool → Set ℝ) (hd : ∀ i, IsClosed (D i)) (hn : ∀ r, ∃ i, D i ∈ 𝓝 r) :
    ∃ (b : countableBasis E) (i : Bool) (L : Set M), (C ∩ b.val).Nonempty ∧
      closure b.val ⊆ U ∧ Good R L ∧
      ∀ x : X, π x ∈ closure b.val → toReal x.1 ∈ proj C b.val → x.1 ∉ L → g x ∈ D i := by
  classical
  have : IsCompletelyMetrizableSpace C := hc.isCompletelyMetrizableSpace
  let I := {p : Bool × ↥(countableBasis Y) × ↥(countableBasis Y) //
    closure p.2.1.val ⊆ p.2.2.val}
  let K (p : I) := closure (horiz g (D p.val.1) p.val.2.2.val)
  let F (p : I) : Set C := Subtype.val ⁻¹' (K p ×ˢ closure p.val.2.1.val)
  have hcl : ∀ p, IsClosed (F p) := fun _ ↦
    (isClosed_closure.prod isClosed_closure).preimage continuous_subtypeVal
  have hcov : ⋃ p, F p = univ := by
    apply eq_univ_of_forall
    intro z
    let m := toReal.symm z.val.1
    obtain ⟨i, hi⟩ := hn (g (m, z.val.2))
    have hcg : Continuous (fun y ↦ g (m, y)) := g.continuous.comp
      (continuous_const.prodMk continuous_id)
    obtain ⟨V, hv, hs⟩ := smaller (hcg.continuousAt (x := z.val.2) hi)
    obtain ⟨W, hw, hwv⟩ := smaller ((isOpen_of_mem_countableBasis V.property).mem_nhds hv)
    refine mem_iUnion.mpr ⟨⟨(i, W, V), hwv⟩, subset_closure ?_, subset_closure hw⟩
    exact ⟨m, fun y hy ↦ hs (subset_closure hy), toReal.apply_symm_apply _⟩
  obtain ⟨z, hi, hz⟩ := (dense_iUnion_interior_of_closed hcl hcov).exists_mem_open
    (ho.preimage (continuous_subtypeVal (p := (· ∈ C)))) (by
      obtain ⟨z, hz, hu⟩ := hu
      exact ⟨⟨z, hz⟩, hu⟩)
  obtain ⟨p, hp⟩ := mem_iUnion.mp hi
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := F p))
  have hzw : z.val ∈ W := show z ∈ Subtype.val ⁻¹' W from he.symm ▸ hp
  have hsv := p.property (interior_subset hp).2
  have hv : IsOpen (Prod.snd ⁻¹' p.val.2.2.val : Set E) :=
    (isOpen_of_mem_countableBasis p.val.2.2.property).preimage continuous_snd
  obtain ⟨b, hb, hsub⟩ := smaller ((ho.inter (hw.inter hv)).mem_nhds
    (show z.val ∈ _ from ⟨hz, hzw, hsv⟩))
  have hbk : proj C b.val ⊆ K p := by
    refine closure_minimal ?_ isClosed_closure
    rintro _ ⟨a, ⟨ha, hab⟩, rfl⟩
    have hi' : (⟨a, ha⟩ : C) ∈ interior (F p) := by
      rw [← he]
      exact (hsub (subset_closure hab)).2.1
    exact (interior_subset hi').1
  refine ⟨b, p.val.1, _, ⟨z.val, z.property, hb⟩, hsub.trans inter_subset_left,
    exceptions g (hd p.val.1) p.val.2.2.val, ?_⟩
  exact fun x hx hk hxl ↦ Classical.byContradiction fun h ↦ hxl ⟨hbk hk, x.2, (hsub hx).2.2, h⟩

private def Hard (A Z : Set X) (C : Set E) :=
  ∀ U : Set E, IsOpen U → (C ∩ U).Nonempty → ¬ Good A {x ∈ Z | π x ∈ C ∩ U}

private theorem kernel {A Z : Set X} (hz : ¬ Good A Z) :
    ∃ C : Set E, IsClosed C ∧ C.Nonempty ∧ Hard A Z C := by
  let I := {b : countableBasis E // Good A (Z ∩ π ⁻¹' b.val)}
  let T := ⋃ i : I, Z ∩ π ⁻¹' i.val.val
  have ht : Good A T := good_iUnion fun i : I ↦ i.property
  let C := closure (π '' (Z \ T))
  have hn : (Z \ T).Nonempty := by
    by_contra h
    exact hz (ht.mono fun x hx ↦ Classical.byContradiction fun hn ↦ h ⟨x, hx, hn⟩)
  refine ⟨C, isClosed_closure, (hn.image π).mono subset_closure, ?_⟩
  rintro U ho ⟨z, hz, hu⟩ hg
  obtain ⟨_, hv, x, ⟨hx, hxt⟩, rfl⟩ := mem_closure_iff.mp hz U ho hu
  obtain ⟨B, hb, hxb, hbu⟩ := (isBasis_countableBasis E).exists_subset_of_mem_open hv ho
  have hbg : Good A (Z ∩ π ⁻¹' B) := by
    apply (ht.union hg).mono
    rintro y ⟨hy, hyb⟩
    exact or_iff_not_imp_left.mpr fun hn ↦
      ⟨hy, subset_closure (mem_image_of_mem _ ⟨hy, hn⟩), hbu hyb⟩
  exact hxt (mem_iUnion.mpr ⟨⟨⟨B, hb⟩, hbg⟩, hx, hxb⟩)

private def fibre {A : Set X} (C U : Set E) (f : C(A, ℝ)) (D : Set ℝ) :=
  Prod.fst '' {x : X | ∃ a : A, x = a.val ∧ a.val ∈ test A (proj C U) U ∧ |f a| ∈ D}

private theorem force_large {A Z : Set X} {C U : Set E} (ha : IsClosed A)
    (hz : ∀ x ∈ Z, x ∉ A) (hc : IsClosed C) (hh : Hard A Z C)
    {f : C(A, ℝ)} {H : C(X, ℝ)} (he : ∀ a : A, H a = 1 / (1 + |f a|))
    (hzero : ∀ x ∈ Z, H x = 0) (ho : IsOpen U) (hu : (C ∩ U).Nonempty) (N : ℝ) :
    ¬ Good R (fibre C U f (Ioi N)) := by
  intro hsmall
  let s := 1 / (2 + |N|)
  have hs : 0 < s := by unfold s; positivity
  let D (i : Bool) := if i then Ici (s / 2) else Iic s
  have hd : ∀ i, IsClosed (D i)
    | false => isClosed_Iic
    | true => isClosed_Ici
  have hn (r : ℝ) : ∃ i, D i ∈ 𝓝 r := by
    rcases lt_or_ge r s with hl | hg
    · exact ⟨false, Iic_mem_nhds hl⟩
    · exact ⟨true, Ici_mem_nhds ((half_lt_self hs).trans_le hg)⟩
  obtain ⟨b, i, L, hb, hbu, hl, hp⟩ := patch hc ho hu H D hd hn
  apply hh b.val (isOpen_of_mem_countableBasis b.property) hb
  cases i with
  | true =>
    apply (strip ha hl).mono
    rintro x ⟨hx, hxc, hxb⟩
    refine ⟨hz _ hx, Classical.byContradiction fun h ↦ ?_⟩
    have hle : s / 2 ≤ H x := hp x (subset_closure hxb)
      (subset_closure (mem_image_of_mem _ ⟨hxc, hxb⟩)) h
    exact (half_pos hs).not_ge ((hzero x hx) ▸ hle)
  | false =>
    have hsm : Good R (Prod.fst '' test A (proj C b.val) b.val) := by
      apply (hl.union hsmall).mono
      rintro _ ⟨x, ⟨hx, hk, hxb⟩, rfl⟩
      apply or_iff_not_imp_left.mpr
      intro hnl
      let a : A := ⟨x, hx⟩
      have hle : H a ≤ s := hp x hxb hk hnl
      rw [he] at hle
      have hf : N < |f a| := by
        by_contra! h
        exact hle.not_gt (one_div_lt_one_div_of_lt (by positivity) (by linarith [le_abs_self N]))
      have hku : toReal x.1 ∈ proj C U :=
        closure_mono (image_mono (inter_subset_inter_right _ (subset_closure.trans hbu))) hk
      exact ⟨x, ⟨a, rfl, ⟨hx, hku, subset_closure (hbu hxb)⟩, hf⟩, rfl⟩
    apply (good_patch ha hz isClosed_closure (isOpen_of_mem_countableBasis b.property) hsm).mono
    rintro x ⟨hx, hxc, hxb⟩
    exact ⟨hx, subset_closure (mem_image_of_mem _ ⟨hxc, hxb⟩), hxb⟩

/-- Two colours of widely spaced intervals, each witnessing a nonsmall horizontal
projection for all the prescribed tests. -/
private theorem alternate {A : Set X} {C : Set E} {f : C(A, ℝ)}
    {I : Type} [Countable I] [Nonempty I] (U : I → Set E)
    (hl : ∀ i (N : ℝ), ¬ Good R (fibre C (U i) f (Ioi N))) :
    ∃ g : C(ℝ, ℝ), (∀ x, g x ∈ Icc (0 : ℝ) 1) ∧
      ∀ i, ¬ Good R (fibre C (U i) f (g ⁻¹' {0})) ∧
        ¬ Good R (fibre C (U i) f (g ⁻¹' {1})) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (I × Bool)
  have h (n : ℕ) (r : ℝ) :
      ∃ s ≥ r, ¬ Good R (fibre C (U (e n).1) f (Icc r s)) := by
    by_contra! hn
    apply hl (e n).1 r
    apply (good_iUnion fun m : ℕ ↦ hn (r + m) (le_add_of_nonneg_right (by positivity))).mono
    rintro _ ⟨x, ⟨a, he, hxa, ha⟩, rfl⟩
    obtain ⟨m, hm⟩ := exists_nat_gt (|f a| - r)
    exact mem_iUnion.mpr ⟨m, x, ⟨a, he, hxa, ha.le, by linarith⟩, rfl⟩
  choose pick hp hn using h
  let v : ℕ → ℝ := Nat.rec 0 (fun n r ↦ pick n r + 2)
  let u (n : ℕ) := pick n (v n)
  have hv (n : ℕ) : v (n + 1) = u n + 2 := rfl
  have hm : StrictMono v := strictMono_nat_of_lt_succ fun n ↦ by
    rw [hv]; exact (hp n _).trans_lt (by unfold u; linarith)
  let T (b : Bool) := {x | ∃ n, (e n).2 = b ∧ x ∈ Icc (v n) (u n)}
  have hd : Disjoint (closure (T false)) (closure (T true)) := by
    apply disjoint_left.mpr
    intro x h₀ h₁
    obtain ⟨a, ⟨i, hi, hia, hai⟩, ha⟩ := Metric.mem_closure_iff.mp h₀ 1 one_pos
    obtain ⟨b, ⟨j, hj, hjb, hbj⟩, hb⟩ := Metric.mem_closure_iff.mp h₁ 1 one_pos
    rw [Real.dist_eq, abs_lt] at ha hb
    rcases lt_trichotomy i j with hij | rfl | hji
    · have hle := hm.monotone (Nat.succ_le_of_lt hij)
      rw [hv] at hle
      linarith
    · exact Bool.false_ne_true (hi.symm.trans hj)
    · have hle := hm.monotone (Nat.succ_le_of_lt hji)
      rw [hv] at hle
      linarith
  obtain ⟨g, h₀, h₁, hg⟩ := exists_continuous_zero_one_of_isClosed
    isClosed_closure isClosed_closure hd
  refine ⟨g, hg, fun i ↦ ⟨fun hsmall ↦ ?_, fun hsmall ↦ ?_⟩⟩
  · obtain ⟨n, he⟩ := he (i, false)
    apply hn n (v n)
    apply hsmall.mono
    rw [he]
    rintro _ ⟨x, ⟨a, hxa, hx, ha⟩, rfl⟩
    exact ⟨x, ⟨a, hxa, hx, h₀ (subset_closure ⟨n, congrArg Prod.snd he, ha⟩)⟩, rfl⟩
  · obtain ⟨n, he⟩ := he (i, true)
    apply hn n (v n)
    apply hsmall.mono
    rw [he]
    rintro _ ⟨x, ⟨a, hxa, hx, ha⟩, rfl⟩
    exact ⟨x, ⟨a, hxa, hx, h₁ (subset_closure ⟨n, congrArg Prod.snd he, ha⟩)⟩, rfl⟩

private theorem correction {A : Set X} (hA : IsCStarEmbedded A) {f : C(A, ℝ)}
    {H : C(X, ℝ)} (he : ∀ a : A, H a = 1 / (1 + |f a|)) :
    Good A {x | H x = 0} := by
  classical
  by_contra hn
  let Z := {x | H x = 0}
  have hz (x : X) (hx : x ∈ Z) : x ∉ A := by
    intro h
    have hp : 0 < H (⟨x, h⟩ : A) := by rw [he]; positivity
    exact hp.ne' hx
  obtain ⟨C, hc, hne, hh⟩ := kernel hn
  let I := {b : countableBasis E // (C ∩ b.val).Nonempty}
  have : Nonempty I := by
    obtain ⟨x, hx⟩ := hne
    obtain ⟨b, hb, _⟩ := smaller (show univ ∈ 𝓝 x from univ_mem)
    exact ⟨⟨b, x, hx, hb⟩⟩
  let U (i : I) := i.val.val
  obtain ⟨g, hg, hprop⟩ := alternate U fun i ↦
    force_large (closed hA) hz hc hh he (fun _ h ↦ h)
      (isOpen_of_mem_countableBasis i.val.property) i.property
  let B : C(A, ℝ) := ⟨fun a ↦ g |f a|, g.continuous.comp f.continuous.abs⟩
  obtain ⟨G, hG⟩ := hA B ⟨1, fun a ↦ (abs_of_nonneg (hg _).1).le.trans (hg _).2⟩
  let D (i : Bool) := if i then Ici ((1 : ℝ) / 3) else Iic ((2 : ℝ) / 3)
  have hd : ∀ i, IsClosed (D i)
    | false => isClosed_Iic
    | true => isClosed_Ici
  have hn (r : ℝ) : ∃ i, D i ∈ 𝓝 r := by
    rcases lt_or_ge r (2 / 3) with hl | hg
    · exact ⟨false, Iic_mem_nhds hl⟩
    · exact ⟨true, Ici_mem_nhds ((show (1 : ℝ) / 3 < 2 / 3 by norm_num).trans_le hg)⟩
  obtain ⟨b, i, L, hb, _, hl, hp⟩ := patch hc isOpen_univ (by simpa using hne) G D hd hn
  cases i with
  | true =>
    apply (hprop ⟨b, hb⟩).1
    apply hl.mono
    rintro _ ⟨x, ⟨a, rfl, ⟨_, hk, hua⟩, ha⟩, rfl⟩
    by_contra h
    have hle : 1 / 3 ≤ G a := hp a hua hk h
    have h₀ : B a = 0 := ha
    rw [hG, h₀] at hle
    norm_num at hle
  | false =>
    apply (hprop ⟨b, hb⟩).2
    apply hl.mono
    rintro _ ⟨x, ⟨a, rfl, ⟨_, hk, hua⟩, ha⟩, rfl⟩
    by_contra h
    have hle : G a ≤ 2 / 3 := hp a hua hk h
    have h₁ : B a = 1 := ha
    rw [hG, h₁] at hle
    norm_num at hle

/-- Every C*-embedded subset of the Michael line times Baire space is C-embedded
(TBE-OP-3815). -/
public theorem op3815 : GeneralAndOrdered.OhtaYamazakiMichaelTimesIrrationalsCStarImpliesC := by
  intro A hA f
  let B : C(A, ℝ) := ⟨fun a ↦ f a / (1 + |f a|),
    f.continuous.div (continuous_const.add f.continuous.abs) (fun _ ↦ by positivity)⟩
  have hb (a : A) : |B a| ≤ 1 := by
    change |f a / (1 + |f a|)| ≤ 1
    rw [abs_div, abs_of_pos (show 0 < 1 + |f a| by positivity)]
    exact (div_le_one (by positivity)).mpr (by linarith)
  obtain ⟨F, hF⟩ := hA B ⟨1, hb⟩
  let H : C(X, ℝ) := ⟨fun x ↦ abs (1 - |F x|), (continuous_const.sub F.continuous.abs).abs⟩
  have hH (a : A) : H a = 1 / (1 + |f a|) := by
    change abs (1 - |F a|) = _
    rw [hF, abs_of_nonneg (sub_nonneg.mpr (hb a))]
    change 1 - |f a / (1 + |f a|)| = _
    rw [abs_div, abs_of_pos (show 0 < 1 + |f a| by positivity)]
    field_simp
    ring
  obtain ⟨d, hd, hdz⟩ := correction hA hH
  have hn (x : X) : H x + |d x| ≠ 0 := by
    have hh : 0 ≤ H x := abs_nonneg _
    rw [Ne, add_eq_zero_iff_of_nonneg hh (abs_nonneg _), abs_eq_zero]
    exact fun h ↦ hdz _ h.1 h.2
  refine ⟨⟨fun x ↦ F x / (H x + |d x|), F.continuous.div (H.continuous.add d.continuous.abs) hn⟩,
    fun a ↦ ?_⟩
  change F a / (H a + |d a|) = f a
  rw [hF, hH, hd _ a.property, abs_zero, add_zero]
  change f a / (1 + |f a|) / (1 / (1 + |f a|)) = f a
  field_simp

end TopologyByExample.OpenProblems.Resolved.MichaelExtension
