/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.Polyhedron
import Mathlib.Topology.UrysohnsLemma

/-!
# Extending a map to the join of two polyhedra

Let `K₁` and `K₂` be finite simplicial complexes and let `f` be a map of a closed set `F` to the
realization of their join. There are a closed set `E` and a map `g` of `E` to the realization of
`K₁` such that, whenever `g` extends over an open set `U`, the map `f` extends over an open set that
contains `U` and `F`. Here `E` is the set of all points of a neighbourhood of `F` that are sent to
points of the join not too close to the second factor, and `g` is the first coordinate.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.JoinDim

open QagtPartQ1

variable {m n : ℕ}

/-- The join of two simplicial complexes. -/
def joinC (K₁ : Set (Finset (Fin m))) (K₂ : Set (Finset (Fin n))) : Set (Finset (Fin (m + n))) :=
  {s | (∃ a ∈ K₁, ∀ i, Fin.castAdd n i ∈ s → i ∈ a) ∧ ∃ b ∈ K₂, ∀ j, Fin.natAdd m j ∈ s → j ∈ b}

variable {K₁ : Set (Finset (Fin m))} {K₂ : Set (Finset (Fin n))}

theorem isSimplicialComplex_joinC (h₁ : IsSimplicialComplex m K₁) (h₂ : IsSimplicialComplex n K₂) :
    IsSimplicialComplex (m + n) (joinC K₁ K₂) := by
  refine ⟨Nat.add_pos_left h₁.1 n, fun k ↦ ?_, ?_⟩
  · refine Fin.addCases (fun i ↦ ?_) (fun j ↦ ?_) k
    · refine ⟨⟨{i}, h₁.2.1 i, fun i' h ↦ ?_⟩, {⟨0, h₂.1⟩}, h₂.2.1 _, fun j h ↦ ?_⟩
      · simpa using h
      · have := congrArg Fin.val (Finset.mem_singleton.1 h)
        simp at this
        omega
    · refine ⟨⟨{⟨0, h₁.1⟩}, h₁.2.1 _, fun i h ↦ ?_⟩, {j}, h₂.2.1 j, fun j' h ↦ ?_⟩
      · have := congrArg Fin.val (Finset.mem_singleton.1 h)
        simp at this
        omega
      · simpa using h
  · rintro s ⟨⟨a, ha, has⟩, b, hb, hbs⟩ t hts
    exact ⟨⟨a, ha, fun i h ↦ has i (hts h)⟩, b, hb, fun j h ↦ hbs j (hts h)⟩

/-- The first group of coordinates. -/
def left (x : Fin (m + n) → ℝ) : Fin m → ℝ := fun i ↦ x (Fin.castAdd n i)

/-- The second group of coordinates. -/
def right (x : Fin (m + n) → ℝ) : Fin n → ℝ := fun j ↦ x (Fin.natAdd m j)

theorem append_left_right (x : Fin (m + n) → ℝ) : Fin.append (left x) (right x) = x := by
  funext k
  refine Fin.addCases (fun i ↦ ?_) (fun j ↦ ?_) k
  · rw [Fin.append_left]; rfl
  · rw [Fin.append_right]; rfl

theorem append_mem (p : Fin m → ℝ) (q : Fin n → ℝ) :
    Fin.append p q ∈ GeomRealization (joinC K₁ K₂) ↔
      (∀ i, 0 ≤ p i) ∧ (∀ j, 0 ≤ q j) ∧ ∑ i, p i + ∑ j, q j = 1 ∧
        (∃ a ∈ K₁, ∀ i, p i ≠ 0 → i ∈ a) ∧ ∃ b ∈ K₂, ∀ j, q j ≠ 0 → j ∈ b := by
  classical
  constructor
  · rintro ⟨h0, h1, s, ⟨⟨a, ha, has⟩, b, hb, hbs⟩, hs⟩
    refine ⟨fun i ↦ ?_, fun j ↦ ?_, ?_, ⟨a, ha, fun i hi ↦ has i (hs _ ?_)⟩, b, hb,
      fun j hj ↦ hbs j (hs _ ?_)⟩
    · simpa only [Fin.append_left] using h0 (Fin.castAdd n i)
    · simpa only [Fin.append_right] using h0 (Fin.natAdd m j)
    · rw [Fin.sum_univ_add] at h1
      simpa only [Fin.append_left, Fin.append_right] using h1
    · rwa [Fin.append_left]
    · rwa [Fin.append_right]
  · rintro ⟨hp, hq, h1, ⟨a, ha, has⟩, b, hb, hbs⟩
    refine ⟨fun k ↦ ?_, ?_, Finset.univ.filter fun k ↦ Fin.append p q k ≠ 0,
      ⟨⟨a, ha, fun i hi ↦ has i ?_⟩, b, hb, fun j hj ↦ hbs j ?_⟩, fun k hk ↦ ?_⟩
    · refine Fin.addCases (fun i ↦ ?_) (fun j ↦ ?_) k
      · rw [Fin.append_left]; exact hp i
      · rw [Fin.append_right]; exact hq j
    · rw [Fin.sum_univ_add]
      simpa only [Fin.append_left, Fin.append_right] using h1
    · simpa only [Finset.mem_filter, Finset.mem_univ, true_and, Fin.append_left] using hi
    · simpa only [Finset.mem_filter, Finset.mem_univ, true_and, Fin.append_right] using hj
    · simpa using hk

