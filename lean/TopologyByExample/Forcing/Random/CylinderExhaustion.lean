/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.Random.TreeEstimates
import Mathlib.Algebra.BigOperators.Field
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Finite exhaustion inside a cylinder

If a sequence of positive trees is predense inside a cylinder, some initial segment
covers at least three quarters of its measure. The proof chooses successive finite
levels in the model. If every initial segment were too small, the remaining tree
would have positive measure even after pruning and would contradict predensity.

This argument was written by Gemini (Google's AI model) under the direction of
David R. MacIver. Codex (OpenAI's AI model) separated it from the iteration under
the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open ZFSet

private theorem half_geom_sum_le (m : ℕ) :
    ∑ k ∈ Finset.range (m + 1), (1 / 2 : ℝ) ^ k ≤ 2 := by
  have hEq : ∀ r : ℕ, ∑ k ∈ Finset.range (r + 1), (1 / 2 : ℝ) ^ k = 2 - (1 / 2 : ℝ) ^ r := by
    intro r; induction r with
    | zero => norm_num
    | succ r ih => rw [Finset.sum_range_succ, ih]; ring
  rw [hEq m]
  have hNN : (0 : ℝ) ≤ (1 / 2 : ℝ) ^ m := by positivity
  linarith

/-- Helper: `2^d * |A| ≤ 2^m` from an injection `rndLevel d × A ↪ rndLevel m`. -/
private theorem card_le_div_pow_of_level_inj {d m : ℕ} {A : Finset (Fin m → Bool)}
    {g : ZFSet.{u}}
    (hg : ∀ a ∈ rndLevel (zfNat.{u} d), ∀ f ∈ A,
      ∃ t ∈ rndLevel (zfNat.{u} m), ZFSet.pair (ZFSet.pair a (rndOfFinBool.{u} f)) t ∈ g)
    (hgInj : ∀ a₁ ∈ rndBinSeqs.{u}, ∀ a₂ ∈ rndBinSeqs.{u},
      ∀ f₁ f₂ : Fin m → Bool, ∀ t ∈ rndBinSeqs.{u},
      ZFSet.pair (ZFSet.pair a₁ (rndOfFinBool.{u} f₁)) t ∈ g →
      ZFSet.pair (ZFSet.pair a₂ (rndOfFinBool.{u} f₂)) t ∈ g →
      a₁ = a₂ ∧ rndOfFinBool.{u} f₁ = rndOfFinBool.{u} f₂) :
    (2 : ℝ) ^ d * (A.card : ℝ) ≤ (2 : ℝ) ^ m := by
  classical
  have hMap : ∀ p : (Fin d → Bool) × (Fin m → Bool),
      p ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A →
      ∃ q : Fin m → Bool, ZFSet.pair (ZFSet.pair (rndOfFinBool.{u} p.1) (rndOfFinBool.{u} p.2))
        (rndOfFinBool.{u} q) ∈ g := by
    intro p hp
    obtain ⟨t, htL, hgt⟩ := hg _ (rndOfFinBool_mem_rndLevel p.1) p.2 (Finset.mem_product.mp hp).2
    obtain ⟨q, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega m)).mp htL)
    exact ⟨q, hgt⟩
  let φ : (Fin d → Bool) × (Fin m → Bool) → (Fin m → Bool) := fun p =>
    if h : p ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A then (hMap p h).choose else fun _ => false
  have hInj : Set.InjOn φ (((Finset.univ : Finset (Fin d → Bool)) ×ˢ A : Finset _) : Set _) := by
    intro p₁ hp₁ p₂ hp₂ hEq
    have hp₁' : p₁ ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A := hp₁
    have hp₂' : p₂ ∈ (Finset.univ : Finset (Fin d → Bool)) ×ˢ A := hp₂
    have h1 := (hMap p₁ hp₁').choose_spec
    have h2 := (hMap p₂ hp₂').choose_spec
    have hEq' : (hMap p₁ hp₁').choose = (hMap p₂ hp₂').choose := by
      simpa only [φ, hp₁', hp₂', ↓reduceDIte] using hEq
    rw [hEq'] at h1
    obtain ⟨hFst, hSnd⟩ := hgInj _ (rndOfFinBool_mem_binSeqs p₁.1) _ (rndOfFinBool_mem_binSeqs p₂.1)
      p₁.2 p₂.2 _ (rndOfFinBool_mem_binSeqs (hMap p₂ hp₂').choose) h1 h2
    exact Prod.ext (rndOfFinBool_injective hFst) (rndOfFinBool_injective hSnd)
  have hCard := Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) hInj
  rw [Finset.card_product] at hCard
  have hCardD : (Finset.univ : Finset (Fin d → Bool)).card = 2 ^ d := by simp [Fintype.card_pi]
  have hCardM : (Finset.univ : Finset (Fin m → Bool)).card = 2 ^ m := by simp [Fintype.card_pi]
  rw [hCardD, hCardM] at hCard
  exact_mod_cast hCard

/-- Helper: given `2^d * |A| ≤ 2^m`, build an explicit injection `rndLevel d × A ↪ rndLevel m`
belonging to any transitive model `N`. -/
private theorem exists_level_inj_in_model {N : Set ZFSet.{u}} [TransitiveModel N]
    {d m : ℕ} {A : Finset (Fin m → Bool)} (hBound : 2 ^ d * A.card ≤ 2 ^ m) :
    ∃ g ∈ N,
      (∀ a ∈ rndLevel (zfNat.{u} d), ∀ f ∈ A,
        ∃ t₂ ∈ rndLevel (zfNat.{u} m),
          ZFSet.pair (ZFSet.pair a (rndOfFinBool.{u} f)) t₂ ∈ g) ∧
      (∀ a₁ a₂ t₁ t₁' t₂,
        ZFSet.pair (ZFSet.pair a₁ t₁) t₂ ∈ g →
        ZFSet.pair (ZFSet.pair a₂ t₁') t₂ ∈ g → a₁ = a₂ ∧ t₁ = t₁') := by
  classical
  let Dom : Finset ((Fin d → Bool) × (Fin m → Bool)) := Finset.univ ×ˢ A
  let Cod : Finset (Fin m → Bool) := Finset.univ
  have hCardLe : Dom.card ≤ Cod.card := by
    simp only [Dom, Cod, Finset.card_product, Finset.card_univ, Fintype.card_pi,
      Fintype.card_bool, Finset.prod_const, Fintype.card_fin]
    exact hBound
  let eDom := Dom.equivFin
  let eCod := Cod.equivFin
  let embed : ((Fin d → Bool) × (Fin m → Bool)) → (Fin m → Bool) := fun p =>
    if h : p ∈ Dom then
      (eCod.symm ⟨(eDom ⟨p, h⟩).val, lt_of_lt_of_le (eDom ⟨p, h⟩).isLt hCardLe⟩).val
    else fun _ => false
  have hEmbedInj : ∀ p₁ ∈ Dom, ∀ p₂ ∈ Dom, embed p₁ = embed p₂ → p₁ = p₂ := by
    intro p₁ h1 p₂ h2 hEq
    simp only [embed, h1, h2, ↓reduceDIte] at hEq
    have hEqFin :
        (⟨(eDom ⟨p₁, h1⟩).val, lt_of_lt_of_le (eDom ⟨p₁, h1⟩).isLt hCardLe⟩ : Fin Cod.card) =
        ⟨(eDom ⟨p₂, h2⟩).val, lt_of_lt_of_le (eDom ⟨p₂, h2⟩).isLt hCardLe⟩ :=
      eCod.symm.injective (Subtype.ext hEq)
    have hVal : (eDom ⟨p₁, h1⟩).val = (eDom ⟨p₂, h2⟩).val :=
      congrArg (fun x : Fin Cod.card => x.val) hEqFin
    exact congrArg Subtype.val (eDom.injective (Fin.ext hVal))
  let pairOf : ((Fin d → Bool) × (Fin m → Bool)) → ZFSet.{u} := fun p =>
    ZFSet.pair (ZFSet.pair (rndOfFinBool.{u} p.1) (rndOfFinBool.{u} p.2))
      (rndOfFinBool.{u} (embed p))
  let B := ZFSet.prod (ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u}) rndBinSeqs.{u}
  have hBM : B ∈ N := TransitiveModel.prod_mem
    (TransitiveModel.prod_mem rndBinSeqs_mem rndBinSeqs_mem) rndBinSeqs_mem
  have hPairInB : ∀ p ∈ Dom, pairOf p ∈ B := fun p _ =>
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨rndOfFinBool_mem_binSeqs p.1, rndOfFinBool_mem_binSeqs p.2⟩,
      rndOfFinBool_mem_binSeqs (embed p)⟩
  let g := ZFSet.sep (fun z => ∃ p ∈ Dom, z = pairOf p) B
  have hgFin : g ∈ finSubsetsIn N B :=
    finset_image_mem_finSubsetsIn (M := N) hBM Dom pairOf hPairInB (fun z => by
      simp only [g, ZFSet.mem_sep]
      exact ⟨fun ⟨_, p, hp, h⟩ => ⟨p, hp, h.symm⟩,
        fun ⟨p, hp, h⟩ => ⟨h ▸ hPairInB p hp, p, hp, h.symm⟩⟩)
  have hgM : g ∈ N := TransitiveModel.trans (finSubsetsIn_mem hBM) hgFin
  refine ⟨g, hgM, ?_, ?_⟩
  · intro a ha f hfA
    obtain ⟨q, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega d)).mp ha)
    have hpD : (q, f) ∈ Dom := Finset.mem_product.mpr ⟨Finset.mem_univ q, hfA⟩
    exact ⟨rndOfFinBool (embed (q, f)), rndOfFinBool_mem_rndLevel _,
      ZFSet.mem_sep.mpr ⟨hPairInB (q, f) hpD, (q, f), hpD, rfl⟩⟩
  · intro a₁ a₂ t₁ t₁' t₂ h1 h2
    obtain ⟨_, p₁, hp₁, hE1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, p₂, hp₂, hE2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨hP1, hT1⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨hP2, hT2⟩ := ZFSet.pair_inj.mp hE2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP2
    have hpEq := hEmbedInj p₁ hp₁ p₂ hp₂ (rndOfFinBool_injective (hT1.symm.trans hT2))
    rw [hpEq]; exact ⟨rfl, rfl⟩

/-- Helper: `addN5 = { (k, k + n + 5) | k ∈ ω }` belongs to any transitive model `N`. -/
private theorem exhaust_addN5_mem {N : Set ZFSet.{u}} [TransitiveModel N] (n : ℕ) :
    ZFSet.sep (fun pr => ∃ k : ℕ, pr = ZFSet.pair (zfNat.{u} k) (zfNat.{u} (k + n + 5)))
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) ∈ N := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  obtain ⟨f, hfM, hfFunc, h0, hstep⟩ :=
    exists_sequence_of_definable hW (zfNat_mem_omega (n + 5))
      (R := fun _ x y ↦ y = insert x x) (by zfdef)
      (fun _ _ _ hx ↦ ⟨_, ZFSet.omega_succ hx, rfl⟩)
  have hfVal (k : ℕ) : apply f (zfNat.{u} k) = zfNat.{u} (k + n + 5) := by
    induction k with
    | zero => rw [Nat.zero_add]; exact h0
    | succ k ih =>
      have he : apply f (zfNat (k + 1)) = insert (apply f (zfNat k)) (apply f (zfNat k)) :=
        hstep _ (zfNat_mem_omega k)
      rw [he, ih, Nat.succ_add, Nat.succ_add]
      rfl
  have hEqF : ZFSet.sep (fun pr => ∃ k : ℕ, pr = ZFSet.pair (zfNat.{u} k) (zfNat.{u} (k + n + 5)))
      (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) = f := by
    ext z; constructor
    · intro hz
      obtain ⟨_, k, rfl⟩ := ZFSet.mem_sep.mp hz
      rw [← hfVal k]
      exact pair_apply_mem (isFunction_of_isFunc hfFunc)
        ((dom_eq_of_isFunc hfFunc).symm ▸ zfNat_mem_omega k)
    · intro hz
      obtain ⟨a, haW, b, hbW, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp haW
      have hbEq : b = zfNat.{u} (k + n + 5) := by
        rw [← hfVal k]; exact (apply_eq_of_mem (isFunction_of_isFunc hfFunc) hz).symm
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, hbW⟩, k,
        by rw [hbEq]⟩
  exact hEqF ▸ hfM

