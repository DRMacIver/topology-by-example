/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.Theorems.PSpaces
import TopologyByExample.OpenProblems.Resolved.TkachukCpOpenProblemsPart02
import Mathlib.Tactic

/-!
# Strong domination and clopen zero-sets

A monotone cofinal compact cover of the interval function space indexed
by Baire space makes the preimage under a continuous Cantor-space test a
Gδ, by the compact resolution criterion of Christensen. Split the indicator
of the complement of a zero-set into nonnegative continuous increments.
Select increments by a bit sequence. The selections that give continuous
functions form a dense Gδ, so some complementary pair of selections both
give continuous functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Topology TopologicalSpace Function
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.StrongInterval

open QagtPartQ3

variable {X : Type} [TopologicalSpace X]

/-- A cofinal compact resolution, expressed in the full product. -/
@[expose] public def Resolution (D : (ℕ → ℕ) → Set (X → I)) : Prop :=
  Monotone D ∧ (∀ p, IsClosed (D p)) ∧ (∀ p, ∀ f ∈ D p, Continuous f) ∧
    ∀ K : Set (X → I), IsCompact K → (∀ f ∈ K, Continuous f) → ∃ p, K ⊆ D p

/-- Compact subsets of Baire space fit in compact boxes. -/
public theorem resolution (h : IsStronglyDominatedBy (CpUnitInterval X) (ℕ → ℕ)) :
    ∃ D : (ℕ → ℕ) → Set (X → I), Resolution D := by
  classical
  obtain ⟨E, he, _, hm, hh⟩ := h
  let box (p : ℕ → ℕ) : {K : Set (ℕ → ℕ) // IsCompact K} :=
    ⟨{a | ∀ n, a n ∈ Iic (p n)}, isCompact_pi_infinite fun n ↦ (finite_Iic (p n)).isCompact⟩
  let v : CpUnitInterval X → X → I := Subtype.val
  refine ⟨fun p ↦ v '' E (box p), fun p q hpq ↦ image_mono (hm _ _ ?_),
    fun p ↦ ((he _).image continuous_subtypeVal).isClosed, ?_, ?_⟩
  · exact fun f hf i ↦ (hf i).trans (hpq i)
  · rintro p _ ⟨f, _, rfl⟩
    exact f.property
  intro K hk hK
  let g (f : K) : CpUnitInterval X := ⟨f.val, hK _ f.property⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  obtain ⟨L, hL⟩ := hh _ (isCompact_range (show Continuous g from
    continuous_subtypeVal.subtype_mk _))
  have hb (n : ℕ) : ∃ b : ℕ, ∀ a ∈ L.val, a n ≤ b := by
    rcases L.val.eq_empty_or_nonempty with hl | hn
    · exact ⟨0, by simp [hl]⟩
    obtain ⟨a, _, ha⟩ := L.property.exists_isMaxOn hn (continuous_apply n).continuousOn
    exact ⟨a n, fun _ h ↦ ha h⟩
  choose p hp using hb
  have hs : L.val ⊆ (box p).val := fun a ha n ↦ hp n a ha
  exact ⟨p, fun f hf ↦ ⟨g ⟨f, hf⟩, hm L _ hs (hL (mem_range_self _)), rfl⟩⟩

private theorem test {D : (ℕ → ℕ) → Set (X → I)} (hd : Resolution D)
    (f : (ℕ → Bool) → X → I) (hf : Continuous f) :
    IsGδ {b | Continuous (f b)} := by
  let _ := metrizableSpaceMetric (ℕ → Bool)
  refine AnalyticHost.isGδ_of_cofinal _ (fun p ↦ f ⁻¹' D p)
    (fun p ↦ (hd.2.1 p).preimage hf)
    (fun p _ hb ↦ hd.2.2.1 p _ hb) (fun _ _ h ↦ preimage_mono (hd.1 h)) ?_
  intro K hk hs
  obtain ⟨p, hp⟩ := hd.2.2.2 _ (hk.isCompact.image hf) (by
    rintro _ ⟨b, hb, rfl⟩
    exact hs hb)
  exact ⟨p, image_subset_iff.mp hp⟩

private theorem good_pair {D : (ℕ → ℕ) → Set (X → I)} (hd : Resolution D)
    (f : (ℕ → Bool) → X → I) (hf : Continuous f)
    (hg : ∀ b, (∃ N : ℕ, ∀ n ≥ N, b n = false) → Continuous (f b)) :
    ∃ b, Continuous (f b) ∧ Continuous (f (fun n ↦ !(b n))) := by
  let good := {b | Continuous (f b)}
  have gd : Dense good := by
    refine dense_iff_inter_open.mpr fun U hu ⟨b, hb⟩ ↦ ?_
    obtain ⟨F, u, hF, he⟩ := isOpen_pi_iff.mp hu _ hb
    obtain ⟨k, hk⟩ := F.finite_toSet.bddAbove
    let c := fun n ↦ if n ≤ k then b n else false
    refine ⟨c, he (fun i hi ↦ ?_), hg c ⟨k + 1, fun n hn ↦ ite_eq_right (by omega)⟩⟩
    simpa [c, hk hi] using (hF i hi).2
  let flip : (ℕ → Bool) ≃ₜ (ℕ → Bool) :=
    { toFun := fun b n ↦ !(b n)
      invFun := fun b n ↦ !(b n)
      left_inv := fun _ ↦ by simp
      right_inv := fun _ ↦ by simp
      continuous_toFun := continuous_pi fun n ↦
        (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply n)
      continuous_invFun := continuous_pi fun n ↦
        (continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply n) }
  have h := test hd f hf
  exact (Dense.inter_of_Gδ h (h.preimage flip.continuous) gd
    (gd.preimage flip.isOpenMap)).nonempty

private theorem zero_open {D : (ℕ → ℕ) → Set (X → I)} (hd : Resolution D)
    (r : X → ℝ) (hr : Continuous r) (hp : ∀ x, 0 ≤ r x) : IsOpen {x | r x = 0} := by
  classical
  let u (n : ℕ) (x : X) := min 1 (n * r x)
  have hu (n : ℕ) : Continuous (u n) := continuous_const.min (continuous_const.mul hr)
  have h0 (x : X) : u 0 x = 0 := by simp [u]
  have he (x : X) : ∃ k : ℕ, ∀ n ≥ k, u n x = if r x = 0 then 0 else 1 := by
    by_cases hx : r x = 0
    · exact ⟨0, fun _ _ ↦ by simp [u, hx]⟩
    have hpos := lt_of_le_of_ne (hp x) (Ne.symm hx)
    obtain ⟨k, hk⟩ := exists_nat_gt (1 / r x)
    refine ⟨k, fun n hn ↦ ?_⟩
    have hn' := hk.le.trans (Nat.cast_le.mpr hn)
    simpa [u, hx] using min_eq_left ((div_le_iff₀ hpos).mp hn')
  choose k hk using he
  let d (n : ℕ) (x : X) := u (n + 1) x - u n x
  have hn (n x) : 0 ≤ d n x := sub_nonneg.mpr (min_le_min_left _
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr (Nat.le_succ n)) (hp x)))
  let a (b : ℕ → Bool) (x : X) (n : ℕ) := if b n then d n x else 0
  let v (b : ℕ → Bool) (x : X) := ∑ n ∈ Finset.range (k x), a b x n
  have hv (b x) : v b x ∈ I := by
    refine ⟨Finset.sum_nonneg fun i _ ↦ by unfold a; split <;> simp [hn], ?_⟩
    refine (Finset.sum_le_sum (g := fun n ↦ d n x) (fun i _ ↦ ?_)).trans ?_
    · unfold a
      split <;> simp [hn]
    unfold d
    rw [Finset.sum_range_sub (fun n ↦ u n x), h0, sub_zero]
    exact min_le_left _ _
  let f (b : ℕ → Bool) (x : X) : I := ⟨v b x, hv b x⟩
  have hf : Continuous f := by
    refine continuous_pi fun x ↦ Continuous.subtype_mk ?_ _
    exact continuous_finsetSum _ fun i _ ↦
      (continuous_of_discreteTopology (f := fun c : Bool ↦ if c then d i x else 0)).comp
        (continuous_apply i)
  have hg (b : ℕ → Bool) (hb : ∃ N : ℕ, ∀ n ≥ N, b n = false) : Continuous (f b) := by
    obtain ⟨N, hN⟩ := hb
    have eq : v b = fun x ↦ ∑ n ∈ Finset.range N, a b x n := by
      funext x
      rcases le_total (k x) N with h | h
      · refine Finset.sum_subset (Finset.range_mono h) fun i _ hi ↦ ?_
        have he := le_of_not_gt (mt Finset.mem_range.mpr hi)
        simp [a, d, hk x _ he, hk x _ (he.trans (Nat.le_succ i))]
      refine (Finset.sum_subset (Finset.range_mono h) fun i _ hi ↦ ?_).symm
      simp [a, hN i (le_of_not_gt (mt Finset.mem_range.mpr hi))]
    refine Continuous.subtype_mk (show Continuous (v b) from ?_) _
    rw [eq]
    refine continuous_finsetSum _ fun i _ ↦ ?_
    dsimp [a]
    split
    · exact (hu _).sub (hu _)
    exact continuous_const
  obtain ⟨b, hb, ht⟩ := good_pair hd f hf hg
  have ht' : Continuous (fun x ↦ v b x + v (fun i ↦ !(b i)) x) :=
    (continuous_subtypeVal.comp hb).add (continuous_subtypeVal.comp ht)
  have sum (x : X) : v b x + v (fun i ↦ !(b i)) x = if r x = 0 then 0 else 1 := by
    unfold v
    rw [← Finset.sum_add_distrib]
    refine (Finset.sum_congr rfl (g := fun i ↦ d i x) fun i _ ↦ ?_).trans ?_
    · cases h : b i <;> simp [a, h]
    unfold d
    rw [Finset.sum_range_sub (fun n ↦ u n x), h0, sub_zero, hk x _ le_rfl]
  convert isOpen_lt ht' (continuous_const (y := (1 : ℝ))) using 1
  ext x
  by_cases hx : r x = 0 <;> simp [sum, hx]

/-- Strong domination by the irrationals forces the domain to be a P-space. -/
public theorem pspace [T35Space X] {D : (ℕ → ℕ) → Set (X → I)} (hd : Resolution D) :
    PSpace X := by
  refine ⟨fun A ha ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_⟩
  obtain ⟨V, hv, he⟩ := ha.eq_iInter_nat
  have hxv := mem_iInter.mp (he ▸ hx : x ∈ ⋂ i, V i)
  choose f hf h0 h1 using fun i ↦
    CompletelyRegularSpace.completely_regular_isOpen x (V i) (hv i) (hxv i)
  let F (y : X) (n : ℕ) := f n y
  let _ := metrizableSpaceMetric (ℕ → I)
  have hF : Continuous F := continuous_pi hf
  refine ⟨{y | dist (F y) (F x) = 0}, ?_,
    zero_open hd _ (hF.dist continuous_const) (fun _ ↦ dist_nonneg), dist_self _⟩
  intro y hy
  have eq : F y = F x := dist_eq_zero.mp hy
  rw [he]
  refine mem_iInter.mpr fun i ↦ by_contra fun h ↦ ?_
  exact zero_ne_one ((h0 i).symm.trans ((congrFun eq i).symm.trans (h1 i h)))

end TopologyByExample.OpenProblems.Resolved.StrongInterval
