/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SierpinskiDensity
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
import Mathlib.MeasureTheory.Covering.BesicovitchVectorSpace

/-!
# Selecting from omega-covers in the density refinement

The boxes supplied by the ordinary open shadows have positive lower density
at each tuple in the refinement. Lebesgue differentiation and inner regularity
give finite selections covering all tuples outside an arbitrarily small set.
Thus some countable ordinal suffices as a cutoff above which all injective tuples
are covered by a sequence of such selections. Induction on arity handles the
earlier ordinals separately.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set MeasureTheory Filter Topology Metric
open scoped ENNReal

namespace TopologyByExample.SierpinskiDensity

open CoverGames

variable {s : System}

private theorem box_bound {n : ℕ} {x : Fin n → ℝ} {V : Fin n → Set ℝ}
    {O : Set (Fin n → ℝ)} (hsub : univ.pi V ⊆ O)
    (hV : ∀ i, ∀ᶠ r in 𝓝[>] (0 : ℝ), ENNReal.ofReal r ≤ volume (V i ∩ closedBall (x i) r)) :
    ∀ᶠ r in 𝓝[>] (0 : ℝ), (2⁻¹ : ℝ≥0∞) ^ n ≤
      volume (O ∩ closedBall x r) / volume (closedBall x r) := by
  filter_upwards [eventually_all.mpr hV, self_mem_nhdsWithin] with r hr hpos
  change 0 < r at hpos
  rw [Real.volume_pi_closedBall x hpos.le, Fintype.card_fin,
    ENNReal.le_div_iff_mul_le (.inl (by positivity)) (.inl ENNReal.ofReal_ne_top),
    ENNReal.ofReal_pow (by positivity), ENNReal.ofReal_mul (by norm_num), ENNReal.ofReal_ofNat,
    ← mul_pow, ← mul_assoc, ENNReal.inv_mul_cancel (by norm_num) (by finiteness), one_mul]
  refine le_trans ?_ (measure_mono (inter_subset_inter_left _ hsub))
  rw [closedBall_pi _ hpos.le, ← pi_inter_distrib, volume_pi_pi]
  simpa using Finset.prod_le_prod (s := Finset.univ) (fun i _ ↦ hr i)

