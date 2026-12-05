import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_22
import Engelking.Ch3.S3_1.I3_1_26
import Engelking.Ch3.S3_1.I3_1_26_b
open Set Topology Filter
namespace Engelking

/-! Our own plan. Send the outer circle `C₂` bijectively onto the isolated points of `A(𝔠)` (this
is possible because `C₂` has cardinality `𝔠`), and send all of `C₁` to the accumulation point.
Continuity is clear at `C₂`, since its points are isolated. At a point `z ∈ C₁`, any open set
containing the accumulation point has finite complement. Its preimage in `C₂` is therefore finite,
and a short arc around `z` avoids all of those finitely many points. -/

/-- A point of the plane on both circles would give `1 = 2`. -/
private lemma de_not_C1_of_C2 {p : ℝ × ℝ} (h1 : p ∈ circleC1) (h2 : p ∈ circleC2) : False := by
  have a : p.1 ^ 2 + p.2 ^ 2 = 1 := h1
  have b : p.1 ^ 2 + p.2 ^ 2 = 2 := h2
  linarith

private lemma de_pnat_one_le (j : ℕ+) : (1 : ℝ) ≤ (j : ℝ) := by
  exact_mod_cast j.pos

private lemma de_delta_le_pi (j : ℕ+) : 1 / (2 * (j : ℝ)) ≤ Real.pi := by
  have hj := de_pnat_one_le j
  have h1 : 1 / (2 * (j : ℝ)) ≤ 1 := by
    rw [div_le_one (by linarith)]
    linarith
  linarith [Real.pi_gt_three]

private lemma de_rot_mem_C1 {y : ℝ × ℝ} (hy : y ∈ circleC1) (t : ℝ) :
    rotPlane t y ∈ circleC1 := by
  have h1 : y.1 ^ 2 + y.2 ^ 2 = 1 := hy
  show (rotPlane t y).1 ^ 2 + (rotPlane t y).2 ^ 2 = 1
  simp only [rotPlane]
  linear_combination (y.1 ^ 2 + y.2 ^ 2) * Real.sin_sq_add_cos_sq t + h1

private lemma de_arc_mem_C1 {z w : ℝ × ℝ} (hz : z ∈ circleC1) {j : ℕ+}
    (hw : w ∈ arcOfC1 z j) : w ∈ circleC1 := by
  obtain ⟨t, _, rfl⟩ := hw
  exact de_rot_mem_C1 hz t

private lemma de_dot_rot {z : ℝ × ℝ} (hz : z ∈ circleC1) (t : ℝ) :
    (rotPlane t z).1 * z.1 + (rotPlane t z).2 * z.2 = Real.cos t := by
  have h1 : z.1 ^ 2 + z.2 ^ 2 = 1 := hz
  simp only [rotPlane]
  linear_combination (Real.cos t) * h1

/-- Points of a small arc around `z` have large dot product with `z`. -/
private lemma de_arc_forward {z w : ℝ × ℝ} (hz : z ∈ circleC1) {j : ℕ+}
    (hw : w ∈ arcOfC1 z j) :
    Real.cos (1 / (2 * (j : ℝ))) < w.1 * z.1 + w.2 * z.2 := by
  obtain ⟨t, ht, rfl⟩ := hw
  rw [de_dot_rot hz, ← Real.cos_abs t]
  exact Real.cos_lt_cos_of_nonneg_of_le_pi (abs_nonneg t) (de_delta_le_pi j) ht

