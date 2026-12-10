/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.OpenProblems.Solutions.TbeOp4304.Generating

/-!
# TBE-OP-4304: a fixed point outside the least finite derived set

We prove `disproved : ¬ PearlH18GeneratingSequenceFixedPointLastDerived`, a negative answer to
the first question of Wilson's contributed problem H18 in the *Topology Proceedings* problem list:
for a countable compact metric space `A` and a continuous surjection `g : A → A` with a generating
sequence, a fixed point of `g` need not lie in `A^(α₀)`, where `α₀` is the least ordinal for which
the Cantor–Bendixson derivative `A^(α₀)` is finite.

Let `B = ℕ ∪ {∞}` be a convergent sequence and `A = B ⊕ (ℕ × B)⁺`, the sum of `B` (points `lⱼ`,
limit `p`) and the one-point compactification of countably many copies of `B` (points `r(j, t)`,
point at infinity `q`). Then `A' = {p, q} ∪ {r(j, ∞)}` is infinite and `A'' = {q}`, so `α₀ = 2`
and `p ∉ A^(α₀)`. The map `g` fixes `p` and `q`, shifts `lⱼ₊₁ ↦ lⱼ` and `r(j + 1, t) ↦ r(j, t)`,
and sends `l₀ ↦ q` and `r(0, t) ↦ p`; it is a continuous surjection. Concatenating the descents
`lₘ₋₁, …, l₀, r(m, tₘ), …, r(0, tₘ)`, with labels `tₘ` taking every value in `B` infinitely often,
gives a sequence clustering at every point of `A` with `dist (g xₙ) xₙ₊₁ → 0`, so
`TbeOp4304.Generating` supplies a generating sequence. In this example the least finite derivative
is also the last nonempty one. The answer is elementary for the question as printed.

The example and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was found; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4304

open Set Filter Function Topology TopologicalSpace
open scoped _root_.OnePoint

private abbrev B := OnePoint ℕ
private abbrev R := OnePoint (ℕ × B)
private abbrev A := B ⊕ R

private instance : Countable B := inferInstanceAs (Countable (Option ℕ))
private instance : Countable R := inferInstanceAs (Countable (Option (ℕ × B)))

private theorem cofiniteNat : coclosedCompact ℕ = atTop := by
  rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite, Nat.cofinite_eq_atTop]

private theorem escape : coclosedCompact (ℕ × B) = comap Prod.fst atTop := by
  rw [coclosedCompact_eq_cocompact, ← coprod_cocompact, cocompact_eq_bot (X := B), coprod_bot,
    cocompact_eq_cofinite, Nat.cofinite_eq_atTop]

private theorem firstCountableCompactification {Y : Type} [TopologicalSpace Y]
    [FirstCountableTopology Y] [IsCountablyGenerated (coclosedCompact Y)] :
    FirstCountableTopology (OnePoint Y) := by
  constructor
  intro z
  induction z using OnePoint.rec with
  | infty => rw [OnePoint.nhds_infty_eq]; infer_instance
  | coe y => rw [OnePoint.nhds_coe_eq]; infer_instance

private instance : FirstCountableTopology B := by
  have : IsCountablyGenerated (coclosedCompact ℕ) := cofiniteNat ▸ inferInstance
  exact firstCountableCompactification

private instance : FirstCountableTopology R := by
  have : IsCountablyGenerated (coclosedCompact (ℕ × B)) := escape ▸ inferInstance
  exact firstCountableCompactification

private instance : MetrizableSpace A := metrizableSpace_of_t3_secondCountable A

private def p : A := Sum.inl ∞
private def q : A := Sum.inr ∞
private def l (i : ℕ) : A := Sum.inl (i : B)
private def r (i : ℕ) (t : B) : A := Sum.inr ((i, t) : R)

private theorem limNat : Tendsto (fun n : ℕ ↦ (n : B)) atTop (𝓝 ∞) :=
  cofiniteNat ▸ OnePoint.tendsto_coe_infty

private theorem limLeft : Tendsto l atTop (𝓝 p) := (continuous_inl.tendsto _).comp limNat

private theorem limRight {I : Type*} {F : Filter I} {j : I → ℕ} (h : Tendsto j F atTop)
    (t : I → B) : Tendsto (fun i ↦ r (j i) (t i)) F (𝓝 q) := by
  apply (continuous_inr.tendsto _).comp
  have ht : Tendsto (fun i ↦ (j i, t i)) F (coclosedCompact (ℕ × B)) := by
    rwa [escape, tendsto_comap_iff]
  exact OnePoint.tendsto_coe_infty.comp ht

private def leftStep : ℕ → A
  | 0 => q
  | n + 1 => l n

private def rightStep : ℕ → B → A
  | 0, _ => p
  | n + 1, t => r n t

