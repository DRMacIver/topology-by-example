/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sacks.Splitting
public import TopologyByExample.Forcing.Proper.Basic

/-!
# Sacks Fusion, Finite-Piece Thinning, Axiom A, and Properness

This module establishes the fusion and combinatorial properties of single-step Sacks forcing
`sacksPoset M`:

- `sacks_fusion`: the intersection of an internal fusion sequence `T_{n+1} ≤_n T_n` is a Sacks
  tree satisfying `SacksLeAt M n T T_n` for all `n ∈ ω`.
- `sacks_keep_pieces`: gluing `2^(n - 1)` subtrees `V w ≤ sacksSubtree T (sacksBranch T (n - 1) w)`
  yields `S` with `SacksLeAt M (zfNat n) S T` such that every `R ≤ S` has an extension `R' ≤ V w`
  for some `w`.
- `sacks_axiomA_compat`, `sacks_narrow_antichain` (with `sacksWidth n = 2 ^ (n - 1)`).
- `sacksPoset_isAxiomA` and `sacksPoset_isProper`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ## Section 1: Sacks Fusion -/

omit [TransitiveModel M] in
/-- No node `t ∈ T` of domain `d = zfNat k` has `k + 1` strict splitting predecessors in `T`. -/
theorem not_sacksHasSplitsOn_of_dom {T t : ZFSet.{u}} (hT : IsSacksTree M T)
    (ht : t ∈ T) {k : ℕ} (hd : dom t = zfNat.{u} k) :
    ¬ SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T (zfNat.{u} (k + 1)) t := by
  rintro ⟨g, _, h1, h2⟩
  have hEx : ∀ i : Fin (k + 1), ∃ j : Fin k,
      ZFSet.pair (zfNat.{u} i.val) (zfNat.{u} j.val) ∈ g := by
    intro i
    obtain ⟨u, huT, hut, hne, _, d, hdW, hpair, hd1, hd2⟩ :=
      h1 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
    have hdEq : d = dom u := ZFSet.ext fun a => ⟨hd1 a, hd2 a⟩
    have hlt : dom u ∈ dom t :=
      (exists_snoc_subset_of_ssubset (hT.subset_finSeqs huT) (hT.subset_finSeqs ht) hut hne).1
    rw [hd] at hlt
    obtain ⟨m, hm, hdm⟩ := mem_zfNat_nat_iff.mp hlt
    exact ⟨⟨m, hm⟩, hdm ▸ hdEq ▸ hpair⟩
  choose φ hφ using hEx
  have hInj : Function.Injective φ := by
    intro i₁ i₂ hEq
    by_contra hne
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hlt
    · have hmem := h2 (zfNat i₁.val) (zfNat_mem_iff.mpr i₁.isLt)
        (zfNat i₂.val) (zfNat_mem_iff.mpr i₂.isLt) (zfNat_mem_iff.mpr hlt)
        _ (zfNat_mem_omega (φ i₁).val) _ (zfNat_mem_omega (φ i₂).val) (hφ i₁) (hφ i₂)
      rw [hEq] at hmem
      exact ZFSet.mem_irrefl _ hmem
    · have hmem := h2 (zfNat i₂.val) (zfNat_mem_iff.mpr i₂.isLt)
        (zfNat i₁.val) (zfNat_mem_iff.mpr i₁.isLt) (zfNat_mem_iff.mpr hlt)
        _ (zfNat_mem_omega (φ i₂).val) _ (zfNat_mem_omega (φ i₁).val) (hφ i₂) (hφ i₁)
      rw [hEq] at hmem
      exact ZFSet.mem_irrefl _ hmem
  have hCard := Fintype.card_le_of_injective φ hInj
  simp only [Fintype.card_fin] at hCard
  omega