/-- Helper: syntactic predicate `GoodLevel` for `rnd_predense_exhaust_cyl`. -/
private def exhaustGoodLevel (N : Set ZFSet.{u}) (s F addN5 k L : ZFSet.{u}) : Prop :=
  dom s ⊆ L ∧ k ⊆ L ∧
  ∀ m ∈ ZFSet.omega.{u}, L ⊆ m →
    ∃ g ∈ N, ∃ d ∈ ZFSet.omega.{u}, ZFSet.pair k d ∈ addN5 ∧
      (∀ a ∈ rndBinSeqs.{u}, dom a = d → ∀ t ∈ rndBinSeqs.{u}, dom t = m →
        s ⊆ t → (∃ r ∈ rndBinSeqs.{u}, dom r = L ∧ r ⊆ t ∧
          ∃ T ∈ ran F, ZFSet.pair k T ∈ F ∧ r ∈ T) →
        (∀ T ∈ ran F, ZFSet.pair k T ∈ F → t ∉ T) →
        ∃ t₂ ∈ rndBinSeqs.{u}, dom t₂ = m ∧
          ∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
            p = ZFSet.pair a t ∧ ZFSet.pair p t₂ ∈ g) ∧
      (∀ a₁ ∈ rndBinSeqs.{u}, ∀ a₂ ∈ rndBinSeqs.{u},
        ∀ t₁ ∈ rndBinSeqs.{u}, ∀ t₁' ∈ rndBinSeqs.{u}, ∀ t₂ ∈ rndBinSeqs.{u},
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₁ t₁ ∧ ZFSet.pair p t₂ ∈ g) →
        (∃ p ∈ ZFSet.prod rndBinSeqs.{u} rndBinSeqs.{u},
          p = ZFSet.pair a₂ t₁' ∧ ZFSet.pair p t₂ ∈ g) →
        a₁ = a₂ ∧ t₁ = t₁')

private theorem definable_exhaustGoodLevel {N : Set ZFSet.{u}} [TransitiveModel N]
    {s F addN5 : ZFSet.{u}} (hsM : s ∈ N) (hFM : F ∈ N) (hAddM : addN5 ∈ N) :
    Definable2 N (exhaustGoodLevel N s F addN5) := by
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  unfold exhaustGoodLevel
  zfdef

/-- Helper: for each `k : ℕ`, there exists `L : ℕ` satisfying `exhaustGoodLevel`. -/
private theorem exhaust_exists_goodLevel {N : Set ZFSet.{u}} [TransitiveModel N]
    {n : ℕ} {s F : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn N rndBinSeqs.{u}) F)
    (hFTree : ∀ k : ℕ, rndIsTree (apply F (zfNat.{u} k))) (k : ℕ) :
    ∃ L : ℕ, exhaustGoodLevel N s F
      (ZFSet.sep (fun pr => ∃ j : ℕ, pr = ZFSet.pair (zfNat.{u} j) (zfNat.{u} (j + n + 5)))
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (zfNat.{u} k) (zfNat.{u} L) := by
  classical
  have hsF := (mem_rndLevel (zfNat_mem_omega n)).mp hs
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hDomS := dom_eq_of_isFunc hsF
  let Tk := rndPrefixTree s ∩ apply F (zfNat.{u} k)
  have hTkTree : rndIsTree Tk := ⟨fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).1).1,
    fun t ht m hm hSub => ZFSet.mem_inter.mpr
      ⟨(rndPrefixTree_isPrunedTree hsB).1.2 t (ZFSet.mem_inter.mp ht).1 m hm hSub,
       (hFTree k).2 t (ZFSet.mem_inter.mp ht).2 m hm hSub⟩⟩
  obtain ⟨L₀, hL₀⟩ := exists_rndDensity_lt (T := Tk) (r := rndMeas Tk + 1 / (2 : ℝ) ^ (k + n + 5))
    (by
      have hP : (0 : ℝ) < 1 / (2 : ℝ) ^ (k + n + 5) := by positivity
      linarith)
  let L := max (max n k) L₀
  refine ⟨L, hDomS.symm ▸ zfNat_subset_iff.mpr (le_trans (le_max_left n k) (le_max_left _ _)),
    zfNat_subset_iff.mpr (le_trans (le_max_right n k) (le_max_left _ _)), fun mW hmW hLm => ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hmW
  have hLmN : L ≤ m := zfNat_subset_iff.mp hLm
  let Diff : Finset (Fin m → Bool) := Finset.univ.filter fun f =>
    s ⊆ rndOfFinBool.{u} f ∧
    restrict (rndOfFinBool.{u} f) (zfNat.{u} L) ∈ apply F (zfNat.{u} k) ∧
    rndOfFinBool.{u} f ∉ apply F (zfNat.{u} k)
  have hDiffBound : 2 ^ (k + n + 5) * Diff.card ≤ 2 ^ m := by
    let pref : (Fin m → Bool) → (Fin L → Bool) := fun f j => f ⟨j.val, lt_of_lt_of_le j.isLt hLmN⟩
    have hPrefEq : ∀ f : Fin m → Bool,
        rndOfFinBool.{u} (pref f) = restrict (rndOfFinBool.{u} f) (zfNat.{u} L) :=
      fun f => (rndOfFinBool_restrict hLmN f).symm
    have hDisj : Disjoint Diff (rndLevelSet Tk m) := by
      rw [Finset.disjoint_left]; intro f hfD hfT
      exact (Finset.mem_filter.mp hfD).2.2.2 (ZFSet.mem_inter.mp (Finset.mem_filter.mp hfT).2).2
    have hUnionSub : Diff ∪ rndLevelSet Tk m ⊆
        Finset.univ.filter (fun f : Fin m → Bool => pref f ∈ rndLevelSet Tk L) := by
      intro f hf
      simp only [Finset.mem_union, Finset.mem_filter, Finset.mem_univ, true_and,
        rndLevelSet, Diff] at hf ⊢
      rw [hPrefEq]
      rcases hf with ⟨hst, hResF, _⟩ | hfT
      · refine ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨hPrefEq f ▸ rndOfFinBool_mem_binSeqs _,
          Or.inr fun z hz => ?_⟩, hResF⟩
        obtain ⟨a, _, b, _, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hz)
        have haL : a ∈ zfNat.{u} L :=
          zfNat_subset_iff.mpr (le_trans (le_max_left n k) (le_max_left _ _))
            (hDomS ▸ mem_dom.mpr ⟨b, hz⟩)
        exact mem_restrict.mpr ⟨hst hz, a, haL, b, rfl⟩
      · exact hTkTree.2 _ hfT (zfNat L) (zfNat_mem_omega L)
          (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ zfNat_subset_iff.mpr hLmN)
    have hFibCard : (Finset.univ.filter (fun f : Fin m → Bool => pref f ∈ rndLevelSet Tk L)).card
        = (rndLevelSet Tk L).card * 2 ^ (m - L) := by
      let S := Finset.univ.filter (fun f : Fin m → Bool => pref f ∈ rndLevelSet Tk L)
      let split : (Fin m → Bool) → (Fin L → Bool) × (Fin (m - L) → Bool) :=
        fun f => (pref f, fun j => f ⟨L + j.val, by omega⟩)
      let join : (Fin L → Bool) × (Fin (m - L) → Bool) → (Fin m → Bool) := fun p i =>
        if h : i.val < L then p.1 ⟨i.val, h⟩ else p.2 ⟨i.val - L, by omega⟩
      have hCardEq : S.card =
          (rndLevelSet Tk L ×ˢ (Finset.univ : Finset (Fin (m - L) → Bool))).card := by
        refine Finset.card_bij (fun f _ => split f) (fun f hf => ?_) (fun f₁ _ f₂ _ hEq => ?_)
          (fun p hp => ?_)
        · exact Finset.mem_product.mpr ⟨(Finset.mem_filter.mp hf).2, Finset.mem_univ _⟩
        · funext i
          by_cases hi : i.val < L
          · exact congrFun (congrArg Prod.fst hEq) ⟨i.val, hi⟩
          · have := congrFun (congrArg Prod.snd hEq) ⟨i.val - L, by omega⟩
            simpa [split, Nat.add_sub_cancel' (not_lt.mp hi)] using this
        · refine ⟨join p, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, ?_⟩
          · have hP : pref (join p) = p.1 := by funext j; simp [pref, join, j.isLt]
            rw [hP]; exact (Finset.mem_product.mp hp).1
          · apply Prod.ext
            · funext j; simp [split, pref, join, j.isLt]
            · funext j; simp [split, join, show ¬ (L + j.val < L) by omega]
      rw [hCardEq, Finset.card_product]; simp [Fintype.card_pi]
    have hCardSum :
        Diff.card + (rndLevelSet Tk m).card ≤ (rndLevelSet Tk L).card * 2 ^ (m - L) := by
      rw [← Finset.card_union_of_disjoint hDisj, ← hFibCard]
      exact Finset.card_le_card hUnionSub
    have hDensL : rndDensity Tk L < rndMeas Tk + 1 / (2 : ℝ) ^ (k + n + 5) :=
      (rndDensity_antitone hTkTree (le_max_right _ _)).trans_lt hL₀
    have hMeasLeM : rndMeas Tk ≤ rndDensity Tk m := rndMeas_le_density Tk m
    have hPowM : (0 : ℝ) < (2 : ℝ) ^ m := by positivity
    have hPowEq : (2 : ℝ) ^ L * (2 : ℝ) ^ (m - L) = (2 : ℝ) ^ m := by
      rw [← pow_add, Nat.add_sub_cancel' hLmN]
    have hCardR : (Diff.card : ℝ) + ((rndLevelSet Tk m).card : ℝ) ≤
        ((rndLevelSet Tk L).card : ℝ) * (2 : ℝ) ^ (m - L) := by exact_mod_cast hCardSum
    have hDivM : (Diff.card : ℝ) / (2 : ℝ) ^ m ≤ rndDensity Tk L - rndDensity Tk m := by
      unfold rndDensity
      have hEqL : ((rndLevelSet Tk L).card : ℝ) / (2 : ℝ) ^ L =
          (((rndLevelSet Tk L).card : ℝ) * (2 : ℝ) ^ (m - L)) / (2 : ℝ) ^ m := by
        rw [← hPowEq]; field_simp
      rw [hEqL, ← sub_div]
      exact div_le_div_of_nonneg_right (by linarith) hPowM.le
    have hDiffLt : (Diff.card : ℝ) / (2 : ℝ) ^ m < 1 / (2 : ℝ) ^ (k + n + 5) := by linarith
    have hRealLe : (2 : ℝ) ^ (k + n + 5) * (Diff.card : ℝ) ≤ (2 : ℝ) ^ m := by
      rw [div_lt_div_iff₀ hPowM (by positivity)] at hDiffLt; linarith
    exact_mod_cast hRealLe
  obtain ⟨g, hgM, hgTot, hgInj⟩ := exists_level_inj_in_model (N := N) hDiffBound
  refine ⟨g, hgM, zfNat (k + n + 5), zfNat_mem_omega _,
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega k, zfNat_mem_omega _⟩, k, rfl⟩,
    fun a haB haD t htB htD hst ⟨r, hrB, hrD, hrt, T, _, hkT, hrT⟩ hNotIn => ?_,
    fun a₁ _ a₂ _ t₁ _ t₁' _ t₂ _ ⟨_, _, rfl, h1⟩ ⟨_, _, rfl, h2⟩ => hgInj a₁ a₂ t₁ t₁' t₂ h1 h2⟩
  have haL : a ∈ rndLevel (zfNat.{u} (k + n + 5)) := by
    obtain ⟨dW, _, haF⟩ := mem_finSeqs.mp haB
    rw [← dom_eq_of_isFunc haF, haD] at haF
    exact (mem_rndLevel (zfNat_mem_omega _)).mpr haF
  have htL : t ∈ rndLevel (zfNat.{u} m) := by
    obtain ⟨dW, _, htF⟩ := mem_finSeqs.mp htB
    rw [← dom_eq_of_isFunc htF, htD] at htF
    exact (mem_rndLevel (zfNat_mem_omega _)).mpr htF
  obtain ⟨f, rfl⟩ := exists_rndOfFinBool ((mem_rndLevel (zfNat_mem_omega m)).mp htL)
  have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
    ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
  have hTEq : T = apply F (zfNat k) := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hkT).symm
  have hResEq : r = restrict (rndOfFinBool.{u} f) (zfNat.{u} L) := by
    ext z; rw [mem_restrict]; constructor
    · intro hz
      obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp hrB
      obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hz)
      exact ⟨hrt hz, x, hrD ▸ mem_dom.mpr ⟨y, hz⟩, y, rfl⟩
    · rintro ⟨hzf, x, hxL, y, rfl⟩
      obtain ⟨y', hy'⟩ := mem_dom.mp (hrD.symm ▸ hxL)
      exact ((isFunction_of_isFunc (rndOfFinBool_isFunc f)).2 x y y' hzf (hrt hy')) ▸ hy'
  have hfDiff : f ∈ Diff := Finset.mem_filter.mpr ⟨Finset.mem_univ f, hst,
    hResEq ▸ hTEq ▸ hrT, hNotIn (apply F (zfNat k)) (mem_ran.mpr ⟨_, hPairF⟩) hPairF⟩
  obtain ⟨t₂, ht₂L, hgt₂⟩ := hgTot a haL f hfDiff
  exact ⟨t₂, mem_rndLevel_mem_binSeqs ht₂L, mem_rndLevel_dom ht₂L,
    ZFSet.pair a (rndOfFinBool f), ZFSet.pair_mem_prod.mpr ⟨haB, htB⟩, rfl, hgt₂⟩

