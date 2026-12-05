import Engelking.Glossary.Ch2
import Engelking.Ch1.S1_5.I1_5_10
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
  exact ⟨⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩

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
  exact ⟨⟨e, continuous_of_discreteTopology, continuous_of_discreteTopology⟩⟩

end Engelking
