/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Interval.Finset.Nat
public import Mathlib.Data.Nat.Count
public import TopologyByExample.Forcing.Mathias.Decide

/-!
# Fusion orders for Mathias forcing

For `n < ω`, a condition `s, B` is an `n`-extension of `s, A` if `B ⊆ A` and every element of `A`
missing from `B` has at least `n` elements of `A` below it. Decreasing sequences for these orders
have lower bounds, and a finite set of `2 ^ n` stems describes all extensions of a condition up
to pure extensions. This gives Axiom A, hence properness.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Mathias

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {s t v A B C D X Y p q r k m n : ZFSet.{u}}

/-- The set `A` has at least `n` elements below `k`. -/
def HasBelow (n A k : ZFSet.{u}) : Prop :=
  ∃ t ∈ finSeqs ZFSet.omega, n ⊆ dom t ∧ Increasing t ∧ ∀ v ∈ ran t, v ∈ A ∧ v ∈ k

/-- The number of elements of `A` below `l`. -/
noncomputable def cnt (A : ZFSet.{u}) (l : ℕ) : ℕ :=
  letI := Classical.decPred fun i : ℕ ↦ zfNat.{u} i ∈ A
  Nat.count (fun i ↦ zfNat.{u} i ∈ A) l

/-- The number of members increases by one at a member. -/
theorem cnt_succ_of_mem {l : ℕ} (h : zfNat l ∈ A) : cnt A (l + 1) = cnt A l + 1 := by
  simp only [cnt, Nat.count_succ, ite_eq_left h]

/-- The number of members does not change at a number outside the set. -/
theorem cnt_succ_of_notMem {l : ℕ} (h : zfNat l ∉ A) : cnt A (l + 1) = cnt A l := by
  simp only [cnt, Nat.count_succ, ite_eq_right h, add_zero]

/-- A larger set has at least as many members below a given number. -/
theorem cnt_mono_set (h : A ⊆ B) (l : ℕ) : cnt A l ≤ cnt B l := by
  induction l with
  | zero => simp [cnt]
  | succ l ih =>
    by_cases hA : zfNat l ∈ A
    · rw [cnt_succ_of_mem hA, cnt_succ_of_mem (h hA)]
      omega
    · rw [cnt_succ_of_notMem hA]
      by_cases hB : zfNat l ∈ B
      · rw [cnt_succ_of_mem hB]
        omega
      · rwa [cnt_succ_of_notMem hB]

/-- Adding a point below `l` to a set increases the count. -/
theorem cnt_lt {a l : ℕ} (h : A ⊆ B) (haB : zfNat a ∈ B) (haA : zfNat a ∉ A) (hal : a < l) :
    cnt A l + 1 ≤ cnt B l := by
  induction l, Nat.succ_le_of_lt hal using Nat.le_induction with
  | base =>
    rw [Nat.succ_eq_add_one, cnt_succ_of_notMem haA, cnt_succ_of_mem haB]
    exact Nat.succ_le_succ (cnt_mono_set h a)
  | succ l hl ih =>
    have ih := ih (Nat.lt_of_succ_le hl)
    by_cases hA : zfNat l ∈ A
    · rw [cnt_succ_of_mem hA, cnt_succ_of_mem (h hA)]
      omega
    · rw [cnt_succ_of_notMem hA]
      by_cases hB : zfNat l ∈ B
      · rw [cnt_succ_of_mem hB]
        omega
      · rwa [cnt_succ_of_notMem hB]

/-- If all members of `A` below `l` are below `j`, there are at most `j` of them. -/
theorem cnt_le {j l : ℕ} (h : ∀ i < l, zfNat i ∈ A → i < j) : cnt A l ≤ j := by
  classical
  have h1 : cnt A l = (Finset.filter (fun i ↦ zfNat.{u} i ∈ A) (Finset.range l)).card := by
    rw [cnt, Nat.count_eq_card_filter_range]
  rw [h1]
  refine (Finset.card_le_card (t := Finset.range j) fun i hi ↦ ?_).trans_eq (Finset.card_range j)
  obtain ⟨h2, h3⟩ := Finset.mem_filter.mp hi
  exact Finset.mem_range.mpr (h i (Finset.mem_range.mp h2) h3)

