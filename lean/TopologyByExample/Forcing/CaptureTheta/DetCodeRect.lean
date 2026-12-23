/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.DetCodeOps
public import TopologyByExample.Forcing.CaptureTheta.TupleNames
public import TopologyByExample.Forcing.CaptureTheta.RectBorel

/-!
# Padding, Cantor lifting, first-block substitution, and tree-rectangle codes

We complete the deterministic Borel-code toolkit needed by `ReadTupleTower`:

1. `hasEval_padRight`, `evalCodeOn_padRight`: any deterministic code `C` of
   arity `n` is already a valid deterministic code of arity `n + k`, and
   `evalCodeOn W (n + k) C z ↔ evalCodeOn W n C (dropLast n z)`.
2. `evalCodeOn_interCode_of_sub`: `interCode V n F` (formed using `V`'s
   powerset) evaluates identically as the countable intersection in every
   transitive extension `W ⊇ V`.
3. `hasEval_cantor_lift` / `isCodeEval_cantor_lift`: every well-founded
   deterministic Borel-code evaluation on `cantorRealsIn V` lifts canonically
   to a well-founded evaluation on `cantorRealsIn W` in every transitive
   extension `W ⊇ V`, with the exact same domain and ordinal rank function.
4. `exists_substFirstCode`: given a deterministic code `C ∈ V` of arity
   `l + n` (`0 < n`) and a fixed Cantor tuple `z_l ∈ (2^ω)^l` in `V`, builds
   a deterministic code `C' ∈ V` of arity `n` whose `evalCodeOn` in ANY
   transitive extension `W ⊇ V` equals `evalCodeOn W (l + n) C (concatTuple l n z_l v)`.
5. `prefixCode`, `coordBodyCode`, `rectCode`, `evalCodeOn_rectCode`: explicit
   deterministic code of arity `n` (`0 < n`) evaluating on `(2^ω)^n` in ANY
   `W ⊇ V` to `{ z | ∀ i < n, InTreeBody (apply z i) (apply p i) }`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {X C z z_l : ZFSet.{u}} {n l k : ℕ}

/-! ### 0. Tiny helpers -/

private theorem tag_ne01 : zfNat.{u} 0 ≠ zfNat 1 := by
  intro h; have := zfNat_injective h; omega

private theorem tag_ne02 {y : ZFSet.{u}} : zfNat.{u} 0 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 0 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  simp [zfNat] at hm

private theorem tag_ne12 {y : ZFSet.{u}} : zfNat.{u} 1 ≠ ZFSet.pair (zfNat 2) y := by
  intro h
  have hm : ({zfNat.{u} 2} : ZFSet.{u}) ∈ zfNat.{u} 1 :=
    h ▸ by unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have heq : ({zfNat.{u} 2} : ZFSet.{u}) = ∅ := by simpa [zfNat] using hm
  exact ZFSet.notMem_empty _ (heq ▸ ZFSet.mem_singleton.mpr rfl)