omit [TransitiveModel M] in
/-- If `u = sacksMinSplit T t` and `t` has `dom t = zfNat k`, then `snoc u b` has fewer than
`k + 2` strict splitting predecessors in `T`. -/
theorem not_sacksHasSplitsOn_snoc_minSplit {T t b : ZFSet.{u}} (hT : IsSacksTree M T)
    (ht : t ∈ T) {k : ℕ} (hd : dom t = zfNat.{u} k) (hb : b ∈ zfNat.{u} 2) :
    ¬ SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T (zfNat.{u} (k + 2))
      (snoc (sacksMinSplit T t) b) := by
  let u := sacksMinSplit T t
  have hu := sacksMinSplit_spec hT ht
  have hsnF := rndBinSeqs_subset_finSeqs (snoc_mem_rndBinSeqs (hT.2.1 hu.1) hb)
  have hdomSn : dom (snoc u b) = insert (dom u) (dom u) :=
    dom_snoc (hT.subset_finSeqs hu.1) (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hb)
  rintro ⟨g, _, h1, h2⟩
  have hEx : ∀ i : Fin (k + 2), ∃ j : Fin (k + 1),
      ZFSet.pair (zfNat.{u} i.val) (if j.val < k then zfNat.{u} j.val else dom u) ∈ g := by
    intro i
    obtain ⟨v, hvT, hvSn, hvNe, hvSpOn, d, _, hpair, hd1, hd2⟩ :=
      h1 (zfNat i.val) (zfNat_mem_iff.mpr i.isLt)
    have hdEq : d = dom v := ZFSet.ext fun a => ⟨hd1 a, hd2 a⟩
    have hvSp : SacksSplit T v := (sacksSplitOn_iff hT.2.1).mp hvSpOn
    have hdvLt : dom v ∈ dom (snoc u b) :=
      (exists_snoc_subset_of_ssubset (hT.subset_finSeqs hvT) hsnF hvSn hvNe).1
    rw [hdomSn, ZFSet.mem_insert_iff] at hdvLt
    rcases hdvLt with hdvEq | hdvU
    · refine ⟨Fin.last k, ?_⟩
      simp only [Fin.val_last, lt_self_iff_false, ↓reduceIte]
      exact hdvEq ▸ hdEq ▸ hpair
    · have hvu : v ⊆ u := by
        rcases finSeqs_prefix_linear (hT.subset_finSeqs hvT) (hT.subset_finSeqs hu.1) hsnF
          hvSn (subset_snoc u b) with h | h
        · exact h
        · exfalso
          have hsub : dom u ⊆ dom v := fun a ha =>
            let ⟨y, hy⟩ := mem_dom.mp ha; mem_dom.mpr ⟨y, h hy⟩
          exact ZFSet.mem_irrefl (dom v) (hsub hdvU)
      have hvt : v ⊆ t ∧ v ≠ t := by
        rcases finSeqs_prefix_linear (hT.subset_finSeqs hvT) (hT.subset_finSeqs ht)
          (hT.subset_finSeqs hu.1) hvu hu.2.1 with h | h
        · refine ⟨h, fun hEq => ?_⟩
          subst hEq
          have hdom := hu.2.2.2 v hvT (fun _ hx => hx) hvSp
          exact ZFSet.mem_irrefl (dom v) (hdom hdvU)
        · exfalso
          have hdom := hu.2.2.2 v hvT h hvSp
          exact ZFSet.mem_irrefl (dom v) (hdom hdvU)
      have hdvT : dom v ∈ dom t :=
        (exists_snoc_subset_of_ssubset (hT.subset_finSeqs hvT) (hT.subset_finSeqs ht)
          hvt.1 hvt.2).1
      rw [hd] at hdvT
      obtain ⟨m, hm, hdm⟩ := mem_zfNat_nat_iff.mp hdvT
      refine ⟨⟨m, Nat.lt_succ_of_lt hm⟩, ?_⟩
      simp only [hm, ↓reduceIte]
      exact hdm ▸ hdEq ▸ hpair
  choose φ hφ using hEx
  have hValW : ∀ j : Fin (k + 1),
      (if j.val < k then zfNat.{u} j.val else dom u) ∈ ZFSet.omega.{u} :=
    fun j => by
      split_ifs
      · exact zfNat_mem_omega j.val
      · exact finSeqs_dom_mem_omega (hT.subset_finSeqs hu.1)
  have hInj : Function.Injective φ := by
    intro i₁ i₂ hEq
    by_contra hne
    rcases lt_or_gt_of_ne (Fin.val_ne_of_ne hne) with hlt | hlt
    · have hmem := h2 (zfNat i₁.val) (zfNat_mem_iff.mpr i₁.isLt)
        (zfNat i₂.val) (zfNat_mem_iff.mpr i₂.isLt) (zfNat_mem_iff.mpr hlt)
        _ (hValW (φ i₁)) _ (hValW (φ i₂)) (hφ i₁) (hφ i₂)
      rw [hEq] at hmem
      exact ZFSet.mem_irrefl _ hmem
    · have hmem := h2 (zfNat i₂.val) (zfNat_mem_iff.mpr i₂.isLt)
        (zfNat i₁.val) (zfNat_mem_iff.mpr i₁.isLt) (zfNat_mem_iff.mpr hlt)
        _ (hValW (φ i₂)) _ (hValW (φ i₁)) (hφ i₂) (hφ i₁)
      rw [hEq] at hmem
      exact ZFSet.mem_irrefl _ hmem
  have hCard := Fintype.card_le_of_injective φ hInj
  simp only [Fintype.card_fin] at hCard
  omega

