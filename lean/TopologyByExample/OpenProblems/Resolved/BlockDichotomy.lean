/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UnionUltrafilter

/-!
# Constant truth values along generic sequences of blocks

For a sequence of finite index sets that meets the requirements at every stage, membership of an
infinite union of blocks in one of the first open families is decided by a finite initial part, and
the truth value for the family that belongs to a stage which is not used in the union does not
depend on the stage, with finitely many exceptions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.BlockSequences

/-- Sets of indices that meet the requirements at every stage. -/
structure IsGenericSeq (𝓊 : Ultrafilter (Finset ℕ)) (w : ℕ → Finset ℕ) (V : ℕ → Set (Set ℕ))
    (N : ℕ → ℕ) (e : ℕ → Finset ℕ) : Prop where
  block : IsBlock w
  prefixOpen : ∀ k, PrefixOpen (V k)
  generic : ∀ j, Generic 𝓊 w V (N j) (e j)
  lt : ∀ j, ∀ i ∈ e j, i < N (j + 1)

/-- There are index sets that meet the requirements at every stage. -/
theorem exists_isGenericSeq {w : ℕ → Finset ℕ} (hw : IsBlock w) {V : ℕ → Set (Set ℕ)}
    (hV : ∀ k, PrefixOpen (V k)) : ∃ 𝓊 N e, IsGenericSeq 𝓊 w V N e := by
  obtain ⟨𝓊, h𝓊, hid⟩ := exists_union_ultrafilter
  choose E hE using fun N ↦ (eventually_generic h𝓊 hid hw hV N).exists
  let N : ℕ → ℕ := Nat.rec 0 fun _ n ↦ (E n).sup id + 1
  exact ⟨𝓊, N, fun j ↦ E (N j), hw, hV, fun j ↦ hE _, fun j i hi ↦
    Nat.lt_succ_of_le ((E (N j)).le_sup (f := id) hi)⟩

/-- The union of the blocks at the used stages before `n`, together with a given finite set. -/
noncomputable def acc (w : ℕ → Finset ℕ) (e : ℕ → Finset ℕ) (h : Finset ℕ) (s : Set ℕ) (n : ℕ) :
    Finset ℕ := by
  classical
  exact h ∪ ((Finset.range n).filter (· ∈ s)).biUnion fun i ↦ (e i).biUnion w

theorem mem_acc {w e : ℕ → Finset ℕ} {h : Finset ℕ} {s : Set ℕ} {n m : ℕ} :
    m ∈ acc w e h s n ↔ m ∈ h ∨ ∃ i ∈ s, i < n ∧ m ∈ (e i).biUnion w := by
  simp only [acc, Finset.mem_union, Finset.mem_biUnion, Finset.mem_filter, Finset.mem_range]
  exact or_congr_right (exists_congr fun i ↦ by tauto)

theorem acc_succ_of_mem {w e : ℕ → Finset ℕ} {h : Finset ℕ} {s : Set ℕ} {n : ℕ} (hn : n ∈ s) :
    acc w e h s (n + 1) = acc w e h s n ∪ (e n).biUnion w := by
  ext m
  simp only [mem_acc, Finset.mem_union, or_assoc]
  refine or_congr_right ⟨?_, ?_⟩
  · rintro ⟨i, hi, hin, hm⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hin with hin | rfl
    · exact .inl ⟨i, hi, hin, hm⟩
    · exact .inr hm
  · rintro (⟨i, hi, hin, hm⟩ | hm)
    · exact ⟨i, hi, hin.trans n.lt_succ_self, hm⟩
    · exact ⟨n, hn, n.lt_succ_self, hm⟩

theorem acc_succ_of_notMem {w e : ℕ → Finset ℕ} {h : Finset ℕ} {s : Set ℕ} {n : ℕ} (hn : n ∉ s) :
    acc w e h s (n + 1) = acc w e h s n := by
  ext m
  simp only [mem_acc]
  refine or_congr_right (exists_congr fun i ↦ and_congr_right fun hi ↦ and_congr_left fun _ ↦ ?_)
  exact ⟨fun h ↦ (Nat.lt_succ_iff_lt_or_eq.mp h).resolve_right fun h ↦ hn (h ▸ hi),
    fun h ↦ h.trans n.lt_succ_self⟩

theorem acc_of_le {w e : ℕ → Finset ℕ} {h : Finset ℕ} {s : Set ℕ} {n : ℕ} (hs : ∀ i ∈ s, n ≤ i) :
    acc w e h s n = h := by
  ext m
  simp only [mem_acc, or_iff_left_iff_imp]
  exact fun ⟨i, hi, hin, _⟩ ↦ ((hs i hi).not_gt hin).elim

