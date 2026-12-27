/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Poset

/-!
# Splitting levels of Sacks trees

The minimal splitting node above a node of a Sacks tree, the `2 ^ k` nodes `sacksBranch T k w`
after `k` splittings, for `w : Fin k → Bool`, and the splitting nodes `sacksSplitAt T k w` above
them. The relation `SacksLeAt M n R T` says that `R ≤ T` and that `R` contains every node of `T`
with fewer than `n` splitting nodes strictly below it. It is given by a bounded formula, and it is
equivalent to `R` containing the nodes `sacksSplitAt T m w` for `m < n`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `u` is the minimal splitting extension of `t` in `T`. -/
def IsSacksMinSplit (T t u : ZFSet.{u}) : Prop :=
  u ∈ T ∧ t ⊆ u ∧ SacksSplit T u ∧
    ∀ v ∈ T, t ⊆ v → SacksSplit T v → dom u ⊆ dom v

section MinSplit

omit [TransitiveModel M]

/-- Every node `t ∈ T` of a Sacks tree has a unique minimal splitting extension `u`, which is
comparable with every extension of `t` in `T`. -/
theorem IsSacksTree.exists_minSplit {T t : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T) :
    ∃ u, IsSacksMinSplit T t u := by
  let D : Set ZFSet.{u} := { d | ∃ u ∈ T, t ⊆ u ∧ SacksSplit T u ∧ dom u = d }
  obtain ⟨u₀, hu₀, htu₀, hsp₀⟩ := hT.exists_split ht
  have hNe : D.Nonempty := ⟨dom u₀, u₀, hu₀, htu₀, hsp₀, rfl⟩
  let d := ZFSet.mem_wf.min D hNe
  obtain ⟨u, hu, htu, hsp, hdu⟩ := ZFSet.mem_wf.min_mem D hNe
  refine ⟨u, hu, htu, hsp, fun v hv htv hspv => ?_⟩
  have hduW := finSeqs_dom_mem_omega (hT.subset_finSeqs hu)
  have hdvW := finSeqs_dom_mem_omega (hT.subset_finSeqs hv)
  rcases (isOrdinal_omega.mem hduW).mem_trichotomous (isOrdinal_omega.mem hdvW) with h | h | h
  · exact (isOrdinal_omega.mem hdvW).isTransitive _ h
  · exact h ▸ fun _ hx => hx
  · exact (ZFSet.mem_wf.not_lt_min D ⟨v, hv, htv, hspv, rfl⟩ (hdu ▸ h)).elim

/-- Every `v ∈ T` extending `t` is comparable with the minimal splitting extension `u` of `t`. -/
theorem IsSacksMinSplit.comparable {T t u v : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T)
    (hu : IsSacksMinSplit T t u) (hv : v ∈ T) (htv : t ⊆ v) : u ⊆ v ∨ v ⊆ u := by
  by_contra hNot
  push Not at hNot
  obtain ⟨w, hwB, hwu, hwv, hBr⟩ :=
    exists_branch_of_incomparable (hT.2.1 hu.1) (hT.2.1 hv) hNot.1 hNot.2
  have hwF := rndBinSeqs_subset_finSeqs hwB
  have hwT : w ∈ T := hT.prefix_mem hu.1 hwF hwu
  have hSplitW : SacksSplit T w := by
    have h0F := rndBinSeqs_subset_finSeqs (snoc_mem_rndBinSeqs hwB empty_mem_zfNat_two)
    have h1F := rndBinSeqs_subset_finSeqs (snoc_mem_rndBinSeqs hwB zfNat_one_mem_two)
    rcases hBr with ⟨h0u, h1v⟩ | ⟨h1u, h0v⟩
    · exact ⟨hT.prefix_mem hu.1 h0F h0u, hT.prefix_mem hv h1F h1v⟩
    · exact ⟨hT.prefix_mem hv h0F h0v, hT.prefix_mem hu.1 h1F h1u⟩
  have htw : t ⊆ w := by
    rcases finSeqs_prefix_linear (hT.subset_finSeqs ht) hwF (hT.subset_finSeqs hu.1)
      hu.2.1 hwu with h | h
    · exact h
    · by_cases hwtEq : w = t
      · exact hwtEq ▸ fun _ hx => hx
      · exfalso
        obtain ⟨_, hsnoc⟩ := exists_snoc_subset_of_ssubset hwF (hT.subset_finSeqs ht) h hwtEq
        have hAtU : ZFSet.pair (dom w) (apply t (dom w)) ∈ u :=
          hu.2.1 (hsnoc (mem_snoc.mpr (Or.inl rfl)))
        have hAtV : ZFSet.pair (dom w) (apply t (dom w)) ∈ v :=
          htv (hsnoc (mem_snoc.mpr (Or.inl rfl)))
        have hEqU := apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs hu.1)) hAtU
        have hEqV := apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs hv)) hAtV
        rcases hBr with ⟨h0u, h1v⟩ | ⟨h1u, h0v⟩
        · have h0 := apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs hu.1))
            (h0u (mem_snoc.mpr (Or.inl rfl)))
          have h1 := apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs hv))
            (h1v (mem_snoc.mpr (Or.inl rfl)))
          exact empty_ne_zfNat_one (h0.symm.trans (hEqU.trans (hEqV.symm.trans h1)))
        · have h1 := apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs hu.1))
            (h1u (mem_snoc.mpr (Or.inl rfl)))
          have h0 := apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs hv))
            (h0v (mem_snoc.mpr (Or.inl rfl)))
          exact empty_ne_zfNat_one (h0.symm.trans (hEqV.trans (hEqU.symm.trans h1)))
  have hdwLt : dom w ∈ dom u := by
    rcases hBr with ⟨h0u, _⟩ | ⟨h1u, _⟩
    · exact (exists_snoc_subset_of_ssubset hwF (hT.subset_finSeqs hu.1) hwu fun hEq => by
        rw [← hEq] at h0u
        exact ZFSet.mem_irrefl (dom w) (mem_dom.mpr ⟨∅, h0u (mem_snoc.mpr (Or.inl rfl))⟩)).1
    · exact (exists_snoc_subset_of_ssubset hwF (hT.subset_finSeqs hu.1) hwu fun hEq => by
        rw [← hEq] at h1u
        exact ZFSet.mem_irrefl (dom w)
          (mem_dom.mpr ⟨zfNat 1, h1u (mem_snoc.mpr (Or.inl rfl))⟩)).1
  exact ZFSet.mem_irrefl (dom w) (hu.2.2.2 w hwT htw hSplitW hdwLt)

