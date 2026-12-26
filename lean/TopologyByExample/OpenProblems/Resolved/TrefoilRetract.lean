/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrefoilMembrane
import Mathlib.Analysis.Complex.Tietze
import Mathlib.Analysis.InnerProductSpace.ProdL2
import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Tactic

/-!
# The complement of the open cell is an absolute retract

The complement in the sphere of an open cell around the trefoil knot is a retract of the sphere
without the centre of the cell. By the stereographic projection this space is homeomorphic to a
vector space of dimension three. So the theorem of Tietze shows that the complement is a retract of
every normal space which contains it as a closed subset.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter Metric

namespace TopologyByExample.OpenProblems.Resolved.TrefoilMembrane

/-- A map on the image of a compact set is continuous if its composition is. -/
theorem continuousOn_image {A B D : Type*} [TopologicalSpace A] [TopologicalSpace B] [T2Space B]
    [TopologicalSpace D] {K : Set A} (hK : IsCompact K) {f : A → B} (hf : ContinuousOn f K)
    {g : B → D} (hg : ContinuousOn (g ∘ f) K) : ContinuousOn g (f '' K) := by
  rw [continuousOn_iff_isClosed]
  intro t ht
  obtain ⟨u, hu, hut⟩ := continuousOn_iff_isClosed.1 hg t ht
  refine ⟨f '' (u ∩ K), ((hK.inter_left hu).image_of_continuousOn
    (hf.mono inter_subset_right)).isClosed, ?_⟩
  rw [← hut]
  ext b
  constructor
  · rintro ⟨hb, a, ha, rfl⟩
    exact ⟨⟨a, ⟨hb, ha⟩, rfl⟩, ⟨a, ha, rfl⟩⟩
  · rintro ⟨⟨a, ⟨hb, ha⟩, rfl⟩, -⟩
    exact ⟨hb, ⟨a, ha, rfl⟩⟩

open Classical in
/-- The radial retraction of the image of the cube without the centre onto the boundary. -/
noncomputable def retr (q : ℂ × ℂ) : ℂ × ℂ :=
  if h : ∃ c, ‖c‖ ≤ 1 ∧ tube c = q then tube (‖h.choose‖⁻¹ • h.choose) else q

theorem retr_tube {c : ℝ × ℝ × ℝ} (hc : ‖c‖ ≤ 1) : retr (tube c) = tube (‖c‖⁻¹ • c) := by
  have h : ∃ c', ‖c'‖ ≤ 1 ∧ tube c' = tube c := ⟨c, hc, rfl⟩
  rw [retr, dite_eq_left h]
  rcases tube_eq h.choose_spec.1 hc h.choose_spec.2 with h1 | ⟨h1, h2⟩
  · rw [h1]
  · rw [h1, h2, inv_one, one_smul, one_smul, h.choose_spec.2]

theorem retr_mem {q : ℂ × ℂ} (hq : q ∈ sph) (h0 : q ≠ tube 0) : retr q ∈ membrane := by
  by_cases h : ∃ c, ‖c‖ ≤ 1 ∧ tube c = q
  · obtain ⟨c, hc, rfl⟩ := h
    have hc0 : ‖c‖ ≠ 0 := norm_ne_zero_iff.2 fun h ↦ h0 (h ▸ rfl)
    rw [retr_tube hc]
    refine .inr ⟨_, ?_, rfl⟩
    change ‖‖c‖⁻¹ • c‖ = 1
    rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hc0]
  · rw [retr, dite_eq_right h]
    exact .inl ⟨hq, fun hn ↦ h (exists_tube hq hn)⟩

