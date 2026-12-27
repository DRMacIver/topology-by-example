/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.StemForcing.Admissible
public import TopologyByExample.Forcing.StemForcing.Names
public import TopologyByExample.Forcing.StemForcing.State

/-!
# Densities of states

A table of rows of tests for a forcing gives, for each index consisting of thresholds and
prescribed values, a name of an open set: the points which belong to one of the clopen sets of the
rows from the thresholds on, or do not have the prescribed values. We prove the properties of the
limits of the relative measures of these sets which are needed in the recursion:

* if the density stays below a number smaller than one along a random point, then this holds for
  some continuation of the prescribed values by an admissible list;
* the property is preserved if a new row with a large threshold is added;
* the limits at the successors of a node converge to the limits at the node.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomKept

open PartitionTight RandomGuess MeasuredQSet Encodable

variable {d : ℕ → Str → ℝ} {κ : ℕ} {w : Str}

/-- The condition `p` decides that the test in the row `e` with the number `m` is `t`. -/
def Dec (D p : ZFSet.{u}) (e m : ℕ) (t : Test) : Prop :=
  ZFSet.pair p (zfNat (encode (e, m, t))) ∈ D

/-- The densities for the indices with at most `κ` rows. -/
def cutd (κ : ℕ) (d : ℕ → Str → ℝ) (m : ℕ) (w : Str) : ℝ :=
  open Classical in if ∃ j : Index, encode j = m ∧ j.1.length ≤ κ then d m w else 0

/-- The densities for the remaining indices. -/
theorem cutd_encode {j : Index} (hj : j.1.length ≤ κ) : cutd κ d (encode j) w = d (encode j) w :=
  ite_eq_left ⟨j, rfl, hj⟩

