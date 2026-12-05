import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_13
import Engelking.Ch2.S2_1.I2_1_12
import Engelking.Ch4.S4_1.I4_1_13
import Engelking.Ch4.S4_4.I4_4_4
import Engelking.Ch4.S4_4.I4_4_5
open Set Topology
namespace Engelking

universe u

/-! ### Auxiliary material for the Nagata–Smirnov theorem.

The strategy follows the book: in a perfectly normal space every open set is a cozero set, so each
basic set `U` carries a continuous `g U : X → ℝ` with `U = {x | 0 < g U x}`. For each level `n` of
the σ-locally finite base, the locally finite sum `∑ᶠ_{U ∈ F n} |g U x - g U y|` is a continuous
pseudo-distance on `X`; a series of capped versions of these gives a single metric inducing the
topology of `X`. -/

/-- Cozero representation of an open set in a perfectly normal space. -/
private theorem exists_cont_pos_iff_mem {X : Type u} [TopologicalSpace X] (hX : IsPerfectlyNormal X)
    {U : Set X} (hU : IsOpen U) :
    ∃ g : X → ℝ, Continuous g ∧ (∀ x, 0 ≤ g x) ∧ ∀ x, 0 < g x ↔ x ∈ U := by
  have hF : IsFsigma U := isFsigma_iff_isGδ_compl.2 (hX.2 _ hU.isClosed_compl)
  obtain ⟨f, hf, hfU⟩ := (isOpen_and_isFsigma_iff_exists_continuous_preimage_Ioc hX.1 U).1 ⟨hU, hF⟩
  refine ⟨fun x => (f x : ℝ), continuous_subtype_val.comp hf, fun x => (f x).2.1, fun x => ?_⟩
  rw [hfU, mem_preimage, mem_Ioc]
  constructor
  · intro h
    exact ⟨by exact_mod_cast h, unitInterval.le_one'⟩
  · rintro ⟨h1, -⟩
    exact_mod_cast h1

/-- Every open set of a perfectly normal space has a continuous cozero function (uniform choice). -/
private theorem exists_fun_all {X : Type u} [TopologicalSpace X] (hX : IsPerfectlyNormal X) :
    ∃ g : Set X → X → ℝ, ∀ U : Set X, IsOpen U →
      Continuous (g U) ∧ (∀ x, 0 ≤ g U x) ∧ ∀ x, (0 < g U x ↔ x ∈ U) := by
  have h : ∀ U : Set X, ∃ g : X → ℝ, IsOpen U →
      (Continuous g ∧ (∀ x, 0 ≤ g x) ∧ ∀ x, (0 < g x ↔ x ∈ U)) := by
    intro U
    by_cases hU : IsOpen U
    · obtain ⟨g, h1, h2, h3⟩ := exists_cont_pos_iff_mem hX hU
      exact ⟨g, fun _ => ⟨h1, h2, h3⟩⟩
    · exact ⟨fun _ => 0, fun h' => absurd h' hU⟩
  choose g hg using h
  exact ⟨g, hg⟩

/-- A point lies in only finitely many members of a locally finite family. -/
private theorem finite_mem_of_locallyFiniteSet {X : Type u} [TopologicalSpace X]
    {S : Set (Set X)} (hS : LocallyFiniteSet S) (x : X) :
    {U : S | x ∈ U.1}.Finite := by
  obtain ⟨V, hV, hfin⟩ := hS x
  exact hfin.subset fun U hU => ⟨x, hV.2, hU⟩

/-- The finite-support property of a finite sum of two finitely supported functions. -/
private theorem hasFiniteSupport_add {α : Type*} {f g : α → ℝ}
    (hf : Function.HasFiniteSupport f) (hg : Function.HasFiniteSupport g) :
    Function.HasFiniteSupport (fun a => f a + g a) := by
  refine (Set.Finite.union hf hg).subset ?_
  intro a ha
  rw [Function.mem_support] at ha
  by_contra hc
  simp only [Set.mem_union, Function.mem_support, not_or, not_not] at hc
  exact ha (by simp [hc.1, hc.2])