/-- Every internal Sacks fusion sequence `T_{n+1} ≤_n T_n` has a lower bound `T = ⋂_n T_n`
in `sacksPoset M` with `SacksLeAt M n T T_n` for every `n ∈ ω`. -/
theorem sacks_fusion {s : ZFSet.{u}} (hs : s ∈ M)
    (hf : ZFSet.IsFunc ZFSet.omega.{u} (sacksPoset M).P s)
    (hd : ∀ n ∈ ZFSet.omega.{u}, SacksLeAt M n (apply s (insert n n)) (apply s n)) :
    ∃ T ∈ (sacksPoset M).P, ∀ n ∈ ZFSet.omega.{u}, SacksLeAt M n T (apply s n) := by
  have hTree : ∀ n : ℕ, IsSacksTree M (apply s (zfNat.{u} n)) := fun n =>
    mem_sacksP.mp (apply_mem_codomain hf (zfNat_mem_omega n))
  have hSubNat : ∀ {m n : ℕ}, m ≤ n → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m n hmn
    induction hmn with
    | refl => exact fun _ hx => hx
    | step _ ih => exact fun _ hx => ih ((hd _ (zfNat_mem_omega _)).subset hx)
  let T : ZFSet.{u} :=
    ZFSet.sep (fun x => ∀ n ∈ ZFSet.omega.{u}, x ∈ apply s n) (apply s ∅)
  have hT_mem : T ∈ M := by
    have h0M : apply s ∅ ∈ M := trans (sacksPoset M).P_mem (apply_mem_codomain hf ZFSet.omega_zero)
    refine sep_mem_of_definable ?_ h0M
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∃ y ∈ ρ 2, ZFSet.pair n y ∈ ρ 3 ∧ ρ 0 ∈ y) :=
      PureDelta0.ball 1 (PureDelta0.bex 3
        ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.mem 2 0)))
    refine (hForm.toDefinable1 [ZFSet.omega.{u}, (sacksPoset M).P, s] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact omega_mem
      · exact (sacksPoset M).P_mem
      · exact hs)).of_iff fun ρ _ => ?_
    simp only [envCons_zero, envCons_succ, envOfList, List.getD]
    refine forall_congr' fun n => imp_congr_right fun hn => ⟨?_, ?_⟩
    · rintro ⟨y, _, hpr, hxy⟩
      rwa [← apply_eq_of_mem (isFunction_of_isFunc hf) hpr] at hxy
    · intro hx
      exact ⟨apply s n, apply_mem_codomain hf hn,
        pair_apply_mem (isFunction_of_isFunc hf) (dom_eq_of_isFunc hf ▸ hn), hx⟩
  have hMemT : ∀ x, x ∈ T ↔ ∀ n : ℕ, x ∈ apply s (zfNat.{u} n) := fun x => by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, hAll⟩ n; exact hAll (zfNat n) (zfNat_mem_omega n)
    · intro hAll
      refine ⟨hAll 0, fun n hn => ?_⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact hAll k
  have hKeep : ∀ (k : ℕ) (x : ZFSet.{u}), x ∈ apply s (zfNat.{u} k) →
      ¬ SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u})
        (apply s (zfNat.{u} k)) (zfNat.{u} k) x → x ∈ T := by
    intro k x hxk hNo
    have hGe : ∀ j : ℕ, x ∈ apply s (zfNat.{u} (k + j)) := by
      intro j
      induction j with
      | zero => simpa using hxk
      | succ j ih =>
        have hStep := hd (zfNat (k + j)) (zfNat_mem_omega (k + j))
        refine hStep.2 x ih fun hHas => hNo ?_
        have hMono1 := sacksHasSplitsOn_mono_tree (hSubNat (Nat.le_add_right k j)) hHas
        exact sacksHasSplitsOn_mono_level (zfNat_subset_iff.mpr (Nat.le_add_right k j)) hMono1
    refine (hMemT x).mpr fun n => ?_
    rcases le_total k n with hkn | hnk
    · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le hkn
      exact hGe j
    · exact hSubNat hnk hxk
  have hIsTree : IsSacksTree M T := by
    refine ⟨hT_mem, fun x hx => (hTree 0).2.1 (ZFSet.mem_sep.mp hx).1,
      (hMemT ∅).mpr fun n => (hTree n).2.2.1,
      fun t ht u hu hut => (hMemT u).mpr fun n =>
        (hTree n).prefix_mem ((hMemT t).mp ht n) hu hut, ?_⟩
    intro t ht
    have htW := finSeqs_dom_mem_omega ((hTree 0).subset_finSeqs (ZFSet.mem_sep.mp ht).1)
    obtain ⟨k, hdk⟩ := mem_omega_iff.mp htW
    let m := k + 2
    have htm : t ∈ apply s (zfNat.{u} m) := (hMemT t).mp ht m
    let u := sacksMinSplit (apply s (zfNat.{u} m)) t
    have huSpec := sacksMinSplit_spec (hTree m) htm
    have h0T : snoc u ∅ ∈ T :=
      hKeep m (snoc u ∅) huSpec.2.2.1.1
        (not_sacksHasSplitsOn_snoc_minSplit (hTree m) htm hdk empty_mem_zfNat_two)
    have h1T : snoc u (zfNat.{u} 1) ∈ T :=
      hKeep m (snoc u (zfNat.{u} 1)) huSpec.2.2.1.2
        (not_sacksHasSplitsOn_snoc_minSplit (hTree m) htm hdk zfNat_one_mem_two)
    have huT : u ∈ T := (hMemT u).mpr fun n =>
      (hTree n).prefix_mem ((hMemT _).mp h0T n) ((hTree m).subset_finSeqs huSpec.1)
        (subset_snoc u ∅)
    exact ⟨u, huT, huSpec.2.1, h0T, h1T⟩
  refine ⟨T, mem_sacksP.mpr hIsTree, fun n hn => ?_⟩
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨sacksPoset_le_iff.mpr ⟨hIsTree, hTree k, fun x hx => (hMemT x).mp hx k⟩,
    fun x hxk hNo => hKeep k x hxk hNo⟩

/-! ## Section 2: Finite-Piece Gluing, Narrowing, Axiom A, and Properness -/

/-- The number of branches at Sacks fusion level `n`: `2 ^ (n - 1)`. -/
def sacksWidth (n : ℕ) : ℕ := 2 ^ (n - 1)

/-- Finite union of a family of sets indexed by `Fin k → Bool`. -/
def sacksUnion : (k : ℕ) → ((Fin k → Bool) → ZFSet.{u}) → ZFSet.{u}
  | 0, V => V Fin.elim0
  | k + 1, V =>
      sacksUnion k (fun w => V (Fin.snoc w false)) ∪
        sacksUnion k (fun w => V (Fin.snoc w true))

