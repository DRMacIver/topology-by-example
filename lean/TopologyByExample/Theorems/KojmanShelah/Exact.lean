/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.KojmanShelah.Base

/-!
# Exact upper bounds by rounding

Round each member of a special chain upwards into a small set of allowed values at
each coordinate. Some rounded member bounds the whole chain. Otherwise on a sufficiently
long pointwise increasing subsequence, each step uses up a new allowed value. Applying
this argument to successively larger sets of countably many upper bounds produces a
least upper bound modulo finite sets.

A least upper bound of the special chain is exact. Its coordinate cofinalities exceed
each finite aleph infinitely often. Both facts follow by using appropriate small sets
of allowed values in the rounding argument.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Cardinal Filter Order Set

namespace TopologyByExample.KojmanShelah.FastChain

variable (F : FastChain) {ι : Type}

/-- Strict upper bound of the chain modulo finite sets. -/
@[expose] public def Bounds (g : ℕ → Ordinal.{0}) : Prop :=
  ∀ α, ∀ᶠ n in atTop, F.val α n < g n

/-- Least upper bound of the chain modulo finite sets. -/
@[expose] public def Least (g : ℕ → Ordinal.{0}) : Prop :=
  F.Bounds g ∧ ∀ h, F.Bounds h → ∀ᶠ n in atTop, g n ≤ h n

/-- Round up to the next allowed value, always allowing the endpoint. -/
public noncomputable def rounded (S : ι → ℕ → Ordinal.{0}) (α : Rank) (n : ℕ) : Ordinal.{0} :=
  sInf {x | F.val α n ≤ x ∧ (x = endpoint n ∨ ∃ i, x = S i n)}

/-- Both the original value and the set of admissible roundings constrain the result. -/
public theorem rounded_spec (S : ι → ℕ → Ordinal.{0}) (α : Rank) (n : ℕ) :
    F.val α n ≤ F.rounded S α n ∧
      (F.rounded S α n = endpoint n ∨ ∃ i, F.rounded S α n = S i n) :=
  csInf_mem (s := {x | F.val α n ≤ x ∧ (x = endpoint n ∨ ∃ i, x = S i n)})
    ⟨endpoint n, (F.mem α n).le, Or.inl rfl⟩

/-- Any admissible value above the original value bounds its rounding. -/
public theorem rounded_le {S : ι → ℕ → Ordinal.{0}} {α : Rank} {n : ℕ} {x : Ordinal.{0}}
    (h : F.val α n ≤ x) (hx : x = endpoint n ∨ ∃ i, x = S i n) :
    F.rounded S α n ≤ x :=
  csInf_le' ⟨h, hx⟩