/-- Pairwise finite support of the family `|g U x - g U y|`. -/
private theorem hasFiniteSupport_pair {X : Type u} [TopologicalSpace X] {S : Set (Set X)}
    (hS : LocallyFiniteSet S) (g : Set X → X → ℝ)
    (hz : ∀ U ∈ S, ∀ x, x ∉ U → g U x = 0) (x y : X) :
    Function.HasFiniteSupport (fun U : S => |g U.1 x - g U.1 y|) := by
  refine ((finite_mem_of_locallyFiniteSet hS x).union
    (finite_mem_of_locallyFiniteSet hS y)).subset ?_
  intro U hU
  rw [Function.mem_support] at hU
  by_contra hc
  simp only [Set.mem_union, Set.mem_ofPred_eq, not_or] at hc
  exact hU (by simp [hz U.1 U.2 x hc.1, hz U.1 U.2 y hc.2])

/-- The local (level) pseudo-distance `∑ᶠ_{U ∈ S} |g U x - g U y|`. -/
private noncomputable def nagataLev {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x y : X) : ℝ :=
  ∑ᶠ U : S, |g U.1 x - g U.1 y|

private theorem nagataLev_nonneg {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x y : X) :
    0 ≤ nagataLev g S x y :=
  finsum_nonneg fun _ => abs_nonneg _

private theorem nagataLev_self {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x : X) :
    nagataLev g S x x = 0 := by
  simp [nagataLev]

private theorem nagataLev_symm {X : Type u} (g : Set X → X → ℝ) (S : Set (Set X)) (x y : X) :
    nagataLev g S x y = nagataLev g S y x :=
  finsum_congr fun _ => abs_sub_comm _ _

private theorem nagataLev_triangle {X : Type u} [TopologicalSpace X] {S : Set (Set X)}
    (hS : LocallyFiniteSet S) (g : Set X → X → ℝ)
    (hz : ∀ U ∈ S, ∀ x, x ∉ U → g U x = 0) (x y z : X) :
    nagataLev g S x z ≤ nagataLev g S x y + nagataLev g S y z := by
  unfold nagataLev
  rw [← finsum_add_distrib (hasFiniteSupport_pair hS g hz x y) (hasFiniteSupport_pair hS g hz y z)]
  exact finsum_le_finsum (hasFiniteSupport_pair hS g hz x z)
    (hasFiniteSupport_add (hasFiniteSupport_pair hS g hz x y) (hasFiniteSupport_pair hS g hz y z))
    (fun U => abs_sub_le _ _ _)

/-- The local pseudo-distance is jointly continuous on `X × X`. -/
private theorem nagataLev_continuous {X : Type u} [TopologicalSpace X] {S : Set (Set X)}
    (hS : LocallyFiniteSet S) (g : Set X → X → ℝ)
    (hc : ∀ U ∈ S, Continuous (g U)) (hz : ∀ U ∈ S, ∀ x, x ∉ U → g U x = 0) :
    Continuous fun p : X × X => nagataLev g S p.1 p.2 := by
  unfold nagataLev
  refine continuous_finsum (fun U => ?_) ?_
  · exact (((hc U.1 U.2).comp continuous_fst).sub
      ((hc U.1 U.2).comp continuous_snd)).abs
  · intro p
    obtain ⟨V1, hV1, hfin1⟩ := hS p.1
    obtain ⟨V2, hV2, hfin2⟩ := hS p.2
    refine ⟨V1 ×ˢ V2, (hV1.1.prod hV2.1).mem_nhds (Set.mk_mem_prod hV1.2 hV2.2), ?_⟩
    refine (hfin1.union hfin2).subset ?_
    rintro U ⟨q, hq, hqt⟩
    rw [Function.mem_support] at hq
    by_cases h1 : q.1 ∈ U.1
    · exact Or.inl ⟨q.1, hqt.1, h1⟩
    · have h2 : q.2 ∈ U.1 := by
        by_contra h2
        exact hq (by simp [hz U.1 U.2 q.1 h1, hz U.1 U.2 q.2 h2])
      exact Or.inr ⟨q.2, hqt.2, h2⟩