namespace IsGenericSeq

variable {𝓊 : Ultrafilter (Finset ℕ)} {w : ℕ → Finset ℕ} {V : ℕ → Set (Set ℕ)} {N : ℕ → ℕ}
  {e : ℕ → Finset ℕ} (H : IsGenericSeq 𝓊 w V N e)

include H

theorem strictMono : StrictMono N := strictMono_nat_of_lt_succ fun j ↦
  ((H.generic j).le _ (first_mem (H.generic j).nonempty)).trans_lt
    (H.lt j _ (first_mem (H.generic j).nonempty))

theorem lo_le {j m : ℕ} (hm : m ∈ (e j).biUnion w) : lo w (N j) ≤ m := by
  obtain ⟨i, hi, hm⟩ := Finset.mem_biUnion.mp hm
  exact H.block.lo_le ((H.generic j).le i hi) hm

theorem lt_lo {j m : ℕ} (hm : m ∈ (e j).biUnion w) : m < lo w (N (j + 1)) := by
  obtain ⟨i, hi, hm⟩ := Finset.mem_biUnion.mp hm
  exact H.block.lt_lo (H.lt j i hi) hm

theorem lo_mono {i j : ℕ} (h : i ≤ j) : lo w (N i) ≤ lo w (N j) :=
  H.block.lo_strictMono.monotone (H.strictMono.monotone h)

theorem le_lo (j : ℕ) : j ≤ lo w (N j) :=
  H.strictMono.le_apply.trans H.block.lo_strictMono.le_apply

/-- The unions of the blocks at the stages again form a block sequence. -/
theorem isBlock : IsBlock fun j ↦ (e j).biUnion w where
  nonempty j := by
    obtain ⟨i, hi⟩ := (H.generic j).nonempty
    obtain ⟨m, hm⟩ := H.block.nonempty i
    exact ⟨m, Finset.mem_biUnion.mpr ⟨i, hi, hm⟩⟩
  lt h a ha b hb := (H.lt_lo ha).trans_le ((H.lo_mono h).trans (H.lo_le hb))

theorem acc_subset {h : Finset ℕ} {s : Set ℕ} {j : ℕ} (hh : h ⊆ Finset.range (lo w (N j))) {n : ℕ}
    (hn : j ≤ n) : acc w e h s n ⊆ Finset.range (lo w (N n)) := by
  intro m hm
  rw [Finset.mem_range]
  rcases mem_acc.mp hm with hm | ⟨i, _, hin, hm⟩
  · exact (Finset.mem_range.mp (hh hm)).trans_le (H.lo_mono hn)
  · exact (H.lt_lo hm).trans_le (H.lo_mono hin)

