/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.ProperPreservation.Model
public import TopologyByExample.Forcing.LaverHitting.Model
import TopologyByExample.Forcing.ProperPreservation.Category
import Mathlib.Tactic.Linarith
public import TopologyByExample.Forcing.PartitionForcing.Width
public import TopologyByExample.Forcing.ProperPreservation.Localize
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Few predictors of binary sequences in the Laver model

A finite set of `m + 1` binary sequences splits on at most `m` levels. So a slalom which captures
the initial segments of length `(n + 1) ^ 2` of a binary sequence by sets of size `n + 1` leaves,
for each `n`, a level between `n ^ 2` and `(n + 1) ^ 2` on which the next digit is determined by the
earlier ones. Under the Laver property the resulting predictors belong to the ground model, and if
CH holds there, then `ℵ₁` predictors predict all binary sequences. This applies to the iteration
of Laver forcing over a model of CH, in which no `ℵ₁` functions are unbounded.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.SmallPrediction

open TransitiveModel PartitionForcing ProperPreservation BinarySequence

/-- The value of `x` at `i` is not zero. -/
@[expose] def OneAt (w x i : ZFSet.{u}) : Prop := ∃ v ∈ w, ZFSet.pair i v ∈ x ∧ ∃ u ∈ w, u ∈ v

/-- All values of `x` are zero or one. -/
@[expose] def BinaryAt (w x : ZFSet.{u}) : Prop :=
  ∀ i ∈ w, ∀ v ∈ w, ZFSet.pair i v ∈ x → ∀ u ∈ v, ∀ t ∈ w, t ∉ u

/-- The digit of `x` at every place of `D` is read off from the preceding digits by means of the
set `P` of finite sequences. -/
@[expose] def PredictsAt (w D P x : ZFSet.{u}) : Prop :=
  ∀ i ∈ D, OneAt w x i ↔ ∃ s ∈ P, ZFSet.IsFunc i w s ∧ s ⊆ x

/-- At most `ℵ₁` predictors suffice to predict all binary sequences. -/
@[expose] def FewPredictorsIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A ∈ M, ∃ B ∈ M, HasInjectionIn M A (aleph1In M) ∧ HasInjectionIn M B (aleph1In M) ∧
    (∀ D ∈ A, D ⊆ ZFSet.omega ∧ ∀ k ∈ ZFSet.omega, ∃ n ∈ D, k ∈ n) ∧
    ∀ x ∈ omegaFunsIn M, BinaryAt ZFSet.omega x →
      ∃ D ∈ A, ∃ P ∈ B, PredictsAt ZFSet.omega D P x