/-- The triangle inequality survives capping both sides at `1`. -/
private theorem min_one_triangle {a b c : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (h : a ≤ b + c) :
    min 1 a ≤ min 1 b + min 1 c := by
  rcases le_total 1 b with h1 | h1
  · have e1 : min 1 b = 1 := min_eq_left h1
    have e2 : min 1 a ≤ 1 := min_le_left 1 a
    have e3 : 0 ≤ min 1 c := le_min zero_le_one hc
    linarith
  · rcases le_total 1 c with h2 | h2
    · have e1 : min 1 c = 1 := min_eq_left h2
      have e2 : min 1 a ≤ 1 := min_le_left 1 a
      have e3 : 0 ≤ min 1 b := le_min zero_le_one hb
      linarith
    · rw [min_eq_right h1, min_eq_right h2]
      exact le_trans (min_le_right 1 a) h

/-- The series `∑ₙ 2^{-(n+1)} min(1, ρₙ(x,y))` of the levels `F n`. -/
private noncomputable def nagataMet {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) : ℝ :=
  ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y)

private theorem summable_nagataMet_term {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) :
    Summable fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) := by
  have hgeo : Summable (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1)) := by
    simpa only [pow_succ] using summable_geometric_two.mul_right (1 / 2 : ℝ)
  refine Summable.of_nonneg_of_le (fun n => ?_) (fun n => ?_) hgeo
  · exact mul_nonneg (by positivity) (le_min zero_le_one (nagataLev_nonneg _ _ x y))
  · exact mul_le_of_le_one_right (by positivity) (min_le_left _ _)

private theorem nagataMet_term_le {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) (n : ℕ) :
    (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) ≤ nagataMet g F x y :=
  (summable_nagataMet_term g F x y).le_tsum n fun j _ =>
    mul_nonneg (by positivity) (le_min zero_le_one (nagataLev_nonneg _ _ x y))

private theorem nagataMet_nonneg {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) : 0 ≤ nagataMet g F x y :=
  tsum_nonneg fun n => mul_nonneg (by positivity) (le_min zero_le_one (nagataLev_nonneg _ _ x y))

private theorem nagataMet_self {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X)) (x : X) :
    nagataMet g F x x = 0 := by
  unfold nagataMet
  simp [nagataLev_self]

private theorem nagataMet_symm {X : Type u} (g : Set X → X → ℝ) (F : ℕ → Set (Set X))
    (x y : X) : nagataMet g F x y = nagataMet g F y x := by
  unfold nagataMet
  exact tsum_congr fun n => by rw [nagataLev_symm]

private theorem nagataMet_triangle {X : Type u} [TopologicalSpace X] {F : ℕ → Set (Set X)}
    (hF : ∀ n, LocallyFiniteSet (F n)) (g : Set X → X → ℝ)
    (hz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0) (x y z : X) :
    nagataMet g F x z ≤ nagataMet g F x y + nagataMet g F y z := by
  have hs1 := summable_nagataMet_term g F x y
  have hs2 := summable_nagataMet_term g F y z
  unfold nagataMet
  rw [← hs1.tsum_add hs2]
  refine Summable.tsum_le_tsum (fun n => ?_) (summable_nagataMet_term g F x z) (hs1.add hs2)
  rw [← mul_add]
  exact mul_le_mul_of_nonneg_left
    (min_one_triangle (nagataLev_nonneg _ _ _ _) (nagataLev_nonneg _ _ _ _)
      (nagataLev_triangle (hF n) (g) (hz n) x y z)) (by positivity)

