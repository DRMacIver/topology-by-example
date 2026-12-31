/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DualCoarseUpper
import all TopologyByExample.OpenProblems.Resolved.CoarseAlternatingPaths
import all TopologyByExample.OpenProblems.Resolved.CoarseMatchingCH

/-!
# Alternating paths and the covering number of the meagre ideal

A generic matching contains arbitrarily long consecutive blocks from each fixed
sequence of disjoint edges. Use one such matching for fewer than cov(ℳ) many
sequences. Edges can hit a rectangle or link a prescribed list of edges into
alternating paths. These are category versions of Deklan Webster's countable
arguments in the two matching modules.

The equalities also follow from the comparisons of the dual coarse cardinals
by Banakh and the value of the dual delta number in Brech, Brendle and Telles,
*Density cardinals*, Corollary 14.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Topology Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.DualCoarseLower

open QagtPartQ3 CardinalCharacteristics

private abbrev Rel := Set (ℕ × ℕ)

private def pairs (f : ℕ → ℕ) : Rel :=
  {p | p.1 = p.2 ∨ (f p.1 = p.2 ∧ f p.2 = p.1)}

private theorem cellular (f : ℕ → ℕ) :
    IsFinitaryEntourage (pairs f) ∧ IsCellularEntourage (pairs f) := by
  have symm (x y : ℕ) (h : (x, y) ∈ pairs f) : (y, x) ∈ pairs f :=
    h.imp Eq.symm And.symm
  refine ⟨⟨2, fun x ↦ ?_⟩, fun _ ↦ Or.inl rfl, symm, ?_⟩
  · have hrev : {y | (y, x) ∈ pairs f} = {y | (x, y) ∈ pairs f} :=
      Set.ext fun _ ↦ ⟨symm _ _, symm _ _⟩
    rw [hrev]
    have hs : {y | (x, y) ∈ pairs f} ⊆ {x, f x} :=
      fun _ h ↦ h.imp Eq.symm fun g ↦ g.1.symm
    have hfin := (finite_singleton (f x)).insert x
    have hcard : ({x, f x} : Set ℕ).ncard ≤ 2 := by
      simpa using ncard_insert_le x {f x}
    have hb := (ncard_le_ncard hs hfin).trans hcard
    exact ⟨hfin.subset hs, hb, hfin.subset hs, hb⟩
  · intro x y z
    change x = y ∨ _ → y = z ∨ _ → _
    rintro (rfl | h) (rfl | g)
    · exact Or.inl rfl
    · exact Or.inr g
    · exact Or.inr h
    · exact Or.inl (h.2.symm.trans g.1)

private def hits (u v : ℕ → ℕ) (n : ℕ) : Set (ℕ → ℕ) :=
  {f | ∃ k ≥ n, ∀ i ≤ n, (u (k + i), v (k + i)) ∈ pairs f}

private theorem hits_open (u v : ℕ → ℕ) (n : ℕ) : IsOpen (hits u v n) := by
  rw [isOpen_iff_mem_nhds]
  rintro f ⟨k, hk, h⟩
  have eq (i : ℕ) : ∀ᶠ g in 𝓝 f, g i = f i :=
    (continuous_apply i).continuousAt ((isOpen_discrete {f i}).mem_nhds rfl)
  have he (i : ℕ) (hi : i ∈ Iic n) : ∀ᶠ g in 𝓝 f, (u (k + i), v (k + i)) ∈ pairs g := by
    filter_upwards [eq (u (k + i)), eq (v (k + i))] with g hu hv
    exact (h i hi).imp_right fun hh ↦ ⟨hu.trans hh.1, hv.trans hh.2⟩
  filter_upwards [(eventually_all_finite (finite_Iic n)).2 he] with g hg
  exact ⟨k, hk, hg⟩