theorem IsSacksMinSplit.unique {T t u₁ u₂ : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T)
    (h1 : IsSacksMinSplit T t u₁) (h2 : IsSacksMinSplit T t u₂) : u₁ = u₂ := by
  rcases h1.comparable hT ht h2.1 h2.2.1 with hsub | hsub
  · exact finSeqs_eq_of_subset_dom (hT.subset_finSeqs h1.1) (hT.subset_finSeqs h2.1) hsub
      (h2.2.2.2 u₁ h1.1 h1.2.1 h1.2.2.1)
  · exact (finSeqs_eq_of_subset_dom (hT.subset_finSeqs h2.1) (hT.subset_finSeqs h1.1) hsub
      (h1.2.2.2 u₂ h2.1 h2.2.1 h2.2.2.1)).symm

/-- The minimal splitting extension of `t` in `T`. -/
def sacksMinSplit (T t : ZFSet.{u}) : ZFSet.{u} :=
  open Classical in if h : ∃ u, IsSacksMinSplit T t u then Classical.choose h else ∅

theorem sacksMinSplit_spec {T t : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T) :
    IsSacksMinSplit T t (sacksMinSplit T t) := by
  classical
  have hEx := hT.exists_minSplit ht
  unfold sacksMinSplit
  rw [dite_eq_left_of_eq_true (eq_true hEx)]
  exact Classical.choose_spec hEx

theorem sacksMinSplit_eq_of {T t u : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T)
    (hu : IsSacksMinSplit T t u) : sacksMinSplit T t = u :=
  (sacksMinSplit_spec hT ht).unique hT ht hu

/-- Any Sacks subtree `R ⊆ T` containing `t` also contains `sacksMinSplit T t`. -/
theorem sacksMinSplit_mem_of_le {R T t : ZFSet.{u}} (hR : IsSacksTree M R) (hT : IsSacksTree M T)
    (hRT : R ⊆ T) (htR : t ∈ R) : sacksMinSplit T t ∈ R := by
  have hu := sacksMinSplit_spec hT (hRT htR)
  obtain ⟨v, hvR, htv, hspR⟩ := hR.exists_split htR
  have hspT : SacksSplit T v := hspR.mono hRT
  rcases hu.comparable hT (hRT htR) (hRT hvR) htv with hsub | hsub
  · exact hR.prefix_mem hvR (hT.subset_finSeqs hu.1) hsub
  · have heq := finSeqs_eq_of_subset_dom (hT.subset_finSeqs (hRT hvR)) (hT.subset_finSeqs hu.1) hsub
      (hu.2.2.2 v (hRT hvR) htv hspT)
    exact heq ▸ hvR

/-- Every splitting node of `sacksSubtree T t` extends `t`. -/
theorem SacksSplit.subtree_extends {T t v : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T)
    (hv : v ∈ sacksSubtree T t) (hsp : SacksSplit (sacksSubtree T t) v) : t ⊆ v := by
  obtain ⟨hvT, hvt | htv⟩ := ZFSet.mem_sep.mp hv
  · by_cases hEq : v = t
    · exact hEq ▸ fun _ hx => hx
    · exfalso
      obtain ⟨hdlt, _⟩ := exists_snoc_subset_of_ssubset (hT.subset_finSeqs hvT)
        (hT.subset_finSeqs ht) hvt hEq
      have hb2 : apply t (dom v) ∈ zfNat.{u} 2 := by
        obtain ⟨_, _, htF⟩ := mem_finSeqs.mp (hT.2.1 ht)
        exact apply_mem_codomain htF (dom_eq_of_isFunc htF ▸ hdlt)
      have hContra : ∀ b ∈ zfNat.{u} 2, b ≠ apply t (dom v) →
          snoc v b ∈ sacksSubtree T t → False := fun b hb hne hmem => by
        have hF := finSeqs_isFunction (rndBinSeqs_subset_finSeqs
          (snoc_mem_rndBinSeqs (hT.2.1 hvT) hb))
        rcases (ZFSet.mem_sep.mp hmem).2 with hbt | htb
        · exact hne (apply_eq_of_mem (finSeqs_isFunction (hT.subset_finSeqs ht))
            (hbt (mem_snoc.mpr (Or.inl rfl)))).symm
        · have hAt := htb (pair_apply_mem (finSeqs_isFunction (hT.subset_finSeqs ht)) hdlt)
          exact hne ((apply_eq_of_mem hF (mem_snoc.mpr (Or.inl rfl))).symm.trans
            (apply_eq_of_mem hF hAt))
      rcases mem_zfNat_two_iff.mp hb2 with h0 | h1
      · exact hContra (zfNat 1) zfNat_one_mem_two
          (fun hEq => empty_ne_zfNat_one (h0.symm.trans hEq.symm)) hsp.2
      · exact hContra ∅ empty_mem_zfNat_two
          (fun hEq => empty_ne_zfNat_one (hEq.trans h1)) hsp.1
  · exact htv