private theorem pair_lr_mem' {a b : ZFSet.{u}} (hp : ZFSet.pair a b ∈ V) : a ∈ V ∧ b ∈ V :=
  ⟨TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair; exact ZFSet.mem_insert _ _)) (ZFSet.mem_singleton.mpr rfl),
   TransitiveModel.trans (TransitiveModel.trans hp (by
      unfold ZFSet.pair
      exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
      (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

private theorem codeBase_mem_of_model (V : Set ZFSet.{u}) [TransitiveModel V] (n : ℕ) :
    codeBase.{u} (zfNat n) ∈ V := by
  have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have h2m : zfNat.{u} 2 ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega n)
  have hpm := prod_mem omega_mem (prod_mem hnm (prod_mem omega_mem omega_mem))
  have hdef : Definable1 V fun y ↦
      ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) := by zfdef
  have hlbl := union_mem (insert_mem h0m (singleton_mem h1m))
    (sep_mem_of_definable hdef hpm)
  exact prod_mem (finSeqs_mem_of_mem omega_mem) hlbl

private theorem code_dom_sub_finSeqs {C E α r : ZFSet.{u}} {m : ℕ}
    (hCsub : C ⊆ codeBase (zfNat m)) (hev : IsCodeEval V X (zfNat m) C E α r)
    {s : ZFSet.{u}} (hs : s ∈ dom E) : s ∈ finSeqs ZFSet.omega.{u} := by
  rcases hev.node s hs with ⟨_, _, _, _, _, _, h, _⟩ | ⟨h, _, _, _⟩ | ⟨h, _, _⟩ <;>
    exact (ZFSet.pair_mem_prod.mp (hCsub h)).1

/-- Helper: `concatTuple l n z_l v` lies in `tuples W (cantorRealsIn W) (zfNat (l + n))`. -/
theorem concatTuple_mem_cantor {v : ZFSet.{u}}
    (hzl : z_l ∈ tuples W (cantorRealsIn W) (zfNat l))
    (hv : v ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    concatTuple l n z_l v ∈ tuples W (cantorRealsIn W) (zfNat (l + n)) :=
  concatTuple_mem_tuples cantorRealsIn_mem hzl hv

/-- For `i < l`, `apply (concatTuple l n z_l v) (zfNat i) = apply z_l (zfNat i)`. -/
theorem apply_concatTuple_lt' {v : ZFSet.{u}} {i : ℕ} (hi : i < l) :
    apply (concatTuple l n z_l v) (zfNat i) = apply z_l (zfNat i) := by
  have h := tuple_apply (f := fun s : Fin (l + n) ↦
    if s.val < l then apply z_l (zfNat s.val) else apply v (zfNat (s.val - l)))
    ⟨i, by omega⟩
  simpa [concatTuple, hi] using h

/-- For `i < n`, `apply (concatTuple l n z_l v) (zfNat (l + i)) = apply v (zfNat i)`. -/
theorem apply_concatTuple_add' {v : ZFSet.{u}} {i : ℕ} (hi : i < n) :
    apply (concatTuple l n z_l v) (zfNat (l + i)) = apply v (zfNat i) := by
  have h := tuple_apply (f := fun s : Fin (l + n) ↦
    if s.val < l then apply z_l (zfNat s.val) else apply v (zfNat (s.val - l)))
    ⟨l + i, by omega⟩
  simpa [concatTuple, show ¬ (l + i < l) by omega] using h

/-! ### 1. Right-padding invariance (`n ↦ n + k`) -/

/-- `codeBase (zfNat n) ⊆ codeBase (zfNat (n + k))`. -/
theorem codeBase_mono_add (n k : ℕ) :
    codeBase.{u} (zfNat n) ⊆ codeBase.{u} (zfNat (n + k)) := by
  intro w hw
  obtain ⟨s, hs, lbl, hlbl, rfl⟩ := ZFSet.mem_prod.mp hw
  refine ZFSet.pair_mem_prod.mpr ⟨hs, ?_⟩
  rcases ZFSet.mem_union.mp hlbl with h01 | h2
  · exact ZFSet.mem_union.mpr (.inl h01)
  · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp h2
    have hi' : i ∈ zfNat.{u} (n + k) := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hi) (Nat.le_add_right n k))
    exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
       i, hi', j, hj, b, hb, rfl⟩))

/-- Any evaluation of a code `C` of arity `n` lifts to an evaluation of the exact
same code `C` of arity `n + k` on the preimage under `dropLast n`. -/
theorem hasEval_padRight {A : ZFSet.{u}} (hX : X ∈ V) (k : ℕ)
    (hev : HasEval V X (zfNat n) C A) :
    HasEval V X (zfNat (n + k)) C
      (ZFSet.sep (fun t ↦ dropLast n t ∈ A) (tuples V X (zfNat (n + k)))) := by
  obtain ⟨hCsub, hdet, E, hEm, α, hαm, r, hrm, hce, hd0, hA⟩ := hev
  have hnk_m : zfNat.{u} (n + k) ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega (n + k))
  have hnm : zfNat.{u} n ∈ V := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have htnk := tuples_mem _ hX _ hnk_m
  have htn := tuples_mem _ hX _ hnm
  have hdl_def : Definable2 V fun t u ↦
      t ∈ tuples V X (zfNat (n + k)) ∧ u = dropLast n t := by
    have h : Definable2 V fun t u ↦ t ∈ tuples V X (zfNat (n + k)) ∧
        u ∈ tuples V X (zfNat n) ∧ ∀ i ∈ zfNat n, apply u i = apply t i := by
      zfdef [def_app, app_mem (V := V)]
    refine h.of_iff fun ρ _ ↦ and_congr_right fun ht ↦ ?_
    have htf := (mem_tuples hX (zfNat_mem_omega (n + k))).mp ht
    constructor
    · rintro ⟨hu, hall⟩
      have huf := (mem_tuples hX (zfNat_mem_omega n)).mp hu
      refine ZFSet.ext fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩
      · obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hw)
        have hya : y = apply (dropLast n (ρ 0)) a :=
          (apply_eq_of_mem (isFunction_of_isFunc huf) hw).symm.trans
            ((hall a ha).trans (apply_dropLast htf ha).symm)
        exact hya ▸ pair_apply_mem (isFunction_of_isFunc (dropLast_func htf))
          ((dom_eq_of_isFunc (dropLast_func htf)).symm ▸ ha)
      · obtain ⟨a, ha, y, _, rfl⟩ := ZFSet.mem_prod.mp ((dropLast_func htf).1 hw)
        have hya : y = apply (ρ 1) a :=
          (apply_eq_of_mem (isFunction_of_isFunc (dropLast_func htf)) hw).symm.trans
            ((apply_dropLast htf ha).trans (hall a ha).symm)
        exact hya ▸ pair_apply_mem (isFunction_of_isFunc huf)
          ((dom_eq_of_isFunc huf).symm ▸ ha)
    · intro he; rw [he]
      exact ⟨(mem_tuples hX (zfNat_mem_omega n)).mpr (dropLast_func htf),
        fun i hi ↦ apply_dropLast htf hi⟩
  have hpull_mem : ∀ B ∈ V,
      ZFSet.sep (fun t ↦ dropLast n t ∈ B) (tuples V X (zfNat (n + k))) ∈ V := fun B hBm ↦ by
    have hdef : Definable1 V fun t ↦
        ∃ u ∈ B, t ∈ tuples V X (zfNat (n + k)) ∧ u = dropLast n t := by
      zfdef [hdl_def]
    refine (show ZFSet.sep (fun t ↦ dropLast n t ∈ B) (tuples V X (zfNat (n + k))) =
        ZFSet.sep (fun t ↦ ∃ u ∈ B, t ∈ tuples V X (zfNat (n + k)) ∧ u = dropLast n t)
          (tuples V X (zfNat (n + k))) from ZFSet.ext fun t ↦ by
        simp only [ZFSet.mem_sep]
        exact and_congr_right fun ht ↦
          ⟨fun h ↦ ⟨dropLast n t, h, ht, rfl⟩, fun ⟨_, hu, _, he⟩ ↦ he ▸ hu⟩) ▸
      sep_mem_of_definable hdef htnk
  have hE'_def : Definable2 V fun s B' ↦
      s ∈ dom E ∧ B' = ZFSet.sep (fun t ↦ dropLast n t ∈ apply E s)
        (tuples V X (zfNat (n + k))) := by
    have h : Definable2 V fun s B' ↦ s ∈ dom E ∧ ∀ t ∈ V, t ∈ B' ↔
        t ∈ tuples V X (zfNat (n + k)) ∧ ∃ u ∈ apply E s,
          t ∈ tuples V X (zfNat (n + k)) ∧ u = dropLast n t := by
      zfdef [def_dom, def_app, app_mem, hdl_def]
    refine h.of_iff fun ρ hρ ↦ and_congr_right fun _ ↦ ⟨fun hall ↦ ZFSet.ext fun t ↦ ?_,
      fun he t _ ↦ ?_⟩
    · by_cases ht : t ∈ V
      · exact (hall t ht).trans (by
          simp only [ZFSet.mem_sep]
          exact and_congr_right fun ht' ↦
            ⟨fun ⟨_, hu, _, he⟩ ↦ he ▸ hu, fun hu ↦ ⟨dropLast n t, hu, ht', rfl⟩⟩)
      · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (ht (TransitiveModel.trans htnk (ZFSet.mem_sep.mp h1).1)).elim⟩
    · rw [show ρ 1 = ZFSet.sep (fun t ↦ dropLast n t ∈ apply E (ρ 0))
        (tuples V X (zfNat (n + k))) from he, ZFSet.mem_sep]
      exact and_congr_right fun ht' ↦
        ⟨fun hu ↦ ⟨dropLast n t, hu, ht', rfl⟩, fun ⟨_, hu, _, he'⟩ ↦ he' ▸ hu⟩
  let E' := ZFSet.pairSep (fun s B' ↦
      s ∈ dom E ∧ B' = ZFSet.sep (fun t ↦ dropLast n t ∈ apply E s)
        (tuples V X (zfNat (n + k))))
    (dom E) (powersetIn V (tuples V X (zfNat (n + k))))
  have hE'm : E' ∈ V := pairSep_mem hE'_def (dom_mem hEm) (powersetIn_mem htnk)
  have hE'f : IsFunction E' := ⟨fun w hw ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hw; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (Filling.pair_mem_pairSep.mp h1).2.2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have hdomE' : dom E' = dom E := ZFSet.ext fun s ↦ by
    rw [mem_dom]; constructor
    · rintro ⟨_, h⟩; exact (Filling.pair_mem_pairSep.mp h).1
    · intro hs
      have hBm := hpull_mem (apply E s)
        (apply_mem hEm (TransitiveModel.trans (dom_mem hEm) hs))
      exact ⟨_, Filling.pair_mem_pairSep.mpr
        ⟨hs, (mem_powersetIn htnk).mpr ⟨hBm, ZFSet.sep_subset⟩, hs, rfl⟩⟩
  have happE' : ∀ {s : ZFSet.{u}}, s ∈ dom E →
      apply E' s = ZFSet.sep (fun t ↦ dropLast n t ∈ apply E s)
        (tuples V X (zfNat (n + k))) :=
    fun {s} hs ↦ apply_eq_of_mem hE'f (Filling.pair_mem_pairSep.mpr
      ⟨hs, (mem_powersetIn htnk).mpr
        ⟨hpull_mem (apply E s)
          (apply_mem hEm (TransitiveModel.trans (dom_mem hEm) hs)), ZFSet.sep_subset⟩,
       hs, rfl⟩)
  refine ⟨fun w hw ↦ codeBase_mono_add n k (hCsub hw), hdet,
    E', hE'm, α, hαm, r, hrm,
    ⟨hce.ord, hE'f, hce.rFun, hce.dom_eq.trans hdomE'.symm,
      fun s hs ↦ hce.rank_mem s (hdomE' ▸ hs), fun s hs ↦ ?_⟩,
    hdomE'.symm ▸ hd0, by rw [happE' hd0, hA]⟩
  have hsE : s ∈ dom E := hdomE' ▸ hs
  rcases hce.node s hsE with ⟨i, hi, j, hj, b, hb, hC', hE'⟩ |
      ⟨hC', hsn, hrk, hE'⟩ | ⟨hC', hsn, hE'⟩
  · left
    have hi' : i ∈ zfNat.{u} (n + k) := by
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hi)
      exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (zfNat_mem_iff.mp hi) (Nat.le_add_right n k))
    refine ⟨i, hi', j, hj, b, hb, hC', ?_⟩
    rw [happE' hsE, hE']
    ext t; simp only [cylSet, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ ?_
    have htf := (mem_tuples hX (zfNat_mem_omega (n + k))).mp ht
    rw [and_iff_right ((mem_tuples hX (zfNat_mem_omega n)).mpr (dropLast_func htf)),
      apply_dropLast htf hi]
  · right; left
    refine ⟨hC', hdomE'.symm ▸ hsn, hrk, ?_⟩
    rw [happE' hsE, happE' hsn, hE']
    ext t; simp only [CaptureTraces.mem_neg, ZFSet.mem_sep]
    exact and_congr_right fun ht ↦ by
      have hdt := (mem_tuples hX (zfNat_mem_omega n)).mpr
        (dropLast_func ((mem_tuples hX (zfNat_mem_omega (n + k))).mp ht))
      exact ⟨fun ⟨_, hn⟩ h ↦ hn h.2, fun hn ↦ ⟨hdt, fun h ↦ hn ⟨ht, h⟩⟩⟩
  · right; right
    refine ⟨hC', fun m hm ↦ ⟨hdomE'.symm ▸ (hsn m hm).1, (hsn m hm).2⟩, ?_⟩
    rw [happE' hsE, hE']
    ext t; simp only [ZFSet.mem_sep]
    exact and_congr_right fun ht ↦ by
      have hdt := (mem_tuples hX (zfNat_mem_omega n)).mpr
        (dropLast_func ((mem_tuples hX (zfNat_mem_omega (n + k))).mp ht))
      rw [and_iff_right hdt]
      exact exists_congr fun m ↦ and_congr_right fun hm ↦ by
        rw [happE' (hsn m hm).1, ZFSet.mem_sep, and_iff_right ht]

/-- `evalCodeOn` on a right-padded deterministic code depends only on `dropLast n z`. -/
theorem evalCodeOn_padRight {A : ZFSet.{u}} (k : ℕ)
    (hev : HasEval W (cantorRealsIn W) (zfNat n) C A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat (n + k))) :
    evalCodeOn W (n + k) C z ↔ evalCodeOn W n C (dropLast n z) := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_padRight cantorRealsIn_mem k hev),
    evalCodeOn_iff_of_hasEval hev, ZFSet.mem_sep, and_iff_right hz]