private def g : A → A :=
  Sum.elim (fun b ↦ b.elim p leftStep) (fun b ↦ b.elim q (fun v ↦ rightStep v.1 v.2))

private theorem continuous_g : Continuous g := by
  apply Continuous.sumElim
  · apply (OnePoint.continuous_iff_from_nat _).2
    apply (limLeft.comp (tendsto_sub_atTop_nat 1)).congr'
    filter_upwards [eventually_gt_atTop 0] with n hn
    obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hn.ne'
    rfl
  · apply (OnePoint.continuous_iff _).2
    constructor
    · rw [escape]
      have hfst : Tendsto (Prod.fst : ℕ × B → ℕ) (comap Prod.fst atTop) atTop := tendsto_comap
      apply (limRight ((tendsto_sub_atTop_nat 1).comp hfst) Prod.snd).congr'
      filter_upwards [hfst.eventually (eventually_gt_atTop 0)] with v hv
      obtain ⟨_ | n, t⟩ := v
      · contradiction
      · rfl
    · apply continuous_prod_of_discrete_left.mpr
      rintro (_ | n)
      · exact continuous_const
      · exact continuous_inr.comp (OnePoint.continuous_coe.comp (continuous_const.prodMk
          continuous_id))

private theorem surjective_g : Surjective g := by
  rintro (b | b)
  · induction b using OnePoint.rec with
    | infty => exact ⟨p, rfl⟩
    | coe i => exact ⟨l (i + 1), rfl⟩
  · induction b using OnePoint.rec with
    | infty => exact ⟨q, rfl⟩
    | coe v => exact ⟨r (v.1 + 1) v.2, rfl⟩

private def orbit (label : ℕ → B) (n : ℕ) : A :=
  let (u, v) := n.unpair
  if u < v then l (v - 1 - u) else r (u - v) (label u)

private theorem orbit_pair (label : ℕ → B) (u v : ℕ) :
    orbit label (Nat.pair u v) = if u < v then l (v - 1 - u) else r (u - v) (label u) := by
  simp [orbit]

private theorem denseTails (label : ℕ → B) (hl : ∀ t N, ∃ m ≥ N, label m = t) :
    ∀ a, MapClusterPt a atTop (orbit label) := by
  intro a
  apply mapClusterPt_atTop_iff_forall_mem_closure.mpr
  intro N
  let C := closure (orbit label '' Ici N)
  have hL (i : ℕ) : l i ∈ C := by
    let m := N + i + 1
    have h : N < m := by dsimp [m]; omega
    apply subset_closure
    refine ⟨Nat.pair N m, (Nat.left_le_pair N m), ?_⟩
    simp [orbit_pair, h, m]
  have hR (i : ℕ) (t : B) : r i t ∈ C := by
    obtain ⟨m, hm, ht⟩ := hl t (max N i)
    have hi : i ≤ m := (le_max_right ..).trans hm
    refine subset_closure ⟨Nat.pair m (m - i), ((le_max_left ..).trans hm).trans
      (Nat.left_le_pair ..), ?_⟩
    simp [orbit_pair, Nat.not_lt.mpr (Nat.sub_le ..), Nat.sub_sub_self hi, ht]
  rcases a with b | b
  · induction b using OnePoint.rec with
    | coe i => exact hL i
    | infty => exact isClosed_closure.mem_of_tendsto limLeft (.of_forall hL)
  · induction b using OnePoint.rec with
    | coe v => exact hR v.1 v.2
    | infty =>
      exact isClosed_closure.mem_of_tendsto (limRight tendsto_id (fun _ ↦ ∞))
        (.of_forall fun i ↦ hR i ∞)

noncomputable local instance : MetricSpace A := metrizableSpaceMetric A