/-- Helper: `rndMeas Q ≥ (1 / 8) * (1 / 2^n)` for the constructed avoiding tree `Q`. -/
private theorem exhaust_Q_meas_ge {N : Set ZFSet.{u}} [TransitiveModel N]
    {n : ℕ} {s F LFunc Q : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn N rndBinSeqs.{u}) F)
    (hFTree : ∀ k : ℕ, rndIsTree (apply F (zfNat.{u} k)))
    (hNo : ∀ K₀ : ℕ, rndMeas (rndPrefixTree s ∩
      ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} K₀, t ∈ apply F j) rndBinSeqs.{u}) ≤
      (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n))
    (Lk : ℕ → ℕ)
    (hLkMem : ∀ k : ℕ, ZFSet.pair (zfNat.{u} k) (zfNat.{u} (Lk k)) ∈ LFunc)
    (hLkGood : ∀ k : ℕ, exhaustGoodLevel N s F
      (ZFSet.sep (fun pr => ∃ j : ℕ, pr = ZFSet.pair (zfNat.{u} j) (zfNat.{u} (j + n + 5)))
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))
      (zfNat.{u} k) (zfNat.{u} (Lk k)))
    (hLkUnique : ∀ k : ℕ, ∀ L : ZFSet.{u},
      ZFSet.pair (zfNat.{u} k) L ∈ LFunc → L = zfNat.{u} (Lk k))
    (hQDef : Q = ZFSet.sep (fun t => t ∈ rndPrefixTree s ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u}, ZFSet.pair k L ∈ LFunc → L ⊆ dom t →
        ∀ r ∈ rndBinSeqs.{u}, dom r = L → r ⊆ t →
          ∀ T ∈ ran F, ZFSet.pair k T ∈ F → r ∉ T) rndBinSeqs.{u}) :
    (1 / 8 : ℝ) * (1 / (2 : ℝ) ^ n) ≤ rndMeas Q := by
  classical
  have hsB := mem_rndLevel_mem_binSeqs hs
  rw [le_rndMeas_iff]; intro m
  let Qm := ZFSet.sep (fun t => t ∈ rndPrefixTree s ∧
      ∀ k : ℕ, k ≤ m → zfNat.{u} (Lk k) ⊆ dom t →
        restrict t (zfNat.{u} (Lk k)) ∉ apply F (zfNat.{u} k)) rndBinSeqs.{u}
  have hQmTree : rndIsTree Qm := by
    refine ⟨fun t ht => (ZFSet.mem_sep.mp ht).1, fun t ht d hd hSub => ?_⟩
    obtain ⟨_, htCyl, htAv⟩ := ZFSet.mem_sep.mp ht
    have hResCyl := (rndPrefixTree_isPrunedTree hsB).1.2 t htCyl d hd hSub
    refine ZFSet.mem_sep.mpr ⟨(rndPrefixTree_isPrunedTree hsB).1.1 hResCyl, hResCyl,
      fun k hkm hLkD => ?_⟩
    rw [dom_restrict] at hLkD
    have hLkSubD : zfNat.{u} (Lk k) ⊆ d := fun _ hx ↦ (ZFSet.mem_inter.mp (hLkD hx)).2
    rw [restrict_restrict_of_subset hLkSubD]
    exact htAv k hkm (fun _ hx ↦ hSub (hLkSubD hx))
  have hEqLevel : rndLevelSet Q m = rndLevelSet Qm m := by
    ext f; simp only [rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and,
      hQDef, Qm, ZFSet.mem_sep]
    refine ⟨fun ⟨hfB, hfCyl, hfAv⟩ => ⟨hfB, hfCyl, fun k _ hLkD => ?_⟩,
      fun ⟨hfB, hfCyl, hfAv⟩ =>
        ⟨hfB, hfCyl, fun kW hkW LW hLW hkL hLD r hrB hrD hrSub T _ hkT => ?_⟩⟩
    · have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
      have hResB := (rndPrefixTree_isPrunedTree hsB).1.1
        ((rndPrefixTree_isPrunedTree hsB).1.2 _ hfCyl (zfNat (Lk k)) (zfNat_mem_omega _) hLkD)
      have hResD : dom (restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k))) = zfNat.{u} (Lk k) := by
        ext x; rw [mem_dom]; constructor
        · rintro ⟨y, hy⟩; obtain ⟨_, a, ha, b, hP⟩ := mem_restrict.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact ha
        · intro hx; obtain ⟨y, hy⟩ := mem_dom.mp (hLkD hx)
          exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩⟩
      exact hfAv (zfNat k) (zfNat_mem_omega k) (zfNat (Lk k)) (zfNat_mem_omega _) (hLkMem k)
        hLkD _ hResB hResD (fun _ hz => (mem_restrict.mp hz).1)
        (apply F (zfNat k)) (mem_ran.mpr ⟨_, hPairF⟩) hPairF
    · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkW
      have hLEq := hLkUnique k LW hkL; subst hLEq
      have hTEq : T = apply F (zfNat k) := (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hkT).symm
      have hLkLeM : Lk k ≤ m :=
        zfNat_subset_iff.mp (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ hLD)
      have hKLeLk : k ≤ Lk k := zfNat_subset_iff.mp (hLkGood k).2.1
      have hrEq : r = restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k)) := by
        ext z; rw [mem_restrict]; constructor
        · intro hz
          obtain ⟨_, _, hrF⟩ := mem_finSeqs.mp hrB
          obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hrF.1 hz)
          exact ⟨hrSub hz, x, hrD ▸ mem_dom.mpr ⟨y, hz⟩, y, rfl⟩
        · rintro ⟨hzf, x, hxL, y, rfl⟩
          obtain ⟨y', hy'⟩ := mem_dom.mp (hrD.symm ▸ hxL)
          exact ((isFunction_of_isFunc (rndOfFinBool_isFunc f)).2 x y y' hzf (hrSub hy')) ▸ hy'
      rw [hTEq, hrEq]; exact hfAv k (le_trans hKLeLk hLkLeM) hLD
  let Um := rndPrefixTree s ∩
    ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} (m + 1), t ∈ apply F j) rndBinSeqs.{u}
  have hUmTree : rndIsTree Um := ⟨fun t ht => (ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).1).1,
    fun t ht d hd hSub => ZFSet.mem_inter.mpr
      ⟨(rndPrefixTree_isPrunedTree hsB).1.2 t (ZFSet.mem_inter.mp ht).1 d hd hSub,
       let ⟨_, j, hj, htFj⟩ := ZFSet.mem_sep.mp (ZFSet.mem_inter.mp ht).2
       let ⟨k, hkEq⟩ := mem_omega_iff.mp
         (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hj)
       ZFSet.mem_sep.mpr ⟨(rndPrefixTree_isPrunedTree hsB).1.1
         ((rndPrefixTree_isPrunedTree hsB).1.2 t (ZFSet.mem_inter.mp ht).1 d hd hSub),
         j, hj, hkEq ▸ (hFTree k).2 t (hkEq ▸ htFj) d hd hSub⟩⟩⟩
  have hUmLe : rndMeas Um ≤ (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) :=
    hNo (m + 1)
  obtain ⟨M₀, hM₀⟩ := exists_rndDensity_lt (T := Um) (r := (13 / 16 : ℝ) * (1 / (2 : ℝ) ^ n))
    (by have hP : (0 : ℝ) < 1 / (2 : ℝ) ^ n := by positivity
        linarith)
  let M := max (max (max m n) ((Finset.range (m + 1)).sup Lk)) M₀
  have hLeM : m ≤ M := le_trans (le_max_left m n) (le_trans (le_max_left _ _) (le_max_left _ _))
  have hNLeM : n ≤ M := le_trans (le_max_right m n) (le_trans (le_max_left _ _) (le_max_left _ _))
  have hDensGe : rndDensity Qm M ≤ rndDensity Q m := by
    have hEq : rndDensity Q m = rndDensity Qm m := by unfold rndDensity; rw [hEqLevel]
    rw [hEq]; exact rndDensity_antitone hQmTree hLeM
  let DiffK : ℕ → Finset (Fin M → Bool) := fun k => Finset.univ.filter fun f =>
    s ⊆ rndOfFinBool.{u} f ∧
    restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k)) ∈ apply F (zfNat.{u} k) ∧
    rndOfFinBool.{u} f ∉ apply F (zfNat.{u} k)
  have hCoverCyl : rndLevelSet (rndPrefixTree s) M ⊆
      rndLevelSet Qm M ∪ (rndLevelSet Um M ∪ (Finset.range (m + 1)).biUnion DiffK) := by
    intro f hf; simp only [Finset.mem_union, Finset.mem_biUnion, Finset.mem_range]
    by_cases hfQ : f ∈ rndLevelSet Qm M
    · exact Or.inl hfQ
    · right
      have hfCyl : rndOfFinBool.{u} f ∈ rndPrefixTree s := (Finset.mem_filter.mp hf).2
      have hNotAv : ¬ ∀ k : ℕ, k ≤ m → zfNat.{u} (Lk k) ⊆ dom (rndOfFinBool.{u} f) →
          restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k)) ∉ apply F (zfNat.{u} k) :=
        fun hAv => hfQ (Finset.mem_filter.mpr ⟨Finset.mem_univ f,
          ZFSet.mem_sep.mpr ⟨rndOfFinBool_mem_binSeqs f, hfCyl, hAv⟩⟩)
      push Not at hNotAv
      obtain ⟨k, hkm, _, hResIn⟩ := hNotAv
      by_cases hfFk : rndOfFinBool.{u} f ∈ apply F (zfNat.{u} k)
      · exact Or.inl (Finset.mem_filter.mpr ⟨Finset.mem_univ f, ZFSet.mem_inter.mpr ⟨hfCyl,
          ZFSet.mem_sep.mpr ⟨rndOfFinBool_mem_binSeqs f, zfNat k,
            zfNat_mem_iff.mpr (Nat.lt_succ_of_le hkm), hfFk⟩⟩⟩)
      · exact Or.inr ⟨k, Nat.lt_succ_of_le hkm, Finset.mem_filter.mpr
          ⟨Finset.mem_univ f, cyl_sub_of_mem_ge hs hNLeM hfCyl, hResIn, hfFk⟩⟩
  have hDiffKBound : ∀ k ∈ Finset.range (m + 1),
      ((DiffK k).card : ℝ) / (2 : ℝ) ^ M ≤ 1 / (2 : ℝ) ^ (k + n + 5) := by
    intro k hk
    have hLkLeM : Lk k ≤ M :=
      le_trans (Finset.le_sup (f := Lk) hk) (le_trans (le_max_right _ _) (le_max_left _ _))
    obtain ⟨g, _, d, _, hkdAdd, hgTot, hgInj⟩ :=
      (hLkGood k).2.2 (zfNat M) (zfNat_mem_omega M) (zfNat_subset_iff.mpr hLkLeM)
    have hdEq : d = zfNat.{u} (k + n + 5) := by
      obtain ⟨_, k', hEqP⟩ := ZFSet.mem_sep.mp hkdAdd
      obtain ⟨hk', hd'⟩ := ZFSet.pair_inj.mp hEqP
      have hkk' : k = k' := zfNat_injective hk'; subst hkk'; exact hd'
    subst hdEq
    have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
      ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
    have hCardLe := card_le_div_pow_of_level_inj (d := k + n + 5) (m := M) (A := DiffK k) (g := g)
      (fun a ha f hfD => by
        obtain ⟨hst, hResIn, hNotIn⟩ := (Finset.mem_filter.mp hfD).2
        have hResD : dom (restrict (rndOfFinBool.{u} f) (zfNat.{u} (Lk k))) = zfNat.{u} (Lk k) := by
          ext x; rw [mem_dom]; constructor
          · rintro ⟨y, hy⟩; obtain ⟨_, a, ha, b, hP⟩ := mem_restrict.mp hy
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP; exact ha
          · intro hx
            obtain ⟨y, hy⟩ := mem_dom.mp
              (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ zfNat_subset_iff.mpr hLkLeM hx)
            exact ⟨y, mem_restrict.mpr ⟨hy, x, hx, y, rfl⟩⟩
        obtain ⟨t₂, ht₂B, ht₂D, _, _, rfl, hgt₂⟩ := hgTot a (mem_rndLevel_mem_binSeqs ha)
          (mem_rndLevel_dom ha) (rndOfFinBool f) (rndOfFinBool_mem_binSeqs f)
          (dom_eq_of_isFunc (rndOfFinBool_isFunc f)) hst
          ⟨_, (hFTree k).1 hResIn, hResD, fun _ hz => (mem_restrict.mp hz).1,
            apply F (zfNat k), mem_ran.mpr ⟨_, hPairF⟩, hPairF, hResIn⟩
          (fun T _ hkT => (apply_eq_of_mem (isFunction_of_isFunc hFFunc) hkT).symm ▸ hNotIn)
        obtain ⟨_, _, ht₂F⟩ := mem_finSeqs.mp ht₂B
        rw [← dom_eq_of_isFunc ht₂F, ht₂D] at ht₂F
        exact ⟨t₂, (mem_rndLevel (zfNat_mem_omega M)).mpr ht₂F, hgt₂⟩)
      (fun a₁ ha₁ a₂ ha₂ f₁ f₂ t ht h1 h2 =>
        hgInj a₁ ha₁ a₂ ha₂ (rndOfFinBool f₁) (rndOfFinBool_mem_binSeqs f₁)
          (rndOfFinBool f₂) (rndOfFinBool_mem_binSeqs f₂) t ht
          ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha₁, rndOfFinBool_mem_binSeqs f₁⟩, rfl, h1⟩
          ⟨_, ZFSet.pair_mem_prod.mpr ⟨ha₂, rndOfFinBool_mem_binSeqs f₂⟩, rfl, h2⟩)
    have hPowM : (0 : ℝ) < (2 : ℝ) ^ M := by positivity
    rw [div_le_div_iff₀ hPowM (by positivity)]; linarith
  have hGeom : ∑ k ∈ Finset.range (m + 1), (1 : ℝ) / (2 : ℝ) ^ (k + n + 5) ≤
      (1 / 16 : ℝ) * (1 / (2 : ℝ) ^ n) := by
    have hRewrite : ∀ k : ℕ, (1 : ℝ) / (2 : ℝ) ^ (k + n + 5) =
        ((1 / 32 : ℝ) * (1 / (2 : ℝ) ^ n)) * (1 / 2 : ℝ) ^ k := fun k => by
      rw [show k + n + 5 = k + (n + 5) by omega, pow_add, pow_add, one_div_pow]; ring
    simp_rw [hRewrite, ← Finset.mul_sum]
    have hFacPos : (0 : ℝ) ≤ (1 / 32 : ℝ) * (1 / (2 : ℝ) ^ n) := by positivity
    nlinarith [half_geom_sum_le m]
  have hCylDensGe : 1 / (2 : ℝ) ^ n ≤ rndDensity (rndPrefixTree s) M := by
    have hEq := rndMeas_rndPrefixTree hs
    exact hEq ▸ rndMeas_le_density (rndPrefixTree s) M
  have hUmDens : rndDensity Um M < (13 / 16 : ℝ) * (1 / (2 : ℝ) ^ n) :=
    (rndDensity_antitone hUmTree (le_max_right _ _)).trans_lt hM₀
  have hCardSum : (rndLevelSet (rndPrefixTree s) M).card ≤
      (rndLevelSet Qm M).card + (rndLevelSet Um M).card +
        ∑ k ∈ Finset.range (m + 1), (DiffK k).card := by
    have h1 := Finset.card_le_card hCoverCyl
    have h2 := Finset.card_union_le (rndLevelSet Qm M)
      (rndLevelSet Um M ∪ (Finset.range (m + 1)).biUnion DiffK)
    have h3 := Finset.card_union_le (rndLevelSet Um M) ((Finset.range (m + 1)).biUnion DiffK)
    have h4 := Finset.card_biUnion_le (s := Finset.range (m + 1)) (t := DiffK)
    omega
  have hDensIneq : rndDensity (rndPrefixTree s) M ≤
      rndDensity Qm M + rndDensity Um M +
        ∑ k ∈ Finset.range (m + 1), ((DiffK k).card : ℝ) / (2 : ℝ) ^ M := by
    unfold rndDensity; rw [← Finset.sum_div, ← add_div, ← add_div]
    exact div_le_div_of_nonneg_right (by exact_mod_cast hCardSum) (by positivity)
  have hSumLe := Finset.sum_le_sum hDiffKBound
  linarith