/-! ### 2. Extension-invariant evaluation of `interCode`, `emptyCode`, `topCode` -/

/-- `interCode V n F` evaluates to the countable intersection of the evaluations
of `apply F k` in EVERY transitive extension `W ⊇ V`. -/
theorem hasEval_interCode_of_sub {F : ZFSet.{u}} (hVW : V ⊆ W) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {A : ZFSet.{u} → ZFSet.{u}}
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply F k) (A k)) :
    HasEval W (cantorRealsIn W) (zfNat n) (interCode V n F)
      (ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ A k)
        (tuples W (cantorRealsIn W) (zfNat n))) := by
  have hdom : ∀ k ∈ ZFSet.omega.{u}, ∀ s y,
      ZFSet.pair s y ∈ apply F k → s ∈ finSeqs ZFSet.omega.{u} := fun k hk _ _ h ↦
    (ZFSet.pair_mem_prod.mp (hsub k hk h)).1
  have hneg_sub : ∀ k ∈ ZFSet.omega.{u}, negCode (apply F k) ⊆ codeBase (zfNat n) := by
    intro k hk w hw
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
        ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨_, _, _, _, rfl, t, ht, rfl, hty⟩ := ZFSet.mem_pairSep.mp hsh
      obtain ⟨t', htf, y', hy', hp⟩ := ZFSet.mem_prod.mp (hsub k hk hty)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs htf (zfNat_mem_omega 0), hy'⟩
  let G := ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = negCode (apply F k))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hGm_V : G ∈ V := by
    have h0w := zfNat_mem_omega.{u} 0
    have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans omega_mem h0w
    have hmem_sh : ∀ {k w : ZFSet.{u}}, k ∈ ZFSet.omega.{u} →
        (w ∈ shiftRel (zfNat 0) (apply F k) ↔
          ∃ t y, ZFSet.pair t y ∈ apply F k ∧ w = ZFSet.pair (consSeq (zfNat 0) t) y) :=
      fun {k w} hk ↦ ⟨fun hw ↦ by
          obtain ⟨_, _, _, _, rfl, t, _, rfl, hty⟩ := ZFSet.mem_pairSep.mp hw
          exact ⟨t, _, hty, rfl⟩,
        fun ⟨t, y, hty, hw⟩ ↦ hw ▸ (mem_shiftTable h0w).mpr
          ⟨consSeq_mem_finSeqs (hdom k hk t y hty) h0w, mem_ran.mpr ⟨t, hty⟩,
            t, hdom k hk t y hty, rfl, hty⟩⟩
    have hdef : Definable2 V fun k C ↦ k ∈ ZFSet.omega.{u} ∧ C = negCode (apply F k) := by
      have h : Definable2 V fun k C ↦ k ∈ ZFSet.omega.{u} ∧ ∀ w ∈ V, w ∈ C ↔
          w = ZFSet.pair ∅ (zfNat 0) ∨
          ∃ t ∈ V, ∃ y ∈ V, ZFSet.pair t y ∈ apply F k ∧
            w = ZFSet.pair (consSeq (zfNat 0) t) y := by
        zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq,
          fun a ha b hb ↦ CaptureBorelStep.consSeq_mem (V := V) ha hb]
      refine h.of_iff fun ρ hρ ↦ and_congr_right fun hk ↦
        ⟨fun hall ↦ ZFSet.ext fun w ↦ ?_, fun he w _ ↦ ?_⟩
      · by_cases hw : w ∈ V
        · refine (hall w hw).trans ?_
          rw [negCode, ZFSet.mem_insert_iff, hmem_sh hk]
          exact or_congr_right ⟨fun ⟨t, _, y, _, ht, hw⟩ ↦ ⟨t, y, ht, hw⟩,
            fun ⟨t, y, ht, hw⟩ ↦
          let ⟨hl, hr⟩ := pair_lr_mem' (TransitiveModel.trans (apply_mem hF (hρ 0)) ht)
          ⟨t, hl, y, hr, ht, hw⟩⟩
        · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hw (TransitiveModel.trans (negCode_mem (apply_mem hF (hρ 0))) h1)).elim⟩
      · rw [show ρ 1 = negCode (apply F (ρ 0)) from he, negCode,
          ZFSet.mem_insert_iff, hmem_sh hk]
        exact or_congr_right ⟨fun ⟨t, y, ht, hw⟩ ↦
            let ⟨hl, hr⟩ := pair_lr_mem' (TransitiveModel.trans (apply_mem hF (hρ 0)) ht)
            ⟨t, hl, y, hr, ht, hw⟩,
          fun ⟨t, _, y, _, ht, hw⟩ ↦ ⟨t, y, ht, hw⟩⟩
    exact pairSep_mem hdef omega_mem (powersetIn_mem (codeBase_mem_of_model V n))
  have hGf : IsFunction G := ⟨fun w hw ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hw; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦
      (Filling.pair_mem_pairSep.mp h1).2.2.2.trans (Filling.pair_mem_pairSep.mp h2).2.2.2.symm⟩
  have hGapp : ∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} → apply G k = negCode (apply F k) :=
    fun {k} hk ↦ apply_eq_of_mem hGf (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn (codeBase_mem_of_model V n)).mpr
        ⟨negCode_mem (apply_mem hF (TransitiveModel.trans omega_mem hk)), hneg_sub k hk⟩, hk, rfl⟩)
  have hu := hasEval_unionCode cantorRealsIn_mem (hVW hGm_V)
    (fun k hk ↦ by rw [hGapp hk]; exact hneg_sub k hk)
    (fun k hk ↦ by rw [hGapp hk]; exact hasEval_negCode cantorRealsIn_mem (hev k hk))
  have hn := hasEval_negCode cantorRealsIn_mem hu
  have heq : tuples W (cantorRealsIn W) (zfNat n) \
      ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ tuples W (cantorRealsIn W) (zfNat n) \ A k)
        (tuples W (cantorRealsIn W) (zfNat n)) =
      ZFSet.sep (fun t ↦ ∀ k ∈ ZFSet.omega.{u}, t ∈ A k)
        (tuples W (cantorRealsIn W) (zfNat n)) := by
    ext t; simp only [ZFSet.mem_sdiff, ZFSet.mem_sep]
    exact ⟨fun ⟨ht, hno⟩ ↦ ⟨ht, fun k hk ↦ by by_contra h; exact hno ⟨ht, k, hk, ht, h⟩⟩,
      fun ⟨ht, hall⟩ ↦ ⟨ht, fun ⟨_, k, hk, _, h⟩ ↦ h (hall k hk)⟩⟩
  rwa [heq] at hn

/-- `evalCodeOn` on `interCode V n F` inside any transitive extension `W ⊇ V`. -/
theorem evalCodeOn_interCode_of_sub {F : ZFSet.{u}} (hVW : V ⊆ W) (hF : F ∈ V)
    (hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {A : ZFSet.{u} → ZFSet.{u}}
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply F k) (A k))
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (interCode V n F) z ↔
      ∀ k ∈ ZFSet.omega.{u}, evalCodeOn W n (apply F k) z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_interCode_of_sub hVW hF hsub hev),
    ZFSet.mem_sep, and_iff_right hz]
  exact forall₂_congr fun k hk ↦ (evalCodeOn_iff_of_hasEval (hev k hk)).symm