/-- The property `HasBelow` in terms of the number of smaller members. -/
theorem hasBelow_iff {n l : ℕ} : HasBelow (zfNat n) A (zfNat l) ↔ n ≤ cnt A l := by
  classical
  constructor
  · rintro ⟨t, ht, hn, hi, hv⟩
    have hval (i : Fin n) : ∃ j : ℕ, j < l ∧ zfNat.{u} j ∈ A ∧
        ZFSet.pair (zfNat i.val) (zfNat j) ∈ t := by
      have hd : zfNat i.val ∈ dom t := hn (zfNat_mem_iff.mpr i.isLt)
      have hp := pair_apply_mem (finSeqs_isFunction ht) hd
      obtain ⟨j, hj⟩ := mem_omega_iff.mp (finSeqs_apply_mem_omega ht hd)
      rw [hj] at hp
      obtain ⟨h1, h2⟩ := hv _ (mem_ran.mpr ⟨_, hp⟩)
      exact ⟨j, zfNat_mem_iff.mp h2, h1, hp⟩
    choose g hg hgA hgt using hval
    have hinj : Function.Injective g := fun i j hij ↦ by
      by_contra hne
      rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with h | h
      · have := hi _ _ (hgt j) _ _ (hgt i) (zfNat_mem_iff.mpr h)
        rw [hij] at this
        exact ZFSet.mem_irrefl _ this
      · have := hi _ _ (hgt i) _ _ (hgt j) (zfNat_mem_iff.mpr h)
        rw [hij] at this
        exact ZFSet.mem_irrefl _ this
    have h1 : cnt A l = (Finset.filter (fun i ↦ zfNat.{u} i ∈ A) (Finset.range l)).card := by
      rw [cnt, Nat.count_eq_card_filter_range]
    rw [h1]
    have := Finset.card_le_card_of_injOn (s := (Finset.univ : Finset (Fin n)))
      (t := Finset.filter (fun i ↦ zfNat.{u} i ∈ A) (Finset.range l)) g
      (fun i _ ↦ Finset.mem_coe.mpr (Finset.mem_filter.mpr
        ⟨Finset.mem_range.mpr (hg i), hgA i⟩)) hinj.injOn
    simpa using this
  · intro h
    have key : ∀ l : ℕ, ∃ t ∈ finSeqs ZFSet.omega.{u}, dom t = zfNat (cnt A l) ∧ Increasing t ∧
        ∀ v ∈ ran t, v ∈ A ∧ v ∈ zfNat l := by
      intro l
      induction l with
      | zero =>
        have he : dom (∅ : ZFSet.{u}) = ∅ := ZFSet.ext fun x ↦ ⟨fun h ↦ by
          obtain ⟨_, h⟩ := mem_dom.mp h
          exact (ZFSet.notMem_empty _ h).elim, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
        refine ⟨∅, empty_mem_finSeqs_omega, by simp only [cnt, Nat.count_zero]; exact he,
          fun _ _ h ↦ (ZFSet.notMem_empty _ h).elim, fun v hv ↦ ?_⟩
        obtain ⟨_, h⟩ := mem_ran.mp hv
        exact (ZFSet.notMem_empty _ h).elim
      | succ l ih =>
        obtain ⟨t, ht, hd, hi, hv⟩ := ih
        have hsub : ∀ {x : ZFSet.{u}}, x ∈ zfNat l → x ∈ zfNat (l + 1) :=
          fun h ↦ zfNat_subset_iff.mpr l.le_succ h
        by_cases hA : zfNat l ∈ A
        · refine ⟨snoc t (zfNat l), snoc_mem_finSeqs ht (zfNat_mem_omega l), ?_, ?_, ?_⟩
          · rw [dom_snoc ht (zfNat_mem_omega l), cnt_succ_of_mem hA, hd]
            rfl
          · have hn := (increasing_iff ht).mpr hi
            exact (increasing_iff (snoc_mem_finSeqs ht (zfNat_mem_omega l))).mp
              (.step hn (zfNat_mem_omega l) fun v h ↦ (hv v h).2)
          · intro v h
            obtain ⟨a, ha⟩ := mem_ran.mp h
            rcases mem_snoc.mp ha with he | ha
            · obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
              exact ⟨hA, zfNat_mem_iff.mpr l.lt_succ_self⟩
            · obtain ⟨h1, h2⟩ := hv v (mem_ran.mpr ⟨a, ha⟩)
              exact ⟨h1, hsub h2⟩
        · exact ⟨t, ht, cnt_succ_of_notMem hA ▸ hd, hi, fun v h ↦
            ⟨(hv v h).1, hsub (hv v h).2⟩⟩
    obtain ⟨t, ht, hd, hi, hv⟩ := key l
    exact ⟨t, ht, hd ▸ zfNat_subset_iff.mpr h, hi, hv⟩

