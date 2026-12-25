/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.TreeStep
public import TopologyByExample.Forcing.CaptureWideModels.FanLiftStep
public import TopologyByExample.Forcing.CaptureTheta.DetCodeSubst
public import TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# Successor step adapters for `ReadTableTower`

We wire the three successor constructors of `ReadTableTower` directly to
our wide model dichotomy (`TreeStep`) and stage-serving (`WidePresent`):

1. `hasCCC_prod_quotient_of_prod_pos`: for any `T : ReadTableTower M X`,
   any `T.order 0`-generic `G₀`, any `n : ℕ`, and any forcing poset
   `P : ForcingPoset M[G₀].carrier`, `HasCCC M[G₀] (P × C_n)` implies
   `HasCCC M[G₀] (P × (T.order n / G₀))` via `T.read_tab`,
   `T.code_nonpos_false`, and `T.code_pos_mem_quotient`.
2. `hasCCC_lift_of_prod_ccc`: if `HasCCC M[G₀] (P × Q)` and `Q` has a
   generic `K`, then `P.lift` preserves `HasCCC` in `M[G₀][K]`.
3. `readTableTower_case1_tree_step`: lifts `T : ReadTableTower M X` across
   any Case 1 `Tall` tree `(Ω, π)` in `M[G₀]` (where every `H.poset × C_n`
   is ccc) using `ReadTableTower.tree_step`.
4. `readTableTower_case2_borel_step`: lifts `T : ReadTableTower M X` across
   any Case 2 witness `(l, q₀)` via `ReadTableTower.shift_borel`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide
open CaptureBranch CaptureBorelStep CaptureTheta CaptureIteration

variable {M : CTM.{u}} {X Ω π : ZFSet.{u}}

/-! ### 1. Helpers -/

/-- Helper: transport `HasCCC` across `V₁ = V₂` and equal poset carriers/orders. -/
private theorem hasCCC_cast_ext {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
    (h : V₁ = V₂) {P₁ : ForcingPoset V₁} {P₂ : ForcingPoset V₂}
    (hP : P₁.P = P₂.P ∧ P₁.le = P₂.le) (hc : HasCCC V₁ P₁) : HasCCC V₂ P₂ := by
  subst h
  intro A hA hanti
  have hle_iff : ∀ a b, P₂.Le a b ↔ P₁.Le a b := fun a b ↦ by
    unfold ForcingPoset.Le; rw [hP.2]
  exact hc A hA ⟨fun p hp ↦ hP.1.symm ▸ hanti.1 hp,
    fun p hp q hq hne ⟨r, hr, hrp, hrq⟩ ↦ hanti.2 p hp q hq hne
      ⟨r, hP.1 ▸ hr, (hle_iff r p).mpr hrp, (hle_iff r q).mpr hrq⟩⟩

/-- Helper: `dropFirst 0 n z = z` on Cantor `n`-tuples. -/
private theorem dropFirst_zero_tsa {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} {z : ZFSet.{u}}
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (0 + n))) :
    dropFirst 0 n z = z := by
  have hnw : zfNat.{u} n ∈ ZFSet.omega.{u} := zfNat_mem_omega n
  have hz' : z ∈ tuples W (cantorRealsIn W) (zfNat n) := by simpa [Nat.zero_add] using hz
  have hzf := (mem_tuples cantorRealsIn_mem hnw).mp hz'
  have hdf := (mem_tuples cantorRealsIn_mem hnw).mp (dropFirst_mem_tuples cantorRealsIn_mem hz)
  refine func_ext hdf hzf fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  simpa [Nat.zero_add] using apply_dropFirst (l := 0) (n := n) (i := j)