/-- `pairUnionCode V n C₁ C₂` evaluates to `A₁ ∪ A₂` in any `W ⊇ V`. -/
theorem hasEval_pairUnionCode_of_sub {C₁ C₂ A₁ A₂ : ZFSet.{u}} (hVW : V ⊆ W)
    (hC₁m : C₁ ∈ V) (hC₂m : C₂ ∈ V)
    (he₁ : HasEval W (cantorRealsIn W) (zfNat n) C₁ A₁)
    (he₂ : HasEval W (cantorRealsIn W) (zfNat n) C₂ A₂) :
    HasEval W (cantorRealsIn W) (zfNat n) (pairUnionCode V n C₁ C₂) (A₁ ∪ A₂) := by
  let F := ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
    ZFSet.omega.{u} (powersetIn V (codeBase (zfNat n)))
  have hFm_V : F ∈ V :=
    pairSep_mem (by zfdef) omega_mem (powersetIn_mem (codeBase_mem_of_model V n))
  have hFf : IsFunction F := ⟨fun w hw ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hw; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ by
      rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨rfl, rfl⟩ | ⟨h1n, rfl⟩ <;>
      rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨h2e, rfl⟩ | ⟨h2n, rfl⟩
      · rfl
      · exact (h2n rfl).elim
      · exact (h1n h2e).elim
      · rfl⟩
  have hF0 : apply F (zfNat 0) = C₁ := apply_eq_of_mem hFf (Filling.pair_mem_pairSep.mpr
    ⟨zfNat_mem_omega 0, (mem_powersetIn (codeBase_mem_of_model V n)).mpr ⟨hC₁m, he₁.1⟩,
      .inl ⟨rfl, rfl⟩⟩)
  have hFs : ∀ {k : ZFSet.{u}}, k ∈ ZFSet.omega.{u} → k ≠ zfNat 0 → apply F k = C₂ :=
    fun hk hne ↦ apply_eq_of_mem hFf (Filling.pair_mem_pairSep.mpr
      ⟨hk, (mem_powersetIn (codeBase_mem_of_model V n)).mpr ⟨hC₂m, he₂.1⟩, .inr ⟨hne, rfl⟩⟩)
  have hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    by_cases h0 : k = zfNat 0
    · rw [h0, hF0]; exact he₁.1
    · rw [hFs hk h0]; exact he₂.1
  classical
  have hu := hasEval_unionCode cantorRealsIn_mem (hVW hFm_V) hsub
    (A := fun k ↦ if k = zfNat 0 then A₁ else A₂)
    fun k hk ↦ by
      by_cases h0 : k = zfNat 0
      · rw [h0, hF0, ite_eq_left rfl]; exact he₁
      · rw [hFs hk h0, ite_eq_right h0]; exact he₂
  have hsub_t : ∀ {C' A' : ZFSet.{u}},
      HasEval W (cantorRealsIn W) (zfNat n) C' A' →
      A' ⊆ tuples W (cantorRealsIn W) (zfNat n) := by
    intro C' A' he x hx
    obtain ⟨_, _, E, _, _, _, _, _, hce, hd0, hA⟩ := he
    rw [← hA] at hx
    rcases hce.node ∅ hd0 with ⟨_, _, _, _, _, _, _, hE⟩ | ⟨_, _, _, hE⟩ | ⟨_, _, hE⟩
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sdiff.mp hx).1
    · rw [hE] at hx; exact (ZFSet.mem_sep.mp hx).1
  have heq : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ if k = zfNat 0 then A₁ else A₂)
      (tuples W (cantorRealsIn W) (zfNat n)) = A₁ ∪ A₂ := by
    ext t; simp only [ZFSet.mem_sep, ZFSet.mem_union]; constructor
    · rintro ⟨_, k, _, ht⟩
      by_cases h0 : k = zfNat 0
      · rw [ite_eq_left h0] at ht; exact .inl ht
      · rw [ite_eq_right h0] at ht; exact .inr ht
    · rintro (h1 | h2)
      · exact ⟨hsub_t he₁ h1, zfNat 0, zfNat_mem_omega 0, by rw [ite_eq_left rfl]; exact h1⟩
      · exact ⟨hsub_t he₂ h2, zfNat 1, zfNat_mem_omega 1,
          by rw [ite_eq_right (fun h ↦ by have := zfNat_injective h; omega)]; exact h2⟩
  rwa [heq] at hu

/-- `emptyCode V n` evaluates to `∅` on `(2^ω)^n` in ANY `W ⊇ V` (for `0 < n`). -/
theorem hasEval_emptyCode_of_sub (hVW : V ⊆ W) (hn : 0 < n) :
    HasEval W (cantorRealsIn W) (zfNat n) (emptyCode V n) ∅ := by
  have hu := hasEval_pairUnionCode_of_sub hVW
    (negCode_mem (cylCode_mem (V := V) 0 0 0))
    (negCode_mem (cylCode_mem (V := V) 0 0 1))
    (hasEval_negCode cantorRealsIn_mem (hasEval_cylCode cantorRealsIn_mem hn 0 0))
    (hasEval_negCode cantorRealsIn_mem (hasEval_cylCode cantorRealsIn_mem hn 0 1))
  have hneg := hasEval_negCode cantorRealsIn_mem hu
  have heq : tuples W (cantorRealsIn W) (zfNat n) \
      ((tuples W (cantorRealsIn W) (zfNat n) \
          cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 0)) ∪
       (tuples W (cantorRealsIn W) (zfNat n) \
          cylSet W (cantorRealsIn W) (zfNat n) (zfNat 0) (zfNat 0) (zfNat 1))) = ∅ := by
    ext t; simp only [ZFSet.mem_sdiff, ZFSet.mem_union, ZFSet.notMem_empty, iff_false]
    rintro ⟨ht, hno⟩
    have h0 : apply (apply t (zfNat 0)) (zfNat 0) = zfNat 0 := by
      by_contra h; exact hno (.inl ⟨ht, fun h' ↦ h (ZFSet.mem_sep.mp h').2⟩)
    have h1 : apply (apply t (zfNat 0)) (zfNat 0) = zfNat 1 := by
      by_contra h; exact hno (.inr ⟨ht, fun h' ↦ h (ZFSet.mem_sep.mp h').2⟩)
    exact tag_ne01 (h0.symm.trans h1)
  rwa [heq] at hneg

/-- `topCode V n` evaluates to `tuples W (cantorRealsIn W) (zfNat n)` in ANY `W ⊇ V`. -/
theorem hasEval_topCode_of_sub (hVW : V ⊆ W) (hn : 0 < n) :
    HasEval W (cantorRealsIn W) (zfNat n) (topCode V n)
      (tuples W (cantorRealsIn W) (zfNat n)) := by
  have h := hasEval_negCode cantorRealsIn_mem (hasEval_emptyCode_of_sub hVW hn)
  have heq : tuples W (cantorRealsIn W) (zfNat n) \ ∅ = tuples W (cantorRealsIn W) (zfNat n) :=
    ZFSet.ext fun _ ↦ by simp
  rwa [heq] at h

/-! ### 3. Lifting deterministic Borel-code evaluations on Cantor space (`V ⊆ W`) -/