/-- An infinite union belongs to one of the first families if the finite initial part reaches the
family generically. -/
theorem mem_of_win {j k : ℕ} (hk : k < N j) {h : Finset ℕ} (hh : h ⊆ Finset.range (lo w (N j)))
    {s : Set ℕ} (hs : s.Infinite) (hsj : ∀ i ∈ s, j ≤ i) {a : Set ℕ}
    (ha : ∀ n, n ∈ a ↔ n ∈ h ∨ ∃ i ∈ s, n ∈ (e i).biUnion w) (hW : Win 𝓊 w (V k) h) :
    a ∈ V k := by
  induction hr : rk 𝓊 w (V k) h using WellFoundedLT.induction generalizing h j s with
  | ind r ih =>
    subst hr
    have h0 : sInf s ∈ s := Nat.sInf_mem hs.nonempty
    have hkN : k ∈ Finset.range (N (sInf s)) :=
      Finset.mem_range.mpr (hk.trans_le (H.strictMono.monotone (hsj _ h0)))
    have hh0 : h ∈ (Finset.range (lo w (N (sInf s)))).powerset :=
      Finset.mem_powerset.mpr (hh.trans (Finset.range_subset_range.mpr (H.lo_mono (hsj _ h0))))
    by_cases hV : (h : Set ℕ) ∈ V k
    · refine (H.generic (sInf s)).stay h hh0 k hkN hV a fun n hn ↦ (ha n).trans ?_
      refine or_iff_left_iff_imp.mpr fun ⟨i, hi, hm⟩ ↦ (hn.not_ge ?_).elim
      obtain ⟨i', hi', hm⟩ := Finset.mem_biUnion.mp hm
      refine H.block.lo_le ?_ hm
      rcases (Nat.sInf_le hi).eq_or_lt with h1 | h1
      · exact Nat.sInf_le (h1 ▸ hi')
      · exact (H.lt _ _ (first_mem (H.generic _).nonempty)).le.trans
          ((H.strictMono.monotone h1).trans ((H.generic i).le i' hi'))
    · obtain ⟨h1, h2⟩ := (H.generic (sInf s)).win h hh0 k hkN hW hV
      refine ih _ h2 (j := sInf s + 1) (s := s \ {sInf s})
        ((Finset.mem_range.mp hkN).trans (H.strictMono (Nat.lt_succ_self _))) ?_
        (hs.sdiff (finite_singleton _)) (fun i hi ↦ ?_) (fun n ↦ (ha n).trans ?_) h1 rfl
      · refine Finset.union_subset ((Finset.mem_powerset.mp hh0).trans
          (Finset.range_subset_range.mpr (H.lo_mono (Nat.le_succ _)))) fun m hm ↦ ?_
        exact Finset.mem_range.mpr (H.lt_lo hm)
      · exact lt_of_le_of_ne (Nat.sInf_le hi.1) fun h ↦ hi.2 h.symm
      · rw [Finset.mem_union, or_assoc]
        refine or_congr_right ⟨?_, ?_⟩
        · rintro ⟨i, hi, hm⟩
          by_cases h1 : i = sInf s
          · exact .inl (h1 ▸ hm)
          · exact .inr ⟨i, ⟨hi, h1⟩, hm⟩
        · rintro (hm | ⟨i, hi, hm⟩)
          · exact ⟨_, h0, hm⟩
          · exact ⟨i, hi.1, hm⟩

/-- An infinite union belongs to one of the first families only if the finite initial part reaches
the family generically. -/
theorem win_of_mem {j k : ℕ} (hk : k < N j) {h : Finset ℕ} (hh : h ⊆ Finset.range (lo w (N j)))
    {s : Set ℕ} (hsj : ∀ i ∈ s, j ≤ i) {a : Set ℕ}
    (ha : ∀ n, n ∈ a ↔ n ∈ h ∨ ∃ i ∈ s, n ∈ (e i).biUnion w) (haV : a ∈ V k) :
    Win 𝓊 w (V k) h := by
  by_contra hW
  have key (n : ℕ) (hn : j ≤ n) : ¬Win 𝓊 w (V k) (acc w e h s n) := by
    induction n, hn using Nat.le_induction with
    | base => rwa [acc_of_le hsj]
    | succ n hn ih =>
      by_cases hns : n ∈ s
      · rw [acc_succ_of_mem hns]
        exact (H.generic n).lose _ (Finset.mem_powerset.mpr (H.acc_subset hh hn)) k
          (Finset.mem_range.mpr (hk.trans_le (H.strictMono.monotone hn))) ih
      · rwa [acc_succ_of_notMem hns]
  obtain ⟨l, hl⟩ := H.prefixOpen k a haV
  refine key (max j l) (le_max_left _ _) (BlockSequences.win_of_mem (hl _ fun n hn ↦ ?_))
  rw [Finset.mem_coe, mem_acc, ha]
  refine or_congr_right (exists_congr fun i ↦ and_congr_right fun hi ↦ and_iff_right_of_imp ?_)
  intro hm
  refine (lt_of_not_ge fun h1 ↦ hn.not_ge ?_).trans_le (le_max_right _ _)
  exact h1.trans ((H.le_lo i).trans (H.lo_le hm))

/-- For a set that agrees with a union of blocks up to finitely many elements, the truth value for
the family of an unused stage is the same for almost all stages. -/
theorem eventually_or {s : Set ℕ} (hs : s.Infinite) {t : Set ℕ}
    (ht : ∀ᶠ m in atTop, m ∈ t ↔ ∃ i ∈ s, m ∈ (e i).biUnion w) :
    (∀ᶠ n in atTop, n ∉ s → t ∈ V (first (e n))) ∨
      ∀ᶠ n in atTop, n ∉ s → t ∉ V (first (e n)) := by
  classical
  obtain ⟨J, hJ⟩ := eventually_atTop.mp ht
  replace hJ (m : ℕ) (hm : lo w (N J) ≤ m) := hJ m ((H.le_lo J).trans hm)
  let h : Finset ℕ := (Finset.range (lo w (N J))).filter (· ∈ t)
  let s' : Set ℕ := {i | i ∈ s ∧ J ≤ i}
  have hh : h ⊆ Finset.range (lo w (N J)) := Finset.filter_subset _ _
  have key (n : ℕ) (hn : J ≤ n) : (Lim' 𝓊 w V (acc w e h s' n) ↔ Lim' 𝓊 w V h) ∧
      ((∃ i ∈ s', i < n) → (Lim 𝓊 w V (acc w e h s' n) ↔ Lim' 𝓊 w V h)) := by
    induction n, hn using Nat.le_induction with
    | base =>
      rw [acc_of_le fun i (hi : i ∈ s') ↦ hi.2]
      exact ⟨Iff.rfl, fun ⟨i, hi, hiJ⟩ ↦ (hi.2.not_gt hiJ).elim⟩
    | succ n hn ih =>
      by_cases hns : n ∈ s'
      · rw [acc_succ_of_mem hns]
        have h1 := (H.generic n).lim _ (Finset.mem_powerset.mpr (H.acc_subset (s := s') hh hn))
        exact ⟨h1.2.2.trans ih.1, fun _ ↦ h1.2.1.trans ih.1⟩
      · rw [acc_succ_of_notMem hns]
        refine ⟨ih.1, fun ⟨i, hi, hin⟩ ↦ ih.2 ⟨i, hi, ?_⟩⟩
        exact (Nat.lt_succ_iff_lt_or_eq.mp hin).resolve_right fun h ↦ hns (h ▸ hi)
  obtain ⟨i₀, hi₀, hJi₀⟩ := hs.exists_gt J
  have hiff (n : ℕ) (hn : i₀ < n) (hns : n ∉ s) : t ∈ V (first (e n)) ↔ Lim' 𝓊 w V h := by
    have hJn : J ≤ n := hJi₀.le.trans hn.le
    have hsub := H.acc_subset (s := s') hh hJn
    refine Iff.trans ?_ (((H.generic n).lim _ (Finset.mem_powerset.mpr hsub)).1.trans
      ((key n hJn).2 ⟨i₀, ⟨hi₀, hJi₀.le⟩, hn⟩))
    have hk : first (e n) < N (n + 1) := H.lt n _ (first_mem (H.generic n).nonempty)
    have hsub' := hsub.trans (Finset.range_subset_range.mpr (H.lo_mono n.le_succ))
    have ha (m : ℕ) : m ∈ t ↔ m ∈ acc w e h s' n ∨
        ∃ i ∈ {i | i ∈ s ∧ n < i}, m ∈ (e i).biUnion w := by
      rw [mem_acc]
      constructor
      · intro hm
        rcases lt_or_ge m (lo w (N J)) with h1 | h1
        · exact .inl (.inl (Finset.mem_filter.mpr ⟨Finset.mem_range.mpr h1, hm⟩))
        · obtain ⟨i, hi, hm⟩ := (hJ m h1).mp hm
          have h2 : J ≤ i := by
            by_contra hc
            exact h1.not_gt ((H.lt_lo hm).trans_le (H.lo_mono (not_le.mp hc)))
          rcases lt_trichotomy i n with h3 | h3 | h3
          · exact .inl (.inr ⟨i, ⟨hi, h2⟩, h3, hm⟩)
          · exact (hns (h3 ▸ hi)).elim
          · exact .inr ⟨i, ⟨hi, h3⟩, hm⟩
      · rintro ((hm | ⟨i, hi, -, hm⟩) | ⟨i, hi, hm⟩)
        · exact (Finset.mem_filter.mp hm).2
        · exact (hJ m ((H.lo_mono hi.2).trans (H.lo_le hm))).mpr ⟨i, hi.1, hm⟩
        · exact (hJ m ((H.lo_mono (hJn.trans hi.2.le)).trans (H.lo_le hm))).mpr ⟨i, hi.1, hm⟩
    have hinf : {i | i ∈ s ∧ n < i}.Infinite :=
      infinite_of_forall_exists_gt fun m ↦ by
        obtain ⟨i, hi, hin⟩ := hs.exists_gt (max m n)
        exact ⟨i, ⟨hi, (le_max_right _ _).trans_lt hin⟩, (le_max_left _ _).trans_lt hin⟩
    exact ⟨H.win_of_mem hk hsub' (fun i (hi : i ∈ s ∧ n < i) ↦ hi.2) ha,
      H.mem_of_win hk hsub' hinf (fun i (hi : i ∈ s ∧ n < i) ↦ hi.2) ha⟩
  by_cases hL : Lim' 𝓊 w V h
  · exact .inl ((eventually_gt_atTop i₀).mono fun n hn hns ↦ (hiff n hn hns).mpr hL)
  · exact .inr ((eventually_gt_atTop i₀).mono fun n hn hns ↦ mt (hiff n hn hns).mp hL)

end IsGenericSeq

end TopologyByExample.OpenProblems.Resolved.BlockSequences