/-- The levels on which a set of binary sequences splits. -/
private def splits (A : Set (ℕ → Prop)) : Set ℕ :=
  {i | ∃ t ∈ A, ∃ t' ∈ A, (∀ j < i, t j ↔ t' j) ∧ ¬(t i ↔ t' i)}

private theorem splits_insert (A : Set (ℕ → Prop)) (t : ℕ → Prop) :
    ∃ k, splits (insert t A) ⊆ insert k (splits A) := by
  have key {i j : ℕ} (hij : i < j) {a b : ℕ → Prop} (ha : a ∈ A) (hb : b ∈ A)
      (h1 : ∀ m < i, t m ↔ a m) (h2 : ¬(t i ↔ a i)) (h3 : ∀ m < j, t m ↔ b m) : i ∈ splits A :=
    ⟨a, ha, b, hb, fun m hm ↦ (h1 m hm).symm.trans (h3 m (hm.trans hij)), fun h ↦
      h2 ((h3 i hij).trans h.symm)⟩
  have new {i : ℕ} (hi : i ∈ splits (insert t A)) (hn : i ∉ splits A) :
      ∃ a ∈ A, (∀ m < i, t m ↔ a m) ∧ ¬(t i ↔ a i) := by
    obtain ⟨a, ha, b, hb, h, hd⟩ := hi
    rcases ha with rfl | ha
    · rcases hb with rfl | hb
      · exact (hd Iff.rfl).elim
      · exact ⟨b, hb, h, hd⟩
    · rcases hb with rfl | hb
      · exact ⟨a, ha, fun m hm ↦ (h m hm).symm, fun h ↦ hd h.symm⟩
      · exact (hn ⟨a, ha, b, hb, h, hd⟩).elim
  by_cases h : ∃ k ∈ splits (insert t A), k ∉ splits A
  · obtain ⟨k, hk, hkn⟩ := h
    refine ⟨k, fun i hi ↦ ?_⟩
    by_contra hc
    rw [Set.mem_insert_iff, not_or] at hc
    obtain ⟨a, ha, h1, h2⟩ := new hi hc.2
    obtain ⟨b, hb, h3, h4⟩ := new hk hkn
    rcases lt_or_gt_of_ne hc.1 with h | h
    · exact hc.2 (key h ha hb h1 h2 h3)
    · exact hkn (key h hb ha h3 h4 h1)
  · push Not at h
    exact ⟨0, fun i hi ↦ .inr (h i hi)⟩

private theorem encard_splits (A : Finset (ℕ → Prop)) :
    (splits (A : Set (ℕ → Prop))).encard + 1 ≤ A.card + 1 ∧
      (A.Nonempty → (splits (A : Set (ℕ → Prop))).encard + 1 ≤ A.card) := by
  classical
  induction A using Finset.induction_on with
  | empty =>
    have : splits ((∅ : Finset (ℕ → Prop)) : Set (ℕ → Prop)) = ∅ := by
      ext i
      simp [splits]
    rw [this]
    simp
  | insert t A ht ih =>
    have h : (splits ((insert t A : Finset (ℕ → Prop)) : Set (ℕ → Prop))).encard + 1 ≤
        (insert t A).card := by
      rcases A.eq_empty_or_nonempty with rfl | hA
      · have : splits ((insert t ∅ : Finset (ℕ → Prop)) : Set (ℕ → Prop)) = ∅ := by
          ext i
          simp [splits]
        rw [this]
        simp
      · obtain ⟨k, hk⟩ := splits_insert (A : Set (ℕ → Prop)) t
        rw [Finset.coe_insert, Finset.card_insert_of_notMem ht]
        refine (add_le_add_left ((Set.encard_le_encard hk).trans
          (Set.encard_insert_le _ _)) 1).trans ?_
        push_cast
        exact add_le_add_left (ih.2 hA) 1
    exact ⟨h.trans (by norm_cast; omega), fun _ ↦ h⟩

/-- A set of at most `n + 1` sequences does not split on all levels of an interval of
length `n + 1`. -/
private theorem exists_unsplit {A : Set (ℕ → Prop)} {n : ℕ} (hA : A.encard ≤ (n + 1 : ℕ)) (a : ℕ) :
    ∃ i, a ≤ i ∧ i < a + (n + 1) ∧ i ∉ splits A := by
  by_contra! h
  have hf : A.Finite := Set.encard_ne_top_iff.mp (ne_top_of_le_ne_top (ENat.natCast_ne_top _) hA)
  obtain ⟨F, rfl⟩ := hf.exists_finset_coe
  rw [Set.encard_coe_eq_coe_finsetCard, Nat.cast_le] at hA
  have h1 : ((Finset.Ico a (a + (n + 1)) : Finset ℕ) : Set ℕ).encard ≤
      (splits (F : Set (ℕ → Prop))).encard :=
    Set.encard_le_encard fun i hi ↦ by
      rw [Finset.coe_Ico] at hi
      exact h i hi.1 hi.2
  rw [Set.encard_coe_eq_coe_finsetCard, Nat.card_Ico] at h1
  rcases F.eq_empty_or_nonempty with rfl | hF
  · have h2 := (add_le_add_left h1 1).trans (encard_splits ∅).1
    norm_cast at h2
    simp at h2
  · have h2 := (add_le_add_left h1 1).trans ((encard_splits F).2 hF)
    norm_cast at h2
    omega

private theorem one_iff {d x i : ZFSet.{u}} (hx : ZFSet.IsFunc d (zfNat 2) x) :
    OneAt ZFSet.omega x i ↔ ZFSet.pair i (zfNat 1) ∈ x := by
  constructor
  · rintro ⟨v, -, hv, u, -, hu⟩
    obtain ⟨k, hk, rfl⟩ := mem_zfNat_nat_iff.mp (ZFSet.pair_mem_prod.mp (hx.1 hv)).2
    obtain ⟨j, hj, -⟩ := mem_zfNat_nat_iff.mp hu
    obtain rfl : k = 1 := by omega
    exact hv
  · exact fun h ↦ ⟨_, zfNat_mem_omega 1, h, _, zfNat_mem_omega 0, zfNat_mem_iff.mpr one_pos⟩

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]

