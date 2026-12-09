/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0219.Cube
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Instances.Real.Lemmas

/-!
# Patrakeev's Lemma 4.10

Let `K` be a cube with nonempty coordinate set `A`, and `Q` a subset of the cube on which all
points agree on the coordinates `< m` outside `A`, with `box q m ⊆ N q` for `q ∈ Q`. If `Q` lies in
its own crown and no point of the closure of `Q` is in the bottom of `Q`, then `N` is correct on
`Q`: some closed discrete `E ⊆ Q` has `Q ⊆ ⋃ e ∈ E, N e` (`lemma_4_10`).

The proof follows the paper. A countable family `p i` of points of `Q` has cones covering the crown
of `Q` (the Euclidean topology is second countable). Then `q i ∈ Q` is chosen below `p i`, not
weakly-but-not-strictly below any earlier `q j`, and with every point of `Q` strictly below `q i`
within `1/(i+1)` of it. Where the paper builds `q i` by a recursion `u₀, u₁, …` that steps down
only while some earlier `q j` is in the way, we take a strictly descending chain
`v₀ = t′, v₁, …, vᵢ` in `Q` and choose a good `v_k` by counting: each earlier `q j` is in the way of
at most one `v_k`. The closed discreteness argument replaces subsequences by
`exists_good_piece`.

## References

* M. Patrakeev, "Reverse induction proof of D property of the countable power of the Sorgenfrey
  line", Acta Math. Hungar. 165 (2021), 112–133, arXiv:2004.10775: Lemma 4.10 and its proof in
  Section 5. Read directly.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped TopologyByExample.SorgenfreyLine
open TopologyByExample.SorgenfreyLine

namespace TopologyByExample.Patrakeev

/-- Countably many points of `Q` whose strict upper cones (on `A`) cover those of all of `Q`. -/
theorem exists_countable_lt_cover (A : Finset ℕ) (Q : Set SPow) :
    ∃ S ⊆ Q, S.Countable ∧ ∀ y, (∃ t ∈ Q, Lt A t y) → ∃ p ∈ S, Lt A p y := by
  let U : Q → Set (ℕ → ℝ) := fun p => {z | ∀ i ∈ A, toReal ((p : SPow) i) < z i}
  have hU : ∀ p, IsOpen (U p) := by
    intro p
    have : U p = ⋂ i ∈ A, (fun z : ℕ → ℝ => z i) ⁻¹' Ioi (toReal ((p : SPow) i)) := by
      ext z; simp [U]
    rw [this]
    exact isOpen_biInter_finset fun i _ => isOpen_Ioi.preimage (continuous_apply i)
  obtain ⟨T, hT, hTU⟩ := TopologicalSpace.isOpen_iUnion_countable U hU
  refine ⟨Subtype.val '' T, by rintro _ ⟨p, -, rfl⟩; exact p.property, hT.image _, ?_⟩
  rintro y ⟨t, ht, hty⟩
  have hz : (fun i => toReal (y i)) ∈ ⋃ p, U p :=
    mem_iUnion.2 ⟨⟨t, ht⟩, fun i hi => toReal_lt_toReal.2 (hty i hi)⟩
  rw [← hTU] at hz
  obtain ⟨p, hpT, hp⟩ := mem_iUnion₂.1 hz
  exact ⟨p, ⟨p, hpT, rfl⟩, fun i hi => toReal_lt_toReal.1 (hp i hi)⟩

theorem rho_self (A : Finset ℕ) (x : SPow) : rho A x x = 0 := by simp [rho]

namespace Cube

variable {K : Cube}