/-- **Random-Algebra Finite Exhaustion (`rnd_predense_exhaust_cyl`)**: in any transitive model `N`,
if `s ∈ rndLevel n` and `F : ω → 𝒫^N(2^{<ω})` is a sequence of binary trees in `N` that is predense
below `rndPrefixTree s`, then there exists `K₀ : ℕ` such that
`(3 / 4) * (1 / 2^n) < rndMeas (rndPrefixTree s ∩ ⋃_{k < K₀} F(k))`. -/
theorem rnd_predense_exhaust_cyl {N : Set ZFSet.{u}} [TransitiveModel N]
    {n : ℕ} {s F : ZFSet.{u}} (hs : s ∈ rndLevel (zfNat.{u} n))
    (hFM : F ∈ N)
    (hFFunc : ZFSet.IsFunc ZFSet.omega.{u} (TransitiveModel.powersetIn N rndBinSeqs.{u}) F)
    (hFTree : ∀ k : ℕ, rndIsTree (apply F (zfNat.{u} k)))
    (hPred : ∀ Q ∈ N, rndIsPrunedTree Q → 0 < rndMeas Q → Q ⊆ rndPrefixTree s →
      ∃ k : ℕ, 0 < rndMeas (Q ∩ apply F (zfNat.{u} k))) :
    ∃ K₀ : ℕ, (3 / 4 : ℝ) * (1 / (2 : ℝ) ^ n) <
      rndMeas (rndPrefixTree s ∩
        ZFSet.sep (fun t => ∃ j ∈ zfNat.{u} K₀, t ∈ apply F j) rndBinSeqs.{u}) := by
  classical
  by_contra hNo; push Not at hNo
  have hTrans := TransitiveModel.trans (M := N)
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hB : rndBinSeqs.{u} ∈ N := rndBinSeqs_mem
  have hsB := mem_rndLevel_mem_binSeqs hs
  have hsM : s ∈ N := hTrans hB hsB
  let addN5 := ZFSet.sep (fun pr => ∃ k : ℕ, pr = ZFSet.pair (zfNat.{u} k) (zfNat.{u} (k + n + 5)))
    (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hAddM : addN5 ∈ N := exhaust_addN5_mem n
  have hGoodDef := definable_exhaustGoodLevel hsM hFM hAddM
  have hExGood : ∀ k ∈ ZFSet.omega, ∃ L ∈ ZFSet.omega, exhaustGoodLevel N s F addN5 k L := by
    intro k hk
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨L, hL⟩ := exhaust_exists_goodLevel hs hFFunc hFTree i
    exact ⟨_, zfNat_mem_omega L, hL⟩
  obtain ⟨LFunc, hLFuncM, hLf, hgood⟩ := exists_selector_of_definable hW hW hGoodDef hExGood
  have hExLk (k : ℕ) : ∃ L : ℕ, apply LFunc (zfNat k) = zfNat L :=
    mem_omega_iff.mp (apply_mem_codomain hLf (zfNat_mem_omega k))
  choose Lk hLk using hExLk
  have hLkMem (k : ℕ) : ZFSet.pair (zfNat.{u} k) (zfNat.{u} (Lk k)) ∈ LFunc := by
    rw [← hLk]
    exact pair_apply_mem (isFunction_of_isFunc hLf)
      ((dom_eq_of_isFunc hLf).symm ▸ zfNat_mem_omega k)
  have hLkGood (k : ℕ) : exhaustGoodLevel N s F addN5 (zfNat k) (zfNat (Lk k)) :=
    hLk k ▸ hgood _ (zfNat_mem_omega k)
  have hLkUnique (k : ℕ) (L : ZFSet.{u}) (h : ZFSet.pair (zfNat k) L ∈ LFunc) :
      L = zfNat (Lk k) := (isFunction_of_isFunc hLf).2 _ _ _ h (hLkMem k)
  let Q := ZFSet.sep (fun t => t ∈ rndPrefixTree s ∧
      ∀ k ∈ ZFSet.omega.{u}, ∀ L ∈ ZFSet.omega.{u}, ZFSet.pair k L ∈ LFunc → L ⊆ dom t →
        ∀ r ∈ rndBinSeqs.{u}, dom r = L → r ⊆ t →
          ∀ T ∈ ran F, ZFSet.pair k T ∈ F → r ∉ T) rndBinSeqs.{u}
  have hQM : Q ∈ N := by
    have hCylM : rndPrefixTree s ∈ N := rndPrefixTree_mem hsM
    exact TransitiveModel.sep_mem_of_definable (by zfdef) hB
  have hQSub : Q ⊆ rndPrefixTree s := fun t ht => (ZFSet.mem_sep.mp ht).2.1
  have hQTree : rndIsTree Q := by
    refine ⟨fun t ht => (ZFSet.mem_sep.mp ht).1, fun t ht m hm hSub => ?_⟩
    obtain ⟨_, htCyl, htAvoid⟩ := ZFSet.mem_sep.mp ht
    have hResCyl := (rndPrefixTree_isPrunedTree hsB).1.2 t htCyl m hm hSub
    refine ZFSet.mem_sep.mpr ⟨(rndPrefixTree_isPrunedTree hsB).1.1 hResCyl, hResCyl,
      fun k hkW L hLW hkL hLDom r hrB hrD hrSub T hTR hkT hrT => ?_⟩
    rw [dom_restrict] at hLDom
    exact htAvoid k hkW L hLW hkL (fun _ hx ↦ (ZFSet.mem_inter.mp (hLDom hx)).1)
      r hrB hrD (fun z hz ↦ (mem_restrict.mp (hrSub hz)).1) T hTR hkT hrT
  have hQDisj : ∀ k : ℕ, rndMeas (Q ∩ apply F (zfNat.{u} k)) = 0 := by
    intro k
    refine le_antisymm ?_ (rndMeas_nonneg _)
    have hD := rndMeas_le_density (Q ∩ apply F (zfNat.{u} k)) (Lk k)
    have hC0 : (rndLevelSet (Q ∩ apply F (zfNat.{u} k)) (Lk k)).card = 0 := by
      rw [Finset.card_eq_zero, Finset.eq_empty_iff_forall_notMem]
      intro f hf
      simp only [rndLevelSet, Finset.mem_filter, Finset.mem_univ, true_and, ZFSet.mem_inter] at hf
      have hPairF := pair_apply_mem (isFunction_of_isFunc hFFunc)
        ((dom_eq_of_isFunc hFFunc).symm ▸ zfNat_mem_omega k)
      exact (ZFSet.mem_sep.mp hf.1).2.2 (zfNat k) (zfNat_mem_omega k) (zfNat (Lk k))
        (zfNat_mem_omega (Lk k)) (hLkMem k)
        (dom_eq_of_isFunc (rndOfFinBool_isFunc f) ▸ fun _ h => h)
        (rndOfFinBool f) (rndOfFinBool_mem_binSeqs f)
        (dom_eq_of_isFunc (rndOfFinBool_isFunc f)) (fun _ h => h)
        (apply F (zfNat k)) (mem_ran.mpr ⟨_, hPairF⟩) hPairF hf.2
    unfold rndDensity at hD; rw [hC0] at hD; norm_num at hD; exact hD
  have hQPos := exhaust_Q_meas_ge hs hFFunc hFTree hNo Lk hLkMem hLkGood hLkUnique rfl
  let Q' := rndPrune Q
  have hQ'M : Q' ∈ N := rndPrune_mem hQM
  have hQ'Meas : rndMeas Q' = rndMeas Q := by
    exact rndMeas_rndPrune hQTree
  have hQ'Pos : 0 < rndMeas Q' := by
    rw [hQ'Meas]; have h8 : (0 : ℝ) < (1 / 8 : ℝ) * (1 / (2 : ℝ) ^ n) := by positivity
    linarith
  have hQ'Pruned : rndIsPrunedTree Q' :=
    rndPrune_isPrunedTree_of_pos hQTree (by rw [← hQ'Meas]; exact hQ'Pos)
  have hQ'SubQ : Q' ⊆ Q := ZFSet.sep_subset
  obtain ⟨k, hkPos⟩ := hPred Q' hQ'M hQ'Pruned hQ'Pos (fun t ht => hQSub (hQ'SubQ ht))
  have hLe : rndMeas (Q' ∩ apply F (zfNat.{u} k)) ≤ rndMeas (Q ∩ apply F (zfNat.{u} k)) :=
    rndMeas_mono (fun t ht => ZFSet.mem_inter.mpr ⟨hQ'SubQ (ZFSet.mem_inter.mp ht).1,
      (ZFSet.mem_inter.mp ht).2⟩)
  rw [hQDisj k] at hLe; linarith

end TopologyByExample.Forcing
