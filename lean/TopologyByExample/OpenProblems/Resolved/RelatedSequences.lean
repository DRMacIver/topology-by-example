/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Topology.MetricSpace.PiNat
import TopologyByExample.OpenProblems.Resolved.NbhdSystem

/-!
# A quotient `π`-image of a metric space that is not a sequence-covering `π`-image

Call two points of the set `B` of all sequences of natural numbers related if one of them has the
value `0` at the first place where they differ. The basic neighbourhoods of `ξ` consist of `ξ` and
the points related to `ξ` that agree with `ξ` up to a given place. The space `B` is a quotient
`π`-image of the sum of all sequences of pairwise related points that converge to one of their
members. If a `π`-map onto `B` from a metric space is given, then the Baire category theorem gives a
convergent sequence that contains arbitrarily large finite sets of pairwise unrelated points
whose preimages have a fixed positive distance. So the sequence is not the image of a compact set.

This answers a question of S. Lin (*Open Problems in Topology II*, Chapter 68, Question 1) and
Question 4.11 in the survey of S. Lin and J. Zhang on point-countable covers.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.RelatedSequences

/-- The points. -/
private def B : Type := ℕ → ℕ

/-- The points `p` and `q` are related and differ at `n` for the first time. -/
private def Rel (n : ℕ) (p q : B) : Prop :=
  (∀ i < n, p i = q i) ∧ p n ≠ q n ∧ (p n = 0 ∨ q n = 0)

private theorem Rel.symm {n : ℕ} {p q : B} (h : Rel n p q) : Rel n q p :=
  ⟨fun i hi ↦ (h.1 i hi).symm, h.2.1.symm, h.2.2.symm⟩

private theorem exists_first {p q : B} (h : p ≠ q) : ∃ n, (∀ i < n, p i = q i) ∧ p n ≠ q n := by
  classical
  have hex := Function.ne_iff.mp h
  exact ⟨Nat.find hex, fun i hi ↦ not_not.mp (Nat.find_min hex hi), Nat.find_spec hex⟩

/-- Basic neighbourhoods. -/
private def V (m : ℕ) (ξ : B) : Set B := {p | p = ξ ∨ ∃ n ≥ m, Rel n p ξ}

private def S : NbhdSystem B where
  g := V
  self _ _ := .inl rfl
  anti ξ m n h := by
    rintro p (hp | ⟨k, hk, hp⟩)
    exacts [.inl hp, .inr ⟨k, le_trans h hk, hp⟩]
  nbhd m ξ p hp := by
    rcases hp with rfl | ⟨n, hn, hp⟩
    · exact ⟨m, Subset.rfl⟩
    refine ⟨n + 1, ?_⟩
    rintro q (rfl | ⟨k, hk, hq⟩)
    · exact .inr ⟨n, hn, hp⟩
    · have hqn : q n = p n := hq.1 n hk
      exact .inr ⟨n, hn, fun i hi ↦ (hq.1 i (hi.trans hk)).trans (hp.1 i hi),
        by rw [hqn]; exact hp.2⟩

private instance : TopologicalSpace B := S.topology

private instance : S.Compatible := ⟨rfl⟩

private theorem regularSpace : RegularSpace B := by
  refine S.regularSpace fun m ξ p hp ↦ ?_
  obtain ⟨n, hlt, hn⟩ := exists_first (show p ≠ ξ from fun h ↦ hp (.inl h))
  refine ⟨n + 1, disjoint_left.mpr fun q hq hqξ ↦ hp ?_⟩
  have hqp : ∀ i ≤ n, q i = p i := by
    rcases hq with rfl | ⟨k, hk, hq⟩
    exacts [fun _ _ ↦ rfl, fun i hi ↦ hq.1 i (Nat.lt_of_le_of_lt hi hk)]
  have hqn : q n ≠ ξ n := hqp n le_rfl ▸ hn
  rcases hqξ with rfl | ⟨k, hk, hr⟩
  · exact (hqn rfl).elim
  obtain rfl : k = n := by
    rcases lt_trichotomy k n with h | h | h
    · exact (hr.2.1 ((hqp k h.le).trans (hlt k h))).elim
    · exact h
    · exact (hqn (hr.1 n h)).elim
  refine .inr ⟨k, hk, hlt, hn, ?_⟩
  rw [← hqp k le_rfl]
  exact hr.2.2