/-- Some rounded member bounds the whole chain. The cardinal bound on the allowed
values can be any fixed finite aleph. -/
public theorem exists_rounded_bound (S : ι → ℕ → Ordinal.{0})
    (m : ℕ) (hs : #ι ≤ ℵ_ (m : Ordinal)) :
    ∃ α, F.Bounds (F.rounded S α) := by
  classical
  by_contra! H
  have fail (α : Rank) : ∃ β, ∃ᶠ n in atTop, F.rounded S α n ≤ F.val β n := by
    have h := H α
    unfold Bounds at h
    push Not at h
    simpa only [frequently_iff, not_le] using h
  choose b hb using fail
  obtain ⟨a, ha, hfast⟩ := F.long m b
  let := SuccOrder.ofLinearWellFoundedLT (Level m)
  have change (i : Level m) :
      ∃ n, m < n ∧ F.rounded S (a i) n < F.val (a (succ i)) n := by
    have hlt := F.step (hfast i (succ i) (lt_succ i)).1
    obtain ⟨n, hn, hn', hn''⟩ :=
      ((hb (a i)).and_eventually ((eventually_gt_atTop m).and hlt)).exists
    exact ⟨n, hn', hn.trans_lt hn''⟩
  choose n hn hchange using change
  have slot (i : Level m) : ∃ x, F.rounded S (a i) (n i) = S x (n i) := by
    rcases (F.rounded_spec S (a i) (n i)).2 with h | h
    · have hlt := (hchange i).trans (F.mem (a (succ i)) (n i))
      exact (hlt.ne h).elim
    · exact h
  choose v hv using slot
  have distinct {i j : Level m} (hij : i < j) : (n i, v i) ≠ (n j, v j) := by
    intro he
    obtain ⟨hn', hv'⟩ := Prod.mk.inj he
    have hle : F.val (a (succ i)) (n i) ≤ F.val (a j) (n i) := by
      rcases (succ_le_of_lt hij).eq_or_lt with h | h
      · rw [h]
      · exact ((hfast _ _ h).2 _ (hn i)).le
    have hlt := ((hchange i).trans_le hle).trans_le (F.rounded_spec S (a j) (n i)).1
    rw [hv, hn', hv', hv] at hlt
    exact lt_irrefl _ hlt
  have hi : Function.Injective (fun i ↦ (n i, v i)) := by
    intro i j hij
    rcases lt_trichotomy i j with h | h | h
    · exact (distinct h hij).elim
    · exact h
    · exact (distinct h hij.symm).elim
  have hle : #(Level m) ≤ #(ℕ × ι) := mk_le_of_injective hi
  simp only [mk_level, mk_prod, lift_id, mk_nat] at hle
  exact (aleph.strictMono (lt_add_one (m : Ordinal))).not_ge
    (hle.trans (mul_le_of_le (aleph0_le_aleph _) (aleph0_le_aleph _) hs))

/-- The chain has a least upper bound. Only the rounded sets associated with countably
many previous bounds are needed in the recursion. -/
public theorem exists_least : ∃ g, F.Least g := by
  classical
  by_contra! H
  let Choice := Rank × {u : ℕ → Ordinal.{0} // F.Bounds u}
  have stage (i : Level 0) (p : ∀ j, j < i → Choice) :
      ∃ x : Choice, ¬ ∀ᶠ n in atTop,
        F.rounded (fun j : Iio i ↦ (p j.val j.property).2.val) x.1 n ≤ x.2.val n := by
    let S (j : Iio i) := (p j.val j.property).2.val
    have hsmall : #(Iio i) ≤ ℵ_ ((0 : ℕ) : Ordinal) := by
      simpa only [Nat.cast_zero, zero_add, lt_aleph_one_iff, aleph_zero] using mk_initial_lt i
    obtain ⟨α, hα⟩ := F.exists_rounded_bound S 0 hsmall
    have hbad := H (F.rounded S α)
    unfold Least at hbad
    obtain ⟨u, hu, h⟩ := not_forall.mp (not_and.mp hbad hα) |>.imp fun _ h ↦ not_imp.mp h
    exact ⟨⟨α, u, hu⟩, h⟩
  let f : Level 0 → Choice := wellFounded_lt.fix fun i p ↦ (stage i p).choose
  let u (i : Level 0) := (f i).2.val
  have hf (i : Level 0) :
      ¬ ∀ᶠ n in atTop, F.rounded (fun j : Iio i ↦ u j.val) (f i).1 n ≤ u i n := by
    have he : f i = (stage i (fun j _ ↦ f j)).choose := by
      dsimp only [f]
      rw [WellFounded.fix_eq]
    dsimp only [u]
    rw [he]
    exact (stage i (fun j _ ↦ f j)).choose_spec
  have hcard : #(Level 0) < cof Rank := by
    rw [cof_eq_cardinalMk, mk_level]
    simpa only [Nat.cast_zero] using (aleph_lt_mu 0).trans mu_lt_rank
  obtain ⟨α, hα⟩ := exists_above hcard (fun i ↦ (f i).1)
  have attained (n : ℕ) : ∃ i : Level 0,
      F.rounded u α n = endpoint n ∨ F.rounded u α n = u i n := by
    rcases (F.rounded_spec u α n).2 with h | ⟨i, hi⟩
    · exact ⟨Classical.arbitrary _, Or.inl h⟩
    · exact ⟨i, Or.inr hi⟩
  choose k hk using attained
  obtain ⟨i, hi⟩ := exists_above (show #ℕ < cof (Level 0) by
    rw [cof_level, zero_add, mk_nat]; exact aleph0_lt_aleph_one) k
  apply hf i
  filter_upwards [F.step (hα i), (f i).2.property α] with n hn hn'
  have h₁ := hn.le.trans (F.rounded_spec u α n).1
  apply le_trans (b := F.rounded u α n)
  · exact F.rounded_le h₁ ((hk n).imp_right fun h ↦ ⟨⟨k n, hi n⟩, h⟩)
  · exact F.rounded_le hn'.le (Or.inr ⟨i, rfl⟩)

end TopologyByExample.KojmanShelah.FastChain

/-! ## Exactness and large cofinalities -/

open Cardinal Filter Order Set
open scoped Ordinal

namespace TopologyByExample.KojmanShelah.FastChain

variable {F : FastChain} {g : ℕ → Ordinal.{0}}

/-- Every function strictly below a least bound is eventually strictly dominated by
some member of the chain. -/
public theorem Least.exact_bound (hg : F.Least g) (v : ℕ → Ordinal.{0})
    (hv : ∀ᶠ n in atTop, v n < g n) : ∃ α, ∀ᶠ n in atTop, v n < F.val α n := by
  let S (_ : Unit) := v
  obtain ⟨α, hα⟩ := F.exists_rounded_bound S 0
    (mk_lt_aleph0.le.trans (aleph0_le_aleph _))
  refine ⟨α, ?_⟩
  filter_upwards [hv, hg.2 _ hα] with n hn hle
  by_contra! h
  exact (hn.trans_le hle).not_ge (F.rounded_le h (Or.inr ⟨(), rfl⟩))

private theorem cofinal_values (o : Ordinal.{0}) (m : ℕ) :
    ∃ s : (Ordinal.omega.{0} m).ToType → Ordinal.{0}, o.cof ≤ ℵ_ (m : Ordinal) →
      ∀ x < o, ∃ i, x ≤ s i ∧ s i < o := by
  classical
  obtain ⟨f, hf⟩ := Ordinal.exists_isFundamentalSeq (o := o) rfl
  let s (i : (Ordinal.omega.{0} m).ToType) :=
    if h : i.toOrd.val < o.cof.ord then (f ⟨i.toOrd.val, h⟩).val else 0
  refine ⟨s, fun hc x hx ↦ ?_⟩
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hf.isCofinal_range ⟨x, hx⟩
  have hlt : i.val < Ordinal.omega m := by
    rw [← ord_aleph]
    exact i.property.trans_le (ord_le_ord.2 hc)
  let j : (Ordinal.omega.{0} m).ToType := Ordinal.ToType.mk ⟨i.val, hlt⟩
  have he : s j = (f i).val := by
    simp only [s, j, Ordinal.ToType.toOrd, OrderIso.symm_apply_apply]
    rw [dite_eq_left (show i.val < o.cof.ord from i.property)]
  exact ⟨j, he.symm ▸ (show x ≤ (f i).val ∧ (f i).val < o from ⟨hi, (f i).property⟩)⟩

/-- No finite aleph bounds the coordinate cofinalities on a tail. -/
public theorem Least.frequently_cof (hg : F.Least g) (m : ℕ) :
    ∃ᶠ n in atTop, ℵ_ (m : Ordinal) < (g n).cof := by
  by_contra h
  rw [not_frequently] at h
  simp only [not_lt] at h
  choose s hs using fun n ↦ cofinal_values (g n) m
  let S (i : (Ordinal.omega.{0} m).ToType) (n : ℕ) := s n i
  obtain ⟨α, hα⟩ := F.exists_rounded_bound S m (by rw [mk_toType, Ordinal.card_omega])
  obtain ⟨n, hn, hlt, hle⟩ := (h.and ((hg.1 α).and (hg.2 _ hα))).exists
  obtain ⟨i, hi, hi'⟩ := hs n hn _ hlt
  exact hi'.not_ge (hle.trans (F.rounded_le hi (Or.inr ⟨i, rfl⟩)))

/-- We can keep the least upper bound within the closed coordinate intervals. -/
public theorem exists_bounded_least (F : FastChain) : ∃ g, F.Least g ∧ ∀ n, g n ≤ endpoint n := by
  obtain ⟨g, hg⟩ := F.exists_least
  refine ⟨fun n ↦ min (g n) (endpoint n), ⟨fun α ↦ ?_, fun h hh ↦ ?_⟩, fun n ↦ min_le_right _ _⟩
  · filter_upwards [hg.1 α] with n hn
    exact lt_min hn (F.mem α n)
  · filter_upwards [hg.2 h hh] with n hn
    exact (min_le_left _ _).trans hn

private theorem large_cof_indices (hg : F.Least g) (hb : ∀ n, g n ≤ endpoint n) (m : ℕ) :
    ∃ p : ℕ × ℕ, m < p.1 ∧ m < p.2 ∧ (g p.1).cof = ℵ_ (p.2 + 1 : Ordinal) := by
  obtain ⟨n, hn, hmn⟩ :=
    ((hg.frequently_cof (m + 1)).and_eventually (eventually_gt_atTop m)).exists
  obtain ⟨o, ho⟩ := mem_range_aleph_iff.2 ((aleph0_le_aleph _).trans hn.le)
  have hlt : ℵ_ o < mu := by
    rw [ho]
    refine (Ordinal.cof_le_card _).trans_lt ((Ordinal.card_le_card (hb n)).trans_lt ?_)
    rw [endpoint, Ordinal.card_omega]
    exact aleph_lt_mu n
  obtain ⟨k, rfl⟩ := Ordinal.lt_omega0.1 (aleph_lt_aleph.1 hlt)
  rw [← ho, aleph_lt_aleph] at hn
  have hk : m + 1 < k := by exact_mod_cast hn
  cases k with
  | zero => exact (Nat.not_lt_zero _ hk).elim
  | succ k =>
    exact ⟨(n, k), hmn, Nat.lt_of_succ_lt_succ hk,
      by simpa only [Nat.cast_succ] using ho.symm⟩

/-- Extract increasing sequences `n`, `k` with coordinate cofinalities exactly
`ℵ_(k i + 1)`. We avoid `k i = 0` so that `ω₁` lies strictly below the selected endpoints. -/
public theorem Least.subsequence (hg : F.Least g) (hb : ∀ n, g n ≤ endpoint n) :
    ∃ n k : ℕ → ℕ, StrictMono n ∧ StrictMono k ∧ (∀ i, 0 < k i) ∧
      ∀ i, (g (n i)).cof = ℵ_ (k i + 1 : Ordinal) := by
  choose p hp using large_cof_indices hg hb
  let r : ℕ → ℕ := Nat.rec 0 fun _ t ↦ max (p t).1 (p t).2
  refine ⟨fun i ↦ (p (r i)).1, fun i ↦ (p (r i)).2,
    strictMono_nat_of_lt_succ (fun i ↦ ?_), strictMono_nat_of_lt_succ (fun i ↦ ?_),
    fun i ↦ (Nat.zero_le _).trans_lt (hp (r i)).2.1, fun i ↦ (hp (r i)).2.2⟩
  · exact (le_max_left _ _).trans_lt (hp (r (i + 1))).1
  · exact (le_max_right _ _).trans_lt (hp (r (i + 1))).2.1

end TopologyByExample.KojmanShelah.FastChain
