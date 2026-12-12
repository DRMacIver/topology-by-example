/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Baire.CompleteMetrizable
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Infinite orbits in strongly locally homogeneous compact metrizable spaces

Represent a homeomorphism by the pair of its forward and inverse maps. The space
of such pairs is complete. At any nonisolated point, the homeomorphisms with no
positive return through a given time form a dense open set. Baire's theorem then
gives a homeomorphism with no positive return at all.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Metric TopologicalSpace

namespace TopologyByExample.HomeoGroups

section Pairs

variable {X : Type*} [MetricSpace X] [CompactSpace X]

private def pairs (X : Type*) [MetricSpace X] : Set (C(X, X) × C(X, X)) :=
  {q | ∀ x, q.2 (q.1 x) = x ∧ q.1 (q.2 x) = x}

private theorem closed_pairs : IsClosed (pairs X) := by
  unfold pairs
  simp only [ofPred_forall, ofPred_and]
  exact isClosed_iInter fun x ↦
    (isClosed_eq (continuous_snd.eval (continuous_fst.eval continuous_const))
      continuous_const).inter
      (isClosed_eq (continuous_fst.eval (continuous_snd.eval continuous_const)) continuous_const)

private def asHomeo (p : pairs X) : X ≃ₜ X :=
  ⟨⟨p.val.1, p.val.2, fun x ↦ (p.property x).1, fun x ↦ (p.property x).2⟩,
    p.val.1.continuous, p.val.2.continuous⟩

private def asPair (f : X ≃ₜ X) : pairs X :=
  ⟨(f.toContinuousMap, f.symm.toContinuousMap),
    fun x ↦ ⟨f.symm_apply_apply x, f.apply_symm_apply x⟩⟩

private def avoids (p : X) (n : ℕ) : Set (pairs X) :=
  {q | ∀ i ∈ Icc 1 n, (asHomeo q : X → X)^[i] p ≠ p}

