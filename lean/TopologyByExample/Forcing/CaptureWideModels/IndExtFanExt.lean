/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanMain

/-!
# Final assembly of the Case 1 Laver-fan (`L`) successor step on `IndExtState`

Completes `IndExtState.step_fan` on top of `IndExtFanMain.lean` by proving:
1. `elem_hit_stem_prop` — generic density lemma forcing the stem of `u δ` in an `N`-generic
   filter on `(S'.iters n).poset` to satisfy any definable `H(θ)`-property extendable in every
   Laver tree.
2. `proj_elem_of_fan` — projecting an `N`-generic filter `G_x'` on `(S'.iters n).poset` down to
   an `N`-generic filter `G_x` on `(S.iters n).poset` preserving `MatchesBase` and `ExtendsElem`.
3. `elemExtAt_fan_step` — preservation of `ElemExtAt` with `V₀' = V₀`, using
   `elemUnique_of_towerRO` (no `huniq` hypothesis) and `elem_hit_stem_prop`.
4. `hasIndExt_fan_step` — combining `indGenAt_fan_step` and `elemExtAt_fan_step`.
5. `IndExtState.step_fan` — the full Case 1 Laver-fan successor step on `IndExtState`
   (taking `hpow_P0`, no `hTrace`, no `huniq`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep CaptureRank TagPartition CreatureQSet
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta elem_sep_mem_of_HTheta_def normElemFn)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Small helpers -/

/-- `concatTuple n k x y` is distinct whenever `x`, `y` are distinct and disjoint. -/
private theorem distinct_concatTuple {n k : ℕ} {x y : ZFSet.{u}}
    (hxd : Distinct (zfNat n) x) (hyd : Distinct (zfNat k) y)
    (hxy : ∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) :
    Distinct (zfNat (n + k)) (concatTuple n k x y) := by
  intro i hi j hj hij
  obtain ⟨i', rfl⟩ := index_cases hi
  obtain ⟨j', rfl⟩ := index_cases hj
  by_cases h1 : i'.val < n <;> by_cases h2 : j'.val < n
  · rw [concatTuple, tuple_apply, tuple_apply, ite_eq_left h1, ite_eq_left h2] at hij
    exact hxd _ (index_mem ⟨i'.val, h1⟩) _ (index_mem ⟨j'.val, h2⟩) hij
  · rw [concatTuple, tuple_apply, tuple_apply, ite_eq_left h1, ite_eq_right h2] at hij
    exact (hxy _ (index_mem ⟨i'.val, h1⟩) _ (index_mem ⟨j'.val - n, by omega⟩) hij).elim
  · rw [concatTuple, tuple_apply, tuple_apply, ite_eq_right h1, ite_eq_left h2] at hij
    exact (hxy _ (index_mem ⟨j'.val, h2⟩) _ (index_mem ⟨i'.val - n, by omega⟩) hij.symm).elim
  · rw [concatTuple, tuple_apply, tuple_apply, ite_eq_right h1, ite_eq_right h2] at hij
    have heq := hyd _ (index_mem ⟨i'.val - n, by omega⟩) _ (index_mem ⟨j'.val - n, by omega⟩) hij
    have hnat : i'.val - n = j'.val - n := zfNat_injective heq
    exact congrArg zfNat (by omega)

