/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Basic
public import Mathlib.Topology.UrysohnsLemma

/-!
# Supported commutators on the quaternionic sphere

A unit quaternion with positive real part is the product of two commutators. The second
factor is its normalized projection onto the complex plane spanned by `1` and `i`.
The first factor has vanishing `i` coordinate. Both factors vary continuously and equal
`1` at `1`. Using a cutoff on the sphere to localize the constant entries of the
commutators, we show that a representation kills small maps supported in a good open set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0464

open Set Metric Opit2Ch38To55
open scoped Quaternion Topology unitInterval

/-- The quaternionic unit `i`. -/
private def axisI : ThreeSphere :=
  ⟨⟨0, 1, 0, 0⟩, by
    rw [mem_sphere_zero_iff_norm, norm_eq_sqrt_real_inner, Quaternion.inner_self,
      Quaternion.normSq_def']
    norm_num⟩

/-- The quaternionic unit `j`. -/
private def axisJ : ThreeSphere :=
  ⟨⟨0, 0, 1, 0⟩, by
    rw [mem_sphere_zero_iff_norm, norm_eq_sqrt_real_inner, Quaternion.inner_self,
      Quaternion.normSq_def']
    norm_num⟩

/-- Projection onto the `1,i` plane. -/
private def plane (q : ℍ) : ℍ := ⟨q.re, q.imI, 0, 0⟩

private lemma continuous_plane : Continuous plane := by
  have he : plane = fun q : ℍ ↦ q.re • (1 : ℍ) + q.imI • (axisI : ℍ) := by
    funext q
    apply Quaternion.ext <;> simp [plane, axisI]
  rw [he]
  exact (Quaternion.continuous_re.smul continuous_const).add
    (Quaternion.continuous_imI.smul continuous_const)

/-- The normalized complex factor in the decomposition. -/
private def phase (q : ℍ) : ℍ := NormedSpace.normalize (plane q)

private lemma phase_one : phase 1 = 1 :=
  NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

private lemma nonzero_of_pos {q : ℍ} (hq : 0 < q.re) : q ≠ 0 := by
  rintro rfl
  exact lt_irrefl _ hq

private lemma norm_phase {q : ℍ} (hq : 0 < q.re) : ‖phase q‖ = 1 :=
  NormedSpace.norm_normalize (nonzero_of_pos (q := plane q) hq)

private lemma pos_normalize {q : ℍ} (hq : 0 < q.re) :
    0 < (NormedSpace.normalize q).re :=
  mul_pos (inv_pos.mpr (norm_pos_iff.mpr (nonzero_of_pos hq))) hq

private lemma pos_residual {q : ℍ} (hq : 0 < q.re) : 0 < (q * star (phase q)).re := by
  have hp := norm_pos_iff.mpr (nonzero_of_pos (q := plane q) hq)
  rw [phase, NormedSpace.normalize, Quaternion.star_smul, mul_smul_comm, Quaternion.re_smul,
    smul_eq_mul]
  apply mul_pos (inv_pos.mpr hp)
  simp [plane]
  nlinarith [sq_nonneg q.imI, sq_pos_of_pos hq]

private lemma residual_axis (q : ℍ) :
    q * star (phase q) * (axisI : ℍ) = (axisI : ℍ) * star (q * star (phase q)) := by
  have he : (q * star (phase q)).imI = 0 := by
    simp [phase, NormedSpace.normalize, plane]
    ring
  generalize q * star (phase q) = a at *
  apply Quaternion.ext <;> simp [axisI, he]

private lemma phase_axis (q : ℍ) :
    phase q * (axisJ : ℍ) = (axisJ : ℍ) * star (phase q) := by
  have he : (phase q).imJ = 0 := by simp [phase, NormedSpace.normalize, plane]
  generalize phase q = b at *
  apply Quaternion.ext <;> simp [axisJ, he]

private lemma star_mul_of_norm {q : ℍ} (hq : ‖q‖ = 1) : star q * q = 1 := by
  rw [Quaternion.star_mul_self, Quaternion.normSq_eq_norm_mul_self, hq]
  simp

/-- A normalized bisector gives the required commutator whenever conjugation by `y`
acts on `q` by inversion. -/
private lemma bisector_mul {q y : ℍ} (hq : ‖q‖ = 1) (hy : q * y = y * star q) :
    NormedSpace.normalize (1 + q) * y = q * (y * NormedSpace.normalize (1 + q)) := by
  rw [NormedSpace.normalize, smul_mul_assoc, mul_smul_comm, mul_smul_comm, ← mul_assoc]
  congr 1
  rw [add_mul, one_mul, mul_add, mul_one, hy, mul_assoc, star_mul_of_norm hq, mul_one, add_comm]

private lemma continuous_normalize_of_pos {f : ThreeSphere → ℍ} (hf : Continuous f)
    (h : ∀ x, 0 < (f x).re) : Continuous fun x ↦ NormedSpace.normalize (f x) :=
  (hf.norm.inv₀ fun x ↦ norm_ne_zero_iff.mpr (nonzero_of_pos (h x))).smul hf

/-- Change a constant axis into a supported map, retaining its value on a closed subset. -/
private lemma supported_axis {s U : Set ThreeSphere} (hs : IsClosed s) (hU : IsOpen U)
    (hsU : s ⊆ U) (y : ThreeSphere) :
    ∃ b : G, Supported b U ∧ ∀ x ∈ s, b.toMap x = y := by
  obtain ⟨f, hf₀, hf₁, hI⟩ := exists_continuous_zero_one_of_isClosed hU.isClosed_compl hs
    (disjoint_compl_left_iff_subset.mpr hsU)
  let t : C(ThreeSphere, I) := ⟨fun x ↦ ⟨f x, hI x⟩, f.continuous.subtype_mk _⟩
  have := CWManifolds.threeSphere_pathConnectedSpace
  let p := PathConnectedSpace.somePath 1 y
  let b : C(ThreeSphere, ThreeSphere) := ⟨fun x ↦ p (t x), p.continuous.comp t.continuous⟩
  have hb : b.Homotopic 1 := by
    refine ⟨{
      toFun := fun z ↦ p (σ z.1 * t z.2)
      continuous_toFun := p.continuous.comp
        ((unitInterval.continuous_symm.comp continuous_fst).mul (t.continuous.comp continuous_snd))
      map_zero_left := ?_
      map_one_left := ?_
    }⟩
    · intro x
      simp [b]
    · intro x
      simp
  refine ⟨G.mk b hb, ?_, ?_⟩
  · intro x hx
    change p (t x) = 1
    rw [show t x = 0 from Subtype.ext (hf₀ hx), p.source]
  · intro x hx
    change p (t x) = y
    rw [show t x = 1 from Subtype.ext (hf₁ hx), p.target]

private lemma supported_bisector {s : Set ThreeSphere}
    (f : ThreeSphere → ℍ) (hf : Continuous f) (hp : ∀ x, 0 < (f x).re)
    (hs : ∀ x ∉ s, f x = 1) :
    ∃ a : G, Supported a s ∧ ∀ x, (a.toMap x : ℍ) = NormedSpace.normalize (1 + f x) := by
  have h : ∀ x, 0 < (1 + f x).re := fun x ↦ add_pos zero_lt_one (hp x)
  let a : C(ThreeSphere, ThreeSphere) :=
    ⟨fun x ↦ ⟨NormedSpace.normalize (1 + f x),
      mem_sphere_zero_iff_norm.mpr (NormedSpace.norm_normalize (nonzero_of_pos (h x)))⟩,
      (continuous_normalize_of_pos (continuous_const.add hf) h).subtype_mk _⟩
  have ha : a.Homotopic 1 := by
    apply homotopic_of_ne_neg
    intro x he
    have hr : 0 < (a x : ℍ).re := pos_normalize (h x)
    rw [he] at hr
    change 0 < (-1 : ℍ).re at hr
    norm_num at hr
  refine ⟨G.mk a ha, ?_, fun _ ↦ rfl⟩
  intro x hx
  apply Subtype.ext
  change NormedSpace.normalize (1 + f x) = (1 : ℍ)
  rw [hs x hx, ← two_smul ℝ,
    NormedSpace.normalize_smul_of_pos (by norm_num : (0 : ℝ) < 2)]
  exact NormedSpace.normalize_eq_self_of_norm_eq_one norm_one

/-- A map inverted by a fixed axis is a commutator, with both entries supported in any
open neighborhood of its support. -/
private lemma supported_commutator {s U : Set ThreeSphere} (hs : IsClosed s) (hU : IsOpen U)
    (hsU : s ⊆ U) (y : ThreeSphere) (f : ThreeSphere → ℍ) (hf : Continuous f)
    (hn : ∀ x, ‖f x‖ = 1) (hp : ∀ x, 0 < (f x).re) (hfs : ∀ x ∉ s, f x = 1)
    (hy : ∀ x, f x * (y : ℍ) = (y : ℍ) * star (f x)) :
    ∃ a b : G, Supported a U ∧ Supported b U ∧
      ∀ x, ((a * b * (b * a)⁻¹).toMap x : ℍ) = f x := by
  obtain ⟨a, ha, ha'⟩ := supported_bisector f hf hp hfs
  obtain ⟨b, hb, hb'⟩ := supported_axis hs hU hsU y
  refine ⟨a, b, fun x hx ↦ ha x (mt (@hsU x) hx), hb, fun x ↦ ?_⟩
  change (a.toMap x : ℍ) * (b.toMap x : ℍ) * ((b.toMap x * a.toMap x : ThreeSphere) : ℍ)⁻¹ =
    f x
  have he : (a.toMap x : ℍ) * (b.toMap x : ℍ) =
      f x * ((b.toMap x * a.toMap x : ThreeSphere) : ℍ) := by
    rw [unitSphere.coe_mul]
    by_cases hx : x ∈ s
    · rw [hb' x hx, ha' x]
      exact bisector_mul (hn x) (hy x)
    · rw [ha x hx, hfs x hx]
      simp
  rw [he, mul_inv_cancel_right₀ (ne_zero_of_mem_unit_sphere (b.toMap x * a.toMap x))]

/-- Every supported map into the open hemisphere about the identity is the product
of two commutators in the supported group. -/
theorem supported_commutator_factorization {U : Set ThreeSphere} (hU : IsOpen U)
    (h : G) (hs : closure {x | h.toMap x ≠ 1} ⊆ U) (hp : ∀ x, 0 < (h.toMap x : ℍ).re) :
    ∃ a b c d : G, Supported a U ∧ Supported b U ∧ Supported c U ∧ Supported d U ∧
      h = a * b * (b * a)⁻¹ * (c * d * (d * c)⁻¹) := by
  let q : ThreeSphere → ℍ := fun x ↦ h.toMap x
  have hq : Continuous q := continuous_subtypeVal.comp h.toMap.continuous
  have hq₁ : ∀ x ∉ closure {x | h.toMap x ≠ 1}, q x = 1 := by
    intro x hx
    have he : h.toMap x = 1 := by
      by_contra hn
      exact hx (subset_closure hn)
    exact congrArg Subtype.val he
  have hph : Continuous (fun x ↦ phase (q x)) :=
    continuous_normalize_of_pos (continuous_plane.comp hq) hp
  obtain ⟨a, b, ha, hb, hab⟩ := supported_commutator isClosed_closure hU hs axisI
    (fun x ↦ q x * star (phase (q x))) (hq.mul hph.star)
    (fun x ↦ by rw [norm_mul, Quaternion.norm_star, norm_phase (hp x)]
                exact (mul_one _).trans (norm_eq_of_mem_sphere (h.toMap x)))
    (fun x ↦ pos_residual (hp x)) (fun x hx ↦ by simp [hq₁ x hx, phase_one])
    (fun x ↦ residual_axis (q x))
  obtain ⟨c, d, hc, hd, hcd⟩ := supported_commutator isClosed_closure hU hs axisJ
    (fun x ↦ phase (q x)) hph (fun x ↦ norm_phase (hp x))
    (fun x ↦ pos_normalize (q := plane (q x)) (hp x))
    (fun x hx ↦ by rw [hq₁ x hx, phase_one]) (fun x ↦ phase_axis (q x))
  refine ⟨a, b, c, d, ha, hb, hc, hd, G.ext _ _ (fun x ↦ Subtype.ext ?_)⟩
  change q x = ((a * b * (b * a)⁻¹).toMap x : ℍ) * ((c * d * (d * c)⁻¹).toMap x : ℍ)
  rw [hab x, hcd x, mul_assoc, star_mul_of_norm (norm_phase (hp x)), mul_one]

private lemma rep_mul_congr {n : ℕ} (π : FinUnitaryRep G n) {a b c d : G}
    (hab : π.val a = π.val b) (hcd : π.val c = π.val d) :
    π.val (a * c) = π.val (b * d) := by
  apply Subtype.ext
  rw [π.property.2, π.property.2, hab, hcd]

private lemma kills_commutator {n : ℕ} (π : FinUnitaryRep G n) {U : Set ThreeSphere}
    (hgood : Good π U) {a b : G} (ha : Supported a U) (hb : Supported b U) :
    π.val (a * b * (b * a)⁻¹) = π.val 1 := by
  have he := rep_mul_congr π (hgood a b ha hb) (rfl : π.val (b * a)⁻¹ = π.val (b * a)⁻¹)
  rwa [mul_inv_cancel] at he

/-- If the supported elements have commuting images, then every sufficiently small map
whose support is contained in the open set has trivial image. -/
theorem kills_small {n : ℕ} (π : FinUnitaryRep G n) :
    ∃ W ∈ 𝓝 (1 : ThreeSphere), ∀ U : Set ThreeSphere, IsOpen U → Good π U →
      ∀ h : G, closure {x | h.toMap x ≠ 1} ⊆ U → (∀ x, h.toMap x ∈ W) → π.val h = π.val 1 := by
  refine ⟨{q : ThreeSphere | 0 < (q : ℍ).re}, ?_, ?_⟩
  · have hc : Continuous (fun q : ThreeSphere ↦ (q : ℍ).re) :=
      Quaternion.continuous_re.comp continuous_subtypeVal
    exact (isOpen_lt continuous_const hc).mem_nhds
      (show (0 : ℝ) < 1 from zero_lt_one)
  intro U hU hgood h hs hp
  obtain ⟨a, b, c, d, ha, hb, hc, hd, he⟩ := supported_commutator_factorization hU h hs hp
  rw [he]
  simpa using rep_mul_congr π (kills_commutator π hgood ha hb) (kills_commutator π hgood hc hd)

end TopologyByExample.OpenProblems.Solutions.TbeOp0464
