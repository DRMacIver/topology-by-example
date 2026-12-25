/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Colors
import all TopologyByExample.OpenProblems.Resolved.Colors
import all TopologyByExample.OpenProblems.Resolved.Separation
import all TopologyByExample.OpenProblems.Resolved.TreeCharts
import all TopologyByExample.OpenProblems.Resolved.FanProducts
import all TopologyByExample.OpenProblems.Resolved.Transfer
import all TopologyByExample.OpenProblems.Resolved.ThreePoints
import all TopologyByExample.OpenProblems.Resolved.PairBound
import all TopologyByExample.OpenProblems.Resolved.SymmetricProducts
import Mathlib.Tactic

/-!
# Images of the pairs with a fixed vertex: arcs

Let `Φ` be a homeomorphism of `F_n(X)` onto `F_n(Y)` as in the previous file, and let `r` be
a vertex of a simple triod in `X`. If an arc does not contain `r`, then the images of the pairs
`{r, z}` with `z` in the arc have a common element which is a vertex (`exists_color`). The same
holds for the arcs with the endpoint `r` (`exists_ray_color`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval Metric
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

/-- The sets of points `z` for which the image of `{r, z}` contains `a` are closed. -/
theorem isClosed_color [T1Space X] [T1Space Y]
    (Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)) (r : X) (a : Y) :
    IsClosed {z | a ∈ pts (Φ (pair n r z))} := by
  have h1 : IsClosed {B : SymmetricProductSpace Y (n + 2) | a ∈ pts B} := by
    rw [← isOpen_compl_iff]
    convert isOpen_subset (n := n + 2) (isOpen_compl_singleton (x := a)) using 1
    ext B
    exact (subset_compl_singleton_iff (s := pts B)).symm
  exact h1.preimage (Φ.continuous.comp (continuous_pair r))