/-- Under the Laver property every binary sequence is predicted by a predictor of `V`. -/
theorem exists_predictor (hVW : V ⊆ W) (h : Localizes V V W) {x : ZFSet.{u}}
    (hx : x ∈ cantorRealsIn W) : ∃ D ∈ V, ∃ P ∈ V, D ⊆ ZFSet.omega ∧
      (∀ k ∈ ZFSet.omega, ∃ n ∈ D, k ∈ n) ∧ P ⊆ rndBinSeqs ∧ PredictsAt ZFSet.omega D P x := by
  obtain ⟨hxW, hxF⟩ := mem_cantorRealsIn.mp hx
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hBW := hVW hB
  have h1V : zfNat.{u} 1 ∈ V := trans hω (zfNat_mem_omega 1)
  obtain ⟨γ, hγ⟩ : ∃ γ, Width V (fun n ↦ n + 1) γ :=
    exists_width (R := fun x y ↦ y = insert x x) (by zfdef) fun n m ↦
      ⟨fun h ↦ zfNat_injective (a₁ := m) (a₂ := n + 1) h, fun h ↦ h ▸ rfl⟩
  obtain ⟨δ, hδ⟩ := hγ.mul hγ
  have hδV := hδ.mem
  have hδW := hVW hδV
  let F := ZFSet.pairSep (fun n s ↦ ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ δ ∧ dom s = a)
    ZFSet.omega rndBinSeqs
  have hF : F ∈ V := pairSep_mem (by zfdef) omega_mem hB
  have hFi {n : ℕ} {s} : ZFSet.pair (zfNat n) s ∈ F ↔
      s ∈ rndBinSeqs ∧ dom s = zfNat ((n + 1) * (n + 1)) := by
    constructor
    · intro h
      obtain ⟨_, -, _, hs, heq, a, -, ha, hd⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hs, hd.trans (hδ.eq ha)⟩
    · exact fun ⟨hs, hd⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, hs, rfl, _,
        zfNat_mem_omega _, hδ.val n, hd⟩
  have hFs : F ⊆ ZFSet.prod ZFSet.omega rndBinSeqs := fun z hz ↦ by
    obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  let f := ZFSet.pairSep (fun n s ↦ s ⊆ x ∧ ZFSet.pair n s ∈ F) ZFSet.omega rndBinSeqs
  have hFW := hVW hF
  have hf : f ∈ W := pairSep_mem (by zfdef) omega_mem hBW
  have hfi {n s} : ZFSet.pair n s ∈ f ↔ s ⊆ x ∧ ZFSet.pair n s ∈ F := by
    constructor
    · intro h
      obtain ⟨_, -, _, -, heq, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact h
    · intro h
      have h' := ZFSet.pair_mem_prod.mp (hFs h.2)
      exact ZFSet.mem_pairSep.mpr ⟨_, h'.1, _, h'.2, rfl, h⟩
  have huniq {s t : ZFSet.{u}} (hs : s ∈ rndBinSeqs.{u}) (hsx : s ⊆ x)
      (htx : t ⊆ x) (hd : dom s ⊆ dom t) : s ⊆ t := fun z hz ↦ by
    obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp ((seq_isFunc hs).1 hz)
    obtain ⟨w, hw⟩ := mem_dom.mp (hd hi)
    exact (isFunction_of_isFunc hxF).2 _ _ _ (htx hw) (hsx hz) ▸ hw
  have hfF : ZFSet.IsFunc ZFSet.omega rndBinSeqs f := by
    refine ⟨fun z hz ↦ ?_, fun n hn ↦ ?_⟩
    · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
    · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨q, hq, hqx, hqd⟩ := cut hxF (n := (n + 1) * (n + 1))
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega _))
      refine ⟨q, hfi.mpr ⟨hqx, hFi.mpr ⟨hq, hqd⟩⟩, fun y hy ↦ ?_⟩
      obtain ⟨hyx, hyF⟩ := hfi.mp hy
      obtain ⟨hy, hyd⟩ := hFi.mp hyF
      exact ZFSet.ext fun z ↦ ⟨fun hz ↦ huniq hy hyx hqx (hyd.trans hqd.symm).subset hz,
        fun hz ↦ huniq hq hqx hyx (hqd.trans hyd.symm).subset hz⟩
  obtain ⟨S, hS, hfS⟩ := h _ γ hγ (fun k ↦ ⟨k, fun n hn ↦ by omega⟩) (fun n ↦ by omega) _ hB F hF
    hFs (fun n ↦ (finite_level ((n + 1) * (n + 1))).subset fun s hs ↦
      ⟨(hFi.mp hs).1, (hFi.mp hs).2.subset⟩) f hf hfF
    fun z hz ↦ by
      obtain ⟨n, -, s, -, rfl⟩ := ZFSet.mem_prod.mp (hfF.1 hz)
      exact (hfi.mp hz).2
  have hSm := hS.mem
  let Bl n i := ∃ a ∈ ZFSet.omega.{u}, ZFSet.pair n a ∈ δ ∧ i ∈ a ∧
    ∀ m ∈ n, ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair m b ∈ δ → b ⊆ i
  let Sp n i := ∃ t ∈ rndBinSeqs.{u}, ∃ t' ∈ rndBinSeqs.{u}, ZFSet.pair n t ∈ S ∧
    ZFSet.pair n t' ∈ S ∧ (∃ s ∈ rndBinSeqs.{u}, s ⊆ t ∧ s ⊆ t' ∧ dom s = i) ∧
      ZFSet.pair i (zfNat 1) ∈ t ∧ ZFSet.pair i (zfNat 1) ∉ t'
  have hBl {n i : ℕ} : Bl (zfNat n) (zfNat i) ↔ n * n ≤ i ∧ i < (n + 1) * (n + 1) := by
    constructor
    · rintro ⟨a, -, ha, hia, hm⟩
      obtain rfl := hδ.eq ha
      refine ⟨?_, zfNat_mem_iff.mp hia⟩
      rcases n with - | n
      · simp
      · exact zfNat_subset_iff.mp (hm _ (zfNat_mem_iff.mpr n.lt_succ_self) _
          (zfNat_mem_omega _) (hδ.val n))
    · rintro ⟨h1, h2⟩
      refine ⟨_, zfNat_mem_omega _, hδ.val n, zfNat_mem_iff.mpr h2, fun m hm b _ hb ↦ ?_⟩
      obtain ⟨m, hmn, rfl⟩ := mem_zfNat_nat_iff.mp hm
      obtain rfl := hδ.eq hb
      exact zfNat_subset_iff.mpr ((Nat.mul_le_mul hmn hmn).trans h1)
  have huBl {n m i : ℕ} (h : Bl (zfNat n) (zfNat i)) (h' : Bl (zfNat m) (zfNat i)) : n = m := by
    rw [hBl] at h h'
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · have := Nat.mul_le_mul hlt hlt
      simp only [Nat.succ_eq_add_one] at this
      omega
    · have := Nat.mul_le_mul hlt hlt
      simp only [Nat.succ_eq_add_one] at this
      omega
  let D := ZFSet.sep (fun i ↦ ∃ n ∈ ZFSet.omega.{u}, Bl n i ∧ ¬ Sp n i) ZFSet.omega
  let P := ZFSet.sep (fun s ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u}, ∃ t ∈ rndBinSeqs.{u},
    Bl n i ∧ ZFSet.pair n t ∈ S ∧ s ⊆ t ∧ dom s = i ∧ ZFSet.pair i (zfNat 1) ∈ t) rndBinSeqs
  refine ⟨D, sep_mem_of_definable (by unfold Bl Sp; zfdef) hω, P,
    sep_mem_of_definable (by unfold Bl; zfdef) hB, ZFSet.sep_subset, fun k hk ↦ ?_,
    ZFSet.sep_subset, fun i hi ↦ ?_⟩
  · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    let A : Set (ℕ → Prop) :=
      (fun t j ↦ ZFSet.pair (zfNat j) (zfNat 1) ∈ t) '' (slice S (k + 1))
    have hA : A.encard ≤ ((k + 1) + 1 : ℕ) := (Set.encard_image_le _ _).trans (hS.bound (k + 1))
    obtain ⟨i, h1, h2, hns⟩ := exists_unsplit hA ((k + 1) * (k + 1))
    refine ⟨zfNat i, ZFSet.mem_sep.mpr ⟨zfNat_mem_omega i, _, zfNat_mem_omega (k + 1),
      hBl.mpr ⟨h1, by nlinarith⟩, ?_⟩, zfNat_mem_iff.mpr (by nlinarith)⟩
    rintro ⟨t, ht, t', ht', hSt, hSt', ⟨s, hs, hst, hst', hsd⟩, hone, hnone⟩
    refine hns ⟨_, ⟨t, hSt, rfl⟩, _, ⟨t', hSt', rfl⟩, fun j hj ↦ ?_, fun he ↦ hnone (he.mp hone)⟩
    obtain ⟨v, hv⟩ := mem_dom.mp (show zfNat j ∈ dom s from hsd ▸ zfNat_mem_iff.mpr hj)
    exact ⟨fun h ↦ hst' (seq_unique ht (hst hv) h ▸ hv),
      fun h ↦ hst (seq_unique ht' (hst' hv) h ▸ hv)⟩
  · obtain ⟨hiω, n, hn, hb, hns⟩ := ZFSet.mem_sep.mp hi
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hiω
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨r, hr, -⟩ := hfF.2 _ hn
    obtain ⟨hrx, hrF⟩ := hfi.mp hr
    obtain ⟨hrB, hrd⟩ := hFi.mp hrF
    have hir := (hBl.mp hb).2
    have hone (h : ZFSet.pair (zfNat i) (zfNat 1) ∈ x) : ZFSet.pair (zfNat i) (zfNat 1) ∈ r := by
      obtain ⟨w, hw⟩ := mem_dom.mp (show zfNat i ∈ dom r from hrd ▸ zfNat_mem_iff.mpr hir)
      exact (isFunction_of_isFunc hxF).2 _ _ _ (hrx hw) h ▸ hw
    rw [one_iff hxF]
    constructor
    · intro h
      obtain ⟨s, hs, hsx, hsd⟩ := cut hxF (n := i) (isOrdinal_omega.isTransitive _ hiω)
      have hsF := seq_isFunc hs
      rw [hsd] at hsF
      refine ⟨s, ZFSet.mem_sep.mpr ⟨hs, _, hn, _, hiω, r, hrB, hb, hfS hr,
        huniq hs hsx hrx ?_, hsd, hone h⟩, ⟨fun z hz ↦ ?_, hsF.2⟩, hsx⟩
      · rw [hsd, hrd]
        exact zfNat_subset_iff.mpr hir.le
      · obtain ⟨j, hj, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hj, isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hv⟩
    · rintro ⟨s, hsP, hsF, hsx⟩
      obtain ⟨hs, n', hn', i', hi', t, ht, hb', hSt, hst, hsd, h1⟩ := ZFSet.mem_sep.mp hsP
      obtain rfl : i' = zfNat i := hsd.symm.trans (dom_eq_of_isFunc hsF)
      obtain ⟨n', rfl⟩ := mem_omega_iff.mp hn'
      obtain rfl := huBl hb hb'
      by_contra hnx
      refine hns ⟨t, ht, r, hrB, hSt, hfS hr, ⟨s, hs, hst, huniq hs hsx hrx ?_, hsd⟩, h1,
        fun h ↦ hnx (hrx h)⟩
      rw [hsd, hrd]
      exact zfNat_subset_iff.mpr hir.le

