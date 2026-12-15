/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module
public import Mathlib.Analysis.Normed.Group.AddCircle
public import Mathlib.Analysis.Normed.Group.Constructions
import Mathlib.LinearAlgebra.FiniteDimensional.Basic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sparse approximation in the torus

This is a geometric alternative to the Fourier minorant argument in §5.1
of *A Bohr recurrent set of integers with a finitely colorable distance
graph*, submitted by Ryan Alweiss, Hexagon 2612.01885v1 (2026), AI-generated
by OpenAI Codex GPT-6.3 Astra Persistent.

For a homomorphism from a finite product to the d-torus, a bounded number
of coordinate groups already approximates the whole image. To see this,
take one coordinate per occupied cell of a fine finite mesh of all
single-coordinate images. Let H be the sum of the chosen coordinate images.

For a single-coordinate image x, each multiple n x is within ε of H. Lift
the difference to a vector uₙ of norm at most ε. Then uₙ + u₁ − uₙ₊₁ maps
into H and has norm at most 3ε. Summing to the finite order of x shows that
u₁ belongs to the real span of short vectors mapping into H. Hence modulo H
all sums of such x lift to this same span. Express a lift in a basis of at
most d short vectors, then round the coefficients to integers. This gives a
point of H at distance at most 3d ε.

This argument was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Function Set Topology BigOperators
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

/-- A finite power of the additive circle with the sup norm. -/
public abbrev Tor (d : ℕ) := Fin d → UnitAddCircle
private abbrev Vec (d : ℕ) := Fin d → ℝ
variable {d : ℕ}