theorem mem_iff (x : Fin (m + n) → ℝ) : x ∈ GeomRealization (joinC K₁ K₂) ↔
      (∀ i, 0 ≤ left x i) ∧ (∀ j, 0 ≤ right x j) ∧ ∑ i, left x i + ∑ j, right x j = 1 ∧
        (∃ a ∈ K₁, ∀ i, left x i ≠ 0 → i ∈ a) ∧ ∃ b ∈ K₂, ∀ j, right x j ≠ 0 → j ∈ b := by
  rw [← append_mem, append_left_right]

theorem continuous_left : Continuous (left : (Fin (m + n) → ℝ) → Fin m → ℝ) :=
  continuous_pi fun _ ↦ continuous_apply _

theorem continuous_right : Continuous (right : (Fin (m + n) → ℝ) → Fin n → ℝ) :=
  continuous_pi fun _ ↦ continuous_apply _

theorem continuous_append :
    Continuous fun p : (Fin m → ℝ) × (Fin n → ℝ) ↦ Fin.append p.1 p.2 := by
  refine continuous_pi fun k ↦ ?_
  refine Fin.addCases (fun i ↦ ?_) (fun j ↦ ?_) k
  · simp only [Fin.append_left]
    fun_prop
  · simp only [Fin.append_right]
    fun_prop

/-- The function that is `0` up to `1/4`, `1` from `3/4` on, and linear in between. -/
noncomputable def ramp (t : ℝ) : ℝ := max 0 (min 1 (2 * t - 1 / 2))

/-- The factor for the coordinates of the second group. -/
noncomputable def fac (t : ℝ) : ℝ := ramp t / max t (1 / 4)

/-- The factor for the coordinates of the first group. -/
noncomputable def fac' (t : ℝ) : ℝ := (1 - ramp t) / max (1 - t) (1 / 4)

theorem ramp_nonneg (t : ℝ) : 0 ≤ ramp t := le_max_left _ _

theorem ramp_le_one (t : ℝ) : ramp t ≤ 1 := max_le zero_le_one (min_le_left _ _)

theorem ramp_eq_one {t : ℝ} (h : 3 / 4 ≤ t) : ramp t = 1 := by
  rw [ramp, min_eq_left (by linarith), max_eq_right zero_le_one]

theorem ramp_eq_zero {t : ℝ} (h : t ≤ 1 / 4) : ramp t = 0 :=
  max_eq_left ((min_le_right _ _).trans (by linarith))

theorem continuous_ramp : Continuous ramp := by unfold ramp; fun_prop

theorem continuous_fac : Continuous fac :=
  continuous_ramp.div (by fun_prop) fun t ↦ (lt_max_of_lt_right (by norm_num)).ne'

theorem continuous_fac' : Continuous fac' :=
  (continuous_const.sub continuous_ramp).div (by fun_prop)
    fun t ↦ (lt_max_of_lt_right (by norm_num)).ne'

theorem fac_nonneg (t : ℝ) : 0 ≤ fac t :=
  div_nonneg (ramp_nonneg t) (le_max_of_le_right (by norm_num))

theorem fac'_nonneg (t : ℝ) : 0 ≤ fac' t :=
  div_nonneg (sub_nonneg.2 (ramp_le_one t)) (le_max_of_le_right (by norm_num))