/-- The Laver property over a model of CH gives `ℵ₁` predictors which predict all binary
sequences. -/
theorem fewPredictorsIn (hVW : V ⊆ W) (hCH : CHIn V) (h1 : aleph1In W = aleph1In V)
    (h : Localizes V V W) : FewPredictorsIn W := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have hP := powersetIn_mem hB
  have hO := powersetIn_mem hw
  let A := ZFSet.sep (fun D ↦ ∀ k ∈ ZFSet.omega.{u}, ∃ n ∈ D, k ∈ n) (powersetIn V ZFSet.omega)
  have hA : A ∈ V := sep_mem_of_definable (by zfdef) hO
  obtain ⟨i, hi, hinj⟩ := hasInjectionIn_trans hA hO aleph1In_mem
    (hasInjectionIn_of_subset hA ZFSet.sep_subset) hCH
  obtain ⟨j, hj, hjnj⟩ := hasInjectionIn_trans hP hO aleph1In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn hB hw isCountableIn_rndBinSeqs) hCH
  refine ⟨A, hVW hA, _, hVW hP, ⟨i, hVW hi, h1 ▸ hinj⟩, ⟨j, hVW hj, h1 ▸ hjnj⟩, fun D hD ↦
    ⟨((mem_powersetIn hw).mp (ZFSet.mem_sep.mp hD).1).2, (ZFSet.mem_sep.mp hD).2⟩,
    fun x hx hb ↦ ?_⟩
  obtain ⟨hxW, hxF⟩ := mem_omegaFunsIn.mp hx
  have hx2 : ZFSet.IsFunc ZFSet.omega (zfNat 2) x := by
    refine ⟨fun z hz ↦ ?_, hxF.2⟩
    obtain ⟨n, hn, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hxF.1 hz)
    refine ZFSet.pair_mem_prod.mpr ⟨hn, ?_⟩
    obtain ⟨v, rfl⟩ := mem_omega_iff.mp hv
    rw [zfNat_mem_iff]
    by_contra hlt
    exact hb _ hn _ hv hz _ (zfNat_mem_iff.mpr (show 1 < v by omega)) _ (zfNat_mem_omega 0)
      (zfNat_mem_iff.mpr one_pos)
  obtain ⟨D, hD, P, hP', hDs, hDi, hPs, hp⟩ :=
    exists_predictor hVW h (mem_cantorRealsIn.mpr ⟨hxW, hx2⟩)
  exact ⟨D, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hw).mpr ⟨hD, hDs⟩, hDi⟩, P,
    (mem_powersetIn hB).mpr ⟨hP', hPs⟩, hp⟩

