import Engelking.Glossary.Ch3
import Engelking.Ch3.S3_1.I3_1_26
open Set Topology
namespace Engelking

/-- Engelking 3.1.26.d (local helper): the outer circle `C₂` viewed as a subset of the Alexandroff
double circle. A point `q` of the double circle lies in `C₂` iff its underlying point of the plane
lies on the circle of radius `√2`. -/
-- LOCAL DEF
def doubleCircleOuter : Set AlexandroffDoubleCircle := {q | q.1 ∈ circleC2}

/-! ### Helpers

The glossary topology is `topologyOfNbhdSystem doubleCircleNbhd`, which unfolds to the
open-arc system `openDoubleCircleNbhd` of `I3_1_26`. We work with that system and with the
plane. -/

private lemma ad_isNbhdSystem :
    @IsNbhdSystem AlexandroffDoubleCircle (topologyOfNbhdSystem openDoubleCircleNbhd)
      openDoubleCircleNbhd :=
  NbhdSystemAxioms.isNbhdSystem
    ⟨alexandroffDoubleCircle_openNbhd_BP1.1, alexandroffDoubleCircle_openNbhd_BP1.2,
      alexandroffDoubleCircle_openNbhd_BP2, alexandroffDoubleCircle_openNbhd_BP3⟩

private instance ad_t2 : T2Space AlexandroffDoubleCircle :=
  alexandroffDoubleCircle_openNbhd_t2Space

private lemma ad_mem_U {x q : AlexandroffDoubleCircle} {j : ℕ+} :
    q ∈ openDoubleCircleU x j ↔
      q.1 ∈ openArcOfC1 x.1 j ∪ projC1ToC2 '' (openArcOfC1 x.1 j \ {x.1}) :=
  Iff.rfl

private lemma ad_mem_arc {z w : ℝ × ℝ} {j : ℕ+} :
    w ∈ openArcOfC1 z j ↔ ∃ t : ℝ, |t| < 1 / (2 * (j : ℝ)) ∧ w = rotPlane t z :=
  Iff.rfl

/-- A set is open if each of its points has a neighbourhood of the system inside it. -/
private lemma ad_isOpen_of_nbhd {S : Set AlexandroffDoubleCircle}
    (h : ∀ x ∈ S, ∃ V ∈ openDoubleCircleNbhd x, V ⊆ S) : IsOpen S := by
  refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
  obtain ⟨V, hV, hVS⟩ := h x hx
  exact ⟨V, hVS, ((ad_isNbhdSystem x).1 V hV).1, ((ad_isNbhdSystem x).1 V hV).2⟩

private lemma ad_nbhd_of_isOpen {S : Set AlexandroffDoubleCircle} (hS : IsOpen S)
    {x : AlexandroffDoubleCircle} (hx : x ∈ S) : ∃ V ∈ openDoubleCircleNbhd x, V ⊆ S := by
  obtain ⟨U, hU, _, hUS⟩ := (ad_isNbhdSystem x).2 S ⟨hS, hx⟩
  exact ⟨U, hU, hUS⟩

private lemma ad_exists_nbhd {x : AlexandroffDoubleCircle} {t : Set AlexandroffDoubleCircle}
    (ht : t ∈ 𝓝 x) : ∃ V ∈ openDoubleCircleNbhd x, V ⊆ t := by
  obtain ⟨u, hut, hu, hxu⟩ := mem_nhds_iff.1 ht
  obtain ⟨V, hV, hVu⟩ := ad_nbhd_of_isOpen hu hxu
  exact ⟨V, hV, hVu.trans hut⟩

private lemma ad_nhds_of_mem {x : AlexandroffDoubleCircle} {V : Set AlexandroffDoubleCircle}
    (hV : V ∈ openDoubleCircleNbhd x) : V ∈ 𝓝 x :=
  ((ad_isNbhdSystem x).1 V hV).mem_nhds

private lemma ad_mem_nbhd_C2 {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC2) :
    ({x} : Set AlexandroffDoubleCircle) ∈ openDoubleCircleNbhd x :=
  Or.inr ⟨h, rfl⟩

private lemma ad_mem_nbhd_C1 {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC1) (j : ℕ+) :
    openDoubleCircleU x j ∈ openDoubleCircleNbhd x :=
  Or.inl ⟨h, j, rfl⟩