private theorem nagataMet_continuous_right {X : Type u} [TopologicalSpace X] {F : ℕ → Set (Set X)}
    (hF : ∀ n, LocallyFiniteSet (F n)) (g : Set X → X → ℝ)
    (hc : ∀ n, ∀ U ∈ F n, Continuous (g U))
    (hz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0) (x : X) :
    Continuous fun y => nagataMet g F x y := by
  have hgeo : Summable (fun n : ℕ => (1 / 2 : ℝ) ^ (n + 1)) := by
    simpa only [pow_succ] using summable_geometric_two.mul_right (1 / 2 : ℝ)
  unfold nagataMet
  refine continuous_tsum (fun n => ?_) hgeo (fun n y => ?_)
  · have hl : Continuous fun y => nagataLev g (F n) x y :=
      (nagataLev_continuous (hF n) g (hc n) (hz n)).comp (continuous_const.prodMk continuous_id)
    fun_prop
  · rw [Real.norm_of_nonneg (mul_nonneg (by positivity)
      (le_min zero_le_one (nagataLev_nonneg _ _ _ _)))]
    exact mul_le_of_le_one_right (by positivity) (min_le_left _ _)

/-- Separation: for an open `U ∋ x`, some level `n` and some `ε > 0` make the capped distance from `x`
to every point outside `U` at least `ε`. -/
private theorem exists_levelBound {X : Type u} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) {F : ℕ → Set (Set X)} (hF : ∀ n, LocallyFiniteSet (F n))
    (hBeq : B = ⋃ n, F n) (g : Set X → X → ℝ)
    (hz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0)
    (hp : ∀ n, ∀ U ∈ F n, ∀ x, x ∈ U → 0 < g U x)
    (U : Set X) (hU : IsOpen U) (x : X) (hx : x ∈ U) :
    ∃ n : ℕ, ∃ ε > 0, ∀ y, y ∉ U → ε ≤ min 1 (nagataLev g (F n) x y) := by
  obtain ⟨A, hAB, hUA⟩ := hB.2 U hU ⟨x, hx⟩
  have hxA : x ∈ ⋃₀ A := by rw [← hUA]; exact hx
  obtain ⟨V, hVA, hxV⟩ := mem_sUnion.1 hxA
  have hVU : V ⊆ U := by
    rw [hUA]
    exact subset_sUnion_of_mem hVA
  have hVB : V ∈ B := hAB hVA
  rw [hBeq] at hVB
  obtain ⟨n, hn⟩ := mem_iUnion.1 hVB
  refine ⟨n, min 1 (g V x), lt_min one_pos (hp n V hn x hxV), fun y hy => ?_⟩
  have hyV : y ∉ V := fun h => hy (hVU h)
  have hle : |g V x - g V y| ≤ nagataLev g (F n) x y :=
    single_le_finsum (⟨V, hn⟩ : F n) (hasFiniteSupport_pair (hF n) g (hz n) x y)
      (fun U => abs_nonneg _)
  rw [hz n V hn y hyV, sub_zero, abs_of_pos (hp n V hn x hxV)] at hle
  exact min_le_min_left 1 hle

