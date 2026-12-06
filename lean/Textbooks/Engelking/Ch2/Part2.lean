/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch2
import Engelking.Ch1.Part1
import Engelking.Ch1.Part2
import Engelking.Ch2.Part1

/-!
# `Engelking.Ch2.Part2` (part 2 of 3)

This module consolidates 63 items of the library, each in its own section, in dependency order:

* `Engelking.Ch2.S2_1.I2_1_5`
* `Engelking.Ch2.S2_1.I2_1_8`
* `Engelking.Ch2.S2_1.I2_1_9`
* `Engelking.Ch2.S2_1.I2_1_10`
* `Engelking.Ch2.S2_1.I2_1_13`
* `Engelking.Ch2.S2_1.I2_1_14`
* `Engelking.Ch2.S2_1.I2_1_6`
* `Engelking.Ch2.S2_1.I2_1_D_extension_characterizes_normality`
* `Engelking.Ch2.S2_1.I2_1_D_subspace_family_O1_O3`
* `Engelking.Ch2.S2_2.I2_2_D_sorgenfrey_decomposition`
* `Engelking.Ch2.S2_3.I2_3_29`
* `Engelking.Ch2.S2_3.I2_3_30`
* `Engelking.Ch2.S2_3.I2_3_31_infinite`
* `Engelking.Ch2.S2_4.I2_4_16`
* `Engelking.Ch2.S2_4.I2_4_19`
* `Engelking.Ch2.S2_4.I2_4_2`
* `Engelking.Ch2.S2_4.I2_4_7`
* `Engelking.Ch2.S2_4.I2_4_8`
* `Engelking.Ch2.S2_4.I2_4_D_adjunction_closedness`
* `Engelking.Ch2.S2_4.I2_4_D_closed_classes_T1`
* `Engelking.Ch2.S2_4.I2_4_D_fbar_factorization`
* `Engelking.Ch2.S2_4.I2_4_D_formulas_1_2`
* `Engelking.Ch2.S2_4.I2_4_D_j_k_notation`
* `Engelking.Ch2.S2_4.I2_4_D_product_relation_equals_E_of_product`
* `Engelking.Ch2.S2_4.I2_4_D_quotient_T1`
* `Engelking.Ch2.S2_4.I2_4_D_quotient_invariants`
* `Engelking.Ch2.S2_4.I2_4_D_restriction_equivalence_E_q`
* `Engelking.Ch2.S2_5.I2_5_9`
* `Engelking.Ch2.S2_5.I2_5_11`
* `Engelking.Ch2.S2_5.I2_5_12`
* `Engelking.Ch2.S2_5.I2_5_13`
* `Engelking.Ch2.S2_5.I2_5_14`
* `Engelking.Ch2.S2_5.I2_5_3`
* `Engelking.Ch2.S2_5.I2_5_4`
* `Engelking.Ch2.S2_5.I2_5_D_assume_image_cofinal`
* `Engelking.Ch2.S2_5.I2_5_D_constant_homeomorphism`
* `Engelking.Ch2.S2_5.I2_5_D_inverse_sequences_suffice`
* `Engelking.Ch2.S2_5.I2_5_D_countable_cofinal_linear`
* `Engelking.Ch2.S2_5.I2_5_D_projection_of_limit`
* `Engelking.Ch2.S2_5.I2_5_D_remark_Frechet`
* `Engelking.Ch2.S2_5.I2_5_D_remark_normality`
* `Engelking.Ch2.S2_6.I2_6_1`
* `Engelking.Ch2.S2_6.I2_6_10`
* `Engelking.Ch2.S2_6.I2_6_11`
* `Engelking.Ch2.S2_6.I2_6_12`
* `Engelking.Ch2.S2_6.I2_6_3`
* `Engelking.Ch2.S2_6.I2_6_6`
* `Engelking.Ch2.S2_6.I2_6_8`
* `Engelking.Ch2.S2_6.I2_6_9`
* `Engelking.Ch2.S2_6.I2_6_D_Phi_Psi_composition`
* `Engelking.Ch2.S2_6.I2_6_D_Phi_Psi_continuous`
* `Engelking.Ch2.S2_6.I2_6_D_Phi_embedding`
* `Engelking.Ch2.S2_6.I2_6_D_Phi_uniform_not_continuous`
* `Engelking.Ch2.S2_6.I2_6_D_Psi_surjective_embedding`
* `Engelking.Ch2.S2_6.I2_6_D_Psi_uniform_continuous`
* `Engelking.Ch2.S2_6.I2_6_D_evaluation_composition`
* `Engelking.Ch2.S2_6.I2_6_D_exponential_mapping`
* `Engelking.Ch2.S2_6.I2_6_D_i_Y_homeomorphism`
* `Engelking.Ch2.S2_6.I2_6_D_pointwise_not_admissible`
* `Engelking.Ch2.S2_6.I2_6_D_uniform_admissible`
* `Engelking.Ch2.S2_6.I2_6_D_uniform_base`
* `Engelking.Ch2.S2_6.I2_6_D_uniform_finite_combination`
* `Engelking.Ch2.S2_6.I2_6_D_uniform_not_proper`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I2_1_5

open Set Topology
namespace Engelking

-- LOCAL DEF
/-- Engelking 2.1.5. The set of positive integers, as a subset of the real line.
The book's `N`; it is used only in this example. -/
def posIntegersInR : Set ℝ := {x : ℝ | ∃ n : ℕ, 0 < n ∧ x = n}

/-! Helper lemmas for the interval homeomorphisms. -/