/-- In the iterated Laver extension of a model of CH there are few predictors of binary sequences,
and `ℵ₁` functions are always bounded. -/
theorem fewPredictorsIn_laver (M : CTM.{u}) (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (laverIterPoset M) G) : FewPredictorsIn (M.extend _ hG).carrier := by
  have hprop := laverIterSpec_allProper M
  have hL : AllLaver (laverIterSpec M) := fun γ hγ K hK ↦
    supplies_laver_hasLaverProperty γ hγ _ rfl _ (csIterStageQ_QP _ hγ) (csIterStageQ_Qle _ hγ)
      (csIterStageQ_Qone _ hγ) K hK
  exact fewPredictorsIn (subset_genericExtension _ hG.one_mem) hCH
    (ProperIteration.iter_aleph1 hprop (ZFSet.mem_insert _ _) hG)
    (hL.localizes hprop (ZFSet.mem_insert_of_mem _
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In
        (isOrdinal_aleph1In.isTransitive _ omega_mem_aleph1In ZFSet.omega_zero))) hG)

/-- There is a countable transitive model with few predictors of binary sequences in which `ℵ₁`
functions are always bounded. -/
theorem exists_ctm_fewPredictors : ∃ N : CTM.{u},
    FewPredictorsIn N.carrier ∧ ¬ BoundingNumberEqAleph1In N.carrier := by
  obtain ⟨M, hCH⟩ := exists_ctm_ch_constructible.{u}
  obtain ⟨G, hG, -⟩ := exists_generic M (laverIterPoset M) (laverIterPoset M).one_mem_P
  exact ⟨M.extend _ hG, fewPredictorsIn_laver M hCH hG, not_boundingNumberEqAleph1In_laver M hCH hG⟩

end TopologyByExample.Forcing.SmallPrediction