end MinSplit

/-- Minimal splitting extension in `sacksSubtree T t` agrees with that in `T` above `t`. -/
theorem sacksMinSplit_subtree {T t : ZFSet.{u}} (hT : IsSacksTree M T) (ht : t ∈ T) :
    sacksMinSplit (sacksSubtree T t) ∅ = sacksMinSplit T t := by
  have hSub := hT.subtree ht
  have hu := sacksMinSplit_spec hT ht
  refine sacksMinSplit_eq_of hSub hSub.2.2.1 ⟨ZFSet.mem_sep.mpr ⟨hu.1, Or.inr hu.2.1⟩,
    ZFSet.empty_subset _, hu.2.2.1.subtree hu.2.1, fun v hv _ hspv =>
      hu.2.2.2 v (ZFSet.mem_sep.mp hv).1 (hspv.subtree_extends hT ht hv)
        (hspv.mono ZFSet.sep_subset)⟩

section SplitLevels

omit [TransitiveModel M]

/-- The node obtained by following `k` binary choices `w : Fin k → Bool` through successive
minimal splitting nodes of `T`. -/
def sacksBranch (T : ZFSet.{u}) : (k : ℕ) → (Fin k → Bool) → ZFSet.{u}
  | 0, _ => ∅
  | k + 1, w =>
      snoc (sacksMinSplit T (sacksBranch T k (fun i => w i.castSucc)))
        (bitToZF (w (Fin.last k)))

/-- The `k`-th level splitting node of `T` along branch `w : Fin k → Bool`. -/
def sacksSplitAt (T : ZFSet.{u}) (k : ℕ) (w : Fin k → Bool) : ZFSet.{u} :=
  sacksMinSplit T (sacksBranch T k w)

theorem sacksBranch_mem {T : ZFSet.{u}} (hT : IsSacksTree M T) :
    ∀ (k : ℕ) (w : Fin k → Bool), sacksBranch T k w ∈ T
  | 0, _ => hT.2.2.1
  | k + 1, w => by
      have hsp := (sacksMinSplit_spec hT (sacksBranch_mem hT k (fun i => w i.castSucc))).2.2.1
      dsimp only [sacksBranch]
      cases w (Fin.last k)
      · exact hsp.1
      · exact hsp.2

theorem sacksSplitAt_spec {T : ZFSet.{u}} (hT : IsSacksTree M T) (k : ℕ) (w : Fin k → Bool) :
    IsSacksMinSplit T (sacksBranch T k w) (sacksSplitAt T k w) :=
  sacksMinSplit_spec hT (sacksBranch_mem hT k w)

theorem sacksSplitAt_mem {T : ZFSet.{u}} (hT : IsSacksTree M T) (k : ℕ) (w : Fin k → Bool) :
    sacksSplitAt T k w ∈ T :=
  (sacksSplitAt_spec hT k w).1

theorem sacksBranch_subset_splitAt {T : ZFSet.{u}} (hT : IsSacksTree M T)
    (k : ℕ) (w : Fin k → Bool) : sacksBranch T k w ⊆ sacksSplitAt T k w :=
  (sacksSplitAt_spec hT k w).2.1

theorem sacksSplitAt_subset_branch_succ {T : ZFSet.{u}} (k : ℕ) (w : Fin (k + 1) → Bool) :
    sacksSplitAt T k (fun i => w i.castSucc) ⊆ sacksBranch T (k + 1) w :=
  subset_snoc _ _

theorem sacksBranch_prefix_mono {T : ZFSet.{u}} (hT : IsSacksTree M T) {j k : ℕ} (hjk : j ≤ k)
    (w : Fin k → Bool) :
    sacksBranch T j (fun i => w (i.castLE hjk)) ⊆ sacksBranch T k w := by
  induction k with
  | zero =>
    obtain rfl : j = 0 := Nat.eq_zero_of_le_zero hjk
    exact fun _ hx => hx
  | succ k ih =>
    rcases Nat.eq_or_lt_of_le hjk with rfl | hlt
    · exact fun _ hx => hx
    · have hle : j ≤ k := Nat.lt_succ_iff.mp hlt
      have h1 := ih hle (fun i => w i.castSucc)
      have h2 := sacksBranch_subset_splitAt hT k (fun i => w i.castSucc)
      have h3 := sacksSplitAt_subset_branch_succ (T := T) k w
      exact fun _ hx => h3 (h2 (h1 hx))

theorem sacksSplitAt_ssubset_branch {T : ZFSet.{u}} (hT : IsSacksTree M T) {j k : ℕ} (hjk : j < k)
    (w : Fin k → Bool) :
    sacksSplitAt T j (fun i => w (i.castLE (Nat.le_of_lt hjk))) ⊆ sacksBranch T k w ∧
      dom (sacksSplitAt T j (fun i => w (i.castLE (Nat.le_of_lt hjk)))) ∈
        dom (sacksBranch T k w) := by
  have h1 : sacksBranch T (j + 1) (fun i => w (i.castLE hjk)) ⊆ sacksBranch T k w :=
    sacksBranch_prefix_mono hT hjk w
  have hSub : sacksSplitAt T j (fun i => w (i.castLE (Nat.le_of_lt hjk))) ⊆
      sacksBranch T (j + 1) (fun i => w (i.castLE hjk)) :=
    sacksSplitAt_subset_branch_succ j (fun i => w (i.castLE hjk))
  have hPair : ZFSet.pair (dom (sacksSplitAt T j (fun i => w (i.castLE (Nat.le_of_lt hjk)))))
      (bitToZF (w ⟨j, hjk⟩)) ∈ sacksBranch T (j + 1) (fun i => w (i.castLE hjk)) :=
    mem_snoc.mpr (Or.inl rfl)
  exact ⟨fun _ hx => h1 (hSub hx), mem_dom.mpr ⟨_, h1 hPair⟩⟩