private theorem asymptotic (label : ℕ → B) :
    Tendsto (fun n ↦ dist (g (orbit label n)) (orbit label (n + 1))) atTop (𝓝 0) := by
  apply Metric.tendsto_atTop.mpr
  intro ε hε
  obtain ⟨L, hL⟩ := Metric.tendsto_atTop.mp limLeft ε hε
  obtain ⟨R₀, hR⟩ := Metric.tendsto_atTop.mp (limRight tendsto_id label) ε hε
  let N := max L R₀
  have step (u v : ℕ) (hb : N ≤ max u v) :
      dist (g (orbit label (Nat.pair u v))) (orbit label (Nat.pair u v + 1)) < ε := by
    by_cases huv : u < v
    · rw [orbit_pair, ite_eq_left huv]
      by_cases h : u + 1 < v
      · have he : Nat.pair u v + 1 = Nat.pair (u + 1) v := by simp [Nat.pair, huv, h, add_assoc]
        have hk : v - 1 - u = v - 1 - (u + 1) + 1 := by omega
        rw [he, orbit_pair, ite_eq_left h, hk]
        simpa only [show ∀ i, g (l (i + 1)) = l i from fun _ ↦ rfl, dist_self] using hε
      · have he : Nat.pair u v + 1 = Nat.pair v 0 := by
          simp [Nat.pair, huv]; omega
        have hk : v - 1 - u = 0 := by omega
        rw [he, orbit_pair, ite_eq_right (Nat.not_lt_zero _), Nat.sub_zero, hk]
        exact (dist_comm q _ ▸ hR v (le_trans (le_max_right ..) (max_eq_right huv.le ▸ hb)) :
          dist q (r v (label v)) < ε)
    · rw [orbit_pair, ite_eq_right huv]
      by_cases h : v < u
      · have he : Nat.pair u v + 1 = Nat.pair u (v + 1) := by
          simp [Nat.pair, huv, Nat.not_lt.mpr (by omega : v + 1 ≤ u), add_assoc]
        have hk : u - v = u - (v + 1) + 1 := by omega
        rw [he, orbit_pair, ite_eq_right (Nat.not_lt.mpr (by omega)), hk]
        simpa only [show ∀ i t, g (r (i + 1) t) = r i t from fun _ _ ↦ rfl, dist_self] using hε
      · have hvu : v = u := by omega
        subst v
        have he : Nat.pair u u + 1 = Nat.pair 0 (u + 1) := by
          simp [Nat.pair]; ring
        rw [he, orbit_pair, ite_eq_left (Nat.zero_lt_succ _)]
        simp only [Nat.sub_self, Nat.add_sub_cancel, Nat.sub_zero]
        exact (dist_comm p _ ▸ hL u ((le_max_left ..).trans (max_self u ▸ hb)) :
          dist p (l u) < ε)
  refine ⟨(N + 1) ^ 2, fun n hn ↦ ?_⟩
  obtain ⟨⟨u, v⟩, rfl⟩ := Nat.pairEquiv.surjective n
  change (N + 1) ^ 2 ≤ Nat.pair u v at hn
  have hb : N ≤ max u v := by
    by_contra! hh
    exact (Nat.pair_lt_max_add_one_sq u v).not_ge
      ((Nat.pow_le_pow_left (by omega : max u v + 1 ≤ N + 1) 2).trans hn)
  change dist (dist (g (orbit label (Nat.pair u v))) (orbit label (Nat.pair u v + 1))) 0 < ε
  simpa only [Real.dist_eq, sub_zero, abs_of_nonneg dist_nonneg] using step u v hb

private abbrev D := iteratedDerivedSet (univ : Set A)

private theorem deriv_succ (α : Ordinal.{0}) :
    D (Order.succ α) = {x ∈ D α | x ∈ closure (D α \ {x})} := by
  rw [Order.succ_eq_add_one, D, iteratedDerivedSet_succ, relDerivedSet_apply]
  ext x
  simp only [mem_inter_iff, mem_derivedSet, accPt_principal_iff_clusterPt, mem_ofPred_eq,
    mem_closure_iff_clusterPt, and_comm]

private theorem open_block (j : ℕ) : IsOpenMap (r j) := by
  have hm : IsOpenMap (Prod.mk j : B → ℕ × B) := by
    intro U hU
    rw [← singleton_prod]
    exact (isOpen_discrete _).prod hU
  exact isOpenMap_inr.comp (OnePoint.isOpenMap_coe.comp hm)

private theorem open_nat (j : ℕ) : IsOpen ({(j : B)} : Set B) := by
  simpa using OnePoint.isOpenMap_coe {j} (isOpen_discrete _)