theorem mem_sacksUnion_iff : ∀ {k : ℕ} {V : (Fin k → Bool) → ZFSet.{u}} {x : ZFSet.{u}},
    x ∈ sacksUnion k V ↔ ∃ w : Fin k → Bool, x ∈ V w
  | 0, V, x => ⟨fun h => ⟨Fin.elim0, h⟩, fun ⟨w, hw⟩ => by
      rw [Subsingleton.elim w Fin.elim0] at hw; exact hw⟩
  | k + 1, V, x => by
      rw [sacksUnion, ZFSet.mem_union, mem_sacksUnion_iff, mem_sacksUnion_iff]
      constructor
      · rintro (⟨w, hw⟩ | ⟨w, hw⟩)
        · exact ⟨Fin.snoc w false, hw⟩
        · exact ⟨Fin.snoc w true, hw⟩
      · rintro ⟨w, hw⟩
        let w' : Fin k → Bool := fun i => w i.castSucc
        have hEq : w = Fin.snoc w' (w (Fin.last k)) := funext fun i => by
          refine Fin.lastCases ?_ (fun j => ?_) i
          · simp only [Fin.snoc_last]
          · simp only [w', Fin.snoc_castSucc]
        rw [hEq] at hw
        cases hLast : w (Fin.last k)
        · exact Or.inl ⟨w', hLast ▸ hw⟩
        · exact Or.inr ⟨w', hLast ▸ hw⟩

theorem sacksUnion_mem : ∀ {k : ℕ} {V : (Fin k → Bool) → ZFSet.{u}},
    (∀ w, V w ∈ M) → sacksUnion k V ∈ M
  | 0, _, hV => hV Fin.elim0
  | _ + 1, _, hV => union_mem (sacksUnion_mem fun _ => hV _) (sacksUnion_mem fun _ => hV _)

theorem sacksUnion_isCountableIn : ∀ {k : ℕ} {V : (Fin k → Bool) → ZFSet.{u}},
    (∀ w, V w ∈ M) → (∀ w, IsCountableIn M (V w)) → IsCountableIn M (sacksUnion k V)
  | 0, _, _, hC => hC Fin.elim0
  | _ + 1, _, hM, hC =>
      isCountableIn_union (sacksUnion_mem fun _ => hM _) (sacksUnion_mem fun _ => hM _)
        (sacksUnion_isCountableIn (fun _ => hM _) (fun _ => hC _))
        (sacksUnion_isCountableIn (fun _ => hM _) (fun _ => hC _))

private theorem sacksBranch_congr {T : ZFSet.{u}} {a b : ℕ} (h : a = b) (w : Fin a → Bool) :
    sacksBranch T a w = sacksBranch T b (fun i => w (i.cast h.symm)) := by
  subst h; rfl

/-- Gluing `2 ^ (n - 1)` Sacks subtrees `V w ≤ sacksSubtree T (sacksBranch T (n - 1) w)` produces
a Sacks tree `S` with `SacksLeAt M (zfNat n) S T` such that every Sacks tree `R ≤ S` has a
further extension `R' ≤ V w` for some `w`. -/
theorem sacks_keep_pieces {T : ZFSet.{u}} (hT : IsSacksTree M T) (n : ℕ)
    (V : (Fin (n - 1) → Bool) → ZFSet.{u})
    (hV : ∀ w, (sacksPoset M).Le (V w) (sacksSubtree T (sacksBranch T (n - 1) w))) :
    SacksLeAt M (zfNat.{u} n) (sacksUnion (n - 1) V) T ∧
      ∀ R, (sacksPoset M).Le R (sacksUnion (n - 1) V) →
        ∃ w, ∃ R', (sacksPoset M).Le R' R ∧ (sacksPoset M).Le R' (V w) := by
  let k := n - 1
  let S := sacksUnion k V
  have hVT : ∀ w, IsSacksTree M (V w) := fun w => (sacksPoset_le_iff.mp (hV w)).1
  have hVSub : ∀ w, V w ⊆ sacksSubtree T (sacksBranch T k w) := fun w =>
    (sacksPoset_le_iff.mp (hV w)).2.2
  have hS_sub : S ⊆ T := fun x hx => by
    obtain ⟨w, hxw⟩ := mem_sacksUnion_iff.mp hx
    exact (ZFSet.mem_sep.mp (hVSub w hxw)).1
  have hS_tree : IsSacksTree M S := by
    refine ⟨sacksUnion_mem fun w => (hVT w).1, fun x hx => hT.2.1 (hS_sub hx),
      mem_sacksUnion_iff.mpr ⟨fun _ => false, (hVT _).2.2.1⟩,
      fun t ht u hu hut => ?_, fun t ht => ?_⟩
    · obtain ⟨w, htw⟩ := mem_sacksUnion_iff.mp ht
      exact mem_sacksUnion_iff.mpr ⟨w, (hVT w).prefix_mem htw hu hut⟩
    · obtain ⟨w, htw⟩ := mem_sacksUnion_iff.mp ht
      obtain ⟨u, huw, htu, hsp⟩ := (hVT w).exists_split htw
      exact ⟨u, mem_sacksUnion_iff.mpr ⟨w, huw⟩, htu,
        hsp.mono fun _ hx => mem_sacksUnion_iff.mpr ⟨w, hx⟩⟩
  have hS_le : (sacksPoset M).Le S T := sacksPoset_le_iff.mpr ⟨hS_tree, hT, hS_sub⟩
  have hS_leAt : SacksLeAt M (zfNat.{u} n) S T := by
    cases n with
    | zero => exact sacksLeAt_zero_iff.mpr hS_le
    | succ m =>
      refine (sacksLeAt_succ_iff_splitAt hS_le).mpr fun w => mem_sacksUnion_iff.mpr ⟨w, ?_⟩
      have hmin := sacksMinSplit_mem_of_le (hVT w) (hT.subtree (sacksBranch_mem hT m w))
        (hVSub w) (hVT w).2.2.1
      rwa [sacksMinSplit_subtree hT (sacksBranch_mem hT m w)] at hmin
  refine ⟨hS_leAt, fun R hRS => ?_⟩
  obtain ⟨hR, _, hRsub⟩ := sacksPoset_le_iff.mp hRS
  have hUniqueBranch : ∀ {w v x : ZFSet.{u}}, ∀ {w₁ w₂ : Fin k → Bool},
      w = sacksBranch T k w₁ → v = sacksBranch T k w₂ →
      w ⊆ x → x ∈ V w₂ → w₁ = w₂ := by
    intro w v x w₁ w₂ rfl rfl hwx hxv
    have hxT := (ZFSet.mem_sep.mp (hVSub w₂ hxv)).1
    rcases (ZFSet.mem_sep.mp (hVSub w₂ hxv)).2 with hxv' | hvx
    · by_contra hne
      exact sacksBranch_incomparable hT hne fun a ha => hxv' (hwx ha)
    · by_contra hne
      rcases finSeqs_prefix_linear (hT.subset_finSeqs (sacksBranch_mem hT k w₁))
        (hT.subset_finSeqs (sacksBranch_mem hT k w₂)) (hT.subset_finSeqs hxT) hwx hvx with h | h
      · exact sacksBranch_incomparable hT hne h
      · exact sacksBranch_incomparable hT (Ne.symm hne) h
  rcases Nat.eq_zero_or_pos k with hk0 | hkPos
  · refine ⟨fun i => (Nat.not_lt_zero i.val (hk0 ▸ i.isLt)).elim, R,
      (sacksPoset M).le_refl R (mem_sacksP.mpr hR),
      sacksPoset_le_iff.mpr ⟨hR, hVT _, fun x hx => ?_⟩⟩
    obtain ⟨w, hxw⟩ := mem_sacksUnion_iff.mp (hRsub hx)
    have hEq : w = fun i => (Nat.not_lt_zero i.val (hk0 ▸ i.isLt)).elim := funext fun i =>
      (Nat.not_lt_zero i.val (hk0 ▸ i.isLt)).elim
    exact hEq ▸ hxw
  · let r := sacksBranch R k (fun _ => false)
    have hrR : r ∈ R := sacksBranch_mem hR k (fun _ => false)
    have hrT : r ∈ T := hS_sub (hRsub hrR)
    have hrHas : SacksHasSplitsOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) T (zfNat.{u} k) r :=
      sacksHasSplitsOn_mono_tree (fun _ hx => hS_sub (hRsub hx))
        (sacksHasSplitsOn_of_branch hR fun _ hx => hx)
    have hkSucc : (k - 1) + 1 = k := Nat.sub_add_cancel hkPos
    have hExW : ∃ w : Fin k → Bool, sacksBranch T k w ⊆ r := by
      rcases sacksSplitAt_or_branch hT hrT (k - 1) with ⟨w, hw⟩ | ⟨w, hw⟩
      · exact (not_sacksHasSplitsOn_of_subset_splitAt hT hw (hkSucc ▸ hrHas)).elim
      · exact ⟨fun i => w (i.cast hkSucc.symm), sacksBranch_congr hkSucc w ▸ hw⟩
    obtain ⟨w, hwr⟩ := hExW
    have hrVw : r ∈ V w := by
      obtain ⟨w', hrw'⟩ := mem_sacksUnion_iff.mp (hRsub hrR)
      have hEq := hUniqueBranch rfl rfl hwr hrw'
      exact hEq ▸ hrw'
    refine ⟨w, sacksSubtree R r, sacksSubtree_le hR hrR,
      sacksPoset_le_iff.mpr ⟨hR.subtree hrR, hVT w, fun x hx => ?_⟩⟩
    obtain ⟨hxR, hxr | hrx⟩ := ZFSet.mem_sep.mp hx
    · exact (hVT w).prefix_mem hrVw (hR.subset_finSeqs hxR) hxr
    · obtain ⟨w', hxw'⟩ := mem_sacksUnion_iff.mp (hRsub hxR)
      have hEq := hUniqueBranch rfl rfl (fun a ha => hrx (hwr ha)) hxw'
      exact hEq ▸ hxw'