/-- Two distinct points of the unit circle have dot product `< 1`. -/
private lemma de_dot_lt_one {w z : ℝ × ℝ} (hw : w ∈ circleC1) (hz : z ∈ circleC1)
    (hne : w ≠ z) : w.1 * z.1 + w.2 * z.2 < 1 := by
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  have hz' : z.1 ^ 2 + z.2 ^ 2 = 1 := hz
  by_contra hge
  have hge' : 1 ≤ w.1 * z.1 + w.2 * z.2 := not_lt.1 hge
  have hsum : (w.1 - z.1) ^ 2 + (w.2 - z.2) ^ 2 = 2 - 2 * (w.1 * z.1 + w.2 * z.2) := by
    linear_combination hw' + hz'
  have a1 : (w.1 - z.1) ^ 2 = 0 := by
    linarith [sq_nonneg (w.1 - z.1), sq_nonneg (w.2 - z.2)]
  have a2 : (w.2 - z.2) ^ 2 = 0 := by
    linarith [sq_nonneg (w.1 - z.1), sq_nonneg (w.2 - z.2)]
  have b1 : w.1 - z.1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 a1
  have b2 : w.2 - z.2 = 0 := pow_eq_zero_iff two_ne_zero |>.1 a2
  exact hne (Prod.ext (by linarith) (by linarith))

private lemma de_tendsto_delta :
    Tendsto (fun j : ℕ+ => 1 / (2 * (j : ℝ))) atTop (𝓝 0) := by
  have h1 : Tendsto (fun j : ℕ+ => 2 * (j : ℝ)) atTop atTop :=
    (tendsto_natCast_atTop_atTop.comp tendsto_PNat_val_atTop_atTop).const_mul_atTop two_pos
  exact tendsto_const_nhds.div_atTop h1

/-- For a fixed point `w ≠ z` of `C₁`, the arcs of length `1/j` around `z` eventually miss `w`. -/
private lemma de_eventually_not_mem_arc {z w : ℝ × ℝ} (hz : z ∈ circleC1) (hw : w ∈ circleC1)
    (hne : w ≠ z) : ∀ᶠ j : ℕ+ in atTop, w ∉ arcOfC1 z j := by
  have hlt := de_dot_lt_one hw hz hne
  have hcos : Tendsto (fun j : ℕ+ => Real.cos (1 / (2 * (j : ℝ)))) atTop (𝓝 1) := by
    have := (Real.continuous_cos.tendsto 0).comp de_tendsto_delta
    rwa [Real.cos_zero] at this
  filter_upwards [hcos.eventually_const_lt hlt] with j hj
  intro hmem
  have := de_arc_forward hz hmem
  linarith

/-- A finite set of points of `C₁ \ {z}` is avoided by some arc around `z`. -/
private lemma de_exists_arc_avoid {z : ℝ × ℝ} (hz : z ∈ circleC1) {P : Set (ℝ × ℝ)}
    (hP : P.Finite) (hPC : ∀ w ∈ P, w ∈ circleC1 ∧ w ≠ z) :
    ∃ j : ℕ+, ∀ w ∈ P, w ∉ arcOfC1 z j := by
  have hev : ∀ᶠ j : ℕ+ in atTop, ∀ w ∈ P, w ∉ arcOfC1 z j :=
    (Filter.eventually_all_finite hP).2 fun w hw =>
      de_eventually_not_mem_arc hz (hPC w hw).1 (hPC w hw).2
  exact hev.exists

/-- The rescaling `C₂ → C₁`, `p ↦ p / √2`, inverse to `projC1ToC2`. -/
private noncomputable def de_scale (q : AlexandroffDoubleCircle) : ℝ × ℝ :=
  (Real.sqrt 2)⁻¹ • q.1

private lemma de_scale_mem_C1 {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC2) :
    de_scale q ∈ circleC1 := by
  have h2 : q.1.1 ^ 2 + q.1.2 ^ 2 = 2 := h
  have hs : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)
  show (de_scale q).1 ^ 2 + (de_scale q).2 ^ 2 = 1
  have e1 : (de_scale q).1 = (Real.sqrt 2)⁻¹ * q.1.1 := rfl
  have e2 : (de_scale q).2 = (Real.sqrt 2)⁻¹ * q.1.2 := rfl
  rw [e1, e2]
  have key : ((Real.sqrt 2)⁻¹ * q.1.1) ^ 2 + ((Real.sqrt 2)⁻¹ * q.1.2) ^ 2
      = (q.1.1 ^ 2 + q.1.2 ^ 2) / Real.sqrt 2 ^ 2 := by ring
  rw [key, h2, hs]
  norm_num