/-- An affine map `x ↦ m x + k` with `m > 0` sending `[a, b]` onto `[c, d]` exists when `a < b`
and `c < d`. -/
private lemma exists_affine_map (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    ∃ m k : ℝ, 0 < m ∧ m * a + k = c ∧ m * b + k = d := by
  have hba : b - a ≠ 0 := (sub_pos.2 hab).ne'
  have hm : (d - c) / (b - a) * (b - a) = d - c := div_mul_cancel₀ _ hba
  refine ⟨(d - c) / (b - a), c - (d - c) / (b - a) * a,
    div_pos (sub_pos.2 hcd) (sub_pos.2 hab), by ring, ?_⟩
  linear_combination hm

/-- A homeomorphism of `ℝ` gives a homeomorphism between a set and its image. -/
private lemma nonempty_homeomorph_of_image_eq {s t : Set ℝ} (e : ℝ ≃ₜ ℝ) (h : e '' s = t) :
    Nonempty (s ≃ₜ t) :=
  ⟨(e.image s).trans (Homeomorph.setCongr h)⟩

/-- An increasing affine map is a homeomorphism of `ℝ`, so it gives a homeomorphism between a
set and its image. -/
private lemma nonempty_homeomorph_of_affine_image {s t : Set ℝ} (m k : ℝ) (hm : 0 < m)
    (h : (fun x : ℝ => m * x + k) '' s = t) : Nonempty (s ≃ₜ t) := by
  let e : ℝ ≃ₜ ℝ := (Homeomorph.mulLeft₀ m hm.ne').trans (Homeomorph.addRight k)
  have he : (⇑e : ℝ → ℝ) = fun x => m * x + k := by
    funext x
    simp [e]
  exact nonempty_homeomorph_of_image_eq e (by rw [he]; exact h)

/-- Reflection `x ↦ -x` carries `[a, b)` onto `(-b, -a]`. -/
private lemma image_neg_Ico (a b : ℝ) : (fun x : ℝ => -x) '' Ico a b = Ioc (-b) (-a) := by
  ext y
  simp only [mem_image, mem_Ico, mem_Ioc]
  constructor
  · rintro ⟨x, ⟨h1, h2⟩, rfl⟩
    constructor <;> linarith
  · rintro ⟨h1, h2⟩
    exact ⟨-y, ⟨by linarith, by linarith⟩, neg_neg y⟩

/-- Engelking 2.1.5.
The unit interval `I`, with its natural topology, is a closed subspace of the real line. -/
theorem isClosedEmbedding_unitInterval_val :
    Topology.IsClosedEmbedding (Subtype.val : unitInterval → ℝ) := by
  exact (isClosed_Icc : IsClosed (Set.Icc (0 : ℝ) 1)).isClosedEmbedding_subtypeVal

/-- Engelking 2.1.5.
Any two closed intervals `[a, b]`, `[c, d]` that contain more than one point are homeomorphic. -/
theorem nonempty_homeomorph_Icc (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    Nonempty (↥(Set.Icc a b) ≃ₜ ↥(Set.Icc c d)) := by
  obtain ⟨m, k, hm, h1, h2⟩ := exists_affine_map a b c d hab hcd
  refine nonempty_homeomorph_of_affine_image m k hm ?_
  rw [image_affine_Icc' hm k a b, h1, h2]

/-- Engelking 2.1.5.
Any two open intervals `(a, b)`, `(c, d)` with `a < b`, `c < d` are homeomorphic. -/
theorem nonempty_homeomorph_Ioo (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    Nonempty (↥(Set.Ioo a b) ≃ₜ ↥(Set.Ioo c d)) := by
  obtain ⟨m, k, hm, h1, h2⟩ := exists_affine_map a b c d hab hcd
  refine nonempty_homeomorph_of_affine_image m k hm ?_
  rw [image_affine_Ioo hm k a b, h1, h2]

/-- Engelking 2.1.5.
Any two half-open intervals of the form `[a, b)` with `a < b` are homeomorphic. -/
theorem nonempty_homeomorph_Ico (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    Nonempty (↥(Set.Ico a b) ≃ₜ ↥(Set.Ico c d)) := by
  obtain ⟨m, k, hm, h1, h2⟩ := exists_affine_map a b c d hab hcd
  refine nonempty_homeomorph_of_affine_image m k hm ?_
  rw [image_affine_Ico hm k a b, h1, h2]

/-- Engelking 2.1.5.
Any two half-open intervals of the form `(a, b]` with `a < b` are homeomorphic. -/
theorem nonempty_homeomorph_Ioc (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    Nonempty (↥(Set.Ioc a b) ≃ₜ ↥(Set.Ioc c d)) := by
  obtain ⟨m, k, hm, h1, h2⟩ := exists_affine_map a b c d hab hcd
  refine nonempty_homeomorph_of_affine_image m k hm ?_
  rw [image_affine_Ioc hm k a b, h1, h2]

/-- Engelking 2.1.5.
A half-open interval `[a, b)` and a half-open interval `(c, d]` (each with more than one point)
are homeomorphic, so all half-open intervals are homeomorphic to one another. -/
theorem nonempty_homeomorph_Ico_Ioc (a b c d : ℝ) (hab : a < b) (hcd : c < d) :
    Nonempty (↥(Set.Ico a b) ≃ₜ ↥(Set.Ioc c d)) := by
  -- Reflect `[a, b)` to `(-b, -a]`, then use the affine case for `(-b, -a]`.
  obtain ⟨e1⟩ := nonempty_homeomorph_of_image_eq (Homeomorph.neg ℝ) (image_neg_Ico a b)
  obtain ⟨e2⟩ := nonempty_homeomorph_Ioc (-b) (-a) c d (by linarith) hcd
  exact ⟨e1.trans e2⟩

/-- Engelking 2.1.5.
The real line is homeomorphic to the open interval `(-1, 1)`. -/
theorem nonempty_homeomorph_real_Ioo :
    Nonempty (ℝ ≃ₜ ↥(Set.Ioo (-1 : ℝ) 1)) := by
  exact ⟨(orderIsoIooNegOneOne ℝ).toHomeomorph⟩

/-- Engelking 2.1.5.
The formula `x ↦ x / (1 + |x|)` sends the real line into the interval `J = [-1, 1]`. -/
theorem realFormula_mem_Icc : ∀ x : ℝ, x / (1 + |x|) ∈ Set.Icc (-1 : ℝ) 1 := by
  intro x
  have H : 0 < 1 + |x| := by positivity
  have h : |x / (1 + |x|)| ≤ 1 := by
    rw [abs_div, abs_of_pos H, div_le_one H]
    linarith [abs_nonneg x]
  exact abs_le.1 h

/-- The formula `x ↦ x / (1 + |x|)` is strictly increasing. -/
private lemma realFormula_strictMono : StrictMono (fun x : ℝ => x / (1 + |x|)) := by
  intro x y hxy
  have hx1 : 0 < 1 + |x| := by positivity
  have hy1 : 0 < 1 + |y| := by positivity
  show x / (1 + |x|) < y / (1 + |y|)
  rw [div_lt_div_iff₀ hx1 hy1]
  rcases le_total 0 x with hx | hx <;> rcases le_total 0 y with hy | hy
  · rw [abs_of_nonneg hx, abs_of_nonneg hy]
    nlinarith
  · rw [abs_of_nonneg hx, abs_of_nonpos hy]
    nlinarith
  · rw [abs_of_nonpos hx, abs_of_nonneg hy]
    nlinarith
  · rw [abs_of_nonpos hx, abs_of_nonpos hy]
    nlinarith

/-- Engelking 2.1.5.
Given that the formula `x ↦ x / (1 + |x|)` takes values in `J`, its corestriction to `J` is a
homeomorphic embedding of the real line into `J`. -/
theorem isEmbedding_realFormula_codRestrict
    (h : ∀ x : ℝ, x / (1 + |x|) ∈ Set.Icc (-1 : ℝ) 1) :
    Topology.IsEmbedding
      (Set.codRestrict (fun x : ℝ => x / (1 + |x|)) (Set.Icc (-1 : ℝ) 1) h) := by
  have hcont : Continuous (fun x : ℝ => x / (1 + |x|)) :=
    continuous_id.div (continuous_const.add continuous_abs) fun x => (show (1 : ℝ) + |x| ≠ 0 by positivity)
  have hord : (Set.range (fun x : ℝ => x / (1 + |x|))).OrdConnected :=
    isPreconnected_iff_ordConnected.1 (isPreconnected_range hcont)
  exact (Topology.IsEmbedding.of_comp_iff Topology.IsEmbedding.subtypeVal).1
    (realFormula_strictMono.isEmbedding_of_ordConnected hord)

/-- Engelking 2.1.5.
The real line is embeddable in the interval `J = [-1, 1]`. -/
theorem isEmbeddableIn_real_Icc :
    Engelking.IsEmbeddableIn ℝ ↥(Set.Icc (-1 : ℝ) 1) := by
  unfold Engelking.IsEmbeddableIn
  exact ⟨Set.codRestrict (fun x : ℝ => x / (1 + |x|)) (Set.Icc (-1 : ℝ) 1) realFormula_mem_Icc,
    isEmbedding_realFormula_codRestrict realFormula_mem_Icc⟩

/-- Engelking 2.1.5.
The line `L₁` of the Niemytzki plane is a closed subspace of the plane. -/
theorem isClosed_niemytzkiL1 : IsClosed niemytzkiL1 :=
  niemytzki_isClosed_of_subset_line Set.Subset.rfl

/-- Engelking 2.1.5.
The line `L₁` of the Niemytzki plane has cardinality `𝔠`. -/
theorem mk_niemytzkiL1_eq_continuum :
    Cardinal.mk ↥niemytzkiL1 = Cardinal.continuum := by
  let e : ℝ ≃ ↥niemytzkiL1 :=
    { toFun := fun a => ⟨⟨(a, 0), le_refl 0⟩, rfl⟩
      invFun := fun z => z.1.1.1
      left_inv := fun _ => rfl
      right_inv := fun z => Subtype.ext (Subtype.ext (Prod.ext rfl
        (show z.1.1.2 = 0 from z.2).symm)) }
  exact (Cardinal.mk_congr e.symm).trans Cardinal.mk_real

/-- Engelking 2.1.5.
Every discrete space of cardinality `𝔠` is homeomorphic to the closed subspace `L₁` of the
Niemytzki plane. -/
theorem nonempty_homeomorph_discrete_continuum
    (D : Type) [TopologicalSpace D] [DiscreteTopology D]
    (hD : Cardinal.mk D = Cardinal.continuum) :
    Nonempty (D ≃ₜ ↥niemytzkiL1) := by
  -- Each point of `L₁` is isolated in `L₁`, so the subspace is discrete.
  have hdisc : DiscreteTopology ↥niemytzkiL1 := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hx⟩
    have hx0 : x.1.2 = 0 := hx
    obtain ⟨W, hWo, hxW, hWline⟩ := niemytzki_open_nbhd_line hx0
    refine isOpen_induced_iff.2 ⟨W, hWo, ?_⟩
    ext ⟨y, hy⟩
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Subtype.mk.injEq]
    constructor
    · intro hyW
      have hy0 : y.1.2 = 0 := hy
      exact hWline y hyW hy0
    · intro hyx
      rw [hyx]
      exact hxW
  obtain ⟨e⟩ := Cardinal.eq.1 (hD.trans mk_niemytzkiL1_eq_continuum.symm)
  exact ⟨⟨e, _root_.continuous_of_discreteTopology, _root_.continuous_of_discreteTopology⟩⟩

/-- Engelking 2.1.5.
The set `posIntegersInR` of positive integers is a closed subset of the real line. -/
theorem isClosed_posIntegersInR : IsClosed posIntegersInR := by
  have hEq : posIntegersInR = Set.range (Nat.cast : ℕ → ℝ) ∩ Set.Ici 1 := by
    ext x
    constructor
    · rintro ⟨n, hn, rfl⟩
      have h1 : 1 ≤ n := hn
      exact ⟨⟨n, rfl⟩, Set.mem_Ici.2 (by exact_mod_cast h1)⟩
    · rintro ⟨⟨n, rfl⟩, hx⟩
      have h1 : (1 : ℝ) ≤ n := hx
      have h2 : 1 ≤ n := by exact_mod_cast h1
      exact ⟨n, by omega, rfl⟩
  rw [hEq]
  exact Nat.isClosedEmbedding_coe_real.isClosed_range.inter isClosed_Ici

/-- Engelking 2.1.5.
Every discrete space of cardinality `ℵ₀` is homeomorphic to the set of positive integers with
its induced topology from the real line. -/
theorem nonempty_homeomorph_discrete_aleph0
    (D : Type) [TopologicalSpace D] [DiscreteTopology D]
    (hD : Cardinal.mk D = Cardinal.aleph0) :
    Nonempty (D ≃ₜ ↥posIntegersInR) := by
  -- Each positive integer is isolated in `posIntegersInR`, so the subspace is discrete.
  have hdisc : DiscreteTopology ↥posIntegersInR := by
    rw [discreteTopology_iff_isOpen_singleton]
    rintro ⟨x, hx⟩
    refine isOpen_induced_iff.2 ⟨Set.Ioo (x - 1 / 2) (x + 1 / 2), isOpen_Ioo, ?_⟩
    ext ⟨y, hy⟩
    simp only [Set.mem_preimage, Set.mem_singleton_iff, Subtype.ext_iff, Set.mem_Ioo]
    obtain ⟨k, hk, rfl⟩ := hy
    obtain ⟨n, hn, rfl⟩ := hx
    constructor
    · rintro ⟨h1, h2⟩
      have h3 : k < n + 1 := by exact_mod_cast (show (k : ℝ) < (n : ℝ) + 1 by linarith)
      have h4 : n < k + 1 := by exact_mod_cast (show (n : ℝ) < (k : ℝ) + 1 by linarith)
      have h5 : k = n := by omega
      rw [h5]
    · intro h
      rw [h]
      constructor <;> linarith
  -- The set of positive integers is countably infinite.
  have hcount : Countable ↥posIntegersInR := by
    refine Set.Countable.to_subtype (Set.Countable.mono ?_ (Set.countable_range (Nat.cast : ℕ → ℝ)))
    rintro x ⟨n, _, rfl⟩
    exact ⟨n, rfl⟩
  have hinf : Infinite ↥posIntegersInR := by
    apply Set.infinite_coe_iff.2
    apply Set.infinite_of_not_bddAbove
    rintro ⟨M, hM⟩
    have hmem : ((⌈M⌉₊ + 1 : ℕ) : ℝ) ∈ posIntegersInR := ⟨⌈M⌉₊ + 1, Nat.succ_pos _, rfl⟩
    have h1 := hM hmem
    have h2 := Nat.le_ceil M
    push_cast at h1
    linarith
  have hcard : Cardinal.mk ↥posIntegersInR = Cardinal.aleph0 :=
    Cardinal.mk_eq_aleph0 ↥posIntegersInR
  obtain ⟨e⟩ := Cardinal.eq.1 (hD.trans hcard.symm)
  exact ⟨⟨e, _root_.continuous_of_discreteTopology, _root_.continuous_of_discreteTopology⟩⟩

end Engelking

end I2_1_5

section I2_1_8

open Set Topology Filter
namespace Engelking

universe u

/-- Book's remark (1), (2): a real function `f0` on a closed `M`, bounded by `c`, is
approximated on `M` to within `2c/3` by a continuous `g` on `X` bounded by `c/3`. -/
private theorem tietze_step_aux {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {M : Set X} (hM : IsClosed M) {c : ℝ} (hc : 0 < c) (f0 : M → ℝ) (hf0 : Continuous f0)
    (hb : ∀ m, |f0 m| ≤ c) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, |g x| ≤ c / 3) ∧ ∀ m : M, |f0 m - g m| ≤ 2 * c / 3 := by
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  -- The two pieces of `M` where `f0` is far from `0`, closed in `X` since `M` is closed.
  set A : Set X := Subtype.val '' (f0 ⁻¹' Set.Iic (-(c / 3))) with hA_def
  set B : Set X := Subtype.val '' (f0 ⁻¹' Set.Ici (c / 3)) with hB_def
  have hAc : IsClosed A := hM.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_Iic.preimage hf0)
  have hBc : IsClosed B := hM.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_Ici.preimage hf0)
  have hdisj : Disjoint A B := by
    rw [Set.disjoint_left]
    rintro x ⟨m1, hm1, rfl⟩ ⟨m2, hm2, h⟩
    have : m2 = m1 := Subtype.ext h
    subst this
    simp only [Set.mem_preimage, Set.mem_Iic, Set.mem_Ici] at hm1 hm2
    linarith
  -- Urysohn's function separating `A` (value `0`) from `B` (value `1`).
  obtain ⟨k, hk0, hk1, hkI⟩ := exists_continuous_zero_one_of_isClosed hAc hBc hdisj
  have hAmem : ∀ m : M, f0 m ≤ -(c / 3) → k m = 0 := fun m hm => hk0 ⟨m, hm, rfl⟩
  have hBmem : ∀ m : M, c / 3 ≤ f0 m → k m = 1 := fun m hm => hk1 ⟨m, hm, rfl⟩
  have hgb : ∀ x, |2 * c / 3 * (k x - 1 / 2)| ≤ c / 3 := by
    intro x
    obtain ⟨h0, h1⟩ := hkI x
    rw [abs_le]
    constructor <;> nlinarith
  refine ⟨fun x => 2 * c / 3 * (k x - 1 / 2), ?_, fun x => hgb x, fun m => ?_⟩
  · exact continuous_const.mul (k.continuous.sub continuous_const)
  · have hb' := abs_le.1 (hb m)
    rcases le_or_gt (f0 m) (-(c / 3)) with h | h
    · have hkm := hAmem m h
      show |f0 m - 2 * c / 3 * (k m - 1 / 2)| ≤ 2 * c / 3
      rw [hkm, abs_le]
      constructor <;> linarith [hb'.1, hb'.2]
    · rcases le_or_gt (c / 3) (f0 m) with h' | h'
      · have hkm := hBmem m h'
        show |f0 m - 2 * c / 3 * (k m - 1 / 2)| ≤ 2 * c / 3
        rw [hkm, abs_le]
        constructor <;> linarith [hb'.1, hb'.2]
      · have hg := abs_le.1 (hgb m)
        show |f0 m - 2 * c / 3 * (k m - 1 / 2)| ≤ 2 * c / 3
        rw [abs_le]
        constructor <;> linarith [hg.1, hg.2]

/-- Book's sequence argument: a real function `f` on a closed `M` with `|f| ≤ 1` has a
continuous extension `F` over `X` with `|F| ≤ 1`. -/
private theorem tietze_bounded_aux {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    {M : Set X} (hM : IsClosed M) (f : M → ℝ) (hf : Continuous f) (hb : ∀ m, |f m| ≤ 1) :
    ∃ F : X → ℝ, Continuous F ∧ (∀ x, |F x| ≤ 1) ∧ ∀ m : M, F m = f m := by
  classical
  -- One step of the book's induction: correct the current partial sum `S` at level `n`.
  have step : ∀ (n : ℕ) (S : X → ℝ), Continuous S → (∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n) →
      ∃ g : X → ℝ, Continuous g ∧ (∀ x, |g x| ≤ (1 / 3 : ℝ) * (2 / 3) ^ n) ∧
        ∀ m : M, |f m - (S m + g m)| ≤ (2 / 3 : ℝ) ^ (n + 1) := by
    intro n S hS hD
    obtain ⟨g, hg, hgb, hgm⟩ := tietze_step_aux hX hM (c := (2 / 3 : ℝ) ^ n) (by positivity)
      (fun m => f m - S m) (hf.sub (hS.comp continuous_subtypeVal)) hD
    refine ⟨g, hg, fun x => ?_, fun m => ?_⟩
    · linarith [hgb x]
    · have e : 2 * (2 / 3 : ℝ) ^ n / 3 = (2 / 3 : ℝ) ^ (n + 1) := by
        rw [pow_succ]; ring
      rw [show f m - (S m + g m) = (f m - S m) - g m by ring]
      exact le_of_le_of_eq (hgm m) e
  -- Choose the correction step (only meaningful when its hypotheses hold).
  obtain ⟨nxt, hnxt⟩ : ∃ nxt : ℕ → (X → ℝ) → (X → ℝ),
      ∀ (n : ℕ) (S : X → ℝ) (h : Continuous S ∧ ∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n),
        nxt n S = Classical.choose (step n S h.1 h.2) :=
    ⟨fun n S => if h : Continuous S ∧ ∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n then
        Classical.choose (step n S h.1 h.2) else 0,
      fun n S h => by
        dsimp only
        split_ifs
        rfl⟩
  have nxt_spec : ∀ (n : ℕ) (S : X → ℝ), Continuous S →
      (∀ m : M, |f m - S m| ≤ (2 / 3 : ℝ) ^ n) →
      Continuous (nxt n S) ∧ (∀ x, |nxt n S x| ≤ (1 / 3 : ℝ) * (2 / 3) ^ n) ∧
        ∀ m : M, |f m - (S m + nxt n S m)| ≤ (2 / 3 : ℝ) ^ (n + 1) := by
    intro n S hS hD
    rw [hnxt n S ⟨hS, hD⟩]
    exact Classical.choose_spec (step n S hS hD)
  -- The partial sums `P n`, defined by recursion.
  obtain ⟨P, hP0, hPs⟩ : ∃ P : ℕ → X → ℝ, P 0 = 0 ∧ ∀ n, P (n + 1) = P n + nxt n (P n) :=
    ⟨fun n => Nat.rec (motive := fun _ => X → ℝ) 0 (fun k S => S + nxt k S) n, rfl, fun n => rfl⟩
  have hPD : ∀ n, Continuous (P n) ∧ ∀ m : M, |f m - P n m| ≤ (2 / 3 : ℝ) ^ n := by
    intro n
    induction n with
    | zero =>
      rw [hP0]
      refine ⟨continuous_const, fun m => ?_⟩
      simpa using hb m
    | succ n ih =>
      obtain ⟨h1, h2, h3⟩ := nxt_spec n (P n) ih.1 ih.2
      rw [hPs n]
      exact ⟨ih.1.add h1, fun m => by simpa only [Pi.add_apply] using h3 m⟩
  have hGb : ∀ n x, |nxt n (P n) x| ≤ (1 / 3 : ℝ) * (2 / 3) ^ n := fun n =>
    (nxt_spec n (P n) (hPD n).1 (hPD n).2).2.1
  have hu : Summable (fun n : ℕ => (1 / 3 : ℝ) * (2 / 3) ^ n) :=
    (summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left (1 / 3)
  have hsx : ∀ x, Summable (fun n => nxt n (P n) x) := fun x =>
    Summable.of_norm_bounded hu (fun n => by rw [Real.norm_eq_abs]; exact hGb n x)
  have hFc : Continuous (fun x => ∑' n, nxt n (P n) x) :=
    continuous_tsum (fun n => (nxt_spec n (P n) (hPD n).1 (hPD n).2).1) hu
      (fun n x => by rw [Real.norm_eq_abs]; exact hGb n x)
  have hFb : ∀ x, |∑' n, nxt n (P n) x| ≤ 1 := by
    intro x
    have hsn : Summable (fun n => ‖nxt n (P n) x‖) :=
      Summable.of_nonneg_of_le (fun n => norm_nonneg _)
        (fun n => by rw [Real.norm_eq_abs]; exact hGb n x) hu
    have h1 := norm_tsum_le_tsum_norm hsn
    have h2 : ∑' n, ‖nxt n (P n) x‖ ≤ ∑' n : ℕ, (1 / 3 : ℝ) * (2 / 3) ^ n :=
      Summable.tsum_le_tsum (fun n => by rw [Real.norm_eq_abs]; exact hGb n x) hsn hu
    have h3 : ∑' n : ℕ, (1 / 3 : ℝ) * (2 / 3) ^ n = 1 := by
      rw [tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
      norm_num
    rw [← Real.norm_eq_abs]
    linarith
  refine ⟨fun x => ∑' n, nxt n (P n) x, hFc, hFb, fun m => ?_⟩
  show ∑' n, nxt n (P n) m = f m
  have hPsum : ∀ n, P n m = ∑ i ∈ Finset.range n, nxt i (P i) m := by
    intro n
    induction n with
    | zero => simp [hP0]
    | succ n ih => rw [hPs n, Pi.add_apply, ih, Finset.sum_range_succ]
  have hlim1 : Filter.Tendsto (fun n => P n m) atTop (nhds (∑' n, nxt n (P n) m)) := by
    have e : (fun n => P n m) = fun n => ∑ i ∈ Finset.range n, nxt i (P i) m :=
      funext hPsum
    rw [e]
    exact (hsx m).hasSum.tendsto_sum_nat
  have hlim2 : Filter.Tendsto (fun n => P n m) atTop (nhds (f m)) := by
    have h0 : Filter.Tendsto (fun n => f m - P n m) atTop (nhds 0) :=
      squeeze_zero_norm
        (fun n : ℕ => show ‖f m - P n m‖ ≤ (2 / 3 : ℝ) ^ n by
          rw [Real.norm_eq_abs]; exact (hPD n).2 m)
        (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num) (by norm_num))
    have h1 := (tendsto_const_nhds (x := f m)).sub h0
    simpa using h1
  exact tendsto_nhds_unique hlim1 hlim2

/-- Key algebraic identity: undoing the squash `t ↦ t / (1 + |t|)` followed by the inverse
`s ↦ s / (1 - |s|)` on `(-1, 1)`. -/
private theorem squash_unsquash_real (t : ℝ) :
    t / (1 + |t|) / (1 - |t / (1 + |t|)|) = t := by
  have ha : (0 : ℝ) < 1 + |t| := by positivity
  have h2 : 1 - |t / (1 + |t|)| = 1 / (1 + |t|) := by
    rw [abs_div, abs_of_pos ha]
    field_simp
    ring
  rw [h2]
  field_simp

/-- Engelking 2.1.8 (Tietze-Urysohn, interval case). Let `X` be a normal space and `M` a closed
subspace of `X`. Every continuous map from `M` to the unit interval `I` is continuously
extendable over `X`. -/
theorem isContinuouslyExtendable_unitInterval_of_isClosed
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {M : Set X} (hM : IsClosed M)
    (f : M → unitInterval) (hf : Continuous f) :
    IsContinuouslyExtendable M f := by
  -- Rescale the values of `f` from `[0, 1]` to `[-1, 1]`.
  have hcont : Continuous (fun m : M => 2 * ((f m : unitInterval) : ℝ) - 1) :=
    (continuous_const.mul (continuous_subtypeVal.comp hf)).sub continuous_const
  obtain ⟨F, hFc, hFb, hFm⟩ := tietze_bounded_aux hX hM
    (fun m : M => 2 * ((f m : unitInterval) : ℝ) - 1) hcont (fun m => by
      have h := Set.mem_Icc.1 (f m).2
      rw [abs_le]
      constructor <;> linarith [h.1, h.2])
  have hmem : ∀ x, (F x + 1) / 2 ∈ Set.Icc (0 : ℝ) 1 := fun x =>
    Set.mem_Icc.2 ⟨by linarith [(abs_le.1 (hFb x)).1], by linarith [(abs_le.1 (hFb x)).2]⟩
  unfold IsContinuouslyExtendable
  refine ⟨fun x => ⟨(F x + 1) / 2, hmem x⟩, ?_, ?_⟩
  · exact ((hFc.add continuous_const).div_const 2).subtype_mk hmem
  · funext m
    apply Subtype.ext
    simp only [Set.domRestrict_apply]
    have h : F m = 2 * ((f m : unitInterval) : ℝ) - 1 := hFm m
    show (F m + 1) / 2 = ((f m : unitInterval) : ℝ)
    rw [h]
    ring

/-- Engelking 2.1.8 (Tietze-Urysohn, real case). Let `X` be a normal space and `M` a closed
subspace of `X`. Every continuous real-valued map on `M` is continuously extendable over `X`. -/
theorem isContinuouslyExtendable_real_of_isClosed
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X) {M : Set X} (hM : IsClosed M)
    (f : M → ℝ) (hf : Continuous f) :
    IsContinuouslyExtendable M f := by
  classical
  -- Squash `ℝ` into the open interval `(-1, 1)` by `t ↦ t / (1 + |t|)`.
  have hsq : Continuous (fun m : M => f m / (1 + |f m|)) :=
    hf.div (continuous_const.add hf.abs) (fun m => by positivity)
  have hsqb : ∀ m : M, |f m / (1 + |f m|)| < 1 := by
    intro m
    rw [abs_div, abs_of_pos (by positivity : (0 : ℝ) < 1 + |f m|), div_lt_one (by positivity)]
    linarith [abs_nonneg (f m)]
  -- Extend the squashed map to `X` with values in `[-1, 1]`, by the bounded case.
  obtain ⟨F1, hF1c, hF1b, hF1m⟩ := tietze_bounded_aux hX hM
    (fun m : M => f m / (1 + |f m|)) hsq (fun m => (hsqb m).le)
  have : NormalSpace X := (isNormalSpace_iff.1 hX).2
  -- The set where the extension reaches `±1` is closed and misses `M`.
  have hLc : IsClosed ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1}) :=
    (isClosed_eq hF1c continuous_const).union (isClosed_eq hF1c continuous_const)
  have hdisj : Disjoint ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1}) M := by
    rw [Set.disjoint_left]
    intro x hxL hxM
    have hlt : |F1 x| < 1 := by
      have h1 : F1 x = f ⟨x, hxM⟩ / (1 + |f ⟨x, hxM⟩|) := hF1m ⟨x, hxM⟩
      rw [h1]
      exact hsqb ⟨x, hxM⟩
    rcases hxL with h | h
    · have h' : F1 x = 1 := h
      rw [h', abs_one] at hlt
      exact lt_irrefl _ hlt
    · have h' : F1 x = -1 := h
      rw [h', abs_neg, abs_one] at hlt
      exact lt_irrefl _ hlt
  -- Urysohn's function: `0` on the `±1`-set, `1` on `M`.
  obtain ⟨k, hk0, hk1, hkI⟩ := exists_continuous_zero_one_of_isClosed hLc hM hdisj
  have hkL : ∀ x ∈ ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1} : Set X), k x = 0 :=
    fun x hx => hk0 hx
  have hkM : ∀ m : M, k m = 1 := fun m => hk1 m.2
  -- Multiply by `k`: the product stays strictly inside `(-1, 1)`.
  have hF2c : Continuous (fun x => F1 x * k x) := hF1c.mul k.continuous
  have hF2b : ∀ x, |F1 x * k x| < 1 := by
    intro x
    obtain ⟨h0, h1⟩ := hkI x
    by_cases hx : x ∈ ({x : X | F1 x = 1} ∪ {x : X | F1 x = -1} : Set X)
    · rw [hkL x hx, mul_zero, abs_zero]
      exact one_pos
    · have hne1 : F1 x ≠ 1 := fun h => hx (Or.inl h)
      have hne2 : F1 x ≠ -1 := fun h => hx (Or.inr h)
      have hlt : |F1 x| < 1 :=
        lt_of_le_of_ne (hF1b x) (fun h => ((abs_eq zero_le_one).1 h).elim hne1 hne2)
      rw [abs_mul, abs_of_nonneg h0]
      nlinarith [abs_nonneg (F1 x)]
  -- Transfer back by the inverse of the squash.
  unfold IsContinuouslyExtendable
  refine ⟨fun x => (F1 x * k x) / (1 - |F1 x * k x|), ?_, ?_⟩
  · exact hF2c.div (continuous_const.sub hF2c.abs) (fun x => (sub_pos.2 (hF2b x)).ne')
  · funext m
    simp only [Set.domRestrict_apply]
    rw [hkM m, mul_one, hF1m m]
    exact squash_unsquash_real (f m)

end Engelking

end I2_1_8

section I2_1_9

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.1.9. If a continuous map `f` on a dense subset `M` of `X` into a Hausdorff
space `Y` is continuously extendable over `X`, then any two continuous extensions of `f`
to `X` coincide. -/
theorem eq_of_continuous_extensions_of_dense_of_t2
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
    {M : Set X} (hM : Dense M) {f : M → Y} (hf : Continuous f)
    (hext : IsContinuouslyExtendable M f)
    (F₁ F₂ : X → Y) (hF₁ : Continuous F₁) (hF₂ : Continuous F₂)
    (h₁ : M.domRestrict F₁ = f) (h₂ : M.domRestrict F₂ = f) :
    F₁ = F₂ := by
  -- Continuity of `f` and its extendability are not needed for the argument.
  have _hfUsed := hf
  have _hextUsed := hext
  -- Both extensions agree with `f` on `M`, hence on all of `M`.
  have hEq : EqOn F₁ F₂ M := by
    intro x hx
    have a : F₁ x = f ⟨x, hx⟩ := congrFun h₁ ⟨x, hx⟩
    have b : F₂ x = f ⟨x, hx⟩ := congrFun h₂ ⟨x, hx⟩
    rw [a, b]
  -- The agreement set is closed (Hausdorff target) and contains a dense set, so it is everything.
  exact hF₁.ext_on hM hF₂ hEq

end Engelking

end I2_1_9

section I2_1_10

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.1.10. A separable normal space has no closed discrete subspace whose
cardinality is the continuum. The subspace is a set `A` that is closed in `X` and whose
subspace topology is discrete. -/
theorem not_exists_isClosed_discrete_card_eq_continuum {X : Type u} [TopologicalSpace X]
    (hX : Engelking.Separable X) (hN : Engelking.IsNormalSpace X) :
    ¬ ∃ A : Set X, IsClosed A ∧ DiscreteTopology A ∧ Cardinal.mk A = Cardinal.continuum := by
  classical
  rintro ⟨A, hAc, hAd, hcard⟩
  -- A countable dense set `C` of `X`.
  have : TopologicalSpace.SeparableSpace X := separable_iff.1 hX
  obtain ⟨C, hCc, hCd⟩ := TopologicalSpace.exists_countable_dense X
  have hCle : Cardinal.mk C ≤ Cardinal.aleph0 := Cardinal.mk_le_aleph0_iff.2 hCc.to_subtype
  -- Every real function on the closed set `A` is continuous (`A` is discrete) and so extends
  -- over `X` (2.1.8). Fix a choice of extensions `E f`.
  have hext : ∀ f : A → ℝ, ∃ F : X → ℝ, Continuous F ∧ A.domRestrict F = f := fun f =>
    isContinuouslyExtendable_real_of_isClosed hN hAc f _root_.continuous_of_discreteTopology
  choose E hEc hEA using hext
  -- Restricting an extension to `C` is injective: by 2.1.9 two extensions agreeing on the
  -- dense set `C` coincide, and then they agree on `A`.
  have hinj : Function.Injective (fun f : A → ℝ => C.domRestrict (E f)) := by
    intro f g hfg
    have hEq : E f = E g :=
      eq_of_continuous_extensions_of_dense_of_t2 hCd ((hEc f).comp continuous_subtypeVal)
        ⟨E f, hEc f, rfl⟩ (E f) (E g) (hEc f) (hEc g) rfl hfg.symm
    funext a
    have h1 : E f a = f a := congrFun (hEA f) a
    have h2 : E g a = g a := congrFun (hEA g) a
    rw [← h1, ← h2, hEq]
  -- Counting: the functions on `C` are at most `𝔠 ^ ℵ₀ = 𝔠` many.
  have hle : Cardinal.mk (A → ℝ) ≤ Cardinal.mk (C → ℝ) := Cardinal.mk_le_of_injective hinj
  have hC : Cardinal.mk (C → ℝ) ≤ Cardinal.continuum := by
    rw [Cardinal.mk_arrow C ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero]
    calc Cardinal.continuum ^ Cardinal.mk C
        ≤ Cardinal.continuum ^ Cardinal.aleph0 :=
          Cardinal.power_le_power_left Cardinal.continuum_ne_zero hCle
      _ = Cardinal.continuum := Cardinal.continuum_power_aleph0
  -- Counting: there are at least `2 ^ 𝔠` real functions on `A`.
  have hlow : (2 : Cardinal) ^ Cardinal.continuum ≤ Cardinal.mk (A → ℝ) := by
    rw [Cardinal.mk_arrow A ℝ, Cardinal.mk_real, Cardinal.lift_continuum, Cardinal.lift_uzero,
      hcard]
    exact Cardinal.power_le_power_right (by exact_mod_cast (Cardinal.nat_lt_continuum 2).le)
  exact lt_irrefl _ (lt_of_lt_of_le (Cardinal.cantor Cardinal.continuum) (hlow.trans (hle.trans hC)))

end Engelking

end I2_1_10

section I2_1_13

open Set Topology
namespace Engelking

/-- Engelking 2.1.13. If a locally finite closed cover `{F_s}` of `X` carries a family of
compatible continuous maps `f_s : F_s → Y`, then every combination `g` of the `f_s` is continuous
on `X`. -/
theorem continuous_of_isCombination_of_locallyFinite_closedCover
    {S : Type*} {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {F : S → Set X} (hcover : IsClosedCover F) (hlf : LocallyFiniteFamily F)
    (f : ∀ s, F s → Y) (hf : ∀ s, Continuous (f s)) (hcompat : AreCompatible F f)
    {g : X → Y} (hg : IsCombination F f g) :
    Continuous g := by
  -- For closed `K ⊆ Y`, `g⁻¹ K` is the union of the sets `B s = (f_s⁻¹ K)` viewed in X, each closed.
  -- Compatibility is already built into the combination `hg`, so the argument is not needed here.
  have _hcompat_unused := hcompat
  rw [continuous_iff_isClosed]
  intro K hK
  obtain ⟨B, hB⟩ : ∃ B : S → Set X, ∀ s, B s = Subtype.val '' (f s ⁻¹' K) := ⟨_, fun s => rfl⟩
  have hBsub : ∀ s, B s ⊆ F s := by
    intro s
    rw [hB s]
    rintro _ ⟨p, _, rfl⟩
    exact p.2
  -- `f_s⁻¹ K` is closed in `F_s`, and a closed subset of the closed set `F_s` is closed in `X`.
  have hBcl : ∀ s, IsClosed (B s) := by
    intro s
    rw [hB s]
    exact (hcover.2 s).isClosedMap_subtypeVal _ (hK.preimage (hf s))
  -- Shrinking the sets keeps the family locally finite.
  have hBlf : LocallyFiniteFamily B := by
    intro x
    obtain ⟨U, hU, hfin⟩ := hlf x
    refine ⟨U, hU, hfin.subset ?_⟩
    intro s hs
    obtain ⟨y, hy1, hy2⟩ := hs
    exact ⟨y, hy1, hBsub s hy2⟩
  have hset : g ⁻¹' K = ⋃ s, B s := by
    ext x
    constructor
    · intro hx
      have hx' : x ∈ ⋃ s, F s := by
        rw [hcover.1]
        exact mem_univ x
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx'
      have e : g x = f s ⟨x, hs⟩ := hg s ⟨x, hs⟩
      have hfs : f s ⟨x, hs⟩ ∈ K := by
        rw [← e]
        exact hx
      exact mem_iUnion.2 ⟨s, by rw [hB s]; exact ⟨⟨x, hs⟩, hfs, rfl⟩⟩
    · intro hx
      obtain ⟨s, hs⟩ := mem_iUnion.1 hx
      rw [hB s] at hs
      obtain ⟨p, hp, rfl⟩ := hs
      show g p.1 ∈ K
      have e : g p.1 = f s p := hg s p
      rw [e]
      exact hp
  rw [hset]
  exact isClosed_iUnion_of_locallyFiniteFamily hBlf hBcl

/-- Engelking 2.1.13. Under the same hypotheses, the combination of the compatible continuous
maps `f_s` exists and is a continuous map on `X`. -/
theorem exists_continuous_isCombination_of_locallyFinite_closedCover
    {S : Type*} {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {F : S → Set X} (hcover : IsClosedCover F) (hlf : LocallyFiniteFamily F)
    (f : ∀ s, F s → Y) (hf : ∀ s, Continuous (f s)) (hcompat : AreCompatible F f) :
    ∃ g : X → Y, IsCombination F f g ∧ Continuous g := by
  -- The combination exists by the glossary bridge, and it is continuous by the previous item.
  obtain ⟨g, hg⟩ := exists_isCombination hcover.1 f hcompat
  exact ⟨g, hg, continuous_of_isCombination_of_locallyFinite_closedCover hcover hlf f hf hcompat hg⟩

end Engelking

end I2_1_13

section I2_1_14

open Set Topology Filter
namespace Engelking

universe u

/-- Engelking 2.1.14. In a normal space, every countable discrete family of closed sets can be
enlarged to a family of open sets whose closures are pairwise disjoint. The family is indexed by
the positive integers, matching the indexing `i = 1, 2, …` in the book. -/
theorem exists_open_expansion_closure_disjoint_of_discreteFamily
    {X : Type u} [TopologicalSpace X] (hX : IsNormalSpace X)
    (F : ℕ+ → Set X) (hF : ∀ i, IsClosed (F i)) (hdisc : DiscreteFamily F) :
    ∃ U : ℕ+ → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      ∀ i j, i ≠ j → closure (U i) ∩ closure (U j) = ∅ := by
  classical
  have hdisc' : ∀ x : X, ∃ U, IsNbhd x U ∧ {s | (U ∩ F s).Nonempty}.Subsingleton := hdisc
  -- The union `M` of the family. It is closed, since a discrete family is locally finite.
  set M : Set X := ⋃ i, F i with hM_def
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hdisc.locallyFinite
  have hMc : IsClosed M := hlf.isClosed_iUnion hF
  -- Two indices whose sets both meet a common neighbourhood coincide.
  have hsame : ∀ (x : X) (i j : ℕ+), x ∈ F i → x ∈ F j → i = j := by
    intro x i j hi hj
    obtain ⟨U, hU, hs⟩ := hdisc' x
    exact hs (show (U ∩ F i).Nonempty from ⟨x, hU.2, hi⟩)
      (show (U ∩ F j).Nonempty from ⟨x, hU.2, hj⟩)
  -- The index of the (unique) member of the family containing a point of `M`.
  have hcov : ∀ x ∈ M, ∃ i : ℕ+, x ∈ F i := fun x hx => mem_iUnion.1 hx
  choose! idx hidx using hcov
  have hidx_eq : ∀ (x : X) (i : ℕ+), x ∈ F i → idx x = i := by
    intro x i hi
    exact hsame x (idx x) i (hidx x (mem_iUnion.2 ⟨i, hi⟩)) hi
  -- The book's map `f_i ≡ i` on `F_i`, combined into one map `f : M → ℝ`; it is locally constant.
  have hfc : Continuous (fun m : M => ((idx (m : X) : ℕ) : ℝ)) := by
    rw [continuous_iff_continuousAt]
    intro m
    obtain ⟨U, hU, hs⟩ := hdisc' (m : X)
    have hev : ∀ᶠ y : M in 𝓝 m, ((idx (y : X) : ℕ) : ℝ) = ((idx (m : X) : ℕ) : ℝ) := by
      filter_upwards [continuous_subtypeVal.continuousAt.preimage_mem_nhds hU.mem_nhds]
        with y hy
      have h1 : idx (y : X) = idx (m : X) :=
        hs (show (U ∩ F (idx (y : X))).Nonempty from ⟨y, hy, hidx (y : X) y.2⟩)
          (show (U ∩ F (idx (m : X))).Nonempty from ⟨m, hU.2, hidx (m : X) m.2⟩)
      rw [h1]
    exact continuousAt_const.congr (hev.mono fun y hy => hy.symm)
  -- Tietze: extend `f` to a continuous `G : X → ℝ`.
  have hext := isContinuouslyExtendable_real_of_isClosed hX hMc
    (fun m : M => ((idx (m : X) : ℕ) : ℝ)) hfc
  unfold IsContinuouslyExtendable at hext
  obtain ⟨G, hGc, hGM⟩ := hext
  have hGm : ∀ m : M, G (m : X) = ((idx (m : X) : ℕ) : ℝ) := fun m => congrFun hGM m
  -- The sets `U_i = G⁻¹(i - 1/3, i + 1/3)`.
  have hcl : ∀ k : ℕ+, closure (G ⁻¹' Ioo (((k : ℕ) : ℝ) - 1 / 3) (((k : ℕ) : ℝ) + 1 / 3))
      ⊆ G ⁻¹' Icc (((k : ℕ) : ℝ) - 1 / 3) (((k : ℕ) : ℝ) + 1 / 3) := by
    intro k
    refine (hGc.closure_preimage_subset _).trans (Set.preimage_mono ?_)
    exact (closure_Ioo (ne_of_lt (by linarith))).subset
  refine ⟨fun k => G ⁻¹' Ioo (((k : ℕ) : ℝ) - 1 / 3) (((k : ℕ) : ℝ) + 1 / 3), ?_, ?_, ?_⟩
  · intro i
    exact hGc.isOpen_preimage _ isOpen_Ioo
  · intro i x hx
    have hxM : x ∈ M := mem_iUnion.2 ⟨i, hx⟩
    have hG : G x = ((i : ℕ) : ℝ) := by
      rw [← hidx_eq x i hx]
      exact hGm ⟨x, hxM⟩
    show G x ∈ Ioo (((i : ℕ) : ℝ) - 1 / 3) (((i : ℕ) : ℝ) + 1 / 3)
    rw [hG]
    exact ⟨by linarith, by linarith⟩
  · intro i j hij
    refine Set.eq_empty_iff_forall_notMem.2 fun x hx => ?_
    have h1 : G x ∈ Icc (((i : ℕ) : ℝ) - 1 / 3) (((i : ℕ) : ℝ) + 1 / 3) := hcl i hx.1
    have h2 : G x ∈ Icc (((j : ℕ) : ℝ) - 1 / 3) (((j : ℕ) : ℝ) + 1 / 3) := hcl j hx.2
    obtain ⟨h1a, h1b⟩ := h1
    obtain ⟨h2a, h2b⟩ := h2
    have hne : (i : ℕ) ≠ (j : ℕ) := fun h => hij (PNat.eq h)
    rcases Nat.lt_or_gt_of_ne hne with h | h
    · have h' : (i : ℕ) + 1 ≤ (j : ℕ) := h
      have h'' : ((i : ℕ) : ℝ) + 1 ≤ ((j : ℕ) : ℝ) := by exact_mod_cast h'
      linarith
    · have h' : (j : ℕ) + 1 ≤ (i : ℕ) := h
      have h'' : ((j : ℕ) : ℝ) + 1 ≤ ((i : ℕ) : ℝ) := by exact_mod_cast h'
      linarith

end Engelking

end I2_1_14

section I2_1_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.6. A subspace of a `T₀`-space is a `T₀`-space. -/
theorem t0Space_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : T0Space X) : T0Space M := by
  have := h
  infer_instance

/-- Engelking 2.1.6. A subspace of a `T₁`-space is a `T₁`-space. -/
theorem t1Space_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : T1Space X) : T1Space M := by
  have := h
  infer_instance

/-- Engelking 2.1.6. A subspace of a `T₂`-space is a `T₂`-space. -/
theorem t2Space_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : T2Space X) : T2Space M := by
  have := h
  infer_instance

/-- Engelking 2.1.6. A subspace of a regular (`T₃`) space is a regular space. -/
theorem isRegularSpace_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsRegularSpace X) : IsRegularSpace M := by
  obtain ⟨h1, hr⟩ := Engelking.isRegularSpace_iff.1 h
  have : T1Space M := t1Space_of_subspace h1
  have := hr
  exact Engelking.isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.1.6. A subspace of a Tychonoff (`T₃½`) space is a Tychonoff space. -/
theorem isTychonoff_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsTychonoff X) : IsTychonoff M := by
  obtain ⟨h1, hc⟩ := Engelking.isTychonoff_iff.1 h
  have : T1Space M := t1Space_of_subspace h1
  have := hc
  exact Engelking.isTychonoff_iff.2 ⟨inferInstance, inferInstance⟩

/-- Engelking 2.1.6. A closed subspace of a normal space is normal. -/
theorem isNormalSpace_of_isClosed_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsNormalSpace X) (hM : IsClosed M) : IsNormalSpace M := by
  obtain ⟨h1, hn⟩ := Engelking.isNormalSpace_iff.1 h
  have : T1Space M := t1Space_of_subspace h1
  have := hn
  have hc : Topology.IsClosedEmbedding ((↑) : M → X) := hM.isClosedEmbedding_subtypeVal
  exact Engelking.isNormalSpace_iff.2 ⟨inferInstance, hc.normalSpace⟩

/-- Engelking 2.1.6. Every subspace of a perfectly normal space is perfectly normal. -/
theorem isPerfectlyNormal_of_subspace {X : Type u} [TopologicalSpace X] {M : Set X}
    (h : IsPerfectlyNormal X) : IsPerfectlyNormal M := by
  have := Engelking.isPerfectlyNormal_iff_t6Space.1 h
  exact Engelking.isPerfectlyNormal_iff_t6Space.2 inferInstance

end Engelking

end I2_1_6

section I2_1_D_extension_characterizes_normality

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.1.D.extension-characterizes-normality: among `T₁`-spaces, normality is equivalent
to the extension property for `I`-valued functions: every continuous function from a closed
subspace `M` to `I` is continuously extendable over the whole space. -/
theorem isNormalSpace_iff_extension_of_t1Space {X : Type u} [TopologicalSpace X] [T1Space X] :
    IsNormalSpace X ↔
      ∀ M : Set X, IsClosed M → ∀ f : M → unitInterval, Continuous f →
        IsContinuouslyExtendable M f := by
  constructor
  · -- A normal space has the extension property for `I`-valued maps (Tietze, item 2.1.8).
    intro hX M hM f hf
    exact isContinuouslyExtendable_unitInterval_of_isClosed hX hM f hf
  · intro h
    rw [isNormalSpace_iff]
    refine ⟨inferInstance, ⟨fun A B hA hB hAB => ?_⟩⟩
    classical
    -- The map equal to `0` on `A` and `1` on `B`, built as an indicator-type function.
    obtain ⟨φ, hφA, hφB⟩ : ∃ φ : X → unitInterval,
        EqOn φ (fun _ => 0) A ∧ EqOn φ (fun _ => 1) B := by
      refine ⟨fun x => if x ∈ B then 1 else 0, fun x hx => ?_, fun x hx => ?_⟩
      · simp [Set.disjoint_left.1 hAB hx]
      · simp [hx]
    have hcontA : ContinuousOn φ A := (continuousOn_const).congr hφA
    have hcontB : ContinuousOn φ B := (continuousOn_const).congr hφB
    have hcont : ContinuousOn φ (A ∪ B) := ContinuousOn.union_of_isClosed hcontA hcontB hA hB
    obtain ⟨F, hF, hFdom⟩ := h (A ∪ B) (hA.union hB) ((A ∪ B).domRestrict φ)
      (continuousOn_iff_continuous_domRestrict.1 hcont)
    have hval : ∀ x (hx : x ∈ A ∪ B), F x = φ x := fun x hx => congrFun hFdom ⟨x, hx⟩
    have hFv : Continuous fun x => ((F x : unitInterval) : ℝ) :=
      continuous_subtypeVal.comp hF
    refine ⟨{x | ((F x : unitInterval) : ℝ) < 1 / 2}, {x | (1 / 2 : ℝ) < ((F x : unitInterval) : ℝ)},
      isOpen_lt hFv continuous_const, isOpen_lt continuous_const hFv, ?_, ?_, ?_⟩
    · intro a ha
      have e : F a = 0 := by
        rw [hval a (Or.inl ha)]
        exact hφA ha
      show ((F a : unitInterval) : ℝ) < 1 / 2
      rw [e]
      norm_num
    · intro b hb
      have e : F b = 1 := by
        rw [hval b (Or.inr hb)]
        exact hφB hb
      show (1 / 2 : ℝ) < ((F b : unitInterval) : ℝ)
      rw [e]
      norm_num
    · rw [Set.disjoint_left]
      intro x hU hV
      have hU' : ((F x : unitInterval) : ℝ) < 1 / 2 := hU
      have hV' : (1 / 2 : ℝ) < ((F x : unitInterval) : ℝ) := hV
      linarith

end Engelking

end I2_1_D_extension_characterizes_normality

section I2_1_D_subspace_family_O1_O3

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.1.D.subspace-family-O1-O3 (auxiliary, LOCAL DEF). For a subset `M` of `X`, the
family of subsets of the subspace `M` of the form `M ∩ U` with `U` open in `X`, where `M ∩ U` is
written as the preimage of `U` under the inclusion of `M`. -/
-- LOCAL DEF
def subspaceFamily (M : Set X) : Set (Set ↥M) :=
  {A | ∃ U : Set X, IsOpen U ∧ A = (Subtype.val : ↥M → X) ⁻¹' U}

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O1), first
part: the empty set belongs to it. -/
theorem subspaceFamily_empty_mem (M : Set X) : (∅ : Set ↥M) ∈ subspaceFamily M := by
  -- `∅ = M ∩ ∅`: the preimage of the empty open set.
  exact ⟨∅, isOpen_empty, (preimage_empty).symm⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O1), second
part: the whole subspace belongs to it. -/
theorem subspaceFamily_univ_mem (M : Set X) : (univ : Set ↥M) ∈ subspaceFamily M := by
  -- `M = M ∩ X`: the preimage of the whole (open) space.
  exact ⟨univ, isOpen_univ, (preimage_univ).symm⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O2): it is
closed under pairwise intersections. -/
theorem subspaceFamily_inter_mem (M : Set X) :
    ∀ A₁ ∈ subspaceFamily M, ∀ A₂ ∈ subspaceFamily M, A₁ ∩ A₂ ∈ subspaceFamily M := by
  rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩
  -- `(M ∩ U) ∩ (M ∩ V) = M ∩ (U ∩ V)`, and `U ∩ V` is open.
  exact ⟨U ∩ V, hU.inter hV, (preimage_inter).symm⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` satisfies (O3): it is
closed under arbitrary unions. -/
theorem subspaceFamily_sUnion_mem (M : Set X) :
    ∀ S : Set (Set ↥M), S ⊆ subspaceFamily M → ⋃₀ S ∈ subspaceFamily M := by
  intro S hS
  -- Each member of `S` is a trace `M ∩ U_A`; pick the witnesses.
  choose! U hUo hUeq using fun A (hA : A ∈ S) => hS hA
  refine ⟨⋃ A ∈ S, U A, isOpen_biUnion fun A hA => hUo A hA, ?_⟩
  -- `⋃ S = M ∩ ⋃ U_A`.
  ext x
  simp only [mem_sUnion, mem_preimage, mem_iUnion, exists_prop]
  constructor
  · rintro ⟨A, hA, hxA⟩
    exact ⟨A, hA, by rw [hUeq A hA] at hxA; exact hxA⟩
  · rintro ⟨A, hA, hx⟩
    exact ⟨A, hA, by rw [hUeq A hA]; exact hx⟩

/-- Engelking 2.1.D.subspace-family-O1-O3. The family of traces `M ∩ U` with `U` open in `X`
satisfies (O1)-(O3), in the sense of the glossary predicate `IsTopologyFamily`. -/
theorem subspaceFamily_isTopologyFamily (M : Set X) : IsTopologyFamily (subspaceFamily M) :=
  ⟨subspaceFamily_empty_mem M, subspaceFamily_univ_mem M,
    subspaceFamily_inter_mem M, subspaceFamily_sUnion_mem M⟩

end Engelking

end I2_1_D_subspace_family_O1_O3

section I2_2_D_sorgenfrey_decomposition

open Set Topology

namespace Engelking

/-- Engelking 2.2.D.sorgenfrey-decomposition. For every point `x` of the Sorgenfrey line and every
neighbourhood `U` of `x`, the Sorgenfrey line is the sum of two subspaces `X₁` and `X₂`, where
`x ∈ X₁ ⊆ U`. The sum is realised by the canonical map, which is the identity on each summand. -/
theorem sorgenfreyLine_exists_sum_decomposition_of_isNbhd (x : SorgenfreyLine)
    (U : Set SorgenfreyLine) (hU : IsNbhd x U) :
    ∃ X₁ X₂ : Set SorgenfreyLine, x ∈ X₁ ∧ X₁ ⊆ U ∧
      ∃ h : (Σ i : Fin 2, ↥(![X₁, X₂] i)) ≃ₜ SorgenfreyLine,
        ∀ (i : Fin 2) (p : ↥(![X₁, X₂] i)), h ⟨i, p⟩ = (p : SorgenfreyLine) := by
  -- Step 1: a basic interval `[x, q[` with `q` rational lies inside `U`. Since `U` is open it is
  -- a union of basic intervals, and one of them contains `x`; its left end is at most `x`.
  obtain ⟨hUopen, hxU⟩ := hU
  obtain ⟨A, hA, hUA⟩ := (isOpen_sorgenfreyLine_iff U).1 hUopen
  have hxA : (show ℝ from x) ∈ ⋃₀ A := by
    rw [← hUA]
    exact hxU
  obtain ⟨B, hBA, hxB⟩ := mem_sUnion.1 hxA
  obtain ⟨a, q, haq, rfl⟩ := hA hBA
  obtain ⟨hax, hxq⟩ := hxB
  have hsub : Ico (α := ℝ) x (q : ℝ) ⊆ (U : Set ℝ) := by
    intro w hw
    rw [hUA]
    exact mem_sUnion.2 ⟨Ico (α := ℝ) a (q : ℝ), hBA, ⟨hax.trans hw.1, hw.2⟩⟩
  -- Step 2: the decomposition is `X₁ = [x, q[` and `X₂ = K \ X₁`.
  have hclopen : @IsClopen SorgenfreyLine _ (Ico (α := ℝ) x (q : ℝ) : Set ℝ) :=
    sorgenfreyBase_isClopen _ ⟨(show ℝ from x), q, hxq, rfl⟩
  refine ⟨(Ico (α := ℝ) x (q : ℝ) : Set ℝ), (Ico (α := ℝ) x (q : ℝ) : Set ℝ)ᶜ, ⟨le_rfl, hxq⟩, hsub,
    ?_⟩
  -- Step 3: the topological sum of an open partition is the space (Proposition 2.2.4).
  refine homeomorph_sigma_subtype_of_isOpen_pairwiseDisjoint_iUnion_eq_univ
    (X := SorgenfreyLine) (S := Fin 2)
    (U := ![(Ico (α := ℝ) x (q : ℝ) : Set ℝ), (Ico (α := ℝ) x (q : ℝ) : Set ℝ)ᶜ])
    ?_ ?_ ?_
  · -- Both summands are open: the first is a basic interval, the second its complement.
    intro i
    fin_cases i
    · exact hclopen.isOpen
    · exact hclopen.isClosed.isOpen_compl
  · -- The two summands are disjoint.
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact disjoint_compl_right
    · exact disjoint_compl_left
    · exact absurd rfl hij
  · -- The summands cover the line.
    refine eq_univ_of_forall fun z => ?_
    by_cases hz : z ∈ (Ico (α := ℝ) x (q : ℝ) : Set ℝ)
    · exact mem_iUnion.2 ⟨0, hz⟩
    · exact mem_iUnion.2 ⟨1, hz⟩

end Engelking

end I2_2_D_sorgenfrey_decomposition

section I2_3_29

open Set Topology

namespace Engelking

/-- Image of a Cartesian box under a product of mappings is the product of the factor images. -/
private theorem image_productMap_pi_aux {S : Type*} {X Y : S → Type*} (f : ∀ s, X s → Y s)
    (A : ∀ s, Set (X s)) :
    productMap f '' Set.pi univ A = Set.pi univ (fun s => f s '' A s) := by
  ext y
  constructor
  · rintro ⟨x, hx, rfl⟩ s _
    exact ⟨x s, hx s (mem_univ s), rfl⟩
  · intro hy
    choose x hxA hxy using fun s => hy s (mem_univ s)
    exact ⟨x, fun s _ => hxA s, funext hxy⟩

/-- Engelking 2.3.29. For a family of continuous maps `f_s : X_s → Y_s` with every `X_s` nonempty,
the Cartesian product `∏ f_s` is an open mapping if and only if every `f_s` is an open mapping and
there is a finite set `S₀` of indices outside of which each `f_s` is surjective. -/
theorem isOpenMapping_productMap_iff {S : Type*} {X Y : S → Type*}
    [∀ s, TopologicalSpace (X s)] [∀ s, TopologicalSpace (Y s)]
    (hX : ∀ s, Nonempty (X s)) {f : ∀ s, X s → Y s} (hf : ∀ s, Continuous (f s)) :
    IsOpenMapping (productMap f) ↔
      ((∀ s, IsOpenMapping (f s)) ∧
        ∃ S₀ : Set S, S₀.Finite ∧ ∀ s, s ∉ S₀ → f s '' univ = univ) := by
  classical
  constructor
  · intro h
    obtain ⟨_, hopen⟩ := h
    -- Each factor is open: slice an open set by a single coordinate.
    have hfac : ∀ s, IsOpenMapping (f s) := by
      intro s
      refine ⟨hf s, ?_⟩
      intro U hU
      have hV : IsOpen ((fun x : ∀ s, X s => x s) ⁻¹' U) := hU.preimage (continuous_apply s)
      have himg := hopen _ hV
      have heq : (fun y : ∀ s, Y s => y s) '' (productMap f '' ((fun x : ∀ s, X s => x s) ⁻¹' U))
          = f s '' U := by
        ext y
        constructor
        · rintro ⟨_, ⟨x, hx, rfl⟩, rfl⟩
          exact ⟨x s, hx, rfl⟩
        · rintro ⟨u, hu, rfl⟩
          refine ⟨productMap f (Function.update (fun t => (hX t).some) s u), ⟨_, ?_, rfl⟩, ?_⟩
          · simpa using hu
          · simp [productMap]
      rw [← heq]
      exact isOpenMap_eval s _ himg
    refine ⟨hfac, ?_⟩
    -- Use the open set of the image of the whole space and extract a finite set of indices.
    have hO : IsOpen (productMap f '' univ) := hopen univ isOpen_univ
    let x0 : ∀ s, X s := fun s => (hX s).some
    have hmem : productMap f x0 ∈ productMap f '' univ := ⟨x0, mem_univ _, rfl⟩
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hO _ hmem
    refine ⟨(I : Set S), I.finite_toSet, ?_⟩
    intro s hs
    apply eq_univ_of_forall
    intro y
    have hz : Function.update (productMap f x0) s y ∈ (I : Set S).pi u := by
      intro a ha
      have hne : a ≠ s := fun h' => hs (h' ▸ ha)
      rw [Function.update_of_ne hne]
      exact (hu a ha).2
    obtain ⟨x, _, hx⟩ := hsub hz
    have h := congrFun hx s
    simp only [productMap, Function.update_self] at h
    exact ⟨x s, mem_univ _, h⟩
  · rintro ⟨hfo, S₀, hS₀, hsurj⟩
    refine ⟨continuous_productMap hf, ?_⟩
    have hmap : IsOpenMap (productMap f) := by
      refine (isTopologicalBasis_pi (fun _ => TopologicalSpace.isTopologicalBasis_opens)).isOpenMap_iff.2 ?_
      rintro S' ⟨U, F, hU, rfl⟩
      let W : ∀ s, Set (X s) := fun s => if s ∈ F then U s else univ
      have hset : (F : Set S).pi U = Set.pi univ W := by
        ext x
        simp only [Set.mem_pi, Set.mem_univ, forall_const, Finset.mem_coe, W]
        constructor
        · intro h s
          by_cases hs : s ∈ F
          · simp [hs, h s hs]
          · simp [hs]
        · intro h s hs
          simpa [hs] using h s
      rw [hset, image_productMap_pi_aux]
      let V : ∀ s, Set (Y s) := fun s => f s '' W s
      have hVopen : ∀ s, IsOpen (V s) := by
        intro s
        by_cases hs : s ∈ F
        · have hWs : W s = U s := by simp [W, hs]
          have hUs : IsOpen (U s) := hU s hs
          show IsOpen (f s '' W s)
          rw [hWs]
          exact (hfo s).2 _ hUs
        · have hWs : W s = univ := by simp [W, hs]
          show IsOpen (f s '' W s)
          rw [hWs]
          exact (hfo s).2 _ isOpen_univ
      have hT : (S₀ ∪ (F : Set S)).Finite := hS₀.union F.finite_toSet
      have hVuniv : ∀ s, s ∉ S₀ ∪ (F : Set S) → V s = univ := by
        intro s hs
        have hs0 : s ∉ S₀ := fun h' => hs (Or.inl h')
        have hsF : s ∉ F := fun h' => hs (Or.inr h')
        show f s '' W s = univ
        have hWs : W s = univ := by simp [W, hsF]
        rw [hWs]
        exact hsurj s hs0
      have hpi : Set.pi univ V = Set.pi (S₀ ∪ (F : Set S)) V := by
        ext x
        simp only [Set.mem_pi, Set.mem_univ, forall_const]
        constructor
        · intro h s _
          exact h s
        · intro h s
          by_cases hs : s ∈ S₀ ∪ (F : Set S)
          · exact h s hs
          · rw [hVuniv s hs]
            exact mem_univ _
      rw [hpi]
      exact isOpen_set_pi hT (fun s _ => hVopen s)
    exact hmap

end Engelking

end I2_3_29

section I2_3_30

open Set Topology

namespace Engelking

universe u

/-- Two-factor core of the argument. Using the neighbourhood form of closedness (1.4.13) for
`f₁` and `f₂` in turn, with regularity of `Y₂` supplying a closed neighbourhood in between. -/
theorem pair_closed_aux {X : Type u} [TopologicalSpace X]
    {Y₁ Y₂ : Type u} [TopologicalSpace Y₁] [TopologicalSpace Y₂]
    {f₁ : X → Y₁} {f₂ : X → Y₂} (hf₁ : IsClosedMapping f₁) (hf₂ : IsClosedMapping f₂)
    (hY₁ : T1Space Y₁) (hY₂ : IsRegularSpace Y₂) :
    IsClosedMapping (fun x => (f₁ x, f₂ x)) := by
  have hc1 : Continuous f₁ := hf₁.1
  have hc2 : Continuous f₂ := hf₂.1
  have hreg : RegularSpace Y₂ := (isRegularSpace_iff.1 hY₂).2
  refine (isClosedMapping_iff_forall_nbhd_preimage_subset (hc1.prodMk hc2)).mpr ?_
  rintro ⟨y₁, y₂⟩ U hU hsub
  -- points outside `U` lying over `y₁`; closed because points are closed (T₁)
  have hC1 : IsClosed (Uᶜ ∩ f₁ ⁻¹' {y₁}) :=
    hU.isClosed_compl.inter (isClosed_singleton.preimage hc1)
  have hfib1 : f₂ ⁻¹' {y₂} ⊆ (Uᶜ ∩ f₁ ⁻¹' {y₁})ᶜ := by
    intro x hx hC
    have h1 : f₁ x = y₁ := hC.2
    have h2 : f₂ x = y₂ := hx
    have hp : x ∈ (fun x => (f₁ x, f₂ x)) ⁻¹' {(y₁, y₂)} := by
      show (f₁ x, f₂ x) = (y₁, y₂)
      rw [h1, h2]
    exact hC.1 (hsub hp)
  obtain ⟨V2, hV2, hpre2⟩ :=
    (isClosedMapping_iff_forall_nbhd_preimage_subset hc2).mp hf₂ y₂ _ hC1.isOpen_compl hfib1
  -- regularity: an open `O ∋ y₂` whose closure lies in `V2`
  obtain ⟨K, hKnhd, hKcl, hKsub⟩ := exists_mem_nhds_isClosed_subset (hV2.1.mem_nhds hV2.2)
  obtain ⟨O, hOo, hyO, hclO⟩ : ∃ O : Set Y₂, IsOpen O ∧ y₂ ∈ O ∧ closure O ⊆ V2 :=
    ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.2 hKnhd,
      (closure_minimal interior_subset hKcl).trans hKsub⟩
  have hC2 : IsClosed (Uᶜ ∩ f₂ ⁻¹' closure O) :=
    hU.isClosed_compl.inter (isClosed_closure.preimage hc2)
  have hfib2 : f₁ ⁻¹' {y₁} ⊆ (Uᶜ ∩ f₂ ⁻¹' closure O)ᶜ := by
    intro x hx hC
    have hcl' : f₂ x ∈ closure O := hC.2
    have hx2 : f₂ x ∈ V2 := hclO hcl'
    exact hpre2 (show x ∈ f₂ ⁻¹' V2 from hx2) ⟨hC.1, hx⟩
  obtain ⟨V1, hV1, hpre1⟩ :=
    (isClosedMapping_iff_forall_nbhd_preimage_subset hc1).mp hf₁ y₁ _ hC2.isOpen_compl hfib2
  refine ⟨V1 ×ˢ O, ⟨hV1.1.prod hOo, Set.mk_mem_prod hV1.2 hyO⟩, ?_⟩
  intro x hx
  obtain ⟨h1, h2⟩ := hx
  by_contra hxU
  exact hpre1 (show x ∈ f₁ ⁻¹' V1 from h1) ⟨hxU, subset_closure h2⟩

/-- A homeomorphism carries closed mappings to closed mappings. -/
theorem isClosedMapping_homeomorph_comp {X Z W : Type u} [TopologicalSpace X]
    [TopologicalSpace Z] [TopologicalSpace W] (h : Z ≃ₜ W) {g : X → Z}
    (hg : IsClosedMapping g) : IsClosedMapping (h ∘ g) :=
  ⟨h.continuous.comp hg.1, fun A hA => by
    rw [Set.image_comp]
    exact h.isClosedMap _ (hg.2 A hA)⟩

/-- Splitting off the first coordinate: `Y 0 × (∏ i, Y (i+1)) ≃ₜ ∏ i, Y i`. -/
def finConsHomeo {m : ℕ} (Y : Fin (m + 1) → Type u) [∀ i, TopologicalSpace (Y i)] :
    Y 0 × (∀ i : Fin m, Y i.succ) ≃ₜ ∀ i, Y i where
  toEquiv := Fin.consEquiv Y
  continuous_toFun := by
    refine continuous_pi fun i => ?_
    induction i using Fin.cases with
    | zero => exact continuous_fst
    | succ j => exact (continuous_apply j).comp continuous_snd
  continuous_invFun :=
    (continuous_apply 0).prodMk (continuous_pi fun j => continuous_apply j.succ)

/-- A product of regular spaces is regular (the empty product included). -/
theorem isRegularSpace_pi_aux {m : ℕ} (Z : Fin m → Type u) [∀ i, TopologicalSpace (Z i)]
    (h : ∀ i, IsRegularSpace (Z i)) : IsRegularSpace (∀ i, Z i) := by
  have : ∀ i, T1Space (Z i) := fun i => (isRegularSpace_iff.1 (h i)).1
  have : ∀ i, RegularSpace (Z i) := fun i => (isRegularSpace_iff.1 (h i)).2
  exact isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩

/-- The diagonal into an empty product is closed: its codomain has one point. -/
theorem closed_diagonal_fin_zero {X : Type u} [TopologicalSpace X] (Y : Fin 0 → Type u)
    [∀ i, TopologicalSpace (Y i)] (g : ∀ i, X → Y i) : IsClosedMapping (diagonalMap g) := by
  have : ∀ i : Fin 0, T1Space (Y i) := fun i => i.elim0
  have hsub : Subsingleton (∀ i : Fin 0, Y i) := ⟨fun a b => funext fun i => i.elim0⟩
  refine ⟨?_, fun A _ => ?_⟩
  · have hconst : diagonalMap g = fun _ => (fun i : Fin 0 => i.elim0) :=
      funext fun x => Subsingleton.elim _ _
    rw [hconst]
    exact continuous_const
  · exact (Set.subsingleton_of_subsingleton (s := diagonalMap g '' A)).isClosed

/-- One step of the induction: the diagonal of `m + 1` maps is the pair `(f 0, tail diagonal)`
followed by the homeomorphism splitting off the first coordinate. -/
theorem diagonal_closed_step {X : Type u} [TopologicalSpace X] {m : ℕ}
    (Y : Fin (m + 1) → Type u) [∀ i, TopologicalSpace (Y i)] (f : ∀ i, X → Y i)
    (hf : ∀ i, IsClosedMapping (f i)) (hT1 : T1Space (Y 0))
    (hreg : ∀ i : Fin (m + 1), i ≠ 0 → IsRegularSpace (Y i))
    (htail : IsClosedMapping (diagonalMap (fun i : Fin m => f i.succ))) :
    IsClosedMapping (diagonalMap f) := by
  have hZ : IsRegularSpace (∀ i : Fin m, Y i.succ) :=
    isRegularSpace_pi_aux (fun i : Fin m => Y i.succ)
      (fun i => hreg i.succ (Fin.succ_ne_zero i))
  have hp := pair_closed_aux (hf 0) htail hT1 hZ
  have heq : diagonalMap f =
      (finConsHomeo Y) ∘ (fun x => (f 0 x, diagonalMap (fun i : Fin m => f i.succ) x)) := by
    funext x
    funext i
    induction i using Fin.cases with
    | zero => rfl
    | succ j => rfl
  rw [heq]
  exact isClosedMapping_homeomorph_comp (finConsHomeo Y) hp

/-- Induction on the number of factors, with the first factor `T₁` and the others regular. -/
theorem diagonal_closed_aux {X : Type u} [TopologicalSpace X] (n : ℕ) :
    ∀ (Y : Fin (n + 1) → Type u) [∀ i, TopologicalSpace (Y i)] (f : ∀ i, X → Y i),
      (∀ i, IsClosedMapping (f i)) → T1Space (Y 0) →
      (∀ i : Fin (n + 1), i ≠ 0 → IsRegularSpace (Y i)) → IsClosedMapping (diagonalMap f) := by
  induction n with
  | zero =>
    intro Y _ f hf hT1 hreg
    exact diagonal_closed_step Y f hf hT1 hreg
      (closed_diagonal_fin_zero (fun i : Fin 0 => Y i.succ) (fun i => f i.succ))
  | succ m ih =>
    intro Y _ f hf hT1 hreg
    have hT1' : T1Space (Y (Fin.succ 0)) :=
      (isRegularSpace_iff.1 (hreg (Fin.succ 0) (Fin.succ_ne_zero 0))).1
    exact diagonal_closed_step Y f hf hT1 hreg
      (ih (fun i => Y i.succ) (fun i => f i.succ) (fun i => hf i.succ) hT1'
        (fun i hi => hreg i.succ (Fin.succ_ne_zero i)))

/-- Engelking 2.3.30. The diagonal of finitely many closed mappings `f_i : X → Y_i`, where `Y_1`
is a `T₁`-space and `Y_2, …, Y_k` are `T₃`-spaces (regular spaces in the book's sense), is a closed
mapping. The index `0` of `Fin k` plays the role of the book's index `1`. -/
theorem isClosedMapping_diagonalMap_of_t1_regular {k : ℕ} (hk : 0 < k) {X : Type u}
    [TopologicalSpace X] (Y : Fin k → Type u) [∀ i, TopologicalSpace (Y i)]
    (f : ∀ i, X → Y i) (hf : ∀ i, IsClosedMapping (f i))
    (hY₁ : T1Space (Y ⟨0, hk⟩)) (hY : ∀ i : Fin k, i ≠ ⟨0, hk⟩ → IsRegularSpace (Y i)) :
    IsClosedMapping (diagonalMap f) := by
  cases k with
  | zero => exact absurd hk (Nat.lt_irrefl 0)
  | succ m =>
    have e : (⟨0, hk⟩ : Fin (m + 1)) = 0 := Fin.ext rfl
    have hY₁' : T1Space (Y 0) := by
      rw [← e]
      exact hY₁
    have hY' : ∀ i : Fin (m + 1), i ≠ 0 → IsRegularSpace (Y i) := fun i hi =>
      hY i (by rw [e]; exact hi)
    exact diagonal_closed_aux m Y f hf hY₁' hY'

/-- Engelking 2.3.30 (the two-factor case used in the proof). For closed mappings
`f₁ : X → Y₁` and `f₂ : X → Y₂`, where `Y₁` is a `T₁`-space and `Y₂` is a `T₃`-space (regular in
the book's sense), the diagonal `x ↦ (f₁ x, f₂ x)` into `Y₁ × Y₂` is a closed mapping. -/
theorem isClosedMapping_pair_of_t1_regular {X : Type u} [TopologicalSpace X]
    {Y₁ Y₂ : Type u} [TopologicalSpace Y₁] [TopologicalSpace Y₂]
    {f₁ : X → Y₁} {f₂ : X → Y₂} (hf₁ : IsClosedMapping f₁) (hf₂ : IsClosedMapping f₂)
    (hY₁ : T1Space Y₁) (hY₂ : IsRegularSpace Y₂) :
    IsClosedMapping (fun x => (f₁ x, f₂ x)) :=
  pair_closed_aux hf₁ hf₂ hY₁ hY₂

end Engelking

end I2_3_30

section I2_3_31_infinite

open Set Topology

namespace Engelking

/-- Engelking 2.3.31.infinite (auxiliary). For `i : ℕ`, the mapping `f_i : ℕ → D` sending `j` to
`1` when `j ≤ i` and to `0` when `j > i`. Here `D = TwoPoint` and `1` is `true`, `0` is `false`.
Indices run over `ℕ` from `0`, not from `1` as in the book. -/
-- LOCAL DEF
def stepMap (i : ℕ) : ℕ → TwoPoint :=
  fun j => if j ≤ i then (true : TwoPoint) else (false : TwoPoint)

/-- Engelking 2.3.31.infinite. Each mapping `f_i : ℕ → D` of the family is closed. -/
theorem isClosedMapping_stepMap (i : ℕ) : IsClosedMapping (stepMap i) :=
  ⟨_root_.continuous_of_discreteTopology, fun _ _ => isClosed_discrete _⟩

/-- Engelking 2.3.31.infinite. The diagonal `f = △_{i} f_i : ℕ → D^{ℵ₀}` takes `j` to the point
whose `i`-th coordinate is `1` exactly when `j ≤ i`. -/
theorem diagonalMap_stepMap_apply_eq_true_iff (j i : ℕ) :
    diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap j i = (true : TwoPoint) ↔ j ≤ i := by
  show (if j ≤ i then (true : TwoPoint) else (false : TwoPoint)) = true ↔ j ≤ i
  by_cases h : j ≤ i <;> simp [h]

/-- Engelking 2.3.31.infinite. For every `k`, the point of `D^{ℵ₀}` with `0` in coordinates
`i < k` and `1` in coordinates `i ≥ k` lies in the image of the diagonal. -/
theorem mem_range_diagonalMap_stepMap (k : ℕ) :
    (fun i : ℕ => if k ≤ i then (true : TwoPoint) else (false : TwoPoint)) ∈
      Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) :=
  -- the witness is the index `k` itself: coordinate `i` of `f k` is `stepMap i k`
  ⟨k, rfl⟩

/-- Engelking 2.3.31.infinite. The point of `D^{ℵ₀}` whose coordinates are all `0` is not in the
image of the diagonal. -/
theorem zero_point_not_mem_range_diagonalMap_stepMap :
    (fun _ : ℕ => (false : TwoPoint)) ∉
      Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) := by
  rintro ⟨j, hj⟩
  have h := congrFun hj j
  simp [diagonalMap, stepMap] at h

/-- Engelking 2.3.31.infinite. The image of the diagonal `f` is not closed in `D^{ℵ₀}`. -/
theorem not_isClosed_range_diagonalMap_stepMap :
    ¬ IsClosed (Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap)) := by
  intro hc
  -- the points `p_k` (with `1` exactly on coordinates `≥ k`) converge to the all-zero point
  set p : ℕ → (ℕ → TwoPoint) := fun k i => if k ≤ i then (true : TwoPoint) else (false : TwoPoint)
    with hp
  have hconv : Filter.Tendsto p Filter.atTop
      (nhds (show ℕ → TwoPoint from fun _ => (false : TwoPoint))) := by
    rw [tendsto_pi_nhds]
    intro i
    -- each coordinate is eventually constant equal to `0`
    refine tendsto_const_nhds.congr' (Filter.eventually_atTop.2 ⟨i + 1, fun k hk => ?_⟩)
    have : ¬ k ≤ i := by omega
    simp only [hp]
    exact (ite_eq_right this).symm
  have hmem : ∀ᶠ k in Filter.atTop,
      p k ∈ Set.range (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) :=
    Filter.Eventually.of_forall fun k => mem_range_diagonalMap_stepMap k
  exact zero_point_not_mem_range_diagonalMap_stepMap (hc.mem_of_tendsto hconv hmem)

/-- Engelking 2.3.31.infinite. The diagonal `f = △_{i} f_i : ℕ → D^{ℵ₀}` of the closed mappings
`f_i` is not a closed mapping, so Proposition 2.3.30 fails for infinite diagonals. -/
theorem not_isClosedMapping_diagonalMap_stepMap :
    ¬ IsClosedMapping (diagonalMap (Y := fun _ : ℕ => TwoPoint) stepMap) := by
  intro h
  apply not_isClosed_range_diagonalMap_stepMap
  have := h.2 Set.univ isClosed_univ
  rwa [Set.image_univ] at this

end Engelking

end I2_3_31_infinite

section I2_4_16

open Set Topology

namespace Engelking

-- LOCAL DEF: the wrapping map `x ↦ (cos 2πx, sin 2πx)` of 2.4.11. It is defined here only because
-- the example needs it and it is not in the glossary. The same name is used in the 2.4.11 file.
/-- Engelking 2.4.16 (local): the map wrapping the real line around the circle. -/
noncomputable def wrapMap' (x : ℝ) : Circle :=
  ⟨![Real.cos (2 * Real.pi * x), Real.sin (2 * Real.pi * x)], by
    simp [unitSphere, Fin.sum_univ_two, Real.cos_sq_add_sin_sq]⟩

-- LOCAL DEF: the quotient mapping `g = f | I : I → S¹` of 2.4.11.
/-- Engelking 2.4.16 (local): the restriction of `wrapMap'` to the unit interval `I`. -/
noncomputable def wrapMapI' : unitInterval → Circle :=
  wrapMap' ∘ Subtype.val

-- LOCAL DEF: the subset `A = (0,1]` of the unit interval `I`.
/-- Engelking 2.4.16 (local): the half-open set `(0,1]`, as a subset of `I`. -/
def unitOpenHalf : Set unitInterval :=
  {x | 0 < (x : ℝ)}

-- LOCAL DEF: the restriction `g | A : A → S¹`.
/-- Engelking 2.4.16 (local): the restriction of `wrapMapI'` to `A = (0,1]`. -/
noncomputable def gRestrict : ↥unitOpenHalf → Circle :=
  fun a => wrapMapI' a.1

-- LOCAL DEF: the mapping `h = id_{S¹} ▽ (g | A) : S¹ ⊕ A → S¹`. The combination is given by
-- `Sum.elim`, since the glossary's `IsCombination` is for covers indexed by a family of sets.
/-- Engelking 2.4.16 (local): the combination of `id` on `S¹` and `g | A` on `A`. -/
noncomputable def combH : Circle ⊕ ↥unitOpenHalf → Circle :=
  Sum.elim (id : Circle → Circle) gRestrict

/-- Engelking 2.4.16 (local): `gRestrict` is continuous. -/
theorem gRestrict_continuous : Continuous gRestrict :=
  continuous_wrapMapI.comp continuous_subtypeVal

/-- Engelking 2.4.16. The set `A = (0,1]` is open in the unit interval `I`. -/
theorem isOpen_unitOpenHalf : IsOpen unitOpenHalf :=
  isOpen_lt continuous_const continuous_subtypeVal

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` is one-to-one. -/
theorem injOn_wrapMapI_unitOpenHalf : InjOn wrapMapI' unitOpenHalf := by
  intro x hx y hy h
  have hx' : 0 < (x : ℝ) := hx
  have hy' : 0 < (y : ℝ) := hy
  have h' : wrapMap (x : ℝ) = wrapMap (y : ℝ) := h
  obtain ⟨n, hn⟩ := (wrapMap_ker_iff _ _).1 h'
  have hx1 : (x : ℝ) ≤ 1 := x.2.2
  have hy1 : (y : ℝ) ≤ 1 := y.2.2
  have hn1 : (n : ℝ) < 1 := by linarith
  have hn2 : (-1 : ℝ) < n := by linarith
  have hn1' : n < 1 := by exact_mod_cast hn1
  have hn2' : -1 < n := by exact_mod_cast hn2
  have hn0 : n = 0 := by omega
  subst hn0
  push_cast at hn
  exact Subtype.ext (by linarith)

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` maps `A` onto the whole circle. -/
theorem image_wrapMapI_unitOpenHalf : wrapMapI' '' unitOpenHalf = univ := by
  apply Set.eq_univ_of_forall
  intro c
  obtain ⟨t, ht, htc⟩ := (wrapMap_bijOn_Ioc_length_one 0).surjOn (mem_univ c)
  have ht' : 0 < t ∧ t ≤ 1 := by simpa using ht
  have hI : t ∈ unitInterval := ⟨ht'.1.le, ht'.2⟩
  exact ⟨⟨t, hI⟩, ht'.1, htc⟩

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` is not a homeomorphism. -/
theorem not_isHomeomorphism_gRestrict : ¬ IsHomeomorphism gRestrict := by
  intro hH
  obtain ⟨e, -⟩ := isHomeomorph_iff_exists_homeomorph.1 (isHomeomorphism_iff.1 hH)
  have : CompactSpace Circle := Function.Surjective.compactSpace continuous_wrapMapI wrapMapI_surj
  have hK : IsCompact (univ : Set ↥unitOpenHalf) := by
    have h1 := (e.isCompact_preimage (s := (univ : Set Circle))).2 isCompact_univ
    rwa [preimage_univ] at h1
  have hT : IsCompact (Ioc (0 : ℝ) 1) := by
    have h1 : IsCompact ((fun a : ↥unitOpenHalf => ((a : unitInterval) : ℝ)) '' univ) :=
      hK.image (f := fun a : ↥unitOpenHalf => ((a : unitInterval) : ℝ))
        (continuous_subtypeVal.comp continuous_subtypeVal)
    have h2 : (fun a : ↥unitOpenHalf => ((a : unitInterval) : ℝ)) '' univ = Ioc 0 1 := by
      ext r
      constructor
      · rintro ⟨a, -, rfl⟩
        exact ⟨a.2, a.1.2.2⟩
      · rintro ⟨h1, h2⟩
        exact ⟨⟨⟨r, h1.le, h2⟩, h1⟩, mem_univ _, rfl⟩
    rwa [h2] at h1
  have h0 : (0 : ℝ) ∈ closure (Ioc (0 : ℝ) 1) := by
    rw [closure_Ioc zero_ne_one]
    exact ⟨le_refl _, zero_le_one⟩
  rw [hT.isClosed.closure_eq] at h0
  exact lt_irrefl _ h0.1

/-- Engelking 2.4.16. The restriction of `g` to `A = (0,1]` is not a quotient mapping. -/
theorem not_isQuotientMapping_gRestrict : ¬ IsQuotientMapping gRestrict := by
  intro hQ
  apply not_isHomeomorphism_gRestrict
  apply isHomeomorphism_iff.2
  refine isHomeomorph_iff_isQuotientMap_injective.2 ⟨(isQuotientMapping_iff.1 hQ).2, ?_⟩
  intro a b h
  exact Subtype.ext (injOn_wrapMapI_unitOpenHalf a.2 b.2 h)

/-- Engelking 2.4.16. The combination `h = id_{S¹} ▽ (g | A)` on `S¹ ⊕ A` is a quotient mapping. -/
theorem isQuotientMapping_combH : IsQuotientMapping combH := by
  have hcont : Continuous combH := Continuous.sumElim continuous_id gRestrict_continuous
  refine isQuotientMapping_of_restriction_isQuotientMapping hcont
    (A := Set.range (Sum.inl : Circle → Circle ⊕ ↥unitOpenHalf)) ?_ ?_
  · ext y
    exact ⟨fun _ => mem_univ _, fun _ => ⟨Sum.inl y, ⟨y, rfl⟩, rfl⟩⟩
  · let e := (IsEmbedding.inl (X := Circle) (Y := ↥unitOpenHalf)).toHomeomorph
    have hfun : (fun a : Set.range (Sum.inl : Circle → Circle ⊕ ↥unitOpenHalf) =>
        combH (a : Circle ⊕ ↥unitOpenHalf)) = ⇑e.symm := by
      funext a
      rcases a with ⟨_, y, rfl⟩
      exact (e.symm_apply_eq.2 rfl).symm
    show IsQuotientMapping (fun a : Set.range (Sum.inl : Circle → Circle ⊕ ↥unitOpenHalf) =>
        combH (a : Circle ⊕ ↥unitOpenHalf))
    rw [hfun]
    exact isQuotientMapping_iff.2 ⟨e.symm.continuous, e.symm.isQuotientMap⟩

/-- Engelking 2.4.16. The combination `h` restricted to the copy of `S¹` in `S¹ ⊕ A` is the identity
of `S¹`. -/
theorem combH_inl (x : Circle) : combH (Sum.inl x) = x := rfl

/-- Engelking 2.4.16. The combination `h` restricted to the copy of `A` in `S¹ ⊕ A` equals `g | A`. -/
theorem combH_inr (a : ↥unitOpenHalf) : combH (Sum.inr a) = gRestrict a := rfl

/-- Engelking 2.4.16. The copy of `A` inside the sum `S¹ ⊕ A` is an open subset. -/
theorem isOpen_range_inr :
    IsOpen (Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) :=
  _root_.isOpen_range_inr

/-- Engelking 2.4.16. The copy of `A` inside the sum `S¹ ⊕ A` is a closed subset. -/
theorem isClosed_range_inr :
    IsClosed (Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) :=
  _root_.isClosed_range_inr

/-- Engelking 2.4.16. The restriction of the quotient mapping `h` to the open-and-closed copy of `A`
in `S¹ ⊕ A` is not a quotient mapping. -/
theorem not_isQuotientMapping_combH_restrict_range_inr :
    ¬ IsQuotientMapping
      (fun p : ↥(Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) => combH p.1) := by
  intro hQ
  let e := (IsEmbedding.inr (X := Circle) (Y := ↥unitOpenHalf)).toHomeomorph
  have hR : IsQuotientMap (fun p : ↥(Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) =>
      combH p.1) := (isQuotientMapping_iff.1 hQ).2
  have hgeq : gRestrict = (fun p : ↥(Set.range (Sum.inr : ↥unitOpenHalf → Circle ⊕ ↥unitOpenHalf)) =>
      combH p.1) ∘ ⇑e := by
    funext a
    rfl
  apply not_isQuotientMapping_gRestrict
  have hq : IsQuotientMap gRestrict := by
    rw [hgeq]
    exact hR.comp e.isQuotientMap
  exact isQuotientMapping_iff.2 ⟨gRestrict_continuous, hq⟩

end Engelking

end I2_4_16

section I2_4_19

open Set Topology
namespace Engelking

universe u v

-- LOCAL DEF
/-- Engelking 2.4.19. The mapping `∏ q_s : ∏ X_s / ∏ E_s → ∏ (X_s / E_s)` induced by the product
of the natural mappings `q_s : X_s → X_s / E_s`: the class of `x` is sent to the family of the
classes of its coordinates. -/
def productQuotientMap {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (E : ∀ s, Setoid (X s)) :
    Quotient (@piSetoid _ _ E) → ∀ s, Quotient (E s) :=
  Quotient.lift (productMap fun s => Quotient.mk (E s))
    (fun _ _ h => funext fun s => Quotient.sound (h s))

/-- Engelking 2.4.19. If every `E_s` is an open equivalence relation on `X_s`, then the induced
mapping from the quotient of the product by the product relation onto the product of the quotients
is a homeomorphism. -/
theorem isHomeomorphism_productQuotientMap {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (E : ∀ s, Setoid (X s))
    (hE : ∀ s, IsOpenEquivalence (E s)) :
    IsHomeomorphism (productQuotientMap E) := by
  -- The product `q` of the natural mappings is continuous, open and surjective (by 2.3.29);
  -- the induced map `Q` on the quotient is then a continuous open bijection.
  set q : (∀ s, X s) → ∀ s, Quotient (E s) := productMap fun s => Quotient.mk (E s) with hqdef
  have hqcont : Continuous q :=
    continuous_productMap fun s => continuous_quotient_mk'
  have hqopen : IsOpenMap q := by
    by_cases hne : ∀ s, Nonempty (X s)
    · have hfo : ∀ s, IsOpenMapping (Quotient.mk (E s)) := fun s => hE s
      have hsurj : ∀ s, s ∉ (∅ : Set S) → (Quotient.mk (E s)) '' univ = univ :=
        fun s _ => Set.image_univ_of_surjective Quotient.mk_surjective
      exact fun A hA => ((isOpenMapping_productMap_iff hne
        (fun s => continuous_quotient_mk')).2 ⟨hfo, ∅, Set.finite_empty, hsurj⟩).2 A hA
    · simp only [not_forall, not_nonempty_iff] at hne
      obtain ⟨s0, hs0⟩ := hne
      intro U _
      have hU : U = ∅ := by
        ext x
        exact ⟨fun _ => (hs0.false (x s0)).elim, fun h => h.elim⟩
      rw [hU, Set.image_empty]
      exact isOpen_empty
  have hcomm : ∀ x : ∀ s, X s,
      productQuotientMap E (Quotient.mk (@piSetoid _ _ E) x) = q x := fun x => rfl
  have hsurjπ : Function.Surjective (Quotient.mk (@piSetoid _ _ E)) := Quotient.mk_surjective
  have hbij : Function.Bijective (productQuotientMap E) := by
    constructor
    · intro a b hab
      obtain ⟨x, rfl⟩ := hsurjπ a
      obtain ⟨y, rfl⟩ := hsurjπ b
      rw [hcomm, hcomm] at hab
      exact Quotient.sound (fun s => Quotient.exact (congrFun hab s))
    · intro y
      refine ⟨Quotient.mk (@piSetoid _ _ E) (fun s => (y s).out), ?_⟩
      rw [hcomm]
      exact funext fun s => Quotient.out_eq (y s)
  have hQc : Continuous (productQuotientMap E) := by
    unfold productQuotientMap
    exact hqcont.quotient_lift _
  have hQo : IsOpenMap (productQuotientMap E) := by
    intro U hU
    have hπU : IsOpen (Quotient.mk (@piSetoid _ _ E) ⁻¹' U) :=
      (isQuotientMap_quotient_mk' (s := @piSetoid _ _ E)).isCoinducing.isOpen_preimage.2 hU
    have key : productQuotientMap E '' U = q '' (Quotient.mk (@piSetoid _ _ E) ⁻¹' U) := by
      ext y
      constructor
      · rintro ⟨u, hu, rfl⟩
        obtain ⟨x, rfl⟩ := hsurjπ u
        exact ⟨x, hu, (hcomm x).symm⟩
      · rintro ⟨x, hx, rfl⟩
        exact ⟨Quotient.mk (@piSetoid _ _ E) x, hx, hcomm x⟩
    rw [key]
    exact hqopen _ hπU
  exact isHomeomorphism_iff_exists_homeomorph.2
    ⟨(Equiv.ofBijective _ hbij).toHomeomorphOfContinuousOpen hQc hQo, rfl⟩

end Engelking

end I2_4_19

section I2_4_2

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.2. A mapping `f` defined on a quotient space `X/E` is continuous if and only if
its composition `f ∘ q` with the natural mapping `q : X → X/E` is continuous. -/
theorem continuous_iff_continuous_comp_quotient_mk {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (E : Setoid X) (f : Quotient E → Y) :
    Continuous f ↔ Continuous (f ∘ Quotient.mk E) :=
  -- The natural mapping is a quotient map, and for quotient maps continuity of `f` is
  -- equivalent to continuity of `f ∘ q`.
  (isQuotientMap_quotient_mk' (s := E)).continuous_iff

end Engelking

end I2_4_2

section I2_4_7

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.7. An injective quotient mapping is a homeomorphism onto its target. -/
theorem isHomeomorphism_of_injective_of_isQuotientMapping {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {f : X → Y} (hf : IsQuotientMapping f)
    (hinj : Function.Injective f) : IsHomeomorphism f := by
  -- A quotient mapping is continuous and a quotient map; an injective quotient map is open,
  -- and a continuous open bijection is a homeomorphism.
  obtain ⟨_, hq⟩ := isQuotientMapping_iff.1 hf
  exact isHomeomorphism_iff.2 (isHomeomorph_iff_isQuotientMap_injective.2 ⟨hq, hinj⟩)

end Engelking

end I2_4_7

section I2_4_8

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.8. A closed mapping of `X` onto `Y` is a quotient mapping. -/
theorem isQuotientMapping_of_isClosedMapping_surjective {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {f : X → Y}
    (hf : IsClosedMapping f) (honto : Function.Surjective f) :
    IsQuotientMapping f :=
  -- A continuous closed surjection is quotient, by Mathlib's criterion for closed maps.
  isQuotientMapping_iff.2
    ⟨(isClosedMapping_iff.1 hf).1, IsClosedMap.isQuotientMap (isClosedMapping_iff.1 hf).2
      (isClosedMapping_iff.1 hf).1 honto⟩

/-- Engelking 2.4.8. An open mapping of `X` onto `Y` is a quotient mapping. -/
theorem isQuotientMapping_of_isOpenMapping_surjective {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {f : X → Y}
    (hf : IsOpenMapping f) (honto : Function.Surjective f) :
    IsQuotientMapping f :=
  -- A continuous open surjection is quotient, by Mathlib's criterion for open maps.
  isQuotientMapping_iff.2
    ⟨(isOpenMapping_iff.1 hf).1, IsOpenMap.isQuotientMap (isOpenMapping_iff.1 hf).2
      (isOpenMapping_iff.1 hf).1 honto⟩

end Engelking

end I2_4_8

section I2_4_D_adjunction_closedness

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.D.adjunction-closedness. In an adjunction space built from a closed set `M` of `X`
and a continuous map `f : M → Y`, the natural quotient mapping `q : X ⊕ Y → X ∪_f Y` is a closed
mapping if and only if `f` is a closed mapping. -/
theorem isClosedMapping_quotientMk_adjunction_iff {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] (M : Set X) (hM : IsClosed M) (f : M → Y)
    (hf : Continuous f) :
    IsClosedMapping (Quotient.mk (Setoid.ker (adjunctionMap M f))) ↔ IsClosedMapping f := by
  -- Facts about the map `φ = adjunctionMap M f` whose kernel defines the adjunction space.
  have hinlM : ∀ (x : X) (h : x ∈ M), adjunctionMap M f (Sum.inl x) = Sum.inr (f ⟨x, h⟩) := by
    intro x h
    simp [adjunctionMap, h]
  have hinlN : ∀ (x : X), x ∉ M → adjunctionMap M f (Sum.inl x) = Sum.inl x := by
    intro x h
    simp [adjunctionMap, h]
  have hinr : ∀ y : Y, adjunctionMap M f (Sum.inr y) = Sum.inr y := fun y => rfl
  -- Two points have the same image in the quotient iff they have the same image under `φ`.
  have key : ∀ p q : X ⊕ Y,
      Quotient.mk (Setoid.ker (adjunctionMap M f)) p =
        Quotient.mk (Setoid.ker (adjunctionMap M f)) q ↔
      adjunctionMap M f p = adjunctionMap M f q :=
    fun p q => ⟨fun h => Quotient.exact h, fun h => Quotient.sound h⟩
  have hk : Continuous (adjunctionK M f) := continuous_quotient_mk'.comp continuous_inr
  have hmk : Continuous (Quotient.mk (Setoid.ker (adjunctionMap M f))) := continuous_quotient_mk'
  constructor
  · -- The quotient is closed, so the closed set `F ⊆ M` is sent by `f` to a closed set.
    intro hq
    obtain ⟨-, hqcl⟩ := hq
    refine ⟨hf, fun F hF => ?_⟩
    have hS : IsClosed (Subtype.val '' F : Set X) := hM.isClosedEmbedding_subtypeVal.isClosedMap F hF
    have hA : IsClosed (Sum.inl '' (Subtype.val '' F) : Set (X ⊕ Y)) :=
      IsClosedEmbedding.inl.isClosedMap _ hS
    have hC : IsClosed (adjunctionK M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' (Sum.inl '' (Subtype.val '' F)))) :=
      IsClosed.preimage hk (hqcl _ hA)
    have heq : adjunctionK M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' (Sum.inl '' (Subtype.val '' F))) =
        f '' F := by
      ext y
      simp only [Set.mem_preimage, Set.mem_image, adjunctionK]
      constructor
      · rintro ⟨a, ⟨b, ⟨m, hm, rfl⟩, rfl⟩, hab⟩
        have hφ := (key _ _).1 hab
        rw [hinlM _ m.2, hinr] at hφ
        exact ⟨m, hm, Sum.inr_injective hφ⟩
      · rintro ⟨m, hm, rfl⟩
        refine ⟨Sum.inl (m : X), ⟨(m : X), ⟨m, hm, rfl⟩, rfl⟩, ?_⟩
        rw [key, hinlM _ m.2, hinr]
    rw [heq] at hC
    exact hC
  · -- If `f` is closed, the adjunction space is closed under the criterion for closed sets.
    intro hfc
    obtain ⟨hfcont, hfcl⟩ := hfc
    refine ⟨hmk, fun A hA => ?_⟩
    obtain ⟨B, hBdef⟩ : ∃ B : Set Y, B = (Sum.inr ⁻¹' A : Set Y) ∪
        f '' (Subtype.val ⁻¹' (Sum.inl ⁻¹' A : Set X) : Set M) := ⟨_, rfl⟩
    have hBmem : ∀ y : Y, y ∈ B ↔ Sum.inr y ∈ A ∨ ∃ m : M, Sum.inl (m : X) ∈ A ∧ f m = y := by
      intro y
      subst hBdef
      exact Iff.rfl
    have hA₁ : IsClosed (Sum.inl ⁻¹' A : Set X) := hA.preimage continuous_inl
    have hA₂ : IsClosed (Sum.inr ⁻¹' A : Set Y) := hA.preimage continuous_inr
    have hBc : IsClosed B := by
      rw [hBdef]
      exact hA₂.union (hfcl _ (hA₁.preimage continuous_subtypeVal))
    -- The `k`-preimage of the image of `A` is `B`.
    have hkset : adjunctionK M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' A) = B := by
      ext y
      simp only [Set.mem_preimage, Set.mem_image, adjunctionK]
      rw [hBmem]
      constructor
      · rintro ⟨a, ha, hay⟩
        have hφ := (key _ _).1 hay
        simp only [hinr] at hφ
        rcases a with x | y'
        · by_cases h : x ∈ M
          · rw [hinlM x h] at hφ
            exact Or.inr ⟨⟨x, h⟩, ha, Sum.inr_injective hφ⟩
          · rw [hinlN x h] at hφ
            exact absurd hφ Sum.inl_ne_inr
        · left
          rw [← Sum.inr_injective hφ]
          exact ha
      · rintro (hy | ⟨m, hm, rfl⟩)
        · exact ⟨Sum.inr y, hy, rfl⟩
        · refine ⟨Sum.inl (m : X), hm, ?_⟩
          rw [key, hinlM _ m.2, hinr]
    -- The `j`-preimage of the image of `A` is `A₁ ∪ f⁻¹(B)` (viewed in `X`).
    have hjset : adjunctionJ M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' A) =
        (Sum.inl ⁻¹' A : Set X) ∪ Subtype.val '' (f ⁻¹' B) := by
      ext x
      simp only [Set.mem_preimage, Set.mem_image, Set.mem_union, adjunctionJ]
      constructor
      · rintro ⟨a, ha, hax⟩
        have hφ := (key _ _).1 hax
        rcases a with x' | y'
        · by_cases hx : x ∈ M
          · rw [hinlM x hx] at hφ
            by_cases hx' : x' ∈ M
            · rw [hinlM x' hx'] at hφ
              have hfe := Sum.inr_injective hφ
              exact Or.inr ⟨⟨x, hx⟩, (hBmem _).2 (Or.inr ⟨⟨x', hx'⟩, ha, hfe⟩), rfl⟩
            · rw [hinlN x' hx'] at hφ
              exact absurd hφ Sum.inl_ne_inr
          · rw [hinlN x hx] at hφ
            by_cases hx' : x' ∈ M
            · rw [hinlM x' hx'] at hφ
              exact absurd hφ Sum.inr_ne_inl
            · rw [hinlN x' hx'] at hφ
              left
              rw [← Sum.inl_injective hφ]
              exact ha
        · simp only [hinr] at hφ
          by_cases hx : x ∈ M
          · rw [hinlM x hx] at hφ
            have e := Sum.inr_injective hφ
            refine Or.inr ⟨⟨x, hx⟩, (hBmem _).2 (Or.inl ?_), rfl⟩
            rw [← e]
            exact ha
          · rw [hinlN x hx] at hφ
            exact absurd hφ Sum.inr_ne_inl
      · rintro (hx | ⟨m, hm, rfl⟩)
        · exact ⟨Sum.inl x, hx, rfl⟩
        · rcases (hBmem (f m)).1 hm with hy | ⟨m', hm', hfe⟩
          · exact ⟨Sum.inr (f m), hy, by rw [key, hinlM _ m.2, hinr]⟩
          · refine ⟨Sum.inl (m' : X), hm', ?_⟩
            rw [key, hinlM _ m'.2, hinlM _ m.2]
            exact congrArg Sum.inr hfe
    have hJc : IsClosed (adjunctionJ M f ⁻¹'
        (Quotient.mk (Setoid.ker (adjunctionMap M f)) '' A)) := by
      rw [hjset]
      exact hA₁.union (hM.isClosedEmbedding_subtypeVal.isClosedMap _
        (IsClosed.preimage hfcont hBc))
    rw [isClosed_adjunction_iff]
    refine ⟨hJc, ?_⟩
    rw [hkset]
    exact hBc

end Engelking

end I2_4_D_adjunction_closedness

section I2_4_D_closed_classes_T1

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.D.closed-classes-T1. In a `T₁`-space, the equivalence classes of an
equivalence relation satisfying condition (ii) of 2.4.9 (the union of the classes meeting a
closed set is closed) are closed. -/
theorem isClosed_equivalenceClass_of_union_closed {X : Type u} [TopologicalSpace X] [T1Space X]
    (E : Setoid X)
    (hE : ∀ A : Set X, IsClosed A → IsClosed {x : X | ∃ a ∈ A, E a x})
    (x : X) :
    IsClosed {y : X | E x y} := by
  -- The class of `x` is the union of the classes meeting the closed set `{x}`,
  -- and `{x}` is closed because `X` is `T₁`.
  have h := hE {x} (isClosed_singleton)
  convert h using 1
  ext y
  simp

/-- Engelking 2.4.D.closed-classes-T1. In a `T₁`-space, the equivalence classes of a closed
equivalence relation (in the sense of 2.4.D.closed-open-equivalence-relation) are closed. -/
theorem isClosed_equivalenceClass_of_isClosedEquivalence {X : Type u} [TopologicalSpace X]
    [T1Space X] (E : Setoid X) (hE : Engelking.IsClosedEquivalence E) (x : X) :
    IsClosed {y : X | E x y} :=
  -- A closed relation satisfies condition (ii), so the previous result applies.
  isClosed_equivalenceClass_of_union_closed E (isClosedEquivalence_iff_union.1 hE) x

end Engelking

end I2_4_D_closed_classes_T1

section I2_4_D_fbar_factorization

open Set Topology

namespace Engelking

universe u v

set_option linter.unusedVariables false in
/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the map
`f` is the composition of the natural mapping `X → X/E(f)` with the induced map `f̄ : X/E(f) → Y`. -/
theorem fbar_comp_quotientMk_eq_self {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    f = Setoid.kerLift f ∘ Quotient.mk (Setoid.ker f) := by
  funext x
  exact (Setoid.kerLift_mk f x).symm

set_option linter.unusedVariables false in
/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the
induced map `f̄` sends the fibre `f⁻¹(y)` to `y`. -/
theorem fbar_apply_fibre {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f)
    (y : Y) (x : X) (hx : f x = y) :
    Setoid.kerLift f (Quotient.mk (Setoid.ker f) x) = y := by
  rw [Setoid.kerLift_mk, hx]

set_option linter.unusedVariables false in
/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the
induced map `f̄` from the fibre quotient `X/E(f)` onto `Y` is surjective. -/
theorem fbar_surjective {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    Function.Surjective (Setoid.kerLift f) := by
  intro y
  obtain ⟨x, hx⟩ := hsurj y
  exact ⟨Quotient.mk (Setoid.ker f) x, by rw [Setoid.kerLift_mk, hx]⟩

/-- Engelking 2.4.D.fbar-factorization. For a continuous surjection `f` of `X` onto `Y`, the
induced map `f̄` from the fibre quotient `X/E(f)` (with its quotient topology) to `Y` is
continuous. -/
theorem fbar_continuous {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    Continuous (Setoid.kerLift f) := by
  have hcomp : Setoid.kerLift f ∘ Quotient.mk (Setoid.ker f) = f :=
    (fbar_comp_quotientMk_eq_self f hf hsurj).symm
  have hc : Continuous (Setoid.kerLift f ∘ Quotient.mk (Setoid.ker f)) := by
    rw [hcomp]
    exact hf
  exact (isQuotientMap_quotient_mk' (s := Setoid.ker f)).continuous_iff.2 hc

end Engelking

end I2_4_D_fbar_factorization

section I2_4_D_formulas_1_2

open Set Topology

namespace Engelking

universe u v

/-! Helper facts about the adjunction maps `j = adjunctionJ` and `k = adjunctionK`. Two points of
`X ⊔ Y` are identified exactly when they have the same image under `adjunctionMap`. -/

section AdjunctionHelpers

variable {X : Type u} {Y : Type v} [TopologicalSpace Y] {M : Set X} {f : M → Y}

/-- `j x = k y` exactly when `x ∈ M` and `f x = y`. -/
private theorem adjJ_eq_adjK_iff {x : X} {y : Y} :
    adjunctionJ M f x = adjunctionK M f y ↔ ∃ h : x ∈ M, f ⟨x, h⟩ = y := by
  unfold adjunctionJ adjunctionK
  rw [Quotient.eq]
  show adjunctionMap M f (Sum.inl x) = adjunctionMap M f (Sum.inr y) ↔ _
  by_cases hx : x ∈ M <;> simp [adjunctionMap, hx]

/-- `k y = k z` exactly when `y = z`. -/
private theorem adjK_eq_adjK_iff {y z : Y} :
    adjunctionK M f y = adjunctionK M f z ↔ y = z := by
  unfold adjunctionK
  rw [Quotient.eq]
  show adjunctionMap M f (Sum.inr y) = adjunctionMap M f (Sum.inr z) ↔ _
  simp [adjunctionMap]

/-- `j x = j a` exactly when `x = a`, or both lie in `M` and have the same image under `f`. -/
private theorem adjJ_eq_adjJ_iff {x a : X} :
    adjunctionJ M f x = adjunctionJ M f a ↔
      x = a ∨ ∃ hx : x ∈ M, ∃ ha : a ∈ M, f ⟨x, hx⟩ = f ⟨a, ha⟩ := by
  unfold adjunctionJ
  rw [Quotient.eq]
  show adjunctionMap M f (Sum.inl x) = adjunctionMap M f (Sum.inl a) ↔ _
  by_cases hx : x ∈ M <;> by_cases ha : a ∈ M
  · simp only [adjunctionMap, dite_eq_left_of_eq_true (eq_true hx), dite_eq_left_of_eq_true (eq_true ha), Sum.inr.injEq]
    constructor
    · intro h
      exact Or.inr ⟨hx, ha, h⟩
    · rintro (rfl | ⟨_, _, h⟩)
      · rfl
      · exact h
  · simp only [adjunctionMap, dite_eq_left_of_eq_true (eq_true hx), dite_eq_right_of_eq_false (eq_false ha)]
    constructor
    · intro h
      cases h
    · rintro (rfl | ⟨_, ha', _⟩)
      · exact absurd hx ha
      · exact absurd ha' ha
  · simp only [adjunctionMap, dite_eq_right_of_eq_false (eq_false hx), dite_eq_left_of_eq_true (eq_true ha)]
    constructor
    · intro h
      cases h
    · rintro (rfl | ⟨hx', _, _⟩)
      · exact absurd ha hx
      · exact absurd hx' hx
  · simp only [adjunctionMap, dite_eq_right_of_eq_false (eq_false hx), dite_eq_right_of_eq_false (eq_false ha), Sum.inl.injEq]
    constructor
    · intro h
      exact Or.inl h
    · rintro (h | ⟨hx', _, _⟩)
      · exact h
      · exact absurd hx' hx

end AdjunctionHelpers

/-- Engelking 2.4.D.formulas-1-2. For `B ⊆ Y`, the preimage under the map `j` into the adjunction
space of the image `k(B)` is the set of points of `M` whose image under `f` lies in `B`, viewed as a
subset of `X`. -/
theorem adjunctionJ_preimage_adjunctionK_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (B : Set Y) :
    adjunctionJ M f ⁻¹' (adjunctionK M f '' B) = Subtype.val '' (f ⁻¹' B) := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext x
  simp only [Set.mem_preimage, Set.mem_image]
  constructor
  · rintro ⟨y, hy, hxy⟩
    obtain ⟨h, hfy⟩ := adjJ_eq_adjK_iff.1 hxy.symm
    exact ⟨⟨x, h⟩, by rw [hfy]; exact hy, rfl⟩
  · rintro ⟨⟨a, h⟩, ha, rfl⟩
    exact ⟨f ⟨a, h⟩, ha, adjJ_eq_adjK_iff.2 ⟨h, rfl⟩ |>.symm⟩

/-- Engelking 2.4.D.formulas-1-2. For `B ⊆ Y`, the preimage under `k` of the image `k(B)` is `B`
itself. -/
theorem adjunctionK_preimage_adjunctionK_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (B : Set Y) :
    adjunctionK M f ⁻¹' (adjunctionK M f '' B) = B := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext z
  simp only [Set.mem_preimage, Set.mem_image]
  constructor
  · rintro ⟨y, hy, hzy⟩
    obtain rfl := adjK_eq_adjK_iff.1 hzy
    exact hy
  · intro hz
    exact ⟨z, hz, rfl⟩

/-- Engelking 2.4.D.formulas-1-2. For `A ⊆ X`, the preimage under `j` of the image `j(A)` is `A`
together with the points of `M` that `f` sends into `f(A ∩ M)`. -/
theorem adjunctionJ_preimage_adjunctionJ_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (A : Set X) :
    adjunctionJ M f ⁻¹' (adjunctionJ M f '' A) =
      A ∪ Subtype.val '' (f ⁻¹' (f '' (Subtype.val ⁻¹' A))) := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext x
  simp only [Set.mem_preimage, Set.mem_image, Set.mem_union]
  constructor
  · rintro ⟨a, ha, hax⟩
    rcases adjJ_eq_adjJ_iff.1 hax.symm with h | ⟨hx, ha', hfa⟩
    · subst h
      exact Or.inl ha
    · right
      exact ⟨⟨x, hx⟩, ⟨⟨a, ha'⟩, ha, hfa.symm⟩, rfl⟩
  · rintro (hx | ⟨⟨a, ha⟩, ⟨⟨b, hb⟩, hbA, hfb⟩, rfl⟩)
    · exact ⟨x, hx, rfl⟩
    · exact ⟨b, hbA, adjJ_eq_adjJ_iff.2 (Or.inr ⟨hb, ha, hfb⟩)⟩

/-- Engelking 2.4.D.formulas-1-2. For `A ⊆ X`, the preimage under `k` of the image `j(A)` is the
image `f(A ∩ M)` of the part of `A` lying in `M`. -/
theorem adjunctionK_preimage_adjunctionJ_image {X : Type u} [TopologicalSpace X]
    {Y : Type v} [TopologicalSpace Y] {M : Set X} (hM : IsClosed M) (f : M → Y) (hf : Continuous f)
    (A : Set X) :
    adjunctionK M f ⁻¹' (adjunctionJ M f '' A) = f '' (Subtype.val ⁻¹' A) := by
  -- closedness of `M` and continuity of `f` are not needed for these formulas
  have _ := hM
  have _ := hf
  ext y
  simp only [Set.mem_preimage, Set.mem_image]
  constructor
  · rintro ⟨a, ha, hay⟩
    obtain ⟨h, hfy⟩ := adjJ_eq_adjK_iff.1 hay
    exact ⟨⟨a, h⟩, ha, hfy⟩
  · rintro ⟨⟨a, h⟩, ha, rfl⟩
    exact ⟨a, ha, adjJ_eq_adjK_iff.2 ⟨h, rfl⟩⟩

end Engelking

end I2_4_D_formulas_1_2

section I2_4_D_j_k_notation

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.4.D.j-k-notation. In the adjunction space, the map `j` from `X` (the composition of
the inclusion of `X` into the sum with the natural quotient mapping) is continuous. -/
theorem continuous_adjunctionJ {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) :
    Continuous (adjunctionJ M f) :=
  continuous_quotient_mk'.comp continuous_inl

/-- Engelking 2.4.D.j-k-notation. In the adjunction space, the map `k` from `Y` (the composition of
the inclusion of `Y` into the sum with the natural quotient mapping) is continuous. -/
theorem continuous_adjunctionK {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) :
    Continuous (adjunctionK M f) :=
  continuous_quotient_mk'.comp continuous_inr

/-- Engelking 2.4.D.j-k-notation. A set in the adjunction space is open exactly when its preimages
under the maps `j` and `k` are open in `X` and `Y` respectively. -/
theorem isOpen_iff_preimage_adjunctionJ_K {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) (C : Set (adjunctionSpace M f)) :
    IsOpen C ↔ IsOpen (adjunctionJ M f ⁻¹' C) ∧ IsOpen (adjunctionK M f ⁻¹' C) :=
  isOpen_adjunction_iff

/-- Engelking 2.4.D.j-k-notation. A set in the adjunction space is closed exactly when its preimages
under the maps `j` and `k` are closed in `X` and `Y` respectively. -/
theorem isClosed_iff_preimage_adjunctionJ_K {X : Type u} [TopologicalSpace X] {Y : Type v}
    [TopologicalSpace Y] (M : Set X) (f : M → Y) (C : Set (adjunctionSpace M f)) :
    IsClosed C ↔ IsClosed (adjunctionJ M f ⁻¹' C) ∧ IsClosed (adjunctionK M f ⁻¹' C) :=
  isClosed_adjunction_iff

end Engelking

end I2_4_D_j_k_notation

section I2_4_D_product_relation_equals_E_of_product

open Set Topology
namespace Engelking

universe u v

/-- Engelking 2.4.D.product-relation-equals-E-of-product. For a family `E_s` of equivalence
relations on spaces `X_s`, the Cartesian product relation `∏ E_s` on `∏ X_s` (Mathlib's
`piSetoid`) coincides with the equivalence relation `E(∏ q_s)` of the product of the natural
mappings `q_s : X_s → X_s/E_s`. -/
theorem piSetoid_eq_ker_piNatural {S : Type v} {X : S → Type u} (E : ∀ s, Setoid (X s)) :
    @piSetoid S X E =
      Setoid.ker (fun x : (∀ s, X s) => fun s => (Quotient.mk (E s) (x s) : Quotient (E s))) := by
  -- Two points are related by the product relation iff they are coordinatewise related, and
  -- coordinatewise relatedness is exactly equality of the coordinate class images.
  ext x y
  exact ⟨fun h => funext fun s => Quotient.sound (h s),
    fun h s => Quotient.exact (congrFun h s)⟩

end Engelking

end I2_4_D_product_relation_equals_E_of_product

section I2_4_D_quotient_T1

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.4.D.quotient-T1. The quotient space of a topological space by an equivalence
relation is a `T₁`-space exactly when every equivalence class is a closed subset of the original
space. -/
theorem t1Space_quotient_iff_isClosed_classes {X : Type u} [TopologicalSpace X] (E : Setoid X) :
    T1Space (Quotient E) ↔ ∀ x : X, IsClosed {y : X | E x y} := by
  -- The class of `x` is the preimage of the point `[x]` under the quotient map `q`.
  have hpre : ∀ x : X, (Quotient.mk E) ⁻¹' {Quotient.mk E x} = {y : X | E x y} := by
    intro x
    ext y
    simp only [mem_preimage, mem_singleton_iff, Quotient.eq]
    exact ⟨fun h => Setoid.symm h, fun h => Setoid.symm h⟩
  constructor
  · -- `T₁` makes each point closed; pull back along the continuous map `q`.
    intro h x
    rw [← hpre x]
    exact (isClosed_singleton (x := Quotient.mk E x)).preimage continuous_quotient_mk'
  · -- Points are closed in the quotient iff their preimages (classes) are closed.
    intro h
    refine ⟨fun q => ?_⟩
    obtain ⟨x, rfl⟩ := Quotient.exists_rep q
    have hc : IsClosed ((Quotient.mk E) ⁻¹' {Quotient.mk E x}) := by
      rw [hpre x]
      exact h x
    exact isQuotientMap_quotient_mk'.isClosed_preimage.1 hc

end Engelking

end I2_4_D_quotient_T1

section I2_4_D_quotient_invariants

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF: the class of quotient mappings, as a `MapClass`, so that invariance can be stated
-- with `IsInvariantOf`.
/-- Engelking 2.4.D.quotient-invariants. The class of quotient mappings, viewed as a class of maps
between spaces in the universe `u`. -/
def quotientMappingClass : MapClass.{u} := fun _ _ _ _ f => IsQuotientMapping f

-- LOCAL DEF: the class of closed mappings, as a `MapClass`.
/-- Engelking 2.4.D.quotient-invariants. The class of closed mappings, viewed as a class of maps
between spaces in the universe `u`. -/
def closedMappingClass : MapClass.{u} := fun _ _ _ _ f => IsClosedMapping f

-- LOCAL DEF: the class of open mappings, as a `MapClass`.
/-- Engelking 2.4.D.quotient-invariants. The class of open mappings, viewed as a class of maps
between spaces in the universe `u`. -/
def openMappingClass : MapClass.{u} := fun _ _ _ _ f => IsOpenMapping f

/-- Engelking 2.4.D.quotient-invariants. A continuous closed mapping of a space onto another
space is a quotient mapping. -/
theorem isQuotientMapping_of_isClosedMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedMapping f) (hs : Function.Surjective f) :
    IsQuotientMapping f := by
  -- A continuous closed surjection is a quotient map (Mathlib), and that is the book's notion.
  exact isQuotientMapping_iff.2 ⟨hf.1, IsClosedMap.isQuotientMap hf.2 hf.1 hs⟩

/-- Engelking 2.4.D.quotient-invariants. A continuous open mapping of a space onto another space
is a quotient mapping. -/
theorem isQuotientMapping_of_isOpenMapping {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f) (hs : Function.Surjective f) :
    IsQuotientMapping f := by
  -- Same argument for an open surjection.
  exact isQuotientMapping_iff.2 ⟨hf.1, IsOpenMap.isQuotientMap hf.2 hf.1 hs⟩

/-- Engelking 2.4.D.quotient-invariants. A property of spaces that is invariant under quotient
mappings is invariant under closed mappings onto spaces. -/
theorem isInvariantOf_closedMapping_of_isInvariantOf_quotientMapping {P : SpaceProperty.{u}}
    (hP : IsInvariantOf P quotientMappingClass) : IsInvariantOf P closedMappingClass := by
  intro X Y _ _ f hf hc hs hPX
  -- A closed mapping onto is quotient, so `P` is preserved by it.
  exact hP X Y f (isQuotientMapping_of_isClosedMapping hf hs) hc hs hPX

/-- Engelking 2.4.D.quotient-invariants. A property of spaces that is invariant under quotient
mappings is invariant under open mappings onto spaces. -/
theorem isInvariantOf_openMapping_of_isInvariantOf_quotientMapping {P : SpaceProperty.{u}}
    (hP : IsInvariantOf P quotientMappingClass) : IsInvariantOf P openMappingClass := by
  intro X Y _ _ f hf hc hs hPX
  -- An open mapping onto is quotient, so `P` is preserved by it.
  exact hP X Y f (isQuotientMapping_of_isOpenMapping hf hs) hc hs hPX

/-- Engelking 2.4.D.quotient-invariants. For a topological property, being invariant under
quotient mappings is equivalent to being preserved when one forms a quotient space by an
arbitrary equivalence relation. -/
theorem isInvariantOf_quotientMapping_iff_quotientSpace {P : SpaceProperty.{u}}
    (hP : IsTopologicalProperty P) :
    IsInvariantOf P quotientMappingClass ↔
      ∀ (X : Type u) [TopologicalSpace X] (E : Setoid X), P X → P (Quotient E) := by
  constructor
  · -- Forward: the natural mapping `X → X/E` is a quotient mapping, so `P` passes to `X/E`.
    intro hQ X _ E hPX
    have hq : IsQuotientMapping (Quotient.mk E) :=
      isQuotientMapping_iff.2 ⟨continuous_quotient_mk' (s := E), isQuotientMap_quotient_mk' (s := E)⟩
    exact hQ X (Quotient E) (Quotient.mk E) hq hq.1 Quotient.mk_surjective hPX
  · -- Backward: a quotient mapping is `f' ∘ q` with `f'` a homeomorphism `X/E → Y`, so `P` moves
    -- from `X/E` to `Y` by topological invariance.
    intro hQ X Y _ _ f hf _ _ hPX
    obtain ⟨_, E, f', hf', _⟩ := hf
    have hPQ : P (Quotient E) := hQ X E hPX
    exact hP (Quotient E) Y f' hf' hf'.1 hf'.2.1.2 hPQ

/-- Engelking 2.4.D.quotient-invariants. For a fixed cardinal `m`, the property of having density
at most `m` is invariant under quotient mappings. -/
theorem isInvariantOf_quotientMapping_density (m : Cardinal.{u}) :
    IsInvariantOf (fun (X : Type u) [TopologicalSpace X] => density X ≤ m) quotientMappingClass := by
  intro X Y _ _ f _ hc hs hPX
  -- A continuous surjection does not increase density (Theorem 1.4.10).
  exact (density_le_density_of_continuous_surjection f hc hs).trans hPX

end Engelking

end I2_4_D_quotient_invariants

section I2_4_D_restriction_equivalence_E_q

open Set Topology
namespace Engelking

universe u

/-- Engelking 2.4.D.restriction-equivalence-E-q. For a subset `A` of a set `X` with equivalence
relation `E`, the restriction `E|A` (the relation `(A × A) ∩ E` on `A`) is an equivalence relation
on `A`; the statement is that it is `Setoid.comap` of `E` along the inclusion of `A`. -/
theorem restriction_comap_val_rel_iff {X : Type u} (E : Setoid X) (A : Set X) (a b : A) :
    Setoid.comap (Subtype.val : A → X) E a b ↔ E (a : X) (b : X) :=
  -- Unfolding the comap relation gives exactly the relation `E` evaluated at the underlying points.
  Iff.rfl

/-- Engelking 2.4.D.restriction-equivalence-E-q. The restriction `E|A` of the equivalence relation
`E` to a subset `A` coincides with the equivalence relation `E(q|A)` determined by the natural
mapping `q : X → X/E` restricted to `A`. -/
theorem restriction_comap_val_eq_ker_natural {X : Type u} (E : Setoid X) (A : Set X) :
    Setoid.comap (Subtype.val : A → X) E =
      Setoid.ker (fun a : A => (Quotient.mk E (a : X) : Quotient E)) := by
  -- Two points of `A` are `E`-related exactly when they have the same class in `X/E`.
  ext a b
  show E (a : X) (b : X) ↔ (Quotient.mk E (a : X) : Quotient E) = Quotient.mk E (b : X)
  exact Quotient.eq.symm

end Engelking

end I2_4_D_restriction_equivalence_E_q

section I2_5_9

open Set Topology

namespace Engelking

universe u v w t

/-- Engelking 2.5.9. If every map `f σ'` of a mapping of inverse systems is one-to-one, then the limit
mapping it induces is one-to-one. -/
theorem injective_limitMap_of_forall_injective_f
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : InverseSystem.Mapping S T)
    (hinj : ∀ σ' : Idx', Function.Injective (F.f σ')) :
    Function.Injective F.limitMap := by
  intro x z hxz
  -- Equal limit points have equal images in every `T`-coordinate, so by injectivity of `f σ'`
  -- they agree on every `φ σ'`.
  have hcoord : ∀ σ' : Idx', F.f σ' (x.1 (F.phi σ')) = F.f σ' (z.1 (F.phi σ')) :=
    fun σ' => congrArg (fun w : T.Limit => w.1 σ') hxz
  have hφ : ∀ σ' : Idx', x.1 (F.phi σ') = z.1 (F.phi σ') := fun σ' => hinj σ' (hcoord σ')
  -- Cofinality of `φ` then pushes the agreement down to every coordinate.
  apply Subtype.ext
  funext σ
  obtain ⟨σ', hσ⟩ := F.phi_cofinal σ
  calc x.1 σ = S.bond (F.phi σ') σ (x.1 (F.phi σ')) := (x.2 (F.phi σ') σ hσ).symm
    _ = S.bond (F.phi σ') σ (z.1 (F.phi σ')) := by rw [hφ σ']
    _ = z.1 σ := z.2 (F.phi σ') σ hσ

/-- Engelking 2.5.9. If every map `f σ'` of a mapping of inverse systems is one-to-one and onto, then the
limit mapping it induces is onto.

Reading note: the surjectivity clause is cumulative. It assumes injectivity as well, as the book's proof
does. The book's wording "moreover, all mappings are onto" is taken as a further hypothesis on top of
"one-to-one". Surjectivity alone is not enough: the maps `ℕ → {*}` with the shift system `X_n = ℕ`,
`π^{n+1}_n(k) = k + 1`, have empty limit. -/
theorem surjective_limitMap_of_forall_bijective_f
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : InverseSystem.Mapping S T)
    (hinj : ∀ σ' : Idx', Function.Injective (F.f σ'))
    (hsurj : ∀ σ' : Idx', Function.Surjective (F.f σ')) :
    Function.Surjective F.limitMap := by
  intro y
  -- Since `f σ'` is a bijection, each coordinate `y σ'` has a unique preimage `g σ'`.
  choose g hg using fun σ' => hsurj σ' (y.1 σ')
  -- Choose for each `σ` an index `c σ` with `σ ≤ φ (c σ)`.
  choose c hc using F.phi_cofinal
  -- Key claim: for `a ≤ w` with `σ ≤ φ a`, the transported point `bond (φ a) σ (g a)` is
  -- independent of the choice of index. It is the same as `bond (φ w) σ (g w)`.
  have aux : ∀ (σ : Idx) (w a : Idx'), a ≤ w → σ ≤ F.phi a →
      S.bond (F.phi a) σ (g a) = S.bond (F.phi w) σ (g w) := by
    intro σ w a haw ha
    -- `g a` is the transport of `g w`, by injectivity of `f a`.
    have hga : S.bond (F.phi w) (F.phi a) (g w) = g a := by
      apply hinj a
      calc F.f a (S.bond (F.phi w) (F.phi a) (g w))
          = T.bond w a (F.f w (g w)) := (congrFun (F.comm w a haw) (g w)).symm
        _ = T.bond w a (y.1 w) := by rw [hg w]
        _ = y.1 a := y.2 w a haw
        _ = F.f a (g a) := (hg a).symm
    rw [← hga]
    exact congrFun (S.bond_comp (F.phi w) (F.phi a) σ ha (F.phi_mono haw)) (g w)
  have key : ∀ (σ : Idx) (a b : Idx'), σ ≤ F.phi a → σ ≤ F.phi b →
      S.bond (F.phi a) σ (g a) = S.bond (F.phi b) σ (g b) := by
    intro σ a b ha hb
    obtain ⟨w, haw, hbw⟩ := T.directed a b
    exact (aux σ w a haw ha).trans (aux σ w b hbw hb).symm
  have hx : ∀ (σ : Idx) (σ' : Idx'), σ ≤ F.phi σ' →
      S.bond (F.phi (c σ)) σ (g (c σ)) = S.bond (F.phi σ') σ (g σ') :=
    fun σ σ' h => key σ (c σ) σ' (hc σ) h
  -- The candidate preimage thread, and the check that it maps to `y`.
  refine ⟨⟨fun σ => S.bond (F.phi (c σ)) σ (g (c σ)), ?_⟩, ?_⟩
  · intro σ ρ hρσ
    dsimp only
    rw [hx ρ (c σ) (le_trans hρσ (hc σ))]
    exact congrFun (S.bond_comp (F.phi (c σ)) σ ρ hρσ (hc σ)) (g (c σ))
  · apply Subtype.ext
    funext σ'
    show F.f σ' (S.bond (F.phi (c (F.phi σ'))) (F.phi σ') (g (c (F.phi σ')))) = y.1 σ'
    rw [hx (F.phi σ') σ' le_rfl, S.bond_self]
    exact hg σ'

end Engelking

end I2_5_9

section I2_5_11

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.11 (local construction): the restriction `S'` of an inverse system `S` to a cofinal
subset `T` of its index set. Its spaces are the `X σ` for `σ ∈ T`, and its bonding mappings are those of `S`.
Directedness of `T` follows from the directedness of `S` and the cofinality of `T`. -/
-- LOCAL DEF
noncomputable def restrictSystem {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (T : Set Idx)
    (hcof : ∀ σ : Idx, ∃ ρ ∈ T, σ ≤ ρ) : InverseSystem T (fun σ : T => X σ.1) where
  bond σ ρ := S.bond σ.1 ρ.1
  continuous_bond σ ρ h := S.continuous_bond σ.1 ρ.1 h
  bond_comp σ ρ τ hτ hρ := S.bond_comp σ.1 ρ.1 τ.1 hτ hρ
  bond_self σ := S.bond_self σ.1
  directed a b := by
    obtain ⟨c, hac, hbc⟩ := S.directed a.1 b.1
    obtain ⟨d, hd, hcd⟩ := hcof c
    exact ⟨⟨d, hd⟩, hac.trans hcd, hbc.trans hcd⟩

/-- Engelking 2.5.11 (local construction): the map restricting every thread `x` of `S` to the index set `T`,
giving a thread of the restricted system. -/
-- LOCAL DEF
def restrictLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (T : Set Idx) (hcof : ∀ σ : Idx, ∃ ρ ∈ T, σ ≤ ρ) :
    S.Limit → (restrictSystem S T hcof).Limit :=
  fun x => ⟨fun σ => x.1 σ.1, fun σ ρ h => x.2 σ.1 ρ.1 h⟩

/-- Engelking 2.5.11: if `Σ'` is a subset of the index set `Σ` of an inverse system `S` that is cofinal in `Σ`,
then restricting all threads of `lim S` to `Σ'` is a homeomorphism of `lim S` onto `lim S'`, where
`S'` is the restricted system `{X_σ', π_σ'^ρ', Σ'}`. -/
theorem restrictLimit_isHomeomorph {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (T : Set Idx)
    (hcof : ∀ σ : Idx, ∃ ρ ∈ T, σ ≤ ρ) :
    ∃ e : S.Limit ≃ₜ (restrictSystem S T hcof).Limit, ⇑e = restrictLimit S T hcof := by
  have hc := hcof
  -- `c σ` is a point of `T` above `σ`
  choose c hcT hcle using hc
  -- the key fact: a thread `y` of the restricted system determines its values below `T`
  -- independently of which point of `T` is used
  have key : ∀ (y : (restrictSystem S T hcof).Limit) (σ τ : Idx) (hτ : τ ∈ T), σ ≤ τ →
      S.bond τ σ (y.1 ⟨τ, hτ⟩) = S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩) := by
    intro y σ τ hτ hστ
    obtain ⟨d, hτd, hcd⟩ := (restrictSystem S T hcof).directed ⟨τ, hτ⟩ ⟨c σ, hcT σ⟩
    have h1 : S.bond d.1 τ (y.1 d) = y.1 ⟨τ, hτ⟩ := y.2 d ⟨τ, hτ⟩ hτd
    have h2 : S.bond d.1 (c σ) (y.1 d) = y.1 ⟨c σ, hcT σ⟩ := y.2 d ⟨c σ, hcT σ⟩ hcd
    calc S.bond τ σ (y.1 ⟨τ, hτ⟩) = S.bond τ σ (S.bond d.1 τ (y.1 d)) := by rw [h1]
      _ = S.bond d.1 σ (y.1 d) := congrFun (S.bond_comp d.1 τ σ hστ hτd) _
      _ = S.bond (c σ) σ (S.bond d.1 (c σ) (y.1 d)) :=
          (congrFun (S.bond_comp d.1 (c σ) σ (hcle σ) hcd) _).symm
      _ = S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩) := by rw [h2]
  -- the candidate inverse map gives a thread of `S`
  have hthr : ∀ y : (restrictSystem S T hcof).Limit,
      S.IsThread (fun σ => S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩)) := by
    intro y σ ρ h
    show S.bond σ ρ (S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩)) = S.bond (c ρ) ρ (y.1 ⟨c ρ, hcT ρ⟩)
    calc S.bond σ ρ (S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩))
        = S.bond (c σ) ρ (y.1 ⟨c σ, hcT σ⟩) := congrFun (S.bond_comp (c σ) σ ρ h (hcle σ)) _
      _ = S.bond (c ρ) ρ (y.1 ⟨c ρ, hcT ρ⟩) := key y ρ (c σ) (hcT σ) (h.trans (hcle σ))
  let inv : (restrictSystem S T hcof).Limit → S.Limit := fun y =>
    ⟨fun σ => S.bond (c σ) σ (y.1 ⟨c σ, hcT σ⟩), hthr y⟩
  refine ⟨{ toFun := restrictLimit S T hcof
            invFun := inv
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := ?_
            continuous_invFun := ?_ }, rfl⟩
  · intro x
    apply Subtype.ext
    funext σ
    show S.bond (c σ) σ (x.1 (c σ)) = x.1 σ
    exact x.2 (c σ) σ (hcle σ)
  · intro y
    apply Subtype.ext
    funext σ
    obtain ⟨τ, hτ⟩ := σ
    show S.bond (c τ) τ (y.1 ⟨c τ, hcT τ⟩) = y.1 ⟨τ, hτ⟩
    have h := key y τ τ hτ le_rfl
    rw [S.bond_self] at h
    exact h.symm
  · unfold restrictLimit
    exact Continuous.subtype_mk
      (continuous_pi fun σ => (continuous_apply σ.1).comp continuous_subtypeVal) _
  · exact Continuous.subtype_mk
      (continuous_pi fun σ => (S.continuous_bond (c σ) σ (hcle σ)).comp
        ((continuous_apply (⟨c σ, hcT σ⟩ : T)).comp continuous_subtypeVal)) (fun y => hthr y)

end Engelking

end I2_5_11

section I2_5_12

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.12 (local helper): for a point `z` of the space at a greatest index `σ₀`, the family
`σ ↦ π^{σ₀}_σ z` is a thread. This is the thread-property of the inverse map. -/
private theorem isThread_bond_of_greatest
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (σ₀ : Idx) (hmax : ∀ σ : Idx, σ ≤ σ₀) (z : X σ₀) :
    S.IsThread (fun σ => S.bond σ₀ σ z) := by
  intro σ ρ h
  exact congrFun (S.bond_comp σ₀ σ ρ h (hmax σ)) z

/-- Engelking 2.5.12. If an inverse system has an index `σ₀` that is greatest in the index set,
then its limit is homeomorphic to the space at `σ₀`. -/
theorem nonempty_homeomorph_limit_of_greatest_index
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (σ₀ : Idx) (hmax : ∀ σ : Idx, σ ≤ σ₀) :
    Nonempty (S.Limit ≃ₜ X σ₀) := by
  refine ⟨{ toFun := fun x => x.1 σ₀
            invFun := fun z => ⟨fun σ => S.bond σ₀ σ z, isThread_bond_of_greatest S σ₀ hmax z⟩
            left_inv := ?_
            right_inv := ?_
            continuous_toFun := S.continuous_limProj σ₀
            continuous_invFun := Continuous.subtype_mk
              (continuous_pi fun σ => S.continuous_bond σ₀ σ (hmax σ))
              (fun z => isThread_bond_of_greatest S σ₀ hmax z) }⟩
  · -- a thread is recovered from its σ₀-coordinate, since it is constant along bonds
    intro x
    apply Subtype.ext
    funext σ
    show S.bond σ₀ σ (x.1 σ₀) = x.1 σ
    exact x.2 σ₀ σ (hmax σ)
  · -- the σ₀-coordinate of the constructed thread is `z`, as `π^{σ₀}_{σ₀} = id`
    intro z
    exact congrFun (S.bond_self σ₀) z

end Engelking

end I2_5_12

section I2_5_13

open Set Topology
namespace Engelking

universe u v w t

/-- Auxiliary (not a book item). The threads of `S` are determined by their values on the cofinal set
`φ(Idx')`, so `x ↦ (x_{φ σ'})_{σ'}` is an embedding of `lim S` into `∏_{σ'} X_{φ σ'}`. Its image is the
set of families that are threads of `S` along `φ`; this set is closed when the spaces are Hausdorff. -/
private theorem phi_embedding_aux
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y) (F : InverseSystem.Mapping S T) :
    IsEmbedding (fun x : S.Limit => fun σ' : Idx' => x.1 (F.phi σ')) ∧
      ((∀ σ' : Idx', T2Space (X (F.phi σ'))) →
        IsClosed (Set.range (fun x : S.Limit => fun σ' : Idx' => x.1 (F.phi σ')))) := by
  -- a cofinal witness `c σ` with `σ ≤ φ (c σ)`
  choose c hc using F.phi_cofinal
  let h : S.Limit → (∀ σ' : Idx', X (F.phi σ')) := fun x σ' => x.1 (F.phi σ')
  -- a continuous retraction on the whole product, which recovers every thread
  let r : (∀ σ' : Idx', X (F.phi σ')) → (∀ σ : Idx, X σ) :=
    fun z σ => S.bond (F.phi (c σ)) σ (z (c σ))
  have hh : Continuous h :=
    continuous_pi fun σ' => (continuous_apply (F.phi σ')).comp continuous_subtypeVal
  have hr : Continuous r :=
    continuous_pi fun σ => (S.continuous_bond _ _ (hc σ)).comp (continuous_apply (c σ))
  have hrh : ∀ x : S.Limit, r (h x) = x.1 := fun x =>
    funext fun σ => x.2 (F.phi (c σ)) σ (hc σ)
  have hinj : Function.Injective h := fun x y hxy => Subtype.ext <| by
    calc x.1 = r (h x) := (hrh x).symm
      _ = r (h y) := by rw [hxy]
      _ = y.1 := hrh y
  have hind : IsInducing h := by
    refine IsInducing.of_comp hh hr ?_
    rw [show r ∘ h = Subtype.val from funext hrh]
    exact ⟨rfl⟩
  refine ⟨⟨hind, hinj⟩, fun hT2 => ?_⟩
  -- the image is the set of families that are threads along `φ`
  have hrange : Set.range h =
      ⋂ σ' : Idx', ⋂ ρ' : Idx', ⋂ (_ : ρ' ≤ σ'),
        {z : ∀ σ' : Idx', X (F.phi σ') | S.bond (F.phi σ') (F.phi ρ') (z σ') = z ρ'} := by
    ext z
    simp only [Set.mem_iInter, Set.mem_ofPred_eq]
    constructor
    · rintro ⟨x, rfl⟩ σ' ρ' hle
      exact x.2 (F.phi σ') (F.phi ρ') (F.phi_mono hle)
    · intro hz
      -- the value `z d` is determined by the value at `c σ` for any `σ ≤ φ d`
      have claim : ∀ (σ : Idx) (d : Idx'), σ ≤ F.phi d →
          S.bond (F.phi d) σ (z d) = S.bond (F.phi (c σ)) σ (z (c σ)) := by
        intro σ d hd
        obtain ⟨e, hde, hce⟩ := T.directed d (c σ)
        have hd' : S.bond (F.phi e) (F.phi d) (z e) = z d := hz e d hde
        have hc' : S.bond (F.phi e) (F.phi (c σ)) (z e) = z (c σ) := hz e (c σ) hce
        have e1 : S.bond (F.phi e) σ (z e) = S.bond (F.phi d) σ (z d) := by
          rw [← hd']
          exact (congrFun (S.bond_comp (F.phi e) (F.phi d) σ hd (F.phi_mono hde)) (z e)).symm
        have e2 : S.bond (F.phi e) σ (z e) = S.bond (F.phi (c σ)) σ (z (c σ)) := by
          rw [← hc']
          exact (congrFun (S.bond_comp (F.phi e) (F.phi (c σ)) σ (hc σ) (F.phi_mono hce)) (z e)).symm
        exact e1.symm.trans e2
      -- the thread `x` with `x_σ = π^{φ(c σ)}_σ (z_{c σ})`
      let xf : ∀ σ : Idx, X σ := fun σ => S.bond (F.phi (c σ)) σ (z (c σ))
      have hthr : S.IsThread xf := by
        intro σ ρ hρσ
        show S.bond σ ρ (S.bond (F.phi (c σ)) σ (z (c σ))) = S.bond (F.phi (c ρ)) ρ (z (c ρ))
        exact (congrFun (S.bond_comp (F.phi (c σ)) σ ρ hρσ (hc σ)) _).trans
          (claim ρ (c σ) (hρσ.trans (hc σ)))
      refine ⟨⟨xf, hthr⟩, ?_⟩
      funext σ'
      have hself := claim (F.phi σ') σ' le_rfl
      rw [S.bond_self] at hself
      exact hself.symm
  rw [hrange]
  refine isClosed_iInter fun σ' => isClosed_iInter fun ρ' => isClosed_iInter fun hle => ?_
  have := hT2 ρ'
  exact isClosed_eq
    ((S.continuous_bond _ _ (F.phi_mono hle)).comp (continuous_apply σ'))
    (continuous_apply ρ')

/-- Engelking 2.5.13. For a mapping `{φ, f_σ'}` of an inverse system `S` to an inverse system `T`, there is
a topological embedding `h` of `lim S` into the product `∏_σ' X_{φ σ'}` such that the limit mapping
`lim{φ, f_σ'}` equals the product `∏_σ' f_σ'` composed with `h`. -/
theorem exists_isEmbedding_limitMap_eq_prod
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y) (F : InverseSystem.Mapping S T) :
    ∃ h : S.Limit → (∀ σ' : Idx', X (F.phi σ')),
      IsEmbedding h ∧
        ∀ x : S.Limit, (F.limitMap x).1 = (fun z σ' => F.f σ' (z σ')) (h x) :=
  ⟨fun x σ' => x.1 (F.phi σ'), (phi_embedding_aux S T F).1, fun _ => rfl⟩

/-- Engelking 2.5.13 (closedness). In the situation of the previous statement, if every space `X_{φ σ'}`
is Hausdorff, then the embedding `h` can be chosen with closed range in the product `∏_σ' X_{φ σ'}`. -/
theorem exists_isEmbedding_limitMap_eq_prod_isClosed_range
    {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]
    (S : InverseSystem Idx X) (T : InverseSystem Idx' Y) (F : InverseSystem.Mapping S T) :
    ∃ h : S.Limit → (∀ σ' : Idx', X (F.phi σ')),
      IsEmbedding h ∧
        (∀ x : S.Limit, (F.limitMap x).1 = (fun z σ' => F.f σ' (z σ')) (h x)) ∧
        ((∀ σ' : Idx', T2Space (X (F.phi σ'))) → IsClosed (Set.range h)) :=
  ⟨fun x σ' => x.1 (F.phi σ'), (phi_embedding_aux S T F).1, fun _ => rfl,
    (phi_embedding_aux S T F).2⟩

end Engelking

end I2_5_13

section I2_5_14

open Set Topology

namespace Engelking

universe u v

/-- Auxiliary: the constant system indexed by the indices `σ ≥ σ₀`, with every space `X σ₀` and all bonding
maps the identity. -/
private def tailSys {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (σ₀ : Idx) : InverseSystem {σ : Idx // σ₀ ≤ σ} (fun _ => X σ₀) where
  bond _ _ := id
  continuous_bond _ _ _ := continuous_id
  bond_comp _ _ _ _ _ := rfl
  bond_self _ := rfl
  directed := by
    rintro ⟨σ, hσ⟩ ⟨ρ, _⟩
    obtain ⟨τ, h1, h2⟩ := S.directed σ ρ
    exact ⟨⟨τ, hσ.trans h1⟩, h1, h2⟩

/-- Auxiliary: a thread of the tail system is constant, so it is determined by its value at `σ₀`. -/
private noncomputable def tailHomeo {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (σ₀ : Idx) :
    (tailSys S σ₀).Limit ≃ₜ X σ₀ where
  toFun y := y.1 ⟨σ₀, le_rfl⟩
  invFun z := ⟨fun _ => z, fun _ _ _ => rfl⟩
  left_inv y := by
    apply Subtype.ext
    funext σ
    exact (y.2 σ ⟨σ₀, le_rfl⟩ σ.2).symm
  right_inv _ := rfl
  continuous_toFun := (continuous_apply _).comp continuous_subtypeVal
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun _ => continuous_id) fun _ _ _ _ => rfl

/-- Auxiliary: the mapping from `S` to the tail system, with `φ` the inclusion of the indices above `σ₀`
and `f σ' = π^{σ'}_{σ₀}`. -/
private noncomputable def tailMapping {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (σ₀ : Idx) :
    InverseSystem.Mapping S (tailSys S σ₀) where
  phi := Subtype.val
  phi_mono := fun _ _ h => h
  phi_cofinal σ := by
    obtain ⟨τ, h1, h2⟩ := S.directed σ σ₀
    exact ⟨⟨τ, h2⟩, h1⟩
  f σ' := S.bond σ'.1 σ₀
  f_cont σ' := S.continuous_bond σ'.1 σ₀ σ'.2
  comm σ' ρ' h := (S.bond_comp σ'.1 ρ'.1 σ₀ ρ'.2 h).symm

/-- Engelking 2.5.14. Projection as a limit mapping: for every inverse system `S` and every index `σ₀`,
there is an inverse system `T` whose spaces are all equal to `X σ₀`, a homeomorphism `h` of the limit of `T`
onto `X σ₀`, and a mapping `F` of `S` to `T` whose component maps are the bonding maps `S.bond σ' σ₀` of `S`
(for indices `σ'` above `σ₀`), such that the projection of `lim S` to `X σ₀` equals `h` composed with the
limit mapping induced by `F`. -/
theorem exists_mapping_limitMap_comp_eq_limProj {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (σ₀ : Idx) :
    ∃ (Idx' : Type v) (_ : Preorder Idx') (T : InverseSystem Idx' (fun _ : Idx' => X σ₀))
      (h : T.Limit ≃ₜ X σ₀) (F : InverseSystem.Mapping S T),
      (∀ σ' : Idx', σ₀ ≤ F.phi σ') ∧
      (∀ σ' : Idx', F.f σ' = S.bond (F.phi σ') σ₀) ∧
      ∀ x : S.Limit, h (F.limitMap x) = S.limProj σ₀ x := by
  refine ⟨{σ : Idx // σ₀ ≤ σ}, inferInstance, tailSys S σ₀, tailHomeo S σ₀, tailMapping S σ₀,
    ?_, ?_, ?_⟩
  · intro σ'
    exact σ'.2
  · intro σ'
    rfl
  · intro x
    exact congrFun (S.bond_self σ₀) (x.1 σ₀)

end Engelking

end I2_5_14

section I2_5_3

open Set Topology

namespace Engelking

universe u v

-- LOCAL DEF: the restriction map `π^σ_ρ` of Engelking 2.5.3, for `ρ ≤ σ` in the directed set of finite subsets.
/-- Engelking 2.5.3 (auxiliary, LOCAL DEF). For finite sets `ρ ≤ σ` of indices, restriction of a point of
`∏_{s∈σ} X_s` to the coordinates indexed by `ρ`. -/
def finRestrict {S : Type v} {X : S → Type u} {σ ρ : Finset S} (h : ρ ≤ σ) :
    (∀ s : σ, X s.1) → (∀ s : ρ, X s.1) :=
  fun x s => x ⟨s.1, h s.2⟩

/-- Engelking 2.5.3. The finite subsets of an index set `S` are directed by inclusion: any two of them
have a common finite superset. -/
theorem exists_finset_upper_bound {S : Type v} (hS : Cardinal.aleph0 ≤ Cardinal.mk S)
    (σ ρ : Finset S) : ∃ τ : Finset S, σ ≤ τ ∧ ρ ≤ τ := by
  have _ := hS
  classical
  exact ⟨σ ∪ ρ, Finset.subset_union_left, Finset.subset_union_right⟩

/-- Engelking 2.5.3. For finite `ρ ≤ σ`, the restriction map `π^σ_ρ : X_σ → X_ρ` is continuous. -/
theorem continuous_finRestrict {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hS : Cardinal.aleph0 ≤ Cardinal.mk S) {σ ρ : Finset S} (h : ρ ≤ σ) :
    Continuous (finRestrict (X := X) h) := by
  have _ := hS
  exact continuous_pi fun _ => continuous_apply _

/-- Engelking 2.5.3. Restrictions compose: for `τ ≤ ρ ≤ σ`, restricting from `σ` to `ρ` and then from
`ρ` to `τ` is the restriction from `σ` to `τ`. -/
theorem finRestrict_comp_finRestrict {S : Type v} {X : S → Type u}
    (hS : Cardinal.aleph0 ≤ Cardinal.mk S) {σ ρ τ : Finset S} (hρσ : ρ ≤ σ) (hτρ : τ ≤ ρ) :
    finRestrict (X := X) hτρ ∘ finRestrict (X := X) hρσ = finRestrict (X := X) (le_trans hτρ hρσ) := by
  have _ := hS
  rfl

/-- Engelking 2.5.3. The restriction from `σ` to itself is the identity map. -/
theorem finRestrict_self {S : Type v} {X : S → Type u}
    (hS : Cardinal.aleph0 ≤ Cardinal.mk S) (σ : Finset S) :
    finRestrict (X := X) (le_refl σ) = id := by
  have _ := hS
  rfl

-- LOCAL DEF: the limit of the system `{X_σ, π^σ_ρ, Σ}` of Engelking 2.5.3, as the set of its threads.
/-- Engelking 2.5.3 (auxiliary, LOCAL DEF). The threads of the restriction system on the finite subsets of
`S`: points `x` of `∏_σ X_σ` with `π^σ_ρ(x_σ) = x_ρ` whenever `ρ ≤ σ`. Its topology, as a subtype,
is the subspace topology of the product. -/
def restrictionLimit {S : Type v} (X : S → Type u) :
    Set (∀ σ : Finset S, ∀ s : σ, X s.1) :=
  {x | ∀ σ ρ : Finset S, ∀ h : ρ ≤ σ, finRestrict (X := X) h (x σ) = x ρ}

-- The thread determined by a point `y` of the product: its `σ`-coordinate is the restriction of `y`.
private def threadOf {S : Type v} {X : S → Type u} (y : ∀ s : S, X s) :
    ∀ σ : Finset S, ∀ s : σ, X s.1 :=
  fun _ t => y t.1

private theorem threadOf_mem {S : Type v} {X : S → Type u} (y : ∀ s : S, X s) :
    threadOf y ∈ restrictionLimit X :=
  fun _ _ _ => rfl

private theorem continuous_threadOf {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    Continuous (threadOf (X := X)) :=
  continuous_pi fun _ => continuous_pi fun t => continuous_apply t.1

/-- The homeomorphism between the limit and the product, given by evaluating a thread at the singletons. -/
private def limitHomeo_I2_5_3 {S : Type v} {X : S → Type u} [∀ s, TopologicalSpace (X s)] :
    ↥(restrictionLimit X) ≃ₜ (∀ s : S, X s) where
  toFun x := fun s => x.1 ({s} : Finset S) ⟨s, Finset.mem_singleton_self s⟩
  invFun y := ⟨threadOf y, threadOf_mem y⟩
  left_inv x := by
    apply Subtype.ext
    funext σ t
    exact (congrFun (x.2 σ {t.1} (Finset.singleton_subset_iff.mpr t.2)) ⟨t.1, Finset.mem_singleton_self _⟩).symm
  right_inv _ := rfl
  continuous_toFun :=
    continuous_pi fun s => (continuous_apply _).comp ((continuous_apply _).comp continuous_subtypeVal)
  continuous_invFun := Continuous.subtype_mk continuous_threadOf _

/-- Engelking 2.5.3. The limit of the restriction system on the finite subsets of `S` is homeomorphic to the
Cartesian product `∏_{s∈S} X_s`, via the map that sends a thread to its coordinates at the singletons `{s}`. -/
theorem isHomeomorph_restrictionLimit_pi {S : Type v} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hS : Cardinal.aleph0 ≤ Cardinal.mk S) :
    IsHomeomorph
      (fun x : ↥(restrictionLimit X) => fun s : S =>
        x.1 ({s} : Finset S) ⟨s, Finset.mem_singleton_self s⟩) := by
  have _ := hS
  exact limitHomeo_I2_5_3.isHomeomorph

end Engelking

end I2_5_3

section I2_5_4

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF: the index set of a family `F` of subsets of `X`, directed by reverse inclusion.
-- An index is a member `M` of `F` (stored as an element of `(Set X)ᵒᵈ`), and `M ≤ L` in this preorder
-- means `L ⊆ M`, so a bonding map `π^M_L : M → L` goes from the smaller set to the larger one.
/-- Engelking 2.5.4. Auxiliary index set for a family of subspaces: the members of `F`, preordered so that
a smaller subspace is the larger index. -/
abbrev SubspaceIdx {X : Type u} (F : Set (Set X)) : Type u :=
  {M : (Set X)ᵒᵈ // OrderDual.ofDual M ∈ F}

-- LOCAL DEF: the family of all open sets containing `A` whose complement is finite.
/-- Engelking 2.5.4. Auxiliary family: the open subsets of `X` that contain `A` and have finite complement. -/
def openFiniteCoSets {X : Type u} [TopologicalSpace X] (A : Set X) : Set (Set X) :=
  {U | IsOpen U ∧ A ⊆ U ∧ Set.Finite Uᶜ}

section

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 2.5.4. The embedding `π^M_L : M → L` of a subspace `M` in a subspace `L` (for `M ⊆ L`) is
continuous. -/
theorem subspaceInclusion_continuous {M L : Set X} (h : M ⊆ L) : Continuous (Set.inclusion h) := by
  exact continuous_inclusion h

/-- Engelking 2.5.4. The embedding `π^M_L : M → L` is a topological embedding, that is, a homeomorphism
of `M` onto its image in `L`. -/
theorem subspaceInclusion_isEmbedding {M L : Set X} (h : M ⊆ L) : IsEmbedding (Set.inclusion h) := by
  exact Topology.IsEmbedding.inclusion h

omit [TopologicalSpace X] in
/-- Engelking 2.5.4. The embeddings compose: for `M ⊆ L ⊆ N`, `π^L_N ∘ π^M_L = π^M_N`. -/
theorem subspaceInclusion_comp {M L N : Set X} (hML : M ⊆ L) (hLN : L ⊆ N) :
    Set.inclusion hLN ∘ Set.inclusion hML = Set.inclusion (hML.trans hLN) := by
  exact funext fun _ => rfl

omit [TopologicalSpace X] in
/-- Engelking 2.5.4. The embedding of a subspace `M` in itself is the identity. -/
theorem subspaceInclusion_self (M : Set X) : Set.inclusion (Subset.refl M) = id := by
  exact funext fun _ => rfl

/-- Engelking 2.5.4. The family of open sets containing `A` with finite complement is directed by `⊃`:
for `L₁, L₂` in the family there is `M` in the family with `M ⊆ L₁ ∩ L₂`. -/
theorem openFiniteCoSets_directed (A : Set X) :
    ∀ L₁ ∈ openFiniteCoSets A, ∀ L₂ ∈ openFiniteCoSets A,
      ∃ M ∈ openFiniteCoSets A, M ⊆ L₁ ∩ L₂ := by
  have mem_iff : ∀ U, U ∈ openFiniteCoSets A ↔ IsOpen U ∧ A ⊆ U ∧ Set.Finite Uᶜ := fun U => Iff.rfl
  intro L₁ h₁ L₂ h₂
  obtain ⟨o₁, s₁, f₁⟩ := (mem_iff L₁).1 h₁
  obtain ⟨o₂, s₂, f₂⟩ := (mem_iff L₂).1 h₂
  refine ⟨L₁ ∩ L₂, (mem_iff _).2 ⟨o₁.inter o₂, Set.subset_inter s₁ s₂, ?_⟩, Set.Subset.rfl⟩
  rw [compl_inter]
  exact f₁.union f₂

/-- Engelking 2.5.4. Every member of the family of open sets containing `A` with finite complement is an
open set, so the subspaces in the inverse system are open subspaces of `X`. -/
theorem isOpen_of_mem_openFiniteCoSets (A : Set X) :
    ∀ U ∈ openFiniteCoSets A, IsOpen U := by
  intro U hU
  exact hU.1

/-- Engelking 2.5.4. For a `T₁`-space `X` and a subset `A`, the intersection of the family of open sets
containing `A` with finite complement is `A` itself. -/
theorem sInter_openFiniteCoSets_eq [T1Space X] (A : Set X) :
    ⋂₀ openFiniteCoSets A = A := by
  ext y
  constructor
  · intro hy
    by_contra hyA
    have hsub : A ⊆ ({y}ᶜ : Set X) := fun z hz hzy =>
      hyA ((Set.mem_singleton_iff.1 hzy) ▸ hz)
    have hU : ({y}ᶜ : Set X) ∈ openFiniteCoSets A :=
      ⟨isOpen_compl_singleton, hsub, by rw [compl_compl]; exact Set.finite_singleton y⟩
    exact (Set.mem_sInter.1 hy _ hU) (Set.mem_singleton y)
  · intro hy
    exact Set.mem_sInter.2 fun U hU => hU.2.1 hy

/-- Engelking 2.5.4. Let `Σ` be a nonempty family of subspaces of `X` directed by `⊃`, and let `S` be an
inverse system over `Σ` whose bonding maps are the embeddings `M ⊆ L`. Then `lim S` is homeomorphic to the
subspace `⋂Σ` of `X`. (The bonding maps of `S` are total in Lean, so they are required to agree with the
embeddings only on comparable pairs, where the book's system is defined; nonemptiness of `Σ` is the
book's standing assumption.) -/
theorem nonempty_homeomorph_limit_sInter (F : Set (Set X)) (hF : F.Nonempty)
    (S : InverseSystem (SubspaceIdx F) (fun M => ↥(OrderDual.ofDual M.1)))
    (hS : ∀ σ ρ : SubspaceIdx F, ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
      (S.bond σ ρ x).1 = x.1) :
    Nonempty (S.Limit ≃ₜ ↥(⋂₀ F)) := by
  obtain ⟨F₀, hF₀⟩ := hF
  let σ₀ : SubspaceIdx F := ⟨OrderDual.toDual F₀, hF₀⟩
  -- Along a thread, the underlying points of all coordinates agree.
  have hval : ∀ (x : S.Limit) (σ τ : SubspaceIdx F), σ ≤ τ → (x.1 σ).1 = (x.1 τ).1 := by
    intro x σ τ h
    rw [← x.2 τ σ h]
    exact hS τ σ h (x.1 τ)
  have hindep : ∀ (x : S.Limit) (σ : SubspaceIdx F), (x.1 σ).1 = (x.1 σ₀).1 := by
    intro x σ
    obtain ⟨τ, h₁, h₂⟩ := S.directed σ σ₀
    rw [hval x σ τ h₁, hval x σ₀ τ h₂]
  have hmem : ∀ x : S.Limit, (x.1 σ₀).1 ∈ ⋂₀ F := by
    intro x
    rw [Set.mem_sInter]
    intro t ht
    rw [← hindep x ⟨OrderDual.toDual t, ht⟩]
    exact (x.1 ⟨OrderDual.toDual t, ht⟩).2
  have hmemσ : ∀ (v : ↥(⋂₀ F)) (σ : SubspaceIdx F), v.1 ∈ OrderDual.ofDual σ.1 :=
    fun v σ => Set.mem_sInter.1 v.2 _ σ.2
  have hthread : ∀ v : ↥(⋂₀ F),
      S.IsThread (fun σ => (⟨v.1, hmemσ v σ⟩ : ↥(OrderDual.ofDual σ.1))) := by
    intro v σ ρ h
    exact Subtype.ext (hS σ ρ h _)
  let f : S.Limit → ↥(⋂₀ F) := fun x => ⟨(x.1 σ₀).1, hmem x⟩
  let g : ↥(⋂₀ F) → S.Limit := fun v =>
    ⟨fun σ => ⟨v.1, hmemσ v σ⟩, hthread v⟩
  refine ⟨{ toFun := f, invFun := g, left_inv := ?_, right_inv := ?_,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · intro x
    apply Subtype.ext
    funext σ
    exact Subtype.ext (hindep x σ).symm
  · intro v
    exact Subtype.ext rfl
  · exact Continuous.subtype_mk (continuous_subtypeVal.comp (S.continuous_limProj σ₀)) (hmem)
  · exact Continuous.subtype_mk (p := S.IsThread)
      (continuous_pi fun σ => Continuous.subtype_mk continuous_subtypeVal (fun v => hmemσ v σ))
      hthread

/-- Engelking 2.5.4. Every subspace `A` of a `T₁`-space `X` is homeomorphic to the limit of an inverse
system of open subspaces of `X` indexed by the family of open sets containing `A` with finite complement,
whose bonding maps are the embeddings. -/
theorem nonempty_homeomorph_limit_of_t1 [T1Space X] (A : Set X)
    (S : InverseSystem (SubspaceIdx (openFiniteCoSets A)) (fun M => ↥(OrderDual.ofDual M.1)))
    (hS : ∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
      (S.bond σ ρ x).1 = x.1) :
    Nonempty (S.Limit ≃ₜ ↥A) := by
  have hF : (openFiniteCoSets A).Nonempty := by
    refine ⟨Set.univ, ?_⟩
    show IsOpen Set.univ ∧ A ⊆ Set.univ ∧ Set.Finite (Set.univ : Set X)ᶜ
    exact ⟨isOpen_univ, Set.subset_univ A, by simp⟩
  obtain ⟨e⟩ := nonempty_homeomorph_limit_sInter (openFiniteCoSets A) hF S hS
  exact ⟨e.trans (Homeomorph.setCongr (sInter_openFiniteCoSets_eq A))⟩

/-- Engelking 2.5.4. Existence part of the representation claim: a nonempty subspace `A` of a `T₁`-space `X`
is the limit of an inverse system `S` over the family of open sets containing `A` with finite complement,
whose bonding maps agree with the embeddings `M ⊆ L` on comparable pairs. The book's bonds are partial
(defined only for `M ⊆ L`), while `InverseSystem` has total bonds; filling the incomparable pairs needs a
point of `A`, hence the hypothesis `A.Nonempty`. The empty case is not formalized here; see the report on
this item. -/
theorem exists_inverseSystem_limit_homeomorph [T1Space X] (A : Set X) (hA : A.Nonempty) :
    ∃ S : InverseSystem (SubspaceIdx (openFiniteCoSets A)) (fun M => ↥(OrderDual.ofDual M.1)),
      (∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
        (S.bond σ ρ x).1 = x.1) ∧
      Nonempty (S.Limit ≃ₜ ↥A) := by
  classical
  obtain ⟨a, ha⟩ := hA
  have mem_iff : ∀ U, U ∈ openFiniteCoSets A ↔ IsOpen U ∧ A ⊆ U ∧ Set.Finite Uᶜ := fun U => Iff.rfl
  have hsupp : ∀ ρ : SubspaceIdx (openFiniteCoSets A), A ⊆ OrderDual.ofDual ρ.1 :=
    fun ρ => ((mem_iff _).1 ρ.2).2.1
  have hle : ∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ →
      OrderDual.ofDual σ.1 ⊆ OrderDual.ofDual ρ.1 := fun σ ρ h => h
  obtain ⟨S, hS⟩ : ∃ S : InverseSystem (SubspaceIdx (openFiniteCoSets A))
      (fun M => ↥(OrderDual.ofDual M.1)),
      ∀ σ ρ : SubspaceIdx (openFiniteCoSets A), ρ ≤ σ → ∀ x : ↥(OrderDual.ofDual σ.1),
        (S.bond σ ρ x).1 = x.1 := by
    refine ⟨{ bond := fun σ ρ x =>
                if h : x.1 ∈ OrderDual.ofDual ρ.1 then ⟨x.1, h⟩ else ⟨a, hsupp ρ ha⟩,
              continuous_bond := ?_, bond_comp := ?_, bond_self := ?_, directed := ?_ }, ?_⟩
    · intro σ ρ h
      refine Continuous.congr (continuous_subtypeVal.subtype_mk fun x => hle σ ρ h x.2) fun x => ?_
      exact (dite_eq_left (hle σ ρ h x.2)).symm
    · intro σ ρ τ hτρ hρσ
      funext x
      apply Subtype.ext
      have h1 : x.1 ∈ OrderDual.ofDual ρ.1 := hle σ ρ hρσ x.2
      have h2 : x.1 ∈ OrderDual.ofDual τ.1 := hle ρ τ hτρ h1
      simp [h1, h2, Function.comp_apply]
    · intro σ
      funext x
      exact dite_eq_left x.2
    · intro σ ρ
      obtain ⟨M, hM, hsub⟩ := openFiniteCoSets_directed A (OrderDual.ofDual σ.1) σ.2
        (OrderDual.ofDual ρ.1) ρ.2
      refine ⟨⟨OrderDual.toDual M, hM⟩, ?_, ?_⟩
      · exact hsub.trans Set.inter_subset_left
      · exact hsub.trans Set.inter_subset_right
    · intro σ ρ h x
      exact congrArg Subtype.val (dite_eq_left (hle σ ρ h x.2))
  exact ⟨S, hS, nonempty_homeomorph_limit_of_t1 A S hS⟩

end

end Engelking

end I2_5_4

section I2_5_D_assume_image_cofinal

open Set Topology

namespace Engelking

universe u v w t

namespace InverseSystem

variable {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    {Idx' : Type t} [Preorder Idx'] {Y : Idx' → Type w} [∀ σ', TopologicalSpace (Y σ')]

-- LOCAL DEF
/-- Engelking 2.5.D.assume-image-cofinal (auxiliary): the restriction of an inverse system `S` to the image
`φ(Σ')` of a mapping `F`. Its index set is the image of `φ` (a directed subset, cofinal in `Σ`), and its spaces
and bonding mappings are those of `S`. -/
def imageSystem {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T) :
    InverseSystem (Set.range F.phi) (fun a : Set.range F.phi => X a.1) where
  bond a b := S.bond a.1 b.1
  continuous_bond a b h := S.continuous_bond a.1 b.1 h
  bond_comp a b c hc hb := S.bond_comp a.1 b.1 c.1 hc hb
  bond_self a := S.bond_self a.1
  directed := by
    rintro ⟨_, x, rfl⟩ ⟨_, y, rfl⟩
    obtain ⟨z, hxz, hyz⟩ := T.directed x y
    exact ⟨⟨F.phi z, z, rfl⟩, F.phi_mono hxz, F.phi_mono hyz⟩

-- LOCAL DEF
/-- Engelking 2.5.D.assume-image-cofinal (auxiliary): the mapping `{φ', f_σ'}` of the restricted system
`imageSystem F` to `T`, with the same `f_σ'` as `F` and with index function `σ' ↦ φ(σ')` viewed as an element
of the image of `φ`. -/
def reducedMapping {S : InverseSystem Idx X} {T : InverseSystem Idx' Y} (F : Mapping S T) :
    Mapping (imageSystem F) T where
  phi σ' := ⟨F.phi σ', σ', rfl⟩
  phi_mono := by
    intro a b h
    exact F.phi_mono h
  phi_cofinal := by
    rintro ⟨_, x, rfl⟩
    exact ⟨x, le_rfl⟩
  f σ' := F.f σ'
  f_cont σ' := F.f_cont σ'
  comm σ' ρ' h := F.comm σ' ρ' h

/-- Engelking 2.5.D.assume-image-cofinal: given a mapping `F` of `S` to `T`, the reduced mapping onto the
restricted system has index function `φ'` that is surjective, i.e. `φ'(Σ') = Σ''`. So one may assume
`φ(Σ') = Σ`. -/
theorem reducedMapping_phi_surjective {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : Mapping S T) :
    Function.Surjective (reducedMapping F).phi := by
  rintro ⟨_, x, rfl⟩
  exact ⟨x, rfl⟩

/-- Engelking 2.5.D.assume-image-cofinal: the limit of `S` is homeomorphic to the limit of the restricted system
`S''` by restricting threads to the image of `φ` (the content of Corollary 2.5.11). Under this identification,
the limit mapping of the reduced mapping agrees with the limit mapping of the original mapping, so the limit
mappings of `lim S → lim T` and `lim S'' → lim T` coincide. -/
theorem exists_homeomorph_limitMap_reducedMapping {S : InverseSystem Idx X} {T : InverseSystem Idx' Y}
    (F : Mapping S T) :
    ∃ h : S.Limit ≃ₜ (imageSystem F).Limit,
      (∀ (x : S.Limit) (a : Set.range F.phi), (h x).1 a = x.1 a.1) ∧
      ∀ x : S.Limit, (reducedMapping F).limitMap (h x) = F.limitMap x := by
  -- Restriction of a thread of `S` to the image of `φ`.
  let fwd : S.Limit → (imageSystem F).Limit := fun x =>
    ⟨fun a => x.1 a.1, fun a b hb => x.2 a.1 b.1 hb⟩
  -- For each `σ`, a chosen point of the image lying above `σ` (cofinality of the image).
  let pick : Idx → Set.range F.phi := fun σ =>
    ⟨F.phi (Classical.choose (F.phi_cofinal σ)), Classical.choose (F.phi_cofinal σ), rfl⟩
  have pick_ge : ∀ σ, σ ≤ (pick σ).1 := fun σ => Classical.choose_spec (F.phi_cofinal σ)
  -- Coordinates of a thread of the restricted system agree once they lie above a common index.
  have key : ∀ (y : (imageSystem F).Limit) (σ : Idx) (a b : Set.range F.phi),
      σ ≤ a.1 → σ ≤ b.1 → S.bond a.1 σ (y.1 a) = S.bond b.1 σ (y.1 b) := by
    intro y σ a b ha hb
    obtain ⟨c, hac, hbc⟩ := (imageSystem F).directed a b
    have h1 : S.bond c.1 a.1 (y.1 c) = y.1 a := y.2 c a hac
    have h2 : S.bond c.1 b.1 (y.1 c) = y.1 b := y.2 c b hbc
    have e1 : S.bond a.1 σ (S.bond c.1 a.1 (y.1 c)) = S.bond c.1 σ (y.1 c) :=
      congrFun (S.bond_comp c.1 a.1 σ ha hac) (y.1 c)
    have e2 : S.bond b.1 σ (S.bond c.1 b.1 (y.1 c)) = S.bond c.1 σ (y.1 c) :=
      congrFun (S.bond_comp c.1 b.1 σ hb hbc) (y.1 c)
    rw [← h1, ← h2, e1, e2]
  -- The inverse map: extend a thread of the restricted system to all of `Idx`.
  have hthread : ∀ (y : (imageSystem F).Limit) (σ ρ : Idx), ρ ≤ σ →
      S.bond σ ρ (S.bond (pick σ).1 σ (y.1 (pick σ))) = S.bond (pick ρ).1 ρ (y.1 (pick ρ)) := by
    intro y σ ρ hρσ
    have e : S.bond σ ρ (S.bond (pick σ).1 σ (y.1 (pick σ))) = S.bond (pick σ).1 ρ (y.1 (pick σ)) :=
      congrFun (S.bond_comp (pick σ).1 σ ρ hρσ (pick_ge σ)) (y.1 (pick σ))
    rw [e]
    exact key y ρ (pick σ) (pick ρ) (le_trans hρσ (pick_ge σ)) (pick_ge ρ)
  let bwd : (imageSystem F).Limit → S.Limit := fun y =>
    ⟨fun σ => S.bond (pick σ).1 σ (y.1 (pick σ)), fun σ ρ hρσ => hthread y σ ρ hρσ⟩
  have fwd_cont : Continuous fwd :=
    Continuous.subtype_mk (continuous_pi fun a => (continuous_apply a.1).comp continuous_subtypeVal)
      (fun x => by
        intro a b hb
        exact x.2 a.1 b.1 hb)
  have bwd_cont : Continuous bwd :=
    Continuous.subtype_mk
      (continuous_pi fun σ =>
        (S.continuous_bond (pick σ).1 σ (pick_ge σ)).comp
          ((continuous_apply (pick σ)).comp continuous_subtypeVal))
      (fun y σ ρ hρσ => hthread y σ ρ hρσ)
  have left_inv : ∀ x : S.Limit, bwd (fwd x) = x := by
    intro x
    apply Subtype.ext
    funext σ
    exact x.2 (pick σ).1 σ (pick_ge σ)
  have right_inv : ∀ y : (imageSystem F).Limit, fwd (bwd y) = y := by
    intro y
    apply Subtype.ext
    funext a
    exact y.2 (pick a.1) a (pick_ge a.1)
  refine ⟨{ toFun := fwd, invFun := bwd, left_inv := left_inv, right_inv := right_inv,
            continuous_toFun := fwd_cont, continuous_invFun := bwd_cont }, ?_, ?_⟩
  · intro x a
    rfl
  · intro x
    rfl

end InverseSystem

end Engelking

end I2_5_D_assume_image_cofinal

section I2_5_D_constant_homeomorphism

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.D.constant-homeomorphism. The map sending a point `z` to the constant thread with every
coordinate `z` is `constHomeomorph`; each of its coordinates is `z`. -/
theorem constHomeomorph_apply_coord {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) (z : Z) (σ : Idx) :
    (InverseSystem.constHomeomorph Z Idx hdir z).1 σ = z := by
  rfl

/-- Engelking 2.5.D.constant-homeomorphism. The map from `Z` to the limit of the constant system is
continuous. -/
theorem continuous_constHomeomorph {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Continuous (InverseSystem.constHomeomorph Z Idx hdir) :=
  (InverseSystem.constHomeomorph Z Idx hdir).continuous

/-- Engelking 2.5.D.constant-homeomorphism. The inverse of the map from `Z` to the limit of the constant
system is continuous. -/
theorem continuous_constHomeomorph_symm {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Continuous (InverseSystem.constHomeomorph Z Idx hdir).symm :=
  (InverseSystem.constHomeomorph Z Idx hdir).symm.continuous

/-- Engelking 2.5.D.constant-homeomorphism. The map from `Z` to the limit of the constant system is a
bijection, so it is a homeomorphism onto the limit. -/
theorem constHomeomorph_bijective {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Function.Bijective (InverseSystem.constHomeomorph Z Idx hdir) :=
  (InverseSystem.constHomeomorph Z Idx hdir).bijective

/-- Engelking 2.5.D.constant-homeomorphism. Viewed inside the product `∏ X_σ` with `X_σ = Z`, the limit of
the constant system is exactly the diagonal: the set of constant functions `Idx → Z`. -/
theorem range_limit_val_eq_diagonal {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) :
    Set.range (Subtype.val : (InverseSystem.constSystem Z Idx hdir).Limit → ∀ _ : Idx, Z) =
      {x | ∃ z : Z, ∀ σ : Idx, x σ = z} := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    exact ⟨y.1 (Classical.arbitrary Idx), fun σ => InverseSystem.const_thread_eq hdir y σ _⟩
  · rintro ⟨z, hz⟩
    refine ⟨⟨x, fun σ ρ _ => ?_⟩, rfl⟩
    show x σ = x ρ
    rw [hz σ, hz ρ]

/-- Engelking 2.5.D.constant-homeomorphism. The diagonal statement for a finite index set: if `Σ` has
`m` elements, enumerated by `e : Σ ≃ Fin m`, then the limit of the constant system, read as a point of
`Z^m = ∏ X_σ`, is exactly the diagonal of `Z^m`. -/
theorem range_limit_val_eq_diagonal_fin {Z : Type u} [TopologicalSpace Z] {Idx : Type v} [Preorder Idx]
    [Nonempty Idx] (hdir : ∀ σ ρ : Idx, ∃ τ, σ ≤ τ ∧ ρ ≤ τ) (m : ℕ) (e : Idx ≃ Fin m) :
    Set.range (fun y : (InverseSystem.constSystem Z Idx hdir).Limit => fun i : Fin m => y.1 (e.symm i)) =
      {p : Fin m → Z | ∃ z : Z, ∀ i : Fin m, p i = z} := by
  ext p
  constructor
  · rintro ⟨y, rfl⟩
    refine ⟨y.1 (Classical.arbitrary Idx), fun i => InverseSystem.const_thread_eq hdir y _ _⟩
  · rintro ⟨z, hz⟩
    refine ⟨InverseSystem.constHomeomorph Z Idx hdir z, ?_⟩
    funext i
    exact (hz i).symm

end Engelking

end I2_5_D_constant_homeomorphism

section I2_5_D_inverse_sequences_suffice

open Set Topology

namespace Engelking

universe u v w

/-- Auxiliary: above any two points of a directed order without maximal elements there is a point
strictly above the first and weakly above the second. -/
private theorem exists_gt_upper {Idx : Type v} [PartialOrder Idx] [IsDirected Idx (· ≤ ·)]
    [NoMaxOrder Idx] (x y : Idx) : ∃ z, x < z ∧ y ≤ z := by
  obtain ⟨u, hxu, hyu⟩ := exists_ge_ge x y
  obtain ⟨z, hz⟩ := exists_gt u
  exact ⟨z, lt_of_le_of_lt hxu hz, le_trans hyu hz.le⟩

/-- Auxiliary: the chain `x₀, g x₀ 0, g (·) 1, …` obtained by iterating the step function `g`. -/
private def cofSeq {Idx : Type v} (g : Idx → ℕ → Idx) (x0 : Idx) : ℕ → Idx
  | 0 => x0
  | n + 1 => g (cofSeq g x0 n) n

private theorem cofSeq_succ {Idx : Type v} (g : Idx → ℕ → Idx) (x0 : Idx) (n : ℕ) :
    cofSeq g x0 (n + 1) = g (cofSeq g x0 n) n :=
  rfl

/-- Engelking 2.5.D.inverse-sequences-suffice (proof claim): a countable infinite directed set
contains a cofinal subset that is linearly ordered and order-isomorphic to the positive integers.
Stated for a partial order, since "similar to `ℕ`" needs antisymmetry, and for infinite index sets,
since a finite directed set has no cofinal chain of type `ℕ`. -/
theorem exists_strictMono_cofinal_of_countable_infinite_directed
    {Idx : Type v} [PartialOrder Idx] [IsDirected Idx (· ≤ ·)] [Countable Idx] [Infinite Idx]
    [NoMaxOrder Idx] :
    ∃ f : ℕ+ → Idx, StrictMono f ∧ ∀ σ : Idx, ∃ i : ℕ+, σ ≤ f i := by
  have : Nonempty Idx := Infinite.nonempty Idx
  obtain ⟨e, he⟩ := exists_surjective_nat Idx
  have step : ∀ x : Idx, ∀ n : ℕ, ∃ z, x < z ∧ e n ≤ z :=
    fun x n => exists_gt_upper x (e n)
  choose g hg using step
  have hmono : StrictMono (cofSeq g (e 0)) :=
    strictMono_nat_of_lt_succ fun n => by
      rw [cofSeq_succ]
      exact (hg _ n).1
  refine ⟨fun i : ℕ+ => cofSeq g (e 0) i, fun i j h => hmono ((PNat.coe_lt_coe i j).2 h), ?_⟩
  intro σ
  obtain ⟨n, hn⟩ := he σ
  refine ⟨⟨n + 1, Nat.succ_pos n⟩, ?_⟩
  show σ ≤ cofSeq g (e 0) (n + 1)
  rw [cofSeq_succ, ← hn]
  exact (hg _ n).2

/-- Auxiliary: restriction of an inverse system over `Idx` along a monotone `f : ℕ+ → Idx`, giving an
inverse sequence whose bonding maps are those of `S` between the points `f i`. -/
private def seqOf {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f) :
    InverseSystem ℕ+ (fun i => X (f i)) where
  bond i j := S.bond (f i) (f j)
  continuous_bond _ _ h := S.continuous_bond _ _ (hmono h)
  bond_comp _ _ _ hτ hρ := S.bond_comp _ _ _ (hmono hτ) (hmono hρ)
  bond_self σ := S.bond_self (f σ)
  directed := pnat_directed

/-- Auxiliary: for a thread `y` of the restricted sequence, the coordinates `y_k1`, `y_k2` push down to
a common value at any `ρ` lying below both `f k1` and `f k2`. -/
private theorem seq_key {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f)
    (y : (seqOf S f hmono).Limit) {ρ : Idx} {k1 k2 : ℕ+} (h1 : ρ ≤ f k1) (h2 : ρ ≤ f k2) :
    S.bond (f k1) ρ (y.1 k1) = S.bond (f k2) ρ (y.1 k2) := by
  have hstep : ∀ i m : ℕ+, i ≤ m → ρ ≤ f i → S.bond (f i) ρ (y.1 i) = S.bond (f m) ρ (y.1 m) := by
    intro i m him hi
    have hthr : S.bond (f m) (f i) (y.1 m) = y.1 i := y.2 m i him
    rw [← hthr]
    exact congrFun (S.bond_comp (f m) (f i) ρ hi (hmono him)) (y.1 m)
  calc S.bond (f k1) ρ (y.1 k1) = S.bond (f (max k1 k2)) ρ (y.1 (max k1 k2)) :=
        hstep k1 _ (le_max_left k1 k2) h1
    _ = S.bond (f k2) ρ (y.1 k2) := (hstep k2 _ (le_max_right k1 k2) h2).symm

/-- Auxiliary: restriction of a thread of `S` to the indices `f i`. -/
private def toSeqLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f) (x : S.Limit) :
    (seqOf S f hmono).Limit :=
  ⟨fun i => x.1 (f i), fun i j h => x.2 (f i) (f j) (hmono h)⟩

/-- Auxiliary: extension of a thread of the restricted sequence to all indices, using a cofinal choice
`c` with `σ ≤ f (c σ)`. -/
private def fromSeqLimit {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f)
    (c : Idx → ℕ+) (hc : ∀ σ, σ ≤ f (c σ)) (y : (seqOf S f hmono).Limit) : S.Limit :=
  ⟨fun σ => S.bond (f (c σ)) σ (y.1 (c σ)), fun σ ρ h => by
    have e1 : S.bond σ ρ (S.bond (f (c σ)) σ (y.1 (c σ))) = S.bond (f (c σ)) ρ (y.1 (c σ)) :=
      congrFun (S.bond_comp (f (c σ)) σ ρ h (hc σ)) (y.1 (c σ))
    exact e1.trans (seq_key S f hmono y (le_trans h (hc σ)) (hc ρ))⟩

/-- Auxiliary: the homeomorphism between the limit of `S` and the limit of its restriction to `f`. -/
private def seqHomeo {Idx : Type v} [Preorder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)]
    (S : InverseSystem Idx X) (f : ℕ+ → Idx) (hmono : Monotone f) (c : Idx → ℕ+)
    (hc : ∀ σ, σ ≤ f (c σ)) : S.Limit ≃ₜ (seqOf S f hmono).Limit where
  toFun := toSeqLimit S f hmono
  invFun := fromSeqLimit S f hmono c hc
  left_inv x := by
    apply Subtype.ext
    funext σ
    exact x.2 (f (c σ)) σ (hc σ)
  right_inv y := by
    apply Subtype.ext
    funext i
    exact (seq_key (ρ := f i) (k1 := c (f i)) (k2 := i) S f hmono y (hc (f i)) le_rfl).trans
      (congrFun (S.bond_self (f i)) (y.1 i))
  continuous_toFun :=
    Continuous.subtype_mk
      (continuous_pi fun i => (continuous_apply (f i)).comp continuous_subtypeVal)
      (fun x => (toSeqLimit S f hmono x).2)
  continuous_invFun :=
    Continuous.subtype_mk
      (continuous_pi fun σ =>
        (S.continuous_bond (f (c σ)) σ (hc σ)).comp ((continuous_apply (c σ)).comp continuous_subtypeVal))
      (fun y => (fromSeqLimit S f hmono c hc y).2)

/-- Engelking 2.5.D.inverse-sequences-suffice (first claim): for an inverse system over a countable
infinite directed set, there is an inverse sequence whose limit is homeomorphic to the limit of the
given system. The sequence is indexed by a cofinal increasing chain in the index set. -/
theorem exists_inverseSequence_limit_homeomorph
    {Idx : Type v} [PartialOrder Idx] [IsDirected Idx (· ≤ ·)] [Countable Idx] [Infinite Idx]
    [NoMaxOrder Idx] {X : Idx → Type u} [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    ∃ f : ℕ+ → Idx, StrictMono f ∧ (∀ σ : Idx, ∃ i : ℕ+, σ ≤ f i) ∧
      ∃ S' : InverseSequence (fun i => X (f i)), Nonempty (S.Limit ≃ₜ S'.Limit) := by
  obtain ⟨f, hf, hcof⟩ := exists_strictMono_cofinal_of_countable_infinite_directed (Idx := Idx)
  refine ⟨f, hf, hcof, seqOf S f hf.monotone, ?_⟩
  choose c hc using hcof
  exact ⟨seqHomeo S f hf.monotone c hc⟩

/-- Auxiliary: the sequence `S` reindexed along a monotone map `phi : ℕ+ → ℕ+`, with bonding maps
`π^{φ σ}_{φ ρ}`. -/
private def reindexSeq {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) : InverseSequence (fun i => X (phi i)) where
  bond i j := S.bond (phi i) (phi j)
  continuous_bond _ _ h := S.continuous_bond _ _ (hmono h)
  bond_comp _ _ _ hτ hρ := S.bond_comp _ _ _ (hmono hτ) (hmono hρ)
  bond_self σ := S.bond_self (phi σ)
  directed := pnat_directed

/-- Auxiliary: for a thread `y` of the reindexed sequence, the coordinates `y_i` push down to a common
value in the target index `k` once `k ≤ φ i`, moving up to any larger index. -/
private theorem reindex_step {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (y : ∀ i, X (phi i))
    (hy : ∀ σ ρ : ℕ+, ρ ≤ σ → S.bond (phi σ) (phi ρ) (y σ) = y ρ) {k i m : ℕ+}
    (hki : k ≤ phi i) (him : i ≤ m) :
    S.bond (phi i) k (y i) = S.bond (phi m) k (y m) := by
  rw [← hy m i him]
  exact congrFun (S.bond_comp (phi m) (phi i) k hki (hmono him)) (y m)

/-- Auxiliary: any two indices whose images lie above `k` push down to the same value at `k`. -/
private theorem reindex_key {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (y : ∀ i, X (phi i))
    (hy : ∀ σ ρ : ℕ+, ρ ≤ σ → S.bond (phi σ) (phi ρ) (y σ) = y ρ) {k i j : ℕ+}
    (hki : k ≤ phi i) (hkj : k ≤ phi j) :
    S.bond (phi i) k (y i) = S.bond (phi j) k (y j) :=
  (reindex_step S phi hmono y hy hki (le_max_left i j)).trans
    (reindex_step S phi hmono y hy hkj (le_max_right i j)).symm

/-- Auxiliary: restriction of a thread of `S` to the indices `φ i`. -/
private def toReindexed {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (x : S.Limit) :
    (reindexSeq S phi hmono).Limit :=
  ⟨fun i => x.1 (phi i), fun σ ρ h => x.2 (phi σ) (phi ρ) (hmono h)⟩

/-- Auxiliary: extension of a thread of the reindexed sequence to all indices, using a cofinal choice
`c` with `k ≤ φ (c k)`. -/
private def fromReindexed {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (c : ℕ+ → ℕ+) (hc : ∀ k, k ≤ phi (c k))
    (y : (reindexSeq S phi hmono).Limit) : S.Limit :=
  ⟨fun k => S.bond (phi (c k)) k (y.1 (c k)), fun σ ρ h => by
    have e1 : S.bond σ ρ (S.bond (phi (c σ)) σ (y.1 (c σ))) = S.bond (phi (c σ)) ρ (y.1 (c σ)) :=
      congrFun (S.bond_comp (phi (c σ)) σ ρ h (hc σ)) (y.1 (c σ))
    exact e1.trans (reindex_key S phi hmono y.1 y.2 (le_trans h (hc σ)) (hc ρ))⟩

/-- Auxiliary: the homeomorphism between the limit of `S` and the limit of its reindexing along `φ`. -/
private def reindexHomeo {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)] (S : InverseSequence X)
    (phi : ℕ+ → ℕ+) (hmono : Monotone phi) (c : ℕ+ → ℕ+) (hc : ∀ k, k ≤ phi (c k)) :
    S.Limit ≃ₜ (reindexSeq S phi hmono).Limit where
  toFun := toReindexed S phi hmono
  invFun := fromReindexed S phi hmono c hc
  left_inv x := by
    apply Subtype.ext
    funext k
    exact x.2 (phi (c k)) k (hc k)
  right_inv y := by
    apply Subtype.ext
    funext i
    exact (reindex_key (k := phi i) (i := c (phi i)) (j := i) S phi hmono y.1 y.2 (hc (phi i)) le_rfl).trans
      (congrFun (S.bond_self (phi i)) (y.1 i))
  continuous_toFun :=
    Continuous.subtype_mk
      (continuous_pi fun i => (continuous_apply (phi i)).comp continuous_subtypeVal)
      (fun x => (toReindexed S phi hmono x).2)
  continuous_invFun :=
    Continuous.subtype_mk
      (continuous_pi fun k =>
        (S.continuous_bond (phi (c k)) k (hc k)).comp ((continuous_apply (c k)).comp continuous_subtypeVal))
      (fun y => (fromReindexed S phi hmono c hc y).2)

/-- Engelking 2.5.D.inverse-sequences-suffice (second claim): any mapping of an inverse sequence to
another inverse sequence can be replaced by a mapping whose index map is the identity on `ℕ+`. The
source sequence is reindexed along the original index map, and the limit mapping is unchanged under
the induced homeomorphism of the limits. -/
theorem exists_mapping_phi_eq_id
    {X : ℕ+ → Type u} [∀ i, TopologicalSpace (X i)]
    {Y : ℕ+ → Type w} [∀ i, TopologicalSpace (Y i)]
    (S : InverseSequence X) (T : InverseSequence Y) (F : InverseSystem.Mapping S T) :
    ∃ S' : InverseSequence (fun i => X (F.phi i)),
      ∃ G : InverseSystem.Mapping S' T, G.phi = id ∧
        ∃ h : S.Limit ≃ₜ S'.Limit, ∀ x : S.Limit, G.limitMap (h x) = F.limitMap x := by
  choose c hc using F.phi_cofinal
  refine ⟨reindexSeq S F.phi F.phi_mono,
    ⟨id, monotone_id, fun σ => ⟨σ, le_rfl⟩, F.f, F.f_cont, fun σ' ρ' h => F.comm σ' ρ' h⟩,
    rfl, reindexHomeo S F.phi F.phi_mono c hc, fun x => rfl⟩

end Engelking

end I2_5_D_inverse_sequences_suffice

section I2_5_D_countable_cofinal_linear

open Set Topology

namespace Engelking

universe u

/-- In a directed set without a maximum, any two elements have a strictly larger common upper bound. -/
private lemma exists_gt_ge_pair {D : Type u} [Preorder D] [IsDirected D (· ≤ ·)] [NoMaxOrder D] (a x : D) :
    ∃ b : D, a < b ∧ x ≤ b := by
  obtain ⟨u, hau, hxu⟩ := exists_ge_ge a x
  obtain ⟨b, hub⟩ := exists_gt u
  exact ⟨b, lt_of_le_of_lt hau hub, hxu.trans hub.le⟩

/-- Engelking 2.5.D.countable-cofinal-linear. A countably infinite directed set `D` contains a cofinal subset
`C` which is linearly ordered by `≤` and order-isomorphic to the positive integers `ℕ+`.
Erratum (D3): the literal statement with "countable" read as "finite or countably infinite" is false, since a
finite directed set has no infinite subset. The intended claim, for countably infinite `D`, is formalized here
(`Infinite D`). -/
theorem exists_cofinal_isChain_orderIso_pnat (D : Type u) [Preorder D] [IsDirected D (· ≤ ·)]
    [Countable D] [Infinite D] [NoMaxOrder D] :
    ∃ C : Set D, IsChain (· ≤ ·) C ∧ (∀ d : D, ∃ c ∈ C, d ≤ c) ∧ Nonempty (C ≃o ℕ+) := by
  have : Nonempty D := Infinite.nonempty D
  obtain ⟨f, hf⟩ := exists_surjective_nat D
  -- Build a strictly increasing sequence `c` that dominates the enumeration `f`.
  have hnext : ∀ a x : D, ∃ b : D, a < b ∧ x ≤ b := fun a x => exists_gt_ge_pair a x
  choose next hnext1 hnext2 using hnext
  let c : ℕ → D := fun n => Nat.rec (motive := fun _ => D) (f 0) (fun k a => next a (f (k + 1))) n
  have hc_succ : ∀ k, c (k + 1) = next (c k) (f (k + 1)) := fun k => rfl
  have hstep : ∀ k, c k < c (k + 1) := fun k => by
    rw [hc_succ]
    exact hnext1 _ _
  have hmono : StrictMono c := strictMono_nat_of_lt_succ hstep
  have hfc : ∀ k, f k ≤ c k := by
    intro k
    cases k with
    | zero => exact le_rfl
    | succ k =>
      rw [hc_succ]
      exact hnext2 _ _
  -- Reindex the sequence by the positive integers.
  let g : ℕ+ → D := fun n => c (n : ℕ)
  have hg : StrictMono g := fun a b h => hmono (by exact_mod_cast h)
  have hcof : ∀ d : D, ∃ x ∈ Set.range g, d ≤ x := by
    intro d
    obtain ⟨k, rfl⟩ := hf d
    refine ⟨g ⟨k + 1, Nat.succ_pos k⟩, ⟨⟨k + 1, Nat.succ_pos k⟩, rfl⟩, ?_⟩
    exact (hfc k).trans (hmono.monotone (Nat.le_succ k))
  refine ⟨Set.range g, hg.monotone.isChain_range, hcof, ?_⟩
  let emb : ℕ+ ↪o Set.range g :=
    OrderEmbedding.ofStrictMono (fun n => (⟨g n, n, rfl⟩ : Set.range g)) (fun a b h => hg h)
  have hsurj : Function.Surjective emb := by
    rintro ⟨x, n, hn⟩
    exact ⟨n, Subtype.ext hn⟩
  exact ⟨(OrderIso.ofSurjective emb hsurj).symm⟩

end Engelking

end I2_5_D_countable_cofinal_linear

section I2_5_D_projection_of_limit

open Set Topology

namespace Engelking

universe u v

/-- Engelking 2.5.D.projection-of-limit. For an inverse system `S` of topological spaces, every projection
`π_σ : lim S → X_σ` of the limit to a coordinate space is continuous. -/
theorem forall_continuous_limProj {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    ∀ σ : Idx, Continuous (S.limProj σ) :=
  fun σ => InverseSystem.continuous_limProj S σ

/-- Engelking 2.5.D.projection-of-limit. For an inverse system `S` and indices `ρ ≤ σ`, the projections of
the limit satisfy `π_ρ = π^σ_ρ ∘ π_σ`, where `π^σ_ρ` is the bonding mapping. -/
theorem bond_comp_limProj_of_le {Idx : Type v} [Preorder Idx] {X : Idx → Type u}
    [∀ σ, TopologicalSpace (X σ)] (S : InverseSystem Idx X) :
    ∀ σ ρ : Idx, ρ ≤ σ → S.bond σ ρ ∘ S.limProj σ = S.limProj ρ :=
  fun _ _ h => InverseSystem.bond_comp_limProj S h

end Engelking

end I2_5_D_projection_of_limit

section I2_5_D_remark_Frechet

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.5.D.remark-Frechet (cited from Exercise 3.3.E(b), not proved here). The limit of an
inverse sequence of Fréchet spaces need not be a sequential space: there is an inverse sequence of
Fréchet spaces whose limit is not sequential. -/
def Cited.not_sequential_limit_of_frechet_inverseSequence : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsFrechetSpace (X i)) → IsSequentialSpace S.Limit

end Engelking

end I2_5_D_remark_Frechet

section I2_5_D_remark_normality

open Set Topology

namespace Engelking

universe u v w

/-! ### Auxiliary material: `S → ℕ` with `S` uncountable is not normal (Stone's argument).

For a set `S` of indices, the sets `A_i` below consist of the points of `S → ℕ` in which every value `j ≠ i`
is taken at most once. They are closed and, when `S` is uncountable, disjoint. Given an open `U ⊇ A_1`
we build finite sets `F_n` and points `x_n ∈ A_1` by recursion, and produce a point `z ∈ A_2` lying in the
closure of `U`. -/

section StoneCore

variable {S : Type w}

private def stoneA (i : ℕ) : Set (S → ℕ) :=
  {x | ∀ j : ℕ, j ≠ i → ∀ s t : S, x s = j → x t = j → s = t}

private theorem mem_stoneA {i : ℕ} {x : S → ℕ} :
    x ∈ stoneA (S := S) i ↔ ∀ j : ℕ, j ≠ i → ∀ s t : S, x s = j → x t = j → s = t :=
  Iff.rfl

private theorem isClosed_stoneA (i : ℕ) : IsClosed (stoneA (S := S) i) := by
  have key : ∀ (j : ℕ) (s t : S), IsClosed {x : S → ℕ | x s = j → x t = j → s = t} := by
    intro j s t
    by_cases hst : s = t
    · have hset : {x : S → ℕ | x s = j → x t = j → s = t} = Set.univ := by
        ext x
        simp [hst]
      rw [hset]
      exact isClosed_univ
    · have hset : {x : S → ℕ | x s = j → x t = j → s = t} =
          (((fun x : S → ℕ => x s) ⁻¹' {j}) ∩ ((fun x : S → ℕ => x t) ⁻¹' {j}))ᶜ := by
        ext x
        by_cases h1 : x s = j <;> by_cases h2 : x t = j <;> simp [h1, h2, hst]
      have hopen : IsOpen (((fun x : S → ℕ => x s) ⁻¹' {j}) ∩ ((fun x : S → ℕ => x t) ⁻¹' {j})) :=
        ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply s)).inter
          ((isOpen_discrete ({j} : Set ℕ)).preimage (continuous_apply t))
      rw [hset]
      exact hopen.isClosed_compl
  have hset : stoneA (S := S) i =
      ⋂ j : ℕ, ⋂ (_ : j ≠ i), ⋂ s : S, ⋂ t : S, {x : S → ℕ | x s = j → x t = j → s = t} := by
    ext x
    simp [stoneA]
  rw [hset]
  exact isClosed_iInter fun j => isClosed_iInter fun _ => isClosed_iInter fun s =>
    isClosed_iInter fun t => key j s t

private theorem disjoint_stoneA (hS : ¬ Countable S) : stoneA (S := S) 1 ∩ stoneA 2 = ∅ := by
  ext x
  simp only [Set.mem_inter_iff, Set.mem_empty_iff_false, iff_false]
  rintro ⟨h1, h2⟩
  rw [mem_stoneA] at h1 h2
  apply hS
  refine Function.Injective.countable (f := x) ?_
  intro s t hst
  by_contra hne
  by_cases hj : x s = 1
  · exact hne (h2 1 (by norm_num) s t hj (hst.symm.trans hj))
  · exact hne (h1 (x s) hj s t rfl hst.symm)

/-- Auxiliary: an injective-on-`G` map `S → ℕ` for a finite `G`. -/
private theorem exists_injOn_nat (G : Finset S) : ∃ e : S → ℕ, Set.InjOn e (G : Set S) := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat G
  refine ⟨fun s => if h : s ∈ G then f ⟨s, h⟩ else 0, ?_⟩
  intro a ha b hb hab
  have ha' : a ∈ G := ha
  have hb' : b ∈ G := hb
  simp only [ha', hb', ↓reduceDIte] at hab
  exact congrArg Subtype.val (hf hab)

private noncomputable def injNat (G : Finset S) : S → ℕ :=
  Classical.choose (exists_injOn_nat G)

private theorem injOn_injNat (G : Finset S) : Set.InjOn (injNat G) (G : Set S) :=
  Classical.choose_spec (exists_injOn_nat G)

/-- Auxiliary: extend `g` (injective on `F`) to `G` by giving the new points fresh values. -/
private noncomputable def extG [DecidableEq S] (F G : Finset S) (g : S → ℕ) : S → ℕ :=
  fun s => if s ∈ F then g s else (F.sup g + 1) + injNat G s

private theorem injOn_extG [DecidableEq S] {F G : Finset S} {g : S → ℕ} (hg : Set.InjOn g (F : Set S)) :
    Set.InjOn (extG F G g) (G : Set S) := by
  intro a ha b hb hab
  have ha' : a ∈ G := ha
  have hb' : b ∈ G := hb
  by_cases haF : a ∈ F <;> by_cases hbF : b ∈ F
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    exact hg haF hbF hab
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    have h1 : g a ≤ F.sup g := Finset.le_sup haF
    exfalso
    omega
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    have h1 : g b ≤ F.sup g := Finset.le_sup hbF
    exfalso
    omega
  · simp only [extG, haF, hbF, ↓reduceIte] at hab
    exact injOn_injNat G ha' hb' (by omega)

/-- Auxiliary: the value used to build `x_n` from `(F_n, g_n)`. -/
private def xof [DecidableEq S] (F : Finset S) (g : S → ℕ) : S → ℕ :=
  fun s => if s ∈ F then g s else 1

/-- Auxiliary: the recursion producing `(F_n, g_n)`. -/
private noncomputable def stState [DecidableEq S] (cyl : (S → ℕ) → Finset S) :
    ℕ → Finset S × (S → ℕ)
  | 0 => (∅, fun _ => 0)
  | n + 1 =>
    let G := (stState cyl n).1 ∪ cyl (xof (stState cyl n).1 (stState cyl n).2)
    (G, extG (stState cyl n).1 G (stState cyl n).2)

private theorem stF_succ_sub [DecidableEq S] (cyl : (S → ℕ) → Finset S) (n : ℕ) :
    (stState cyl n).1 ⊆ (stState cyl (n + 1)).1 :=
  fun _ hs => Finset.mem_union_left _ hs

private theorem stF_mono_I2_5_D_remark_normality [DecidableEq S] (cyl : (S → ℕ) → Finset S) {n m : ℕ} (h : n ≤ m) :
    (stState cyl n).1 ⊆ (stState cyl m).1 := by
  induction h with
  | refl => exact Finset.Subset.refl _
  | step _ ih => exact ih.trans (stF_succ_sub cyl _)

private theorem stG_agree [DecidableEq S] (cyl : (S → ℕ) → Finset S) {n : ℕ} {s : S}
    (hs : s ∈ (stState cyl n).1) : (stState cyl (n + 1)).2 s = (stState cyl n).2 s := by
  show (if s ∈ (stState cyl n).1 then (stState cyl n).2 s else _) = _
  simp only [hs, ↓reduceIte]

private theorem stG_agree_mono [DecidableEq S] (cyl : (S → ℕ) → Finset S) {n m : ℕ} (h : n ≤ m)
    {s : S} (hs : s ∈ (stState cyl n).1) : (stState cyl m).2 s = (stState cyl n).2 s := by
  induction h with
  | refl => rfl
  | step hle ih =>
    rw [stG_agree cyl (stF_mono_I2_5_D_remark_normality cyl hle hs)]
    exact ih

private theorem stInj [DecidableEq S] (cyl : (S → ℕ) → Finset S) (n : ℕ) :
    Set.InjOn (stState cyl n).2 ((stState cyl n).1 : Set S) := by
  induction n with
  | zero =>
    intro a ha
    simp [stState] at ha
  | succ n ih => exact injOn_extG ih

private theorem xof_mem [DecidableEq S] (cyl : (S → ℕ) → Finset S) (n : ℕ) :
    xof (stState cyl n).1 (stState cyl n).2 ∈ stoneA (S := S) 1 := by
  rw [mem_stoneA]
  intro j hj s t hs ht
  unfold xof at hs ht
  by_cases hsF : s ∈ (stState cyl n).1
  · by_cases htF : t ∈ (stState cyl n).1
    · simp only [hsF, htF, ↓reduceIte] at hs ht
      exact stInj cyl n hsF htF (hs.trans ht.symm)
    · simp only [hsF, htF, ↓reduceIte] at hs ht
      exact (hj ht.symm).elim
  · simp only [hsF, ↓reduceIte] at hs
    exact (hj hs.symm).elim

/-- Core of Stone's argument: for an open `U ⊇ A_1`, the closure of `U` meets `A_2`. -/
private theorem stone_core [DecidableEq S] (U : Set (S → ℕ)) (hU : IsOpen U)
    (hA : stoneA (S := S) 1 ⊆ U) :
    ∃ z ∈ stoneA (S := S) 2, z ∈ closure U := by
  classical
  have hcyl : ∀ x : S → ℕ, ∃ G : Finset S, x ∈ U →
      ∀ y : S → ℕ, (∀ s ∈ G, y s = x s) → y ∈ U := by
    intro x
    by_cases hx : x ∈ U
    · obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 hU x hx
      refine ⟨I, fun _ => ?_⟩
      intro y hy
      apply hsub
      rw [Set.mem_pi]
      intro s hs
      have hs' : s ∈ I := hs
      rw [hy s hs']
      exact (hu s hs').2
    · exact ⟨∅, fun h => absurd h hx⟩
  choose cyl hcyl using hcyl
  have hx1 : ∀ n, xof (stState cyl n).1 (stState cyl n).2 ∈ U :=
    fun n => hA (xof_mem cyl n)
  obtain ⟨z, hzF, hzO⟩ : ∃ z : S → ℕ,
      (∀ n s, s ∈ (stState cyl n).1 → z s = (stState cyl n).2 s) ∧
      (∀ s, (¬ ∃ n, s ∈ (stState cyl n).1) → z s = 2) := by
    refine ⟨fun s => if h : ∃ n, s ∈ (stState cyl n).1
        then (stState cyl (Classical.choose h)).2 s else 2, ?_, ?_⟩
    · intro n s hs
      have h : ∃ n, s ∈ (stState cyl n).1 := ⟨n, hs⟩
      show (if h : ∃ n, s ∈ (stState cyl n).1
        then (stState cyl (Classical.choose h)).2 s else 2) = _
      simp only [h, ↓reduceDIte]
      have hk := Classical.choose_spec h
      have e1 := stG_agree_mono cyl (le_max_left (Classical.choose h) n) hk
      have e2 := stG_agree_mono cyl (le_max_right (Classical.choose h) n) hs
      exact e1.symm.trans e2
    · intro s hs
      show (if h : ∃ n, s ∈ (stState cyl n).1
        then (stState cyl (Classical.choose h)).2 s else 2) = 2
      simp only [hs, ↓reduceDIte]
  have hzA2 : z ∈ stoneA (S := S) 2 := by
    rw [mem_stoneA]
    intro j hj s t hs ht
    by_cases hsE : ∃ n, s ∈ (stState cyl n).1
    · by_cases htE : ∃ n, t ∈ (stState cyl n).1
      · obtain ⟨n, hn⟩ := hsE
        obtain ⟨m, hm⟩ := htE
        have hsN : s ∈ (stState cyl (max n m)).1 := stF_mono_I2_5_D_remark_normality cyl (le_max_left n m) hn
        have htN : t ∈ (stState cyl (max n m)).1 := stF_mono_I2_5_D_remark_normality cyl (le_max_right n m) hm
        rw [hzF _ s hsN] at hs
        rw [hzF _ t htN] at ht
        exact stInj cyl (max n m) hsN htN (hs.trans ht.symm)
      · rw [hzO t htE] at ht
        exact absurd ht.symm hj
    · rw [hzO s hsE] at hs
      exact absurd hs.symm hj
  have hzcl : z ∈ closure U := by
    rw [mem_closure_iff]
    intro o ho hzo
    obtain ⟨I, u, hu, hsub⟩ := isOpen_pi_iff.1 ho z hzo
    have hev : ∀ᶠ N in Filter.atTop, ∀ s ∈ I,
        (∃ n, s ∈ (stState cyl n).1) → s ∈ (stState cyl N).1 := by
      rw [Filter.eventually_all_finset I]
      intro s _
      by_cases hsE : ∃ n, s ∈ (stState cyl n).1
      · obtain ⟨n, hn⟩ := hsE
        exact Filter.eventually_atTop.2 ⟨n, fun N hN _ => stF_mono_I2_5_D_remark_normality cyl hN hn⟩
      · exact Filter.Eventually.of_forall fun N hN => absurd hN hsE
    obtain ⟨N, hN⟩ := hev.exists
    let y : S → ℕ := fun s =>
      if s ∈ (stState cyl (N + 1)).1 then xof (stState cyl N).1 (stState cyl N).2 s else 2
    have hyU : y ∈ U := by
      apply hcyl (xof (stState cyl N).1 (stState cyl N).2) (hx1 N) y
      intro s hs
      have hs' : s ∈ (stState cyl (N + 1)).1 := Finset.mem_union_right _ hs
      simp only [y, hs', ↓reduceIte]
    have hyO : y ∈ (I : Set S).pi u := by
      rw [Set.mem_pi]
      intro s hs
      have hs' : s ∈ I := hs
      have hyz : y s = z s := by
        by_cases hsE : ∃ n, s ∈ (stState cyl n).1
        · have hsN := hN s hs' hsE
          rw [hzF N s hsN]
          have hmem : s ∈ (stState cyl (N + 1)).1 := Finset.mem_union_left _ hsN
          simp only [y, hmem, xof, hsN, ↓reduceIte]
        · rw [hzO s hsE]
          have hnot : s ∉ (stState cyl (N + 1)).1 := fun h => hsE ⟨N + 1, h⟩
          simp only [y, hnot, ↓reduceIte]
      rw [hyz]
      exact (hu s hs').2
    exact ⟨y, hsub hyO, hyU⟩
  exact ⟨z, hzA2, hzcl⟩

/-- Stone's argument: for an uncountable index set `S`, `S → ℕ` does not have the separation property
of normal spaces. -/
private theorem not_sep_pi [DecidableEq S] (hS : ¬ Countable S) :
    ¬ (∀ A B : Set (S → ℕ), IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ U V : Set (S → ℕ), IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅) := by
  intro hsep
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    hsep _ _ (isClosed_stoneA 1) (isClosed_stoneA 2) (disjoint_stoneA hS)
  obtain ⟨z, hzA2, hzcl⟩ := stone_core U hU hAU
  obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.1 hzcl V hV (hBV hzA2)
  have hw : w ∈ U ∩ V := ⟨hwU, hwV⟩
  rw [hUV] at hw
  simp at hw

end StoneCore

/-- Transport of the separation property along a homeomorphism. -/
private theorem sep_of_homeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y)
    (h : ∀ A B : Set X, IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅) :
    ∀ A B : Set Y, IsClosed A → IsClosed B → A ∩ B = ∅ →
      ∃ U V : Set Y, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ U ∩ V = ∅ := by
  intro A B hA hB hAB
  have hAB' : e ⁻¹' A ∩ e ⁻¹' B = ∅ := by
    rw [← Set.preimage_inter, hAB, Set.preimage_empty]
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    h (e ⁻¹' A) (e ⁻¹' B) (hA.preimage e.continuous) (hB.preimage e.continuous) hAB'
  refine ⟨e.symm ⁻¹' U, e.symm ⁻¹' V, hU.preimage e.symm.continuous,
    hV.preimage e.symm.continuous, ?_, ?_, ?_⟩
  · intro y hy
    show e.symm y ∈ U
    apply hAU
    show e (e.symm y) ∈ A
    rw [e.apply_symm_apply]
    exact hy
  · intro y hy
    show e.symm y ∈ V
    apply hBV
    show e (e.symm y) ∈ B
    rw [e.apply_symm_apply]
    exact hy
  · rw [← Set.preimage_inter, hUV, Set.preimage_empty]

/-! ### The inverse system witnessing the failure of the universal statement

The index set is `ULift (Finset ℝ)` (finite subsets of `ℝ`, ordered by inclusion), and the space at a finite
set `σ` is the finite product `∏_{s∈σ} ℕ`. Its limit is homeomorphic to `ℕ^ℝ`, which is not normal. -/

open scoped Classical in
private noncomputable def rmkBond (σ ρ : ULift.{v} (Finset ℝ))
    (x : ∀ _ : σ.down, ULift.{u} ℕ) : ∀ _ : ρ.down, ULift.{u} ℕ :=
  fun s => if h : s.1 ∈ σ.down then x ⟨s.1, h⟩ else ULift.up 0

private abbrev rmkFiber (σ : ULift.{v} (Finset ℝ)) : Type u := ∀ _ : σ.down, ULift.{u} ℕ

private theorem rmkBond_apply {σ ρ : ULift.{v} (Finset ℝ)} (x : rmkFiber σ) (s : ρ.down)
    (hs : s.1 ∈ σ.down) : rmkBond σ ρ x s = x ⟨s.1, hs⟩ := by
  unfold rmkBond
  simp only [hs, ↓reduceDIte]

open scoped Classical in
private noncomputable def rmkSys : InverseSystem (ULift.{v} (Finset ℝ)) rmkFiber where
  bond := rmkBond
  continuous_bond := by
    intro σ ρ h
    have h' : ρ.down ⊆ σ.down := h
    apply continuous_pi
    intro s
    have hs : s.1 ∈ σ.down := h' s.2
    have key : (fun x : rmkFiber σ => rmkBond σ ρ x s) = fun x => x ⟨s.1, hs⟩ := by
      funext x
      exact rmkBond_apply x s hs
    rw [key]
    exact continuous_apply _
  bond_comp := by
    intro σ ρ τ hτρ hρσ
    have h1 : τ.down ⊆ ρ.down := hτρ
    have h2 : ρ.down ⊆ σ.down := hρσ
    funext x s
    have hρ : s.1 ∈ ρ.down := h1 s.2
    have hσ : s.1 ∈ σ.down := h2 hρ
    show rmkBond ρ τ (rmkBond σ ρ x) s = rmkBond σ τ x s
    rw [rmkBond_apply _ s hρ]
    exact (rmkBond_apply x ⟨s.1, hρ⟩ hσ).trans (rmkBond_apply x s hσ).symm
  bond_self := by
    intro σ
    funext x s
    show rmkBond σ σ x s = x s
    exact rmkBond_apply x s s.2
  directed := by
    intro σ ρ
    exact ⟨ULift.up (σ.down ∪ ρ.down), Finset.subset_union_left, Finset.subset_union_right⟩

private theorem rmkFiber_perfectlyNormal (σ : ULift.{v} (Finset ℝ)) :
    IsPerfectlyNormal (rmkFiber.{u, v} σ) :=
  isPerfectlyNormal_iff.2 ⟨inferInstance, inferInstance⟩

private noncomputable def rmkToFun (x : rmkSys.Limit) : ℝ → ULift.{u} ℕ :=
  fun s => x.1 (ULift.up.{v} {s}) ⟨s, Finset.mem_singleton_self s⟩

private noncomputable def rmkInv (y : ℝ → ULift.{u} ℕ) : rmkSys.Limit :=
  ⟨fun σ s => y s.1, by
    intro σ ρ hle
    funext s
    have h' : ρ.down ⊆ σ.down := hle
    exact rmkBond_apply (fun t => y t.1) s (h' s.2)⟩

private noncomputable def rmkHomeo : rmkSys.Limit ≃ₜ (ℝ → ULift.{u} ℕ) where
  toFun := rmkToFun
  invFun := rmkInv
  left_inv x := by
    apply Subtype.ext
    funext σ s
    have hle : (ULift.up.{v} ({s.1} : Finset ℝ)) ≤ σ :=
      (Finset.singleton_subset_iff.2 s.2 : ({s.1} : Finset ℝ) ⊆ σ.down)
    have hth := congrFun (x.2 σ (ULift.up.{v} {s.1}) hle) ⟨s.1, Finset.mem_singleton_self _⟩
    have key : rmkBond σ (ULift.up.{v} {s.1}) (x.1 σ) ⟨s.1, Finset.mem_singleton_self _⟩ = x.1 σ s :=
      rmkBond_apply (x.1 σ) ⟨s.1, Finset.mem_singleton_self _⟩ s.2
    exact hth.symm.trans key
  right_inv y := by
    funext s
    rfl
  continuous_toFun := by
    refine continuous_pi fun s => ?_
    show Continuous fun x : rmkSys.Limit => x.1 (ULift.up.{v} {s}) ⟨s, Finset.mem_singleton_self s⟩
    have h1 : Continuous fun x : rmkSys.Limit => x.1 (ULift.up.{v} {s}) :=
      (continuous_apply _).comp continuous_subtypeVal
    exact (continuous_apply
      (⟨s, Finset.mem_singleton_self s⟩ : ↥(ULift.up.{v} ({s} : Finset ℝ)).down)).comp h1
  continuous_invFun :=
    Continuous.subtype_mk (continuous_pi fun σ => continuous_pi fun s => continuous_apply s.1) _

/-- Engelking 2.5.D.remark-normality. The limit of an inverse system (indexed by an arbitrary directed
set, not only by the positive integers) of perfectly normal spaces need not be normal: the universal
statement "every such limit is normal" is false. This follows from the example of 2.5.3 together with
2.3.E(a). -/
theorem not_forall_isNormalSpace_limit_of_isPerfectlyNormal :
    ¬ ∀ (Idx : Type v) [Preorder Idx] (X : Idx → Type u) [∀ σ, TopologicalSpace (X σ)]
      (S : InverseSystem Idx X),
      (∀ σ, IsPerfectlyNormal (X σ)) → IsNormalSpace S.Limit := by
  intro h
  have hNL := h (ULift.{v} (Finset ℝ)) rmkFiber rmkSys rmkFiber_perfectlyNormal
  unfold IsNormalSpace at hNL
  obtain ⟨-, hsepL⟩ := hNL
  have hS : ¬ Countable ℝ := fun hc => Cardinal.not_countable_real (Set.countable_univ_iff.2 hc)
  have e1 : rmkSys.Limit ≃ₜ (ℝ → ℕ) :=
    rmkHomeo.trans (Homeomorph.piCongrRight fun _ => Homeomorph.ulift)
  exact not_sep_pi hS (sep_of_homeomorph e1 hsepL)

/-- Engelking 2.5.D.remark-normality (cited from Problem 2.7.16(b), not proved here). The limit of an
inverse sequence of perfectly normal spaces is perfectly normal. -/
def Cited.perfectlyNormal_limit_of_inverseSequence : Prop :=
  ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsPerfectlyNormal (X i)) → IsPerfectlyNormal S.Limit

/-- Engelking 2.5.D.remark-normality (cited from the remark to Problem 2.7.16, not proved here). The
analogous statement for normal spaces fails: the limit of an inverse sequence of normal spaces need
not be normal. -/
def Cited.not_normal_limit_of_normal_inverseSequence : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsNormalSpace (X i)) → IsNormalSpace S.Limit

/-- Engelking 2.5.D.remark-normality (cited from the remark to Problem 2.7.16, not proved here). The
analogous statement for hereditarily normal spaces fails: the limit of an inverse sequence of
hereditarily normal spaces need not be hereditarily normal. -/
def Cited.not_hereditarilyNormal_limit_of_hereditarilyNormal_inverseSequence : Prop :=
  ¬ ∀ (X : ℕ+ → Type u) [∀ i, TopologicalSpace (X i)] (S : InverseSequence X),
    (∀ i, IsHereditarilyNormal (X i)) → IsHereditarilyNormal S.Limit

end Engelking

end I2_5_D_remark_normality

section I2_6_1

open Set Topology

namespace Engelking

universe u

/-- Characterisation of formula (1) by `ε`-approximation: `f` is a uniform limit of a sequence in `A`
iff for every `ε > 0` some `g ∈ A` lies within `ε` of `f` everywhere. The forward direction picks
the `k`-th term of the sequence; the backward direction builds the sequence from `1/(n+1)`-approximants
(the diagonal choice of the book's step (6)). -/
private theorem mem_uniformClosure_iff' {X : Type*} [TopologicalSpace X] {A : Set C(X, ℝ)} {f : C(X, ℝ)} :
    f ∈ uniformClosure A ↔ ∀ ε : ℝ, 0 < ε → ∃ g ∈ A, ∀ x, |f x - g x| < ε := by
  constructor
  · rintro ⟨fi, hA, hlim⟩ ε hε
    obtain ⟨k, hk⟩ := hlim ε hε
    exact ⟨fi k, hA k, fun x => hk x k le_rfl⟩
  · intro h
    choose g hgA hg using fun n : ℕ => h (1 / ((n : ℝ) + 1)) (by positivity)
    refine ⟨g, hgA, ?_⟩
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun x i hi => ?_⟩
    have hNi : (N : ℝ) ≤ i := by exact_mod_cast hi
    have hle : (1 : ℝ) / ((i : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact ((hg i x).trans_le hle).trans hN

/-- Every set is contained in its uniform closure: use the constant sequence. -/
private theorem subset_uniformClosure' {X : Type*} [TopologicalSpace X] (A : Set C(X, ℝ)) : A ⊆ uniformClosure A :=
  fun f hf => mem_uniformClosure_iff'.2 fun ε hε => ⟨f, hf, fun x => by simp [hε]⟩

/-- Formula (2): the closure is monotone. -/
private theorem uniformClosure_mono' {X : Type*} [TopologicalSpace X] {A B : Set C(X, ℝ)} (h : A ⊆ B) :
    uniformClosure A ⊆ uniformClosure B := fun f hf =>
  mem_uniformClosure_iff'.2 fun ε hε => by
    obtain ⟨g, hg, hfg⟩ := mem_uniformClosure_iff'.1 hf ε hε
    exact ⟨g, h hg, hfg⟩

/-- Engelking 2.6.1. The uniform closure operator on `ℝ^X` (the closure given by uniform limits of
sequences, formula (1)) satisfies the closure-operator axioms (CO1)–(CO4). -/
theorem uniformClosure_closureOpAxioms {X : Type u} [TopologicalSpace X] :
    ClosureOpAxioms (uniformClosure : Set C(X, ℝ) → Set C(X, ℝ)) := by
  refine ⟨?_, fun A => subset_uniformClosure' A, ?_, ?_⟩
  · -- (CO1): the empty set has no sequence in it, so nothing is a limit of one.
    ext f
    simp only [Set.mem_empty_iff_false, iff_false]
    intro hf
    obtain ⟨g, hg, -⟩ := mem_uniformClosure_iff'.1 hf 1 one_pos
    simp at hg
  · -- (CO3), first the easy inclusion and then the subsequence argument of the book.
    intro A B
    apply Set.Subset.antisymm
    · intro f hf
      by_contra hnot
      have h1 : ¬ ∀ ε : ℝ, 0 < ε → ∃ g ∈ A, ∀ x, |f x - g x| < ε :=
        fun h => hnot (Or.inl (mem_uniformClosure_iff'.2 h))
      have h2 : ¬ ∀ ε : ℝ, 0 < ε → ∃ g ∈ B, ∀ x, |f x - g x| < ε :=
        fun h => hnot (Or.inr (mem_uniformClosure_iff'.2 h))
      simp only [not_forall, not_exists, not_and, not_lt, exists_prop] at h1 h2
      obtain ⟨ε₁, hε₁, h₁⟩ := h1
      obtain ⟨ε₂, hε₂, h₂⟩ := h2
      obtain ⟨g, hg, hfg⟩ := mem_uniformClosure_iff'.1 hf (min ε₁ ε₂) (lt_min hε₁ hε₂)
      rcases hg with hgA | hgB
      · obtain ⟨x, hx⟩ := h₁ g hgA
        have h3 := hfg x
        have h4 := min_le_left ε₁ ε₂
        linarith
      · obtain ⟨x, hx⟩ := h₂ g hgB
        have h3 := hfg x
        have h4 := min_le_right ε₁ ε₂
        linarith
    · rintro f (hf | hf)
      · exact uniformClosure_mono' Set.subset_union_left hf
      · exact uniformClosure_mono' Set.subset_union_right hf
  · -- (CO4), the book's step (4): a closure point of the closure is approximated by points
    -- of the closure, which are in turn approximated by points of `A`.
    intro A
    apply Set.Subset.antisymm
    · intro f hf
      refine mem_uniformClosure_iff'.2 fun ε hε => ?_
      obtain ⟨g, hg, hfg⟩ := mem_uniformClosure_iff'.1 hf (ε / 2) (by linarith)
      obtain ⟨k, hk, hgk⟩ := mem_uniformClosure_iff'.1 hg (ε / 2) (by linarith)
      refine ⟨k, hk, fun x => ?_⟩
      have h3 := abs_sub_le (f x) (g x) (k x)
      linarith [hfg x, hgk x]
    · exact subset_uniformClosure' _

end Engelking

end I2_6_1

section I2_6_10

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The coordinate exchange `(∀ s, X → Y s) ≃ₜ (X → ∀ s, Y s)`, as a homeomorphism of product spaces. -/
private def piCommHomeo {S : Type u} (X : Type u) (Y : S → Type u) [∀ s, TopologicalSpace (Y s)] :
    (∀ s, X → Y s) ≃ₜ (X → ∀ s, Y s) where
  toEquiv := Equiv.piComm (fun s (_ : X) => Y s)
  continuous_toFun := continuous_pi fun x => continuous_pi fun s =>
    (continuous_apply x).comp (continuous_apply s)
  continuous_invFun := continuous_pi fun s => continuous_pi fun x =>
    (continuous_apply s).comp (continuous_apply x)

/-- Engelking 2.6.10. For a space `X` and a family `(Y_s)_{s ∈ S}` of spaces, the diagonal map
`Δ`, which sends a family of continuous maps `f_s : X → Y_s` to the map `x ↦ (f_s x)_s`, is a
homeomorphism from `∏_s Y_s^X` (each factor with the topology of pointwise convergence) onto
`(∏_s Y_s)^X` (with the topology of pointwise convergence). -/
theorem isHomeomorph_diagonal_pointwise {S : Type u} {Y : S → Type u} [∀ s, TopologicalSpace (Y s)] :
    @IsHomeomorph (∀ s, C(X, Y s)) C(X, ∀ s, Y s)
      (@Pi.topologicalSpace S (fun s => C(X, Y s)) (fun s => pointwiseTopology X (Y s)))
      (pointwiseTopology X (∀ s, Y s))
      (fun f => ContinuousMap.pi f) := by
  -- Work with the topologies of pointwise convergence as the instances on `C(·,·)`,
  -- so that all instance arguments below agree with the statement.
  let : ∀ s, TopologicalSpace C(X, Y s) := fun s => pointwiseTopology X (Y s)
  let : TopologicalSpace C(X, ∀ s, Y s) := pointwiseTopology X (∀ s, Y s)
  -- each coordinate map `C(X, Y s) → (X → Y s)` is inducing by definition
  have hcoe : ∀ s, IsInducing (fun f : C(X, Y s) => (f : X → Y s)) :=
    fun s => IsInducing.induced _
  -- the map `(f_s) ↦ (x ↦ (f_s x)_s)` is inducing, as a coordinate exchange of a product of inducing maps
  have h1 : IsInducing (fun (f : ∀ s, C(X, Y s)) (s : S) => (f s : X → Y s)) :=
    IsInducing.piMap hcoe
  have h2 : IsInducing ((fun f : C(X, ∀ s, Y s) => (f : X → ∀ s, Y s)) ∘
      (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f)) :=
    (piCommHomeo X Y).isEmbedding.isInducing.comp h1
  have hcoeT : IsInducing (fun f : C(X, ∀ s, Y s) => (f : X → ∀ s, Y s)) :=
    IsInducing.induced _
  have h3 : IsInducing (fun f : ∀ s, C(X, Y s) => ContinuousMap.pi f) :=
    (IsInducing.of_comp_iff hcoeT).1 h2
  refine isHomeomorph_iff_isEmbedding_surjective.2 ⟨⟨h3, fun f g h => ?_⟩, fun g => ?_⟩
  · funext s
    ext x
    have hx := congrArg (fun k : C(X, ∀ s, Y s) => k x s) h
    exact hx
  · exact ⟨fun s => ⟨fun x => g x s, (continuous_apply s).comp g.continuous⟩,
      ContinuousMap.ext fun x => funext fun s => rfl⟩

end Engelking

end I2_6_10

section I2_6_11

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.11. A topology `O` on the function space `C(X, Y)` is admissible exactly when the
evaluation map `(f, x) ↦ f x`, defined on the product of `(C(X, Y), O)` with `X`, is continuous. -/
theorem isAdmissibleTopology_iff_continuous_evaluationMap {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] (O : TopologicalSpace C(X, Y)) :
    IsAdmissibleTopology O ↔
      @Continuous (C(X, Y) × X) Y (@instTopologicalSpaceProd C(X, Y) X O _)
        _ (evaluationMap X Y) := by
  constructor
  · intro h
    -- Apply admissibility to the identity of `Y^X` itself: `Λ⁻¹(id)` is the evaluation map.
    exact @h C(X, Y) O id (@continuous_id C(X, Y) O)
  · intro h Z _ g hg
    -- `Λ⁻¹(g) = Ω ∘ (g × id_X)`, a composition of continuous maps.
    have hgx : @Continuous (Z × X) (C(X, Y) × X) (@instTopologicalSpaceProd Z X _ _)
        (@instTopologicalSpaceProd C(X, Y) X O _) (fun p => (g p.1, p.2)) :=
      (hg.comp continuous_fst).prodMk continuous_snd
    exact h.comp hgx

end Engelking

end I2_6_11

section I2_6_12

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.12(i). If `O` is a proper topology on `Y^X` and `O'` is a coarser topology
(`O' ⊂ O`, i.e. `Finer O O'`), then `O'` is proper. -/
theorem isProperTopology_of_finer_of_isProperTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hOO' : Finer O O') (hO : IsProperTopology O) :
    IsProperTopology O' := by
  -- A map into `(Y^X, O')` is continuous as soon as it is continuous into the finer `O`,
  -- since every `O'`-open set is `O`-open.
  intro Z _ f
  have h := hO Z f
  exact continuous_def.2 fun U hU => continuous_def.1 h U (hOO' U hU)

/-- Engelking 2.6.12(ii). If `O` is an admissible topology on `Y^X` and `O'` is a finer topology
(`O ⊂ O'`, i.e. `Finer O' O`), then `O'` is admissible. -/
theorem isAdmissibleTopology_of_finer_of_isAdmissibleTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hOO' : Finer O' O) (hO : IsAdmissibleTopology O) :
    IsAdmissibleTopology O' := by
  -- A map continuous into the finer `O'` is continuous into `O`, since every `O`-open set
  -- is `O'`-open; then apply admissibility of `O`.
  intro Z _ g hg
  have h : @Continuous Z C(X, Y) _ O g :=
    continuous_def.2 fun U hU => continuous_def.1 hg U (hOO' U hU)
  exact hO Z g h

/-- Engelking 2.6.12(iii). If `O` is a proper topology on `Y^X` and `O'` is an admissible topology
on `Y^X`, then `O ⊂ O'`, i.e. `Finer O' O`. -/
theorem finer_of_isProperTopology_of_isAdmissibleTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hO : IsProperTopology O) (hO' : IsAdmissibleTopology O') :
    Finer O' O := by
  let _instC : TopologicalSpace C(X, Y) := O'
  -- Admissibility of `O'` applied to the identity gives continuity of the evaluation map
  -- on `(Y^X, O') × X`.
  have hev : Continuous (evaluationMap X Y) :=
    hO' C(X, Y) (fun z => z) continuous_id
  -- Properness of `O` applied to this evaluation map: its exponential is the identity of `Y^X`,
  -- which is therefore continuous from `O'` to `O`.
  let f : C(C(X, Y) × X, Y) := ⟨evaluationMap X Y, hev⟩
  have hc := hO C(X, Y) f
  have hid : (fun z : C(X, Y) => ContinuousMap.curry f z) = id :=
    funext fun z => ContinuousMap.ext fun x => rfl
  rw [hid] at hc
  intro U hU
  exact continuous_def.1 hc U hU

/-- Engelking 2.6.12(iv). On `Y^X` there is at most one acceptable topology: any two acceptable
topologies coincide. This follows from (iii) applied in both directions. -/
theorem eq_of_isAcceptableTopology {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    {O O' : TopologicalSpace C(X, Y)} (hO : IsAcceptableTopology O)
    (hO' : IsAcceptableTopology O') :
    O = O' := by
  have h1 : Finer O' O :=
    finer_of_isProperTopology_of_isAdmissibleTopology hO.1 hO'.2
  have h2 : Finer O O' :=
    finer_of_isProperTopology_of_isAdmissibleTopology hO'.1 hO.2
  exact le_antisymm (finer_iff_le.1 h2) (finer_iff_le.1 h1)

end Engelking

end I2_6_12

section I2_6_3

open Set Topology
namespace Engelking

/-- Engelking 2.6.3. The topology of pointwise convergence on `Y^X` (generated by the family of
finite intersections of sets `M(A, U)`) coincides with the subspace topology inherited from the
product `∏_{x ∈ X} Y`. -/
theorem generateFrom_pointwiseBase_eq_pointwiseTopology (X Y : Type*) [TopologicalSpace X]
    [TopologicalSpace Y] :
    TopologicalSpace.generateFrom (pointwiseBase X Y) = pointwiseTopology X Y := by
  apply le_antisymm
  · -- Every evaluation `f ↦ f x` is continuous for the generated topology, because its
    -- preimage of an open `V ⊆ Y` is the single basic set `M({x}, V)`.
    have hev : ∀ x : X,
        @Continuous C(X, Y) Y (TopologicalSpace.generateFrom (pointwiseBase X Y)) _
          (fun f : C(X, Y) => f x) := by
      intro x
      refine (@continuous_def C(X, Y) Y (TopologicalSpace.generateFrom (pointwiseBase X Y)) _
        (fun f : C(X, Y) => f x)).2 fun V hV => ?_
      apply TopologicalSpace.isOpen_generateFrom_of_mem
      refine ⟨1, fun _ => {x}, fun _ => V, fun _ => ⟨Set.finite_singleton x, hV⟩, ?_⟩
      ext f
      simp [Mset]
    have hcont : @Continuous C(X, Y) (X → Y) (TopologicalSpace.generateFrom (pointwiseBase X Y))
        Pi.topologicalSpace (fun f : C(X, Y) => (f : X → Y)) :=
      @continuous_pi C(X, Y) X (fun _ => Y) (TopologicalSpace.generateFrom (pointwiseBase X Y))
        (fun _ => ‹TopologicalSpace Y›) (fun f : C(X, Y) => (f : X → Y)) hev
    exact continuous_iff_le_induced.1 hcont
  · -- Each basic set is open in the subspace topology: it is the preimage of a finite
    -- intersection of sets `M(A_i, U_i)` in `Y^X`, which are open in the product.
    apply le_generateFrom
    rintro S ⟨k, A, U, hAU, rfl⟩
    unfold pointwiseTopology
    refine isOpen_induced_iff.2 ⟨⋂ i, MsetFun (A i) (U i),
      isOpen_iInter_of_finite fun i => isOpen_MsetFun (hAU i).1 (hAU i).2, ?_⟩
    ext f
    simp [Mset, MsetFun]

end Engelking

end I2_6_3

section I2_6_6

open Set Topology

namespace Engelking

universe u

/-- A set of `ℝ^X` that is open in the topology of pointwise convergence is open in the topology of
uniform convergence. Equivalently, a pointwise-closed set is closed under uniform limits: a
pointwise neighbourhood of `f` contains a basic box constraining finitely many coordinates, and
a single `ε` works for all of them, so a function uniformly `ε`-close to `f` lies in the box. -/
private theorem isOpen_uniformTopologyFun_of_isOpen_pi {X : Type u} [TopologicalSpace X]
    {W : Set (X → ℝ)} (hW : IsOpen W) : IsOpen[uniformTopologyFun X] W := by
  rw [isOpen_uniformTopologyFun_iff]
  refine subset_antisymm ?_ subset_uniformClosureFun
  intro f hf hfW
  -- `W` is a pointwise neighbourhood of `f`: it contains a basic box around `f`.
  have hWn : W ∈ nhds f := hW.mem_nhds hfW
  rw [nhds_pi, Filter.mem_pi] at hWn
  obtain ⟨I, hI, t, ht, hsub⟩ := hWn
  -- For each coordinate, a radius `δ a` such that the `δ a`-ball around `f a` lies in `t a`.
  choose δ hδpos hδ using fun a => Metric.mem_nhds_iff.1 (ht a)
  -- A single radius works for all finitely many constrained coordinates.
  have hε : ∀ᶠ ε in nhdsWithin (0 : ℝ) (Ioi 0), ∀ a ∈ I, ε < δ a := by
    rw [Filter.eventually_all_finite hI]
    intro a _
    exact nhdsWithin_le_nhds (Iio_mem_nhds (hδpos a))
  obtain ⟨ε, hεpos, hεδ⟩ := (eventually_mem_nhdsWithin.and hε).exists
  -- `f` is a uniform limit of functions in the complement of `W`.
  obtain ⟨g, hgF, hfg⟩ := mem_uniformClosureFun_iff.1 hf ε hεpos
  have hgI : g ∈ I.pi t := by
    intro a ha
    refine hδ a (Metric.mem_ball.2 ?_)
    rw [Real.dist_eq, abs_sub_comm]
    exact (hfg a).trans (hεδ a ha)
  exact hgF (hsub hgI)

/-- Engelking 2.6.6. For every topological space `X`, the topology of uniform convergence on `ℝ^X`
is finer than the topology of pointwise convergence on `ℝ^X`. -/
theorem finer_uniformTopology_pointwiseTopology (X : Type u) [TopologicalSpace X] :
    Finer (uniformTopology X) (pointwiseTopology X ℝ) := by
  unfold Finer
  intro U hU
  change IsOpen[TopologicalSpace.induced (fun f : C(X, ℝ) => (f : X → ℝ)) Pi.topologicalSpace] U
    at hU
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.1 hU
  exact (isOpen_induced_iff (t := uniformTopologyFun X)).2
    ⟨W, isOpen_uniformTopologyFun_of_isOpen_pi hW, rfl⟩

end Engelking

end I2_6_6

section I2_6_8

open Set Topology

namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 2.6.8. The set `A` of the example: continuous real functions on `ℕ` (discrete) that take
only the values `0` and `1` and vanish at only finitely many points. -/
def zeroOneFiniteZeroSet : Set C(ℕ, ℝ) :=
  {f | (∀ n, f n = 0 ∨ f n = 1) ∧ {n | f n = 0}.Finite}

/-- Auxiliary: the function that is `0` on the finite set `I` and `1` elsewhere. -/
private def indicatorCM (I : Finset ℕ) : C(ℕ, ℝ) :=
  ⟨fun n => if n ∈ I then 0 else 1, _root_.continuous_of_discreteTopology⟩

private lemma indicatorCM_apply (I : Finset ℕ) (n : ℕ) :
    indicatorCM I n = if n ∈ I then 0 else 1 := rfl

private lemma indicatorCM_mem (I : Finset ℕ) : indicatorCM I ∈ zeroOneFiniteZeroSet := by
  refine ⟨fun n => ?_, ?_⟩
  · rw [indicatorCM_apply]
    split_ifs
    · exact Or.inl rfl
    · exact Or.inr rfl
  · have h : {n | indicatorCM I n = 0} = ↑I := by
      ext n
      simp only [Set.mem_ofPred_eq, Finset.mem_coe, indicatorCM_apply]
      split_ifs with hn
      · simp [hn]
      · simp [hn]
    rw [h]
    exact I.finite_toSet

/-- Engelking 2.6.8. The zero function on `ℕ` lies in the closure of `zeroOneFiniteZeroSet` with respect
to the topology of pointwise convergence. -/
theorem zero_mem_closure_zeroOneFiniteZeroSet_pointwise :
    (0 : C(ℕ, ℝ)) ∈ @closure C(ℕ, ℝ) (pointwiseTopology ℕ ℝ) zeroOneFiniteZeroSet := by
  change (0 : C(ℕ, ℝ)) ∈ @closure _ (TopologicalSpace.induced (fun f : C(ℕ, ℝ) => (f : ℕ → ℝ))
    Pi.topologicalSpace) zeroOneFiniteZeroSet
  rw [@mem_closure_iff_nhds _ (TopologicalSpace.induced (fun f : C(ℕ, ℝ) => (f : ℕ → ℝ))
    Pi.topologicalSpace)]
  intro t ht
  rw [nhds_induced, Filter.mem_comap] at ht
  obtain ⟨s, hs, hst⟩ := ht
  rw [nhds_pi, Filter.mem_pi'] at hs
  obtain ⟨I, t', ht', hsub⟩ := hs
  refine ⟨indicatorCM I, hst ?_, indicatorCM_mem I⟩
  show ((indicatorCM I : C(ℕ, ℝ)) : ℕ → ℝ) ∈ s
  apply hsub
  intro i hi
  have hi' : i ∈ I := Finset.mem_coe.1 hi
  show indicatorCM I i ∈ t' i
  simp only [indicatorCM_apply, hi', ite_true]
  exact mem_of_mem_nhds (ht' i)

/-- Engelking 2.6.8. The zero function on `ℕ` does not lie in the closure of
`zeroOneFiniteZeroSet` with respect to the topology of uniform convergence. -/
theorem zero_notMem_closure_zeroOneFiniteZeroSet_uniform :
    (0 : C(ℕ, ℝ)) ∉ @closure C(ℕ, ℝ) (uniformTopology ℕ) zeroOneFiniteZeroSet := by
  intro h
  rw [closure_uniformTopology] at h
  obtain ⟨fi, hfi, hlim⟩ := h
  obtain ⟨k, hk⟩ := hlim (1 / 2) (by norm_num)
  obtain ⟨hA1, hA2⟩ : (∀ n, fi k n = 0 ∨ fi k n = 1) ∧ {n | fi k n = 0}.Finite := hfi k
  obtain ⟨M, hM⟩ := hA2.bddAbove
  have hn : M + 1 ∉ {n | fi k n = 0} := fun h' => by
    have := mem_upperBounds.1 hM _ h'
    omega
  have h1 : fi k (M + 1) = 1 := (hA1 (M + 1)).resolve_left hn
  have h2 := hk (M + 1) k le_rfl
  simp [h1] at h2
  norm_num at h2

/-- Engelking 2.6.8. On `ℝ^ℕ` the topology of uniform convergence is different from the topology of
pointwise convergence. -/
theorem uniformTopology_ne_pointwiseTopology_nat :
    uniformTopology ℕ ≠ pointwiseTopology ℕ ℝ := by
  intro h
  apply zero_notMem_closure_zeroOneFiniteZeroSet_uniform
  rw [h]
  exact zero_mem_closure_zeroOneFiniteZeroSet_pointwise

end Engelking

end I2_6_8

section I2_6_9

open Set Topology

namespace Engelking

universe u

-- Inverse of `∇`: restrict a map on the sum to each summand.
private def nablaInv {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)] {Y : Type u}
    [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : ∀ s, C(X s, Y) :=
  fun s => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩

-- Evaluation at a point is continuous for the topology of pointwise convergence.
private theorem continuous_eval_pointwise_I2_6_9 {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (x : X) : @Continuous C(X, Y) Y (pointwiseTopology X Y) _ (fun f => (f : X → Y) x) :=
  @Continuous.comp C(X, Y) (X → Y) Y (pointwiseTopology X Y) Pi.topologicalSpace _ _ _
    (continuous_apply x)
    (@continuous_induced_dom C(X, Y) (X → Y) (fun f => (f : X → Y)) Pi.topologicalSpace)

-- Evaluation at `x` of the `s`-th factor is continuous on the product of the pointwise spaces.
private theorem continuous_eval_pointwise_pi {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] {Y : Type u} [TopologicalSpace Y] (s : S) (x : X s) :
    @Continuous (∀ s, C(X s, Y)) Y
      (@Pi.topologicalSpace S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y)) _
      (fun f => (f s : X s → Y) x) :=
  @Continuous.comp (∀ s, C(X s, Y)) C(X s, Y) Y
    (@Pi.topologicalSpace S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y))
    (pointwiseTopology (X s) Y) _ _ _
    (continuous_eval_pointwise_I2_6_9 x)
    (@continuous_apply S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y) s)

private theorem nablaInv_nablaMap {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (f : ∀ s, C(X s, Y)) : nablaInv (nablaMap f) = f :=
  funext fun _ => ContinuousMap.ext fun _ => rfl

private theorem nablaMap_nablaInv {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    {Y : Type u} [TopologicalSpace Y] (g : C(Σ s, X s, Y)) : nablaMap (nablaInv g) = g :=
  ContinuousMap.ext fun p => by
    obtain ⟨s, x⟩ := p
    rfl

/-- Engelking 2.6.9. For a family `{X_s}` of non-empty spaces and a space `Y`, the combination
map `∇ : ∏_s Y^{X_s} → Y^{⊕_s X_s}` is a homeomorphism, where each `Y^{X_s}` and `Y^{⊕_s X_s}`
carries the topology of pointwise convergence and the product carries the product topology. -/
theorem nablaMap_isHomeomorph {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (hX : ∀ s, Nonempty (X s)) {Y : Type u} [TopologicalSpace Y] :
    @IsHomeomorphism (∀ s, C(X s, Y)) C(Σ s, X s, Y)
      (@Pi.topologicalSpace S (fun s => C(X s, Y)) (fun s => pointwiseTopology (X s) Y))
      (pointwiseTopology (Σ s, X s) Y)
      nablaMap := by
  -- Name the function-space topologies as instances, so that instance search agrees with the statement.
  let _ : ∀ s, TopologicalSpace C(X s, Y) := fun s => pointwiseTopology (X s) Y
  let _ : TopologicalSpace C(Σ s, X s, Y) := pointwiseTopology (Σ s, X s) Y
  -- The hypothesis `hX` is not needed: the inverse below also works when some summand is empty.
  have _unused := hX
  clear _unused
  unfold IsHomeomorphism
  refine ⟨?_, ⟨fun f g h => ?_, fun g => ⟨nablaInv g, nablaMap_nablaInv g⟩⟩,
    nablaInv, fun f => nablaInv_nablaMap f, ?_⟩
  · -- `∇` is continuous: each coordinate `f ↦ f_s(x)` is continuous.
    refine continuous_induced_rng.2 (continuous_pi fun p => ?_)
    obtain ⟨s, x⟩ := p
    exact continuous_eval_pointwise_pi s x
  · rw [← nablaInv_nablaMap f, ← nablaInv_nablaMap g, h]
  · -- the inverse is continuous: each coordinate `g ↦ g ∘ ι_s` is continuous.
    refine continuous_pi fun s => continuous_induced_rng.2 (continuous_pi fun x => ?_)
    exact (continuous_apply (⟨s, x⟩ : Σ s, X s)).comp continuous_induced_dom

end Engelking

end I2_6_9

section I2_6_D_Phi_Psi_composition

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.Phi-Psi-composition. For continuous `g : Y → Z` and any `f ∈ Y^X`, the induced
map `Φ_g` sends `f` to the composite `g ∘ f`, which is the composition operation `Σ(g, f)`. -/
theorem Phi_eq_comp {X : Type u} {Y : Type u} {Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (g : C(Y, Z)) (f : C(X, Y)) :
    ⇑(Phi g f) = ⇑g ∘ ⇑f := by
  -- `Phi g` is post-composition with `g`, which is exactly `ContinuousMap.comp`.
  rfl

/-- Engelking 2.6.D.Phi-Psi-composition. For continuous `h : T → X` and any `f ∈ Y^X`, the induced
map `Ψ_h` sends `f` to the composite `f ∘ h`, which is the composition operation `Σ(f, h)`. -/
theorem Psi_eq_comp {X : Type u} {Y : Type u} {T : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace T]
    (h : C(T, X)) (f : C(X, Y)) :
    ⇑(Psi h f) = ⇑f ∘ ⇑h := by
  -- `Psi h` is pre-composition with `h`, which is exactly `ContinuousMap.comp`.
  rfl

end Engelking

end I2_6_D_Phi_Psi_composition

section I2_6_D_Phi_Psi_continuous

open Set Topology

namespace Engelking

/-- Engelking 2.6.D.Phi-Psi-continuous. For continuous `g : Y → Z`, the preimage under `Φ_g` of the
set `M(A, B)` of maps in `Z^X` (with `A ⊂ X`, `B ⊂ Z`) is `M(A, g⁻¹(B))`. -/
theorem preimage_Phi_Mset {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (g : C(Y, Z)) (A : Set X) (B : Set Z) :
    Phi g ⁻¹' Mset A B = Mset A (g ⁻¹' B) := by
  ext f
  simp only [Set.mem_preimage, mem_Mset_iff, Phi, ContinuousMap.comp_apply]

/-- Engelking 2.6.D.Phi-Psi-continuous. For continuous `h : T → X`, the preimage under `Ψ_h` of the
set `M(A, B)` of maps in `Y^T` (with `A ⊂ T`, `B ⊂ Y`) is `M(h(A), B)`. -/
theorem preimage_Psi_Mset {X Y T : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace T] (h : C(T, X)) (A : Set T) (B : Set Y) :
    Psi h ⁻¹' Mset A B = Mset ((h : T → X) '' A) B := by
  ext f
  simp only [Set.mem_preimage, mem_Mset_iff, Psi, ContinuousMap.comp_apply]
  constructor
  · rintro H _ ⟨a, ha, rfl⟩
    exact H a ha
  · intro H a ha
    exact H _ ⟨a, ha, rfl⟩

/-- Engelking 2.6.D.Phi-Psi-continuous. The map `Φ_g : Y^X → Z^X` is continuous for the topologies
of pointwise convergence, for every continuous `g : Y → Z`. -/
theorem continuous_Phi_pointwise {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace Z] (g : C(Y, Z)) :
    @Continuous C(X, Y) C(X, Z) (pointwiseTopology X Y) (pointwiseTopology X Z) (Phi g) := by
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  let _ : TopologicalSpace C(X, Z) := pointwiseTopology X Z
  refine continuous_induced_rng.2 ?_
  refine continuous_pi fun x => ?_
  exact g.continuous.comp ((continuous_apply x).comp continuous_induced_dom)

/-- Engelking 2.6.D.Phi-Psi-continuous. The map `Ψ_h : Y^X → Y^T` is continuous for the topologies
of pointwise convergence, for every continuous `h : T → X`. -/
theorem continuous_Psi_pointwise {X Y T : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace T] (h : C(T, X)) :
    @Continuous C(X, Y) C(T, Y) (pointwiseTopology X Y) (pointwiseTopology T Y) (Psi h) := by
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  let _ : TopologicalSpace C(T, Y) := pointwiseTopology T Y
  refine continuous_induced_rng.2 ?_
  refine continuous_pi fun t => ?_
  exact (continuous_apply (h t)).comp continuous_induced_dom

end Engelking

end I2_6_D_Phi_Psi_continuous

section I2_6_D_Phi_embedding

open Set Topology
namespace Engelking

universe u

/-- The restriction map `f ↦ (f : X → Y)` from `C(X, Y)` with the topology of pointwise convergence
into the product `X → Y` is an embedding: the pointwise topology is induced by this map. -/
private theorem isEmbedding_coeFn_pointwise (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    @Topology.IsEmbedding C(X, Y) (X → Y) (pointwiseTopology X Y) Pi.topologicalSpace
      (fun f : C(X, Y) => (f : X → Y)) :=
  DFunLike.coe_injective.isEmbedding_induced

/-- Engelking 2.6.D.Phi-embedding.
If `i : Y → Z` is a homeomorphic embedding (Mathlib's `Topology.IsEmbedding`), then the induced map
`Φ_i : Y^X → Z^X` is again a homeomorphic embedding, where both function spaces carry the topology
of pointwise convergence. -/
theorem isEmbedding_Phi_pointwise {X Y Z : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    (i : C(Y, Z)) (hi : Topology.IsEmbedding (i : Y → Z)) :
    @Topology.IsEmbedding C(X, Y) C(X, Z) (pointwiseTopology X Y) (pointwiseTopology X Z)
      (Phi (X := X) i) := by
  -- Pointwise, `Φ_i` is `Pi.map` of the constant family `i`, which is an embedding of product spaces.
  -- The local instances make the pointwise topologies the ones found by typeclass search.
  let _ : TopologicalSpace C(X, Y) := pointwiseTopology X Y
  let _ : TopologicalSpace C(X, Z) := pointwiseTopology X Z
  have hP : Topology.IsEmbedding (Pi.map (fun _ : X => (i : Y → Z))) :=
    Topology.IsEmbedding.piMap fun _ => hi
  have hcomp : (fun f : C(X, Z) => (f : X → Z)) ∘ Phi (X := X) i =
      Pi.map (fun _ : X => (i : Y → Z)) ∘ (fun f : C(X, Y) => (f : X → Y)) := by
    funext f
    rfl
  have hZ := isEmbedding_coeFn_pointwise X Z
  have hY := isEmbedding_coeFn_pointwise X Y
  have hgf : @Topology.IsEmbedding C(X, Y) (X → Z) (pointwiseTopology X Y) _
      ((fun f : C(X, Z) => (f : X → Z)) ∘ Phi (X := X) i) := by
    rw [hcomp]
    exact hP.comp hY
  exact (hZ.of_comp_iff (f := Phi (X := X) i)).1 hgf

end Engelking

end I2_6_D_Phi_embedding

section I2_6_D_Phi_uniform_not_continuous

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.Phi-uniform-not-continuous (cited from Example 4.2.14, not proved here).
For a homeomorphism `g` of `ℝ`, the map `Φ_g : ℝ^X → ℝ^X` (post-composition with `g`) need not be
continuous when `ℝ^X` carries the topology of uniform convergence on both sides. The claim is that
there is some space `X` and some homeomorphism `g : ℝ → ℝ` for which `Φ_g` is not continuous in that
topology. -/
def Cited.exists_phi_homeomorphism_not_uniform_continuous : Prop :=
  ∃ (X : Type u) (_ : TopologicalSpace X) (g : ℝ ≃ₜ ℝ),
    ¬ @Continuous (C(X, ℝ)) (C(X, ℝ)) (uniformTopology X) (uniformTopology X)
      (Phi (X := X) (⟨⇑g, g.continuous⟩ : C(ℝ, ℝ)))

/-- The identity function on `X = ULift ℝ`, as a continuous real function. -/
private def idF : C(ULift.{u} ℝ, ℝ) := ⟨fun x => x.down, by fun_prop⟩

/-- The translate of `idF` by `1/(n+1)`. These converge uniformly to `idF`. -/
private noncomputable def shiftF (n : ℕ) : C(ULift.{u} ℝ, ℝ) :=
  ⟨fun x => x.down + 1 / ((n : ℝ) + 1), by fun_prop⟩

/-- Key estimate for `sinh`: at the point `a` with `sinh a = m = n+1`, the increment over a step
of length `h = 1/m` is at least `1`, because `cosh a ≥ m` and `sinh h ≥ h`. -/
private theorem sinh_shift_key (n : ℕ) :
    1 ≤ Real.sinh (Real.arsinh ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1)) - ((n : ℝ) + 1) := by
  have hn : (0 : ℝ) ≤ (n : ℝ) := Nat.cast_nonneg n
  set m : ℝ := (n : ℝ) + 1 with hmdef
  have hm0 : 0 < m := by linarith
  set h : ℝ := 1 / m with hhdef
  have hh0 : 0 < h := div_pos one_pos hm0
  have hmh : m * h = 1 := by rw [hhdef]; field_simp
  have hcoshA : m ≤ Real.cosh (Real.arsinh m) := by
    rw [Real.cosh_arsinh]
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 1 + m ^ 2 by positivity),
      Real.sqrt_nonneg (1 + m ^ 2)]
  have hsinhA : Real.sinh (Real.arsinh m) = m := Real.sinh_arsinh m
  have hcosh_h : 1 ≤ Real.cosh h := Real.one_le_cosh h
  have hsinh_h : h ≤ Real.sinh h := Real.self_le_sinh_iff.mpr hh0.le
  rw [Real.sinh_add, hsinhA]
  have h1 : 0 ≤ m * (Real.cosh h - 1) := mul_nonneg hm0.le (by linarith)
  have h2 : Real.cosh (Real.arsinh m) * h ≤ Real.cosh (Real.arsinh m) * Real.sinh h :=
    mul_le_mul_of_nonneg_left hsinh_h (by linarith)
  have h3 : m * h ≤ Real.cosh (Real.arsinh m) * h :=
    mul_le_mul_of_nonneg_right hcoshA hh0.le
  nlinarith

/-- Engelking 2.6.D.Phi-uniform-not-continuous: the post-composition map `Φ_g` for the
homeomorphism `g = sinh` of `ℝ` is not continuous for the topology of uniform convergence, already
on `ℝ^X` with `X = ULift ℝ`. The witness is the sequence `idF + 1/(n+1)` which converges uniformly
to `idF`, while `sinh` moves the images by at least `1` at a suitable point. -/
theorem phi_homeomorphism_not_uniform_continuous :
    Cited.exists_phi_homeomorphism_not_uniform_continuous.{u} := by
  refine ⟨ULift.{u} ℝ, inferInstance, Real.sinhHomeomorph, ?_⟩
  intro hcont
  -- `idF` lies in the closure of the translates `shiftF n`, in the uniform topology.
  have hx : (idF : C(ULift.{u} ℝ, ℝ)) ∈
      @closure _ (uniformTopology (ULift.{u} ℝ)) (Set.range shiftF) := by
    rw [closure_uniformTopology]
    refine ⟨shiftF, fun i => ⟨i, rfl⟩, ?_⟩
    intro ε hε
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨k, fun x i hi => ?_⟩
    have hle : 1 / ((i : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hi 1)
    show |x.down - (x.down + 1 / ((i : ℝ) + 1))| < ε
    rw [show x.down - (x.down + 1 / ((i : ℝ) + 1)) = -(1 / ((i : ℝ) + 1)) by ring, abs_neg,
      abs_of_pos (by positivity)]
    linarith
  -- Continuity of `Φ_g` would put `Φ_g(idF)` in the closure of the images of the translates.
  have hmem : (Phi (X := ULift.{u} ℝ) (⟨⇑Real.sinhHomeomorph, Real.sinhHomeomorph.continuous⟩ :
      C(ℝ, ℝ)) idF) ∈ @closure _ (uniformTopology (ULift.{u} ℝ))
        (Phi (X := ULift.{u} ℝ) (⟨⇑Real.sinhHomeomorph, Real.sinhHomeomorph.continuous⟩ :
          C(ℝ, ℝ)) '' Set.range shiftF) :=
    @map_mem_closure _ _ (uniformTopology (ULift.{u} ℝ)) (uniformTopology (ULift.{u} ℝ)) _ _ _ _
      hcont hx (mapsTo_image _ _)
  rw [closure_uniformTopology] at hmem
  obtain ⟨fi, hfi, hlim⟩ := hmem
  obtain ⟨k, hk⟩ := hlim 1 one_pos
  obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hfi k
  have hbound := hk (ULift.up (Real.arsinh ((n : ℝ) + 1))) k le_rfl
  dsimp only at hbound
  rw [← hn] at hbound
  change |Real.sinh (Real.arsinh ((n : ℝ) + 1)) -
    Real.sinh (Real.arsinh ((n : ℝ) + 1) + 1 / ((n : ℝ) + 1))| < 1 at hbound
  rw [Real.sinh_arsinh] at hbound
  have habs := abs_lt.mp hbound
  have key := sinh_shift_key n
  linarith [habs.1, key]

end Engelking

end I2_6_D_Phi_uniform_not_continuous

section I2_6_D_Psi_surjective_embedding

open Set Topology

namespace Engelking

universe u

/-! Auxiliary facts. A surjection `h : T → X` has a section `Function.surjInv`, which gives a
left inverse of `Ψ_h` (precomposition with the section). Both maps are continuous for the
relevant topologies, so `Ψ_h` is an embedding. -/

/-- Precomposition with any map `h` is continuous for the product topologies. -/
private theorem precomp_pi_continuous {X Y T : Type*} [TopologicalSpace Y] (h : T → X) :
    Continuous (fun φ : X → Y => φ ∘ h) :=
  continuous_pi fun t => continuous_apply (h t)

/-- For a surjection `h`, precomposition with `h` is an embedding for the product topologies. -/
private theorem precomp_pi_isEmbedding {X Y T : Type*} [TopologicalSpace Y] (h : T → X)
    (hs : Function.Surjective h) : IsEmbedding (fun φ : X → Y => φ ∘ h) := by
  have hc : Continuous (fun ψ : T → Y => fun x => ψ (Function.surjInv hs x)) :=
    continuous_pi fun x => continuous_apply _
  refine IsEmbedding.of_leftInverse (f := fun ψ : T → Y => fun x => ψ (Function.surjInv hs x))
    ?_ hc (precomp_pi_continuous h)
  intro φ
  funext x
  simp only [Function.comp_apply, Function.surjInv_eq hs x]

/-- Precomposition maps uniform limits to uniform limits. -/
private theorem precomp_uniformClosureFun_subset {A B : Type u} (s : A → B) (S : Set (B → ℝ))
    (φ : B → ℝ) (hφ : φ ∈ uniformClosureFun S) :
    φ ∘ s ∈ uniformClosureFun ((fun ψ : B → ℝ => ψ ∘ s) '' S) := by
  rw [mem_uniformClosureFun_iff] at hφ ⊢
  intro ε hε
  obtain ⟨g, hg, hgε⟩ := hφ ε hε
  exact ⟨g ∘ s, ⟨g, hg, rfl⟩, fun a => hgε (s a)⟩

/-- Precomposition is continuous for the topologies of uniform convergence. -/
private theorem precomp_uniform_continuous {A B : Type u} (s : A → B) :
    @Continuous (B → ℝ) (A → ℝ) (uniformTopologyFun B) (uniformTopologyFun A)
      (fun φ => φ ∘ s) := by
  refine (@continuous_iff_isClosed (B → ℝ) (A → ℝ) (uniformTopologyFun B) (uniformTopologyFun A)
    (fun φ => φ ∘ s)).2 fun F hF => ?_
  have hF' : uniformClosureFun F = F := isClosed_uniformTopologyFun_iff.1 hF
  refine isClosed_uniformTopologyFun_iff.2 ?_
  refine subset_antisymm ?_ subset_uniformClosureFun
  intro φ hφ
  have h1 := precomp_uniformClosureFun_subset s _ φ hφ
  have h2 : uniformClosureFun ((fun ψ : B → ℝ => ψ ∘ s) '' ((fun ψ : B → ℝ => ψ ∘ s) ⁻¹' F))
      ⊆ uniformClosureFun F :=
    uniformClosureFun_mono (image_preimage_subset _ _)
  rw [hF'] at h2
  exact h2 h1

/-- For a surjection `h`, precomposition with `h` is an embedding for the topologies of uniform
convergence on all functions. -/
private theorem precomp_uniform_isEmbedding {X T : Type u} (h : T → X)
    (hs : Function.Surjective h) :
    @IsEmbedding (X → ℝ) (T → ℝ) (uniformTopologyFun X) (uniformTopologyFun T)
      (fun φ => φ ∘ h) := by
  refine @IsEmbedding.of_leftInverse (T → ℝ) (X → ℝ) (uniformTopologyFun T)
    (uniformTopologyFun X) (fun ψ : T → ℝ => fun x => ψ (Function.surjInv hs x))
    (fun φ => φ ∘ h) ?_ (precomp_uniform_continuous (Function.surjInv hs))
    (precomp_uniform_continuous h)
  intro φ
  funext x
  simp only [Function.comp_apply, Function.surjInv_eq hs x]

/-- Engelking 2.6.D.Psi-surjective-embedding. If `h : T → X` is a continuous surjection, then the map
`Ψ_h : Y^X → Y^T`, `f ↦ f ∘ h`, is a homeomorphic embedding when both `Y^X` and `Y^T` carry the
topology of pointwise convergence. -/
theorem psi_isEmbedding_pointwiseTopology {X Y T : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    [TopologicalSpace T] (h : C(T, X)) (hs : Function.Surjective h) :
    @IsEmbedding C(X, Y) C(T, Y) (pointwiseTopology X Y) (pointwiseTopology T Y) (Psi h) := by
  have hX : @IsEmbedding C(X, Y) (X → Y) (pointwiseTopology X Y) Pi.topologicalSpace
      (fun f : C(X, Y) => (f : X → Y)) :=
    IsEmbedding.induced (t := Pi.topologicalSpace) (f := fun f : C(X, Y) => (f : X → Y))
      DFunLike.coe_injective
  have hT : @IsEmbedding C(T, Y) (T → Y) (pointwiseTopology T Y) Pi.topologicalSpace
      (fun f : C(T, Y) => (f : T → Y)) :=
    IsEmbedding.induced (t := Pi.topologicalSpace) (f := fun f : C(T, Y) => (f : T → Y))
      DFunLike.coe_injective
  have hΨ := precomp_pi_isEmbedding (Y := Y) (h : T → X) hs
  have hc := @Topology.IsEmbedding.comp C(X, Y) (X → Y) (T → Y) (fun f : C(X, Y) => (f : X → Y))
    (fun φ : X → Y => φ ∘ (h : T → X)) (pointwiseTopology X Y) Pi.topologicalSpace
    Pi.topologicalSpace hΨ hX
  exact (@Topology.IsEmbedding.of_comp_iff C(X, Y) C(T, Y) (T → Y) (Psi h)
    (fun f : C(T, Y) => (f : T → Y)) (pointwiseTopology X Y) (pointwiseTopology T Y)
    Pi.topologicalSpace hT).1 hc

/-- Engelking 2.6.D.Psi-surjective-embedding. If `h : T → X` is a continuous surjection, then the map
`Ψ_h : ℝ^X → ℝ^T`, `f ↦ f ∘ h`, is a homeomorphic embedding when both `ℝ^X` and `ℝ^T` carry the
topology of uniform convergence. -/
theorem psi_isEmbedding_uniformTopology {X T : Type u} [TopologicalSpace X] [TopologicalSpace T]
    (h : C(T, X)) (hs : Function.Surjective h) :
    @IsEmbedding C(X, ℝ) C(T, ℝ) (uniformTopology X) (uniformTopology T) (Psi h) := by
  have hX : @IsEmbedding C(X, ℝ) (X → ℝ) (uniformTopology X) (uniformTopologyFun X)
      (fun f : C(X, ℝ) => (f : X → ℝ)) :=
    IsEmbedding.induced (t := uniformTopologyFun X) (f := fun f : C(X, ℝ) => (f : X → ℝ))
      DFunLike.coe_injective
  have hT : @IsEmbedding C(T, ℝ) (T → ℝ) (uniformTopology T) (uniformTopologyFun T)
      (fun f : C(T, ℝ) => (f : T → ℝ)) :=
    IsEmbedding.induced (t := uniformTopologyFun T) (f := fun f : C(T, ℝ) => (f : T → ℝ))
      DFunLike.coe_injective
  have hΨ := precomp_uniform_isEmbedding (X := X) (T := T) (h : T → X) hs
  have hc := @Topology.IsEmbedding.comp C(X, ℝ) (X → ℝ) (T → ℝ) (fun f : C(X, ℝ) => (f : X → ℝ))
    (fun φ : X → ℝ => φ ∘ (h : T → X)) (uniformTopology X) (uniformTopologyFun X)
    (uniformTopologyFun T) hΨ hX
  exact (@Topology.IsEmbedding.of_comp_iff C(X, ℝ) C(T, ℝ) (T → ℝ) (Psi h)
    (fun f : C(T, ℝ) => (f : T → ℝ)) (uniformTopology X) (uniformTopology T)
    (uniformTopologyFun T) hT).1 hc

end Engelking

end I2_6_D_Psi_surjective_embedding

section I2_6_D_Psi_uniform_continuous

open Set Topology

namespace Engelking

/-- Auxiliary: `Ψ_h` carries the closure of `A` into the closure of `Ψ_h(A)`. Both closures are
taken in the topology of uniform convergence. Composition with `h` preserves uniform limits, so a
uniform limit `f` of `f_i ∈ A` is sent to the uniform limit `f ∘ h` of `f_i ∘ h ∈ Ψ_h(A)`. -/
private theorem Psi_image_closure_subset_uniform {X T : Type*} [TopologicalSpace X]
    [TopologicalSpace T] (h : C(T, X)) (A : Set C(X, ℝ)) :
    Psi (Y := ℝ) h '' (@closure _ (uniformTopology X) A) ⊆
      @closure _ (uniformTopology T) (Psi (Y := ℝ) h '' A) := by
  rintro _ ⟨f, hf, rfl⟩
  rw [closure_uniformTopology] at hf
  obtain ⟨fi, hfi, hlim⟩ := hf
  rw [closure_uniformTopology]
  refine ⟨fun i => Psi (Y := ℝ) h (fi i), fun i => ⟨fi i, hfi i, rfl⟩, ?_⟩
  intro ε hε
  obtain ⟨k, hk⟩ := hlim ε hε
  exact ⟨k, fun t i hi => by simpa [Psi] using hk (h t) i hi⟩

/-- Engelking 2.6.D.Psi-uniform-continuous. For a continuous map `h : T → X`, the map
`Ψ_h : ℝ^X → ℝ^T`, `f ↦ f ∘ h`, is continuous when `ℝ^X` and `ℝ^T` carry the topologies of
uniform convergence. -/
theorem continuous_Psi_uniformTopology {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]
    (h : C(T, X)) :
    @Continuous C(X, ℝ) C(T, ℝ) (uniformTopology X) (uniformTopology T) (Psi (Y := ℝ) h) := by
  refine (@continuous_iff_isClosed C(X, ℝ) C(T, ℝ) (uniformTopology X) (uniformTopology T)
    (Psi (Y := ℝ) h)).2 ?_
  intro F hF
  refine @isClosed_of_closure_subset C(X, ℝ) (uniformTopology X) _ ?_
  intro f hf
  have h1 : Psi (Y := ℝ) h f ∈
      @closure _ (uniformTopology T) (Psi (Y := ℝ) h '' (Psi (Y := ℝ) h ⁻¹' F)) :=
    Psi_image_closure_subset_uniform h _ ⟨f, hf, rfl⟩
  have h2 : @closure _ (uniformTopology T) (Psi (Y := ℝ) h '' (Psi (Y := ℝ) h ⁻¹' F)) ⊆ F :=
    @closure_minimal _ (uniformTopology T) _ _ (image_preimage_subset _ _) hF
  exact h2 h1

end Engelking

end I2_6_D_Psi_uniform_continuous

section I2_6_D_evaluation_composition

open Set Topology

namespace Engelking

universe u

/-- Engelking 2.6.D.evaluation-composition. The evaluation mapping `Ω` of `Y^X` is the composition
of the map `id × iX` from `Y^X × X` to `Y^X × X^{(P)}`, the composition operation `Σ` from there to
`Y^{(P)}`, and the inverse of the bijection `i_Y`. Stated as `i_Y (Ω (f, x)) = Σ (f, i_X x)`,
which is the defining property of `i_Y^{-1}` applied to `Σ (id × i_X) (f, x)`. -/
theorem iPoint_evaluationMap_eq_comp {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (f : C(X, Y)) (x : X) :
    iPoint Y (evaluationMap X Y (f, x)) = f.comp (iPoint X x) := by
  -- Both sides are the constant map on `Unit` with value `f x`, so they agree pointwise.
  ext t
  rfl

end Engelking

end I2_6_D_evaluation_composition

section I2_6_D_exponential_mapping

open Set Topology

namespace Engelking

/-- Engelking 2.6.D.exponential-mapping. The exponential mapping `Λ` sends a map `f : Z × X → Y`
to the map `Λ(f) : Z → (X → Y)` given by currying: `Λ(f) z x = f (z, x)`. This is the
defining formula (13) of the item, for arbitrary (not necessarily continuous) maps. -/
theorem exponentialMapping_apply_apply {Z X Y : Type*} (f : Z × X → Y) (z : Z) (x : X) :
    Function.curry f z x = f (z, x) :=
  rfl

/-- Engelking 2.6.D.exponential-mapping. `Λ` is a one-to-one correspondence between the set of all
(not necessarily continuous) maps `Z × X → Y` and the set of all maps `Z → (X → Y)`. -/
theorem exponentialMapping_bijective {Z X Y : Type*} :
    Function.Bijective (Function.curry : (Z × X → Y) → (Z → X → Y)) :=
  -- The inverse is uncurrying: `Λ⁻¹(g) (z, x) = g z x`.
  ⟨fun f g h => by
      funext p
      obtain ⟨z, x⟩ := p
      have := congrFun (congrFun h z) x
      simpa [Function.curry] using this,
   fun g => ⟨Function.uncurry g, funext fun z => funext fun x => rfl⟩⟩

end Engelking

end I2_6_D_exponential_mapping

section I2_6_D_i_Y_homeomorphism

open Set Topology

namespace Engelking

universe u

-- The points of `Unit` are all equal, so a map `Unit → Y` is determined by its value at `()`.
private theorem unit_map_eq_const {Y : Type*} (f : Unit → Y) : f = fun _ => f () := by
  funext x
  rw [Subsingleton.elim x ()]

/-- Engelking 2.6.D.i_Y-homeomorphism. For a one-point space `Unit`, the map `iPoint Y` that sends
each point `y` of `Y` to the continuous map with constant value `y` is a bijection of `Y` onto
`Y^{p}` (the space of continuous maps `Unit → Y`). -/
theorem iPoint_bijective {Y : Type u} [TopologicalSpace Y] :
    Function.Bijective (iPoint Y) := by
  constructor
  · intro a b h
    have h' := congrArg (fun g : C(Unit, Y) => g ()) h
    exact h'
  · intro f
    refine ⟨f (), ?_⟩
    ext x
    simp only [iPoint, ContinuousMap.const_apply]

/-- Engelking 2.6.D.i_Y-homeomorphism. For a one-point space `Unit`, the map `iPoint Y` is a
homeomorphism of `Y` onto `Y^{p}` when `Y^{p}` carries the topology of pointwise convergence. -/
theorem iPoint_isHomeomorphism_pointwiseTopology {Y : Type u} [TopologicalSpace Y] :
    @IsHomeomorphism Y C(Unit, Y) _ (pointwiseTopology Unit Y) (iPoint Y) := by
  have hcont : @Continuous Y C(Unit, Y) _ (pointwiseTopology Unit Y) (iPoint Y) := by
    unfold pointwiseTopology
    rw [continuous_induced_rng]
    exact continuous_pi fun _ => continuous_id
  have hev : @Continuous C(Unit, Y) Y (pointwiseTopology Unit Y) _ (fun f : C(Unit, Y) => f ()) := by
    let _t : TopologicalSpace C(Unit, Y) := pointwiseTopology Unit Y
    exact (continuous_apply ()).comp continuous_induced_dom
  exact ⟨hcont, iPoint_bijective, fun f => f (), fun _ => rfl, hev⟩

-- The closure in `ℝ^{Unit}` of uniform convergence is the preimage of the ordinary closure
-- under evaluation at the unique point.
private theorem uniformClosureFun_unit (S : Set (Unit → ℝ)) :
    uniformClosureFun S = (fun f : Unit → ℝ => f ()) ⁻¹' closure ((fun f : Unit → ℝ => f ()) '' S) := by
  ext f
  rw [mem_uniformClosureFun_iff, Set.mem_preimage, Metric.mem_closure_iff]
  constructor
  · intro h ε hε
    obtain ⟨g, hg, hfg⟩ := h ε hε
    exact ⟨g (), ⟨g, hg, rfl⟩, by simpa [Real.dist_eq] using hfg ()⟩
  · intro h ε hε
    obtain ⟨b, ⟨g, hg, rfl⟩, hb⟩ := h ε hε
    refine ⟨g, hg, fun x => ?_⟩
    rw [unit_map_eq_const f, unit_map_eq_const g]
    simpa [Real.dist_eq] using hb

-- On `ℝ^{Unit}` the topology of uniform convergence is the one induced by evaluation at `()`.
private theorem uniformTopologyFun_unit_eq :
    uniformTopologyFun Unit =
      TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance := by
  have hcl : ∀ S : Set (Unit → ℝ),
      @closure (Unit → ℝ) (TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance) S
        = (fun f : Unit → ℝ => f ()) ⁻¹' closure ((fun f : Unit → ℝ => f ()) '' S) := by
    intro S
    let _t : TopologicalSpace (Unit → ℝ) :=
      TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance
    exact (IsInducing.induced (fun f : Unit → ℝ => f ())).closure_eq_preimage_closure_image S
  have hA : ∀ U : Set (Unit → ℝ), IsOpen[uniformTopologyFun Unit] U ↔
      uniformClosureFun Uᶜ = Uᶜ :=
    fun U => isOpen_uniformTopologyFun_iff
  have hB : ∀ U : Set (Unit → ℝ),
      IsOpen[TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance] U ↔
        (fun f : Unit → ℝ => f ()) ⁻¹' closure ((fun f : Unit → ℝ => f ()) '' Uᶜ) = Uᶜ := by
    intro U
    let _t : TopologicalSpace (Unit → ℝ) :=
      TopologicalSpace.induced (fun f : Unit → ℝ => f ()) inferInstance
    rw [← isClosed_compl_iff, ← closure_eq_iff_isClosed, hcl]
  ext U
  rw [hA, hB, uniformClosureFun_unit]

/-- Engelking 2.6.D.i_Y-homeomorphism. For `Y = ℝ` and a one-point space `Unit`, the map `iPoint ℝ`
is a homeomorphism of `ℝ` onto `ℝ^{p}` when `ℝ^{p}` carries the topology of uniform convergence. -/
theorem iPoint_real_isHomeomorphism_uniformTopology :
    @IsHomeomorphism ℝ C(Unit, ℝ) _ (uniformTopology Unit) (iPoint ℝ) := by
  have hT : uniformTopology Unit =
      TopologicalSpace.induced (fun f : C(Unit, ℝ) => f ()) inferInstance := by
    unfold uniformTopology
    rw [uniformTopologyFun_unit_eq, induced_compose]
    rfl
  have hcont : @Continuous ℝ C(Unit, ℝ) _ (uniformTopology Unit) (iPoint ℝ) := by
    rw [hT]
    exact continuous_induced_rng.2 (continuous_id.congr fun _ => rfl)
  have hev : @Continuous C(Unit, ℝ) ℝ (uniformTopology Unit) _ (fun f : C(Unit, ℝ) => f ()) := by
    rw [hT]
    exact continuous_induced_dom
  exact ⟨hcont, iPoint_bijective, fun f => f (), fun _ => rfl, hev⟩

end Engelking

end I2_6_D_i_Y_homeomorphism

section I2_6_D_pointwise_not_admissible

open Set Topology Filter

namespace Engelking

universe u

/-- Auxiliary function `F(z, x) = 2zx / (z² + x²)` on `ℝ`. In Lean `0 / 0 = 0`, so `F` is
defined everywhere, and it is continuous in each variable separately while failing to be
jointly continuous at the origin. -/
private noncomputable def bumpF (z x : ℝ) : ℝ := 2 * z * x / (z ^ 2 + x ^ 2)

private lemma bumpF_zero_left (x : ℝ) : bumpF 0 x = 0 := by simp [bumpF]

private lemma bumpF_zero_right (z : ℝ) : bumpF z 0 = 0 := by simp [bumpF]

/-- Along the diagonal, `F` is identically `1` away from the origin. -/
private lemma bumpF_diag (t : ℝ) (ht : t ≠ 0) : bumpF t t = 1 := by
  have hne : t ^ 2 + t ^ 2 ≠ 0 := by positivity
  unfold bumpF
  rw [div_eq_one_iff_eq hne]
  ring

private lemma continuous_bumpF_left (x : ℝ) : Continuous fun z => bumpF z x := by
  by_cases hx : x = 0
  · subst hx
    simp only [bumpF_zero_right]
    exact continuous_const
  · have hpos : ∀ z : ℝ, z ^ 2 + x ^ 2 ≠ 0 := fun z => by positivity
    unfold bumpF
    exact Continuous.div ((continuous_const.mul continuous_id).mul continuous_const)
      ((continuous_id.pow 2).add continuous_const) hpos

private lemma continuous_bumpF_right (z : ℝ) : Continuous fun x => bumpF z x := by
  by_cases hz : z = 0
  · subst hz
    simp only [bumpF_zero_left]
    exact continuous_const
  · have hpos : ∀ x : ℝ, z ^ 2 + x ^ 2 ≠ 0 := fun x => by positivity
    unfold bumpF
    exact Continuous.div (continuous_const.mul continuous_id)
      ((continuous_const.pow 2).add (continuous_id.pow 2)) hpos

/-- Engelking 2.6.D.pointwise-not-admissible. The topology of pointwise convergence on the function
space `Y^X = C(X, Y)` is not admissible in general: there are spaces `X` and `Y` for which some
pointwise-continuous family `g : Z → Y^X` has a jointly discontinuous uncurrying `Λ⁻¹(g)`. -/
theorem not_isAdmissibleTopology_pointwiseTopology :
    ∃ (X Y : Type u) (_ : TopologicalSpace X) (_ : TopologicalSpace Y),
      ¬ IsAdmissibleTopology (pointwiseTopology X Y) := by
  refine ⟨ULift.{u} ℝ, ULift.{u} ℝ, inferInstance, inferInstance, ?_⟩
  intro hadm
  unfold IsAdmissibleTopology at hadm
  -- The family `z ↦ (x ↦ F(z, x))`, a map from `ULift ℝ` into `C(ULift ℝ, ULift ℝ)`.
  let G : ULift.{u} ℝ → C(ULift.{u} ℝ, ULift.{u} ℝ) := fun z =>
    ⟨fun x => ULift.up (bumpF z.down x.down),
      continuous_uliftUp.comp ((continuous_bumpF_right z.down).comp continuous_uliftDown)⟩
  -- Pointwise continuity: each evaluation at a point `x` is continuous in `z`.
  have hG : @Continuous (ULift.{u} ℝ) C(ULift.{u} ℝ, ULift.{u} ℝ) _
      (pointwiseTopology (ULift.{u} ℝ) (ULift.{u} ℝ)) G := by
    refine continuous_induced_rng.2 ?_
    refine continuous_pi fun x => ?_
    show Continuous fun z : ULift.{u} ℝ => ULift.up (bumpF z.down x.down)
    exact continuous_uliftUp.comp ((continuous_bumpF_left x.down).comp continuous_uliftDown)
  -- Admissibility would make the uncurrying continuous, hence so is `t ↦ F(t, t)`.
  have hc := hadm (ULift.{u} ℝ) G hG
  have hk : Continuous fun t : ULift.{u} ℝ => bumpF t.down t.down := by
    have h1 : Continuous fun t : ULift.{u} ℝ => ((t, t) : ULift.{u} ℝ × ULift.{u} ℝ) :=
      continuous_id.prodMk continuous_id
    exact continuous_uliftDown.comp (hc.comp h1)
  -- Along the sequence `1/(n+1) → 0` the values are all `1`, but the value at `0` is `0`.
  have hs : Tendsto (fun n : ℕ => ULift.up (1 / ((n : ℝ) + 1))) atTop (𝓝 0) :=
    (continuous_uliftUp.tendsto (0 : ℝ)).comp tendsto_one_div_add_atTop_nhds_zero_nat
  have h3 := (hk.tendsto 0).comp hs
  have h4 : ((fun t : ULift.{u} ℝ => bumpF t.down t.down) ∘
      (fun n : ℕ => ULift.up (1 / ((n : ℝ) + 1)))) = fun _ => (1 : ℝ) := by
    funext n
    exact bumpF_diag (1 / ((n : ℝ) + 1)) (by positivity)
  rw [h4] at h3
  have h6 := tendsto_nhds_unique h3 tendsto_const_nhds
  norm_num [bumpF] at h6

end Engelking

end I2_6_D_pointwise_not_admissible

section I2_6_D_uniform_admissible

open Set Topology

namespace Engelking

/-- The balls `U_i(f)` of the uniform topology are open. A ball is closed under uniform limits:
a uniform limit of functions outside the ball lies outside the ball too. -/
private lemma isOpen_uniformBall_admissible {X : Type} [TopologicalSpace X] (f : C(X, ℝ))
    (i : ℕ+) : IsOpen[uniformTopology X] (uniformBall f i) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
  intro g hg
  rw [closure_uniformTopology] at hg
  obtain ⟨fi, hfi, hlim⟩ := hg
  intro hgU
  obtain ⟨a, ha, hga⟩ := hgU
  have hpos : 0 < (1 / ((i : ℕ) : ℝ) - a) / 2 := by linarith
  obtain ⟨k, hk⟩ := hlim _ hpos
  apply hfi k
  refine ⟨a + (1 / ((i : ℕ) : ℝ) - a) / 2, by linarith, fun x => ?_⟩
  have h1 : |f x - g x| < a := hga x
  have h2 : |g x - fi k x| < (1 / ((i : ℕ) : ℝ) - a) / 2 := hk x k le_rfl
  have h3 := abs_sub_le (f x) (g x) (fi k x)
  linarith

/-- Every function lies in its own ball, since the radius `1/(2i)` is positive. -/
private lemma mem_uniformBall_admissible {X : Type} [TopologicalSpace X] (f : C(X, ℝ))
    (i : ℕ+) : f ∈ uniformBall f i := by
  have hi : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  have hpos : (0 : ℝ) < 1 / ((i : ℕ) : ℝ) := one_div_pos.2 hi
  exact ⟨1 / ((i : ℕ) : ℝ) / 2, half_lt_self hpos, fun x => by
    rw [sub_self, abs_zero]
    exact half_pos hpos⟩

/-- Engelking 2.6.D.uniform-admissible. The topology of uniform convergence on `ℝ^X = C(X, ℝ)` is
admissible in the sense of the glossary's `IsAdmissibleTopology`. The book derives this from
Proposition 2.6.11 (the characterisation of admissible topologies by continuity of evaluation).

The space `X` lives in `Type` (universe 0) because the target `ℝ` does and `IsAdmissibleTopology`
uses one universe for both `X` and `Y`. -/
theorem uniformTopology_isAdmissibleTopology (X : Type) [TopologicalSpace X] :
    IsAdmissibleTopology (uniformTopology X) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  refine (isAdmissibleTopology_iff_continuous_evaluationMap (uniformTopology X)).2 ?_
  -- Continuity of evaluation: near `(f, x)`, use a uniform ball around `f` and a small
  -- neighbourhood of `x` on which `f` barely changes.
  refine continuous_def.2 fun V hV => ?_
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hfx
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hV (f x) hfx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
  set i : ℕ+ := n.succPNat with hi_def
  have hi : 1 / ((i : ℕ) : ℝ) < ε / 2 := by
    rw [hi_def]
    simpa [Nat.succPNat_coe] using hn
  have hipos : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  have hopen : IsOpen (uniformBall f i ×ˢ (f ⁻¹' Metric.ball (f x) (ε / 2))) :=
    (isOpen_uniformBall_admissible f i).prod (f.continuous.isOpen_preimage _ Metric.isOpen_ball)
  refine ⟨uniformBall f i ×ˢ (f ⁻¹' Metric.ball (f x) (ε / 2)), ?_, hopen, ?_⟩
  · rintro ⟨g, y⟩ ⟨hg, hy⟩
    have hg' : ∃ a : ℝ, a < 1 / ((i : ℕ) : ℝ) ∧ ∀ z, |f z - g z| < a := hg
    have hy' : dist (f y) (f x) < ε / 2 := hy
    obtain ⟨a, ha, hga⟩ := hg'
    have h1 : |f y - g y| < a := hga y
    have h4 : |g y - f y| < a := by rw [abs_sub_comm]; exact h1
    have h5 : a < ε / 2 := lt_trans ha hi
    rw [Real.dist_eq] at hy'
    have h3 := abs_sub_le (g y) (f y) (f x)
    show g y ∈ V
    refine hball ?_
    rw [Metric.mem_ball, Real.dist_eq]
    linarith
  · refine ⟨mem_uniformBall_admissible f i, ?_⟩
    show f x ∈ Metric.ball (f x) (ε / 2)
    exact Metric.mem_ball_self (half_pos hε)

end Engelking

end I2_6_D_uniform_admissible

section I2_6_D_uniform_base

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A version of the closure formula for `uniformTopology`, phrased with `ε`. -/
private lemma mem_closure_uniformTopology_iff' (A : Set C(X, ℝ)) (f : C(X, ℝ)) :
    f ∈ @closure C(X, ℝ) (uniformTopology X) A ↔
      ∀ ε : ℝ, 0 < ε → ∃ g ∈ A, ∀ x, |f x - g x| < ε := by
  rw [closure_uniformTopology]
  constructor
  · rintro ⟨fi, hA, hlim⟩ ε hε
    obtain ⟨k, hk⟩ := hlim ε hε
    exact ⟨fi k, hA k, fun x => hk x k le_rfl⟩
  · intro h
    choose g hgA hg using fun n : ℕ => h (1 / ((n : ℝ) + 1)) (by positivity)
    refine ⟨g, hgA, ?_⟩
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun x i hi => ?_⟩
    have hNi : (N : ℝ) ≤ i := by exact_mod_cast hi
    have hle : (1 : ℝ) / ((i : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by linarith)
    exact ((hg i x).trans_le hle).trans hN

/-- Some ball `U_i` has radius below any prescribed positive number. -/
private lemma exists_pnat_one_div_lt {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ+, 1 / ((i : ℕ) : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n.succPNat, by simpa using hn⟩

private lemma mem_uniformBall_self (f : C(X, ℝ)) (i : ℕ+) : f ∈ uniformBall f i := by
  have hi : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  refine ⟨1 / (2 * ((i : ℕ) : ℝ)), one_div_lt_one_div_of_lt hi (by linarith), fun x => ?_⟩
  rw [sub_self, abs_zero]
  exact one_div_pos.2 (by linarith)

private lemma isOpen_uniformBall (f : C(X, ℝ)) (i : ℕ+) :
    IsOpen[uniformTopology X] (uniformBall f i) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  rw [← isClosed_compl_iff, ← closure_subset_iff_isClosed]
  intro g hg
  rw [mem_closure_uniformTopology_iff'] at hg
  intro hmem
  obtain ⟨a, ha, hga⟩ := hmem
  have hpos : 0 < (1 / ((i : ℕ) : ℝ) - a) / 2 := by linarith
  obtain ⟨h, hh, hgh⟩ := hg _ hpos
  apply hh
  refine ⟨a + (1 / ((i : ℕ) : ℝ) - a) / 2, by linarith, fun x => ?_⟩
  have h1 := hga x
  have h2 := hgh x
  have h3 := abs_sub_le (f x) (g x) (h x)
  linarith

/-- Engelking 2.6.D.uniform-base. For every `f` in `ℝ^X`, the balls `U_i(f)` (with `i` a positive
integer) form a base at `f` for the topology of uniform convergence on `ℝ^X`. -/
theorem uniformBall_isBaseAt (f : C(X, ℝ)) :
    @IsBaseAt C(X, ℝ) (uniformTopology X) f (Set.range (uniformBall f)) := by
  let : TopologicalSpace C(X, ℝ) := uniformTopology X
  refine ⟨?_, ?_⟩
  · rintro U ⟨i, rfl⟩
    exact ⟨isOpen_uniformBall f i, mem_uniformBall_self f i⟩
  · intro V hV
    obtain ⟨hVo, hfV⟩ := hV
    obtain ⟨i, hi⟩ : ∃ i : ℕ+, uniformBall f i ⊆ V := by
      by_contra hno
      have hno' : ∀ i : ℕ+, ∃ g, g ∈ uniformBall f i ∧ g ∉ V := fun i =>
        by_contra fun h => hno ⟨i, fun g hg => by_contra fun hgV => h ⟨g, hg, hgV⟩⟩
      have hcl : f ∈ @closure C(X, ℝ) (uniformTopology X) Vᶜ := by
        rw [mem_closure_uniformTopology_iff']
        intro ε hε
        obtain ⟨i, hi⟩ := exists_pnat_one_div_lt hε
        obtain ⟨g, hg, hgV⟩ := hno' i
        obtain ⟨a, ha, hfa⟩ := hg
        exact ⟨g, hgV, fun x => lt_trans (hfa x) (lt_trans ha hi)⟩
      obtain ⟨y, hyV, hyc⟩ := mem_closure_iff_nhds.1 hcl V (hVo.mem_nhds hfV)
      exact hyc hyV
    exact ⟨uniformBall f i, ⟨i, rfl⟩, mem_uniformBall_self f i, hi⟩

end Engelking

end I2_6_D_uniform_base

section I2_6_D_uniform_finite_combination

open Set Topology Filter

namespace Engelking

universe u

/-- Auxiliary: an open set containing a point is an Engelking neighbourhood of it. -/
private lemma isNbhd_intro' {X : Type*} [TopologicalSpace X] {x : X} {U : Set X}
    (h1 : IsOpen U) (h2 : x ∈ U) : IsNbhd x U :=
  And.intro h1 h2

/-- Auxiliary: the combination map `f ↦ ∇(f)`, `∇(f)(⟨s, x⟩) = f_s(x)`, for `Y = ℝ`. -/
private def combine {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (f : ∀ s, C(X s, ℝ)) : C(Σ s, X s, ℝ) :=
  ⟨fun p => f p.1 p.2, continuous_sigma fun s => (f s).continuous⟩

/-- Auxiliary: the inverse of the combination map, `g ↦ (g ∘ ⟨s, ·⟩)_s`. -/
private def nablaInvAux {S : Type u} {X : S → Type u} [∀ s, TopologicalSpace (X s)]
    (g : C(Σ s, X s, ℝ)) : ∀ s, C(X s, ℝ) :=
  fun s => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩

/-- Auxiliary: restriction to the summand `s` is continuous for the uniform topologies. -/
private theorem restrict_uniform_continuous {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (s : S) :
    @Continuous C(Σ t, X t, ℝ) C(X s, ℝ) (uniformTopology (Σ t, X t)) (uniformTopology (X s))
      (fun g => g.comp ⟨Sigma.mk s, continuous_sigmaMk⟩) := by
  let : TopologicalSpace C(X s, ℝ) := uniformTopology (X s)
  let : TopologicalSpace C(Σ t, X t, ℝ) := uniformTopology (Σ t, X t)
  refine continuous_iff_continuousAt.2 fun g0 => ?_
  refine tendsto_nhds.2 fun V hV hmem => ?_
  obtain ⟨_, ⟨i, rfl⟩, -, hiV⟩ :=
    (uniformBall_isBaseAt (g0.comp ⟨Sigma.mk s, continuous_sigmaMk⟩)).2 V (isNbhd_intro' hV hmem)
  filter_upwards [((uniformBall_isBaseAt g0).1 (uniformBall g0 i) ⟨i, rfl⟩).mem_nhds] with g hg
  apply hiV
  obtain ⟨a, ha, hA⟩ := hg
  exact ⟨a, ha, fun x => hA ⟨s, x⟩⟩

/-- Auxiliary: for finite `S` the combination map is continuous from the product of the uniform
topologies to the uniform topology on the sum. -/
private theorem combine_uniform_continuous_of_finite {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] [Finite S] :
    @Continuous (∀ s, C(X s, ℝ)) C(Σ s, X s, ℝ)
      (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
      (uniformTopology (Σ s, X s)) combine := by
  let : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
  let : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
  refine continuous_iff_continuousAt.2 fun f0 => ?_
  refine tendsto_nhds.2 fun V hV hmem => ?_
  obtain ⟨_, ⟨i, rfl⟩, -, hiV⟩ := (uniformBall_isBaseAt (combine f0)).2 V (isNbhd_intro' hV hmem)
  have hW : ∀ᶠ f in 𝓝 f0, ∀ s, f s ∈ uniformBall (f0 s) (2 * i) := by
    rw [Filter.eventually_all]
    intro s
    exact ((continuous_apply s).tendsto f0).eventually
      ((uniformBall_isBaseAt (f0 s)).1 (uniformBall (f0 s) (2 * i)) ⟨2 * i, rfl⟩).mem_nhds
  filter_upwards [hW] with f hf
  apply hiV
  have hf' : ∀ s, ∃ a : ℝ, a < 1 / (((2 * i : ℕ+) : ℕ) : ℝ) ∧ ∀ x, |f0 s x - f s x| < a :=
    fun s => hf s
  choose a ha hA using hf'
  have hi : (0 : ℝ) < ((i : ℕ) : ℝ) := by exact_mod_cast i.pos
  have hlt : (1 : ℝ) / (((2 * i : ℕ+) : ℕ) : ℝ) < 1 / ((i : ℕ) : ℝ) := by
    apply one_div_lt_one_div_of_lt hi
    have : (((2 * i : ℕ+) : ℕ) : ℝ) = 2 * ((i : ℕ) : ℝ) := by push_cast [PNat.mul_coe]; ring
    rw [this]
    linarith
  refine ⟨1 / (((2 * i : ℕ+) : ℕ) : ℝ), hlt, ?_⟩
  rintro ⟨s, x⟩
  exact lt_trans (hA s x) (ha s)

/-- Auxiliary: for finite `S`, the inverse of the combination map is continuous. -/
private theorem nablaInvAux_continuous {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] :
    @Continuous C(Σ s, X s, ℝ) (∀ s, C(X s, ℝ)) (uniformTopology (Σ s, X s))
      (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
      nablaInvAux := by
  let : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
  let : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
  exact continuous_pi fun s => restrict_uniform_continuous s

/-- Auxiliary: for an infinite `S` the combination map is not continuous at zero. -/
private theorem not_continuous_nabla_of_infinite {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) [Infinite S]
    (e : @Homeomorph (∀ s, C(X s, ℝ)) C(Σ s, X s, ℝ)
        (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
        (uniformTopology (Σ s, X s)))
    (he : ∀ (f : ∀ s, C(X s, ℝ)) (p : Σ s, X s), e f p = f p.1 p.2) : False := by
  classical
  let : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
  let : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
  have hV : uniformBall (0 : C(Σ s, X s, ℝ)) 2 ∈ 𝓝 (0 : C(Σ s, X s, ℝ)) :=
    ((uniformBall_isBaseAt (0 : C(Σ s, X s, ℝ))).1 (uniformBall 0 2) ⟨2, rfl⟩).mem_nhds
  have h0 : e 0 = 0 := by
    ext p
    simp [he]
  have hV' : uniformBall (0 : C(Σ s, X s, ℝ)) 2 ∈ 𝓝 (e 0) := by
    rw [h0]
    exact hV
  have hpre : e ⁻¹' uniformBall (0 : C(Σ s, X s, ℝ)) 2 ∈ 𝓝 (0 : ∀ s, C(X s, ℝ)) :=
    e.continuous.continuousAt.preimage_mem_nhds hV'
  rw [nhds_pi, Filter.mem_pi'] at hpre
  obtain ⟨I, t, ht, hsub⟩ := hpre
  obtain ⟨s, hs⟩ := Infinite.exists_notMem_finset I
  obtain ⟨x⟩ := hne s
  set f : ∀ t, C(X t, ℝ) := Pi.single s (ContinuousMap.const (X s) (1 : ℝ)) with hf_def
  have hfI : f ∈ Set.pi (↑I) t := by
    intro i hi
    have hne' : i ≠ s := fun h => hs (h ▸ hi)
    have h1 : f i = (0 : ∀ t, C(X t, ℝ)) i := by
      simp [hf_def, hne']
    rw [h1]
    exact mem_of_mem_nhds (ht i)
  have hfV : e f ∈ uniformBall (0 : C(Σ s, X s, ℝ)) 2 := hsub hfI
  obtain ⟨a, ha, hA⟩ := hfV
  have hval := hA (⟨s, x⟩ : Σ t, X t)
  rw [he] at hval
  simp [hf_def] at hval
  norm_num at ha
  linarith [hval]

/-- Engelking 2.6.D.uniform-finite-combination. For a family `{X_s}` of non-empty spaces and
`Y = ℝ`, the combination map `f ↦ ∇(f)` from the product of the spaces `ℝ^{X_s}` (with the topology
of uniform convergence on each factor) onto `ℝ^{⊕ X_s}` (with the topology of uniform convergence)
is a homeomorphism exactly when the family is finite. Here `∇(f)(⟨s, x⟩) = f_s(x)`. -/
theorem uniform_nabla_homeomorph_iff_finite {S : Type u} {X : S → Type u}
    [∀ s, TopologicalSpace (X s)] (hne : ∀ s, Nonempty (X s)) :
    (∃ e : @Homeomorph (∀ s, C(X s, ℝ))
        C(Σ s, X s, ℝ)
        (@Pi.topologicalSpace S (fun s => C(X s, ℝ)) (fun s => uniformTopology (X s)))
        (uniformTopology (Σ s, X s)),
      ∀ (f : ∀ s, C(X s, ℝ)) (p : Σ s, X s), e f p = f p.1 p.2) ↔ Finite S := by
  constructor
  · rintro ⟨e, he⟩
    by_contra hS
    have : Infinite S := not_finite_iff_infinite.1 hS
    exact (not_continuous_nabla_of_infinite hne e he).elim
  · intro hS
    let _ : ∀ s, TopologicalSpace C(X s, ℝ) := fun s => uniformTopology (X s)
    let _ : TopologicalSpace C(Σ s, X s, ℝ) := uniformTopology (Σ s, X s)
    let eqv : (∀ s, C(X s, ℝ)) ≃ C(Σ s, X s, ℝ) :=
      { toFun := combine
        invFun := nablaInvAux
        left_inv := fun f => funext fun s => ContinuousMap.ext fun x => rfl
        right_inv := fun g => ContinuousMap.ext fun p => rfl }
    exact ⟨⟨eqv, combine_uniform_continuous_of_finite, nablaInvAux_continuous⟩, fun f p => rfl⟩

end Engelking

end I2_6_D_uniform_finite_combination

section I2_6_D_uniform_not_proper

open Set Topology

namespace Engelking

/-- Engelking 2.6.D.uniform-not-proper. The topology of uniform convergence on `C(X, ℝ)` is not
proper in general: it is not the case that it is proper for every space `X` in `Type`. The book's
witness for failure is `X = ℝ`, with a continuous `f : ℝ × ℝ → ℝ` whose curried map is not
continuous into `ℝ^ℝ` with the topology of uniform convergence. -/
theorem not_forall_isProperTopology_uniformTopology :
    ¬ ∀ (X : Type) [TopologicalSpace X], IsProperTopology (uniformTopology X) := by
  intro h
  have hP : IsProperTopology (uniformTopology ℝ) := h ℝ
  -- The witness is multiplication `f(z, x) = z * x`.
  let f : C(ℝ × ℝ, ℝ) := ⟨fun p => p.1 * p.2, by fun_prop⟩
  have hG := hP ℝ f
  have e : ∀ z x : ℝ, (ContinuousMap.curry f z) x = z * x := fun z x => rfl
  -- The points `1/(n+1)` accumulate at `0`.
  have h0 : (0 : ℝ) ∈ closure (Set.range fun n : ℕ => 1 / ((n : ℝ) + 1)) :=
    mem_closure_of_tendsto tendsto_one_div_add_atTop_nhds_zero_nat
      (Filter.Eventually.of_forall fun n => ⟨n, rfl⟩)
  -- Continuity would put `Λ(f) 0 = 0` in the uniform closure of the images of the `1/(n+1)`.
  have hmem : ContinuousMap.curry f 0 ∈ @closure _ (uniformTopology ℝ)
      ((fun z => ContinuousMap.curry f z) '' Set.range fun n : ℕ => 1 / ((n : ℝ) + 1)) :=
    @map_mem_closure _ _ _ (uniformTopology ℝ) _ _ _ _ hG h0 (mapsTo_image _ _)
  rw [closure_uniformTopology] at hmem
  obtain ⟨fi, hfi, hlim⟩ := hmem
  obtain ⟨k, hk⟩ := hlim 1 one_pos
  obtain ⟨z, ⟨m, rfl⟩, hz⟩ := hfi k
  have hz' : ∀ x : ℝ, ContinuousMap.curry f (1 / ((m : ℝ) + 1)) x = fi k x :=
    fun x => congrArg (fun g : C(ℝ, ℝ) => g x) hz
  have key := hk ((m : ℝ) + 1) k le_rfl
  beta_reduce at key
  rw [← hz' ((m : ℝ) + 1)] at key
  simp only [e] at key
  have hpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hone : 1 / ((m : ℝ) + 1) * ((m : ℝ) + 1) = 1 := one_div_mul_cancel hpos.ne'
  rw [zero_mul, hone] at key
  norm_num at key

end Engelking

end I2_6_D_uniform_not_proper