private theorem t1Space : T1Space B := by
  refine S.t1Space fun p q hpq ↦ ?_
  obtain ⟨n, -, hn⟩ := exists_first hpq
  refine ⟨n + 1, ?_⟩
  rintro (h | ⟨k, hk, h⟩)
  exacts [hpq h.symm, hn (h.1 n hk).symm]

private theorem t2Space : T2Space B := by
  have := regularSpace
  have := t1Space
  infer_instance

/-! ### The metric space -/

/-- The sequences of related points with increasing places of difference to their limit. -/
private structure Seq where
  lim : B
  p : ℕ → B
  n : ℕ → ℕ
  mono : StrictMono n
  rel : ∀ k, Rel (n k) (p k) lim

private theorem Seq.rel_of_lt (c : Seq) {k l : ℕ} (h : k < l) : Rel (c.n k) (c.p l) (c.p k) := by
  have hkl := c.mono h
  have hv : c.p l (c.n k) = c.lim (c.n k) := (c.rel l).1 _ hkl
  refine ⟨fun i hi ↦ ((c.rel l).1 i (hi.trans hkl)).trans ((c.rel k).1 i hi).symm, ?_, ?_⟩
  · rw [hv]
    exact (c.rel k).2.1.symm
  · rw [hv]
    exact (c.rel k).2.2.symm

/-- The sum of the sequences with their limits. -/
private abbrev M : Type := Seq × Option ℕ

/-- The distance to the limit. -/
private noncomputable def w : Option ℕ → ℝ
  | none => 0
  | some k => (1 / 2) ^ k

private theorem w_nonneg (i : Option ℕ) : 0 ≤ w i := by
  cases i with
  | none => exact le_rfl
  | some k => exact pow_nonneg (by norm_num) k

private theorem w_le_one (i : Option ℕ) : w i ≤ 1 := by
  cases i with
  | none => exact zero_le_one
  | some k => exact pow_le_one₀ (by norm_num) (by norm_num)

private theorem eq_none_of_w {i : Option ℕ} (h : w i ≤ 0) : i = none := by
  cases i with
  | none => rfl
  | some k => exact (h.not_gt (pow_pos (by norm_num) k)).elim

open Classical in
private noncomputable def d (a b : M) : ℝ :=
  if a = b then 0 else if a.1 = b.1 then max (w a.2) (w b.2) else 1

private noncomputable instance : MetricSpace M where
  dist := d
  dist_self a := ite_eq_left rfl
  dist_comm a b := by
    by_cases h : a = b
    · rw [h]
    · simp only [d, h, Ne.symm h, ite_false, max_comm (w a.2) (w b.2)]
      by_cases h1 : a.1 = b.1
      · simp only [h1, ite_true]
      · simp only [h1, Ne.symm h1, ite_false]
  dist_triangle a b c := by
    have ha := w_nonneg a.2
    have hb := w_nonneg b.2
    have hc := w_nonneg c.2
    have ha' := w_le_one a.2
    have hc' := w_le_one c.2
    by_cases hab : a = b
    · subst hab
      simp [d]
    by_cases hbc : b = c
    · subst hbc
      simp [d]
    by_cases hac : a = c
    · subst hac
      simp only [d, hab, hbc, ite_true, ite_false]
      split_ifs <;> positivity
    by_cases h1 : a.1 = b.1
    · by_cases h2 : b.1 = c.1
      · simp only [d, hab, hbc, hac, h1, h2, ite_true, ite_false]
        refine max_le ?_ ?_
        · linarith [le_max_left (w a.2) (w b.2), le_max_left (w b.2) (w c.2)]
        · linarith [le_max_left (w a.2) (w b.2), le_max_right (w b.2) (w c.2)]
      · simp only [d, hab, hbc, hac, h1, h2, ite_true, ite_false]
        linarith [le_max_left (w a.2) (w b.2)]
    · by_cases h2 : b.1 = c.1
      · have h3 : a.1 ≠ c.1 := fun h ↦ h1 (h.trans h2.symm)
        simp only [d, hab, hbc, hac, h2, h3, ite_true, ite_false]
        linarith [le_max_left (w b.2) (w c.2)]
      · simp only [d, hab, hbc, hac, h1, h2, ite_false]
        split_ifs
        · linarith [max_le ha' hc']
        · norm_num
  eq_of_dist_eq_zero {a b} h := by
    by_contra hab
    have h : d a b = 0 := h
    simp only [d, hab, ite_false] at h
    split_ifs at h with h1
    · refine hab (Prod.ext h1 ?_)
      rw [eq_none_of_w ((le_max_left _ _).trans h.le), eq_none_of_w ((le_max_right _ _).trans h.le)]
    · exact one_ne_zero h

