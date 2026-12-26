/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TwoEndedHom
public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.PolishSpacesKeller
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# The product of the Hilbert cube and the line is not a group

This product is a contractible homogeneous locally compact Polish space. Suppose it were a
topological group. It has two ends, so truncating the projection to the line and integrating its
displacements gives a continuous real homomorphism `r` with compact sublevel sets. If `r k = 0`,
then left translation by `k`, followed by a right translation that depends on `r x` and moves `x`
back to a bounded region, maps a compact slab into itself. The slab is a Hilbert cube, so there is
a fixed point. The construction of the right translations shows that the one at the fixed point is
trivial, and so `k` is the identity. Thus `r` is injective, which is impossible because the
complement of any point in the product is connected.

Homogeneity of the Hilbert cube is Keller's theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Filter Topology MeasureTheory

noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.CubeLine

section Section

variable {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Truncation of a real number to the unit interval. -/
private def tr (u : ℝ) : ℝ := max 0 (min 1 u)

private theorem continuous_tr : Continuous tr := by unfold tr; fun_prop

private theorem tr_mem (u : ℝ) : tr u ∈ Icc (0 : ℝ) 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩

private theorem tr_of_le {u : ℝ} (h : u ≤ 0) : tr u = 0 :=
  max_eq_left ((min_le_right _ _).trans h)

private theorem tr_of_ge {u : ℝ} (h : 1 ≤ u) : tr u = 1 := by
  rw [tr, min_eq_left h, max_eq_right zero_le_one]

/-- The path that follows `N` translated copies of `γ` one after the other. -/
private def track (γ : ℝ → G) : ℕ → ℝ → G
  | 0, _ => 1
  | N + 1, u => track γ N u * γ (tr (u - N))

private theorem continuous_track {γ : ℝ → G} (hγ : Continuous γ) (N : ℕ) :
    Continuous (track γ N) := by
  induction N with
  | zero => exact continuous_const
  | succ N ih =>
    exact ih.mul (hγ.comp (continuous_tr.comp (continuous_id.sub continuous_const)))

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem track_of_nonpos {γ : ℝ → G} (h0 : γ 0 = 1) (N : ℕ) {u : ℝ} (hu : u ≤ 0) :
    track γ N u = 1 := by
  induction N with
  | zero => rfl
  | succ N ih =>
    have : u - N ≤ 0 := by have := N.cast_nonneg (α := ℝ); linarith
    rw [track, ih, tr_of_le this, h0, one_mul]

variable {r : G → ℝ} {γ : ℝ → G}

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem r_track_nonneg (hr : ∀ a b, r (a * b) = r a + r b) (h1 : r 1 = 0)
    (hγ : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ r (γ u)) (N : ℕ) (u : ℝ) : 0 ≤ r (track γ N u) := by
  induction N with
  | zero => exact h1.ge
  | succ N ih =>
    rw [track, hr]
    exact add_nonneg ih (hγ _ (tr_mem _))

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem track_eq_one (hr : ∀ a b, r (a * b) = r a + r b) (h1 : r 1 = 0)
    (h0 : γ 0 = 1) (hγ : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ r (γ u))
    (hz : ∀ u ∈ Icc (0 : ℝ) 1, r (γ u) = 0 → u = 0) (N : ℕ) (u : ℝ)
    (h : r (track γ N u) = 0) : track γ N u = 1 := by
  induction N with
  | zero => rfl
  | succ N ih =>
    rw [track, hr] at h
    have h2 := r_track_nonneg hr h1 hγ N u
    have h3 := hγ _ (tr_mem (u - N))
    rw [track, ih (by linarith), hz _ (tr_mem (u - N)) (by linarith), h0, one_mul]

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem r_track_of_ge (hr : ∀ a b, r (a * b) = r a + r b) (h1 : r 1 = 0)
    (N : ℕ) {u : ℝ} (hu : N ≤ u) : r (track γ N u) = N * r (γ 1) := by
  induction N with
  | zero => simp [track, h1]
  | succ N ih =>
    push_cast at hu ⊢
    rw [track, hr, ih (by linarith), tr_of_ge (by linarith)]
    ring

omit [TopologicalSpace G] [IsTopologicalGroup G] in
private theorem r_track_near (hr : ∀ a b, r (a * b) = r a + r b) (h1 : r 1 = 0)
    (h0 : γ 0 = 1) {C : ℝ} (hC : ∀ u ∈ Icc (0 : ℝ) 1, r (γ u) ≤ C)
    (hγ : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ r (γ u)) (N : ℕ) {u : ℝ} (hu0 : 0 ≤ u) (hu : u ≤ N) :
    |r (track γ N u) - u * r (γ 1)| ≤ C := by
  have hC0 : 0 ≤ C := (hγ 0 (by simp)).trans (hC 0 (by simp))
  induction N with
  | zero =>
    have : u = 0 := le_antisymm (by simpa using hu) hu0
    simpa [track, h1, this] using hC0
  | succ N ih =>
    push_cast at hu
    rcases le_or_gt u N with h | h
    · rw [track, hr, tr_of_le (by linarith), h0, h1, add_zero]
      exact ih h
    · rw [track, hr, r_track_of_ge hr h1 N h.le, abs_le]
      have h2 := hγ _ (tr_mem (u - N))
      have h3 := hC _ (tr_mem (u - N))
      have h4 := hγ 1 (by simp)
      have h5 := hC 1 (by simp)
      constructor <;> nlinarith

/-- A continuous choice of right translations that returns every element of a prescribed range
to a fixed bounded range, and is trivial wherever it does not change the value of `r`. -/
private theorem exists_return (hr : ∀ a b, r (a * b) = r a + r b)
    (h0 : γ 0 = 1) (hγc : Continuous γ) (hrc : Continuous r)
    (hγ : ∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ r (γ u))
    (hz : ∀ u ∈ Icc (0 : ℝ) 1, r (γ u) = 0 → u = 0) :
    ∃ D, ∀ R : ℝ, ∃ σ : ℝ → G, Continuous σ ∧ (∀ t, |t| ≤ R → |t + r (σ t)| ≤ D) ∧
      ∀ t, r (σ t) = 0 → σ t = 1 := by
  have h1 : r 1 = 0 := by have := hr 1 1; rw [one_mul] at this; linarith
  have hinv : ∀ a, r a⁻¹ = -r a := fun a ↦ by
    have := hr a a⁻¹; rw [mul_inv_cancel, h1] at this; linarith
  obtain ⟨C, hC⟩ : ∃ C, ∀ u ∈ Icc (0 : ℝ) 1, r (γ u) ≤ C := by
    obtain ⟨C, hC⟩ := (isCompact_Icc.image (hrc.comp hγc)).bddAbove
    exact ⟨C, fun u hu ↦ hC (mem_image_of_mem _ hu)⟩
  have hT : 0 < r (γ 1) := lt_of_le_of_ne (hγ 1 (by simp)) fun h ↦
    one_ne_zero (hz 1 (by simp) h.symm)
  set T := r (γ 1) with hTd
  refine ⟨C, fun R ↦ ?_⟩
  obtain ⟨N, hN⟩ := exists_nat_ge (R / T)
  have hN' : R ≤ N * T := (div_le_iff₀ hT).1 hN
  let σ : ℝ → G := fun t ↦ (track γ N (t / T))⁻¹ * track γ N (-t / T)
  have hσ : ∀ t, r (σ t) = -r (track γ N (t / T)) + r (track γ N (-t / T)) := fun t ↦ by
    rw [hr, hinv]
  have hpos : ∀ t, 0 ≤ t → track γ N (-t / T) = 1 := fun t ht ↦
    track_of_nonpos h0 N (div_nonpos_of_nonpos_of_nonneg (by linarith) hT.le)
  have hneg : ∀ t, t ≤ 0 → track γ N (t / T) = 1 := fun t ht ↦
    track_of_nonpos h0 N (div_nonpos_of_nonpos_of_nonneg ht hT.le)
  refine ⟨σ, ?_, fun t ht ↦ ?_, fun t ht ↦ ?_⟩
  · exact ((continuous_track hγc N).comp (continuous_id.div_const T)).inv.mul
      ((continuous_track hγc N).comp (continuous_neg.div_const T))
  · rw [hσ]
    rcases le_total 0 t with h | h
    · rw [abs_of_nonneg h] at ht
      have h2 := r_track_near hr h1 h0 hC hγ N (u := t / T) (by positivity)
        (by rw [div_le_iff₀ hT]; linarith)
      rw [div_mul_cancel₀ _ hT.ne', abs_sub_comm] at h2
      rw [hpos t h, h1, add_zero, ← sub_eq_add_neg]
      exact h2
    · rw [abs_of_nonpos h] at ht
      have h2 := r_track_near hr h1 h0 hC hγ N (u := -t / T)
        (div_nonneg (by linarith) hT.le) (by rw [div_le_iff₀ hT]; linarith)
      rw [div_mul_cancel₀ _ hT.ne'] at h2
      rw [hneg t h, h1, neg_zero, zero_add, add_comm]
      simpa using h2
  · rw [hσ] at ht
    change (track γ N (t / T))⁻¹ * track γ N (-t / T) = 1
    rcases le_total 0 t with h | h
    · rw [hpos t h, h1, add_zero, neg_eq_zero] at ht
      rw [hpos t h, track_eq_one hr h1 h0 hγ hz N _ ht, inv_one, one_mul]
    · rw [hneg t h, h1, neg_zero, zero_add] at ht
      rw [hneg t h, track_eq_one hr h1 h0 hγ hz N _ ht, inv_one, one_mul]

/-- A path from the identity along which a homomorphism is positive after the start. -/
private theorem exists_positive_path [PathConnectedSpace G] (hr : ∀ a b, r (a * b) = r a + r b)
    (hrc : Continuous r) {h : G} (hh : 0 < r h) : ∃ γ : ℝ → G, Continuous γ ∧ γ 0 = 1 ∧
      (∀ u ∈ Icc (0 : ℝ) 1, 0 ≤ r (γ u)) ∧ ∀ u ∈ Icc (0 : ℝ) 1, r (γ u) = 0 → u = 0 := by
  have h1 : r 1 = 0 := by have := hr 1 1; rw [one_mul] at this; linarith
  have hinv : ∀ a, r a⁻¹ = -r a := fun a ↦ by
    have := hr a a⁻¹; rw [mul_inv_cancel, h1] at this; linarith
  let δ : Path (1 : G) h := PathConnectedSpace.somePath 1 h
  let e : ℝ → G := δ.extend
  have he : Continuous e := δ.continuous_extend
  have he0 : e 0 = 1 := δ.extend_zero
  have he1 : e 1 = h := δ.extend_one
  let S := {u ∈ Icc (0 : ℝ) 1 | r (e u) ≤ 0}
  have hSc : IsCompact S := isCompact_Icc.inter_right
    (isClosed_le (hrc.comp he) continuous_const)
  have hS0 : S.Nonempty := ⟨0, by simp, by rw [he0, h1]⟩
  obtain ⟨u₀, ⟨hu₀, hru₀⟩, hmax⟩ := hSc.exists_isMaxOn hS0 continuousOn_id
  have hlt : u₀ < 1 := lt_of_le_of_ne hu₀.2 fun h2 ↦ by
    rw [h2, he1] at hru₀; exact hh.not_ge hru₀
  have hafter : ∀ u, u₀ < u → u ≤ 1 → 0 < r (e u) := fun u hu hu1 ↦ by
    by_contra h2
    exact hu.not_ge (hmax ⟨⟨hu₀.1.trans hu.le, hu1⟩, not_lt.1 h2⟩)
  have hzero : r (e u₀) = 0 := by
    refine le_antisymm hru₀ ?_
    have h2 : Tendsto (fun u ↦ r (e u)) (𝓝[>] u₀) (𝓝 (r (e u₀))) :=
      ((hrc.comp he).tendsto u₀).mono_left nhdsWithin_le_nhds
    refine ge_of_tendsto h2 ?_
    filter_upwards [Ioc_mem_nhdsGT hlt] with u hu using (hafter u hu.1 hu.2).le
  have hpos : ∀ u, 0 < u → u ≤ 1 → 0 < r ((e u₀)⁻¹ * e (u₀ + u * (1 - u₀))) := by
    intro u hu hu1
    rw [hr, hinv, hzero, neg_zero, zero_add]
    have h3 : 0 < 1 - u₀ := by linarith
    exact hafter _ (by nlinarith) (by nlinarith)
  refine ⟨fun u ↦ (e u₀)⁻¹ * e (u₀ + u * (1 - u₀)), ?_, by simp, ?_, ?_⟩
  · exact continuous_const.mul (he.comp (by fun_prop))
  · intro u hu
    rcases hu.1.eq_or_lt with rfl | h2
    · simp [h1]
    · exact (hpos u h2 hu.2).le
  · intro u hu h2
    by_contra h3
    exact (hpos u (lt_of_le_of_ne hu.1 (Ne.symm h3)) hu.2).ne' h2

end Section

/-- On a two-ended group whose slabs have the fixed-point property, the displacement
homomorphism is injective. -/
private theorem disp_injective {G : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [PathConnectedSpace G] [MeasurableSpace G] [BorelSpace G] (μ : Measure G) [μ.IsHaarMeasure]
    {p : G → ℝ} (hp : IsTwoEnded p)
    (hfix : ∀ b, 0 < b → FixedPointProperty {x | -b ≤ p x ∧ p x ≤ b}) :
    Function.Injective (IsTwoEnded.disp p μ) := by
  set r := IsTwoEnded.disp p μ
  have hr : ∀ a b, r (a * b) = r a + r b := hp.disp_mul μ
  have hrc : Continuous r := hp.continuous_disp μ
  have h1 : r 1 = 0 := IsTwoEnded.disp_one μ
  obtain ⟨c, _, hc⟩ := hp.disp_sign μ
  obtain ⟨h, hh⟩ := hp.surj (c + 1)
  obtain ⟨γ, hγc, h0, hγ, hz⟩ := exists_positive_path hr hrc ((hc h).1 (by linarith))
  obtain ⟨D, hD⟩ := exists_return hr h0 hγc hrc hγ hz
  obtain ⟨b, hb0, hb⟩ : ∃ b, 0 < b ∧ ∀ g, |r g| ≤ D → |p g| ≤ b := by
    obtain ⟨b, hb0, hb⟩ := hp.exists_slab μ D
    exact ⟨b + 1, by linarith, fun g hg ↦ (hb g hg).trans (by linarith)⟩
  obtain ⟨R, hR⟩ := ((hp.compact_slab (-b) b).image hrc.abs).bddAbove
  obtain ⟨σ, hσc, hσ, hσ1⟩ := hD R
  have key : ∀ k, r k = 0 → k = 1 := by
    intro k hk
    have hval : ∀ x, r (k * x * σ (r x)) = r x + r (σ (r x)) := fun x ↦ by
      rw [hr, hr, hk, zero_add]
    let F : {x | -b ≤ p x ∧ p x ≤ b} → {x | -b ≤ p x ∧ p x ≤ b} := fun x ↦
      ⟨k * x * σ (r x), abs_le.1 (hb _ (by
        rw [hval]
        exact hσ _ (hR (mem_image_of_mem _ x.property))))⟩
    have hF : Continuous F := by
      refine Continuous.subtype_mk ?_ _
      exact (continuous_const.mul continuous_subtypeVal).mul
        (hσc.comp (hrc.comp continuous_subtypeVal))
    obtain ⟨x, hx⟩ := (hfix b hb0).out F hF
    have hx' : k * x.val * σ (r x.val) = x.val := congrArg Subtype.val hx
    have h2 : r (σ (r x.val)) = 0 := by
      have := hval x.val
      rw [hx'] at this
      linarith
    rw [hσ1 _ h2, mul_one] at hx'
    exact mul_eq_right.1 hx'
  intro x y hxy
  have h2 : r (x * y⁻¹) = 0 := by
    have h3 := hr (x * y⁻¹) y
    rw [inv_mul_cancel_right] at h3
    linarith
  exact mul_inv_eq_one.1 (key _ h2)

/-- No continuous real function on a product of a nontrivial connected space and the line is
injective. -/
private theorem not_injective {Q : Type*} [TopologicalSpace Q] [PreconnectedSpace Q]
    [Nontrivial Q] {r : Q × ℝ → ℝ} (hr : Continuous r) : ¬ Function.Injective r := by
  intro hi
  obtain ⟨q₀, q₁, hne, hlt⟩ : ∃ q₀ q₁ : Q, q₀ ≠ q₁ ∧ r (q₀, 0) < r (q₁, 0) := by
    obtain ⟨q₀, q₁, hne⟩ := exists_pair_ne Q
    have h2 : r (q₀, 0) ≠ r (q₁, 0) := fun h ↦ hne (congrArg Prod.fst (hi h))
    rcases lt_or_gt_of_ne h2 with h | h
    · exact ⟨q₀, q₁, hne, h⟩
    · exact ⟨q₁, q₀, hne.symm, h⟩
  set m := (r (q₀, 0) + r (q₁, 0)) / 2
  obtain ⟨a, ha⟩ : ∃ a : Q, r (a, 0) = m := by
    obtain ⟨a, _, ha⟩ := isPreconnected_univ.intermediate_value (mem_univ q₀) (mem_univ q₁)
      (f := fun q : Q ↦ r (q, 0)) (by fun_prop)
      (show m ∈ Icc _ _ from ⟨by simp only [m]; linarith, by simp only [m]; linarith⟩)
    exact ⟨a, ha⟩
  have ha0 : a ≠ q₀ := by rintro rfl; simp only [m] at ha; linarith
  have ha1 : a ≠ q₁ := by rintro rfl; simp only [m] at ha; linarith
  let L : Q → Set (Q × ℝ) := fun q ↦ (fun t : ℝ ↦ (q, t)) '' univ
  let M : Set (Q × ℝ) := (fun q : Q ↦ (q, (1 : ℝ))) '' univ
  have hL : ∀ q, IsPreconnected (L q) := fun q ↦
    isPreconnected_univ.image _ (by fun_prop)
  have hM : IsPreconnected M := isPreconnected_univ.image _ (by fun_prop)
  have hS : IsPreconnected (L q₀ ∪ M ∪ L q₁) :=
    IsPreconnected.union (q₁, 1) (.inr ⟨q₁, trivial, rfl⟩) ⟨1, trivial, rfl⟩
      (IsPreconnected.union (q₀, 1) ⟨1, trivial, rfl⟩ ⟨q₀, trivial, rfl⟩ (hL q₀) hM) (hL q₁)
  obtain ⟨z, hz, hzm⟩ := hS.intermediate_value (a := (q₀, 0)) (b := (q₁, 0))
    (.inl (.inl ⟨0, trivial, rfl⟩)) (.inr ⟨0, trivial, rfl⟩) hr.continuousOn
    (show m ∈ Icc _ _ from ⟨by simp only [m]; linarith, by simp only [m]; linarith⟩)
  have hza : z = (a, 0) := hi (hzm.trans ha.symm)
  subst hza
  rcases hz with (⟨t, _, ht⟩ | ⟨q, _, hq⟩) | ⟨t, _, ht⟩
  · exact ha0 (congrArg Prod.fst ht).symm
  · exact one_ne_zero (congrArg Prod.snd hq)
  · exact ha1 (congrArg Prod.fst ht).symm

/-- The Hilbert cube. -/
private abbrev Q := ℕ → unitInterval

private instance : ContractibleSpace unitInterval := PolishSpaces.unitInterval_contractible

open unitInterval in
private instance : ContractibleSpace Q := by
  rw [contractible_iff_id_nullhomotopic]
  refine ⟨fun _ ↦ 0, ⟨⟨⟨fun z n ↦ σ z.1 * z.2 n, by fun_prop⟩, fun f ↦ ?_, fun f ↦ ?_⟩⟩⟩
  · ext n; simp
  · ext n; simp

private theorem prod_homogeneous {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [hA : HomogeneousSpace A] [hB : HomogeneousSpace B] : HomogeneousSpace (A × B) :=
  ⟨fun x y ↦ by
    obtain ⟨f, hf⟩ := hA.out x.1 y.1
    obtain ⟨g, hg⟩ := hB.out x.2 y.2
    exact ⟨f.prodCongr g, Prod.ext hf hg⟩⟩

private def consHomeo : unitInterval × Q ≃ₜ Q where
  toFun z n := Nat.casesOn n z.1 z.2
  invFun f := (f 0, fun n ↦ f (n + 1))
  left_inv z := rfl
  right_inv f := by ext n; cases n <;> rfl
  continuous_toFun := by
    refine continuous_pi fun n ↦ ?_
    cases n with
    | zero => exact continuous_fst
    | succ n => exact (continuous_apply n).comp continuous_snd
  continuous_invFun := by fun_prop

private theorem slab_fixedPoint {a b : ℝ} (hab : a < b) :
    FixedPointProperty {z : Q × ℝ | a ≤ z.2 ∧ z.2 ≤ b} := by
  have := PolishSpaces.fixedPointProperty_hilbertCube
  let e : Q ≃ₜ {z : Q × ℝ | a ≤ z.2 ∧ z.2 ≤ b} :=
    consHomeo.symm.trans <| (Homeomorph.prodComm _ _).trans <|
      ((Homeomorph.refl Q).prodCongr (iccHomeoI a b hab).symm).trans
      { toFun := fun z ↦ ⟨(z.1, z.2.val), z.2.property⟩
        invFun := fun z ↦ (z.val.1, ⟨z.val.2, z.property⟩)
        left_inv := fun _ ↦ rfl
        right_inv := fun _ ↦ rfl
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
  exact Homeomorph.fixedPointProperty_of_homeomorph e

private theorem twoEnded (hG : Group (Q × ℝ)) (t : ℝ) (ht : hG.one.2 = t) :
    IsTwoEnded fun z : Q × ℝ ↦ z.2 - t := by
  have hprod : ∀ S : Set ℝ, {z : Q × ℝ | z.2 - t ∈ S} = univ ×ˢ ((fun s ↦ s - t) ⁻¹' S) := by
    intro S; ext z; simp
  have hconn : ∀ S : Set ℝ, IsPreconnected ((fun s : ℝ ↦ s - t) ⁻¹' S) →
      IsPreconnected {z : Q × ℝ | z.2 - t ∈ S} := fun S hS ↦ by
    rw [hprod]; exact isPreconnected_univ.prod hS
  refine ⟨by fun_prop, sub_eq_zero.2 ht, fun c ↦ ⟨(fun _ ↦ 0, c + t), by simp⟩, fun a b ↦ ?_,
    fun a b ↦ ?_, fun a ↦ ?_, fun a ↦ ?_⟩
  · change IsCompact {z : Q × ℝ | z.2 - t ∈ Icc a b}
    rw [hprod, preimage_sub_const_Icc]
    exact isCompact_univ.prod isCompact_Icc
  · refine hconn (Icc a b) ?_
    rw [preimage_sub_const_Icc]; exact isPreconnected_Icc
  · refine hconn (Iic a) ?_
    rw [preimage_sub_const_Iic]; exact isPreconnected_Iic
  · refine hconn (Ici a) ?_
    rw [preimage_sub_const_Ici]; exact isPreconnected_Ici

/-- The product of the Hilbert cube and the real line carries no topological group structure. -/
theorem not_admitsTopologicalGroupStructure : ¬ AdmitsTopologicalGroupStructure (Q × ℝ) := by
  rintro ⟨hG, hT⟩
  let _ : MeasurableSpace (Q × ℝ) := borel _
  have : BorelSpace (Q × ℝ) := ⟨rfl⟩
  have : PathConnectedSpace (Q × ℝ) := ContractibleSpace.instPathConnectedSpace
  obtain ⟨t, ht⟩ : ∃ t, hG.one.2 = t := ⟨_, rfl⟩
  have hp := twoEnded hG t ht
  refine not_injective (hp.continuous_disp Measure.haar)
    (disp_injective Measure.haar hp fun b hb ↦ ?_)
  have := slab_fixedPoint (a := t - b) (b := t + b) (by linarith)
  have he : {z : Q × ℝ | t - b ≤ z.2 ∧ z.2 ≤ t + b} =
      {z : Q × ℝ | -b ≤ z.2 - t ∧ z.2 - t ≤ b} := by
    ext z
    simp only [mem_ofPred_eq]
    constructor <;> rintro ⟨h1, h2⟩ <;> constructor <;> linarith
  exact Homeomorph.fixedPointProperty_of_homeomorph (Homeomorph.setCongr he)

/-- **TBE-OP-11624.** There is a noncompact contractible homogeneous Polish space that admits no
topological group structure. -/
public theorem op11624 : FrontierMined.PolishObstructionRowMUA11624 := by
  have := PolishSpaces.hilbertCube_homogeneous
  have : HomogeneousSpace ℝ := ⟨fun x y ↦ ⟨Homeomorph.addRight (y - x), by simp⟩⟩
  refine ⟨Q × ℝ, inferInstance, inferInstance, inferInstance, inferInstance, ?_,
    prod_homogeneous, not_admitsTopologicalGroupStructure⟩
  intro h
  exact not_compactSpace_iff.2 (inferInstance : NoncompactSpace ℝ)
    (isCompact_univ.image (continuous_snd (X := Q) (Y := ℝ)) |> fun h ↦
      ⟨by simpa [image_univ, Prod.range_snd] using h⟩)

end TopologyByExample.OpenProblems.Resolved.CubeLine