private lemma ad_nbhd_C1_form {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC1)
    {V : Set AlexandroffDoubleCircle} (hV : V ∈ openDoubleCircleNbhd x) :
    ∃ j : ℕ+, V = openDoubleCircleU x j := by
  rcases hV with ⟨_, j, rfl⟩ | ⟨h2, _⟩
  · exact ⟨j, rfl⟩
  · exfalso
    have e1 : x.1.1 ^ 2 + x.1.2 ^ 2 = 1 := h
    have e2 : x.1.1 ^ 2 + x.1.2 ^ 2 = 2 := h2
    linarith

private lemma ad_nbhd_C2_form {x : AlexandroffDoubleCircle} (h : x.1 ∈ circleC2)
    {V : Set AlexandroffDoubleCircle} (hV : V ∈ openDoubleCircleNbhd x) : V = {x} := by
  rcases hV with ⟨h1, _⟩ | ⟨_, h2⟩
  · exfalso
    have e1 : x.1.1 ^ 2 + x.1.2 ^ 2 = 1 := h1
    have e2 : x.1.1 ^ 2 + x.1.2 ^ 2 = 2 := h
    linarith
  · exact h2

private lemma ad_isOpen_of_c2 {S : Set AlexandroffDoubleCircle} (h : ∀ x ∈ S, x.1 ∈ circleC2) :
    IsOpen S :=
  ad_isOpen_of_nbhd fun x hx => ⟨{x}, ad_mem_nbhd_C2 (h x hx), singleton_subset_iff.2 hx⟩

private lemma ad_hasBasis (x : AlexandroffDoubleCircle) (s : ℕ+ → Set AlexandroffDoubleCircle)
    (hs : ∀ j, s j ∈ openDoubleCircleNbhd x) (hcov : ∀ V ∈ openDoubleCircleNbhd x, ∃ j, s j ⊆ V) :
    Filter.HasBasis (𝓝 x) (fun _ : ℕ+ => True) s := by
  refine Filter.hasBasis_iff.2 fun t => ⟨fun ht => ?_, fun ⟨j, _, hj⟩ =>
    Filter.mem_of_superset (ad_nhds_of_mem (hs j)) hj⟩
  obtain ⟨V, hV, hVt⟩ := ad_exists_nbhd ht
  obtain ⟨j, hj⟩ := hcov V hV
  exact ⟨j, trivial, hj.trans hVt⟩

/-! ### Plane facts -/

private lemma ad_rot_zero (p : ℝ × ℝ) : rotPlane 0 p = p := by
  simp [rotPlane]

private lemma ad_rot_norm (t : ℝ) (p : ℝ × ℝ) :
    (rotPlane t p).1 ^ 2 + (rotPlane t p).2 ^ 2 = p.1 ^ 2 + p.2 ^ 2 := by
  simp only [rotPlane]
  linear_combination (p.1 ^ 2 + p.2 ^ 2) * Real.sin_sq_add_cos_sq t

private lemma ad_arc_mem_C1 {z w : ℝ × ℝ} {j : ℕ+} (hz : z ∈ circleC1)
    (hw : w ∈ openArcOfC1 z j) : w ∈ circleC1 := by
  obtain ⟨t, _, rfl⟩ := (ad_mem_arc).1 hw
  show (rotPlane t z).1 ^ 2 + (rotPlane t z).2 ^ 2 = 1
  rw [ad_rot_norm]
  exact hz