/-- Helper: `pairInterCode W n C₁ C₂ ∈ W`. -/
private theorem pairInterCode_mem_tsa {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {C₁ C₂ : ZFSet.{u}} (hC₁ : C₁ ∈ W) (hC₂ : C₂ ∈ W) :
    pairInterCode W n C₁ C₂ ∈ W := by
  have hω : ZFSet.omega.{u} ∈ W := omega_mem
  have h0W : zfNat.{u} 0 ∈ W := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have hnW : zfNat.{u} n ∈ W := TransitiveModel.trans hω (zfNat_mem_omega n)
  have hcb : codeBase.{u} (zfNat n) ∈ W := codeBase_mem hnW
  have hpcb : powersetIn W (codeBase (zfNat n)) ∈ W := powersetIn_mem hcb
  have _ : negCode C₁ ∈ W := negCode_mem hC₁
  have _ : negCode C₂ ∈ W := negCode_mem hC₂
  exact negCode_mem (unionCode_mem n (pairSep_mem (by zfdef) hω hpcb))

/-- Helper: `isCountableIn` pulls back along any internal injection. -/
private theorem isCountableIn_of_inj {W : Set ZFSet.{u}} [TransitiveModel W]
    {A B f : ZFSet.{u}} (hA : A ∈ W) (hB : B ∈ W) (hf : f ∈ W)
    (hinj : IsInjection A B f) (hc : IsCountableIn W B) : IsCountableIn W A :=
  isCountableIn_of_hasInjectionIn hA hB ⟨f, hf, hinj⟩ hc

/-- Helper: `range` of an internal function from a countable set is countable. -/
private theorem ran_countable_tsa {W : Set ZFSet.{u}} [TransitiveModel W]
    {A B f : ZFSet.{u}} (hA : A ∈ W) (hf : f ∈ W) (hfunc : ZFSet.IsFunc A B f)
    (hc : IsCountableIn W A) : IsCountableIn W (ran f) :=
  countable_range hA hc hf hfunc

/-- Every `n`-tuple space over an uncountable set `X` is positive. -/
theorem positive_tuples_of_uncountable {W : Set ZFSet.{u}} [TransitiveModel W]
    (hXW : X ∈ W) (hunc : ¬ IsCountableIn W X) (n : ℕ) :
    Positive W X (zfNat n) (tuples W X (zfNat n)) := by
  intro D hDm hDX hDc
  have hpick : ∀ k : ℕ, ∃ t ∈ tuples W X (zfNat k),
      Distinct (zfNat k) t ∧ CaptureVertices.Avoids (zfNat k) t D := by
    intro k
    induction k with
    | zero =>
      refine ⟨∅, (mem_tuples hXW (zfNat_mem_omega 0)).mpr
        ⟨ZFSet.empty_subset _, fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩,
        fun i hi _ _ _ ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
        fun i hi _ ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
    | succ k ih =>
      obtain ⟨t, ht, htd, hta⟩ := ih
      have htf := (mem_tuples hXW (zfNat_mem_omega k)).mp ht
      have hkw : zfNat.{u} k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
      have hkW : zfNat.{u} k ∈ W := TransitiveModel.trans omega_mem hkw
      have htm : t ∈ W := TransitiveModel.trans (tuples_mem _ hXW _ hkW) ht
      have hrm : ran t ∈ W := ran_mem htm
      have hrc : IsCountableIn W (ran t) :=
        countable_range hkW
          (isCountableIn_of_subset hkW omega_mem
            (fun _ h ↦ isOrdinal_omega.isTransitive _ hkw h) isCountableIn_omega) htm htf
      have huc : IsCountableIn W (D ∪ ran t) :=
        isCountableIn_union hDm hrm hDc hrc
      obtain ⟨x, hxX, hxno⟩ : ∃ x ∈ X, x ∉ D ∪ ran t := by
        by_contra hall; push Not at hall
        exact hunc (isCountableIn_of_subset hXW (union_mem hDm hrm) hall huc)
      have hxD : x ∉ D := fun h ↦ hxno (ZFSet.mem_union.mpr (.inl h))
      have hxR : x ∉ ran t := fun h ↦ hxno (ZFSet.mem_union.mpr (.inr h))
      let t' := insert (ZFSet.pair (zfNat k) x) t
      have hsucc : zfNat.{u} (k + 1) = insert (zfNat k) (zfNat k) := rfl
      have hmem_succ : zfNat.{u} k ∈ zfNat.{u} (k + 1) := ZFSet.mem_insert _ _
      have ht'f : ZFSet.IsFunc (zfNat (k + 1)) X t' := by
        refine ⟨fun z hz ↦ ?_, fun a ha ↦ ?_⟩
        · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz
          · exact ZFSet.pair_mem_prod.mpr ⟨hmem_succ, hxX⟩
          · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hsucc ▸ ZFSet.mem_insert_of_mem _ ha, hb⟩
        · rw [hsucc] at ha
          rcases ZFSet.mem_insert_iff.mp ha with rfl | hak
          · refine ⟨x, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hy with hy | hy
            · exact (ZFSet.pair_inj.mp hy).2
            · exact (ZFSet.mem_irrefl (zfNat k) (ZFSet.pair_mem_prod.mp (htf.1 hy)).1).elim
          · obtain ⟨y, hy, hu⟩ := htf.2 a hak
            refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
            rcases ZFSet.mem_insert_iff.mp hy' with hy' | hy'
            · exact (ZFSet.mem_irrefl (zfNat k) ((ZFSet.pair_inj.mp hy').1 ▸ hak)).elim
            · exact hu y' hy'
      refine ⟨t', (mem_tuples hXW (zfNat_mem_omega (k + 1))).mpr ht'f, ?_, ?_⟩
      · intro i hi j hj heq
        rw [hsucc] at hi hj
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi' <;>
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hj'
        · rfl
        · exfalso
          have h1 : apply t' (zfNat k) = x :=
            apply_eq_of_mem (isFunction_of_isFunc ht'f) (ZFSet.mem_insert _ _)
          have h2 := pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hj')
          have h3 : apply t' j = apply t j :=
            apply_eq_of_mem (isFunction_of_isFunc ht'f) (ZFSet.mem_insert_of_mem _ h2)
          exact hxR (mem_ran.mpr ⟨j, (h1.symm.trans (heq.trans h3)) ▸ h2⟩)
        · exfalso
          have h1 : apply t' (zfNat k) = x :=
            apply_eq_of_mem (isFunction_of_isFunc ht'f) (ZFSet.mem_insert _ _)
          have h2 := pair_apply_mem (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hi')
          have h3 : apply t' i = apply t i :=
            apply_eq_of_mem (isFunction_of_isFunc ht'f) (ZFSet.mem_insert_of_mem _ h2)
          exact hxR (mem_ran.mpr ⟨i, (h1.symm.trans (heq.symm.trans h3)) ▸ h2⟩)
        · have h2i : apply t' i = apply t i := apply_eq_of_mem (isFunction_of_isFunc ht'f)
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem (isFunction_of_isFunc htf)
              ((dom_eq_of_isFunc htf).symm ▸ hi')))
          have h2j : apply t' j = apply t j := apply_eq_of_mem (isFunction_of_isFunc ht'f)
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem (isFunction_of_isFunc htf)
              ((dom_eq_of_isFunc htf).symm ▸ hj')))
          exact htd i hi' j hj' (h2i.symm.trans (heq.trans h2j))
      · intro i hi
        rw [hsucc] at hi
        rcases ZFSet.mem_insert_iff.mp hi with rfl | hi'
        · rwa [apply_eq_of_mem (isFunction_of_isFunc ht'f) (ZFSet.mem_insert _ _)]
        · have h2i : apply t' i = apply t i := apply_eq_of_mem (isFunction_of_isFunc ht'f)
            (ZFSet.mem_insert_of_mem _ (pair_apply_mem (isFunction_of_isFunc htf)
              ((dom_eq_of_isFunc htf).symm ▸ hi')))
          rw [h2i]; exact hta i hi'
  obtain ⟨t, ht, htd, hta⟩ := hpick n
  exact ⟨t, ht, htd, hta, ht⟩

/-! ### 2. Product ccc transfers from `C_n` to `T.order n / G₀` -/

set_option linter.longDeclaration false in
/-- For a `ReadTableTower M X`, `HasCCC M[G₀] (P × C_n)` implies
`HasCCC M[G₀] (P × (T.order n / G₀))`. -/
theorem hasCCC_prod_quotient_of_prod_pos (T : ReadTableTower M X)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀) (n : ℕ)
    (hk : Positive (M.extend (T.order 0) hG₀).carrier X (zfNat n)
      (tuples (M.extend (T.order 0) hG₀).carrier X (zfNat n)))
    (P : ForcingPoset (M.extend (T.order 0) hG₀).carrier)
    (hccc : HasCCC (M.extend (T.order 0) hG₀).carrier
      (b3ProdPoset P (positiveOrder (subset_genericExtension _ hG₀.one_mem T.X_mem)
        (TransitiveModel.trans omega_mem (zfNat_mem_omega n)) hk))) :
    HasCCC (M.extend (T.order 0) hG₀).carrier
      (b3ProdPoset P
        (quotientPoset (T.order 0) (T.order (0 + n)) (T.forget 0 n) (T.proj 0 n) hG₀)) := by
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  let Q := quotientPoset (T.order 0) (T.order (0 + n)) (T.forget 0 n) (T.proj 0 n) hG₀
  let C_n : ForcingPoset (M.extend (T.order 0) hG₀).carrier :=
    positiveOrder (subset_genericExtension (T.order 0) hG₀.one_mem T.X_mem)
      (TransitiveModel.trans omega_mem (zfNat_mem_omega n)) hk
  have hXW₀ : X ∈ W₀ := subset_genericExtension _ hG₀.one_mem T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hG₀.one_mem))
  have hnv : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  cases n with
  | zero =>
    intro A hA hanti
    have hQ_dir : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P, Q.Compat q₁ q₂ := by
      intro q₁ hq₁ q₂ hq₂
      obtain ⟨hq₁P, hg₁⟩ := (mem_quotientCarrier (hπ := T.proj 0 0) hG₀).mp hq₁
      obtain ⟨hq₂P, hg₂⟩ := (mem_quotientCarrier (hπ := T.proj 0 0) hG₀).mp hq₂
      rw [T.forget_add_zero 0 q₁ hq₁P] at hg₁
      rw [T.forget_add_zero 0 q₂ hq₂P] at hg₂
      obtain ⟨r, hrG, hr1, hr2⟩ := hG₀.directed hg₁ hg₂
      have hrQ : r ∈ Q.P := (mem_quotientCarrier (hπ := T.proj 0 0) hG₀).mpr
        ⟨hG₀.subset hrG, by rw [T.forget_add_zero 0 r (hG₀.subset hrG)]; exact hrG⟩
      exact ⟨r, hrQ,
        (quotientPoset_le (hπ := T.proj 0 0) hG₀).mpr ⟨hr1, hrQ, hq₁⟩,
        (quotientPoset_le (hπ := T.proj 0 0) hG₀).mpr ⟨hr2, hrQ, hq₂⟩⟩
    let img := ZFSet.sep (fun pr ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P,
      ZFSet.pair p q ∈ A ∧ pr = ZFSet.pair p (tuples W₀ X (zfNat 0)))
      (b3ProdPoset P C_n).P
    have _ := P.P_mem; have _ := Q.P_mem; have _ := tuples_mem _ hXW₀ _ hnv
    have himg_m : img ∈ W₀ := sep_mem_of_definable (by zfdef) (b3ProdPoset P C_n).P_mem
    have hT0_C : tuples W₀ X (zfNat 0) ∈ C_n.P :=
      mem_positives.mpr ⟨(borel_closed hXW₀ hnv).full, hk⟩
    have himg_anti : (b3ProdPoset P C_n).IsAntichain img := by
      refine ⟨ZFSet.sep_subset, fun x₁ hx₁ x₂ hx₂ hne ⟨w, hw, hw₁, hw₂⟩ ↦ ?_⟩
      obtain ⟨_, p₁, hp₁, q₁, hq₁, hA₁, rfl⟩ := ZFSet.mem_sep.mp hx₁
      obtain ⟨_, p₂, hp₂, q₂, hq₂, hA₂, rfl⟩ := ZFSet.mem_sep.mp hx₂
      obtain ⟨p, hp, _, _, rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨_, _, _, _, hpp₁, _⟩ := b3ProdPoset_le_iff.mp hw₁
      obtain ⟨_, _, _, _, hpp₂, _⟩ := b3ProdPoset_le_iff.mp hw₂
      obtain ⟨r, hrQ, hrq₁, hrq₂⟩ := hQ_dir q₁ hq₁ q₂ hq₂
      have hne' : ZFSet.pair p₁ q₁ ≠ ZFSet.pair p₂ q₂ := fun heq ↦
        hne (by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; rfl)
      exact hanti.2 _ hA₁ _ hA₂ hne' ⟨ZFSet.pair p r, ZFSet.pair_mem_prod.mpr ⟨hp, hrQ⟩,
        b3ProdPoset_le_iff.mpr ⟨hp, hrQ, hp₁, hq₁, hpp₁, hrq₁⟩,
        b3ProdPoset_le_iff.mpr ⟨hp, hrQ, hp₂, hq₂, hpp₂, hrq₂⟩⟩
    have hcnt := hccc img himg_m himg_anti
    let fn := ZFSet.pairSep (fun z pr ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P,
      z = ZFSet.pair p q ∧ pr = ZFSet.pair p (tuples W₀ X (zfNat 0))) A img
    have hfn_m : fn ∈ W₀ := pairSep_mem (by zfdef) hA himg_m
    have hfn_inj : IsInjection A img fn := by
      refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ pr _ h₁ h₂ ↦ ?_⟩
      · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
        exact ⟨ZFSet.pair p (tuples W₀ X (zfNat 0)), Filling.pair_mem_pairSep.mpr
          ⟨hz, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hT0_C⟩, p, hp, q, hq, hz, rfl⟩,
            p, hp, q, hq, rfl, rfl⟩,
          fun _ hy ↦ by
            obtain ⟨_, _, _, _, he, hpr⟩ := (Filling.pair_mem_pairSep.mp hy).2.2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hpr⟩
      · obtain ⟨p₁, hp₁, q₁, hq₁, rfl, hpr₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
        obtain ⟨p₂, hp₂, q₂, hq₂, rfl, hpr₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
        obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp (hpr₁.symm.trans hpr₂)
        by_contra hne
        obtain ⟨r, hrQ, hrq₁, hrq₂⟩ := hQ_dir q₁ hq₁ q₂ hq₂
        exact hanti.2 _ hz₁ _ hz₂ hne ⟨ZFSet.pair p₁ r, ZFSet.pair_mem_prod.mpr ⟨hp₁, hrQ⟩,
          b3ProdPoset_le_iff.mpr ⟨hp₁, hrQ, hp₁, hq₁, P.le_refl p₁ hp₁, hrq₁⟩,
          b3ProdPoset_le_iff.mpr ⟨hp₁, hrQ, hp₁, hq₂, P.le_refl p₁ hp₁, hrq₂⟩⟩
    exact isCountableIn_of_inj hA himg_m hfn_m hfn_inj hcnt
  | succ m =>
    have hn : 0 < m + 1 := Nat.succ_pos m
    have h0n : 0 + (m + 1) = m + 1 := Nat.zero_add (m + 1)
    obtain ⟨f_read, hfM, _, hfEv, hfRead⟩ := T.read_tab (m + 1) hn G₀ hG₀
    have hD_ex : ∀ q ∈ Q.P, ∃ D ∈ positives W₀ X (zfNat (m + 1)),
        ∃ A_q ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (m + 1)) (apply f_read q) A_q ∧
          D = A_q ∩ tuples W₀ X (zfNat (m + 1)) := by
      intro q hqQ
      have hqP : q ∈ (T.order (m + 1)).P :=
        h0n ▸ ((mem_quotientCarrier (hπ := T.proj 0 (m + 1)) hG₀).mp hqQ).1
      obtain ⟨Aq, hAqm, hAqev⟩ := hfEv q hqP
      let D := Aq ∩ tuples W₀ X (zfNat (m + 1))
      have hDev : HasEval W₀ X (zfNat (m + 1)) (apply f_read q) D :=
        hasEval_trace hXW₀ hXsub₀ hAqev
      have hDpos : Positive W₀ X (zfNat (m + 1)) D := by
        by_contra hnp
        obtain ⟨G₁, hG₁, hqG₁, hproj₁⟩ :=
          exists_generic_of_mem_quotient (T.proj 0 (m + 1)) hG₀ hqQ
        have hG₁' : IsGeneric (T.order (m + 1)) G₁ := h0n ▸ hG₁
        have hno := T.code_nonpos_false 0 (m + 1) G₀ hG₀ (apply f_read q) D
          (apply_mem hfM (subset_genericExtension _ hG₀.one_mem
            (TransitiveModel.trans (T.order (m + 1)).P_mem hqP))) hDev hnp
          G₁ hG₁ hproj₁
        have hev := (hfRead G₁ hG₁' (by simpa [Nat.zero_add] using hproj₁) q hqP).mp hqG₁
        have hdf := dropFirst_zero_tsa (T.z_mem_tuples (0 + (m + 1)) G₁ hG₁)
        have hcast_ev : ∀ {a b : ℕ} (he : a = b) (h₁ : IsGeneric (T.order a) G₁)
            (h₂ : IsGeneric (T.order b) G₁),
            evalCodeOn (M.extend (T.order b) h₂).carrier b (apply f_read q)
              (val G₁ (T.z_name b)) →
            evalCodeOn (M.extend (T.order a) h₁).carrier b (apply f_read q)
              (val G₁ (T.z_name a)) := by
          intro a b he _ _ h; subst he; exact h
        exact hno (by rw [hdf]; exact hcast_ev h0n hG₁ hG₁' hev)
      exact ⟨D, mem_positives.mpr ⟨hDev.borel hXW₀ hnv, hDpos⟩, Aq, hAqm, hAqev, rfl⟩
    have hdef_D : Definable2 W₀ fun q D ↦
        ∃ Aq ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (m + 1)) (apply f_read q) Aq ∧
          D = Aq ∩ tuples W₀ X (zfNat (m + 1)) := by
      have _ : cantorRealsIn W₀ ∈ W₀ := cantorRealsIn_mem
      have _ := tuples_mem _ hXW₀ _ hnv
      have hde := def_hasEval (V := W₀) cantorRealsIn_mem hnv
      have h1 : Definable2 W₀ fun q D ↦
          ∃ Aq ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (m + 1)) (apply f_read q) Aq ∧
            ∀ t ∈ W₀, t ∈ D ↔ t ∈ Aq ∧ t ∈ tuples W₀ X (zfNat (m + 1)) := by
        have _ : tuples W₀ X (zfNat (m + 1)) ∈ W₀ := tuples_mem _ hXW₀ _ hnv
        zfdef [hde, def_app (V := W₀), app_mem (V := W₀)]
      exact h1.of_iff fun ρ hρ ↦ exists_congr fun Aq ↦ and_congr_right fun hAq ↦
        and_congr_right fun _ ↦
        ⟨fun hall ↦ ZFSet.ext fun t ↦ by
            by_cases ht : t ∈ W₀
            · exact (hall t ht).trans ZFSet.mem_inter.symm
            · exact ⟨fun h ↦ (ht (TransitiveModel.trans (hρ 1) h)).elim,
                fun h ↦ (ht (TransitiveModel.trans (inter_mem (M := W₀) hAq
                  (tuples_mem _ hXW₀ _ hnv)) h)).elim⟩,
          fun he t _ ↦ by rw [he, ZFSet.mem_inter]⟩
    obtain ⟨mapD, hmapDm, hmapDf, hmapD_spec⟩ :=
      exists_selector_of_definable Q.P_mem (positives_mem hXW₀ hnv) hdef_D
        fun q hq ↦ by obtain ⟨D, hD, rest⟩ := hD_ex q hq; exact ⟨D, hD, rest⟩
    intro A hA hanti
    have hmap_compat : ∀ q₁ ∈ Q.P, ∀ q₂ ∈ Q.P,
        C_n.Compat (apply mapD q₁) (apply mapD q₂) → Q.Compat q₁ q₂ := by
      intro q₁ hq₁ q₂ hq₂ ⟨D, hDC, hD1, hD2⟩
      obtain ⟨Aq₁, _, hAq₁ev, hDeq₁⟩ := hmapD_spec q₁ hq₁
      obtain ⟨Aq₂, _, hAq₂ev, hDeq₂⟩ := hmapD_spec q₂ hq₂
      have hq₁P : q₁ ∈ (T.order (m + 1)).P :=
        h0n ▸ ((mem_quotientCarrier (hπ := T.proj 0 (m + 1)) hG₀).mp hq₁).1
      have hq₂P : q₂ ∈ (T.order (m + 1)).P :=
        h0n ▸ ((mem_quotientCarrier (hπ := T.proj 0 (m + 1)) hG₀).mp hq₂).1
      have hC₁m : apply f_read q₁ ∈ W₀ :=
        apply_mem hfM (subset_genericExtension _ hG₀.one_mem
          (TransitiveModel.trans (T.order (m + 1)).P_mem hq₁P))
      have hC₂m : apply f_read q₂ ∈ W₀ :=
        apply_mem hfM (subset_genericExtension _ hG₀.one_mem
          (TransitiveModel.trans (T.order (m + 1)).P_mem hq₂P))
      have hpos_int : Positive W₀ X (zfNat (m + 1)) (apply mapD q₁ ∩ apply mapD q₂) :=
        positive_mono (mem_positives.mp hDC).2 (fun _ hx ↦ ZFSet.mem_inter.mpr
          ⟨(Filling.pair_mem_pairSep.mp hD1).2.2 hx, (Filling.pair_mem_pairSep.mp hD2).2.2 hx⟩)
      have hev_int : HasEval W₀ X (zfNat (m + 1)) (pairInterCode W₀ (m + 1)
          (apply f_read q₁) (apply f_read q₂)) (apply mapD q₁ ∩ apply mapD q₂) := by
        rw [hDeq₁, hDeq₂]
        exact hasEval_pairInterCode hXW₀ hC₁m hC₂m
          (hasEval_trace hXW₀ hXsub₀ hAq₁ev) (hasEval_trace hXW₀ hXsub₀ hAq₂ev)
      obtain ⟨r, hrQ, hr_hit⟩ := T.code_pos_mem_quotient 0 (m + 1) G₀ hG₀
        (pairInterCode W₀ (m + 1) (apply f_read q₁) (apply f_read q₂))
        (apply mapD q₁ ∩ apply mapD q₂)
        (pairInterCode_mem_tsa hC₁m hC₂m) hev_int hpos_int
      obtain ⟨G₁, hG₁, hrG₁, hproj₁⟩ :=
        exists_generic_of_mem_quotient (T.proj 0 (m + 1)) hG₀ hrQ
      have hG₁' : IsGeneric (T.order (m + 1)) G₁ := h0n ▸ hG₁
      have hev_i := hr_hit G₁ hG₁ hrG₁ hproj₁
      rw [dropFirst_zero_tsa (T.z_mem_tuples (0 + (m + 1)) G₁ hG₁)] at hev_i
      have hsub_01 : W₀ ⊆ (M.extend (T.order (0 + (m + 1))) hG₁).carrier :=
        fun x hx ↦ projImage_ext_sub (T.proj 0 (m + 1)) hG₁
          ((cast_ext_eq_fls hproj₁ (projImage_generic (T.proj 0 (m + 1)) hG₁) hG₀).symm ▸ hx)
      have ⟨_, he₁_1⟩ := hasEval_cantor_lift hsub_01 hC₁m hAq₁ev
      have ⟨_, he₂_1⟩ := hasEval_cantor_lift hsub_01 hC₂m hAq₂ev
      have hsub_cb : ∀ {C : ZFSet.{u}}, C ⊆ codeBase (zfNat (m + 1)) →
          negCode C ⊆ codeBase (zfNat (m + 1)) := by
        intro C hC w hw
        rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
        · exact ZFSet.pair_mem_prod.mpr
            ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
              ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
               fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
             ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
        · obtain ⟨_, _, _, _, rfl, t, _, rfl, hty⟩ := ZFSet.mem_pairSep.mp hsh
          obtain ⟨ht, hy⟩ := ZFSet.pair_mem_prod.mp (hC hty)
          exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs ht (zfNat_mem_omega 0), hy⟩
      have hcb_m1 : codeBase.{u} (zfNat (m + 1)) ∈ W₀ := codeBase_mem hnv
      have hcb_m2 : codeBase.{u} (zfNat (m + 1)) ∈
          (M.extend (T.order (0 + (m + 1))) hG₁).carrier := hsub_01 hcb_m1
      have hpi_eq : pairInterCode W₀ (m + 1) (apply f_read q₁) (apply f_read q₂) =
          pairInterCode (M.extend (T.order (0 + (m + 1))) hG₁).carrier (m + 1)
            (apply f_read q₁) (apply f_read q₂) := by
        unfold pairInterCode pairUnionCode
        refine congrArg (fun u ↦ negCode (unionCode (m + 1) u)) (ZFSet.ext fun z ↦ ?_)
        simp only [ZFSet.mem_pairSep]
        refine exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun C ↦ ?_
        constructor
        · rintro ⟨hCp, heq, hcond⟩
          obtain ⟨hCm, hCs⟩ := (mem_powersetIn hcb_m1).mp hCp
          exact ⟨(mem_powersetIn hcb_m2).mpr ⟨hsub_01 hCm, hCs⟩, heq, hcond⟩
        · rintro ⟨hCp, heq, hcond⟩
          refine ⟨(mem_powersetIn hcb_m1).mpr ?_, heq, hcond⟩
          rcases hcond with ⟨_, rfl⟩ | ⟨_, rfl⟩
          · exact ⟨negCode_mem hC₁m, hsub_cb hAq₁ev.1⟩
          · exact ⟨negCode_mem hC₂m, hsub_cb hAq₂ev.1⟩
      rw [hpi_eq] at hev_i
      have ⟨h1, h2⟩ := (evalCodeOn_pairInterCode (z := val G₁ (T.z_name (m + 1)))
        (hsub_01 hC₁m) (hsub_01 hC₂m) he₁_1.2 he₂_1.2).mp (by
        have hcast_z : ∀ {a b : ℕ} (he : a = b) (h₁ : IsGeneric (T.order a) G₁)
            (h₂ : IsGeneric (T.order b) G₁),
            evalCodeOn (M.extend (T.order a) h₁).carrier b
              (pairInterCode (M.extend (T.order a) h₁).carrier b (apply f_read q₁)
                (apply f_read q₂))
              (val G₁ (T.z_name a)) →
            evalCodeOn (M.extend (T.order a) h₁).carrier b
              (pairInterCode (M.extend (T.order a) h₁).carrier b (apply f_read q₁)
                (apply f_read q₂))
              (val G₁ (T.z_name b)) := by
          intro a b he _ _ h; subst he; exact h
        exact hcast_z h0n hG₁ hG₁' hev_i)
      have hcast_ev1 : ∀ {a b : ℕ} (he : a = b) (h₁ : IsGeneric (T.order a) G₁)
          (h₂ : IsGeneric (T.order b) G₁) {C : ZFSet.{u}},
          evalCodeOn (M.extend (T.order a) h₁).carrier b C (val G₁ (T.z_name b)) →
          evalCodeOn (M.extend (T.order b) h₂).carrier b C (val G₁ (T.z_name b)) := by
        intro a b he _ _ _ h; subst he; exact h
      have hq₁G₁ : q₁ ∈ G₁ :=
        (hfRead G₁ hG₁' (by simpa [Nat.zero_add] using hproj₁) q₁ hq₁P).mpr
          (hcast_ev1 h0n hG₁ hG₁' h1)
      have hq₂G₁ : q₂ ∈ G₁ :=
        (hfRead G₁ hG₁' (by simpa [Nat.zero_add] using hproj₁) q₂ hq₂P).mpr
          (hcast_ev1 h0n hG₁ hG₁' h2)
      obtain ⟨s, hsG₁, hs1, hs2⟩ := hG₁.directed hq₁G₁ hq₂G₁
      have hsQ : s ∈ Q.P := by
        have hm := subset_quotientCarrier_projImage (T.proj 0 (m + 1)) hG₁ hsG₁
        rwa [hproj₁] at hm
      exact ⟨s, hsQ,
        (quotientPoset_le (hπ := T.proj 0 (m + 1)) hG₀).mpr ⟨hs1, hsQ, hq₁⟩,
        (quotientPoset_le (hπ := T.proj 0 (m + 1)) hG₀).mpr ⟨hs2, hsQ, hq₂⟩⟩
    let img := ZFSet.sep (fun pr ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P,
      ZFSet.pair p q ∈ A ∧ pr = ZFSet.pair p (apply mapD q))
      (b3ProdPoset P C_n).P
    have _ := P.P_mem; have _ := Q.P_mem; have _ := hmapDm
    have himg_m : img ∈ W₀ := sep_mem_of_definable (by zfdef [def_app, app_mem])
      (b3ProdPoset P C_n).P_mem
    have himg_anti : (b3ProdPoset P C_n).IsAntichain img := by
      refine ⟨ZFSet.sep_subset, fun x₁ hx₁ x₂ hx₂ hne ⟨w, hw, hw₁, hw₂⟩ ↦ ?_⟩
      obtain ⟨_, p₁, hp₁, q₁, hq₁, hA₁, rfl⟩ := ZFSet.mem_sep.mp hx₁
      obtain ⟨_, p₂, hp₂, q₂, hq₂, hA₂, rfl⟩ := ZFSet.mem_sep.mp hx₂
      obtain ⟨p, hp, D, hDC, rfl⟩ := ZFSet.mem_prod.mp hw
      obtain ⟨_, _, _, _, hpp₁, hDD₁⟩ := b3ProdPoset_le_iff.mp hw₁
      obtain ⟨_, _, _, _, hpp₂, hDD₂⟩ := b3ProdPoset_le_iff.mp hw₂
      obtain ⟨s, hsQ, hs1, hs2⟩ := hmap_compat q₁ hq₁ q₂ hq₂ ⟨D, hDC, hDD₁, hDD₂⟩
      have hne' : ZFSet.pair p₁ q₁ ≠ ZFSet.pair p₂ q₂ := fun heq ↦
        hne (by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; rfl)
      exact hanti.2 _ hA₁ _ hA₂ hne' ⟨ZFSet.pair p s, ZFSet.pair_mem_prod.mpr ⟨hp, hsQ⟩,
        b3ProdPoset_le_iff.mpr ⟨hp, hsQ, hp₁, hq₁, hpp₁, hs1⟩,
        b3ProdPoset_le_iff.mpr ⟨hp, hsQ, hp₂, hq₂, hpp₂, hs2⟩⟩
    have hcnt := hccc img himg_m himg_anti
    let fn := ZFSet.pairSep (fun z pr ↦ ∃ p ∈ P.P, ∃ q ∈ Q.P,
      z = ZFSet.pair p q ∧ pr = ZFSet.pair p (apply mapD q)) A img
    have hfn_m : fn ∈ W₀ := pairSep_mem (by zfdef [def_app, app_mem]) hA himg_m
    have hfn_inj : IsInjection A img fn := by
      refine ⟨⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩, fun z₁ hz₁ z₂ hz₂ pr _ h₁ h₂ ↦ ?_⟩
      · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hz)
        exact ⟨ZFSet.pair p (apply mapD q), Filling.pair_mem_pairSep.mpr
          ⟨hz, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, apply_mem_codomain hmapDf hq⟩,
            p, hp, q, hq, hz, rfl⟩, p, hp, q, hq, rfl, rfl⟩,
          fun _ hy ↦ by
            obtain ⟨_, _, _, _, he, hpr⟩ := (Filling.pair_mem_pairSep.mp hy).2.2
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hpr⟩
      · obtain ⟨p₁, hp₁, q₁, hq₁, rfl, hpr₁⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
        obtain ⟨p₂, hp₂, q₂, hq₂, rfl, hpr₂⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
        obtain ⟨rfl, hDeq⟩ := ZFSet.pair_inj.mp (hpr₁.symm.trans hpr₂)
        by_contra hne
        obtain ⟨s, hsQ, hs1, hs2⟩ := hmap_compat q₁ hq₁ q₂ hq₂
          ⟨apply mapD q₁, apply_mem_codomain hmapDf hq₁,
            C_n.le_refl _ (apply_mem_codomain hmapDf hq₁),
            hDeq ▸ C_n.le_refl _ (apply_mem_codomain hmapDf hq₁)⟩
        exact hanti.2 _ hz₁ _ hz₂ hne ⟨ZFSet.pair p₁ s, ZFSet.pair_mem_prod.mpr ⟨hp₁, hsQ⟩,
          b3ProdPoset_le_iff.mpr ⟨hp₁, hsQ, hp₁, hq₁, P.le_refl p₁ hp₁, hs1⟩,
          b3ProdPoset_le_iff.mpr ⟨hp₁, hsQ, hp₁, hq₂, P.le_refl p₁ hp₁, hs2⟩⟩
    exact isCountableIn_of_inj hA himg_m hfn_m hfn_inj hcnt

/-! ### 3. Factoring `Q`-generics through `quotientPoset` and product ccc lifting -/

/-- Factoring a `Q`-generic filter `G₁` over `HasProjection P Q g` as a generic
filter for `quotientPoset P Q g hπ (projImage_generic hπ hG₁)` over
`M.extend P (projImage_generic hπ hG₁)`, with identical generic extension. -/
theorem quotient_generic_of_proj {P Q : ForcingPoset M.carrier} {g : ZFSet.{u}}
    (hπ : HasProjection P Q g) {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric Q G₁) :
    let hG₀ := projImage_generic hπ hG₁
    ∃ hK : IsGeneric (quotientPoset P Q g hπ hG₀) G₁,
      ((M.extend P hG₀).extend (quotientPoset P Q g hπ hG₀) hK).carrier =
        (M.extend Q hG₁).carrier := by
  intro hG₀
  let N := M.extend P hG₀
  let QP := quotientPoset P Q g hπ hG₀
  have hsubQ : G₁ ⊆ QP.P := subset_quotientCarrier_projImage hπ hG₁
  have hfilt : IsFilter QP G₁ := by
    refine ⟨hsubQ, hG₁.one_mem, ?_, ?_⟩
    · intro a b ha hb hab
      exact hG₁.upward ha ((mem_quotientCarrier (hπ := hπ) hG₀).mp hb).1
        ((quotientPoset_le (hπ := hπ) hG₀).mp hab).1
    · intro a b ha hb
      obtain ⟨c, hc, hca, hcb⟩ := hG₁.directed ha hb
      exact ⟨c, hc,
        (quotientPoset_le (hπ := hπ) hG₀).mpr ⟨hca, hsubQ hc, hsubQ ha⟩,
        (quotientPoset_le (hπ := hπ) hG₀).mpr ⟨hcb, hsubQ hc, hsubQ hb⟩⟩
  have hK : IsGeneric QP G₁ := by
    refine ⟨hfilt, fun D hDN hDD ↦ ?_⟩
    let D_open := ZFSet.sep (fun q ↦ ∃ d ∈ D ∩ QP.P, Q.Le q d) QP.P
    have hDo_m : D_open ∈ N.carrier := by
      have hInt : D ∩ QP.P ∈ N.carrier := inter_mem hDN (quotientCarrier_mem P Q g hπ hG₀)
      have hQlm : Q.le ∈ N.carrier := subset_genericExtension P hG₀.one_mem Q.le_mem
      have hQPm : Q.P ∈ N.carrier := subset_genericExtension P hG₀.one_mem Q.P_mem
      have hd_le : Definable2 N.carrier fun q d ↦ Q.Le q d := by
        unfold ForcingPoset.Le; zfdef
      exact sep_mem_of_definable (by zfdef [hd_le]) (quotientCarrier_mem P Q g hπ hG₀)
    have hDo_sub : D_open ⊆ Q.P := fun _ h ↦
      ((mem_quotientCarrier (hπ := hπ) hG₀).mp (ZFSet.mem_sep.mp h).1).1
    obtain ⟨E, hE, hEeq⟩ := CaptureEvents.read hG₀ Q.P_mem hDo_m hDo_sub
    have hPm := hπ.mem; have hP_m := P.P_mem; have hPl := P.le_mem
    have hQm := Q.P_mem; have hQl := Q.le_mem; have hEm := hE.mem
    let T_first : ZFSet.{u} → Prop := fun p ↦
      ∀ p' ∈ P.P, P.Le p' p → ∀ r ∈ Q.P, P.Le p' (apply g r) →
        ∃ d ∈ Q.P, Q.Le d r ∧ ∃ p'' ∈ P.P, P.Le p'' p' ∧ P.Le p'' (apply g d) ∧
          CaptureEvents.At E p'' d
    let T_second : ZFSet.{u} → Prop := fun p ↦
      ∃ r ∈ Q.P, P.Le p (apply g r) ∧
        ∀ d ∈ Q.P, Q.Le d r → ∀ p' ∈ P.P, P.Le p' p → P.Le p' (apply g d) →
          ¬ CaptureEvents.At E p' d
    have hTm : ZFSet.sep (fun p ↦ T_first p ∨ T_second p) P.P ∈ M.carrier := by
      unfold T_first T_second
      exact sep_mem_of_definable
        (by zfdef [CapturePatterns.le_def P, CapturePatterns.le_def Q,
          CaptureEvents.def_at, def_app, app_mem]) hP_m
    have hTd : P.IsDense (ZFSet.sep (fun p ↦ T_first p ∨ T_second p) P.P) := fun p hp ↦ by
      by_cases h1 : T_first p
      · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl h1⟩, P.le_refl p hp⟩
      · unfold T_first at h1; push Not at h1
        obtain ⟨p', hp', hp'p, r, hr, hp'r, hno⟩ := h1
        exact ⟨p', ZFSet.mem_sep.mpr ⟨hp', .inr ⟨r, hr, hp'r, hno⟩⟩, hp'p⟩
    obtain ⟨p₀, hp₀G₀, hp₀T⟩ := hG₀.meets_dense _ hTm hTd
    have hp₀_first : T_first p₀ := by
      rcases (ZFSet.mem_sep.mp hp₀T).2 with h1 | ⟨r, hr, hp₀r, hno⟩
      · exact h1
      · exfalso
        have hrQP : r ∈ QP.P := (mem_quotientCarrier (hπ := hπ) hG₀).mpr
          ⟨hr, hG₀.upward hp₀G₀ (apply_mem_codomain hπ.func hr) hp₀r⟩
        obtain ⟨d, hdD, hdr⟩ := hDD r hrQP
        have hdQP := hdr.mem_left
        obtain ⟨hdQ, hgdG₀⟩ := (mem_quotientCarrier (hπ := hπ) hG₀).mp hdQP
        have hdDo : d ∈ D_open := ZFSet.mem_sep.mpr
          ⟨hdQP, d, ZFSet.mem_inter.mpr ⟨hdD, hdQP⟩, Q.le_refl d hdQ⟩
        have hdE : d ∈ CaptureEvents.eval Q.P E (projImage P g G₁) := by
          change d ∈ D_open at hdDo; exact hEeq.symm ▸ hdDo
        obtain ⟨q, hqG₀, hAt⟩ := (ZFSet.mem_sep.mp hdE).2
        obtain ⟨u, huG₀, hup₀, huq⟩ := hG₀.directed hp₀G₀ hqG₀
        obtain ⟨p', hp'G₀, hp'u, hp'gd⟩ := hG₀.directed huG₀ hgdG₀
        exact hno d hdQ ((quotientPoset_le (hπ := hπ) hG₀).mp hdr).1
          p' (hG₀.subset hp'G₀) (hp'u.trans hup₀) hp'gd (hE.down (hp'u.trans huq) hAt)
    have hp₀m : p₀ ∈ M.carrier := TransitiveModel.trans hP_m (hG₀.subset hp₀G₀)
    let S_hit := ZFSet.sep (fun r ↦
      (∃ p ∈ P.P, P.Le (apply g r) p ∧ ∃ d ∈ Q.P, Q.Le r d ∧ CaptureEvents.At E p d) ∨
      ¬ P.Compat (apply g r) p₀) Q.P
    have hSh_m : S_hit ∈ M.carrier := sep_mem_of_definable
      (by zfdef [CapturePatterns.le_def P, CapturePatterns.le_def Q,
        CaptureEvents.def_at, def_app, app_mem, compat_def P]) hQm
    have hSh_d : Q.IsDense S_hit := fun r hr ↦ by
      by_cases hc : P.Compat (apply g r) p₀
      · obtain ⟨p', hp', hp'r, hp'p₀⟩ := hc
        obtain ⟨d, hd, hdr, p'', hp'', _, hp''d, hAt⟩ := hp₀_first p' hp' hp'p₀ r hr hp'r
        obtain ⟨d', hd', hd'd, hd'p''⟩ := hπ.lift d hd p'' hp'' hp''d
        exact ⟨d', ZFSet.mem_sep.mpr ⟨hd', .inl ⟨p'', hp'', hd'p'', d, hd, hd'd, hAt⟩⟩,
          hd'd.trans hdr⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, Q.le_refl r hr⟩
    obtain ⟨r₀, hr₀G₁, hr₀S⟩ := hG₁.meets_dense S_hit hSh_m hSh_d
    rcases (ZFSet.mem_sep.mp hr₀S).2 with ⟨p, hp, hgp, d, hdQ, hr₀d, hAt⟩ | hnc
    · have hpG₀ : p ∈ projImage P g G₁ := ⟨hp, r₀, hr₀G₁, hgp⟩
      have hdDo : d ∈ D_open := by
        rw [← hEeq]; exact ZFSet.mem_sep.mpr ⟨hdQ, p, hpG₀, hAt⟩
      obtain ⟨d₂, hd₂, hdd₂⟩ := (ZFSet.mem_sep.mp hdDo).2
      have hd₂D := (ZFSet.mem_inter.mp hd₂).1
      have hd₂Q := ((mem_quotientCarrier (hπ := hπ) hG₀).mp (ZFSet.mem_inter.mp hd₂).2).1
      exact ⟨d₂, hG₁.upward hr₀G₁ hd₂Q (hr₀d.trans hdd₂), hd₂D⟩
    · exfalso
      obtain ⟨u, huG₀, hur₀, hup₀⟩ := hG₀.directed (apply_mem_projImage hπ hG₁ hr₀G₁) hp₀G₀
      exact hnc ⟨u, hG₀.subset huG₀, hur₀, hup₀⟩
  have he : genericSet Q G₁ = genericSet QP G₁ := by
    ext p; rw [mem_genericSet hG₁.subset, mem_genericSet hK.subset]
  have hN : N.carrier ⊆ (M.extend Q hG₁).carrier := projImage_ext_sub hπ hG₁
  have hW : M.carrier ⊆ (N.extend QP hK).carrier :=
    (subset_genericExtension P hG₀.one_mem).trans (subset_genericExtension QP hK.one_mem)
  exact ⟨hK, Set.Subset.antisymm
    (genericExtension_subset_of_mem QP hK.subset hN
      (he ▸ genericSet_mem_genericExtension Q hG₁.toIsFilter))
    (genericExtension_subset_of_mem Q hG₁.subset hW
      (he.symm ▸ genericSet_mem_genericExtension QP hK.toIsFilter))⟩

set_option linter.longDeclaration false in
/-- If `b3ProdPoset P Q` is ccc in `W₀`, then `P.lift` remains ccc in every
`Q`-generic extension of `W₀`. -/
theorem hasCCC_lift_of_prod_ccc {W₀ : CTM.{u}} {P Q : ForcingPoset W₀.carrier}
    (hprod : HasCCC W₀.carrier (b3ProdPoset P Q))
    {K : Set ZFSet.{u}} (hK : IsGeneric Q K) :
    HasCCC (W₀.extend Q hK).carrier (P.lift (subset_genericExtension Q hK.one_mem)) := by
  have hQccc : HasCCC W₀.carrier Q := fun A hA hanti ↦ by
    have hb := prod_mem (singleton_mem P.one_mem) hA
    have hc := hprod (ZFSet.prod {P.one} A) hb ⟨fun z hz ↦ by
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain rfl := ZFSet.mem_singleton.mp hp
        exact ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, hanti.1 hq⟩,
      fun y hy z hz hne ⟨w, hw, h₁, h₂⟩ ↦ by
        obtain ⟨p₁, hp₁, q₁, hq₁, rfl⟩ := ZFSet.mem_prod.mp hy
        obtain ⟨p₂, hp₂, q₂, hq₂, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain rfl := ZFSet.mem_singleton.mp hp₁
        obtain rfl := ZFSet.mem_singleton.mp hp₂
        obtain ⟨u, -, v, hv, rfl⟩ := ZFSet.mem_prod.mp hw
        exact hanti.2 q₁ hq₁ q₂ hq₂ (fun h ↦ hne (h ▸ rfl))
          ⟨v, hv, (b3ProdPoset_le_iff.mp h₁).2.2.2.2.2,
            (b3ProdPoset_le_iff.mp h₂).2.2.2.2.2⟩⟩
    have hf_m : ZFSet.pairSep (fun z q ↦ z = ZFSet.pair P.one q) (ZFSet.prod {P.one} A) A ∈
        W₀.carrier := by
      have _ := P.one_mem; exact pairSep_mem (by zfdef) hb hA
    have hf_f : ZFSet.IsFunc (ZFSet.prod {P.one} A) A
        (ZFSet.pairSep (fun z q ↦ z = ZFSet.pair P.one q) (ZFSet.prod {P.one} A) A) :=
      ⟨Filling.pairSep_subset, fun z hz ↦ by
        obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hz
        obtain rfl := ZFSet.mem_singleton.mp hp
        exact ⟨q, Filling.pair_mem_pairSep.mpr ⟨hz, hq, rfl⟩,
          fun _ h ↦ (ZFSet.pair_inj.mp (Filling.pair_mem_pairSep.mp h).2.2).2.symm⟩⟩
    refine isCountableIn_of_subset hA (ran_mem hf_m) (fun q hq ↦ mem_ran.mpr
      ⟨ZFSet.pair P.one q, Filling.pair_mem_pairSep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hq⟩, hq, rfl⟩⟩)
      (ran_countable_tsa hb hf_m hf_f hc)
  have hω₁ : aleph1In (W₀.extend Q hK).carrier = aleph1In W₀.carrier :=
    ccc_aleph1In_eq W₀ Q hQccc hK
  intro A hA hanti
  by_contra hunc
  obtain ⟨f, hfM, hfinj⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hunc
  rw [hω₁] at hfinj
  have hfsub : f ⊆ ZFSet.prod (aleph1In W₀.carrier) P.P := fun z hz ↦ by
    obtain ⟨α, hα, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hfinj.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hα, hanti.1 hp⟩
  obtain ⟨E, hE, heq⟩ := CaptureEvents.read hK (prod_mem aleph1In_mem P.P_mem) hfM hfsub
  have hPm := P.P_mem; have hQm := Q.P_mem; have hEm := hE.mem
  have hΩm : aleph1In W₀.carrier ∈ W₀.carrier := aleph1In_mem
  have hcompatP := compat_def P
  have hD₁m : ZFSet.sep (fun r ↦
      (∀ r' ∈ Q.P, Q.Le r' r → ∀ α ∈ aleph1In W₀.carrier, ∀ β ∈ aleph1In W₀.carrier,
        α ≠ β → ∀ p₁ ∈ P.P, ∀ p₂ ∈ P.P, P.Compat p₁ p₂ →
          ¬ (CaptureEvents.At E r' (ZFSet.pair α p₁) ∧
             CaptureEvents.At E r' (ZFSet.pair β p₂))) ∨
      (∃ α ∈ aleph1In W₀.carrier, ∃ β ∈ aleph1In W₀.carrier, α ≠ β ∧
        ∃ p₁ ∈ P.P, ∃ p₂ ∈ P.P, P.Compat p₁ p₂ ∧
          CaptureEvents.At E r (ZFSet.pair α p₁) ∧
          CaptureEvents.At E r (ZFSet.pair β p₂))) Q.P ∈ W₀.carrier :=
    sep_mem_of_definable
      (by zfdef [CapturePatterns.le_def Q, CaptureEvents.def_at, hcompatP]) hQm
  obtain ⟨q₁, hq₁K, hq₁D⟩ := hK.meets_dense _ hD₁m fun r hr ↦ by
    by_cases h : ∃ r' ∈ Q.P, Q.Le r' r ∧
        ∃ α ∈ aleph1In W₀.carrier, ∃ β ∈ aleph1In W₀.carrier, α ≠ β ∧
        ∃ p₁ ∈ P.P, ∃ p₂ ∈ P.P, P.Compat p₁ p₂ ∧
          CaptureEvents.At E r' (ZFSet.pair α p₁) ∧
          CaptureEvents.At E r' (ZFSet.pair β p₂)
    · obtain ⟨r', hr', hr'r, rest⟩ := h
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inr rest⟩, hr'r⟩
    · refine ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl fun r' hr' hr'r α hα β hβ hne p₁ hp₁ p₂ hp₂ hc ha ↦
        h ⟨r', hr', hr'r, α, hα, β, hβ, hne, p₁, hp₁, p₂, hp₂, hc, ha⟩⟩, Q.le_refl r hr⟩
  have hq₁_ok : ∀ r' ∈ Q.P, Q.Le r' q₁ → ∀ α ∈ aleph1In W₀.carrier, ∀ β ∈ aleph1In W₀.carrier,
      α ≠ β → ∀ p₁ ∈ P.P, ∀ p₂ ∈ P.P, P.Compat p₁ p₂ →
      ¬ (CaptureEvents.At E r' (ZFSet.pair α p₁) ∧
         CaptureEvents.At E r' (ZFSet.pair β p₂)) := by
    rcases (ZFSet.mem_sep.mp hq₁D).2 with hok |
        ⟨α, hα, β, hβ, hne, p₁, hp₁, p₂, hp₂, hc, ha₁, ha₂⟩
    · exact hok
    · exfalso
      have hm₁ : ZFSet.pair α p₁ ∈ f := by
        rw [← heq]; exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hp₁⟩, q₁, hq₁K, ha₁⟩
      have hm₂ : ZFSet.pair β p₂ ∈ f := by
        rw [← heq]; exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβ, hp₂⟩, q₁, hq₁K, ha₂⟩
      have hp₁A := (ZFSet.pair_mem_prod.mp (hfinj.1.1 hm₁)).2
      have hp₂A := (ZFSet.pair_mem_prod.mp (hfinj.1.1 hm₂)).2
      have hpeq_imp : p₁ ≠ p₂ := fun he ↦ hne (hfinj.2 α hα β hβ p₁ hp₁A hm₁ (he ▸ hm₂))
      exact hanti.2 p₁ hp₁A p₂ hp₂A hpeq_imp hc
  have hD₂m : ZFSet.sep (fun r ↦
      (∀ α ∈ aleph1In W₀.carrier, ∀ r' ∈ Q.P, Q.Le r' r →
        ∃ r'' ∈ Q.P, Q.Le r'' r' ∧ ∃ p ∈ P.P, CaptureEvents.At E r'' (ZFSet.pair α p)) ∨
      (∃ α ∈ aleph1In W₀.carrier, ∀ r' ∈ Q.P, Q.Le r' r →
        ∀ p ∈ P.P, ¬ CaptureEvents.At E r' (ZFSet.pair α p))) Q.P ∈ W₀.carrier :=
    sep_mem_of_definable (by zfdef [CapturePatterns.le_def Q, CaptureEvents.def_at]) hQm
  obtain ⟨q₂, hq₂K, hq₂D⟩ := hK.meets_dense _ hD₂m fun r hr ↦ by
    by_cases h : ∃ α ∈ aleph1In W₀.carrier, ∃ r' ∈ Q.P, Q.Le r' r ∧
        ∀ r'' ∈ Q.P, Q.Le r'' r' → ∀ p ∈ P.P, ¬ CaptureEvents.At E r'' (ZFSet.pair α p)
    · obtain ⟨α, hα, r', hr', hr'r, hno⟩ := h
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hr', .inr ⟨α, hα, hno⟩⟩, hr'r⟩
    · push Not at h
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl h⟩, Q.le_refl r hr⟩
  have hq₂_ok : ∀ α ∈ aleph1In W₀.carrier, ∀ r' ∈ Q.P, Q.Le r' q₂ →
      ∃ r'' ∈ Q.P, Q.Le r'' r' ∧ ∃ p ∈ P.P, CaptureEvents.At E r'' (ZFSet.pair α p) := by
    rcases (ZFSet.mem_sep.mp hq₂D).2 with hok | ⟨α, hα, hno⟩
    · exact hok
    · exfalso
      obtain ⟨p, hp, _⟩ := hfinj.1.2 α hα
      have hpP := hanti.1 (ZFSet.pair_mem_prod.mp (hfinj.1.1 hp)).2
      have hm : ZFSet.pair α p ∈
          CaptureEvents.eval (ZFSet.prod (aleph1In W₀.carrier) P.P) E K := heq ▸ hp
      obtain ⟨r, hrK, hAt⟩ := (ZFSet.mem_sep.mp hm).2
      obtain ⟨w, hwK, hwr, hwq₂⟩ := hK.directed hrK hq₂K
      exact hno w (hK.subset hwK) hwq₂ p hpP (hE.down hwr hAt)
  obtain ⟨q₀, hq₀K, hq₀1, hq₀2⟩ := hK.directed hq₁K hq₂K
  have hq₀P := hK.subset hq₀K
  have hq₀m := TransitiveModel.trans hQm hq₀P
  have hsel_def : Definable2 W₀.carrier fun α pr ↦
      ∃ p ∈ P.P, ∃ q ∈ Q.P, pr = ZFSet.pair p q ∧ Q.Le q q₀ ∧
        CaptureEvents.At E q (ZFSet.pair α p) := by
    zfdef [CapturePatterns.le_def Q, CaptureEvents.def_at]
  obtain ⟨sel, hselm, hself, hsel_spec⟩ :=
    exists_selector_of_definable hΩm (b3ProdPoset P Q).P_mem hsel_def fun α hα ↦ by
      obtain ⟨r, hr, hrq₀, p, hp, hAt⟩ := hq₂_ok α hα q₀ hq₀P hq₀2
      exact ⟨ZFSet.pair p r, ZFSet.pair_mem_prod.mpr ⟨hp, hr⟩,
        p, hp, r, hr, rfl, hrq₀, hAt⟩
  have hsel_anti : (b3ProdPoset P Q).IsAntichain (ran sel) := by
    refine ⟨fun z hz ↦ by
        obtain ⟨α, hα⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (hself.1 hα)).2,
      fun z₁ hz₁ z₂ hz₂ hne ⟨w, hw, hw₁, hw₂⟩ ↦ ?_⟩
    obtain ⟨α, hαsel⟩ := mem_ran.mp hz₁
    obtain ⟨β, hβsel⟩ := mem_ran.mp hz₂
    have hα : α ∈ aleph1In W₀.carrier := (ZFSet.pair_mem_prod.mp (hself.1 hαsel)).1
    have hβ : β ∈ aleph1In W₀.carrier := (ZFSet.pair_mem_prod.mp (hself.1 hβsel)).1
    have hαβ : α ≠ β := fun h ↦ by
      subst h; exact hne ((isFunction_of_isFunc hself).2 α z₁ z₂ hαsel hβsel)
    obtain ⟨p₁, hp₁, q₁', hq₁', hz₁eq, hq₁'q₀, ha₁⟩ :=
      apply_eq_of_mem (isFunction_of_isFunc hself) hαsel ▸ hsel_spec α hα
    obtain ⟨p₂, hp₂, q₂', hq₂', hz₂eq, hq₂'q₀, ha₂⟩ :=
      apply_eq_of_mem (isFunction_of_isFunc hself) hβsel ▸ hsel_spec β hβ
    rw [hz₁eq] at hw₁; rw [hz₂eq] at hw₂
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hw
    obtain ⟨_, _, _, _, hpp₁, hqq₁⟩ := b3ProdPoset_le_iff.mp hw₁
    obtain ⟨_, _, _, _, hpp₂, hqq₂⟩ := b3ProdPoset_le_iff.mp hw₂
    exact hq₁_ok q hq ((hqq₁.trans hq₁'q₀).trans hq₀1) α hα β hβ hαβ p₁ hp₁ p₂ hp₂
      ⟨p, hp, hpp₁, hpp₂⟩ ⟨hE.down hqq₁ ha₁, hE.down hqq₂ ha₂⟩
  have hcnt := hprod (ran sel) (ran_mem hselm) hsel_anti
  have hsel_inj : IsInjection (aleph1In W₀.carrier) (ran sel) sel := by
    refine ⟨⟨fun z hz ↦ by
        obtain ⟨α, hα, y, _, rfl⟩ := ZFSet.mem_prod.mp (hself.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hα, mem_ran.mpr ⟨α, hz⟩⟩, hself.2⟩,
      fun α hα β hβ z _ h₁ h₂ ↦ ?_⟩
    by_contra hne
    obtain ⟨p₁, hp₁, q₁', hq₁', hz₁eq, hq₁'q₀, ha₁⟩ :=
      apply_eq_of_mem (isFunction_of_isFunc hself) h₁ ▸ hsel_spec α hα
    obtain ⟨p₂, hp₂, q₂', hq₂', hz₂eq, hq₂'q₀, ha₂⟩ :=
      apply_eq_of_mem (isFunction_of_isFunc hself) h₂ ▸ hsel_spec β hβ
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hz₁eq.symm.trans hz₂eq)
    exact hq₁_ok q₁' hq₁' (hq₁'q₀.trans hq₀1) α hα β hβ hne p₁ hp₁ p₁ hp₁
      ⟨p₁, hp₁, P.le_refl p₁ hp₁, P.le_refl p₁ hp₁⟩ ⟨ha₁, ha₂⟩
  exact not_isCountableIn_aleph1In (isCountableIn_of_inj hΩm (ran_mem hselm)
    hselm hsel_inj hcnt)

/-! ### 4. `ReadTableTower` Case 1 and Case 2 adapters -/

/-- Helper: transport `ReadTableTower` across a Case 1 `Tall` tree step
(`∀ k, HasCCC M[G₀] (H.poset × C_k)`). -/
@[nolint defsWithUnderscore]
noncomputable def readTableTower_case1_tree_step (T : ReadTableTower M X)
    (π_name : ZFSet.{u}) (hπn : Name (T.order 0) π_name)
    (hunc : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      ¬ IsCountableIn (M.extend (T.order 0) hG₀).carrier X)
    (hlev : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      LevelData (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name))
    (hcase1 : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      ∀ ht : Tall (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name),
      ∀ k : ℕ, (hk : Positive (M.extend (T.order 0) hG₀).carrier X (zfNat k)
        (tuples (M.extend (T.order 0) hG₀).carrier X (zfNat k))) →
      HasCCC (M.extend (T.order 0) hG₀).carrier
        (b3ProdPoset ht.poset
          (positiveOrder (subset_genericExtension _ hG₀.one_mem T.X_mem)
            (TransitiveModel.trans omega_mem (zfNat_mem_omega k)) hk)))
    (htall₀ : ∀ G₀, ∀ hG₀ : IsGeneric (T.order 0) G₀,
      Tall (M.extend (T.order 0) hG₀).carrier (aleph1In M.carrier) (val G₀ π_name)) :
    ReadTableTower M X :=
  T.tree_step π_name hπn hlev fun n G hG hlev_n ↦ by
    have hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) :=
      by simpa [Nat.zero_add] using T.proj 0 n
    let G₀ := projImage (T.order 0) (T.forget 0 n) G
    have hG₀ : IsGeneric (T.order 0) G₀ := projImage_generic hπ hG
    let ht := htall₀ G₀ hG₀
    have hpos_n := positive_tuples_of_uncountable
      (W := (M.extend (T.order 0) hG₀).carrier)
      (subset_genericExtension _ hG₀.one_mem T.X_mem) (hunc G₀ hG₀) n
    have hprodQ := hasCCC_prod_quotient_of_prod_pos T hG₀ n hpos_n ht.poset
      (hcase1 G₀ hG₀ ht n hpos_n)
    have hG' : IsGeneric (T.order (0 + n)) G := by simpa [Nat.zero_add] using hG
    have hG₀' : IsGeneric (T.order 0) (projImage (T.order 0) (T.forget 0 n) G) :=
      projImage_generic (T.proj 0 n) hG'
    obtain ⟨hK, hExt⟩ := quotient_generic_of_proj (T.proj 0 n) hG'
    have hcccK := hasCCC_lift_of_prod_ccc hprodQ hK
    have hEq_n : (M.extend (T.order n) hG).carrier =
        ((M.extend (T.order 0) hG₀').extend
          (quotientPoset (T.order 0) (T.order (0 + n)) (T.forget 0 n) (T.proj 0 n) hG₀')
          hK).carrier := by
      have hcast : ∀ {a b : ℕ} (he : a = b) (h₁ : IsGeneric (T.order a) G)
          (h₂ : IsGeneric (T.order b) G),
          (M.extend (T.order a) h₁).carrier = (M.extend (T.order b) h₂).carrier := by
        intro a b he _ _; subst he; rfl
      rw [hExt]; exact hcast (Nat.zero_add n).symm hG hG'
    refine ⟨hlev_n.toLevels, ?_, ?_⟩
    · rw [ht.height, ccc_aleph1In_eq M (T.order 0) (T.ccc 0) hG₀,
        ccc_aleph1In_eq M (T.order n) (T.ccc n) hG]
    · have hccc_lift : HasCCC (M.extend (T.order n) hG).carrier
          (ht.poset.lift (projImage_ext_sub hπ hG)) :=
        hasCCC_cast_ext hEq_n.symm ⟨rfl, rfl⟩ hcccK
      have hsub_0n : (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG).carrier :=
        projImage_ext_sub hπ hG
      let Ω₀ := aleph1In M.carrier
      let π₀ := val G₀ π_name
      have hΩ₀_m : Ω₀ ∈ (M.extend (T.order 0) hG₀).carrier :=
        subset_genericExtension _ hG₀.one_mem aleph1In_mem
      have hπ₀_m : π₀ ∈ (M.extend (T.order 0) hG₀).carrier := hπn.value hG₀
      have h_cone : ∀ R ∈ regions (M.extend (T.order n) hG).carrier Ω₀ π₀,
          ∃ C ∈ regions (M.extend (T.order 0) hG₀).carrier Ω₀ π₀, C ⊆ R := by
        intro R hR
        obtain ⟨_, hRsub, α, hα, ⟨k, hk, hαk⟩, hfrom⟩ := (mem_regions (hsub_0n hΩ₀_m)).mp hR
        have hαm := TransitiveModel.trans hΩ₀_m hα
        have hkm : k ∈ (M.extend (T.order 0) hG₀).carrier :=
          TransitiveModel.trans omega_mem hk
        let C := above Ω₀ π₀ α {k}
        have hCm : C ∈ (M.extend (T.order 0) hG₀).carrier :=
          above_mem hΩ₀_m hπ₀_m hαm (singleton_mem hkm)
        have hCsub_n : C ⊆ nodes Ω₀ := fun z hz ↦ by
          obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          exact node_iff.mpr ⟨hβ, hl⟩
        have hCsub_R : C ⊆ R := fun z hz ↦ by
          obtain ⟨β, hβ, l, hl, rfl⟩ := ZFSet.mem_prod.mp (Filling.pairSep_subset hz)
          obtain ⟨-, -, hαβ, hd⟩ := mem_above.mp hz
          rw [ZFSet.mem_singleton] at hd
          exact (hfrom β hβ l hl).mpr ⟨hαβ, hd ▸ hαk⟩
        have hCreg : Region Ω₀ π₀ C := by
          refine ⟨α, hα, ⟨k, hk, mem_above.mpr ⟨hα, hk, fun _ h ↦ h,
            ZFSet.mem_singleton.mpr (hlev_n.toLevels.refl α hα k hk)⟩⟩, fun β hβ l hl ↦ ?_⟩
          rw [mem_above, mem_above]
          constructor
          · rintro ⟨-, -, hαβ, hd⟩
            have hd_mem := hlev_n.toLevels.letter hβ hα hαβ hl
            refine ⟨hαβ, hα, hd_mem, fun _ h ↦ h, ?_⟩
            rwa [hlev_n.toLevels.refl α hα _ hd_mem]
          · rintro ⟨hαβ, -, -, -, hd⟩
            have hd_mem := hlev_n.toLevels.letter hβ hα hαβ hl
            rw [hlev_n.toLevels.refl α hα _ hd_mem] at hd
            exact ⟨hβ, hl, hαβ, hd⟩
        exact ⟨C, (mem_regions hΩ₀_m).mpr ⟨hCm, hCsub_n, hCreg⟩, hCsub_R⟩
      intro A hA hanti
      let W_n := (M.extend (T.order n) hG).carrier
      have hΩ_n : Ω₀ ∈ W_n := hsub_0n hΩ₀_m
      have hπ_n : π₀ ∈ W_n := hsub_0n hπ₀_m
      have hsel_d : Definable2 W_n fun R C ↦
          C ∈ regions (M.extend (T.order 0) hG₀).carrier Ω₀ π₀ ∧ C ⊆ R := by
        have _ := hsub_0n (regions_mem hΩ₀_m hπ₀_m)
        zfdef
      obtain ⟨f, hfm, hff, hfspec⟩ := exists_selector_of_definable hA
        (hsub_0n (regions_mem hΩ₀_m hπ₀_m)) hsel_d fun R hR ↦ by
          obtain ⟨C, hC, hCR⟩ := h_cone R (hanti.1 hR)
          exact ⟨C, hC, hC, hCR⟩
      have hrf_anti : (ht.poset.lift hsub_0n).IsAntichain (ran f) := by
        refine ⟨fun C hC ↦ by
            obtain ⟨R, hR⟩ := mem_ran.mp hC
            exact (ZFSet.pair_mem_prod.mp (hff.1 hR)).2,
          fun C₁ hC₁ C₂ hC₂ hne ⟨D, hD, hD1, hD2⟩ ↦ ?_⟩
        obtain ⟨R₁, hR₁⟩ := mem_ran.mp hC₁
        obtain ⟨R₂, hR₂⟩ := mem_ran.mp hC₂
        have hR₁A := (ZFSet.pair_mem_prod.mp (hff.1 hR₁)).1
        have hR₂A := (ZFSet.pair_mem_prod.mp (hff.1 hR₂)).1
        have hneR : R₁ ≠ R₂ := fun he ↦ by
          subst he; exact hne ((isFunction_of_isFunc hff).2 R₁ C₁ C₂ hR₁ hR₂)
        have hC₁R₁ := (apply_eq_of_mem (isFunction_of_isFunc hff) hR₁ ▸ hfspec R₁ hR₁A).2
        have hC₂R₂ := (apply_eq_of_mem (isFunction_of_isFunc hff) hR₂ ▸ hfspec R₂ hR₂A).2
        have hDn : D ∈ regions W_n Ω₀ π₀ := by
          obtain ⟨hDm, hDs, hDr⟩ := (mem_regions hΩ₀_m).mp hD
          exact (mem_regions hΩ_n).mpr ⟨hsub_0n hDm, hDs, hDr⟩
        exact hanti.2 R₁ hR₁A R₂ hR₂A hneR
          ⟨D, hDn,
            mem_inclusion.mpr ⟨hDn, hanti.1 hR₁A, (mem_inclusion.mp hD1).2.2.trans hC₁R₁⟩,
            mem_inclusion.mpr ⟨hDn, hanti.1 hR₂A, (mem_inclusion.mp hD2).2.2.trans hC₂R₂⟩⟩
      have hcnt := hccc_lift (ran f) (ran_mem hfm) hrf_anti
      have hfinj : IsInjection A (ran f) f := by
        refine ⟨⟨fun z hz ↦ by
            obtain ⟨R, hR, C, _, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
            exact ZFSet.pair_mem_prod.mpr ⟨hR, mem_ran.mpr ⟨R, hz⟩⟩, hff.2⟩,
          fun R₁ hR₁ R₂ hR₂ C _ h1 h2 ↦ ?_⟩
        by_contra hneR
        have hC := (ZFSet.pair_mem_prod.mp (hff.1 h1)).2
        have hCn : C ∈ regions W_n Ω₀ π₀ := by
          obtain ⟨hCm, hCs, hCr⟩ := (mem_regions hΩ₀_m).mp hC
          exact (mem_regions hΩ_n).mpr ⟨hsub_0n hCm, hCs, hCr⟩
        have hCR₁ := (apply_eq_of_mem (isFunction_of_isFunc hff) h1 ▸ hfspec R₁ hR₁).2
        have hCR₂ := (apply_eq_of_mem (isFunction_of_isFunc hff) h2 ▸ hfspec R₂ hR₂).2
        exact hanti.2 R₁ hR₁ R₂ hR₂ hneR
          ⟨C, hCn, mem_inclusion.mpr ⟨hCn, hanti.1 hR₁, hCR₁⟩,
            mem_inclusion.mpr ⟨hCn, hanti.1 hR₂, hCR₂⟩⟩
      exact isCountableIn_of_inj hA (ran_mem hfm) hfm hfinj hcnt

/-- Case 2 `ReadTableTower` step: given a witness `q₀ ∈ (T.order l).P` forcing
failure of `HasCCC` for the tree order, `T.shift_borel l hq₀` preserves the
entire `ReadTableTower` structure. -/
@[nolint defsWithUnderscore]
noncomputable def readTableTower_case2_borel_step (T : ReadTableTower M X) (l : ℕ)
    {q₀ : ZFSet.{u}} (hq₀ : q₀ ∈ (T.order l).P) : ReadTableTower M X :=
  T.shift_borel l hq₀

end TopologyByExample.Forcing.CaptureWideModels