/-- `B` contains the first `n` elements of `A`, in a form suitable for bounded formulas. -/
def Keeps (n A B : ZFSet.{u}) : Prop := ∀ k ∈ A, k ∉ B → HasBelow n A k

/-- A larger set also has enough members below `k`. -/
theorem HasBelow.mono (h : HasBelow n A k) (hAB : A ⊆ B) : HasBelow n B k :=
  let ⟨t, ht, h1, h2, h3⟩ := h
  ⟨t, ht, h1, h2, fun v hv ↦ ⟨hAB (h3 v hv).1, (h3 v hv).2⟩⟩

/-- Having many members below `k` implies having fewer. -/
theorem HasBelow.mono_left (h : HasBelow n A k) (hmn : m ⊆ n) : HasBelow m A k :=
  let ⟨t, ht, h1, h2⟩ := h
  ⟨t, ht, fun _ h ↦ h1 (hmn h), h2⟩

/-- The relation `Keeps` is transitive. -/
theorem Keeps.trans (h : Keeps n A B) (h' : Keeps n B C) (hBA : B ⊆ A) : Keeps n A C := by
  intro k hk hkC
  by_cases hkB : k ∈ B
  · exact (h' k hkB hkC).mono hBA
  · exact h k hk hkB

/-- The fusion orders. -/
def LeAt (N : Set ZFSet.{u}) (n q p : ZFSet.{u}) : Prop :=
  ∃ s A B, Cond N s A ∧ Cond N s B ∧ p = code s A ∧ q = code s B ∧ B ⊆ A ∧ Keeps n A B

omit [TransitiveModel N] in
/-- The fusion order between two conditions with the same stem. -/
theorem leAt_code_iff (h : Cond N s A) (h' : Cond N s B) :
    LeAt N n (code s B) (code s A) ↔ B ⊆ A ∧ Keeps n A B := by
  constructor
  · rintro ⟨t, X, Y, hX, hY, he, he', h1⟩
    obtain ⟨rfl, rfl⟩ := h.code_inj hX he
    obtain ⟨-, rfl⟩ := h'.code_inj hY he'
    exact h1
  · exact fun h1 ↦ ⟨s, A, B, h, h', rfl, rfl, h1⟩

/-- The fusion orders refine the order of the forcing. -/
theorem LeAt.le (h : LeAt N n q p) : (mathiasPoset N).Le q p := by
  obtain ⟨s, A, B, h, h', rfl, rfl, hs, -⟩ := h
  exact h.le_shrink h' hs

/-- The fusion orders are reflexive. -/
theorem LeAt.refl (hp : p ∈ (mathiasPoset N).P) : LeAt N n p p := by
  obtain ⟨s, A, h, rfl⟩ := mem_mathiasP.mp hp
  exact ⟨s, A, A, h, h, rfl, rfl, fun _ h ↦ h, fun k h h' ↦ (h' h).elim⟩

omit [TransitiveModel N] in
/-- The fusion orders are transitive. -/
theorem LeAt.trans (h : LeAt N n r q) (h' : LeAt N n q p) : LeAt N n r p := by
  obtain ⟨s, A, B, hA, hB, rfl, rfl, h1, h2⟩ := h'
  obtain ⟨s', B', C, hB', hC, he, rfl, h3, h4⟩ := h
  obtain ⟨rfl, rfl⟩ := hB.code_inj hB' he
  exact ⟨s, A, C, hA, hC, rfl, rfl, fun _ h ↦ h1 (h3 h), h2.trans h4 h1⟩

omit [TransitiveModel N] in
/-- The fusion orders become stronger with the index. -/
theorem LeAt.mono (h : LeAt N n q p) (hmn : m ⊆ n) : LeAt N m q p := by
  obtain ⟨s, A, B, hA, hB, rfl, rfl, h1, h2⟩ := h
  exact ⟨s, A, B, hA, hB, rfl, rfl, h1, fun k hk hkB ↦ (h2 k hk hkB).mono_left hmn⟩

/-- Bounded form of the fusion orders. -/
def LeAtOn (q p w F n : ZFSet.{u}) : Prop :=
  ∃ s ∈ F, CodeOn q s w ∧ CodeOn p s w ∧ (∀ k ∈ w, snoc s k ∈ q → snoc s k ∈ p) ∧
    ∀ k ∈ w, snoc s k ∈ p → snoc s k ∉ q →
      ∃ t ∈ F, (∀ i ∈ n, i ∈ dom t) ∧ Increasing t ∧ ∀ v ∈ ran t, snoc s v ∈ p ∧ v ∈ k

/-- The relation `LeAtOn` is given by a bounded formula. -/
theorem delta0_leAtOn (q p w F n : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    LeAtOn (ρ q) (ρ p) (ρ w) (ρ F) (ρ n)) :=
  PureDelta0.bex F ((delta0_codeOn (q + 1) 0 (w + 1)).and ((delta0_codeOn (p + 1) 0 (w + 1)).and
    ((PureDelta0.ball (w + 1) ((PureDelta0.snoc_mem (q + 2) 1 0).imp
      (PureDelta0.snoc_mem (p + 2) 1 0))).and
    (PureDelta0.ball (w + 1) ((PureDelta0.snoc_mem (p + 2) 1 0).imp
      ((PureDelta0.snoc_mem (q + 2) 1 0).not.imp (PureDelta0.bex (F + 2)
        ((PureDelta0.ball (n + 3) (PureDelta0.mem_dom 0 1)).and ((delta0_increasing 0).and
          (PureDelta0.ball_ran 0 ((PureDelta0.snoc_mem (p + 4) 3 0).and
            (PureDelta0.mem 0 2))))))))))))

/-- The bounded formula `LeAtOn` defines the fusion order. -/
theorem leAtOn_iff (hq : q ∈ N) (hp : p ∈ N) :
    LeAtOn q p ZFSet.omega (finSeqs ZFSet.omega) n ↔ LeAt N n q p := by
  constructor
  · rintro ⟨s, hs, h1, h2, h3, h4⟩
    obtain ⟨B, hB, rfl⟩ := (codeOn_iff hq hs).mp h1
    obtain ⟨A, hA, rfl⟩ := (codeOn_iff hp hs).mp h2
    have h1 {k} (hk : k ∈ ZFSet.omega) := snoc_mem_code hs hA.inf.1 hk
    have h2 {k} (hk : k ∈ ZFSet.omega) := snoc_mem_code hs hB.inf.1 hk
    refine ⟨s, A, B, hA, hB, rfl, rfl, fun k hk ↦ ?_, fun k hk hkB ↦ ?_⟩
    · have hw := hB.inf.1 hk
      exact (h1 hw).mp (h3 k hw ((h2 hw).mpr hk))
    · have hw := hA.inf.1 hk
      obtain ⟨t, ht, hn, hi, hv⟩ := h4 k hw ((h1 hw).mpr hk) (mt (h2 hw).mp hkB)
      refine ⟨t, ht, hn, hi, fun v hvt ↦ ⟨(h1 ?_).mp (hv v hvt).1, (hv v hvt).2⟩⟩
      exact isOrdinal_omega.isTransitive _ hw (hv v hvt).2
  · rintro ⟨s, A, B, hA, hB, rfl, rfl, h3, h4⟩
    have hs := hA.seq
    have h1 {k} (hk : k ∈ ZFSet.omega) := snoc_mem_code hs hA.inf.1 hk
    have h2 {k} (hk : k ∈ ZFSet.omega) := snoc_mem_code hs hB.inf.1 hk
    refine ⟨s, hs, (codeOn_iff hq hs).mpr ⟨B, hB, rfl⟩, (codeOn_iff hp hs).mpr ⟨A, hA, rfl⟩,
      fun k hk h ↦ (h1 hk).mpr (h3 ((h2 hk).mp h)), fun k hk h h' ↦ ?_⟩
    obtain ⟨t, ht, hn, hi, hv⟩ := h4 k ((h1 hk).mp h) (mt (h2 hk).mpr h')
    exact ⟨t, ht, hn, hi, fun v hvt ↦ ⟨(h1 (hA.inf.1 (hv v hvt).1)).mpr (hv v hvt).1,
      (hv v hvt).2⟩⟩

/-- An infinite set has a least member above a given number. -/
theorem exists_least_beyond (hi : IsInfiniteSubOmega X) (hm : m ∈ ZFSet.omega) :
    ∃ k ∈ X, m ∈ k ∧ ∀ l ∈ X, m ∈ l → k = l ∨ k ∈ l := by
  obtain ⟨k, hk, hmk⟩ := hi.2 m hm
  obtain ⟨l, hl, hle⟩ := exists_least (X := ZFSet.sep (fun k ↦ m ∈ k) X)
    (fun _ h ↦ hi.1 (ZFSet.sep_subset h)) (ZFSet.mem_sep.mpr ⟨hk, hmk⟩)
  exact ⟨l, (ZFSet.mem_sep.mp hl).1, (ZFSet.mem_sep.mp hl).2, fun j hj hmj ↦
    hle j (ZFSet.mem_sep.mpr ⟨hj, hmj⟩)⟩

/-- Decreasing sequences for the fusion orders have lower bounds. -/
theorem fusion_bound {f : ZFSet.{u}} (hf : f ∈ N)
    (hff : ZFSet.IsFunc ZFSet.omega (mathiasPoset N).P f)
    (hd : ∀ n ∈ ZFSet.omega, LeAt N n (apply f (insert n n)) (apply f n)) :
    ∃ q ∈ (mathiasPoset N).P, ∀ n ∈ ZFSet.omega, LeAt N n q (apply f n) := by
  have hex (n : ℕ) : ∃ s A, Cond N s A ∧ apply f (zfNat n) = code s A :=
    mem_mathiasP.mp (apply_mem_codomain hff (zfNat_mem_omega n))
  choose s A hA he using hex
  have hstep (n : ℕ) : s (n + 1) = s n ∧ A (n + 1) ⊆ A n ∧ Keeps (zfNat n) (A n) (A (n + 1)) := by
    obtain ⟨t, X, Y, hX, hY, h1, h2, h3⟩ := hd _ (zfNat_mem_omega n)
    obtain ⟨h4, rfl⟩ := (hA n).code_inj hX ((he n).symm.trans h1)
    obtain ⟨h5, rfl⟩ := (hA (n + 1)).code_inj hY ((he (n + 1)).symm.trans h2)
    exact ⟨h5.trans h4.symm, h3⟩
  have hs (n : ℕ) : s n = s 0 := by
    induction n with
    | zero => rfl
    | succ n ih => exact (hstep n).1.trans ih
  have hanti {i j : ℕ} (hij : i ≤ j) : A j ⊆ A i := by
    induction j, hij using Nat.le_induction with
    | base => exact fun _ h ↦ h
    | succ j _ ih => exact fun _ h ↦ ih ((hstep j).2.1 h)
  have hc (n : ℕ) : Cond N (s 0) (A n) := hs n ▸ hA n
  let B := ZFSet.sep (fun k ↦ ∀ n ∈ ZFSet.omega, ∀ p ∈ (mathiasPoset N).P, ZFSet.pair n p ∈ f →
    snoc (s 0) k ∈ p) (A 0)
  have hBmem {k} : k ∈ B ↔ ∀ n, k ∈ A n := by
    constructor
    · intro hk n
      obtain ⟨h1, h2⟩ := ZFSet.mem_sep.mp hk
      have := h2 _ (zfNat_mem_omega n) _ (apply_mem_codomain hff (zfNat_mem_omega n))
        (pair_apply_mem (isFunction_of_isFunc hff)
          ((dom_eq_of_isFunc hff).symm ▸ zfNat_mem_omega n))
      rw [he n, hs n] at this
      exact (snoc_mem_code (hA 0).seq (hA n).inf.1 ((hA 0).inf.1 h1)).mp this
    · intro h
      refine ZFSet.mem_sep.mpr ⟨h 0, fun n hn p _ hp ↦ ?_⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      rw [← apply_eq_of_mem (isFunction_of_isFunc hff) hp, he n, hs n]
      exact (snoc_mem_code (hA 0).seq (hA n).inf.1 ((hA 0).inf.1 (h 0))).mpr (h n)
  have hF : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hBN : B ∈ N := sep_mem_of_definable
    ((((((PureDelta0.ball 0 (PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.snoc_mem 0 5 6)))).toDefinablePred.spec omega_mem).spec
        (mathiasPoset N).P_mem).spec hf).spec (trans hF (hA 0).seq)).of_iff
          fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) (hA 0).mem
  have hkeep (n : ℕ) {k} (hk : k ∈ A n) (hno : ¬ HasBelow (zfNat n) (A n) k) : k ∈ B := by
    have h1 (j : ℕ) : k ∈ A (n + j) := by
      induction j with
      | zero => exact hk
      | succ j ih =>
        by_contra h
        exact hno (((hstep (n + j)).2.2 k ih h).mono (hanti (Nat.le_add_right n j)) |>.mono_left
          (zfNat_subset_iff.mpr (Nat.le_add_right n j)))
    refine hBmem.mpr fun m ↦ ?_
    rcases le_total n m with h | h
    · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le h
      exact h1 j
    · exact hanti h hk
  have hBs (n : ℕ) : B ⊆ A n := fun k hk ↦ hBmem.mp hk n
  have hBi : IsInfiniteSubOmega B := by
    refine ⟨fun k hk ↦ (hA 0).inf.1 (hBs 0 hk), fun m hm ↦ ?_⟩
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨k, hkA, hmk, hkl⟩ := exists_least_beyond (hA (m + 2)).inf (zfNat_mem_omega m)
    refine ⟨k, hkeep (m + 2) hkA fun hh ↦ ?_, hmk⟩
    obtain ⟨l, rfl⟩ := mem_omega_iff.mp ((hA (m + 2)).inf.1 hkA)
    have h1 := hasBelow_iff.mp hh
    have h2 : cnt (A (m + 2)) l ≤ m + 1 := cnt_le fun i hi hiA ↦ by
      by_contra hmi
      rcases hkl _ hiA (zfNat_mem_iff.mpr (by omega)) with h | h
      · exact ZFSet.mem_irrefl _ (h ▸ zfNat_mem_iff.mpr hi)
      · exact absurd (zfNat_mem_iff.mp h) (by omega)
    omega
  have hB : Cond N (s 0) B := (hA 0).shrink hBN hBi (hBs 0)
  refine ⟨_, code_mem_P hB, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  rw [he n, hs n]
  exact (leAt_code_iff (hc n) hB).mpr ⟨hBs n, fun k hk hkB ↦ by_contra fun h ↦
    hkB (hkeep n hk h)⟩

end TopologyByExample.Forcing.Mathias