theorem retr_eq {q : ℂ × ℂ} (hq : q ∈ membrane) : retr q = q := by
  by_cases h : ∃ c, ‖c‖ ≤ 1 ∧ tube c = q
  · obtain ⟨c, hc, rfl⟩ := h
    have hc1 : ‖c‖ = 1 := by
      rcases hq with ⟨-, hq⟩ | ⟨c', hc', h⟩
      · exact norm_of_notMem hc hq
      · have hc' : ‖c'‖ = 1 := hc'
        rcases tube_eq hc'.le hc h with rfl | h1
        exacts [hc', h1.2]
    rw [retr_tube hc, hc1, inv_one, one_smul]
  · rw [retr, dite_eq_right h]

theorem continuousOn_retr : ContinuousOn retr (sph \ {tube 0}) := by
  have hW : IsClosed (tube '' closedBall 0 1) :=
    ((isCompact_closedBall _ _).image continuous_tube).isClosed
  have hA : IsClosed (sph ∩ nbhdᶜ) := isClosed_sph.inter isOpen_nbhd.isClosed_compl
  intro x hx
  suffices h : ContinuousWithinAt retr (tube '' closedBall 0 1 ∪ sph ∩ nbhdᶜ) x by
    refine h.mono fun q hq ↦ ?_
    by_cases hn : q ∈ nbhd
    · obtain ⟨c, hc, hcq⟩ := exists_tube hq.1 hn
      exact .inl ⟨c, mem_closedBall_zero_iff.2 hc, hcq⟩
    · exact .inr ⟨hq.1, hn⟩
  refine ContinuousWithinAt.union ?_ ?_
  swap
  · by_cases hxA : x ∈ sph ∩ nbhdᶜ
    · exact continuousWithinAt_id.congr (fun q hq ↦ retr_eq (.inl hq)) (retr_eq (.inl hxA))
    · exact continuousWithinAt_of_notMem_closure (by rwa [hA.closure_eq])
  by_cases hxW : x ∈ tube '' closedBall 0 1
  swap
  · exact continuousWithinAt_of_notMem_closure (by rwa [hW.closure_eq])
  obtain ⟨c, hc, rfl⟩ := hxW
  rw [mem_closedBall_zero_iff] at hc
  have hc0 : 0 < ‖c‖ := norm_pos_iff.2 fun h ↦ hx.2 (h ▸ rfl)
  let K : Set (ℝ × ℝ × ℝ) := closedBall 0 1 ∩ {b | ‖c‖ / 2 ≤ ‖b‖}
  have hK : IsCompact K := (isCompact_closedBall _ _).inter_right
    (isClosed_le continuous_const continuous_norm)
  have hKn : ∀ b ∈ K, ‖b‖ ≠ 0 := fun b hb ↦ ((half_pos hc0).trans_le hb.2).ne'
  have hret : ContinuousOn retr (tube '' K) := by
    refine continuousOn_image hK continuous_tube.continuousOn ?_
    refine ContinuousOn.congr (f := fun b ↦ tube (‖b‖⁻¹ • b)) ?_ fun b hb ↦
      retr_tube (mem_closedBall_zero_iff.1 hb.1)
    exact continuous_tube.comp_continuousOn
      ((continuous_norm.continuousOn.inv₀ hKn).smul continuousOn_id)
  have hcK : c ∈ K := ⟨mem_closedBall_zero_iff.2 hc, half_le_self hc0.le⟩
  refine (hret _ (mem_image_of_mem _ hcK)).mono_of_mem_nhdsWithin ?_
  have hV : IsClosed (tube '' closedBall 0 (‖c‖ / 2)) :=
    ((isCompact_closedBall _ _).image continuous_tube).isClosed
  have hcV : tube c ∉ tube '' closedBall 0 (‖c‖ / 2) := by
    rintro ⟨b, hb, hbc⟩
    rw [mem_closedBall_zero_iff] at hb
    rcases tube_eq (by linarith) hc hbc with rfl | h
    · linarith
    · linarith [h.1]
  refine mem_nhdsWithin.2 ⟨_, hV.isOpen_compl, hcV, ?_⟩
  rintro _ ⟨hq, b, hb, rfl⟩
  refine ⟨b, ⟨hb, ?_⟩, rfl⟩
  by_contra h
  exact hq ⟨b, mem_closedBall_zero_iff.2 (not_le.1 h).le, rfl⟩

theorem center_notMem : tube 0 ∉ membrane := by
  have h0 : ‖(0 : ℝ × ℝ × ℝ)‖ ≤ 1 := by simp
  rintro (⟨-, h⟩ | ⟨c, hc, h⟩)
  · have := norm_of_notMem h0 h
    simp at this
  · have hc : ‖c‖ = 1 := hc
    rcases tube_eq hc.le h0 h with rfl | h1
    · simp at hc
    · simpa using h1.2

/-- The inclusion of the set in the sphere without a point extends to normal spaces. -/
theorem exists_extension {Y : Type*} [TopologicalSpace Y] [NormalSpace Y] {e : membrane → Y}
    (he : IsClosedEmbedding e) : ∃ F : Y → ℂ × ℂ, Continuous F ∧
      (∀ y, F y ∈ sph ∧ F y ≠ tube 0) ∧ ∀ x, F (e x) = x := by
  have h2 : (√2 : ℝ) ≠ 0 := by simp
  let J : ℂ × ℂ → WithLp 2 (ℂ × ℂ) := fun q ↦ (√2)⁻¹ • WithLp.toLp 2 q
  have hJ : Continuous J := by fun_prop
  let J' : WithLp 2 (ℂ × ℂ) → ℂ × ℂ := fun w ↦ WithLp.ofLp (√2 • w)
  have hJ' : Continuous J' := by fun_prop
  have hJJ : ∀ q, J' (J q) = q := fun q ↦ by
    simp only [J, J', smul_smul, mul_inv_cancel₀ h2, one_smul]
  have hJJ' : ∀ w, J (J' w) = w := fun w ↦ by
    simp only [J, J', WithLp.toLp_ofLp, smul_smul, inv_mul_cancel₀ h2, one_smul]
  have hn : ∀ w : WithLp 2 (ℂ × ℂ), J' w ∈ sph ↔ ‖w‖ = 1 := fun w ↦ by
    have h3 : ‖√2 • w‖ ^ 2 = ‖(J' w).1‖ ^ 2 + ‖(J' w).2‖ ^ 2 :=
      WithLp.prod_norm_sq_eq_of_L2 _
    rw [norm_smul, mul_pow, Real.norm_eq_abs, sq_abs, Real.sq_sqrt zero_le_two] at h3
    change ‖(J' w).1‖ ^ 2 + ‖(J' w).2‖ ^ 2 = 2 ↔ _
    rw [← h3]
    constructor
    · intro h
      exact (sq_eq_sq₀ (norm_nonneg w) zero_le_one).1 (by linarith)
    · intro h
      rw [h]; norm_num
  have hn' : ∀ q ∈ sph, ‖J q‖ = 1 := fun q hq ↦ (hn _).1 (by rwa [hJJ])
  have hv := hn' _ (tube_mem_sph (c := 0) (by simp))
  let Φ := stereographic hv
  have hsrc : ∀ x : membrane, (⟨J x, by simpa using hn' x (membrane_subset x.property)⟩ :
      sphere (0 : WithLp 2 (ℂ × ℂ)) 1) ∈ Φ.source := fun x h ↦ by
    have h3 : J x = J (tube 0) := congrArg Subtype.val (mem_singleton_iff.1 h)
    have h4 := congrArg J' h3
    rw [hJJ, hJJ] at h4
    exact center_notMem (h4 ▸ x.property)
  have hα : Continuous fun x : membrane ↦ Φ ⟨J x, by
      simpa using hn' x (membrane_subset x.property)⟩ :=
    Φ.continuousOn.comp_continuous ((hJ.comp continuous_subtypeVal).subtype_mk _) hsrc
  have := FiniteDimensional.finiteDimensional_submodule (ℝ ∙ J (tube 0))ᗮ
  have : TietzeExtension (ℝ ∙ J (tube 0))ᗮ := TietzeExtension.of_tvs ℝ
  obtain ⟨F, hF⟩ := ContinuousMap.exists_extension' he ⟨_, hα⟩
  have htgt : ∀ w, w ∈ Φ.target := fun w ↦ mem_univ w
  have hβ : Continuous fun y ↦ (Φ.symm (F y) : WithLp 2 (ℂ × ℂ)) :=
    continuous_subtypeVal.comp (Φ.continuousOn_symm.comp_continuous F.continuous fun y ↦ htgt _)
  refine ⟨fun y ↦ J' (Φ.symm (F y)), hJ'.comp hβ, fun y ↦ ⟨(hn _).2 ?_, fun h ↦ ?_⟩, fun x ↦ ?_⟩
  · simp
  · have h3 := congrArg J h
    rw [hJJ'] at h3
    exact Φ.map_target (htgt (F y)) (Subtype.ext h3)
  · have h3 : F (e x) = Φ _ := congrFun hF x
    simp only [h3, Φ.left_inv (hsrc x)]
    exact hJJ _

end TopologyByExample.OpenProblems.Resolved.TrefoilMembrane
