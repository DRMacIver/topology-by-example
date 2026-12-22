/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin032
import Mathlib.Tactic.TypeStar

/-!
# Normalised fillings in the cyclic resolution

Choosing a group element singles out one coefficient. Requiring that coefficient
to vanish in even degrees and all other coefficients to vanish in odd degrees
gives unique lifts of cycles. Translating the chosen element along with the
cycle makes this choice equivariant.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.CyclicChains

variable {G A : Type*} [CommGroup G] [Fintype G] [MulAction G A]

/-- Alternate the generator difference in even degrees and the norm in odd degrees. -/
def alt (g : G) (n : ℕ) : (A →₀ ℤ) →ₗ[ℤ] (A →₀ ℤ) :=
  if Even n then diff g else norm G

/-- Consecutive differentials compose to zero on any permutation module. -/
theorem alt_alt (g : G) (n : ℕ) (x : A →₀ ℤ) : alt g n (alt g (n + 1) x) = 0 := by
  by_cases he : Even n
  · simpa only [alt, Nat.even_add_one, he, not_true_eq_false, ite_true, ite_false] using
      diff_norm g x
  simpa only [alt, Nat.even_add_one, he, not_false_eq_true, ite_true, ite_false] using
    norm_diff g x

/-- Translation commutes with both differentials. -/
theorem alt_translate (g : G) (n : ℕ) (h : G) (x : A →₀ ℤ) :
    alt g n (translate h x) = translate h (alt g n x) := by
  have commute (k : G) : translate k (translate h x) = translate h (translate k x) := by
    rw [← translate_mul, mul_comm, translate_mul]
  unfold alt
  split
  · simp only [diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub, commute]
  simp only [norm, LinearMap.sum_apply, map_sum, commute]

omit [CommGroup G] [Fintype G] in
/-- A normalised chain vanishes at the chosen point in even degrees,
and away from that point in odd degrees. -/
def Normalized (n : ℕ) (a : G) (x : G →₀ ℤ) : Prop :=
  if Even n then x a = 0 else ∀ b, b ≠ a → x b = 0

section Coefficients

omit [CommGroup G] [Fintype G]

/-- The zero chain satisfies both conditions. -/
theorem normalized_zero (n : ℕ) (a : G) : Normalized n a 0 := by
  simp [Normalized]

/-- The sum of two normalised chains is normalised. -/
theorem normalized_add {n : ℕ} {a : G} {x y : G →₀ ℤ} (hx : Normalized n a x)
    (hy : Normalized n a y) : Normalized n a (x + y) := by
  by_cases he : Even n <;> simp only [Normalized, he, ↓reduceIte] at hx hy ⊢
  · simp [hx, hy]
  intro b hb
  simp [hx b hb, hy b hb]

/-- Integer multiples of normalised chains are normalised. -/
theorem normalized_zsmul {n : ℕ} {a : G} {x : G →₀ ℤ} (k : ℤ) (hx : Normalized n a x) :
    Normalized n a (k • x) := by
  by_cases he : Even n <;> simp only [Normalized, he, ↓reduceIte] at hx ⊢
  · simp [hx]
  intro b hb
  simp [hx b hb]

end Coefficients