private theorem of_dist_lt {a b : M} {r : ℝ} (hr : r ≤ 1) (hab : a ≠ b) (h : dist a b < r) :
    a.1 = b.1 ∧ w a.2 < r ∧ w b.2 < r := by
  have h : d a b < r := h
  simp only [d, hab, ite_false] at h
  split_ifs at h with h1
  · exact ⟨h1, max_lt_iff.mp h⟩
  · exact (h.not_ge hr).elim

/-- The map onto `B`. -/
private def f : M → B
  | (c, none) => c.lim
  | (c, some k) => c.p k

private theorem lt_of_w {m k : ℕ} (h : w (some k) < (1 / 2) ^ m) : m < k :=
  (pow_lt_pow_iff_right_of_lt_one₀ (by norm_num) (by norm_num)).mp h

/-- Points at small distance have images that are close to each other. -/
private theorem mem_of_dist {a b : M} {m : ℕ} (h : dist a b < (1 / 2) ^ m) : f b ∈ V m (f a) := by
  by_cases hab : a = b
  · exact .inl (hab ▸ rfl)
  obtain ⟨h1, ha, hb⟩ := of_dist_lt (pow_le_one₀ (by norm_num) (by norm_num)) hab h
  obtain ⟨c, i⟩ := a
  obtain ⟨c', j⟩ := b
  obtain rfl : c = c' := h1
  have hn (k : ℕ) (hk : w (some k) < (1 / 2) ^ m) : m ≤ c.n k :=
    (lt_of_w hk).le.trans c.mono.le_apply
  cases i with
  | none =>
    cases j with
    | none => exact .inl rfl
    | some l => exact .inr ⟨c.n l, hn l hb, c.rel l⟩
  | some k =>
    cases j with
    | none => exact .inr ⟨c.n k, hn k ha, (c.rel k).symm⟩
    | some l =>
      rcases lt_trichotomy k l with hkl | rfl | hkl
      · exact .inr ⟨c.n k, hn k ha, c.rel_of_lt hkl⟩
      · exact .inl rfl
      · exact .inr ⟨c.n l, hn l hb, (c.rel_of_lt hkl).symm⟩

private theorem surjective_f : Function.Surjective f := by
  intro ξ
  let p (k : ℕ) : B := Function.update ξ k (if ξ k = 0 then 1 else 0)
  have hp (k : ℕ) : p k k = if ξ k = 0 then 1 else 0 := Function.update_self _ _ _
  have hrel (k : ℕ) : Rel k (p k) ξ := by
    refine ⟨fun i hi ↦ Function.update_of_ne hi.ne _ _, ?_, ?_⟩
    all_goals
      rw [hp]
      split_ifs with h
    · rw [h]; exact one_ne_zero
    · exact Ne.symm h
    · exact .inr h
    · exact .inl rfl
  exact ⟨(⟨ξ, p, id, strictMono_id, hrel⟩, none), rfl⟩