private lemma ad_exists_pnat_small {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ+, 1 / (2 * (N : ℝ)) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  have h1 : 1 < (n : ℝ) * ε := (div_lt_iff₀ hε).1 hn
  show 1 / (2 * ((n + 1 : ℕ) : ℝ)) < ε
  push_cast
  rw [div_lt_iff₀ (by positivity)]
  nlinarith

/-- Continuity of the rotation: an open plane set containing `p` contains small arcs at `p`. -/
private lemma ad_arc_small {p : ℝ × ℝ} {O : Set (ℝ × ℝ)} (hO : IsOpen O) (hp : p ∈ O) :
    ∃ j : ℕ+, openArcOfC1 p j ⊆ O := by
  have hcont : Continuous fun t : ℝ => rotPlane t p := by
    unfold rotPlane
    fun_prop
  have h0 : (0 : ℝ) ∈ (fun t : ℝ => rotPlane t p) ⁻¹' O := by
    show rotPlane 0 p ∈ O
    rw [ad_rot_zero]
    exact hp
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 ((hO.preimage hcont).mem_nhds h0)
  obtain ⟨N, hN⟩ := ad_exists_pnat_small hδ
  refine ⟨N, fun w hw => ?_⟩
  obtain ⟨t, ht, rfl⟩ := (ad_mem_arc).1 hw
  have htb : t ∈ Metric.ball (0 : ℝ) δ := by
    rw [Metric.mem_ball, Real.dist_eq, sub_zero]
    exact lt_trans ht hN
  exact hball htb

/-- The plane neighbourhood of a point of `C₁` cut out by an open sector, whose intersection with
`C₁` lies in the open arc of length `1/j` at `p`. -/
private def ad_sector (p : ℝ × ℝ) (s : ℝ) : Set (ℝ × ℝ) :=
  {r | 0 < p.1 * r.1 + p.2 * r.2} ∩ {r | |p.1 * r.2 - p.2 * r.1| < s}

private lemma ad_nbhd_arc {p : ℝ × ℝ} (hp : p ∈ circleC1) (j : ℕ+) :
    ∃ N : Set (ℝ × ℝ), IsOpen N ∧ p ∈ N ∧
      ∀ q ∈ N, q ∈ circleC1 → q ∈ openArcOfC1 p j := by
  have hp1 : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
  have hj : (1 : ℝ) ≤ (j : ℝ) := by exact_mod_cast j.pos
  obtain ⟨δ, hδ⟩ : ∃ δ : ℝ, δ = 1 / (2 * (j : ℝ)) := ⟨_, rfl⟩
  have hδpos : 0 < δ := by
    rw [hδ]
    positivity
  have hδle : δ ≤ 1 / 2 := by
    rw [hδ, div_le_div_iff₀ (by positivity) (by norm_num)]
    nlinarith
  have hpi := Real.pi_gt_three
  have hsin : 0 < Real.sin δ := Real.sin_pos_of_pos_of_lt_pi hδpos (by linarith)
  have hsin1 : Real.sin δ ≤ 1 := Real.sin_le_one δ
  have hδπ : δ ≤ Real.pi / 2 := by linarith
  have hδπ' : -(Real.pi / 2) ≤ δ := by linarith
  refine ⟨ad_sector p (Real.sin δ), ?_, ?_, ?_⟩
  · exact IsOpen.inter (isOpen_lt continuous_const (by fun_prop))
      (isOpen_lt (by fun_prop) continuous_const)
  · refine ⟨?_, ?_⟩
    · show 0 < p.1 * p.1 + p.2 * p.2
      nlinarith
    · show |p.1 * p.2 - p.2 * p.1| < Real.sin δ
      rw [show p.1 * p.2 - p.2 * p.1 = 0 by ring, abs_zero]
      exact hsin
  · rintro q ⟨hcq, hsq⟩ hqC
    have hq1 : q.1 ^ 2 + q.2 ^ 2 = 1 := hqC
    have hc : 0 < p.1 * q.1 + p.2 * q.2 := hcq
    have hs : |p.1 * q.2 - p.2 * q.1| < Real.sin δ := hsq
    have hL : (p.1 * q.1 + p.2 * q.2) ^ 2 + (p.1 * q.2 - p.2 * q.1) ^ 2 = 1 := by
      linear_combination (q.1 ^ 2 + q.2 ^ 2) * hp1 + hq1
    obtain ⟨hs1, hs2⟩ := abs_lt.1 hs
    have hsa : Real.arcsin (p.1 * q.2 - p.2 * q.1) < δ := by
      have h := Real.arcsin_lt_arcsin (by linarith) hs2 hsin1
      rwa [Real.arcsin_sin hδπ' hδπ] at h
    have hsb : -Real.arcsin (p.1 * q.2 - p.2 * q.1) < δ := by
      have h := Real.arcsin_lt_arcsin (x := -(p.1 * q.2 - p.2 * q.1)) (y := Real.sin δ)
        (by linarith) (by linarith) hsin1
      rwa [Real.arcsin_neg, Real.arcsin_sin hδπ' hδπ] at h
    have hsin_t : Real.sin (Real.arcsin (p.1 * q.2 - p.2 * q.1)) = p.1 * q.2 - p.2 * q.1 :=
      Real.sin_arcsin (by linarith) (by linarith)
    have hcos_t : Real.cos (Real.arcsin (p.1 * q.2 - p.2 * q.1)) = p.1 * q.1 + p.2 * q.2 := by
      rw [Real.cos_arcsin]
      rw [show 1 - (p.1 * q.2 - p.2 * q.1) ^ 2 = (p.1 * q.1 + p.2 * q.2) ^ 2 by linarith]
      exact Real.sqrt_sq hc.le
    refine (ad_mem_arc).2 ⟨Real.arcsin (p.1 * q.2 - p.2 * q.1), ?_, ?_⟩
    · rw [← hδ]
      exact abs_lt.2 ⟨by linarith, hsa⟩
    · unfold rotPlane
      rw [hsin_t, hcos_t]
      refine Prod.ext ?_ ?_
      · dsimp only
        linear_combination (-q.1) * hp1
      · dsimp only
        linear_combination (-q.2) * hp1

/-! ### The map `ρ` to the circle, and the square root of two -/

private lemma ad_sqrt2_ne : Real.sqrt 2 ≠ 0 := (Real.sqrt_pos.2 two_pos).ne'

private lemma ad_sqrt2_sq : Real.sqrt 2 ^ 2 = 2 := Real.sq_sqrt (by norm_num)

private lemma ad_proj_mem_C2 {w : ℝ × ℝ} (hw : w ∈ circleC1) : Real.sqrt 2 • w ∈ circleC2 := by
  show (Real.sqrt 2 • w).1 ^ 2 + (Real.sqrt 2 • w).2 ^ 2 = 2
  simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
  have hw' : w.1 ^ 2 + w.2 ^ 2 = 1 := hw
  linear_combination (w.1 ^ 2 + w.2 ^ 2) * ad_sqrt2_sq + 2 * hw'

/-- The point of the double circle over `p` (the subtype constructor). -/
private def ad_pt (p : ℝ × ℝ) (h : p ∈ circleC1 ∪ circleC2) : AlexandroffDoubleCircle :=
  Subtype.mk p h

open scoped Classical in
/-- Radial projection of the double circle to `C₁`. -/
private noncomputable def ad_rho (q : AlexandroffDoubleCircle) : ℝ × ℝ :=
  if q.1 ∈ circleC1 then q.1 else (Real.sqrt 2)⁻¹ • q.1

private lemma ad_rho_C1 {q : AlexandroffDoubleCircle} (h : q.1 ∈ circleC1) :
    ad_rho q = q.1 := by
  simp [ad_rho, h]

private lemma ad_rho_proj {q : AlexandroffDoubleCircle} {w : ℝ × ℝ} (hw : w ∈ circleC1)
    (hq : q.1 = Real.sqrt 2 • w) : ad_rho q = w := by
  have hnot : q.1 ∉ circleC1 := by
    intro h
    rw [hq] at h
    have e1 : (Real.sqrt 2 • w).1 ^ 2 + (Real.sqrt 2 • w).2 ^ 2 = 1 := h
    have e2 : (Real.sqrt 2 • w).1 ^ 2 + (Real.sqrt 2 • w).2 ^ 2 = 2 := ad_proj_mem_C2 hw
    linarith
  have hgoal : ad_rho q = (Real.sqrt 2)⁻¹ • q.1 := by simp [ad_rho, hnot]
  rw [hgoal, hq, inv_smul_smul₀ ad_sqrt2_ne]

/-- The radial projection `ρ` is continuous on the double circle, in the strong form that
preimages of plane-open sets are open. -/
private lemma ad_isOpen_rho_preimage {O : Set (ℝ × ℝ)} (hO : IsOpen O) :
    IsOpen (ad_rho ⁻¹' O) := by
  refine ad_isOpen_of_nbhd fun x hx => ?_
  by_cases h1 : x.1 ∈ circleC1
  · have hxO : x.1 ∈ O := by
      have hx' : ad_rho x ∈ O := hx
      rwa [ad_rho_C1 h1] at hx'
    obtain ⟨j, hj⟩ := ad_arc_small hO hxO
    refine ⟨openDoubleCircleU x j, ad_mem_nbhd_C1 h1 j, fun q hq => ?_⟩
    have hq' := ad_mem_U.1 hq
    show ad_rho q ∈ O
    rcases hq' with hqA | ⟨w, ⟨hwA, _⟩, hw⟩
    · rw [ad_rho_C1 (ad_arc_mem_C1 h1 hqA)]
      exact hj hqA
    · have hwC : w ∈ circleC1 := ad_arc_mem_C1 h1 hwA
      have hq2 : q.1 = Real.sqrt 2 • w := hw.symm
      rw [ad_rho_proj hwC hq2]
      exact hj hwA
  · have hC2 : x.1 ∈ circleC2 := ((Set.mem_union _ _ _).1 x.2).resolve_left h1
    refine ⟨{x}, ad_mem_nbhd_C2 hC2, ?_⟩
    rw [singleton_subset_iff]
    exact hx

/-! ### Separation in the plane -/

/-- The circle points `p` such that the double-circle point over `p` lies in `M ∩ F`. -/
private def ad_side (M F : Set AlexandroffDoubleCircle) : Set (ℝ × ℝ) :=
  {p | ∃ h : p ∈ circleC1, ad_pt p (Set.mem_union_left _ h) ∈ M ∩ F}

/-- Separation of the `C₁` parts: a point of `C₁` that is not in the closed set `FB` has a plane
neighbourhood which meets `C₁` only in points whose double-circle points avoid `FB`. -/
private lemma ad_sep_nbhd {FB : Set AlexandroffDoubleCircle} (hFB : IsClosed FB)
    {x : AlexandroffDoubleCircle} (hx1 : x.1 ∈ circleC1) (hxB : x ∉ FB) :
    ∃ N : Set (ℝ × ℝ), IsOpen N ∧ x.1 ∈ N ∧
      ∀ q ∈ N, ∀ hq : q ∈ circleC1, ad_pt q (Set.mem_union_left _ hq) ∉ FB := by
  obtain ⟨V, hV, hVsub⟩ := ad_nbhd_of_isOpen hFB.isOpen_compl hxB
  obtain ⟨j, rfl⟩ := ad_nbhd_C1_form hx1 hV
  obtain ⟨N, hNo, hxN, hN⟩ := ad_nbhd_arc hx1 j
  refine ⟨N, hNo, hxN, fun q hqN hq hqB => ?_⟩
  have hmem : ad_pt q (Set.mem_union_left _ hq) ∈ openDoubleCircleU x j :=
    ad_mem_U.2 (Or.inl (hN q hqN hq))
  exact hVsub hmem hqB

private lemma ad_sep_core (M FA FB : Set AlexandroffDoubleCircle) (hA : IsClosed FA)
    (hB : IsClosed FB) (hd : ∀ x ∈ M, x ∈ FA → x ∈ FB → False) :
    ∃ GU GV : Set AlexandroffDoubleCircle, IsOpen GU ∧ IsOpen GV ∧ M ∩ FA ⊆ GU ∧
      M ∩ FB ⊆ GV ∧ ∀ x ∈ M, x ∈ GU → x ∈ GV → False := by
  have hsepA : ∀ p ∈ ad_side M FA, ∃ N : Set (ℝ × ℝ), IsOpen N ∧ p ∈ N ∧
      ∀ q ∈ N, q ∉ ad_side M FB := by
    rintro p ⟨hp1, hpM⟩
    have hxB : ad_pt p (Set.mem_union_left _ hp1) ∉ FB := fun h => hd _ hpM.1 hpM.2 h
    obtain ⟨N, hNo, hpN, hN⟩ := ad_sep_nbhd hB hp1 hxB
    refine ⟨N, hNo, hpN, fun q hqN hqB => ?_⟩
    obtain ⟨hq1, hqM⟩ := hqB
    exact hN q hqN hq1 hqM.2
  have hsepB : ∀ p ∈ ad_side M FB, ∃ N : Set (ℝ × ℝ), IsOpen N ∧ p ∈ N ∧
      ∀ q ∈ N, q ∉ ad_side M FA := by
    rintro p ⟨hp1, hpM⟩
    have hxA : ad_pt p (Set.mem_union_left _ hp1) ∉ FA := fun h => hd _ hpM.1 h hpM.2
    obtain ⟨N, hNo, hpN, hN⟩ := ad_sep_nbhd hA hp1 hxA
    refine ⟨N, hNo, hpN, fun q hqN hqA => ?_⟩
    obtain ⟨hq1, hqM⟩ := hqA
    exact hN q hqN hq1 hqM.2
  have hdis1 : Disjoint (closure (ad_side M FA)) (ad_side M FB) := by
    refine Set.disjoint_left.2 fun p hpc hpB => ?_
    obtain ⟨N, hNo, hpN, hN⟩ := hsepB p hpB
    obtain ⟨q, hqN, hqA⟩ := mem_closure_iff.1 hpc N hNo hpN
    exact hN q hqN hqA
  have hdis2 : Disjoint (ad_side M FA) (closure (ad_side M FB)) := by
    refine Set.disjoint_left.2 fun p hpA hpc => ?_
    obtain ⟨N, hNo, hpN, hN⟩ := hsepA p hpA
    obtain ⟨q, hqN, hqB⟩ := mem_closure_iff.1 hpc N hNo hpN
    exact hN q hqN hqB
  have hsep : SeparatedNhds (ad_side M FA) (ad_side M FB) :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hdis1 hdis2)
  obtain ⟨OA, OB, hOA, hOB, hAOA, hBOB, hdisj⟩ := hsep
  have hGUo : IsOpen ((ad_rho ⁻¹' OA ∩ FBᶜ) ∪
      ({x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FA)) :=
    ((ad_isOpen_rho_preimage hOA).inter hB.isOpen_compl).union
      (ad_isOpen_of_c2 (S := {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FA)
        fun x hx => hx.1)
  have hGVo : IsOpen ((ad_rho ⁻¹' OB ∩ FAᶜ) ∪
      ({x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FB)) :=
    ((ad_isOpen_rho_preimage hOB).inter hA.isOpen_compl).union
      (ad_isOpen_of_c2 (S := {x : AlexandroffDoubleCircle | x.1 ∈ circleC2} ∩ FB)
        fun x hx => hx.1)
  refine ⟨_, _, hGUo, hGVo, ?_, ?_, ?_⟩
  · rintro x ⟨hxM, hxA⟩
    by_cases h1 : x.1 ∈ circleC1
    · left
      refine ⟨?_, fun h => hd x hxM hxA h⟩
      show ad_rho x ∈ OA
      rw [ad_rho_C1 h1]
      exact hAOA ⟨h1, hxM, hxA⟩
    · right
      exact ⟨((Set.mem_union _ _ _).1 x.2).resolve_left h1, hxA⟩
  · rintro x ⟨hxM, hxB⟩
    by_cases h1 : x.1 ∈ circleC1
    · left
      refine ⟨?_, fun h => hd x hxM h hxB⟩
      show ad_rho x ∈ OB
      rw [ad_rho_C1 h1]
      exact hBOB ⟨h1, hxM, hxB⟩
    · right
      exact ⟨((Set.mem_union _ _ _).1 x.2).resolve_left h1, hxB⟩
  · intro x hxM hU hV
    rcases hU with ⟨hrA, hxBc⟩ | ⟨_, hxA⟩ <;> rcases hV with ⟨hrB, hxAc⟩ | ⟨_, hxB⟩
    · exact Set.disjoint_left.1 hdisj hrA hrB
    · exact hxBc hxB
    · exact hxAc hxA
    · exact hd x hxM hxA hxB

/-! ### Countability and size facts -/

private lemma ad_c1_not_countable : ¬ circleC1.Countable := by
  intro h
  have hsub : Set.Icc (-1 : ℝ) 1 ⊆ Prod.fst '' circleC1 := by
    intro r hr
    have hr2 : 0 ≤ 1 - r ^ 2 := by nlinarith [hr.1, hr.2]
    refine ⟨(r, Real.sqrt (1 - r ^ 2)), ?_, rfl⟩
    show r ^ 2 + (Real.sqrt (1 - r ^ 2)) ^ 2 = 1
    rw [Real.sq_sqrt hr2]
    ring
  have hc : (Set.Icc (-1 : ℝ) 1).Countable := (h.image Prod.fst).mono hsub
  have h1 : Cardinal.mk (Set.Icc (-1 : ℝ) 1) ≤ Cardinal.aleph0 :=
    Cardinal.mk_le_aleph0_iff.2 (Set.countable_coe_iff.2 hc)
  rw [Cardinal.mk_Icc_real (by norm_num)] at h1
  exact absurd h1 (not_le.2 Cardinal.aleph0_lt_continuum)

private lemma ad_c2_not_countable :
    ¬ {x : AlexandroffDoubleCircle | x.1 ∈ circleC2}.Countable := by
  intro hc
  apply ad_c1_not_countable
  refine Set.Countable.mono ?_ (hc.image fun x : AlexandroffDoubleCircle => (Real.sqrt 2)⁻¹ • x.1)
  intro z hz
  refine ⟨ad_pt (Real.sqrt 2 • z) (Set.mem_union_right _ (ad_proj_mem_C2 hz)), ?_, ?_⟩
  · show Real.sqrt 2 • z ∈ circleC2
    exact ad_proj_mem_C2 hz
  · show (Real.sqrt 2)⁻¹ • (Real.sqrt 2 • z) = z
    exact inv_smul_smul₀ ad_sqrt2_ne z

private lemma ad_isCompact_C1 : IsCompact circleC1 := by
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · show IsClosed {p : ℝ × ℝ | p.1 ^ 2 + p.2 ^ 2 = 1}
    exact isClosed_eq (by fun_prop) continuous_const
  · refine (Metric.isBounded_closedBall (x := (0 : ℝ × ℝ)) (r := 1)).subset fun p hp => ?_
    have hp' : p.1 ^ 2 + p.2 ^ 2 = 1 := hp
    rw [Metric.mem_closedBall, dist_zero_right, Prod.norm_def]
    refine max_le ?_ ?_ <;> rw [Real.norm_eq_abs] <;>
      exact abs_le.2 ⟨by nlinarith [sq_nonneg p.1, sq_nonneg p.2],
        by nlinarith [sq_nonneg p.1, sq_nonneg p.2]⟩

/-- The sets `T n`: the circle points whose outer point lies in `F n`. -/
private def ad_T (F : Set AlexandroffDoubleCircle) : Set (ℝ × ℝ) :=
  {p | p ∈ circleC1 ∧ ∃ x ∈ F, x.1 = Real.sqrt 2 • p}

private lemma ad_T_mem {F : Set AlexandroffDoubleCircle} {p : ℝ × ℝ} :
    p ∈ ad_T F ↔ p ∈ circleC1 ∧ ∃ x ∈ F, x.1 = Real.sqrt 2 • p :=
  Iff.rfl

/-! ### Main theorems -/

/-- Engelking 3.1.26.d: the outer circle `C₂` is not an `F_σ`-set in the Alexandroff double circle. -/
theorem doubleCircleOuter_not_isFsigma :
    ¬ Engelking.IsFsigma doubleCircleOuter := by
  rintro ⟨F, hFc, hF⟩
  have hFsub : ∀ n, ∀ x ∈ F n, x.1 ∈ circleC2 := by
    intro n x hx
    have hxO : x ∈ doubleCircleOuter := by
      rw [hF]
      exact Set.mem_iUnion.2 ⟨n, hx⟩
    exact hxO
  have hfin : ∀ n, (ad_T (F n)).Finite := by
    intro n
    by_contra hinf
    obtain ⟨z, hzK, hacc⟩ :=
      (show (ad_T (F n)).Infinite from hinf).exists_accPt_of_subset_isCompact
        ad_isCompact_C1 (fun p hp => (ad_T_mem.1 hp).1)
    rw [accPt_iff_nhds] at hacc
    have hxz : ad_pt z (Set.mem_union_left _ hzK) ∉ F n := fun h => by
      have e1 : z.1 ^ 2 + z.2 ^ 2 = 1 := hzK
      have e2 : z.1 ^ 2 + z.2 ^ 2 = 2 := hFsub n _ h
      linarith
    obtain ⟨V, hV, hVsub⟩ := ad_nbhd_of_isOpen (hFc n).isOpen_compl hxz
    obtain ⟨j, rfl⟩ := ad_nbhd_C1_form hzK hV
    obtain ⟨N, hNo, hzN, hN⟩ := ad_nbhd_arc hzK j
    obtain ⟨y, ⟨hyN, hyT⟩, hyz⟩ := hacc N (hNo.mem_nhds hzN)
    obtain ⟨hy1, x', hx'F, hx'eq⟩ := ad_T_mem.1 hyT
    have hyA : y ∈ openArcOfC1 z j := hN y hyN hy1
    have hmemU : x' ∈ openDoubleCircleU (ad_pt z (Set.mem_union_left _ hzK)) j := by
      rw [ad_mem_U]
      exact Or.inr ⟨y, ⟨hyA, fun h => hyz (Set.mem_singleton_iff.1 h)⟩, hx'eq.symm⟩
    exact hVsub hmemU hx'F
  have hcov : circleC1 ⊆ ⋃ n, ad_T (F n) := by
    intro z hz
    have hC2 : Real.sqrt 2 • z ∈ circleC2 := ad_proj_mem_C2 hz
    have hmem : ad_pt (Real.sqrt 2 • z) (Set.mem_union_right _ hC2) ∈ doubleCircleOuter := hC2
    rw [hF] at hmem
    obtain ⟨n, hn⟩ := Set.mem_iUnion.1 hmem
    exact Set.mem_iUnion.2 ⟨n, ad_T_mem.2 ⟨hz, _, hn, rfl⟩⟩
  exact ad_c1_not_countable
    (Set.Countable.mono hcov (Set.countable_iUnion fun n => (hfin n).countable))

/-- Engelking 3.1.26.d: the Alexandroff double circle is not perfectly normal. The reason is that the
complement of the outer circle, which is closed, is not a `G_δ`-set, since the outer circle is not
an `F_σ`-set. -/
theorem alexandroffDoubleCircle_not_isPerfectlyNormal :
    ¬ Engelking.IsPerfectlyNormal AlexandroffDoubleCircle := by
  intro h
  obtain ⟨_, hG⟩ := h
  have hcl : IsClosed doubleCircleOuterᶜ :=
    (ad_isOpen_of_c2 (S := doubleCircleOuter) fun x hx => hx).isClosed_compl
  exact doubleCircleOuter_not_isFsigma (isFsigma_iff_isGδ_compl.2 (hG _ hcl))

/-- Engelking 3.1.26.d: the Alexandroff double circle is hereditarily normal, i.e. every subspace
of it is normal. -/
theorem alexandroffDoubleCircle_isHereditarilyNormal :
    Engelking.IsHereditarilyNormal AlexandroffDoubleCircle := by
  refine isHereditarilyNormal_iff.2 fun M => ?_
  unfold IsNormalSpace
  refine ⟨inferInstance, fun A B hA hB hAB => ?_⟩
  obtain ⟨FA, hFA, rfl⟩ := isClosed_induced_iff.1 hA
  obtain ⟨FB, hFB, rfl⟩ := isClosed_induced_iff.1 hB
  have hd : ∀ x ∈ M, x ∈ FA → x ∈ FB → False := fun x hxM hxA hxB =>
    (Set.ext_iff.1 hAB ⟨x, hxM⟩).1 ⟨hxA, hxB⟩
  obtain ⟨GU, GV, hGU, hGV, hAs, hBs, hdis⟩ := ad_sep_core M FA FB hFA hFB hd
  refine ⟨Subtype.val ⁻¹' GU, Subtype.val ⁻¹' GV, hGU.preimage continuous_subtype_val,
    hGV.preimage continuous_subtype_val, fun y hy => hAs ⟨y.2, hy⟩,
    fun y hy => hBs ⟨y.2, hy⟩, ?_⟩
  exact Set.eq_empty_of_forall_notMem fun y hy => hdis y.1 y.2 hy.1 hy.2

/-- Engelking 3.1.26.d: the Alexandroff double circle is first-countable. -/
theorem alexandroffDoubleCircle_firstCountable :
    Engelking.FirstCountable AlexandroffDoubleCircle := by
  rw [Engelking.firstCountable_iff]
  refine ⟨fun x => ?_⟩
  by_cases h1 : x.1 ∈ circleC1
  · refine (ad_hasBasis x (fun j => openDoubleCircleU x j) (fun j => ad_mem_nbhd_C1 h1 j) ?_)
      |>.isCountablyGenerated
    intro V hV
    obtain ⟨j, rfl⟩ := ad_nbhd_C1_form h1 hV
    exact ⟨j, subset_rfl⟩
  · have h2 : x.1 ∈ circleC2 := ((Set.mem_union _ _ _).1 x.2).resolve_left h1
    refine (ad_hasBasis x (fun _ => {x}) (fun _ => ad_mem_nbhd_C2 h2) ?_)
      |>.isCountablyGenerated
    intro V hV
    obtain rfl := ad_nbhd_C2_form h2 hV
    exact ⟨1, subset_rfl⟩

/-- Engelking 3.1.26.d: the Alexandroff double circle is not second-countable. -/
theorem alexandroffDoubleCircle_not_secondCountable :
    ¬ Engelking.SecondCountable AlexandroffDoubleCircle := by
  intro h
  rw [Engelking.secondCountable_iff] at h
  have hc : {x : AlexandroffDoubleCircle | x.1 ∈ circleC2}.Countable :=
    Set.PairwiseDisjoint.countable_of_isOpen
      (s := fun x : AlexandroffDoubleCircle => ({x} : Set AlexandroffDoubleCircle))
      (fun x _ y _ hxy => Set.disjoint_singleton.2 hxy)
      (fun x hx => ad_isOpen_of_c2 (S := {x})
        (by
          intro y hy
          rw [Set.mem_singleton_iff.1 hy]
          exact hx))
      (fun x _ => Set.singleton_nonempty x)
  exact ad_c2_not_countable hc

/-- Engelking 3.1.26.d: the Alexandroff double circle is not separable. -/
theorem alexandroffDoubleCircle_not_separable :
    ¬ Engelking.Separable AlexandroffDoubleCircle := by
  intro h
  rw [Engelking.separable_iff] at h
  obtain ⟨D, hDc, hDd⟩ := h.exists_countable_dense
  apply ad_c2_not_countable
  refine Set.Countable.mono ?_ hDc
  intro x hx
  have hopen : IsOpen ({x} : Set AlexandroffDoubleCircle) :=
    ad_isOpen_of_c2 (S := {x}) (by
      intro y hy
      rw [Set.mem_singleton_iff.1 hy]
      exact hx)
  obtain ⟨d, hdx, hdD⟩ := hDd.inter_open_nonempty _ hopen (Set.singleton_nonempty x)
  have hdx' : d = x := hdx
  exact hdx' ▸ hdD

end Engelking