private theorem finite_select (n : ℕ) {U : Set (Set (Space s))} (hu : Legal .omega U)
    (ε : ℝ≥0∞) (hε : ε ≠ 0) :
    ∃ F ⊆ U, F.Finite ∧ ∃ N : Set (Fin n → ℝ), volume N < ε ∧
      ∀ a : Fin n → OmegaOne, s.x ∘ a ∉ N → ∃ u ∈ F, ∀ i, Space.mk (a i) ∈ u := by
  let p (a : Fin n → OmegaOne) (i : Fin n) : Space s := ⟨a i⟩
  choose W hw hcov using fun a ↦ hu.2.2.2 (range (p a)) (finite_range _)
  choose V hv hs hV using fun a i ↦ shadow (hu.2.1 _ (hw a)) (hcov a (mem_range_self i))
  let B a := univ.pi (V a)
  have ho (a) : IsOpen (B a) := isOpen_set_pi finite_univ fun i _ ↦ hv a i
  let O := ⋃ a, B a
  have hopen : IsOpen O := isOpen_iUnion ho
  let Q := {z : Fin n → ℝ | Tendsto
    (fun r ↦ volume (O ∩ closedBall z r) / volume (closedBall z r)) (𝓝[>] (0 : ℝ))
    (𝓝 (O.indicator 1 z))}
  have hnull : volume Qᶜ = 0 :=
    ae_iff.mp (Besicovitch.ae_tendsto_measure_inter_div_of_measurableSet volume hopen.measurableSet)
  have hin (a : Fin n → OmegaOne) (ha : s.x ∘ a ∈ Q) : s.x ∘ a ∈ O := by
    by_contra h
    have he := ge_of_tendsto ha (box_bound (subset_iUnion B a) (hV a))
    rw [indicator_of_notMem h] at he
    exact (pow_ne_zero n (by simp : (2⁻¹ : ℝ≥0∞) ≠ 0)) (le_antisymm he zero_le)
  let C := closedBall (0 : Fin n → ℝ) 1
  have hm : MeasurableSet (O ∩ C) := hopen.measurableSet.inter measurableSet_closedBall
  have hf : volume (O ∩ C) ≠ ∞ :=
    ne_top_of_le_ne_top measure_closedBall_lt_top.ne (measure_mono inter_subset_right)
  obtain ⟨K, hk, hK, hsmall⟩ := hm.exists_isCompact_sdiff_lt hf hε
  obtain ⟨I, hI⟩ := hK.elim_finite_subcover B ho (hk.trans inter_subset_left)
  refine ⟨W '' (I : Set (Fin n → OmegaOne)), image_subset_iff.mpr fun a _ ↦ hw a,
    I.finite_toSet.image _, Qᶜ ∪ ((O ∩ C) \ K), ?_, ?_⟩
  · exact (measure_union_le _ _).trans_lt (by rw [hnull, zero_add]; exact hsmall)
  intro a ha
  have hc : s.x ∘ a ∈ C := by
    unfold C
    rw [closedBall_pi _ zero_le_one]
    intro i _
    change s.x (a i) ∈ closedBall (0 : ℝ) 1
    rw [Real.closedBall_eq_Icc]
    have := s.bounds (a i)
    constructor <;> linarith [this.1, this.2]
  have hmem : s.x ∘ a ∈ K := by
    by_contra h
    exact ha (Or.inr ⟨⟨hin a (of_not_not fun h ↦ ha (Or.inl h)), hc⟩, h⟩)
  obtain ⟨b, hb, hbox⟩ := mem_iUnion₂.mp (hI hmem)
  exact ⟨_, mem_image_of_mem _ hb, fun i ↦ hs b i (hbox i trivial)⟩