/-- `concatTuple n k x y` avoids `N` whenever `x` and `y` do. -/
private theorem avoids_concatTuple {n k : ℕ} {x y N : ZFSet.{u}}
    (hxN : CaptureVertices.Avoids (zfNat n) x N)
    (hyN : CaptureVertices.Avoids (zfNat k) y N) :
    CaptureVertices.Avoids (zfNat (n + k)) (concatTuple n k x y) N := by
  intro i hi; obtain ⟨i', rfl⟩ := index_cases hi
  rw [concatTuple, tuple_apply]; split_ifs with h1
  · exact hxN _ (index_mem ⟨i'.val, h1⟩)
  · exact hyN _ (index_mem ⟨i'.val - n, by omega⟩)

/-- `On (zfNat (n + k)) (concatTuple n k x y) a` unfolded in terms of `x` and `y`. -/
private theorem on_concatTuple_iff {W : Set ZFSet.{u}} [TransitiveModel W] {X : ZFSet.{u}}
    (_hX : X ∈ W) {n k : ℕ} {x y a : ZFSet.{u}}
    (_hxm : x ∈ tuples W X (zfNat n)) (_hym : y ∈ tuples W X (zfNat k)) :
    On (zfNat (n + k)) (concatTuple n k x y) a ↔
      On (zfNat n) x a ∧ ∀ j ∈ zfNat k,
        InTreeBody (apply y j)
          (apply a (apply (zfFinSeq k fun s : Fin k ↦ zfNat (n + s.val)) j)) := by
  constructor
  · intro h
    refine ⟨fun i hi ↦ ?_, fun j hj ↦ ?_⟩
    · obtain ⟨i', rfl⟩ := index_cases hi
      have h1 := h _ (index_mem ⟨i'.val, by omega⟩)
      rwa [concatTuple, tuple_apply, ite_eq_left i'.isLt] at h1
    · obtain ⟨j', rfl⟩ := index_cases hj
      have h1 := h _ (index_mem ⟨n + j'.val, by omega⟩)
      have hnot : ¬ (n + j'.val < n) := by omega
      rw [concatTuple, tuple_apply, ite_eq_right hnot] at h1
      have hsub : n + j'.val - n = j'.val := by omega
      rw [hsub] at h1
      have happ : apply (zfFinSeq k fun s : Fin k ↦ zfNat (n + s.val)) (zfNat j'.val) =
          zfNat (n + j'.val) := tuple_apply (f := fun s : Fin k ↦ zfNat (n + s.val)) j'
      rwa [happ]
  · rintro ⟨h1, h2⟩ i hi
    obtain ⟨i', rfl⟩ := index_cases hi
    rw [concatTuple, tuple_apply]
    split_ifs with hlt
    · exact h1 _ (index_mem ⟨i'.val, hlt⟩)
    · have hj := h2 _ (index_mem ⟨i'.val - n, by omega⟩)
      rwa [tuple_apply, show n + (i'.val - n) = i'.val by omega] at hj

/-- Convert `CaptureRank.Limits` on the `roPoset` family system to `L.fan.system`. -/
theorem fan_limits_of_ro {P : ForcingPoset s.middle.carrier}
    {m U U_ro X : ZFSet.{u}}
    (L : CaptureIteration.Table (normPoset P) m U X true)
    (hUn : Name (roPoset P) U_ro)
    (hfam : ∀ G, ∀ hG : IsGeneric (roPoset P) G,
      IsFamily (s.middle.extend (roPoset P) hG).carrier (val G U_ro))
    (hU_eq : ∀ G, ∀ _hG : IsGeneric P G,
      val (normFilter P G) U = val (roFilter P G) U_ro)
    (hLim : ∀ G, ∀ hG : IsGeneric (roPoset P) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem (hUn.value hG) (hfam G hG)) c.X (zfNat k))
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (k : ℕ) :
    CaptureRank.Limits (L.fan.system (normFilter_generic hG)) c.X (zfNat k) := by
  obtain ⟨hGr, hW_ro⟩ := Tools.ro_generic_of hG
  have hEq : (s.middle.extend (roPoset P) hGr).carrier =
      (s.middle.extend (normPoset P) (normFilter_generic hG)).carrier := by
    rw [genericExtension_normFilter_eq hG]
    exact hW_ro
  have hU : val (roFilter P G) U_ro = val (normFilter P G) U := (hU_eq G hG).symm
  have h1' : val (normFilter P G) U ∈
      (s.middle.extend (normPoset P) (normFilter_generic hG)).carrier :=
    hEq ▸ hU ▸ hUn.value hGr
  have hf1' : IsFamily (s.middle.extend (normPoset P) (normFilter_generic hG)).carrier
      (val (normFilter P G) U) := by
    have auxf : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
        (hV : V₁ = V₂) {U₁ U₂ : ZFSet.{u}} (hU' : U₁ = U₂),
        IsFamily V₁ U₁ → IsFamily V₂ U₂ := by rintro _ _ _ _ rfl _ _ rfl; exact id
    exact auxf hEq hU (hfam _ hGr)
  have aux : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
      (hV : V₁ = V₂) {U₁ U₂ : ZFSet.{u}} (hU' : U₁ = U₂)
      (h1 : U₁ ∈ V₁) (hf1 : IsFamily V₁ U₁) (h2 : U₂ ∈ V₂) (hf2 : IsFamily V₂ U₂),
      CaptureRank.Limits (familySystem h1 hf1) c.X (zfNat k) →
      CaptureRank.Limits (familySystem h2 hf2) c.X (zfNat k) := by
    rintro _ _ _ _ rfl _ _ rfl _ _ _ _; exact id
  exact aux hEq hU (hUn.value hGr) (hfam _ hGr) h1' hf1' (hLim _ hGr k)

/-- Helper: `restrict (insert (ZFSet.pair δ e) v) δ = v` when `v ∈ s.base.pool δ`. -/
private theorem restrict_insert_delta_pool {e v : ZFSet.{u}} (hv : v ∈ s.base.pool δ) :
    restrict (insert (ZFSet.pair δ e) v) δ = v := by
  refine ZFSet.ext fun z ↦ ?_
  rw [mem_restrict]
  constructor
  · rintro ⟨hz, l, hl, w, rfl⟩
    rcases ZFSet.mem_insert_iff.mp hz with heq | hr
    · obtain ⟨hld, _⟩ := ZFSet.pair_inj.mp heq
      subst hld; exact (ZFSet.mem_irrefl l hl).elim
    · exact hr
  · intro hz
    obtain ⟨l, w, rfl⟩ := (mem_pool.mp hv).fn.1 z hz
    exact ⟨ZFSet.mem_insert_of_mem _ hz, l, (mem_pool.mp hv).bound (mem_dom.mpr ⟨w, hz⟩), w, rfl⟩

/-- Helper: `zfFinSeq k f ∈ V` when each `f i ∈ V`. -/
private theorem zfFinSeq_mem_ext {V : Set ZFSet.{u}} [TransitiveModel V] {k : ℕ}
    {f : Fin k → ZFSet.{u}} (hf : ∀ i, f i ∈ V) : zfFinSeq k f ∈ V := by
  have haux : ∀ m : ℕ, (hm : m ≤ k) →
      zfFinSeq m (fun i : Fin m ↦ f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩) ∈ V := by
    intro m hm
    induction m with
    | zero =>
      have hre : zfFinSeq 0 (fun i : Fin 0 ↦ f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hm⟩) = ∅ :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ let ⟨i, _⟩ := mem_zfFinSeq_iff.mp hz; i.elim0,
          fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      rw [hre]; exact empty_mem V
    | succ m ih =>
      let g (j : ℕ) (hj : j ≤ k) :=
        zfFinSeq j fun i : Fin j ↦ f ⟨i.val, Nat.lt_of_lt_of_le i.isLt hj⟩
      have heq : g (m + 1) hm =
          insert (ZFSet.pair (zfNat m) (f ⟨m, hm⟩)) (g m (Nat.le_of_succ_le hm)) := by
        refine ZFSet.ext fun z ↦ ?_
        rw [mem_zfFinSeq_iff, ZFSet.mem_insert_iff, mem_zfFinSeq_iff]
        constructor
        · rintro ⟨i, rfl⟩
          by_cases hlt : i.val < m
          · exact Or.inr ⟨⟨i.val, hlt⟩, rfl⟩
          · have he : i.val = m := by omega
            refine Or.inl ?_; congr 1
            · exact congrArg zfNat he
            · congr 1; exact Fin.ext he
        · rintro (rfl | ⟨i, rfl⟩)
          · exact ⟨⟨m, Nat.lt_succ_self m⟩, rfl⟩
          · exact ⟨⟨i.val, Nat.lt_succ_of_lt i.isLt⟩, rfl⟩
      change g (m + 1) hm ∈ V
      rw [heq]
      exact insert_mem (pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))
        (hf ⟨m, hm⟩)) (ih (Nat.le_of_succ_le hm))
  exact haux k le_rfl

/-- Extension property for finite sequences: every Laver tree contains either `s₀` or a
node of length `dom s₀` incomparable with `s₀`, extending any stem `st`. -/
private theorem stem_ext_cmp {V : Set ZFSet.{u}} [TransitiveModel V]
    (F : CaptureFan.System V) {s₀ : ZFSet.{u}} (hs₀_fs : s₀ ∈ finSeqs ZFSet.omega.{u})
    {T : ZFSet.{u}} (hTP : T ∈ F.poset.P) {st : ZFSet.{u}} (hst : F.Stem T st) :
    ∃ t ∈ T, st ⊆ t ∧ (s₀ ⊆ t ∨ (¬ s₀ ⊆ t ∧ ¬ t ⊆ s₀)) := by
  by_cases h1 : s₀ ⊆ st
  · exact ⟨st, hst.1, fun _ h ↦ h, Or.inl h1⟩
  · by_cases h2 : st ⊆ s₀
    · by_cases hm : s₀ ∈ T
      · exact ⟨s₀, hm, h2, Or.inl fun _ h ↦ h⟩
      · obtain ⟨d, hd⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs₀_fs)
        have hT_seq := (F.mem_poset.mp hTP).1.2.1
        obtain ⟨w, hwT, hsw, hdw⟩ := hst.long hTP (zfNat_mem_omega (d - 1))
        have hw_seq := hT_seq hwT
        let w' := restrict w (zfNat d)
        have hdw_sub : zfNat d ⊆ dom w := fun i hi ↦ by
          obtain ⟨dw, hdw_eq⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hw_seq)
          rw [hdw_eq] at hdw ⊢
          obtain ⟨m, hm_lt, rfl⟩ := mem_zfNat_nat_iff.mp hi
          obtain ⟨r, hr_lt, hre⟩ := mem_zfNat_nat_iff.mp hdw
          have hr_eq : r = d - 1 := zfNat_injective hre.symm
          exact mem_zfNat_nat_iff.mpr ⟨m, by omega, rfl⟩
        have hw'_fs : w' ∈ finSeqs ZFSet.omega.{u} :=
          restrict_mem_finSeqs hw_seq hdw_sub (zfNat_mem_omega d)
        have hdom_w' : dom w' = zfNat d := ZFSet.ext fun i ↦ by
          constructor
          · intro hi; obtain ⟨_, hy⟩ := mem_dom.mp hi
            obtain ⟨_, j, hj, _, heq⟩ := mem_restrict.mp hy
            exact (ZFSet.pair_inj.mp heq).1 ▸ hj
          · intro hi
            exact mem_dom.mpr ⟨apply w i, pair_mem_restrict.mpr
              ⟨pair_apply_mem (finSeqs_isFunction hw_seq) (hdw_sub hi), hi⟩⟩
        have hw'_T : w' ∈ T :=
          (F.mem_poset.mp hTP).1.prefix_mem hwT hw'_fs (fun _ hz ↦ (mem_restrict.mp hz).1)
        have hsw' : st ⊆ w' := fun z hz ↦ by
          obtain ⟨i, _, y, _, rfl⟩ := ZFSet.mem_prod.mp
            ((finSeqs_isFunc_dom (hT_seq hst.1)).1 hz)
          exact pair_mem_restrict.mpr ⟨hsw hz, hd ▸ mem_dom.mpr ⟨y, h2 hz⟩⟩
        have hne_w : w' ≠ s₀ := fun h ↦ hm (h ▸ hw'_T)
        have hnc : ¬ s₀ ⊆ w' ∧ ¬ w' ⊆ s₀ :=
          ⟨fun hs_w ↦ hne_w (by
              have hf1 : ZFSet.IsFunc (zfNat d) ZFSet.omega.{u} s₀ := hd ▸ finSeqs_isFunc_dom hs₀_fs
              have hf2 : ZFSet.IsFunc (zfNat d) ZFSet.omega.{u} w' :=
                hdom_w' ▸ finSeqs_isFunc_dom hw'_fs
              exact (func_ext hf1 hf2 fun i hi ↦
                (apply_eq_of_mem (finSeqs_isFunction hw'_fs)
                  (hs_w (pair_apply_mem (finSeqs_isFunction hs₀_fs) (hd.symm ▸ hi)))).symm).symm),
           fun hw_s ↦ hne_w (by
              have hf1 : ZFSet.IsFunc (zfNat d) ZFSet.omega.{u} w' :=
                hdom_w' ▸ finSeqs_isFunc_dom hw'_fs
              have hf2 : ZFSet.IsFunc (zfNat d) ZFSet.omega.{u} s₀ := hd ▸ finSeqs_isFunc_dom hs₀_fs
              exact func_ext hf1 hf2 fun i hi ↦
                (apply_eq_of_mem (finSeqs_isFunction hs₀_fs)
                  (hw_s (pair_apply_mem (finSeqs_isFunction hw'_fs) (hdom_w'.symm ▸ hi)))).symm)⟩
        exact ⟨w', hw'_T, hsw', Or.inr hnc⟩
    · exact ⟨st, hst.1, fun _ h ↦ h, Or.inr ⟨h1, h2⟩⟩

/-- `tuples W c.X (zfNat k) = tuples M c.X (zfNat k)` whenever `M ⊆ W` and `c.X ∈ M`. -/
private theorem tuples_eq_of_sub_ext {M W : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel W] (hMW : M ⊆ W) {X : ZFSet.{u}} (hXM : X ∈ M) (k : ℕ) :
    tuples W X (zfNat k) = tuples M X (zfNat k) := by
  have hXW : X ∈ W := hMW hXM
  have hkm : zfNat k ∈ ZFSet.omega.{u} := zfNat_mem_omega k
  refine ZFSet.ext fun y ↦ ?_
  rw [mem_tuples hXW hkm, mem_tuples hXM hkm]

/-- Reflexivity of `PairTest` at `δ` from `htest_iff` and `(L n).row_iff`. -/
private theorem pairTest_refl_fan {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    {j : ℕ} {a u e : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c j).P)
    (hu : u ∈ s.base.pool δ) (he : e ∈ entries s.middle.carrier true) :
    PairTest (S'.books j) δ a u e e := by
  have hnp : normElem (S.iters j).poset.one (ZFSet.pair a u) ∈ (normPoset (S.iters j).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  exact (htest_iff j a ha u hu e he e he).mpr
    (((L j).row_iff hnp he he).mpr fun _ _ _ _ h ↦ h)

/-- Helper: `apply (S'.books j) l = apply (S.books j) l` for all `l ∈ δ`. -/
private theorem books_eq_lt_fan {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    (j : ℕ) {l : ZFSet.{u}} (hl : l ∈ δ) :
    apply (S'.books j) l = apply (S.books j) l := by
  have hm := pair_apply_mem (S.iters j).fn ((S.iters j).domain hl)
  have h2 : ZFSet.pair l (apply (S.books j) l) ∈ restrict (S'.books j) δ := by
    rw [hres j]; exact pair_mem_restrict.mpr ⟨hm, hl⟩
  exact apply_eq_of_mem (S'.iters j).fn (mem_restrict.mp h2).1

/-- Helper: `normElem_mem` inside `H(θ)` / `M`. -/
private theorem restrict_lt_mem_pool {u : ZFSet.{u}} (hu : u ∈ s.base.pool (insert δ δ))
    (hδM : δ ∈ s.middle.carrier) : restrict u δ ∈ s.base.pool δ :=
  mem_pool.mpr ((mem_pool.mp hu).cut hδM)

/-- Helper: a condition `u ∈ s.base.pool (insert δ δ)` with `δ ∉ dom u` lies in `s.base.pool δ`. -/
private theorem mem_pool_of_not_dom {u : ZFSet.{u}} (hu : u ∈ s.base.pool (insert δ δ))
    (hnd : δ ∉ dom u) : u ∈ s.base.pool δ :=
  mem_pool.mpr ⟨(mem_pool.mp hu).mem, (mem_pool.mp hu).sub, (mem_pool.mp hu).fn,
    fun _ hl ↦ (ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hl)).resolve_left
      fun h ↦ hnd (h ▸ hl),
    (mem_pool.mp hu).pattern⟩

/-- Helper: `evalLaverNice` is a subset of `val (normFilter P G) τ` whenever `G_x ⊆ G`. -/
private theorem evalLaverNice_sub_val {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {G_x G : Set ZFSet.{u}} {τ : ZFSet.{u}} (hsub : ∀ p ∈ G_x, p ∈ G)
    (hG : IsGeneric P G)
    (hτB : τ ∈ laverNiceB M.carrier (normPoset P).P (normPoset P).le) :
    evalLaverNice P G_x τ ⊆ val (normFilter P G) τ := fun t ht ↦ by
  obtain ⟨htf, r, hrG, hpair⟩ := mem_evalLaverNice.mp ht
  have h1 : t ∈ evalLaverNice P G τ := mem_evalLaverNice.mpr ⟨htf, r, hsub r hrG, hpair⟩
  have heq : evalLaverNice P G τ = val (normFilter P G) τ :=
    evalLaverNice_eq_val (M := M) (P := P) hG hτB
  exact heq ▸ h1

/-- Helper: `evalLaverNice` monotonicity from a `PairTest` condition in `G_x`. -/
private theorem evalLaverNice_sub_of_pairTest {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    {n : ℕ} {G_x : Set ZFSet.{u}}
    (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x)
    {a u e e' : ZFSet.{u}} (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool δ)
    (he : e ∈ entries s.middle.carrier true) (he' : e' ∈ entries s.middle.carrier true)
    (he'N : e' ∈ gm.middleSubmodel)
    (haGx : ZFSet.pair a u ∈ G_x)
    (hpt : PairTest (S'.books n) δ a u e e') :
    evalLaverNice (S.iters n).poset G_x (apply (X n) e) ⊆
    evalLaverNice (S.iters n).poset G_x (apply (X n) e') := fun t ht ↦ by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hEl := mp.elem.2.2
  obtain ⟨htf, r, hrG, hpair⟩ := mem_evalLaverNice.mp ht
  obtain ⟨r', hr'G, hr'r, hr'a⟩ := hGx.directed hrG haGx
  have hrow := (htest_iff n a ha u hu e he e' he').mp hpt
  have hnp : normElem (S.iters n).poset.one (ZFSet.pair a u) ∈ (normPoset (S.iters n).poset).P :=
    mem_normDom.mpr ⟨ZFSet.pair a u, ZFSet.pair_mem_prod.mpr ⟨ha, hu⟩, rfl⟩
  have hτ'N := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN n) he'N
  have hτB := apply_mem_codomain (L n).indexes.1 he
  have hτ'B := apply_mem_codomain (L n).indexes.1 he'
  refine elem_evalLaverNice_mem_of_forced mp hτ'N hτ'B htf hGx hr'G fun G₁ hG₁ hr'1 ↦ ?_
  have hsubG := ((L n).row_iff hnp he he').mp hrow
    (normFilter (S.iters n).poset G₁) (normFilter_generic hG₁)
    ⟨ZFSet.pair a u, hG₁.upward hr'1 (hGx.subset _ haGx).1 hr'a, rfl⟩
  have ht1 : t ∈ val (normFilter (S.iters n).poset G₁) (apply (X n) e) := by
    rw [← evalLaverNice_eq_val hG₁ hτB]
    exact mem_evalLaverNice.mpr ⟨htf, r, hG₁.upward hr'1 (hGx.subset _ hrG).1 hr'r, hpair⟩
  exact hsubG ht1

/-- Extending a condition `p ∈ (S'.iters n).poset.P` by `r = (b, v_r) ∈ (S.iters n).poset.P`
when `δ ∉ dom p.2`. -/
private theorem le_of_not_dom_fan {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {n : ℕ} {b v_r a u : ZFSet.{u}}
    (hb : b ∈ (extraZeroLift s c n).P) (hv_r : v_r ∈ s.base.pool δ)
    (ha : a ∈ (extraZeroLift s c n).P) (hu : u ∈ s.base.pool (insert δ δ))
    (hnd : δ ∉ dom u)
    (hle0 : (S.iters n).poset.Le (ZFSet.pair b v_r) (ZFSet.pair a u)) :
    ZFSet.pair b v_r ∈ (S'.iters n).poset.P ∧
    (S'.iters n).poset.Le (ZFSet.pair b v_r) (ZFSet.pair a u) := by
  have hsub : δ ⊆ insert δ δ := fun _ h ↦ ZFSet.mem_insert_of_mem _ h
  have hvp : v_r ∈ s.base.pool (insert δ δ) := mem_pool.mpr ((mem_pool.mp hv_r).mono hsub)
  have h1 := (S.iters n).le_iff.mp hle0
  refine ⟨ZFSet.pair_mem_prod.mpr ⟨hb, hvp⟩,
    (S'.iters n).le_iff.mpr ⟨hb, hvp, ha, hu, h1.2.2.2.2.1, h1.2.2.2.2.2.1, fun l hl ↦ ?_⟩⟩
  have hlδ : l ∈ δ := (ZFSet.mem_insert_iff.mp ((mem_pool.mp hu).bound hl)).resolve_left
    fun h ↦ hnd (h ▸ hl)
  exact (pairTest_congr (books_eq_lt_fan hres n hlδ)).mpr (h1.2.2.2.2.2.2 l hl)

/-- Helper: `ZFSet.pair a b ∈ (S'.iters n).poset.P` implies `a, b ∈ N` when `(a, b) ∈ N`. -/
private theorem pair_mem_N_coords {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {a b : ZFSet.{u}} (h : ZFSet.pair a b ∈ gm.middleSubmodel) :
    a ∈ gm.middleSubmodel ∧ b ∈ gm.middleSubmodel :=
  elemSubmodel_pair_proj_mem (s.ground_sub gm.theta_mem) mp.theta_reg_M mp.elem.2.2 h

/-- Clean version of `le_res_self_fan` directly from `extends_of_subset`. -/
private theorem le_res_self_fan' {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {n : ℕ} {a u : ZFSet.{u}} (hp : ZFSet.pair a u ∈ (S'.iters n).poset.P) :
    (S'.iters n).poset.Le (ZFSet.pair a u) (ZFSet.pair a (restrict u δ)) := by
  obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hp
  have hur : restrict u δ ∈ s.base.pool δ := restrict_lt_mem_pool hu (S.iters n).mem
  have hup : restrict u δ ∈ s.base.pool (insert δ δ) :=
    mem_pool.mpr ((mem_pool.mp hur).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
  exact (S'.iters n).le_iff.mpr ⟨ha, hu, ha, hup, (extraZeroLift s c n).le_refl a ha,
    (S'.iters n).extends_of_subset ha (mem_pool.mp hu) (mem_pool.mp hup)
      fun _ hz ↦ (mem_restrict.mp hz).1⟩

/-! ### 2. Generic stem-hitting lemma (`elem_hit_stem_prop`) -/

/-- Any `H(θ)`-definable property `φ` of finite sequences that can be extended to hold in every
Laver tree is realized by the stem index of `v δ` for some `(b, v) ∈ G'`. -/
theorem elem_hit_stem_prop {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hmN : m ∈ gm.middleSubmodel)
    (hiterP'N : ∀ j, (S'.iters j).poset.P ∈ gm.middleSubmodel)
    {n : ℕ} {G' : Set ZFSet.{u}}
    (hG' : IsElemGeneric (S'.iters n).poset gm.middleSubmodel G')
    {s₀ : ZFSet.{u}} (hs₀_fs : s₀ ∈ finSeqs ZFSet.omega.{u})
    (hs₀N : s₀ ∈ gm.middleSubmodel) :
    ∃ b v, ZFSet.pair b v ∈ G' ∧ δ ∈ dom v ∧
      ∃ idx ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In s.middle.carrier,
        apply v δ = ZFSet.pair idx ξ ∧
        (s₀ ⊆ apply m idx ∨ (¬ s₀ ⊆ apply m idx ∧ ¬ apply m idx ⊆ s₀)) := by
  let P_n := (S.iters n).poset
  let P'_n := (S'.iters n).poset
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδN := delta_mem_N' mp
  have hωN : ZFSet.omega.{u} ∈ gm.middleSubmodel :=
    elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨δ, hδN⟩
  have h1N : aleph1In s.middle.carrier ∈ gm.middleSubmodel :=
    elemSubmodel_aleph1In_mem hθM hθReg h1θ hEl ⟨δ, hδN⟩
  let φ : ZFSet.{u} → Prop := fun t ↦ s₀ ⊆ t ∨ (¬ s₀ ⊆ t ∧ ¬ t ⊆ s₀)
  let D := ZFSet.sep (fun r' ↦ ∃ b v, r' = ZFSet.pair b v ∧ δ ∈ dom v ∧
    ∃ idx ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In s.middle.carrier,
      apply v δ = ZFSet.pair idx ξ ∧ φ (apply m idx)) P'_n.P
  have hD_den : P'_n.IsDense D := fun p hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    -- Ensure `δ ∈ dom u₀`.
    obtain ⟨u₀, hu₀, hδu₀, hle_u₀⟩ : ∃ u₀ ∈ s.base.pool (insert δ δ), δ ∈ dom u₀ ∧
        P'_n.Le (ZFSet.pair a u₀) (ZFSet.pair a u) := by
      by_cases hδu : δ ∈ dom u
      · exact ⟨u, hu, hδu, P'_n.le_refl _ hp⟩
      · have hur := mem_pool_of_not_dom hu hδu
        obtain ⟨idx, hidx, _⟩ := (L n).numbering.onto ∅ empty_mem_finSeqs_omega
        have hidx_l : idx ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx
        obtain ⟨τ, hτ, hτg⟩ := (L n).fan.cone (L n).top ((L n).numbering.stem_at idx)
        obtain ⟨ξ, hξ, _⟩ := (L n).indexes.2.2 idx hidx_l τ hτ hτg
        let e₀ := ZFSet.pair idx ξ
        have he₀ : e₀ ∈ entries s.middle.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx_l, hξ⟩
        obtain ⟨hm, hle⟩ := le_insert_entry_iet (S'.iters n) hδ ha hur he₀
        exact ⟨insert (ZFSet.pair δ e₀) u, (ZFSet.pair_mem_prod.mp hm).2,
          mem_dom.mpr ⟨e₀, ZFSet.mem_insert _ _⟩, hle⟩
    let e₀ := apply u₀ δ
    have he₀ : e₀ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu₀).sub
        (pair_apply_mem (mem_pool.mp hu₀).fn hδu₀))).2
    obtain ⟨idx₀, hidx₀, ξ₀, hξ₀, he₀_eq⟩ := ZFSet.mem_prod.mp he₀
    have hur₀ : restrict u₀ δ ∈ s.base.pool δ := restrict_lt_mem_pool hu₀ (S.iters n).mem
    have hprP : ZFSet.pair a (restrict u₀ δ) ∈ P_n.P := ZFSet.pair_mem_prod.mpr ⟨ha, hur₀⟩
    obtain ⟨G, hG, hprG⟩ := exists_generic s.middle P_n hprP
    have hGn := normFilter_generic hG
    let F_n := (L n).fan.system hGn
    obtain ⟨hTP, hTs⟩ := (L n).tree hGn hidx₀ hξ₀
    rw [← he₀_eq] at hTP hTs
    obtain ⟨t, htT, hst, hφt⟩ := stem_ext_cmp F_n hs₀_fs hTP hTs
    obtain ⟨hT'_le, hT'_st⟩ := hTs.cone hTP htT hst
    have ht_fs : t ∈ finSeqs ZFSet.omega.{u} := (F_n.mem_poset.mp hTP).1.2.1 htT
    obtain ⟨idx₁, hidx₁, hmidx₁⟩ := (L n).numbering.onto t ht_fs
    have hidx₁_l : idx₁ ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx₁
    obtain ⟨ξ₁, hξ₁, he₁_val⟩ := (L n).tag hGn hidx₁_l (F_n.le_iff.mp hT'_le).1
      (hmidx₁.symm ▸ hT'_st)
    let e₁ := ZFSet.pair idx₁ ξ₁
    have he₁ : e₁ ∈ entries s.middle.carrier true := ZFSet.pair_mem_prod.mpr ⟨hidx₁_l, hξ₁⟩
    have hsub_T : val (normFilter P_n G) (apply (X n) e₁) ⊆
        val (normFilter P_n G) (apply (X n) e₀) := by
      rw [he₁_val]; exact (F_n.le_iff.mp hT'_le).2.2
    obtain ⟨w, hwG, hrow_w⟩ := ((L n).row_truth hGn he₁ he₀).mp hsub_T
    obtain ⟨p_w, hp_wG, hw_eq⟩ := hwG
    obtain ⟨q_r, hq_rG, hq_pw, hq_pr⟩ := hG.directed hp_wG hprG
    obtain ⟨b, hb, v_r, hv_r, rfl⟩ := ZFSet.mem_prod.mp (hG.subset hq_rG)
    have hrow_qr : ZFSet.pair (normElem P_n.one (ZFSet.pair b v_r)) (ZFSet.pair e₁ e₀) ∈
        row s.middle.carrier (normPoset P_n).P (normPoset P_n).le (X n) true := by
      have hnp_q : normElem P_n.one (ZFSet.pair b v_r) ∈ (normPoset P_n).P :=
        mem_normDom.mpr ⟨ZFSet.pair b v_r, hG.subset hq_rG, rfl⟩
      have hnp_w : w ∈ (normPoset P_n).P :=
        mem_normDom.mpr ⟨p_w, hG.subset hp_wG, hw_eq⟩
      refine ((L n).row_iff hnp_q he₁ he₀).mpr fun G₁ hG₁ hq1 ↦ ?_
      have hw1 : w ∈ G₁ := by
        have hle_n : (normPoset P_n).Le (normElem P_n.one (ZFSet.pair b v_r)) w := by
          rw [hw_eq]
          have hpw : p_w = _ := rfl
          have hp_mem : p_w ∈ P_n.P := hG.subset hp_wG
          have hne_w : normElem P_n.one p_w = normElem P_n.one p_w := rfl
          exact (normPoset_le (hG.subset hq_rG) hp_mem).mpr hq_pw
        exact hG₁.upward hq1 hnp_w hle_n
      exact ((L n).row_iff hnp_w he₁ he₀).mp hrow_w G₁ hG₁ hw1
    have hpt := (htest_iff n b hb v_r hv_r e₁ he₁ e₀ he₀).mpr hrow_qr
    have hle1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ
      (fun _ hl ↦ books_eq_lt_fan hres n hl) hb hv_r ha hu₀ he₁ hq_pr (fun _ ↦ hpt)
    have hv1P : ZFSet.pair b (insert (ZFSet.pair δ e₁) v_r) ∈ P'_n.P :=
      ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr
        (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hv_r) he₁)⟩
    have happ_e₁ : apply (insert (ZFSet.pair δ e₁) v_r) δ = e₁ :=
      apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hv1P).2).fn (ZFSet.mem_insert _ _)
    refine ⟨ZFSet.pair b (insert (ZFSet.pair δ e₁) v_r),
      ZFSet.mem_sep.mpr ⟨hv1P, b, insert (ZFSet.pair δ e₁) v_r, rfl,
        mem_dom.mpr ⟨e₁, ZFSet.mem_insert _ _⟩,
        idx₁, hidx₁, ξ₁, hξ₁, happ_e₁, by rwa [hmidx₁]⟩,
      P'_n.le_trans hle1 hle_u₀⟩
  have hD_N : D ∈ gm.middleSubmodel := by
    have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
        ∃ b ∈ heredCardLtIn s.middle.carrier θ,
          ∃ v ∈ heredCardLtIn s.middle.carrier θ,
            ρ 0 = ZFSet.pair b v ∧ ρ 1 ∈ dom v ∧
            ∃ idx ∈ ρ 2, ∃ ξ ∈ ρ 3,
              apply v (ρ 1) = ZFSet.pair idx ξ ∧
              (ρ 5 ⊆ apply (ρ 4) idx ∨
                (¬ ρ 5 ⊆ apply (ρ 4) idx ∧ ¬ apply (ρ 4) idx ⊆ ρ 5))) := by
      have hbody : HThetaFormula s.middle.carrier θ (fun τ ↦
          τ 2 = ZFSet.pair (τ 1) (τ 0) ∧ τ 3 ∈ dom (τ 0) ∧
          ∃ idx ∈ τ 4, ∃ ξ ∈ τ 5,
            apply (τ 0) (τ 3) = ZFSet.pair idx ξ ∧
            (τ 7 ⊆ apply (τ 6) idx ∨
              (¬ τ 7 ⊆ apply (τ 6) idx ∧ ¬ apply (τ 6) idx ⊆ τ 7))) := by
        htheta_auto
      exact (HThetaFormula.ex (HThetaFormula.ex hbody)).of_iff fun ρ _ ↦ by rfl
    have hdef_D : Definable1 s.middle.carrier (fun r' ↦
        ∃ b v, r' = ZFSet.pair b v ∧ δ ∈ dom v ∧
          ∃ idx ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In s.middle.carrier,
            apply v δ = ZFSet.pair idx ξ ∧ φ (apply m idx)) := by
      have _ := omega_mem (M := s.middle.carrier)
      have _ := aleph1In_mem (M := s.middle.carrier)
      have _ := (L n).numbering.mem
      have _ := (S.iters n).mem
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hs₀N)).1
      have hdom_d := def_mem_dom_fan (W := s.middle.carrier) (S.iters n).mem
      have hd : Definable1 s.middle.carrier (fun r' ↦
          ∃ b ∈ s.middle.carrier, ∃ v ∈ s.middle.carrier, r' = ZFSet.pair b v ∧ δ ∈ dom v ∧
            ∃ idx ∈ ZFSet.omega.{u}, ∃ ξ ∈ aleph1In s.middle.carrier,
              apply v δ = ZFSet.pair idx ξ ∧
              (s₀ ⊆ apply m idx ∨ (¬ s₀ ⊆ apply m idx ∧ ¬ apply m idx ⊆ s₀))) := by
        zfdef [hdom_d, def_app, app_mem]
      refine hd.of_iff fun ρ hρ ↦ ?_
      constructor
      · rintro ⟨b, _, v, _, heq, hrest⟩; exact ⟨b, v, heq, hrest⟩
      · rintro ⟨b, v, heq, hrest⟩
        have hpair : ZFSet.pair b v ∈ s.middle.carrier := heq ▸ hρ 0
        have hbM : b ∈ s.middle.carrier := TransitiveModel.trans
          (TransitiveModel.trans hpair (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        have hvM : v ∈ s.middle.carrier := TransitiveModel.trans
          (TransitiveModel.trans hpair (ZFSet.mem_pair.mpr (.inr rfl)))
          (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
        exact ⟨b, hbM, v, hvM, heq, hrest⟩
    exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (hiterP'N n) hfm hdef_D
      [δ, ZFSet.omega.{u}, aleph1In s.middle.carrier, m, s₀]
      (by simp [hδN, hωN, h1N, hmN, hs₀N])
      fun r' hr' ↦ by
        have hH := heredCardLtIn_isTransitive hθM hθReg.1
        have hr'H := hH _ (hEl.1 (hiterP'N n)) hr'
        dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ]
        constructor
        · rintro ⟨b, _, v, _, heq, hδv, hrest⟩; exact ⟨b, v, heq, hδv, hrest⟩
        · rintro ⟨b, v, heq, hδv, hrest⟩
          have hpairH : ZFSet.pair b v ∈ heredCardLtIn s.middle.carrier θ := by
            rw [← heq]; exact hr'H
          have hbH : b ∈ heredCardLtIn s.middle.carrier θ := hH _ (hH _ hpairH
            (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
          have hvH : v ∈ heredCardLtIn s.middle.carrier θ := hH _ (hH _ hpairH
            (ZFSet.mem_pair.mpr (.inr rfl)))
            (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
          exact ⟨b, hbH, v, hvH, heq, hδv, hrest⟩
  obtain ⟨r', hr'G', hr'D⟩ := hG'.meets_dense D hD_N hD_den
  obtain ⟨_, b, v, rfl, hδv, idx, hidx, ξ, hξ, happ, hφa⟩ := ZFSet.mem_sep.mp hr'D
  exact ⟨b, v, hr'G', hδv, idx, hidx, ξ, hξ, happ, hφa⟩

/-! ### 3. Projecting `G_x'` to `G_x` and embedding `G_x' ⊆ coupleFanFilter` -/

set_option linter.longDeclaration false in
/-- Projecting an `N`-generic filter `G_x'` on `(S'.iters n).poset` down to `(S.iters n).poset`
preserves `IsElemGeneric`, `MatchesBase`, and `ExtendsElem`. -/
theorem proj_elem_of_fan {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hiterP'N : ∀ j, (S'.iters j).poset.P ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (_hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {n : ℕ} {x : ZFSet.{u}} {G_x' : Set ZFSet.{u}}
    (hGx' : IsElemGeneric (S'.iters n).poset gm.middleSubmodel G_x')
    (hbase' : MatchesBase S' n gm.middleSubmodel x G_x')
    (hext' : ExtendsElem S' 0 n gm.middleSubmodel G₀' G_x') :
    let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
    let G_x : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' }
    IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x ∧
    MatchesBase S n gm.middleSubmodel x G_x ∧
    ExtendsElem S 0 n gm.middleSubmodel G₀ G_x := by
  intro G₀ G_x
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδN := delta_mem_N' mp
  have h0N := empty_mem_N' mp
  have hsub_P : ∀ {j} {p}, p ∈ (S.iters j).poset.P → p ∈ (S'.iters j).poset.P := fun {j} {p} hp ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).mono
      fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩
  have hle_sub : ∀ {j} {p q}, (S.iters j).poset.Le p q → (S'.iters j).poset.Le p q :=
    fun {j} {p q} hle ↦ by
      obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hle.mem_left
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hle.mem_right
      have hnd : δ ∉ dom v := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hv).bound h)
      have hv' : v ∈ s.base.pool (insert δ δ) :=
        mem_pool.mpr ((mem_pool.mp hv).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
      exact (le_of_not_dom_fan hres ha hu hb hv' hnd hle).2
  have hGx_gen : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_x := by
    refine ⟨fun p hp ↦ ⟨hp.1, (hGx'.subset p hp.2).2⟩,
      ⟨(S.iters n).poset.one_mem_P, hGx'.one_mem⟩,
      fun hp hqP hqN hle ↦ ⟨hqP, hGx'.upward hp.2 (hsub_P hqP) hqN (hle_sub hle)⟩,
      fun hp₁ hp₂ ↦ ?_,
      fun D hDN hDd ↦ ?_⟩
    · obtain ⟨r, hrG', hr1, hr2⟩ := hGx'.directed hp₁.2 hp₂.2
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset r hrG').1
      have hvr := restrict_lt_mem_pool hv (S.iters n).mem
      have hr_resP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hvr⟩
      have ⟨hbN, hvN⟩ := pair_mem_N_coords mp (hGx'.subset _ hrG').2
      have hr_resN : ZFSet.pair b (restrict v δ) ∈ gm.middleSubmodel :=
        elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
          (elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN)
      have hr_resG' : ZFSet.pair b (restrict v δ) ∈ G_x' :=
        hGx'.upward hrG' (hsub_P hr_resP) hr_resN
          (le_res_self_fan' (S := S) (S' := S') (hGx'.subset _ hrG').1)
      have hle_p : ∀ {p}, p ∈ G_x → (S'.iters n).poset.Le (ZFSet.pair b v) p →
          (S.iters n).poset.Le (ZFSet.pair b (restrict v δ)) p := fun {p} hp hle ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp.1
        have h := pair_le_res_fan (S := S) (S' := S') (hres n) hle
        rwa [restrict_self_pool_ff hu] at h
      exact ⟨ZFSet.pair b (restrict v δ), ⟨hr_resP, hr_resG'⟩, hle_p hp₁ hr1, hle_p hp₂ hr2⟩
    · let D' := ZFSet.sep (fun p ↦ ∃ a u, p = ZFSet.pair a u ∧
        ZFSet.pair a (restrict u δ) ∈ D) (S'.iters n).poset.P
      have hD'_N : D' ∈ gm.middleSubmodel := by
        have hres_d := def_restrict_eq_fan (W := s.middle.carrier) (S.iters n).mem
        have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
            ∃ a ∈ heredCardLtIn s.middle.carrier θ,
              ∃ u ∈ heredCardLtIn s.middle.carrier θ,
                ρ 0 = ZFSet.pair a u ∧ ZFSet.pair a (restrict u (ρ 1)) ∈ ρ 2) := by
          have hb : HThetaFormula s.middle.carrier θ (fun τ ↦
              τ 2 = ZFSet.pair (τ 1) (τ 0) ∧ ZFSet.pair (τ 1) (restrict (τ 0) (τ 3)) ∈ τ 4) := by
            htheta_auto
          exact (HThetaFormula.ex (HThetaFormula.ex hb)).of_iff fun ρ _ ↦ by rfl
        have hdef_D' : Definable1 s.middle.carrier (fun p ↦
            ∃ a u, p = ZFSet.pair a u ∧ ZFSet.pair a (restrict u δ) ∈ D) := by
          have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
          have _ := (S.iters n).mem
          have hd : Definable1 s.middle.carrier (fun p ↦
              ∃ a ∈ s.middle.carrier, ∃ u ∈ s.middle.carrier, p = ZFSet.pair a u ∧
                ∃ ur ∈ s.middle.carrier, ur = restrict u δ ∧ ZFSet.pair a ur ∈ D) := by
            zfdef [hres_d]
          exact hd.of_iff fun ρ hρ ↦
            ⟨fun ⟨a, _, u, _, heq, _, _, hre, hD⟩ ↦ ⟨a, u, heq, hre ▸ hD⟩,
             fun ⟨a, u, heq, hD⟩ ↦ by
              have hpr : ZFSet.pair a u ∈ s.middle.carrier := by rw [← heq]; exact hρ 0
              have haM := TransitiveModel.trans (TransitiveModel.trans hpr
                (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
              have huM := TransitiveModel.trans (TransitiveModel.trans hpr
                (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              exact ⟨a, haM, u, huM, heq, _, restrict_mem huM (S.iters n).mem, rfl, hD⟩⟩
        exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl (hiterP'N n) hfm hdef_D'
          [δ, D] (by simp [hδN, hDN]) fun p hp ↦ by
            have hH := heredCardLtIn_isTransitive hθM hθReg.1
            have hpH := hH _ (hEl.1 (hiterP'N n)) hp
            dsimp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
              List.getD_cons_succ]
            constructor
            · rintro ⟨a, _, u, _, heq, hD⟩; exact ⟨a, u, heq, hD⟩
            · rintro ⟨a, u, heq, hD⟩
              have hprH : ZFSet.pair a u ∈ heredCardLtIn s.middle.carrier θ := by
                rw [← heq]; exact hpH
              have haH := hH _ (hH _ hprH (ZFSet.mem_pair.mpr (.inl rfl)))
                (ZFSet.mem_singleton.mpr rfl)
              have huH := hH _ (hH _ hprH (ZFSet.mem_pair.mpr (.inr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
              exact ⟨a, haH, u, huH, heq, hD⟩
      have hD'_den : (S'.iters n).poset.IsDense D' := fun p hp ↦ by
        obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
        have hur := restrict_lt_mem_pool hu (S.iters n).mem
        obtain ⟨q, hqD, hqle⟩ := hDd _ (ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩)
        obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hqle.mem_left
        by_cases hδu : δ ∈ dom u
        · have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
            (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
          have hpt := pairTest_refl_fan L htest_iff hb hv heu
          have hle1 := le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ
            (fun _ hl ↦ books_eq_lt_fan hres n hl) hb hv ha hu heu hqle (fun _ ↦ hpt)
          have hmem1 : ZFSet.pair b (insert (ZFSet.pair δ (apply u δ)) v) ∈
              (S'.iters n).poset.P :=
            ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr
              (PairStageData.valid_insert_entry_pub hδ (mem_pool.mp hv) heu)⟩
          have hres1 : restrict (insert (ZFSet.pair δ (apply u δ)) v) δ = v :=
            restrict_insert_delta_pool hv
          exact ⟨_, ZFSet.mem_sep.mpr ⟨hmem1, b, _, rfl, hres1.symm ▸ hqD⟩, hle1⟩
        · have hle0 : (S.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair a u) := by
            have hur_eq : restrict u δ = u := restrict_self_pool_ff (mem_pool_of_not_dom hu hδu)
            rwa [hur_eq] at hqle
          obtain ⟨hmem1, hle1⟩ := le_of_not_dom_fan hres hb hv ha hu hδu hle0
          exact ⟨_, ZFSet.mem_sep.mpr ⟨hmem1, b, v, rfl,
            (restrict_self_pool_ff hv).symm ▸ hqD⟩, hle1⟩
      obtain ⟨p, hpG', hpD'⟩ := hGx'.meets_dense D' hD'_N hD'_den
      obtain ⟨hpP', a, u, rfl, haD⟩ := ZFSet.mem_sep.mp hpD'
      have ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hpP'
      have hur := restrict_lt_mem_pool hu (S.iters n).mem
      have ⟨haN, huN⟩ := pair_mem_N_coords mp (hGx'.subset _ hpG').2
      have hresP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
      have hresN : ZFSet.pair a (restrict u δ) ∈ gm.middleSubmodel :=
        elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
          (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
      exact ⟨_, ⟨hresP, hGx'.upward hpG' (hsub_P hresP) hresN
        (le_res_self_fan' (S := S) (S' := S') hpP')⟩, haD⟩
  have hGx_base : MatchesBase S n gm.middleSubmodel x G_x := fun a ha haN ↦ by
    have hpP : ZFSet.pair a ∅ ∈ (S.iters n).poset.P :=
      ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩
    constructor
    · intro h; exact (hbase' a ha haN).mp h.2
    · intro h; exact ⟨hpP, (hbase' a ha haN).mpr h⟩
  have hGx_ext : ExtendsElem S 0 n gm.middleSubmodel G₀ G_x := fun p hpP hpN ↦ by
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP
    have hpP' := hsub_P hpP
    have hnd : δ ∉ dom u := fun h ↦ ZFSet.mem_irrefl δ ((mem_pool.mp hu).bound h)
    obtain ⟨a', u', hpe1, hpe2, _⟩ := hemb_fst 0 n a ha u
      (mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)) hpP'
    rw [restrict_self_pool_ff hu] at hpe2
    constructor
    · intro hpG0
      obtain ⟨q, hqG', hqle⟩ := (hext' _ hpP' hpN).mp hpG0.2
      obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset q hqG').1
      have hvr := restrict_lt_mem_pool hv (S.iters n).mem
      have hrP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hvr⟩
      have ⟨hbN, hvN⟩ := pair_mem_N_coords mp (hGx'.subset _ hqG').2
      have hrN : ZFSet.pair b (restrict v δ) ∈ gm.middleSubmodel :=
        elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
          (elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN)
      exact ⟨ZFSet.pair b (restrict v δ),
        ⟨hrP, hGx'.upward hqG' (hsub_P hrP) hrN
          (le_res_self_fan' (S := S) (S' := S') (hGx'.subset _ hqG').1)⟩,
        by
          have h := pair_le_res_fan (S := S) (S' := S') (hres n)
            (show (S'.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair a' u') by
              rw [← hpe1]
              exact (show ∀ {j : ℕ} (_ : j = n) {r q : ZFSet.{u}},
                  (S'.iters j).poset.Le r q → (S'.iters n).poset.Le r q from
                by rintro _ rfl; exact id) (Nat.zero_add n) hqle)
          change (S.iters n).poset.Le (ZFSet.pair b (restrict v δ))
            (ZFSet.pair a' (restrict u' δ)) at h
          rw [hpe2] at h
          exact (show ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂) {r q : ZFSet.{u}},
              (S.iters j₁).poset.Le r q → (S.iters j₂).poset.Le r q from
            by rintro _ _ rfl; exact id) (Nat.zero_add n).symm h⟩
    · rintro ⟨q, hqG, hqle⟩
      have hqle' : (S'.iters n).poset.Le q (apply (S'.emb 0 n).fn (ZFSet.pair a u)) := by
        rw [hpe1]
        obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp hqG.1
        have hnd' : δ ∉ dom u' := by
          obtain ⟨a2, u2, hq1, _, hδ_eq2⟩ := hemb_fst 0 n a ha u
            (mem_pool.mpr ((mem_pool.mp hu).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)) hpP'
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hpe1)
          exact fun h ↦ hnd (hδ_eq2.mp h)
        have hpair_u' : ZFSet.pair a' u' ∈ (S'.iters n).poset.P := by
          have aux : ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂) {r : ZFSet.{u}},
              r ∈ (S'.iters j₁).poset.P → r ∈ (S'.iters j₂).poset.P := by
            rintro _ _ rfl; exact id
          have := aux (Nat.zero_add n) ((S'.emb 0 n).apply_mem_P hpP')
          rwa [hpe1] at this
        obtain ⟨ha', hu'⟩ := ZFSet.pair_mem_prod.mp hpair_u'
        have hru'_eq : restrict u' δ = u' :=
          restrict_self_pool_ff (mem_pool_of_not_dom hu' hnd')
        have hqle_s : (S.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair a' u') := by
          rw [← hru'_eq]
          have hqle_n := (show ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂) {r q : ZFSet.{u}},
              (S.iters j₁).poset.Le r q → (S.iters j₂).poset.Le r q from
            by rintro _ _ rfl; exact id) (Nat.zero_add n) hqle
          rwa [← hpe2] at hqle_n
        exact (le_of_not_dom_fan hres hb hv ha' hu' hnd' hqle_s).2
      exact ⟨hpP, (hext' _ hpP' hpN).mpr ⟨q, hqG.2,
        (show ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂) {r q : ZFSet.{u}},
            (S'.iters j₁).poset.Le r q → (S'.iters j₂).poset.Le r q from
          by rintro _ _ rfl; exact id) (Nat.zero_add n).symm hqle'⟩⟩
  exact ⟨hGx_gen, hGx_base, hGx_ext⟩

/-- Pullback inclusion for `evalLaverNice` across `S.emb n k` whenever `hval_emb` holds. -/
private theorem evalLaverNice_sub_of_extends {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    {m : ZFSet.{u}} {U X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    {n k : ℕ} {e e' : ZFSet.{u}}
    (he : e ∈ entries s.middle.carrier true) (heN : e ∈ gm.middleSubmodel)
    (he' : e' ∈ entries s.middle.carrier true) (_he'N : e' ∈ gm.middleSubmodel)
    (hve : ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
      val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) e') =
      val (normFilter (S.iters n).poset ((S.emb n k).preimage G)) (apply (X n) e))
    {G_n G_nk : Set ZFSet.{u}}
    (hGn : IsElemGeneric (S.iters n).poset gm.middleSubmodel G_n)
    (hGnk : IsElemGeneric (S.iters (n + k)).poset gm.middleSubmodel G_nk)
    (hExt : ExtendsElem S n k gm.middleSubmodel G_n G_nk) :
    evalLaverNice (S.iters (n + k)).poset G_nk (apply (X (n + k)) e') ⊆
    evalLaverNice (S.iters n).poset G_n (apply (X n) e) := by
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have hEl := mp.elem.2.2
  have hτN := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN n) heN
  have hτ'B := apply_mem_codomain (L (n + k)).indexes.1 he'
  have hτB := apply_mem_codomain (L n).indexes.1 he
  intro t ht
  obtain ⟨htf, r', hr'G, hpr⟩ := mem_evalLaverNice.mp ht
  have hωθ := omega_mem_of_aleph1_mem hθReg mp.aleph1_lt_theta
  let P := (S.iters n).poset
  have hPN := mp.iterP_mem n
  have hLN := mp.iterLe_mem n
  have h1N := iter_one_mem_elem mp n
  have hcktN := check_mem_N' mp htf
  have hE_den : P.IsDense (ZFSet.sep (fun w ↦
      (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e) ∨
      ∀ w₀ ∈ P.P, P.Compat w w₀ →
        ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ apply (X n) e) P.P) := fun w hw ↦ by
    by_cases hc : ∃ w₀ ∈ P.P, P.Compat w w₀ ∧
        ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e
    · obtain ⟨w₀, hw₀, ⟨z, hz, hzw, hzw₀⟩, hm⟩ := hc
      exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl ⟨w₀, hw₀, hzw₀, hm⟩⟩, hzw⟩
    · push Not at hc
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc⟩, P.le_refl w hw⟩
  have hE_N : ZFSet.sep (fun w ↦
      (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e) ∨
      ∀ w₀ ∈ P.P, P.Compat w w₀ →
        ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ apply (X n) e) P.P ∈ gm.middleSubmodel := by
    have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
        (∃ w₀ ∈ ρ 1, ZFSet.pair (ρ 0) w₀ ∈ ρ 2 ∧
          ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∈ ρ 3) ∨
        (∀ w₀ ∈ ρ 1, (∃ z ∈ ρ 1, ZFSet.pair z (ρ 0) ∈ ρ 2 ∧ ZFSet.pair z w₀ ∈ ρ 2) →
          ZFSet.pair (ρ 4) (normElemFn (ρ 5) w₀) ∉ ρ 3)) := by htheta_auto
    have h1m : P.one ∈ s.middle.carrier := TransitiveModel.trans P.P_mem P.one_mem_P
    have hdef_ne := def_normElem_eq' (W := s.middle.carrier) h1m
    have hdef_E : Definable1 s.middle.carrier (fun w ↦
        (∃ w₀ ∈ P.P, P.Le w w₀ ∧ ZFSet.pair (check ∅ t) (normElem P.one w₀) ∈ apply (X n) e) ∨
        ∀ w₀ ∈ P.P, P.Compat w w₀ →
          ZFSet.pair (check ∅ t) (normElem P.one w₀) ∉ apply (X n) e) := by
      have _ := P.P_mem; have _ := P.le_mem
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hcktN)).1
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hτN)).1
      have hd : Definable1 s.middle.carrier (fun w ↦
          (∃ w₀ ∈ P.P, ZFSet.pair w w₀ ∈ P.le ∧
            ∃ ne ∈ s.middle.carrier, ne = normElem P.one w₀ ∧
              ZFSet.pair (check ∅ t) ne ∈ apply (X n) e) ∨
          ∀ w₀ ∈ P.P, (∃ z ∈ P.P, ZFSet.pair z w ∈ P.le ∧ ZFSet.pair z w₀ ∈ P.le) →
            ∀ ne ∈ s.middle.carrier, ne = normElem P.one w₀ →
              ZFSet.pair (check ∅ t) ne ∉ apply (X n) e) := by zfdef [hdef_ne]
      exact hd.of_iff fun _ _ ↦ or_congr
        (exists_congr fun w₀ ↦ and_congr_right fun hw₀ ↦ and_congr_right fun _ ↦
          ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
           fun hm ↦ ⟨_, normElem_mem' (TransitiveModel.trans P.P_mem hw₀), rfl, hm⟩⟩)
        (forall_congr' fun w₀ ↦ imp_congr_right fun hw₀ ↦ imp_congr_right fun _ ↦
          ⟨fun hall hm ↦ hall _ (normElem_mem' (TransitiveModel.trans P.P_mem hw₀)) rfl hm,
           fun hno _ _ he ↦ he ▸ hno⟩)
    exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPN hfm hdef_E
      [P.P, P.le, apply (X n) e, check ∅ t, P.one] (by simp [P, hPN, hLN, hτN, hcktN, h1N])
      fun _ _ ↦ by dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
  obtain ⟨w, hwG, hwE⟩ := hGn.meets_dense _ hE_N hE_den
  rcases (ZFSet.mem_sep.mp hwE).2 with ⟨w₀, hw₀P, hww₀, hm⟩ | hno
  · have hw₀H := heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hPN) hw₀P
    have hwN := (hGn.subset w hwG).2
    have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
        ρ 0 ∈ ρ 2 ∧ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 ∧
          ZFSet.pair (ρ 5) (normElemFn (ρ 6) (ρ 0)) ∈ ρ 4) := by htheta_auto
    obtain ⟨w₀', hw₀'N, hw₀'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
      (l := [w, P.P, P.le, apply (X n) e, check ∅ t, P.one])
      (by simp [P, hwN, hPN, hLN, hτN, hcktN, h1N]) ⟨w, hwN⟩ ⟨w₀, hw₀H, hw₀P, hww₀, hm⟩
    exact mem_evalLaverNice.mpr ⟨htf, w₀', hGn.upward hwG hw₀'R.1 hw₀'N hw₀'R.2.1, hw₀'R.2.2⟩
  · exfalso
    obtain ⟨w', hw'G, hw'le⟩ := (hExt w (hGn.subset w hwG).1 (hGn.subset w hwG).2).mp hwG
    obtain ⟨z, hzG, hzw', hzr'⟩ := hGnk.directed hw'G hr'G
    obtain ⟨G₁, hG₁, hz1⟩ := exists_generic s.middle (S.iters (n + k)).poset (hGnk.subset z hzG).1
    have ht1 : t ∈ val (normFilter (S.iters (n + k)).poset G₁) (apply (X (n + k)) e') := by
      rw [← evalLaverNice_eq_val hG₁ hτ'B]
      exact mem_evalLaverNice.mpr ⟨htf, r', hG₁.upward hz1 (hGnk.subset r' hr'G).1 hzr', hpr⟩
    rw [hve G₁ hG₁, ← evalLaverNice_eq_val ((S.emb n k).preimage_isGeneric hG₁) hτB] at ht1
    obtain ⟨_, w₀, hw₀G1, hm⟩ := mem_evalLaverNice.mp ht1
    have hG₀ := (S.emb n k).preimage_isGeneric hG₁
    have hwG0 : w ∈ (S.emb n k).preimage G₁ :=
      ⟨(hGn.subset w hwG).1, hG₁.upward hz1 hw'le.mem_right (hzw'.trans hw'le)⟩
    obtain ⟨z', hz', hz'w, hz'w₀⟩ := hG₀.directed hwG0 hw₀G1
    exact hno w₀ (hG₀.subset hw₀G1) ⟨z', hG₀.subset hz', hz'w, hz'w₀⟩ hm

set_option maxHeartbeats 800000 in
-- Elaborating `PairTest`/`evalLaverNice` projections across `S'` and `S` exceeds default
-- heartbeats.
set_option linter.longDeclaration false in
/-- Every condition `(a, u) ∈ G_x'` has its `evalLaverNice` tree in `K` (hence
`G_x' ⊆ coupleFanFilter S S' X n N G_x K`). -/
theorem fan_filter_sub_couple {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (hUn : ∀ j, Name (roPoset (S.iters j).poset) (U_ro j))
    (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters j).poset) hG).carrier (val G (U_ro j)))
    (hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (S.iters j).poset G,
      val (normFilter (S.iters j).poset G) (U j) =
        val (roFilter (S.iters j).poset G) (U_ro j))
    (hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k))
    (hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters j).poset G₁,
      let G₀ := (S.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
          (val (roFilter (S.iters j).poset G₁) (iterZName S j))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) j) j)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (X n) (apply u δ)))
    (hccc' : ∀ j, HasCCC s.middle.carrier (S'.iters j).poset)
    (hmN : m ∈ gm.middleSubmodel) (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    (hiterP'N : ∀ j, (S'.iters j).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ j, (S'.iters j).poset.le ∈ gm.middleSubmodel)
    (h1P'N : ∀ j, (S'.iters j).poset.one ∈ gm.middleSubmodel)
    (hEmb0N : ∀ j, (S.emb 0 j).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ j, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 j).fn p ∈ gm.middleSubmodel)
    (hpair_emb_N : ∀ j, ∀ p ∈ (S'.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb 0 j).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {n : ℕ} {x : ZFSet.{u}} (hx : x ∈ tuples s.middle.carrier c.X (zfNat n))
    (hxd : Distinct (zfNat n) x) (hxN : CaptureVertices.Avoids (zfNat n) x gm.middleSubmodel)
    {G_x' : Set ZFSet.{u}}
    (hGx' : IsElemGeneric (S'.iters n).poset gm.middleSubmodel G_x')
    (hext' : ExtendsElem S' 0 n gm.middleSubmodel G₀' G_x')
    (hGx : IsElemGeneric (S.iters n).poset gm.middleSubmodel
      { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' })
    (hbase : MatchesBase S n gm.middleSubmodel x { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' })
    (hext : ExtendsElem S 0 n gm.middleSubmodel
      { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' } { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' })
    (hGx_m : ∃ g ∈ (s.middle.extend (S.iters 0).poset
        (pair_succ_proj_generic (S.iters 0) (S'.iters 0) (hres 0) hG₀').1).carrier,
      ∀ p, p ∈ { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' } ↔ p ∈ g) :
    let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
    let hG₀ : IsGeneric (S.iters 0).poset G₀ :=
      (pair_succ_proj_generic (S.iters 0) (S'.iters 0) (hres 0) hG₀').1
    let hGn := normFilter_generic hG₀
    let K : Set ZFSet.{u} :=
      { T | T ∈ ((L 0).fan.system hGn).poset.P ∧
        ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
          val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ T }
    let G_x : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' }
    ∀ p ∈ G_x', p ∈ coupleFanFilter S S' X n gm.middleSubmodel G_x K := by
  intro G₀ hG₀ hGn K G_x p hpG'
  let F₀ := (L 0).fan.system hGn
  let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδN := delta_mem_N' mp
  have h0N := empty_mem_N' mp
  obtain ⟨_, hK, _⟩ := pair_fan_extension hδ hres L htest_iff 0 hG₀'
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
  have hG₀'N := elem_generic_inter hθM hθReg h1θ hEl (hccc' 0)
    (hiterP'N 0) (hiterLe'N 0) (h1P'N 0) hG₀'
  obtain ⟨hpP', hpN⟩ := hGx'.subset p hpG'
  obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hpP'
  have ⟨haN, huN⟩ := pair_mem_N_coords mp hpN
  have hur := restrict_lt_mem_pool hu (S.iters n).mem
  have hprP : ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P :=
    ZFSet.pair_mem_prod.mpr ⟨ha, hur⟩
  have hprN : ZFSet.pair a (restrict u δ) ∈ gm.middleSubmodel :=
    elemSubmodel_pair_mem hθM hθReg hωθ hEl haN
      (elemSubmodel_restrict_mem_h hθM hθReg hEl huN hδN)
  have hsub_P : ∀ {j} {q}, q ∈ (S.iters j).poset.P → q ∈ (S'.iters j).poset.P :=
    fun {j} {q} hq ↦ by
      obtain ⟨c', hc', w, hw, rfl⟩ := ZFSet.mem_prod.mp hq
      exact ZFSet.pair_mem_prod.mpr ⟨hc', mem_pool.mpr ((mem_pool.mp hw).mono
        fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩
  have hprGx : ZFSet.pair a (restrict u δ) ∈ G_x :=
    ⟨hprP, hGx'.upward hpG' (hsub_P hprP) hprN (le_res_self_fan' (S := S) (S' := S') hpP')⟩
  refine ⟨hpP', hpN, a, u, rfl, hprGx, fun hδu ↦ ?_⟩
  have heu := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub
    (pair_apply_mem (mem_pool.mp hu).fn hδu))).2
  have heuN := elemSubmodel_apply_mem_h hθM hθReg hEl huN hδN
  let T_u := evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u δ))
  obtain ⟨hTuP, hTuS⟩ := evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
    hU0N hXN hEmb0N hemb_appN h0N hG₀ heu heuN hx hxd hxN hGx hbase hext hGx_m
  have hEqW : (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier = W₀ :=
    genericExtension_normFilter_eq hG₀
  have hTuW : T_u ∈ (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier :=
    TransitiveModel.trans F₀.poset.P_mem hTuP
  let D_Tu := ZFSet.sep (fun T ↦ T ⊆ T_u ∨ ∃ s₀ ∈ T, F₀.Stem T s₀ ∧ s₀ ∉ T_u) F₀.poset.P
  have hD_Tu_m : D_Tu ∈ (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier :=
    sep_mem_of_definable (by zfdef [F₀.definable_stem]) F₀.poset.P_mem
  have hD_Tu_den : F₀.poset.IsDense D_Tu := fun T hTP ↦ by
    obtain ⟨s₀, hs₀⟩ := (F₀.mem_poset.mp hTP).2
    let s_u := apply m (Capture.Trace.unpack (apply u δ)).1
    have hTu_seq := (F₀.mem_poset.mp hTuP).1.2.1
    have hT_seq := (F₀.mem_poset.mp hTP).1.2.1
    by_cases h1 : s_u ⊆ s₀
    · by_cases hmem : s₀ ∈ T_u
      · obtain ⟨hle_u, hst_u⟩ := hTuS.cone hTuP hmem h1
        obtain ⟨hIP, _⟩ := hs₀.inter hTP hst_u (F₀.le_iff.mp hle_u).1
        refine ⟨T ∩ laverSubtree T_u s₀, ZFSet.mem_sep.mpr ⟨hIP, Or.inl fun _ hz ↦
          laverSubtree_subset _ _ (ZFSet.mem_inter.mp hz).2⟩,
          F₀.le_iff.mpr ⟨hIP, hTP, fun _ hz ↦ (ZFSet.mem_inter.mp hz).1⟩⟩
      · exact ⟨T, ZFSet.mem_sep.mpr ⟨hTP, Or.inr ⟨s₀, hs₀.1, hs₀, hmem⟩⟩, F₀.poset.le_refl T hTP⟩
    · by_cases h2 : s₀ ⊆ s_u
      · by_cases hmem : s_u ∈ T
        · obtain ⟨hle_t, hst_t⟩ := hs₀.cone hTP hmem h2
          obtain ⟨hIP, _⟩ := hst_t.inter (F₀.le_iff.mp hle_t).1 hTuS hTuP
          refine ⟨laverSubtree T s_u ∩ T_u, ZFSet.mem_sep.mpr ⟨hIP, Or.inl fun _ hz ↦
            (ZFSet.mem_inter.mp hz).2⟩,
            F₀.le_iff.mpr ⟨hIP, hTP, fun _ hz ↦
              laverSubtree_subset _ _ (ZFSet.mem_inter.mp hz).1⟩⟩
        · obtain ⟨w', hw'T, hsw', hcmp⟩ := stem_ext_cmp F₀ (hTu_seq hTuS.1) hTP hs₀
          have hw'_not_Tu : w' ∉ T_u := fun hmem_w ↦ by
            have hcmp' := (hTuS.laver hTu_seq).2.1 w' hmem_w
            rcases hcmp with hs_w | ⟨hn1, hn2⟩
            · exact hmem ((F₀.mem_poset.mp hTP).1.prefix_mem hw'T (hTu_seq hTuS.1) hs_w)
            · exact hcmp'.elim hn2 hn1
          obtain ⟨hle_c, hst_c⟩ := hs₀.cone hTP hw'T hsw'
          exact ⟨laverSubtree T w',
            ZFSet.mem_sep.mpr ⟨(F₀.le_iff.mp hle_c).1, Or.inr ⟨w', hst_c.1, hst_c, hw'_not_Tu⟩⟩,
            hle_c⟩
      · have hs0_not : s₀ ∉ T_u := fun hm ↦
          ((hTuS.laver hTu_seq).2.1 s₀ hm).elim h2 h1
        exact ⟨T, ZFSet.mem_sep.mpr ⟨hTP, Or.inr ⟨s₀, hs₀.1, hs₀, hs0_not⟩⟩, F₀.poset.le_refl T hTP⟩
  obtain ⟨T_s, hTsK, hTsD⟩ := hK.meets_dense D_Tu hD_Tu_m hD_Tu_den
  rcases (ZFSet.mem_sep.mp hTsD).2 with hsub_Tu | ⟨s_s, _, hst_s, hnot_Tu⟩
  · exact hK.upward hTsK hTuP (F₀.le_iff.mpr ⟨hK.subset hTsK, hTuP, hsub_Tu⟩)
  · exfalso
    have hs_s_fs : s_s ∈ finSeqs ZFSet.omega.{u} :=
      (F₀.mem_poset.mp (hK.subset hTsK)).1.2.1 hst_s.1
    have hs_s_N : s_s ∈ gm.middleSubmodel := finSeqs_omega_sub_N' mp hs_s_fs
    obtain ⟨a_s, u_s, hpsG0N, hδus, idx_s, hidx_s, ξ_s, hξ_s, happs, hφs⟩ :=
      elem_hit_stem_prop mp hδ hres L htest_iff hmN hiterP'N hG₀'N hs_s_fs hs_s_N
    have hidx_s_l : idx_s ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx_s
    obtain ⟨hTpsP, hTpsS⟩ := (L 0).tree hGn hidx_s_l hξ_s
    have hTpsK : val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u_s δ)) ∈ K := by
      rw [happs]; exact ⟨hTpsP, a_s, u_s, hpsG0N.1, hδus, fun _ h ↦ by rwa [happs] at h⟩
    have hs_s_sub_t : s_s ⊆ apply m idx_s := by
      rcases hφs with h | ⟨hn1, hn2⟩
      · exact h
      · obtain ⟨T_c, hTcK, hle1, hle2⟩ := hK.directed hTsK hTpsK
        obtain ⟨s_c, hs_c⟩ := (F₀.mem_poset.mp (hK.subset hTcK)).2
        have h1 := hs_c.mono hle1 hst_s
        have h2 := hs_c.mono hle2 (by rwa [← happs] at hTpsS)
        have hc_seq := (F₀.mem_poset.mp (hK.subset hTcK)).1.2.1 hs_c.1
        have hts_fs := (L 0).numbering.stem_at idx_s
        have hs_s_dom : ∀ i ∈ dom s_s, i ∈ dom (apply m idx_s) →
            apply s_s i = apply (apply m idx_s) i := fun i h1d h2d ↦
          (apply_eq_of_mem (finSeqs_isFunction hc_seq)
            (h1 (pair_apply_mem (finSeqs_isFunction hs_s_fs) h1d))).symm.trans
            (apply_eq_of_mem (finSeqs_isFunction hc_seq)
              (h2 (pair_apply_mem (finSeqs_isFunction hts_fs) h2d)))
        obtain ⟨d₁, hd₁⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs_s_fs)
        obtain ⟨d₂, hd₂⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hts_fs)
        rcases le_total d₁ d₂ with hle | hge
        · exact (hn1 (fun z hz ↦ by
            obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs_s_fs).1 hz)
            have hi2 : i ∈ dom (apply m idx_s) := by
              rw [hd₂]; rw [hd₁] at hi; exact zfNat_subset_iff.mpr hle hi
            have hy := (apply_eq_of_mem (finSeqs_isFunction hs_s_fs) hz).symm.trans
              (hs_s_dom i (mem_dom.mpr ⟨y, hz⟩) hi2)
            rw [hy]; exact pair_apply_mem (finSeqs_isFunction hts_fs) hi2)).elim
        · exact (hn2 (fun z hz ↦ by
            obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hts_fs).1 hz)
            have hi1 : i ∈ dom s_s := by
              rw [hd₁]; rw [hd₂] at hi; exact zfNat_subset_iff.mpr hge hi
            have hy := (apply_eq_of_mem (finSeqs_isFunction hts_fs) hz).symm.trans
              (hs_s_dom i hi1 (mem_dom.mpr ⟨y, hz⟩)).symm
            rw [hy]; exact pair_apply_mem (finSeqs_isFunction hs_s_fs) hi1)).elim
    -- Lift `p_s ∈ G₀' ∩ N` into `G_x'` via `hext'`, intersect with `(a, u)` in `G_x'`.
    have hpsP' := (hG₀'N.subset _ hpsG0N).1
    obtain ⟨q', hq'G', hq'le⟩ := (hext' _ hpsP' hpsG0N.2).mp hpsG0N.1
    obtain ⟨r, hrG', hrq', hrp⟩ := hGx'.directed hq'G' hpG'
    obtain ⟨b, hb, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hGx'.subset r hrG').1
    have hvr := restrict_lt_mem_pool hv (S.iters n).mem
    have hr_le_emb : (S'.iters n).poset.Le (ZFSet.pair b v)
        (apply (S'.emb 0 n).fn (ZFSet.pair a_s u_s)) := by
      have aux : ∀ {j : ℕ} (hj : j = n) {r q : ZFSet.{u}},
          (S'.iters j).poset.Le r q → (S'.iters n).poset.Le r q := by
        rintro _ rfl; exact id
      exact (S'.iters n).poset.le_trans hrq' (aux (Nat.zero_add n) hq'le)
    obtain ⟨ha_s', hu_s'⟩ := ZFSet.pair_mem_prod.mp hpsP'
    obtain ⟨a'', u'', hpe1, hpe2, hδ_eq⟩ := hemb_fst 0 n a_s ha_s' u_s hu_s' hpsP'
    have hδu'' : δ ∈ dom u'' := hδ_eq.mpr hδus
    have hδv : δ ∈ dom v := ((S'.iters n).le_iff.mp hrp).2.2.2.2.2.1 hδu
    have hev := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv).sub
      (pair_apply_mem (mem_pool.mp hv).fn hδv))).2
    have hpair_u'' : ZFSet.pair a'' u'' ∈ (S'.iters n).poset.P := by
      have aux : ∀ {j : ℕ} (_ : j = n) {r : ZFSet.{u}},
          r ∈ (S'.iters j).poset.P → r ∈ (S'.iters n).poset.P := by rintro _ rfl; exact id
      have := aux (Nat.zero_add n) ((S'.emb 0 n).apply_mem_P hpsP')
      rwa [hpe1] at this
    have hu''p := (ZFSet.pair_mem_prod.mp hpair_u'').2
    have heu'' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu''p).sub
      (pair_apply_mem (mem_pool.mp hu''p).fn hδu''))).2
    have hres_psN := hpair_emb_N n _ hpsP' hpsG0N.2
    have ⟨_, hu''N⟩ := pair_mem_N_coords mp (hpe1 ▸ hres_psN)
    have heu''N := elemSubmodel_apply_mem_h hθM hθReg hEl hu''N hδN
    have hbrGx : ZFSet.pair b (restrict v δ) ∈ G_x := by
      have hbrP : ZFSet.pair b (restrict v δ) ∈ (S.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨hb, hvr⟩
      have ⟨hbN, hvN⟩ := pair_mem_N_coords mp (hGx'.subset _ hrG').2
      have hbrN := elemSubmodel_pair_mem hθM hθReg hωθ hEl hbN
        (elemSubmodel_restrict_mem_h hθM hθReg hEl hvN hδN)
      exact ⟨hbrP, hGx'.upward hrG' (hsub_P hbrP) hbrN
        (le_res_self_fan' (S := S) (S' := S') (hGx'.subset _ hrG').1)⟩
    have hTv_sub_Tu := evalLaverNice_sub_of_pairTest mp L htest_iff hXN hGx hb hvr
      hev heu heuN hbrGx (((S'.iters n).le_iff.mp hrp).2.2.2.2.2.2 δ hδu)
    have hr_le_a'' : (S'.iters n).poset.Le (ZFSet.pair b v) (ZFSet.pair a'' u'') := by
      rwa [hpe1] at hr_le_emb
    have hTv_sub_u'' := evalLaverNice_sub_of_pairTest mp L htest_iff hXN hGx hb hvr
      hev heu'' heu''N hbrGx (((S'.iters n).le_iff.mp hr_le_a'').2.2.2.2.2.2 δ hδu'')
    have hsub_u'' : evalLaverNice (S.iters n).poset G_x (apply (X n) (apply u'' δ)) ⊆
        evalLaverNice (S.iters 0).poset { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel }
          (apply (X 0) (apply u_s δ)) := by
      have aux_le : ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂) {G₁ : Set ZFSet.{u}},
          IsElemGeneric (S.iters j₁).poset gm.middleSubmodel G₁ →
          IsElemGeneric (S.iters j₂).poset gm.middleSubmodel G₁ := by
        rintro _ _ rfl; exact id
      have aux_ev : ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂) {G₁ : Set ZFSet.{u}} {τ : ZFSet.{u}},
          evalLaverNice (S.iters j₁).poset G₁ (apply (X j₁) τ) =
          evalLaverNice (S.iters j₂).poset G₁ (apply (X j₂) τ) := by
        rintro _ _ rfl _ _; rfl
      have h := evalLaverNice_sub_of_extends (n := 0) (k := n) mp L hXN
        (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_s').sub
          (pair_apply_mem (mem_pool.mp hu_s').fn hδus))).2
        (elemSubmodel_apply_mem_h hθM hθReg hEl (pair_mem_N_coords mp hpsG0N.2).2 hδN)
        heu'' heu''N
        (hval_emb 0 n a_s ha_s' u_s hu_s' hpsP' hδus a'' u'' hpe1)
        hG₀N (aux_le (Nat.zero_add n).symm hGx)
        (fun p hp hpN ↦ ⟨fun h ↦ (hext p hp hpN).mp h.1, fun h ↦ ⟨(hext p hp hpN).mpr h, hpN⟩⟩)
      rwa [aux_ev (Nat.zero_add n)] at h
    have hTv_mem := evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
      hU0N hXN hEmb0N hemb_appN h0N hG₀ hev
      (elemSubmodel_apply_mem_h hθM hθReg hEl (pair_mem_N_coords mp (hGx'.subset _ hrG').2).2 hδN)
      hx hxd hxN hGx hbase hext hGx_m
    have htv_mem : apply m (Capture.Trace.unpack (apply v δ)).1 ∈
        evalLaverNice (S.iters n).poset G_x (apply (X n) (apply v δ)) := hTv_mem.2.1
    have htv_in_Tps : apply m (Capture.Trace.unpack (apply v δ)).1 ∈
        val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u_s δ)) :=
      evalLaverNice_sub_val (G_x := { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel }) (fun _ h ↦ h.1) hG₀
        (apply_mem_codomain (L 0).indexes.1 (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_s').sub
          (pair_apply_mem (mem_pool.mp hu_s').fn hδus))).2)
        (hsub_u'' (hTv_sub_u'' htv_mem))
    have hst_sub_tv : apply m idx_s ⊆ apply m (Capture.Trace.unpack (apply v δ)).1 := by
      have hTpsS' : F₀.Stem (val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u_s δ)))
          (apply m idx_s) := by rwa [happs]
      have hcmp := (hTpsS'.laver ((F₀.mem_poset.mp (by rwa [happs])).1.2.1)).2.1 _ htv_in_Tps
      rcases hcmp with h | h
      · have hTv_sub_Tps : evalLaverNice (S.iters n).poset G_x (apply (X n) (apply v δ)) ⊆
            val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u_s δ)) := fun t ht ↦
          evalLaverNice_sub_val (G_x := { p | p ∈ G₀ ∧ p ∈ gm.middleSubmodel })
            (fun _ h' ↦ h'.1) hG₀
            (apply_mem_codomain (L 0).indexes.1 (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_s').sub
              (pair_apply_mem (mem_pool.mp hu_s').fn hδus))).2)
            (hsub_u'' (hTv_sub_u'' ht))
        exact hTv_mem.2.mono (F₀.le_iff.mpr ⟨hTv_mem.1, by rwa [happs], hTv_sub_Tps⟩) hTpsS'
      · exact h
    exact hnot_Tu (((F₀.mem_poset.mp hTuP).1).prefix_mem (hTv_sub_Tu htv_mem) hs_s_fs
      (hs_s_sub_t.trans hst_sub_tv))

/-! ### 4. `elemExtAt_fan_step`, `hasIndExt_fan_step`, and `IndExtState.step_fan` -/

set_option maxHeartbeats 800000 in
-- Full elementary-extension proof combines `D_q`, `B_s`, `D_find`, and `zfdef` in one context.
set_option linter.longDeclaration false in
/-- Case 1 Laver-fan (`L`) step preserves `ElemExtAt` with `V₀' = V₀`, using
`elemUnique_of_towerRO` (no `huniq` hypothesis, no `hTrace` hypothesis). -/
theorem elemExtAt_fan_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (hUn : ∀ j, Name (roPoset (S.iters j).poset) (U_ro j))
    (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters j).poset) hG).carrier (val G (U_ro j)))
    (hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (S.iters j).poset G,
      val (normFilter (S.iters j).poset G) (U j) =
        val (roFilter (S.iters j).poset G) (U_ro j))
    (hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k))
    (hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters j).poset G₁,
      let G₀ := (S.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
          (val (roFilter (S.iters j).poset G₁) (iterZName S j))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) j) j)
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        LargeTransfer (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      TraceCCC (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (X n) (apply u δ)))
    (hccc' : ∀ j, HasCCC s.middle.carrier (S'.iters j).poset)
    (hmN : m ∈ gm.middleSubmodel) (hU0N : U_ro 0 ∈ gm.middleSubmodel)
    (hUN0 : U 0 ∈ gm.middleSubmodel) (hXN : ∀ j, X j ∈ gm.middleSubmodel)
    (hiterP'N : ∀ j, (S'.iters j).poset.P ∈ gm.middleSubmodel)
    (hiterLe'N : ∀ j, (S'.iters j).poset.le ∈ gm.middleSubmodel)
    (h1P'N : ∀ j, (S'.iters j).poset.one ∈ gm.middleSubmodel)
    (hEmbN : ∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ j, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb 0 j).fn p ∈ gm.middleSubmodel)
    (hpair_emb_N : ∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
      apply (S'.emb n k).fn p ∈ gm.middleSubmodel)
    {G₀' : Set ZFSet.{u}} (hG₀' : IsGeneric (S'.iters 0).poset G₀')
    {V₀ : ZFSet.{u}} (hV₀M : V₀ ∈ s.middle.carrier)
    (hIG : ∀ hG₀ : IsGeneric (S.iters 0).poset { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' },
      IndGenAt S gm { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' } hG₀ V₀)
    (hEE : ∀ hG₀ : IsGeneric (S.iters 0).poset { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' },
      ElemExtAt S gm { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' } hG₀ V₀) :
    ElemExtAt S' gm G₀' hG₀' V₀ := by
  let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
  obtain ⟨hG₀, hK, hExt_W⟩ := pair_fan_extension hδ hres L htest_iff 0 hG₀'
  let hGn := normFilter_generic hG₀
  let F₀ := (L 0).fan.system hGn
  let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
  let W₀' := (s.middle.extend (S'.iters 0).poset hG₀').carrier
  let N := gm.middleSubmodel
  let K : Set ZFSet.{u} :=
    { T | T ∈ F₀.poset.P ∧
      ∃ a u, ZFSet.pair a u ∈ G₀' ∧ δ ∈ dom u ∧
        val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u δ)) ⊆ T }
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hδN := delta_mem_N' mp
  have h0N := empty_mem_N' mp
  have hsub_W0 : W₀ ⊆ W₀' := fun z hz ↦ by
    have h1 : W₀' = ((s.middle.extend (normPoset (S.iters 0).poset) hGn).extend
        ((L 0).fan.system hGn).poset hK).carrier := hExt_W
    rw [h1]
    exact subset_genericExtension _ hK.one_mem (by
      rw [genericExtension_normFilter_eq hG₀]; exact hz)
  have hsub_M : s.middle.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hG₀N := elem_generic_inter hθM hθReg h1θ hEl (S.cccs 0)
    (mp.iterP_mem 0) (mp.iterLe_mem 0) (iter_one_mem_elem mp 0) hG₀
  have hG₀_eq := G₀'_elem_eq_couple_fan mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift
    htest_iff hccc' hU0N hXN hiterP'N hiterLe'N h1P'N (fun j ↦ hEmbN 0 j) hemb_appN hG₀'
  have hK_m : ∃ k ∈ W₀', ∀ T, T ∈ K ↔ T ∈ k := by
    have h1 : W₀' = ((s.middle.extend (normPoset (S.iters 0).poset) hGn).extend
        F₀.poset hK).carrier := hExt_W
    rw [h1]
    exact ⟨genericSet F₀.poset K, genericSet_mem_genericExtension F₀.poset hK.toIsFilter,
      fun T ↦ (mem_genericSet hK.subset).symm⟩
  have hK_up : ∀ {T₁ T₂}, T₁ ∈ K → T₁ ⊆ T₂ → T₂ ∈ F₀.poset.P → T₂ ∈ K :=
    fun hT₁ hsub hT₂ ↦ hK.upward hT₁ hT₂ (F₀.le_iff.mpr ⟨hK.subset hT₁, hT₂, hsub⟩)
  intro n k q hqP' hqN x hx hxd hxN hxV G_x' _ hGx' hbase' hext' hcomp_q E₀ hE₀ hE₀sub hE₀cnt
  obtain ⟨hGx_gen, hGx_base, hGx_ext⟩ := proj_elem_of_fan mp hδ hres L htest_iff hemb_fst
    hiterP'N hG₀' hGx' hbase' hext'
  let G_x : Set ZFSet.{u} := { p | p ∈ (S.iters n).poset.P ∧ p ∈ G_x' }
  -- Recover `G_x ∈ W₀` unconditionally via `hIG` + `elemUnique_of_towerRO`!
  obtain ⟨G_x_star, hGx_s_m, hGx_s_gen, hGx_s_base, hGx_s_ext⟩ :=
    hIG hG₀ n x hx hxd hxN hxV
  have hGx_eq_s : G_x = G_x_star := elemUnique_of_towerRO mp R hpow_P0
    (fun j ↦ hEmbN 0 j) hemb_appN hG₀ hx hxd hxN hGx_gen hGx_s_gen hGx_base hGx_s_base
    hGx_ext (fun p hpP hpN ↦ by simpa only [Nat.zero_add] using hGx_s_ext p hpP hpN)
  have hGx_m : ∃ g ∈ W₀, ∀ p, p ∈ G_x ↔ p ∈ g := by rw [hGx_eq_s]; exact hGx_s_m
  -- Identify `G_x' = coupleFanFilter S S' X n N G_x K`.
  have hGx'_sub := fan_filter_sub_couple mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift
    htest_iff hemb_fst hval_emb hccc' hmN hU0N hXN hiterP'N hiterLe'N h1P'N (fun j ↦ hEmbN 0 j)
    hemb_appN (hpair_emb_N 0) hG₀' hx hxd hxN hGx' hext' hGx_gen hGx_base hGx_ext hGx_m
  have hcouple_x := coupleFanFilter_isElemGeneric mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim
    hLift htest_iff hccc' hU0N hXN hiterP'N hiterLe'N h1P'N (fun j ↦ hEmbN 0 j) hemb_appN
    hG₀ hK hx hxd hxN hGx_gen hGx_base hGx_ext hGx_m
    fun 𝒜 h𝒜N h𝒜max h𝒜cnt ↦ fan_winning_tree_hit mp R hpow_P0 hres L hUn hfam hU_eq hLim hLift
      hnonpos_g htr hTr₀ htest_iff hδ hmN hU0N hUN0 hXN (fun j ↦ hEmbN 0 j) hemb_appN hG₀ hK
      hx hxd hxN hGx_gen hGx_base hGx_ext hGx_m h𝒜N h𝒜max h𝒜cnt
  have hGx'_eq : G_x' = coupleFanFilter S S' X n N G_x K :=
    elem_generic_eq_of_subset hθM hθReg hEl (hiterP'N n) (hiterLe'N n) hGx' hcouple_x hGx'_sub
  -- Decompose `q = (a_q, u_q)` and extract `q_0 = (a_q, restrict u_q δ)`.
  obtain ⟨a_q, ha_q, u_q, hu_q, rfl⟩ := ZFSet.mem_prod.mp hqP'
  have ⟨ha_qN, hu_qN⟩ := pair_mem_N_coords mp hqN
  have hu_qr := restrict_lt_mem_pool hu_q (S.iters (n + k)).mem
  let q_0 := ZFSet.pair a_q (restrict u_q δ)
  have hq0P : q_0 ∈ (S.iters (n + k)).poset.P := ZFSet.pair_mem_prod.mpr ⟨ha_q, hu_qr⟩
  have hq0N : q_0 ∈ N := elemSubmodel_pair_mem hθM hθReg hωθ hEl ha_qN
    (elemSubmodel_restrict_mem_h hθM hθReg hEl hu_qN hδN)
  have hcomp_q0 : ∀ r ∈ G_x,
      (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r) q_0 := fun r hrG ↦ by
    obtain ⟨w, hwP', hwr, hwq⟩ := hcomp_q r hrG.2
    obtain ⟨c_w, hc_w, v_w, hv_w, rfl⟩ := ZFSet.mem_prod.mp hwP'
    obtain ⟨a_r, ha_r, u_r, hu_r, rfl⟩ := ZFSet.mem_prod.mp hrG.1
    have hu_r' : u_r ∈ s.base.pool (insert δ δ) :=
      mem_pool.mpr ((mem_pool.mp hu_r).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    obtain ⟨a_r', u_r', hpe1, hpe2, _⟩ := hemb_fst n k a_r ha_r u_r hu_r'
      (ZFSet.pair_mem_prod.mpr ⟨ha_r, hu_r'⟩)
    rw [restrict_self_pool_ff hu_r] at hpe2
    have hle_r := pair_le_res_fan (hres (n + k)) (hpe1 ▸ hwr)
    rw [hpe2] at hle_r
    have hle_q := pair_le_res_fan (hres (n + k)) hwq
    exact ⟨ZFSet.pair c_w (restrict v_w δ),
      ZFSet.pair_mem_prod.mpr ⟨hc_w, restrict_lt_mem_pool hv_w (S.iters (n + k)).mem⟩,
      hle_r, hle_q⟩
  -- Helper packaging any `hEE` witness `(y, G_xy)` with `q ∈ coupleFanFilter ... G_xy K`.
  have hfinish : ∀ {y : ZFSet.{u}} {G_xy : Set ZFSet.{u}},
      y ∈ tuples s.middle.carrier c.X (zfNat k) →
      Distinct (zfNat k) y →
      CaptureVertices.Avoids (zfNat k) y E₀ →
      CaptureVertices.Avoids (zfNat k) y N →
      CaptureVertices.Avoids (zfNat k) y V₀ →
      (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) →
      (∃ g ∈ W₀, ∀ p, p ∈ G_xy ↔ p ∈ g) →
      IsElemGeneric (S.iters (n + k)).poset N G_xy →
      MatchesBase S (n + k) N (concatTuple n k x y) G_xy →
      ExtendsElem S 0 (n + k) N G₀ G_xy →
      ExtendsElem S n k N G_x G_xy →
      q_0 ∈ G_xy →
      (δ ∈ dom u_q →
        evalLaverNice (S.iters (n + k)).poset G_xy (apply (X (n + k)) (apply u_q δ)) ∈ K) →
      ∃ y' ∈ tuples s.middle.carrier c.X (zfNat k),
        Distinct (zfNat k) y' ∧ CaptureVertices.Avoids (zfNat k) y' E₀ ∧
        CaptureVertices.Avoids (zfNat k) y' N ∧ CaptureVertices.Avoids (zfNat k) y' V₀ ∧
        (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y' j) ∧
        ∃ G_xy' : Set ZFSet.{u},
          (∃ g ∈ W₀', ∀ p, p ∈ G_xy' ↔ p ∈ g) ∧
          IsElemGeneric (S'.iters (n + k)).poset N G_xy' ∧
          MatchesBase S' (n + k) N (concatTuple n k x y') G_xy' ∧
          ExtendsElem S' 0 (n + k) N G₀' G_xy' ∧
          ZFSet.pair a_q u_q ∈ G_xy' ∧
          ExtendsElem S' n k N G_x' G_xy' := by
    intro y G_xy hy hyd hyE hyN hyV hxy hGxy_m hGxy_gen hGxy_base hGxy_ext0 hGxy_extn hq0G hqK
    let G_xy' := coupleFanFilter S S' X (n + k) N G_xy K
    have hxy_t := concatTuple_mem_tuples (s.ground_sub c.mem_X) hx hy
    have hxy_d := distinct_concatTuple hxd hyd hxy
    have hxy_a := avoids_concatTuple hxN hyN
    have hGxy'_gen := coupleFanFilter_isElemGeneric mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim
      hLift htest_iff hccc' hU0N hXN hiterP'N hiterLe'N h1P'N (fun j ↦ hEmbN 0 j) hemb_appN
      hG₀ hK hxy_t hxy_d hxy_a hGxy_gen hGxy_base hGxy_ext0
      (let ⟨g, hgW, hg⟩ := hGxy_m; ⟨g, hgW, hg⟩)
      fun 𝒜 h𝒜N h𝒜max h𝒜cnt ↦ fan_winning_tree_hit mp R hpow_P0 hres L hUn hfam hU_eq hLim
        hLift hnonpos_g htr hTr₀ htest_iff hδ hmN hU0N hUN0 hXN (fun j ↦ hEmbN 0 j) hemb_appN
        hG₀ hK hxy_t hxy_d hxy_a hGxy_gen hGxy_base hGxy_ext0 hGxy_m h𝒜N h𝒜max h𝒜cnt
    have hNM : N ∈ s.middle.carrier := mp.elem.1
    have hGxy'_m := coupleFanFilter_mem_ext
      (hsub_W0 (hsub_M (S'.iters (n + k)).poset.P_mem))
      (hsub_W0 (hsub_M hNM))
      (hsub_W0 (hsub_M (S.iters n).mem)) (hsub_W0 (hsub_M (L (n + k)).mem))
      (hsub_W0 (hsub_M (TransitiveModel.trans (S.iters (n + k)).poset.P_mem
        (S.iters (n + k)).poset.one_mem_P)))
      (let ⟨g, hgW, hg⟩ := hGxy_m; ⟨g, hsub_W0 hgW, hg⟩) hK_m
    have hK_up_n : ∀ {T₁ e}, T₁ ∈ K → e ∈ entries s.middle.carrier true → e ∈ N →
        T₁ ⊆ evalLaverNice (S.iters n).poset G_x (apply (X n) e) →
        evalLaverNice (S.iters n).poset G_x (apply (X n) e) ∈ K :=
      fun hT₁ he heN hsub ↦ hK_up hT₁ hsub
        (evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift hU0N hXN
          (fun j ↦ hEmbN 0 j) hemb_appN h0N hG₀ he heN hx hxd hxN hGx_gen hGx_base hGx_ext hGx_m).1
    have hK_up_0 : ∀ {T₁ e}, T₁ ∈ K → e ∈ entries s.middle.carrier true → e ∈ N →
        T₁ ⊆ evalLaverNice (S.iters 0).poset { p | p ∈ G₀ ∧ p ∈ N } (apply (X 0) e) →
        evalLaverNice (S.iters 0).poset { p | p ∈ G₀ ∧ p ∈ N } (apply (X 0) e) ∈ K :=
      fun hT₁ he heN hsub ↦ hK_up hT₁ hsub
        (evalLaverNice_mem_fanPoset_zero mp (L 0) (iter_one_mem_elem mp 0) (hXN 0) he heN hG₀).1
    have hExt0_eq : ExtendsElem S' 0 (n + k) N G₀' G_xy' := by
      have hExt0_N : ExtendsElem S 0 (n + k) N { q | q ∈ G₀ ∧ q ∈ N } G_xy := fun p hp hpN ↦
        ⟨fun h ↦ (hGxy_ext0 p hp hpN).mp h.1,
         fun h ↦ ⟨(hGxy_ext0 p hp hpN).mpr h, hpN⟩⟩
      have hc := coupleFanFilter_extendsElem (n := 0) (k := n + k) mp hres L htest_iff hemb_fst
        hval_emb hXN hG₀N (by simpa only [Nat.zero_add] using hGxy_gen)
        (by simpa only [Nat.zero_add] using hExt0_N) hK_up_0 (hpair_emb_N 0 (n + k))
      intro p hpP hpN
      have h1 := hc p hpP hpN
      have h0 : p ∈ G₀' ↔ p ∈ coupleFanFilter S S' X 0 N { q | q ∈ G₀ ∧ q ∈ N } K := by
        rw [← hG₀_eq]; exact ⟨fun h ↦ ⟨h, hpN⟩, And.left⟩
      exact h0.trans (by simpa only [Nat.zero_add] using h1)
    have hExtn_eq : ExtendsElem S' n k N G_x' G_xy' := by
      rw [hGx'_eq]
      exact coupleFanFilter_extendsElem (n := n) (k := k) mp hres L htest_iff hemb_fst hval_emb
        hXN hGx_gen hGxy_gen hGxy_extn hK_up_n (hpair_emb_N n k)
    exact ⟨y, hy, hyd, hyE, hyN, hyV, hxy, G_xy', hGxy'_m, hGxy'_gen,
      coupleFanFilter_matchesBase hθM hθReg hωθ hEl h0N hGxy_base,
      hExt0_eq, ⟨hqP', hqN, a_q, u_q, rfl, hq0G, hqK⟩, hExtn_eq⟩
  by_cases hδq : δ ∈ dom u_q
  · -- Hard case: `δ ∈ dom u_q`! Use `D_q` on `F₀.poset` + `D_find` on `(S.iters n).poset`.
    have heq_u : apply u_q δ ∈ entries s.middle.carrier true :=
      (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_q).sub
        (pair_apply_mem (mem_pool.mp hu_q).fn hδq))).2
    have heq_uN : apply u_q δ ∈ N := elemSubmodel_apply_mem_h hθM hθReg hEl hu_qN hδN
    obtain ⟨idx_q, hidx_q, ξ_q, hξ_q, heq_eq⟩ := ZFSet.mem_prod.mp heq_u
    let s_q := apply m idx_q
    have hs_q_fs : s_q ∈ finSeqs ZFSet.omega.{u} := (L (n + k)).numbering.stem_at idx_q
    have hs_q_N : s_q ∈ N := finSeqs_omega_sub_N' mp hs_q_fs
    obtain ⟨g_0, hg_0W, hg_0⟩ : ∃ g ∈ W₀, ∀ p, p ∈ G₀ ↔ p ∈ g :=
      ⟨genericSet (S.iters 0).poset G₀,
        genericSet_mem_genericExtension (S.iters 0).poset hG₀.toIsFilter,
        fun p ↦ (mem_genericSet hG₀.subset).symm⟩
    obtain ⟨g_x, hg_xW, hg_x⟩ := hGx_m
    have hEqW : (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier = W₀ :=
      genericExtension_normFilter_eq hG₀
    let GoodTree : ZFSet.{u} → Prop := fun T ↦
      ∃ g ∈ powersetIn W₀ (S.iters (n + k)).poset.P,
        ∃ y ∈ tuples W₀ c.X (zfNat k),
          Distinct (zfNat k) y ∧ CaptureVertices.Avoids (zfNat k) y E₀ ∧
          CaptureVertices.Avoids (zfNat k) y N ∧ CaptureVertices.Avoids (zfNat k) y V₀ ∧
          (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) ∧
          (∀ p ∈ g, p ∈ (S.iters (n + k)).poset.P ∧ p ∈ N) ∧
          (S.iters (n + k)).poset.one ∈ g ∧
          (∀ p ∈ g, ∀ p' ∈ (S.iters (n + k)).poset.P, p' ∈ N →
            (S.iters (n + k)).poset.Le p p' → p' ∈ g) ∧
          (∀ p ∈ g, ∀ p' ∈ g, ∃ r ∈ g,
            (S.iters (n + k)).poset.Le r p ∧ (S.iters (n + k)).poset.Le r p') ∧
          (∀ D ∈ N, (S.iters (n + k)).poset.IsDense D → ∃ p ∈ g, p ∈ D) ∧
          (∀ a ∈ (extraZeroLift s c (n + k)).P, a ∈ N →
            (ZFSet.pair a ∅ ∈ g ↔ On (zfNat (n + k)) (concatTuple n k x y) a)) ∧
          (∀ p ∈ (S.iters 0).poset.P, p ∈ N →
            (p ∈ g_0 ↔ ∃ r ∈ g,
              (S.iters (n + k)).poset.Le r (apply (S.emb 0 (n + k)).fn p))) ∧
          (∀ p ∈ (S.iters n).poset.P, p ∈ N →
            (p ∈ g_x ↔ ∃ r ∈ g,
              (S.iters (n + k)).poset.Le r (apply (S.emb n k).fn p))) ∧
          q_0 ∈ g ∧
          ∀ t ∈ T, t ∈ finSeqs ZFSet.omega.{u} ∧
            ∃ r ∈ g, ZFSet.pair (check ∅ t) (normElem (S.iters (n + k)).poset.one r) ∈
              apply (X (n + k)) (apply u_q δ)
    let idxMap := zfFinSeq k fun s : Fin k ↦ zfNat (n + s.val)
    have hidxMap_m : idxMap ∈ W₀ := hsub_M (zfFinSeq_mem_ext
      (fun s : Fin k ↦ TransitiveModel.trans omega_mem (zfNat_mem_omega (n + s.val))))
    have hGood_def₀ : Definable1 W₀ GoodTree := by
      have hNM : N ∈ s.middle.carrier := mp.elem.1
      have hPM := (S.iters (n + k)).poset.P_mem
      have hLM := (S.iters (n + k)).poset.le_mem
      have h1M := TransitiveModel.trans hPM (S.iters (n + k)).poset.one_mem_P
      have hP0M := (S.iters 0).poset.P_mem
      have hL0M := (S.iters 0).poset.le_mem
      have hPnM := (S.iters n).poset.P_mem
      have hLnM := (S.iters n).poset.le_mem
      have hBM := (extraZeroLift s c (n + k)).P_mem
      have hE0nM := (S.emb 0 (n + k)).fn_mem
      have hEnkM := (S.emb n k).fn_mem
      have hq0M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hq0N)).1
      have hXM' := apply_mem (L (n + k)).mem
        (TransitiveModel.trans (entries_mem (V := s.middle.carrier) true) heq_u)
      have hpow_m : powersetIn W₀ (S.iters (n + k)).poset.P ∈ W₀ :=
        powersetIn_mem (hsub_M hPM)
      have htp_m : tuples W₀ c.X (zfNat k) ∈ W₀ :=
        tuples_mem c.X (hsub_M (s.ground_sub c.mem_X)) (zfNat k)
          (hsub_M (TransitiveModel.trans omega_mem (zfNat_mem_omega k)))
      have _ : (S.iters (n + k)).poset.P ∈ W₀ := hsub_M hPM
      have _ : (S.iters (n + k)).poset.le ∈ W₀ := hsub_M hLM
      have h1W : (S.iters (n + k)).poset.one ∈ W₀ := hsub_M h1M
      have _ : (S.iters 0).poset.P ∈ W₀ := hsub_M hP0M
      have _ : (S.iters 0).poset.le ∈ W₀ := hsub_M hL0M
      have _ : (S.iters n).poset.P ∈ W₀ := hsub_M hPnM
      have _ : (S.iters n).poset.le ∈ W₀ := hsub_M hLnM
      have _ : (extraZeroLift s c (n + k)).P ∈ W₀ := hsub_M hBM
      have _ : (S.emb 0 (n + k)).fn ∈ W₀ := hsub_M hE0nM
      have _ : (S.emb n k).fn ∈ W₀ := hsub_M hEnkM
      have _ : q_0 ∈ W₀ := hsub_M hq0M
      have _ : apply (X (n + k)) (apply u_q δ) ∈ W₀ := hsub_M hXM'
      have _ : N ∈ W₀ := hsub_M hNM
      have _ : E₀ ∈ W₀ := hsub_M hE₀
      have _ : V₀ ∈ W₀ := hsub_M hV₀M
      have _ : x ∈ W₀ := hsub_M (TransitiveModel.trans
        (tuples_mem c.X (s.ground_sub c.mem_X) (zfNat n)
          (TransitiveModel.trans omega_mem (zfNat_mem_omega n))) hx)
      have _ : zfNat n ∈ W₀ := hsub_M (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
      have _ : zfNat k ∈ W₀ := hsub_M (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
      have _ : g_0 ∈ W₀ := hg_0W
      have _ : g_x ∈ W₀ := hg_xW
      have _ : idxMap ∈ W₀ := hidxMap_m
      have hfsW : finSeqs ZFSet.omega.{u} ∈ W₀ := finSeqs_mem_of_mem omega_mem
      have hdef_chk : Definable2 W₀ fun c' t ↦ c' = check ∅ t :=
        (definable2_check (M := W₀) (empty_mem W₀)).reindex fun | 0 => 1 | _ => 0
      have hdef_ne : Definable2 W₀ fun ne r ↦ ne = normElem (S.iters (n + k)).poset.one r :=
        def_normElem_eq' h1W
      have hdef_gen : Definable1 W₀ fun g ↦
          (∀ p ∈ g, p ∈ (S.iters (n + k)).poset.P ∧ p ∈ N) ∧
          (S.iters (n + k)).poset.one ∈ g ∧
          (∀ p ∈ g, ∀ p' ∈ (S.iters (n + k)).poset.P, p' ∈ N →
            (S.iters (n + k)).poset.Le p p' → p' ∈ g) ∧
          (∀ p ∈ g, ∀ p' ∈ g, ∃ r ∈ g,
            (S.iters (n + k)).poset.Le r p ∧ (S.iters (n + k)).poset.Le r p') ∧
          (∀ D ∈ N, (S.iters (n + k)).poset.IsDense D → ∃ p ∈ g, p ∈ D) := by
        unfold ForcingPoset.IsDense ForcingPoset.Le
        zfdef
      have hdef_y : Definable2 W₀ fun g y ↦
          Distinct (zfNat k) y ∧ CaptureVertices.Avoids (zfNat k) y E₀ ∧
          CaptureVertices.Avoids (zfNat k) y N ∧ CaptureVertices.Avoids (zfNat k) y V₀ ∧
          (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) ∧
          (∀ a ∈ (extraZeroLift s c (n + k)).P, a ∈ N →
            (ZFSet.pair a ∅ ∈ g ↔ On (zfNat n) x a ∧
              ∀ j ∈ zfNat k, InTreeBody (apply y j) (apply a (apply idxMap j)))) := by
        have _ := empty_mem W₀
        zfdef [definable_distinct, definable_avoids, definable_on, definable_body, def_app, app_mem]
      have hdef_ext : Definable1 W₀ fun g ↦
          (∀ p ∈ (S.iters 0).poset.P, p ∈ N →
            (p ∈ g_0 ↔ ∃ r ∈ g,
              (S.iters (n + k)).poset.Le r (apply (S.emb 0 (n + k)).fn p))) ∧
          (∀ p ∈ (S.iters n).poset.P, p ∈ N →
            (p ∈ g_x ↔ ∃ r ∈ g,
              (S.iters (n + k)).poset.Le r (apply (S.emb n k).fn p))) ∧
          q_0 ∈ g := by
        unfold ForcingPoset.Le
        zfdef [def_app, app_mem]
      have hdef_ev : Definable2 W₀ fun T g ↦
          ∀ t ∈ T, t ∈ finSeqs ZFSet.omega.{u} ∧
            ∃ r ∈ g, ∃ c' ∈ W₀, c' = check ∅ t ∧
              ∃ ne ∈ W₀, ne = normElem (S.iters (n + k)).poset.one r ∧
                ZFSet.pair c' ne ∈ apply (X (n + k)) (apply u_q δ) := by
        zfdef [hdef_chk, hdef_ne]
      have hcomb : Definable1 W₀ fun T ↦
          ∃ g ∈ powersetIn W₀ (S.iters (n + k)).poset.P,
            ∃ y ∈ tuples W₀ c.X (zfNat k),
              ((∀ p ∈ g, p ∈ (S.iters (n + k)).poset.P ∧ p ∈ N) ∧
                (S.iters (n + k)).poset.one ∈ g ∧
                (∀ p ∈ g, ∀ p' ∈ (S.iters (n + k)).poset.P, p' ∈ N →
                  (S.iters (n + k)).poset.Le p p' → p' ∈ g) ∧
                (∀ p ∈ g, ∀ p' ∈ g, ∃ r ∈ g,
                  (S.iters (n + k)).poset.Le r p ∧ (S.iters (n + k)).poset.Le r p') ∧
                (∀ D ∈ N, (S.iters (n + k)).poset.IsDense D → ∃ p ∈ g, p ∈ D)) ∧
              (Distinct (zfNat k) y ∧ CaptureVertices.Avoids (zfNat k) y E₀ ∧
                CaptureVertices.Avoids (zfNat k) y N ∧ CaptureVertices.Avoids (zfNat k) y V₀ ∧
                (∀ i ∈ zfNat n, ∀ j ∈ zfNat k, apply x i ≠ apply y j) ∧
                (∀ a ∈ (extraZeroLift s c (n + k)).P, a ∈ N →
                  (ZFSet.pair a ∅ ∈ g ↔ On (zfNat n) x a ∧
                    ∀ j ∈ zfNat k, InTreeBody (apply y j) (apply a (apply idxMap j))))) ∧
              ((∀ p ∈ (S.iters 0).poset.P, p ∈ N →
                  (p ∈ g_0 ↔ ∃ r ∈ g,
                    (S.iters (n + k)).poset.Le r (apply (S.emb 0 (n + k)).fn p))) ∧
                (∀ p ∈ (S.iters n).poset.P, p ∈ N →
                  (p ∈ g_x ↔ ∃ r ∈ g,
                    (S.iters (n + k)).poset.Le r (apply (S.emb n k).fn p))) ∧
                q_0 ∈ g) ∧
              (∀ t ∈ T, t ∈ finSeqs ZFSet.omega.{u} ∧
                ∃ r ∈ g, ∃ c' ∈ W₀, c' = check ∅ t ∧
                  ∃ ne ∈ W₀, ne = normElem (S.iters (n + k)).poset.one r ∧
                    ZFSet.pair c' ne ∈ apply (X (n + k)) (apply u_q δ)) := by
        zfdef [hdef_gen, hdef_y, hdef_ext, hdef_ev]
      refine hcomb.of_iff fun ρ _ ↦ exists_congr fun g ↦ and_congr_right fun hgP ↦
        exists_congr fun y ↦ and_congr_right fun hyT ↦ ?_
      have hgW : g ∈ W₀ := TransitiveModel.trans hpow_m hgP
      have hxm_W : x ∈ tuples W₀ c.X (zfNat n) := (mem_tuples (hsub_M (s.ground_sub c.mem_X))
        (zfNat_mem_omega n)).mpr ((mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega n)).mp hx)
      have hon_eq := fun a ↦ on_concatTuple_iff (hsub_M (s.ground_sub c.mem_X)) hxm_W hyT (a := a)
      constructor
      · rintro ⟨h1, ⟨hd, hE, hN', hV, hxy', hbase'⟩, ⟨he0, hen, hq0⟩, hev⟩
        refine ⟨hd, hE, hN', hV, hxy', h1.1, h1.2.1, h1.2.2.1, h1.2.2.2.1, h1.2.2.2.2,
          fun a ha haN ↦ (hbase' a ha haN).trans (by rw [hon_eq a]), he0, hen, hq0,
          fun t ht ↦ ?_⟩
        obtain ⟨htf, r, hrg, _, _, hc, _, _, hne, hm⟩ := hev t ht
        exact ⟨htf, r, hrg, hc ▸ hne ▸ hm⟩
      · rintro ⟨hd, hE, hN', hV, hxy', hg1, hg2, hg3, hg4, hg5, hbase', he0, hen, hq0, hev⟩
        refine ⟨⟨hg1, hg2, hg3, hg4, hg5⟩,
          ⟨hd, hE, hN', hV, hxy', fun a ha haN ↦ (hbase' a ha haN).trans (hon_eq a)⟩,
          ⟨he0, hen, hq0⟩, fun t ht ↦ ?_⟩
        obtain ⟨htf, r, hrg, hm⟩ := hev t ht
        have htm : t ∈ W₀ := TransitiveModel.trans hfsW htf
        have hrm : r ∈ W₀ := TransitiveModel.trans hgW hrg
        exact ⟨htf, r, hrg, _, check_mem (empty_mem W₀) htm, rfl,
          _, normElem_mem' hrm, rfl, hm⟩
    let D_q := ZFSet.sep (fun T ↦ GoodTree T ∨ ∀ T' ∈ F₀.poset.P, T' ⊆ T → ¬ GoodTree T')
      F₀.poset.P
    have hDq_m : D_q ∈ (s.middle.extend (normPoset (S.iters 0).poset) hGn).carrier := by
      have hFpM : F₀.poset.P ∈ W₀ := hEqW ▸ F₀.poset.P_mem
      have hDq_W0 : D_q ∈ W₀ := sep_mem_of_definable (by zfdef [hGood_def₀]) hFpM
      rwa [hEqW]
    have hDq_den : F₀.poset.IsDense D_q := fun T hTP ↦ by
      by_cases h : ∃ T' ∈ F₀.poset.P, T' ⊆ T ∧ GoodTree T'
      · obtain ⟨T', hT'P, hsub, hG'⟩ := h
        exact ⟨T', ZFSet.mem_sep.mpr ⟨hT'P, Or.inl hG'⟩, F₀.le_iff.mpr ⟨hT'P, hTP, hsub⟩⟩
      · push Not at h
        exact ⟨T, ZFSet.mem_sep.mpr ⟨hTP, Or.inr h⟩, F₀.poset.le_refl T hTP⟩
    obtain ⟨T_0, hT0K, hT0D⟩ := hK.meets_dense D_q hDq_m hDq_den
    rcases (ZFSet.mem_sep.mp hT0D).2 with hGood | hBad
    · obtain ⟨g, hgP, y, hyW, hyd, hyE, hyN, hyV, hxy, hg_sub, hg1, hg_up, hg_dir, hg_den,
        hg_base, hg_ext0, hg_extn, hq0g, hT0_sub⟩ := hGood
      have hyM : y ∈ tuples s.middle.carrier c.X (zfNat k) := by
        rwa [← tuples_eq_of_sub_ext hsub_M (s.ground_sub c.mem_X) k]
      have hgW : g ∈ W₀ := ((mem_powersetIn (hsub_M (S.iters (n + k)).poset.P_mem)).mp hgP).1
      let G_xy : Set ZFSet.{u} := { p | p ∈ g }
      have hGxy_gen : IsElemGeneric (S.iters (n + k)).poset N G_xy :=
        ⟨hg_sub, hg1, fun hp hqP hqN hle ↦ hg_up _ hp _ hqP hqN hle,
          fun hp₁ hp₂ ↦ hg_dir _ hp₁ _ hp₂, fun D hDN hDd ↦ hg_den D hDN hDd⟩
      have hGxy_ext0 : ExtendsElem S 0 (n + k) N G₀ G_xy := fun p hpP hpN ↦ by
        rw [hg_0 p]
        exact (hg_ext0 p hpP hpN).trans (exists_congr fun r ↦ by
          dsimp only [G_xy, Set.mem_ofPred_eq]
          exact and_congr_right fun _ ↦
            (show ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂),
                (S.iters j₁).poset.Le r (apply (S.emb 0 (n + k)).fn p) ↔
                (S.iters j₂).poset.Le r (apply (S.emb 0 (n + k)).fn p) from
              by rintro _ _ rfl; exact Iff.rfl) (Nat.zero_add (n + k)).symm)
      have hGxy_extn : ExtendsElem S n k N G_x G_xy := fun p hpP hpN ↦ by
        rw [hg_x p]
        exact (hg_extn p hpP hpN).trans (exists_congr fun r ↦ by
          dsimp only [G_xy, Set.mem_ofPred_eq]; exact Iff.rfl)
      have hT_sub_ev : T_0 ⊆ evalLaverNice (S.iters (n + k)).poset G_xy
          (apply (X (n + k)) (apply u_q δ)) := fun t ht ↦ mem_evalLaverNice.mpr (hT0_sub t ht)
      have hxy_t := concatTuple_mem_tuples (s.ground_sub c.mem_X) hx hyM
      have hxy_d := distinct_concatTuple hxd hyd hxy
      have hxy_a := avoids_concatTuple hxN hyN
      have hTqP := (evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift hU0N hXN
        (fun j ↦ hEmbN 0 j) hemb_appN h0N hG₀ heq_u heq_uN hxy_t hxy_d hxy_a hGxy_gen hg_base
        hGxy_ext0 ⟨g, hgW, fun _ ↦ Iff.rfl⟩).1
      exact hfinish hyM hyd hyE hyN hyV hxy ⟨g, hgW, fun _ ↦ Iff.rfl⟩ hGxy_gen hg_base
        hGxy_ext0 hGxy_extn hq0g (fun _ ↦ hK_up hT0K hT_sub_ev hTqP)
    · exfalso
      -- Step 1: hit `p_0 ∈ G₀' ∩ N` with `s_q ⊆ t_0` or `t_0 ⊥ s_q`; `hcomp_q` forces `s_q ⊆ t_0`.
      have hG₀'N := elem_generic_inter hθM hθReg h1θ hEl (hccc' 0)
        (hiterP'N 0) (hiterLe'N 0) (h1P'N 0) hG₀'
      obtain ⟨a_0, u_0, hp0G0N, hδu0, idx_0, hidx_0, ξ_0, hξ_0, happ0, hφ0⟩ :=
        elem_hit_stem_prop mp hδ hres L htest_iff hmN hiterP'N hG₀'N hs_q_fs hs_q_N
      have hidx0_l : idx_0 ∈ letters s.middle.carrier true := omega_subset_aleph1In hidx_0
      obtain ⟨hTp0P, hTp0S⟩ := (L 0).tree hGn hidx0_l hξ_0
      have hTp0K : val (normFilter (S.iters 0).poset G₀) (apply (X 0) (apply u_0 δ)) ∈ K := by
        rw [happ0]; exact ⟨hTp0P, a_0, u_0, hp0G0N.1, hδu0, fun _ h ↦ by rwa [happ0] at h⟩
      -- Lift `p_0` into `G_x'` and intersect with `q` via `hcomp_q` to prove `s_q ⊆ apply m idx_0`.
      have hp0P' := (hG₀'N.subset _ hp0G0N).1
      obtain ⟨p_0', hp0'G', hp0'le⟩ := (hext' _ hp0P' hp0G0N.2).mp hp0G0N.1
      obtain ⟨w_c, hwcP', hwc_le0, hwc_leq⟩ := hcomp_q p_0' hp0'G'
      have hsq_sub_t0 : s_q ⊆ apply m idx_0 := by
        rcases hφ0 with h | ⟨hn1, hn2⟩
        · exact h
        · exfalso
          obtain ⟨c_w, hc_w, v_w, hv_w, rfl⟩ := ZFSet.mem_prod.mp hwcP'
          obtain ⟨ha_0, hu_0⟩ := ZFSet.pair_mem_prod.mp hp0P'
          obtain ⟨a_0', u_0', hpe1, hpe2, hδ_eq⟩ := hemb_fst 0 (n + k) a_0 ha_0 u_0 hu_0 hp0P'
          have hwc_emb : (S'.iters (n + k)).poset.Le (ZFSet.pair c_w v_w)
              (apply (S'.emb 0 (n + k)).fn (ZFSet.pair a_0 u_0)) := by
            have h1 := (S'.iters (n + k)).poset.le_trans hwc_le0
              ((S'.emb n k).mono _ (hGx'.subset _ hp0'G').1 _
                (by simpa only [Nat.zero_add] using (S'.emb 0 n).apply_mem_P hp0P')
                (by simpa only [Nat.zero_add] using hp0'le))
            have hcomp_s : apply (S'.emb n k).fn (apply (S'.emb 0 n).fn (ZFSet.pair a_0 u_0)) =
                apply (S'.emb 0 (n + k)).fn (ZFSet.pair a_0 u_0) := by
              have hc := (S'.emb_comm 0 n k hp0P').symm
              exact (show ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂) {r : ZFSet.{u}},
                  apply (S'.emb j₁ k).fn r = apply (S'.emb 0 (n + k)).fn (ZFSet.pair a_0 u_0) →
                  apply (S'.emb j₂ k).fn r = apply (S'.emb 0 (n + k)).fn (ZFSet.pair a_0 u_0) from
                by rintro _ _ rfl; exact id) (Nat.zero_add n) hc
            rw [hcomp_s] at h1; exact h1
          have hδu0' : δ ∈ dom u_0' := hδ_eq.mpr hδu0
          have hδvw : δ ∈ dom v_w := ((S'.iters (n + k)).le_iff.mp hwc_leq).2.2.2.2.2.1 hδq
          have hevw := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv_w).sub
            (pair_apply_mem (mem_pool.mp hv_w).fn hδvw))).2
          obtain ⟨idx_w, hidx_w, ξ_w, hξ_w, hevw_eq⟩ := ZFSet.mem_prod.mp hevw
          have hu0'p := (ZFSet.pair_mem_prod.mp (hpe1 ▸ (S'.emb 0 (n + k)).apply_mem_P hp0P')).2
          have heu0' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu0'p).sub
            (pair_apply_mem (mem_pool.mp hu0'p).fn hδu0'))).2
          have hvwr := restrict_lt_mem_pool hv_w (S.iters (n + k)).mem
          obtain ⟨G_full, hGf, hwfG⟩ := exists_generic s.middle (S.iters (n + k)).poset
            (ZFSet.pair_mem_prod.mpr ⟨hc_w, hvwr⟩)
          have hGf_n := normFilter_generic hGf
          have hTw_sub_q := fan_sub_of_pairTest L htest_iff (n + k) hGf hc_w hvwr hevw heq_u
            hwfG (((S'.iters (n + k)).le_iff.mp hwc_leq).2.2.2.2.2.2 δ hδq)
          have hTw_sub_0 := fan_sub_of_pairTest L htest_iff (n + k) hGf hc_w hvwr hevw heu0'
            hwfG (((S'.iters (n + k)).le_iff.mp (hpe1 ▸ hwc_emb)).2.2.2.2.2.2 δ hδu0')
          have hve0 := hval_emb 0 (n + k) a_0 ha_0 u_0 hu_0 hp0P' hδu0 a_0' u_0' hpe1 G_full
            (by simpa only [Nat.zero_add] using hGf)
          have hve0' : val (normFilter (S.iters (n + k)).poset G_full)
              (apply (X (n + k)) (apply u_0' δ)) =
            val (normFilter (S.iters 0).poset ((S.emb 0 (n + k)).preimage G_full))
              (apply (X 0) (apply u_0 δ)) := by
            have aux_v : ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂),
                val (normFilter (S.iters j₁).poset G_full) (apply (X j₁) (apply u_0' δ)) =
                val (normFilter (S.iters j₂).poset G_full) (apply (X j₂) (apply u_0' δ)) := by
              rintro _ _ rfl; rfl
            exact (aux_v (Nat.zero_add (n + k)).symm).trans hve0
          rw [hve0'] at hTw_sub_0
          obtain ⟨hTwP, hTwS⟩ := (L (n + k)).tree hGf_n hidx_w hξ_w
          rw [← hevw_eq] at hTwP hTwS
          have hG0f := (S.emb 0 (n + k)).preimage_isGeneric
            (by simpa only [Nat.zero_add] using hGf)
          obtain ⟨hT0fP, hT0fS⟩ := (L 0).tree (normFilter_generic hG0f) hidx0_l hξ_0
          obtain ⟨hTqfP, hTqfS⟩ := (L (n + k)).tree hGf_n hidx_q hξ_q
          let h0_sys := (L 0).fan.system (normFilter_generic hG0f)
          let hq_sys := (L (n + k)).fan.system hGf_n
          have hTw_laver := (hq_sys.mem_poset.mp hTwP).1
          have h0_laver := (h0_sys.mem_poset.mp hT0fP).1
          have hq_laver := (hq_sys.mem_poset.mp hTqfP).1
          have h0w : apply m idx_0 ⊆ apply m idx_w :=
            (hTwS.laver hTw_laver.2.1).subset_of_tree_subset h0_laver.2.1
              (happ0 ▸ hTw_sub_0) (hT0fS.laver h0_laver.2.1)
          have hqw : s_q ⊆ apply m idx_w :=
            (hTwS.laver hTw_laver.2.1).subset_of_tree_subset hq_laver.2.1
              (heq_eq ▸ hTw_sub_q) (hTqfS.laver hq_laver.2.1)
          have hpair_sub : ∀ {a b c' : ZFSet.{u}},
              a ∈ finSeqs ZFSet.omega.{u} → b ∈ finSeqs ZFSet.omega.{u} →
              a ⊆ c' → b ⊆ c' → c' ∈ finSeqs ZFSet.omega.{u} → a ⊆ b ∨ b ⊆ a := by
            intro a b c' ha hb hac hbc hc
            obtain ⟨da, hda⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ha)
            obtain ⟨db, hdb⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hb)
            rcases le_total da db with hle | hge
            · refine Or.inl fun z hz ↦ ?_
              obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom ha).1 hz)
              have hi_b : i ∈ dom b := by
                rw [hdb]; rw [hda] at hi; exact zfNat_subset_iff.mpr hle hi
              have hy := (apply_eq_of_mem (finSeqs_isFunction hc) (hac hz)).symm.trans
                (apply_eq_of_mem (finSeqs_isFunction hc)
                  (hbc (pair_apply_mem (finSeqs_isFunction hb) hi_b)))
              rw [hy]; exact pair_apply_mem (finSeqs_isFunction hb) hi_b
            · refine Or.inr fun z hz ↦ ?_
              obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hb).1 hz)
              have hi_a : i ∈ dom a := by
                rw [hda]; rw [hdb] at hi; exact zfNat_subset_iff.mpr hge hi
              have hy := (apply_eq_of_mem (finSeqs_isFunction hc) (hbc hz)).symm.trans
                (apply_eq_of_mem (finSeqs_isFunction hc)
                  (hac (pair_apply_mem (finSeqs_isFunction ha) hi_a)))
              rw [hy]; exact pair_apply_mem (finSeqs_isFunction ha) hi_a
          exact (hpair_sub hs_q_fs ((L 0).numbering.stem_at idx_0) hqw h0w
            ((L (n + k)).numbering.stem_at idx_w)).elim hn1 hn2
      -- Step 2: intersect `T_0` and `T_{p_0}` in `K` to obtain `T_s ∈ K` with `s_q ⊆ stem(T_s)`.
      obtain ⟨T_s, hTsK, hle_0, hle_p0⟩ := hK.directed hT0K hTp0K
      obtain ⟨s_s, hst_s⟩ := (F₀.mem_poset.mp (hK.subset hTsK)).2
      have ht0_sub_s_s : apply m idx_0 ⊆ s_s := hst_s.mono hle_p0 (happ0 ▸ hTp0S)
      have hsq_sub_s_s : s_q ⊆ s_s := hsq_sub_t0.trans ht0_sub_s_s
      have hs_s_fs : s_s ∈ finSeqs ZFSet.omega.{u} :=
        (F₀.mem_poset.mp (hK.subset hTsK)).1.2.1 hst_s.1
      have hs_s_N : s_s ∈ N := finSeqs_omega_sub_N' mp hs_s_fs
      -- Step 3: define `B_s` and `D_find` in `N`, find `r_t ∈ B_s ∩ N` compatible with all `G_x`.
      let B_s := ZFSet.sep (fun r_t ↦ (S.iters (n + k)).poset.Le r_t q_0 ∧
        ∃ r_t' ∈ (S.iters (n + k)).poset.P, (S.iters (n + k)).poset.Le r_t r_t' ∧
          ZFSet.pair (check ∅ s_s) (normElem (S.iters (n + k)).poset.one r_t') ∈
            apply (X (n + k)) (apply u_q δ)) (S.iters (n + k)).poset.P
      have hBs_N : B_s ∈ N := by
        have hPnkN := mp.iterP_mem (n + k)
        have hLnkN := mp.iterLe_mem (n + k)
        have h1nkN := iter_one_mem_elem mp (n + k)
        have hckN := check_mem_N' mp hs_s_fs
        have hXeqN := elemSubmodel_apply_mem_h hθM hθReg hEl (hXN (n + k)) heq_uN
        have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
            ZFSet.pair (ρ 0) (ρ 1) ∈ ρ 2 ∧
              ∃ r_t' ∈ ρ 6, ZFSet.pair (ρ 0) r_t' ∈ ρ 2 ∧
                ZFSet.pair (ρ 3) (normElemFn (ρ 4) r_t') ∈ ρ 5) := by htheta_auto
        have h1m : (S.iters (n + k)).poset.one ∈ s.middle.carrier :=
          TransitiveModel.trans (S.iters (n + k)).poset.P_mem (S.iters (n + k)).poset.one_mem_P
        have hdef_ne := def_normElem_eq' (W := s.middle.carrier) h1m
        have hdef_B : Definable1 s.middle.carrier (fun r_t ↦
            (S.iters (n + k)).poset.Le r_t q_0 ∧
              ∃ r_t' ∈ (S.iters (n + k)).poset.P, (S.iters (n + k)).poset.Le r_t r_t' ∧
                ZFSet.pair (check ∅ s_s) (normElem (S.iters (n + k)).poset.one r_t') ∈
                  apply (X (n + k)) (apply u_q δ)) := by
          have _ := (S.iters (n + k)).poset.P_mem
          have _ := (S.iters (n + k)).poset.le_mem
          have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hq0N)).1
          have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hckN)).1
          have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hXeqN)).1
          have hd : Definable1 s.middle.carrier (fun r_t ↦
              ZFSet.pair r_t q_0 ∈ (S.iters (n + k)).poset.le ∧
                ∃ r_t' ∈ (S.iters (n + k)).poset.P,
                  ZFSet.pair r_t r_t' ∈ (S.iters (n + k)).poset.le ∧
                  ∃ ne ∈ s.middle.carrier, ne = normElem (S.iters (n + k)).poset.one r_t' ∧
                    ZFSet.pair (check ∅ s_s) ne ∈ apply (X (n + k)) (apply u_q δ)) := by
            zfdef [hdef_ne]
          exact hd.of_iff fun _ _ ↦ and_congr_right fun _ ↦
            exists_congr fun r_t' ↦ and_congr_right fun hr' ↦ and_congr_right fun _ ↦
              ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
               fun hm ↦ ⟨_, normElem_mem' (TransitiveModel.trans
                 (S.iters (n + k)).poset.P_mem hr'), rfl, hm⟩⟩
        exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPnkN hfm hdef_B
          [q_0, (S.iters (n + k)).poset.le, check ∅ s_s, (S.iters (n + k)).poset.one,
            apply (X (n + k)) (apply u_q δ), (S.iters (n + k)).poset.P]
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
              · exact hq0N
              · exact hLnkN
              · exact hckN
              · exact h1nkN
              · exact hXeqN
              · exact hPnkN) fun _ _ ↦ by
            dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
      let D_find := ZFSet.sep (fun r ↦
        (∃ r_t ∈ B_s, ∀ r' ∈ (S.iters n).poset.P, (S.iters n).poset.Le r' r →
          (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r') r_t) ∨
        (∀ r_t ∈ B_s, (S.iters (n + k)).poset.Incompat (apply (S.emb n k).fn r) r_t))
        (S.iters n).poset.P
      have hDf_N : D_find ∈ N := by
        have hPnN := mp.iterP_mem n; have hLnN := mp.iterLe_mem n
        have hPnkN := mp.iterP_mem (n + k); have hLnkN := mp.iterLe_mem (n + k)
        have hEmb_nkN := hEmbN n k
        have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
            (∃ r_t ∈ ρ 1, ∀ r' ∈ ρ 2, ZFSet.pair r' (ρ 0) ∈ ρ 3 →
              ∃ z ∈ ρ 4, ZFSet.pair z (apply (ρ 5) r') ∈ ρ 6 ∧ ZFSet.pair z r_t ∈ ρ 6) ∨
            (∀ r_t ∈ ρ 1, ¬ ∃ z ∈ ρ 4,
              ZFSet.pair z (apply (ρ 5) (ρ 0)) ∈ ρ 6 ∧ ZFSet.pair z r_t ∈ ρ 6)) := by
          htheta_auto
        have hdef_Df : Definable1 s.middle.carrier (fun r ↦
            (∃ r_t ∈ B_s, ∀ r' ∈ (S.iters n).poset.P, (S.iters n).poset.Le r' r →
              (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r') r_t) ∨
            (∀ r_t ∈ B_s, (S.iters (n + k)).poset.Incompat (apply (S.emb n k).fn r) r_t)) := by
          have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBs_N)).1
          have _ := (S.iters n).poset.P_mem; have _ := (S.iters n).poset.le_mem
          have _ := (S.iters (n + k)).poset.P_mem; have _ := (S.iters (n + k)).poset.le_mem
          have _ := (S.emb n k).fn_mem
          have hcd : Definable2 s.middle.carrier (fun r' r_t ↦
              ∃ w ∈ (S.iters (n + k)).poset.P, w = apply (S.emb n k).fn r' ∧
                ∃ z ∈ (S.iters (n + k)).poset.P,
                  ZFSet.pair z w ∈ (S.iters (n + k)).poset.le ∧
                    ZFSet.pair z r_t ∈ (S.iters (n + k)).poset.le) := by
            zfdef [def_app, app_mem]
          have hcd' : Definable2 s.middle.carrier (fun r' r_t ↦
              (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r') r_t) :=
            hcd.of_iff fun _ _ ↦
              ⟨fun ⟨_, _, he, z, hz, h1, h2⟩ ↦ ⟨z, hz, he ▸ h1, h2⟩,
               fun ⟨z, hz, h1, h2⟩ ↦
                 ⟨_, h1.mem_right, rfl, z, hz, h1, h2⟩⟩
          have hd : Definable1 s.middle.carrier (fun r ↦
              (∃ r_t ∈ B_s, ∀ r' ∈ (S.iters n).poset.P, ZFSet.pair r' r ∈ (S.iters n).poset.le →
                (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r') r_t) ∨
              (∀ r_t ∈ B_s, ¬ (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r) r_t)) := by
            zfdef [hcd']
          exact hd.of_iff fun _ _ ↦ Iff.rfl
        exact elem_sep_mem_of_HTheta_def hθM hθReg hωθ hEl hPnN hfm hdef_Df
          [B_s, (S.iters n).poset.P, (S.iters n).poset.le, (S.iters (n + k)).poset.P,
            (S.emb n k).fn, (S.iters (n + k)).poset.le]
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
              · exact hBs_N
              · exact hPnN
              · exact hLnN
              · exact hPnkN
              · exact hEmb_nkN
              · exact hLnkN) fun _ _ ↦ by
            dsimp only [envCons_zero, envCons_succ, envOfList]; rfl
      have hDf_den : (S.iters n).poset.IsDense D_find := fun r hrP ↦ by
        by_cases hc : ∃ r_t ∈ B_s,
            (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r) r_t
        · obtain ⟨r_t, hr_tB, w, hwP, hwr, hwt⟩ := hc
          obtain ⟨r₀, hr₀P, hred⟩ := (S.emb n k).reduction w hwP
          obtain ⟨z₀, hz₀P, hz₀0, hz₀w⟩ := hred r₀ hr₀P ((S.iters n).poset.le_refl r₀ hr₀P)
          have hr0_cr : (S.iters n).poset.Compat r₀ r := by
            by_contra hinc
            exact (S.emb n k).incompat r₀ hr₀P r hrP hinc
              ⟨z₀, hz₀P, hz₀0, (S.iters (n + k)).poset.le_trans hz₀w hwr⟩
          obtain ⟨r', hr'P, hr'0, hr'r⟩ := hr0_cr
          refine ⟨r', ZFSet.mem_sep.mpr ⟨hr'P, Or.inl ⟨r_t, hr_tB, fun r'' hr''P hle'' ↦ ?_⟩⟩, hr'r⟩
          obtain ⟨z, hzP, hzr'', hzw⟩ := hred r'' hr''P ((S.iters n).poset.le_trans hle'' hr'0)
          exact ⟨z, hzP, hzr'', (S.iters (n + k)).poset.le_trans hzw hwt⟩
        · push Not at hc
          exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, Or.inr hc⟩, (S.iters n).poset.le_refl r hrP⟩
      obtain ⟨r_1, hr1G, hr1D⟩ := hGx_gen.meets_dense D_find hDf_N hDf_den
      rcases (ZFSet.mem_sep.mp hr1D).2 with ⟨r_t0, hr_t0B, hall_r⟩ | hinc_all
      · -- Extract `r_t ∈ B_s ∩ N` compatible with all of `G_x`, invoke `hEE`!
        have hr1N := (hGx_gen.subset _ hr1G).2
        have hfm : HThetaFormula s.middle.carrier θ (fun ρ ↦
            ρ 0 ∈ ρ 1 ∧ ∀ r' ∈ ρ 2, ZFSet.pair r' (ρ 3) ∈ ρ 4 →
              ∃ z ∈ ρ 5, ZFSet.pair z (apply (ρ 6) r') ∈ ρ 7 ∧ ZFSet.pair z (ρ 0) ∈ ρ 7) := by
          htheta_auto
        obtain ⟨r_t, hr_tN, hr_tB, hr_t_all⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
          (l := [B_s, (S.iters n).poset.P, r_1, (S.iters n).poset.le,
            (S.iters (n + k)).poset.P, (S.emb n k).fn, (S.iters (n + k)).poset.le])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
              · exact hBs_N
              · exact mp.iterP_mem n
              · exact hr1N
              · exact mp.iterLe_mem n
              · exact mp.iterP_mem (n + k)
              · exact hEmbN n k
              · exact mp.iterLe_mem (n + k))
          ⟨r_1, hr1N⟩
          ⟨r_t0, heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 hBs_N) hr_t0B, hr_t0B, hall_r⟩
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ] at hr_tB hr_t_all
        obtain ⟨hr_tP, hr_t_q0, r_t'0, hr_t'0P, hr_t_le', hpair_s0⟩ := ZFSet.mem_sep.mp hr_tB
        have hfm_r : HThetaFormula s.middle.carrier θ (fun ρ ↦
            ρ 0 ∈ ρ 1 ∧ ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 3 ∧
              ZFSet.pair (ρ 4) (normElemFn (ρ 5) (ρ 0)) ∈ ρ 6) := by htheta_auto
        obtain ⟨r_t', hr_t'N, hr_t'P, hr_t_le, hpair_s⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl
          hfm_r (l := [(S.iters (n + k)).poset.P, r_t, (S.iters (n + k)).poset.le,
            check ∅ s_s, (S.iters (n + k)).poset.one, apply (X (n + k)) (apply u_q δ)])
          (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
              rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
              · exact mp.iterP_mem (n + k)
              · exact hr_tN
              · exact mp.iterLe_mem (n + k)
              · exact check_mem_N' mp hs_s_fs
              · exact iter_one_mem_elem mp (n + k)
              · exact elemSubmodel_apply_mem_h hθM hθReg hEl (hXN (n + k)) heq_uN)
          ⟨r_t, hr_tN⟩
          ⟨r_t'0, heredCardLtIn_isTransitive hθM hθReg.1 _ (hEl.1 (mp.iterP_mem (n + k))) hr_t'0P,
            hr_t'0P, hr_t_le', hpair_s0⟩
        have hcomp_rt : ∀ r ∈ G_x,
            (S.iters (n + k)).poset.Compat (apply (S.emb n k).fn r) r_t := fun r hrG ↦ by
          obtain ⟨r', hr'G, hr'r, hr'1⟩ := hGx_gen.directed hrG hr1G
          obtain ⟨z, hzP, hzr', hzt⟩ := hr_t_all r' (hGx_gen.subset _ hr'G).1 hr'1
          exact ⟨z, hzP, (S.iters (n + k)).poset.le_trans hzr'
            ((S.emb n k).mono _ (hGx_gen.subset _ hr'G).1 _ (hGx_gen.subset _ hrG).1 hr'r), hzt⟩
        obtain ⟨y, hy, hyd, hyE, hyN, hyV, hxy, G_xy, hGxy_m, hGxy_gen, hGxy_base,
          hGxy_ext0, hrtG, hGxy_extn⟩ :=
          hEE hG₀ n k r_t hr_tP hr_tN x hx hxd hxN hxV G_x ⟨g_x, hg_xW, hg_x⟩
            hGx_gen hGx_base hGx_ext
            hcomp_rt E₀ hE₀ hE₀sub hE₀cnt
        have hq0G : q_0 ∈ G_xy := hGxy_gen.upward hrtG hq0P hq0N hr_t_q0
        have hrt'G : r_t' ∈ G_xy := hGxy_gen.upward hrtG hr_t'P hr_t'N hr_t_le
        let T_q := evalLaverNice (S.iters (n + k)).poset G_xy (apply (X (n + k)) (apply u_q δ))
        have hxy_t := concatTuple_mem_tuples (s.ground_sub c.mem_X) hx hy
        have hxy_d := distinct_concatTuple hxd hyd hxy
        have hxy_a := avoids_concatTuple hxN hyN
        obtain ⟨hTqP, hTqS⟩ := evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
          hU0N hXN (fun j ↦ hEmbN 0 j) hemb_appN h0N hG₀ heq_u heq_uN hxy_t hxy_d hxy_a
          hGxy_gen hGxy_base hGxy_ext0 hGxy_m
        have hs_s_Tq : s_s ∈ T_q := mem_evalLaverNice.mpr ⟨hs_s_fs, r_t', hrt'G, hpair_s⟩
        have hsq_eq : apply m (Capture.Trace.unpack (apply u_q δ)).1 = s_q := by
          rw [heq_eq, Capture.Trace.unpack_pair]
        obtain ⟨hle_q, hst_q⟩ := hTqS.cone hTqP hs_s_Tq (hsq_eq.symm ▸ hsq_sub_s_s)
        obtain ⟨hT'P, _⟩ := hst_s.inter (hK.subset hTsK) hst_q (F₀.le_iff.mp hle_q).1
        have hT'_sub_T0 : T_s ∩ laverSubtree T_q s_s ⊆ T_0 := fun _ hz ↦
          (F₀.le_iff.mp hle_0).2.2 (ZFSet.mem_inter.mp hz).1
        have hT'_sub_Tq : T_s ∩ laverSubtree T_q s_s ⊆ T_q := fun _ hz ↦
          laverSubtree_subset _ _ (ZFSet.mem_inter.mp hz).2
        obtain ⟨g_xy, hg_xyW, hg_xy⟩ := hGxy_m
        have hg_xy_pow : g_xy ∈ powersetIn W₀ (S.iters (n + k)).poset.P :=
          (mem_powersetIn (hsub_M (S.iters (n + k)).poset.P_mem)).mpr
            ⟨hg_xyW, fun p hp ↦ (hGxy_gen.subset p ((hg_xy p).mpr hp)).1⟩
        have hyW : y ∈ tuples W₀ c.X (zfNat k) := by
          rwa [tuples_eq_of_sub_ext hsub_M (s.ground_sub c.mem_X) k]
        exact hBad _ hT'P hT'_sub_T0
          ⟨g_xy, hg_xy_pow, y, hyW, hyd, hyE, hyN, hyV, hxy,
            fun p hp ↦ hGxy_gen.subset p ((hg_xy p).mpr hp),
            (hg_xy _).mp hGxy_gen.one_mem,
            fun p hp p' hp' hN' hle ↦ (hg_xy _).mp (hGxy_gen.upward ((hg_xy p).mpr hp) hp' hN' hle),
            fun p hp p' hp' ↦ by
              obtain ⟨r, hr, h1, h2⟩ := hGxy_gen.directed ((hg_xy p).mpr hp) ((hg_xy p').mpr hp')
              exact ⟨r, (hg_xy r).mp hr, h1, h2⟩,
            fun D hDN hDd ↦ by
              obtain ⟨p, hp, hD⟩ := hGxy_gen.meets_dense D hDN hDd
              exact ⟨p, (hg_xy p).mp hp, hD⟩,
            fun a ha haN ↦ by rw [← hg_xy]; exact hGxy_base a ha haN,
            fun p hp hpN ↦ by
              rw [← hg_0 p]
              exact (hGxy_ext0 p hp hpN).trans (exists_congr fun r ↦ by
                have aux_l : ∀ {j₁ j₂ : ℕ} (_ : j₁ = j₂),
                    (S.iters j₁).poset.Le r (apply (S.emb 0 (n + k)).fn p) ↔
                    (S.iters j₂).poset.Le r (apply (S.emb 0 (n + k)).fn p) := by
                  rintro _ _ rfl; exact Iff.rfl
                exact ⟨fun ⟨h1, h2⟩ ↦ ⟨(hg_xy r).mp h1, (aux_l (Nat.zero_add (n + k))).mp h2⟩,
                 fun ⟨h1, h2⟩ ↦ ⟨(hg_xy r).mpr h1, (aux_l (Nat.zero_add (n + k))).mpr h2⟩⟩),
            fun p hp hpN ↦ by
              rw [← hg_x p]; exact (hGxy_extn p hp hpN).trans (exists_congr fun r ↦
                ⟨fun ⟨h1, h2⟩ ↦ ⟨(hg_xy r).mp h1, h2⟩,
                 fun ⟨h1, h2⟩ ↦ ⟨(hg_xy r).mpr h1, h2⟩⟩),
            (hg_xy _).mp hq0G,
            fun t ht ↦ let ⟨htf, r, hr, hp⟩ := mem_evalLaverNice.mp (hT'_sub_Tq ht)
              ⟨htf, r, (hg_xy r).mp hr, hp⟩⟩
      · -- Contradict `hinc_all` using `hcomp_q` on `r_1' ∈ G_x'` with `s_s ⊆ stem(r_1'.2 δ)`.
        obtain ⟨b_1, v_1, hbv1G', hδv1, idx_1, hidx_1, ξ_1, hξ_1, happ1, hφ1⟩ :=
          elem_hit_stem_prop mp hδ hres L htest_iff hmN hiterP'N hGx' hs_s_fs hs_s_N
        have hbv1P' := (hGx'.subset _ hbv1G').1
        have hbv1_in_c : ZFSet.pair b_1 v_1 ∈ coupleFanFilter S S' X n N G_x K :=
          hGx'_eq ▸ hbv1G'
        have hT1K : evalLaverNice (S.iters n).poset G_x (apply (X n) (apply v_1 δ)) ∈ K := by
          obtain ⟨_, _, a1, u1, heq1, _, h1k⟩ := hbv1_in_c
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
          exact h1k hδv1
        have hT1S := (evalLaverNice_mem_fanPoset mp R hpow_P0 L hUn hfam hU_eq hLim hLift
          hU0N hXN (fun j ↦ hEmbN 0 j) hemb_appN h0N hG₀
          (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp hbv1P').2).sub
            (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hbv1P').2).fn hδv1))).2
          (elemSubmodel_apply_mem_h hθM hθReg hEl (pair_mem_N_coords mp (hGx'.subset _ hbv1G').2).2
            hδN)
          hx hxd hxN hGx_gen hGx_base hGx_ext ⟨g_x, hg_xW, hg_x⟩).2
        have hst1_eq : apply m (Capture.Trace.unpack (apply v_1 δ)).1 = apply m idx_1 := by
          rw [happ1, Capture.Trace.unpack_pair]
        have hs_s_sub_t1 : s_s ⊆ apply m idx_1 := by
          rcases hφ1 with h | ⟨hn1, hn2⟩
          · exact h
          · obtain ⟨T_c, hTcK, hlc1, hlc2⟩ := hK.directed hTsK hT1K
            obtain ⟨s_c, hs_c⟩ := (F₀.mem_poset.mp (hK.subset hTcK)).2
            have hc_seq := (F₀.mem_poset.mp (hK.subset hTcK)).1.2.1 hs_c.1
            have h1 := hs_c.mono hlc1 hst_s
            have h2 := hs_c.mono hlc2 (by rwa [hst1_eq] at hT1S)
            have ht1_fs := (L n).numbering.stem_at idx_1
            obtain ⟨d₁, hd₁⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega hs_s_fs)
            obtain ⟨d₂, hd₂⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht1_fs)
            rcases le_total d₁ d₂ with hle | hge
            · exact (hn1 fun z hz ↦ by
                obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs_s_fs).1 hz)
                have hi2 : i ∈ dom (apply m idx_1) := by
                  rw [hd₂]; rw [hd₁] at hi; exact zfNat_subset_iff.mpr hle hi
                have hy := (apply_eq_of_mem (finSeqs_isFunction hc_seq) (h1 hz)).symm.trans
                  (apply_eq_of_mem (finSeqs_isFunction hc_seq)
                    (h2 (pair_apply_mem (finSeqs_isFunction ht1_fs) hi2)))
                rw [hy]; exact pair_apply_mem (finSeqs_isFunction ht1_fs) hi2).elim
            · exact (hn2 fun z hz ↦ by
                obtain ⟨i, hi, y, _, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom ht1_fs).1 hz)
                have hi1 : i ∈ dom s_s := by
                  rw [hd₁]; rw [hd₂] at hi; exact zfNat_subset_iff.mpr hge hi
                have hy := (apply_eq_of_mem (finSeqs_isFunction hc_seq) (h2 hz)).symm.trans
                  (apply_eq_of_mem (finSeqs_isFunction hc_seq)
                    (h1 (pair_apply_mem (finSeqs_isFunction hs_s_fs) hi1)))
                rw [hy]; exact pair_apply_mem (finSeqs_isFunction hs_s_fs) hi1).elim
        -- Intersect `(b_1, v_1)` and `r_1` in `G_x'`, apply `hcomp_q`,
        -- getting `r_t ∈ B_s` compatible with `emb r_1`.
        have hr1_subP' : r_1 ∈ (S'.iters n).poset.P := by
          obtain ⟨a_r, ha_r, u_r, hu_r, rfl⟩ := ZFSet.mem_prod.mp (hGx_gen.subset _ hr1G).1
          exact ZFSet.pair_mem_prod.mpr ⟨ha_r, mem_pool.mpr ((mem_pool.mp hu_r).mono
            fun _ h ↦ ZFSet.mem_insert_of_mem _ h)⟩
        obtain ⟨r_2, hr2G', hr2_1, hr2_b1⟩ := hGx'.directed hr1G.2 hbv1G'
        obtain ⟨w_f, hwfP', hwf_r2, hwf_q⟩ := hcomp_q r_2 hr2G'
        obtain ⟨c_w, hc_w, v_w, hv_w, rfl⟩ := ZFSet.mem_prod.mp hwfP'
        obtain ⟨a_2, ha_2, u_2, hu_2, hr2_eq⟩ := ZFSet.mem_prod.mp (hGx'.subset _ hr2G').1
        have hr2P' : ZFSet.pair a_2 u_2 ∈ (S'.iters n).poset.P := hr2_eq ▸ (hGx'.subset _ hr2G').1
        obtain ⟨a_2', u_2', hpe1, hpe2, hδ_eq2⟩ := hemb_fst n k a_2 ha_2 u_2 hu_2 hr2P'
        have hδu2 : δ ∈ dom u_2 := ((S'.iters n).le_iff.mp (hr2_eq ▸ hr2_b1)).2.2.2.2.2.1 hδv1
        have hδu2' : δ ∈ dom u_2' := hδ_eq2.mpr hδu2
        have hδvw : δ ∈ dom v_w := ((S'.iters (n + k)).le_iff.mp hwf_q).2.2.2.2.2.1 hδq
        have hvwr := restrict_lt_mem_pool hv_w (S.iters (n + k)).mem
        have hw_resP : ZFSet.pair c_w (restrict v_w δ) ∈ (S.iters (n + k)).poset.P :=
          ZFSet.pair_mem_prod.mpr ⟨hc_w, hvwr⟩
        have hw_le_q0 := pair_le_res_fan (hres (n + k)) hwf_q
        have hw_le_emb_r1 : (S.iters (n + k)).poset.Le (ZFSet.pair c_w (restrict v_w δ))
            (apply (S.emb n k).fn r_1) := by
          have h1 := (S'.iters (n + k)).poset.le_trans hwf_r2
            ((S'.emb n k).mono _ (hGx'.subset _ hr2G').1 _ hr1_subP' hr2_1)
          obtain ⟨a_r, ha_r, u_r, hu_r, hr1_eq⟩ := ZFSet.mem_prod.mp (hGx_gen.subset _ hr1G).1
          have hu_r' : u_r ∈ s.base.pool (insert δ δ) :=
            mem_pool.mpr ((mem_pool.mp hu_r).mono fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
          obtain ⟨a_r', u_r', hre1, hre2, _⟩ := hemb_fst n k a_r ha_r u_r hu_r'
            (ZFSet.pair_mem_prod.mpr ⟨ha_r, hu_r'⟩)
          rw [restrict_self_pool_ff hu_r] at hre2
          have h1' : (S'.iters (n + k)).poset.Le (ZFSet.pair c_w v_w) (ZFSet.pair a_r' u_r') := by
            rw [← hre1, ← hr1_eq]; exact h1
          have hle := pair_le_res_fan (hres (n + k)) h1'
          rwa [hre2, ← hr1_eq] at hle
        obtain ⟨G_full, hGf, hwfG⟩ := exists_generic s.middle (S.iters (n + k)).poset hw_resP
        have hGf_n := normFilter_generic hGf
        have hevw := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hv_w).sub
          (pair_apply_mem (mem_pool.mp hv_w).fn hδvw))).2
        obtain ⟨idx_w, hidx_w, ξ_w, hξ_w, hevw_eq⟩ := ZFSet.mem_prod.mp hevw
        have hTw_sub_q := fan_sub_of_pairTest L htest_iff (n + k) hGf hc_w hvwr hevw heq_u hwfG
          (((S'.iters (n + k)).le_iff.mp hwf_q).2.2.2.2.2.2 δ hδq)
        have hpair2' : ZFSet.pair a_2' u_2' ∈ (S'.iters (n + k)).poset.P := by
          rw [← hpe1]; exact (S'.emb n k).apply_mem_P hr2P'
        have hu2'p := (ZFSet.pair_mem_prod.mp hpair2').2
        have heu2' := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu2'p).sub
          (pair_apply_mem (mem_pool.mp hu2'p).fn hδu2'))).2
        have hwf_r2' : (S'.iters (n + k)).poset.Le (ZFSet.pair c_w v_w) (ZFSet.pair a_2' u_2') := by
          rw [← hpe1, ← hr2_eq]; exact hwf_r2
        have hTw_sub_u2' := fan_sub_of_pairTest L htest_iff (n + k) hGf hc_w hvwr hevw heu2' hwfG
          (((S'.iters (n + k)).le_iff.mp hwf_r2').2.2.2.2.2.2 δ hδu2')
        rw [hval_emb n k a_2 ha_2 u_2 hu_2 hr2P' hδu2 a_2' u_2' hpe1 G_full hGf] at hTw_sub_u2'
        have hGnf := (S.emb n k).preimage_isGeneric hGf
        have heu2 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu_2).sub
          (pair_apply_mem (mem_pool.mp hu_2).fn hδu2))).2
        have hev1 := (ZFSet.pair_mem_prod.mp ((mem_pool.mp (ZFSet.pair_mem_prod.mp hbv1P').2).sub
          (pair_apply_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hbv1P').2).fn hδv1))).2
        have hbu2G : ZFSet.pair a_2 (restrict u_2 δ) ∈ (S.emb n k).preimage G_full := by
          refine ⟨ZFSet.pair_mem_prod.mpr ⟨ha_2, restrict_lt_mem_pool hu_2 (S.iters n).mem⟩, ?_⟩
          have hwf_r2_au : (S'.iters (n + k)).poset.Le (ZFSet.pair c_w v_w)
              (apply (S'.emb n k).fn (ZFSet.pair a_2 u_2)) := by
            rw [← hr2_eq]; exact hwf_r2
          have := pair_le_res_fan (hres (n + k)) (by rw [hpe1] at hwf_r2_au; exact hwf_r2_au)
          rw [hpe2] at this
          exact hGf.upward hwfG ((S.emb n k).apply_mem_P
            (ZFSet.pair_mem_prod.mpr ⟨ha_2, restrict_lt_mem_pool hu_2 (S.iters n).mem⟩)) this
        have hTu2_sub_v1 := fan_sub_of_pairTest L htest_iff n hGnf ha_2
          (restrict_lt_mem_pool hu_2 (S.iters n).mem) heu2 hev1 hbu2G
          (((S'.iters n).le_iff.mp (hr2_eq ▸ hr2_b1)).2.2.2.2.2.2 δ hδv1)
        obtain ⟨hTwP, hTwS⟩ := (L (n + k)).tree hGf_n hidx_w hξ_w
        rw [← hevw_eq] at hTwP hTwS
        obtain ⟨hTv1P, hTv1S⟩ := (L n).tree (normFilter_generic hGnf)
          (omega_subset_aleph1In hidx_1) hξ_1
        have hTw_laver := (((L (n + k)).fan.system hGf_n).mem_poset.mp hTwP).1
        have hTv1_laver := (((L n).fan.system (normFilter_generic hGnf)).mem_poset.mp hTv1P).1
        have ht1_sub_tw : apply m idx_1 ⊆ apply m idx_w :=
          (hTwS.laver hTw_laver.2.1).subset_of_tree_subset hTv1_laver.2.1
            (fun _ hz ↦ by rw [← happ1]; exact hTu2_sub_v1 (hTw_sub_u2' hz))
            (hTv1S.laver hTv1_laver.2.1)
        have hs_s_in_q : s_s ∈
            val (normFilter (S.iters (n + k)).poset G_full) (apply (X (n + k)) (apply u_q δ)) :=
          (((L (n + k)).fan.system hGf_n).mem_poset.mp
            ((L (n + k)).condition hGf_n heq_u)).1.prefix_mem (hTw_sub_q hTwS.1) hs_s_fs
            (hs_s_sub_t1.trans ht1_sub_tw)
        rw [← evalLaverNice_eq_val hGf (apply_mem_codomain (L (n + k)).indexes.1 heq_u)]
          at hs_s_in_q
        obtain ⟨_, r_t, hrtGf, hpair_rt⟩ := mem_evalLaverNice.mp hs_s_in_q
        obtain ⟨z_c, hz_cG, hzc_rt, hzc_w⟩ := hGf.directed hrtGf hwfG
        have hz_cB : z_c ∈ B_s := ZFSet.mem_sep.mpr ⟨hGf.subset hz_cG,
          (S.iters (n + k)).poset.le_trans hzc_w hw_le_q0,
          r_t, hGf.subset hrtGf, hzc_rt, hpair_rt⟩
        exact hinc_all z_c hz_cB ⟨z_c, hGf.subset hz_cG,
          (S.iters (n + k)).poset.le_trans hzc_w hw_le_emb_r1,
          (S.iters (n + k)).poset.le_refl z_c (hGf.subset hz_cG)⟩
  · -- Easy case: `δ ∉ dom u_q`!
    have hu_q0 : u_q ∈ s.base.pool δ := mem_pool_of_not_dom hu_q hδq
    have hq0_eq : q_0 = ZFSet.pair a_q u_q := by
      change ZFSet.pair a_q (restrict u_q δ) = ZFSet.pair a_q u_q
      rw [restrict_self_pool_ff hu_q0]
    obtain ⟨y, hy, hyd, hyE, hyN, hyV, hxy, G_xy, hGxy_m, hGxy_gen, hGxy_base,
      hGxy_ext0, hq0G, hGxy_extn⟩ :=
      hEE hG₀ n k q_0 hq0P hq0N x hx hxd hxN hxV G_x hGx_m hGx_gen hGx_base hGx_ext
        hcomp_q0 E₀ hE₀ hE₀sub hE₀cnt
    exact hfinish hy hyd hyE hyN hyV hxy hGxy_m hGxy_gen hGxy_base hGxy_ext0 hGxy_extn hq0G
      fun h ↦ (hδq h).elim

set_option linter.longDeclaration false in
/-- Combined Statements 2 & 3 preservation across a Case 1 Laver-fan (`L`) step, with `V₀' = V₀`
(no `hTrace` hypothesis, no `huniq` hypothesis). -/
theorem hasIndExt_fan_step {S : RemapStageData s c P_tag δ}
    {S' : RemapStageData s c P_tag (insert δ δ)}
    {params params' : ZFSet.{u}}
    (R : TowerRO S)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (S.books j) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (S.iters j).poset) m (U j) (X j) true)
    (hUn : ∀ j, Name (roPoset (S.iters j).poset) (U_ro j))
    (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G,
      IsFamily (s.middle.extend (roPoset (S.iters j).poset) hG).carrier (val G (U_ro j)))
    (hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (S.iters j).poset G,
      val (normFilter (S.iters j).poset G) (U j) =
        val (roFilter (S.iters j).poset G) (U_ro j))
    (hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters j).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k))
    (hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (S.iters j).poset G₁,
      let G₀ := (S.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (S.iters 0).poset G₀ := (S.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (S.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (S.iters j).poset hG₁).carrier
          (val (roFilter (S.iters j).poset G₁) (iterZName S j))
          (pairOfUltraFam (s.middle.extend (S.iters 0).poset hG₀).carrier
            c.X (val (roFilter (S.iters 0).poset G₀) (U_ro 0)) j) j)
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (S.iters (n + k)).poset) G₁,
        projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName S (n + k)))
        LargeTransfer (s.middle.extend (roPoset (S.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (S.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
      TraceCCC (s.middle.extend (S.iters 0).poset hG₀).carrier c.X)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters j).poset).P
            (normPoset (S.iters j).poset).le (X j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (S.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (S.iters (n + k)).poset G,
        val (normFilter (S.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (X n) (apply u δ)))
    (hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      ModelParams S params gm ∧
      m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
      (∀ j, X j ∈ gm.middleSubmodel) ∧
      (∀ n k, (S.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ j, ∀ p ∈ (S.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (S.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel))
    (hIE : HasIndExt S params θ) :
    HasIndExt S' params' θ := by
  intro gm mp' G₀' hG₀'
  obtain ⟨mp, hmN, hU0N, hUN0, hXN, hEmbN, hemb_appN, hpair_emb_N⟩ := hmp_prev gm mp'
  let G₀ : Set ZFSet.{u} := { p | p ∈ (S.iters 0).poset.P ∧ p ∈ G₀' }
  have hG₀ : IsGeneric (S.iters 0).poset G₀ :=
    (pair_succ_proj_generic (S.iters 0) (S'.iters 0) (hres 0) hG₀').1
  obtain ⟨V₀, hV₀M, hV₀sub, hV₀cnt, hIG, hEE⟩ := hIE gm mp G₀ hG₀
  have h1P'N : ∀ j, (S'.iters j).poset.one ∈ gm.middleSubmodel := fun j ↦ iter_one_mem_elem mp' j
  refine ⟨V₀, hV₀M, hV₀sub, hV₀cnt,
    indGenAt_fan_step mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift hnonpos_g htr hTr₀
      htest_iff hemb_fst hval_emb S'.cccs hmN hU0N hUN0 hXN mp'.iterP_mem mp'.iterLe_mem h1P'N
      (fun j ↦ hEmbN 0 j) hemb_appN (hpair_emb_N 0) hG₀' (fun _ ↦ hIG),
    elemExtAt_fan_step mp R hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift hnonpos_g htr hTr₀
      htest_iff hemb_fst hval_emb S'.cccs hmN hU0N hUN0 hXN mp'.iterP_mem mp'.iterLe_mem h1P'N
      hEmbN hemb_appN hpair_emb_N hG₀' hV₀M (fun _ ↦ hIG) (fun _ ↦ hEE)⟩

set_option linter.longDeclaration false in
/-- Complete Case 1 Laver-fan (`L`) successor step on `IndExtState`, preserving `TowerRO`,
`HasPosExt`, `Sections`, `LocalizesIn`, and `HasIndExt` with the same countable forbidden set
`V₀' = V₀` (requiring `hpow_P0`, with no `hTrace` and no `huniq` hypothesis). -/
@[nolint defsWithUnderscore]
def IndExtState.step_fan {s : WideSource.{u}} {c : Construction s.ground.carrier}
    {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}
    (st : IndExtState s c P_tag δ θ)
    (S' : RemapStageData s c P_tag (insert δ δ))
    (params' : ZFSet.{u}) (hparams' : params' ∈ s.middle.carrier)
    (hpow_P0 : TransitiveModel.powersetIn s.middle.carrier (st.stage.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hδ : δ ∈ s.base.κ)
    (hres : ∀ j, restrict (S'.books j) δ = restrict (st.stage.books j) δ)
    {m : ZFSet.{u}} {U U_ro X : ℕ → ZFSet.{u}}
    (L : ∀ j, CaptureIteration.Table (normPoset (st.stage.iters j).poset) m (U j) (X j) true)
    (hUn : ∀ j, Name (roPoset (st.stage.iters j).poset) (U_ro j))
    (hfam : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G,
      IsFamily (s.middle.extend (roPoset (st.stage.iters j).poset) hG).carrier (val G (U_ro j)))
    (hU_eq : ∀ j, ∀ G, ∀ _hG : IsGeneric (st.stage.iters j).poset G,
      val (normFilter (st.stage.iters j).poset G) (U j) =
        val (roFilter (st.stage.iters j).poset G) (U_ro j))
    (hLim : ∀ j, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters j).poset) G, ∀ k : ℕ,
      CaptureRank.Limits (familySystem ((hUn j).value hG) (hfam j G hG)) c.X (zfNat k))
    (hLift : ∀ j, 0 < j → ∀ G₁, ∀ hG₁ : IsGeneric (st.stage.iters j).poset G₁,
      let G₀ := (st.stage.emb 0 j).preimage G₁
      let hG₀ : IsGeneric (st.stage.iters 0).poset G₀ := (st.stage.emb 0 j).preimage_isGeneric
        (by simpa [Nat.zero_add] using hG₁)
      val (roFilter (st.stage.iters j).poset G₁) (U_ro j) =
        familyLift (s.middle.extend (st.stage.iters j).poset hG₁).carrier
          (val (roFilter (st.stage.iters j).poset G₁) (iterZName st.stage j))
          (pairOfUltraFam (s.middle.extend (st.stage.iters 0).poset hG₀).carrier
            c.X (val (roFilter (st.stage.iters 0).poset G₀) (U_ro 0)) j) j)
    (hnonpos_g : ∀ n k, ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G₁,
        projImage (roPoset (st.stage.iters n).poset) (roProjGraph (st.stage.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName st.stage (n + k)))
        ∀ C' D', C' ∈ (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier →
          HasEval (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier c.X
            (zfNat k) C' D' →
          ¬ Positive (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier c.X
            (zfNat k) D' →
          ¬ evalCodeOn
            (s.middle.extend (roPoset (st.stage.iters (n + k)).poset) hG₁).carrier k C' y)
    (htr : ∀ n k, 0 < k → ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (st.stage.iters n).poset) G₀,
      ∀ G₁, ∀ hG₁ : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G₁,
        projImage (roPoset (st.stage.iters n).poset) (roProjGraph (st.stage.emb n k)) G₁ = G₀ →
        let y := dropFirst n k (val G₁ (iterZName st.stage (n + k)))
        LargeTransfer (s.middle.extend (roPoset (st.stage.iters n).poset) hG₀).carrier
          (s.middle.extend (roPoset (st.stage.iters (n + k)).poset) hG₁).carrier
          (familySystem ((hUn n).value hG₀) (hfam n G₀ hG₀))
          (familySystem ((hUn (n + k)).value hG₁) (hfam (n + k) G₁ hG₁))
          c.X y k)
    (hext : ∀ n k, ∀ G, ∀ hG : IsGeneric (roPoset (st.stage.iters (n + k)).poset) G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
      ∀ A ∈ powersetIn
        (s.middle.extend (roPoset (st.stage.iters n).poset)
          ((roCompleteEmbed (st.stage.emb n k)).preimage_isGeneric hG)).carrier
        ZFSet.omega.{u},
        A ∈ fanAt (val ((roCompleteEmbed (st.stage.emb n k)).preimage G) (U_ro n)) t ↔
        A ∈ fanAt (val G (U_ro (n + k))) t)
    (htest_iff : ∀ j, ∀ a ∈ (extraZeroLift s c j).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books j) δ a u e e' ↔
        ZFSet.pair (normElem (st.stage.iters j).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (st.stage.iters j).poset).P
            (normPoset (st.stage.iters j).poset).le (X j) true)
    (hemb_fst : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      ∃ a' u',
        apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' ∧
        ZFSet.pair a' (restrict u' δ) = apply (st.stage.emb n k).fn (ZFSet.pair a (restrict u δ)) ∧
        (δ ∈ dom u' ↔ δ ∈ dom u))
    (hval_emb : ∀ n k, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool (insert δ δ),
      ZFSet.pair a u ∈ (S'.iters n).poset.P → δ ∈ dom u →
      ∀ a' u', apply (S'.emb n k).fn (ZFSet.pair a u) = ZFSet.pair a' u' →
      ∀ G, ∀ _hG : IsGeneric (st.stage.iters (n + k)).poset G,
        val (normFilter (st.stage.iters (n + k)).poset G) (apply (X (n + k)) (apply u' δ)) =
        val (normFilter (st.stage.iters n).poset ((st.stage.emb n k).preimage G))
          (apply (X n) (apply u δ)))
    (hTr₀ : ∀ G₀, ∀ hG₀ : IsGeneric (st.stage.iters 0).poset G₀,
      TraceCCC (s.middle.extend (st.stage.iters 0).poset hG₀).carrier c.X)
    (hlists : ∀ G, ∀ hG : IsGeneric (st.stage.iters 0).poset G,
      ∀ t ∈ finSeqs ZFSet.omega.{u},
        HasLists (widths s.middle.carrier) (Bound s.middle.carrier)
          (s.middle.extend (normPoset (st.stage.iters 0).poset) (normFilter_generic hG)).carrier
          (((L 0).fan.system (normFilter_generic hG)).fan t))
    (hmp_prev : ∀ (gm : GoodCutModel s θ), ModelParams S' params' gm →
      ModelParams st.stage st.params gm ∧
      m ∈ gm.middleSubmodel ∧ U_ro 0 ∈ gm.middleSubmodel ∧ U 0 ∈ gm.middleSubmodel ∧
      (∀ j, X j ∈ gm.middleSubmodel) ∧
      (∀ n k, (st.stage.emb n k).fn ∈ gm.middleSubmodel) ∧
      (∀ j, ∀ p ∈ (st.stage.iters 0).poset.P, p ∈ gm.middleSubmodel →
        apply (st.stage.emb 0 j).fn p ∈ gm.middleSubmodel) ∧
      (∀ n k, ∀ p ∈ (S'.iters n).poset.P, p ∈ gm.middleSubmodel →
        apply (S'.emb n k).fn p ∈ gm.middleSubmodel)) :
    IndExtState s c P_tag (insert δ δ) θ where
  stage := S'
  params := params'
  params_mem := hparams'
  towerRO := towerRO_case1_fan_step S' st.towerRO hδ hres L hUn hfam hU_eq hLim hnonpos_g htr
    hext htest_iff hemb_fst hval_emb
  hasPosExt := fun _ hG' ↦ hasPosExt_fan_step hδ hres L htest_iff hTr₀
    (fun _ hG k ↦ fan_limits_of_ro (L 0) (hUn 0) (hfam 0) (hU_eq 0) (hLim 0) hG k)
    st.hasPosExt hG'
  sections := fun _ hG' ↦ sections_fan_step hδ hres L htest_iff hTr₀
    (fun _ hG k ↦ fan_limits_of_ro (L 0) (hUn 0) (hfam 0) (hU_eq 0) (hLim 0) hG k)
    st.sections hG'
  localizes := fun _ hG' ↦ localizes_fan_step hδ hres L htest_iff st.localizes hlists hG'
  ind_ext := hasIndExt_fan_step st.towerRO hpow_P0 hδ hres L hUn hfam hU_eq hLim hLift hnonpos_g
    htr hTr₀ htest_iff hemb_fst hval_emb hmp_prev st.ind_ext

end TopologyByExample.Forcing.CaptureWideModels