private theorem open_avoids (p : X) (n : ℕ) : IsOpen (avoids p n) := by
  have hc (i : ℕ) : Continuous (fun q : pairs X ↦ (asHomeo q : X → X)^[i] p) := by
    induction i with
    | zero => exact continuous_const
    | succ i ih =>
      simp only [Function.iterate_succ_apply']
      exact (continuous_fst.comp continuous_subtypeVal).eval ih
  unfold avoids
  simp only [ofPred_forall]
  exact (finite_Icc _ _).isOpen_biInter fun i _ ↦ isOpen_ne_fun (hc i) continuous_const

private theorem close_of_support {p : X} {ε : ℝ} (hε : 0 < ε)
    (f k : X ≃ₜ X) {U : Set X}
    (hU : U ⊆ ball p (ε / 2) ∩ f.symm ⁻¹' ball (f.symm p) (ε / 2))
    (hfix : ∀ z ∉ U, k z = z) : dist (asPair (f.trans k)) (asPair f) < ε := by
  have small {a b c : X} (ha : a ∈ ball c (ε / 2)) (hb : b ∈ ball c (ε / 2)) :
      dist a b < ε :=
    calc
      dist a b ≤ dist a c + dist b c := dist_triangle_right _ _ _
      _ < ε / 2 + ε / 2 := add_lt_add ha hb
      _ = ε := add_halves _
  have bound (z : X) : dist (k z) z < ε ∧ dist (f.symm (k z)) (f.symm z) < ε := by
    by_cases hz : z ∈ U
    · have hk : k z ∈ U := by
        by_contra hn
        exact hn (by rw [k.injective (hfix _ hn)]; exact hz)
      exact ⟨small (hU hk).1 (hU hz).1, small (hU hk).2 (hU hz).2⟩
    · simp [hfix z hz, hε]
  rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff]
  refine ⟨(ContinuousMap.dist_lt_iff hε).mpr fun z ↦ (bound (f z)).1,
    (ContinuousMap.dist_lt_iff hε).mpr fun z ↦ ?_⟩
  change dist (f.symm (k.symm z)) (f.symm z) < ε
  simpa only [k.apply_symm_apply, dist_comm] using (bound (k.symm z)).2

private theorem dense_avoids [StronglyLocallyHomogeneousSpace X] {p : X}
    (hp : ¬IsOpen ({p} : Set X)) (n : ℕ) : Dense (avoids p n) := by
  induction n with
  | zero =>
    have h : avoids p 0 = univ := by simp [avoids]
    exact h.symm ▸ dense_univ
  | succ n ih =>
    apply dense_iff_inter_open.mpr
    intro O hO hne
    obtain ⟨q, hqO, hq⟩ := dense_iff_inter_open.mp ih O hO hne
    let f := asHomeo q
    let A := (fun i : ℕ ↦ (f : X → X)^[i] p) '' Icc 1 n
    have hpA : p ∉ A := by
      rintro ⟨i, hi, he⟩
      exact hq i hi he
    by_cases hret : (f : X → X)^[n + 1] p = p
    · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hO q hqO
      let W := ball p (ε / 2) ∩ f.symm ⁻¹' ball (f.symm p) (ε / 2)
      have ho : IsOpen (W \ A) := (isOpen_ball.inter (isOpen_ball.preimage
        f.symm.continuous)).sdiff ((finite_Icc _ _).image _).isClosed
      have hpW : p ∈ W \ A :=
        ⟨⟨mem_ball_self (half_pos hε), mem_ball_self (half_pos hε)⟩, hpA⟩
      obtain ⟨U, hU, hpu, hsub, hm⟩ := StronglyLocallyHomogeneousSpace.out p _ ho hpW
      obtain ⟨r, hr, hrp⟩ : ∃ r ∈ U, r ≠ p := by
        by_contra! h
        exact hp ((Subset.antisymm (show U ⊆ {p} from fun z hz ↦ h z hz)
          (singleton_subset_iff.mpr hpu)) ▸ hU)
      obtain ⟨k, hk, hfix⟩ := hm p hpu r hr
      refine ⟨asPair (f.trans k), hball (close_of_support hε f k
        (fun z hz ↦ (hsub hz).1) hfix), ?_⟩
      have same (m : ℕ) (hle : m ≤ n) :
          (f.trans k : X → X)^[m] p = (f : X → X)^[m] p := by
        induction m with
        | zero => rfl
        | succ m ih =>
          rw [Function.iterate_succ_apply', ih (by omega), Function.iterate_succ_apply',
            Homeomorph.trans_apply]
          apply hfix
          intro hz
          exact (hsub hz).2 ⟨m + 1, ⟨by omega, hle⟩, Function.iterate_succ_apply' _ _ _⟩
      intro i hi
      change (f.trans k : X → X)^[i] p ≠ p
      rcases Nat.eq_or_lt_of_le hi.2 with rfl | hlt
      · rw [Function.iterate_succ_apply', same n le_rfl, Homeomorph.trans_apply,
          ← Function.iterate_succ_apply' (f : X → X) n p, hret, hk]
        exact hrp
      · rw [same i (by omega)]
        exact hq i ⟨hi.1, by omega⟩
    · refine ⟨q, hqO, fun i hi ↦ ?_⟩
      rcases Nat.eq_or_lt_of_le hi.2 with rfl | hlt
      · exact hret
      · exact hq i ⟨hi.1, by omega⟩

end Pairs

/-- A nonisolated point of a compact metrizable strongly locally homogeneous space
has an infinite orbit under a single homeomorphism. -/
theorem exists_homeomorph_no_return {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X] {p : X}
    (hp : ¬IsOpen ({p} : Set X)) :
    ∃ f : X ≃ₜ X, ∀ n : ℕ, 0 < n → (f : X → X)^[n] p ≠ p := by
  let := metrizableSpaceMetric X
  have : IsClosed (pairs X) := closed_pairs
  have : CompleteSpace (pairs X) := IsClosed.completeSpace_coe
  have : Nonempty (pairs X) := ⟨asPair (Homeomorph.refl X)⟩
  obtain ⟨q, hq⟩ := (dense_iInter_of_isOpen (open_avoids p) (dense_avoids hp)).nonempty
  exact ⟨asHomeo q, fun n hn ↦ mem_iInter.mp hq n n ⟨hn, le_rfl⟩⟩

/-- An infinite compact metrizable strongly locally homogeneous space admits a
homeomorphism of infinite order. -/
theorem not_torsion_of_infinite_compact_metrizable_slh {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X] [Infinite X] :
    ¬TorsionHomeomorphismGroup X := by
  obtain ⟨p, hp⟩ : ∃ p : X, ¬IsOpen ({p} : Set X) := by
    by_contra! h
    have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr h
    have : Finite X := finite_of_compact_of_discrete
    exact _root_.not_finite X
  obtain ⟨f, hf⟩ := exists_homeomorph_no_return hp
  intro h
  obtain ⟨n, hn, he⟩ := h.out f
  exact hf n hn (congrFun he p)

/-- A compact metrizable strongly locally homogeneous space with torsion homeomorphism
group is finite. -/
theorem finite_of_compact_metrizable_slh_torsion {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [MetrizableSpace X] [StronglyLocallyHomogeneousSpace X]
    [TorsionHomeomorphismGroup X] : Finite X := by
  by_contra h
  have : Infinite X := ⟨h⟩
  exact not_torsion_of_infinite_compact_metrizable_slh (X := X) inferInstance

end TopologyByExample.HomeoGroups
