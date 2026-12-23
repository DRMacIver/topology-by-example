/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FullZero
public import TopologyByExample.Forcing.CaptureTheta.SacksReal
public import TopologyByExample.Forcing.CaptureTheta.TupleTree

/-!
# `TupleTower.zero'`: the base extra-vertex tower over `J^n`

For any construction `c : Construction M.carrier`, we upgrade
`FullThetaTower.zero' c` to `TupleTower M c.X` using the canonical generic
Sacks tuple names `sacksTupleName c n` from `CaptureTheta/SacksReal.lean`
and the semantic Borel reading `Matches` from `CaptureTheta/FullZero.lean`:

1. `eq_of_inTreeBody_of_bitForced`: any Cantor real in `[apply p i]` has bit
   `b` at `j` whenever `bitForced p i j b`.
2. `ensures_fiberSlice_of_ensures`: `Ensures q B` implies
   `Ensures (dropLast n q) (fiberSlice B y)` for every late `y` on
   `dropFirst n k q`.
3. `not_ensures_both`, `not_ensures_comp_of_matches`, `not_ensures_neg_same`:
   soundness and uniqueness of `Matches` against `Ensures`.
4. `sacks_eval_iff_ensures`: transfinite induction on ordinal rank `β ≤ α`
   connecting `Ensures q B` / `Ensures q (X^(n+k) \ B)` to membership of
   `dropFirst n k (val G₁ (sacksTupleName c (n + k)))` in the evaluation of
   `val G₀ C_name` on Cantor space.
5. `TupleTower.zero' c`: complete `TupleTower M c.X` instance.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBorelStep

variable {M : CTM.{u}} {c : Construction M.carrier}
  {n k : ℕ} {p q r s x y B B' C_name E_name r_name α : ZFSet.{u}}

/-! ### Bit forcing, fiber slices, and soundness of `Matches` -/

/-- Any Cantor real in `[apply p i]` satisfies `apply x j = b` whenever
`bitForced p i j b` holds. -/
theorem eq_of_inTreeBody_of_bitForced {V : Set ZFSet.{u}} [TransitiveModel V]
    {i j b : ZFSet.{u}} (hx : x ∈ cantorRealsIn V) (hbody : InTreeBody x (apply p i))
    (hj : j ∈ ZFSet.omega.{u}) (hbf : bitForced p i j b) : apply x j = b := by
  obtain ⟨jn, rfl⟩ := mem_omega_iff.mp hj
  have hxf := (mem_cantorRealsIn.mp hx).2
  have hres_func : ZFSet.IsFunc (zfNat (jn + 1)) (zfNat.{u} 2) (restrict x (zfNat (jn + 1))) :=
    ⟨fun z hz ↦ by
        obtain ⟨hzm, a, ha, y, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨ha, (ZFSet.pair_mem_prod.mp (hxf.1 hzm)).2⟩,
      fun a ha ↦ by
        obtain ⟨an, han, rfl⟩ := mem_zfNat_nat_iff.mp ha
        obtain ⟨y, hy, huniq⟩ := hxf.2 (zfNat an) (zfNat_mem_omega an)
        exact ⟨y, pair_mem_restrict.mpr ⟨hy, ha⟩,
          fun y' hy' ↦ huniq y' (pair_mem_restrict.mp hy').1⟩⟩
  have hres_rnd : restrict x (zfNat (jn + 1)) ∈ rndBinSeqs :=
    mem_finSeqs.mpr ⟨zfNat (jn + 1), zfNat_mem_omega (jn + 1), hres_func⟩
  have hmem := hbody (restrict x (zfNat (jn + 1))) hres_rnd (fun _ hz ↦ (mem_restrict.mp hz).1)
  have hval_b' : apply x (zfNat jn) ∈ zfNat.{u} 2 :=
    apply_mem_codomain hxf (zfNat_mem_omega jn)
  have hpair_res : ZFSet.pair (zfNat jn) (apply x (zfNat jn)) ∈ restrict x (zfNat (jn + 1)) :=
    pair_mem_restrict.mpr ⟨graph hxf (zfNat_mem_omega jn),
      mem_zfNat_nat_iff.mpr ⟨jn, Nat.lt_succ_self jn, rfl⟩⟩
  exact hbf (restrict x (zfNat (jn + 1))) hmem (apply x (zfNat jn)) hval_b' hpair_res