private lemma de_scale_proj {q : AlexandroffDoubleCircle} {w : ℝ × ℝ}
    (hwq : projC1ToC2 w = q.1) : de_scale q = w := by
  have hs0 : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 (by norm_num)).ne'
  unfold de_scale
  rw [← hwq]
  unfold projC1ToC2
  rw [smul_smul, inv_mul_cancel₀ hs0, one_smul]

/-- The key avoidance step: for `z ∈ C₁` and a finite set `T` of points of `C₂`, some arc
neighbourhood `U_j(z)` misses `T`. -/
private lemma de_exists_avoid {z : AlexandroffDoubleCircle} (hz : z.1 ∈ circleC1)
    {T : Set AlexandroffDoubleCircle} (hT : T.Finite) (hTC : ∀ q ∈ T, q.1 ∈ circleC2) :
    ∃ j : ℕ+, ∀ q ∈ T, q ∉ doubleCircleU z j := by
  have hPfin : {w : ℝ × ℝ | w ≠ z.1 ∧ ∃ q ∈ T, de_scale q = w}.Finite :=
    (hT.image de_scale).subset fun w hw => by
      obtain ⟨_, q, hq, hqw⟩ := hw
      exact ⟨q, hq, hqw⟩
  have hPC : ∀ w ∈ {w : ℝ × ℝ | w ≠ z.1 ∧ ∃ q ∈ T, de_scale q = w},
      w ∈ circleC1 ∧ w ≠ z.1 := by
    rintro w ⟨hne, q, hq, rfl⟩
    exact ⟨de_scale_mem_C1 (hTC q hq), hne⟩
  obtain ⟨j, hj⟩ := de_exists_arc_avoid hz hPfin hPC
  refine ⟨j, ?_⟩
  intro q hq hmem
  have hmem' : q.1 ∈ arcOfC1 z.1 j ∪ projC1ToC2 '' (arcOfC1 z.1 j \ {z.1}) := hmem
  rcases hmem' with harc | ⟨w, ⟨hwarc, hwne⟩, hwq⟩
  · exact de_not_C1_of_C2 (de_arc_mem_C1 hz harc) (hTC q hq)
  · have hwne' : w ≠ z.1 := fun h => hwne (Set.mem_singleton_iff.2 h)
    exact hj w ⟨hwne', q, hq, de_scale_proj hwq⟩ hwarc