private theorem select_late (n : ℕ) {U : ℕ → Set (Set (Space s))}
    (hu : ∀ j, Legal .omega (U j)) :
    ∃ (F : ℕ → Set (Set (Space s))), (∀ j, F j ⊆ U j ∧ (F j).Finite) ∧
      ∃ b : OmegaOne, ∀ a : Fin n → OmegaOne, Function.Injective a → (∀ i, b ≤ a i) →
        ∃ j, ∃ u ∈ F j, ∀ i, Space.mk (a i) ∈ u := by
  choose F hF hf N hn hN using fun j ↦ finite_select n (hu j) (j : ℝ≥0∞)⁻¹ (by simp)
  have hnull : volume (⋂ j, N j) = 0 := by
    refine le_antisymm (ge_of_tendsto ENNReal.tendsto_inv_nat_nhds_zero ?_) zero_le
    exact Eventually.of_forall fun j ↦ (measure_mono (iInter_subset N j)).trans (hn j).le
  obtain ⟨b, hb⟩ := s.late n _ hnull
  refine ⟨F, fun j ↦ ⟨hF j, hf j⟩, b, fun a ha ha' ↦ ?_⟩
  obtain ⟨j, hj⟩ := not_forall.mp (mt mem_iInter.mpr (hb a ha ha'))
  exact ⟨j, hN j a hj⟩

private theorem restrict_cover {U : Set (Set (Space s))} (hu : Legal .omega U) (p : Space s) :
    Legal .omega {u ∈ U | p ∈ u} := by
  obtain ⟨v, hv, hp⟩ := hu.2.2.2 {p} (finite_singleton p)
  refine ⟨⟨v, hv, hp (mem_singleton p)⟩, fun u h ↦ hu.2.1 u h.1, fun h he ↦ hu.2.2.1 h he.1, ?_⟩
  intro A ha
  obtain ⟨u, h, hm⟩ := hu.2.2.2 (insert p A) (Set.Finite.insert p ha)
  exact ⟨u, ⟨h, hm (mem_insert ..)⟩, (subset_insert ..).trans hm⟩

private theorem select_arity (n : ℕ) {U : ℕ → Set (Set (Space s))}
    (hu : ∀ j, Legal .omega (U j)) :
    ∃ (F : ℕ → Set (Set (Space s))), (∀ j, F j ⊆ U j ∧ (F j).Finite) ∧
      ∀ a : Fin n → OmegaOne, Function.Injective a → ∃ j, ∃ u ∈ F j, ∀ i, Space.mk (a i) ∈ u := by
  induction n generalizing U with
  | zero =>
    obtain ⟨F, hF, b, hb⟩ := select_late 0 hu
    exact ⟨F, hF, fun a ha ↦ hb a ha (fun i ↦ Fin.elim0 i)⟩
  | succ n ih =>
    obtain ⟨F, hF, b, hb⟩ := select_late (n + 1) hu
    obtain ⟨e, he⟩ := countable_iff_exists_subset_range.mp (OmegaOne.countable_Iio b)
    choose G hG hg using fun k ↦ ih (fun j ↦
      restrict_cover (hu (Nat.pair k j)) (Space.mk (e k)))
    refine ⟨fun j ↦ F j ∪ G j.unpair.1 j.unpair.2, ?_, ?_⟩
    · intro j
      obtain ⟨k, i, rfl⟩ : ∃ k i, Nat.pair k i = j := ⟨_, _, Nat.pair_unpair j⟩
      simp only [Nat.unpair_pair]
      exact ⟨union_subset (hF _).1 (fun _ h ↦ ((hG k i).1 h).1), (hF _).2.union (hG k i).2⟩
    intro a ha
    by_cases h : ∀ i, b ≤ a i
    · obtain ⟨j, u, hu, hcov⟩ := hb a ha h
      exact ⟨j, u, Or.inl hu, hcov⟩
    obtain ⟨i, hi⟩ := not_forall.mp h
    obtain ⟨k, hk⟩ := he (show a i ∈ Iio b from lt_of_not_ge hi)
    obtain ⟨j, u, hu, hcov⟩ := hg k (a ∘ i.succAbove) (ha.comp i.succAbove_right_injective)
    refine ⟨Nat.pair k j, u, Or.inr (by simpa only [Nat.unpair_pair] using hu),
      i.forall_iff_succAbove.mpr ⟨?_, hcov⟩⟩
    exact hk ▸ ((hG k j).1 hu).2

private theorem select_all (U : ℕ → Set (Set (Space s))) (hu : ∀ j, Legal .omega (U j)) :
    ∃ (F : ℕ → Set (Set (Space s))), (∀ j, F j ⊆ U j ∧ (F j).Finite) ∧
      Covers .omega (⋃ j, F j) := by
  choose F hF hf using fun n ↦ select_arity n (fun j ↦ hu (Nat.pair n j))
  refine ⟨fun j ↦ F j.unpair.1 j.unpair.2, ?_, ?_⟩
  · intro j
    simpa only [Nat.pair_unpair] using hF j.unpair.1 j.unpair.2
  intro A ha
  let := (show A.Finite from ha).fintype
  let n := Fintype.card A
  let e : Fin n ≃ A := (Fintype.equivFin A).symm
  let a : Fin n → OmegaOne := fun i ↦ (e i).val.idx
  have hj : Function.Injective a := by
    intro i j h
    exact e.injective (Subtype.ext (congrArg Space.mk h))
  obtain ⟨j, u, hu, hcov⟩ := hf n a hj
  refine ⟨u, mem_iUnion.mpr ⟨Nat.pair n j, by simpa only [Nat.unpair_pair] using hu⟩, ?_⟩
  intro p hp
  obtain ⟨i, hi⟩ := e.surjective (⟨p, hp⟩ : A)
  simpa only [a, hi] using hcov i

/-- Every sequence of omega-covers admits finite selections forming an omega-cover. -/
theorem omega_menger : Wins .omega .fin .sequence (Space s) := by
  classical
  choose! F hF hc using select_all (s := s)
  refine ⟨F, ?_, fun U hu ↦ ⟨hF U hu, hc U hu⟩⟩
  intro U V j he
  rw [show U = V from funext fun i ↦ he i trivial]

private theorem range_nonnull (s : System) : volume (range s.x) ≠ 0 := by
  intro h
  have h1 : volume (univ.pi (fun _ : Fin 1 ↦ range s.x)) = 0 := by
    rw [volume_pi_pi]
    simp [h]
  obtain ⟨b, hb⟩ := s.late 1 _ h1
  exact hb (fun _ ↦ b) (fun _ _ _ ↦ Subsingleton.elim ..) (fun _ ↦ le_rfl)
    (fun _ _ ↦ mem_range_self _)

/-- The sequence has positive outer measure, so choosing one set from each sufficiently
fine interval cover cannot suffice. -/
theorem not_rothberger : ¬ Wins .point .one .sequence (Space s) := by
  intro h
  obtain ⟨F, _, hw⟩ := h.out
  let m := (volume (range s.x)).toReal
  have hf : volume (range s.x) ≠ ∞ := by
    refine ne_top_of_le_ne_top ?_ (measure_mono (range_subset_iff.mpr s.bounds))
    rw [Real.volume_Ioo]
    exact ENNReal.ofReal_ne_top
  have hm : 0 < m := ENNReal.toReal_pos (range_nonnull s) hf
  let d n := m / 5 * (2⁻¹ : ℝ) ^ (n : ℕ)
  let V (n : ℕ) (a : ℝ) := ball a (d n)
  let U (n : ℕ) (a : ℝ) := (val (s := s)) ⁻¹' V n a
  have hl (n : ℕ) : Legal .point (range (U n)) := by
    refine ⟨range_nonempty _, forall_mem_range.mpr fun _ ↦ isOpen_ball.preimage continuous_val,
      fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨p, rfl⟩
    have hd : 0 < d n := by unfold d; positivity
    exact ⟨_, ⟨val p, rfl⟩, singleton_subset_iff.mpr (mem_ball_self hd)⟩
  obtain ⟨hs, hc⟩ := hw _ hl
  have chooseCenter (n : ℕ) : ∃ a, F (fun i ↦ range (U i)) n = {U n a} := by
    obtain ⟨A, he⟩ := (hs n).2
    obtain ⟨a, rfl⟩ := (hs n).1 (he.symm ▸ mem_singleton A)
    exact ⟨a, he⟩
  choose a ha using chooseCenter
  have hsub : range s.x ⊆ ⋃ n, V n (a n) := by
    rintro _ ⟨i, rfl⟩
    let p : Space s := ⟨i⟩
    obtain ⟨u, hu, hp⟩ := hc {p} ⟨p, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu
    rw [ha n, mem_singleton_iff] at hn
    subst u
    exact mem_iUnion.mpr ⟨n, hp (mem_singleton p)⟩
  have hv (n : ℕ) : volume (V n (a n)) =
      ENNReal.ofReal (2 * (m / 5)) * (2⁻¹ : ℝ≥0∞) ^ n := by
    unfold V d
    rw [Real.volume_ball, ← mul_assoc, ENNReal.ofReal_mul (by positivity),
      ENNReal.ofReal_pow (by positivity), ENNReal.ofReal_inv_of_pos (by positivity),
      ENNReal.ofReal_ofNat]
  have hle := (measure_mono (μ := volume) hsub).trans (measure_iUnion_le _)
  simp only [hv, ENNReal.tsum_mul_left, ENNReal.tsum_geometric_two] at hle
  have hle' := ENNReal.toReal_mono (by finiteness) hle
  rw [ENNReal.toReal_mul, ENNReal.toReal_ofReal (by positivity), ENNReal.toReal_ofNat] at hle'
  change m ≤ _ at hle'
  linarith

end TopologyByExample.SierpinskiDensity
