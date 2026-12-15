/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.OpenProblems.CompactOpenQuestions

/-!
# TBE-OP-6004: the homeomorphism group of the radial interval topology

The plane with the radial interval topology (a set is open when it meets every line through the
origin in an open set of the line) is not locally compact, but its homeomorphism group is a
topological group in the compact-open topology.

Every homeomorphism fixes the origin, the only point without a countable neighbourhood base. The
segment from the origin to a point `p ≠ 0` is the intersection of all connected sets containing
both ends, so a homeomorphism maps it onto the segment from the origin to the image of `p`. A
compact set lies in finitely many such segments. Hence, for a compact set `K` and a homeomorphism
`h₀`, the homeomorphisms near `h₀` map `K` into one fixed compact set, and their images of one
fixed compact set cover `K`; in a Hausdorff space these two facts give continuity of composition
and of inversion.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.RadialIntervalCompactOpen

section Criterion

variable {X : Type*} [TopologicalSpace X]

/-- A Hausdorff space whose homeomorphisms near any given one map each compact set into a fixed
compact set, and cover each compact set by their images of a fixed compact set, has a
compact-open topological homeomorphism group. -/
theorem compactOpenHomeoGroup_of_bounds [T2Space X]
    (hA : ∀ K : Set X, IsCompact K → ∀ h₀ : X ≃ₜ X, ∃ L : Set X, IsCompact L ∧
      ∃ N : Set (X ≃ₜ X), IsOpen[compactOpenHomeoTopology X] N ∧ h₀ ∈ N ∧
        ∀ h ∈ N, h '' K ⊆ L)
    (hB : ∀ K : Set X, IsCompact K → ∀ h₀ : X ≃ₜ X, ∃ S : Set X, IsCompact S ∧
      ∃ N : Set (X ≃ₜ X), IsOpen[compactOpenHomeoTopology X] N ∧ h₀ ∈ N ∧
        ∀ h ∈ N, K ⊆ h '' S) :
    CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    rintro ⟨f₀, g₀⟩ hfg₀
    obtain ⟨L, hL, Nf, hNfo, hf₀Nf, hfL⟩ := hA K hK f₀
    have hK1 : IsCompact (f₀ '' K) := hK.image f₀.continuous
    have hK2 : IsCompact (L \ g₀ ⁻¹' U) := hL.diff (hU.preimage g₀.continuous)
    have hdisj : Disjoint (f₀ '' K) (L \ g₀ ⁻¹' U) :=
      Set.disjoint_left.mpr fun _ ⟨x, hx, hxy⟩ hy2 ↦ hy2.2 (hxy ▸ hfg₀ hx)
    obtain ⟨V, W, hVo, hWo, hf₀KV, hsubW, hVW⟩ := SeparatedNhds.of_isCompact_isCompact hK1 hK2 hdisj
    have hg₀ : MapsTo g₀ (L \ W) U := fun y ⟨hyL, hyW⟩ ↦ by
      by_contra hnotU; exact hyW (hsubW ⟨hyL, hnotU⟩)
    let Af : Set (X ≃ₜ X) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f K V})
    let Bg : Set (X ≃ₜ X) := Homeomorph.toContinuousMap ⁻¹' {g : C(X, X) | MapsTo g (L \ W) U}
    have hAfo : IsOpen Af := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo hK hVo).preimage continuous_induced_dom)
    have hBgo : IsOpen Bg :=
      (ContinuousMap.isOpen_setOfPred_mapsTo (hL.diff hWo) hU).preimage continuous_induced_dom
    refine Filter.mem_of_superset
      (prod_mem_nhds (hAfo.mem_nhds ⟨hf₀Nf, fun x hx ↦ hf₀KV ⟨x, hx, rfl⟩⟩)
        (hBgo.mem_nhds hg₀)) ?_
    rintro ⟨f, g⟩ ⟨⟨hfNf, hfKV⟩, hgU⟩ x hxK
    exact hgU ⟨hfL f hfNf ⟨x, hxK, rfl⟩, Set.disjoint_left.mp hVW (hfKV hxK)⟩
  · rw [continuous_induced_rng, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hK, U, hU, rfl⟩
    rw [isOpen_iff_mem_nhds]
    intro f₀ hf₀KU
    obtain ⟨S, hS, Nf, hNfo, hf₀Nf, hfS⟩ := hB K hK f₀
    have hf₀_bad : MapsTo f₀ (S \ U) Kᶜ := fun y ⟨_, hyU⟩ hfyK ↦ by
      have : f₀.symm (f₀ y) ∈ U := hf₀KU hfyK
      rw [f₀.symm_apply_apply] at this
      exact hyU this
    let A : Set (X ≃ₜ X) :=
      Nf ∩ (Homeomorph.toContinuousMap ⁻¹' {f : C(X, X) | MapsTo f (S \ U) Kᶜ})
    have hAo : IsOpen A := hNfo.inter
      ((ContinuousMap.isOpen_setOfPred_mapsTo (hS.diff hU) hK.isClosed.isOpen_compl).preimage
        continuous_induced_dom)
    refine Filter.mem_of_superset (hAo.mem_nhds ⟨hf₀Nf, hf₀_bad⟩) ?_
    rintro f ⟨hfNf, hfbad⟩ x hxK
    obtain ⟨y, hyS, rfl⟩ := hfS f hfNf hxK
    change f.symm (f y) ∈ U
    rw [f.symm_apply_apply]
    by_contra hyU
    exact hfbad ⟨hyS, hyU⟩ hxK

end Criterion

section Radial

open RadialInterval

/-- The coordinate map of the radial interval topology to the plane. -/
def toC : RadialInterval → ℂ := toRI.symm

theorem continuous_toC : Continuous toC :=
  continuous_of_lineMap fun u _ ↦ by
    change Continuous fun t : ℝ ↦ (t : ℂ) * u
    fun_prop

/-- The origin. -/
def o : RadialInterval := toRI 0

/-- The points `t p` with `t ∈ J`, as a set cut out by the coordinate `z / p`. -/
theorem image_lineMap_eq {p : ℂ} (hp : p ≠ 0) (J : Set ℝ) :
    lineMap p '' J = {z | (toC z / p).im = 0 ∧ (toC z / p).re ∈ J} := by
  ext z
  constructor
  · rintro ⟨t, ht, rfl⟩
    change ((t : ℂ) * p / p).im = 0 ∧ ((t : ℂ) * p / p).re ∈ J
    rw [mul_div_cancel_right₀ _ hp]
    simpa using ht
  · rintro ⟨him, hre⟩
    refine ⟨_, hre, ?_⟩
    change toRI (((toC z / p).re : ℂ) * p) = z
    have : ((toC z / p).re : ℂ) = toC z / p := Complex.ext (by simp) (by simp [him])
    rw [this, div_mul_cancel₀ _ hp]
    rfl

theorem isClosed_image_lineMap {p : ℂ} (hp : p ≠ 0) {J : Set ℝ} (hJ : IsClosed J) :
    IsClosed (lineMap p '' J) := by
  rw [image_lineMap_eq hp]
  have hc : Continuous fun z ↦ toC z / p := continuous_toC.div_const p
  exact (isClosed_eq (Complex.continuous_im.comp hc) continuous_const).inter
    (hJ.preimage (Complex.continuous_re.comp hc))

theorem isOpen_image_lineMap {p : ℂ} (hp : p ≠ 0) {J : Set ℝ} (hJ : IsOpen J) (h0 : 0 ∉ J) :
    IsOpen (lineMap p '' J) := by
  rw [image_lineMap_eq hp, isOpen_iff]
  intro u _
  have hre (t : ℝ) : (toC (lineMap u t) / p).re = t * (u / p).re := by
    change ((t : ℂ) * u / p).re = _
    rw [mul_div_assoc, Complex.re_ofReal_mul]
  have him (t : ℝ) : (toC (lineMap u t) / p).im = t * (u / p).im := by
    change ((t : ℂ) * u / p).im = _
    rw [mul_div_assoc, Complex.im_ofReal_mul]
  by_cases h : (u / p).im = 0
  · convert hJ.preimage (continuous_id.mul (continuous_const (y := (u / p).re))) using 1
    ext t
    simp [hre, him, h]
  · convert isOpen_empty (X := ℝ) using 1
    ext t
    simp only [mem_preimage, mem_ofPred_eq, him, hre, mul_eq_zero, h, or_false,
      mem_empty_iff_false, iff_false, not_and]
    rintro rfl
    simpa using h0

/-- The segment from the origin to `p`. -/
def seg (p : ℂ) : Set RadialInterval := lineMap p '' Icc 0 1

theorem isCompact_seg {p : ℂ} (hp : p ≠ 0) : IsCompact (seg p) :=
  isCompact_Icc.image (continuous_lineMap hp)

theorem mem_seg {p : ℂ} {z : RadialInterval} :
    z ∈ seg p ↔ ∃ t ∈ Icc (0 : ℝ) 1, (t : ℂ) * p = toC z := by
  constructor
  · rintro ⟨t, ht, rfl⟩; exact ⟨t, ht, rfl⟩
  · rintro ⟨t, ht, he⟩; exact ⟨t, ht, toRI.symm.injective he⟩

theorem seg_subset {p q : ℂ} (hq : toRI q ∈ seg p) : seg q ⊆ seg p := by
  obtain ⟨c, hc, hcq⟩ := mem_seg.mp hq
  intro z hz
  obtain ⟨d, hd, hdz⟩ := mem_seg.mp hz
  refine mem_seg.mpr ⟨d * c, ⟨mul_nonneg hd.1 hc.1, by nlinarith [hd.1, hd.2, hc.1, hc.2]⟩, ?_⟩
  change (c : ℂ) * p = q at hcq
  rw [← hdz, ← hcq]
  push_cast
  ring

/-- The intersection of all preconnected sets containing two points. -/
def arc (a b : RadialInterval) : Set RadialInterval :=
  ⋂₀ {C | IsPreconnected C ∧ a ∈ C ∧ b ∈ C}

theorem image_arc_subset (h : RadialInterval ≃ₜ RadialInterval) (a b : RadialInterval) :
    h '' arc a b ⊆ arc (h a) (h b) := by
  rintro _ ⟨x, hx, rfl⟩
  refine mem_sInter.mpr fun D ⟨hD, ha, hb⟩ ↦ ?_
  have hC : IsPreconnected (h ⁻¹' D) := by
    rw [← h.image_symm]
    exact hD.image _ h.symm.continuous.continuousOn
  exact mem_sInter.mp hx _ ⟨hC, ha, hb⟩

theorem arc_eq_seg {p : ℂ} (hp : p ≠ 0) : arc o (toRI p) = seg p := by
  apply subset_antisymm
  · refine sInter_subset_of_mem
      ⟨isPreconnected_Icc.image _ (continuous_lineMap hp).continuousOn,
        ⟨0, ⟨le_rfl, zero_le_one⟩, by simp [lineMap, o]⟩,
        ⟨1, ⟨zero_le_one, le_rfl⟩, by simp [lineMap]⟩⟩
  rintro _ ⟨c, hc, rfl⟩
  refine mem_sInter.mpr fun C ⟨hC, h0, h1⟩ ↦ ?_
  rcases hc.1.eq_or_lt with rfl | hc0
  · simpa [lineMap, o] using h0
  rcases hc.2.eq_or_lt with rfl | hc1
  · simpa [lineMap] using h1
  by_contra hz
  have hA := isOpen_image_lineMap hp isOpen_Ioi (lt_irrefl 0 <| hc0.trans ·)
  have hB := (isClosed_image_lineMap hp (isClosed_Ici (a := c))).isOpen_compl
  obtain ⟨y, hyC, hyA, hyB⟩ := hC _ _ hA hB (fun y hy ↦ by
      by_cases hyA : y ∈ lineMap p '' Ioi c
      · exact Or.inl hyA
      refine Or.inr fun ⟨t, ht, hty⟩ ↦ ?_
      rcases (mem_Ici.mp ht).eq_or_lt with rfl | hlt
      · exact hz (hty ▸ hy)
      · exact hyA ⟨t, hlt, hty⟩)
    ⟨toRI p, h1, 1, hc1, by simp [lineMap]⟩
    ⟨o, h0, fun ⟨t, ht, hto⟩ ↦ by
      have : (t : ℂ) * p = 0 := toRI.injective hto
      rcases mul_eq_zero.mp this with h | h
      · exact (hc0.trans_le ht).ne' (Complex.ofReal_eq_zero.mp h)
      · exact hp h⟩
  exact hyB (image_mono Ioi_subset_Ici_self hyA)

@[simp] theorem toRI_toC (x : RadialInterval) : toRI (toC x) = x := toRI.apply_symm_apply x

@[simp] theorem toC_toRI (p : ℂ) : toC (toRI p) = p := toRI.symm_apply_apply p

theorem toC_eq_zero {x : RadialInterval} : toC x = 0 ↔ x = o := by
  constructor
  · intro h; rw [← toRI_toC x, h]; rfl
  · rintro rfl; rfl

/-- Every point other than the origin has a countable neighbourhood base. -/
theorem nhds_isCountablyGenerated {x : RadialInterval} (hx : x ≠ o) :
    (𝓝 x).IsCountablyGenerated := by
  set p := toC x
  have hp : p ≠ 0 := fun h ↦ hx (toC_eq_zero.mp h)
  let g : RadialInterval → ℝ := fun z ↦ (toC z / p).re
  have hg : Continuous g := Complex.continuous_re.comp (continuous_toC.div_const p)
  have hgl : g ∘ lineMap p = id := funext fun t ↦ by
    change ((t : ℂ) * p / p).re = t
    rw [mul_div_cancel_right₀ _ hp, Complex.ofReal_re]
  have hi : IsEmbedding (lineMap p) :=
    IsEmbedding.of_comp (continuous_lineMap hp) hg (hgl ▸ IsEmbedding.id)
  have hx1 : lineMap p 1 = x := by simp [lineMap, p]
  have hn : range (lineMap p) ∈ 𝓝 x := mem_of_superset
    ((isOpen_image_lineMap hp isOpen_Ioi (lt_irrefl 0)).mem_nhds ⟨1, zero_lt_one, hx1⟩)
    (image_subset_range _ _)
  rw [← nhdsWithin_eq_nhds.mpr hn, ← hx1, ← hi.map_nhds_eq]
  infer_instance

/-- Every homeomorphism fixes the origin. -/
theorem homeo_o (h : RadialInterval ≃ₜ RadialInterval) : h o = o := by
  by_contra hne
  refine not_firstCountableTopology ⟨fun y ↦ ?_⟩
  by_cases hy : y = o
  · subst hy
    have := nhds_isCountablyGenerated hne
    rw [h.isInducing.nhds_eq_comap]
    infer_instance
  · exact nhds_isCountablyGenerated hy

theorem toC_ne_zero_of_homeo (h : RadialInterval ≃ₜ RadialInterval) {p : ℂ} (hp : p ≠ 0) :
    toC (h (toRI p)) ≠ 0 := fun h0 ↦ by
  rw [toC_eq_zero, ← homeo_o h] at h0
  exact hp (by simpa [o] using h.injective h0)

theorem image_seg_subset (h : RadialInterval ≃ₜ RadialInterval) {p : ℂ} (hp : p ≠ 0) :
    h '' seg p ⊆ seg (toC (h (toRI p))) := by
  have hq := toC_ne_zero_of_homeo h hp
  rw [← arc_eq_seg hp, ← arc_eq_seg hq, toRI_toC]
  have := image_arc_subset h o (toRI p)
  rwa [homeo_o h] at this

/-- A homeomorphism maps the segment from the origin to `p` onto the segment from the origin to
the image of `p`. -/
theorem image_seg (h : RadialInterval ≃ₜ RadialInterval) {p : ℂ} (hp : p ≠ 0) :
    h '' seg p = seg (toC (h (toRI p))) := by
  refine (image_seg_subset h hp).antisymm fun z hz ↦ ?_
  have hq := toC_ne_zero_of_homeo h hp
  have := image_seg_subset h.symm hq
  simp only [toRI_toC, Homeomorph.symm_apply_apply, toC_toRI] at this
  exact ⟨h.symm z, this ⟨z, hz, rfl⟩, h.apply_symm_apply z⟩


/-- A function of the form `z ↦ G (z / ‖z‖) ‖z‖` is linear on each ray from the origin, hence
continuous, whatever `G` is. -/
theorem continuous_radial (G : ℂ → ℝ) :
    Continuous fun z : RadialInterval ↦ G (toC z / ‖toC z‖) * ‖toC z‖ := by
  refine continuous_of_lineMap fun u hu ↦ ?_
  have hu' : (‖u‖ : ℂ) ≠ 0 := by simpa using hu
  have : (fun z : RadialInterval ↦ G (toC z / ‖toC z‖) * ‖toC z‖) ∘ lineMap u =
      fun t : ℝ ↦ G (u / ‖u‖) * ‖u‖ * max t 0 + G (-u / ‖u‖) * ‖u‖ * max (-t) 0 := by
    funext t
    change G ((t : ℂ) * u / ‖(t : ℂ) * u‖) * ‖(t : ℂ) * u‖ = _
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs]
    rcases lt_trichotomy t 0 with ht | rfl | ht
    · have ht' : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne
      rw [abs_of_neg ht, max_eq_right ht.le, max_eq_left (by linarith)]
      have : (t : ℂ) * u / ((-t * ‖u‖ : ℝ) : ℂ) = -u / ‖u‖ := by
        push_cast
        field_simp
      rw [this]
      ring
    · simp
    · have ht' : (t : ℂ) ≠ 0 := by exact_mod_cast ht.ne'
      rw [abs_of_pos ht, max_eq_left ht.le, max_eq_right (by linarith)]
      have : (t : ℂ) * u / ((t * ‖u‖ : ℝ) : ℂ) = u / ‖u‖ := by
        push_cast
        field_simp
      rw [this]
      ring
  rw [this]
  fun_prop

/-- A compact set lies in finitely many segments from the origin. -/
theorem exists_cover {K : Set RadialInterval} (hK : IsCompact K) :
    ∃ F : Finset ℂ, (∀ p ∈ F, p ≠ 0) ∧ K ⊆ ⋃ p ∈ F, seg p := by
  classical
  obtain ⟨M₀, hM₀⟩ := hK.exists_bound_of_continuousOn continuous_toC.continuousOn
  set M := max M₀ 1
  have hM : 0 < M := lt_of_lt_of_le zero_lt_one (le_max_right _ _)
  let P : ℂ → Prop := fun d ↦ ∃ z ∈ K, toC z ≠ 0 ∧ d = toC z / ‖toC z‖
  have hD : {d | P d}.Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding _ hinf
    let r : ℂ → ℝ := fun d ↦ if h : P d then ‖toC h.choose‖ else 1
    let idx : ℂ → ℝ := fun d ↦ (Function.invFun (fun n ↦ (e n : ℂ)) d : ℕ)
    obtain ⟨B, hB⟩ := hK.bddAbove_image (continuous_radial fun d ↦ idx d / r d).continuousOn
    obtain ⟨n, hn⟩ := exists_nat_gt B
    have hP : P (e n) := (e n).property
    obtain ⟨hzK, hz0, hze⟩ := hP.choose_spec
    have hidx : idx (e n) = n := by
      simp only [idx]
      rw [Function.leftInverse_invFun (fun a b h ↦ e.injective (Subtype.ext h))]
    have hr : r (e n) = ‖toC hP.choose‖ := dite_eq_left hP
    have hval := hB ⟨_, hzK, rfl⟩
    dsimp only at hval
    rw [← hze, hidx, hr, div_mul_cancel₀ _ (norm_ne_zero_iff.mpr hz0)] at hval
    exact absurd hval (not_le.mpr hn)
  refine ⟨insert (M : ℂ) (hD.toFinset.image fun d ↦ (M : ℂ) * d), ?_, fun z hz ↦ ?_⟩
  · intro p hp
    rcases Finset.mem_insert.mp hp with rfl | hp
    · exact_mod_cast hM.ne'
    obtain ⟨d, hd, rfl⟩ := Finset.mem_image.mp hp
    obtain ⟨w, _, hw0, rfl⟩ := hD.mem_toFinset.mp hd
    exact mul_ne_zero (by exact_mod_cast hM.ne')
      (div_ne_zero hw0 (by simpa using hw0))
  by_cases h0 : toC z = 0
  · refine mem_iUnion₂.mpr ⟨M, Finset.mem_insert_self _ _, mem_seg.mpr ⟨0, ?_, ?_⟩⟩
    · exact ⟨le_rfl, zero_le_one⟩
    · simp [h0]
  have hn : (‖toC z‖ : ℂ) ≠ 0 := by simpa using h0
  refine mem_iUnion₂.mpr ⟨M * (toC z / ‖toC z‖), Finset.mem_insert_of_mem
    (Finset.mem_image.mpr ⟨_, hD.mem_toFinset.mpr ⟨z, hz, h0, rfl⟩, rfl⟩),
    mem_seg.mpr ⟨‖toC z‖ / M, ⟨by positivity, ?_⟩, ?_⟩⟩
  · exact (div_le_one hM).mpr ((hM₀ z hz).trans (le_max_left _ _))
  · have hM' : (M : ℂ) ≠ 0 := by exact_mod_cast hM.ne'
    push_cast
    field_simp

/-- The homeomorphisms near `h₀` map a compact set into one fixed compact set. -/
theorem exists_image_subset {K : Set RadialInterval} (hK : IsCompact K)
    (h₀ : RadialInterval ≃ₜ RadialInterval) :
    ∃ L : Set RadialInterval, IsCompact L ∧ ∃ N : Set (RadialInterval ≃ₜ RadialInterval),
      IsOpen[compactOpenHomeoTopology RadialInterval] N ∧ h₀ ∈ N ∧ ∀ h ∈ N, h '' K ⊆ L := by
  let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
    compactOpenHomeoTopology RadialInterval
  obtain ⟨F, hF0, hKF⟩ := exists_cover hK
  let q : ℂ → ℂ := fun p ↦ toC (h₀ (toRI p))
  have hq : ∀ p ∈ F, q p ≠ 0 := fun p hp ↦ toC_ne_zero_of_homeo h₀ (hF0 p hp)
  refine ⟨⋃ p ∈ F, seg (2 * q p), F.finite_toSet.isCompact_biUnion fun p hp ↦
      isCompact_seg (mul_ne_zero two_ne_zero (hq p hp)),
    ⋂ p ∈ F, Homeomorph.toContinuousMap ⁻¹'
      {f : C(RadialInterval, RadialInterval) | MapsTo f {toRI p} (lineMap (q p) '' Ioo 0 2)},
    isOpen_biInter_finset fun p hp ↦ (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      (isOpen_image_lineMap (hq p hp) isOpen_Ioo (by simp))).preimage continuous_induced_dom,
    mem_iInter₂.mpr fun (p : ℂ) _ ↦ ?_, fun h hN ↦ ?_⟩
  · intro y hy
    obtain rfl : y = toRI p := hy
    exact ⟨1, ⟨one_pos, one_lt_two⟩,
      by simp only [lineMap, q, Complex.ofReal_one, one_mul, toRI_toC]; rfl⟩
  rintro _ ⟨z, hz, rfl⟩
  obtain ⟨p, hpF, hzp⟩ := mem_iUnion₂.mp (hKF hz)
  obtain ⟨t, ht, hte⟩ := (mem_iInter₂.mp hN p hpF) (mem_singleton (toRI p))
  change lineMap (q p) t = h (toRI p) at hte
  have hhz : h z ∈ seg (toC (h (toRI p))) := image_seg h (hF0 p hpF) ▸ ⟨z, hzp, rfl⟩
  refine mem_iUnion₂.mpr ⟨p, hpF, seg_subset (mem_seg.mpr ⟨t / 2, ?_, ?_⟩) hhz⟩
  · exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
  · rw [toC_toRI, ← hte]
    change ((t / 2 : ℝ) : ℂ) * (2 * q p) = (t : ℂ) * q p
    push_cast
    ring

/-- The images of one fixed compact set under the homeomorphisms near `h₀` cover a compact set. -/
theorem exists_subset_image {K : Set RadialInterval} (hK : IsCompact K)
    (h₀ : RadialInterval ≃ₜ RadialInterval) :
    ∃ S : Set RadialInterval, IsCompact S ∧ ∃ N : Set (RadialInterval ≃ₜ RadialInterval),
      IsOpen[compactOpenHomeoTopology RadialInterval] N ∧ h₀ ∈ N ∧ ∀ h ∈ N, K ⊆ h '' S := by
  let : TopologicalSpace (RadialInterval ≃ₜ RadialInterval) :=
    compactOpenHomeoTopology RadialInterval
  obtain ⟨F, hF0, hKF⟩ := exists_cover (hK.image h₀.symm.continuous)
  let q : ℂ → ℂ := fun p ↦ toC (h₀ (toRI p))
  have hq : ∀ p ∈ F, q p ≠ 0 := fun p hp ↦ toC_ne_zero_of_homeo h₀ (hF0 p hp)
  have h2 : ∀ p ∈ F, 2 * p ≠ 0 := fun p hp ↦ mul_ne_zero two_ne_zero (hF0 p hp)
  refine ⟨⋃ p ∈ F, seg (2 * p), F.finite_toSet.isCompact_biUnion fun p hp ↦
      isCompact_seg (h2 p hp),
    ⋂ p ∈ F, Homeomorph.toContinuousMap ⁻¹'
      {f : C(RadialInterval, RadialInterval) | MapsTo f {toRI (2 * p)} (lineMap (q p) '' Ioi 1)},
    isOpen_biInter_finset fun p hp ↦ (ContinuousMap.isOpen_setOfPred_mapsTo isCompact_singleton
      (isOpen_image_lineMap (hq p hp) isOpen_Ioi (by simp))).preimage continuous_induced_dom,
    mem_iInter₂.mpr fun (p : ℂ) hp ↦ ?_, fun h hN ↦ ?_⟩
  · rintro _ rfl
    have hmem : h₀ (toRI p) ∈ seg (toC (h₀ (toRI (2 * p)))) := image_seg h₀ (h2 p hp) ▸
      ⟨toRI p, mem_seg.mpr ⟨1 / 2, ⟨by norm_num, by norm_num⟩, by simp⟩, rfl⟩
    obtain ⟨c, hc, hce⟩ := mem_seg.mp hmem
    have hc0 : c ≠ 0 := by
      rintro rfl
      exact hq p hp (by simpa [q] using hce.symm)
    have hc1 : c ≠ 1 := by
      rintro rfl
      have : h₀ (toRI (2 * p)) = h₀ (toRI p) := by
        rw [← toRI_toC (h₀ (toRI p)), ← hce]
        simp
      have := toRI.injective (h₀.injective this)
      exact hF0 p hp (by linear_combination this)
    have hc1' : c < 1 := lt_of_le_of_ne hc.2 hc1
    have hc0' : 0 < c := lt_of_le_of_ne hc.1 (Ne.symm hc0)
    refine ⟨1 / c, (one_lt_div hc0').mpr hc1', ?_⟩
    change lineMap (q p) (1 / c) = h₀ (toRI (2 * p))
    rw [← toRI_toC (h₀ (toRI (2 * p)))]
    change toRI (((1 / c : ℝ) : ℂ) * q p) = _
    congr 1
    rw [show q p = (c : ℂ) * toC (h₀ (toRI (2 * p))) from hce.symm]
    have : (c : ℂ) ≠ 0 := by exact_mod_cast hc0
    push_cast
    field_simp
  intro x hx
  obtain ⟨p, hpF, hxp⟩ := mem_iUnion₂.mp (hKF ⟨x, hx, rfl⟩)
  have hxq : x ∈ seg (q p) := by
    rw [← image_seg h₀ (hF0 p hpF)]
    exact ⟨h₀.symm x, hxp, h₀.apply_symm_apply x⟩
  obtain ⟨t, ht, hte⟩ := (mem_iInter₂.mp hN p hpF) (mem_singleton (toRI (2 * p)))
  change lineMap (q p) t = h (toRI (2 * p)) at hte
  have ht0 : 0 < t := zero_lt_one.trans ht
  have hsub : seg (q p) ⊆ h '' seg (2 * p) := by
    rw [image_seg h (h2 p hpF)]
    refine seg_subset (mem_seg.mpr ⟨1 / t, ⟨by positivity, ?_⟩, ?_⟩)
    · exact (div_le_one ht0).mpr (le_of_lt ht)
    · rw [toC_toRI, ← hte]
      change ((1 / t : ℝ) : ℂ) * ((t : ℂ) * q p) = q p
      have : (t : ℂ) ≠ 0 := by exact_mod_cast ht0.ne'
      push_cast
      field_simp
  exact image_mono (subset_biUnion_of_mem (u := fun p ↦ seg (2 * p)) hpF) (hsub hxq)

end Radial

/-- TBE-OP-6004: the homeomorphism group of the radial interval topology is a topological group
in the compact-open topology. -/
theorem op6004 : CompactOpenQuestions.CompactOpenGroupRadialInterval :=
  compactOpenHomeoGroup_of_bounds (fun _ hK h₀ ↦ exists_image_subset hK h₀)
    (fun _ hK h₀ ↦ exists_subset_image hK h₀)

end TopologyByExample.OpenProblems.Solutions.RadialIntervalCompactOpen