private theorem pi_f (y : B) (U : Set B) (hU : IsOpen U) (hy : y ∈ U) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ a ∈ f ⁻¹' {y}, ∀ b ∈ (f ⁻¹' U)ᶜ, ε ≤ dist a b := by
  obtain ⟨m, hm⟩ := S.isOpen_iff.mp hU y hy
  refine ⟨(1 / 2) ^ m, by positivity, fun a ha b hb ↦ not_lt.mp fun h ↦ hb (hm ?_)⟩
  have ha : f a = y := ha
  exact ha ▸ mem_of_dist h

private theorem continuous_f : Continuous f := by
  refine continuous_def.mpr fun U hU ↦ Metric.isOpen_iff.mpr fun a ha ↦ ?_
  obtain ⟨ε, hε, h⟩ := pi_f (f a) U hU ha
  refine ⟨ε, hε, fun b hb ↦ ?_⟩
  by_contra hbU
  exact (h a rfl b hbU).not_gt (dist_comm a b ▸ hb)

private theorem isQuotientMap_f : IsQuotientMap f := by
  refine (isQuotientMap_iff _).mpr ⟨.of_isOpen_preimage_iff_isOpen fun U ↦
    ⟨fun hU ↦ S.isOpen_iff.mpr fun ξ hξ ↦ ?_, fun hU ↦ hU.preimage continuous_f⟩, surjective_f⟩
  by_contra! hall
  have hex (m : ℕ) : ∃ p n, m ≤ n ∧ Rel n p ξ ∧ p ∉ U := by
    obtain ⟨p, hp, hpU⟩ := not_subset.mp (hall m)
    rcases hp with rfl | ⟨n, hn, hp⟩
    exacts [(hpU hξ).elim, ⟨p, n, hn, hp, hpU⟩]
  choose p n hn hrel hpU using hex
  obtain ⟨φ, -, hφ⟩ := strictMono_subseq_of_tendsto_atTop (tendsto_atTop_mono hn tendsto_id)
  let c : Seq := ⟨ξ, p ∘ φ, n ∘ φ, hφ, fun k ↦ hrel (φ k)⟩
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp hU (c, none) hξ
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (1 / 2 : ℝ) < 1 by norm_num)
  have hmem : ((c, some k) : M) ∈ Metric.ball ((c, none) : M) ε := by
    change d (c, some k) (c, none) < ε
    have : ((c, some k) : M) ≠ (c, none) := fun h ↦ by simpa using congrArg Prod.snd h
    simp only [d, this, ite_true, ite_false]
    exact max_lt hk hε
  exact hpU (φ k) (hb hmem)

private theorem locallySeparable : SpmAndArxivSurveys.IsLocallySeparable M := by
  intro a
  refine ⟨Metric.ball a 1, Metric.isOpen_ball, Metric.mem_ball_self one_pos, ?_⟩
  have hc : (Metric.ball a 1).Countable := by
    refine (countable_range fun i : Option ℕ ↦ ((a.1, i) : M)).mono fun b hb ↦ ?_
    by_cases hab : b = a
    · exact ⟨a.2, hab.symm⟩
    · exact ⟨b.2, Prod.ext (of_dist_lt le_rfl hab hb).1.symm rfl⟩
  have := hc.to_subtype
  infer_instance

/-! ### There is no sequence-covering `π`-map -/