/-- Axiom A compatibility step: for any Sacks tree `T`, level `n ∈ ω`, and antichain `A ∈ M`,
there exists `S ≤_n T` compatible with at most finitely (hence countably) many elements of `A`. -/
theorem sacks_axiomA_compat {T A : ZFSet.{u}} (hT : IsSacksTree M T) {n : ZFSet.{u}}
    (hn : n ∈ ZFSet.omega.{u}) (hA : A ∈ M) (ha : (sacksPoset M).IsAntichain A) :
    ∃ S ∈ (sacksPoset M).P, SacksLeAt M n S T ∧
      IsCountableIn M (ZFSet.sep (fun a => (sacksPoset M).Compat S a) A) := by
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  let k := m - 1
  let pick : (Fin k → Bool) → ZFSet.{u} × ZFSet.{u} := fun w =>
    let Tw := sacksSubtree T (sacksBranch T k w)
    open Classical in
    if h : ∃ a ∈ A, (sacksPoset M).Compat Tw a then
      let a := Classical.choose h
      let hca := (Classical.choose_spec h).2
      (Classical.choose hca, {a})
    else (Tw, ∅)
  let V : (Fin k → Bool) → ZFSet.{u} := fun w => (pick w).1
  let B : (Fin k → Bool) → ZFSet.{u} := fun w => (pick w).2
  have hV : ∀ w, (sacksPoset M).Le (V w) (sacksSubtree T (sacksBranch T k w)) := fun w => by
    classical
    dsimp only [V, pick]
    split_ifs with h
    · exact (Classical.choose_spec (Classical.choose_spec h).2).2.1
    · exact (sacksPoset M).le_refl _ (mem_sacksP.mpr (hT.subtree (sacksBranch_mem hT k w)))
  obtain ⟨hLeAt, hPieces⟩ := sacks_keep_pieces hT m V hV
  let S := sacksUnion k V
  have hSP : S ∈ (sacksPoset M).P := mem_sacksP.mpr (sacksPoset_le_iff.mp hLeAt.le).1
  refine ⟨S, hSP, hLeAt, ?_⟩
  let C := ZFSet.sep (fun a => (sacksPoset M).Compat S a) A
  have hC_mem : C ∈ M := sep_mem_of_definable
    ((((sacksPoset M).delta0_compat 0 1).toDefinable.spec
      (trans (sacksPoset M).P_mem hSP)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) hA
  have hBM : ∀ w, B w ∈ M := fun w => by
    classical
    dsimp only [B, pick]
    split_ifs with h
    · exact singleton_mem (trans hA (Classical.choose_spec h).1)
    · exact empty_mem M
  have hBC : ∀ w, IsCountableIn M (B w) := fun w => by
    classical
    dsimp only [B, pick]
    split_ifs with h
    · exact isCountableIn_singleton (trans hA (Classical.choose_spec h).1)
    · exact isCountableIn_empty
  have hSub : C ⊆ sacksUnion k B := by
    intro a haC
    obtain ⟨haA, R, _, hRS, hRa⟩ := ZFSet.mem_sep.mp haC
    obtain ⟨w, R', hR'R, hR'V⟩ := hPieces R hRS
    have hR'P : R' ∈ (sacksPoset M).P := mem_sacksP.mpr (sacksPoset_le_iff.mp hR'R).1
    have hR'a : (sacksPoset M).Le R' a := (sacksPoset M).le_trans hR'R hRa
    classical
    have hEx : ∃ b ∈ A, (sacksPoset M).Compat (sacksSubtree T (sacksBranch T k w)) b :=
      ⟨a, haA, R', hR'P, (sacksPoset M).le_trans hR'V (hV w), hR'a⟩
    refine mem_sacksUnion_iff.mpr ⟨w, ?_⟩
    dsimp only [B, pick]
    rw [dite_eq_left_of_eq_true (eq_true hEx), ZFSet.mem_singleton]
    have ha'A : Classical.choose hEx ∈ A := (Classical.choose_spec hEx).1
    have hVle : (sacksPoset M).Le (V w) (Classical.choose hEx) := by
      dsimp only [V, pick]
      rw [dite_eq_left_of_eq_true (eq_true hEx)]
      exact (Classical.choose_spec (Classical.choose_spec hEx).2).2.2
    have hComp : (sacksPoset M).Compat a (Classical.choose hEx) :=
      ⟨R', hR'P, hR'a, (sacksPoset M).le_trans hR'V hVle⟩
    by_contra hne
    exact ha.2 a haA (Classical.choose hEx) ha'A hne hComp
  exact isCountableIn_of_subset hC_mem (sacksUnion_mem hBM) hSub (sacksUnion_isCountableIn hBM hBC)

/-- Narrowing a predense antichain to finitely many colours (at most `sacksWidth n = 2^(n-1)`)
and finitely many compatible elements in `M`, while preserving Sacks fusion level `n`. -/
theorem sacks_narrow_antichain {T A : ZFSet.{u}} (hT : IsSacksTree M T) (n : ℕ)
    (hA : A ∈ M) (ha : (sacksPoset M).IsAntichain A)
    (hd : IsPredenseBelow (sacksPoset M) A T)
    {ι : Type*} (D : ι → ZFSet.{u}) (_hD : ∀ i, D i ∈ M)
    (_hs : ∀ i, D i ⊆ A) (hcov : ∀ a ∈ A, ∃ i, a ∈ D i) :
    ∃ S, SacksLeAt M (zfNat.{u} n) S T ∧
      ∃ C ∈ M, IsCountableIn M C ∧ ∃ f : Fin (sacksWidth n) → ι,
        ∀ a ∈ A, (sacksPoset M).Compat S a → a ∈ C ∧ ∃ j, a ∈ D (f j) := by
  let k := n - 1
  have hPick : ∀ w : Fin k → Bool,
      ∃ a ∈ A, ∃ i : ι, a ∈ D i ∧ ∃ V, (sacksPoset M).Le V (sacksSubtree T (sacksBranch T k w)) ∧
        (sacksPoset M).Le V a := by
    intro w
    obtain ⟨a, haA, V, _, hVT, hVa⟩ := hd _ (sacksSubtree_le hT (sacksBranch_mem hT k w))
    obtain ⟨i, hi⟩ := hcov a haA
    exact ⟨a, haA, i, hi, V, hVT, hVa⟩
  choose aFun haA iFun hiFun V hVT hVa using hPick
  obtain ⟨hLeAt, hPieces⟩ := sacks_keep_pieces hT n V hVT
  let S := sacksUnion k V
  have hSP : S ∈ (sacksPoset M).P := mem_sacksP.mpr (sacksPoset_le_iff.mp hLeAt.le).1
  have hCardEq : Fintype.card (Fin k → Bool) = sacksWidth n := by
    simp [sacksWidth, k]
  let e' : Fin (sacksWidth n) ≃ (Fin k → Bool) :=
    (finCongr hCardEq.symm).trans (Fintype.equivFin (Fin k → Bool)).symm
  let C := ZFSet.sep (fun a => (sacksPoset M).Compat S a) A
  have hC_mem : C ∈ M := sep_mem_of_definable
    ((((sacksPoset M).delta0_compat 0 1).toDefinable.spec
      (trans (sacksPoset M).P_mem hSP)).of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ]) hA
  have hInRange : ∀ a ∈ C, ∃ w : Fin k → Bool, a = aFun w := by
    intro a haC
    obtain ⟨haMem, R, _, hRS, hRa⟩ := ZFSet.mem_sep.mp haC
    obtain ⟨w, R', hR'R, hR'V⟩ := hPieces R hRS
    have hR'P : R' ∈ (sacksPoset M).P := mem_sacksP.mpr (sacksPoset_le_iff.mp hR'R).1
    refine ⟨w, ?_⟩
    by_contra hne
    exact ha.2 a haMem (aFun w) (haA w) hne
      ⟨R', hR'P, (sacksPoset M).le_trans hR'R hRa, (sacksPoset M).le_trans hR'V (hVa w)⟩
  let B : (Fin k → Bool) → ZFSet.{u} := fun w => {aFun w}
  have hBM : ∀ w, B w ∈ M := fun w => singleton_mem (trans hA (haA w))
  have hBC : ∀ w, IsCountableIn M (B w) := fun w => isCountableIn_singleton (trans hA (haA w))
  have hC_ctbl : IsCountableIn M C :=
    isCountableIn_of_subset hC_mem (sacksUnion_mem hBM) (fun a haC => by
      obtain ⟨w, rfl⟩ := hInRange a haC
      exact mem_sacksUnion_iff.mpr ⟨w, ZFSet.mem_singleton.mpr rfl⟩)
      (sacksUnion_isCountableIn hBM hBC)
  refine ⟨S, hLeAt, C, hC_mem, hC_ctbl, fun j => iFun (e' j), fun a haMem hComp => ?_⟩
  have haC : a ∈ C := ZFSet.mem_sep.mpr ⟨haMem, hComp⟩
  obtain ⟨w, rfl⟩ := hInRange a haC
  refine ⟨haC, e'.symm w, ?_⟩
  dsimp only
  rw [Equiv.apply_symm_apply]
  exact hiFun w

/-- The set of pairs `(R, T)` satisfying `SacksLeAt M n R T`. -/
def sacksLeAtSet (M : Set ZFSet.{u}) [TransitiveModel M] (n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p => ∃ R T, p = ZFSet.pair R T ∧
      SacksKeepOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) n R T)
    (sacksPoset M).le

theorem sacksLeAtSet_mem {n : ZFSet.{u}} (hn : n ∈ M) : sacksLeAtSet M n ∈ M := by
  refine sep_mem_of_definable ?_ (sacksPoset M).le_mem
  have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ R, ∃ T, ρ 0 = ZFSet.pair R T ∧ SacksKeepOn (ρ 1) (ρ 2) (ρ 3) R T) :=
    PureDelta0.bex_pair 0 (PureDelta0.sacksKeepOn 3 4 5 1 0)
  exact hForm.toDefinable1 [ZFSet.omega.{u}, finSeqs ZFSet.omega.{u}, n] (fun z hz => by
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
    rcases hz with rfl | rfl | rfl
    · exact omega_mem
    · exact finSeqs_mem_of_mem omega_mem
    · exact hn)

theorem pair_mem_sacksLeAtSet {n R T : ZFSet.{u}} :
    ZFSet.pair R T ∈ sacksLeAtSet M n ↔ SacksLeAt M n R T := by
  rw [sacksLeAtSet, ZFSet.mem_sep]
  constructor
  · rintro ⟨hle, U, V, hpr, hk⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
    exact ⟨hle, hk⟩
  · rintro ⟨hle, hk⟩
    exact ⟨hle, R, T, rfl, hk⟩

/-- The internal `ω`-sequence `n ↦ sacksLeAtSet M n` witnessing Axiom A. -/
theorem exists_sacksLeSeq :
    ∃ s ∈ M, ZFSet.IsFunc ZFSet.omega.{u} (powersetIn M (sacksPoset M).le) s ∧
      (∀ n ∈ ZFSet.omega.{u}, apply s n ⊆ (sacksPoset M).le) ∧
      ∀ n ∈ ZFSet.omega.{u}, apply s n = sacksLeAtSet M n := by
  let P_le := (sacksPoset M).le
  let PL := powersetIn M P_le
  have hPL : PL ∈ M := powersetIn_mem (sacksPoset M).le_mem
  let s := ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u}, ∃ X ∈ PL,
      pr = ZFSet.pair n X ∧
      (∀ q ∈ X, q ∈ P_le ∧ ∃ R T, q = ZFSet.pair R T ∧
        SacksKeepOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) n R T) ∧
      (∀ q ∈ P_le, (∃ R T, q = ZFSet.pair R T ∧
        SacksKeepOn ZFSet.omega.{u} (finSeqs ZFSet.omega.{u}) n R T) → q ∈ X))
    (ZFSet.prod ZFSet.omega.{u} PL)
  have hs_mem : s ∈ M := by
    refine sep_mem_of_definable ?_ (prod_mem omega_mem hPL)
    have hForm : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ n ∈ ρ 1, ∃ X ∈ ρ 2, ρ 0 = ZFSet.pair n X ∧
        (∀ q ∈ X, q ∈ ρ 3 ∧ ∃ R T, q = ZFSet.pair R T ∧ SacksKeepOn (ρ 1) (ρ 4) n R T) ∧
        (∀ q ∈ ρ 3, (∃ R T, q = ZFSet.pair R T ∧ SacksKeepOn (ρ 1) (ρ 4) n R T) → q ∈ X)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3
        ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 6).and
              (PureDelta0.bex_pair 0 (PureDelta0.sacksKeepOn 6 9 4 1 0)))).and
           (PureDelta0.ball 5
              ((PureDelta0.bex_pair 0 (PureDelta0.sacksKeepOn 6 9 4 1 0)).imp
                (PureDelta0.mem 0 1))))))
    exact hForm.toDefinable1 [ZFSet.omega.{u}, PL, P_le, finSeqs ZFSet.omega.{u}] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact omega_mem
      · exact hPL
      · exact (sacksPoset M).le_mem
      · exact finSeqs_mem_of_mem omega_mem)
  have hPair : ∀ {n X}, n ∈ ZFSet.omega.{u} →
      (ZFSet.pair n X ∈ s ↔ X = sacksLeAtSet M n) := by
    intro n X hn
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨_, _⟩, n', _, X', _, hpr, h1, h2⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpr
      exact ZFSet.ext fun q => ⟨fun hq => ZFSet.mem_sep.mpr (h1 q hq), fun hq => by
        obtain ⟨hqL, hqK⟩ := ZFSet.mem_sep.mp hq
        exact h2 q hqL hqK⟩
    · rintro rfl
      have hMem : sacksLeAtSet M n ∈ PL :=
        (mem_powersetIn (sacksPoset M).le_mem).mpr
          ⟨sacksLeAtSet_mem (trans omega_mem hn), ZFSet.sep_subset⟩
      exact ⟨⟨hn, hMem⟩, n, hn, sacksLeAtSet M n, hMem, rfl,
        fun q hq => ZFSet.mem_sep.mp hq, fun q hqL hqK => ZFSet.mem_sep.mpr ⟨hqL, hqK⟩⟩
  have hf : ZFSet.IsFunc ZFSet.omega.{u} PL s :=
    ⟨fun _ hp => (ZFSet.mem_sep.mp hp).1, fun n hn =>
      ⟨sacksLeAtSet M n, (hPair hn).mpr rfl, fun Y hY => (hPair hn).mp hY⟩⟩
  refine ⟨s, hs_mem, hf, ?_, ?_⟩
  · intro n hn
    have hEq : apply s n = sacksLeAtSet M n :=
      apply_eq_of_mem (isFunction_of_isFunc hf) ((hPair hn).mpr rfl)
    rw [hEq]; exact ZFSet.sep_subset
  · intro n hn
    exact apply_eq_of_mem (isFunction_of_isFunc hf) ((hPair hn).mpr rfl)