/-- The only entry different from zero of a row of zeros with one more entry. -/
theorem replicate_get {k n n' e : ℕ}
    (h : (List.replicate k 0 ++ [n + 1])[e]? = some (n' + 1)) : n' = n := by
  rcases Nat.lt_or_ge e k with he | he
  · rw [List.getElem?_append_left (by simpa), List.getElem?_replicate_of_lt he] at h
    simp at h
  · rw [List.getElem?_append_right (by simpa)] at h
    obtain ⟨_, h3⟩ := List.getElem?_eq_some_iff.mp h
    simp only [List.getElem_singleton] at h3
    omega

end TopologyByExample.Forcing.RandomKept

namespace TopologyByExample.Forcing.RandomKept.Stem

open TransitiveModel PartitionTight RandomGuess MeasuredQSet Encodable Filter
open scoped ENNReal

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ℙ : ForcingPoset M}
  {St : ZFSet.{u} → ZFSet.{u} → Prop} {D S X p q t : ZFSet.{u}}
  {d : ℕ → Str → ℝ} {κ κ' : ℕ} {ν : List ℕ} {σ : Vseq} {r : ℕ → ℕ} {w : Str}
  {𝒱 : Set (Set ℕ)} {a : ℕ → Bool}

/-- A table of rows of names of tests for a forcing. The tests in the row `e` are small for the
exponent `r e`. -/
structure Rows (ℙ : ForcingPoset M) (r : ℕ → ℕ) (D : ZFSet.{u}) : Prop where
  down : ∀ p q e m t, ℙ.Le q p → Dec D p e m t → Dec D q e m t
  unique : ∀ p, Unique (Dec D p)
  small : ∀ p, SmallRows r (Dec D p)
  dense : ∀ p ∈ ℙ.P, ∀ e m, ∃ q, ℙ.Le q p ∧ ∃ t, Dec D q e m t

/-- The name of the open sets for all indices with at most `κ` rows. -/
def nm (ℙ : ForcingPoset M) (D : ZFSet.{u}) (κ : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun p c ↦ ∃ (j : Index) (w : Str), c = zfNat (encode (encode j, w)) ∧
    j.1.length ≤ κ ∧ Hit (Dec D p) j w) (ℙ.P) ZFSet.omega

/-- The strings which are forced into the open sets. -/
theorem mem_dc {j : Index} : w ∈ Dc (nm ℙ D κ) (encode j) p ↔
    p ∈ ℙ.P ∧ j.1.length ≤ κ ∧ Hit (Dec D p) j w := by
  refine pair_mem_pairSep.trans ⟨?_, fun ⟨h1, h2, h3⟩ ↦ ⟨h1, zfNat_mem_omega _, j, w, rfl, h2, h3⟩⟩
  rintro ⟨h1, -, j', w', h, h2, h3⟩
  obtain ⟨h4, rfl⟩ := Prod.mk.inj (encode_injective (zfNat_injective h))
  obtain rfl := encode_injective h4
  exact ⟨h1, h2, h3⟩

/-- There are no other indices. -/
theorem exists_of_mem_dc {m : ℕ} (h : w ∈ Dc (nm ℙ D κ) m p) : ∃ j : Index, encode j = m := by
  obtain ⟨-, -, j', w', h, -⟩ := pair_mem_pairSep.mp h
  exact ⟨j', (congrArg Prod.fst (encode_injective (zfNat_injective h))).symm⟩

/-- The names pass to stronger conditions. -/
theorem down_nm (hD : Rows ℙ r D) (κ : ℕ) : Down ℙ (nm ℙ D κ) := by
  intro m p q hq w hw
  obtain ⟨j, rfl⟩ := exists_of_mem_dc hw
  obtain ⟨-, h2, h3⟩ := mem_dc.mp hw
  exact mem_dc.mpr ⟨hq.mem_left, h2, h3.mono (hD.unique q) fun e m t ↦ hD.down p q e m t hq⟩

/-- Longer strings are forced into the open sets as well. -/
theorem closed_nm (hD : Rows ℙ r D) (m : ℕ) (p : ZFSet.{u}) (s w : Str)
    (h : s ∈ Dc (nm ℙ D κ) m p) (hw : s <+: w) : w ∈ Dc (nm ℙ D κ) m p := by
  obtain ⟨j, rfl⟩ := exists_of_mem_dc h
  obtain ⟨h1, h2, h3⟩ := mem_dc.mp h
  exact mem_dc.mpr ⟨h1, h2, h3.extend (hD.unique p) hw⟩

/-- Fewer rows. -/
theorem Reads.cut (h : Reads ℙ St (nm ℙ D κ') X t d) (hκ : κ ≤ κ') :
    Reads ℙ St (nm ℙ D κ) X t (cutd κ d) := by
  intro m w n
  obtain ⟨b, hb⟩ := h m w n
  refine ⟨b, fun k hk Y hY hYs ↦ ?_⟩
  have h1 := hb k hk Y hY hYs
  by_cases hm : ∃ j : Index, encode j = m ∧ j.1.length ≤ κ
  · rw [cutd, ite_eq_left hm]
    obtain ⟨j, rfl, hj⟩ := hm
    have key (p : ZFSet.{u}) : Dc (nm ℙ D κ) (encode j) p = Dc (nm ℙ D κ') (encode j) p := by
      ext w
      rw [mem_dc, mem_dc]
      have := hj.trans hκ
      tauto
    refine ⟨fun p hp ↦ ?_, fun p hp L hL ↦ h1.upper p hp L fun s hs ↦ key p ▸ hL s hs⟩
    obtain ⟨q, hq, L, hL, h2⟩ := h1.lower p hp
    exact ⟨q, hq, L, fun s hs ↦ key q ▸ hL s hs, h2⟩
  · rw [cutd, ite_eq_right hm]
    have key (p : ZFSet.{u}) (s : Str) : s ∉ Dc (nm ℙ D κ) m p := fun hs ↦ by
      obtain ⟨j, rfl⟩ := exists_of_mem_dc hs
      exact hm ⟨j, rfl, (mem_dc.mp hs).2.1⟩
    have h0 : (0 : ℝ) ≤ 2⁻¹ ^ n := by positivity
    refine ⟨fun p hp ↦ ⟨p, .refl hp.mem_left, [], by simp, by rw [dens_nil]; linarith⟩,
      fun p hp L hL ↦ ?_⟩
    obtain rfl : L = [] := List.eq_nil_iff_forall_not_mem.mpr fun s hs ↦ key p s (hL s hs)
    rw [dens_nil]
    linarith

/-- **Convergence along the successors.** -/
theorem tendsto_succ (hD : Reads ℙ St (nm ℙ D κ) S t d) (hκ : κ ≤ κ') {X : ℕ → ZFSet.{u}}
    {g : ℕ → ℕ}
    (ht : Stemmed ℙ St) (hg : ∀ i, i ≤ g i) (hX : ∀ i, ℙ.Le (X i) S)
    (hXs : ∀ i, St (X i) (snoc t (zfNat (g i)))) {d' : ℕ → ℕ → Str → ℝ}
    (hd' : ∀ i, Reads ℙ St (nm ℙ D κ') (X i) (snoc t (zfNat (g i))) (d' i)) {j : Index}
    (hj : j.1.length ≤ κ) (w : Str) :
    Tendsto (fun i ↦ d' i (encode j) w) atTop (nhds (d (encode j) w)) := by
  refine Metric.tendsto_atTop.mpr fun e he ↦ ?_
  obtain ⟨n, hn⟩ := exists_pow_lt_of_lt_one (half_pos he) (show (2⁻¹ : ℝ) < 1 by norm_num)
  obtain ⟨b, hb⟩ := hD.close (encode j) w n
  refine ⟨b + 1, fun i hi ↦ ?_⟩
  have h1 := hb (g i) (by have := hg i; omega) (X i) _ (hX i) (hXs i)
    (⟨ht, hXs i⟩) ((hd' i).cut hκ)
  rw [cutd_encode hj] at h1
  rw [Real.dist_eq]
  linarith

/-! ### Continuations of the prescribed values -/

/-- **Pigeonhole.** -/
theorem extends_below (hD : Rows ℙ r D) (hr : Reads ℙ St (nm ℙ D κ) S t d) (ht : IsNode ℙ St S t)
    (hν : ν.length ≤ κ) {ε i : ℕ} (hε : ∀ dec : ℕ → ℕ → Test → Prop, Unique dec → SmallRows r dec →
      ∀ q ≥ ε, ∀ w, ∃ l, Adm ε q l ∧ ∀ v, v ∈ l ↔ v ∈ Vals dec ν q w) (hi : ε ≤ i)
    (h𝒱 : ArithClosed 𝒱) (ha : RandomOver 𝒱 a)
    (hd : ∀ q : ℚ, Ar 𝒱 fun p : ℕ × Str ↦ d p.1 p.2 ≤ q) :
    Extends i (Adm ε) fun σ ↦ Below (d (encode (ν, σ))) a := by
  classical
  intro σ hσ hb
  have hdA (m : ℕ) (q : ℚ) : Ar 𝒱 fun u : Str ↦ d m u ≤ q :=
    (hd q).comp h𝒱 (f := fun u ↦ (m, u)) (.pair (.const _) .id)
  let F := (finite_adm ε σ.length).toFinset.image fun l ↦ encode ((ν, σ ++ [l]) : Index)
  have hF {l : List ℕ} (hl : Adm ε σ.length l) : encode ((ν, σ ++ [l]) : Index) ∈ F :=
    Finset.mem_image_of_mem _ (by simpa using hl)
  have hE := down_nm hD κ
  have hs (p : ZFSet.{u}) (hp : ℙ.Le p S) (w : Str)
      (hw : ∀ m ∈ F, w ∈ Dc (nm ℙ D κ) m p) :
      w ∈ Dc (nm ℙ D κ) (encode ((ν, σ) : Index)) p := by
    obtain ⟨l, hl, hv⟩ := hε (Dec D p) (hD.unique p) (hD.small p) σ.length (hi.trans hσ) w
    obtain ⟨-, -, h1⟩ := mem_dc.mp (hw _ (hF hl))
    refine mem_dc.mpr ⟨hp.mem_left, hν, ?_⟩
    rcases h1 with h1 | ⟨q, l', h1, h2, h3⟩
    · exact .inl h1
    · dsimp only at h1
      rcases Nat.lt_trichotomy q σ.length with h4 | rfl | h4
      · rw [List.getElem?_append_left h4] at h1
        exact .inr ⟨q, l', h1, h2, h3⟩
      · rw [List.getElem?_append_right le_rfl] at h1
        simp only [Nat.sub_self, List.getElem?_cons_zero, Option.some.injEq] at h1
        exact (h3 (h1 ▸ hv)).elim
      · rw [List.getElem?_eq_none (by simp; omega)] at h1
        exact (Option.some_ne_none _ h1.symm).elim
  obtain ⟨m, hm, h1⟩ := Below.exists_of_sum h𝒱 ha F (E := d) (fun m _ ↦ hr.isDensity ht hE m)
    (fun m _ ↦ hdA m) (hr.one_sub_le ht hE F (fun m _ ↦ closed_nm hD m) fun p hp ↦
      ⟨p, .refl hp.mem_left, 0, fun w _ ↦ hs p hp w⟩) hb
  obtain ⟨l, hl, rfl⟩ := Finset.mem_image.mp hm
  exact ⟨l, by simpa using hl, h1⟩

/-! ### New rows -/

/-- The clopen sets of the rows from the threshold `n` on have small measure. -/
theorem small_nil (hD : Rows ℙ r D) (hr : Reads ℙ St (nm ℙ D κ) S t d) (ht : IsNode ℙ St S t)
    {n : ℕ}
    (hν : ∀ e k : ℕ, ν[e]? = some (k + 1) → n ≤ k) :
    d (encode ((ν, []) : Index)) [] ≤ 2 * ν.length * 2⁻¹ ^ n := by
  refine hr.le_bound ht fun p _ L hL ↦ ?_
  let T : Set Str := ⋃ e : Fin ν.length, ⋃ m : ℕ, {s | ∃ t, Dec D p e (m + n) t ∧ s ∈ t.1}
  have hT : weight T ≤ ENNReal.ofReal (2 * ν.length * 2⁻¹ ^ n) := by
    have h1 (e m : ℕ) : weight {s | ∃ t, Dec D p e (m + n) t ∧ s ∈ t.1} ≤
        2 * 2⁻¹ ^ (m + n + 1) := by
      have h2 : (2 : ℝ≥0∞) * 2⁻¹ ^ (m + n + 1) = 2⁻¹ ^ (m + n) := by
        rw [pow_succ', ← mul_assoc, ENNReal.mul_inv_cancel (by simp) (by simp), one_mul]
      rw [h2]
      by_cases h : ∃ t, Dec D p e (m + n) t
      · obtain ⟨t, ht⟩ := h
        refine (weight_mono ?_).trans (hD.small p _ _ _ ht).weight
        rintro s ⟨t', ht', hs⟩
        exact hD.unique p _ _ _ _ ht' ht ▸ hs
      · have : {s | ∃ t, Dec D p e (m + n) t ∧ s ∈ t.1} = ∅ :=
          Set.eq_empty_iff_forall_notMem.mpr fun s ⟨t, ht, _⟩ ↦ h ⟨t, ht⟩
        rw [this]
        simp [weight]
    refine (weight_iUnion_le _).trans ((tsum_le_tsum fun e : Fin ν.length ↦
      (weight_iUnion_le _).trans
      ((tsum_le_tsum fun m ↦ h1 e m).trans_eq (by rw [ENNReal.tsum_mul_left, tsum_shift]))).trans
        (le_of_eq ?_))
    rw [tsum_fintype, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul,
      ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_mul (by norm_num),
      ENNReal.ofReal_pow (by norm_num), ENNReal.ofReal_inv_of_pos (by norm_num)]
    simp
    ring
  have h2 (s : Str) (hs : s ∈ L) : ∃ s' ∈ T, s' <+: s := by
    obtain ⟨-, -, ⟨e, k, m, t, s', h1, h2, h3, h4, h5⟩ | ⟨q, l, h1, -⟩⟩ := mem_dc.mp (hL s hs)
    · refine ⟨s', Set.mem_iUnion.mpr ⟨⟨e, (List.getElem?_eq_some_iff.mp h1).1⟩,
        Set.mem_iUnion.mpr ⟨m - n, t, ?_, h4⟩⟩, h5⟩
      rwa [Nat.sub_add_cancel ((hν e k h1).trans h2)]
    · simp at h1
  choose! f hf hfs using h2
  refine (dens_le_of_hit (L₁ := L.map f) fun w _ ⟨s, hs, hsw⟩ ↦ ⟨f s, List.mem_map_of_mem hs,
    (hfs s hs).trans hsw⟩).trans (dens_le_weight (by positivity) hT ?_)
  intro s hs
  obtain ⟨s', hs', rfl⟩ := List.mem_map.mp hs
  exact hf s' hs'

/-- **A new row with a large threshold.** -/
theorem below_new_row (hD : Rows ℙ r D) (hr : Reads ℙ St (nm ℙ D κ) S t d) (ht : IsNode ℙ St S t)
    (hν : ν.length < κ) (h𝒱 : ArithClosed 𝒱) (ha : RandomOver 𝒱 a)
    (hd : ∀ q : ℚ, Ar 𝒱 fun p : ℕ × Str ↦ d p.1 p.2 ≤ q) (hb : Below (d (encode (ν, σ))) a) :
    ∃ N, ∀ n ≥ N, Below (d (encode (ν ++ [n + 1], σ))) a := by
  obtain ⟨c, hc, l₀, h1⟩ := hb
  obtain ⟨q, hq0, hq⟩ := exists_rat_btwn (sub_pos.mpr hc)
  have hE := down_nm hD κ
  let j (n : ℕ) : Index := (List.replicate ν.length 0 ++ [n + 1], [])
  have hj : Primrec fun n ↦ encode (j n) :=
    Primrec.encode.comp (.pair (Primrec.list_append.comp (.const _) (Primrec.list_cons.comp
      .succ (.const _))) (.const _))
  obtain ⟨N, hN⟩ := eventually_small h𝒱 ha (D := fun n ↦ d (encode (j n)))
    (fun n ↦ hr.isDensity ht hE _) (fun q ↦ (hd q).comp h𝒱
      (f := fun p : ℕ × Str ↦ (encode (j p.1), p.2)) (.pair (hj.comp .fst) .snd))
    (C := 2 * (ν.length + 1 : ℕ)) (fun n ↦ (small_nil hD hr ht (n := n) fun e k h ↦
      (replicate_get h).ge).trans_eq (by simp)) (q := q) (by exact_mod_cast hq0)
  refine ⟨max N σ.length, fun n hn ↦ Below.add h1 (by linarith) (hN n (by omega)) fun u ↦
    hr.le_add ht (fun p w hw ↦ ?_) u⟩
  obtain ⟨h2, h3, h4⟩ := mem_dc.mp hw
  rcases h4.new_row (by omega) with h5 | h5
  · exact .inl (mem_dc.mpr ⟨h2, hν.le, h5⟩)
  · exact .inr (mem_dc.mpr ⟨h2, by simp [j]; omega, h5⟩)

end TopologyByExample.Forcing.RandomKept.Stem