private theorem isolated_not_first {a : A} (ha : IsOpen ({a} : Set A)) : a ∉ D 1 := by
  rw [show (1 : Ordinal) = Order.succ 0 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  intro h
  obtain ⟨y, rfl : y = a, hy⟩ := mem_closure_iff_nhds.mp h.2 _ (ha.mem_nhds rfl)
  exact hy.2 rfl

private theorem left_not_first (j : ℕ) : l j ∉ D 1 := by
  apply isolated_not_first
  simpa [l] using isOpenMap_inl ({(j : B)} : Set B) (open_nat j)

private theorem right_not_first (j k : ℕ) : r j k ∉ D 1 := by
  apply isolated_not_first
  simpa using open_block j ({(k : B)} : Set B) (open_nat k)

private theorem second_exclusion {x : A} {U : Set A} (ho : IsOpen U) (hx : x ∈ U)
    (hs : ∀ y ∈ U, y ∈ D 1 → y = x) : x ∉ D 2 := by
  rw [show (2 : Ordinal) = Order.succ 1 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  intro h
  obtain ⟨y, hy, hd, hn⟩ := mem_closure_iff_nhds.mp h.2 _ (ho.mem_nhds hx)
  exact hn (hs y hy hd)

private theorem p_not_second : p ∉ D 2 := by
  apply second_exclusion isOpen_range_inl (mem_range_self (∞ : B))
  rintro _ ⟨b, rfl⟩ hb
  induction b using OnePoint.rec with
  | infty => rfl
  | coe i => exact (left_not_first i hb).elim

private theorem second_subset : D 2 ⊆ {q} := by
  rintro (b | b) hb
  · apply False.elim
    induction b using OnePoint.rec with
    | infty => exact p_not_second hb
    | coe i =>
      exact left_not_first i (iteratedDerivedSet_antitone _ (by norm_num : (1 : Ordinal) ≤ 2) hb)
  · induction b using OnePoint.rec with
    | infty => rfl
    | coe v =>
      obtain ⟨j, t⟩ := v
      apply False.elim
      have h1 := iteratedDerivedSet_antitone (univ : Set A) (by norm_num : (1 : Ordinal) ≤ 2) hb
      induction t using OnePoint.rec with
      | coe k => exact right_not_first j k h1
      | infty =>
        apply second_exclusion (open_block j |>.isOpen_range) (mem_range_self (∞ : B)) _ hb
        rintro _ ⟨t, rfl⟩ ht
        induction t using OnePoint.rec with
        | infty => rfl
        | coe k => exact (right_not_first j k ht).elim

private theorem tip_mem_first (j : ℕ) : r j ∞ ∈ D 1 := by
  rw [show (1 : Ordinal) = Order.succ 0 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  have hcont : Continuous (r j) :=
    continuous_inr.comp (OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id))
  refine ⟨by simp [D], mem_closure_of_tendsto ((hcont.tendsto _).comp limNat) ?_⟩
  apply Eventually.of_forall
  intro k
  refine ⟨by simp [D], ?_⟩
  intro h
  exact OnePoint.coe_ne_infty k
    (congrArg Prod.snd (OnePoint.coe_injective (Sum.inr_injective h)))

private theorem first_infinite : (D 1).Infinite := by
  apply infinite_of_injective_forall_mem (f := fun j ↦ r j ∞)
  · intro i j h
    exact congrArg Prod.fst (OnePoint.coe_injective (Sum.inr_injective h))
  · exact tip_mem_first

private theorem second_eq : D 2 = {q} := by
  apply Subset.antisymm second_subset
  apply singleton_subset_iff.mpr
  rw [show (2 : Ordinal) = Order.succ 1 from by norm_num [Order.succ_eq_add_one], deriv_succ]
  have ht := limRight tendsto_id (fun _ ↦ (∞ : B))
  refine ⟨(isClosed_iteratedDerivedSet isClosed_univ 1).mem_of_tendsto ht
    (.of_forall tip_mem_first), mem_closure_of_tendsto ht ?_⟩
  exact .of_forall fun i ↦ ⟨tip_mem_first i, fun h ↦ OnePoint.coe_ne_infty (i, (∞ : B))
    (Sum.inr_injective h)⟩

/-- A countable compact metric dynamical system with a generating sequence can have a
fixed point outside its last nonempty Cantor–Bendixson derivative. -/
public theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH18GeneratingSequenceFixedPointLastDerived := by
  intro h
  obtain ⟨d, hd⟩ := exists_surjective_nat B
  let label (m : ℕ) := d m.unpair.1
  have hl (t : B) (N : ℕ) : ∃ m ≥ N, label m = t := by
    obtain ⟨k, rfl⟩ := hd t
    exact ⟨Nat.pair k N, Nat.right_le_pair .., by simp [label]⟩
  obtain ⟨s, T, hbase, hacc, hT, hshift, hmap⟩ :=
    generatingSequence continuous_g (denseTails label hl) (asymptotic label)
  apply p_not_second
  apply h A g s T D 2 inferInstance inferInstance inferInstance continuous_g surjective_g
    (fun a ↦ ⟨hbase a, fun b hb hb0 ↦ (hacc b hb).mp hb0⟩) hacc hT hshift hmap
    iteratedDerivedSet_zero deriv_succ _ (second_eq ▸ finite_singleton q) _ p rfl
  · intro α hpos hlim
    exact iteratedDerivedSet_limit (Order.isSuccLimit_iff_of_orderBot.mpr
      ⟨hpos.ne', Order.isSuccPrelimit_of_succ_lt hlim⟩)
  · intro β hβ
    apply first_infinite.mono
    exact iteratedDerivedSet_antitone _ (Order.lt_two_iff.mp hβ)

end TopologyByExample.OpenProblems.Solutions.TbeOp4304