/-- Distinct `k`-bit paths yield incomparable branches in `T`. -/
theorem sacksBranch_incomparable {T : ZFSet.{u}} (hT : IsSacksTree M T) :
    ∀ {k : ℕ} {w₁ w₂ : Fin k → Bool}, w₁ ≠ w₂ →
      ¬ sacksBranch T k w₁ ⊆ sacksBranch T k w₂
  | 0, w₁, w₂, hne => (hne (Subsingleton.elim w₁ w₂)).elim
  | k + 1, w₁, w₂, hne => by
      intro hsub
      let w₁' : Fin k → Bool := fun i => w₁ i.castSucc
      let w₂' : Fin k → Bool := fun i => w₂ i.castSucc
      by_cases hEq' : w₁' = w₂'
      · have hLast : w₁ (Fin.last k) ≠ w₂ (Fin.last k) := fun hL => hne (funext fun i => by
          refine Fin.lastCases hL (fun j => congrFun hEq' j) i)
        have hu : sacksSplitAt T k w₁' = sacksSplitAt T k w₂' := by rw [hEq']
        have hMem1 : ZFSet.pair (dom (sacksSplitAt T k w₁')) (bitToZF (w₁ (Fin.last k))) ∈
            sacksBranch T (k + 1) w₂ :=
          hsub (mem_snoc.mpr (Or.inl rfl))
        have hMem2 : ZFSet.pair (dom (sacksSplitAt T k w₁')) (bitToZF (w₂ (Fin.last k))) ∈
            sacksBranch T (k + 1) w₂ := by
          rw [hu]; exact mem_snoc.mpr (Or.inl rfl)
        have hF := finSeqs_isFunction (hT.subset_finSeqs (sacksBranch_mem hT (k + 1) w₂))
        exact hLast (bitToZF_injective
          ((apply_eq_of_mem hF hMem1).symm.trans (apply_eq_of_mem hF hMem2)))
      · have h1 : sacksBranch T k w₁' ⊆ sacksBranch T (k + 1) w₂ :=
          fun _ hx => hsub (sacksSplitAt_subset_branch_succ k w₁
            (sacksBranch_subset_splitAt hT k w₁' hx))
        have h2 : sacksBranch T k w₂' ⊆ sacksBranch T (k + 1) w₂ :=
          fun _ hx => sacksSplitAt_subset_branch_succ k w₂
            (sacksBranch_subset_splitAt hT k w₂' hx)
        rcases finSeqs_prefix_linear (hT.subset_finSeqs (sacksBranch_mem hT k w₁'))
          (hT.subset_finSeqs (sacksBranch_mem hT k w₂'))
          (hT.subset_finSeqs (sacksBranch_mem hT (k + 1) w₂)) h1 h2 with h | h
        · exact sacksBranch_incomparable hT hEq' h
        · exact sacksBranch_incomparable hT (Ne.symm hEq') h

/-- Every strict splitting predecessor of `sacksSplitAt T k w` in `T` is `sacksSplitAt T j (w ↾ j)`
for some `j < k`. -/
theorem eq_sacksSplitAt_of_ssubset {T : ZFSet.{u}} (hT : IsSacksTree M T) :
    ∀ {k : ℕ} {w : Fin k → Bool} {u : ZFSet.{u}},
      u ∈ T → u ⊆ sacksSplitAt T k w → u ≠ sacksSplitAt T k w → SacksSplit T u →
      ∃ j : Fin k, u = sacksSplitAt T j.val (fun i => w (i.castLE (Nat.le_of_lt j.isLt)))
  | 0, w, u, huT, husub, hune, hsp => by
      exfalso
      have hmin := sacksSplitAt_spec hT 0 w
      have hdom := hmin.2.2.2 u huT (ZFSet.empty_subset u) hsp
      exact hune (finSeqs_eq_of_subset_dom (hT.subset_finSeqs huT)
        (hT.subset_finSeqs hmin.1) husub hdom)
  | k + 1, w, u, huT, husub, hune, hsp => by
      let b := sacksBranch T (k + 1) w
      let w' : Fin k → Bool := fun i => w i.castSucc
      have hmin := sacksSplitAt_spec hT (k + 1) w
      have hbT := sacksBranch_mem hT (k + 1) w
      rcases finSeqs_prefix_linear (hT.subset_finSeqs huT) (hT.subset_finSeqs hbT)
        (hT.subset_finSeqs hmin.1) husub hmin.2.1 with hub | hbu
      · have hneB : u ≠ b := fun hEq => by
          subst hEq
          have hdom := hmin.2.2.2 b hbT (fun _ hx => hx) hsp
          exact hune (finSeqs_eq_of_subset_dom (hT.subset_finSeqs hbT)
            (hT.subset_finSeqs hmin.1) husub hdom)
        have hdomLt := (exists_snoc_subset_of_ssubset (hT.subset_finSeqs huT)
          (hT.subset_finSeqs hbT) hub hneB).1
        have hdomB : dom b = insert (dom (sacksSplitAt T k w')) (dom (sacksSplitAt T k w')) := by
          change dom (snoc (sacksSplitAt T k w') (bitToZF (w (Fin.last k)))) = _
          exact dom_snoc (hT.subset_finSeqs (sacksSplitAt_mem hT k w'))
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) (bitToZF_mem _))
        rw [hdomB, ZFSet.mem_insert_iff] at hdomLt
        rcases finSeqs_prefix_linear (hT.subset_finSeqs huT)
          (hT.subset_finSeqs (sacksSplitAt_mem hT k w'))
          (hT.subset_finSeqs hbT) hub (sacksSplitAt_subset_branch_succ k w) with huS | hSu
        · rcases hdomLt with hEqD | hLtD
          · refine ⟨Fin.last k, finSeqs_eq_of_subset_dom (hT.subset_finSeqs huT)
              (hT.subset_finSeqs (sacksSplitAt_mem hT k w')) huS (hEqD ▸ fun _ hx => hx)⟩
          · have hneS : u ≠ sacksSplitAt T k w' := fun hEq =>
              ZFSet.mem_irrefl (dom u) (hEq ▸ hLtD)
            obtain ⟨j, hj⟩ := eq_sacksSplitAt_of_ssubset hT huT huS hneS hsp
            exact ⟨j.castSucc, hj⟩
        · have hsubDom : dom (sacksSplitAt T k w') ⊆ dom u := fun a ha =>
            let ⟨y, hy⟩ := mem_dom.mp ha; mem_dom.mpr ⟨y, hSu hy⟩
          rcases hdomLt with hEqD | hLtD
          · exact ⟨Fin.last k, (finSeqs_eq_of_subset_dom
              (hT.subset_finSeqs (sacksSplitAt_mem hT k w')) (hT.subset_finSeqs huT)
              hSu (hEqD ▸ fun _ hx => hx)).symm⟩
          · exact (ZFSet.mem_irrefl (dom u) (hsubDom hLtD)).elim
      · exfalso
        have hdom := hmin.2.2.2 u huT hbu hsp
        exact hune (finSeqs_eq_of_subset_dom (hT.subset_finSeqs huT)
          (hT.subset_finSeqs hmin.1) husub hdom)

/-- Dichotomy for any node `s ∈ T`: either `s` lies below some `k`-th splitting node, or `s`
extends some `(k + 1)`-th branch node. -/
theorem sacksSplitAt_or_branch {T s : ZFSet.{u}} (hT : IsSacksTree M T) (hs : s ∈ T) :
    ∀ k : ℕ, (∃ w : Fin k → Bool, s ⊆ sacksSplitAt T k w) ∨
      ∃ w : Fin (k + 1) → Bool, sacksBranch T (k + 1) w ⊆ s
  | 0 => by
      have hmin := sacksSplitAt_spec hT 0 Fin.elim0
      rcases hmin.comparable hT hT.2.2.1 hs (ZFSet.empty_subset s) with h | h
      · by_cases hEq : sacksSplitAt T 0 Fin.elim0 = s
        · exact Or.inl ⟨Fin.elim0, hEq ▸ fun _ hx => hx⟩
        · obtain ⟨hdlt, hsnoc⟩ := exists_snoc_subset_of_ssubset (hT.subset_finSeqs hmin.1)
            (hT.subset_finSeqs hs) h hEq
          have hb2 : apply s (dom (sacksSplitAt T 0 Fin.elim0)) ∈ zfNat.{u} 2 := by
            obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT.2.1 hs)
            exact apply_mem_codomain hsF (dom_eq_of_isFunc hsF ▸ hdlt)
          obtain ⟨b, hb⟩ := exists_bitToZF_of_mem hb2
          refine Or.inr ⟨fun _ => b, ?_⟩
          change snoc (sacksSplitAt T 0 Fin.elim0) (bitToZF b) ⊆ s
          exact hb ▸ hsnoc
      · exact Or.inl ⟨Fin.elim0, h⟩
  | k + 1 => by
      rcases sacksSplitAt_or_branch hT hs k with ⟨w, hw⟩ | ⟨w, hw⟩
      · let w' : Fin (k + 1) → Bool := Fin.snoc w false
        have hSub : sacksSplitAt T k w ⊆ sacksSplitAt T (k + 1) w' := by
          have h1 : sacksSplitAt T k (fun i => w' i.castSucc) ⊆ sacksBranch T (k + 1) w' :=
            sacksSplitAt_subset_branch_succ k w'
          have h2 := sacksBranch_subset_splitAt hT (k + 1) w'
          have hwEq : (fun i : Fin k => w' i.castSucc) = w := by
            funext i; simp only [w', Fin.snoc_castSucc]
          rw [hwEq] at h1
          exact fun _ hx => h2 (h1 hx)
        exact Or.inl ⟨w', fun _ hx => hSub (hw hx)⟩
      · have hmin := sacksSplitAt_spec hT (k + 1) w
        rcases hmin.comparable hT (sacksBranch_mem hT (k + 1) w) hs hw with h | h
        · by_cases hEq : sacksSplitAt T (k + 1) w = s
          · exact Or.inl ⟨w, hEq ▸ fun _ hx => hx⟩
          · obtain ⟨hdlt, hsnoc⟩ := exists_snoc_subset_of_ssubset (hT.subset_finSeqs hmin.1)
              (hT.subset_finSeqs hs) h hEq
            have hb2 : apply s (dom (sacksSplitAt T (k + 1) w)) ∈ zfNat.{u} 2 := by
              obtain ⟨_, _, hsF⟩ := mem_finSeqs.mp (hT.2.1 hs)
              exact apply_mem_codomain hsF (dom_eq_of_isFunc hsF ▸ hdlt)
            obtain ⟨b, hb⟩ := exists_bitToZF_of_mem hb2
            let w' : Fin (k + 2) → Bool := Fin.snoc w b
            refine Or.inr ⟨w', ?_⟩
            have hwEq : (fun i : Fin (k + 1) => w' i.castSucc) = w := by
              funext i; simp only [w', Fin.snoc_castSucc]
            have hLast : w' (Fin.last (k + 1)) = b := by simp only [w', Fin.snoc_last]
            change snoc (sacksMinSplit T (sacksBranch T (k + 1) (fun i => w' i.castSucc)))
              (bitToZF (w' (Fin.last (k + 1)))) ⊆ s
            rw [hwEq, hLast]
            exact hb ▸ hsnoc
        · exact Or.inl ⟨w, h⟩

end SplitLevels

/-- Bounded-formula splitting predicate on a tree `T`, parameterized by `w = ω`. -/
def SacksSplitOn (w T u : ZFSet.{u}) : Prop :=
  ∃ b₁ ∈ w, ∃ b₂ ∈ w, b₁ ≠ b₂ ∧ snoc u b₁ ∈ T ∧ snoc u b₂ ∈ T

theorem sacksSplitOn_iff {T u : ZFSet.{u}} (hT : T ⊆ rndBinSeqs.{u}) :
    SacksSplitOn ZFSet.omega.{u} T u ↔ SacksSplit T u := by
  constructor
  · rintro ⟨b₁, _, b₂, _, hne, h1, h2⟩
    have hb1 : b₁ ∈ zfNat.{u} 2 := by
      obtain ⟨_, _, hF⟩ := mem_finSeqs.mp (hT h1)
      exact (ZFSet.pair_mem_prod.mp (hF.1 (mem_snoc.mpr (Or.inl rfl)))).2
    have hb2 : b₂ ∈ zfNat.{u} 2 := by
      obtain ⟨_, _, hF⟩ := mem_finSeqs.mp (hT h2)
      exact (ZFSet.pair_mem_prod.mp (hF.1 (mem_snoc.mpr (Or.inl rfl)))).2
    rcases mem_zfNat_two_iff.mp hb1 with rfl | rfl <;>
      rcases mem_zfNat_two_iff.mp hb2 with rfl | rfl
    · exact (hne rfl).elim
    · exact ⟨h1, h2⟩
    · exact ⟨h2, h1⟩
    · exact (hne rfl).elim
  · rintro ⟨h0, h1⟩
    exact ⟨∅, ZFSet.omega_zero, zfNat 1, zfNat_mem_omega 1, empty_ne_zfNat_one, h0, h1⟩

/-- Bounded-formula test that `s` has at least `n` strict splitting predecessors in `T`. -/
def SacksHasSplitsOn (w F T n s : ZFSet.{u}) : Prop :=
  ∃ g ∈ F,
    (∀ i ∈ n, ∃ u ∈ T, u ⊆ s ∧ u ≠ s ∧ SacksSplitOn w T u ∧
      ∃ d ∈ w, ZFSet.pair i d ∈ g ∧ (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d)) ∧
    ∀ i ∈ n, ∀ j ∈ n, i ∈ j →
      ∀ a ∈ w, ∀ b ∈ w, ZFSet.pair i a ∈ g → ZFSet.pair j b ∈ g → a ∈ b

/-- Bounded-formula fusion test: `R` retains every node of `T` with fewer than `n` strict
splitting predecessors in `T`. -/
def SacksKeepOn (w F n R T : ZFSet.{u}) : Prop :=
  ∀ s ∈ T, ¬ SacksHasSplitsOn w F T n s → s ∈ R

namespace PureDelta0

theorem sacksSplitOn (w T u : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    SacksSplitOn (ρ w) (ρ T) (ρ u)) :=
  bex w (bex (w + 1) (((eq 1 0).not).and
    ((snoc_mem (T + 2) (u + 2) 1).and (snoc_mem (T + 2) (u + 2) 0))))

theorem sacksHasSplitsOn (w F T n s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    SacksHasSplitsOn (ρ w) (ρ F) (ρ T) (ρ n) (ρ s)) :=
  bex F
    ((ball (n + 1) (bex (T + 2)
      ((subset 0 (s + 3)).and (((eq 0 (s + 3)).not).and
        ((sacksSplitOn (w + 3) (T + 3) 0).and
          (bex (w + 3) ((pair_mem 2 0 3).and
            ((ball 0 (mem_dom 0 2)).and (ball_dom 1 (mem 0 1)))))))))).and
     (ball (n + 1) (ball (n + 2) ((mem 1 0).imp
       (ball (w + 3) (ball (w + 4)
         ((pair_mem 3 1 4).imp ((pair_mem 2 0 4).imp (mem 1 0)))))))))

theorem sacksKeepOn (w F n R T : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
    SacksKeepOn (ρ w) (ρ F) (ρ n) (ρ R) (ρ T)) :=
  ball T (((sacksHasSplitsOn (w + 1) (F + 1) (T + 1) (n + 1) 0).not).imp (mem 0 (R + 1)))

end PureDelta0

/-- The `n`-th fusion relation on Sacks trees: `R ≤ T` and `R` keeps every node of `T` having
strictly fewer than `n` strict splitting predecessors in `T`. -/
def SacksLeAt (M : Set ZFSet.{u}) [TransitiveModel M] (n R T : ZFSet.{u}) : Prop :=
  (sacksPoset M).Le R T ∧ SacksKeepOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) n R T

theorem SacksLeAt.le {n R T : ZFSet.{u}} (h : SacksLeAt M n R T) : (sacksPoset M).Le R T := h.1

theorem SacksLeAt.subset {n R T : ZFSet.{u}} (h : SacksLeAt M n R T) : R ⊆ T :=
  (sacksPoset_le_iff.mp h.1).2.2

theorem SacksLeAt.refl {n T : ZFSet.{u}} (hT : IsSacksTree M T) : SacksLeAt M n T T :=
  ⟨(sacksPoset M).le_refl T (mem_sacksP.mpr hT), fun _ hs _ => hs⟩

theorem sacksHasSplitsOn_mono_tree {S T n s : ZFSet.{u}} (hST : S ⊆ T)
    (h : SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) S n s) :
    SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T n s := by
  obtain ⟨g, hgF, h1, h2⟩ := h
  refine ⟨g, hgF, fun i hi => ?_, h2⟩
  obtain ⟨u, huS, hus, hne, ⟨b₁, hb1, b₂, hb2, hneB, hsn1, hsn2⟩, hd⟩ := h1 i hi
  exact ⟨u, hST huS, hus, hne, ⟨b₁, hb1, b₂, hb2, hneB, hST hsn1, hST hsn2⟩, hd⟩

theorem sacksHasSplitsOn_mono_level {T m n s : ZFSet.{u}} (hmn : m ⊆ n)
    (h : SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T n s) :
    SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T m s := by
  obtain ⟨g, hgF, h1, h2⟩ := h
  exact ⟨g, hgF, fun i hi => h1 i (hmn hi), fun i hi j hj hij => h2 i (hmn hi) j (hmn hj) hij⟩

theorem SacksLeAt.trans {n R S T : ZFSet.{u}} (h1 : SacksLeAt M n R S)
    (h2 : SacksLeAt M n S T) : SacksLeAt M n R T :=
  ⟨(sacksPoset M).le_trans h1.1 h2.1, fun s hsT hNo =>
    h1.2 s (h2.2 s hsT hNo) fun hS => hNo (sacksHasSplitsOn_mono_tree h2.subset hS)⟩

theorem SacksLeAt.mono {m n R T : ZFSet.{u}} (hmn : m ⊆ n) (h : SacksLeAt M n R T) :
    SacksLeAt M m R T :=
  ⟨h.1, fun s hsT hNo => h.2 s hsT fun hN => hNo (sacksHasSplitsOn_mono_level hmn hN)⟩

omit [TransitiveModel M] in
/-- Every node `s ∈ T` extending `sacksBranch T k w` has at least `k` strict splitting
predecessors in `T`. -/
theorem sacksHasSplitsOn_of_branch {T s : ZFSet.{u}} (hT : IsSacksTree M T)
    {k : ℕ} {w : Fin k → Bool} (hsub : sacksBranch T k w ⊆ s) :
    SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T (zfNat.{u} k) s := by
  let f : Fin k → ZFSet.{u} := fun j =>
    dom (sacksSplitAt T j.val (fun i => w (i.castLE (Nat.le_of_lt j.isLt))))
  let g : ZFSet.{u} := zfFinSeq k f
  have hfW : ∀ j : Fin k, f j ∈ ZFSet.omega.{u} := fun j =>
    finSeqs_dom_mem_omega (hT.subset_finSeqs (sacksSplitAt_mem hT j.val _))
  have hgF : g ∈ finSeqs ZFSet.omega.{u} := by
    refine mem_finSeqs.mpr ⟨zfNat k, zfNat_mem_omega k, fun pr hpr => ?_, fun x hx => ?_⟩
    · obtain ⟨j, rfl⟩ := mem_zfFinSeq_iff.mp hpr
      exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr j.isLt, hfW j⟩
    · obtain ⟨j, hj, rfl⟩ := mem_zfNat_nat_iff.mp hx
      refine ⟨f ⟨j, hj⟩, mem_zfFinSeq_iff.mpr ⟨⟨j, hj⟩, rfl⟩, fun y hy => ?_⟩
      obtain ⟨j', hj'⟩ := mem_zfFinSeq_iff.mp hy
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj'
      have hjEq : j = j'.val := zfNat_injective h1
      have hFin : (⟨j, hj⟩ : Fin k) = j' := Fin.ext hjEq
      exact hFin ▸ h2
  refine ⟨g, hgF, fun i hi => ?_, fun i hi j hj hij a _ b _ ha hb => ?_⟩
  · obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hi
    let u := sacksSplitAt T m (fun r => w (r.castLE (Nat.le_of_lt hm)))
    have hsp := sacksSplitAt_spec hT m (fun r => w (r.castLE (Nat.le_of_lt hm)))
    have ⟨huB, hdomB⟩ := sacksSplitAt_ssubset_branch hT hm w
    have hus : u ⊆ s := fun _ hx => hsub (huB hx)
    have hne : u ≠ s := fun hEq => by
      have hdm : dom u ∈ dom s := by
        obtain ⟨y, hy⟩ := mem_dom.mp hdomB
        exact mem_dom.mpr ⟨y, hsub hy⟩
      exact ZFSet.mem_irrefl (dom u) (hEq ▸ hdm)
    refine ⟨u, hsp.1, hus, hne, (sacksSplitOn_iff hT.2.1).mpr hsp.2.2.1,
      dom u, hfW ⟨m, hm⟩, mem_zfFinSeq_iff.mpr ⟨⟨m, hm⟩, rfl⟩, fun _ hx => hx, fun _ hx => hx⟩
  · obtain ⟨m₁, hm1, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain ⟨m₂, hm2, rfl⟩ := mem_zfNat_nat_iff.mp hj
    obtain ⟨j₁, hj1⟩ := mem_zfFinSeq_iff.mp ha
    obtain ⟨j₂, hj2⟩ := mem_zfFinSeq_iff.mp hb
    obtain ⟨h1a, rfl⟩ := ZFSet.pair_inj.mp hj1
    obtain ⟨h2a, rfl⟩ := ZFSet.pair_inj.mp hj2
    have hm1Eq : m₁ = j₁.val := zfNat_injective h1a
    have hm2Eq : m₂ = j₂.val := zfNat_injective h2a
    have hlt : j₁.val < j₂.val := by
      rw [← hm1Eq, ← hm2Eq]; exact zfNat_mem_iff.mp hij
    have ⟨_, hdm⟩ := sacksSplitAt_ssubset_branch hT hlt
      (fun r => w (r.castLE (Nat.le_of_lt j₂.isLt)))
    have hbr := sacksBranch_subset_splitAt hT j₂.val
      (fun r => w (r.castLE (Nat.le_of_lt j₂.isLt)))
    obtain ⟨y, hy⟩ := mem_dom.mp hdm
    exact mem_dom.mpr ⟨y, hbr hy⟩

omit [TransitiveModel M] in
/-- No node below `sacksSplitAt T k w` has `k + 1` strict splitting predecessors in `T`. -/
theorem not_sacksHasSplitsOn_of_subset_splitAt {T s : ZFSet.{u}} (hT : IsSacksTree M T)
    {k : ℕ} {w : Fin k → Bool} (hsub : s ⊆ sacksSplitAt T k w) :
    ¬ SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T (zfNat.{u} (k + 1)) s := by
  rintro ⟨g, _, h1, h2⟩
  have hEx : ∀ i : Fin (k + 1), ∃ j : Fin k,
      ZFSet.pair (zfNat.{u} i.val)
        (dom (sacksSplitAt T j.val (fun r => w (r.castLE (Nat.le_of_lt j.isLt))))) ∈ g := by
    intro i
    obtain ⟨u, huT, hus, hne, hspOn, d, _, hpair, hd1, hd2⟩ :=
      h1 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
    have hdEq : d = dom u := ZFSet.ext fun a => ⟨hd1 a, hd2 a⟩
    have huSub : u ⊆ sacksSplitAt T k w := fun _ hx => hsub (hus hx)
    have huNe : u ≠ sacksSplitAt T k w := fun hEq => hne (ZFSet.ext fun a =>
      ⟨fun ha => hus ha, fun ha => hEq ▸ hsub ha⟩)
    obtain ⟨j, rfl⟩ := eq_sacksSplitAt_of_ssubset hT huT huSub huNe
      ((sacksSplitOn_iff hT.2.1).mp hspOn)
    exact ⟨j, hdEq ▸ hpair⟩
  choose φ hφ using hEx
  have hInj : Function.Injective φ := by
    intro i₁ i₂ hEq
    by_contra hne
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hlt
    · have hmem := h2 (zfNat i₁.val) (zfNat_mem_iff.mpr i₁.isLt)
        (zfNat i₂.val) (zfNat_mem_iff.mpr i₂.isLt) (zfNat_mem_iff.mpr hlt)
        _ (finSeqs_dom_mem_omega (hT.subset_finSeqs (sacksSplitAt_mem hT (φ i₁).val _)))
        _ (finSeqs_dom_mem_omega (hT.subset_finSeqs (sacksSplitAt_mem hT (φ i₂).val _)))
        (hφ i₁) (hφ i₂)
      rw [hEq] at hmem
      exact ZFSet.mem_irrefl _ hmem
    · have hmem := h2 (zfNat i₂.val) (zfNat_mem_iff.mpr i₂.isLt)
        (zfNat i₁.val) (zfNat_mem_iff.mpr i₁.isLt) (zfNat_mem_iff.mpr hlt)
        _ (finSeqs_dom_mem_omega (hT.subset_finSeqs (sacksSplitAt_mem hT (φ i₂).val _)))
        _ (finSeqs_dom_mem_omega (hT.subset_finSeqs (sacksSplitAt_mem hT (φ i₁).val _)))
        (hφ i₂) (hφ i₁)
      rw [hEq] at hmem
      exact ZFSet.mem_irrefl _ hmem
  have hCard := Fintype.card_le_of_injective φ hInj
  simp only [Fintype.card_fin] at hCard
  omega

/-- Exact characterization of `SacksLeAt M (zfNat (k + 1)) R T` via the `2^k` splitting nodes
at level `k`. -/
theorem sacksLeAt_succ_iff_splitAt {k : ℕ} {R T : ZFSet.{u}} (h : (sacksPoset M).Le R T) :
    SacksLeAt M (zfNat.{u} (k + 1)) R T ↔ ∀ w : Fin k → Bool, sacksSplitAt T k w ∈ R := by
  obtain ⟨hR, hT, _⟩ := sacksPoset_le_iff.mp h
  constructor
  · intro hLe w
    exact hLe.2 (sacksSplitAt T k w) (sacksSplitAt_mem hT k w)
      (not_sacksHasSplitsOn_of_subset_splitAt hT fun _ hx => hx)
  · intro hAll
    refine ⟨h, fun s hsT hNo => ?_⟩
    rcases sacksSplitAt_or_branch hT hsT k with ⟨w, hw⟩ | ⟨w, hw⟩
    · exact hR.prefix_mem (hAll w) (hT.subset_finSeqs hsT) hw
    · exact (hNo (sacksHasSplitsOn_of_branch hT hw)).elim

theorem sacksLeAt_zero_iff {R T : ZFSet.{u}} :
    SacksLeAt M (zfNat.{u} 0) R T ↔ (sacksPoset M).Le R T := by
  refine ⟨SacksLeAt.le, fun h => ⟨h, fun _ _ hNo => ?_⟩⟩
  exfalso; apply hNo
  exact ⟨∅, rndBinSeqs_subset_finSeqs empty_mem_rndBinSeqs,
    fun _ hi => (ZFSet.notMem_empty _ hi).elim,
    fun _ hi => (ZFSet.notMem_empty _ hi).elim⟩

theorem sacksLeAt_one_iff {R T : ZFSet.{u}} :
    SacksLeAt M (zfNat.{u} 1) R T ↔ (sacksPoset M).Le R T := by
  refine ⟨SacksLeAt.le, fun h => (sacksLeAt_succ_iff_splitAt h).mpr fun _ => ?_⟩
  obtain ⟨hR, hT, hRT⟩ := sacksPoset_le_iff.mp h
  exact sacksMinSplit_mem_of_le hR hT hRT hR.2.2.1

end TopologyByExample.Forcing