private def red : Vec d →+ Tor d := AddMonoidHom.pi fun i =>
  (QuotientAddGroup.mk' (AddSubgroup.zmultiples (1:ℝ))).comp (Pi.evalAddMonoidHom _ i)

private theorem red_norm (x : Vec d) : ‖red x‖ ≤ ‖x‖ := by
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
  intro i
  apply le_trans _ (norm_le_pi_norm x i)
  change ‖(x i : UnitAddCircle)‖ ≤ ‖x i‖
  rw [UnitAddCircle.norm_eq, Real.norm_eq_abs]
  simpa using round_le (x i) 0

private theorem red_lift (x : Tor d) : ∃ v : Vec d, red v = x ∧ ‖v‖ ≤ ‖x‖ := by
  have hv (i : Fin d) : ∃ t : ℝ, (t : UnitAddCircle) = x i ∧ |t| = ‖x i‖ := by
    obtain ⟨t, ht⟩ := QuotientAddGroup.mk'_surjective (AddSubgroup.zmultiples (1:ℝ)) (x i)
    change (t : UnitAddCircle) = x i at ht
    refine ⟨t - round t, ?_, by rw [← ht, UnitAddCircle.norm_eq]⟩
    have hz : ((round t : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff _).mpr ⟨round t, by simp⟩
    rw [AddCircle.coe_sub, hz, sub_zero, ht]
  choose v hv1 hv2 using hv
  exact ⟨v, funext hv1, (pi_norm_le_iff_of_nonneg (norm_nonneg x)).mpr fun i => by
    rw [Real.norm_eq_abs, hv2]; exact norm_le_pi_norm x i⟩

private def lattice (H : AddSubgroup (Tor d)) (ε : ℝ) : Set (Vec d) :=
  {v | red v ∈ H ∧ ‖v‖ ≤ 3*ε}

private theorem rounding (H : AddSubgroup (Tor d)) {ε : ℝ} (he : 0 < ε) (v : Vec d)
    (hv : v ∈ Submodule.span ℝ (lattice H ε)) :
    ∃ u : Vec d, red u ∈ H ∧ ‖v-u‖ ≤ d * (3*ε) := by
  classical
  obtain ⟨B, hs, heq, hi⟩ := exists_linearIndependent ℝ (lattice H ε)
  have hf := hi.finite
  let _ := Fintype.ofFinite B
  have hcard : Fintype.card B ≤ d := by simpa [Vec] using hi.fintype_card_le_finrank
  rw [← heq] at hv
  obtain ⟨f, h⟩ := Submodule.mem_span_iff_of_fintype.mp hv
  let u := ∑ b : B, round (f b) • b.val
  refine ⟨u, ?_, ?_⟩
  · unfold u
    rw [map_sum]
    exact H.sum_mem (fun b _ => by rw [map_zsmul]; exact H.zsmul_mem (hs b.property).1 _)
  unfold u
  rw [← h, ← Finset.sum_sub_distrib]
  refine (norm_sum_le _ _).trans ?_
  have hbound (b : B) : ‖f b • b.val - round (f b) • b.val‖ ≤ 3*ε := by
    rw [← Int.cast_smul_eq_zsmul ℝ, ← sub_smul, norm_smul, Real.norm_eq_abs]
    exact (mul_le_of_le_one_left (norm_nonneg _)
      ((abs_sub_round _).trans (by norm_num))).trans (hs b.property).2
  exact (Finset.sum_le_sum (fun b _ => hbound b)).trans (by
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) (by positivity))

private theorem span_small (H : AddSubgroup (Tor d)) {ε : ℝ} (he : 0 < ε) (x : Tor d)
    (hx : IsOfFinAddOrder x) (h : ∀ n : ℕ, ∃ a ∈ H, ‖n • x - a‖ ≤ ε) :
    ∃ v ∈ Submodule.span ℝ (lattice H ε), x - red v ∈ H := by
  choose a ha ha' using h
  choose u hu hu' using fun n => red_lift (n • x - a n)
  have ub (n : ℕ) : ‖u n‖ ≤ ε := (hu' n).trans (ha' n)
  let P := Submodule.span ℝ (lattice H ε)
  have small (v : Vec d) (hv : red v ∈ H) (h' : ‖v‖ ≤ 3 * ε) : v ∈ P :=
    Submodule.subset_span (show v ∈ lattice H ε from ⟨hv,h'⟩)
  have step (m : ℕ) : u m + u 1 - u (m+1) ∈ P := by
    apply small
    · rw [map_sub, map_add, hu, hu, hu, add_smul]
      convert H.sub_mem (ha (m+1)) (H.add_mem (ha m) (ha 1)) using 1
      abel
    · exact (norm_sub_le _ _).trans (by
        linarith [ub m, ub 1, ub (m+1), norm_add_le (u m) (u 1)])
  have all (m : ℕ) : m • u 1 - u m ∈ P := by
    induction m with
    | zero =>
      simp only [zero_smul, zero_sub]
      apply P.neg_mem
      apply small
      · rw [hu, zero_smul, zero_sub]
        exact H.neg_mem (ha _)
      · linarith [ub 0]
    | succ m ih =>
      convert P.add_mem ih (step m) using 1
      rw [succ_nsmul]
      abel
  obtain ⟨m, hm, hm'⟩ := hx.exists_nsmul_eq_zero
  have hm'' : u m ∈ P := by
    apply small
    · rw [hu, hm', zero_sub]
      exact H.neg_mem (ha m)
    · linarith [ub m]
  have hp : (m : ℝ) • u 1 ∈ P := by
    rw [Nat.cast_smul_eq_nsmul]
    simpa using P.add_mem (all m) hm''
  refine ⟨u 1, ?_, ?_⟩
  · have hn : (m : ℝ) ≠ 0 := by positivity
    simpa [smul_smul, hn] using P.smul_mem (m : ℝ)⁻¹ hp
  · rw [hu, one_smul, sub_sub_cancel]
    exact ha _

/-- A finite palette separating torus points up to a prescribed accuracy. -/
public theorem mesh (d : ℕ) {ε : ℝ} (he : 0 < ε) :
    ∃ (L : ℕ) (c : Tor d → Fin L), ∀ x y, c x = c y → ‖x-y‖ < ε := by
  classical
  obtain ⟨S, _, hs, hS⟩ := (isCompact_univ (X := Tor d)).finite_cover_balls (half_pos he)
  let _ := hs.fintype
  have h (x : Tor d) : ∃ a : S, dist x a.val < ε/2 := by
    obtain ⟨z,hz,h⟩ := mem_iUnion₂.mp (hS (mem_univ x))
    exact ⟨⟨z,hz⟩, h⟩
  choose c hc using h
  refine ⟨Fintype.card S, (Fintype.equivFin S) ∘ c, fun x y hxy => ?_⟩
  have h' : c x = c y := (Fintype.equivFin S).injective hxy
  rw [← dist_eq_norm]
  have hx := hc x
  rw [h'] at hx
  exact (dist_triangle_right x y (c y).val).trans_lt (by linarith [hc y])

section Product

variable {ι : Type} [Fintype ι] {A : ι → Type} [∀ i, AddCommGroup (A i)]

private def Supported (A : ι → Type) [∀ i, AddCommGroup (A i)]
    (F : Finset ι) : AddSubgroup ((i : ι) → A i) where
  carrier := {x | ∀ i ∉ F, x i = 0}
  zero_mem' := fun _ _ => rfl
  add_mem' := by
    intro x y hx hy i hi
    rw [Pi.add_apply, hx i hi, hy i hi, add_zero]
  neg_mem' := by
    intro x hx i hi
    rw [Pi.neg_apply, hx i hi, neg_zero]

omit [Fintype ι] in
private theorem add_axes [Finite ι] [∀ i, Finite (A i)] [DecidableEq ι]
    (χ : ((i : ι) → A i) →+ Tor d) {ε : ℝ} (he : 0 < ε)
    (H : AddSubgroup (Tor d))
    (h : ∀ i (a : A i), ∃ u ∈ H, ‖χ (Pi.single i a) - u‖ ≤ ε)
    (x : (i : ι) → A i) : ∃ w ∈ H, ‖χ x - w‖ ≤ d * (3*ε) := by
  let _ := Fintype.ofFinite ι
  have aux (i : ι) : ∃ v ∈ Submodule.span ℝ (lattice H ε),
      χ (Pi.single i (x i)) - red v ∈ H := by
    let ψ := χ.comp (AddMonoidHom.single A i)
    apply span_small H he
    · obtain ⟨n, hn, he⟩ := (isOfFinAddOrder_of_finite (x i)).exists_nsmul_eq_zero
      refine isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨n, hn, ?_⟩
      change n • ψ (x i) = 0
      rw [← map_nsmul, he, map_zero]
    intro n
    change ∃ u ∈ H, ‖n • ψ (x i) - u‖ ≤ ε
    rw [← map_nsmul]
    exact h i _
  choose v hv h' using aux
  obtain ⟨u, hu, hbound⟩ := rounding H he (∑ i, v i) (Submodule.sum_mem _ fun i _ => hv i)
  have hm : χ x - red (∑ i, v i) ∈ H := by
    have hm := H.sum_mem (t := Finset.univ) (fun i _ => h' i)
    rwa [Finset.sum_sub_distrib, ← map_sum, ← map_sum, Finset.univ_sum_single] at hm
  refine ⟨_, H.add_mem hm hu, ?_⟩
  rw [← sub_sub, sub_sub_cancel, ← map_sub]
  exact (red_norm _).trans hbound

/-- A bounded number of coordinate subgroups already approximates the entire image.
The bound depends only on the dimension and the tolerance. -/
public theorem sparse (d : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ L : ℕ, ∀ {ι : Type} [Fintype ι] {A : ι → Type} [∀ i, AddCommGroup (A i)]
      [∀ i, Finite (A i)] (χ : ((i : ι) → A i) →+ Tor d),
      ∃ F : Finset ι, F.card ≤ L ∧ ∀ x, ∃ y, (∀ i ∉ F, y i = 0) ∧ ‖χ x - χ y‖ < δ := by
  classical
  let ε := δ / (3 * d + 1)
  have he : 0 < ε := by unfold ε; positivity
  obtain ⟨L, c, hc⟩ := mesh d he
  refine ⟨L, fun {ι} _ {A} _ _ χ => ?_⟩
  cases isEmpty_or_nonempty ι with
  | inl h =>
    exact ⟨∅, by simp, fun x => ⟨x, fun i _ => isEmptyElim i, by simpa using hδ⟩⟩
  | inr hi =>
    obtain ⟨j⟩ := hi
    have choose_color (t : Fin L) : ∃ i : ι, ∃ a : A i,
        (∃ k, ∃ v : A k, c (χ (Pi.single k v)) = t) → c (χ (Pi.single i a)) = t := by
      by_cases h : ∃ k, ∃ v : A k, c (χ (Pi.single k v)) = t
      · obtain ⟨i, a, he⟩ := h
        exact ⟨i, a, fun _ => he⟩
      · exact ⟨j, 0, fun hh => (h hh).elim⟩
    choose i a ha using choose_color
    let F := Finset.univ.image i
    let H := (Supported A F).map χ
    refine ⟨F, Finset.card_image_le.trans (by simp), fun x => ?_⟩
    have h (k : ι) (b : A k) : ∃ u ∈ H, ‖χ (Pi.single k b) - u‖ ≤ ε := by
      let t := c (χ (Pi.single k b))
      refine ⟨χ (Pi.single (i t) (a t)), ⟨_, ?_, rfl⟩, (hc _ _ (ha t ⟨k, b, rfl⟩).symm).le⟩
      intro v hv
      exact Pi.single_eq_of_ne (by
        rintro rfl
        exact hv (Finset.mem_image_of_mem _ (Finset.mem_univ _))) _
    obtain ⟨w, ⟨y, hy, rfl⟩, hw⟩ := add_axes χ he H h x
    refine ⟨y, hy, hw.trans_lt ?_⟩
    have hm : ε * (3 * d + 1) = δ := div_mul_cancel₀ _ (by positivity)
    nlinarith

end Product
end
end TopologyByExample.OpenProblems.Solutions.Bohr