/-- The bijection between `C₂` and the discrete space `D(𝔠)`. -/
private noncomputable def de_e :
    {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ≃ DiscreteSpace Cardinal.continuum.{0} :=
  Classical.choice (Cardinal.eq.1 (by rw [mk_circleC2_subspace, mk_discreteSpace]))

open scoped Classical in
/-- The map onto `A(𝔠)`: `C₂` goes bijectively to the isolated points, `C₁` to `none`. -/
private noncomputable def de_map (q : AlexandroffDoubleCircle) : ASpace Cardinal.continuum.{0} :=
  if h : q.1 ∈ circleC2 then (some (de_e ⟨q, h⟩) : ASpace _) else (none : ASpace _)

private lemma de_map_of_mem {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC2) :
    de_map q = (some (de_e ⟨q, h⟩) : ASpace _) := by
  simp [de_map, h]
  rfl

private lemma de_map_of_not_mem {q : AlexandroffDoubleCircle} (h : q.1 ∉ circleC2) :
    de_map q = (none : ASpace _) := by
  simp [de_map, h]
  rfl

private lemma de_map_of_C1 {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC1) :
    de_map q = (none : ASpace _) :=
  de_map_of_not_mem fun h2 => de_not_C1_of_C2 h h2

private lemma de_inj {a b : AlexandroffDoubleCircle} (ha : a.1 ∈ circleC2)
    (hb : b.1 ∈ circleC2) (h : de_map a = de_map b) : a = b := by
  rw [de_map_of_mem ha, de_map_of_mem hb] at h
  have h' := de_e.injective (Option.some_injective _ h)
  exact congrArg Subtype.val h'

private lemma de_mem_C2_of_not_mem_open {O : Set (ASpace Cardinal.continuum.{0})}
    (hnone : (none : ASpace Cardinal.continuum.{0}) ∈ O) {q : AlexandroffDoubleCircle}
    (hq : de_map q ∉ O) : q.1 ∈ circleC2 := by
  by_contra h2
  exact hq (by rw [de_map_of_not_mem h2]; exact hnone)

/-- Engelking 3.1.26.e. There is a continuous surjection from the Alexandroff double circle onto
the space `A(𝔠)`, where `𝔠` is the continuum. -/
theorem alexandroffDoubleCircle_exists_continuous_surjection_aSpace_continuum :
    ∃ f : AlexandroffDoubleCircle → ASpace Cardinal.continuum.{0},
      Continuous f ∧ Function.Surjective f := by
  have hB : NbhdSystemAxioms doubleCircleNbhd :=
    ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
      alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩
  have hN : IsNbhdSystem doubleCircleNbhd := hB.isNbhdSystem
  refine ⟨de_map, ?_, ?_⟩
  · rw [continuous_def]
    intro O hO
    rw [isOpen_iff_forall_mem_open]
    intro z hz
    by_cases hzC2 : z.1 ∈ circleC2
    · refine ⟨{z}, Set.singleton_subset_iff.2 hz, ?_, rfl⟩
      have hmem : ({z} : Set AlexandroffDoubleCircle) ∈ doubleCircleNbhd z :=
        show (z.1 ∈ circleC1 ∧ ∃ j : ℕ+, ({z} : Set AlexandroffDoubleCircle) = doubleCircleU z j) ∨
          (z.1 ∈ circleC2 ∧ ({z} : Set AlexandroffDoubleCircle) = {z}) from
          Or.inr ⟨hzC2, rfl⟩
      exact ((hN z).1 _ hmem).1
    · have hzC1 : z.1 ∈ circleC1 := ((Set.mem_union _ _ _).1 z.2).resolve_right hzC2
      have hnone : (none : ASpace Cardinal.continuum.{0}) ∈ O := by
        rw [← de_map_of_C1 hzC1]
        exact hz
      have hcof : Oᶜ.Finite := by
        rcases (isOpen_aSpace_iff _ _).1 hO with h | h
        · exact absurd hnone h
        · exact h
      have hTfin : (de_map ⁻¹' Oᶜ).Finite := by
        refine Set.Finite.preimage ?_ hcof
        intro a ha b hb hab
        exact de_inj (de_mem_C2_of_not_mem_open hnone ha) (de_mem_C2_of_not_mem_open hnone hb) hab
      obtain ⟨j, hj⟩ := de_exists_avoid hzC1 hTfin
        (fun q hq => de_mem_C2_of_not_mem_open hnone hq)
      have hmemV : doubleCircleU z j ∈ doubleCircleNbhd z :=
        show (z.1 ∈ circleC1 ∧ ∃ j' : ℕ+, doubleCircleU z j = doubleCircleU z j') ∨
          (z.1 ∈ circleC2 ∧ doubleCircleU z j = {z}) from
          Or.inl ⟨hzC1, j, rfl⟩
      refine ⟨doubleCircleU z j, ?_, ((hN z).1 _ hmemV).1, ((hN z).1 _ hmemV).2⟩
      intro q hq
      by_contra hqO
      exact hj q hqO hq
  · intro y
    cases y with
    | none =>
      have hq0C1 : ((1 : ℝ), (0 : ℝ)) ∈ circleC1 := by
        show (1 : ℝ) ^ 2 + (0 : ℝ) ^ 2 = 1
        norm_num
      refine ⟨⟨((1 : ℝ), (0 : ℝ)), Set.mem_union_left _ hq0C1⟩, ?_⟩
      exact de_map_of_C1 hq0C1
    | some x =>
      refine ⟨(de_e.symm x).1, ?_⟩
      rw [de_map_of_mem (de_e.symm x).2]
      exact congrArg some (de_e.apply_symm_apply x)

end Engelking