set_option linter.longDeclaration false in
/-- Every well-founded deterministic code evaluation on `cantorRealsIn V` lifts
canonically to a well-founded evaluation on `cantorRealsIn W` in any transitive
extension `W ⊇ V`, preserving the domain and rank function `r`. -/
theorem isCodeEval_cantor_lift (hVW : V ⊆ W) {m : ℕ} {E α r : ZFSet.{u}}
    (hdet : IsDetCode C) (hCm : C ∈ V) (hEm : E ∈ V) (hαm : α ∈ V) (hrm : r ∈ V)
    (he : IsCodeEval V (cantorRealsIn V) (zfNat m) C E α r) :
    ∃ E' ∈ W, IsCodeEval W (cantorRealsIn W) (zfNat m) C E' α r ∧ dom E' = dom E := by
  let D := dom E
  let U := tuples W (cantorRealsIn W) (zfNat m)
  have hDm : D ∈ W := hVW (dom_mem hEm)
  have hXW : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hmW : zfNat.{u} m ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
  have hCW : C ∈ W := hVW hCm
  have hrW : r ∈ W := hVW hrm
  have hαW : α ∈ W := hVW hαm
  have hUW : U ∈ W := tuples_mem _ hXW _ hmW
  have hPW : powersetIn W U ∈ W := powersetIn_mem hUW
  let Below (β : ZFSet.{u}) := ZFSet.sep (fun s ↦ apply r s ∈ β) D
  let NodeOk (g s : ZFSet.{u}) : Prop :=
    (∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
      apply g s = cylSet W (cantorRealsIn W) (zfNat m) i j b) ∨
    (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ dom g ∧
      apply g s = CaptureTraces.neg U (apply g (snocSeq s (zfNat 0)))) ∨
    (ZFSet.pair s (zfNat 1) ∈ C ∧
      (∀ b ∈ ZFSet.omega.{u}, snocSeq s b ∈ dom g) ∧
      apply g s = ZFSet.sep
        (fun t ↦ ∃ b ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s b)) U)
  let EvalOn (β g : ZFSet.{u}) : Prop :=
    ZFSet.IsFunc (Below β) (powersetIn W U) g ∧ ∀ s ∈ Below β, NodeOk g s
  have huniq : ∀ {β₁ β₂ g₁ g₂}, EvalOn β₁ g₁ → EvalOn β₂ g₂ →
      ∀ s ∈ Below β₁, s ∈ Below β₂ → apply g₁ s = apply g₂ s := by
    intro β₁ β₂ g₁ g₂ h₁ h₂
    have hm : ∀ γ, ∀ s ∈ Below β₁, apply r s = γ → s ∈ Below β₂ →
        apply g₁ s = apply g₂ s := by
      intro γ
      induction γ using ZFSet.inductionOn with
      | h γ ih =>
        intro s hs₁ hγ hs₂
        have hsD : s ∈ D := (ZFSet.mem_sep.mp hs₁).1
        rcases he.node s hsD with ⟨_, _, _, _, _, _, hC, _⟩ |
            ⟨hC, hsnD, hr, _⟩ | ⟨hC, hsnD, _⟩
        · rcases h₁.2 s hs₁ with ⟨i₁, _, j₁, _, b₁, _, hC₁, he₁⟩ |
              ⟨hC₁, _, _⟩ | ⟨hC₁, _, _⟩
          · rcases h₂.2 s hs₂ with ⟨i₂, _, j₂, _, b₂, _, hC₂, he₂⟩ |
                ⟨hC₂, _, _⟩ | ⟨hC₂, _, _⟩
            · obtain ⟨_, hp⟩ := ZFSet.pair_inj.mp (hdet s _ _ hC₁ hC₂)
              obtain ⟨rfl, hp'⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
              rw [he₁, he₂]
            · exact (tag_ne02 (hdet s _ _ hC₂ hC₁)).elim
            · exact (tag_ne12 (hdet s _ _ hC₂ hC₁)).elim
          · exact (tag_ne02 (hdet s _ _ hC₁ hC)).elim
          · exact (tag_ne12 (hdet s _ _ hC₁ hC)).elim
        · rcases h₁.2 s hs₁ with ⟨_, _, _, _, _, _, hC₁, _⟩ |
              ⟨_, hsn₁, he₁⟩ | ⟨hC₁, _, _⟩
          · exact (tag_ne02 (hdet s _ _ hC hC₁)).elim
          · rcases h₂.2 s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
                ⟨_, hsn₂, he₂⟩ | ⟨hC₂, _, _⟩
            · exact (tag_ne02 (hdet s _ _ hC hC₂)).elim
            · rw [dom_eq_of_isFunc h₁.1] at hsn₁
              rw [dom_eq_of_isFunc h₂.1] at hsn₂
              rw [he₁, he₂, ih _ (hγ ▸ hr) _ hsn₁ rfl hsn₂]
            · exact (tag_ne01 (hdet s _ _ hC hC₂)).elim
          · exact (tag_ne01 (hdet s _ _ hC hC₁)).elim
        · rcases h₁.2 s hs₁ with ⟨_, _, _, _, _, _, hC₁, _⟩ |
              ⟨hC₁, _, _⟩ | ⟨_, hsn₁, he₁⟩
          · exact (tag_ne12 (hdet s _ _ hC hC₁)).elim
          · exact (tag_ne01 (hdet s _ _ hC₁ hC)).elim
          · rcases h₂.2 s hs₂ with ⟨_, _, _, _, _, _, hC₂, _⟩ |
                ⟨hC₂, _, _⟩ | ⟨_, hsn₂, he₂⟩
            · exact (tag_ne12 (hdet s _ _ hC hC₂)).elim
            · exact (tag_ne01 (hdet s _ _ hC₂ hC)).elim
            · rw [he₁, he₂]
              refine ZFSet.ext fun t ↦ ?_
              simp only [ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
              have h1b := (dom_eq_of_isFunc h₁.1) ▸ hsn₁ b hb
              have h2b := (dom_eq_of_isFunc h₂.1) ▸ hsn₂ b hb
              rw [ih _ (hγ ▸ (hsnD b hb).2) _ h1b rfl h2b]
    exact fun s hs₁ hs₂ ↦ hm (apply r s) s hs₁ rfl hs₂
  have hval_at : ∀ {β g}, g ∈ W → EvalOn β g → ∀ s ∈ D, apply r s = β →
      ∃ v ∈ powersetIn W U,
        (∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          v = cylSet W (cantorRealsIn W) (zfNat m) i j b) ∨
        (ZFSet.pair s (zfNat 0) ∈ C ∧ v = CaptureTraces.neg U (apply g (snocSeq s (zfNat 0)))) ∨
        (ZFSet.pair s (zfNat 1) ∈ C ∧
          v = ZFSet.sep (fun t ↦ ∃ b ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s b)) U) := by
    intro β g hgm _ s hsD _
    rcases he.node s hsD with ⟨i, hi, j, hj, b, hb, hC, _⟩ |
        ⟨hC, _, _, _⟩ | ⟨hC, _, _⟩
    · refine ⟨cylSet W (cantorRealsIn W) (zfNat m) i j b,
        (mem_powersetIn hUW).mpr ⟨?_, ZFSet.sep_subset⟩,
        .inl ⟨i, hi, j, hj, b, hb, hC, rfl⟩⟩
      exact sep_mem_of_definable (by
        have him : i ∈ W := TransitiveModel.trans hmW hi
        have hjm : j ∈ W := TransitiveModel.trans omega_mem hj
        have hbm : b ∈ W := TransitiveModel.trans omega_mem hb
        zfdef [def_app, app_mem]) hUW
    · refine ⟨CaptureTraces.neg U (apply g (snocSeq s (zfNat 0))),
        (mem_powersetIn hUW).mpr ⟨sdiff_mem hUW (apply_mem hgm
          (snocSeq_mem (TransitiveModel.trans hDm hsD)
            (TransitiveModel.trans omega_mem (zfNat_mem_omega 0)))), ZFSet.sep_subset⟩,
        .inr (.inl ⟨hC, rfl⟩)⟩
    · refine ⟨ZFSet.sep (fun t ↦ ∃ b ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s b)) U,
        (mem_powersetIn hUW).mpr ⟨sep_mem_of_definable
          (by
            have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
            have hsW : s ∈ W := TransitiveModel.trans hDm hsD
            have hdef1 : Definable1 W fun t ↦ ∃ b ∈ ZFSet.omega.{u}, ∃ u ∈ W,
                u = snocSeq s b ∧ t ∈ apply g u := by
              have hds := def_snocSeq (V := W)
              zfdef [def_app (V := W), app_mem (V := W), hds]
            exact hdef1.of_iff fun _ _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦
              ⟨fun ⟨_, _, he, ht⟩ ↦ he ▸ ht,
               fun ht ↦ ⟨_, hsn_m s hsW b (TransitiveModel.trans omega_mem hb), rfl, ht⟩⟩) hUW,
          ZFSet.sep_subset⟩,
        .inr (.inr ⟨hC, rfl⟩)⟩
  have hdef_EvalOn : Definable2 W EvalOn := by
    have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
    have h1 : Definable2 W fun g s ↦
        (∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
          ∀ t ∈ W, t ∈ apply g s ↔ t ∈ U ∧ apply (apply t i) j = b) ∨
        (ZFSet.pair s (zfNat 0) ∈ C ∧ snocSeq s (zfNat 0) ∈ dom g ∧
          ∀ t ∈ W, t ∈ apply g s ↔ t ∈ U ∧ t ∉ apply g (snocSeq s (zfNat 0))) ∨
        (ZFSet.pair s (zfNat 1) ∈ C ∧
          (∀ b ∈ ZFSet.omega.{u}, snocSeq s b ∈ dom g) ∧
          ∀ t ∈ W, t ∈ apply g s ↔
            t ∈ U ∧ ∃ b ∈ ZFSet.omega.{u}, t ∈ apply g (snocSeq s b)) := by
      have h0m : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
      have h1m : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
      have h2m : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
      zfdef [def_app, app_mem, def_dom, def_snocSeq, hsn_m]
    have hNode : Definable2 W NodeOk := h1.of_iff fun ρ hρ ↦ by
      refine or_congr ?_ (or_congr ?_ ?_)
      · refine exists_congr fun i ↦ and_congr_right fun _ ↦
          exists_congr fun j ↦ and_congr_right fun _ ↦
          exists_congr fun b ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
        constructor
        · intro hall; refine ZFSet.ext fun t ↦ ?_
          by_cases ht : t ∈ W
          · exact (hall t ht).trans ⟨fun h' ↦ ZFSet.mem_sep.mpr h', fun h' ↦ ZFSet.mem_sep.mp h'⟩
          · exact ⟨fun h ↦ (ht (TransitiveModel.trans (apply_mem (hρ 0) (hρ 1)) h)).elim,
              fun h ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h).1)).elim⟩
        · intro he t _; rw [he]; exact ZFSet.mem_sep
      · refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
        constructor
        · intro hall; refine ZFSet.ext fun t ↦ ?_
          by_cases ht : t ∈ W
          · exact (hall t ht).trans (by simp [CaptureTraces.mem_neg])
          · exact ⟨fun h ↦ (ht (TransitiveModel.trans (apply_mem (hρ 0) (hρ 1)) h)).elim,
              fun h ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sdiff.mp h).1)).elim⟩
        · intro he t _; rw [he]; simp [CaptureTraces.mem_neg]
      · refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
        constructor
        · intro hall; refine ZFSet.ext fun t ↦ ?_
          by_cases ht : t ∈ W
          · exact (hall t ht).trans ⟨fun h' ↦ ZFSet.mem_sep.mpr h', fun h' ↦ ZFSet.mem_sep.mp h'⟩
          · exact ⟨fun h ↦ (ht (TransitiveModel.trans (apply_mem (hρ 0) (hρ 1)) h)).elim,
              fun h ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h).1)).elim⟩
        · intro he t _; rw [he]; exact ZFSet.mem_sep
    have h2 : Definable2 W fun β g ↦
        (∀ w ∈ g, ∃ s ∈ D, apply r s ∈ β ∧ ∃ v ∈ powersetIn W U, w = ZFSet.pair s v) ∧
        (∀ s ∈ D, apply r s ∈ β → ∃ v ∈ powersetIn W U,
          ZFSet.pair s v ∈ g ∧ ∀ v' ∈ W, ZFSet.pair s v' ∈ g → v' = v) ∧
        (∀ s ∈ D, apply r s ∈ β → NodeOk g s) := by
      zfdef [def_app, app_mem, hNode]
    refine h2.of_iff fun ρ hρ ↦ ?_
    constructor
    · rintro ⟨hsub, htot, hok⟩
      refine ⟨⟨fun w hw ↦ ?_, fun s hs ↦ ?_⟩, fun s hs ↦ by
        obtain ⟨hsD, hrβ⟩ := ZFSet.mem_sep.mp hs; exact hok s hsD hrβ⟩
      · obtain ⟨s, hsD, hrβ, v, hvP, rfl⟩ := hsub w hw
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr ⟨hsD, hrβ⟩, hvP⟩
      · obtain ⟨hsD, hrβ⟩ := ZFSet.mem_sep.mp hs
        obtain ⟨v, hvP, hp, hu⟩ := htot s hsD hrβ
        exact ⟨v, hp, fun v' hv' ↦ hu v' (pair_lr_mem' (TransitiveModel.trans (hρ 1) hv')).2 hv'⟩
    · rintro ⟨hgf, hok⟩
      refine ⟨fun w hw ↦ ?_, fun s hsD hrβ ↦ ?_,
        fun s hsD hrβ ↦ hok s (ZFSet.mem_sep.mpr ⟨hsD, hrβ⟩)⟩
      · obtain ⟨s, hs, v, hvP, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hw)
        obtain ⟨hsD, hrβ⟩ := ZFSet.mem_sep.mp hs
        exact ⟨s, hsD, hrβ, v, hvP, rfl⟩
      · obtain ⟨v, hv, hu⟩ := hgf.2 s (ZFSet.mem_sep.mpr ⟨hsD, hrβ⟩)
        exact ⟨v, (ZFSet.pair_mem_prod.mp (hgf.1 hv)).2, hv, fun _ _ hv' ↦ hu _ hv'⟩
  have hBound : powersetIn W (ZFSet.prod D (powersetIn W U)) ∈ W :=
    powersetIn_mem (prod_mem hDm hPW)
  have hbuild : ∀ β ∈ W, β.IsOrdinal → ∃ g ∈ W, EvalOn β g := by
    intro β
    induction β using ZFSet.inductionOn with
    | h β ih =>
      intro hβW hβOrd
      have hBelow_sub : ∀ γ ∈ β, Below γ ⊆ Below β := fun γ hγ s hs ↦
        ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hs).1, hβOrd.isTransitive γ hγ (ZFSet.mem_sep.mp hs).2⟩
      obtain ⟨seq, hseqW, hseqF, hseqR⟩ :=
        exists_selector_of_definable hβW hBound hdef_EvalOn fun γ hγ ↦ by
          obtain ⟨g, hgW, hgOn⟩ := ih γ hγ (TransitiveModel.trans hβW hγ) (hβOrd.mem hγ)
          exact ⟨g, (mem_powersetIn (prod_mem hDm hPW)).mpr
            ⟨hgW, fun z hz ↦ by
              obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hgOn.1.1 hz)
              exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp hs).1, hv⟩⟩, hgOn⟩
      let g₀ := ZFSet.sUnion (ran seq)
      have hg₀W : g₀ ∈ W := sUnion_mem (ran_mem hseqW)
      have hg₀_sub : g₀ ⊆ ZFSet.prod (Below β) (powersetIn W U) := by
        intro w hw
        obtain ⟨g, hgR, hwg⟩ := ZFSet.mem_sUnion.mp hw
        obtain ⟨γ, hγp⟩ := mem_ran.mp hgR
        have hγβ := (ZFSet.pair_mem_prod.mp (hseqF.1 hγp)).1
        have hgOn := (apply_eq_of_mem (isFunction_of_isFunc hseqF) hγp) ▸ hseqR γ hγβ
        obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hgOn.1.1 hwg)
        exact ZFSet.pair_mem_prod.mpr ⟨hBelow_sub γ hγβ hs, hv⟩
      have hg₀_fn : IsFunction g₀ := by
        refine ⟨fun w hw ↦ by
            obtain ⟨s, _, v, _, rfl⟩ := ZFSet.mem_prod.mp (hg₀_sub hw); exact ⟨s, v, rfl⟩,
          fun s v₁ v₂ h1 h2 ↦ ?_⟩
        obtain ⟨g₁, hg₁R, h1'⟩ := ZFSet.mem_sUnion.mp h1
        obtain ⟨g₂, hg₂R, h2'⟩ := ZFSet.mem_sUnion.mp h2
        obtain ⟨γ₁, hγ₁p⟩ := mem_ran.mp hg₁R
        obtain ⟨γ₂, hγ₂p⟩ := mem_ran.mp hg₂R
        have hγ₁β := (ZFSet.pair_mem_prod.mp (hseqF.1 hγ₁p)).1
        have hγ₂β := (ZFSet.pair_mem_prod.mp (hseqF.1 hγ₂p)).1
        have hg₁On := (apply_eq_of_mem (isFunction_of_isFunc hseqF) hγ₁p) ▸ hseqR γ₁ hγ₁β
        have hg₂On := (apply_eq_of_mem (isFunction_of_isFunc hseqF) hγ₂p) ▸ hseqR γ₂ hγ₂β
        have hs₁ : s ∈ Below γ₁ := (ZFSet.pair_mem_prod.mp (hg₁On.1.1 h1')).1
        have hs₂ : s ∈ Below γ₂ := (ZFSet.pair_mem_prod.mp (hg₂On.1.1 h2')).1
        have heq := huniq hg₁On hg₂On s hs₁ hs₂
        exact (apply_eq_of_mem (isFunction_of_isFunc hg₁On.1) h1').symm.trans
          (heq.trans (apply_eq_of_mem (isFunction_of_isFunc hg₂On.1) h2'))
      have hg₀_app : ∀ {γ} (hγ : γ ∈ β) {s} (hs : s ∈ Below γ),
          apply g₀ s = apply (apply seq γ) s := fun {γ} hγ {s} hs ↦ by
        have hgOn := hseqR γ hγ
        have hpair : ZFSet.pair s (apply (apply seq γ) s) ∈ apply seq γ :=
          pair_apply_mem (isFunction_of_isFunc hgOn.1) ((dom_eq_of_isFunc hgOn.1).symm ▸ hs)
        have hmem_g₀ : ZFSet.pair s (apply (apply seq γ) s) ∈ g₀ :=
          ZFSet.mem_sUnion.mpr ⟨apply seq γ,
            mem_ran.mpr ⟨γ, pair_apply_mem (isFunction_of_isFunc hseqF)
              ((dom_eq_of_isFunc hseqF).symm ▸ hγ)⟩, hpair⟩
        exact apply_eq_of_mem hg₀_fn hmem_g₀
      by_cases hsucc : ∃ γ ∈ β, β = insert γ γ
      · obtain ⟨γ, hγβ, rfl⟩ := hsucc
        let Slice := ZFSet.sep (fun s ↦ apply r s = γ) D
        have hSliceW : Slice ∈ W := sep_mem_of_definable (by
          have hγm := TransitiveModel.trans hβW hγβ
          zfdef [def_app, app_mem]) hDm
        have hval_def : Definable2 W fun s v ↦
            (∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
              ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∈ C ∧
              ∀ t ∈ W, t ∈ v ↔ t ∈ U ∧ apply (apply t i) j = b) ∨
            (ZFSet.pair s (zfNat 0) ∈ C ∧
              ∀ t ∈ W, t ∈ v ↔ t ∈ U ∧ t ∉ apply g₀ (snocSeq s (zfNat 0))) ∨
            (ZFSet.pair s (zfNat 1) ∈ C ∧
              ∀ t ∈ W, t ∈ v ↔
                t ∈ U ∧ ∃ b ∈ ZFSet.omega.{u}, t ∈ apply g₀ (snocSeq s b)) := by
          have h0 : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
          have h1 : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
          have h2 : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
          have hsn_m : ∀ a ∈ W, ∀ b ∈ W, snocSeq a b ∈ W := fun _ ha _ hb ↦ snocSeq_mem ha hb
          zfdef [def_app, app_mem, def_snocSeq, hsn_m]
        have hgγOn := hseqR γ hγβ
        have hgγW : apply seq γ ∈ W := apply_mem hseqW (TransitiveModel.trans hβW hγβ)
        obtain ⟨h, hW, hF, hR⟩ := exists_selector_of_definable hSliceW hPW hval_def fun s hs ↦ by
          obtain ⟨hsD, hrs⟩ := ZFSet.mem_sep.mp hs
          obtain ⟨v, hvP, hcase⟩ := hval_at hgγW hgγOn s hsD hrs
          refine ⟨v, hvP, ?_⟩
          rcases hcase with ⟨i, hi, j, hj, b, hb, hC, rfl⟩ | ⟨hC, rfl⟩ | ⟨hC, rfl⟩
          · exact .inl ⟨i, hi, j, hj, b, hb, hC, fun _ _ ↦ ZFSet.mem_sep⟩
          · refine .inr (.inl ⟨hC, fun t _ ↦ ?_⟩)
            rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨_, hsnD, hr, _⟩ | ⟨hC', _, _⟩
            · exact (tag_ne02 (hdet s _ _ hC hC')).elim
            · have hsnB : snocSeq s (zfNat 0) ∈ Below γ := ZFSet.mem_sep.mpr ⟨hsnD, hrs ▸ hr⟩
              rw [hg₀_app hγβ hsnB]; exact ZFSet.mem_sdiff
            · exact (tag_ne01 (hdet s _ _ hC hC')).elim
          · refine .inr (.inr ⟨hC, fun t _ ↦ ?_⟩)
            rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨hC', _, _⟩ | ⟨_, hsnD, _⟩
            · exact (tag_ne12 (hdet s _ _ hC hC')).elim
            · exact (tag_ne01 (hdet s _ _ hC' hC)).elim
            · simp only [ZFSet.mem_sep]
              refine and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦ ?_
              have hsnB : snocSeq s b ∈ Below γ :=
                ZFSet.mem_sep.mpr ⟨(hsnD b hb).1, hrs ▸ (hsnD b hb).2⟩
              rw [hg₀_app hγβ hsnB]
        let g := apply seq γ ∪ h
        have hdisj : ∀ s, s ∈ Below γ → s ∉ Slice := fun s hs hS ↦
          ZFSet.mem_irrefl γ ((ZFSet.mem_sep.mp hS).2 ▸ (ZFSet.mem_sep.mp hs).2)
        have hBelow_succ : Below (insert γ γ) = Below γ ∪ Slice := ZFSet.ext fun s ↦ by
          simp only [Below, Slice, ZFSet.mem_sep, ZFSet.mem_insert_iff, ZFSet.mem_union]
          tauto
        have hg_func : ZFSet.IsFunc (Below (insert γ γ)) (powersetIn W U) g := by
          refine ⟨fun w hw ↦ ?_, fun s hs ↦ ?_⟩
          · rcases ZFSet.mem_union.mp hw with hz1 | hz2
            · obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hgγOn.1.1 hz1)
              exact ZFSet.pair_mem_prod.mpr
                ⟨hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hs), hv⟩
            · obtain ⟨s, hs, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hF.1 hz2)
              exact ZFSet.pair_mem_prod.mpr
                ⟨hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inr hs), hv⟩
          · rcases ZFSet.mem_union.mp (hBelow_succ ▸ hs) with hs1 | hs2
            · obtain ⟨v, hv, hu⟩ := hgγOn.1.2 s hs1
              refine ⟨v, ZFSet.mem_union.mpr (.inl hv), fun v' hv' ↦ ?_⟩
              rcases ZFSet.mem_union.mp hv' with h1 | h2
              · exact hu v' h1
              · exact (hdisj s hs1 (ZFSet.pair_mem_prod.mp (hF.1 h2)).1).elim
            · obtain ⟨v, hv, hu⟩ := hF.2 s hs2
              refine ⟨v, ZFSet.mem_union.mpr (.inr hv), fun v' hv' ↦ ?_⟩
              rcases ZFSet.mem_union.mp hv' with h1 | h2
              · exact (hdisj s (ZFSet.pair_mem_prod.mp (hgγOn.1.1 h1)).1 hs2).elim
              · exact hu v' h2
        have hg_app_old : ∀ {s}, s ∈ Below γ → apply g s = apply (apply seq γ) s := fun {s} hs ↦
          apply_eq_of_mem (isFunction_of_isFunc hg_func)
            (ZFSet.mem_union.mpr (.inl (pair_apply_mem (isFunction_of_isFunc hgγOn.1)
              ((dom_eq_of_isFunc hgγOn.1).symm ▸ hs))))
        have hg_app_new : ∀ {s}, s ∈ Slice → apply g s = apply h s := fun {s} hs ↦
          apply_eq_of_mem (isFunction_of_isFunc hg_func)
            (ZFSet.mem_union.mpr (.inr (pair_apply_mem (isFunction_of_isFunc hF)
              ((dom_eq_of_isFunc hF).symm ▸ hs))))
        refine ⟨g, union_mem hgγW hW, hg_func, fun s hs ↦ ?_⟩
        rcases ZFSet.mem_union.mp (hBelow_succ ▸ hs) with hs1 | hs2
        · rcases hgγOn.2 s hs1 with ⟨i, hi, j, hj, b, hb, hC, hv⟩ |
              ⟨hC, hsn, hv⟩ | ⟨hC, hsn, hv⟩
          · exact .inl ⟨i, hi, j, hj, b, hb, hC, by rw [hg_app_old hs1, hv]⟩
          · have hsnB : snocSeq s (zfNat 0) ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn
            exact .inr (.inl ⟨hC, (dom_eq_of_isFunc hg_func).symm ▸
                hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB),
              by rw [hg_app_old hs1, hg_app_old hsnB, hv]⟩)
          · refine .inr (.inr ⟨hC, fun b hb ↦ ?_, ?_⟩)
            · have hsnB : snocSeq s b ∈ Below γ := (dom_eq_of_isFunc hgγOn.1) ▸ hsn b hb
              exact (dom_eq_of_isFunc hg_func).symm ▸
                hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB)
            · rw [hg_app_old hs1, hv]
              exact ZFSet.ext fun t ↦ by
                simp only [ZFSet.mem_sep]
                exact and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦ by
                  rw [hg_app_old ((dom_eq_of_isFunc hgγOn.1) ▸ hsn b hb)]
        · obtain ⟨hsD, hrs⟩ := ZFSet.mem_sep.mp hs2
          have hvP : apply h s ∈ powersetIn W U := apply_mem_codomain hF hs2
          have hvm : apply h s ∈ W := TransitiveModel.trans hPW hvP
          rcases hR s hs2 with ⟨i, hi, j, hj, b, hb, hC, hall⟩ | ⟨hC, hall⟩ | ⟨hC, hall⟩
          · refine .inl ⟨i, hi, j, hj, b, hb, hC, ?_⟩
            rw [hg_app_new hs2]; refine ZFSet.ext fun t ↦ ?_
            by_cases ht : t ∈ W
            · exact (hall t ht).trans ⟨fun h' ↦ ZFSet.mem_sep.mpr h', fun h' ↦ ZFSet.mem_sep.mp h'⟩
            · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hvm h')).elim,
                fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩
          · rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨_, hsnD, hr, _⟩ | ⟨hC', _, _⟩
            · exact (tag_ne02 (hdet s _ _ hC hC')).elim
            · have hsnB : snocSeq s (zfNat 0) ∈ Below γ := ZFSet.mem_sep.mpr ⟨hsnD, hrs ▸ hr⟩
              refine .inr (.inl ⟨hC, (dom_eq_of_isFunc hg_func).symm ▸
                  hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB), ?_⟩)
              rw [hg_app_new hs2, hg_app_old hsnB, ← hg₀_app hγβ hsnB]
              refine ZFSet.ext fun t ↦ ?_
              by_cases ht : t ∈ W
              · exact (hall t ht).trans (by simp [CaptureTraces.mem_neg])
              · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hvm h')).elim,
                  fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sdiff.mp h').1)).elim⟩
            · exact (tag_ne01 (hdet s _ _ hC hC')).elim
          · rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ |
                ⟨hC', _, _⟩ | ⟨_, hsnD, _⟩
            · exact (tag_ne12 (hdet s _ _ hC hC')).elim
            · exact (tag_ne01 (hdet s _ _ hC' hC)).elim
            · refine .inr (.inr ⟨hC, fun b hb ↦ ?_, ?_⟩)
              · have hsnB : snocSeq s b ∈ Below γ :=
                  ZFSet.mem_sep.mpr ⟨(hsnD b hb).1, hrs ▸ (hsnD b hb).2⟩
                exact (dom_eq_of_isFunc hg_func).symm ▸
                  hBelow_succ.symm ▸ ZFSet.mem_union.mpr (.inl hsnB)
              · rw [hg_app_new hs2]; refine ZFSet.ext fun t ↦ ?_
                by_cases ht : t ∈ W
                · refine (hall t ht).trans ?_
                  simp only [ZFSet.mem_sep]
                  exact and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦ by
                    have hsnB : snocSeq s b ∈ Below γ :=
                      ZFSet.mem_sep.mpr ⟨(hsnD b hb).1, hrs ▸ (hsnD b hb).2⟩
                    rw [hg_app_old hsnB, ← hg₀_app hγβ hsnB]
                · exact ⟨fun h' ↦ (ht (TransitiveModel.trans hvm h')).elim,
                    fun h' ↦ (ht (TransitiveModel.trans hUW (ZFSet.mem_sep.mp h').1)).elim⟩
      · -- Limit ordinal or `0`: `g₀` already covers all of `Below β`.
        have hstep : ∀ {γ}, γ ∈ β → insert γ γ ∈ β := fun {γ} hγ ↦ by
          have hγo : (insert γ γ).IsOrdinal := ZFSet.isOrdinal_succ (hβOrd.mem hγ)
          rcases hγo.mem_trichotomous hβOrd with hlt | heq | hgt
          · exact hlt
          · exact (hsucc ⟨γ, hγ, heq.symm⟩).elim
          · exfalso
            rcases ZFSet.mem_insert_iff.mp hgt with rfl | hlt
            · exact ZFSet.mem_irrefl _ hγ
            · exact ZFSet.mem_irrefl _ (hβOrd.isTransitive γ hγ hlt)
        have hg₀_func : ZFSet.IsFunc (Below β) (powersetIn W U) g₀ := by
          refine ⟨hg₀_sub, fun s hs ↦ ?_⟩
          obtain ⟨hsD, hrβ⟩ := ZFSet.mem_sep.mp hs
          have hγβ : insert (apply r s) (apply r s) ∈ β := hstep hrβ
          have hsγ : s ∈ Below (insert (apply r s) (apply r s)) :=
            ZFSet.mem_sep.mpr ⟨hsD, ZFSet.mem_insert _ _⟩
          have hgγOn := hseqR _ hγβ
          refine ⟨apply (apply seq (insert (apply r s) (apply r s))) s,
            ZFSet.mem_sUnion.mpr ⟨apply seq (insert (apply r s) (apply r s)),
              mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hseqF)
                ((dom_eq_of_isFunc hseqF).symm ▸ hγβ)⟩,
              pair_apply_mem (isFunction_of_isFunc hgγOn.1)
                ((dom_eq_of_isFunc hgγOn.1).symm ▸ hsγ)⟩,
            fun v' hv' ↦ ?_⟩
          exact (apply_eq_of_mem hg₀_fn hv').symm.trans (hg₀_app hγβ hsγ)
        refine ⟨g₀, hg₀W, hg₀_func, fun s hs ↦ ?_⟩
        obtain ⟨hsD, hrβ⟩ := ZFSet.mem_sep.mp hs
        have hγβ : insert (apply r s) (apply r s) ∈ β := hstep hrβ
        have hsγ : s ∈ Below (insert (apply r s) (apply r s)) :=
          ZFSet.mem_sep.mpr ⟨hsD, ZFSet.mem_insert _ _⟩
        have hgγOn := hseqR _ hγβ
        rcases hgγOn.2 s hsγ with ⟨i, hi, j, hj, b, hb, hC, hv⟩ |
            ⟨hC, hsn, hv⟩ | ⟨hC, hsn, hv⟩
        · exact .inl ⟨i, hi, j, hj, b, hb, hC, by rw [hg₀_app hγβ hsγ, hv]⟩
        · have hsnγ : snocSeq s (zfNat 0) ∈ Below (insert (apply r s) (apply r s)) :=
            (dom_eq_of_isFunc hgγOn.1) ▸ hsn
          exact .inr (.inl ⟨hC, (dom_eq_of_isFunc hg₀_func).symm ▸ hBelow_sub _ hγβ hsnγ,
            by rw [hg₀_app hγβ hsγ, hg₀_app hγβ hsnγ, hv]⟩)
        · refine .inr (.inr ⟨hC, fun b hb ↦ ?_, ?_⟩)
          · have hsnγ : snocSeq s b ∈ Below (insert (apply r s) (apply r s)) :=
              (dom_eq_of_isFunc hgγOn.1) ▸ hsn b hb
            exact (dom_eq_of_isFunc hg₀_func).symm ▸ hBelow_sub _ hγβ hsnγ
          · rw [hg₀_app hγβ hsγ, hv]
            exact ZFSet.ext fun t ↦ by
              simp only [ZFSet.mem_sep]
              exact and_congr_right fun _ ↦ exists_congr fun b ↦ and_congr_right fun hb ↦ by
                rw [hg₀_app hγβ ((dom_eq_of_isFunc hgγOn.1) ▸ hsn b hb)]
  obtain ⟨E', hE'm, hE'⟩ := hbuild (insert α α) (insert_mem hαW hαW) (ZFSet.isOrdinal_succ he.ord)
  have hBelow_eq : Below (insert α α) = D := ZFSet.ext fun s ↦ by
    rw [ZFSet.mem_sep, ZFSet.mem_insert_iff]
    exact ⟨And.left, fun hs ↦ ⟨hs, .inr (he.rank_mem s hs)⟩⟩
  have hdomE' : dom E' = dom E := (dom_eq_of_isFunc hE'.1).trans hBelow_eq
  refine ⟨E', hE'm, ⟨he.ord, isFunction_of_isFunc hE'.1, he.rFun,
      he.dom_eq.trans hdomE'.symm,
      fun s hs ↦ he.rank_mem s (hdomE' ▸ hs), fun s hs ↦ ?_⟩,
    hdomE'⟩
  have hsD : s ∈ dom E := hdomE' ▸ hs
  have hsB : s ∈ Below (insert α α) := hBelow_eq.symm ▸ hsD
  rcases hE'.2 s hsB with ⟨i, hi, j, hj, b, hb, hC, heq⟩ |
      ⟨hC, hsn, heq⟩ | ⟨hC, hsn, heq⟩
  · exact .inl ⟨i, hi, j, hj, b, hb, hC, heq⟩
  · have hsnD : snocSeq s (zfNat 0) ∈ D := (dom_eq_of_isFunc hE'.1).trans hBelow_eq ▸ hsn
    rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨_, _, hr, _⟩ | ⟨hC', _, _⟩
    · exact (tag_ne02 (hdet s _ _ hC hC')).elim
    · exact .inr (.inl ⟨hC, hdomE'.symm ▸ hsnD, hr, heq⟩)
    · exact (tag_ne01 (hdet s _ _ hC hC')).elim
  · rcases he.node s hsD with ⟨_, _, _, _, _, _, hC', _⟩ | ⟨hC', _, _, _⟩ | ⟨_, hsnD, _⟩
    · exact (tag_ne12 (hdet s _ _ hC hC')).elim
    · exact (tag_ne01 (hdet s _ _ hC' hC)).elim
    · exact .inr (.inr ⟨hC, fun b hb ↦ ⟨hdomE'.symm ▸ (hsnD b hb).1, (hsnD b hb).2⟩, heq⟩)

end TopologyByExample.Forcing.CaptureTheta