/-- The images of two different pairs do not have two common elements. -/
theorem IsGood.eq_of_mem [T1Space X] [T1Space Y]
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r z z' : X} (hr : IsVertex r) {a b : Y} (hab : a ≠ b) (ha : a ∈ pts (Φ (pair n r z)))
    (hb : b ∈ pts (Φ (pair n r z))) (ha' : a ∈ pts (Φ (pair n r z')))
    (hb' : b ∈ pts (Φ (pair n r z'))) : z = z' :=
  pair_injective (n := n) r (Φ.injective ((eq_duo (hΦ.bound r hr z) hab ha hb).symm.trans
    (eq_duo (hΦ.bound r hr z') hab ha' hb')))

/-- A connected set of parameters whose images contain one of two elements and never both
of them has a constant element. -/
theorem constant_of_closed {E : Type} [TopologicalSpace E] {T A B : Set E} (hT : IsPreconnected T)
    (hA : IsClosed A) (hB : IsClosed B) (hAB : T ⊆ A ∪ B) (hd : ∀ t ∈ T, t ∈ A → t ∉ B) :
    T ⊆ A ∨ T ⊆ B := by
  by_contra hcon
  rw [not_or, not_subset, not_subset] at hcon
  obtain ⟨⟨s, hs, hsA⟩, t, ht, htB⟩ := hcon
  obtain ⟨u, hu, huA, huB⟩ := isPreconnected_closed_iff.1 hT A B hA hB hAB
    ⟨t, ht, (hAB ht).resolve_right htB⟩ ⟨s, hs, (hAB hs).resolve_left hsA⟩
  exact hd u hu huA huB

/-- Along an arc which does not contain `r` the images have locally a common vertex. -/
theorem IsGood.exists_local_color [T2Space X] [T2Space Y] (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r : X} (hr : IsVertex r) {J : ℝ → X} (hJ : Continuous J) (hJi : InjOn J (Icc 0 1))
    (hrJ : ∀ t ∈ Icc (0 : ℝ) 1, r ≠ J t) {t : ℝ} (ht : t ∈ Ioo (0 : ℝ) 1) :
    ∃ a, IsVertex a ∧ ∀ᶠ s in 𝓝 t, a ∈ pts (Φ (pair n r (J s))) := by
  have htI : t ∈ Icc (0 : ℝ) 1 := Ioo_subset_Icc_self ht
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := left_mem_Icc.2 zero_le_one
  have h1 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := right_mem_Icc.2 zero_le_one
  have hbet : ∀ s u v, 0 ≤ s → s ≤ u → u ≤ v → v ≤ 1 → J u ∈ arcHull (J s) (J v) :=
    fun s u v h2 h3 h4 h5 ↦ mem_arcHull_of_injOn hX hJ.continuousOn
      (hJi.mono (Icc_subset_Icc h2 h5)) ⟨h3, h4⟩
  have hx : r ≠ J t := hrJ t htI
  have hm : IsMiddle (J t) := by
    refine ⟨J 0, J 1, fun h ↦ ht.1.ne (hJi h0 htI h), fun h ↦ ht.2.ne' (hJi h1 htI h),
      Subset.antisymm ?_ (singleton_subset_iff.2 ⟨left_mem_arcHull _ _, left_mem_arcHull _ _⟩)⟩
    rintro z ⟨hz, hz'⟩
    obtain ⟨s, hs, rfl⟩ := arcHull_subset (isPreconnected_Icc.image _ hJ.continuousOn)
      ⟨t, right_mem_Icc.2 ht.1.le, rfl⟩ ⟨0, left_mem_Icc.2 ht.1.le, rfl⟩ hz
    obtain ⟨s', hs', hss⟩ := arcHull_subset (isPreconnected_Icc.image _ hJ.continuousOn)
      ⟨t, left_mem_Icc.2 ht.2.le, rfl⟩ ⟨1, right_mem_Icc.2 ht.2.le, rfl⟩ hz'
    have h2 : s' = s := hJi ⟨ht.1.le.trans hs'.1, hs'.2⟩ ⟨hs.1, hs.2.trans ht.2.le⟩ hss
    have h3 : s = t := le_antisymm hs.2 (h2 ▸ hs'.1)
    rw [h3]
    rfl
  obtain ⟨k, ℓ, h, hℓ⟩ := exists_fanSystem_arcs hX (injective_pair hx) (fun j ↦ by
    fin_cases j
    · exact hr.isMiddle
    · exact hm) (E := {J 0, J 1}) (toFinite _)
  have hA : pts (pair n r (J t)) = range ![r, J t] :=
    (pts_pair r (J t)).trans (range_pair r (J t)).symm
  have hI : ∀ᶠ s in 𝓝 t, s ∈ Ioo (0 : ℝ) 1 := isOpen_Ioo.mem_nhds ht
  have hleg : ∀ᶠ s in 𝓝 t, J s ∈ legs (ℓ 1) := by
    filter_upwards [hJ.continuousAt.eventually (hℓ 1), hI] with s hs hsI
    rcases le_total t s with hts | hts
    · exact hs _ (Or.inr rfl) (fun h2 ↦ ht.2.ne' (hJi h1 htI h2)) (hbet _ _ _ ht.1.le hts
        hsI.2.le le_rfl)
    · refine hs _ (Or.inl rfl) (fun h2 ↦ ht.1.ne (hJi h0 htI h2)) ?_
      change J s ∈ arcHull (J t) (J 0)
      rw [arcHull_comm]
      exact hbet _ _ _ le_rfl hsI.1.le hts ht.2.le
  have hrℓ : ∀ z ∈ legs (ℓ 1), pts (pair n r z) ⊆ ⋃ j, legs (ℓ j) := fun z hz ↦ by
    rw [pts_pair]
    exact insert_subset (mem_iUnion.2 ⟨0, ⟨0, by have := h.two 0; omega⟩, 0, le_rfl,
      (h.fan 0).zero _⟩) (singleton_subset_iff.2 (mem_iUnion.2 ⟨1, hz⟩))
  have hcol : ∀ᶠ s in 𝓝 t, ∃ v ∈ pts (Φ (pair n r (J t))), IsVertex v ∧
      v ∈ pts (Φ (pair n r (J s))) := by
    filter_upwards [((continuous_pair (n := n) r).comp hJ).continuousAt.eventually
      (eventually_vertex hΦ.line hY Φ h hA hΦ.large), hleg] with s hs hsℓ
    exact hs (hrℓ _ hsℓ) 0 hr (Or.inl rfl)
  obtain ⟨a, ha, hav, -⟩ := hcol.self_of_nhds
  by_cases hq : ∀ v ∈ pts (Φ (pair n r (J t))), IsVertex v → v = a
  · refine ⟨a, hav, ?_⟩
    filter_upwards [hcol] with s ⟨v, hv, hvv, hvs⟩
    rw [← hq v hv hvv]
    exact hvs
  -- the image is a pair of vertices
  push Not at hq
  obtain ⟨b, hb, hbv, hba⟩ := hq
  have hqab : Φ (pair n r (J t)) = pair n a b := by
    rw [pair_eq_duo a b]
    exact (eq_duo (hΦ.bound r hr _) hba.symm ha hb).symm
  have hxv : IsVertex (J t) := by
    by_contra hxv
    exact hΦ.not_pair_vertices hX hY hx hxv hba.symm hav hbv hqab
  have hcol' : ∀ᶠ s in 𝓝 t, s ∈ Ioo (0 : ℝ) 1 ∧ J s ∈ legs (ℓ 1) ∧
      (a ∈ pts (Φ (pair n r (J s))) ∨ b ∈ pts (Φ (pair n r (J s)))) := by
    filter_upwards [hcol, hleg, hI] with s ⟨v, hv, hvv, hvs⟩ hsℓ hsI
    refine ⟨hsI, hsℓ, ?_⟩
    rw [hqab, pts_pair] at hv
    rcases hv with rfl | hv
    · exact Or.inl hvs
    · exact Or.inr ((mem_singleton_iff.1 hv) ▸ hvs)
  obtain ⟨η, hη, hηt⟩ := Metric.eventually_nhds_iff.1 hcol'
  have hside : ∀ T ⊆ ball t η, IsPreconnected T → t ∉ T →
      (∀ s ∈ T, a ∈ pts (Φ (pair n r (J s)))) ∨ ∀ s ∈ T, b ∈ pts (Φ (pair n r (J s))) := by
    intro T hT hTc htT
    refine constant_of_closed hTc ((isClosed_color Φ r a).preimage hJ)
      ((isClosed_color Φ r b).preimage hJ) (fun s hs ↦ (hηt (hT hs)).2.2) fun s hs hsa hsb ↦ ?_
    have h2 := hJi (Ioo_subset_Icc_self (hηt (hT hs)).1) htI
      (hΦ.eq_of_mem hr hba.symm hsa hsb ha hb)
    exact htT (h2 ▸ hs)
  have hl : Ioo (t - η) t ⊆ ball t η := fun s hs ↦ by
    rw [mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hs.1, hs.2]
  have hu : Ioo t (t + η) ⊆ ball t η := fun s hs ↦ by
    rw [mem_ball, Real.dist_eq, abs_lt]
    constructor <;> linarith [hs.1, hs.2]
  have hsame : ∀ c, c ∈ pts (Φ (pair n r (J t))) →
      (∀ s ∈ Ioo (t - η) t, c ∈ pts (Φ (pair n r (J s)))) →
      (∀ s ∈ Ioo t (t + η), c ∈ pts (Φ (pair n r (J s)))) →
      ∀ᶠ s in 𝓝 t, c ∈ pts (Φ (pair n r (J s))) := fun c hc h2 h3 ↦ by
    filter_upwards [Ioo_mem_nhds (sub_lt_self t hη) (lt_add_of_pos_right t hη)] with s hs
    rcases lt_trichotomy s t with h4 | rfl | h4
    · exact h2 s ⟨hs.1, h4⟩
    · exact hc
    · exact h3 s ⟨h4, hs.2⟩
  -- different elements on the two sides
  have hdiff : ∀ N ∈ 𝓝 (J t), ∃ s₁ ∈ Ioo (t - η) t, ∃ s₂ ∈ Ioo t (t + η), J s₁ ∈ N ∧ J s₂ ∈ N ∧
      J s₁ ≠ J t ∧ J s₂ ≠ J t ∧ J t ∈ arcHull (J s₁) (J s₂) ∧ J s₁ ∈ legs (ℓ 1) ∧
        J s₂ ∈ legs (ℓ 1) := by
    intro N hN
    obtain ⟨η', hη', hN'⟩ := Metric.mem_nhds_iff.1 (hJ.continuousAt.preimage_mem_nhds hN)
    let μ : ℝ := min η η' / 2
    have hμ : 0 < μ := half_pos (lt_min hη hη')
    have hμη : μ < η := (half_lt_self (lt_min hη hη')).trans_le (min_le_left _ _)
    have hμη' : μ < η' := (half_lt_self (lt_min hη hη')).trans_le (min_le_right _ _)
    have m1 : t - μ ∈ Ioo (t - η) t := ⟨by linarith, by linarith⟩
    have m2 : t + μ ∈ Ioo t (t + η) := ⟨by linarith, by linarith⟩
    have g1 := hηt (hl m1)
    have g2 := hηt (hu m2)
    refine ⟨t - μ, m1, t + μ, m2, hN' ?_, hN' ?_, fun h2 ↦ ?_, fun h2 ↦ ?_,
      hbet _ _ _ g1.1.1.le m1.2.le m2.1.le g2.1.2.le, g1.2.1, g2.2.1⟩
    · rw [mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
    · rw [mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith
    · linarith [hJi (Ioo_subset_Icc_self g1.1) htI h2]
    · linarith [hJi (Ioo_subset_Icc_self g2.1) htI h2]
  rcases hside _ hl isPreconnected_Ioo (fun h2 ↦ lt_irrefl _ h2.2) with h2 | h2 <;>
    rcases hside _ hu isPreconnected_Ioo (fun h2 ↦ lt_irrefl _ h2.1) with h3 | h3
  · exact ⟨a, hav, hsame a ha h2 h3⟩
  · refine (hΦ.not_corner hX hY hr hx hxv hba.symm hqab h fun N hN ↦ ?_).elim
    obtain ⟨s₁, hs₁, s₂, hs₂, c1, c2, c3, c4, c5, c6, c7⟩ := hdiff N hN
    exact ⟨_, c1, _, c2, c3, c4, c5, c6, c7, h2 _ hs₁, h3 _ hs₂⟩
  · refine (hΦ.not_corner hX hY hr hx hxv hba.symm hqab h fun N hN ↦ ?_).elim
    obtain ⟨s₁, hs₁, s₂, hs₂, c1, c2, c3, c4, c5, c6, c7⟩ := hdiff N hN
    exact ⟨_, c2, _, c1, c4, c3, arcHull_comm (J s₁) (J s₂) ▸ c5, c7, c6, h3 _ hs₂, h2 _ hs₁⟩
  · exact ⟨b, hbv, hsame b hb h2 h3⟩

/-- A parametrization of the arc between two points by the real line. -/
theorem exists_parametrization (hX : DendriteSpace X) {x x' : X} (hx : x ≠ x') :
    ∃ J : ℝ → X, Continuous J ∧ InjOn J (Icc 0 1) ∧ J 0 = x ∧ J 1 = x' ∧
      J '' Icc 0 1 = arcHull x x' := by
  have := hX.1
  have := hX.2.1
  have := TreeMaps.injPath hX
  have := TreeMaps.locPath hX
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x x' hx
  have h1 : ∀ s : I, p (projIcc 0 1 zero_le_one s) = p s := fun s ↦ by rw [projIcc_val]
  refine ⟨fun t ↦ p (projIcc 0 1 zero_le_one t), p.continuous.comp continuous_projIcc,
    fun s hs t ht hst ↦ ?_, ?_, ?_, ?_⟩
  · have h2 := hp hst
    rw [projIcc_of_mem _ hs, projIcc_of_mem _ ht] at h2
    exact congrArg Subtype.val h2
  · exact (h1 0).trans p.source
  · exact (h1 1).trans p.target
  · rw [← range_eq_arcHull hX.2.2.2.2 p hp]
    ext z
    constructor
    · rintro ⟨t, -, rfl⟩
      exact mem_range_self _
    · rintro ⟨s, rfl⟩
      exact ⟨s, s.property, h1 s⟩

/-- The images of the pairs `{r, z}` with `z` in an arc which does not contain `r` have a common
element which is a vertex. -/
public theorem IsGood.exists_color [T2Space X] [T2Space Y] (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r x x' : X} (hr : IsVertex r) (hx : x ≠ x') (hrx : r ∉ arcHull x x') :
    ∃ a, IsVertex a ∧ ∀ z ∈ arcHull x x', a ∈ pts (Φ (pair n r z)) := by
  obtain ⟨J, hJ, hJi, -, -, hJr⟩ := exists_parametrization hX hx
  have hrJ : ∀ t ∈ Icc (0 : ℝ) 1, r ≠ J t := fun t ht h ↦
    hrx (h ▸ hJr ▸ mem_image_of_mem J ht)
  let O : Y → Set ℝ := fun a ↦ {t | ∀ᶠ s in 𝓝 t, a ∈ pts (Φ (pair n r (J s)))}
  have hO : ∀ a, IsOpen (O a) := fun a ↦ isOpen_setOfPred_eventually_nhds
  have hloc : ∀ t ∈ Ioo (0 : ℝ) 1, ∃ a, IsVertex a ∧ t ∈ O a := fun t ht ↦
    hΦ.exists_local_color hX hY hr hJ hJi hrJ ht
  have h2 : (1 / 2 : ℝ) ∈ Ioo (0 : ℝ) 1 := by constructor <;> norm_num
  obtain ⟨a, ha, ha2⟩ := hloc _ h2
  have hdis : ∀ b, b ≠ a → ∀ t ∈ Ioo (0 : ℝ) 1, t ∈ O a → t ∉ O b := by
    intro b hba t ht hta htb
    have h3 : ∀ᶠ s in 𝓝 t, s ∈ Ioo (0 : ℝ) 1 ∧ a ∈ pts (Φ (pair n r (J s))) ∧
        b ∈ pts (Φ (pair n r (J s))) :=
      (isOpen_Ioo.eventually_mem ht).and (Filter.Eventually.and hta htb)
    obtain ⟨s, hs, hst⟩ := (h3.filter_mono nhdsWithin_le_nhds).and
      (self_mem_nhdsWithin (a := t) (s := {t}ᶜ)) |>.exists
    have h4 := h3.self_of_nhds
    exact hst (hJi (Ioo_subset_Icc_self hs.1) (Ioo_subset_Icc_self ht)
      (hΦ.eq_of_mem hr hba.symm hs.2.1 hs.2.2 h4.2.1 h4.2.2))
  have hall : Ioo (0 : ℝ) 1 ⊆ O a := by
    intro t ht
    by_contra hta
    obtain ⟨b, -, hb⟩ := hloc t ht
    obtain ⟨s, hs, hsa, hsb⟩ := isPreconnected_Ioo (O a) (⋃ b ∈ {b | b ≠ a}, O b) (hO a)
      (isOpen_biUnion fun b _ ↦ hO b) (fun s hs ↦ by
        obtain ⟨c, -, hc⟩ := hloc s hs
        by_cases hca : c = a
        · exact Or.inl (hca ▸ hc)
        · exact Or.inr (mem_iUnion₂.2 ⟨c, hca, hc⟩)) ⟨_, h2, ha2⟩
      ⟨t, ht, mem_iUnion₂.2 ⟨b, fun h3 ↦ hta (h3 ▸ hb), hb⟩⟩
    obtain ⟨c, hca, hc⟩ := mem_iUnion₂.1 hsb
    exact hdis c hca s hs hsa hc
  refine ⟨a, ha, fun z hz ↦ ?_⟩
  rw [← hJr] at hz
  obtain ⟨t, ht, rfl⟩ := hz
  have h3 : closure (Ioo (0 : ℝ) 1) ⊆ {t | a ∈ pts (Φ (pair n r (J t)))} :=
    closure_minimal (fun s hs ↦ (hall hs).self_of_nhds) ((isClosed_color Φ r a).preimage hJ)
  rw [closure_Ioo zero_ne_one] at h3
  exact h3 ht

/-- The images of the pairs `{r, z}` with `z` in an arc with the endpoint `r` have a common element
which is a vertex. -/
public theorem IsGood.exists_ray_color [T2Space X] [T2Space Y] (hX : DendriteSpace X)
    (hY : DendriteSpace Y)
    {Φ : SymmetricProductSpace X (n + 2) ≃ₜ SymmetricProductSpace Y (n + 2)} (hΦ : IsGood Φ)
    {r e : X} (hr : IsVertex r) (he : r ≠ e) :
    ∃ a, IsVertex a ∧ ∀ z ∈ arcHull r e, a ∈ pts (Φ (pair n r z)) := by
  obtain ⟨J, hJ, hJi, hJ0, hJ1, hJr⟩ := exists_parametrization hX he
  let P : Y → ℝ → Prop := fun a s ↦ IsVertex a ∧ ∀ t ∈ Icc s 1, a ∈ pts (Φ (pair n r (J t)))
  have hP : ∀ s ∈ Ioo (0 : ℝ) 1, ∃ a ∈ pts (Φ (pair n r e)), P a s := by
    intro s hs
    have h1 : J s ≠ J 1 := fun h ↦ hs.2.ne (hJi (Ioo_subset_Icc_self hs)
      (right_mem_Icc.2 zero_le_one) h)
    obtain ⟨a, ha, haz⟩ := hΦ.exists_color hX hY hr h1 (fun h2 ↦ by
      obtain ⟨t, ht, htr⟩ := arcHull_subset (isPreconnected_Icc.image _ hJ.continuousOn)
        ⟨s, left_mem_Icc.2 hs.2.le, rfl⟩ ⟨1, right_mem_Icc.2 hs.2.le, rfl⟩ h2
      have h3 := hJi ⟨hs.1.le.trans ht.1, ht.2⟩ (left_mem_Icc.2 zero_le_one) (htr.trans hJ0.symm)
      linarith [ht.1, hs.1])
    refine ⟨a, hJ1 ▸ haz _ (right_mem_arcHull _ _), ha, fun t ht ↦ haz _ ?_⟩
    exact mem_arcHull_of_injOn hX hJ.continuousOn (hJi.mono (Icc_subset_Icc hs.1.le le_rfl)) ht
  obtain ⟨a, ha⟩ : ∃ a, ∀ s ∈ Ioo (0 : ℝ) 1, P a s := by
    by_contra hcon
    push Not at hcon
    have h1 : ∀ᶠ s in 𝓝[>] (0 : ℝ), ∀ a ∈ pts (Φ (pair n r e)), ¬ P a s := by
      refine (eventually_all_finite (pts_finite _)).2 fun a _ ↦ ?_
      obtain ⟨s, hs, hsa⟩ := hcon a
      filter_upwards [Ioo_mem_nhdsGT hs.1] with s' hs' h2
      exact hsa ⟨h2.1, fun t ht ↦ h2.2 t ⟨hs'.2.le.trans ht.1, ht.2⟩⟩
    obtain ⟨s, hs, hsI⟩ := (h1.and (Ioo_mem_nhdsGT one_pos)).exists
    obtain ⟨a, ha, haP⟩ := hP s hsI
    exact hs a ha haP
  refine ⟨a, (ha _ ⟨one_half_pos, one_half_lt_one⟩).1, fun z hz ↦ ?_⟩
  rw [← hJr] at hz
  obtain ⟨t, ht, rfl⟩ := hz
  have h3 : closure (Ioo (0 : ℝ) 1) ⊆ {t | a ∈ pts (Φ (pair n r (J t)))} :=
    closure_minimal (fun s hs ↦ (ha s hs).2 s ⟨le_rfl, hs.2.le⟩)
      ((isClosed_color Φ r a).preimage hJ)
  rw [closure_Ioo zero_ne_one] at h3
  exact h3 ht

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
