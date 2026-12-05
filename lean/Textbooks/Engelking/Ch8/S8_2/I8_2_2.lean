import Engelking.Glossary.Ch8
import Engelking.Ch2.S2_3.I2_3_25
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the natural metric `|x - y|` on the closed unit interval `I`, used to induce the
-- uniformity of Example 8.2.2 (the item says "the uniformity induced by the natural metric on I").
/-- The natural metric `ρ(x, y) = |x - y|` on `I = [0,1]`. -/
def intervalMetric (x y : unitInterval) : ℝ := |(x : ℝ) - (y : ℝ)|

/-- `intervalMetric` is symmetric. -/
private lemma intervalMetric_symm (x y : unitInterval) : intervalMetric x y = intervalMetric y x :=
  abs_sub_comm _ _

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` of `intervalMetric` are entourages of the diagonal. -/
private lemma pseudo_diag_intervalMetric (i : ℕ) :
    IsDiagEntourage (pseudoEntourage intervalMetric i) := by
  refine ⟨fun p hp => ?_, ?_⟩
  · have hp' : p.1 = p.2 := hp
    show intervalMetric p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [hp']
    unfold intervalMetric
    rw [sub_self, abs_zero]
    positivity
  · ext p
    show intervalMetric p.2 p.1 < 1 / (2 : ℝ) ^ i ↔ intervalMetric p.1 p.2 < 1 / (2 : ℝ) ^ i
    rw [intervalMetric_symm p.2 p.1]

/-- The entourages `{(x,y) : ρ(x,y) < 1/2^i}` with `i ≥ 1` belong to `metricUniformity intervalMetric`. -/
private lemma pseudo_mem_metric {i : ℕ} (hi : 1 ≤ i) :
    pseudoEntourage intervalMetric i ∈ metricUniformity intervalMetric :=
  ⟨pseudo_diag_intervalMetric i, intervalMetric, Set.mem_singleton _, i, hi,
    pseudo_diag_intervalMetric i, subset_rfl⟩

/-- Every member of `metricUniformity intervalMetric` contains some `pseudoEntourage` with index `≥ 1`. -/
private lemma exists_pseudo_sub {V : Set (unitInterval × unitInterval)}
    (hV : V ∈ metricUniformity intervalMetric) :
    ∃ i : ℕ, 1 ≤ i ∧ pseudoEntourage intervalMetric i ⊆ V := by
  obtain ⟨-, ρ', hρ', i, hi, -, hsub⟩ := hV
  rw [Set.mem_singleton_iff.1 hρ'] at hsub
  exact ⟨i, hi, hsub⟩

/-- The sets `{t | |a - t| < r}` are open in `I`. -/
private lemma isOpen_abs_lt (a : unitInterval) (r : ℝ) :
    IsOpen {t : unitInterval | |(a : ℝ) - t| < r} :=
  isOpen_lt (continuous_const.sub continuous_subtype_val).abs continuous_const

/-- In `I`, an open set around `a` contains the `1/2^j`-neighbourhood of `a` for some `j ≥ 1`. -/
private lemma exists_pow_sub_mem {a : unitInterval} {V : Set unitInterval} (hV : IsOpen V)
    (ha : a ∈ V) :
    ∃ j : ℕ, 1 ≤ j ∧ ∀ t : unitInterval, |(a : ℝ) - t| < 1 / (2 : ℝ) ^ j → t ∈ V := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV a ha
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one hε (by norm_num : (1 / 2 : ℝ) < 1)
  rw [one_div_pow] at hn
  have key : 1 / (2 : ℝ) ^ (n + 1) ≤ 1 / (2 : ℝ) ^ n :=
    one_div_le_one_div_of_le (by positivity) (pow_le_pow_right₀ (by norm_num) (by omega))
  refine ⟨n + 1, by omega, fun t ht => hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_sub_comm]
  linarith

/-- Helper: the basic entourages of the power uniformity with indices `j a ≥ 1` on a finite set `I`. -/
private lemma mem_powUniformity_of_pos {S : Type u} (I : Finset S) (j : S → ℕ)
    (hj : ∀ a, 1 ≤ j a) :
    {p : (S → unitInterval) × (S → unitInterval) |
        ∀ a ∈ I, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (j a)}
      ∈ powUniformity (metricUniformity intervalMetric) S := by
  have hdiag : IsDiagEntourage
      {p : (S → unitInterval) × (S → unitInterval) |
        ∀ a ∈ I, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (j a)} := by
    refine ⟨?_, ?_⟩
    · intro p hp
      have hp' : p.1 = p.2 := hp
      intro a _
      show (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (j a)
      rw [hp']
      exact (pseudo_diag_intervalMetric (j a)).1 rfl
    · ext p
      exact forall_congr' fun a => imp_congr_right fun _ =>
        isDiag_mem_swap_iff (pseudo_diag_intervalMetric (j a)) _ _
  exact ⟨hdiag, _, mem_productBase.2
    ⟨I, fun a => pseudoEntourage intervalMetric (j a), fun a => pseudo_mem_metric (hj a), rfl⟩,
    subset_rfl⟩

/-- Every `U ∈ 𝒰^S` contains an open set around each point, inside the ball of `U`. -/
private lemma exists_open_sub_ball_pow {S : Type u}
    {W : Set ((S → unitInterval) × (S → unitInterval))}
    (hW : W ∈ powUniformity (metricUniformity intervalMetric) S) (x : S → unitInterval) :
    ∃ O : Set (S → unitInterval), IsOpen O ∧ x ∈ O ∧ O ⊆ ballOf x W := by
  obtain ⟨-, W', hW', hW'W⟩ := hW
  obtain ⟨F, Ws, hWs, rfl⟩ := mem_productBase.1 hW'
  choose j _ hsub using fun a => exists_pseudo_sub (hWs a)
  refine ⟨Set.pi (F : Set S) (fun a => {t | (x a, t) ∈ pseudoEntourage intervalMetric (j a)}),
    isOpen_set_pi F.finite_toSet (fun a _ => isOpen_abs_lt (x a) (1 / (2 : ℝ) ^ (j a))), ?_, ?_⟩
  · intro a _
    show intervalMetric (x a) (x a) < 1 / (2 : ℝ) ^ (j a)
    unfold intervalMetric
    rw [sub_self, abs_zero]
    positivity
  · intro y hy
    have hy' : ∀ a ∈ F, (x a, y a) ∈ pseudoEntourage intervalMetric (j a) := hy
    have hxy : ∀ a ∈ F, ((x, y).1 a, (x, y).2 a) ∈ Ws a :=
      fun a ha => hsub a (hy' a ha)
    exact mem_ballOf.2 (hW'W hxy)

/-- The power uniformity induces the Tychonoff (product) topology on `I^S`
(the case of Example 8.2.2 with the metric uniformity of `intervalMetric`). -/
private lemma inducedBy_pow {S : Type u} :
    InducedBy (powUniformity (metricUniformity intervalMetric) S)
      (inferInstance : TopologicalSpace (S → unitInterval)) := by
  unfold InducedBy
  intro G
  constructor
  · intro hG x hxG
    obtain ⟨I, u, hu, hIG⟩ := isOpen_pi_iff.1 hG x hxG
    have key : ∀ a : S, ∃ j : ℕ, 1 ≤ j ∧
        (a ∈ I → ∀ t : unitInterval, |(x a : ℝ) - t| < 1 / (2 : ℝ) ^ j → t ∈ u a) := by
      intro a
      by_cases ha : a ∈ I
      · obtain ⟨j, hj, hprop⟩ := exists_pow_sub_mem (hu a ha).1 (hu a ha).2
        exact ⟨j, hj, fun _ => hprop⟩
      · exact ⟨1, le_rfl, fun h => absurd h ha⟩
    choose j hj hprop using key
    refine ⟨_, mem_powUniformity_of_pos I j hj, fun y hy => ?_⟩
    have hy' : ∀ a ∈ I, (x a, y a) ∈ pseudoEntourage intervalMetric (j a) := hy
    exact hIG (show y ∈ (I : Set S).pi u from fun a ha =>
      hprop a (Finset.mem_coe.1 ha) (y a) (hy' a (Finset.mem_coe.1 ha)))
  · intro h
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨V, hVP, hball⟩ := h x hx
    obtain ⟨O, hOopen, hxO, hOV⟩ := exists_open_sub_ball_pow hVP x
    exact ⟨O, fun y hy => hball (hOV hy), hOopen, hxO⟩

/-- Helper: the cylinder over a finitely supported index `g`, with the entourage of index `g a`
on the support of `g`. -/
private def cylinder {S : Type u} (g : S →₀ ℕ) : Set ((S → unitInterval) × (S → unitInterval)) :=
  {p | ∀ a ∈ g.support, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (max (g a) 1)}

/-- Helper: the cylinders belong to the power uniformity. -/
private lemma cylinder_mem_pow {S : Type u} (g : S →₀ ℕ) :
    cylinder g ∈ powUniformity (metricUniformity intervalMetric) S :=
  mem_powUniformity_of_pos g.support (fun a => max (g a) 1) (fun _ => le_max_right _ _)

/-- Helper: every member of the power uniformity contains a cylinder. -/
private lemma exists_cylinder_sub {S : Type u}
    {V : Set ((S → unitInterval) × (S → unitInterval))}
    (hV : V ∈ powUniformity (metricUniformity intervalMetric) S) :
    ∃ g : S →₀ ℕ, cylinder g ⊆ V := by
  classical
  obtain ⟨-, W', hW', hW'V⟩ := hV
  obtain ⟨F, Ws, hWs, rfl⟩ := mem_productBase.1 hW'
  choose j hj hsub using fun a => exists_pseudo_sub (hWs a)
  obtain ⟨g, hg⟩ : ∃ g : S →₀ ℕ, ∀ a, g a = if a ∈ F then j a else 0 :=
    ⟨Finsupp.onFinset F (fun a => if a ∈ F then j a else 0) (fun a ha => by
      by_contra h
      exact ha (by simp [h])), fun a => Finsupp.onFinset_apply⟩
  refine ⟨g, fun p hp => hW'V ?_⟩
  have hp0 : ∀ a ∈ g.support, (p.1 a, p.2 a) ∈ pseudoEntourage intervalMetric (max (g a) 1) :=
    hp
  intro a ha
  have hga : g a = j a := by rw [hg a]; simp [ha]
  have hsupp : a ∈ g.support := Finsupp.mem_support_iff.2 (by
    rw [hga]
    have := hj a
    omega)
  have h1 := hp0 a hsupp
  rw [hga, max_eq_left (hj a)] at h1
  exact hsub a h1

/-- Helper: the Tychonoff character bound. A base for the power uniformity gives a base at every
point `x` of `I^S`, made of interiors of balls, so `χ(x) ≤ |B|`. -/
private lemma charAt_le_mk_of_base {S : Type u} (x : S → unitInterval)
    {B : Set (Set ((S → unitInterval) × (S → unitInterval)))}
    (hB : IsBaseForUniformity (powUniformity (metricUniformity intervalMetric) S) B) :
    charAt x ≤ Cardinal.mk B := by
  refine charAt_le_iff.2 ⟨(fun W => interior (ballOf x W)) '' B, ⟨?_, ?_⟩, Cardinal.mk_image_le⟩
  · rintro _ ⟨W, hW, rfl⟩
    unfold IsNbhd
    obtain ⟨O, hOo, hxO, hOW⟩ := exists_open_sub_ball_pow (hB.1 hW) x
    exact ⟨isOpen_interior, mem_interior.2 ⟨O, hOW, hOo, hxO⟩⟩
  · intro N hN
    obtain ⟨hNo, hxN⟩ := hN
    obtain ⟨V, hVP, hball⟩ := (inducedBy_pow (S := S) N).1 hNo x hxN
    obtain ⟨W, hW, hWV⟩ := hB.2 V hVP
    refine ⟨interior (ballOf x W), ⟨W, hW, rfl⟩, ?_, ?_⟩
    · obtain ⟨O, hOo, hxO, hOW⟩ := exists_open_sub_ball_pow (hB.1 hW) x
      exact mem_interior.2 ⟨O, hOW, hOo, hxO⟩
    · intro y hy
      exact hball (mem_ballOf.2 (hWV (mem_ballOf.1 (interior_subset hy))))

/-- Engelking 8.2.2. The uniformity `𝒰^m` on the power `I^m` of the uniformity `𝒰` of the
natural metric on `I` (with `m ≥ ℵ₀` indexing the coordinates) induces the product (Tychonoff cube)
topology of `I^m`, which is the topology of the Tychonoff cube of weight `m`. -/
theorem inducedBy_powUniformity_metricUniformity_intervalMetric_tychonoffCube {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) :
    InducedBy (powUniformity (metricUniformity intervalMetric) m.out)
      (inferInstance : TopologicalSpace (TychonoffCube m)) := by
  have _hm := hm
  exact inducedBy_pow

/-- Engelking 8.2.2. The uniformity `𝒰^m` on `I^m` (with `m ≥ ℵ₀`, built from the uniformity of the
natural metric on `I`) has weight `m`: the least cardinality of a base is `m`. The book derives the
upper bound `w(𝒰^m) ≤ m` directly and the lower bound from its Corollary 2.3.25. -/
theorem uniformityWeight_powUniformity_metricUniformity_intervalMetric {m : Cardinal.{u}}
    (hm : Cardinal.aleph0 ≤ m) :
    uniformityWeight (powUniformity (metricUniformity intervalMetric) m.out) = m := by
  have : Infinite m.out := Cardinal.infinite_iff.2 (by rw [Cardinal.mk_out]; exact hm)
  have hcard : Cardinal.mk m.out = m := Cardinal.mk_out m
  unfold uniformityWeight
  apply le_antisymm
  · -- Upper bound: the cylinders over finitely supported indices form a base of size `m`.
    have hbase : IsBaseForUniformity (powUniformity (metricUniformity intervalMetric) m.out)
        (Set.range (fun g : m.out →₀ ℕ => cylinder g)) := by
      refine ⟨?_, ?_⟩
      · rintro _ ⟨g, rfl⟩
        exact cylinder_mem_pow g
      · intro V hV
        obtain ⟨g, hg⟩ := exists_cylinder_sub hV
        exact ⟨cylinder g, ⟨g, rfl⟩, hg⟩
    have hmk : Cardinal.mk (Set.range (fun g : m.out →₀ ℕ => cylinder g)) ≤ m := by
      calc _ ≤ Cardinal.mk (m.out →₀ ℕ) := Cardinal.mk_range_le
        _ = m := by rw [Cardinal.mk_finsupp_nat, hcard, max_eq_left hm]
    refine le_trans (csInf_le' ?_) hmk
    exact ⟨_, hbase, rfl⟩
  · -- Lower bound: every base of the uniformity has cardinality at least `χ(x) = m`.
    refine le_csInf ⟨_, ⟨powUniformity (metricUniformity intervalMetric) m.out,
      ⟨subset_rfl, fun V hV => ⟨V, hV, subset_rfl⟩⟩, rfl⟩⟩ ?_
    rintro κ ⟨B, hB, rfl⟩
    exact (le_of_eq (charAt_tychonoffCube m hm (fun _ => (0 : unitInterval))).symm).trans
      (charAt_le_mk_of_base (fun _ => (0 : unitInterval)) hB)

end Engelking