private theorem hits_dense {u v : ℕ → ℕ} (hu : Injective u) (hv : Injective v)
    (hd : ∀ i j, u i ≠ v j) (n : ℕ) : Dense (hits u v n) := by
  classical
  intro f
  rw [mem_closure_iff_nhds]
  intro U hU
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨s, t, ht, hsub⟩ := hU
  obtain ⟨N, hN⟩ := s.finite_toSet.bddAbove
  obtain ⟨k, hk⟩ := eventually_atTop.1 (((eventually_ge_atTop n).and
    (hu.nat_tendsto_atTop.eventually (eventually_gt_atTop N))).and
    (hv.nat_tendsto_atTop.eventually (eventually_gt_atTop N)))
  let g := Function.extend u v (Function.extend v u f)
  have hgu (i : ℕ) : g (u i) = v i := hu.extend_apply _ _ _
  have hgv (i : ℕ) : g (v i) = u i := by
    have hne : ¬ ∃ j, u j = v i := fun ⟨j, hj⟩ ↦ hd j i hj
    rw [show g (v i) = _ from extend_apply' _ _ _ hne, hv.extend_apply]
  let z (j : ℕ) := if j ∈ s then f j else g j
  refine ⟨z, hsub ?_, k, (hk k le_rfl).1.1, fun i _ ↦ Or.inr ?_⟩
  · intro j hj
    simpa [z, show j ∈ s from hj] using mem_of_mem_nhds (ht j)
  · have h := hk (k + i) (Nat.le_add_right _ _)
    have hu' : u (k + i) ∉ s := fun hh ↦ h.1.2.not_ge (hN hh)
    have hv' : v (k + i) ∉ s := fun hh ↦ h.2.not_ge (hN hh)
    simp [z, hu', hv', hgu, hgv]

private theorem generic {I : Type} (hI : #I < covMeagre)
    (u v : I → ℕ → ℕ) (hu : ∀ i, Injective (u i)) (hv : ∀ i, Injective (v i))
    (hd : ∀ i a b, u i a ≠ v i b) :
    ∃ f, ∀ i n, f ∈ hits (u i) (v i) n := by
  let M (i : I) := (⋂ n, hits (u i) (v i) n)ᶜ
  have hM (i : I) : IsMeagre (M i) := by
    have hres : (⋂ n, hits (u i) (v i) n) ∈ residual (ℕ → ℕ) :=
      countable_iInter_mem.mpr fun n ↦
        residual_of_dense_open (hits_open _ _ _) (hits_dense (hu i) (hv i) (hd i) n)
    simpa [M, IsMeagre] using hres
  have hcard : #(range M) < meagreCoveringNumber :=
    mk_range_le.trans_lt (hI.trans_eq CategoryEscape.cov_eq)
  have hne := sUnion_ne_univ_of_mk_lt_meagreCoveringNumber (ℱ := range M)
    (by rintro _ ⟨i, rfl⟩; exact hM i) hcard
  obtain ⟨f, hf⟩ := not_forall.mp (mt eq_univ_of_forall hne)
  exact ⟨f, fun i ↦ mem_iInter.mp (by_contra fun h ↦
    hf (mem_sUnion.mpr ⟨M i, mem_range_self i, h⟩))⟩

private theorem edges {A B : Set ℕ} (ha : A.Infinite) (hb : B.Infinite) :
    ∃ u v : ℕ → ℕ, Injective u ∧ Injective v ∧ (∀ i j, u i ≠ v j) ∧
      (∀ i, u i ∈ A) ∧ (∀ i, v i ∈ B) := by
  let S (n : ℕ) := if n % 2 = 0 then A else B
  have hs (n : ℕ) : (S n).Infinite := by unfold S; split <;> assumption
  obtain ⟨f, hf, h, _⟩ := CoarseMatchingCH.select S hs ∅ ⟨0, by simp⟩
  refine ⟨fun i ↦ f (2*i), fun i ↦ f (2*i+1), fun i j e ↦ ?_, fun i j e ↦ ?_,
    fun i j e ↦ ?_, fun i ↦ ?_, fun i ↦ ?_⟩
  · have : 2*i = 2*j := hf e
    omega
  · have : 2*i+1 = 2*j+1 := hf e
    omega
  · have : 2*i = 2*j+1 := hf e
    omega
  · simpa [S] using h (2*i)
  · simpa [S, show (2*i+1) % 2 ≠ 0 by omega] using h (2*i+1)

/-- Fewer than cov(ℳ) many infinite sets cannot witness the dual sigma number. -/
public theorem le_sigma : covMeagre ≤ sigmaHatCoarseCard := by
  let S := {A : Set ℕ | A.Infinite}
  refine le_csInf ⟨#S, S, rfl, fun _ h ↦ h, CoarseMatchingCH.separated⟩ ?_
  rintro _ ⟨A, rfl, hA, hsep⟩
  by_contra! hlt
  have hcard : #(A × A) < covMeagre := by
    simp only [mk_prod, lift_id]
    by_cases hc : ℵ₀ ≤ #A
    · rwa [mul_eq_self hc]
    · have h := le_of_not_ge hc
      exact ((mul_le_mul' h h).trans_eq (mul_eq_self le_rfl)).trans_lt
        (aleph0_lt_aleph_one.trans_le (aleph_one_le_meagreCoveringNumber.trans_eq
          CategoryEscape.cov_eq.symm))
  choose u v hu hv hd ha hb using fun p : A × A ↦
    edges (hA _ p.1.property) (hA _ p.2.property)
  obtain ⟨f, hf⟩ := generic hcard u v hu hv hd
  obtain ⟨a, ha', b, hb', hfin, _⟩ := hsep _ (cellular f).1
  let p : A × A := (⟨a, ha'⟩, ⟨b, hb'⟩)
  obtain ⟨m, hm⟩ := hfin.bddAbove
  obtain ⟨n, hn⟩ := eventually_atTop.1 ((hu p).nat_tendsto_atTop.eventually (eventually_gt_atTop m))
  obtain ⟨k, hk, h⟩ := hf p n
  exact (hn k hk).not_ge (hm ⟨ha p k, v p k, hb p k, h 0 (Nat.zero_le _)⟩)

private theorem forbid (E : Rel) (a b : ℕ → ℕ) (ha : Injective a)
    (he : ∀ i, (a i, b i) ∈ E) (f : ℕ → ℕ)
    (hf : ∀ n, f ∈ hits b (fun i ↦ a (i + 1)) n) {D : Rel}
    (hD : IsNontrivialCellFinEnt D) (hsub : pairs f ∪ E ⊆ D) : False := by
  obtain ⟨m, hm⟩ := hD.1
  obtain ⟨k, _, hk⟩ := hf m
  have hpath (i : ℕ) (hi : i ≤ m) : (a k, a (k + i)) ∈ D := by
    induction i with
    | zero => exact hD.2.1.1 _
    | succ i ih =>
      have hi' := Nat.le_of_succ_le hi
      have tr := hD.2.1.2.2
      exact tr _ _ _ (tr _ _ _ (ih hi') (hsub (Or.inr (he _)))) (hsub (Or.inl (hk i hi')))
  let w (i : Fin (m + 1)) := a (k + i.val)
  have hw : Injective w := fun i j hij ↦ Fin.ext (Nat.add_left_cancel (ha hij))
  have hw' : range w ⊆ {z | (a k, z) ∈ D} := by
    rintro _ ⟨i, rfl⟩
    exact hpath _ (Nat.le_of_lt_succ i.isLt)
  have hle := (ncard_le_ncard hw' (hm _).1).trans (hm _).2.1
  rw [ncard_range_of_injective hw, Nat.card_fin] at hle
  exact Nat.not_succ_le_self _ hle

/-- A single generic matching admits no common finitary cellular extension
with any member of a small family. -/
public theorem le_down : covMeagre ≤ downUpCellCard := by
  let S := {A : Rel | IsNontrivialCellFinEnt A}
  refine le_csInf ⟨#S, S, rfl, fun _ h ↦ h, fun E he ↦ ⟨E, he, E, he, by simp⟩⟩ ?_
  rintro _ ⟨A, rfl, hA, handle⟩
  by_contra! hlt
  choose a b ha hb hd he using fun p : A ↦
    CoarseAlternatingPaths.edges (fun _ ↦ p.val) fun _ ↦ hA _ p.property
  obtain ⟨f, hf⟩ := generic hlt b (fun p i ↦ a p (i + 1)) hb
    (fun p _ _ h ↦ Nat.succ.inj (ha p h)) (fun p i j ↦ (hd p _ _).symm)
  have hex : A.Nonempty := by
    obtain ⟨M, hM, _⟩ := CoarseAlternatingPaths.matching
      (fun i : ℕ ↦ 2*i) (fun i ↦ 2*i+1)
      (by intro i j h; change 2*i = 2*j at h; omega)
      (by intro i j h; change 2*i+1 = 2*j+1 at h; omega) (by intro i j; omega)
    obtain ⟨_, _, E, hE, _⟩ := handle M hM
    exact ⟨E, hE⟩
  have hinf : {x | ∃ y, y ≠ x ∧ (x, y) ∈ pairs f}.Infinite := by
    let p := hex.choose
    let q : A := ⟨p, hex.choose_spec⟩
    intro hfin
    obtain ⟨m, hm⟩ := hfin.bddAbove
    obtain ⟨n, hn⟩ := eventually_atTop.1
      ((hb q).nat_tendsto_atTop.eventually (eventually_gt_atTop m))
    obtain ⟨k, hk, h⟩ := hf q n
    exact (hn k hk).not_ge (hm ⟨a q (k + 1), hd q _ _, h 0 (Nat.zero_le _)⟩)
  obtain ⟨D, hD, E, hE, hsub⟩ := handle _ ⟨(cellular f).1, (cellular f).2, hinf⟩
  exact forbid E _ _ (ha ⟨E, hE⟩) (he ⟨E, hE⟩) f (hf ⟨E, hE⟩) hD hsub

open DualCoarseUpper

/-- The dual sigma number is the covering number of the meagre ideal. -/
public theorem sigma_eq : sigmaHatCoarseCard = covMeagre :=
  le_antisymm sigma_le le_sigma

/-- The compatibility cardinal of nontrivial cellular finitary entourages is cov(ℳ). -/
public theorem down_eq : downUpCellCard = covMeagre :=
  le_antisymm down_le le_down

/-- TBE-OP-2107 fails already at its first strict inequality. -/
public theorem not_op2107 : ¬ BanakhProtasovStrictInequalitiesDualSigmaHatDeltaHat :=
  fun h ↦ h.1.not_ge sigma_le

/-- TBE-OP-3396 cannot hold. -/
public theorem not_op3396 : ¬ BanakhProtasovCovMeagreLtDownUpCell :=
  fun h ↦ h.not_ge down_le

/-- TBE-OP-3399 holds, with equality. -/
public theorem op3399 : BanakhProtasovDownUpCellLeSigmaHat :=
  down_le.trans le_sigma

/-- TBE-OP-3400 asks for strict inequality, which is impossible. -/
public theorem not_op3400 : ¬ BanakhProtasovDownUpCellLtSigmaHatStrict :=
  fun h ↦ h.not_ge (sigma_le.trans le_down)

end TopologyByExample.OpenProblems.Resolved.DualCoarseLower