/-- One step of the construction of the sequence `q` in Lemma 4.10. -/
theorem exists_next {Q : Set SPow} (hQZ : Q ⊆ K.Z) (hc : Q ⊆ K.crown Q) {p : SPow}
    (hp : p ∈ K.crown Q) (i : ℕ) (prev : ℕ → SPow) :
    ∃ q ∈ Q, Lt K.A q p ∧ (∀ j < i, Le K.A q (prev j) → Lt K.A q (prev j)) ∧
      ∀ s ∈ Q, Lt K.A s q → rho K.A s q < 1 / (i + 1) := by
  classical
  obtain ⟨-, t, ht, htp⟩ := hp
  let V : Set ℝ := (fun s => rho K.A s p) '' {s | s ∈ Q ∧ Lt K.A s p}
  have hVne : V.Nonempty := ⟨_, t, ⟨ht, htp⟩, rfl⟩
  have hVbdd : BddAbove V := by
    refine ⟨rho K.A K.f p, ?_⟩
    rintro _ ⟨s, ⟨hs, hsp⟩, rfl⟩
    exact rho_le_left (fun i hi => (hQZ hs i hi).1) hsp.le
  have hi1 : (0 : ℝ) < 1 / (i + 1) := by positivity
  obtain ⟨_, ⟨t', ⟨ht', ht'p⟩, rfl⟩, hlt⟩ := exists_lt_of_lt_csSup hVne
    (sub_lt_self (sSup V) hi1)
  -- a strictly descending chain in `Q`
  have hdown : ∀ x : Q, ∃ y : Q, Lt K.A (y : SPow) x := by
    rintro ⟨x, hx⟩
    obtain ⟨-, y, hy, hyx⟩ := hc hx
    exact ⟨⟨y, hy⟩, hyx⟩
  choose g hg using hdown
  let v : ℕ → Q := fun k => g^[k] ⟨t', ht'⟩
  have hv_succ : ∀ k, v (k + 1) = g (v k) := fun k => Function.iterate_succ_apply' g k _
  have hv_lt : ∀ k k', k < k' → Lt K.A (v k' : SPow) (v k) := by
    intro k k' hkk'
    induction k', hkk' using Nat.le_induction with
    | base => rw [hv_succ]; exact hg _
    | succ k' _ ih => rw [hv_succ]; exact (hg _).trans ih
  have hv_le : ∀ k, Le K.A (v k : SPow) t' := by
    intro k
    rcases Nat.eq_zero_or_pos k with rfl | hk
    · exact fun _ _ => le_rfl
    · exact (hv_lt 0 k hk).le
  -- a good element of the chain
  let bad : ℕ → ℕ → Prop := fun k j =>
    Le K.A (v k : SPow) (prev j) ∧ ¬Lt K.A (v k : SPow) (prev j)
  have hbad_unique : ∀ j k k', bad k j → bad k' j → k = k' := by
    intro j k k' hk hk'
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact hk'.2 ((hv_lt k k' h).trans_le hk.1)
    · exact hk.2 ((hv_lt k' k h).trans_le hk'.1)
  have hgood : ∃ k ∈ Finset.range (i + 1), ∀ j < i, ¬bad k j := by
    by_contra hno
    push Not at hno
    choose! J hJ hJbad using hno
    have hmaps : ∀ k ∈ Finset.range (i + 1), J k ∈ Finset.range i :=
      fun k hk => Finset.mem_range.2 (hJ k hk)
    have hinj : Set.InjOn J (Finset.range (i + 1) : Set ℕ) := by
      intro k hk k' hk' he
      exact hbad_unique (J k) k k' (hJbad k hk) (he ▸ hJbad k' hk')
    have := Finset.card_le_card_of_injOn J hmaps hinj
    simp at this
  obtain ⟨k, -, hk⟩ := hgood
  refine ⟨v k, (v k).property, (hv_le k).trans_lt ht'p, fun j hj hle => ?_, fun s hs hsq => ?_⟩
  · by_contra hnlt; exact hk j hj ⟨hle, hnlt⟩
  · have hst' : Le K.A s t' := (hsq.le).trans (hv_le k)
    have hsp : Lt K.A s p := hst'.trans_lt ht'p
    have hsV : rho K.A s p ≤ sSup V := le_csSup hVbdd ⟨s, ⟨hs, hsp⟩, rfl⟩
    have hadd := rho_add hst' ht'p.le
    have hle := rho_le_right hsq.le (hv_le k)
    linarith

/-- **Patrakeev's Lemma 4.10.** -/
theorem lemma_4_10 (hA : K.A.Nonempty) {N : SPow → Set SPow} {Q : Set SPow} (hQZ : Q ⊆ K.Z)
    (hQb : IsBroom {i | i < K.m ∧ i ∉ K.A} Q) (hQN : ∀ q ∈ Q, box q K.m ⊆ N q)
    (hc : Q ⊆ K.crown Q) (hd : closure Q ∩ K.bottom Q = ∅) :
    ∃ E ⊆ Q, IsClosedDiscrete E ∧ Q ⊆ ⋃ e ∈ E, N e := by
  classical
  rcases Q.eq_empty_or_nonempty with rfl | ⟨q₀, hq₀⟩
  · exact ⟨∅, subset_rfl, isClosedDiscrete_empty, empty_subset _⟩
  obtain ⟨S, hSQ, hSc, hScov⟩ := exists_countable_lt_cover K.A Q
  have hSne : S.Nonempty := by
    obtain ⟨-, t, ht, htq⟩ := hc hq₀
    obtain ⟨p, hp, -⟩ := hScov q₀ ⟨t, ht, htq⟩
    exact ⟨p, hp⟩
  obtain ⟨p, rfl⟩ := hSc.exists_eq_range hSne
  have hpc : ∀ i, p i ∈ K.crown Q := fun i => hc (hSQ ⟨i, rfl⟩)
  choose nxt hnxtQ hnxtp hnxt2 hnxt3 using fun i prev => exists_next hQZ hc (hpc i) i prev
  -- the sequence `q`
  let F : ℕ → ℕ → SPow := fun k => Nat.rec (fun _ => q₀)
    (fun i Fi => Function.update Fi i (nxt i Fi)) k
  have hF_succ : ∀ k, F (k + 1) = Function.update (F k) k (nxt k (F k)) := fun _ => rfl
  let q : ℕ → SPow := fun i => F (i + 1) i
  have hFq : ∀ k j, j < k → F k j = q j := by
    intro k
    induction k with
    | zero => intro j hj; omega
    | succ k ih =>
      intro j hj
      rcases Nat.lt_succ_iff_lt_or_eq.1 hj with hj | rfl
      · rw [hF_succ, Function.update_of_ne hj.ne, ih j hj]
      · rfl
  have hq_def : ∀ i, q i = nxt i (F i) := fun i => by
    simp only [q, hF_succ, Function.update_self]
  have hqQ : ∀ i, q i ∈ Q := fun i => hq_def i ▸ hnxtQ _ _
  have hq1 : ∀ i, Lt K.A (q i) (p i) := fun i => hq_def i ▸ hnxtp _ _
  have hq2 : ∀ i, ∀ j < i, Le K.A (q i) (q j) → Lt K.A (q i) (q j) := by
    intro i j hj
    have := hnxt2 i (F i) j hj
    rw [hFq i j hj, ← hq_def] at this
    exact this
  have hq3 : ∀ i, ∀ s ∈ Q, Lt K.A s (q i) → rho K.A s (q i) < 1 / (i + 1) := by
    intro i; rw [hq_def]; exact hnxt3 _ _
  refine ⟨range q, by rintro _ ⟨i, rfl⟩; exact hqQ i, ?_, ?_⟩
  swap
  · -- covering
    intro y hy
    obtain ⟨-, t, ht, hty⟩ := hc hy
    obtain ⟨_, ⟨i, rfl⟩, hpy⟩ := hScov y ⟨t, ht, hty⟩
    exact mem_iUnion₂.2 ⟨q i, ⟨i, rfl⟩,
      mem_of_lt_of_box hQZ hQb (hqQ i) (hQN _ (hqQ i)) hy ((hq1 i).trans hpy)⟩
  -- closed discreteness
  intro r hr
  have htail : ∀ n : ℕ, r ∈ closure (⋃ i > n, ({q i} : Set SPow)) := by
    intro n
    have hsub : range q \ {r} ⊆
        (((Finset.range (n + 1)).image q : Set SPow) \ {r}) ∪ ⋃ i > n, ({q i} : Set SPow) := by
      rintro _ ⟨⟨i, rfl⟩, hir⟩
      by_cases hin : i ≤ n
      · exact Or.inl ⟨Finset.mem_coe.2 (Finset.mem_image_of_mem q
          (Finset.mem_range.2 (Nat.lt_succ_of_le hin))), hir⟩
      · exact Or.inr (mem_iUnion₂.2 ⟨i, (not_le.1 hin : n < i), rfl⟩)
    have h1 := closure_mono hsub hr
    rw [closure_union] at h1
    rcases h1 with h1 | h1
    · have hcl : IsClosed (((Finset.range (n + 1)).image q : Set SPow) \ {r}) :=
        ((Finset.finite_toSet _).sdiff).isClosed
      rw [hcl.closure_eq] at h1
      exact absurd rfl h1.2
    · exact h1
  obtain ⟨B, hB, hgood⟩ := exists_good_piece K.A r (fun i => ({q i} : Set SPow)) htail
  have hBe : B = ∅ := by
    by_contra hne
    obtain ⟨j, hj⟩ := Finset.ne_empty_iff_nonempty.1 hne
    have hjA : j ∈ K.A := Finset.mem_powerset.1 hB hj
    obtain ⟨β₀, β₁, hβ, _, rfl, _, rfl, -, -, hrel⟩ := pair_of_good_piece hgood
    have := hq2 β₁ β₀ hβ hrel.le
    exact (this j hjA).ne ((hrel j hjA).1 hj)
  subst hBe
  have hgood' : ∀ n, ∀ U ∈ 𝓝 r, ∃ i > n, q i ∈ U ∧ Lt K.A r (q i) := by
    intro n U hU
    obtain ⟨y, hyU, hy⟩ := mem_closure_iff_nhds.1 (hgood n) U hU
    obtain ⟨i, hi, rfl, hir⟩ := mem_iUnion₂.1 hy
    exact ⟨i, hi, hyU, rel_empty_iff.1 hir⟩
  have hrQ : r ∈ closure Q :=
    closure_mono (fun _ h => by obtain ⟨⟨i, rfl⟩, -⟩ := h; exact hqQ i) hr
  have hrcrown : r ∉ K.crown Q := by
    rintro ⟨-, s, hs, hsr⟩
    have hpos := rho_pos_of_lt hA hsr
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
    obtain ⟨i, hi, -, hri⟩ := hgood' n univ univ_mem
    have h3 := hq3 i s hs (hsr.trans hri)
    have h4 := rho_le_right hsr.le hri.le
    have h5 : (1 : ℝ) / (i + 1) ≤ 1 / (n + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hi.le)
    linarith
  have hredge : r ∈ K.edge Q := ⟨closure_mono hc hrQ, hrcrown⟩
  have hrbot : r ∉ K.bottom Q := fun h => (hd.subset ⟨hrQ, h⟩ :)
  simp only [bottom, mem_ofPred_eq, not_and, not_forall] at hrbot
  obtain ⟨y, hy, hyr, hyne⟩ := hrbot hredge
  have hε : 0 < rho K.A y r / 3 := by have := rho_pos hyne; positivity
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  have hU : {x | rho K.A r x < rho K.A y r / 3} ∈ 𝓝 r :=
    (isOpen_rho_lt r _).mem_nhds (by simp only [mem_ofPred_eq, rho_self]; exact hε)
  obtain ⟨i, hi, hqiU, hri⟩ := hgood' n _ hU
  have hyq : Lt K.A y (q i) := hyr.trans_lt hri
  obtain ⟨z, ⟨hzy, hzq⟩, hzc⟩ := mem_closure_iff.1 (edge_subset_closure Q hy)
    ({z | rho K.A y z < rho K.A y r / 3} ∩ {z | Lt K.A z (q i)})
    ((isOpen_rho_lt y _).inter (isOpen_lt_right (q i)))
    ⟨by simp only [mem_ofPred_eq, rho_self]; exact hε, hyq⟩
  obtain ⟨-, s, hs, hsz⟩ := hzc
  have h3 := hq3 i s hs (hsz.trans hzq)
  have h4 := rho_le_left hsz.le hzq.le
  have h5 : (1 : ℝ) / (i + 1) ≤ 1 / (n + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.succ_le_succ hi.le)
  have ht1 := rho_triangle (A := K.A) y z r
  have ht2 := rho_triangle (A := K.A) z (q i) r
  have hc' : rho K.A (q i) r = rho K.A r (q i) := rho_comm _ _
  simp only [mem_ofPred_eq] at hqiU hzy
  linarith

end Cube

end TopologyByExample.Patrakeev