theorem fac_mul (t : ℝ) : fac t * t = ramp t := by
  rcases le_total t (1 / 4) with h | h
  · rw [fac, ramp_eq_zero h, zero_div, zero_mul]
  · rw [fac, max_eq_left h, div_mul_cancel₀]
    linarith

theorem fac'_eq {t : ℝ} (h : t ≤ 3 / 4) : fac' t = (1 - ramp t) / (1 - t) := by
  rw [fac', max_eq_left (by linarith)]

theorem fac'_eq_zero {t : ℝ} (h : 3 / 4 ≤ t) : fac' t = 0 := by
  rw [fac', ramp_eq_one h, sub_self, zero_div]

theorem fac'_mul (t : ℝ) : fac' t * (1 - t) = 1 - ramp t := by
  rcases le_total t (3 / 4) with h | h
  · rw [fac'_eq h, div_mul_cancel₀]
    linarith
  · rw [fac'_eq_zero h, ramp_eq_one h, sub_self, zero_mul]

variable {X : Type} [TopologicalSpace X] [NormalSpace X]

/-- The first coordinate of a map to the join controls the domains of its extensions. -/
theorem exists_controlling (h₁ : IsSimplicialComplex m K₁) (h₂ : IsSimplicialComplex n K₂)
    {F : Set X} (hF : IsClosed F) {f : F → GeomRealization (joinC K₁ K₂)} (hf : Continuous f) :
    ∃ (E : Set X) (g : X → Fin m → ℝ), IsClosed E ∧ ContinuousOn g E ∧
      MapsTo g E (GeomRealization K₁) ∧
      ∀ (U : Set X) (G : X → Fin m → ℝ), IsOpen U → E ⊆ U → ContinuousOn G U →
        MapsTo G U (GeomRealization K₁) → EqOn G g E →
        ∃ (V : Set X) (H : X → Fin (m + n) → ℝ), IsOpen V ∧ U ⊆ V ∧ F ⊆ V ∧ ContinuousOn H V ∧
          MapsTo H V (GeomRealization (joinC K₁ K₂)) ∧ ∀ x : F, H x = (f x).val := by
  classical
  obtain ⟨φ, O, hφ, hO, hFO, hφO, hφF⟩ :=
    Polyhedron.exists_nhds_extension (isSimplicialComplex_joinC h₁ h₂) hF hf
  obtain ⟨w, hw0, hw1, hw⟩ := exists_continuous_zero_one_of_isClosed hO.isClosed_compl hF
    (disjoint_left.2 fun x hx hxF ↦ hx (hFO hxF))
  let p : X → Fin m → ℝ := fun x ↦ left (φ x)
  let q : X → Fin n → ℝ := fun x ↦ right (φ x)
  let t : X → ℝ := fun x ↦ ∑ j, q x j
  have hp : Continuous p := continuous_left.comp hφ
  have hq : Continuous q := continuous_right.comp hφ
  have ht : Continuous t := by fun_prop
  have hwO : ∀ x, w x ≠ 0 → x ∈ O := fun x h ↦ by_contra fun h' ↦ h (hw0 h')
  have hmem : ∀ x ∈ O, (∀ i, 0 ≤ p x i) ∧ (∀ j, 0 ≤ q x j) ∧ ∑ i, p x i + t x = 1 ∧
      (∃ a ∈ K₁, ∀ i, p x i ≠ 0 → i ∈ a) ∧ ∃ b ∈ K₂, ∀ j, q x j ≠ 0 → j ∈ b := fun x hx ↦
    (mem_iff (φ x)).1 (hφO x hx)
  have hEO : ∀ x, 1 / 4 ≤ w x → x ∈ O := fun x h ↦ hwO x (by linarith)
  let E : Set X := {x | 1 / 4 ≤ w x ∧ t x ≤ 3 / 4}
  have hE : IsClosed E :=
    (isClosed_le continuous_const w.continuous).inter (isClosed_le ht continuous_const)
  let g : X → Fin m → ℝ := fun x i ↦ p x i / (1 - t x)
  refine ⟨E, g, hE, ?_, ?_, ?_⟩
  · refine continuousOn_pi.2 fun i ↦ ?_
    exact ((continuous_apply i).comp hp).continuousOn.div (by fun_prop) fun x hx ↦ by
      have := hx.2
      exact (by linarith : (0 : ℝ) < 1 - t x).ne'
  · rintro x ⟨hx, hxt⟩
    obtain ⟨h1, -, h2, ⟨a, ha, has⟩, -⟩ := hmem x (hEO x hx)
    have hpos : (0 : ℝ) < 1 - t x := by linarith
    refine ⟨fun i ↦ div_nonneg (h1 i) hpos.le, ?_, a, ha, fun i hi ↦ has i fun h ↦ hi ?_⟩
    · rw [← Finset.sum_div, div_eq_one_iff_eq hpos.ne']
      linarith
    · change p x i / _ = 0
      rw [h, zero_div]
  intro U G hU hEU hG hGU hGE
  -- two auxiliary functions
  let v : X → ℝ := fun x ↦ max 0 (min 1 (4 * w x - 1))
  let u : X → ℝ := fun x ↦ max 0 (min 1 (4 - 4 * w x))
  have hv : Continuous v := by fun_prop
  have hu : Continuous u := by fun_prop
  have hv0 : ∀ x, 0 ≤ v x := fun x ↦ le_max_left _ _
  have hv1 : ∀ x, v x ≤ 1 := fun x ↦ max_le zero_le_one (min_le_left _ _)
  have hu0 : ∀ x, 0 ≤ u x := fun x ↦ le_max_left _ _
  have hu1 : ∀ x, u x ≤ 1 := fun x ↦ max_le zero_le_one (min_le_left _ _)
  -- the extension near `F` and the extension elsewhere
  let D : X → Fin (m + n) → ℝ := fun x ↦
    Fin.append (fun i ↦ ((1 - u x) + u x * fac' (t x)) * p x i)
      (fun j ↦ ((1 - u x) + u x * fac (t x)) * q x j)
  let B : X → Fin (m + n) → ℝ := fun x ↦
    Fin.append (fun i ↦ (1 - v x * ramp (t x)) * G x i) (fun j ↦ (v x * fac (t x)) * q x j)
  have hft := continuous_fac.comp ht
  have hft' := continuous_fac'.comp ht
  have hrt := continuous_ramp.comp ht
  have hD : Continuous D := by
    refine continuous_append.comp ((continuous_pi fun i ↦ ?_).prodMk (continuous_pi fun j ↦ ?_))
    · exact ((continuous_const.sub hu).add (hu.mul hft')).mul ((continuous_apply i).comp hp)
    · exact ((continuous_const.sub hu).add (hu.mul hft)).mul ((continuous_apply j).comp hq)
  have hB : ContinuousOn B U := by
    refine continuous_append.comp_continuousOn
      ((continuousOn_pi.2 fun i ↦ ?_).prodMk (continuousOn_pi.2 fun j ↦ ?_))
    · exact (continuous_const.sub (hv.mul hrt)).continuousOn.mul
        ((continuous_apply i).comp_continuousOn hG)
    · exact ((hv.mul hft).mul ((continuous_apply j).comp hq)).continuousOn
  have hDO : ∀ x ∈ O, D x ∈ GeomRealization (joinC K₁ K₂) := by
    intro x hx
    obtain ⟨h1, h2, h3, ⟨a, ha, has⟩, b, hb, hbs⟩ := hmem x hx
    refine (append_mem _ _).2 ⟨fun i ↦ mul_nonneg ?_ (h1 i), fun j ↦ mul_nonneg ?_ (h2 j), ?_,
      ⟨a, ha, fun i hi ↦ has i (right_ne_zero_of_mul hi)⟩,
      b, hb, fun j hj ↦ hbs j (right_ne_zero_of_mul hj)⟩
    · exact add_nonneg (sub_nonneg.2 (hu1 x)) (mul_nonneg (hu0 x) (fac'_nonneg _))
    · exact add_nonneg (sub_nonneg.2 (hu1 x)) (mul_nonneg (hu0 x) (fac_nonneg _))
    · rw [← Finset.mul_sum, ← Finset.mul_sum]
      have h4 : ∑ i, p x i = 1 - t x := by linarith
      rw [h4]
      change _ + _ * t x = 1
      linear_combination u x * fac'_mul (t x) + u x * fac_mul (t x)
  have hBU : ∀ x ∈ U, B x ∈ GeomRealization (joinC K₁ K₂) := by
    intro x hx
    obtain ⟨g1, g2, a, ha, has⟩ := hGU hx
    have hc : v x * ramp (t x) ≤ 1 :=
      (mul_le_of_le_one_right (hv0 x) (ramp_le_one _)).trans (hv1 x)
    have hq' : (∀ j, 0 ≤ v x * fac (t x) * q x j) ∧
        ∃ b ∈ K₂, ∀ j, v x * fac (t x) * q x j ≠ 0 → j ∈ b := by
      by_cases hxO : x ∈ O
      · obtain ⟨-, h2, -, -, b, hb, hbs⟩ := hmem x hxO
        exact ⟨fun j ↦ mul_nonneg (mul_nonneg (hv0 x) (fac_nonneg _)) (h2 j), b, hb,
          fun j hj ↦ hbs j (right_ne_zero_of_mul hj)⟩
      · have : v x = 0 := by
          have : w x = 0 := hw0 hxO
          simp only [v, this]
          norm_num
        simp only [this, zero_mul]
        exact ⟨fun j ↦ le_rfl, {⟨0, h₂.1⟩}, h₂.2.1 _, fun j hj ↦ absurd rfl hj⟩
    refine (append_mem _ _).2 ⟨fun i ↦ mul_nonneg (sub_nonneg.2 hc) (g1 i), hq'.1, ?_,
      ⟨a, ha, fun i hi ↦ has i (right_ne_zero_of_mul hi)⟩, hq'.2⟩
    rw [← Finset.mul_sum, ← Finset.mul_sum, g2]
    change _ + _ * t x = 1
    linear_combination v x * fac_mul (t x)
  have hDB : ∀ x ∈ U, 1 / 2 < w x → w x < 3 / 4 → D x = B x := by
    intro x _ h1 h2
    have hv' : v x = 1 := by
      simp only [v]
      rw [min_eq_left (by linarith), max_eq_right zero_le_one]
    have hu' : u x = 1 := by
      simp only [u]
      rw [min_eq_left (by linarith), max_eq_right zero_le_one]
    simp only [D, B, hv', hu', sub_self, zero_add, one_mul]
    congr 1
    funext i
    rcases le_total (t x) (3 / 4) with h | h
    · have hxE : x ∈ E := ⟨by linarith, h⟩
      rw [hGE hxE, fac'_eq h]
      change _ = _ * (p x i / _)
      ring
    · rw [fac'_eq_zero h, ramp_eq_one h, sub_self, zero_mul, zero_mul]
  let V : Set X := U ∪ {x | 1 / 2 < w x}
  let H : X → Fin (m + n) → ℝ := fun x ↦ if 1 / 2 < w x then D x else B x
  have hO1 : IsOpen {x | 1 / 2 < w x} := isOpen_lt continuous_const w.continuous
  have hO2 : IsOpen {x | w x < 3 / 4} := isOpen_lt w.continuous continuous_const
  refine ⟨V, H, hU.union hO1, subset_union_left, fun x hx ↦ .inr ?_, ?_, ?_, fun x ↦ ?_⟩
  · have : w x = 1 := hw1 hx
    change 1 / 2 < w x
    rw [this]
    norm_num
  · intro x hx
    refine ContinuousAt.continuousWithinAt ?_
    by_cases h : 1 / 2 < w x
    · refine hD.continuousAt.congr ?_
      filter_upwards [hO1.mem_nhds h] with y hy
      exact (ite_eq_left hy).symm
    · have hxU : x ∈ U := hx.resolve_right h
      refine (hB.continuousAt (hU.mem_nhds hxU)).congr ?_
      filter_upwards [hU.mem_nhds hxU, hO2.mem_nhds (by linarith : w x < 3 / 4)] with y hy hy2
      by_cases h' : 1 / 2 < w y
      · exact ((ite_eq_left h').trans (hDB y hy h' hy2)).symm
      · exact (ite_eq_right h').symm
  · intro x hx
    by_cases h : 1 / 2 < w x
    · simp only [H, ite_eq_left h]
      exact hDO x (hEO x (by linarith))
    · simp only [H, ite_eq_right h]
      exact hBU x (hx.resolve_right h)
  · have h1 : w x = 1 := hw1 x.property
    have hu' : u x = 0 := by
      simp only [u, h1]
      norm_num
    have h2 : (1 : ℝ) / 2 < w x := by rw [h1]; norm_num
    simp only [H, ite_eq_left h2, D, hu', sub_zero, zero_mul, add_zero, one_mul]
    rw [← hφF x]
    exact append_left_right _

end TopologyByExample.OpenProblems.Resolved.JoinDim