/-- If `q` ensures `B` at stage `α₀` and `y` is a late `k`-tuple at stage `α₀`
lying on `dropFirst n k q`, then `dropLast n q` ensures `fiberSlice c n k B y`. -/
theorem ensures_fiberSlice_of_ensures
    {α₀ : ZFSet.{u}} (hq : q ∈ (extraZero c (n + k)).P)
    (hyL : Late c (zfNat k) α₀ y)
    (hy_on : On (zfNat k) y (dropFirst n k q))
    (hE : ∀ t, Late c (zfNat (n + k)) α₀ t → On (zfNat (n + k)) t q → t ∈ B)
    (hα₀ : α₀ ∈ aleph1In M.carrier) :
    Ensures c (zfNat n) (dropLast n q) (fiberSlice c n k B y) := by
  have hX := c.mem_X
  have hk_w := zfNat_mem_omega.{u} k
  have hk_m : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hk_w
  have hTk : tuples M.carrier c.X (zfNat k) ∈ M.carrier := tuples_mem _ hX _ hk_m
  have hqf := c.forest.mem_power.mp hq
  have hy_ran_m : ran y ∈ M.carrier := ran_mem (TransitiveModel.trans hTk hyL.1)
  have hy_ran_s : ran y ⊆ c.X := fun z hz ↦ by
    obtain ⟨i, hi⟩ := mem_ran.mp hz
    exact (ZFSet.pair_mem_prod.mp (((mem_tuples hX hk_w).mp hyL.1).1 hi)).2
  have hy_ran_c : IsCountableIn M.carrier (ran y) :=
    countable_range hk_m (isCountableIn_of_subset hk_m omega_mem
      (fun _ hi ↦ by obtain ⟨j, rfl⟩ := index_cases hi; exact zfNat_mem_omega j.val)
      isCountableIn_omega) (TransitiveModel.trans hTk hyL.1)
      ((mem_tuples hX hk_w).mp hyL.1)
  obtain ⟨γ, hγ, hγ_cov⟩ := c.bound hy_ran_m hy_ran_c hy_ran_s
  obtain ⟨δ, hδ, h1, h2⟩ := higher hα₀ hγ
  refine ⟨δ, hδ, fun x hxL hx_on ↦ mem_fiberSlice.mpr ⟨hxL.1, hE (concatTuple n k x y) ?_ ?_⟩⟩
  · refine ⟨concatTuple_mem_tuples hX hxL.1 hyL.1, ?_, ?_⟩
    · intro i hi j hj hij
      obtain ⟨i, rfl⟩ := index_cases hi
      obtain ⟨j, rfl⟩ := index_cases hj
      have hval (m : Fin (n + k)) :
          apply (concatTuple n k x y) (zfNat m.val) =
            if m.val < n then apply x (zfNat m.val)
            else apply y (zfNat (m.val - n)) :=
        tuple_apply (f := fun s : Fin (n + k) ↦
          if s.val < n then apply x (zfNat s.val)
          else apply y (zfNat (s.val - n))) m
      rw [hval i, hval j] at hij
      split_ifs at hij with hi' hj' hj'
      · exact hxL.2.1 _ (index_mem ⟨i.val, hi'⟩) _ (index_mem ⟨j.val, hj'⟩) hij
      · exfalso
        have hmemR : apply x (zfNat i.val) ∈ ran y := by
          rw [hij]
          exact mem_ran.mpr ⟨zfNat (j.val - n),
            graph ((mem_tuples hX hk_w).mp hyL.1) (index_mem ⟨j.val - n, by omega⟩)⟩
        exact hxL.2.2 _ (index_mem ⟨i.val, hi'⟩) (c.old_mono (sub_stage hδ h2) (hγ_cov hmemR))
      · exfalso
        have hmemR : apply x (zfNat j.val) ∈ ran y := by
          rw [← hij]
          exact mem_ran.mpr ⟨zfNat (i.val - n),
            graph ((mem_tuples hX hk_w).mp hyL.1) (index_mem ⟨i.val - n, by omega⟩)⟩
        exact hxL.2.2 _ (index_mem ⟨j.val, hj'⟩) (c.old_mono (sub_stage hδ h2) (hγ_cov hmemR))
      · have h := hyL.2.1 _ (index_mem ⟨i.val - n, by omega⟩)
          _ (index_mem ⟨j.val - n, by omega⟩) hij
        exact congrArg zfNat (by have := zfNat_injective h; dsimp only at this; omega)
    · intro i hi
      obtain ⟨i, rfl⟩ := index_cases hi
      have hval : apply (concatTuple n k x y) (zfNat i.val) =
          if i.val < n then apply x (zfNat i.val)
          else apply y (zfNat (i.val - n)) :=
        tuple_apply (f := fun s : Fin (n + k) ↦
          if s.val < n then apply x (zfNat s.val)
          else apply y (zfNat (s.val - n))) i
      rw [hval]
      split_ifs with hi'
      · exact (hxL.earlier (sub_stage hδ h1)).2.2 _ (index_mem ⟨i.val, hi'⟩)
      · exact hyL.2.2 _ (index_mem ⟨i.val - n, by omega⟩)
  · intro i hi
    obtain ⟨i, rfl⟩ := index_cases hi
    have hval : apply (concatTuple n k x y) (zfNat i.val) =
        if i.val < n then apply x (zfNat i.val)
        else apply y (zfNat (i.val - n)) :=
      tuple_apply (f := fun s : Fin (n + k) ↦
        if s.val < n then apply x (zfNat s.val)
        else apply y (zfNat (s.val - n))) i
    rw [hval]
    split_ifs with hi'
    · have h := hx_on (zfNat i.val) (index_mem ⟨i.val, hi'⟩)
      rwa [apply_dropLast hqf (index_mem ⟨i.val, hi'⟩)] at h
    · have h := hy_on (zfNat (i.val - n)) (index_mem ⟨i.val - n, by omega⟩)
      rw [apply_dropFirst (i := ⟨i.val - n, by omega⟩)] at h
      rwa [show n + (i.val - n) = i.val by omega] at h

/-- No condition `q ∈ extraZero c m` can simultaneously ensure `A` and
`tuples M c.X m \ A`. -/
theorem not_ensures_both {m : ℕ} {A : ZFSet.{u}}
    (hq : q ∈ (extraZero c m).P)
    (h1 : Ensures c (zfNat m) q A)
    (h2 : Ensures c (zfNat m) q (neg (tuples M.carrier c.X (zfNat m)) A)) : False := by
  obtain ⟨α₁, hα₁, hE₁⟩ := h1
  obtain ⟨α₂, hα₂, hE₂⟩ := h2
  obtain ⟨δ, hδ, h1d, h2d⟩ := higher hα₁ hα₂
  obtain ⟨t, htL, hton⟩ := late_rectangle c (zfNat_mem_omega m) (c.forest.mem_power.mp hq) hδ
  have ht1 := hE₁ t (htL.earlier (sub_stage hδ h1d)) hton
  have ht2 := hE₂ t (htL.earlier (sub_stage hδ h2d)) hton
  exact (mem_neg.mp ht2).2 ht1

/-- Helper: `ForcesAt` holds at some `w ∈ H` below `p ∈ H` whenever `y ∈ apply (val H E_name) s`. -/
private theorem exists_forcesAt_of_mem_eval {P : ForcingPoset M.carrier}
    {H : Set ZFSet.{u}} (hH : IsGeneric P H)
    (hpH : p ∈ H) (hEm : E_name ∈ M.carrier) (hEN : IsName P.P E_name)
    (hsm : s ∈ M.carrier) (hym : y ∈ M.carrier)
    (hmem : ∃ A, ZFSet.pair s A ∈ val H E_name ∧ y ∈ A) :
    ∃ w ∈ P.P, P.Le w p ∧ ForcesAt P E_name w s y := by
  obtain ⟨A, hpair, hyA⟩ := hmem
  have hpM : val H E_name ∈ (M.extend P hH).carrier := ⟨E_name, hEm, hEN, rfl⟩
  have hpairM : ZFSet.pair s A ∈ (M.extend P hH).carrier := TransitiveModel.trans hpM hpair
  have hAm : A ∈ (M.extend P hH).carrier :=
    TransitiveModel.trans (TransitiveModel.trans hpairM (by
      unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨A_name, hANm, hANN, hANv⟩ := hAm
  have h1 : val H (opairName P.one (check P.one s) A_name) ∈ val H E_name := by
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, hANv]
  have h2 : val H (check P.one y) ∈ val H A_name := by
    rw [val_check hH.one_mem, hANv]; exact hyA
  obtain ⟨r₁, hr₁H, hfr₁⟩ := (truth_mem hH
    (opairName_mem P.one_mem (check_mem P.one_mem hsm) hANm)
    hEm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s) hANN) hEN).mp h1
  obtain ⟨r₂, hr₂H, hfr₂⟩ := (truth_mem hH
    (check_mem P.one_mem hym) hANm (isName_check P.one_mem_P y) hANN).mp h2
  obtain ⟨r', hr'H, hr'p, hr'1⟩ := hH.directed hpH hr₁H
  obtain ⟨w, hwH, hwr', hw2⟩ := hH.directed hr'H hr₂H
  refine ⟨w, hH.subset hwH, hwr'.trans hr'p, fun u hu huw ↦
    ⟨u, hu, P.le_refl u hu, A_name, hANm, hANN,
      ForcesMem.mono hfr₁ (huw.trans (hwr'.trans hr'1)),
      ForcesMem.mono hfr₂ (huw.trans hw2)⟩⟩

/-- Any two `Matches` readings of the same `(p, s)` cannot simultaneously be
ensured and omitted on `q` with `dropLast n q ≤ p`. -/
theorem not_ensures_comp_of_matches
    (hm₁ : Matches c n k E_name p s B) (hm₂ : Matches c n k E_name p s B')
    (hq : q ∈ (extraZero c (n + k)).P) (hqp : (extraZero c n).Le (dropLast n q) p)
    (h1 : Ensures c (zfNat (n + k)) q B)
    (h2 : Ensures c (zfNat (n + k)) q
      (neg (tuples M.carrier c.X (zfNat (n + k))) B')) : False := by
  obtain ⟨α₁, hα₁, hE₁⟩ := h1
  obtain ⟨α₂, hα₂, hE₂⟩ := h2
  obtain ⟨δ, hδ, h1d, h2d⟩ := higher hα₁ hα₂
  have hqf := c.forest.mem_power.mp hq
  obtain ⟨y, hyL, hy_on⟩ := late_rectangle c (zfNat_mem_omega k) (dropFirst_func c hqf) hδ
  have hdlP : dropLast n q ∈ (extraZero c n).P := c.forest.mem_power.mpr (dropLast_func hqf)
  have h1f := ensures_fiberSlice_of_ensures hq hyL hy_on
    (fun t ht ho ↦ hE₁ t (ht.earlier (sub_stage hδ h1d)) ho) hδ
  have h2f := ensures_fiberSlice_of_ensures hq hyL hy_on
    (fun t ht ho ↦ hE₂ t (ht.earlier (sub_stage hδ h2d)) ho) hδ
  have hf := (hm₁.2.2 y hyL.1 (dropLast n q) hdlP hqp).2 h1f
  obtain ⟨w, hwP, hwr, hwf⟩ := (hm₂.2.2 y hyL.1 (dropLast n q) hdlP hqp).1 hf
  have h2f' : Ensures c (zfNat n) w (neg (tuples M.carrier c.X (zfNat n))
      (fiberSlice c n k B' y)) :=
    (h2f.below (c.forest.le_iff.mp hwr).2.2).mono fun x hx ↦
      let ⟨hxT, hxn⟩ := mem_fiberSlice.mp hx
      mem_neg.mpr ⟨hxT, fun hxB' ↦ (mem_neg.mp hxn).2 (mem_fiberSlice.mp hxB').2⟩
  exact not_ensures_both hwP hwf h2f'

/-- If `Matches c n k E_name p s B`, `Matches c n k E_name p s₀ B₀`, and
`s` evaluates to the complement of `s₀` in all generics containing `p`, then
neither both sets nor both complements can be ensured on `q` with `dropLast n q ≤ p`. -/
theorem not_ensures_neg_same
    (hEN : IsName (extraZero c n).P E_name) (hEm : E_name ∈ M.carrier)
    (hsm : s ∈ M.carrier) {s₀ B₀ : ZFSet.{u}} (hs₀m : s₀ ∈ M.carrier)
    (hpP : p ∈ (extraZero c n).P)
    (hneg_all : ∀ H, ∀ _ : IsGeneric (extraZero c n) H, p ∈ H →
      ∀ y ∈ tuples M.carrier c.X (zfNat k),
        (∃ A, ZFSet.pair s A ∈ val H E_name ∧ y ∈ A) ↔
        ¬ (∃ A₀, ZFSet.pair s₀ A₀ ∈ val H E_name ∧ y ∈ A₀))
    (hm : Matches c n k E_name p s B) (hm₀ : Matches c n k E_name p s₀ B₀)
    (hq : q ∈ (extraZero c (n + k)).P) (hqp : (extraZero c n).Le (dropLast n q) p) :
    (Ensures c (zfNat (n + k)) q B → Ensures c (zfNat (n + k)) q B₀ → False) ∧
    (Ensures c (zfNat (n + k)) q
      (neg (tuples M.carrier c.X (zfNat (n + k))) B) →
     Ensures c (zfNat (n + k)) q
      (neg (tuples M.carrier c.X (zfNat (n + k))) B₀) → False) := by
  have hX := c.mem_X
  have hk_w := zfNat_mem_omega.{u} k
  have hk_m : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hk_w
  have hTk : tuples M.carrier c.X (zfNat k) ∈ M.carrier := tuples_mem _ hX _ hk_m
  have hqf := c.forest.mem_power.mp hq
  have hdlP : dropLast n q ∈ (extraZero c n).P := c.forest.mem_power.mpr (dropLast_func hqf)
  constructor
  · intro h1 h2
    obtain ⟨α₁, hα₁, hE₁⟩ := h1
    obtain ⟨α₂, hα₂, hE₂⟩ := h2
    obtain ⟨δ, hδ, h1d, h2d⟩ := higher hα₁ hα₂
    obtain ⟨y, hyL, hy_on⟩ := late_rectangle c hk_w (dropFirst_func c hqf) hδ
    have hym : y ∈ M.carrier := TransitiveModel.trans hTk hyL.1
    have h1f := ensures_fiberSlice_of_ensures hq hyL hy_on
      (fun t ht ho ↦ hE₁ t (ht.earlier (sub_stage hδ h1d)) ho) hδ
    have h2f := ensures_fiberSlice_of_ensures hq hyL hy_on
      (fun t ht ho ↦ hE₂ t (ht.earlier (sub_stage hδ h2d)) ho) hδ
    have hf1 := (hm.2.2 y hyL.1 (dropLast n q) hdlP hqp).2 h1f
    have hf2 := (hm₀.2.2 y hyL.1 (dropLast n q) hdlP hqp).2 h2f
    obtain ⟨H, hH, hdlH⟩ := exists_generic M (extraZero c n) hdlP
    have hpH := hH.upward hdlH hpP hqp
    exact ((hneg_all H hH hpH y hyL.1).mp
      ((forcesAt_iff_generics hdlP hEm hEN hsm hym).mp hf1 H hH hdlH))
      ((forcesAt_iff_generics hdlP hEm hEN hs₀m hym).mp hf2 H hH hdlH)
  · intro h1 h2
    obtain ⟨α₁, hα₁, hE₁⟩ := h1
    obtain ⟨α₂, hα₂, hE₂⟩ := h2
    obtain ⟨δ, hδ, h1d, h2d⟩ := higher hα₁ hα₂
    obtain ⟨y, hyL, hy_on⟩ := late_rectangle c hk_w (dropFirst_func c hqf) hδ
    have hym : y ∈ M.carrier := TransitiveModel.trans hTk hyL.1
    have h1f := ensures_fiberSlice_of_ensures hq hyL hy_on
      (fun t ht ho ↦ hE₁ t (ht.earlier (sub_stage hδ h1d)) ho) hδ
    have h2f := ensures_fiberSlice_of_ensures hq hyL hy_on
      (fun t ht ho ↦ hE₂ t (ht.earlier (sub_stage hδ h2d)) ho) hδ
    obtain ⟨H, hH, hdlH⟩ := exists_generic M (extraZero c n) hdlP
    have hpH := hH.upward hdlH hpP hqp
    by_cases h0H : ∃ A₀, ZFSet.pair s₀ A₀ ∈ val H E_name ∧ y ∈ A₀
    · obtain ⟨w, hwP, hwdl, hf0⟩ := exists_forcesAt_of_mem_eval hH hdlH hEm hEN hs₀m hym h0H
      obtain ⟨w', hw'P, hw'w, hwf⟩ := (hm₀.2.2 y hyL.1 w hwP (hwdl.trans hqp)).1 hf0
      exact not_ensures_both hw'P hwf
        ((h2f.below (c.forest.le_iff.mp (hw'w.trans hwdl)).2.2).mono fun x hx ↦
          let ⟨hxT, hxn⟩ := mem_fiberSlice.mp hx
          mem_neg.mpr ⟨hxT, fun hxB₀ ↦ (mem_neg.mp hxn).2 (mem_fiberSlice.mp hxB₀).2⟩)
    · have hsH := (hneg_all H hH hpH y hyL.1).mpr h0H
      obtain ⟨w, hwP, hwdl, hf⟩ := exists_forcesAt_of_mem_eval hH hdlH hEm hEN hsm hym hsH
      obtain ⟨w', hw'P, hw'w, hwf⟩ := (hm.2.2 y hyL.1 w hwP (hwdl.trans hqp)).1 hf
      exact not_ensures_both hw'P hwf
        ((h1f.below (c.forest.le_iff.mp (hw'w.trans hwdl)).2.2).mono fun x hx ↦
          let ⟨hxT, hxn⟩ := mem_fiberSlice.mp hx
          mem_neg.mpr ⟨hxT, fun hxB ↦ (mem_neg.mp hxn).2 (mem_fiberSlice.mp hxB).2⟩)

/-! ### Projection and restriction helpers -/

/-- If `q` ensures `B` and `dropLast n q ≤ p`, then `q` ensures `B ∩ rectProd c n k p`. -/
private theorem ensures_inter_rectProd
    (hq : q ∈ (extraZero c (n + k)).P) (hqp : (extraZero c n).Le (dropLast n q) p)
    (hens : Ensures c (zfNat (n + k)) q B) :
    Ensures c (zfNat (n + k)) q (B ∩ rectProd c n k p) := by
  obtain ⟨α₀, hα₀, hE⟩ := hens
  refine ⟨α₀, hα₀, fun t htL hton ↦ ZFSet.mem_inter.mpr
    ⟨hE t htL hton, mem_rectProd.mpr ⟨htL.1, ?_⟩⟩⟩
  have hqf := c.forest.mem_power.mp hq
  have htf := (mem_tuples c.mem_X (zfNat_mem_omega (n + k))).mp htL.1
  intro i hi
  obtain ⟨j, rfl⟩ := index_cases hi
  have h := hton (zfNat j.val) (index_mem (Fin.castAdd k j))
  rw [apply_dropLast htf hi]
  intro t ht hm
  exact (c.forest.le_iff.mp hqp).2.2 _ hi (by
    rw [apply_dropLast hqf hi]; exact h t ht hm)

/-- If `q₁ ≤ q` in `extraZero c (n + k)`, then `dropLast n q₁ ≤ dropLast n q`. -/
private theorem dropLast_le_of_le {q₁ : ZFSet.{u}}
    (hq₁ : q₁ ∈ (extraZero c (n + k)).P) (hq : q ∈ (extraZero c (n + k)).P)
    (hle : (extraZero c (n + k)).Le q₁ q) :
    (extraZero c n).Le (dropLast n q₁) (dropLast n q) := by
  have hf₁ := c.forest.mem_power.mp hq₁
  have hf := c.forest.mem_power.mp hq
  refine c.forest.le_iff.mpr ⟨dropLast_func hf₁, dropLast_func hf, fun i hi ↦ ?_⟩
  have hi_nk : i ∈ zfNat (n + k) := by
    obtain ⟨j, rfl⟩ := index_cases hi; exact index_mem (Fin.castAdd k j)
  rw [apply_dropLast hf₁ hi, apply_dropLast hf hi]
  exact (c.forest.le_iff.mp hle).2.2 i hi_nk

/-- If `p₁ ∈ G₀ = projImage G₁` and `q ∈ G₁`, there exists `q₁ ∈ G₁` below `q`
with `dropLast n q₁ ≤ p₁`. -/
private theorem exists_ext_proj_le
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (extraZero c (n + k)) G₁)
    {p₁ : ZFSet.{u}} (hp₁ : p₁ ∈ projImage (extraZero c n) (forgetZero c n k) G₁)
    (hqG₁ : q ∈ G₁) :
    ∃ q₁ ∈ G₁, (extraZero c (n + k)).Le q₁ q ∧ (extraZero c n).Le (dropLast n q₁) p₁ := by
  obtain ⟨-, q₀, hq₀G₁, hle₀⟩ := hp₁
  obtain ⟨q₁, hq₁G₁, hq₁q, hq₁q₀⟩ := hG₁.directed hqG₁ hq₀G₁
  have hq₁P := hG₁.subset hq₁G₁
  have hq₀P := hG₁.subset hq₀G₁
  rw [apply_forgetZero c hq₀P] at hle₀
  exact ⟨q₁, hq₁G₁, hq₁q, (dropLast_le_of_le hq₁P hq₀P hq₁q₀).trans hle₀⟩

/-- `snocSeq s m ∈ finSeqs ω` whenever `s ∈ finSeqs ω` and `m ∈ ω`. -/
private theorem snocSeq_mem_finSeqs {m : ZFSet.{u}}
    (hs : s ∈ finSeqs ZFSet.omega.{u}) (hm : m ∈ ZFSet.omega.{u}) :
    snocSeq s m ∈ finSeqs ZFSet.omega.{u} := by
  obtain ⟨l, hl, hsf⟩ := mem_finSeqs.mp hs
  obtain ⟨ln, rfl⟩ := mem_omega_iff.mp hl
  have hdom : dom s = zfNat ln := dom_eq_of_isFunc hsf
  refine mem_finSeqs.mpr ⟨zfNat (ln + 1), zfNat_mem_omega (ln + 1), ⟨?_, ?_⟩⟩
  · intro z hz
    rw [snocSeq, ZFSet.mem_insert_iff] at hz
    rcases hz with rfl | hzs
    · rw [hdom]
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfNat_nat_iff.mpr ⟨ln, Nat.lt_succ_self ln, rfl⟩, hm⟩
    · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hzs)
      obtain ⟨an, han, rfl⟩ := mem_zfNat_nat_iff.mp ha
      exact ZFSet.pair_mem_prod.mpr ⟨mem_zfNat_nat_iff.mpr ⟨an, Nat.lt_succ_of_lt han, rfl⟩, hb⟩
  · intro a ha
    obtain ⟨an, han, rfl⟩ := mem_zfNat_nat_iff.mp ha
    by_cases heq : an = ln
    · subst heq
      refine ⟨m, by dsimp only; rw [snocSeq, ZFSet.mem_insert_iff, hdom]; exact .inl rfl,
        fun b hb ↦ ?_⟩
      dsimp only at hb
      rw [snocSeq, ZFSet.mem_insert_iff, hdom] at hb
      rcases hb with hp | hbs
      · exact (ZFSet.pair_inj.mp hp).2
      · exfalso
        have hmem := (ZFSet.pair_mem_prod.mp (hsf.1 hbs)).1
        obtain ⟨c', hc', he'⟩ := mem_zfNat_nat_iff.mp hmem
        have := zfNat_injective he'; omega
    · have hlt : an < ln := by omega
      obtain ⟨b, hb, huniq⟩ := hsf.2 (zfNat an) (mem_zfNat_nat_iff.mpr ⟨an, hlt, rfl⟩)
      refine ⟨b, by dsimp only; rw [snocSeq, ZFSet.mem_insert_iff]; exact .inr hb, fun b' hb' ↦ ?_⟩
      rw [snocSeq, ZFSet.mem_insert_iff, hdom] at hb'
      rcases hb' with hp | hbs
      · exfalso
        have := zfNat_injective (ZFSet.pair_inj.mp hp).1; omega
      · exact huniq b' hbs

/-- Helper: force a single label `(s, lbl) ∈ C_name` and `s ∈ dom E_name` at `p₁ ∈ G₀`. -/
private theorem exists_force_node {G₀ : Set ZFSet.{u}}
    (hG₀ : IsGeneric (extraZero c n) G₀)
    (hCm : C_name ∈ M.carrier) (hCN : IsName (extraZero c n).P C_name)
    (hEm : E_name ∈ M.carrier) (hEN : IsName (extraZero c n).P E_name)
    {lbl : ZFSet.{u}} (hsm : s ∈ M.carrier) (hlblm : lbl ∈ M.carrier)
    (hpG₀ : p ∈ G₀) (hC : ZFSet.pair s lbl ∈ val G₀ C_name)
    (hsd : s ∈ dom (val G₀ E_name)) :
    ∃ p₁ ∈ G₀, (extraZero c n).Le p₁ p ∧
      (∀ H, ∀ _ : IsGeneric (extraZero c n) H, p₁ ∈ H →
        ZFSet.pair s lbl ∈ val H C_name ∧ s ∈ dom (val H E_name)) := by
  let P := extraZero c n
  obtain ⟨A, hpairA⟩ := mem_dom.mp hsd
  have hAm : A ∈ (M.extend P hG₀).carrier :=
    TransitiveModel.trans
      (TransitiveModel.trans
        (TransitiveModel.trans (⟨E_name, hEm, hEN, rfl⟩ : val G₀ E_name ∈ (M.extend P hG₀).carrier)
          hpairA)
        (by unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
  obtain ⟨A_name, hANm, hANN, hANv⟩ := hAm
  obtain ⟨p_c, hp_cG₀, hfp_c⟩ := (truth_mem hG₀
    (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hlblm))
    hCm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
      (isName_check P.one_mem_P lbl)) hCN).mp (by
        rwa [val_opairName hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem])
  obtain ⟨p_d, hp_dG₀, hfp_d⟩ := (truth_mem hG₀
    (opairName_mem P.one_mem (check_mem P.one_mem hsm) hANm)
    hEm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s) hANN) hEN).mp (by
      rwa [val_opairName hG₀.one_mem, val_check hG₀.one_mem, hANv])
  obtain ⟨p', hp'G₀, hp'p, hp'c⟩ := hG₀.directed hpG₀ hp_cG₀
  obtain ⟨p₁, hp₁G₀, hp₁', hp₁d⟩ := hG₀.directed hp'G₀ hp_dG₀
  refine ⟨p₁, hp₁G₀, hp₁'.trans hp'p, fun H hH hp₁H ↦ ⟨?_, ?_⟩⟩
  · have h := (truth_mem hH
      (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hlblm))
      hCm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
        (isName_check P.one_mem_P lbl)) hCN).mpr
      ⟨p_c, hH.upward hp₁H (hG₀.subset hp_cG₀) (hp₁'.trans hp'c), hfp_c⟩
    rwa [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at h
  · have h := (truth_mem hH
      (opairName_mem P.one_mem (check_mem P.one_mem hsm) hANm)
      hEm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s) hANN) hEN).mpr
      ⟨p_d, hH.upward hp₁H (hG₀.subset hp_dG₀) hp₁d, hfp_d⟩
    rw [val_opairName hH.one_mem, val_check hH.one_mem] at h
    exact mem_dom.mpr ⟨_, h⟩

/-- Helper: also force `apply r_name s ⊆ β` at some `p₁ ∈ G₀` below `p`. -/
private theorem exists_force_node_rank {G₀ : Set ZFSet.{u}}
    (hG₀ : IsGeneric (extraZero c n) G₀)
    (hCm : C_name ∈ M.carrier) (hCN : IsName (extraZero c n).P C_name)
    (hEm : E_name ∈ M.carrier) (hEN : IsName (extraZero c n).P E_name)
    (hrm : r_name ∈ M.carrier) (hrN : IsName (extraZero c n).P r_name)
    {lbl β : ZFSet.{u}} (hsm : s ∈ M.carrier) (hlblm : lbl ∈ M.carrier)
    (hβm : β ∈ M.carrier) (hβ_ord : β.IsOrdinal)
    (hα_ord : α.IsOrdinal) (hβα : β ⊆ α)
    (hpG₀ : p ∈ G₀) (hC : ZFSet.pair s lbl ∈ val G₀ C_name)
    (hsd : s ∈ dom (val G₀ E_name))
    (hr_fun : IsFunction (val G₀ r_name)) (hr_dom : dom (val G₀ r_name) = dom (val G₀ E_name))
    (hr_mem : apply (val G₀ r_name) s ∈ β) :
    ∃ p₁ ∈ G₀, (extraZero c n).Le p₁ p ∧
      (∀ H, ∀ _ : IsGeneric (extraZero c n) H, p₁ ∈ H →
        ZFSet.pair s lbl ∈ val H C_name ∧ s ∈ dom (val H E_name) ∧
        ZFSet.pair s (apply (val G₀ r_name) s) ∈ val H r_name) := by
  let P := extraZero c n
  obtain ⟨p₀, hp₀G₀, hp₀p, hf₀⟩ :=
    exists_force_node hG₀ hCm hCN hEm hEN hsm hlblm hpG₀ hC hsd
  let γ := apply (val G₀ r_name) s
  have hγm : γ ∈ M.carrier := TransitiveModel.trans hβm hr_mem
  have hpair_r : ZFSet.pair s γ ∈ val G₀ r_name := pair_apply_mem hr_fun (hr_dom.symm ▸ hsd)
  obtain ⟨p_r, hp_rG₀, hfp_r⟩ := (truth_mem hG₀
    (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hγm))
    hrm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
      (isName_check P.one_mem_P γ)) hrN).mp (by
        rwa [val_opairName hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem])
  obtain ⟨p₁, hp₁G₀, hp₁0, hp₁r⟩ := hG₀.directed hp₀G₀ hp_rG₀
  have _ := hβ_ord; have _ := hα_ord; have _ := hβα
  refine ⟨p₁, hp₁G₀, hp₁0.trans hp₀p, fun H hH hp₁H ↦ ?_⟩
  obtain ⟨hcH, hdH⟩ := hf₀ H hH (hH.upward hp₁H (hG₀.subset hp₀G₀) hp₁0)
  have hrH := (truth_mem hH
    (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hγm))
    hrm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
      (isName_check P.one_mem_P γ)) hrN).mpr
    ⟨p_r, hH.upward hp₁H (hG₀.subset hp_rG₀) hp₁r, hfp_r⟩
  rw [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hrH
  exact ⟨hcH, hdH, hrH⟩

/-! ### Helper: `Cantor` evaluation existence across extensions -/

/-- Lift a deterministic Borel code `C ∈ W` with `HasEval W X k C B` to
`HasEval V (cantorRealsIn V) k C A` in any transitive extension `V ⊇ W`. -/
theorem exists_evalCodeOn_ext
    {W V : Set ZFSet.{u}} [TransitiveModel W] [TransitiveModel V]
    (hWV : W ⊆ V) {X C B : ZFSet.{u}} (hX : X ∈ W)
    (hCm : C ∈ W) (hev : HasEval W X (zfNat k) C B) :
    ∃ A ∈ V, HasEval V (cantorRealsIn V) (zfNat k) C A := by
  have hk := zfNat_mem_omega.{u} k
  obtain ⟨hCsub, hdet, E, hEm, _, _, r, hrm, hce, hd0, -⟩ := id hev
  obtain ⟨D, hDm, hD, r₀, hr₀m, hr₀f, hdomr₀, hr₀ω, hnode⟩ :=
    exists_aleph1_rank_of_fixedCounts (W := W) (V := W)
      ⟨fun _ h ↦ h, fun _ _ _ h _ _ ↦ h⟩ hk hCm hEm hrm hce hdet hCsub
  have _ := hX
  have hordV : (aleph1In W).IsOrdinal := isOrdinal_aleph1In (M := W)
  obtain ⟨E', hE'm, hce', hdomE'⟩ := exists_eval_of_rank (W := V) cantorRealsIn_mem hk
    (hWV hCm) (hWV hDm) (hWV aleph1In_mem) (hWV hr₀m) hordV hr₀f hdomr₀ hr₀ω hnode hdet
  exact ⟨apply E' ∅, app_mem E' hE'm ∅ (empty_mem V),
    ⟨hCsub, hdet, E', hE'm, aleph1In W, hWV aleph1In_mem, r₀, hWV hr₀m, hce',
      hdomE' ▸ hD.symm ▸ hd0, rfl⟩⟩

/-! ### Core bridge: `Ensures` governs evaluation on the generic Sacks tuple -/

set_option linter.longDeclaration false in
/-- Transfinite induction on ordinal rank `β ≤ α`: for every Borel-code node
`s` with reading `Matches c n k E_name p s B` below `p ∈ G₀` and every
`q ∈ G₁` with `dropLast n q ≤ p`:
1. `Ensures q B → dropFirst n k z_{n+k} ∈ apply E₁ s`;
2. `Ensures q (X^(n+k) \ B) → dropFirst n k z_{n+k} ∉ apply E₁ s`. -/
theorem sacks_eval_iff_ensures
    (hCm : C_name ∈ M.carrier) (hCN : IsName (extraZero c n).P C_name)
    (hEm : E_name ∈ M.carrier) (hEN : IsName (extraZero c n).P E_name)
    (hrm : r_name ∈ M.carrier) (hrN : IsName (extraZero c n).P r_name)
    {p₀ : ZFSet.{u}} (hp₀ : p₀ ∈ (extraZero c n).P)
    (hα_ord : α.IsOrdinal) (hα_m : α ∈ M.carrier)
    (hEval : ∀ H, ∀ hH : IsGeneric (extraZero c n) H, p₀ ∈ H →
      IsDetCode (val H C_name) ∧
      IsCodeEval (M.extend (extraZero c n) hH).carrier c.X (zfNat k)
        (val H C_name) (val H E_name) α (val H r_name))
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (extraZero c (n + k)) G₁)
    (hp₀G₀ : p₀ ∈ projImage (extraZero c n) (forgetZero c n k) G₁)
    {E₁ r₁ α₁ : ZFSet.{u}}
    (hce₁ : IsCodeEval (M.extend (extraZero c (n + k)) hG₁).carrier
      (cantorRealsIn (M.extend (extraZero c (n + k)) hG₁).carrier) (zfNat k)
      (val (projImage (extraZero c n) (forgetZero c n k) G₁) C_name) E₁ α₁ r₁) :
    let G₀ := projImage (extraZero c n) (forgetZero c n k) G₁
    let z_tail := dropFirst n k (val G₁ (sacksTupleName c (n + k)))
    ∀ β, β.IsOrdinal → β ⊆ α →
      ∀ s ∈ finSeqs ZFSet.omega.{u},
        s ∈ dom (val G₀ E_name) → s ∈ dom E₁ → apply (val G₀ r_name) s ⊆ β →
        ∀ p ∈ G₀, (extraZero c n).Le p p₀ →
          ∀ B, Matches c n k E_name p s B →
            ∀ q ∈ G₁, (extraZero c n).Le (dropLast n q) p →
              (Ensures c (zfNat (n + k)) q B → z_tail ∈ apply E₁ s) ∧
              (Ensures c (zfNat (n + k)) q
                (neg (tuples M.carrier c.X (zfNat (n + k))) B) → z_tail ∉ apply E₁ s) := by
  intro G₀ z_tail
  let P := extraZero c n
  let Q := extraZero c (n + k)
  let V₁ := (M.extend Q hG₁).carrier
  have hG₀ : IsGeneric P G₀ := projImage_generic (hasProjection_extraZero c n k) hG₁
  have hX := c.mem_X
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem hω
  have hk_w := zfNat_mem_omega.{u} k
  have hk_m : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hk_w
  have hnk_w := zfNat_mem_omega.{u} (n + k)
  have hnk_m : zfNat.{u} (n + k) ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem hnk_w
  have hn_w := zfNat_mem_omega.{u} n
  have hn_m : zfNat.{u} n ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hn_w
  have hTk : tuples M.carrier c.X (zfNat k) ∈ M.carrier := tuples_mem _ hX _ hk_m
  have hTnk : tuples M.carrier c.X (zfNat (n + k)) ∈ M.carrier := tuples_mem _ hX _ hnk_m
  have hBnk : borel M.carrier c.X (zfNat (n + k)) ∈ M.carrier := borel_mem _ hX _ hnk_m
  obtain ⟨hdet₀, hce₀⟩ := hEval G₀ hG₀ hp₀G₀
  have hzt_mem : z_tail ∈ tuples V₁ (cantorRealsIn V₁) (zfNat k) :=
    (mem_tuples cantorRealsIn_mem hk_w).mpr
      (tuple_func fun i ↦ apply_mem_codomain
        ((mem_tuples cantorRealsIn_mem hnk_w).mp (sacksTupleName_mem_tuples c hG₁))
        (index_mem (Fin.natAdd n i)))
  have hzt_coord (i : Fin k) :
      apply z_tail (zfNat i.val) = val G₁ (sacksCoordName c (n + k) (zfNat (n + i.val))) := by
    rw [apply_dropFirst (i := i)]
    exact apply_val_sacksTupleName c hG₁ (index_mem (Fin.natAdd n i))
  have tag_ne_20 : ∀ w, ZFSet.pair (zfNat.{u} 2) w ≠ zfNat.{u} 0 := fun _ h ↦ by
    have hm' : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
      h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
    simp [zfNat] at hm'
  have tag_ne_21 : ∀ w, ZFSet.pair (zfNat.{u} 2) w ≠ zfNat.{u} 1 := fun _ h ↦ by
    have hm' : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
      h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
    have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm'
    exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)
  have tag_ne_01 : zfNat.{u} 0 ≠ zfNat.{u} 1 := fun h ↦
    (by decide : (0 : ℕ) ≠ 1) (zfNat_injective h)
  have hmain : ∀ β, β.IsOrdinal → β ⊆ α →
      ∀ s ∈ finSeqs ZFSet.omega.{u},
        s ∈ dom (val G₀ E_name) → s ∈ dom E₁ → apply (val G₀ r_name) s ⊆ β →
        ∀ p ∈ G₀, P.Le p p₀ →
          ∀ B, Matches c n k E_name p s B →
            ∀ q ∈ G₁, P.Le (dropLast n q) p →
              (Ensures c (zfNat (n + k)) q B → z_tail ∈ apply E₁ s) ∧
              (Ensures c (zfNat (n + k)) q
                (neg (tuples M.carrier c.X (zfNat (n + k))) B) → z_tail ∉ apply E₁ s) := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβ_ord hβα s hs hsd hsE₁ hsr p hpG₀ hpp₀ B hm q hqG₁ hqp
      have hsm : s ∈ M.carrier := TransitiveModel.trans hFS hs
      have hβm : β ∈ M.carrier := by
        rcases hβ_ord.eq_or_mem_of_subset hα_ord hβα with rfl | hlt
        · exact hα_m
        · exact TransitiveModel.trans hα_m hlt
      have hrk_s := hce₀.rank_mem s hsd
      have hrs_ord : (apply (val G₀ r_name) s).IsOrdinal := hce₀.ord.mem hrk_s
      rcases hce₀.node s hsd with ⟨i, hi, j, hj, b, hb, hC_s, _⟩ |
          ⟨hC_s, hsn₀, hr₀, _⟩ | ⟨hC_s, hsn_m, _⟩
      · -- LEAF CASE
        have hE₁_s : apply E₁ s =
            ZFSet.sep (fun u ↦ apply (apply u i) j = b)
              (tuples V₁ (cantorRealsIn V₁) (zfNat k)) := by
          rcases hce₁.node s hsE₁ with ⟨i', _, j', _, b', _, hC₁, hE₁'⟩ |
              ⟨hC₁, _, _, _⟩ | ⟨hC₁, _, _⟩
          · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet₀ s _ _ hC_s hC₁)
            obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
            exact hE₁'
          · exact (tag_ne_20 _ (hdet₀ s _ _ hC_s hC₁)).elim
          · exact (tag_ne_21 _ (hdet₀ s _ _ hC_s hC₁)).elim
        rw [hE₁_s, ZFSet.mem_sep]
        have him : i ∈ M.carrier := TransitiveModel.trans (TransitiveModel.trans omega_mem hk_w) hi
        have hjm : j ∈ M.carrier := TransitiveModel.trans omega_mem hj
        have hbm : b ∈ M.carrier := TransitiveModel.trans omega_mem hb
        have hlbl_m : ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∈ M.carrier :=
          pair_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 2))
            (pair_mem him (pair_mem hjm hbm))
        obtain ⟨p₁, hp₁G₀, hp₁p, hf₁⟩ :=
          exists_force_node hG₀ hCm hCN hEm hEN hsm hlbl_m hpG₀ hC_s hsd
        obtain ⟨q₁, hq₁G₁, hq₁q, hq₁p₁⟩ := exists_ext_proj_le hG₁ hp₁G₀ hqG₁
        have hp₁P := hG₀.subset hp₁G₀
        have hleaf_all : ∀ H, ∀ hH : IsGeneric P H, p₁ ∈ H →
            ∀ y ∈ tuples M.carrier c.X (zfNat k),
              (∃ A, ZFSet.pair s A ∈ val H E_name ∧ y ∈ A) ↔ apply (apply y i) j = b := by
          intro H hH hp₁H y hy
          obtain ⟨hC_H, hsdH⟩ := hf₁ H hH hp₁H
          obtain ⟨hdetH, hceH⟩ := hEval H hH (hH.upward hp₁H hp₀ (hp₁p.trans hpp₀))
          constructor
          · rintro ⟨A, hpair, hyA⟩
            have hAeq : A = apply (val H E_name) s :=
              (apply_eq_of_mem hceH.eFun hpair).symm
            rcases hceH.node s hsdH with ⟨i', _, j', _, b', _, hC', hE'⟩ |
                ⟨hC', _, _, _⟩ | ⟨hC', _, _⟩
            · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdetH s _ _ hC_H hC')
              obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
              rw [hAeq, hE'] at hyA; exact (ZFSet.mem_sep.mp hyA).2
            · exact (tag_ne_20 _ (hdetH s _ _ hC_H hC')).elim
            · exact (tag_ne_21 _ (hdetH s _ _ hC_H hC')).elim
          · intro heq
            rcases hceH.node s hsdH with ⟨i', _, j', _, b', _, hC', hE'⟩ |
                ⟨hC', _, _, _⟩ | ⟨hC', _, _⟩
            · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdetH s _ _ hC_H hC')
              obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
              exact ⟨apply (val H E_name) s, pair_apply_mem hceH.eFun hsdH,
                by
                  rw [hE']
                  have hyH : y ∈ tuples (M.extend P hH).carrier c.X (zfNat k) :=
                    (mem_tuples (show c.X ∈ (M.extend P hH).carrier from
                      subset_genericExtension P hH.one_mem hX) hk_w).mpr
                      ((mem_tuples hX hk_w).mp hy)
                  exact ZFSet.mem_sep.mpr ⟨hyH, heq⟩⟩
            · exact (tag_ne_20 _ (hdetH s _ _ hC_H hC')).elim
            · exact (tag_ne_21 _ (hdetH s _ _ hC_H hC')).elim
        obtain ⟨i_f, rfl⟩ := index_cases hi
        have hzt_c := hzt_coord i_f
        have hbit_of_eq : ∀ b' ∈ zfNat.{u} 2, apply (apply z_tail (zfNat i_f.val)) j = b' →
            ∃ q' ∈ G₁, Q.Le q' q₁ ∧ bitForced q' (zfNat (n + i_f.val)) j b' := by
          intro b' _ heq
          have hpair_mem :
              ZFSet.pair j b' ∈ val G₁ (sacksCoordName c (n + k) (zfNat (n + i_f.val))) := by
            rw [← hzt_c, ← heq]
            exact graph (mem_cantorRealsIn.mp (apply_mem_codomain
              ((mem_tuples cantorRealsIn_mem hk_w).mp hzt_mem) hi)).2 hj
          obtain ⟨σ, q₀, hσq₀, hq₀G₁, hval⟩ := (Forcing.mem_val).mp hpair_mem
          obtain ⟨j', _, b'', _, q₀', _, hbf, hpair⟩ := (mem_sacksCoordName c (n + k)).mp hσq₀
          obtain ⟨hσeq, hq₀eq⟩ := ZFSet.pair_inj.mp hpair
          rw [hσeq, val_check hG₁.one_mem] at hval
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hval
          obtain ⟨q', hq'G₁, hq'1, hq'0⟩ := hG₁.directed hq₁G₁ hq₀G₁
          exact ⟨q', hq'G₁, hq'1,
            bitForced_mono c (hq₀eq ▸ hq'0) (index_mem (Fin.natAdd n i_f)) hbf⟩
        constructor
        · intro hens
          refine ⟨hzt_mem, ?_⟩
          by_contra hne
          let b' := apply (apply z_tail (zfNat i_f.val)) j
          have hb' : b' ∈ zfNat.{u} 2 :=
            apply_mem_codomain (mem_cantorRealsIn.mp (apply_mem_codomain
              ((mem_tuples cantorRealsIn_mem hk_w).mp hzt_mem) hi)).2 hj
          obtain ⟨q', hq'G₁, hq'1, hbf⟩ := hbit_of_eq b' hb' rfl
          have hq'P := hG₁.subset hq'G₁
          have hq'f := c.forest.mem_power.mp hq'P
          have hdlp : P.Le (dropLast n q') p₁ :=
            (dropLast_le_of_le hq'P (hG₁.subset hq₁G₁) hq'1).trans hq₁p₁
          obtain ⟨α₀, hα₀, hE₀⟩ := hens.below (c.forest.le_iff.mp (hq'1.trans hq₁q)).2.2
          obtain ⟨y, hyL, hy_on⟩ := late_rectangle c hk_w (dropFirst_func c hq'f) hα₀
          have hdlP : dropLast n q' ∈ P.P := c.forest.mem_power.mpr (dropLast_func hq'f)
          have hfs := ensures_fiberSlice_of_ensures hq'P hyL hy_on hE₀ hα₀
          have hf := (hm.2.2 y hyL.1 (dropLast n q') hdlP (hdlp.trans hp₁p)).2 hfs
          obtain ⟨H, hH, hdlH⟩ := exists_generic M P hdlP
          have hyeq := (hleaf_all H hH (hH.upward hdlH hp₁P hdlp) y hyL.1).mp
            ((forcesAt_iff_generics hdlP hEm hEN hsm (TransitiveModel.trans hTk hyL.1)).mp
              hf H hH hdlH)
          have hybody : InTreeBody (apply y (zfNat i_f.val)) (apply q' (zfNat (n + i_f.val))) := by
            have := hy_on (zfNat i_f.val) hi
            rwa [apply_dropFirst (i := i_f)] at this
          have hyb' : apply (apply y (zfNat i_f.val)) j = b' :=
            eq_of_inTreeBody_of_bitForced
              (c.points (apply_mem_codomain ((mem_tuples hX hk_w).mp hyL.1) hi))
              hybody hj hbf
          exact hne (hyb'.symm.trans hyeq)
        · intro hens ⟨_, heq⟩
          have hb2 : b ∈ zfNat.{u} 2 :=
            heq ▸ apply_mem_codomain (mem_cantorRealsIn.mp (apply_mem_codomain
              ((mem_tuples cantorRealsIn_mem hk_w).mp hzt_mem) hi)).2 hj
          obtain ⟨q', hq'G₁, hq'1, hbf⟩ := hbit_of_eq b hb2 heq
          have hq'P := hG₁.subset hq'G₁
          have hq'f := c.forest.mem_power.mp hq'P
          have hdlp : P.Le (dropLast n q') p₁ :=
            (dropLast_le_of_le hq'P (hG₁.subset hq₁G₁) hq'1).trans hq₁p₁
          obtain ⟨α₀, hα₀, hE₀⟩ := hens.below (c.forest.le_iff.mp (hq'1.trans hq₁q)).2.2
          obtain ⟨y, hyL, hy_on⟩ := late_rectangle c hk_w (dropFirst_func c hq'f) hα₀
          have hdlP : dropLast n q' ∈ P.P := c.forest.mem_power.mpr (dropLast_func hq'f)
          have hybody : InTreeBody (apply y (zfNat i_f.val)) (apply q' (zfNat (n + i_f.val))) := by
            have := hy_on (zfNat i_f.val) hi
            rwa [apply_dropFirst (i := i_f)] at this
          have hyb : apply (apply y (zfNat i_f.val)) j = b :=
            eq_of_inTreeBody_of_bitForced
              (c.points (apply_mem_codomain ((mem_tuples hX hk_w).mp hyL.1) hi))
              hybody hj hbf
          have hf : ForcesAt P E_name (dropLast n q') s y :=
            (forcesAt_iff_generics hdlP hEm hEN hsm (TransitiveModel.trans hTk hyL.1)).mpr
              fun H hH hdlH ↦ (hleaf_all H hH (hH.upward hdlH hp₁P hdlp) y hyL.1).mpr hyb
          obtain ⟨w, hwP, hwdl, hwf⟩ := (hm.2.2 y hyL.1 (dropLast n q') hdlP (hdlp.trans hp₁p)).1 hf
          have hfs := ensures_fiberSlice_of_ensures hq'P hyL hy_on hE₀ hα₀
          exact not_ensures_both hwP hwf
            ((hfs.below (c.forest.le_iff.mp hwdl).2.2).mono fun x hx ↦
              let ⟨hxt, hxn⟩ := mem_fiberSlice.mp hx
              mem_neg.mpr ⟨hxt, fun hxB ↦ (mem_neg.mp hxn).2 (mem_fiberSlice.mp hxB).2⟩)
      · -- NEGATION CASE
        let s₀ := snocSeq s (zfNat 0)
        have hs₀_fs := snocSeq_mem_finSeqs hs (zfNat_mem_omega 0)
        have hs₀m : s₀ ∈ M.carrier := TransitiveModel.trans hFS hs₀_fs
        have hlbl_m : zfNat.{u} 0 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
        have hs₀_E₁ : s₀ ∈ dom E₁ ∧
            apply E₁ s = tuples V₁ (cantorRealsIn V₁) (zfNat k) \ apply E₁ s₀ := by
          rcases hce₁.node s hsE₁ with ⟨_, _, _, _, _, _, hC₁, _⟩ |
              ⟨_, hsn₁, _, hE₁'⟩ | ⟨hC₁, _, _⟩
          · exact (tag_ne_20 _ (hdet₀ s _ _ hC₁ hC_s)).elim
          · exact ⟨hsn₁, hE₁'⟩
          · exact (tag_ne_01 (hdet₀ s _ _ hC_s hC₁)).elim
        have hγ_sub_α : apply (val G₀ r_name) s ⊆ α := fun z hz ↦ hβα (hsr hz)
        obtain ⟨p₁, hp₁G₀, hp₁p, hf₁⟩ :=
          exists_force_node_rank hG₀ hCm hCN hEm hEN hrm hrN hsm hlbl_m hα_m hα_ord hα_ord
            (fun _ h ↦ h) hpG₀ hC_s hsd hce₀.rFun hce₀.dom_eq hrk_s
        have hp₁P := hG₀.subset hp₁G₀
        obtain ⟨B₀, hm₀⟩ := exists_matches_of_eval hCm hCN hEm hEN hrm hrN hp₀ hEval hα_ord hα_m
          (apply (val G₀ r_name) s) hrs_ord hγ_sub_α p₁ hp₁P (hp₁p.trans hpp₀) s₀ hs₀_fs
          fun H hH hp₁H ↦ by
            obtain ⟨hC_H, hsdH, hrH⟩ := hf₁ H hH hp₁H
            obtain ⟨hdetH, hceH⟩ := hEval H hH (hH.upward hp₁H hp₀ (hp₁p.trans hpp₀))
            rcases hceH.node s hsdH with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨_, hsnH, hrH', _⟩ | ⟨hC', _, _⟩
            · exact (tag_ne_20 _ (hdetH s _ _ hC' hC_H)).elim
            · have hreq : apply (val H r_name) s = apply (val G₀ r_name) s :=
                apply_eq_of_mem hceH.rFun hrH
              exact ⟨hsnH, fun z hz ↦ hrs_ord.isTransitive _ (hreq ▸ hrH') hz⟩
            · exact (tag_ne_01 (hdetH s _ _ hC_H hC')).elim
        have hneg_all : ∀ H, ∀ _ : IsGeneric P H, p₁ ∈ H →
            ∀ y ∈ tuples M.carrier c.X (zfNat k),
              (∃ A, ZFSet.pair s A ∈ val H E_name ∧ y ∈ A) ↔
              ¬ (∃ A₀, ZFSet.pair s₀ A₀ ∈ val H E_name ∧ y ∈ A₀) := by
          intro H hH hp₁H y hy
          obtain ⟨hC_H, hsdH, _⟩ := hf₁ H hH hp₁H
          obtain ⟨hdetH, hceH⟩ := hEval H hH (hH.upward hp₁H hp₀ (hp₁p.trans hpp₀))
          rcases hceH.node s hsdH with ⟨_, _, _, _, _, _, hC', _⟩ |
              ⟨_, hsnH, _, hE'⟩ | ⟨hC', _, _⟩
          · exact (tag_ne_20 _ (hdetH s _ _ hC' hC_H)).elim
          · constructor
            · rintro ⟨A, hpA, hyA⟩ ⟨A₀, hpA₀, hyA₀⟩
              rw [← apply_eq_of_mem hceH.eFun hpA, hE'] at hyA
              rw [← apply_eq_of_mem hceH.eFun hpA₀] at hyA₀
              exact (ZFSet.mem_sdiff.mp hyA).2 hyA₀
            · intro hnot
              exact ⟨apply (val H E_name) s, pair_apply_mem hceH.eFun hsdH,
                by
                  rw [hE']
                  have hyH : y ∈ tuples (M.extend P hH).carrier c.X (zfNat k) :=
                    (mem_tuples (show c.X ∈ (M.extend P hH).carrier from
                      subset_genericExtension P hH.one_mem hX) hk_w).mpr
                      ((mem_tuples hX hk_w).mp hy)
                  exact ZFSet.mem_sdiff.mpr ⟨hyH, fun hm₀' ↦
                    hnot ⟨apply (val H E_name) s₀, pair_apply_mem hceH.eFun hsnH, hm₀'⟩⟩⟩
          · exact (tag_ne_01 (hdetH s _ _ hC_H hC')).elim
        obtain ⟨q₁, hq₁G₁, hq₁q, hq₁p₁⟩ := exists_ext_proj_le hG₁ hp₁G₀ hqG₁
        have hq₁P := hG₁.subset hq₁G₁
        have hres_def : Definable1 M.carrier fun q' ↦
            Ensures c (zfNat (n + k)) q' B₀ ∨
            Ensures c (zfNat (n + k)) q' (neg (tuples M.carrier c.X (zfNat (n + k))) B₀) := by
          have hB₀m : B₀ ∈ M.carrier := TransitiveModel.trans hBnk hm₀.1
          have hN₀m : neg (tuples M.carrier c.X (zfNat (n + k))) B₀ ∈ M.carrier :=
            neg_mem _ hTnk _ hB₀m
          have h1 : Definable1 M.carrier fun q' ↦ Ensures c (zfNat (n + k)) q' B₀ :=
            ((def_ensures c hnk_m).reindex (fun | 0 => 1 | _ => 0)).spec hB₀m
              |>.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
          have h2 : Definable1 M.carrier fun q' ↦
              Ensures c (zfNat (n + k)) q' (neg (tuples M.carrier c.X (zfNat (n + k))) B₀) :=
            ((def_ensures c hnk_m).reindex (fun | 0 => 1 | _ => 0)).spec hN₀m
              |>.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
          exact h1.or h2
        have hres_d : ∀ q' ∈ Q.P, Q.Le q' q₁ → ∃ q'' ∈ Q.P, Q.Le q'' q' ∧
            (Ensures c (zfNat (n + k)) q'' B₀ ∨
             Ensures c (zfNat (n + k)) q'' (neg (tuples M.carrier c.X (zfNat (n + k))) B₀)) := by
          intro q' hq' _
          obtain ⟨q'', hq''f, hq''b, hdec⟩ :=
            resolved c hnk_w hm₀.1 q' (c.forest.mem_power.mp hq')
          exact ⟨q'', c.forest.mem_power.mpr hq''f,
            c.forest.le_iff.mpr ⟨hq''f, c.forest.mem_power.mp hq', hq''b⟩, hdec⟩
        obtain ⟨q₂, hq₂G₁, hdec₂, hq₂1⟩ := hG₁.meets_definable_denseBelow hq₁G₁ hres_def hres_d
        have hq₂P := hG₁.subset hq₂G₁
        have hq₂p₁ : P.Le (dropLast n q₂) p₁ := (dropLast_le_of_le hq₂P hq₁P hq₂1).trans hq₁p₁
        have hm_p₁ := hm.restrict hp₁P hp₁p
        have hpair := not_ensures_neg_same hEN hEm hsm hs₀m hp₁P hneg_all hm_p₁ hm₀ hq₂P hq₂p₁
        have hih := ih (apply (val G₀ r_name) s₀) (hsr hr₀) (hβ_ord.mem (hsr hr₀))
          (fun z hz ↦ hβα (hβ_ord.isTransitive _ (hsr hr₀) hz)) s₀ hs₀_fs
          hsn₀ hs₀_E₁.1 (fun _ h ↦ h) p₁ hp₁G₀ (hp₁p.trans hpp₀) B₀ hm₀ q₂ hq₂G₁ hq₂p₁
        rw [hs₀_E₁.2, ZFSet.mem_sdiff]
        constructor
        · intro hens
          have h1' := ensures_inter_rectProd hq₂P hq₂p₁
            (hens.below (c.forest.le_iff.mp (hq₂1.trans hq₁q)).2.2)
          rcases hdec₂ with hB₀ | hN₀
          · exact (hpair.1 h1' hB₀).elim
          · exact ⟨hzt_mem, hih.2 hN₀⟩
        · intro hens ⟨_, hnot⟩
          have h1' : Ensures c (zfNat (n + k)) q₂
              (neg (tuples M.carrier c.X (zfNat (n + k))) (B ∩ rectProd c n k p₁)) :=
            (hens.below (c.forest.le_iff.mp (hq₂1.trans hq₁q)).2.2).mono fun t ht ↦
              mem_neg.mpr ⟨(mem_neg.mp ht).1, fun hB ↦ (mem_neg.mp ht).2 (ZFSet.mem_inter.mp hB).1⟩
          rcases hdec₂ with hB₀ | hN₀
          · exact hnot (hih.1 hB₀)
          · exact (hpair.2 h1' hN₀).elim
      · -- UNION CASE
        have hE₁_s : apply E₁ s =
            ZFSet.sep (fun u ↦ ∃ m ∈ ZFSet.omega.{u}, u ∈ apply E₁ (snocSeq s m))
              (tuples V₁ (cantorRealsIn V₁) (zfNat k)) ∧
            ∀ m ∈ ZFSet.omega.{u}, snocSeq s m ∈ dom E₁ := by
          rcases hce₁.node s hsE₁ with ⟨_, _, _, _, _, _, hC₁, _⟩ |
              ⟨hC₁, _, _, _⟩ | ⟨_, hsn₁, hE₁'⟩
          · exact (tag_ne_21 _ (hdet₀ s _ _ hC₁ hC_s)).elim
          · exact (tag_ne_01 (hdet₀ s _ _ hC₁ hC_s)).elim
          · exact ⟨hE₁', fun m hm ↦ (hsn₁ m hm).1⟩
        have hlbl_m : zfNat.{u} 1 ∈ M.carrier := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
        obtain ⟨p₁, hp₁G₀, hp₁p, hf₁⟩ :=
          exists_force_node hG₀ hCm hCN hEm hEN hsm hlbl_m hpG₀ hC_s hsd
        have hp₁P := hG₀.subset hp₁G₀
        -- Also force `apply r_name s = γ₀ ∈ β`? Wait: `apply (val G₀ r_name) s ⊆ β`!
        have hγ_sub_α : apply (val G₀ r_name) s ⊆ α := fun z hz ↦ hβα (hsr hz)
        let γs := apply (val G₀ r_name) s
        have hγs_m : γs ∈ M.carrier :=
          TransitiveModel.trans hα_m hrk_s
        have hpair_r : ZFSet.pair s γs ∈ val G₀ r_name :=
          pair_apply_mem hce₀.rFun (hce₀.dom_eq.symm ▸ hsd)
        obtain ⟨p_r, hp_rG₀, hfp_r⟩ := (truth_mem hG₀
          (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hγs_m))
          hrm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
            (isName_check P.one_mem_P γs)) hrN).mp (by
              rwa [val_opairName hG₀.one_mem, val_check hG₀.one_mem, val_check hG₀.one_mem])
        obtain ⟨p₂, hp₂G₀, hp₂1, hp₂r⟩ := hG₀.directed hp₁G₀ hp_rG₀
        have hp₂P := hG₀.subset hp₂G₀
        have hp₂p : P.Le p₂ p := hp₂1.trans hp₁p
        have hf₂ : ∀ H, ∀ _ : IsGeneric P H, p₂ ∈ H →
            ZFSet.pair s (zfNat 1) ∈ val H C_name ∧ s ∈ dom (val H E_name) ∧
            apply (val H r_name) s = γs := fun H hH hp₂H ↦ by
          obtain ⟨hC_H, hsdH⟩ := hf₁ H hH (hH.upward hp₂H hp₁P hp₂1)
          obtain ⟨-, hceH⟩ := hEval H hH (hH.upward hp₂H hp₀ (hp₂p.trans hpp₀))
          have hrH := (truth_mem hH
            (opairName_mem P.one_mem (check_mem P.one_mem hsm) (check_mem P.one_mem hγs_m))
            hrm (isName_opairName P.one_mem_P (isName_check P.one_mem_P s)
              (isName_check P.one_mem_P γs)) hrN).mpr
            ⟨p_r, hH.upward hp₂H (hG₀.subset hp_rG₀) hp₂r, hfp_r⟩
          rw [val_opairName hH.one_mem, val_check hH.one_mem, val_check hH.one_mem] at hrH
          exact ⟨hC_H, hsdH, apply_eq_of_mem hceH.rFun hrH⟩
        -- Build `B_m` matching `snocSeq s m` on `p₂` for every `m ∈ ω`.
        have hex_m : ∀ m ∈ ZFSet.omega.{u}, ∃ B_m ∈ borel M.carrier c.X (zfNat (n + k)),
            Matches c n k E_name p₂ (snocSeq s m) B_m := by
          intro m hm
          obtain ⟨B_m, hB_m⟩ := exists_matches_of_eval hCm hCN hEm hEN hrm hrN hp₀ hEval
            hα_ord hα_m γs hrs_ord hγ_sub_α p₂ hp₂P (hp₂p.trans hpp₀)
            (snocSeq s m) (snocSeq_mem_finSeqs hs hm) fun H hH hp₂H ↦ by
              obtain ⟨hC_H, hsdH, hreq⟩ := hf₂ H hH hp₂H
              obtain ⟨hdetH, hceH⟩ := hEval H hH (hH.upward hp₂H hp₀ (hp₂p.trans hpp₀))
              rcases hceH.node s hsdH with ⟨_, _, _, _, _, _, hC', _⟩ |
                  ⟨hC', _, _, _⟩ | ⟨_, hsnH, _⟩
              · exact (tag_ne_21 _ (hdetH s _ _ hC' hC_H)).elim
              · exact (tag_ne_01 (hdetH s _ _ hC' hC_H)).elim
              · have hlt := (hsnH m hm).2
                rw [hreq] at hlt
                exact ⟨(hsnH m hm).1, fun z hz ↦ hrs_ord.isTransitive _ hlt hz⟩
          exact ⟨B_m, hB_m.1, hB_m⟩
        have hrel_m : Definable2 M.carrier fun m B_m ↦
            Matches c n k E_name p₂ (snocSeq s m) B_m := by
          have hm3 := def_matches c n k hEm
          have hp₂m := TransitiveModel.trans P.P_mem hp₂P
          have hsn_def : Definable2 M.carrier fun m t ↦ t = snocSeq s m := by
            unfold snocSeq
            have hdm : dom s ∈ M.carrier := dom_mem hsm
            have h1 : Definable2 M.carrier fun m t ↦
                ∀ x ∈ M.carrier, x ∈ t ↔ x = ZFSet.pair (dom s) m ∨ x ∈ s := by
              zfdef
            exact h1.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun x ↦ by
                by_cases hx : x ∈ M.carrier
                · exact (hall x hx).trans ZFSet.mem_insert_iff.symm
                · exact ⟨fun h ↦ (hx (TransitiveModel.trans (hρ 1) h)).elim,
                    fun h ↦ (hx (TransitiveModel.trans
                      (insert_mem (pair_mem hdm (hρ 0)) hsm) h)).elim⟩,
              fun he x _ ↦ by rw [he, ZFSet.mem_insert_iff]⟩
          have h1 : Definable2 M.carrier fun m B_m ↦
              ∃ t ∈ M.carrier, t = snocSeq s m ∧ Matches c n k E_name p₂ t B_m := by
            zfdef [hsn_def, hm3]
          exact h1.of_iff fun ρ hρ ↦ by
            constructor
            · rintro ⟨_, _, rfl, hm'⟩; exact hm'
            · intro hm'
              exact ⟨snocSeq s (ρ 0), insert_mem (pair_mem (dom_mem hsm) (hρ 0)) hsm, rfl, hm'⟩
        obtain ⟨f, hfm, hff, hfm_match⟩ := exists_selector_of_definable hω hBnk hrel_m hex_m
        obtain ⟨q₁, hq₁G₁, hq₁q, hq₁p₂⟩ := exists_ext_proj_le hG₁ hp₂G₀ hqG₁
        have hq₁P := hG₁.subset hq₁G₁
        rw [hE₁_s.1, ZFSet.mem_sep]
        constructor
        · -- Case (1): `Ensures q B → ∃ m ∈ ω, z_tail ∈ apply E₁ (snocSeq s m)`.
          intro hens
          let B_u := ZFSet.sUnion (ran f)
          have hBu_borel : B_u ∈ borel M.carrier c.X (zfNat (n + k)) :=
            (borel_closed hX hnk_m).join (ran f) (ran_mem hfm)
              (fun z hz ↦ by
                obtain ⟨m, hm⟩ := mem_ran.mp hz
                exact (ZFSet.pair_mem_prod.mp (hff.1 hm)).2)
              (countable_range hω isCountableIn_omega hfm hff)
          have hBu_sub : B_u ⊆ rectProd c n k p₂ := fun t ht ↦ by
            obtain ⟨A, hA, htA⟩ := ZFSet.mem_sUnion.mp ht
            obtain ⟨m, hm⟩ := mem_ran.mp hA
            have hmω := (ZFSet.pair_mem_prod.mp (hff.1 hm)).1
            have hAeq : A = apply f m := (apply_eq_of_mem (isFunction_of_isFunc hff) hm).symm
            exact (hfm_match m hmω).2.1 (hAeq ▸ htA)
          have hm_Bu : Matches c n k E_name p₂ s B_u := by
            refine ⟨hBu_borel, hBu_sub, fun y hy w hw hwp₂ ↦ ?_⟩
            have hym : y ∈ M.carrier := TransitiveModel.trans hTk hy
            constructor
            · intro hf
              obtain ⟨H, hH, hwH⟩ := exists_generic M P hw
              have hp₂H := hH.upward hwH hp₂P hwp₂
              obtain ⟨hC_H, hsdH, _⟩ := hf₂ H hH hp₂H
              obtain ⟨hdetH, hceH⟩ := hEval H hH (hH.upward hp₂H hp₀ (hp₂p.trans hpp₀))
              obtain ⟨A, hpA, hyA⟩ := (forcesAt_iff_generics hw hEm hEN hsm hym).mp hf H hH hwH
              rw [← apply_eq_of_mem hceH.eFun hpA] at hyA
              rcases hceH.node s hsdH with ⟨_, _, _, _, _, _, hC', _⟩ |
                  ⟨hC', _, _, _⟩ | ⟨_, hsnH, hE'⟩
              · exact (tag_ne_21 _ (hdetH s _ _ hC' hC_H)).elim
              · exact (tag_ne_01 (hdetH s _ _ hC' hC_H)).elim
              · rw [hE', ZFSet.mem_sep] at hyA
                obtain ⟨m, hmω, hym'⟩ := hyA.2
                have hs_m_m : snocSeq s m ∈ M.carrier :=
                  TransitiveModel.trans hFS (snocSeq_mem_finSeqs hs hmω)
                obtain ⟨w₁, hw₁P, hw₁w, hf₁'⟩ :=
                  exists_forcesAt_of_mem_eval hH hwH hEm hEN hs_m_m hym
                    ⟨apply (val H E_name) (snocSeq s m),
                      pair_apply_mem hceH.eFun (hsnH m hmω).1, hym'⟩
                obtain ⟨w₂, hw₂P, hw₂1, hwf⟩ :=
                  ((hfm_match m hmω).2.2 y hy w₁ hw₁P (hw₁w.trans hwp₂)).1 hf₁'
                exact ⟨w₂, hw₂P, hw₂1.trans hw₁w, hwf.mono fun x hx ↦
                  let ⟨hxt, hct⟩ := mem_fiberSlice.mp hx
                  mem_fiberSlice.mpr ⟨hxt, ZFSet.mem_sUnion.mpr
                    ⟨apply f m, mem_ran.mpr ⟨m, graph hff hmω⟩, hct⟩⟩⟩
            · intro hens_y
              refine ForcesAt.of_dense fun w₁ hw₁ hw₁w ↦ ?_
              by_contra hno
              push Not at hno
              have hS_m : ∀ m ∈ ZFSet.omega.{u},
                  Ensures c (zfNat n) w₁
                    (neg (tuples M.carrier c.X (zfNat n)) (fiberSlice c n k (apply f m) y)) := by
                intro m hmω
                refine (resolved c hn_w (fiberSlice_borel c hy (hfm_match m hmω).1)).omit
                  hn_w (c.forest.mem_power.mp hw₁)
                  (TransitiveModel.trans (borel_mem _ hX _ hn_m)
                    (fiberSlice_borel c hy (hfm_match m hmω).1))
                  fun w₂ hw₂f hw₂b hens₂ ↦ ?_
                have hw₂P := c.forest.mem_power.mpr hw₂f
                have hw₂1 : P.Le w₂ w₁ :=
                  c.forest.le_iff.mpr ⟨hw₂f, c.forest.mem_power.mp hw₁, hw₂b⟩
                have hs_m_m : snocSeq s m ∈ M.carrier :=
                  TransitiveModel.trans hFS (snocSeq_mem_finSeqs hs hmω)
                have hf₂' := ((hfm_match m hmω).2.2 y hy w₂ hw₂P
                  (hw₂1.trans (hw₁w.trans hwp₂))).2 hens₂
                have hf_s : ForcesAt P E_name w₂ s y :=
                  (forcesAt_iff_generics hw₂P hEm hEN hsm hym).mpr fun H hH hw₂H ↦ by
                    have hp₂H := hH.upward hw₂H hp₂P (hw₂1.trans (hw₁w.trans hwp₂))
                    obtain ⟨hC_H, hsdH, _⟩ := hf₂ H hH hp₂H
                    obtain ⟨hdetH, hceH⟩ := hEval H hH (hH.upward hp₂H hp₀ (hp₂p.trans hpp₀))
                    obtain ⟨A', hpA', hyA'⟩ :=
                      (forcesAt_iff_generics hw₂P hEm hEN hs_m_m hym).mp hf₂' H hH hw₂H
                    rcases hceH.node s hsdH with ⟨_, _, _, _, _, _, hC', _⟩ |
                        ⟨hC', _, _, _⟩ | ⟨_, hsnH, hE'⟩
                    · exact (tag_ne_21 _ (hdetH s _ _ hC' hC_H)).elim
                    · exact (tag_ne_01 (hdetH s _ _ hC' hC_H)).elim
                    · rw [← apply_eq_of_mem hceH.eFun hpA'] at hyA'
                      have hyH : y ∈ tuples (M.extend P hH).carrier c.X (zfNat k) :=
                        (mem_tuples (show c.X ∈ (M.extend P hH).carrier from
                          subset_genericExtension P hH.one_mem hX) hk_w).mpr
                          ((mem_tuples hX hk_w).mp hy)
                      exact ⟨apply (val H E_name) s, pair_apply_mem hceH.eFun hsdH,
                        by rw [hE']; exact ZFSet.mem_sep.mpr ⟨hyH, m, hmω, hyA'⟩⟩
                exact hno w₂ hw₂P hw₂1 hf_s
              let C_s := ZFSet.sep (fun A ↦ ∃ m ∈ ZFSet.omega.{u},
                A = fiberSlice c n k (apply f m) y) (borel M.carrier c.X (zfNat n))
              have hBn := borel_mem _ hX _ hn_m
              have hrel_S := def_fiberSlice_app c n k hfm hym
              have hCsm : C_s ∈ M.carrier := by
                have hdef : Definable1 M.carrier fun A ↦
                    ∃ m ∈ ZFSet.omega.{u}, A = fiberSlice c n k (apply f m) y :=
                  (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) hω
                    (hrel_S.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦ Iff.rfl
                exact sep_mem_of_definable hdef hBn
              have hCsc : IsCountableIn M.carrier C_s :=
                SouslinPair.countable_of_relation hCsm hω isCountableIn_omega hrel_S
                  (fun _ hA ↦ (ZFSet.mem_sep.mp hA).2)
                  (fun _ _ _ _ _ _ h1 h2 ↦ h1.trans h2.symm)
              have hom := omit_union c hn_m (TransitiveModel.trans P.P_mem hw₁) hCsm hCsc
                fun A hA ↦ let ⟨m, hmω, he⟩ := (ZFSet.mem_sep.mp hA).2; he ▸ hS_m m hmω
              exact not_ensures_both hw₁ (hens_y.below (c.forest.le_iff.mp hw₁w).2.2)
                (hom.mono fun x hx ↦
                  let ⟨hxt, hxn⟩ := mem_neg.mp hx
                  mem_neg.mpr ⟨hxt, fun hxf ↦ by
                    obtain ⟨-, ht2⟩ := mem_fiberSlice.mp hxf
                    obtain ⟨A, hA, htA⟩ := ZFSet.mem_sUnion.mp ht2
                    obtain ⟨m, hm⟩ := mem_ran.mp hA
                    have hmω := (ZFSet.pair_mem_prod.mp (hff.1 hm)).1
                    have hAeq := (apply_eq_of_mem (isFunction_of_isFunc hff) hm).symm
                    exact hxn (ZFSet.mem_sUnion.mpr
                      ⟨fiberSlice c n k (apply f m) y,
                        ZFSet.mem_sep.mpr ⟨fiberSlice_borel c hy (hfm_match m hmω).1, m, hmω, rfl⟩,
                        mem_fiberSlice.mpr ⟨hxt, hAeq ▸ htA⟩⟩)⟩)
          -- Density below `q₁`: meet `∃ m ∈ ω, Ensures q' (apply f m)`.
          have hD_def : Definable1 M.carrier fun q' ↦
              ∃ m ∈ ZFSet.omega.{u}, Ensures c (zfNat (n + k)) q' (apply f m) := by
            have hd_e := def_ensures c hnk_m
            have hd_app := def_app (V := M.carrier)
            have h1 : Definable1 M.carrier fun q' ↦
                ∃ m ∈ ZFSet.omega.{u}, ∃ A ∈ M.carrier, apply f m = A ∧
                  Ensures c (zfNat (n + k)) q' A :=
              (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) hω
                (DefinablePred.ex (((hd_app.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).spec hfm).and
                  (hd_e.reindex (fun | 0 => 2 | _ => 0))))).of_iff fun ρ _ ↦
                exists_congr fun m ↦ and_congr_right fun _ ↦
                  exists_congr fun A ↦ and_congr_right fun _ ↦
                    and_congr_left fun _ ↦ by
                      simp only [Function.comp_apply, envCons_zero, envCons_succ]
                      exact eq_comm
            exact h1.of_iff fun ρ hρ ↦ exists_congr fun m ↦ and_congr_right fun hm ↦
              ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
               fun h ↦ ⟨apply f m, app_mem f hfm m (TransitiveModel.trans hω hm), rfl, h⟩⟩
          have hD_d : ∀ q' ∈ Q.P, Q.Le q' q₁ → ∃ q'' ∈ Q.P, Q.Le q'' q' ∧
              ∃ m ∈ ZFSet.omega.{u}, Ensures c (zfNat (n + k)) q'' (apply f m) := by
            intro q' hq' hq'1
            by_contra hno
            push Not at hno
            have h_om : ∀ m ∈ ZFSet.omega.{u},
                Ensures c (zfNat (n + k)) q'
                  (neg (tuples M.carrier c.X (zfNat (n + k))) (apply f m)) := by
              intro m hmω
              exact (resolved c hnk_w (hfm_match m hmω).1).omit hnk_w (c.forest.mem_power.mp hq')
                (TransitiveModel.trans hBnk (hfm_match m hmω).1)
                fun q'' hq''f hq''b hens'' ↦ by
                  have hle'' : Q.Le q'' q' :=
                    c.forest.le_iff.mpr ⟨hq''f, c.forest.mem_power.mp hq', hq''b⟩
                  exact hno q'' (c.forest.mem_power.mpr hq''f) hle'' m hmω hens''
            have hOm := omit_union c hnk_m (TransitiveModel.trans Q.P_mem hq')
              (ran_mem hfm) (countable_range hω isCountableIn_omega hfm hff)
              fun A hA ↦ by
                obtain ⟨m, hm⟩ := mem_ran.mp hA
                have hmω := (ZFSet.pair_mem_prod.mp (hff.1 hm)).1
                have hAeq := (apply_eq_of_mem (isFunction_of_isFunc hff) hm).symm
                exact hAeq ▸ h_om m hmω
            have hq'p₂ : P.Le (dropLast n q') p₂ :=
              (dropLast_le_of_le hq' hq₁P hq'1).trans hq₁p₂
            have hB' := ensures_inter_rectProd hq' hq'p₂
              (hens.below (c.forest.le_iff.mp (hq'1.trans hq₁q)).2.2)
            exact not_ensures_comp_of_matches (hm.restrict hp₂P hp₂p) hm_Bu hq' hq'p₂ hB' hOm
          obtain ⟨q₂, hq₂G₁, ⟨m, hmω, hens_m⟩, hq₂1⟩ :=
            hG₁.meets_definable_denseBelow hq₁G₁ hD_def hD_d
          have hq₂P := hG₁.subset hq₂G₁
          have hq₂p₂ : P.Le (dropLast n q₂) p₂ := (dropLast_le_of_le hq₂P hq₁P hq₂1).trans hq₁p₂
          have hsn_lt : apply (val G₀ r_name) (snocSeq s m) ∈ β := hsr (hsn_m m hmω).2
          have hih := ih (apply (val G₀ r_name) (snocSeq s m)) hsn_lt
            (hβ_ord.mem hsn_lt) (fun z hz ↦ hβα (hβ_ord.isTransitive _ hsn_lt hz))
            (snocSeq s m) (snocSeq_mem_finSeqs hs hmω) (hsn_m m hmω).1 (hE₁_s.2 m hmω)
            (fun _ h ↦ h) p₂ hp₂G₀ (hp₂p.trans hpp₀) (apply f m) (hfm_match m hmω) q₂ hq₂G₁ hq₂p₂
          exact ⟨hzt_mem, m, hmω, hih.1 hens_m⟩
        · -- Case (2): `Ensures q (X^(n+k) \ B) → ∀ m ∈ ω, z_tail ∉ apply E₁ (snocSeq s m)`.
          intro hens ⟨_, m, hmω, hmem_m⟩
          have hs_m_m : snocSeq s m ∈ M.carrier :=
            TransitiveModel.trans hFS (snocSeq_mem_finSeqs hs hmω)
          have hsn_lt : apply (val G₀ r_name) (snocSeq s m) ∈ β := hsr (hsn_m m hmω).2
          have hih := ih (apply (val G₀ r_name) (snocSeq s m)) hsn_lt
            (hβ_ord.mem hsn_lt) (fun z hz ↦ hβα (hβ_ord.isTransitive _ hsn_lt hz))
            (snocSeq s m) (snocSeq_mem_finSeqs hs hmω) (hsn_m m hmω).1 (hE₁_s.2 m hmω)
            (fun _ h ↦ h) p₂ hp₂G₀ (hp₂p.trans hpp₀) (apply f m) (hfm_match m hmω) q₁ hq₁G₁ hq₁p₂
          have h_om : Ensures c (zfNat (n + k)) q₁
              (neg (tuples M.carrier c.X (zfNat (n + k))) (apply f m)) := by
            refine (resolved c hnk_w (hfm_match m hmω).1).omit hnk_w (c.forest.mem_power.mp hq₁P)
              (TransitiveModel.trans hBnk (hfm_match m hmω).1) fun q₂ hq₂f hq₂b hens₂ ↦ ?_
            have hq₂P := c.forest.mem_power.mpr hq₂f
            have hq₂1 : Q.Le q₂ q₁ := c.forest.le_iff.mpr ⟨hq₂f, c.forest.mem_power.mp hq₁P, hq₂b⟩
            have hq₂p₂ : P.Le (dropLast n q₂) p₂ :=
              (dropLast_le_of_le hq₂P hq₁P hq₂1).trans hq₁p₂
            obtain ⟨α₁', hα₁', hE₁'⟩ := hens₂
            obtain ⟨α₂', hα₂', hE₂'⟩ := hens.below (c.forest.le_iff.mp (hq₂1.trans hq₁q)).2.2
            obtain ⟨δ, hδ, h1d, h2d⟩ := higher hα₁' hα₂'
            obtain ⟨y, hyL, hy_on⟩ := late_rectangle c hk_w (dropFirst_func c hq₂f) hδ
            have hym : y ∈ M.carrier := TransitiveModel.trans hTk hyL.1
            have hdlP : dropLast n q₂ ∈ P.P := c.forest.mem_power.mpr (dropLast_func hq₂f)
            have hfs₁ := ensures_fiberSlice_of_ensures hq₂P hyL hy_on
              (fun t ht ho ↦ hE₁' t (ht.earlier (sub_stage hδ h1d)) ho) hδ
            have hfs₂ := ensures_fiberSlice_of_ensures hq₂P hyL hy_on
              (fun t ht ho ↦ hE₂' t (ht.earlier (sub_stage hδ h2d)) ho) hδ
            have hf_m := ((hfm_match m hmω).2.2 y hyL.1 (dropLast n q₂) hdlP hq₂p₂).2 hfs₁
            have hf_s : ForcesAt P E_name (dropLast n q₂) s y :=
              (forcesAt_iff_generics hdlP hEm hEN hsm hym).mpr fun H hH hdlH ↦ by
                have hp₂H := hH.upward hdlH hp₂P hq₂p₂
                obtain ⟨hC_H, hsdH, _⟩ := hf₂ H hH hp₂H
                obtain ⟨hdetH, hceH⟩ := hEval H hH (hH.upward hp₂H hp₀ (hp₂p.trans hpp₀))
                obtain ⟨A', hpA', hyA'⟩ :=
                  (forcesAt_iff_generics hdlP hEm hEN hs_m_m hym).mp hf_m H hH hdlH
                rcases hceH.node s hsdH with ⟨_, _, _, _, _, _, hC', _⟩ |
                    ⟨hC', _, _, _⟩ | ⟨_, hsnH, hE'⟩
                · exact (tag_ne_21 _ (hdetH s _ _ hC' hC_H)).elim
                · exact (tag_ne_01 (hdetH s _ _ hC' hC_H)).elim
                · rw [← apply_eq_of_mem hceH.eFun hpA'] at hyA'
                  have hyH : y ∈ tuples (M.extend P hH).carrier c.X (zfNat k) :=
                    (mem_tuples (show c.X ∈ (M.extend P hH).carrier from
                      subset_genericExtension P hH.one_mem hX) hk_w).mpr
                      ((mem_tuples hX hk_w).mp hyL.1)
                  exact ⟨apply (val H E_name) s, pair_apply_mem hceH.eFun hsdH,
                    by rw [hE']; exact ZFSet.mem_sep.mpr ⟨hyH, m, hmω, hyA'⟩⟩
            obtain ⟨w, hwP, hwdl, hwf⟩ :=
              (hm.2.2 y hyL.1 (dropLast n q₂) hdlP (hq₂p₂.trans hp₂p)).1 hf_s
            exact not_ensures_both hwP hwf
              ((hfs₂.below (c.forest.le_iff.mp hwdl).2.2).mono fun x hx ↦
                let ⟨hxt, hxn⟩ := mem_fiberSlice.mp hx
                mem_neg.mpr ⟨hxt, fun hxB ↦ (mem_neg.mp hxn).2 (mem_fiberSlice.mp hxB).2⟩)
          exact hih.2 h_om hmem_m
  exact hmain

/-! ### `TupleTower.zero'`: complete base extra-vertex tower over `J^n` -/

/-- Helper: extract a semantic Borel reading `B_read` of a Borel code
`C ∈ M[G₀]` evaluating to `B` on `X^(k'+1)` over `extraZero c n`. -/
private theorem exists_reading_for_code {G₀ : Set ZFSet.{u}}
    (hG₀ : IsGeneric (extraZero c n) G₀) {k' : ℕ}
    {C B : ZFSet.{u}} (hCm : C ∈ (M.extend (extraZero c n) hG₀).carrier)
    (hev : HasEval (M.extend (extraZero c n) hG₀).carrier c.X (zfNat (k' + 1)) C B) :
    let P := extraZero c n
    let k := k' + 1
    ∃ C_name E_name r_name α p₀ B_read,
      C_name ∈ M.carrier ∧ IsName P.P C_name ∧ val G₀ C_name = C ∧
      E_name ∈ M.carrier ∧ IsName P.P E_name ∧
      r_name ∈ M.carrier ∧ IsName P.P r_name ∧
      α.IsOrdinal ∧ α ∈ M.carrier ∧
      p₀ ∈ G₀ ∧
      (∀ H, ∀ hH : IsGeneric P H, p₀ ∈ H →
        IsDetCode (val H C_name) ∧
        IsCodeEval (M.extend P hH).carrier c.X (zfNat k)
          (val H C_name) (val H E_name) α (val H r_name)) ∧
      (∀ H, ∀ _ : IsGeneric P H, p₀ ∈ H →
        ∅ ∈ dom (val H E_name) ∧ apply (val H r_name) ∅ ⊆ α) ∧
      Matches c n k E_name p₀ ∅ B_read ∧
      (∀ y ∈ tuples M.carrier c.X (zfNat k),
        y ∈ B ↔ ∃ r ∈ G₀, Ensures c (zfNat n) r (fiberSlice c n k B_read y)) := by
  intro P k
  let V' := (M.extend P hG₀).carrier
  have hMN : M.carrier ⊆ V' := subset_genericExtension P hG₀.one_mem
  have hX := c.mem_X
  have hk_w := zfNat_mem_omega.{u} k
  have hk_m : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hk_w
  have hTk : tuples M.carrier c.X (zfNat k) ∈ M.carrier := tuples_mem _ hX _ hk_m
  have hn_m : zfNat.{u} n ∈ M.carrier :=
    TransitiveModel.trans (M := M.carrier) omega_mem (zfNat_mem_omega n)
  obtain ⟨-, hCdet, E, hEm, α, hαm, r, hrm, hevC, hrt, hvl⟩ := id hev
  have hαM : α ∈ M.carrier := (isOrdinal_mem_genericExtension_iff hG₀ hevC.ord).mp hαm
  obtain ⟨C_name, hCNm, hCNN, hCNv⟩ := hCm
  have hEm' : E ∈ V' := hEm
  obtain ⟨E_name, hENm, hENN, hENv⟩ := hEm
  obtain ⟨r_name, hrNm, hrNN, hrNv⟩ := hrm
  let φ_ok := (uniform_isDetCode.reindex (fun _ ↦ 2)).and (uniform_isCodeEval.reindex (fun i ↦ i))
  obtain ⟨ψ, hψ⟩ := φ_ok
  let ρ : ℕ → ZFSet.{u} := fun i ↦
    match i with
    | 0 => check P.one c.X
    | 1 => check P.one (zfNat k)
    | 2 => C_name
    | 3 => E_name
    | 4 => check P.one α
    | 5 => r_name
    | _ => ∅
  have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
    match i with
    | 0 => exact check_mem P.one_mem hX
    | 1 => exact check_mem P.one_mem hk_m
    | 2 => exact hCNm
    | 3 => exact hENm
    | 4 => exact check_mem P.one_mem hαM
    | 5 => exact hrNm
    | _ + 6 => exact empty_mem M.carrier
  have hρN : ∀ i, IsName P.P (ρ i) := fun i ↦ by
    match i with
    | 0 => exact isName_check P.one_mem_P _
    | 1 => exact isName_check P.one_mem_P _
    | 2 => exact hCNN
    | 3 => exact hENN
    | 4 => exact isName_check P.one_mem_P _
    | 5 => exact hrNN
    | _ + 6 => exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have hψ_iff {H} (hH : IsGeneric P H) :
      Realize (genericExtension M.carrier P.P H) ψ (val H ∘ ρ) ↔
        IsDetCode (val H C_name) ∧
        IsCodeEval (M.extend P hH).carrier c.X (zfNat k)
          (val H C_name) (val H E_name) α (val H r_name) := by
    refine (hψ (M.extend P hH).carrier _ fun i ↦ ⟨_, hρM i, hρN i, rfl⟩).trans ?_
    simp [ρ, val_check hH.one_mem]
  obtain ⟨p₁, hp₁G, hfp₁⟩ := (truth_lemma hG₀ ψ hρM hρN).mp ((hψ_iff hG₀).mpr
    ⟨hCNv ▸ hCdet, by rw [hCNv, hENv, hrNv]; exact hevC⟩)
  have hBm : B ∈ V' := by rw [← hvl]; exact app_mem E hEm' ∅ (empty_mem V')
  obtain ⟨A_name, hANm, hANN, hANv⟩ := hBm
  have hpair0 : val G₀ (opairName P.one (check P.one ∅) A_name) ∈ val G₀ E_name := by
    rw [val_opairName hG₀.one_mem, val_check hG₀.one_mem, hANv, hENv, ← hvl]
    exact pair_apply_mem hevC.eFun hrt
  obtain ⟨p₂, hp₂G, hfp₂⟩ := (truth_mem hG₀
    (opairName_mem P.one_mem (check_mem P.one_mem (empty_mem M.carrier)) hANm)
    hENm (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) hANN) hENN).mp hpair0
  obtain ⟨p₀, hp₀G, hp₀1, hp₀2⟩ := hG₀.directed hp₁G hp₂G
  have hp₀ := hG₀.subset hp₀G
  have hEval : ∀ H, ∀ hH : IsGeneric P H, p₀ ∈ H →
      IsDetCode (val H C_name) ∧
      IsCodeEval (M.extend P hH).carrier c.X (zfNat k)
        (val H C_name) (val H E_name) α (val H r_name) := fun H hH hp₀H ↦
    (hψ_iff hH).mp ((truth_lemma hH ψ hρM hρN).mpr
      ⟨p₁, hH.upward hp₀H (hG₀.subset hp₁G) hp₀1, hfp₁⟩)
  have hrt_all : ∀ H, ∀ hH : IsGeneric P H, p₀ ∈ H →
      ∅ ∈ dom (val H E_name) ∧ apply (val H r_name) ∅ ⊆ α := fun H hH hp₀H ↦ by
    have ht := (truth_mem hH
      (opairName_mem P.one_mem (check_mem P.one_mem (empty_mem M.carrier)) hANm)
      hENm (isName_opairName P.one_mem_P (isName_check P.one_mem_P _) hANN) hENN).mpr
      ⟨p₂, hH.upward hp₀H (hG₀.subset hp₂G) hp₀2, hfp₂⟩
    rw [val_opairName hH.one_mem, val_check hH.one_mem] at ht
    have h0d : (∅ : ZFSet.{u}) ∈ dom (val H E_name) := mem_dom.mpr ⟨_, ht⟩
    have hevH := (hEval H hH hp₀H).2
    exact ⟨h0d, fun z hz ↦ hevH.ord.isTransitive _ (hevH.rank_mem ∅ h0d) hz⟩
  have h0_fs : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
    mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩⟩
  obtain ⟨B_read, hBmatch⟩ := exists_matches_of_eval hCNm hCNN hENm hENN hrNm hrNN hp₀ hEval
    hevC.ord hαM α hevC.ord (fun _ h ↦ h) p₀ hp₀ (P.le_refl p₀ hp₀) ∅ h0_fs hrt_all
  refine ⟨C_name, E_name, r_name, α, p₀, B_read, hCNm, hCNN, hCNv, hENm, hENN, hrNm, hrNN,
    hevC.ord, hαM, hp₀G, hEval, hrt_all, hBmatch, fun y hy ↦ ?_⟩
  have hym : y ∈ M.carrier := TransitiveModel.trans hTk hy
  constructor
  · intro hyB
    have h2 : val G₀ (check P.one y) ∈ val G₀ A_name := by
      rw [val_check hG₀.one_mem, hANv]; exact hyB
    obtain ⟨r₂, hr₂G, hfr₂⟩ := (truth_mem hG₀
      (check_mem P.one_mem hym) hANm (isName_check P.one_mem_P y) hANN).mp h2
    obtain ⟨r₀, hr₀G, hr₀0, hr₀2⟩ := hG₀.directed hp₀G hr₂G
    have hfib_m : fiberSlice c n k B_read y ∈ M.carrier :=
      TransitiveModel.trans (borel_mem _ hX _ hn_m) (fiberSlice_borel c hy hBmatch.1)
    have hDy_def : Definable1 M.carrier fun r ↦
        Ensures c (zfNat n) r (fiberSlice c n k B_read y) :=
      ((def_ensures c hn_m).reindex (fun | 0 => 1 | _ => 0)).spec hfib_m
        |>.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hDy_d : ∀ q ∈ P.P, P.Le q r₀ → ∃ r ∈ P.P, P.Le r q ∧
        Ensures c (zfNat n) r (fiberSlice c n k B_read y) := by
      intro q hq hqr₀
      have hfq : ForcesAt P E_name q ∅ y := fun w hw hwq ↦
        ⟨w, hw, P.le_refl w hw, A_name, hANm, hANN,
          ForcesMem.mono hfp₂ (hwq.trans (hqr₀.trans (hr₀0.trans hp₀2))),
          ForcesMem.mono hfr₂ (hwq.trans (hqr₀.trans hr₀2))⟩
      exact (hBmatch.2.2 y hy q hq (hqr₀.trans hr₀0)).1 hfq
    obtain ⟨r, hrG, hrEns, -⟩ := hG₀.meets_definable_denseBelow hr₀G hDy_def hDy_d
    exact ⟨r, hrG, hrEns⟩
  · rintro ⟨r, hrG, hrEns⟩
    obtain ⟨w, hwG, hwr, hw0⟩ := hG₀.directed hrG hp₀G
    have hf := (hBmatch.2.2 y hy w (hG₀.subset hwG) hw0).2
      (hrEns.below (c.forest.le_iff.mp hwr).2.2)
    obtain ⟨A₀, hpA₀, hyA₀⟩ := (forcesAt_iff_generics (hG₀.subset hwG) hENm hENN
      (empty_mem M.carrier) hym).mp hf G₀ hG₀ hwG
    have hA₀eq : A₀ = B := (apply_eq_of_mem (hENv ▸ hevC.eFun) hpA₀).symm.trans (by rw [hENv, hvl])
    exact hA₀eq ▸ hyA₀

set_option linter.longDeclaration false in
/-- The base `TupleTower` over `J^n = extraZero c n`, using `sacksTupleName c n`
as the generic Cantor tuple name at every arity `n`. -/
def TupleTower.zero' (c : Construction M.carrier) : TupleTower M c.X where
  toStrongThetaTower := StrongThetaTower.zero' c
  X_mem := c.mem_X
  X_sub_cantor := fun _ hx ↦ c.points hx
  z_name := sacksTupleName c
  z_isName n := ⟨sacksTupleName_mem c n, sacksTupleName_isName c n⟩
  z_mem_tuples := fun _ _ hG ↦ sacksTupleName_mem_tuples c hG
  z_dropLast n k G hG := by
    change dropLast n (val G (sacksTupleName c (n + k))) =
      val (projImage (extraZero c n) (forgetZero c n k) G) (sacksTupleName c n)
    exact sacksTupleName_dropLast c n k hG
  code_nonpos_false n k G₀ hG₀ C B hCm hev hnp G₁ hG₁ hproj := by
    dsimp only [StrongThetaTower.zero', FullThetaTower.zero'] at hG₀ hCm hev hnp hG₁ hproj ⊢
    let P := extraZero c n
    let Q := extraZero c (n + k)
    let V₀ := (M.extend P hG₀).carrier
    let V₁ := (M.extend Q hG₁).carrier
    have hX := c.mem_X
    have hV₀V₁ : V₀ ⊆ V₁ := fun z hz ↦ by
      have h := projImage_ext_sub (hasProjection_extraZero c n k) hG₁
      exact h (by change z ∈ genericExtension _ _ _ at hz ⊢; rwa [hproj])
    have hMN : M.carrier ⊆ V₀ := subset_genericExtension P hG₀.one_mem
    cases k with
    | zero =>
      obtain ⟨A₁, -, he₁⟩ := exists_evalCodeOn_ext hV₀V₁ (hMN hX) hCm hev
      obtain ⟨A₀, -, he₀⟩ := exists_evalCodeOn_ext (fun _ h ↦ h) (hMN hX) hCm hev
      have h0_mem : dropFirst n 0 (val G₁ (sacksTupleName c (n + 0))) = ∅ :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨a, ha, _, _, rfl⟩ := ZFSet.mem_prod.mp
            ((tuple_func (A := ∅) fun i : Fin 0 ↦ Fin.elim0 i).1 hz)
          simp [zfNat] at ha,
          fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      have h0_t0 : (∅ : ZFSet.{u}) ∈ tuples V₀ c.X (zfNat 0) :=
        (mem_tuples (hMN hX) (zfNat_mem_omega 0)).mpr
          ⟨ZFSet.empty_subset _, fun _ h ↦ by simp [zfNat] at h⟩
      have h0_c0 : (∅ : ZFSet.{u}) ∈ tuples V₀ (cantorRealsIn V₀) (zfNat 0) :=
        (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
          ⟨ZFSet.empty_subset _, fun _ h ↦ by simp [zfNat] at h⟩
      rw [h0_mem, ← evalCodeOn_abs hV₀V₁ h0_c0 ⟨A₀, by
          obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he₀
          rw [← hA]; exact app_mem E hEm ∅ (empty_mem V₀), he₀⟩
        ⟨A₁, by
          obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he₁
          rw [← hA]; exact app_mem E hEm ∅ (empty_mem V₁), he₁⟩,
        evalCodeOn_iff_of_hasEval he₀,
        ← evalCodeOn_agrees_with_X (hMN hX)
          (fun _ hx ↦ cantorRealsIn_sub_of_subset hMN (c.points hx)) hev he₀ ∅ h0_t0]
      intro h0B
      exact hnp fun E hEm hEX hEc ↦ ⟨∅, h0_t0,
        fun _ h ↦ by simp [zfNat] at h, fun _ h ↦ by simp [zfNat] at h, h0B⟩
    | succ k' =>
      let k := k' + 1
      have hk_w := zfNat_mem_omega.{u} k
      have hnk_w := zfNat_mem_omega.{u} (n + k)
      have hnk_m : zfNat.{u} (n + k) ∈ M.carrier :=
        TransitiveModel.trans (M := M.carrier) omega_mem hnk_w
      have hTnk : tuples M.carrier c.X (zfNat (n + k)) ∈ M.carrier := tuples_mem _ hX _ hnk_m
      have hBnk : borel M.carrier c.X (zfNat (n + k)) ∈ M.carrier := borel_mem _ hX _ hnk_m
      obtain ⟨C_name, E_name, r_name, α, p₀, B_read, hCNm, hCNN, hCNv, hENm, hENN, hrNm, hrNN,
        hα_ord, hα_m, hp₀G₀, hEval, hrt_all, hBmatch, hG_iff⟩ := exists_reading_for_code hG₀ hCm hev
      obtain ⟨A₁, -, he₁⟩ := exists_evalCodeOn_ext hV₀V₁ (hMN hX) hCm hev
      obtain ⟨-, -, E₁, -, α₁, -, r₁, -, hce₁, hd0₁, hA₁⟩ := id he₁
      have hp₀_p : p₀ ∈ projImage P (forgetZero c n k) G₁ := hproj.symm ▸ hp₀G₀
      obtain ⟨q₀, hq₀G₁, -, hq₀p₀⟩ := exists_ext_proj_le hG₁ hp₀_p hG₁.one_mem
      have hres_def : Definable1 M.carrier fun q ↦
          Ensures c (zfNat (n + k)) q B_read ∨
          Ensures c (zfNat (n + k)) q (neg (tuples M.carrier c.X (zfNat (n + k))) B_read) := by
        have hBm : B_read ∈ M.carrier := TransitiveModel.trans hBnk hBmatch.1
        have hNm : neg (tuples M.carrier c.X (zfNat (n + k))) B_read ∈ M.carrier :=
          neg_mem _ hTnk _ hBm
        exact (((def_ensures c hnk_m).reindex (fun | 0 => 1 | _ => 0)).spec hBm
            |>.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ]).or
          (((def_ensures c hnk_m).reindex (fun | 0 => 1 | _ => 0)).spec hNm
            |>.of_iff fun _ _ ↦ by simp only [Function.comp_apply, envCons_zero, envCons_succ])
      have hres_d : ∀ q' ∈ Q.P, Q.Le q' q₀ → ∃ q'' ∈ Q.P, Q.Le q'' q' ∧
          (Ensures c (zfNat (n + k)) q'' B_read ∨
           Ensures c (zfNat (n + k)) q'' (neg (tuples M.carrier c.X (zfNat (n + k))) B_read)) := by
        intro q' hq' _
        obtain ⟨q'', hq''f, hq''b, hdec⟩ :=
          resolved c hnk_w hBmatch.1 q' (c.forest.mem_power.mp hq')
        exact ⟨q'', c.forest.mem_power.mpr hq''f,
          c.forest.le_iff.mpr ⟨hq''f, c.forest.mem_power.mp hq', hq''b⟩, hdec⟩
      obtain ⟨q, hqG₁, hdec, hqq₀⟩ := hG₁.meets_definable_denseBelow hq₀G₁ hres_def hres_d
      have hqP := hG₁.subset hqG₁
      have hqp₀ : P.Le (dropLast n q) p₀ :=
        (dropLast_le_of_le hqP (hG₁.subset hq₀G₁) hqq₀).trans hq₀p₀
      have hNotB : Ensures c (zfNat (n + k)) q
          (neg (tuples M.carrier c.X (zfNat (n + k))) B_read) := by
        rcases hdec with hEnsB | hEnsN
        · exfalso
          unfold Positive at hnp; push Not at hnp
          obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hno⟩ := hnp
          obtain ⟨D₀, hD₀m, hD₀X, hD₀c, hE₀D₀⟩ :=
            ccc_subset_ground_countable (extraZero_ccc c n) hG₀ hX hE₀m hE₀X hE₀c
          obtain ⟨α₀, hα₀, hα₀_cov⟩ := c.bound hD₀m hD₀c hD₀X
          obtain ⟨α₁', hα₁', hE₁'⟩ := hEnsB
          obtain ⟨δ, hδ, h1d, h2d⟩ := higher hα₀ hα₁'
          obtain ⟨y, hyL, hy_on⟩ := late_rectangle c hk_w (dropFirst_func c
            (c.forest.mem_power.mp hqP)) hδ
          have hyB : y ∉ B := hno y
            ((mem_tuples (hMN hX) hk_w).mpr ((mem_tuples hX hk_w).mp hyL.1))
            hyL.2.1 (fun j hj hmem ↦
              hyL.2.2 j hj (c.old_mono (sub_stage hδ h1d) (hα₀_cov (hE₀D₀ hmem))))
          have hfs := ensures_fiberSlice_of_ensures hqP hyL hy_on
            (fun t ht ho ↦ hE₁' t (ht.earlier (sub_stage hδ h2d)) ho) hδ
          have hdlG₀ : dropLast n q ∈ G₀ := by
            rw [← hproj]
            refine ⟨c.forest.mem_power.mpr (dropLast_func (c.forest.mem_power.mp hqP)), q, hqG₁, ?_⟩
            rw [apply_forgetZero c hqP]
            exact P.le_refl _ (c.forest.mem_power.mpr (dropLast_func (c.forest.mem_power.mp hqP)))
          exact hyB ((hG_iff y hyL.1).mpr ⟨dropLast n q, hdlG₀, hfs⟩)
        · exact hEnsN
      have h0_fs : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
        mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩⟩
      have hce₁' : IsCodeEval V₁ (cantorRealsIn V₁) (zfNat k)
          (val (projImage P (forgetZero c n k) G₁) C_name) E₁ α₁ r₁ := by
        rwa [hproj, hCNv]
      have hrtG₀ := hrt_all (projImage P (forgetZero c n k) G₁)
        (projImage_generic (hasProjection_extraZero c n k) hG₁) hp₀_p
      have hnot := (sacks_eval_iff_ensures hCNm hCNN hENm hENN hrNm hrNN (hG₀.subset hp₀G₀)
        hα_ord hα_m hEval hG₁ hp₀_p hce₁' α hα_ord (fun _ h ↦ h) ∅ h0_fs
        hrtG₀.1 hd0₁ hrtG₀.2 p₀ hp₀_p (P.le_refl p₀ (hG₀.subset hp₀G₀)) B_read hBmatch
        q hqG₁ hqp₀).2 hNotB
      rw [← hA₁] at he₁
      exact fun hev_z ↦ hnot ((evalCodeOn_iff_of_hasEval he₁).mp hev_z)
  code_pos_mem_quotient n k G₀ hG₀ C B hCm hev hpos := by
    dsimp only [StrongThetaTower.zero', FullThetaTower.zero'] at hG₀ hCm hev hpos ⊢
    let P := extraZero c n
    let Q := extraZero c (n + k)
    let V₀ := (M.extend P hG₀).carrier
    have hX := c.mem_X
    have hMN : M.carrier ⊆ V₀ := subset_genericExtension P hG₀.one_mem
    cases k with
    | zero =>
      have hone_qc : Q.one ∈ quotientCarrier P Q (forgetZero c n 0) G₀ :=
        (mem_quotientCarrier (hπ := hasProjection_extraZero c n 0) hG₀).mpr
          ⟨Q.one_mem_P, by
            have heq : apply (forgetZero c n 0) Q.one = P.one := by
              rw [apply_forgetZero c Q.one_mem_P]
              refine func_ext (dropLast_func (c.forest.mem_power.mp Q.one_mem_P))
                (c.forest.mem_power.mp P.one_mem_P) fun i hi ↦ ?_
              obtain ⟨j, rfl⟩ := index_cases hi
              rw [apply_dropLast (c.forest.mem_power.mp Q.one_mem_P) hi]
              change apply (zfFinSeq (n + 0) fun _ ↦ rndBinSeqs) (zfNat j.val) =
                apply (zfFinSeq n fun _ ↦ rndBinSeqs) (zfNat j.val)
              rw [tuple_apply (i := ⟨j.val, by omega⟩), tuple_apply (i := j)]
            rw [heq]; exact hG₀.one_mem⟩
      obtain ⟨A₀, -, he₀⟩ := exists_evalCodeOn_ext (fun _ h ↦ h) (hMN hX) hCm hev
      obtain ⟨t, ht, -, -, htB⟩ := hpos ∅ (empty_mem V₀) (ZFSet.empty_subset _)
        ⟨∅, empty_mem V₀,
          ⟨ZFSet.empty_subset _, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩,
          fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
      have hte : t = ∅ := ZFSet.ext fun z ↦
        ⟨fun hz ↦ by
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp
            (((mem_tuples (hMN hX) (zfNat_mem_omega 0)).mp ht).1 hz)
          simp [zfNat] at hi,
          fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      have h0B : (∅ : ZFSet.{u}) ∈ B := hte ▸ htB
      refine ⟨Q.one, hone_qc, fun G₁ hG₁ _ hproj ↦ ?_⟩
      have hV₀V₁ : V₀ ⊆ (M.extend Q hG₁).carrier := fun z hz ↦ by
        have h := projImage_ext_sub (hasProjection_extraZero c n 0) hG₁
        exact h (by change z ∈ genericExtension _ _ _ at hz ⊢; rwa [hproj])
      obtain ⟨A₁, -, he₁⟩ := exists_evalCodeOn_ext hV₀V₁ (hMN hX) hCm hev
      have h0_mem : dropFirst n 0 (val G₁ (sacksTupleName c (n + 0))) = ∅ :=
        ZFSet.ext fun z ↦ ⟨fun hz ↦ by
          obtain ⟨a, ha, _, _, rfl⟩ := ZFSet.mem_prod.mp
            ((tuple_func (A := ∅) fun i : Fin 0 ↦ Fin.elim0 i).1 hz)
          simp [zfNat] at ha,
          fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
      have h0_c0 : (∅ : ZFSet.{u}) ∈ tuples V₀ (cantorRealsIn V₀) (zfNat 0) :=
        (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
          ⟨ZFSet.empty_subset _, fun _ h ↦ by simp [zfNat] at h⟩
      rw [h0_mem, ← evalCodeOn_abs hV₀V₁ h0_c0 ⟨A₀, by
          obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he₀
          rw [← hA]; exact app_mem E hEm ∅ (empty_mem V₀), he₀⟩
        ⟨A₁, by
          obtain ⟨_, _, E, hEm, _, _, _, _, _, _, hA⟩ := he₁
          rw [← hA]; exact app_mem E hEm ∅ (empty_mem _), he₁⟩,
        evalCodeOn_iff_of_hasEval he₀]
      exact (evalCodeOn_agrees_with_X (hMN hX)
        (fun _ hx ↦ cantorRealsIn_sub_of_subset hMN (c.points hx)) hev he₀ ∅ (hte ▸ ht)).mp h0B
    | succ k' =>
      let k := k' + 1
      have hk_w := zfNat_mem_omega.{u} k
      have hk_m : zfNat.{u} k ∈ M.carrier := TransitiveModel.trans (M := M.carrier) omega_mem hk_w
      have hnk_w := zfNat_mem_omega.{u} (n + k)
      have hnk_m : zfNat.{u} (n + k) ∈ M.carrier :=
        TransitiveModel.trans (M := M.carrier) omega_mem hnk_w
      have hTk : tuples M.carrier c.X (zfNat k) ∈ M.carrier := tuples_mem _ hX _ hk_m
      have hBnk : borel M.carrier c.X (zfNat (n + k)) ∈ M.carrier := borel_mem _ hX _ hnk_m
      obtain ⟨C_name, E_name, r_name, α, p₀, B_read, hCNm, hCNN, hCNv, hENm, hENN, hrNm, hrNN,
        hα_ord, hα_m, hp₀G₀, hEval, hrt_all, hBmatch, hG_iff⟩ := exists_reading_for_code hG₀ hCm hev
      have hBm : B_read ∈ M.carrier := TransitiveModel.trans hBnk hBmatch.1
      have hDA_def : Definable1 M.carrier fun r₀ ↦
          P.Le r₀ p₀ ∧
          ((∃ q ∈ Q.P, apply (forgetZero c n k) q = r₀ ∧ Ensures c (zfNat (n + k)) q B_read) ∨
           ∀ q ∈ Q.P, P.Le (apply (forgetZero c n k) q) r₀ →
             ¬ Ensures c (zfNat (n + k)) q B_read) := by
        have hQm := Q.P_mem
        have hfm := (hasProjection_extraZero c n k).mem
        have hle_p0 : Definable1 M.carrier fun r₀ ↦ P.Le r₀ p₀ :=
          (((CapturePatterns.le_def P).reindex (fun | 0 => 1 | _ => 0)).spec
            (TransitiveModel.trans P.P_mem (hG₀.subset hp₀G₀))).of_iff fun _ _ ↦ by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have hens_B : Definable1 M.carrier fun q ↦ Ensures c (zfNat (n + k)) q B_read :=
          (((def_ensures c hnk_m).reindex (fun | 0 => 1 | _ => 0)).spec hBm).of_iff fun _ _ ↦ by
            simp only [Function.comp_apply, envCons_zero, envCons_succ]
        have happ_g : Definable2 M.carrier fun q r₀ ↦ apply (forgetZero c n k) q = r₀ :=
          (((def_app (V := M.carrier)).reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec hfm).of_iff
            fun _ _ ↦ by
              simp only [Function.comp_apply, envCons_zero, envCons_succ]
              exact eq_comm
        have hd1 : Definable1 M.carrier fun r₀ ↦
            ∃ q ∈ Q.P, apply (forgetZero c n k) q = r₀ ∧ Ensures c (zfNat (n + k)) q B_read :=
          (DefinablePred.bex_const (TransitiveModel.trans (M := M.carrier)) hQm
            ((happ_g.reindex (fun | 0 => 0 | _ => 1)).and
              (hens_B.reindex (fun _ ↦ 0)))).of_iff fun _ _ ↦ Iff.rfl
        have hd2 : Definable1 M.carrier fun r₀ ↦
            ∀ q ∈ Q.P, P.Le (apply (forgetZero c n k) q) r₀ →
              ¬ Ensures c (zfNat (n + k)) q B_read := by
          have hinner : DefinablePred M.carrier fun ρ ↦
              ∃ w ∈ M.carrier, apply (forgetZero c n k) (ρ 0) = w ∧ P.Le w (ρ 1) :=
            DefinablePred.ex ((happ_g.reindex (fun | 0 => 1 | _ => 0)).and
              ((CapturePatterns.le_def P).reindex (fun | 0 => 0 | _ => 2)))
          have hinner' : DefinablePred M.carrier fun ρ ↦
              P.Le (apply (forgetZero c n k) (ρ 0)) (ρ 1) →
                ¬ Ensures c (zfNat (n + k)) (ρ 0) B_read :=
            (hinner.imp ((hens_B.reindex (fun _ ↦ 0)).not)).of_iff fun ρ hρ ↦ by
              constructor
              · intro h hle; exact h ⟨_, app_mem _ hfm (ρ 0) (hρ 0), rfl, hle⟩
              · rintro h ⟨_, _, rfl, hle⟩; exact h hle
          exact (DefinablePred.ball_const (TransitiveModel.trans (M := M.carrier)) hQm hinner')
            |>.of_iff fun _ _ ↦ Iff.rfl
        exact hle_p0.and (hd1.or hd2)
      have hDA_d : ∀ q' ∈ P.P, P.Le q' p₀ → ∃ r₀ ∈ P.P, P.Le r₀ q' ∧
          P.Le r₀ p₀ ∧
          ((∃ q ∈ Q.P, apply (forgetZero c n k) q = r₀ ∧ Ensures c (zfNat (n + k)) q B_read) ∨
           ∀ q ∈ Q.P, P.Le (apply (forgetZero c n k) q) r₀ →
             ¬ Ensures c (zfNat (n + k)) q B_read) := by
        intro q' hq' hq'p₀
        by_cases h : ∃ q ∈ Q.P, P.Le (apply (forgetZero c n k) q) q' ∧
            Ensures c (zfNat (n + k)) q B_read
        · obtain ⟨q, hqQ, hle, hens⟩ := h
          exact ⟨apply (forgetZero c n k) q,
            apply_mem_codomain (hasProjection_extraZero c n k).func hqQ,
            hle, hle.trans hq'p₀, .inl ⟨q, hqQ, rfl, hens⟩⟩
        · push Not at h
          exact ⟨q', hq', P.le_refl q' hq', hq'p₀, .inr h⟩
      obtain ⟨r₀, hr₀G₀, hr₀D, -⟩ := hG₀.meets_definable_denseBelow hp₀G₀ hDA_def hDA_d
      rcases hr₀D.2 with ⟨q, hqQ, hgq, hens_q⟩ | hnone
      · refine ⟨q, (mem_quotientCarrier (hπ := hasProjection_extraZero c n k) hG₀).mpr
          ⟨hqQ, hgq.symm ▸ hr₀G₀⟩, fun G₁ hG₁ hqG₁ hproj ↦ ?_⟩
        have hV₀V₁ : V₀ ⊆ (M.extend Q hG₁).carrier := fun z hz ↦ by
          have h := projImage_ext_sub (hasProjection_extraZero c n k) hG₁
          exact h (by change z ∈ genericExtension _ _ _ at hz ⊢; rwa [hproj])
        obtain ⟨A₁, -, he₁⟩ := exists_evalCodeOn_ext hV₀V₁ (hMN hX) hCm hev
        obtain ⟨-, -, E₁, -, α₁, -, r₁, -, hce₁, hd0₁, hA₁⟩ := id he₁
        have hp₀_p : p₀ ∈ projImage P (forgetZero c n k) G₁ := hproj.symm ▸ hp₀G₀
        have hqp₀ : P.Le (dropLast n q) p₀ := by
          rw [← apply_forgetZero c hqQ, hgq]; exact hr₀D.1
        have h0_fs : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
          mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
            ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ by simp [zfNat] at h⟩⟩
        have hce₁' : IsCodeEval (M.extend Q hG₁).carrier
            (cantorRealsIn (M.extend Q hG₁).carrier) (zfNat k)
            (val (projImage P (forgetZero c n k) G₁) C_name) E₁ α₁ r₁ := by
          rwa [hproj, hCNv]
        have hrtG₀ := hrt_all (projImage P (forgetZero c n k) G₁)
          (projImage_generic (hasProjection_extraZero c n k) hG₁) hp₀_p
        have hmem := (sacks_eval_iff_ensures hCNm hCNN hENm hENN hrNm hrNN (hG₀.subset hp₀G₀)
          hα_ord hα_m hEval hG₁ hp₀_p hce₁' α hα_ord (fun _ h ↦ h) ∅ h0_fs
          hrtG₀.1 hd0₁ hrtG₀.2 p₀ hp₀_p (P.le_refl p₀ (hG₀.subset hp₀G₀)) B_read hBmatch
          q hqG₁ hqp₀).1 hens_q
        rw [← hA₁] at he₁
        exact (evalCodeOn_iff_of_hasEval he₁).mpr hmem
      · exfalso
        have hr₀P := hG₀.subset hr₀G₀
        let qtop := concatTuple n k r₀ (c.forest.power k).one
        have hqtop_f : ZFSet.IsFunc (zfNat (n + k)) c.J qtop := tuple_func fun i ↦ by
          split_ifs with hi
          · exact apply_mem_codomain (c.forest.mem_power.mp hr₀P) (index_mem ⟨i.val, hi⟩)
          · exact apply_mem_codomain (c.forest.mem_power.mp (c.forest.power k).one_mem_P)
              (index_mem ⟨i.val - n, by omega⟩)
        have hdl_qtop : dropLast n qtop = r₀ := by
          refine func_ext (dropLast_func hqtop_f) (c.forest.mem_power.mp hr₀P) fun i hi ↦ ?_
          obtain ⟨j, rfl⟩ := index_cases hi
          rw [apply_dropLast hqtop_f hi]
          change apply (zfFinSeq (n + k) fun s : Fin (n + k) ↦
            if s.val < n then apply r₀ (zfNat s.val)
            else apply (c.forest.power k).one (zfNat (s.val - n))) (zfNat j.val) = _
          rw [tuple_apply (i := ⟨j.val, by omega⟩)]
          simp [j.isLt]
        obtain ⟨α₀, hα₀, hom⟩ :=
          (resolved c hnk_w hBmatch.1).omit hnk_w hqtop_f hBm fun q hqf hqb hens ↦ by
            have hqQ := c.forest.mem_power.mpr hqf
            have hgq : P.Le (apply (forgetZero c n k) q) r₀ := by
              rw [apply_forgetZero c hqQ, ← hdl_qtop]
              refine c.forest.le_iff.mpr ⟨dropLast_func hqf, dropLast_func hqtop_f, fun i hi ↦ ?_⟩
              have hi_nk : i ∈ zfNat (n + k) := by
                obtain ⟨j, rfl⟩ := index_cases hi; exact index_mem (Fin.castAdd k j)
              rw [apply_dropLast hqf hi, apply_dropLast hqtop_f hi]
              exact hqb i hi_nk
            exact hnone q hqQ hgq hens
        have hold_cnt : IsCountableIn V₀ (c.old α₀) :=
          let ⟨g, hgm, hgf, hgi⟩ := c.count_old hα₀; ⟨g, hMN hgm, hgf, hgi⟩
        obtain ⟨y, hyT, hyd, hya, hyB⟩ := hpos (c.old α₀) (hMN (c.mem_old hα₀))
          (c.old_sub hα₀) hold_cnt
        have hyTk : y ∈ tuples M.carrier c.X (zfNat k) :=
          (mem_tuples hX hk_w).mpr ((mem_tuples (hMN hX) hk_w).mp hyT)
        obtain ⟨r, hrG, hens_r⟩ := (hG_iff y hyTk).mp hyB
        obtain ⟨r_c, hrcG, hrc_r, hrc_0⟩ := hG₀.directed hrG hr₀G₀
        obtain ⟨β, hβ, hens_β⟩ := hens_r.below (c.forest.le_iff.mp hrc_r).2.2
        have hy_ran_m : ran y ∈ M.carrier := ran_mem (TransitiveModel.trans hTk hyTk)
        have hy_ran_s : ran y ⊆ c.X := fun z hz ↦ by
          obtain ⟨i, hi⟩ := mem_ran.mp hz
          exact (ZFSet.pair_mem_prod.mp (((mem_tuples hX hk_w).mp hyTk).1 hi)).2
        have hy_ran_c : IsCountableIn M.carrier (ran y) :=
          countable_range hk_m (isCountableIn_of_subset hk_m omega_mem
            (fun _ hi ↦ by obtain ⟨j, rfl⟩ := index_cases hi; exact zfNat_mem_omega j.val)
            isCountableIn_omega) (TransitiveModel.trans hTk hyTk)
            ((mem_tuples hX hk_w).mp hyTk)
        obtain ⟨γ, hγ, hγ_cov⟩ := c.bound hy_ran_m hy_ran_c hy_ran_s
        obtain ⟨δ₁, hδ₁, h1a, h1b⟩ := higher hα₀ hβ
        obtain ⟨δ, hδ, h2a, h2b⟩ := higher hδ₁ hγ
        obtain ⟨x, hxL, hx_on⟩ := late_rectangle c (zfNat_mem_omega n)
          (c.forest.mem_power.mp (hG₀.subset hrcG)) hδ
        have hx_in : x ∈ fiberSlice c n k B_read y :=
          hens_β x (hxL.earlier (sub_stage hδ
            ((isOrdinal_aleph1In.mem hδ).isTransitive δ₁ h2a h1b))) hx_on
        have hct_late : Late c (zfNat (n + k)) α₀ (concatTuple n k x y) := by
          refine ⟨concatTuple_mem_tuples hX hxL.1 hyTk, ?_, ?_⟩
          · intro i hi j hj hij
            obtain ⟨i, rfl⟩ := index_cases hi
            obtain ⟨j, rfl⟩ := index_cases hj
            have hval (m : Fin (n + k)) :
                apply (concatTuple n k x y) (zfNat m.val) =
                  if m.val < n then apply x (zfNat m.val)
                  else apply y (zfNat (m.val - n)) :=
              tuple_apply (f := fun s : Fin (n + k) ↦
                if s.val < n then apply x (zfNat s.val)
                else apply y (zfNat (s.val - n))) m
            rw [hval i, hval j] at hij
            split_ifs at hij with hi' hj' hj'
            · exact hxL.2.1 _ (index_mem ⟨i.val, hi'⟩) _ (index_mem ⟨j.val, hj'⟩) hij
            · exfalso
              have hmemR : apply x (zfNat i.val) ∈ ran y := by
                rw [hij]
                exact mem_ran.mpr ⟨zfNat (j.val - n),
                  graph ((mem_tuples hX hk_w).mp hyTk) (index_mem ⟨j.val - n, by omega⟩)⟩
              exact hxL.2.2 _ (index_mem ⟨i.val, hi'⟩)
                (c.old_mono (sub_stage hδ h2b) (hγ_cov hmemR))
            · exfalso
              have hmemR : apply x (zfNat j.val) ∈ ran y := by
                rw [← hij]
                exact mem_ran.mpr ⟨zfNat (i.val - n),
                  graph ((mem_tuples hX hk_w).mp hyTk) (index_mem ⟨i.val - n, by omega⟩)⟩
              exact hxL.2.2 _ (index_mem ⟨j.val, hj'⟩)
                (c.old_mono (sub_stage hδ h2b) (hγ_cov hmemR))
            · have h := hyd _ (index_mem ⟨i.val - n, by omega⟩)
                _ (index_mem ⟨j.val - n, by omega⟩) hij
              exact congrArg zfNat (by have := zfNat_injective h; dsimp only at this; omega)
          · intro i hi
            obtain ⟨i, rfl⟩ := index_cases hi
            have hval : apply (concatTuple n k x y) (zfNat i.val) =
                if i.val < n then apply x (zfNat i.val)
                else apply y (zfNat (i.val - n)) :=
              tuple_apply (f := fun s : Fin (n + k) ↦
                if s.val < n then apply x (zfNat s.val)
                else apply y (zfNat (s.val - n))) i
            rw [hval]
            split_ifs with hi'
            · exact (hxL.earlier (sub_stage hδ
                ((isOrdinal_aleph1In.mem hδ).isTransitive δ₁ h2a h1a))).2.2
                _ (index_mem ⟨i.val, hi'⟩)
            · exact hya _ (index_mem ⟨i.val - n, by omega⟩)
        have hct_on : On (zfNat (n + k)) (concatTuple n k x y) qtop := by
          intro i hi
          obtain ⟨i, rfl⟩ := index_cases hi
          have hval : apply (concatTuple n k x y) (zfNat i.val) =
              if i.val < n then apply x (zfNat i.val)
              else apply y (zfNat (i.val - n)) :=
            tuple_apply (f := fun s : Fin (n + k) ↦
              if s.val < n then apply x (zfNat s.val)
              else apply y (zfNat (s.val - n))) i
          have hqval : apply qtop (zfNat i.val) =
              if i.val < n then apply r₀ (zfNat i.val)
              else apply (c.forest.power k).one (zfNat (i.val - n)) :=
            tuple_apply (f := fun s : Fin (n + k) ↦
              if s.val < n then apply r₀ (zfNat s.val)
              else apply (c.forest.power k).one (zfNat (s.val - n))) i
          rw [hval, hqval]
          split_ifs with hi'
          · intro t ht hm
            exact (c.forest.le_iff.mp hrc_0).2.2 _ (index_mem ⟨i.val, hi'⟩)
              (hx_on _ (index_mem ⟨i.val, hi'⟩) t ht hm)
          · intro t ht _
            have hone : apply (c.forest.power k).one (zfNat (i.val - n)) = rndBinSeqs :=
              tuple_apply (f := fun _ : Fin k ↦ rndBinSeqs) ⟨i.val - n, by omega⟩
            rwa [hone]
        exact (mem_neg.mp (hom _ hct_late hct_on)).2 (mem_fiberSlice.mp hx_in).2

end TopologyByExample.Forcing.CaptureTheta