/-- The norm of a single term has the same coefficient at every group element. -/
theorem norm_single_apply (a b : G) (c : ℤ) : norm G (Finsupp.single a c) b = c := by
  classical
  simp only [norm, LinearMap.sum_apply, Finset.sum_apply', translate_apply, smul_eq_mul]
  rw [Finset.sum_eq_single (b * a⁻¹)]
  · simp
  · intro k _ hk
    apply Finsupp.single_eq_of_ne
    exact fun e ↦ hk (eq_mul_inv_of_mul_eq ((inv_mul_eq_iff_eq_mul.mp e).symm))
  simp

omit [Fintype G] in
private theorem one_orbit (a b : G) : () = () ↔ ∃ h : G, h • b = a :=
  ⟨fun _ ↦ ⟨a * b⁻¹, by simp⟩, fun _ ↦ rfl⟩

variable {g : G} (hg : ∀ h : G, h ∈ Submonoid.powers g)

include hg in
omit [Fintype G] in
private theorem coeff_eq {x : G →₀ ℤ} (hx : diff g x = 0) (a b : G) : x a = x b := by
  have h := congrArg (fun y : G →₀ ℤ ↦ y a) (invariant hg hx (a * b⁻¹))
  simpa [translate_apply] using h.symm

include hg in
/-- The kernel contains no nonzero normalised chain. -/
theorem normalized_kernel (n : ℕ) (a : G) (x : G →₀ ℤ)
    (hn : Normalized n a x) (hx : alt g n x = 0) : x = 0 := by
  by_cases he : Even n
  · rw [Normalized, ite_eq_left he] at hn
    rw [alt, ite_eq_left he] at hx
    ext b
    exact (coeff_eq hg hx b a).trans hn
  rw [Normalized, ite_eq_right he] at hn
  rw [alt, ite_eq_right he] at hx
  have hs : x = Finsupp.single a (x a) := by
    ext b
    by_cases hb : b = a
    · simp [hb]
    simp [hn b hb, Finsupp.single_eq_of_ne hb]
  have ha := congrArg (fun y : G →₀ ℤ ↦ y a) hx
  rw [hs] at ha
  simp only [norm_single_apply, Finsupp.zero_apply] at ha
  rw [hs, ha, Finsupp.single_zero]

include hg in
/-- Every cycle has a preimage with the prescribed coefficient condition. -/
theorem exists_normalized (n : ℕ) (a : G) (x : G →₀ ℤ)
    (hx : alt g (n + 1) x = 0) :
    ∃ y : G →₀ ℤ, Normalized n a y ∧ alt g n y = x := by
  by_cases he : Even n
  · rw [alt, ite_eq_right (mt Nat.even_add_one.mp (not_not.mpr he))] at hx
    have hp := (project_norm (fun _ : G ↦ ()) one_orbit x).symm
    rw [hx, map_zero, ← smul_zero (Fintype.card G)] at hp
    obtain ⟨z, hz⟩ := ker_project hg (fun _ : G ↦ ()) one_orbit
      (fun _ ↦ ⟨1, rfl⟩) (nsmul_right_injective Fintype.card_ne_zero hp)
    refine ⟨z - norm G (Finsupp.single a (z a)), ?_, ?_⟩
    · simp only [Normalized, he, ite_true, Finsupp.sub_apply, norm_single_apply, sub_self]
    rw [alt, ite_eq_left he, map_sub, diff_norm, sub_zero, hz]
  rw [alt, ite_eq_left (Nat.even_add_one.mpr he)] at hx
  refine ⟨Finsupp.single a (x a), ?_, ?_⟩
  · rw [Normalized, ite_eq_right he]
    exact fun _ hb ↦ Finsupp.single_eq_of_ne hb
  rw [alt, ite_eq_right he]
  ext b
  rw [norm_single_apply, coeff_eq hg hx a b]

/-- The normalised preimage of a cycle, taken to be zero for non-generators
and for chains which are not cycles. -/
def fill (g : G) (n : ℕ) (a : G) (x : G →₀ ℤ) : G →₀ ℤ := by
  classical
  exact if h : (∀ h : G, h ∈ Submonoid.powers g) ∧ alt g (n + 1) x = 0 then
    (exists_normalized h.1 n a x h.2).choose else 0

/-- The filling always meets the chosen coefficient condition. -/
theorem fill_normalized (g : G) (n : ℕ) (a : G) (x : G →₀ ℤ) :
    Normalized n a (fill g n a x) := by
  unfold fill
  split
  next h => exact (exists_normalized h.1 n a x h.2).choose_spec.1
  exact normalized_zero n a

include hg in
/-- The filling of a cycle maps to the cycle. -/
theorem alt_fill (n : ℕ) (a : G) (x : G →₀ ℤ) (hx : alt g (n + 1) x = 0) :
    alt g n (fill g n a x) = x := by
  rw [fill, dite_eq_left (And.intro hg hx)]
  exact (exists_normalized hg n a x hx).choose_spec.2

/-- The normalised filling vanishes on the zero chain. -/
theorem fill_zero (g : G) (n : ℕ) (a : G) : fill g n a 0 = 0 := by
  by_cases hg : ∀ h : G, h ∈ Submonoid.powers g
  · exact normalized_kernel hg n a _ (fill_normalized g n a 0) (alt_fill hg n a 0 (map_zero _))
  simp [fill, hg]

omit [Fintype G] in
/-- Translation moves the coefficient condition with its chosen point. -/
theorem normalized_translate {n : ℕ} {a : G} {x : G →₀ ℤ} (h : G)
    (hx : Normalized n a x) : Normalized n (h * a) (translate h x) := by
  by_cases he : Even n <;> simp only [Normalized, he, ↓reduceIte] at hx ⊢
  · simpa only [translate_apply, smul_eq_mul, inv_mul_cancel_left] using hx
  intro b hb
  rw [translate_apply, smul_eq_mul]
  exact hx _ (mt inv_mul_eq_iff_eq_mul.mp hb)

include hg in
/-- The filling commutes with translation when the chosen coefficient is
translated at the same time. -/
theorem translate_fill (n : ℕ) (a : G) (x : G →₀ ℤ) (h : G) :
    translate h (fill g n a x) = fill g n (h * a) (translate h x) := by
  by_cases hx : alt g (n + 1) x = 0
  · have ht : alt g (n + 1) (translate h x) = 0 := by rw [alt_translate, hx, map_zero]
    apply sub_eq_zero.mp
    refine normalized_kernel hg n (h * a) _ ?_ ?_
    · simpa only [neg_one_smul, sub_eq_add_neg] using normalized_add
        (normalized_translate h (fill_normalized g n a x))
        (normalized_zsmul (-1) (fill_normalized g n (h * a) (translate h x)))
    rw [map_sub, alt_translate, alt_fill hg n a x hx, alt_fill hg n _ _ ht, sub_self]
  have ht : alt g (n + 1) (translate h x) ≠ 0 := by
    rw [alt_translate]
    intro he
    apply hx
    simpa only [← translate_mul, inv_mul_cancel, translate_one, map_zero] using
      congrArg (translate h⁻¹) he
  simp [fill, hx, ht]

include hg in
/-- Every cycle lies in the image of the following differential. -/
theorem alt_exact (n : ℕ) (x : G →₀ ℤ) (hx : alt g n x = 0) :
    ∃ y : G →₀ ℤ, alt g (n + 1) y = x := by
  refine ⟨fill g (n + 1) 1 x, alt_fill hg (n + 1) 1 x ?_⟩
  simpa only [alt, Nat.even_add_one, not_not] using hx

/-- Augmentation obstructs writing a basis element as the sum of a difference
and a norm for a nontrivial group. -/
theorem not_single_diff_norm [Nontrivial G] (g a : G) (x y : G →₀ ℤ) :
    Finsupp.single a 1 ≠ diff g x + norm G y := by
  intro he
  have hp := congrArg (project (fun _ : G ↦ ())) he
  rw [map_add, diff, LinearMap.sub_apply, LinearMap.id_apply, map_sub,
    project_translate _ one_orbit, sub_self, zero_add, project_norm _ one_orbit] at hp
  have ha := congrArg (fun z : Unit →₀ ℤ ↦ z ()) hp
  simp only [project, Finsupp.lmapDomain_apply, Finsupp.mapDomain_single,
    Finsupp.single_eq_same, Finsupp.smul_apply, nsmul_eq_mul] at ha
  have hdiv : (Fintype.card G : ℤ) ∣ 1 := ⟨_, ha⟩
  have hn := Int.natCast_dvd_natCast.mp (show (Fintype.card G : ℤ) ∣ (↑(1 : ℕ) : ℤ) by
    simpa only [Nat.cast_one] using hdiv)
  exact (Fintype.one_lt_card (α := G)).ne' (Nat.eq_one_of_dvd_one hn)

/-- A sequence starting at a basis vector cannot end at zero if each
successive difference is killed by the corresponding differential. -/
theorem no_termination [Nontrivial G] {g : G} (hg : ∀ h : G, h ∈ Submonoid.powers g)
    (a : G) (w : ℕ → G →₀ ℤ) (N : ℕ) (h0 : w 0 = Finsupp.single a 1)
    (hl : w (N + 1) = 0) (hd : ∀ j ≤ N, alt g j (w (j + 1)) = alt g j (w j)) : False := by
  let M : Submodule ℤ (G →₀ ℤ) := LinearMap.range (diff g) ⊔ LinearMap.range (norm G)
  have step (j : ℕ) (hj : j ≤ N) : w j - w (j + 1) ∈ M := by
    obtain ⟨z, hz⟩ := alt_exact hg j (w j - w (j + 1)) (by rw [map_sub, hd j hj, sub_self])
    unfold alt at hz
    split at hz
    · exact Submodule.mem_sup_left ⟨z, hz⟩
    exact Submodule.mem_sup_right ⟨z, hz⟩
  have total (j : ℕ) (hj : j ≤ N + 1) : w 0 - w j ∈ M := by
    induction j with
    | zero => rw [sub_self]; exact M.zero_mem
    | succ j ih =>
      rw [← sub_add_sub_cancel _ (w j)]
      exact M.add_mem (ih (Nat.le_of_succ_le hj)) (step j (Nat.le_of_succ_le_succ hj))
  have hm := total (N + 1) le_rfl
  rw [h0, hl, sub_zero] at hm
  obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, he⟩ := Submodule.mem_sup.mp hm
  exact not_single_diff_norm g a x y he.symm

end TopologyByExample.CWComplexes.CyclicChains