/-- Core construction: a regular space with a σ-locally finite base carrying cozero functions is
metrizable. -/
private theorem isMetrizable_of_locallyFinite_base {X : Type u} [TopologicalSpace X]
    (hreg : IsRegularSpace X) {B : Set (Set X)} (hB : IsBase B)
    {F : ℕ → Set (Set X)} (hF : ∀ n, LocallyFiniteSet (F n)) (hBeq : B = ⋃ n, F n)
    (g : Set X → X → ℝ)
    (hg : ∀ U : Set X, IsOpen U →
      Continuous (g U) ∧ (∀ x, 0 ≤ g U x) ∧ ∀ x, (0 < g U x ↔ x ∈ U)) :
    IsMetrizable X := by
  have hT1 : T1Space X := hreg.1
  have hFo : ∀ n, ∀ U ∈ F n, IsOpen U := fun n U hU =>
    hB.1 U (by rw [hBeq]; exact mem_iUnion.2 ⟨n, hU⟩)
  have hFc : ∀ n, ∀ U ∈ F n, Continuous (g U) := fun n U hU => (hg U (hFo n U hU)).1
  have hFz : ∀ n, ∀ U ∈ F n, ∀ x, x ∉ U → g U x = 0 := by
    intro n U hU x hx
    have h1 := (hg U (hFo n U hU)).2.1 x
    have h2 : ¬ (0 < g U x) := fun h => hx (((hg U (hFo n U hU)).2.2 x).1 h)
    exact le_antisymm (not_lt.1 h2) h1
  have hFp : ∀ n, ∀ U ∈ F n, ∀ x, x ∈ U → 0 < g U x := fun n U hU x hx =>
    ((hg U (hFo n U hU)).2.2 x).2 hx
  -- The metric.
  refine ⟨nagataMet g F, ⟨⟨⟨nagataMet_self g F, nagataMet_nonneg g F,
    nagataMet_symm g F, nagataMet_triangle hF g hFz⟩, ?_⟩, ?_⟩⟩
  · -- Points are separated.
    intro x y hxy
    by_contra hne
    have hUo : IsOpen ({y}ᶜ : Set X) := isOpen_compl_singleton
    obtain ⟨n, ε, hε, hbd⟩ := exists_levelBound hB hF hBeq g hFz hFp {y}ᶜ hUo x
      (mem_compl_singleton_iff.2 hne)
    have h1 := hbd y (by simp)
    have h2 := nagataMet_term_le g F x y n
    have h3 : 0 < (1 / 2 : ℝ) ^ (n + 1) * ε := mul_pos (by positivity) hε
    have h4 : (1 / 2 : ℝ) ^ (n + 1) * ε ≤ (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) :=
      mul_le_mul_of_nonneg_left h1 (by positivity)
    linarith
  · -- The metric topology is the given one.
    refine TopologicalSpace.ext_iff.2 fun U => ?_
    rw [isOpen_metricTopology_iff]
    constructor
    · intro h
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      obtain ⟨r, hr, hball⟩ := h x hx
      refine ⟨{y | nagataMet g F x y < r}, fun y hy => hball y hy, ?_, ?_⟩
      · exact isOpen_lt (nagataMet_continuous_right hF g hFc hFz x) continuous_const
      · show nagataMet g F x x < r
        rw [nagataMet_self]
        exact hr
    · intro hU x hx
      obtain ⟨n, ε, hε, hbd⟩ := exists_levelBound hB hF hBeq g hFz hFp U hU x hx
      refine ⟨(1 / 2 : ℝ) ^ (n + 1) * ε, mul_pos (by positivity) hε, fun y hy => ?_⟩
      by_contra hyU
      have h1 := hbd y hyU
      have h2 := nagataMet_term_le g F x y n
      have h3 : (1 / 2 : ℝ) ^ (n + 1) * ε ≤ (1 / 2 : ℝ) ^ (n + 1) * min 1 (nagataLev g (F n) x y) :=
        mul_le_mul_of_nonneg_left h1 (by positivity)
      linarith

/-- Engelking 4.4.7. (Nagata–Smirnov.) A topological space is metrizable exactly when it is regular and has a
base that is σ-locally finite as a family of sets. -/
theorem isMetrizable_iff_isRegularSpace_and_exists_isBase_isSigmaLocallyFiniteSet
    (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔
      IsRegularSpace X ∧ ∃ B : Set (Set X), IsBase B ∧ IsSigmaLocallyFiniteSet B := by
  constructor
  · intro hX
    obtain ⟨B, hB, hsig⟩ := exists_isBase_isSigmaLocallyFiniteSet_of_isMetrizable hX
    have hM : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 hX
    exact ⟨isRegularSpace_iff.2 ⟨inferInstance, inferInstance⟩, B, hB, hsig⟩
  · rintro ⟨hreg, B, hB, hsig⟩
    have hPN : IsPerfectlyNormal X :=
      isPerfectlyNormal_of_isRegularSpace_of_exists_isBase_isSigmaLocallyFiniteSet hreg
        ⟨B, hB, hsig⟩
    obtain ⟨F, hF, hBeq⟩ := hsig
    obtain ⟨g, hg⟩ := exists_fun_all hPN
    exact isMetrizable_of_locallyFinite_base hreg hB hF hBeq g hg

end Engelking