private theorem no_covering {N : Type} [MetricSpace N] (g : N → B) (hg : Function.Surjective g)
    (hpi : ∀ (y : B) (U : Set B), IsOpen U → y ∈ U →
      ∃ ε : ℝ, 0 < ε ∧ ∀ a ∈ g ⁻¹' {y}, ∀ b ∈ (g ⁻¹' U)ᶜ, ε ≤ dist a b)
    (hcov : ∀ (s : ℕ → B) (y : B), Tendsto s atTop (𝓝 y) →
      ∃ K : Set N, IsCompact K ∧ insert y (range s) ⊆ g '' K) : False := by
  let L (i : ℕ) : Set (ℕ → ℕ) := {ξ | ∀ z z', g z = ξ → dist z z' < 1 / ((i : ℝ) + 1) →
    g z' ∈ V 0 ξ}
  have hL : ⋃ i, closure (L i) = univ := by
    refine eq_univ_of_forall fun ξ ↦ ?_
    obtain ⟨ε, hε, h⟩ := hpi ξ _ (S.isOpen 0 ξ) (S.self 0 ξ)
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt hε
    refine mem_iUnion.mpr ⟨i, subset_closure fun z z' hz hd ↦ ?_⟩
    by_contra hnot
    exact (h z hz z' hnot).not_gt (hd.trans hi)
  obtain ⟨i, x, hx⟩ := nonempty_interior_of_iUnion_of_closed (fun i ↦ isClosed_closure) hL
  obtain ⟨n₀, hn₀⟩ : ∃ n, PiNat.cylinder x n ⊆ closure (L i) := by
    have := (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ ℕ)).mem_nhds_iff.mp
      (mem_interior_iff_mem_nhds.mp hx)
    obtain ⟨_, ⟨y, n, rfl⟩, hxy, h⟩ := this
    exact ⟨n, PiNat.mem_cylinder_iff_eq.mp hxy ▸ h⟩
  -- points that branch off the limit at `n₀ + n`
  let y (n j : ℕ) : ℕ → ℕ := fun m ↦ if m < n₀ then x m else if m < n₀ + n then 0 else j + 1
  let ξ : ℕ → ℕ := fun m ↦ if m < n₀ then x m else 0
  have hex (n j : ℕ) : ∃ p ∈ L i, p ∈ PiNat.cylinder (y n j) (n₀ + n + 1) := by
    have h1 : y n j ∈ closure (L i) := hn₀ fun m hm ↦ ite_eq_left hm
    obtain ⟨p, hp, hpL⟩ := mem_closure_iff.mp h1 _ (PiNat.isOpen_cylinder _ (y n j) (n₀ + n + 1))
      (PiNat.self_mem_cylinder _ _)
    exact ⟨p, hpL, hp⟩
  choose p hpL hp using hex
  have hplt (n j m : ℕ) (hm : m < n₀ + n) : p n j m = ξ m := by
    rw [hp n j m (by omega)]
    simp only [y, ξ, hm, ite_true]
  have hpn (n j : ℕ) : p n j (n₀ + n) = j + 1 := by
    rw [hp n j (n₀ + n) (by omega)]
    simp [y]
  have hrel (n j : ℕ) : Rel (n₀ + n) (p n j) ξ := by
    have h0 : ξ (n₀ + n) = 0 := by simp [ξ]
    exact ⟨hplt n j, by rw [hpn, h0]; exact Nat.succ_ne_zero j, .inr h0⟩
  let s (t : ℕ) : B := p (t.unpair.1 + t.unpair.2) t.unpair.2
  have hs : Tendsto s atTop (𝓝 ξ) := by
    refine (S.hasBasis ξ).tendsto_right_iff.mpr fun m _ ↦ ?_
    have hfin : {t : ℕ | t.unpair.1 + t.unpair.2 < m}.Finite := by
      refine (((finite_Iio m).prod (finite_Iio m)).image fun q ↦ Nat.pair q.1 q.2).subset ?_
      intro t (ht : t.unpair.1 + t.unpair.2 < m)
      exact ⟨t.unpair, ⟨by simp; omega, by simp; omega⟩, Nat.pair_unpair t⟩
    filter_upwards [Nat.cofinite_eq_atTop ▸ hfin.compl_mem_cofinite] with t ht
    have ht : m ≤ t.unpair.1 + t.unpair.2 := not_lt.mp ht
    exact .inr ⟨n₀ + (t.unpair.1 + t.unpair.2), by omega, hrel _ _⟩
  obtain ⟨K, hK, hKs⟩ := hcov s ξ hs
  have hpK (n j : ℕ) (hj : j ≤ n) : ∃ z ∈ K, g z = p n j := by
    obtain ⟨z, hz, h⟩ := hKs (.inr ⟨Nat.pair (n - j) j, rfl⟩)
    refine ⟨z, hz, h.trans ?_⟩
    simp only [s, Nat.unpair_pair]
    rw [Nat.sub_add_cancel hj]
  obtain ⟨T, -, hT, hKT⟩ := hK.finite_cover_balls
    (show (0 : ℝ) < 1 / ((i : ℝ) + 1) / 2 by positivity)
  let r := hT.toFinset.card
  have : Nonempty N := ⟨(hg ξ).choose⟩
  choose! z hzK hz using hpK r
  have hball (j : ℕ) (hj : j ≤ r) : ∃ c ∈ T, dist (z j) c < 1 / ((i : ℝ) + 1) / 2 := by
    obtain ⟨c, hc, h⟩ := mem_iUnion₂.mp (hKT (hzK j hj))
    exact ⟨c, hc, h⟩
  choose! c hcT hc using hball
  obtain ⟨j, hj, k, hk, hjk, hcjk⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to
    (s := Finset.range (r + 1)) (t := hT.toFinset) (f := c) (by simp [r]) fun j hj ↦ by
      simpa using hcT j (Nat.lt_succ_iff.mp (Finset.mem_range.mp hj))
  have hj : j ≤ r := Nat.lt_succ_iff.mp (Finset.mem_range.mp hj)
  have hk : k ≤ r := Nat.lt_succ_iff.mp (Finset.mem_range.mp hk)
  have hd : dist (z j) (z k) < 1 / ((i : ℝ) + 1) := by
    have h1 := hc j hj
    have h2 := hc k hk
    rw [← hcjk, dist_comm] at h2
    linarith [dist_triangle (z j) (c j) (z k)]
  have hmem : p r k ∈ V 0 (p r j) := hz k hk ▸ hpL r j (z j) (z k) (hz j hj) hd
  have hne : p r k (n₀ + r) ≠ p r j (n₀ + r) := by
    rw [hpn, hpn]
    omega
  rcases hmem with h | ⟨n, -, h⟩
  · exact hne (congrFun h _)
  · obtain rfl : n = n₀ + r := by
      rcases lt_trichotomy n (n₀ + r) with h' | h' | h'
      · exact (h.2.1 ((hplt r k n h').trans (hplt r j n h').symm)).elim
      · exact h'
      · exact (hne (h.1 _ h')).elim
    have := h.2.2
    rw [hpn, hpn] at this
    omega

public section

/-- TBE-OP-3832: a Hausdorff quotient `π`-image of a metric space need not be a sequence-covering
`π`-image of a metric space. -/
theorem op3832 : ¬ Opit2Ch57To70.LinQuotientPiImageIsSequenceCoveringPiImage := by
  intro h
  obtain ⟨N, _, g, hg, hpi⟩ := h B t2Space
    ⟨M, inferInstance, f, isQuotientMap_f, continuous_f, surjective_f, pi_f⟩
  exact no_covering g hg.2.1 hpi.2.2 fun s y hs ↦ (hg.2.2 s y hs).imp fun K hK ↦ ⟨hK.1, hK.2.ge⟩

/-- TBE-OP-4377: a quotient `π`-image of a locally separable metric space need not be a
pseudo-sequence-covering quotient `π`-image of a locally separable metric space. -/
theorem op4377 : ¬ SpmAndArxivSurveys.LinZhangQuotientPiImageLocSepIsPseudoSeqCovering := by
  intro h
  obtain ⟨N, _, g, -, hg, -, hpi⟩ := h B
    ⟨M, inferInstance, f, locallySeparable, isQuotientMap_f, continuous_f, surjective_f, pi_f⟩
  refine no_covering g hg.2.1 hpi.2.2 fun s y hs ↦ (hg.2.2 s y hs).imp fun K hK ↦ ⟨hK.1, ?_⟩
  rw [hK.2, union_singleton]

end

end TopologyByExample.OpenProblems.Resolved.RelatedSequences