/-- Sacks forcing satisfies Axiom A internally in `M`. -/
theorem sacksPoset_isAxiomA : IsAxiomAIn M (sacksPoset M) := by
  obtain ⟨s, hs, hf, _, he⟩ := exists_sacksLeSeq (M := M)
  refine ⟨s, hs, isFunction_of_isFunc hf, dom_eq_of_isFunc hf, ?_, ?_, ?_⟩
  · intro n hn
    rw [he n hn, he _ (ZFSet.omega_succ hn)]
    simp only [pair_mem_sacksLeAtSet]
    exact ⟨fun _ hx => (sacksPoset M).le_subset (ZFSet.sep_subset hx),
      fun _ ht => SacksLeAt.refl (mem_sacksP.mp ht),
      fun _ _ _ h h' => h.trans h', fun _ _ h => h.le,
      fun _ _ h => h.mono (fun _ hx => ZFSet.mem_insert_of_mem _ hx)⟩
  · intro r hr hr' hdesc
    obtain ⟨T, ht, h⟩ := sacks_fusion hr hr' fun n hn => by
      have hl := hdesc n hn
      rwa [he n hn, pair_mem_sacksLeAtSet] at hl
    exact ⟨T, ht, fun n hn => by rw [he n hn, pair_mem_sacksLeAtSet]; exact h n hn⟩
  · intro T ht n hn A hA ha
    obtain ⟨S, hs', hl, hc⟩ := sacks_axiomA_compat (mem_sacksP.mp ht) hn hA ha
    exact ⟨S, hs', by rw [he n hn, pair_mem_sacksLeAtSet]; exact hl, hc⟩

/-- Sacks forcing is proper in every transitive model `M`. -/
theorem sacksPoset_isProper : IsProperIn M (sacksPoset M) :=
  isProperIn_of_isAxiomA _ sacksPoset_isAxiomA

end TopologyByExample.Forcing
