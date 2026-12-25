/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelTowerStep

/-!
# `towerRO_case2_borel_step`: main assembly for Case 2 (`C_l ↾ B`) steps

Completes `towerRO_case2_borel_step : TowerRO S'` for a Case 2 Borel-cone
(`C_l ↾ B`) successor step `S' : RemapStageData s c P_tag (insert δ δ)` over
`S : RemapStageData s c P_tag δ` using the helpers from `IndExtBorelTowerStep`,
`IndExtBorelUniv`, and `IndExtBorelTowerFinal`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep
open CreatureQSet CaptureFormula

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Definability of `roForceSet` with 3 varying slots -/

/-- `apply u r ∈ entries M true` for a valid condition `u` and `r ∈ dom u`. -/
theorem valid_entry_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {C : Plan M true} {j u r : ZFSet.{u}} (hu : u ∈ C.pool j) (hr : r ∈ dom u) :
    apply u r ∈ entries M true :=
  (ZFSet.pair_mem_prod.mp ((mem_pool.mp hu).sub (pair_apply_mem (mem_pool.mp hu).fn hr))).2

/-- `roForceSet Q φ (envOfList (((l.set i0 x0).set i1 x1).set i2 x2))` is definable in
`(x0, x1, x2, B)` whenever `i0 < i1 < i2 < l.length`. -/
theorem definable_roForceSet_slots {M : CTM.{u}} (Q : ForcingPoset M.carrier)
    (φ : ZFFormula) (l : List ZFSet.{u}) (hl : ∀ x ∈ l, x ∈ M.carrier)
    {i0 i1 i2 : ℕ} (h01 : i0 < i1) (h12 : i1 < i2) (h2l : i2 < l.length) :
    DefinablePred M.carrier fun ρ ↦
      ρ 3 = roForceSet Q φ (envOfList (((l.set i0 (ρ 0)).set i1 (ρ 1)).set i2 (ρ 2))) := by
  have hf_def : DefinablePred M.carrier fun ρ ↦
      Forces Q φ.not (ρ 0) (envOfList (((l.set i0 (ρ 1)).set i1 (ρ 2)).set i2 (ρ 3))) := by
    obtain ⟨ψ, σf, hσf, hψ⟩ := definable_forces Q φ.not
    let σt : ℕ → ZFSet.{u} := fun i ↦
      if i % 2 = 0 then envOfList l (i / 2 - 4) else σf (i / 2)
    have hσt : ∀ i, σt i ∈ M.carrier := fun i ↦ by
      dsimp only [σt]; split_ifs
      · exact envOfList_forall (empty_mem M.carrier) hl _
      · exact hσf _
    let idx : ℕ → ℕ := fun i ↦
      if i = 0 then 0
      else if i % 2 = 1 then 2 * (2 * (i / 2) + 1) + 1
      else
        let k := i / 2 - 1
        if k = i2 then 6
        else if k = i1 then 4
        else if k = i0 then 2
        else 2 * (2 * (k + 4)) + 1
    refine ⟨ψ.reindex idx, σt, hσt, fun ρ hρ ↦ ?_⟩
    rw [Forcing.realize_reindex]
    let lst := ((l.set i0 (ρ 1)).set i1 (ρ 2)).set i2 (ρ 3)
    let τ : ℕ → ZFSet.{u} := fun i ↦ match i with | 0 => ρ 0 | k + 1 => envOfList lst k
    have hlst_m : ∀ x ∈ lst, x ∈ M.carrier := fun x hx ↦ by
      have hset : ∀ (xs : List ZFSet.{u}) (j : ℕ) (v : ZFSet.{u}),
          (∀ w ∈ xs, w ∈ M.carrier) → v ∈ M.carrier → ∀ w ∈ xs.set j v, w ∈ M.carrier :=
        fun xs j v hxs hv w hw ↦
          (List.mem_or_eq_of_mem_set hw).elim (hxs w) (· ▸ hv)
      exact hset _ _ _ (hset _ _ _ (hset _ _ _ hl (hρ 1)) (hρ 2)) (hρ 3) x hx
    have hτm : ∀ i, τ i ∈ M.carrier := fun i ↦ by
      cases i with
      | zero => exact hρ 0
      | succ k => exact envOfList_forall (empty_mem M.carrier) hlst_m k
    have heof_set : ∀ (xs : List ZFSet.{u}) (j : ℕ) (v : ZFSet.{u}) (k : ℕ),
        envOfList (xs.set j v) k = if k = j ∧ j < xs.length then v else envOfList xs k := by
      intro xs; induction xs with
      | nil => intro j v k; simp [envOfList]
      | cons a as ih =>
        intro j v k; cases j with
        | zero => cases k with | zero => simp [envOfList] | succ k => simp [envOfList]
        | succ j => cases k with
          | zero => simp [envOfList]
          | succ k => simpa [envOfList] using ih j v k
    have heq : interleave ρ σt ∘ idx = interleave τ σf := by
      funext i; change interleave ρ σt (idx i) = interleave τ σf i
      by_cases h0 : i = 0
      · subst h0; simp [idx, interleave, τ]
      · by_cases hm : i % 2 = 1
        · have hi : idx i = 2 * (2 * (i / 2) + 1) + 1 := by simp [idx, h0, hm]
          rw [hi]
          have h1 : (2 * (2 * (i / 2) + 1) + 1) % 2 ≠ 0 := by omega
          have h2 : (2 * (2 * (i / 2) + 1) + 1) / 2 = 2 * (i / 2) + 1 := by omega
          have h3 : (2 * (i / 2) + 1) % 2 ≠ 0 := by omega
          have h4 : (2 * (i / 2) + 1) / 2 = i / 2 := by omega
          have hi0 : i % 2 ≠ 0 := by omega
          simp only [interleave, hi0, ite_false, h1, h2, σt, h3, h4]
        · have h0m : i % 2 = 0 := by omega
          obtain ⟨k, hk⟩ : ∃ k, i / 2 = k + 1 := ⟨i / 2 - 1, by omega⟩
          have hi_eq : interleave τ σf i = envOfList lst k := by
            simp only [interleave, h0m, ite_true, hk]; rfl
          rw [hi_eq]
          have hidx : idx i = if k = i2 then 6 else if k = i1 then 4
              else if k = i0 then 2 else 2 * (2 * (k + 4)) + 1 := by simp [idx, h0, hm, hk]
          rw [hidx]
          by_cases c2 : k = i2
          · simp only [c2, ite_true, interleave, show (6 : ℕ) % 2 = 0 by omega,
              show (6 : ℕ) / 2 = 3 by omega, lst, heof_set, List.length_set, h2l, and_self]
          · by_cases c1 : k = i1
            · have h1l : i1 < l.length := by omega
              rw [c1]; simp only [show i1 ≠ i2 by omega, ite_false, ite_true, interleave,
                show (4 : ℕ) % 2 = 0 by omega, show (4 : ℕ) / 2 = 2 by omega, lst, heof_set,
                List.length_set, h1l, and_self, false_and]
            · by_cases c0 : k = i0
              · have h0l : i0 < l.length := by omega
                rw [c0]; simp only [show i0 ≠ i2 by omega, show i0 ≠ i1 by omega, ite_false,
                  ite_true, interleave, show (2 : ℕ) % 2 = 0 by omega,
                  show (2 : ℕ) / 2 = 1 by omega,
                  lst, heof_set, List.length_set, h0l, and_self, false_and]
              · rw [ite_eq_right c2, ite_eq_right c1, ite_eq_right c0]
                have h2m : (2 * (2 * (k + 4)) + 1) % 2 ≠ 0 := by omega
                have h2d : (2 * (2 * (k + 4)) + 1) / 2 = 2 * (k + 4) := by omega
                have h4m : (2 * (k + 4)) % 2 = 0 := by omega
                have h4d : (2 * (k + 4)) / 2 - 4 = k := by omega
                simp only [interleave, h2m, ite_false, h2d, σt, h4m, ite_true, h4d, lst, heof_set]
                simp only [c2, c1, c0, false_and, ite_false]
    rw [heq]; exact hψ τ hτm
  have _ := Q.P_mem; have _ := Q.le_mem
  have hle := CapturePatterns.le_def Q
  have hdef_m : DefinablePred M.carrier fun ρ ↦
      (∀ r ∈ ρ 3, r ∈ Q.P) ∧
      ∀ r ∈ Q.P, r ∈ ρ 3 ↔ ∀ q ∈ Q.P, Q.Le q r →
        ¬ Forces Q φ.not q (envOfList (((l.set i0 (ρ 0)).set i1 (ρ 1)).set i2 (ρ 2))) := by
    have hf_sub : DefinablePred M.carrier fun ρ ↦
        Forces Q φ.not (ρ 0) (envOfList (((l.set i0 (ρ 2)).set i1 (ρ 3)).set i2 (ρ 4))) :=
      (hf_def.reindex fun | 0 => 0 | 1 => 2 | 2 => 3 | _ => 4).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hle, hf_sub]
  exact hdef_m.of_iff fun ρ _ ↦
    ⟨fun ⟨hsub, h⟩ ↦ ZFSet.ext fun r ↦
        ⟨fun hr ↦ mem_roForceSet.mpr ⟨hsub r hr, (h r (hsub r hr)).mp hr⟩,
         fun hr ↦ (h r (mem_roForceSet.mp hr).1).mpr (mem_roForceSet.mp hr).2⟩,
     fun he ↦ ⟨fun r hr ↦ (mem_roForceSet.mp (he ▸ hr)).1,
       fun r hr ↦ by
         rw [he, mem_roForceSet]; exact ⟨fun h ↦ h.2, fun h ↦ ⟨hr, h⟩⟩⟩⟩

/-! ### 2. Small helpers for nice-name membership and `PairIter` casts -/

/-- For a nice `R`-name `σ` over `D`, `w ∈ val G σ ↔ ∃ q ∈ G, pair (check R.one w) q ∈ σ`. -/
private theorem mem_val_nice_ro {M : CTM.{u}} {R : ForcingPoset M.carrier}
    {D σ w : ZFSet.{u}} (hw : w ∈ D)
    (hσ_sub : σ ⊆ ZFSet.prod (dom (check R.one D)) R.P)
    {G : Set ZFSet.{u}} (hG : IsGeneric R G) :
    w ∈ val G σ ↔ ∃ q ∈ G, ZFSet.pair (check R.one w) q ∈ σ := by
  let _ := hw
  constructor
  · intro hm
    obtain ⟨c', q, hcq, hqG, heq⟩ := Forcing.mem_val.mp hm
    obtain ⟨c0, hc0, _, _, hp⟩ := ZFSet.mem_prod.mp (hσ_sub hcq)
    obtain ⟨_, hx⟩ := mem_dom.mp ((ZFSet.pair_inj.mp hp).1 ▸ hc0)
    obtain ⟨y, _, hy⟩ := mem_check.mp hx
    have hcy : c' = check R.one y := (ZFSet.pair_inj.mp hy).1
    have hyw : y = w := by rw [hcy, val_check hG.one_mem] at heq; exact heq
    rw [hcy, hyw] at hcq
    exact ⟨q, hqG, hcq⟩
  · rintro ⟨q, hqG, hcq⟩
    exact Forcing.mem_val.mpr ⟨check R.one w, q, hcq, hqG, val_check hG.one_mem w⟩

/-- Carriers of `M.extend (roPoset (S.iters a).poset)` agree along `a = b`. -/
theorem ext_cast_eq (S : RemapStageData s c P_tag δ) {a b : ℕ} (h : a = b)
    {G : Set ZFSet.{u}} (h1 : IsGeneric (roPoset (S.iters a).poset) G)
    (h2 : IsGeneric (roPoset (S.iters b).poset) G) :
    (s.middle.extend (roPoset (S.iters a).poset) h1).carrier =
    (s.middle.extend (roPoset (S.iters b).poset) h2).carrier := by
  subst h; rfl

/-- `dropLast` commutes with `dropFirst` on any `(l + n + k)`-tuple. -/
theorem dropLast_dropFirst_eq {l n k : ℕ} {J₁ J₂ z : ZFSet.{u}}
    (hz : ZFSet.IsFunc (zfNat ((l + n) + k)) J₁ z)
    (hdz : ZFSet.IsFunc (zfNat (n + k)) J₁ (dropFirst l (n + k) z))
    (hd : ZFSet.IsFunc (zfNat n) J₂ (dropFirst l n (dropLast (l + n) z))) :
    dropLast n (dropFirst l (n + k) z) = dropFirst l n (dropLast (l + n) z) :=
  func_ext (dropLast_func hdz) hd fun idx hi ↦ by
    obtain ⟨i, rfl⟩ := index_cases hi
    rw [apply_dropLast hdz (index_mem i),
      show apply (dropFirst l (n + k) z) (zfNat i.val) =
        apply (dropFirst l (n + k) z) (zfNat (Fin.castAdd k i).val) from rfl,
      apply_dropFirst (i := Fin.castAdd k i),
      apply_dropFirst (i := i),
      apply_dropLast hz (index_mem ⟨l + i.val, by omega⟩)]
    rfl

/-- `iterZName` membership cast across `a = b`. -/
private theorem dropFirst_zero_cast (S : RemapStageData s c P_tag δ) {m : ℕ}
    {G : Set ZFSet.{u}} (h1 : IsGeneric (roPoset (S.iters (0 + m)).poset) G)
    (_h2 : IsGeneric (roPoset (S.iters m).poset) G) :
    dropFirst 0 m (val G (iterZName S (0 + m))) = val G (iterZName S m) := by
  have aux : ∀ {a b : ℕ} (_ : a = b) (ha : IsGeneric (roPoset (S.iters a).poset) G),
      dropFirst 0 b (val G (iterZName S a)) = val G (iterZName S b) := by
    rintro _ _ rfl ha; exact dropFirst_zero_eq_fls cantorRealsIn_mem (iterZName_mem_tuples S _ ha)
  exact aux (Nat.zero_add m) h1

/-- `W_a ⊆ W_b` from `projImage R₀ (roProjGraph (S.emb 0 b)) G_b = G₀`. -/
theorem ext_sub_of_proj0 {S : RemapStageData s c P_tag δ} (R : TowerRO S)
    {m : ℕ} {G₀ Gₘ : Set ZFSet.{u}}
    (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀)
    (hGₘ : IsGeneric (roPoset (S.iters m).poset) Gₘ)
    (hpr : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 m)) Gₘ = G₀) :
    (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier ⊆
    (s.middle.extend (roPoset (S.iters m).poset) hGₘ).carrier := by
  have hπ := R.toReadTableTower.proj 0 m
  have hGc : IsGeneric (roPoset (S.iters (0 + m)).poset) Gₘ := by simpa [Nat.zero_add] using hGₘ
  have hs := projImage_ext_sub hπ hGc
  have h1 : (s.middle.extend (roPoset (S.iters 0).poset) hG₀).carrier =
      (s.middle.extend (roPoset (S.iters 0).poset) (projImage_generic hπ hGc)).carrier := by
    have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
        (a : IsGeneric (roPoset (S.iters 0).poset) H₁)
        (b : IsGeneric (roPoset (S.iters 0).poset) H₂),
        (s.middle.extend _ a).carrier = (s.middle.extend _ b).carrier := by rintro _ _ rfl _ _; rfl
    exact aux hpr.symm hG₀ (projImage_generic hπ hGc)
  exact fun x hx ↦ (ext_cast_eq S (Nat.zero_add m) hGc hGₘ) ▸ hs (h1 ▸ hx)

/-- `takeFirst l 0 (val G (iterZName S (l + 0))) = dropFirst 0 l (val G (iterZName S (0 + l)))`. -/
theorem takeFirst_zero_eq_dropFirst_zero (S : RemapStageData s c P_tag δ) {l : ℕ}
    {G : Set ZFSet.{u}} (h1 : IsGeneric (roPoset (S.iters (l + 0)).poset) G)
    (h2 : IsGeneric (roPoset (S.iters (0 + l)).poset) G) :
    takeFirst l 0 (val G (iterZName S (l + 0))) =
      dropFirst 0 l (val G (iterZName S (0 + l))) := by
  have aux : ∀ {a b : ℕ} (_ : a = b) (_ : b = l)
      (ha : IsGeneric (roPoset (S.iters a).poset) G)
      (hb : IsGeneric (roPoset (S.iters b).poset) G),
      takeFirst l 0 (val G (iterZName S a)) = dropFirst 0 l (val G (iterZName S b)) := by
    rintro _ _ rfl rfl ha _
    have hz := iterZName_mem_tuples S _ ha
    rw [dropFirst_zero_eq_fls cantorRealsIn_mem hz]
    exact func_ext
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mpr (tuple_func fun i : Fin _ ↦
          apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hz)
            (index_mem ⟨i.val, by omega⟩))))
      ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp hz) fun idx hi ↦ by
        obtain ⟨k, rfl⟩ := index_cases hi
        change apply (zfFinSeq _ fun j ↦ apply (val G (iterZName S _)) (zfNat j.val))
          (zfNat k.val) = _
        exact tuple_apply _ k
  exact aux (by omega) (Nat.zero_add l) h1 h2

/-- `evalCodeOn` form of `hasEval_swapBlocksCode` across any extension `W ⊇ V`. -/
theorem evalCodeOn_swapBlocksCode_iff {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W) {n k : ℕ}
    {C A x y : ZFSet.{u}} (hC : C ∈ V)
    (he : HasEval V (cantorRealsIn V) (zfNat (n + k)) C A)
    (hx : x ∈ tuples W (cantorRealsIn W) (zfNat k))
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W (k + n) (swapBlocksCode n k C) (concatTuple k n x y) ↔
      evalCodeOn W (n + k) C (concatTuple n k y x) := by
  obtain ⟨_, -, heW⟩ := hasEval_cantor_lift hVW hC he
  obtain ⟨_, -, he', hiff⟩ := hasEval_swapBlocksCode (hVW hC) heW
  rw [evalCodeOn_iff_of_hasEval he', evalCodeOn_iff_of_hasEval heW]
  exact hiff x hx y hy

/-! ### 3. `towerRO_case2_borel_step` -/

set_option linter.longDeclaration false in
set_option maxHeartbeats 1200000 in
-- Combines `hfn_ex`, `hmono`, `hinc`, `hden`, `hcompat`, and `hz_eq` in one closure.
/-- Complete `TowerRO S'` transport for a Case 2 Borel-cone (`C_l ↾ B`) successor step
`S' : RemapStageData s c P_tag (insert δ δ)` over `S : RemapStageData s c P_tag δ`. -/
@[nolint defsWithUnderscore]
def towerRO_case2_borel_step {S : RemapStageData s c P_tag δ}
    (S' : RemapStageData s c P_tag (insert δ δ))
    (R : TowerRO S) {l : ℕ} (hl : 0 < l)
    {B₀ C_B : ZFSet.{u}} (hCB : IsConeCodeName S l B₀ C_B)
    (hq₀ : coneCond S l C_B ∈ (roPoset (S.iters l).poset).P)
    {B T : ℕ → ZFSet.{u}} (hδ : δ ∈ s.base.κ)
    (hres : ∀ n, restrict (S'.books n) δ = restrict (S.books n) δ)
    (tbl : ∀ n, BorelTable (normPoset (S.iters n).poset) c.X (zfNat l) (B n) (T n))
    (hB_eval : ∀ n, ∀ Gₙ, ∀ hGₙ : IsGeneric (S.iters n).poset Gₙ,
      let G₀ := (S.emb 0 n).preimage Gₙ
      ∀ u ∈ tuples (s.middle.extend (S.iters n).poset hGₙ).carrier c.X (zfNat l),
        u ∈ val (normFilter (S.iters n).poset Gₙ) (B n) ↔
          evalCodeOn (s.middle.extend (S.iters n).poset hGₙ).carrier l
            (val (normFilter (S.iters 0).poset G₀) C_B) u)
    (hpe : ∀ G, ∀ hG : IsGeneric (S.iters 0).poset G,
      HasPosExt (s.middle.extend (S.iters 0).poset hG).carrier c.X)
    (htest_iff : ∀ n, ∀ a ∈ (extraZeroLift s c n).P, ∀ u ∈ s.base.pool δ,
      ∀ e ∈ entries s.middle.carrier true, ∀ e' ∈ entries s.middle.carrier true,
      PairTest (S'.books n) δ a u e e' ↔
        ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair a u)) (ZFSet.pair e e') ∈
          row s.middle.carrier (normPoset (S.iters n).poset).P
            (normPoset (S.iters n).poset).le (T n) true)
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
        val (normFilter (S.iters (n + k)).poset G) (apply (T (n + k)) (apply u' δ)) =
        val (normFilter (S.iters n).poset ((S.emb n k).preimage G))
          (apply (T n) (apply u δ))) :
    TowerRO S' := by
  classical
  let M := s.middle
  let RT := R.toReadTableTower
  let q₀ := coneCond S l C_B
  let Ts := RT.shift_borel l hq₀
  let embQ : ∀ n k, CompleteEmbedding (Ts.order n) (Ts.order (n + k)) :=
    fun n k ↦ borelShiftEmb R l hq₀ n k
  have hEm : entries M.carrier true ∈ M.carrier := entries_mem true
  have hXm : c.X ∈ M.carrier := s.ground_sub c.mem_X
  have hXsub : c.X ⊆ cantorRealsIn M.carrier := (baseTowerLift s c).X_sub_cantor
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hlm : zfNat l ∈ M.carrier := TransitiveModel.trans hωm (zfNat_mem_omega l)
  have h1m : zfNat 1 ∈ M.carrier := TransitiveModel.trans hωm (zfNat_mem_omega 1)
  have hCBl_m : codeBase.{u} (zfNat l) ∈ M.carrier := codeBase_mem hlm
  have hTx_m : tuples M.carrier c.X (zfNat l) ∈ M.carrier := tuples_mem _ hXm _ hlm
  have hCBn_m : ∀ n, codeBase.{u} (zfNat n) ∈ M.carrier :=
    fun n ↦ codeBase_mem (TransitiveModel.trans hωm (zfNat_mem_omega n))
  have hm_tf_m : shiftIdxMap.{u} 0 l ∈ M.carrier := shiftIdxMap_mem 0 l
  have hm_df_m : ∀ n, shiftIdxMap.{u} l n ∈ M.carrier := fun n ↦ shiftIdxMap_mem l n
  have hR_m : ∀ n, (roPoset (S.iters n).poset).P ∈ M.carrier := fun n ↦ (roPoset
    (S.iters n).poset).P_mem
  -- Precompute `τ_map`, `C_map`, `emb0`, `chkN`, `chk0`, and `σ_read`.
  have hτ_ex : ∀ n, ∃ τ_map ∈ M.carrier,
      let Rₙ := roPoset (S.iters n).poset
      let Tx := tuples M.carrier c.X (zfNat l)
      ZFSet.IsFunc (entries M.carrier true)
        (powersetIn M.carrier (ZFSet.prod (dom (check Rₙ.one Tx)) Rₙ.P)) τ_map ∧
      ∀ e ∈ entries M.carrier true,
        IsName Rₙ.P (apply τ_map e) ∧
        ∀ G, ∀ _hG : IsGeneric (S.iters n).poset G,
          val (roFilter (S.iters n).poset G) (apply τ_map e) =
            val (normFilter (S.iters n).poset G) (apply (T n) e) :=
    fun n ↦ exists_ro_tbl_map (tbl n)
  choose τ_map hτ_m hτ_f hτ_spec using hτ_ex
  have hC_ex : ∀ n, ∃ C_map ∈ M.carrier,
      let Rₙ := roPoset (S.iters n).poset
      ZFSet.IsFunc (entries M.carrier true)
        (powersetIn M.carrier (ZFSet.prod (dom (check Rₙ.one (codeBase (zfNat l)))) Rₙ.P))
        C_map ∧
      ∀ e ∈ entries M.carrier true, ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
        let W := (M.extend Rₙ hG).carrier
        val G (apply C_map e) ⊆ codeBase (zfNat l) ∧
        ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat l) (val G (apply C_map e)) A ∧
          A ∩ tuples W c.X (zfNat l) =
            val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset G)) (apply (T n) e) :=
    fun n ↦ by
      obtain ⟨Cm, hCm_m, hCm_f, hCm_sp⟩ := exists_borel_code_map (RT.ccc n) hl hXm hXsub hEm
        (hτ_m n)
        (fun e he ↦ (hτ_spec n e he).1)
        (fun e he G hG ↦ by
          obtain ⟨hGp, hW⟩ := roPreFilter_generic hG
          have hve := (hτ_spec n e he).2 (roPreFilter (S.iters n).poset G) hGp
          rw [hW.1] at hve; rw [hve]
          have hbor := (mem_positives.mp ((mem_restrictBelow.mp
            ((tbl n).cond _ (normFilter_generic hGp) he)).1)).1
          have hEqW : (s.middle.extend (normPoset (S.iters n).poset)
              (normFilter_generic hGp)).carrier = (s.middle.extend (RT.order n) hG).carrier :=
            (genericExtension_normFilter_eq hGp).trans hW.2
          have hbc : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
              (_ : W₁ = W₂), borel W₁ c.X (zfNat l) = borel W₂ c.X (zfNat l) := by
            intro W₁ W₂ _ _ h; subst h; rfl
          exact (hbc hEqW).subset hbor)
      refine ⟨Cm, hCm_m, hCm_f, fun e he G hG ↦ ?_⟩
      obtain ⟨hGp, hW⟩ := roPreFilter_generic hG
      obtain ⟨hsub, A, hAm, hEv, hEq⟩ := hCm_sp e he G hG
      have hve := (hτ_spec n e he).2 (roPreFilter (S.iters n).poset G) hGp
      rw [hW.1] at hve
      exact ⟨hsub, A, hAm, hEv, hEq.trans hve⟩
  choose C_map hC_m hC_f hC_spec using hC_ex
  have hemb_ex : ∀ n, ∃ g ∈ M.carrier,
      ZFSet.IsFunc (roPoset (S.iters 0).poset).P (roPoset (S.iters (l + n)).poset).P g ∧
      ∀ r ∈ (roPoset (S.iters 0).poset).P,
        apply g r = apply (roCompleteEmbed (S.emb 0 (l + n))).fn r :=
    fun n ↦ exists_roEmbed_graph (l + n)
  choose emb0 hemb0_m hemb0_f hemb0_app using hemb_ex
  have hchkN_ex : ∀ n, ∃ g ∈ M.carrier,
      ZFSet.IsFunc (codeBase (zfNat l))
        (dom (check (roPoset (S.iters n).poset).one (codeBase (zfNat l)))) g ∧
      ∀ w ∈ codeBase (zfNat l), apply g w = check (roPoset (S.iters n).poset).one w :=
    fun n ↦ exists_check_map hCBl_m (roPoset (S.iters n).poset).one_mem
  choose chkN hchkN_m hchkN_f hchkN_app using hchkN_ex
  have hchk0_ex : ∀ n, ∃ g ∈ M.carrier,
      ZFSet.IsFunc (ZFSet.prod (roPoset (S.iters n).poset).P (codeBase (zfNat n)))
        (dom (check (roPoset (S.iters 0).poset).one
          (ZFSet.prod (roPoset (S.iters n).poset).P (codeBase (zfNat n))))) g ∧
      ∀ x ∈ ZFSet.prod (roPoset (S.iters n).poset).P (codeBase (zfNat n)),
        apply g x = check (roPoset (S.iters 0).poset).one x :=
    fun n ↦ exists_check_map (prod_mem (hR_m n) (hCBn_m n)) (roPoset (S.iters 0).poset).one_mem
  choose chk0 hchk0_m hchk0_f hchk0_app using hchk0_ex
  have hread_ex : ∀ n, 0 < n → ∃ σ ∈ M.carrier, IsName (roPoset (S.iters 0).poset).P σ ∧
      ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
        let W₀ := (M.extend (roPoset (S.iters 0).poset) hG₀).carrier
        (∀ q ∈ (roPoset (S.iters n).poset).P, ∃ A ∈ W₀,
          HasEval W₀ (cantorRealsIn W₀) (zfNat n) (readSlice (val G₀ σ) q n) A) ∧
        ∀ Gₙ, ∀ hGₙ : IsGeneric (roPoset (S.iters n).poset) Gₙ,
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
          ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ Gₙ ↔
            evalCodeOn (M.extend (roPoset (S.iters n).poset) hGₙ).carrier n
              (readSlice (val G₀ σ) q n) (val Gₙ (iterZName S n)) :=
    fun n hn ↦ exists_read_tab_name R hn
  let σ_read : ℕ → ZFSet.{u} := fun n ↦ if h : 0 < n then (hread_ex n h).choose else ∅
  have hσr_m : ∀ n, σ_read n ∈ M.carrier := fun n ↦ by
    dsimp only [σ_read]; split_ifs with h
    · exact (hread_ex n h).choose_spec.1
    · exact empty_mem M.carrier
  have hσr_n : ∀ n, IsName (roPoset (S.iters 0).poset).P (σ_read n) := fun n ↦ by
    dsimp only [σ_read]; split_ifs with h
    · exact (hread_ex n h).choose_spec.2.1
    · exact isName_empty _
  have hσr_spec : ∀ n (hn : 0 < n), ∀ G₀, ∀ hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀,
      let W₀ := (M.extend (roPoset (S.iters 0).poset) hG₀).carrier
      (∀ q ∈ (roPoset (S.iters n).poset).P, ∃ A ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) (readSlice (val G₀ (σ_read n)) q n) A) ∧
      ∀ Gₙ, ∀ hGₙ : IsGeneric (roPoset (S.iters n).poset) Gₙ,
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ = G₀ →
        ∀ q ∈ (roPoset (S.iters n).poset).P, q ∈ Gₙ ↔
          evalCodeOn (M.extend (roPoset (S.iters n).poset) hGₙ).carrier n
            (readSlice (val G₀ (σ_read n)) q n) (val Gₙ (iterZName S n)) := fun n hn ↦ by
    dsimp only [σ_read]; rw [dite_eq_left hn]; exact (hread_ex n hn).choose_spec.2.2
  -- Build the parameter lists and `roForceSet` maps for `n = 0` and `n > 0`.
  let φ0 := andQbMem uniform_mapCond_zero_s.{u}.choose
  have hφ0 := uniform_mapCond_zero_s.{u}.choose_spec
  let φp := andQbMem uniform_mapCond_pos_s.{u}.choose
  have hφp := uniform_mapCond_pos_s.{u}.choose_spec
  let baseList0 : List ZFSet.{u} :=
    let P_l := roPoset (S.iters (l + 0)).poset
    [check P_l.one (RT.embed l 0 q₀), Forcing.gDot P_l.P P_l.one,
     check P_l.one ∅, check P_l.one (roPoset (S.iters 0).poset).P,
     check P_l.one (codeBase (zfNat l)), check P_l.one (zfNat l),
     iterZName S (l + 0), check P_l.one (zfNat 1), Forcing.gDot P_l.P P_l.one,
     check P_l.one ∅, check P_l.one (chkN 0), check P_l.one (emb0 0),
     check P_l.one ∅, check P_l.one (shiftIdxMap 0 l)]
  let baseListP : ℕ → List ZFSet.{u} := fun n ↦
    let P_ln := roPoset (S.iters (l + n)).poset
    let Rₙ := roPoset (S.iters n).poset
    let R₀ := roPoset (S.iters 0).poset
    [check P_ln.one (RT.embed l n q₀), Forcing.gDot P_ln.P P_ln.one,
     check P_ln.one ∅, check P_ln.one (niceReadName R₀ Rₙ.P (σ_read n) n),
     check P_ln.one Rₙ.P, check P_ln.one R₀.P, check P_ln.one (codeBase (zfNat l)),
     check P_ln.one (codeBase (zfNat n)), check P_ln.one (zfNat n),
     check P_ln.one (zfNat l), iterZName S (l + n), check P_ln.one (zfNat 1),
     Forcing.gDot P_ln.P P_ln.one, check P_ln.one ∅, check P_ln.one (chk0 n),
     check P_ln.one (chkN n), check P_ln.one (emb0 n), check P_ln.one ∅,
     check P_ln.one (shiftIdxMap l n), check P_ln.one (shiftIdxMap 0 l)]
  let mkList : ∀ n, ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → List ZFSet.{u} :=
    fun n σC p₀ hasD ↦
      let P_ln := roPoset (S.iters (l + n)).poset
      if n = 0 then
        ((baseList0.set 2 (check P_ln.one σC)).set 9 (check P_ln.one p₀)).set
          12 (check P_ln.one hasD)
      else
        (((baseListP n).set 2 (check P_ln.one σC)).set 13 (check P_ln.one p₀)).set
          17 (check P_ln.one hasD)
  let mkCond : ∀ n, ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} :=
    fun n σC p₀ hasD ↦
      let P_ln := roPoset (S.iters (l + n)).poset
      roForceSet P_ln (if n = 0 then φ0 else φp) (envOfList (mkList n σC p₀ hasD))
  -- Define the pure semantic predicate `MapProp` and helper `readFn`.
  let G0Of : ∀ n, Set ZFSet.{u} → Set ZFSet.{u} := fun n G_ln ↦
    projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln
  have hG0_gen : ∀ n {G_ln : Set ZFSet.{u}} (hG_ln : IsGeneric (roPoset (S.iters
    (l + n)).poset) G_ln),
      IsGeneric (roPoset (S.iters 0).poset) (G0Of n G_ln) := fun n {G_ln} hG_ln ↦ by
    have hGc : IsGeneric (RT.order (0 + (l + n))) G_ln := by
      have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_ln →
          IsGeneric (roPoset (S.iters b).poset) G_ln := by rintro _ _ rfl; exact id
      exact aux (Nat.zero_add (l + n)).symm hG_ln
    exact projImage_generic (RT.proj 0 (l + n)) hGc
  have hread_fn : ∀ n (hn : 0 < n) {G₀ : Set ZFSet.{u}}
      (hG₀ : IsGeneric (roPoset (S.iters 0).poset) G₀),
      let Rₙ := roPoset (S.iters n).poset
      let W₀ := (M.extend (roPoset (S.iters 0).poset) hG₀).carrier
      ∃ fr ∈ W₀, ZFSet.IsFunc Rₙ.P (powersetIn W₀ (codeBase (zfNat n))) fr ∧
        ∀ q ∈ Rₙ.P, apply fr q = readSlice (val G₀ (σ_read n)) q n := fun n hn G₀ hG₀ ↦ by
    let R₀ := roPoset (S.iters 0).poset
    let Rₙ := roPoset (S.iters n).poset
    let W₀ := (M.extend R₀ hG₀).carrier
    have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension R₀ hG₀.one_mem
    have hval_m : val G₀ (σ_read n) ∈ W₀ := (Name.mk (hσr_m n) (hσr_n n)).value hG₀
    have hCBm : codeBase.{u} (zfNat n) ∈ W₀ :=
      codeBase_mem (TransitiveModel.trans (M := W₀) omega_mem (zfNat_mem_omega n))
    have hPm : Rₙ.P ∈ W₀ := hMW₀ Rₙ.P_mem
    let fr := ZFSet.pairSep (fun q C ↦ q ∈ Rₙ.P ∧ C ⊆ codeBase (zfNat n) ∧
        ∀ w ∈ codeBase (zfNat n), w ∈ C ↔ ZFSet.pair q w ∈ val G₀ (σ_read n))
      Rₙ.P (powersetIn W₀ (codeBase (zfNat n)))
    have hfm : fr ∈ W₀ := pairSep_mem (by zfdef) hPm (powersetIn_mem hCBm)
    have hrm : ∀ q ∈ Rₙ.P, readSlice (val G₀ (σ_read n)) q n ∈ powersetIn W₀ (codeBase (zfNat n)) :=
      fun q hq ↦ by
        have _ := TransitiveModel.trans hPm hq
        exact (mem_powersetIn hCBm).mpr
          ⟨sep_mem_of_definable (by zfdef : Definable1 W₀ fun w ↦
              ZFSet.pair q w ∈ val G₀ (σ_read n)) hCBm, ZFSet.sep_subset⟩
    have hff : ZFSet.IsFunc Rₙ.P (powersetIn W₀ (codeBase (zfNat n))) fr :=
      ⟨Filling.pairSep_subset, fun q hq ↦
        ⟨readSlice (val G₀ (σ_read n)) q n,
         Filling.pair_mem_pairSep.mpr ⟨hq, hrm q hq, hq, ZFSet.sep_subset,
           fun _ hw ↦ mem_readSlice.trans ⟨And.right, fun h ↦ ⟨hw, h⟩⟩⟩,
         fun C hC ↦ by
           obtain ⟨_, _, _, hs, hi⟩ := Filling.pair_mem_pairSep.mp hC
           exact ZFSet.ext fun w ↦ ⟨fun hw ↦ mem_readSlice.mpr ⟨hs hw, (hi w (hs hw)).mp hw⟩,
             fun hw ↦ (hi w (mem_readSlice.mp hw).1).mpr (mem_readSlice.mp hw).2⟩⟩⟩
    exact ⟨fr, hfm, hff, fun q hq ↦ apply_eq_of_mem (isFunction_of_isFunc hff)
      (Filling.pair_mem_pairSep.mpr ⟨hq, hrm q hq, hq, ZFSet.sep_subset,
        fun _ hw ↦ mem_readSlice.trans ⟨And.right, fun h ↦ ⟨hw, h⟩⟩⟩)⟩
  -- Semantic predicate `GnOf n G_ln`: equals `G₀` at `n = 0`, and pullback at `n > 0`.
  let GnOf : ∀ n, Set ZFSet.{u} → Set ZFSet.{u} := fun n G_ln ↦
    if h : 0 < n then
      if hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln then
        { q | q ∈ (roPoset (S.iters n).poset).P ∧
              evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier n
                (readSlice (val (G0Of n G_ln) (σ_read n)) q n)
                (dropFirst l n (val G_ln (iterZName S (l + n)))) }
      else ∅
    else G0Of 0 G_ln
  have hGn_spec : ∀ n {G_ln : Set ZFSet.{u}}
      (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln),
      ∃ hGn : IsGeneric (roPoset (S.iters n).poset) (GnOf n G_ln),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) (GnOf n G_ln) =
          G0Of n G_ln ∧
        (0 < n → val (GnOf n G_ln) (iterZName S n) =
          dropFirst l n (val G_ln (iterZName S (l + n)))) ∧
        (0 < n → ∀ q ∈ (roPoset (S.iters n).poset).P,
          q ∈ GnOf n G_ln ↔
            evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier n
              (readSlice (val (G0Of n G_ln) (σ_read n)) q n)
              (dropFirst l n (val G_ln (iterZName S (l + n))))) ∧
        genericSet (roPoset (S.iters n).poset) (GnOf n G_ln) ∈
          (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier ∧
        (M.extend (roPoset (S.iters n).poset) hGn).carrier ⊆
          (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier := by
    intro n G_ln hG_ln
    cases n with
    | zero =>
      have hG₀ := hG0_gen 0 hG_ln
      have hpr0 : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 0)) (G0Of 0 G_ln) =
          G0Of 0 G_ln := by
        ext p; constructor
        · rintro ⟨hp, q, hq, hle⟩
          rw [S.apply_roProj_zero 0 (hG₀.subset hq)] at hle; exact hG₀.upward hq hp hle
        · intro hp; refine ⟨hG₀.subset hp, p, hp, ?_⟩
          rw [S.apply_roProj_zero 0 (hG₀.subset hp)]
          exact (roPoset (S.iters 0).poset).le_refl p (hG₀.subset hp)
      exact ⟨by simpa [GnOf] using hG₀, by simpa [GnOf] using hpr0,
        fun h ↦ (Nat.not_lt_zero 0 h).elim, fun h ↦ (Nat.not_lt_zero 0 h).elim,
        by
          have hgd : val (G0Of 0 G_ln) (Forcing.gDot (roPoset (S.iters 0).poset).P
              (roPoset (S.iters 0).poset).one) = genericSet (roPoset (S.iters 0).poset)
                (G0Of 0 G_ln) := by
            ext p; rw [mem_genericSet hG₀.subset]; constructor
            · intro hp; obtain ⟨_, r, hcr, hrG, rfl⟩ := Forcing.mem_val.mp hp
              obtain ⟨_, _, he⟩ := mem_gDot.mp hcr; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
              rwa [val_check hG₀.one_mem]
            · intro hp; exact Forcing.mem_val.mpr ⟨_, _, mem_gDot.mpr ⟨p, hG₀.subset hp, rfl⟩, hp,
                val_check hG₀.one_mem p⟩
          have hm0 := (Name.mk (gDot_mem (roPoset (S.iters 0).poset))
            (isName_gDot (roPoset (S.iters 0).poset).one_mem_P)).value hG₀
          rw [hgd] at hm0
          exact (ext_sub_of_proj0 R hG₀ hG_ln rfl) (by simpa [GnOf] using hm0),
        ext_sub_of_proj0 R hG₀ hG_ln rfl⟩
    | succ k =>
      have hpos : 0 < k + 1 := Nat.succ_pos k
      have hG₀ := hG0_gen (k + 1) hG_ln
      obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn (k + 1) hpos hG₀
      obtain ⟨hGn0, hpr, hz_eq⟩ := read_tab_generic_of_padLeft R hpos hG₀ hG_ln rfl hfm hff
        (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec (k + 1) hpos _ hG₀).1 q hq)
        (fun G₁ hG₁ hpr q hq ↦ by
          rw [hfe q hq]; exact (hσr_spec (k + 1) hpos _ hG₀).2 G₁ hG₁ hpr q hq)
      have heq : GnOf (k + 1) G_ln =
          { q | q ∈ (roPoset (S.iters (k + 1)).poset).P ∧
                evalCodeOn (M.extend (roPoset (S.iters (l + (k + 1))).poset) hG_ln).carrier
                  (k + 1) (apply fr q) (dropFirst l (k + 1) (val G_ln (iterZName S (l +
                    (k + 1))))) } := by
        ext q; simp only [GnOf, dite_eq_left hpos, dite_eq_left hG_ln, Set.mem_ofPred_eq]
        exact and_congr_right fun hq ↦ by rw [hfe q hq]
      have hGn : IsGeneric (roPoset (S.iters (k + 1)).poset) (GnOf (k + 1) G_ln) := heq ▸ hGn0
      have hW₀_ln := ext_sub_of_proj0 R hG₀ hG_ln rfl
      have hMW₀ : M.carrier ⊆ (M.extend (roPoset (S.iters 0).poset) hG₀).carrier :=
        subset_genericExtension _ hG₀.one_mem
      let W_ln := (M.extend (roPoset (S.iters (l + (k + 1))).poset) hG_ln).carrier
      let Rₙ := roPoset (S.iters (k + 1)).poset
      let z_n := dropFirst l (k + 1) (val G_ln (iterZName S (l + (k + 1))))
      have hz_n : z_n ∈ tuples W_ln (cantorRealsIn W_ln) (zfNat (k + 1)) :=
        dropFirst_mem_tuples cantorRealsIn_mem (iterZName_mem_tuples S (l + (k + 1)) hG_ln)
      have hzm : z_n ∈ W_ln := TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
        (TransitiveModel.trans omega_mem (zfNat_mem_omega (k + 1)))) hz_n
      have h1m_ln : zfNat.{u} 1 ∈ W_ln := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
      have hkm_ln : zfNat.{u} (k + 1) ∈ W_ln :=
        TransitiveModel.trans omega_mem (zfNat_mem_omega (k + 1))
      obtain ⟨ψ, hψ⟩ := uniform_isPointwiseEvalRel.{u}
      have hdef_q : Definable1 W_ln fun q ↦
          IsPointwiseEvalRel W_ln (apply fr q) (zfNat (k + 1)) z_n (zfNat 1) := by
        let idx : ℕ → ℕ := fun i ↦ match i with | 0 => 0 | 1 => 1 | 2 => 3 | _ => 5
        have hpar_m : ∀ i, envOfList [zfNat (k + 1), z_n, zfNat 1] i ∈ W_ln :=
          envOfList_forall (empty_mem W_ln) fun w hw ↦ by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hw
            rcases hw with rfl | rfl | rfl <;> assumption
        have hdef_C : Definable1 W_ln fun C ↦
            IsPointwiseEvalRel W_ln C (zfNat (k + 1)) z_n (zfNat 1) := by
          refine ⟨ψ.reindex idx, envOfList [zfNat (k + 1), z_n, zfNat 1], hpar_m, fun ρ hρ ↦ ?_⟩
          rw [Forcing.realize_reindex]
          have h1 := (hψ W_ln (interleave ρ (envOfList [zfNat (k + 1), z_n, zfNat 1]) ∘ idx)
            (fun i ↦ interleave_mem hρ hpar_m (idx i))).symm
          exact Iff.trans (by
            dsimp only [Function.comp_apply, idx, interleave, envOfList]; rfl) h1
        have _ := hW₀_ln hfm; zfdef [hdef_C, def_app, app_mem]
      have hgset_m : genericSet Rₙ (GnOf (k + 1) G_ln) ∈ W_ln := by
        have hs := sep_mem_of_definable hdef_q (hW₀_ln (hMW₀ Rₙ.P_mem))
        convert hs using 1; ext q
        rw [mem_genericSet hGn.subset, ZFSet.mem_sep, heq]
        simp only [Set.mem_ofPred_eq]
        constructor
        · rintro ⟨hq, hev⟩
          obtain ⟨Aq, -, hAq⟩ := (hσr_spec (k + 1) hpos _ hG₀).1 q hq
          rw [← hfe q hq] at hAq
          obtain ⟨_, -, hAq_ln⟩ := hasEval_cantor_lift hW₀_ln
            (apply_mem hfm (hMW₀ (TransitiveModel.trans Rₙ.P_mem hq))) hAq
          exact ⟨hq, (isPointwiseEvalRel_iff hz_n).mpr
            ((evalCodeOn_iff_pointwiseEvalRk hAq_ln hz_n).mp hev)⟩
        · rintro ⟨hq, hpt⟩
          obtain ⟨Aq, -, hAq⟩ := (hσr_spec (k + 1) hpos _ hG₀).1 q hq
          rw [← hfe q hq] at hAq
          obtain ⟨_, -, hAq_ln⟩ := hasEval_cantor_lift hW₀_ln
            (apply_mem hfm (hMW₀ (TransitiveModel.trans Rₙ.P_mem hq))) hAq
          exact ⟨hq, (evalCodeOn_iff_pointwiseEvalRk hAq_ln hz_n).mpr
            ((isPointwiseEvalRel_iff hz_n).mp hpt)⟩
      exact ⟨hGn, heq ▸ hpr, fun _ ↦ heq ▸ hz_eq,
        fun _ q hq ↦ by simp only [GnOf, dite_eq_left hpos, dite_eq_left hG_ln, Set.mem_ofPred_eq,
          hq, true_and],
        hgset_m, genericExtension_subset_of_mem Rₙ hGn.subset (hMW₀.trans hW₀_ln) hgset_m⟩
  -- Semantic predicate `MapProp`.
  let MapProp : ∀ n (G_ln : Set ZFSet.{u}),
      IsGeneric (roPoset (S.iters (l + n)).poset) G_ln →
      ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun n G_ln hG_ln p₀ σC hasD ↦
    RT.embed l n q₀ ∈ G_ln ∧ p₀ ∈ GnOf n G_ln ∧
    (hasD = ∅ ∨ evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l
      (val (GnOf n G_ln) σC) (takeFirst l n (val G_ln (iterZName S (l + n)))))
  -- Check `hreal_iff`: `Realize (if n = 0 then φ0 else φp) ↔ MapProp`.
  have hreal_iff : ∀ n {G_ln : Set ZFSet.{u}}
      (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
      {σC p₀ hasD : ZFSet.{u}},
      σC ∈ M.carrier → p₀ ∈ (roPoset (S.iters n).poset).P → hasD ∈ M.carrier →
      σC ⊆ ZFSet.prod (dom (check (roPoset (S.iters n).poset).one (codeBase (zfNat l))))
        (roPoset (S.iters n).poset).P →
      (hasD ≠ ∅ → ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
        ∃ A ∈ (M.extend (roPoset (S.iters n).poset) hG).carrier,
          HasEval (M.extend (roPoset (S.iters n).poset) hG).carrier
            (cantorRealsIn (M.extend (roPoset (S.iters n).poset) hG).carrier)
            (zfNat l) (val G σC) A) →
      (Realize (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier
        (if n = 0 then φ0 else φp) (val G_ln ∘ envOfList (mkList n σC p₀ hasD)) ↔
       MapProp n G_ln hG_ln p₀ σC hasD) := by
    intro n G_ln hG_ln σC p₀ hasD hσM hp0_mem hhM hσ_sub hσ_ev
    have hpM : p₀ ∈ M.carrier := TransitiveModel.trans (roPoset (S.iters n).poset).P_mem hp0_mem
    let P_ln := roPoset (S.iters (l + n)).poset
    let R₀ := roPoset (S.iters 0).poset
    let Rₙ := roPoset (S.iters n).poset
    let W_ln := (M.extend P_ln hG_ln).carrier
    have hMW_ln : M.carrier ⊆ W_ln := subset_genericExtension P_ln hG_ln.one_mem
    have hG₀ := hG0_gen n hG_ln
    have hW₀_ln := ext_sub_of_proj0 R hG₀ hG_ln rfl
    have hG0_emb : ∀ q ∈ R₀.P, q ∈ G0Of n G_ln ↔ ∃ er ∈ genericSet P_ln G_ln,
        ZFSet.pair q er ∈ emb0 n := fun q hq ↦ by
      dsimp only [G0Of]
      rw [← roCompleteEmbed_preimage_eq (S.emb 0 (l + n))
        (by simpa [Nat.zero_add] using hG_ln)]
      constructor
      · intro ⟨_, hmem⟩
        exact ⟨apply (roCompleteEmbed (S.emb 0 (l + n))).fn q,
          (mem_genericSet hG_ln.subset).mpr hmem,
          by rw [← hemb0_app n q hq]
             exact pair_apply_mem (isFunction_of_isFunc (hemb0_f n))
               ((dom_eq_of_isFunc (hemb0_f n)).symm ▸ hq)⟩
      · rintro ⟨er, her, hpair⟩
        have heq := (apply_eq_of_mem (isFunction_of_isFunc (hemb0_f n)) hpair).symm.trans
          (hemb0_app n q hq)
        exact ⟨hq, heq ▸ (mem_genericSet hG_ln.subset).mp her⟩
    have hz_ln := iterZName_mem_tuples S (l + n) hG_ln
    have htf_mem : takeFirst l n (val G_ln (iterZName S (l + n))) ∈
        tuples W_ln (cantorRealsIn W_ln) (zfNat l) :=
      (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mpr (tuple_func fun i ↦
        apply_mem_codomain ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hz_ln)
          (index_mem ⟨i.val, by omega⟩))
    have htf_eq_seq : takeFirst l n (val G_ln (iterZName S (l + n))) =
        zfFinSeq l (fun i : Fin l ↦ apply (val G_ln (iterZName S (l + n))) (zfNat (0 + i.val))) :=
      func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp htf_mem)
        (tuple_func fun i ↦ apply_mem_codomain
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hz_ln)
          (index_mem ⟨0 + i.val, by omega⟩))
        fun idx hi ↦ by
          obtain ⟨k, rfl⟩ := index_cases hi
          change apply (zfFinSeq l fun j ↦ apply (val G_ln (iterZName S (l + n))) (zfNat j.val))
            (zfNat k.val) = apply (zfFinSeq l fun j ↦ apply (val G_ln (iterZName S (l + n)))
              (zfNat (0 + j.val))) (zfNat k.val)
          rw [tuple_apply _ k, tuple_apply _ k]; simp
    have hck : ∀ x, val G_ln (check P_ln.one x) = x := fun x ↦ val_check hG_ln.one_mem x
    have hgdot : val G_ln (Forcing.gDot P_ln.P P_ln.one) = genericSet P_ln G_ln := by
      ext p; rw [mem_genericSet hG_ln.subset]; constructor
      · intro hp
        obtain ⟨_, r, hcr, hrG, rfl⟩ := Forcing.mem_val.mp hp
        obtain ⟨_, _, he⟩ := mem_gDot.mp hcr
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        rw [hck]; exact hrG
      · intro hp; exact Forcing.mem_val.mpr ⟨_, _, mem_gDot.mpr ⟨p, hG_ln.subset hp, rfl⟩, hp,
        hck p⟩
    have hval_slice : ∀ {q : ZFSet.{u}}, q ∈ Rₙ.P → ∀ w ∈ codeBase (zfNat n),
        (∃ r ∈ R₀.P, (∃ er ∈ genericSet P_ln G_ln, ZFSet.pair r er ∈ emb0 n) ∧
          ∃ cw, ZFSet.pair (ZFSet.pair q w) cw ∈ chk0 n ∧
            ZFSet.pair cw r ∈ niceReadName R₀ Rₙ.P (σ_read n) n) ↔
        w ∈ readSlice (val (G0Of n G_ln) (σ_read n)) q n := fun {q} hq w hw ↦ by
      rw [mem_readSlice_niceReadName R₀ Rₙ.P_mem hq (hσr_m n) (hσr_n n) n hG₀]
      simp only [hw, true_and]
      refine exists_congr fun r ↦ and_congr_right fun hr ↦ ?_
      rw [hG0_emb r hr]
      refine and_congr_right fun _ ↦ ?_
      have hcw_eq := hchk0_app n (ZFSet.pair q w) (ZFSet.pair_mem_prod.mpr ⟨hq, hw⟩)
      exact ⟨fun ⟨cw, h1, h2⟩ ↦
          ((apply_eq_of_mem (isFunction_of_isFunc (hchk0_f n)) h1).symm.trans hcw_eq) ▸ h2,
        fun h2 ↦ ⟨check R₀.one (ZFSet.pair q w),
          hcw_eq ▸ pair_apply_mem (isFunction_of_isFunc (hchk0_f n))
            ((dom_eq_of_isFunc (hchk0_f n)).symm ▸ ZFSet.pair_mem_prod.mpr ⟨hq, hw⟩), h2⟩⟩
    have hval_Ce : ∀ {G_n : Set ZFSet.{u}}, IsGeneric Rₙ G_n → ∀ w ∈ codeBase (zfNat l),
        (∃ q ∈ genericSet Rₙ G_n, ∃ cw, ZFSet.pair w cw ∈ chkN n ∧ ZFSet.pair cw q ∈ σC) ↔
        w ∈ val G_n σC := fun {G_n} hGn w hw ↦ by
      rw [mem_val_nice_ro hw hσ_sub hGn]
      refine exists_congr fun q ↦ by
        rw [mem_genericSet hGn.subset]
        refine and_congr_right fun _ ↦ ?_
        have hcw_eq := hchkN_app n w hw
        exact ⟨fun ⟨cw, h1, h2⟩ ↦
            ((apply_eq_of_mem (isFunction_of_isFunc (hchkN_f n)) h1).symm.trans hcw_eq) ▸ h2,
          fun h2 ↦ ⟨check Rₙ.one w,
            hcw_eq ▸ pair_apply_mem (isFunction_of_isFunc (hchkN_f n))
              ((dom_eq_of_isFunc (hchkN_f n)).symm ▸ hw), h2⟩⟩
    cases n with
    | zero =>
      simp only [ite_true]
      have hsp := hφ0 W_ln
        (val G_ln ∘ envOfList (mkList 0 σC p₀ hasD) ∘ (· + 2))
        (fun i ↦ by
          match i with
          | 0 => change val G_ln (check P_ln.one σC) ∈ W_ln; rw [hck]; exact hMW_ln hσM
          | 1 => change val G_ln (check P_ln.one R₀.P) ∈ W_ln; rw [hck]; exact hMW_ln (hR_m 0)
          | 2 => change val G_ln (check P_ln.one (codeBase (zfNat l))) ∈ W_ln
                 rw [hck]; exact hMW_ln hCBl_m
          | 3 => change val G_ln (check P_ln.one (zfNat l)) ∈ W_ln; rw [hck]; exact hMW_ln hlm
          | 4 => change val G_ln (iterZName S (l + 0)) ∈ W_ln
                 exact TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _ (hMW_ln hlm)) hz_ln
          | 5 => change val G_ln (check P_ln.one (zfNat 1)) ∈ W_ln; rw [hck]; exact hMW_ln h1m
          | 6 => change val G_ln (Forcing.gDot P_ln.P P_ln.one) ∈ W_ln
                 exact (Name.mk (gDot_mem P_ln) (isName_gDot P_ln.one_mem_P)).value hG_ln
          | 7 => change val G_ln (check P_ln.one p₀) ∈ W_ln; rw [hck]; exact hMW_ln hpM
          | 8 => change val G_ln (check P_ln.one (chkN 0)) ∈ W_ln
                 rw [hck]; exact hMW_ln (hchkN_m 0)
          | 9 => change val G_ln (check P_ln.one (emb0 0)) ∈ W_ln
                 rw [hck]; exact hMW_ln (hemb0_m 0)
          | 10 => change val G_ln (check P_ln.one hasD) ∈ W_ln; rw [hck]; exact hMW_ln hhM
          | 11 => change val G_ln (check P_ln.one (shiftIdxMap 0 l)) ∈ W_ln
                  rw [hck]; exact hMW_ln hm_tf_m
          | k + 12 => change val G_ln ∅ ∈ W_ln; rw [val_empty]; exact empty_mem W_ln)
      have hcons0 : val G_ln ∘ envOfList (mkList 0 σC p₀ hasD) =
          envCons (RT.embed l 0 q₀) (envCons (genericSet P_ln G_ln)
            (val G_ln ∘ envOfList (mkList 0 σC p₀ hasD) ∘ (· + 2))) := by
        funext i; cases i with
        | zero => change val G_ln (check P_ln.one (RT.embed l 0 q₀)) = _; exact hck _
        | succ j => cases j with
          | zero => change val G_ln (Forcing.gDot P_ln.P P_ln.one) = _; exact hgdot
          | succ k => rfl
      rw [hcons0, realize_andQbMem]
      have hq_iff : RT.embed l 0 q₀ ∈ genericSet P_ln G_ln ↔ RT.embed l 0 q₀ ∈ G_ln :=
        mem_genericSet hG_ln.subset
      rw [hsp, hq_iff, and_comm]
      refine and_congr_right fun _ ↦ ?_
      have hce_rw : ∀ (ρ : ℕ → ZFSet.{u}),
          ρ 0 = σC → ρ 1 = R₀.P → ρ 2 = codeBase (zfNat l) → ρ 3 = zfNat l →
          ρ 4 = val G_ln (iterZName S (l + 0)) → ρ 5 = zfNat 1 →
          ρ 6 = genericSet P_ln G_ln → ρ 7 = p₀ → ρ 8 = chkN 0 →
          ρ 9 = emb0 0 → ρ 10 = hasD → ρ 11 = shiftIdxMap 0 l →
          ((∃ er ∈ ρ 6, ZFSet.pair (ρ 7) er ∈ ρ 9) ∧
            (ρ 10 = ∅ ∨ ∃ z_l ∈ W_ln, IsSliceRel z_l (ρ 4) (ρ 11) ∧
              ∃ C_e ∈ W_ln, C_e ⊆ ρ 2 ∧
                (∀ w ∈ ρ 2, w ∈ C_e ↔
                  ∃ q ∈ ρ 1, (∃ er ∈ ρ 6, ZFSet.pair q er ∈ ρ 9) ∧
                    ∃ cw, ZFSet.pair w cw ∈ ρ 8 ∧ ZFSet.pair cw q ∈ ρ 0) ∧
                IsPointwiseEvalRel W_ln C_e (ρ 3) z_l (ρ 5))) =
          ((∃ er ∈ genericSet P_ln G_ln, ZFSet.pair p₀ er ∈ emb0 0) ∧
            (hasD = ∅ ∨ ∃ z_l ∈ W_ln, IsSliceRel z_l (val G_ln (iterZName S (l + 0)))
              (shiftIdxMap 0 l) ∧
              ∃ C_e ∈ W_ln, C_e ⊆ codeBase (zfNat l) ∧
                (∀ w ∈ codeBase (zfNat l), w ∈ C_e ↔
                  ∃ q ∈ R₀.P, (∃ er ∈ genericSet P_ln G_ln, ZFSet.pair q er ∈ emb0 0) ∧
                    ∃ cw, ZFSet.pair w cw ∈ chkN 0 ∧ ZFSet.pair cw q ∈ σC) ∧
                IsPointwiseEvalRel W_ln C_e (zfNat l) z_l (zfNat 1))) := by
        intro ρ e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11
        rw [e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11]
      dsimp only
      rw [hce_rw _ (hck _) (hck _) (hck _) (hck _) rfl (hck _) hgdot (hck _) (hck _) (hck _)
        (hck _) (hck _)]
      refine and_congr ?_ ?_
      · by_cases hp0 : p₀ ∈ R₀.P
        · exact (hG0_emb p₀ hp0).symm
        · exact ⟨fun ⟨er, _, hp⟩ ↦ (hp0 (ZFSet.pair_mem_prod.mp ((hemb0_f 0).1 hp)).1).elim,
            fun h ↦ (hp0 (hG₀.subset h)).elim⟩
      · have hCe_uniq_0 : val (G0Of 0 G_ln) σC ∈ (M.extend R₀ hG₀).carrier := by
          have hσn0 : IsName R₀.P σC := isName_iff.mpr fun z hz ↦ by
            obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hσ_sub hz)
            obtain ⟨_, hx⟩ := mem_dom.mp hc'
            obtain ⟨y, _, he⟩ := mem_check.mp hx
            exact ⟨_, _, rfl, hr, (ZFSet.pair_inj.mp he).1 ▸ isName_check R₀.one_mem_P y⟩
          exact (Name.mk hσM hσn0).value hG₀
        have hCe_uniq : val (G0Of 0 G_ln) σC ∈ W_ln := hW₀_ln hCe_uniq_0
        have hCe_sub : val (G0Of 0 G_ln) σC ⊆ codeBase (zfNat l) := fun w hw ↦ by
          obtain ⟨c', r, hcr, _, rfl⟩ := Forcing.mem_val.mp hw
          obtain ⟨c0, hc0, _, _, he⟩ := ZFSet.mem_prod.mp (hσ_sub hcr)
          obtain ⟨_, hx⟩ := mem_dom.mp ((ZFSet.pair_inj.mp he).1 ▸ hc0)
          obtain ⟨y, hy, he2⟩ := mem_check.mp hx
          rwa [(ZFSet.pair_inj.mp he2).1, val_check hG₀.one_mem]
        have hCe_iff : ∀ w ∈ codeBase (zfNat l), w ∈ val (G0Of 0 G_ln) σC ↔
            ∃ q ∈ R₀.P, (∃ er ∈ genericSet P_ln G_ln, ZFSet.pair q er ∈ emb0 0) ∧
              ∃ cw, ZFSet.pair w cw ∈ chkN 0 ∧ ZFSet.pair cw q ∈ σC := fun w hw ↦ by
          rw [← hval_Ce hG₀ w hw]
          exact exists_congr fun q ↦ ⟨fun ⟨hq, hc⟩ ↦
            ⟨(mem_genericSet hG₀.subset).mp hq |> hG₀.subset,
              (hG0_emb q ((mem_genericSet hG₀.subset).mp hq |> hG₀.subset)).mp
                ((mem_genericSet hG₀.subset).mp hq), hc⟩,
            fun ⟨hq, he, hc⟩ ↦ ⟨(mem_genericSet hG₀.subset).mpr ((hG0_emb q hq).mpr he), hc⟩⟩
        by_cases hhd : hasD = ∅
        · exact ⟨fun _ ↦ .inl hhd, fun _ ↦ .inl hhd⟩
        · obtain ⟨A_e, -, hAe_0⟩ := hσ_ev hhd (G0Of 0 G_ln) hG₀
          obtain ⟨_, -, hAe_ln⟩ := hasEval_cantor_lift hW₀_ln hCe_uniq_0 hAe_0
          constructor
          · rintro (he | ⟨z_l, _, hsr, C_e, _, hsub, hiff, hpe_r⟩)
            · exact .inl he
            · have hz_eq := (isSliceRel_iff (by omega) hz_ln).mp hsr
              have hCe_eq : C_e = val (G0Of 0 G_ln) σC := ZFSet.ext fun w ↦
                ⟨fun hw ↦ (hCe_iff w (hsub hw)).mpr ((hiff w (hsub hw)).mp hw),
                 fun hw ↦ (hiff w (hCe_sub hw)).mpr ((hCe_iff w (hCe_sub hw)).mp hw)⟩
              rw [hCe_eq, hz_eq, ← htf_eq_seq] at hpe_r
              exact .inr ((evalCodeOn_iff_pointwiseEvalRk hAe_ln htf_mem).mpr
                ((isPointwiseEvalRel_iff htf_mem).mp hpe_r))
          · intro hd
            refine .inr ⟨takeFirst l 0 (val G_ln (iterZName S (l + 0))),
              TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _ (hMW_ln hlm)) htf_mem,
              (isSliceRel_iff (by omega) hz_ln).mpr htf_eq_seq,
              val (G0Of 0 G_ln) σC, hCe_uniq, hCe_sub, hCe_iff,
              (isPointwiseEvalRel_iff htf_mem).mpr
                ((evalCodeOn_iff_pointwiseEvalRk hAe_ln htf_mem).mp (hd.resolve_left hhd))⟩
    | succ k =>
      let m := k + 1
      have hm_pos : 0 < m := Nat.succ_pos k
      change Realize W_ln φp (val G_ln ∘ envOfList (mkList m σC p₀ hasD)) ↔
        MapProp m G_ln hG_ln p₀ σC hasD
      obtain ⟨hGn, hpr_n, hz_n_eq, hGn_iff, hg_m, hWₙ_ln⟩ := hGn_spec m hG_ln
      have hsp := hφp W_ln
        (val G_ln ∘ envOfList (mkList m σC p₀ hasD) ∘ (· + 2))
        (fun i ↦ by
          match i with
          | 0 => change val G_ln (check P_ln.one σC) ∈ W_ln; rw [hck]; exact hMW_ln hσM
          | 1 => change val G_ln (check P_ln.one (niceReadName R₀ Rₙ.P (σ_read m) m)) ∈ W_ln
                 rw [hck]; exact hMW_ln (niceReadName_mem R₀ (hR_m m) (hσr_m m) m)
          | 2 => change val G_ln (check P_ln.one Rₙ.P) ∈ W_ln; rw [hck]; exact hMW_ln (hR_m m)
          | 3 => change val G_ln (check P_ln.one R₀.P) ∈ W_ln; rw [hck]; exact hMW_ln (hR_m 0)
          | 4 => change val G_ln (check P_ln.one (codeBase (zfNat l))) ∈ W_ln
                 rw [hck]; exact hMW_ln hCBl_m
          | 5 => change val G_ln (check P_ln.one (codeBase (zfNat m))) ∈ W_ln
                 rw [hck]; exact hMW_ln (hCBn_m m)
          | 6 => change val G_ln (check P_ln.one (zfNat m)) ∈ W_ln
                 rw [hck]; exact hMW_ln (TransitiveModel.trans hωm (zfNat_mem_omega m))
          | 7 => change val G_ln (check P_ln.one (zfNat l)) ∈ W_ln; rw [hck]; exact hMW_ln hlm
          | 8 => change val G_ln (iterZName S (l + m)) ∈ W_ln
                 exact TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
                   (hMW_ln (TransitiveModel.trans hωm (zfNat_mem_omega (l + m))))) hz_ln
          | 9 => change val G_ln (check P_ln.one (zfNat 1)) ∈ W_ln; rw [hck]; exact hMW_ln h1m
          | 10 => change val G_ln (Forcing.gDot P_ln.P P_ln.one) ∈ W_ln
                  exact (Name.mk (gDot_mem P_ln) (isName_gDot P_ln.one_mem_P)).value hG_ln
          | 11 => change val G_ln (check P_ln.one p₀) ∈ W_ln; rw [hck]; exact hMW_ln hpM
          | 12 => change val G_ln (check P_ln.one (chk0 m)) ∈ W_ln
                  rw [hck]; exact hMW_ln (hchk0_m m)
          | 13 => change val G_ln (check P_ln.one (chkN m)) ∈ W_ln
                  rw [hck]; exact hMW_ln (hchkN_m m)
          | 14 => change val G_ln (check P_ln.one (emb0 m)) ∈ W_ln
                  rw [hck]; exact hMW_ln (hemb0_m m)
          | 15 => change val G_ln (check P_ln.one hasD) ∈ W_ln; rw [hck]; exact hMW_ln hhM
          | 16 => change val G_ln (check P_ln.one (shiftIdxMap l m)) ∈ W_ln
                  rw [hck]; exact hMW_ln (hm_df_m m)
          | 17 => change val G_ln (check P_ln.one (shiftIdxMap 0 l)) ∈ W_ln
                  rw [hck]; exact hMW_ln hm_tf_m
          | k + 18 => change val G_ln ∅ ∈ W_ln; rw [val_empty]; exact empty_mem W_ln)
      have hconsp : val G_ln ∘ envOfList (mkList m σC p₀ hasD) =
          envCons (RT.embed l m q₀) (envCons (genericSet P_ln G_ln)
            (val G_ln ∘ envOfList (mkList m σC p₀ hasD) ∘ (· + 2))) := by
        funext i; cases i with
        | zero => change val G_ln (check P_ln.one (RT.embed l m q₀)) = _; exact hck _
        | succ j => cases j with
          | zero => change val G_ln (Forcing.gDot P_ln.P P_ln.one) = _; exact hgdot
          | succ k => rfl
      rw [hconsp, realize_andQbMem, hsp, mem_genericSet hG_ln.subset, and_comm]
      refine and_congr_right fun _ ↦ ?_
      have hcep_rw : ∀ (ρ : ℕ → ZFSet.{u}),
          ρ 0 = σC → ρ 1 = niceReadName R₀ Rₙ.P (σ_read m) m → ρ 2 = Rₙ.P → ρ 3 = R₀.P →
          ρ 4 = codeBase (zfNat l) → ρ 5 = codeBase (zfNat m) → ρ 6 = zfNat m → ρ 7 = zfNat l →
          ρ 8 = val G_ln (iterZName S (l + m)) → ρ 9 = zfNat 1 →
          ρ 10 = genericSet P_ln G_ln → ρ 11 = p₀ → ρ 12 = chk0 m → ρ 13 = chkN m →
          ρ 14 = emb0 m → ρ 15 = hasD → ρ 16 = shiftIdxMap l m → ρ 17 = shiftIdxMap 0 l →
          (∃ z_n ∈ W_ln, IsSliceRel z_n (ρ 8) (ρ 16) ∧
            ∃ z_l ∈ W_ln, IsSliceRel z_l (ρ 8) (ρ 17) ∧
            ∃ g ∈ W_ln,
              (∀ q ∈ ρ 2, q ∈ g ↔
                ∃ C ∈ W_ln, C ⊆ ρ 5 ∧
                  (∀ w ∈ ρ 5, w ∈ C ↔
                    ∃ r ∈ ρ 3, (∃ er ∈ ρ 10, ZFSet.pair r er ∈ ρ 14) ∧
                      ∃ cw, ZFSet.pair (ZFSet.pair q w) cw ∈ ρ 12 ∧ ZFSet.pair cw r ∈ ρ 1) ∧
                  IsPointwiseEvalRel W_ln C (ρ 6) z_n (ρ 9)) ∧
              ρ 11 ∈ g ∧
              (ρ 15 = ∅ ∨
                ∃ C_e ∈ W_ln, C_e ⊆ ρ 4 ∧
                  (∀ w ∈ ρ 4, w ∈ C_e ↔
                    ∃ q ∈ g, ∃ cw, ZFSet.pair w cw ∈ ρ 13 ∧ ZFSet.pair cw q ∈ ρ 0) ∧
                  IsPointwiseEvalRel W_ln C_e (ρ 7) z_l (ρ 9))) =
          (∃ z_n ∈ W_ln, IsSliceRel z_n (val G_ln (iterZName S (l + m))) (shiftIdxMap l m) ∧
            ∃ z_l ∈ W_ln, IsSliceRel z_l (val G_ln (iterZName S (l + m))) (shiftIdxMap 0 l) ∧
            ∃ g ∈ W_ln,
              (∀ q ∈ Rₙ.P, q ∈ g ↔
                ∃ C ∈ W_ln, C ⊆ codeBase (zfNat m) ∧
                  (∀ w ∈ codeBase (zfNat m), w ∈ C ↔
                    ∃ r ∈ R₀.P, (∃ er ∈ genericSet P_ln G_ln, ZFSet.pair r er ∈ emb0 m) ∧
                      ∃ cw, ZFSet.pair (ZFSet.pair q w) cw ∈ chk0 m ∧
                        ZFSet.pair cw r ∈ niceReadName R₀ Rₙ.P (σ_read m) m) ∧
                  IsPointwiseEvalRel W_ln C (zfNat m) z_n (zfNat 1)) ∧
              p₀ ∈ g ∧
              (hasD = ∅ ∨
                ∃ C_e ∈ W_ln, C_e ⊆ codeBase (zfNat l) ∧
                  (∀ w ∈ codeBase (zfNat l), w ∈ C_e ↔
                    ∃ q ∈ g, ∃ cw, ZFSet.pair w cw ∈ chkN m ∧ ZFSet.pair cw q ∈ σC) ∧
                  IsPointwiseEvalRel W_ln C_e (zfNat l) z_l (zfNat 1))) := by
        intro ρ e0 e1 e2 e3 e4 e5 e6 e7 e8 e9 e10 e11 e12 e13 e14 e15 e16 e17
        rw [e0, e1, e2, e3, e4, e5, e6, e7, e8, e9, e10, e11, e12, e13, e14, e15, e16, e17]
      dsimp only
      rw [hcep_rw _ (hck _) (hck _) (hck _) (hck _) (hck _) (hck _) (hck _) (hck _) rfl
        (hck _) hgdot (hck _) (hck _) (hck _) (hck _) (hck _) (hck _) (hck _)]
      have hz_n_mem : dropFirst l m (val G_ln (iterZName S (l + m))) ∈
          tuples W_ln (cantorRealsIn W_ln) (zfNat m) :=
        dropFirst_mem_tuples cantorRealsIn_mem hz_ln
      have hz_n_seq : dropFirst l m (val G_ln (iterZName S (l + m))) =
          zfFinSeq m (fun i : Fin m ↦ apply (val G_ln (iterZName S (l + m))) (zfNat (l + i.val))) :=
        func_ext ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega m)).mp hz_n_mem)
          (tuple_func fun i ↦ apply_mem_codomain
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp hz_ln)
            (index_mem ⟨l + i.val, by omega⟩))
          fun idx hi ↦ by
            obtain ⟨j, rfl⟩ := index_cases hi
            rw [apply_dropFirst (i := j), tuple_apply _ j]
      have hCe_uniq_n : val (GnOf m G_ln) σC ∈ (M.extend Rₙ hGn).carrier := by
        have hσn : IsName Rₙ.P σC := isName_iff.mpr fun z hz ↦ by
          obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hσ_sub hz)
          obtain ⟨_, hx⟩ := mem_dom.mp hc'
          obtain ⟨y, _, he⟩ := mem_check.mp hx
          exact ⟨_, _, rfl, hr, (ZFSet.pair_inj.mp he).1 ▸ isName_check Rₙ.one_mem_P y⟩
        exact (Name.mk hσM hσn).value hGn
      have hCe_uniq : val (GnOf m G_ln) σC ∈ W_ln := hWₙ_ln hCe_uniq_n
      have hCe_sub : val (GnOf m G_ln) σC ⊆ codeBase (zfNat l) := fun w hw ↦ by
        obtain ⟨c', r, hcr, _, rfl⟩ := Forcing.mem_val.mp hw
        obtain ⟨c0, hc0, _, _, he⟩ := ZFSet.mem_prod.mp (hσ_sub hcr)
        obtain ⟨_, hx⟩ := mem_dom.mp ((ZFSet.pair_inj.mp he).1 ▸ hc0)
        obtain ⟨y, hy, he2⟩ := mem_check.mp hx
        rwa [(ZFSet.pair_inj.mp he2).1, val_check hGn.one_mem]
      have hg_eq : ∀ {g : ZFSet.{u}},
          (∀ q ∈ Rₙ.P, q ∈ g ↔
            ∃ C ∈ W_ln, C ⊆ codeBase (zfNat m) ∧
              (∀ w ∈ codeBase (zfNat m), w ∈ C ↔
                ∃ r ∈ R₀.P, (∃ er ∈ genericSet P_ln G_ln, ZFSet.pair r er ∈ emb0 m) ∧
                  ∃ cw, ZFSet.pair (ZFSet.pair q w) cw ∈ chk0 m ∧
                    ZFSet.pair cw r ∈ niceReadName R₀ Rₙ.P (σ_read m) m) ∧
              IsPointwiseEvalRel W_ln C (zfNat m)
                (dropFirst l m (val G_ln (iterZName S (l + m)))) (zfNat 1)) →
          ∀ q ∈ Rₙ.P, q ∈ g ↔ q ∈ genericSet Rₙ (GnOf m G_ln) := fun {g} hg q hq ↦ by
        rw [hg q hq, mem_genericSet hGn.subset, hGn_iff hm_pos q hq]
        have hC_m : readSlice (val (G0Of m G_ln) (σ_read m)) q m ∈ W_ln :=
          let W₀ := (M.extend R₀ hG₀).carrier
          have hval_r : val (G0Of m G_ln) (σ_read m) ∈ W₀ :=
            (Name.mk (hσr_m m) (hσr_n m)).value hG₀
          have hq_m : q ∈ W₀ := subset_genericExtension _ hG₀.one_mem
            (TransitiveModel.trans Rₙ.P_mem hq)
          hW₀_ln (sep_mem_of_definable (by zfdef : Definable1 W₀ fun w ↦
            ZFSet.pair q w ∈ val (G0Of m G_ln) (σ_read m))
            (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))))
        have hAq_ln : ∃ Aq, HasEval W_ln (cantorRealsIn W_ln) (zfNat m)
            (readSlice (val (G0Of m G_ln) (σ_read m)) q m) Aq := by
          obtain ⟨Aq, -, hAq⟩ := (hσr_spec m hm_pos _ hG₀).1 q hq
          have hA_m : readSlice (val (G0Of m G_ln) (σ_read m)) q m ∈ (M.extend R₀ hG₀).carrier := by
            have hval_r : val (G0Of m G_ln) (σ_read m) ∈ (M.extend R₀ hG₀).carrier :=
              (Name.mk (hσr_m m) (hσr_n m)).value hG₀
            have hq_m : q ∈ (M.extend R₀ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
              (TransitiveModel.trans Rₙ.P_mem hq)
            exact sep_mem_of_definable (by zfdef : Definable1 (M.extend R₀ hG₀).carrier fun w ↦
              ZFSet.pair q w ∈ val (G0Of m G_ln) (σ_read m))
              (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m)))
          obtain ⟨Aq', -, hAq'⟩ := hasEval_cantor_lift hW₀_ln hA_m hAq
          exact ⟨Aq', hAq'⟩
        obtain ⟨Aq, hAq⟩ := hAq_ln
        constructor
        · rintro ⟨C, _, hCs, hCi, hpe_r⟩
          have hCeq : C = readSlice (val (G0Of m G_ln) (σ_read m)) q m := ZFSet.ext fun w ↦
            ⟨fun hw ↦ (hval_slice hq w (hCs hw)).mp ((hCi w (hCs hw)).mp hw),
             fun hw ↦ (hCi w (mem_readSlice.mp hw).1).mpr ((hval_slice hq w
               (mem_readSlice.mp hw).1).mpr hw)⟩
          rw [hCeq] at hpe_r
          exact (evalCodeOn_iff_pointwiseEvalRk hAq hz_n_mem).mpr
            ((isPointwiseEvalRel_iff hz_n_mem).mp hpe_r)
        · intro hev
          exact ⟨readSlice (val (G0Of m G_ln) (σ_read m)) q m, hC_m, ZFSet.sep_subset,
            fun w hw ↦ (hval_slice hq w hw).symm,
            (isPointwiseEvalRel_iff hz_n_mem).mpr
              ((evalCodeOn_iff_pointwiseEvalRk hAq hz_n_mem).mp hev)⟩
      constructor
      · rintro ⟨z_n, _, hsr_n, z_l, _, hsr_l, g, _, hgi, hp0g, hdisj⟩
        have hzn_e := (isSliceRel_iff (by omega) hz_ln).mp hsr_n
        have hzl_e := (isSliceRel_iff (by omega) hz_ln).mp hsr_l
        rw [hzn_e, ← hz_n_seq] at hgi
        have hge := hg_eq hgi
        refine ⟨(mem_genericSet hGn.subset).mp ((hge p₀ hp0_mem).mp hp0g), ?_⟩
        by_cases hhd : hasD = ∅
        · exact .inl hhd
        · obtain ⟨A_e, -, hAe_n⟩ := hσ_ev hhd (GnOf m G_ln) hGn
          obtain ⟨_, -, hAe_ln⟩ := hasEval_cantor_lift hWₙ_ln hCe_uniq_n hAe_n
          refine hdisj.imp id fun ⟨C_e, _, hsub, hiff, hpe_r⟩ ↦ ?_
          have hCe_eq : C_e = val (GnOf m G_ln) σC := ZFSet.ext fun w ↦
            ⟨fun hw ↦ (hval_Ce hGn w (hsub hw)).mp (by
              obtain ⟨q, hqg, cw, hcw1, hcw2⟩ := (hiff w (hsub hw)).mp hw
              have hqP : q ∈ Rₙ.P := (ZFSet.pair_mem_prod.mp (hσ_sub hcw2)).2
              exact ⟨q, (hge q hqP).mp hqg, cw, hcw1, hcw2⟩),
             fun hw ↦ (hiff w (hCe_sub hw)).mpr (by
              obtain ⟨q, hqg, hcw⟩ := (hval_Ce hGn w (hCe_sub hw)).mpr hw
              exact ⟨q, (hge q ((mem_genericSet hGn.subset).mp hqg |> hGn.subset)).mpr hqg, hcw⟩)⟩
          rw [hCe_eq, hzl_e, ← htf_eq_seq] at hpe_r
          exact (evalCodeOn_iff_pointwiseEvalRk hAe_ln htf_mem).mpr
            ((isPointwiseEvalRel_iff htf_mem).mp hpe_r)
      · rintro ⟨hp0G, hdisj⟩
        refine ⟨dropFirst l m (val G_ln (iterZName S (l + m))),
          TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
            (hMW_ln (TransitiveModel.trans hωm (zfNat_mem_omega m)))) hz_n_mem,
          (isSliceRel_iff (by omega) hz_ln).mpr hz_n_seq,
          takeFirst l m (val G_ln (iterZName S (l + m))),
          TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _ (hMW_ln hlm)) htf_mem,
          (isSliceRel_iff (by omega) hz_ln).mpr htf_eq_seq,
          genericSet Rₙ (GnOf m G_ln), hg_m, fun q hq ↦ ?_,
          (mem_genericSet hGn.subset).mpr hp0G, ?_⟩
        · rw [mem_genericSet hGn.subset, hGn_iff hm_pos q hq]
          have hC_m : readSlice (val (G0Of m G_ln) (σ_read m)) q m ∈ W_ln :=
            let W₀ := (M.extend R₀ hG₀).carrier
            have hval_r : val (G0Of m G_ln) (σ_read m) ∈ W₀ :=
              (Name.mk (hσr_m m) (hσr_n m)).value hG₀
            have hq_m : q ∈ W₀ := subset_genericExtension _ hG₀.one_mem
              (TransitiveModel.trans Rₙ.P_mem hq)
            hW₀_ln (sep_mem_of_definable (by zfdef : Definable1 W₀ fun w ↦
              ZFSet.pair q w ∈ val (G0Of m G_ln) (σ_read m))
              (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m))))
          obtain ⟨Aq, -, hAq0⟩ := (hσr_spec m hm_pos _ hG₀).1 q hq
          have hA_m : readSlice (val (G0Of m G_ln) (σ_read m)) q m ∈ (M.extend R₀ hG₀).carrier := by
            have hval_r : val (G0Of m G_ln) (σ_read m) ∈ (M.extend R₀ hG₀).carrier :=
              (Name.mk (hσr_m m) (hσr_n m)).value hG₀
            have hq_m : q ∈ (M.extend R₀ hG₀).carrier := subset_genericExtension _ hG₀.one_mem
              (TransitiveModel.trans Rₙ.P_mem hq)
            exact sep_mem_of_definable (by zfdef : Definable1 (M.extend R₀ hG₀).carrier fun w ↦
              ZFSet.pair q w ∈ val (G0Of m G_ln) (σ_read m))
              (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega m)))
          obtain ⟨Aq', -, hAq⟩ := hasEval_cantor_lift hW₀_ln hA_m hAq0
          constructor
          · intro hev
            exact ⟨readSlice (val (G0Of m G_ln) (σ_read m)) q m, hC_m, ZFSet.sep_subset,
              fun w hw ↦ (hval_slice hq w hw).symm,
              (isPointwiseEvalRel_iff hz_n_mem).mpr
                ((evalCodeOn_iff_pointwiseEvalRk hAq hz_n_mem).mp hev)⟩
          · rintro ⟨C, _, hCs, hCi, hpe_r⟩
            have hCeq : C = readSlice (val (G0Of m G_ln) (σ_read m)) q m := ZFSet.ext fun w ↦
              ⟨fun hw ↦ (hval_slice hq w (hCs hw)).mp ((hCi w (hCs hw)).mp hw),
               fun hw ↦ (hCi w (mem_readSlice.mp hw).1).mpr ((hval_slice hq w
                 (mem_readSlice.mp hw).1).mpr hw)⟩
            rw [hCeq] at hpe_r
            exact (evalCodeOn_iff_pointwiseEvalRk hAq hz_n_mem).mpr
              ((isPointwiseEvalRel_iff hz_n_mem).mp hpe_r)
        · by_cases hhd : hasD = ∅
          · exact .inl hhd
          · obtain ⟨A_e, -, hAe_n⟩ := hσ_ev hhd (GnOf m G_ln) hGn
            obtain ⟨_, -, hAe_ln⟩ := hasEval_cantor_lift hWₙ_ln hCe_uniq_n hAe_n
            exact .inr ⟨val (GnOf m G_ln) σC, hCe_uniq, hCe_sub,
              fun w hw ↦ (hval_Ce hGn w hw).symm,
              (isPointwiseEvalRel_iff htf_mem).mpr
                ((evalCodeOn_iff_pointwiseEvalRk hAe_ln htf_mem).mp (hdisj.resolve_left hhd))⟩
  -- Convenience lemmas for `mkList` membership/names, `mkCond` membership in `Ts.order n`,
  -- and `roForceSet` compatibility/monotonicity.
  have hmkL_prop : ∀ n {σC p₀ hasD : ZFSet.{u}},
      σC ∈ M.carrier → p₀ ∈ M.carrier → hasD ∈ M.carrier →
      (∀ i, envOfList (mkList n σC p₀ hasD) i ∈ M.carrier) ∧
      (∀ i, IsName (roPoset (S.iters (l + n)).poset).P (envOfList (mkList n σC p₀ hasD) i)) := by
    intro n σC p₀ hasD hσM hpM hhM
    let P_ln := roPoset (S.iters (l + n)).poset
    have hck_m : ∀ {x}, x ∈ M.carrier → check P_ln.one x ∈ M.carrier :=
      fun hx ↦ check_mem P_ln.one_mem hx
    have hck_n : ∀ x, IsName P_ln.P (check P_ln.one x) := fun x ↦ isName_check P_ln.one_mem_P x
    have hgm : Forcing.gDot P_ln.P P_ln.one ∈ M.carrier := gDot_mem P_ln
    have hgn : IsName P_ln.P (Forcing.gDot P_ln.P P_ln.one) := isName_gDot P_ln.one_mem_P
    have hzm : iterZName S (l + n) ∈ M.carrier := (iterZName_isName S (l + n)).mem
    have hzn : IsName P_ln.P (iterZName S (l + n)) := (iterZName_isName S (l + n)).isName
    have hqbm : RT.embed l n q₀ ∈ M.carrier :=
      TransitiveModel.trans P_ln.P_mem (RT.embed_mem l n q₀ hq₀)
    have hR0m := hR_m 0; have hRnm := hR_m n
    have hCBnm := hCBn_m n
    have hnm : zfNat n ∈ M.carrier := TransitiveModel.trans hωm (zfNat_mem_omega n)
    cases n with
    | zero =>
      refine ⟨fun i ↦ ?_, fun i ↦ ?_⟩
      · simp only [mkList, ite_true, baseList0, List.set, envOfList]
        match i with
        | 0 => exact hck_m hqbm
        | 1 => exact hgm
        | 2 => exact hck_m hσM
        | 3 => exact hck_m hR0m
        | 4 => exact hck_m hCBl_m
        | 5 => exact hck_m hlm
        | 6 => exact hzm
        | 7 => exact hck_m h1m
        | 8 => exact hgm
        | 9 => exact hck_m hpM
        | 10 => exact hck_m (hchkN_m 0)
        | 11 => exact hck_m (hemb0_m 0)
        | 12 => exact hck_m hhM
        | 13 => exact hck_m hm_tf_m
        | _ + 14 => exact empty_mem M.carrier
      · simp only [mkList, ite_true, baseList0, List.set, envOfList]
        match i with
        | 0 | 2 | 3 | 4 | 5 | 7 | 9 | 10 | 11 | 12 | 13 => exact hck_n _
        | 1 | 8 => exact hgn
        | 6 => exact hzn
        | _ + 14 => exact isName_empty _
    | succ k =>
      refine ⟨fun i ↦ ?_, fun i ↦ ?_⟩
      · simp only [mkList, Nat.succ_ne_zero, ite_false, baseListP, List.set, envOfList]
        match i with
        | 0 => exact hck_m hqbm
        | 1 => exact hgm
        | 2 => exact hck_m hσM
        | 3 => exact hck_m (niceReadName_mem (roPoset (S.iters 0).poset) hRnm (hσr_m (k + 1))
          (k + 1))
        | 4 => exact hck_m hRnm
        | 5 => exact hck_m hR0m
        | 6 => exact hck_m hCBl_m
        | 7 => exact hck_m hCBnm
        | 8 => exact hck_m hnm
        | 9 => exact hck_m hlm
        | 10 => exact hzm
        | 11 => exact hck_m h1m
        | 12 => exact hgm
        | 13 => exact hck_m hpM
        | 14 => exact hck_m (hchk0_m (k + 1))
        | 15 => exact hck_m (hchkN_m (k + 1))
        | 16 => exact hck_m (hemb0_m (k + 1))
        | 17 => exact hck_m hhM
        | 18 => exact hck_m (hm_df_m (k + 1))
        | 19 => exact hck_m hm_tf_m
        | _ + 20 => exact empty_mem M.carrier
      · simp only [mkList, Nat.succ_ne_zero, ite_false, baseListP, List.set, envOfList]
        match i with
        | 0 | 2 | 3 | 4 | 5 | 6 | 7 | 8 | 9 | 11 | 13 | 14 | 15 | 16 | 17 | 18 | 19 =>
          exact hck_n _
        | 1 | 12 => exact hgn
        | 10 => exact hzn
        | _ + 20 => exact isName_empty _
  have hmkL_list : ∀ n {σC p₀ hasD : ZFSet.{u}},
      σC ∈ M.carrier → p₀ ∈ M.carrier → hasD ∈ M.carrier →
      ∀ x ∈ mkList n σC p₀ hasD, x ∈ M.carrier := fun n {σC p₀ hasD} hσM hpM hhM x hx ↦ by
    have h := (hmkL_prop n hσM hpM hhM).1
    have hidx : ∃ i, envOfList (mkList n σC p₀ hasD) i = x := by
      obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hx
      refine ⟨i, ?_⟩
      change (mkList n σC p₀ hasD).getD i ∅ = _
      simp [List.getD, hi]
    obtain ⟨i, rfl⟩ := hidx; exact h i
  have hσ_ev_of : ∀ n {v}, v ∈ s.base.pool (insert δ δ) →
      (if δ ∈ dom v then zfNat 1 else ∅) ≠ ∅ →
      ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
        ∃ A ∈ (M.extend (roPoset (S.iters n).poset) hG).carrier,
          HasEval (M.extend (roPoset (S.iters n).poset) hG).carrier
            (cantorRealsIn (M.extend (roPoset (S.iters n).poset) hG).carrier)
            (zfNat l) (val G (if δ ∈ dom v then apply (C_map n) (apply v δ) else ∅)) A := by
    intro n v hv hne G hG
    have hδv : δ ∈ dom v := by by_contra hn; exact hne (by simp [hn])
    simp only [hδv, ite_true]
    obtain ⟨_, A, hAm, hAe, _⟩ := hC_spec n (apply v δ) (valid_entry_mem hv hδv) G hG
    exact ⟨A, hAm, hAe⟩
  have hcond_mem_iff : ∀ n {σC p₀ hasD : ZFSet.{u}},
      σC ∈ M.carrier → p₀ ∈ (roPoset (S.iters n).poset).P → hasD ∈ M.carrier →
      σC ⊆ ZFSet.prod (dom (check (roPoset (S.iters n).poset).one (codeBase (zfNat l))))
        (roPoset (S.iters n).poset).P →
      (hasD ≠ ∅ → ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
        ∃ A ∈ (M.extend (roPoset (S.iters n).poset) hG).carrier,
          HasEval (M.extend (roPoset (S.iters n).poset) hG).carrier
            (cantorRealsIn (M.extend (roPoset (S.iters n).poset) hG).carrier)
            (zfNat l) (val G σC) A) →
      ∀ {G_ln : Set ZFSet.{u}} (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln),
        mkCond n σC p₀ hasD ∈ roFilter (roPoset (S.iters (l + n)).poset) G_ln ↔
          MapProp n G_ln hG_ln p₀ σC hasD := by
    intro n σC p₀ hasD hσM hp0 hhM hσs hσ_ev G_ln hG_ln
    have hpM := TransitiveModel.trans (roPoset (S.iters n).poset).P_mem hp0
    have ⟨hm, hn⟩ := hmkL_prop n hσM hpM hhM
    have hrm := roForceSet_mem (roPoset (S.iters (l + n)).poset) (if n = 0 then φ0 else φp)
      (mkList n σC p₀ hasD) (hmkL_list n hσM hpM hhM)
    exact (roForceSet_mem_roFilter_iff hrm hm hn hG_ln).trans
      (hreal_iff n hG_ln hσM hp0 hhM hσs hσ_ev)
  have hcond_ro_mem : ∀ n {σC p₀ hasD : ZFSet.{u}},
      σC ∈ M.carrier → p₀ ∈ (roPoset (S.iters n).poset).P → hasD ∈ M.carrier →
      σC ⊆ ZFSet.prod (dom (check (roPoset (S.iters n).poset).one (codeBase (zfNat l))))
        (roPoset (S.iters n).poset).P →
      (hasD ≠ ∅ → ∀ G, ∀ hG : IsGeneric (roPoset (S.iters n).poset) G,
        ∃ A ∈ (M.extend (roPoset (S.iters n).poset) hG).carrier,
          HasEval (M.extend (roPoset (S.iters n).poset) hG).carrier
            (cantorRealsIn (M.extend (roPoset (S.iters n).poset) hG).carrier)
            (zfNat l) (val G σC) A) →
      (∃ G_ln, ∃ hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln,
        MapProp n G_ln hG_ln p₀ σC hasD) →
      mkCond n σC p₀ hasD ∈ (roPoset (Ts.order n)).P := by
    intro n σC p₀ hasD hσM hp0 hhM hσs hσ_ev ⟨G_ln, hG_ln, hmp⟩
    have hpM := TransitiveModel.trans (roPoset (S.iters n).poset).P_mem hp0
    have ⟨hm, hn⟩ := hmkL_prop n hσM hpM hhM
    have hrm : mkCond n σC p₀ hasD ∈ M.carrier :=
      roForceSet_mem (roPoset (S.iters (l + n)).poset) (if n = 0 then φ0 else φp)
        (mkList n σC p₀ hasD) (hmkL_list n hσM hpM hhM)
    have hreal0 := (hreal_iff n hG_ln hσM hp0 hhM hσs hσ_ev).mpr hmp
    have hmem_pln : mkCond n σC p₀ hasD ∈ (roPoset (roPoset (S.iters (l + n)).poset)).P :=
      roForceSet_mem_ro hrm hm hn ⟨G_ln, hG_ln, hreal0⟩
    have hqb := RT.embed_mem l n q₀ hq₀
    have hle_qb : ∀ r ∈ mkCond n σC p₀ hasD, (roPoset (S.iters (l + n)).poset).Le r
      (RT.embed l n q₀) :=
      roForceSet_le_qb hqb hm hn fun G hG hreal ↦
        ((hreal_iff n hG hσM hp0 hhM hσs hσ_ev).mp hreal).1
    exact mem_ro_below_ro hqb hmem_pln hle_qb
  -- Helper: given `p = (a, u) ∈ (S'.iters n).poset.P`, produce a witnessing `G_ln` for `MapProp`.
  have hwitness : ∀ n {a u : ZFSet.{u}},
      ZFSet.pair a u ∈ (S'.iters n).poset.P →
      a ∈ (extraZeroLift s c n).P ∧ u ∈ s.base.pool (insert δ δ) ∧
      ZFSet.pair a (restrict u δ) ∈ (S.iters n).poset.P := by
    intro n a u hp
    obtain ⟨ha, hu⟩ := ZFSet.pair_mem_prod.mp hp
    exact ⟨ha, hu, ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut
      (S.iters n).mem)⟩⟩
  have htake_mem : ∀ {W : Set ZFSet.{u}} [TransitiveModel W] {a b : ℕ} {z : ZFSet.{u}},
      z ∈ tuples W (cantorRealsIn W) (zfNat (a + b)) →
      takeFirst a b z ∈ tuples W (cantorRealsIn W) (zfNat a) := fun {_} _ {a b z} hz ↦
    (mem_tuples cantorRealsIn_mem (zfNat_mem_omega a)).mpr
      (tuple_func fun i ↦ apply_mem_codomain
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (a + b))).mp hz)
        (index_mem ⟨i.val, by omega⟩))
  have hpre_projImage : ∀ m k {G : Set ZFSet.{u}}
      (hG : IsGeneric (roPoset (S.iters (m + k)).poset) G),
      (S.emb m k).preimage (roPreFilter (S.iters (m + k)).poset G) =
        roPreFilter (S.iters m).poset (projImage (roPoset (S.iters m).poset)
          (roProjGraph (S.emb m k)) G) := fun m k {G} hG ↦ by
    have h := roProjImage_eq_roFilter_preimage (S.emb m k) hG
    have h1 := congrArg (roPreFilter (S.iters m).poset) h
    rw [roPreFilter_roFilter_eq ((S.emb m k).preimage_isGeneric (roPreFilter_generic hG).1)] at h1
    exact h1.symm
  have hproj_roEmbed : ∀ m k {G : Set ZFSet.{u}}
      (hG : IsGeneric (roPoset (S.iters (m + k)).poset) G),
      projImage (roPoset (S.iters m).poset) (roProjGraph (S.emb m k)) G =
        (roCompleteEmbed (S.emb m k)).preimage G := fun m k {G} hG ↦ by
    let emb := S.emb m k
    have hcomp_iff : ∀ A ∈ (roPoset (S.iters m).poset).P,
        ∀ B ∈ (roPoset (S.iters (m + k)).poset).P,
        (roPoset (S.iters m).poset).Le (apply (roProjGraph emb) B) A ↔
          (roPoset (S.iters (m + k)).poset).Le B (apply (roCompleteEmbed emb).fn A) :=
      fun A hA B hB ↦ by
        rw [show apply (roProjGraph emb) B = roProjFn emb B from
              apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj emb).func)
                (Filling.pair_mem_pairSep.mpr ⟨hB, roProjFn_mem_ro emb hB, rfl⟩),
            apply_roCompleteEmbed_bc emb hA]
        refine ⟨fun hle ↦ roPoset_le.mpr ⟨hB, roEmbedRaw_mem_ro emb hA, fun p hp ↦
            (mem_roEmbedRaw_of_ro emb hA).mpr ⟨(mem_roCarrier.mp hB).2.1 hp, fun p' hp' hp'p ↦ ?_⟩⟩,
          fun hle ↦ roPoset_le.mpr ⟨roProjFn_mem_ro emb hB, hA, fun q hq ↦ ?_⟩⟩
        · obtain ⟨q, hq, hred⟩ := emb.reduction p' hp'
          have hq_pr : q ∈ roProjFn emb B := (mem_roProjFn emb).mpr ⟨hq, fun q' hq' hq'q ↦ by
            obtain ⟨r, hr, hrq', hrp'⟩ := hred q' hq' hq'q
            exact ⟨p, hp, r, hr, hrq', hrp'.trans hp'p⟩⟩
          have hqA : q ∈ A := (roPoset_le.mp hle).2.2 hq_pr
          obtain ⟨r, hr, hrq, hrp'⟩ := hred q hq ((S.iters m).poset.le_refl q hq)
          exact ⟨q, hqA, r, hr, hrp', hrq⟩
        · refine (mem_roCarrier.mp hA).2.2.2 q
            ((mem_roCarrier.mp (roProjFn_mem_ro emb hB)).2.1 hq) fun q' hq' hq'q ↦ ?_
          obtain ⟨p', hp', r', hr', hr'q', hr'p'⟩ := ((mem_roProjFn emb).mp hq).2 q' hq' hq'q
          have hp'_raw := (mem_roEmbedRaw_of_ro emb hA).mp ((roPoset_le.mp hle).2.2 hp')
          obtain ⟨u, huA, t, ht, htr', htu⟩ := hp'_raw.2 r' hr' hr'p'
          have hcu : (S.iters m).poset.Compat q' u := by
            by_contra hnc
            exact emb.incompat q' hq' u ((mem_roCarrier.mp hA).2.1 huA) hnc
              ⟨t, ht, htr'.trans hr'q', htu⟩
          obtain ⟨v, hv, hvq', hvu⟩ := hcu
          exact ⟨u, huA, v, hv, hvq', hvu⟩
    ext A; constructor
    · rintro ⟨hA, B, hBG, hle⟩
      exact ⟨hA, hG.upward hBG ((roCompleteEmbed emb).apply_mem_P hA)
        ((hcomp_iff A hA B (hG.subset hBG)).mp hle)⟩
    · rintro ⟨hA, hAG⟩
      exact ⟨hA, apply (roCompleteEmbed emb).fn A, hAG,
        (hcomp_iff A hA _ ((roCompleteEmbed emb).apply_mem_P hA)).mpr
          ((roPoset (S.iters (m + k)).poset).le_refl _ ((roCompleteEmbed emb).apply_mem_P hA))⟩
  have hroEmbed_q0 : ∀ k, apply (roCompleteEmbed (S.emb l k)).fn q₀ = RT.embed l k q₀ := fun k ↦ by
    rw [apply_roCompleteEmbed_bc (S.emb l k) hq₀]
    ext q
    rw [mem_roEmbedRaw_of_ro (S.emb l k) hq₀]
    change _ ↔ q ∈ roClose (S.iters (l + k)).poset _
    rw [mem_roClose]
    refine and_congr_right fun _ ↦ forall₂_congr fun r _ ↦ imp_congr_right fun _ ↦ ?_
    constructor
    · rintro ⟨p, hp, hc⟩
      have hpP := (mem_roCarrier.mp hq₀).2.1 hp
      exact ⟨apply (S.emb l k).fn p, ZFSet.mem_sep.mpr
        ⟨(S.emb l k).apply_mem_P hpP, p, hp,
         pair_apply_mem (isFunction_of_isFunc (S.emb l k).isFunc)
           ((dom_eq_of_isFunc (S.emb l k).isFunc).symm ▸ hpP)⟩, hc⟩
    · rintro ⟨y, hy, hc⟩
      obtain ⟨_, p, hp, hpe⟩ := ZFSet.mem_sep.mp hy
      exact ⟨p, hp, (apply_eq_of_mem (isFunction_of_isFunc (S.emb l k).isFunc) hpe) ▸ hc⟩
  have hmap_ex : ∀ n {p a u : ZFSet.{u}},
      p ∈ (S'.iters n).poset.P → p = ZFSet.pair a u →
      ∃ G_ln, ∃ hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln,
        MapProp n G_ln hG_ln (roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)))
          (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅)
          (if δ ∈ dom u then zfNat 1 else ∅) := by
    intro n p a u hp hpeq; subst hpeq
    obtain ⟨ha, hu, hp₀P⟩ := hwitness n hp
    let p₀ := roElem (S.iters n).poset (ZFSet.pair a (restrict u δ))
    have hp₀_ro : p₀ ∈ (roPoset (S.iters n).poset).P := roElem_mem_ro _ hp₀P
    obtain ⟨Gₙ, hGₙ, hp₀Gₙ⟩ := exists_generic M (roPoset (S.iters n).poset) hp₀_ro
    have hGₙ_c : IsGeneric (RT.order (0 + n)) Gₙ := by
      have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) Gₙ →
          IsGeneric (roPoset (S.iters b).poset) Gₙ := by rintro _ _ rfl; exact id
      exact aux (Nat.zero_add n).symm hGₙ
    have hG₀ : IsGeneric (roPoset (S.iters 0).poset)
        (projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ) :=
      projImage_generic (RT.proj 0 n) hGₙ_c
    set G₀ := projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) Gₙ
    obtain ⟨hGₙp, hWₙp⟩ := roPreFilter_generic hGₙ
    let W₀ := (M.extend (roPoset (S.iters 0).poset) hG₀).carrier
    let Wₙ := (M.extend (roPoset (S.iters n).poset) hGₙ).carrier
    have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
    have hW₀_n : W₀ ⊆ Wₙ := ext_sub_of_proj0 R hG₀ hGₙ rfl
    have hCB_m_eval : ∃ A_B ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat l)
          (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B) A_B ∧
        A_B ∩ tuples W₀ c.X (zfNat l) =
          val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) (B 0) ∧
        Positive W₀ c.X (zfNat l) (A_B ∩ tuples W₀ c.X (zfNat l)) := by
      obtain ⟨hG0p, hW0p⟩ := roPreFilter_generic hG₀
      have hEq0 : (s.middle.extend (normPoset (S.iters 0).poset)
        (normFilter_generic hG0p)).carrier =
          W₀ := (genericExtension_normFilter_eq hG0p).trans hW0p.2
      obtain ⟨_, _, A_B, hAm, hEv, _⟩ := hCB.2 (roPreFilter (S.iters 0).poset G₀) hG0p
      have hAm' : A_B ∈ W₀ := hEq0 ▸ hAm
      have hEv' : HasEval W₀ (cantorRealsIn W₀) (zfNat l)
          (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B) A_B := by
        have hc : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
            (_ : W₁ = W₂) {C A}, HasEval W₁ (cantorRealsIn W₁) (zfNat l) C A →
            HasEval W₂ (cantorRealsIn W₂) (zfNat l) C A := by
          intro W₁ W₂ _ _ h; subst h; exact id
        exact hc hEq0 hEv
      have hpos0 : Positive W₀ c.X (zfNat l)
          (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) (B 0)) := by
        have hp := (mem_positives.mp ((tbl 0).cone.pos _ (normFilter_generic hG0p))).2
        have hp_c : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
            (_ : W₁ = W₂) {A}, Positive W₁ c.X (zfNat l) A → Positive W₂ c.X (zfNat l) A := by
          intro W₁ W₂ _ _ h; subst h; exact id
        exact hp_c hEq0 hp
      have hG0pre : (S.emb 0 0).preimage (roPreFilter (S.iters 0).poset G₀) =
          roPreFilter (S.iters 0).poset G₀ := by
        ext p; constructor
        · rintro ⟨hp, hpG⟩; rw [S.apply_emb_zero 0 hp] at hpG; exact hpG
        · intro hpG
          exact ⟨hG0p.subset hpG, by rw [S.apply_emb_zero 0 (hG0p.subset hpG)]; exact hpG⟩
      have hEqB : A_B ∩ tuples W₀ c.X (zfNat l) =
          val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) (B 0) := by
        let W_p0 := (s.middle.extend (S.iters 0).poset hG0p).carrier
        let W_n0 := (s.middle.extend (normPoset (S.iters 0).poset)
          (normFilter_generic hG0p)).carrier
        have hc_ev : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
            (_ : W₁ = W₂) {C t}, evalCodeOn W₁ l C t ↔ evalCodeOn W₂ l C t := by
          intro W₁ W₂ _ _ h; subst h; exact Iff.rfl
        have hc_tu : ∀ {W₁ W₂ : Set ZFSet.{u}} [TransitiveModel W₁] [TransitiveModel W₂]
            (_ : W₁ = W₂) {t},
            t ∈ tuples W₁ c.X (zfNat l) → t ∈ tuples W₂ c.X (zfNat l) := by
          intro W₁ W₂ _ _ h; subst h; exact id
        ext t; rw [ZFSet.mem_inter]; constructor
        · rintro ⟨htA, htt⟩
          have hEq' := hB_eval 0 (roPreFilter (S.iters 0).poset G₀) hG0p t (hc_tu hW0p.2.symm htt)
          rw [hG0pre] at hEq'
          exact hEq'.mpr ((hc_ev hW0p.2).mpr ((evalCodeOn_iff_of_hasEval hEv').mpr htA))
        · intro htB
          have htt : t ∈ tuples W₀ c.X (zfNat l) := by
            have h1 := borel_sub (V := W_n0)
              (subset_genericExtension _ (normFilter_generic hG0p).one_mem hXm)
              (subset_genericExtension _ (normFilter_generic hG0p).one_mem hlm)
              (mem_positives.mp ((tbl 0).cone.pos _ (normFilter_generic hG0p))).1 htB
            exact hc_tu hEq0 h1
          have hEq' := hB_eval 0 (roPreFilter (S.iters 0).poset G₀) hG0p t (hc_tu hW0p.2.symm htt)
          rw [hG0pre] at hEq'
          exact ⟨(evalCodeOn_iff_of_hasEval hEv').mp ((hc_ev hW0p.2).mp (hEq'.mp htB)), htt⟩
      exact ⟨A_B, hAm', hEv', hEqB, hEqB.symm ▸ hpos0⟩
    have hx₀ : c.X ∈ W₀ := hMW₀ hXm
    have hXsub₀ : c.X ⊆ cantorRealsIn W₀ := hXsub.trans (cantorRealsIn_sub_of_subset hMW₀)
    have hpe₀ := hpe (roPreFilter (S.iters 0).poset G₀) (roPreFilter_generic hG₀).1
    obtain ⟨A_B, hAB_m, hAB_ev, hAB_eqB, hAB_pos⟩ := hCB_m_eval
    have hCB_m : val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B ∈ W₀ :=
      by
      have hG0p := roPreFilter_generic hG₀
      have hEq0 : (M.extend (normPoset (S.iters 0).poset) (normFilter_generic hG0p.1)).carrier =
          W₀ := (genericExtension_normFilter_eq hG0p.1).trans hG0p.2.2
      exact hEq0 ▸ (hCB.2 _ hG0p.1).1
    have hqb_iff : ∀ k {G_lk : Set ZFSet.{u}}
        (hG_lk : IsGeneric (roPoset (S.iters (l + k)).poset) G_lk),
        projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + k))) G_lk = G₀ →
        (RT.embed l k q₀ ∈ G_lk ↔
          evalCodeOn (M.extend (roPoset (S.iters (l + k)).poset) hG_lk).carrier l
            (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B)
            (takeFirst l k (val G_lk (iterZName S (l + k))))) := fun k {G_lk} hG_lk hpr ↦ by
      obtain ⟨hGp, hWp⟩ := roPreFilter_generic hG_lk
      have hcc := coneCond_embed_mem_roFilter_iff S hCB hq₀ (n := k) hGp
      have hpre0 : (S.emb 0 (l + k)).preimage (roPreFilter (S.iters (0 + (l + k))).poset G_lk) =
          roPreFilter (S.iters 0).poset G₀ := by
        rw [hpre_projImage 0 (l + k) (by simpa [Nat.zero_add] using hG_lk)]
        exact congrArg (roPreFilter (S.iters 0).poset) hpr
      have hcast : ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂)
          (h1 : IsGeneric (roPoset (S.iters (l + k)).poset) F₁)
          (h2 : IsGeneric (roPoset (S.iters (l + k)).poset) F₂) {C t},
          evalCodeOn (M.extend _ h1).carrier l C t ↔ evalCodeOn (M.extend _ h2).carrier l C t := by
        rintro _ _ rfl _ _ _ _; exact Iff.rfl
      have hcc' := hcc.trans (hcast hWp.1 _ hG_lk)
      rw [hWp.1, hroEmbed_q0 k] at hcc'
      have hpre0' : (S.emb 0 (l + k)).preimage (roPreFilter (S.iters (l + k)).poset G_lk) =
          roPreFilter (S.iters 0).poset G₀ := by
        simpa [Nat.zero_add] using hpre0
      rwa [show (S.emb 0 (l + k)).preimage (roPreFilter (S.iters (l + k)).poset G_lk) =
          roPreFilter (S.iters 0).poset G₀ from hpre0'] at hcc'
    cases n with
    | zero =>
      have hGₙ0 : Gₙ = G₀ := by
        ext q; constructor
        · intro hq; exact ⟨hGₙ.subset hq, q, hq, by
            rw [S.apply_roProj_zero 0 (hGₙ.subset hq)]
            exact (roPoset (S.iters 0).poset).le_refl q (hGₙ.subset hq)⟩
        · rintro ⟨hq, r, hr, hle⟩
          rw [S.apply_roProj_zero 0 (hGₙ.subset hr)] at hle; exact hGₙ.upward hr hq hle
      have hWₙ0 : Wₙ = W₀ := by
        have aux : ∀ {F₁ F₂ : Set ZFSet.{u}} (_ : F₁ = F₂)
            (h1 : IsGeneric (roPoset (S.iters 0).poset) F₁)
            (h2 : IsGeneric (roPoset (S.iters 0).poset) F₂),
            (M.extend (roPoset (S.iters 0).poset) h1).carrier =
            (M.extend (roPoset (S.iters 0).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
        exact aux hGₙ0 hGₙ hG₀
      by_cases hδu : δ ∈ dom u
      · have he_m := valid_entry_mem hu hδu
        have ⟨hCs, A_e, hAe_m, hAe_ev, hAe_eq⟩ := hC_spec 0 (apply u δ) he_m Gₙ hGₙ
        have hAe_pos : Positive W₀ c.X (zfNat l) (A_e ∩ tuples W₀ c.X (zfNat l)) := by
          have hcond := (tbl 0).cond _ (normFilter_generic hGₙp) he_m
          have hEqW : (M.extend (normPoset (S.iters 0).poset) (normFilter_generic hGₙp)).carrier =
              Wₙ := (genericExtension_normFilter_eq hGₙp).trans hWₙp.2
          have hp1 := (mem_positives.mp (mem_restrictBelow.mp hcond).1).2
          have hp2 : Positive Wₙ c.X (zfNat l)
              (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset Gₙ))
                (apply (T 0) (apply u δ))) :=
            (by intro V₁ V₂ _ _ h; subst h; exact id :
              ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {A},
                Positive V₁ c.X (zfNat l) A → Positive V₂ c.X (zfNat l) A) hEqW hp1
          rw [← hAe_eq] at hp2
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
              Positive V₁ c.X (zfNat l) (A_e ∩ tuples V₁ c.X (zfNat l)) →
              Positive V₂ c.X (zfNat l) (A_e ∩ tuples V₂ c.X (zfNat l))) hWₙ0 hp2
        have hCe_m : val G₀ (apply (C_map 0) (apply u δ)) ∈ W₀ := by
          rw [show val G₀ (apply (C_map 0) (apply u δ)) = val Gₙ (apply (C_map 0) (apply u δ))
            from congrArg (fun F ↦ val F (apply (C_map 0) (apply u δ))) hGₙ0.symm, ← hWₙ0]
          have hsub_s := ((mem_powersetIn (prod_mem (dom_mem (check_mem
            (roPoset (S.iters 0).poset).one_mem hCBl_m)) (hR_m 0))).mp
            (apply_mem_codomain (hC_f 0) he_m)).2
          have hσn : IsName (roPoset (S.iters 0).poset).P (apply (C_map 0) (apply u δ)) :=
            isName_iff.mpr fun z hz ↦ by
              obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hsub_s hz)
              obtain ⟨_, hx⟩ := mem_dom.mp hc'
              obtain ⟨y, _, he⟩ := mem_check.mp hx
              exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp he).1 ▸
                isName_check (roPoset (S.iters 0).poset).one_mem_P y⟩
          exact (Name.mk (apply_mem (hC_m 0) (TransitiveModel.trans hEm he_m)) hσn).value hGₙ
        have hAe_ev0 : HasEval W₀ (cantorRealsIn W₀) (zfNat l)
            (val G₀ (apply (C_map 0) (apply u δ))) A_e := by
          have hv := congrArg (fun F ↦ val F (apply (C_map 0) (apply u δ))) hGₙ0
          have hc : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              (_ : V₁ = V₂) {C}, HasEval V₁ (cantorRealsIn V₁) (zfNat l) C A_e →
              HasEval V₂ (cantorRealsIn V₂) (zfNat l) C A_e := by intro _ _ _ _ h; subst h; exact id
          exact hv ▸ hc hWₙ0 hAe_ev
        obtain ⟨r_e, hr_e, hr_hit⟩ := R.code_pos_mem_quotient 0 l G₀ hG₀
          (val G₀ (apply (C_map 0) (apply u δ))) (A_e ∩ tuples W₀ c.X (zfNat l))
          hCe_m (hasEval_trace hx₀ hXsub₀ hAe_ev0) hAe_pos
        obtain ⟨G_l, hG_l, hr_eG, hpr_l⟩ := exists_generic_of_mem_quotient (RT.proj 0 l) hG₀ hr_e
        have hz_l := hr_hit G_l hG_l hr_eG hpr_l
        have hGc : IsGeneric (roPoset (S.iters (l + 0)).poset) G_l := by
          have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_l →
              IsGeneric (roPoset (S.iters b).poset) G_l := by rintro _ _ rfl; exact id
          exact aux (by omega) hG_l
        have hpr_l0 : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + 0))) G_l =
            G₀ := by
          have aux : ∀ {a b : ℕ} (_ : a = b),
              projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 a)) G_l =
              projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 b)) G_l := by
            rintro _ _ rfl; rfl
          exact (aux (by omega)).trans hpr_l
        have htf_eq := takeFirst_zero_eq_dropFirst_zero S hGc hG_l
        have hev_e : evalCodeOn (M.extend (roPoset (S.iters (l + 0)).poset) hGc).carrier l
            (val G₀ (apply (C_map 0) (apply u δ)))
            (takeFirst l 0 (val G_l (iterZName S (l + 0)))) := by
          rw [htf_eq]
          have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_l)
              (h2 : IsGeneric (roPoset (S.iters b).poset) G_l) (z : ZFSet.{u}),
              evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier l
                (val G₀ (apply (C_map 0) (apply u δ))) z →
              evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier l
                (val G₀ (apply (C_map 0) (apply u δ))) z := by rintro _ _ rfl _ _ _; exact id
          exact hcast (by omega) hG_l hGc _ hz_l
        have hsub_eB : A_e ∩ tuples W₀ c.X (zfNat l) ⊆ A_B ∩ tuples W₀ c.X (zfNat l) := by
          rw [hAB_eqB]
          have hcond := (tbl 0).cond _ (normFilter_generic hGₙp) he_m
          have hpre : roPreFilter (S.iters 0).poset Gₙ = roPreFilter (S.iters 0).poset G₀ :=
            congrArg (roPreFilter (S.iters 0).poset) hGₙ0
          have hAe_eq0 : A_e ∩ tuples W₀ c.X (zfNat l) =
              val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset Gₙ))
                (apply (T 0) (apply u δ)) := by
            have hc : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
                (_ : V₁ = V₂), tuples V₁ c.X (zfNat l) = tuples V₂ c.X (zfNat l) := by
              intro _ _ _ _ h; subst h; rfl
            rw [hc hWₙ0.symm]; exact hAe_eq
          rw [hAe_eq0, ← hpre]; exact (mem_restrictBelow.mp hcond).2
        have hev_B := code_imp_of_sub_zero R hG₀ hGc hpr_l0 hCe_m hCB_m hAe_ev0 hAB_ev
          hsub_eB hev_e
        exact ⟨G_l, hGc, (hqb_iff 0 hGc hpr_l0).mpr hev_B,
          by change p₀ ∈ projImage _ _ G_l; rw [hpr_l0, ← hGₙ0]; exact hp₀Gₙ,
          .inr (by
            simp only [hδu, ite_true]
            have hG0_eq : G0Of 0 G_l = G₀ := hpr_l0
            change evalCodeOn _ l (val (G0Of 0 G_l) (apply (C_map 0) (apply u δ))) _
            rw [hG0_eq]; exact hev_e)⟩
      · obtain ⟨r_B, hr_B, hr_hit⟩ := R.code_pos_mem_quotient 0 l G₀ hG₀
          (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B)
          (A_B ∩ tuples W₀ c.X (zfNat l)) hCB_m (hasEval_trace hx₀ hXsub₀ hAB_ev) hAB_pos
        obtain ⟨G_l, hG_l, hr_BG, hpr_l⟩ := exists_generic_of_mem_quotient (RT.proj 0 l) hG₀ hr_B
        have hz_l := hr_hit G_l hG_l hr_BG hpr_l
        have hGc : IsGeneric (roPoset (S.iters (l + 0)).poset) G_l := by
          have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_l →
              IsGeneric (roPoset (S.iters b).poset) G_l := by rintro _ _ rfl; exact id
          exact aux (by omega) hG_l
        have hpr_l0 : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + 0))) G_l =
            G₀ := by
          have aux : ∀ {a b : ℕ} (_ : a = b),
              projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 a)) G_l =
              projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 b)) G_l := by
            rintro _ _ rfl; rfl
          exact (aux (by omega)).trans hpr_l
        have htf_eq := takeFirst_zero_eq_dropFirst_zero S hGc hG_l
        have hev_B : evalCodeOn (M.extend (roPoset (S.iters (l + 0)).poset) hGc).carrier l
            (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B)
            (takeFirst l 0 (val G_l (iterZName S (l + 0)))) := by
          rw [htf_eq]
          have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_l)
              (h2 : IsGeneric (roPoset (S.iters b).poset) G_l) (z : ZFSet.{u}),
              evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier l
                (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B) z →
              evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier l
                (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B) z := by
            rintro _ _ rfl _ _ _; exact id
          exact hcast (by omega) hG_l hGc _ hz_l
        exact ⟨G_l, hGc, (hqb_iff 0 hGc hpr_l0).mpr hev_B,
          by change p₀ ∈ projImage _ _ G_l; rw [hpr_l0, ← hGₙ0]; exact hp₀Gₙ,
          .inl (by simp [hδu])⟩
    | succ k =>
      let m := k + 1
      have hm_pos : 0 < m := Nat.succ_pos k
      obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn m hm_pos hG₀
      let C_Bval := val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B
      have hCB_pad_m : padLeftCode m l C_Bval ∈ W₀ := padLeftCode_mem hCB_m
      obtain ⟨A_Bp, _, hABp_ev⟩ := hasEval_padLeftCode hCB_m hAB_ev (l := m) (n := l)
      have hfr_p0_m : apply fr p₀ ∈ W₀ :=
        apply_mem hfm (hMW₀ (TransitiveModel.trans (roPoset (S.iters m).poset).P_mem hp₀_ro))
      obtain ⟨A_p0, _, hAp0_ev⟩ := (hσr_spec m hm_pos _ hG₀).1 p₀ hp₀_ro
      rw [← hfe p₀ hp₀_ro] at hAp0_ev
      have hAp0_pad_m : padLeftCode l m (apply fr p₀) ∈ W₀ := padLeftCode_mem hfr_p0_m
      obtain ⟨A_p0p, _, hAp0p_ev⟩ := hasEval_padLeftCode hfr_p0_m hAp0_ev (l := l) (n := m)
      let C_p0_ml := swapBlocksCode l m (padLeftCode l m (apply fr p₀))
      have hCp0_ml_m : C_p0_ml ∈ W₀ := swapBlocksCode_mem hAp0_pad_m
      obtain ⟨A_p0ml, _, hAp0ml_ev⟩ := hasEval_swapBlocksCode hAp0_pad_m hAp0p_ev.1
      have hp0_ev_n : evalCodeOn Wₙ m (apply fr p₀) (val Gₙ (iterZName S m)) := by
        rw [hfe p₀ hp₀_ro]
        exact ((hσr_spec m hm_pos _ hG₀).2 Gₙ hGₙ rfl p₀ hp₀_ro).mp hp₀Gₙ
      have hCp0_y : ∀ y ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat l),
          evalCodeOn Wₙ (m + l) C_p0_ml (concatTuple m l (val Gₙ (iterZName S m)) y) :=
        fun y hy ↦ (evalCodeOn_swapBlocksCode_iff hW₀_n hAp0_pad_m hAp0p_ev.1
            (iterZName_mem_tuples S m hGₙ) hy).mpr
          ((evalCodeOn_padLeftCode hW₀_n hfr_p0_m hAp0_ev hy
            (iterZName_mem_tuples S m hGₙ)).mpr hp0_ev_n)
      let C_Bp0 := pairInterCode W₀ (m + l) (padLeftCode m l C_Bval) C_p0_ml
      have hCBp0_m : C_Bp0 ∈ W₀ := pairInterCode_mem_bcl hCB_pad_m hCp0_ml_m
      have hCBp0_ev := hasEval_pairInterCode cantorRealsIn_mem hCB_pad_m hCp0_ml_m hABp_ev.1
        hAp0ml_ev.1
      have hfinish : ∀ (C_tot A_tot : ZFSet.{u}) (hCt_m : C_tot ∈ W₀)
          (hCt_ev : HasEval W₀ (cantorRealsIn W₀) (zfNat (m + l)) C_tot A_tot)
          (hfib_pos : Positive Wₙ c.X (zfNat l)
            (ZFSet.sep (fun y ↦ evalCodeOn Wₙ (m + l) C_tot
              (concatTuple m l (val Gₙ (iterZName S m)) y)) (tuples Wₙ c.X (zfNat l)))),
          ∃ G_ln, ∃ hG_ln : IsGeneric (roPoset (S.iters (l + m)).poset) G_ln,
            projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + m))) G_ln = G₀ ∧
            evalCodeOn (M.extend (roPoset (S.iters (l + m)).poset) hG_ln).carrier (m + l) C_tot
              (concatTuple m l (dropFirst l m (val G_ln (iterZName S (l + m))))
                (takeFirst l m (val G_ln (iterZName S (l + m))))) := by
        intro C_tot A_tot hCt_m hCt_ev hfib_pos
        have hpos_ml := positive_of_fiber_pos R hm_pos hG₀ hGₙ rfl hCt_m hCt_ev hfib_pos
        have hpe₀' : HasPosExt W₀ c.X := by
          have hc : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
              (_ : V₁ = V₂), HasPosExt V₁ c.X → HasPosExt V₂ c.X := by
            intro _ _ _ _ h; subst h; exact id
          exact hc (roPreFilter_generic hG₀).2.2 hpe₀
        obtain ⟨A_sw, _, hAsw_ev, hAsw_pos⟩ :=
          swap_pos_of_pos hx₀ hXsub₀ hpe₀' hCt_m hCt_ev hpos_ml
        obtain ⟨r_sw, hr_sw, hr_hit⟩ := R.code_pos_mem_quotient 0 (l + m) G₀ hG₀
          (swapBlocksCode m l C_tot) (A_sw ∩ tuples W₀ c.X (zfNat (l + m)))
          (swapBlocksCode_mem hCt_m) (hasEval_trace hx₀ hXsub₀ hAsw_ev) hAsw_pos
        obtain ⟨G_ln, hG_ln, hr_swG, hpr_ln⟩ :=
          exists_generic_of_mem_quotient (RT.proj 0 (l + m)) hG₀ hr_sw
        have hz_ln := hr_hit G_ln hG_ln hr_swG hpr_ln
        have hG_lnc : IsGeneric (roPoset (S.iters (l + m)).poset) G_ln := by
          have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G_ln →
              IsGeneric (roPoset (S.iters b).poset) G_ln := by rintro _ _ rfl; exact id
          exact aux (Nat.zero_add (l + m)) hG_ln
        have hpr_lnc : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + m))) G_ln =
            G₀ :=
          (show projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + m))) G_ln =
              projImage (RT.order 0) (RT.forget 0 (l + m)) G_ln from rfl).trans hpr_ln
        have hW₀_ln := ext_sub_of_proj0 R hG₀ hG_lnc hpr_lnc
        have hzc := iterZName_mem_tuples S (l + m) hG_lnc
        have htf_cr := htake_mem hzc
        have hdf_cr := dropFirst_mem_tuples cantorRealsIn_mem hzc
        have hcc_eq : concatTuple l m (takeFirst l m (val G_ln (iterZName S (l + m))))
            (dropFirst l m (val G_ln (iterZName S (l + m)))) = val G_ln (iterZName S (l + m)) :=
          func_ext
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp
              (concatTuple_mem_tuples cantorRealsIn_mem htf_cr hdf_cr))
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + m))).mp hzc)
            fun idx hi ↦ by
              obtain ⟨j, rfl⟩ := index_cases hi
              by_cases hj : j.val < l
              · rw [apply_concatTuple_lt' hj]
                change apply (zfFinSeq l fun i ↦
                  apply (val G_ln (iterZName S (l + m))) (zfNat i.val)) (zfNat j.val) = _
                exact tuple_apply _ ⟨j.val, hj⟩
              · have h' := apply_concatTuple_add' (l := l) (n := m)
                  (z_l := takeFirst l m (val G_ln (iterZName S (l + m))))
                  (v := dropFirst l m (val G_ln (iterZName S (l + m)))) (i := j.val - l) (by omega)
                rw [show l + (j.val - l) = j.val by omega] at h'
                rw [h', apply_dropFirst (i := ⟨j.val - l, by omega⟩)]
                exact congrArg (apply (val G_ln (iterZName S (l + m))))
                  (congrArg zfNat (Nat.add_sub_of_le (Nat.le_of_not_lt hj)))
        have hev_sw : evalCodeOn (M.extend (roPoset (S.iters (l + m)).poset) hG_lnc).carrier
            (l + m) (swapBlocksCode m l C_tot) (val G_ln (iterZName S (l + m))) := by
          have hd : dropFirst 0 (l + m) (val G_ln (iterZName S (l + m))) =
              val G_ln (iterZName S (l + m)) :=
            dropFirst_zero_eq_fls cantorRealsIn_mem hzc
          rw [← hd]
          have hcast : ∀ {a b : ℕ} (_ : a = b) (h1 : IsGeneric (roPoset (S.iters a).poset) G_ln)
              (h2 : IsGeneric (roPoset (S.iters b).poset) G_ln),
              evalCodeOn (M.extend (roPoset (S.iters a).poset) h1).carrier (l + m)
                (swapBlocksCode m l C_tot) (dropFirst 0 (l + m) (val G_ln (iterZName S a))) →
              evalCodeOn (M.extend (roPoset (S.iters b).poset) h2).carrier (l + m)
                (swapBlocksCode m l C_tot) (dropFirst 0 (l + m) (val G_ln (iterZName S b))) := by
            rintro _ _ rfl _ _; exact id
          exact hcast (Nat.zero_add (l + m)) hG_ln hG_lnc hz_ln
        rw [← hcc_eq] at hev_sw
        exact ⟨G_ln, hG_lnc, hpr_lnc,
          (evalCodeOn_swapBlocksCode_iff hW₀_ln hCt_m hCt_ev htf_cr hdf_cr).mp hev_sw⟩
      have hB_pos_n : ∀ {e₀}, e₀ ∈ entries M.carrier true →
          ∃ A_e ∈ Wₙ, HasEval Wₙ (cantorRealsIn Wₙ) (zfNat l) (val Gₙ (apply (C_map m) e₀)) A_e ∧
            A_e ∩ tuples Wₙ c.X (zfNat l) =
              val (normFilter (S.iters m).poset (roPreFilter (S.iters m).poset Gₙ))
                (apply (T m) e₀) ∧
            Positive Wₙ c.X (zfNat l) (A_e ∩ tuples Wₙ c.X (zfNat l)) ∧
            (A_e ∩ tuples Wₙ c.X (zfNat l) ⊆
              val (normFilter (S.iters m).poset (roPreFilter (S.iters m).poset Gₙ)) (B m)) :=
        fun {e₀} he₀ ↦ by
        obtain ⟨_, A_e, hAe_m, hAe_ev, hAe_eq⟩ := hC_spec m e₀ he₀ Gₙ hGₙ
        have hcond := (tbl m).cond _ (normFilter_generic hGₙp) he₀
        have hEqW : (M.extend (normPoset (S.iters m).poset) (normFilter_generic hGₙp)).carrier =
            Wₙ := (genericExtension_normFilter_eq hGₙp).trans hWₙp.2
        have hpos_W : Positive Wₙ c.X (zfNat l)
            (val (normFilter (S.iters m).poset (roPreFilter (S.iters m).poset Gₙ))
              (apply (T m) e₀)) :=
          (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {A},
              Positive V₁ c.X (zfNat l) A → Positive V₂ c.X (zfNat l) A) hEqW
            (mem_positives.mp (mem_restrictBelow.mp hcond).1).2
        exact ⟨A_e, hAe_m, hAe_ev, hAe_eq, hAe_eq.symm ▸ hpos_W,
          hAe_eq.symm ▸ (mem_restrictBelow.mp hcond).2⟩
      by_cases hδu : δ ∈ dom u
      · have he_m := valid_entry_mem hu hδu
        let σC := apply (C_map m) (apply u δ)
        have hσ_m : σC ∈ M.carrier := apply_mem (hC_m m) (TransitiveModel.trans hEm he_m)
        have hσ_sub : σC ⊆ ZFSet.prod (dom (check (roPoset (S.iters m).poset).one
            (codeBase (zfNat l)))) (roPoset (S.iters m).poset).P :=
          ((mem_powersetIn (prod_mem (dom_mem (check_mem (roPoset (S.iters m).poset).one_mem
            hCBl_m)) (hR_m m))).mp (apply_mem_codomain (hC_f m) he_m)).2
        have hσ_n : IsName (roPoset (S.iters m).poset).P σC := isName_iff.mpr fun z hz ↦ by
          obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hσ_sub hz)
          obtain ⟨_, hx⟩ := mem_dom.mp hc'
          obtain ⟨y, _, he⟩ := mem_check.mp hx
          exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp he).1 ▸
            isName_check (roPoset (S.iters m).poset).one_mem_P y⟩
        obtain ⟨C_univ, hCu_m, _, ⟨A_u, _, hAu_ev⟩, hCu_iff⟩ :=
          exists_univ_code_of_name (RT.ccc m) hMW₀ hm_pos hl hfm hff
            (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hm_pos _ hG₀).1 q hq)
            hσ_m hσ_n (fun G hG ↦ by
              obtain ⟨_, A_e, hAe_m, hAe_ev, _⟩ := hC_spec m (apply u δ) he_m G hG
              exact ⟨A_e, hAe_m, hAe_ev⟩)
        let C_tot := pairInterCode W₀ (m + l) C_univ C_Bp0
        have hCt_m : C_tot ∈ W₀ := pairInterCode_mem_bcl hCu_m hCBp0_m
        have hCt_ev := hasEval_pairInterCode cantorRealsIn_mem hCu_m hCBp0_m hAu_ev hCBp0_ev
        obtain ⟨A_e, _, hAe_ev, _, hAe_pos, hAe_sub⟩ := hB_pos_n he_m
        have hfib_pos : Positive Wₙ c.X (zfNat l)
            (ZFSet.sep (fun y ↦ evalCodeOn Wₙ (m + l) C_tot
              (concatTuple m l (val Gₙ (iterZName S m)) y)) (tuples Wₙ c.X (zfNat l))) :=
          positive_mono hAe_pos fun y hy ↦ ZFSet.mem_sep.mpr <| by
            obtain ⟨hyA, hyt⟩ := ZFSet.mem_inter.mp hy
            have hy_cr := tuples_sub_cantor (hW₀_n hx₀) (hXsub.trans (cantorRealsIn_sub_of_subset
              (subset_genericExtension _ hGₙ.one_mem))) _ (zfNat_mem_omega l) hyt
            have hCu_y := (hCu_iff Gₙ hGₙ hW₀_n (iterZName_mem_tuples S m hGₙ)
              (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hm_pos _ hG₀).2 Gₙ hGₙ rfl q hq)
              Wₙ (subset_refl _) y hy_cr).mpr ((evalCodeOn_iff_of_hasEval hAe_ev).mpr hyA)
            have hpre0 : (S.emb 0 m).preimage (roPreFilter (S.iters (0 + m)).poset Gₙ) =
                roPreFilter (S.iters 0).poset G₀ := by
              rw [hpre_projImage 0 m (by simpa [Nat.zero_add] using hGₙ)]
            have hCB_y : evalCodeOn Wₙ l C_Bval y := by
              have h1 := (hB_eval m (roPreFilter (S.iters m).poset Gₙ) hGₙp y
                ((by intro V₁ V₂ _ _ h; subst h; exact id :
                  ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
                    y ∈ tuples V₁ c.X (zfNat l) → y ∈ tuples V₂ c.X (zfNat l)) hWₙp.2.symm hyt)).mp
                (hAe_sub hy)
              have h2 : evalCodeOn Wₙ l
                  (val (normFilter (S.iters 0).poset
                    ((S.emb 0 m).preimage (roPreFilter (S.iters m).poset Gₙ))) C_B) y :=
                (by intro V₁ V₂ _ _ h; subst h; exact id :
                  ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ =
                    V₂) {C},
                    evalCodeOn V₁ l C y → evalCodeOn V₂ l C y) hWₙp.2 h1
              change evalCodeOn Wₙ l
                (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B) y
              have hpre0' : (S.emb 0 m).preimage (roPreFilter (S.iters m).poset Gₙ) =
                  roPreFilter (S.iters 0).poset G₀ := by simpa [Nat.zero_add] using hpre0
              rwa [← hpre0']
            exact ⟨hyt, (evalCodeOn_pairInterCode_sub hW₀_n (m + l) hCu_m hCBp0_m hAu_ev
              hCBp0_ev).mpr ⟨hCu_y, (evalCodeOn_pairInterCode_sub hW₀_n (m + l) hCB_pad_m hCp0_ml_m
                hABp_ev.1 hAp0ml_ev.1).mpr
                ⟨(evalCodeOn_padLeftCode hW₀_n hCB_m hAB_ev
                  (iterZName_mem_tuples S m hGₙ) hy_cr).mpr
                  hCB_y, hCp0_y y hy_cr⟩⟩⟩
        obtain ⟨G_ln, hG_ln, hpr_ln, htot_ev⟩ := hfinish C_tot _ hCt_m hCt_ev hfib_pos
        have hW₀_ln := ext_sub_of_proj0 R hG₀ hG_ln hpr_ln
        have hzc := iterZName_mem_tuples S (l + m) hG_ln
        have htf_cr := htake_mem hzc
        have hdf_cr := dropFirst_mem_tuples cantorRealsIn_mem hzc
        obtain ⟨hCu_ev, hBp0_ev⟩ :=
          (evalCodeOn_pairInterCode_sub hW₀_ln (m + l) hCu_m hCBp0_m hAu_ev hCBp0_ev).mp htot_ev
        obtain ⟨hBp_ev, hp0_ml_ev⟩ :=
          (evalCodeOn_pairInterCode_sub hW₀_ln (m + l) hCB_pad_m hCp0_ml_m hABp_ev.1 hAp0ml_ev.1).mp
            hBp0_ev
        have hev_B := (evalCodeOn_padLeftCode hW₀_ln hCB_m hAB_ev hdf_cr htf_cr).mp hBp_ev
        have hp0_ev := (evalCodeOn_padLeftCode hW₀_ln hfr_p0_m hAp0_ev htf_cr hdf_cr).mp
          ((evalCodeOn_swapBlocksCode_iff hW₀_ln hAp0_pad_m hAp0p_ev.1 hdf_cr htf_cr).mp hp0_ml_ev)
        obtain ⟨hGm, hpr_m, hz_m_eq, hGm_iff, _, hWm_ln⟩ := hGn_spec m hG_ln
        have hp0_mem_Gm : p₀ ∈ GnOf m G_ln := (hGm_iff hm_pos p₀ hp₀_ro).mpr (by
          rw [show val (G0Of m G_ln) (σ_read m) = val G₀ (σ_read m) from by
            change val (projImage _ _ G_ln) _ = _; rw [hpr_ln], ← hfe p₀ hp₀_ro]
          exact hp0_ev)
        have hev_e : evalCodeOn (M.extend (roPoset (S.iters (l + m)).poset) hG_ln).carrier l
            (val (GnOf m G_ln) σC) (takeFirst l m (val G_ln (iterZName S (l + m)))) := by
          rw [← hCu_iff (GnOf m G_ln) hGm (ext_sub_of_proj0 R hG₀ hGm (hpr_m.trans hpr_ln))
            (iterZName_mem_tuples S m hGm)
            (fun q hq ↦ by
              rw [hfe q hq]
              exact (hσr_spec m hm_pos _ hG₀).2 (GnOf m G_ln) hGm (hpr_m.trans hpr_ln) q hq)
            _ hWm_ln _ htf_cr]
          simpa [hz_m_eq hm_pos] using hCu_ev
        exact ⟨G_ln, hG_ln, (hqb_iff m hG_ln hpr_ln).mpr hev_B, hp0_mem_Gm,
          .inr (by simpa [hδu] using hev_e)⟩
      · obtain ⟨e₀, he₀, _⟩ := (tbl m).entry _ (normFilter_generic hGₙp) _
          (mem_restrictBelow.mpr ⟨(tbl m).cone.pos _ (normFilter_generic hGₙp), fun _ h ↦ h⟩)
        obtain ⟨A_e, _, _, _, hAe_pos, hAe_sub⟩ := hB_pos_n he₀
        have hfib_pos : Positive Wₙ c.X (zfNat l)
            (ZFSet.sep (fun y ↦ evalCodeOn Wₙ (m + l) C_Bp0
              (concatTuple m l (val Gₙ (iterZName S m)) y)) (tuples Wₙ c.X (zfNat l))) :=
          positive_mono hAe_pos fun y hy ↦ ZFSet.mem_sep.mpr <| by
            obtain ⟨_, hyt⟩ := ZFSet.mem_inter.mp hy
            have hy_cr := tuples_sub_cantor (hW₀_n hx₀) (hXsub.trans (cantorRealsIn_sub_of_subset
              (subset_genericExtension _ hGₙ.one_mem))) _ (zfNat_mem_omega l) hyt
            have hpre0 : (S.emb 0 m).preimage (roPreFilter (S.iters (0 + m)).poset Gₙ) =
                roPreFilter (S.iters 0).poset G₀ := by
              rw [hpre_projImage 0 m (by simpa [Nat.zero_add] using hGₙ)]
            have hCB_y : evalCodeOn Wₙ l C_Bval y := by
              have h1 := (hB_eval m (roPreFilter (S.iters m).poset Gₙ) hGₙp y
                ((by intro V₁ V₂ _ _ h; subst h; exact id :
                  ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
                    y ∈ tuples V₁ c.X (zfNat l) → y ∈ tuples V₂ c.X (zfNat l)) hWₙp.2.symm hyt)).mp
                (hAe_sub hy)
              have h2 : evalCodeOn Wₙ l
                  (val (normFilter (S.iters 0).poset
                    ((S.emb 0 m).preimage (roPreFilter (S.iters m).poset Gₙ))) C_B) y :=
                (by intro V₁ V₂ _ _ h; subst h; exact id :
                  ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ =
                    V₂) {C},
                    evalCodeOn V₁ l C y → evalCodeOn V₂ l C y) hWₙp.2 h1
              change evalCodeOn Wₙ l
                (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset G₀)) C_B) y
              have hpre0' : (S.emb 0 m).preimage (roPreFilter (S.iters m).poset Gₙ) =
                  roPreFilter (S.iters 0).poset G₀ := by simpa [Nat.zero_add] using hpre0
              rwa [← hpre0']
            exact ⟨hyt, (evalCodeOn_pairInterCode_sub hW₀_n (m + l) hCB_pad_m hCp0_ml_m hABp_ev.1
              hAp0ml_ev.1).mpr
              ⟨(evalCodeOn_padLeftCode hW₀_n hCB_m hAB_ev (iterZName_mem_tuples S m hGₙ) hy_cr).mpr
                hCB_y, hCp0_y y hy_cr⟩⟩
        obtain ⟨G_ln, hG_ln, hpr_ln, hBp0_ev⟩ := hfinish C_Bp0 _ hCBp0_m hCBp0_ev hfib_pos
        have hW₀_ln := ext_sub_of_proj0 R hG₀ hG_ln hpr_ln
        have hzc := iterZName_mem_tuples S (l + m) hG_ln
        have htf_cr := htake_mem hzc
        have hdf_cr := dropFirst_mem_tuples cantorRealsIn_mem hzc
        obtain ⟨hBp_ev, hp0_ml_ev⟩ :=
          (evalCodeOn_pairInterCode_sub hW₀_ln (m + l) hCB_pad_m hCp0_ml_m hABp_ev.1 hAp0ml_ev.1).mp
            hBp0_ev
        have hev_B := (evalCodeOn_padLeftCode hW₀_ln hCB_m hAB_ev hdf_cr htf_cr).mp hBp_ev
        have hp0_ev := (evalCodeOn_padLeftCode hW₀_ln hfr_p0_m hAp0_ev htf_cr hdf_cr).mp
          ((evalCodeOn_swapBlocksCode_iff hW₀_ln hAp0_pad_m hAp0p_ev.1 hdf_cr htf_cr).mp hp0_ml_ev)
        obtain ⟨_, _, _, hGm_iff, _, _⟩ := hGn_spec m hG_ln
        have hp0_mem_Gm : p₀ ∈ GnOf m G_ln := (hGm_iff hm_pos p₀ hp₀_ro).mpr (by
          rw [show val (G0Of m G_ln) (σ_read m) = val G₀ (σ_read m) from by
            change val (projImage _ _ G_ln) _ = _; rw [hpr_ln], ← hfe p₀ hp₀_ro]
          exact hp0_ev)
        exact ⟨G_ln, hG_ln, (hqb_iff m hG_ln hpr_ln).mpr hev_B, hp0_mem_Gm, .inl (by simp [hδu])⟩
  -- Helper `hfn_ex` via `definable_roForceSet_slots` + `pairSep_mem`.
  have hfn_ex : ∀ n, ∃ fn ∈ M.carrier,
      ZFSet.IsFunc (S'.iters n).poset.P (roPoset (Ts.order n)).P fn ∧
      ∀ p ∈ (S'.iters n).poset.P, ∀ a u, p = ZFSet.pair a u →
        let p₀ := roElem (S.iters n).poset (ZFSet.pair a (restrict u δ))
        let σC := if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅
        let hasD := if δ ∈ dom u then zfNat 1 else ∅
        apply fn p = mkCond n σC p₀ hasD := by
    intro n
    let P_ln := roPoset (S.iters (l + n)).poset
    let φ := if n = 0 then φ0 else φp
    let i0 := 2
    let i1 := if n = 0 then 9 else 13
    let i2 := if n = 0 then 12 else 17
    let baseL := if n = 0 then baseList0 else baseListP n
    have hbaseL_m : ∀ x ∈ baseL, x ∈ M.carrier := fun x hx ↦ by
      cases n with
      | zero =>
        simp only [baseL, ite_true, baseList0, List.mem_cons, List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl
        · exact check_mem P_ln.one_mem (TransitiveModel.trans P_ln.P_mem (RT.embed_mem l 0 q₀ hq₀))
        · exact gDot_mem P_ln
        · exact check_mem P_ln.one_mem (empty_mem M.carrier)
        · exact check_mem P_ln.one_mem (hR_m 0)
        · exact check_mem P_ln.one_mem hCBl_m
        · exact check_mem P_ln.one_mem hlm
        · exact (iterZName_isName S (l + 0)).mem
        · exact check_mem P_ln.one_mem h1m
        · exact gDot_mem P_ln
        · exact check_mem P_ln.one_mem (empty_mem M.carrier)
        · exact check_mem P_ln.one_mem (hchkN_m 0)
        · exact check_mem P_ln.one_mem (hemb0_m 0)
        · exact check_mem P_ln.one_mem (empty_mem M.carrier)
        · exact check_mem P_ln.one_mem hm_tf_m
      | succ k =>
        simp only [baseL, Nat.succ_ne_zero, ite_false, baseListP, List.mem_cons,
          List.not_mem_nil, or_false] at hx
        rcases hx with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl |
          rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact check_mem P_ln.one_mem (TransitiveModel.trans P_ln.P_mem
            (RT.embed_mem l (k + 1) q₀ hq₀))
        · exact gDot_mem P_ln
        · exact check_mem P_ln.one_mem (empty_mem M.carrier)
        · exact check_mem P_ln.one_mem (niceReadName_mem (roPoset (S.iters 0).poset)
            (hR_m (k + 1)) (hσr_m (k + 1)) (k + 1))
        · exact check_mem P_ln.one_mem (hR_m (k + 1))
        · exact check_mem P_ln.one_mem (hR_m 0)
        · exact check_mem P_ln.one_mem hCBl_m
        · exact check_mem P_ln.one_mem (hCBn_m (k + 1))
        · exact check_mem P_ln.one_mem (TransitiveModel.trans hωm (zfNat_mem_omega (k + 1)))
        · exact check_mem P_ln.one_mem hlm
        · exact (iterZName_isName S (l + (k + 1))).mem
        · exact check_mem P_ln.one_mem h1m
        · exact gDot_mem P_ln
        · exact check_mem P_ln.one_mem (empty_mem M.carrier)
        · exact check_mem P_ln.one_mem (hchk0_m (k + 1))
        · exact check_mem P_ln.one_mem (hchkN_m (k + 1))
        · exact check_mem P_ln.one_mem (hemb0_m (k + 1))
        · exact check_mem P_ln.one_mem (empty_mem M.carrier)
        · exact check_mem P_ln.one_mem (hm_df_m (k + 1))
        · exact check_mem P_ln.one_mem hm_tf_m
    have h01 : i0 < i1 := by dsimp [i0, i1]; split_ifs <;> omega
    have h12 : i1 < i2 := by dsimp [i1, i2]; split_ifs <;> omega
    have h2l : i2 < baseL.length := by
      cases n <;> simp [i2, baseL, baseList0, baseListP]
    have hro_def : DefinablePred M.carrier fun ρ ↦
        ρ 0 = roForceSet P_ln φ (envOfList (((baseL.set i0 (ρ 3)).set i1 (ρ 2)).set i2 (ρ 1))) :=
      (definable_roForceSet_slots P_ln φ baseL hbaseL_m h01 h12 h2l).reindex
        fun | 0 => 3 | 1 => 2 | 2 => 1 | _ => 0
    have hck_def : Definable2 M.carrier fun x y ↦ y = check P_ln.one x :=
      definable2_check P_ln.one_mem
    have hre_def : Definable2 M.carrier fun q B ↦ B = roElem (S.iters n).poset q := by
      have _ := (S.iters n).poset.P_mem; have _ := (S.iters n).poset.le_mem
      have hle := CapturePatterns.le_def (S.iters n).poset
      have hm : Definable2 M.carrier fun q B ↦
          (∀ r ∈ B, r ∈ (S.iters n).poset.P) ∧
          ∀ r ∈ (S.iters n).poset.P, r ∈ B ↔
            ∀ w ∈ (S.iters n).poset.P, (S.iters n).poset.Le w r →
              (S.iters n).poset.Compat w q := by
        zfdef [hle, compat_def (S.iters n).poset]
      exact hm.of_iff fun ρ _ ↦
        ⟨fun ⟨hs, h⟩ ↦ ZFSet.ext fun r ↦
            ⟨fun hr ↦ mem_roElem.mpr ⟨hs r hr, (h r (hs r hr)).mp hr⟩,
             fun hr ↦ (h r (mem_roElem.mp hr).1).mpr (mem_roElem.mp hr).2⟩,
         fun he ↦ ⟨fun r hr ↦ (mem_roElem.mp (he ▸ hr)).1,
           fun r hr ↦ by rw [he, mem_roElem]; exact ⟨And.right, fun h ↦ ⟨hr, h⟩⟩⟩⟩
    have hdef_gr : Definable2 M.carrier fun p B ↦
        ∃ a ∈ M.carrier, ∃ u ∈ M.carrier, p = ZFSet.pair a u ∧
          ∃ p₀ ∈ M.carrier, p₀ = roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)) ∧
          ∃ σC ∈ M.carrier, ∃ hasD ∈ M.carrier,
            ((δ ∈ dom u ∧ σC = apply (C_map n) (apply u δ) ∧ hasD = zfNat 1) ∨
             (δ ∉ dom u ∧ σC = ∅ ∧ hasD = ∅)) ∧
          ∃ c0 ∈ M.carrier, ∃ c1 ∈ M.carrier, ∃ c2 ∈ M.carrier,
            c0 = check P_ln.one σC ∧ c1 = check P_ln.one p₀ ∧ c2 = check P_ln.one hasD ∧
            ∃ B' ∈ M.carrier, B' = B ∧
              B' = roForceSet P_ln φ (envOfList (((baseL.set i0 c0).set i1 c1).set i2 c2)) := by
      have _ := hC_m n; have _ := hδ; have _ := h1m
      have _ := TransitiveModel.trans s.base.sys.coords hδ
      have _ := empty_mem M.carrier
      zfdef [hro_def, hck_def, hre_def, def_app, app_mem, def_dom, def_restrict]
    let fn := ZFSet.pairSep (fun p B ↦
        ∃ a u, p = ZFSet.pair a u ∧
          B = mkCond n (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅)
            (roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)))
            (if δ ∈ dom u then zfNat 1 else ∅))
      (S'.iters n).poset.P (roPoset (Ts.order n)).P
    have hfn_m : fn ∈ M.carrier := by
      have heq_f : fn = ZFSet.pairSep (fun p B ↦
          ∃ a ∈ M.carrier, ∃ u ∈ M.carrier, p = ZFSet.pair a u ∧
            ∃ p₀ ∈ M.carrier, p₀ = roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)) ∧
            ∃ σC ∈ M.carrier, ∃ hasD ∈ M.carrier,
              ((δ ∈ dom u ∧ σC = apply (C_map n) (apply u δ) ∧ hasD = zfNat 1) ∨
               (δ ∉ dom u ∧ σC = ∅ ∧ hasD = ∅)) ∧
            ∃ c0 ∈ M.carrier, ∃ c1 ∈ M.carrier, ∃ c2 ∈ M.carrier,
              c0 = check P_ln.one σC ∧ c1 = check P_ln.one p₀ ∧ c2 = check P_ln.one hasD ∧
              ∃ B' ∈ M.carrier, B' = B ∧
                B' = roForceSet P_ln φ (envOfList (((baseL.set i0 c0).set i1 c1).set i2 c2)))
          (S'.iters n).poset.P (roPoset (Ts.order n)).P := by
        ext z; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
        refine exists_congr fun p ↦ and_congr_right fun hp ↦
          exists_congr fun B ↦ and_congr_right fun hB ↦ and_congr_right fun _ ↦ ?_
        constructor
        · rintro ⟨a, u, rfl, rfl⟩
          obtain ⟨ha, hu, hp0P⟩ := hwitness n hp
          have haM := TransitiveModel.trans (extraZeroLift s c n).P_mem ha
          have huM := TransitiveModel.trans (s.base.pool_mem (S'.iters n).mem) hu
          have hp0M := TransitiveModel.trans (roPoset (S.iters n).poset).P_mem
            (roElem_mem_ro _ hp0P)
          have hσM : (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅) ∈ M.carrier := by
            split_ifs with h
            · exact apply_mem (hC_m n) (TransitiveModel.trans hEm (valid_entry_mem hu h))
            · exact empty_mem M.carrier
          have hhM : (if δ ∈ dom u then zfNat 1 else ∅) ∈ M.carrier := by
            split_ifs <;> [exact h1m; exact empty_mem M.carrier]
          refine ⟨a, haM, u, huM, rfl, _, hp0M, rfl, _, hσM, _, hhM,
            by by_cases h : δ ∈ dom u <;> simp [h],
            _, check_mem P_ln.one_mem hσM, _, check_mem P_ln.one_mem hp0M,
            _, check_mem P_ln.one_mem hhM, rfl, rfl, rfl,
            _, TransitiveModel.trans (roPoset (Ts.order n)).P_mem hB, rfl, ?_⟩
          cases n <;> simp [mkCond, mkList, φ, baseL, i0, i1, i2, P_ln]
        · rintro ⟨a, _, u, _, rfl, _, _, rfl, _, _, _, _, hd, _, _, _, _, _, _, rfl, rfl, rfl,
            _, _, rfl, rfl⟩
          rcases hd with ⟨h, h1, h2⟩ | ⟨h, h1, h2⟩ <;>
            (subst h1; subst h2; refine ⟨a, u, rfl, ?_⟩;
              cases n <;> simp [mkCond, mkList, φ, baseL, i0, i1, i2, P_ln, h])
      rw [heq_f]
      exact pairSep_mem hdef_gr (S'.iters n).poset.P_mem (roPoset (Ts.order n)).P_mem
    have hval_mem : ∀ p ∈ (S'.iters n).poset.P, ∀ a u, p = ZFSet.pair a u →
        mkCond n (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅)
          (roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)))
          (if δ ∈ dom u then zfNat 1 else ∅) ∈ (roPoset (Ts.order n)).P := by
      intro p hp a u hpe
      obtain ⟨_, hu, hp0P⟩ := hwitness n (hpe ▸ hp)
      have hσM : (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅) ∈ M.carrier := by
        split_ifs with h
        · exact apply_mem (hC_m n) (TransitiveModel.trans hEm (valid_entry_mem hu h))
        · exact empty_mem M.carrier
      have hhM : (if δ ∈ dom u then zfNat 1 else ∅) ∈ M.carrier := by
        split_ifs <;> [exact h1m; exact empty_mem M.carrier]
      have hσs : (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅) ⊆
          ZFSet.prod (dom (check (roPoset (S.iters n).poset).one (codeBase (zfNat l))))
            (roPoset (S.iters n).poset).P := by
        split_ifs with h
        · exact ((mem_powersetIn (prod_mem (dom_mem (check_mem
            (roPoset (S.iters n).poset).one_mem hCBl_m)) (hR_m n))).mp
            (apply_mem_codomain (hC_f n) (valid_entry_mem hu h))).2
        · exact ZFSet.empty_subset _
      exact hcond_ro_mem n hσM (roElem_mem_ro _ hp0P) hhM hσs (hσ_ev_of n hu) (hmap_ex n hp hpe)
    have hfn_f : ZFSet.IsFunc (S'.iters n).poset.P (roPoset (Ts.order n)).P fn :=
      ⟨Filling.pairSep_subset, fun p hp ↦ by
        obtain ⟨a, ha, u, hu, hpe⟩ := ZFSet.mem_prod.mp hp
        refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp, hval_mem p hp a u hpe, a, u, hpe, rfl⟩,
          fun B hB ↦ ?_⟩
        obtain ⟨_, _, a', u', hpe', rfl⟩ := Filling.pair_mem_pairSep.mp hB
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hpe.symm.trans hpe')
        rfl⟩
    refine ⟨fn, hfn_m, hfn_f, fun p hp a u hpe ↦ apply_eq_of_mem (isFunction_of_isFunc hfn_f)
      (Filling.pair_mem_pairSep.mpr ⟨hp, hval_mem p hp a u hpe, a, u, hpe, rfl⟩)⟩
  choose f hf_m hf_f hf_app using hfn_ex
  -- Helper: `mem_belowPoset` (since `CaptureTheta.TowerStep.mem_belowPoset'` is private).
  have hmem_bp : ∀ {P : ForcingPoset M.carrier} {B : ZFSet.{u}} (hB : B ∈ P.P) {x : ZFSet.{u}},
      x ∈ (belowPoset P hB).P ↔ x ∈ P.P ∧ P.Le x B :=
    fun {P B} hB {x} ↦ by
      have : (belowPoset P hB).P = ZFSet.sep (fun p ↦ P.Le p B) P.P := rfl
      rw [this]; exact ZFSet.mem_sep
  -- Helper: any `A ∈ (roPoset (Ts.order n)).P` also lies in `roPoset (roPoset (S.iters
    -- (l+n)).poset)`.
  have hro_below_to_ro : ∀ n {A}, A ∈ (roPoset (Ts.order n)).P →
      A ∈ (roPoset (roPoset (S.iters (l + n)).poset)).P := fun n {A} hA ↦ by
    obtain ⟨hAm, hsub, hne, hreg⟩ := mem_roCarrier.mp hA
    have hqb_m := RT.embed_mem l n q₀ hq₀
    refine mem_roCarrier.mpr ⟨hAm, fun x hx ↦ ((hmem_bp hqb_m).mp (hsub hx)).1, hne,
      fun q hq hden ↦ ?_⟩
    have hqb : (roPoset (S.iters (l + n)).poset).Le q (RT.embed l n q₀) :=
      roPoset_le_of_dense_compat hq hqb_m fun r hr hrq ↦ by
        obtain ⟨a, haA, v, hv, hvr, hva⟩ := hden r hr hrq
        exact ⟨v, hv, hvr, hva.trans ((hmem_bp hqb_m).mp (hsub haA)).2⟩
    refine hreg q ((hmem_bp hqb_m).mpr ⟨hq, hqb⟩) fun r hr hrq ↦ ?_
    obtain ⟨hrP, hrb⟩ := (hmem_bp hqb_m).mp hr
    obtain ⟨a, haA, v, hv, hvr, hva⟩ := hden r hrP ((belowPoset_le (hB := hqb_m)).mp hrq).1
    have hvb : (roPoset (S.iters (l + n)).poset).Le v (RT.embed l n q₀) := hvr.trans hrb
    have hv_bp : v ∈ (Ts.order n).P := (hmem_bp hqb_m).mpr ⟨hv, hvb⟩
    exact ⟨a, haA, v, hv_bp,
      (belowPoset_le (P := RT.order (l + n)) (hB := hqb_m)).mpr ⟨hvr, hvb, hrb⟩,
      (belowPoset_le (P := RT.order (l + n)) (hB := hqb_m)).mpr
        ⟨hva, hvb, ((hmem_bp hqb_m).mp (hsub haA)).2⟩⟩
  -- Helper: `hres_lt`, `hC_sub`, `hσ_mk`, and `hcond_le` for the 5 tower obligations.
  have hres_lt : ∀ n, ∀ r ∈ δ, apply (S'.books n) r = apply (S.books n) r := fun n r hr ↦ by
    have h1 := pair_apply_mem (S.iters n).fn ((S.iters n).domain hr)
    have h2 : ZFSet.pair r (apply (S.books n) r) ∈ restrict (S'.books n) δ := by
      rw [hres n]; exact pair_mem_restrict.mpr ⟨h1, hr⟩
    exact apply_eq_of_mem (S'.iters n).fn (mem_restrict.mp h2).1
  have hC_sub_n : ∀ n {e}, e ∈ entries M.carrier true →
      apply (C_map n) e ⊆ ZFSet.prod (dom (check (roPoset (S.iters n).poset).one
        (codeBase (zfNat l)))) (roPoset (S.iters n).poset).P := fun n {e} he ↦
    ((mem_powersetIn (prod_mem (dom_mem (check_mem
      (roPoset (S.iters n).poset).one_mem hCBl_m)) (hR_m n))).mp
      (apply_mem_codomain (hC_f n) he)).2
  have hG0_of_eq : ∀ n {G_ln : Set ZFSet.{u}}
      (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln),
      projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n))) G_ln = G0Of n G_ln :=
    fun _ _ _ ↦ rfl
  -- Helper: `code_imp` unified across `n = 0` and `n > 0`.
  have hcode_imp : ∀ n {G_ln : Set ZFSet.{u}}
      (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
      {e₁ e₂ : ZFSet.{u}} (he₁ : e₁ ∈ entries M.carrier true) (he₂ : e₂ ∈ entries M.carrier true)
      (hsub : val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))
          (apply (T n) e₁) ⊆
        val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))
          (apply (T n) e₂)),
      evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l
        (val (GnOf n G_ln) (apply (C_map n) e₁)) (takeFirst l n (val G_ln (iterZName S (l + n)))) →
      evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l
        (val (GnOf n G_ln) (apply (C_map n) e₂))
        (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
    intro n G_ln hG_ln e₁ e₂ he₁ he₂ hsub hev₁
    obtain ⟨hGn, hpr_n, hz_n_eq, hGn_iff, _, hWₙ_ln⟩ := hGn_spec n hG_ln
    have hG₀ := hG0_gen n hG_ln
    obtain ⟨_, A₁, _, hA₁e, hA₁eq⟩ := hC_spec n e₁ he₁ (GnOf n G_ln) hGn
    obtain ⟨_, A₂, _, hA₂e, hA₂eq⟩ := hC_spec n e₂ he₂ (GnOf n G_ln) hGn
    have hC_val_m : ∀ {e}, e ∈ entries M.carrier true →
        val (GnOf n G_ln) (apply (C_map n) e) ∈
          (M.extend (roPoset (S.iters n).poset) hGn).carrier := fun {e} he ↦
      (Name.mk (apply_mem (hC_m n) (TransitiveModel.trans hEm he))
        (isName_iff.mpr fun _ hz ↦ by
          obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hC_sub_n n he hz)
          obtain ⟨_, hx⟩ := mem_dom.mp hc'
          obtain ⟨y, _, heq⟩ := mem_check.mp hx
          exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp heq).1 ▸
            isName_check (roPoset (S.iters n).poset).one_mem_P y⟩)).value hGn
    have hpe₀' : HasPosExt (M.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          HasPosExt V₁ c.X → HasPosExt V₂ c.X)
        (roPreFilter_generic hG₀).2.2 (hpe _ (roPreFilter_generic hG₀).1)
    have hsub_tr : A₁ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l) ⊆
        A₂ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l) := by
      rwa [hA₁eq, hA₂eq]
    cases n with
    | zero =>
      exact code_imp_of_sub_zero R hG₀ hG_ln rfl (hC_val_m he₁)
        (hC_val_m he₂) hA₁e hA₂e hsub_tr hev₁
    | succ k =>
      let m := k + 1; have hm_pos : 0 < m := Nat.succ_pos k
      obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn m hm_pos hG₀
      exact code_imp_of_sub_padLeft R hl hG₀ hG_ln rfl hpe₀' hfm hff
        (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hm_pos _ hG₀).1 q hq)
        (fun G₁ hG₁ hpr q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hm_pos _ hG₀).2 G₁ hG₁ hpr q hq)
        hGn hpr_n (hz_n_eq hm_pos)
        (fun q hq ↦ by rw [hfe q hq]; exact hGn_iff hm_pos q hq)
        (hC_val_m he₁) (hC_val_m he₂) hA₁e hA₂e hsub_tr hWₙ_ln hev₁
  -- Helper: `pos_inter` unified across `n = 0` and `n > 0`.
  have hpos_inter : ∀ n {G_ln : Set ZFSet.{u}}
      (hG_ln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln)
      {e₁ e₂ : ZFSet.{u}} (he₁ : e₁ ∈ entries M.carrier true) (he₂ : e₂ ∈ entries M.carrier true),
      evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l
        (val (GnOf n G_ln) (apply (C_map n) e₁)) (takeFirst l n (val G_ln (iterZName S (l + n)))) →
      evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier l
        (val (GnOf n G_ln) (apply (C_map n) e₂)) (takeFirst l n (val G_ln (iterZName S (l + n)))) →
      ∃ e ∈ entries M.carrier true, ∃ r ∈ GnOf n G_ln,
        r ∈ (roPoset (S.iters n).poset).P ∧
        ∀ H, IsGeneric (S.iters n).poset H →
          roPreFilter (S.iters n).poset (roFilter (S.iters n).poset H) = H →
          r ∈ roFilter (S.iters n).poset H →
          val (normFilter (S.iters n).poset H) (apply (T n) e) ⊆
            val (normFilter (S.iters n).poset H) (apply (T n) e₁) ∧
          val (normFilter (S.iters n).poset H) (apply (T n) e) ⊆
            val (normFilter (S.iters n).poset H) (apply (T n) e₂) := by
    intro n G_ln hG_ln e₁ e₂ he₁ he₂ hev₁ hev₂
    obtain ⟨hGn, hpr_n, hz_n_eq, hGn_iff, _, hWₙ_ln⟩ := hGn_spec n hG_ln
    have hG₀ := hG0_gen n hG_ln
    obtain ⟨hGnp, hWnp⟩ := roPreFilter_generic hGn
    obtain ⟨_, A₁, _, hA₁e, hA₁eq⟩ := hC_spec n e₁ he₁ (GnOf n G_ln) hGn
    obtain ⟨_, A₂, _, hA₂e, hA₂eq⟩ := hC_spec n e₂ he₂ (GnOf n G_ln) hGn
    have hC_val_m : ∀ {e}, e ∈ entries M.carrier true →
        val (GnOf n G_ln) (apply (C_map n) e) ∈
          (M.extend (roPoset (S.iters n).poset) hGn).carrier := fun {e} he ↦
      (Name.mk (apply_mem (hC_m n) (TransitiveModel.trans hEm he))
        (isName_iff.mpr fun _ hz ↦ by
          obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hC_sub_n n he hz)
          obtain ⟨_, hx⟩ := mem_dom.mp hc'
          obtain ⟨y, _, heq⟩ := mem_check.mp hx
          exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp heq).1 ▸
            isName_check (roPoset (S.iters n).poset).one_mem_P y⟩)).value hGn
    have hpe₀' : HasPosExt (M.extend (roPoset (S.iters 0).poset) hG₀).carrier c.X :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          HasPosExt V₁ c.X → HasPosExt V₂ c.X)
        (roPreFilter_generic hG₀).2.2 (hpe _ (roPreFilter_generic hG₀).1)
    have hpos : Positive (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l)
        ((A₁ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l)) ∩
         (A₂ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l))) := by
      cases n with
      | zero =>
        exact pos_inter_of_both_eval_zero R hG₀ hG_ln rfl (hC_val_m he₁) (hC_val_m he₂)
          hA₁e hA₂e hev₁ hev₂
      | succ k =>
        let m := k + 1; have hm_pos : 0 < m := Nat.succ_pos k
        obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn m hm_pos hG₀
        exact pos_inter_of_both_eval_padLeft R hl hG₀ hG_ln rfl hpe₀' hfm hff
          (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hm_pos _ hG₀).1 q hq)
          (fun G₁ hG₁ hpr q hq ↦ by rw [hfe q hq]; exact
            (hσr_spec m hm_pos _ hG₀).2 G₁ hG₁ hpr q hq)
          hGn hpr_n (hz_n_eq hm_pos)
          (fun q hq ↦ by rw [hfe q hq]; exact hGn_iff hm_pos q hq)
          (hC_val_m he₁) (hC_val_m he₂) hA₁e hA₂e hWₙ_ln hev₁ hev₂
    have hEqW : (M.extend (normPoset (S.iters n).poset) (normFilter_generic hGnp)).carrier =
        (M.extend (roPoset (S.iters n).poset) hGn).carrier :=
      (genericExtension_normFilter_eq hGnp).trans hWnp.2
    let Aint := val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))
        (apply (T n) e₁) ∩
      val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))
        (apply (T n) e₂)
    have hAint_eq : Aint =
        (A₁ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l)) ∩
        (A₂ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l)) := by
      dsimp only [Aint]; rw [hA₁eq, hA₂eq]
    have hAint_P : Aint ∈ ((tbl n).cone.poset (normFilter_generic hGnp)).P := by
      have h1_b := (mem_positives.mp (mem_restrictBelow.mp
        ((tbl n).cond _ (normFilter_generic hGnp) he₁)).1).1
      have h2_b := (mem_positives.mp (mem_restrictBelow.mp
        ((tbl n).cond _ (normFilter_generic hGnp) he₂)).1).1
      refine mem_restrictBelow.mpr ⟨mem_positives.mpr ⟨?_, ?_⟩, ?_⟩
      · exact CaptureStart.borel_inter
          (subset_genericExtension _ (normFilter_generic hGnp).one_mem hXm)
          (subset_genericExtension _ (normFilter_generic hGnp).one_mem hlm)
          h1_b h2_b
      · rw [hAint_eq]
        exact (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {A},
            Positive V₁ c.X (zfNat l) A → Positive V₂ c.X (zfNat l) A) hEqW.symm hpos
      · exact fun _ hz ↦ (mem_restrictBelow.mp
          ((tbl n).cond _ (normFilter_generic hGnp) he₁)).2 (ZFSet.mem_inter.mp hz).1
    obtain ⟨e, he_m, he_eq⟩ := (tbl n).entry _ (normFilter_generic hGnp) Aint hAint_P
    obtain ⟨r₁, hr₁G, hr₁⟩ := ((tbl n).row_truth (normFilter_generic hGnp) he_m he₁).mp
      (he_eq ▸ fun _ hz ↦ (ZFSet.mem_inter.mp hz).1)
    obtain ⟨r₂, hr₂G, hr₂⟩ := ((tbl n).row_truth (normFilter_generic hGnp) he_m he₂).mp
      (he_eq ▸ fun _ hz ↦ (ZFSet.mem_inter.mp hz).2)
    obtain ⟨r, hrG, hrr₁, hrr₂⟩ := (normFilter_generic hGnp).directed hr₁G hr₂G
    obtain ⟨q, hqG, hqr⟩ := hrG
    refine ⟨e, he_m, roElem (S.iters n).poset q,
      (roElem_mem_roFilter_iff (S.iters n).poset hGnp (hGnp.subset hqG)).mpr hqG |>
        fun h ↦ by rwa [hWnp.1] at h,
      roElem_mem_ro _ (hGnp.subset hqG), fun H hH hpre hqH ↦ ?_⟩
    have hqH' : q ∈ H :=
      (roElem_mem_roFilter_iff (S.iters n).poset hH (hGnp.subset hqG)).mp hqH
    have hrH : r ∈ normFilter (S.iters n).poset H := ⟨q, hqH', hqr⟩
    have hr₁H := (normFilter_generic hH).upward hrH ((normFilter_generic hGnp).subset hr₁G) hrr₁
    have hr₂H := (normFilter_generic hH).upward hrH ((normFilter_generic hGnp).subset hr₂G) hrr₂
    exact ⟨((tbl n).row_iff ((normFilter_generic hGnp).subset hr₁G) he_m he₁).mp hr₁ _
        (normFilter_generic hH) hr₁H,
      ((tbl n).row_iff ((normFilter_generic hGnp).subset hr₂G) he_m he₂).mp hr₂ _
        (normFilter_generic hH) hr₂H⟩
  -- Build the 5 `towerRO_of_dense_roMap_tower` obligations cleanly.
  have hmono : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (S'.iters n).poset.Le p p' → (roPoset (Ts.order n)).Le (apply (f n) p) (apply (f n) p') := by
    intro n p hp p' hp' hle
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
    have h1 := (S'.iters n).le_iff.mp hle
    have hle0 : (S.iters n).poset.Le (ZFSet.pair a (restrict u δ))
        (ZFSet.pair a' (restrict u' δ)) :=
      (S.iters n).le_iff.mpr ⟨ha, mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem),
        ha', mem_pool.mpr ((mem_pool.mp hu').cut (S.iters n).mem), h1.2.2.2.2.1,
        ⟨fun r hr ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp hr
          obtain ⟨hry, x, hxδ, y₁, heq⟩ := mem_restrict.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
          obtain ⟨z, hz⟩ := mem_dom.mp (h1.2.2.2.2.2.1 (mem_dom.mpr ⟨y, hry⟩))
          exact mem_dom.mpr ⟨z, pair_mem_restrict.mpr ⟨hz, hxδ⟩⟩,
         fun r hr ↦ by
          obtain ⟨y, hy⟩ := mem_dom.mp hr
          obtain ⟨hry, x, hxδ, y₁, heq⟩ := mem_restrict.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
          have hrδ : r ∈ δ := hxδ
          have hru' : r ∈ dom u' := mem_dom.mpr ⟨y, hry⟩
          have he1 : apply (restrict u δ) r = apply u r :=
            apply_eq_of_mem ((mem_pool.mp hu).cut (S.iters n).mem).fn
              (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu).fn
                (h1.2.2.2.2.2.1 hru'), hrδ⟩)
          have he2 : apply (restrict u' δ) r = apply u' r :=
            apply_eq_of_mem ((mem_pool.mp hu').cut (S.iters n).mem).fn
              (pair_mem_restrict.mpr ⟨pair_apply_mem (mem_pool.mp hu').fn hru', hrδ⟩)
          have hre_eq : restrict (restrict u δ) r = restrict u r := by
            ext z; constructor
            · intro hz
              obtain ⟨hz1, x', hxr, y', hz'⟩ := mem_restrict.mp hz
              exact mem_restrict.mpr ⟨(mem_restrict.mp hz1).1, x', hxr, y', hz'⟩
            · intro hz
              obtain ⟨hz1, x', hxr, y', hz'⟩ := mem_restrict.mp hz
              exact mem_restrict.mpr ⟨mem_restrict.mpr ⟨hz1, x',
                (s.base.ord.mem hδ).isTransitive r hrδ hxr, y', hz'⟩,
                x', hxr, y', hz'⟩
          rw [he1, he2, hre_eq]
          exact (pairTest_congr (hres_lt n r hrδ)).mp (h1.2.2.2.2.2.2 r hru')⟩⟩
    rw [hf_app n _ hp _ _ rfl, hf_app n _ hp' _ _ rfl]
    have hfp := apply_mem_codomain (hf_f n) hp
    have hfp' := apply_mem_codomain (hf_f n) hp'
    rw [hf_app n _ hp _ _ rfl] at hfp; rw [hf_app n _ hp' _ _ rfl] at hfp'
    refine roPoset_le.mpr ⟨hfp, hfp', ?_⟩
    have hσM : ∀ {v}, v ∈ s.base.pool (insert δ δ) →
        (if δ ∈ dom v then apply (C_map n) (apply v δ) else ∅) ∈ M.carrier := fun {v} hv ↦ by
      split_ifs with h
      · exact apply_mem (hC_m n) (TransitiveModel.trans hEm (valid_entry_mem hv h))
      · exact empty_mem M.carrier
    have hσs : ∀ {v}, v ∈ s.base.pool (insert δ δ) →
        (if δ ∈ dom v then apply (C_map n) (apply v δ) else ∅) ⊆
          ZFSet.prod (dom (check (roPoset (S.iters n).poset).one (codeBase (zfNat l))))
            (roPoset (S.iters n).poset).P := fun {v} hv ↦ by
      split_ifs with h
      · exact hC_sub_n n (valid_entry_mem hv h)
      · exact ZFSet.empty_subset _
    have hhM : ∀ {v : ZFSet.{u}}, (if δ ∈ dom v then zfNat 1 else ∅) ∈ M.carrier := fun {_} ↦ by
      split_ifs <;> [exact h1m; exact empty_mem M.carrier]
    have hp0_ro := roElem_mem_ro (S.iters n).poset (hwitness n hp).2.2
    have hp0'_ro := roElem_mem_ro (S.iters n).poset (hwitness n hp').2.2
    refine roForceSet_subset_of_imp (fun G_ln hG_ln hreal ↦ ?_)
      (hmkL_prop n (hσM hu) (TransitiveModel.trans (hR_m n) hp0_ro) hhM).1
      (hmkL_prop n (hσM hu) (TransitiveModel.trans (hR_m n) hp0_ro) hhM).2
      (hmkL_prop n (hσM hu') (TransitiveModel.trans (hR_m n) hp0'_ro) hhM).1
      (hmkL_prop n (hσM hu') (TransitiveModel.trans (hR_m n) hp0'_ro) hhM).2
    obtain ⟨hqb, hp0G, hdisj⟩ := (hreal_iff n hG_ln (hσM hu) hp0_ro hhM (hσs hu)
      (hσ_ev_of n hu)).mp hreal
    obtain ⟨hGn, _, _, _, _, _⟩ := hGn_spec n hG_ln
    refine (hreal_iff n hG_ln (hσM hu') hp0'_ro hhM (hσs hu') (hσ_ev_of n hu')).mpr
      ⟨hqb, hGn.upward hp0G hp0'_ro (roElem_mono (hwitness n hp).2.2 (hwitness n hp').2.2 hle0), ?_⟩
    by_cases hδu' : δ ∈ dom u'
    · have hδu : δ ∈ dom u := h1.2.2.2.2.2.1 hδu'
      have hpt := h1.2.2.2.2.2.2 δ hδu'
      have hrow := (htest_iff n a ha (restrict u δ)
        (mem_pool.mpr ((mem_pool.mp hu).cut (S.iters n).mem))
        (apply u δ) (valid_entry_mem hu hδu)
        (apply u' δ) (valid_entry_mem hu' hδu')).mp hpt
      refine .inr ?_
      simp only [hδu', ite_true]
      simp only [hδu, ite_true] at hdisj
      rcases hdisj with habs | hev
      · exact (zfNat_ne_of_ne (by decide : 1 ≠ 0) habs).elim
      · have hGnp := (roPreFilter_generic hGn).1
        have hp0_in : ZFSet.pair a (restrict u δ) ∈ roPreFilter (S.iters n).poset (GnOf n G_ln) :=
          by
          have := (roElem_mem_roFilter_iff (S.iters n).poset hGnp (hwitness n hp).2.2).mp
          exact this ((roPreFilter_generic hGn).2.1.symm ▸ hp0G)
        have hsub_tr :
            val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))
              (apply (T n) (apply u δ)) ⊆
            val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))
              (apply (T n) (apply u' δ)) :=
          ((tbl n).row_iff (mem_normDom.mpr ⟨_, (hwitness n hp).2.2, rfl⟩)
            (valid_entry_mem hu hδu) (valid_entry_mem hu' hδu')).mp hrow _
            (normFilter_generic hGnp) ⟨_, hp0_in, rfl⟩
        exact hcode_imp n hG_ln (valid_entry_mem hu hδu) (valid_entry_mem hu' hδu') hsub_tr hev
    · exact .inl (by simp [hδu'])
  have hinc : ∀ n, ∀ p ∈ (S'.iters n).poset.P, ∀ p' ∈ (S'.iters n).poset.P,
      (roPoset (Ts.order n)).Compat (apply (f n) p) (apply (f n) p') →
      (S'.iters n).poset.Compat p p' := by
    intro n p hp p' hp' hcomp
    obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨a', ha', u', hu', rfl⟩ := ZFSet.mem_prod.mp hp'
    have hfp := apply_mem_codomain (hf_f n) hp
    have hfp' := apply_mem_codomain (hf_f n) hp'
    rw [hf_app n _ hp _ _ rfl] at hcomp hfp
    rw [hf_app n _ hp' _ _ rfl] at hcomp hfp'
    obtain ⟨W, hW, hWp, hWp'⟩ := hcomp
    obtain ⟨w, hwW⟩ := ro_nonempty hW
    have hw_ro : w ∈ (roPoset (S.iters (l + n)).poset).P :=
      ((hmem_bp (RT.embed_mem l n q₀ hq₀)).mp ((mem_roCarrier.mp hW).2.1 hwW)).1
    obtain ⟨G_ln, hG_ln, hwG⟩ := exists_generic M (roPoset (S.iters (l + n)).poset) hw_ro
    have hσM : ∀ {v}, v ∈ s.base.pool (insert δ δ) →
        (if δ ∈ dom v then apply (C_map n) (apply v δ) else ∅) ∈ M.carrier := fun {v} hv ↦ by
      split_ifs with h
      · exact apply_mem (hC_m n) (TransitiveModel.trans hEm (valid_entry_mem hv h))
      · exact empty_mem M.carrier
    have hσs : ∀ {v}, v ∈ s.base.pool (insert δ δ) →
        (if δ ∈ dom v then apply (C_map n) (apply v δ) else ∅) ⊆
          ZFSet.prod (dom (check (roPoset (S.iters n).poset).one (codeBase (zfNat l))))
            (roPoset (S.iters n).poset).P := fun {v} hv ↦ by
      split_ifs with h
      · exact hC_sub_n n (valid_entry_mem hv h)
      · exact ZFSet.empty_subset _
    have hhM : ∀ {v : ZFSet.{u}}, (if δ ∈ dom v then zfNat 1 else ∅) ∈ M.carrier := fun {_} ↦ by
      split_ifs <;> [exact h1m; exact empty_mem M.carrier]
    have hp0_ro := roElem_mem_ro (S.iters n).poset (hwitness n hp).2.2
    have hp0'_ro := roElem_mem_ro (S.iters n).poset (hwitness n hp').2.2
    have h1 := (hcond_mem_iff n (hσM hu) hp0_ro hhM (hσs hu) (hσ_ev_of n hu) hG_ln).mp
      ⟨hro_below_to_ro n hfp, w, hwG, (roPoset_le.mp hWp).2.2 hwW⟩
    have h2 := (hcond_mem_iff n (hσM hu') hp0'_ro hhM (hσs hu') (hσ_ev_of n hu') hG_ln).mp
      ⟨hro_below_to_ro n hfp', w, hwG, (roPoset_le.mp hWp').2.2 hwW⟩
    obtain ⟨hGn, _, _, _, _, _⟩ := hGn_spec n hG_ln
    obtain ⟨r₀, hr₀G, hr₀p, hr₀p'⟩ := hGn.directed h1.2.1 h2.2.1
    have hbelow_both : ∀ {r}, r ∈ (roPoset (S.iters n).poset).P →
        (roPoset (S.iters n).poset).Le r (roElem (S.iters n).poset (ZFSet.pair a (restrict u δ))) →
        (roPoset (S.iters n).poset).Le r (roElem (S.iters n).poset (ZFSet.pair a'
          (restrict u' δ))) →
        ∃ b ∈ (extraZeroLift s c n).P, ∃ v₀ ∈ s.base.pool δ,
          roElem (S.iters n).poset (ZFSet.pair b v₀) ∈ (roPoset (S.iters n).poset).P ∧
          (roPoset (S.iters n).poset).Le (roElem (S.iters n).poset (ZFSet.pair b v₀)) r ∧
          (S.iters n).poset.Le (ZFSet.pair b v₀) (ZFSet.pair a (restrict u δ)) ∧
          (S.iters n).poset.Le (ZFSet.pair b v₀) (ZFSet.pair a' (restrict u' δ)) := by
      intro r hr hr1 hr2
      obtain ⟨t, htr⟩ := ro_nonempty hr
      have htP := (mem_roCarrier.mp hr).2.1 htr
      obtain ⟨t₁, ht₁P, ht₁t, ht₁p⟩ := (mem_roElem.mp ((roPoset_le.mp hr1).2.2 htr)).2 t htP
        ((S.iters n).poset.le_refl t htP)
      obtain ⟨t₂, ht₂P, ht₂1, ht₂p'⟩ := (mem_roElem.mp ((roPoset_le.mp hr2).2.2
        (ro_down hr htr ht₁t))).2 t₁ ht₁P ((S.iters n).poset.le_refl t₁ ht₁P)
      obtain ⟨b, hb, v₀, hv₀, rfl⟩ := ZFSet.mem_prod.mp ht₂P
      refine ⟨b, hb, v₀, hv₀, roElem_mem_ro _ ht₂P,
        roPoset_le.mpr ⟨roElem_mem_ro _ ht₂P, hr, fun w hw ↦
          (mem_roCarrier.mp hr).2.2.2 w (mem_roElem.mp hw).1 fun z hz hzw ↦ by
            obtain ⟨y, hy, hyz, hyb⟩ := (mem_roElem.mp hw).2 z hz hzw
            exact ⟨y, ro_down hr htr (hyb.trans (ht₂1.trans ht₁t)), y, hy, hyz,
              (S.iters n).poset.le_refl y hy⟩⟩,
        ht₂1.trans ht₁p, ht₂p'⟩
    have hle_of_nodom : ∀ {b v₀ c₁ w₁},
        b ∈ (extraZeroLift s c n).P → v₀ ∈ s.base.pool δ →
        c₁ ∈ (extraZeroLift s c n).P → w₁ ∈ s.base.pool (insert δ δ) → δ ∉ dom w₁ →
        (S.iters n).poset.Le (ZFSet.pair b v₀) (ZFSet.pair c₁ (restrict w₁ δ)) →
        (S'.iters n).poset.Le (ZFSet.pair b v₀) (ZFSet.pair c₁ w₁) := by
      intro b v₀ c₁ w₁ hb hv₀ hc₁ hw₁ hnd hle
      have hres_eq : restrict w₁ δ = w₁ := ZFSet.ext fun z ↦ by
        rw [mem_restrict]; refine ⟨And.left, fun hz ↦ ⟨hz, ?_⟩⟩
        obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hw₁).sub hz)
        refine ⟨x, ?_, y, rfl⟩
        rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hw₁).bound (mem_dom.mpr ⟨y, hz⟩)) with rfl | h
        · exact (hnd (mem_dom.mpr ⟨y, hz⟩)).elim
        · exact h
      rw [hres_eq] at hle
      have h1' := (S.iters n).le_iff.mp hle
      exact (S'.iters n).le_iff.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv₀).mono fun _ h ↦
          ZFSet.mem_insert_of_mem _ h), hc₁, hw₁, h1'.2.2.2.2.1,
        ⟨h1'.2.2.2.2.2.1, fun r hr ↦
          (pairTest_congr (hres_lt n r (by
            rcases ZFSet.mem_insert_iff.mp ((mem_pool.mp hw₁).bound hr) with rfl | h
            · exact (hnd hr).elim
            · exact h))).mpr (h1'.2.2.2.2.2.2 r hr)⟩⟩
    by_cases hδu : δ ∈ dom u
    · by_cases hδu' : δ ∈ dom u'
      · have he₁ := valid_entry_mem hu hδu
        have he₂ := valid_entry_mem hu' hδu'
        have hv₁ := h1.2.2.resolve_left (by
          simp only [hδu, ite_true]; exact zfNat_ne_of_ne (by decide : 1 ≠ 0))
        have hv₂ := h2.2.2.resolve_left (by
          simp only [hδu', ite_true]; exact zfNat_ne_of_ne (by decide : 1 ≠ 0))
        simp only [hδu, ite_true] at hv₁
        simp only [hδu', ite_true] at hv₂
        obtain ⟨e, he_m, r_e, hreG, hre_ro, hre_sub⟩ := hpos_inter n hG_ln he₁ he₂ hv₁ hv₂
        obtain ⟨r, hrG, hrr₀, hrre⟩ := hGn.directed hr₀G hreG
        obtain ⟨b, hb, v₀, hv₀, hbv_ro, hbv_r, hle1, hle2⟩ :=
          hbelow_both (hGn.subset hrG) (hrr₀.trans hr₀p) (hrr₀.trans hr₀p')
        have hbv_re : (roPoset (S.iters n).poset).Le (roElem (S.iters n).poset (ZFSet.pair b v₀))
            r_e := hbv_r.trans hrre
        have hpt_sub : ∀ {e₀}, e₀ ∈ entries M.carrier true →
            (∀ H, ∀ _hH : IsGeneric (S.iters n).poset H,
              roPreFilter (S.iters n).poset (roFilter (S.iters n).poset H) = H →
              r_e ∈ roFilter (S.iters n).poset H →
              val (normFilter (S.iters n).poset H) (apply (T n) e) ⊆
              val (normFilter (S.iters n).poset H) (apply (T n) e₀)) →
            ZFSet.pair (normElem (S.iters n).poset.one (ZFSet.pair b v₀)) (ZFSet.pair e e₀) ∈
              row M.carrier (normPoset (S.iters n).poset).P
                (normPoset (S.iters n).poset).le (T n) true := fun {e₀} he₀ hsub_e ↦ by
          have hbvP : ZFSet.pair b v₀ ∈ (S.iters n).poset.P := ZFSet.pair_mem_prod.mpr ⟨hb, hv₀⟩
          refine ((tbl n).row_iff (mem_normDom.mpr ⟨_, hbvP, rfl⟩) he_m he₀).mpr fun G hG hmem ↦ ?_
          have hGu := unnormFilter_generic hG
          have hre1 := (Tools.roFilter_isGeneric hGu).upward
            ((roElem_mem_roFilter_iff (S.iters n).poset hGu hbvP).mpr ⟨hbvP, hmem⟩) hre_ro hbv_re
          rw [← normFilter_unnormFilter hG]
          exact hsub_e _ hGu (roPreFilter_roFilter_eq hGu) hre1
        refine ⟨ZFSet.pair b (insert (ZFSet.pair δ e) v₀),
          (le_insert_entry_iet (S'.iters n) hδ hb hv₀ he_m).1,
          le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ (hres_lt n) hb hv₀ ha hu he_m hle1
            (fun _ ↦ (htest_iff n b hb v₀ hv₀ e he_m (apply u δ) he₁).mpr
              (hpt_sub he₁ fun H hH hpr hre ↦ (hre_sub H hH hpr hre).1)),
          le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ (hres_lt n) hb hv₀ ha' hu' he_m hle2
            (fun _ ↦ (htest_iff n b hb v₀ hv₀ e he_m (apply u' δ) he₂).mpr
              (hpt_sub he₂ fun H hH hpr hre ↦ (hre_sub H hH hpr hre).2))⟩
      · obtain ⟨b, hb, v₀, hv₀, _, _, hle1, hle2⟩ :=
          hbelow_both (hGn.subset hr₀G) hr₀p hr₀p'
        have he₁ := valid_entry_mem hu hδu
        refine ⟨ZFSet.pair b (insert (ZFSet.pair δ (apply u δ)) v₀),
          (le_insert_entry_iet (S'.iters n) hδ hb hv₀ he₁).1,
          le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ (hres_lt n) hb hv₀ ha hu he₁ hle1
            (fun _ ↦ (htest_iff n b hb v₀ hv₀ _ he₁ _ he₁).mpr
              (((tbl n).row_iff (mem_normDom.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb, hv₀⟩, rfl⟩)
                he₁ he₁).mpr fun _ _ _ _ h ↦ h)),
          le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ (hres_lt n) hb hv₀ ha' hu' he₁ hle2
            (fun h ↦ (hδu' h).elim)⟩
    · by_cases hδu' : δ ∈ dom u'
      · obtain ⟨b, hb, v₀, hv₀, _, _, hle1, hle2⟩ :=
          hbelow_both (hGn.subset hr₀G) hr₀p hr₀p'
        have he₂ := valid_entry_mem hu' hδu'
        refine ⟨ZFSet.pair b (insert (ZFSet.pair δ (apply u' δ)) v₀),
          (le_insert_entry_iet (S'.iters n) hδ hb hv₀ he₂).1,
          le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ (hres_lt n) hb hv₀ ha hu he₂ hle1
            (fun h ↦ (hδu h).elim),
          le_insert_of_pairTest_iet (S.iters n) (S'.iters n) hδ (hres_lt n) hb hv₀ ha' hu' he₂ hle2
            (fun _ ↦ (htest_iff n b hb v₀ hv₀ _ he₂ _ he₂).mpr
              (((tbl n).row_iff (mem_normDom.mpr ⟨_, ZFSet.pair_mem_prod.mpr ⟨hb, hv₀⟩, rfl⟩)
                he₂ he₂).mpr fun _ _ _ _ h ↦ h))⟩
      · obtain ⟨b, hb, v₀, hv₀, _, _, hle1, hle2⟩ :=
          hbelow_both (hGn.subset hr₀G) hr₀p hr₀p'
        refine ⟨ZFSet.pair b v₀,
          ZFSet.pair_mem_prod.mpr ⟨hb, mem_pool.mpr ((mem_pool.mp hv₀).mono fun _ h ↦
            ZFSet.mem_insert_of_mem _ h)⟩,
          hle_of_nodom hb hv₀ ha hu hδu hle1, hle_of_nodom hb hv₀ ha' hu' hδu' hle2⟩
  -- Helper: membership of `roFilter (roPoset (S.iters
    -- (l+n)).poset) G_ln` transfers to `Ts.order n`.
  have hmem_ro_below_iff : ∀ n {G_b : Set ZFSet.{u}} (hGb : IsGeneric (Ts.order n) G_b)
      {A : ZFSet.{u}} (hA : A ∈ (roPoset (Ts.order n)).P),
      A ∈ roFilter (Ts.order n) G_b ↔
        A ∈ roFilter (roPoset (S.iters (l + n)).poset)
          (upwardBelow (roPoset (S.iters (l + n)).poset) G_b) := fun n {G_b} hGb {A} hA ↦ by
    have hqb_m := RT.embed_mem l n q₀ hq₀
    constructor
    · rintro ⟨_, r, hrG, hrA⟩
      exact ⟨hro_below_to_ro n hA, r, ⟨((hmem_bp hqb_m).mp (hGb.subset hrG)).1, r, hrG,
        (roPoset (S.iters (l + n)).poset).le_refl r ((hmem_bp hqb_m).mp (hGb.subset hrG)).1⟩, hrA⟩
    · rintro ⟨_, r, ⟨hrP, c₀, hcG, hcr⟩, hrA⟩
      have hcb : (roPoset (S.iters (l + n)).poset).Le c₀ (RT.embed l n q₀) :=
        ((hmem_bp hqb_m).mp (hGb.subset hcG)).2
      have hrB : r ∈ (Ts.order n).P := (mem_roCarrier.mp hA).2.1 hrA
      exact ⟨hA, r, hGb.upward hcG hrB
        ((belowPoset_le (P := RT.order (l + n)) (hB := hqb_m)).mpr
          ⟨hcr, hcb, ((hmem_bp hqb_m).mp hrB).2⟩),
        hrA⟩
  -- Helper: composition of `projImage`.
  have hproj_comp : ∀ m n k {G : Set ZFSet.{u}}
      (hG : IsGeneric (roPoset (S.iters ((m + n) + k)).poset) G),
      projImage (roPoset (S.iters m).poset) (roProjGraph (S.emb m n))
        (projImage (roPoset (S.iters (m + n)).poset) (roProjGraph (S.emb (m + n) k)) G) =
      projImage (roPoset (S.iters m).poset) (roProjGraph (S.emb m (n + k))) G :=
        fun m n k {G} hG ↦ by
    ext A; constructor
    · rintro ⟨hA, B, ⟨hB, C, hCG, hCB⟩, hBA⟩
      have hBC : (roPoset (S.iters m).poset).Le (apply (roProjGraph (S.emb m (n + k))) C) A := by
        have hcomp := S.apply_roProj_comp m n k (Nat.add_assoc m n k ▸ hG.subset hCG)
        have hmono : ∀ {B₁ B₂}, (roPoset (S.iters (m + n)).poset).Le B₁ B₂ →
            (roPoset (S.iters m).poset).Le (apply (roProjGraph (S.emb m n)) B₁)
              (apply (roProjGraph (S.emb m n)) B₂) := fun h ↦ by
          obtain ⟨h1, h2, hsub⟩ := roPoset_le.mp h
          have heq1 : apply (roProjGraph (S.emb m n)) _ = roProjFn (S.emb m n) _ :=
            apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj (S.emb m n)).func)
              (Filling.pair_mem_pairSep.mpr ⟨h1, roProjFn_mem_ro _ h1, rfl⟩)
          have heq2 : apply (roProjGraph (S.emb m n)) _ = roProjFn (S.emb m n) _ :=
            apply_eq_of_mem (isFunction_of_isFunc (hasProjection_roProj (S.emb m n)).func)
              (Filling.pair_mem_pairSep.mpr ⟨h2, roProjFn_mem_ro _ h2, rfl⟩)
          rw [heq1, heq2]; refine roPoset_le.mpr ⟨roProjFn_mem_ro _ h1, roProjFn_mem_ro _ h2,
            fun q hq ↦ (mem_roProjFn _).mpr ⟨(mem_roProjFn _).mp hq |>.1,
              fun q' hq' hq'q ↦ let ⟨p, hp, r, hr, h1', h2'⟩ :=
                ((mem_roProjFn _).mp hq).2 q' hq' hq'q
                ⟨p, hsub hp, r, hr, h1', h2'⟩⟩⟩
        exact (hcomp ▸ hmono hCB).trans hBA
      exact ⟨hA, C, hCG, hBC⟩
    · rintro ⟨hA, C, hCG, hCA⟩
      have hB := apply_mem_codomain (hasProjection_roProj (S.emb (m + n) k)).func (hG.subset hCG)
      have hcomp := S.apply_roProj_comp m n k (Nat.add_assoc m n k ▸ hG.subset hCG)
      exact ⟨hA, apply (roProjGraph (S.emb (m + n) k)) C, ⟨hB, C, hCG,
        (roPoset (S.iters (m + n)).poset).le_refl _ hB⟩, hcomp.symm ▸ hCA⟩
  -- Helper: `GnOf (n + k) G` projects to `GnOf n (projImage G)`.
  have hGn_proj : ∀ n k {G : Set ZFSet.{u}}
      (hG : IsGeneric (roPoset (S.iters (l + (n + k))).poset) G),
      projImage (roPoset (S.iters n).poset) (roProjGraph (S.emb n k)) (GnOf (n + k) G) =
        GnOf n (projImage (roPoset (S.iters (l + n)).poset)
          (roProjGraph (S.emb (l + n) k)) G) := by
    intro n k G hG
    let π := RT.proj (l + n) k
    have hGc : IsGeneric (roPoset (S.iters ((l + n) + k)).poset) G := by
      have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G →
          IsGeneric (roPoset (S.iters b).poset) G := by rintro _ _ rfl; exact id
      exact aux (Nat.add_assoc l n k).symm hG
    let G_ln := projImage (roPoset (S.iters (l + n)).poset) (roProjGraph (S.emb (l + n) k)) G
    have hGln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln := projImage_generic π hGc
    obtain ⟨hGnk, hpr_nk, hz_nk, hiff_nk, _, hW_nk⟩ := hGn_spec (n + k) hG
    obtain ⟨hGn, hpr_n, hz_n, hiff_n, _, hW_n⟩ := hGn_spec n hGln
    have hG0_eq : G0Of (n + k) G = G0Of n G_ln := by
      have aux : ∀ {a b : ℕ} (_ : a = b), IsGeneric (roPoset (S.iters a).poset) G →
          IsGeneric (roPoset (S.iters b).poset) G := by rintro _ _ rfl; exact id
      have hG0c := aux (show (l + n) + k = (0 + (l + n)) + k by omega) hGc
      have hc := hproj_comp 0 (l + n) k hG0c
      have hcast0 : ∀ {a b : ℕ} (_ : a = b),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 a)) G =
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 b)) G := by
        rintro _ _ rfl; rfl
      have hcast1 : ∀ {a b : ℕ} (_ : a = b),
          projImage (roPoset (S.iters a).poset) (roProjGraph (S.emb a k)) G =
          projImage (roPoset (S.iters b).poset) (roProjGraph (S.emb b k)) G := by
        rintro _ _ rfl; rfl
      calc G0Of (n + k) G
          = projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 ((l + n) + k))) G :=
              hcast0 (Nat.add_assoc l n k).symm
        _ = projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (l + n)))
              (projImage (roPoset (S.iters (0 + (l + n))).poset)
                (roProjGraph (S.emb (0 + (l + n)) k)) G) := hc.symm
        _ = G0Of n G_ln := by
              rw [hcast1 (Nat.zero_add (l + n))]
    have hG₀ := hG0_gen n hGln
    cases n with
    | zero =>
      change projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 k)) (GnOf (0 + k) G) =
        G0Of 0 G_ln
      rw [← hG0_eq]
      have hcast_k : ∀ {a b : ℕ} (_ : a = b),
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 a)) (GnOf a G) =
            G0Of a G →
          projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 b)) (GnOf a G) =
            G0Of a G := by rintro _ _ rfl; exact id
      exact hcast_k (Nat.zero_add k) hpr_nk
    | succ m =>
      have hmp : 0 < m + 1 := Nat.succ_pos m
      have hmkk : 0 < (m + 1) + k := by omega
      have hGp : IsGeneric (roPoset (S.iters (m + 1)).poset)
          (projImage (roPoset (S.iters (m + 1)).poset) (roProjGraph (S.emb (m + 1) k))
            (GnOf ((m + 1) + k) G)) := projImage_generic (RT.proj (m + 1) k) hGnk
      have hpr_p : projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 (m + 1)))
          (projImage (roPoset (S.iters (m + 1)).poset) (roProjGraph (S.emb (m + 1) k))
            (GnOf ((m + 1) + k) G)) = G0Of (m + 1) G_ln := by
        have aux : ∀ {a b : ℕ} (_ : a = b),
            IsGeneric (roPoset (S.iters a).poset) (GnOf ((m + 1) + k) G) →
            IsGeneric (roPoset (S.iters b).poset) (GnOf ((m + 1) + k) G) := by
          rintro _ _ rfl; exact id
        have hc := hproj_comp 0 (m + 1) k
          (aux (show (m + 1) + k = (0 + (m + 1)) + k by omega) hGnk)
        have hcast1 : ∀ {a b : ℕ} (_ : a = b),
            projImage (roPoset (S.iters a).poset) (roProjGraph (S.emb a k)) (GnOf ((m + 1) + k) G) =
            projImage (roPoset (S.iters b).poset) (roProjGraph (S.emb b k)) (GnOf
              ((m + 1) + k) G) := by
          rintro _ _ rfl; rfl
        rw [← hcast1 (Nat.zero_add (m + 1))]
        exact hc.trans (hpr_nk.trans hG0_eq)
      have hz_p : val (projImage (roPoset (S.iters (m + 1)).poset) (roProjGraph (S.emb (m + 1) k))
          (GnOf ((m + 1) + k) G)) (iterZName S (m + 1)) =
          val (GnOf (m + 1) G_ln) (iterZName S (m + 1)) := by
        rw [hz_n hmp]
        have h1 := (RT.z_dropLast (m + 1) k _ hGnk).symm
        have h1' : val (projImage (roPoset (S.iters (m + 1)).poset)
            (roProjGraph (S.emb (m + 1) k)) (GnOf ((m + 1) + k) G)) (iterZName S (m + 1)) =
            dropLast (m + 1) (val (GnOf ((m + 1) + k) G) (iterZName S ((m + 1) + k))) := h1
        rw [h1', hz_nk hmkk]
        have h2 : val G_ln (iterZName S (l + (m + 1))) =
            dropLast (l + (m + 1)) (val G (iterZName S ((l + (m + 1)) + k))) :=
          (RT.z_dropLast (l + (m + 1)) k _ hGc).symm
        have hzc_eq : val G (iterZName S (l + ((m + 1) + k))) =
            val G (iterZName S ((l + (m + 1)) + k)) := by
          have aux : ∀ {a b : ℕ} (_ : a = b)
              (ha : IsGeneric (roPoset (S.iters a).poset) G)
              (hb : IsGeneric (roPoset (S.iters b).poset) G),
              val G (iterZName S a) = val G (iterZName S b) := by
            rintro _ _ rfl _ _; rfl
          exact aux (Nat.add_assoc l (m + 1) k).symm hG hGc
        have hfn_c := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
          (iterZName_mem_tuples S ((l + (m + 1)) + k) hGc)
        have hfn_nk : ZFSet.IsFunc (zfNat ((m + 1) + k))
            (cantorRealsIn (M.extend (roPoset (S.iters ((l + (m + 1)) + k)).poset) hGc).carrier)
            (dropFirst l ((m + 1) + k) (val G (iterZName S ((l + (m + 1)) + k)))) :=
          (mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
            (dropFirst_mem_tuples cantorRealsIn_mem
              (by
                have aux : ∀ {a b : ℕ} (_ : a = b)
                    (h1 : val G (iterZName S ((l + (m + 1)) + k)) ∈
                      tuples (M.extend (roPoset (S.iters ((l + (m + 1)) + k)).poset) hGc).carrier
                        (cantorRealsIn (M.extend (roPoset (S.iters ((l +
                          (m + 1)) + k)).poset) hGc).carrier)
                        (zfNat a)),
                    val G (iterZName S ((l + (m + 1)) + k)) ∈
                      tuples (M.extend (roPoset (S.iters ((l + (m + 1)) + k)).poset) hGc).carrier
                        (cantorRealsIn (M.extend (roPoset (S.iters ((l +
                          (m + 1)) + k)).poset) hGc).carrier)
                        (zfNat b) := by rintro _ _ rfl; exact id
                exact aux (Nat.add_assoc l (m + 1) k)
                  (iterZName_mem_tuples S ((l + (m + 1)) + k) hGc)))
        have hfn_ln := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
          (dropFirst_mem_tuples cantorRealsIn_mem (iterZName_mem_tuples S (l + (m + 1)) hGln))
        rw [hzc_eq, h2]
        exact dropLast_dropFirst_eq hfn_c hfn_nk (h2 ▸ hfn_ln)
      have hW_p := ext_sub_of_proj0 R hG₀ hGp hpr_p
      have hW_n0 := ext_sub_of_proj0 R hG₀ hGn hpr_n
      have hW_p_nk : (M.extend (roPoset (S.iters (m + 1)).poset) hGp).carrier ⊆
          (M.extend (roPoset (S.iters ((m + 1) + k)).poset) hGnk).carrier :=
        projImage_ext_sub (RT.proj (m + 1) k) hGnk
      have hW_ln_lnk : (M.extend (roPoset (S.iters (l + (m + 1))).poset) hGln).carrier ⊆
          (M.extend (roPoset (S.iters (l + ((m + 1) + k))).poset) hG).carrier :=
        fun x hx ↦ (ext_cast_eq S (Nat.add_assoc l (m + 1) k) hGc hG) ▸
          projImage_ext_sub (RT.proj (l + (m + 1)) k) hGc hx
      have hW_p_lnk := hW_p_nk.trans hW_nk
      have hW_n_lnk := hW_n.trans hW_ln_lnk
      have hC_in_W0 : ∀ q ∈ (roPoset (S.iters (m + 1)).poset).P,
          readSlice (val (G0Of (m + 1) G_ln) (σ_read (m + 1))) q (m + 1) ∈
            (M.extend (roPoset (S.iters 0).poset) hG₀).carrier := fun q hqP ↦ by
        obtain ⟨fr, hfm, -, hfe⟩ := hread_fn (m + 1) hmp hG₀
        rw [← hfe q hqP]
        exact apply_mem hfm (subset_genericExtension _ hG₀.one_mem
          (TransitiveModel.trans (hR_m (m + 1)) hqP))
      have hzt_n : val (GnOf (m + 1) G_ln) (iterZName S (m + 1)) ∈
          tuples (M.extend (roPoset (S.iters (m + 1)).poset) hGn).carrier
            (cantorRealsIn (M.extend (roPoset (S.iters (m + 1)).poset) hGn).carrier)
            (zfNat (m + 1)) := iterZName_mem_tuples S (m + 1) hGn
      have hzt_p : val (GnOf (m + 1) G_ln) (iterZName S (m + 1)) ∈
          tuples (M.extend (roPoset (S.iters (m + 1)).poset) hGp).carrier
            (cantorRealsIn (M.extend (roPoset (S.iters (m + 1)).poset) hGp).carrier)
            (zfNat (m + 1)) := by
        rw [← hz_p]; exact iterZName_mem_tuples S (m + 1) hGp
      ext q; constructor
      · intro hq
        have hqP := hGp.subset hq
        obtain ⟨Aq, -, hAqe⟩ := (hσr_spec (m + 1) hmp _ hG₀).1 q hqP
        have h1 := ((hσr_spec (m + 1) hmp _ hG₀).2 _ hGp hpr_p q hqP).mp hq
        rw [hz_p] at h1
        have hC_m := hC_in_W0 q hqP
        exact ((hσr_spec (m + 1) hmp _ hG₀).2 _ hGn hpr_n q hqP).mpr
          ((evalCodeOn_abs hW_n_lnk hzt_n (hasEval_cantor_lift hW_n0 hC_m hAqe)
              (hasEval_cantor_lift (hW_p.trans hW_p_lnk) hC_m hAqe)).mpr
            ((evalCodeOn_abs hW_p_lnk hzt_p (hasEval_cantor_lift hW_p hC_m hAqe)
              (hasEval_cantor_lift (hW_p.trans hW_p_lnk) hC_m hAqe)).mp h1))
      · intro hq
        have hqP := hGn.subset hq
        obtain ⟨Aq, -, hAqe⟩ := (hσr_spec (m + 1) hmp _ hG₀).1 q hqP
        have h1 := ((hσr_spec (m + 1) hmp _ hG₀).2 _ hGn hpr_n q hqP).mp hq
        have hC_m := hC_in_W0 q hqP
        have h1' := (evalCodeOn_abs hW_p_lnk hzt_p (hasEval_cantor_lift hW_p hC_m hAqe)
            (hasEval_cantor_lift (hW_p.trans hW_p_lnk) hC_m hAqe)).mpr
          ((evalCodeOn_abs hW_n_lnk hzt_n (hasEval_cantor_lift hW_n0 hC_m hAqe)
            (hasEval_cantor_lift (hW_p.trans hW_p_lnk) hC_m hAqe)).mp h1)
        rw [← hz_p] at h1'
        exact ((hσr_spec (m + 1) hmp _ hG₀).2 _ hGp hpr_p q hqP).mpr h1'
  -- Helper: `MapProp` commutes with `S'.emb n k`.
  have hMapProp_emb : ∀ n k {p a u a' u' : ZFSet.{u}}
      (hp : p ∈ (S'.iters n).poset.P) (hpeq : p = ZFSet.pair a u)
      (hemb : apply (S'.emb n k).fn p = ZFSet.pair a' u')
      {G : Set ZFSet.{u}} (hG : IsGeneric (roPoset (S.iters (l + (n + k))).poset) G),
      let G_ln := projImage (roPoset (S.iters (l + n)).poset)
        (roProjGraph (S.emb (l + n) k)) G
      have hGln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln :=
        projImage_generic (RT.proj (l + n) k) (Nat.add_assoc l n k ▸ hG)
      MapProp n G_ln hGln (roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)))
        (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅)
        (if δ ∈ dom u then zfNat 1 else ∅) ↔
      MapProp (n + k) G hG (roElem (S.iters (n + k)).poset (ZFSet.pair a' (restrict u' δ)))
        (if δ ∈ dom u' then apply (C_map (n + k)) (apply u' δ) else ∅)
        (if δ ∈ dom u' then zfNat 1 else ∅) := by
    intro n k p a u a' u' hp hpeq hemb G hG G_ln hGln
    subst hpeq
    obtain ⟨ha, hu, hp0P⟩ := hwitness n hp
    obtain ⟨a₁, u₁, h1, h2, hdom⟩ := hemb_fst n k a ha u hu hp
    rw [hemb] at h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    have hp'P := hemb ▸ (S'.emb n k).apply_mem_P hp
    obtain ⟨_, hu', hp0'P⟩ := hwitness (n + k) hp'P
    obtain ⟨hGnk, _, _, _, _, hW_nk⟩ := hGn_spec (n + k) hG
    obtain ⟨hGn, _, _, _, _, hW_n⟩ := hGn_spec n hGln
    have hpr_Gn := hGn_proj n k hG
    have hqb_iff : RT.embed l n q₀ ∈ G_ln ↔ RT.embed l (n + k) q₀ ∈ G := by
      have hreq := RT.embed_add l n k q₀ hq₀
      have hpeq' := hproj_roEmbed (l + n) k (Nat.add_assoc l n k ▸ hG)
      change RT.embed l n q₀ ∈ projImage _ _ G ↔ _
      rw [hpeq', CompleteEmbedding.preimage, Set.mem_ofPred_eq]
      have hfn_eq : apply (roCompleteEmbed (S.emb (l + n) k)).fn (RT.embed l n q₀) =
          RT.embed l (n + k) q₀ := by
        rw [hreq, apply_roCompleteEmbed_bc (S.emb (l + n) k) (RT.embed_mem l n q₀ hq₀)]
        ext q
        rw [mem_roEmbedRaw_of_ro (S.emb (l + n) k) (RT.embed_mem l n q₀ hq₀)]
        change _ ↔ q ∈ roClose (S.iters ((l + n) + k)).poset _
        rw [mem_roClose]
        refine and_congr_right fun _ ↦ forall₂_congr fun r _ ↦ imp_congr_right fun _ ↦ ?_
        constructor
        · rintro ⟨p, hp, hc⟩
          have hpP := (mem_roCarrier.mp (RT.embed_mem l n q₀ hq₀)).2.1 hp
          exact ⟨apply (S.emb (l + n) k).fn p, ZFSet.mem_sep.mpr
            ⟨(S.emb (l + n) k).apply_mem_P hpP, p, hp,
             pair_apply_mem (isFunction_of_isFunc (S.emb (l + n) k).isFunc)
               ((dom_eq_of_isFunc (S.emb (l + n) k).isFunc).symm ▸ hpP)⟩, hc⟩
        · rintro ⟨y, hy, hc⟩
          obtain ⟨_, p, hp, hpe⟩ := ZFSet.mem_sep.mp hy
          exact ⟨p, hp, (apply_eq_of_mem (isFunction_of_isFunc (S.emb (l + n) k).isFunc) hpe) ▸ hc⟩
      rw [hfn_eq]
      exact ⟨And.right, fun h ↦ ⟨RT.embed_mem l n q₀ hq₀, h⟩⟩
    have hp0_iff : roElem (S.iters n).poset (ZFSet.pair a (restrict u δ)) ∈ GnOf n G_ln ↔
        roElem (S.iters (n + k)).poset (ZFSet.pair a' (restrict u' δ)) ∈ GnOf (n + k) G := by
      have hGnp := (roPreFilter_generic hGn).1
      have hGnkp := (roPreFilter_generic hGnk).1
      have hpre_eq : (S.emb n k).preimage (roPreFilter (S.iters (n + k)).poset (GnOf (n + k) G)) =
          roPreFilter (S.iters n).poset (GnOf n G_ln) := by
        rw [hpre_projImage n k hGnk, hpr_Gn]
      have h1 := roElem_mem_roFilter_iff (S.iters n).poset hGnp hp0P
      have h2' := roElem_mem_roFilter_iff (S.iters (n + k)).poset hGnkp hp0'P
      rw [(roPreFilter_generic hGn).2.1] at h1
      rw [(roPreFilter_generic hGnk).2.1] at h2'
      rw [h1, h2', ← hpre_eq]
      simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq, hp0P, true_and, h2]
    have htk_eq : takeFirst l n (val G_ln (iterZName S (l + n))) =
        takeFirst l (n + k) (val G (iterZName S (l + (n + k)))) := by
      have hGc' : IsGeneric (roPoset (S.iters ((l + n) + k)).poset) G := Nat.add_assoc l n k ▸ hG
      have h2' := RT.z_dropLast (l + n) k _ hGc'
      have hfn_c := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
        (iterZName_mem_tuples S ((l + n) + k) hGc')
      have hzc_eq : val G (iterZName S (l + (n + k))) = val G (iterZName S ((l + n) + k)) := by
        have aux : ∀ {a b : ℕ} (_ : a = b)
            (ha : IsGeneric (roPoset (S.iters a).poset) G)
            (hb : IsGeneric (roPoset (S.iters b).poset) G),
            val G (iterZName S a) = val G (iterZName S b) := by rintro _ _ rfl _ _; rfl
        exact aux (Nat.add_assoc l n k).symm hG hGc'
      exact func_ext
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
          (htake_mem (iterZName_mem_tuples S (l + n) hGln)))
        ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
          (htake_mem (iterZName_mem_tuples S (l + (n + k)) hG))) fun idx hi ↦ by
          obtain ⟨i, rfl⟩ := index_cases hi
          calc apply (takeFirst l n (val G_ln (iterZName S (l + n)))) (zfNat i.val)
              = apply (val G_ln (iterZName S (l + n))) (zfNat i.val) := tuple_apply _ i
            _ = apply (dropLast (l + n) (val G (iterZName S ((l + n) + k)))) (zfNat i.val) := by
                  rw [show val G_ln (iterZName S (l + n)) =
                    dropLast (l + n) (val G (iterZName S ((l + n) + k))) from h2'.symm]
            _ = apply (val G (iterZName S ((l + n) + k))) (zfNat i.val) :=
                  apply_dropLast hfn_c (index_mem ⟨i.val, by omega⟩)
            _ = apply (val G (iterZName S (l + (n + k)))) (zfNat i.val) := by
                  rw [hzc_eq]
            _ = apply (takeFirst l (n + k) (val G (iterZName S (l + (n + k))))) (zfNat i.val) :=
                  (tuple_apply (f := fun j : Fin l ↦
                    apply (val G (iterZName S (l + (n + k)))) (zfNat j.val)) i).symm
    have htail_iff : RT.embed l (n + k) q₀ ∈ G →
        ((if δ ∈ dom u then zfNat 1 else ∅) = ∅ ∨
          evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) hGln).carrier l
            (val (GnOf n G_ln) (if δ ∈ dom u then apply (C_map n) (apply u δ) else ∅))
            (takeFirst l n (val G_ln (iterZName S (l + n)))) ↔
        (if δ ∈ dom u' then zfNat 1 else ∅) = ∅ ∨
          evalCodeOn (M.extend (roPoset (S.iters (l + (n + k))).poset) hG).carrier l
            (val (GnOf (n + k) G) (if δ ∈ dom u' then apply (C_map (n + k)) (apply u' δ) else ∅))
            (takeFirst l (n + k) (val G (iterZName S (l + (n + k)))))) := fun _ ↦ by
      by_cases hδu : δ ∈ dom u
      · have hδu' : δ ∈ dom u' := hdom.mpr hδu
        simp only [hδu, hδu', ite_true, htk_eq]
        refine or_congr Iff.rfl ?_
        have he := valid_entry_mem hu hδu
        have he' := valid_entry_mem hu' hδu'
        obtain ⟨_, A₁, hA₁m, hA₁e, hA₁eq⟩ := hC_spec n (apply u δ) he (GnOf n G_ln) hGn
        obtain ⟨_, A₂, hA₂m, hA₂e, hA₂eq⟩ := hC_spec (n + k) (apply u' δ) he' (GnOf (n + k) G) hGnk
        have hve := hval_emb n k a ha u hu hp hδu a' u' hemb
          (roPreFilter (S.iters (n + k)).poset (GnOf (n + k) G)) (roPreFilter_generic hGnk).1
        have hpre_eq : (S.emb n k).preimage (roPreFilter (S.iters (n + k)).poset (GnOf (n + k) G)) =
            roPreFilter (S.iters n).poset (GnOf n G_ln) := by
          rw [hpre_projImage n k hGnk, hpr_Gn]
        rw [hpre_eq] at hve
        have hA_eq : A₁ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l) =
            A₂ ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier c.X (zfNat l) :=
              by
          rw [hA₁eq, hA₂eq, hve]
        have hW_n_nk : (M.extend (roPoset (S.iters n).poset) hGn).carrier ⊆
            (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier := by
          have aux : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
              (h1 : IsGeneric (roPoset (S.iters n).poset) H₁)
              (h2 : IsGeneric (roPoset (S.iters n).poset) H₂),
              (M.extend (roPoset (S.iters n).poset) h1).carrier =
              (M.extend (roPoset (S.iters n).poset) h2).carrier := by rintro _ _ rfl _ _; rfl
          exact fun x hx ↦ projImage_ext_sub (RT.proj n k) hGnk
            ((aux hpr_Gn.symm hGn (projImage_generic (RT.proj n k) hGnk)) ▸ hx)
        have hW_ln_lnk : (M.extend (roPoset (S.iters (l + n)).poset) hGln).carrier ⊆
            (M.extend (roPoset (S.iters (l + (n + k))).poset) hG).carrier := by
          have h1 := projImage_ext_sub (RT.proj (l + n) k)
            (by simpa [Nat.add_assoc] using hG :
              IsGeneric (roPoset (S.iters ((l + n) + k)).poset) G)
          exact fun x hx ↦ (ext_cast_eq S (Nat.add_assoc l n k) _ hG) ▸ h1 hx
        have htu_eq : tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l) =
            tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier c.X (zfNat l) := by
          have hXn : c.X ∈ (M.extend (roPoset (S.iters n).poset) hGn).carrier :=
            subset_genericExtension _ hGn.one_mem hXm
          ext t
          rw [mem_tuples hXn (zfNat_mem_omega l), mem_tuples (hW_n_nk hXn) (zfNat_mem_omega l)]
        have hC₁_m : val (GnOf n G_ln) (apply (C_map n) (apply u δ)) ∈
            (M.extend (roPoset (S.iters n).poset) hGn).carrier :=
          (Name.mk (apply_mem (hC_m n) (TransitiveModel.trans hEm he))
            (isName_iff.mpr fun _ hz ↦ by
              obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hC_sub_n n he hz)
              obtain ⟨_, hx⟩ := mem_dom.mp hc'
              obtain ⟨y, _, heq⟩ := mem_check.mp hx
              exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp heq).1 ▸
                isName_check (roPoset (S.iters n).poset).one_mem_P y⟩)).value hGn
        have hC₂_m : val (GnOf (n + k) G) (apply (C_map (n + k)) (apply u' δ)) ∈
            (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier :=
          (Name.mk (apply_mem (hC_m (n + k)) (TransitiveModel.trans hEm he'))
            (isName_iff.mpr fun _ hz ↦ by
              obtain ⟨c', hc', r, hr, rfl⟩ := ZFSet.mem_prod.mp (hC_sub_n (n + k) he' hz)
              obtain ⟨_, hx⟩ := mem_dom.mp hc'
              obtain ⟨y, _, heq⟩ := mem_check.mp hx
              exact ⟨c', r, rfl, hr, (ZFSet.pair_inj.mp heq).1 ▸
                isName_check (roPoset (S.iters (n + k)).poset).one_mem_P y⟩)).value hGnk
        have hA₁_sub : A₁ ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier
            c.X (zfNat l) ⊆
            A₂ ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier c.X (zfNat l) :=
          fun _ hz ↦ by rwa [← htu_eq, hA_eq] at hz
        have hA₂_sub : A₂ ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier
            c.X (zfNat l) ⊆
            A₁ ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier c.X (zfNat l) :=
          fun _ hz ↦ by rwa [← htu_eq, hA_eq]
        have himp_gen : ∀ (m : ℕ) {Gm : Set ZFSet.{u}}
            (hGm : IsGeneric (roPoset (S.iters (l + m)).poset) Gm)
            {C₁ C₂ B₁ B₂ : ZFSet.{u}},
            let hGmm := (hGn_spec m hGm).1
            C₁ ∈ (M.extend (roPoset (S.iters m).poset) hGmm).carrier →
            C₂ ∈ (M.extend (roPoset (S.iters m).poset) hGmm).carrier →
            HasEval (M.extend (roPoset (S.iters m).poset) hGmm).carrier
              (cantorRealsIn (M.extend (roPoset (S.iters m).poset) hGmm).carrier)
              (zfNat l) C₁ B₁ →
            HasEval (M.extend (roPoset (S.iters m).poset) hGmm).carrier
              (cantorRealsIn (M.extend (roPoset (S.iters m).poset) hGmm).carrier)
              (zfNat l) C₂ B₂ →
            B₁ ∩ tuples (M.extend (roPoset (S.iters m).poset) hGmm).carrier c.X (zfNat l) ⊆
              B₂ ∩ tuples (M.extend (roPoset (S.iters m).poset) hGmm).carrier c.X (zfNat l) →
            evalCodeOn (M.extend (roPoset (S.iters (l + m)).poset) hGm).carrier l C₁
              (takeFirst l m (val Gm (iterZName S (l + m)))) →
            evalCodeOn (M.extend (roPoset (S.iters (l + m)).poset) hGm).carrier l C₂
              (takeFirst l m (val Gm (iterZName S (l + m)))) := by
          intro m Gm hGm C₁ C₂ B₁ B₂ hGmm h1m h2m h1e h2e hsb hev
          have hG₀_m := hG0_gen m hGm
          obtain ⟨_, hpr_m, hz_m, hiff_m, _, hWm_l⟩ := hGn_spec m hGm
          cases m with
          | zero =>
            have hpe0m : HasPosExt (M.extend (roPoset (S.iters 0).poset) hG₀_m).carrier c.X :=
              (by intro V₁ V₂ _ _ h; subst h; exact id :
                ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
                  HasPosExt V₁ c.X → HasPosExt V₂ c.X) (roPreFilter_generic hG₀_m).2.2
                (hpe _ (roPreFilter_generic hG₀_m).1)
            exact code_imp_of_sub_zero R hG₀_m hGm rfl h1m h2m h1e h2e hsb hev
          | succ m₀ =>
            let m' := m₀ + 1; have hmp : 0 < m' := Nat.succ_pos m₀
            have hpe0m : HasPosExt (M.extend (roPoset (S.iters 0).poset) hG₀_m).carrier c.X :=
              (by intro V₁ V₂ _ _ h; subst h; exact id :
                ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
                  HasPosExt V₁ c.X → HasPosExt V₂ c.X) (roPreFilter_generic hG₀_m).2.2
                (hpe _ (roPreFilter_generic hG₀_m).1)
            obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn m' hmp hG₀_m
            exact code_imp_of_sub_padLeft R hl hG₀_m hGm rfl hpe0m hfm hff
              (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m' hmp _ hG₀_m).1 q hq)
              (fun G₁ hG₁ hpr q hq ↦ by rw [hfe q hq]; exact
                (hσr_spec m' hmp _ hG₀_m).2 G₁ hG₁ hpr q hq)
              hGmm hpr_m (hz_m hmp)
              (fun q hq ↦ by rw [hfe q hq]; exact hiff_m hmp q hq)
              h1m h2m h1e h2e hsb hWm_l hev
        have : TransitiveModel (genericExtension s.middle.carrier (roPoset (S.iters n).poset).P
            (GnOf n G_ln)) := (M.extend (roPoset (S.iters n).poset) hGn).model
        have : TransitiveModel (genericExtension s.middle.carrier (roPoset (S.iters
          (n + k)).poset).P
            (GnOf (n + k) G)) := (M.extend (roPoset (S.iters (n + k)).poset) hGnk).model
        obtain ⟨A₁_nk, hA₁_nkm, hA₁_nk⟩ := hasEval_cantor_lift hW_n_nk hC₁_m hA₁e
        have hA₁_nk_eq : A₁_nk ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier
            c.X (zfNat l) =
            A₁ ∩ tuples (M.extend (roPoset (S.iters n).poset) hGn).carrier c.X (zfNat l) := by
          rw [← htu_eq]; ext t; rw [ZFSet.mem_inter, ZFSet.mem_inter]
          refine and_congr_left fun ht ↦ ?_
          have htc := tuples_sub_cantor (subset_genericExtension _ hGn.one_mem hXm)
            (hXsub.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hGn.one_mem)))
            _ (zfNat_mem_omega l) ht
          rw [← evalCodeOn_iff_of_hasEval hA₁_nk, ← evalCodeOn_iff_of_hasEval hA₁e]
          exact (evalCodeOn_abs hW_n_nk htc ⟨A₁, hA₁m, hA₁e⟩ ⟨A₁_nk, hA₁_nkm, hA₁_nk⟩).symm
        have hA₁_sub' : A₁_nk ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier
            c.X (zfNat l) ⊆
            A₂ ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier c.X (zfNat l) :=
          by rw [hA₁_nk_eq, htu_eq]; exact hA₁_sub
        have hA₂_sub' : A₂ ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier
            c.X (zfNat l) ⊆
            A₁_nk ∩ tuples (M.extend (roPoset (S.iters (n + k)).poset) hGnk).carrier c.X
              (zfNat l) :=
          by rw [hA₁_nk_eq, htu_eq]; exact hA₂_sub
        have hzt_ln : takeFirst l (n + k) (val G (iterZName S (l + (n + k)))) ∈
            tuples (M.extend (roPoset (S.iters (l + n)).poset) hGln).carrier
              (cantorRealsIn (M.extend (roPoset (S.iters (l + n)).poset) hGln).carrier)
              (zfNat l) := by
          rw [← htk_eq]; exact htake_mem (iterZName_mem_tuples S (l + n) hGln)
        have hA₁_ln := hasEval_cantor_lift hW_n hC₁_m hA₁e
        have hA₁_lnk := hasEval_cantor_lift (hW_n_nk.trans hW_nk) hC₁_m hA₁e
        constructor
        · intro h1
          have h1' : evalCodeOn (M.extend (roPoset (S.iters (l + (n + k))).poset) hG).carrier l
              (val (GnOf n G_ln) (apply (C_map n) (apply u δ)))
              (takeFirst l (n + k) (val G (iterZName S (l + (n + k))))) :=
            (evalCodeOn_abs hW_ln_lnk hzt_ln hA₁_ln hA₁_lnk).mp h1
          exact himp_gen (n + k) hG (hW_n_nk hC₁_m) hC₂_m hA₁_nk hA₂e hA₁_sub' h1'
        · intro h2
          have h1' := himp_gen (n + k) hG hC₂_m (hW_n_nk hC₁_m) hA₂e hA₁_nk hA₂_sub' h2
          exact (evalCodeOn_abs hW_ln_lnk hzt_ln hA₁_ln hA₁_lnk).mpr h1'
      · have hδu' : δ ∉ dom u' := mt hdom.mp hδu
        simp [hδu, hδu']
    exact ⟨fun ⟨hqb, hp0, hd⟩ ↦ ⟨hqb_iff.mp hqb, hp0_iff.mp hp0,
        (htail_iff (hqb_iff.mp hqb)).mp hd⟩,
      fun ⟨hqb, hp0, hd⟩ ↦ ⟨hqb_iff.mpr hqb, hp0_iff.mpr hp0,
        (htail_iff hqb).mpr hd⟩⟩
  have hden : ∀ n, ∀ B_c ∈ (roPoset (Ts.order n)).P,
      ∃ p ∈ (S'.iters n).poset.P, (roPoset (Ts.order n)).Le (apply (f n) p) B_c := by
    intro n B_c hB
    obtain ⟨r₀, hr₀B⟩ := ro_nonempty hB
    have hr₀_b := (hmem_bp (RT.embed_mem l n q₀ hq₀)).mp ((mem_roCarrier.mp hB).2.1 hr₀B)
    obtain ⟨G_ln, hG_ln, hr₀G⟩ := exists_generic M (roPoset (S.iters (l + n)).poset) hr₀_b.1
    have hqbG := hG_ln.upward hr₀G (RT.embed_mem l n q₀ hq₀) hr₀_b.2
    obtain ⟨hGn, hpr_n, hz_n_eq, hGn_iff, _, hWₙ_ln⟩ := hGn_spec n hG_ln
    have hG₀ := hG0_gen n hG_ln
    obtain ⟨hGnp, hWnp⟩ := roPreFilter_generic hGn
    obtain ⟨hG0p, hW0p⟩ := roPreFilter_generic hG₀
    obtain ⟨σ_ln, hσln_m, hσln_n, hσln_spec⟩ := exists_read_tab_name R (by omega : 0 < l + n)
    have hr₀M : r₀ ∈ M.carrier :=
      TransitiveModel.trans (roPoset (S.iters (l + n)).poset).P_mem hr₀_b.1
    let C_r0_nm := readSliceName (roPoset (S.iters 0).poset) σ_ln r₀ (l + n)
    have hCr0_nmm : C_r0_nm ∈ M.carrier :=
      readSliceName_mem (roPoset (S.iters 0).poset) hσln_m hr₀M (l + n)
    have hCr0_nmn : IsName (roPoset (S.iters 0).poset).P C_r0_nm :=
      readSliceName_isName (roPoset (S.iters 0).poset) σ_ln r₀ (l + n)
    let C_r0 := readSlice (val (G0Of n G_ln) σ_ln) r₀ (l + n)
    let W₀ := (M.extend (roPoset (S.iters 0).poset) hG₀).carrier
    let Wₙ := (M.extend (roPoset (S.iters n).poset) hGn).carrier
    let W_ln := (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).carrier
    let : TransitiveModel W₀ := (M.extend (roPoset (S.iters 0).poset) hG₀).model
    let : TransitiveModel Wₙ := (M.extend (roPoset (S.iters n).poset) hGn).model
    let : TransitiveModel W_ln := (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).model
    have : TransitiveModel (genericExtension s.middle.carrier (roPoset (S.iters 0).poset).P
        (G0Of n G_ln)) := (M.extend (roPoset (S.iters 0).poset) hG₀).model
    have : TransitiveModel (genericExtension s.middle.carrier (roPoset (S.iters n).poset).P
        (GnOf n G_ln)) := (M.extend (roPoset (S.iters n).poset) hGn).model
    have : TransitiveModel (genericExtension s.middle.carrier (roPoset (S.iters (l + n)).poset).P
        G_ln) := (M.extend (roPoset (S.iters (l + n)).poset) hG_ln).model
    have : TransitiveModel (genericExtension s.middle.carrier (normPoset (S.iters n).poset).P
        (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))) :=
      (M.extend (normPoset (S.iters n).poset)
        (normFilter_generic (roPreFilter_generic hGn).1)).model
    have hW₀_n : W₀ ⊆ Wₙ := ext_sub_of_proj0 R hG₀ hGn hpr_n
    have hW₀_ln : W₀ ⊆ W_ln := ext_sub_of_proj0 R hG₀ hG_ln rfl
    have hC_r0_m : C_r0 ∈ W₀ := by
      change readSlice (val (G0Of n G_ln) σ_ln) r₀ (l + n) ∈ W₀
      rw [← val_readSliceName (roPoset (S.iters 0).poset) hσln_m hσln_n hr₀M (l + n) hG₀]
      exact (Name.mk hCr0_nmm hCr0_nmn).value hG₀
    obtain ⟨A_r0, hAr0_m, hAr0_ev⟩ := (hσln_spec _ hG₀).1 r₀ hr₀_b.1
    have hAr0_hit : evalCodeOn W_ln (l + n) C_r0 (val G_ln (iterZName S (l + n))) :=
      ((hσln_spec _ hG₀).2 G_ln hG_ln rfl r₀ hr₀_b.1).mp hr₀G
    have hEqW : (M.extend (normPoset (S.iters n).poset) (normFilter_generic hGnp)).carrier = Wₙ :=
      (genericExtension_normFilter_eq hGnp).trans hWnp.2
    have hEq0 : (M.extend (normPoset (S.iters 0).poset) (normFilter_generic hG0p)).carrier = W₀ :=
      (genericExtension_normFilter_eq hG0p).trans hW0p.2
    obtain ⟨_, -, A_B, hAB_m0, hAB_ev0, hAB_eq0⟩ :=
      hCB.2 (roPreFilter (S.iters 0).poset (G0Of n G_ln)) hG0p
    have hCB_m0 : val (normFilter (S.iters 0).poset
        (roPreFilter (S.iters 0).poset (G0Of n G_ln))) C_B ∈ W₀ :=
      hEq0 ▸ (hCB.2 _ hG0p).1
    have hAB_evW0 : HasEval W₀ (cantorRealsIn W₀) (zfNat l)
        (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset (G0Of n G_ln))) C_B)
        A_B := by
      have hc : ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂]
          (_ : V₁ = V₂) {C A}, HasEval V₁ (cantorRealsIn V₁) (zfNat l) C A →
          HasEval V₂ (cantorRealsIn V₂) (zfNat l) C A := by intro _ _ _ _ h; subst h; exact id
      exact hc hEq0 hAB_ev0
    obtain ⟨A_Bn, -, hAB_evWn⟩ := hasEval_cantor_lift hW₀_n hCB_m0 hAB_evW0
    have hBn_eq : val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln)))
        (B n) = A_Bn ∩ tuples Wₙ c.X (zfNat l) := by
      have hpre0 : (S.emb 0 n).preimage (roPreFilter (S.iters n).poset (GnOf n G_ln)) =
          roPreFilter (S.iters 0).poset (G0Of n G_ln) := by
        have hGn_c : IsGeneric (roPoset (S.iters (0 + n)).poset) (GnOf n G_ln) := by
          rwa [Nat.zero_add]
        have hrf_eq : ∀ {a b : ℕ} (_ : a = b) (H : Set ZFSet.{u}),
            roPreFilter (S.iters a).poset H = roPreFilter (S.iters b).poset H := by
          rintro _ _ rfl _; rfl
        have h := roProjImage_eq_roFilter_preimage (S.emb 0 n) hGn_c
        have h1 := congrArg (roPreFilter (S.iters 0).poset) h
        rw [roPreFilter_roFilter_eq ((S.emb 0 n).preimage_isGeneric
          (roPreFilter_generic hGn_c).1)] at h1
        rw [hrf_eq (Nat.zero_add n).symm]
        exact h1.symm.trans (congrArg (roPreFilter (S.iters 0).poset) hpr_n)
      ext t; rw [ZFSet.mem_inter]; constructor
      · intro ht
        have htt : t ∈ tuples Wₙ c.X (zfNat l) := by
          have h1 := borel_sub
            (subset_genericExtension _ (normFilter_generic hGnp).one_mem hXm)
            (subset_genericExtension _ (normFilter_generic hGnp).one_mem hlm)
            (mem_positives.mp ((tbl n).cone.pos _ (normFilter_generic hGnp))).1 ht
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
              t ∈ tuples V₁ c.X (zfNat l) → t ∈ tuples V₂ c.X (zfNat l)) hEqW h1
        have hev := (hB_eval n _ hGnp t (by
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
              t ∈ tuples V₁ c.X (zfNat l) → t ∈ tuples V₂ c.X (zfNat l))
            (genericExtension_normFilter_eq hGnp ▸ hEqW.symm) htt)).mp ht
        rw [hpre0] at hev
        exact ⟨(evalCodeOn_iff_of_hasEval hAB_evWn).mp ((by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {C},
            evalCodeOn V₁ l C t → evalCodeOn V₂ l C t) (hWnp.2) hev), htt⟩
      · rintro ⟨htA, htt⟩
        have hev : evalCodeOn (M.extend (S.iters n).poset hGnp).carrier l
            (val (normFilter (S.iters 0).poset
              ((S.emb 0 n).preimage (roPreFilter (S.iters n).poset (GnOf n G_ln)))) C_B)
            t := by
          rw [hpre0]
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂) {C},
              evalCodeOn V₁ l C t → evalCodeOn V₂ l C t) hWnp.2.symm
            ((evalCodeOn_iff_of_hasEval hAB_evWn).mpr htA)
        exact (hB_eval n _ hGnp t (by
          exact (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
              t ∈ tuples V₁ c.X (zfNat l) → t ∈ tuples V₂ c.X (zfNat l))
            hWnp.2.symm htt)).mpr hev
    have hevB_ln : evalCodeOn W_ln l
        (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset (G0Of n G_ln))) C_B)
        (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
      have hcc := coneCond_embed_mem_roFilter_iff S hCB hq₀ (n := n) (roPreFilter_generic hG_ln).1
      have hpre0 : (S.emb 0 (l + n)).preimage (roPreFilter (S.iters (l + n)).poset G_ln) =
          roPreFilter (S.iters 0).poset (G0Of n G_ln) := by
        have hGln_c : IsGeneric (roPoset (S.iters (0 + (l + n))).poset) G_ln := by
          rwa [Nat.zero_add]
        have hrf_eq : ∀ {a b : ℕ} (_ : a = b) (H : Set ZFSet.{u}),
            roPreFilter (S.iters a).poset H = roPreFilter (S.iters b).poset H := by
          rintro _ _ rfl _; rfl
        have h := roProjImage_eq_roFilter_preimage (S.emb 0 (l + n)) hGln_c
        have h1 := congrArg (roPreFilter (S.iters 0).poset) h
        rw [roPreFilter_roFilter_eq ((S.emb 0 (l + n)).preimage_isGeneric
          (roPreFilter_generic hGln_c).1)] at h1
        rw [hrf_eq (Nat.zero_add (l + n)).symm]
        exact h1.symm
      rw [hpre0] at hcc
      have h1 := hcc.mp (by rw [(roPreFilter_generic hG_ln).2.1, hroEmbed_q0 n]; exact hqbG)
      rw [(roPreFilter_generic hG_ln).2.1] at h1
      have hcast_ev : ∀ {H₁ H₂ : Set ZFSet.{u}} (_ : H₁ = H₂)
          (a : IsGeneric (roPoset (S.iters (l + n)).poset) H₁)
          (b : IsGeneric (roPoset (S.iters (l + n)).poset) H₂) {C t},
          evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) a).carrier l C t →
          evalCodeOn (M.extend (roPoset (S.iters (l + n)).poset) b).carrier l C t := by
        rintro _ _ rfl _ _ _ _ h; exact h
      exact hcast_ev (roPreFilter_generic hG_ln).2.1 _ hG_ln h1
    have hpe₀' : HasPosExt W₀ c.X :=
      (by intro V₁ V₂ _ _ h; subst h; exact id :
        ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
          HasPosExt V₁ c.X → HasPosExt V₂ c.X)
        (roPreFilter_generic hG₀).2.2 (hpe _ hG0p)
    obtain ⟨C_fib0, A_fib0, hCfib0_m, hAfib0_m, hAfib0_ev, hpos_int, hfib0_iff, hhit_fib0⟩ :
        ∃ C_fib0 A_fib0, C_fib0 ∈ Wₙ ∧ A_fib0 ∈ Wₙ ∧
        HasEval Wₙ (cantorRealsIn Wₙ) (zfNat l) C_fib0 A_fib0 ∧
        Positive Wₙ c.X (zfNat l) ((A_fib0 ∩ tuples Wₙ c.X (zfNat l)) ∩
          val (normFilter (S.iters n).poset (roPreFilter (S.iters n).poset (GnOf n G_ln))) (B n)) ∧
        (∀ u ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat l),
          evalCodeOn Wₙ l C_fib0 u ↔ evalCodeOn Wₙ (l + n) C_r0
            (concatTuple l n u (dropFirst l n (val G_ln (iterZName S (l + n)))))) ∧
        evalCodeOn W_ln l C_fib0 (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
      cases n with
      | zero =>
        have hz_tk : takeFirst l 0 (val G_ln (iterZName S (l + 0))) =
            val G_ln (iterZName S (l + 0)) := func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
            (htake_mem (iterZName_mem_tuples S (l + 0) hG_ln)))
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
            (iterZName_mem_tuples S (l + 0) hG_ln))
          fun idx hi ↦ by
            obtain ⟨i, rfl⟩ := index_cases hi
            exact tuple_apply _ i
        refine ⟨C_r0, A_r0, hC_r0_m, hAr0_m, hAr0_ev,
          by
            rw [hBn_eq]
            have hAr0_hit' : evalCodeOn W_ln l C_r0 (val G_ln (iterZName S (l + 0))) := by
              change evalCodeOn W_ln (l + 0) C_r0 (val G_ln (iterZName S (l + 0))); exact hAr0_hit
            have hAB_eq_0 : A_Bn = A_B := HasEval.unique hAB_evWn hAB_evW0
            rw [hAB_eq_0]
            exact pos_inter_of_both_eval_zero R hG₀ hG_ln rfl hC_r0_m hCB_m0
              hAr0_ev hAB_evW0 (hz_tk.symm ▸ hAr0_hit') (hz_tk ▸ hevB_ln),
          fun u hut ↦ by
            have hd0 : dropFirst l 0 (val G_ln (iterZName S (l + 0))) ∈
                tuples Wₙ (cantorRealsIn Wₙ) (zfNat 0) := by
              have h := dropFirst_mem_tuples cantorRealsIn_mem
                (iterZName_mem_tuples S (l + 0) hG_ln)
              have he0 : dropFirst l 0 (val G_ln (iterZName S (l + 0))) = ∅ :=
                ZFSet.ext fun w ↦ ⟨fun hw ↦ by
                  obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp
                    (((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp h).1 hw)
                  exact (ZFSet.notMem_empty _ hi).elim,
                  fun hw ↦ (ZFSet.notMem_empty _ hw).elim⟩
              rw [he0]
              exact (mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mpr
                ⟨ZFSet.empty_subset _, fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim⟩
            have hct : concatTuple l 0 u (dropFirst l 0 (val G_ln (iterZName S (l + 0)))) = u :=
              func_ext
                ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + 0))).mp
                  (concatTuple_mem_tuples cantorRealsIn_mem hut hd0))
                ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hut)
                fun idx hi ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hi
                  exact apply_concatTuple_lt' i.isLt
            rw [hct]; exact Iff.rfl,
          by
            have hAr0_hit' : evalCodeOn W_ln l C_r0 (val G_ln (iterZName S (l + 0))) := by
              change evalCodeOn W_ln (l + 0) C_r0 (val G_ln (iterZName S (l + 0))); exact hAr0_hit
            rwa [hz_tk]⟩
      | succ k =>
        let m := k + 1; have hmp : 0 < m := Nat.succ_pos k
        obtain ⟨_, -, hAr0_evn⟩ := hasEval_cantor_lift hW₀_n hC_r0_m hAr0_ev
        have hz_m : dropFirst l m (val G_ln (iterZName S (l + m))) ∈
            tuples Wₙ (cantorRealsIn Wₙ) (zfNat m) := by
          rw [← hz_n_eq hmp]; exact iterZName_mem_tuples S m hGn
        obtain ⟨C_fib, hCfib_m, _, ⟨A_fib_full, hAff_m, hAff_ev⟩, hfib_iff⟩ :=
          exists_substConstTailCode hl (hW₀_n hC_r0_m) hAr0_evn hz_m
        have hhit_fib : evalCodeOn W_ln l C_fib
            (takeFirst l m (val G_ln (iterZName S (l + m)))) := by
          refine (hfib_iff W_ln hWₙ_ln _ (htake_mem
            (iterZName_mem_tuples S (l + m) hG_ln))).mpr ?_
          rwa [concatTuple_takeFirst_dropFirst cantorRealsIn_mem
            (iterZName_mem_tuples S (l + m) hG_ln)]
        obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn m hmp hG₀
        exact ⟨C_fib, A_fib_full, hCfib_m, hAff_m, hAff_ev,
          by
            rw [hBn_eq]
            exact pos_inter_of_both_eval_padLeft R hl hG₀ hG_ln rfl
              hpe₀' hfm hff
              (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hmp _ hG₀).1 q hq)
              (fun G₁ hG₁ hpr q hq ↦ by rw [hfe q hq]; exact
                (hσr_spec m hmp _ hG₀).2 G₁ hG₁ hpr q hq)
              hGn hpr_n (hz_n_eq hmp)
              (fun q hq ↦ by rw [hfe q hq]; exact hGn_iff hmp q hq)
              hCfib_m (hW₀_n hCB_m0) hAff_ev hAB_evWn hWₙ_ln hhit_fib hevB_ln,
          hfib_iff Wₙ (fun _ h ↦ h), hhit_fib⟩
    let A_fib := A_fib0 ∩ tuples Wₙ c.X (zfNat l)
    have hAfib_b : A_fib ∈ borel Wₙ c.X (zfNat l) :=
      HasEval.borel (subset_genericExtension _ hGn.one_mem hXm)
        (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
        (hasEval_trace (subset_genericExtension _ hGn.one_mem hXm)
          (hXsub.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hGn.one_mem)))
          hAfib0_ev)
    have hAfib_sub : ∀ u ∈ A_fib, evalCodeOn Wₙ (l + n) C_r0
        (concatTuple l n u (dropFirst l n (val G_ln (iterZName S (l + n))))) := fun u hu ↦ by
      have hut := tuples_sub_cantor (subset_genericExtension _ hGn.one_mem hXm)
        (hXsub.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hGn.one_mem)))
        _ (zfNat_mem_omega l) (ZFSet.mem_inter.mp hu).2
      exact (hfib0_iff u hut).mp ((evalCodeOn_iff_of_hasEval hAfib0_ev).mpr
        (ZFSet.mem_inter.mp hu).1)
    let A_int := A_fib ∩ val (normFilter (S.iters n).poset
      (roPreFilter (S.iters n).poset (GnOf n G_ln))) (B n)
    have hAint_P : A_int ∈ ((tbl n).cone.poset (normFilter_generic hGnp)).P :=
      mem_restrictBelow.mpr ⟨mem_positives.mpr ⟨CaptureStart.borel_inter
        (subset_genericExtension _ (normFilter_generic hGnp).one_mem hXm)
        (subset_genericExtension _ (normFilter_generic hGnp).one_mem hlm)
        ((by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            A_fib ∈ borel V₁ c.X (zfNat l) → A_fib ∈ borel V₂ c.X (zfNat l)) hEqW.symm hAfib_b)
        (mem_positives.mp ((tbl n).cone.pos _ (normFilter_generic hGnp))).1,
        (by intro V₁ V₂ _ _ h; subst h; exact id :
          ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
            Positive V₁ c.X (zfNat l) A_int → Positive V₂ c.X (zfNat l) A_int) hEqW.symm hpos_int⟩,
        fun _ hz ↦ (ZFSet.mem_inter.mp hz).2⟩
    obtain ⟨e, he_m, he_eq⟩ := (tbl n).entry _ (normFilter_generic hGnp) A_int hAint_P
    -- Build sentence asserting `∀ u ∈ τ_e, ∃ t, IsConcatIn u l z_n t ∧ IsPointwiseEvalRel C_r0
      -- (l+n) t 1`.
    let ψ_ev := uniform_isPointwiseEvalRel.{u}.choose
    have hψ_ev := uniform_isPointwiseEvalRel.{u}.choose_spec
    let hp_mem : ∀ a b f : ℕ, Forcing.PureDelta0.{u} fun ρ ↦ ZFSet.pair (ρ a) (ρ b) ∈ ρ f :=
      fun a b f ↦ (Forcing.PureDelta0.bex f (Forcing.PureDelta0.isPair (a + 1) (b + 1) 0)).of_iff
        fun ρ ↦ ⟨fun ⟨_, hp, he⟩ ↦ (he : _ = ZFSet.pair (ρ a) (ρ b)) ▸ hp,
          fun hp ↦ ⟨_, hp, rfl⟩⟩
    let hci_d0 : Forcing.PureDelta0.{u} fun ρ ↦
        IsConcatIn (ρ 1) (ρ 4) (ρ 3) (ρ 0) ∧
        (∀ p ∈ ρ 0, p ∈ ρ 1 ∨ ∃ q ∈ ρ 3, ∃ r ∈ ρ 4, ∃ i j y,
          q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y) :=
      (((Forcing.PureDelta0.ball 1 (Forcing.PureDelta0.mem 0 1)).and
        (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.ball 5 (Forcing.PureDelta0.ball 1
          (Forcing.PureDelta0.ball 0 (Forcing.PureDelta0.ball 3 (Forcing.PureDelta0.ball 0
            (Forcing.PureDelta0.ball 4 (Forcing.PureDelta0.ball 0
              (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 4 2 7)
                (Forcing.PureDelta0.imp (Forcing.PureDelta0.isPair 4 0 6)
                  (hp_mem 2 0 8)))))))))))).and
        (Forcing.PureDelta0.ball 0 ((Forcing.PureDelta0.mem 0 2).or
          (Forcing.PureDelta0.bex 4 (Forcing.PureDelta0.bex 6 (Forcing.PureDelta0.bex 1
            (Forcing.PureDelta0.bex 0 (Forcing.PureDelta0.bex 3 (Forcing.PureDelta0.bex 0
              (Forcing.PureDelta0.bex 4 (Forcing.PureDelta0.bex 0
                ((Forcing.PureDelta0.isPair 4 2 7).and
                  ((Forcing.PureDelta0.isPair 4 0 6).and
                    (Forcing.PureDelta0.isPair 2 0 8)))))))))))))).of_iff fun ρ ↦ by
        simp only [envCons]
        have hpair_mem : ∀ a b : ZFSet.{u}, ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := fun a b ↦ by
          unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        have hl_mem : ∀ a b : ZFSet.{u}, a ∈ ({a, b} : ZFSet.{u}) := fun a b ↦
          ZFSet.mem_insert _ _
        have hr_mem : ∀ a b : ZFSet.{u}, b ∈ ({a, b} : ZFSet.{u}) := fun a b ↦
          ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
        refine and_congr (and_congr_right fun _ ↦ ⟨fun h q hq r hr i j y hq' hr' ↦ ?_,
          fun h q hq r hr _ _ i _ _ _ j _ _ _ y _ hq' hr' ↦ h q hq r hr i j y hq' hr'⟩)
          ⟨fun h p hp ↦ ?_, fun h p hp ↦ ?_⟩
        · exact h q hq r hr {i, j} (hq' ▸ hpair_mem i j) i (hl_mem i j)
            {i, j} (hq' ▸ hpair_mem i j) j (hr_mem i j)
            {i, y} (hr' ▸ hpair_mem i y) y (hr_mem i y) hq' hr'
        · rcases h p hp with hpu | ⟨q, hq, r, hr, _, _, i, _, _, _, j, _, _, _, y, _, hq', hr', hp'⟩
          · exact .inl hpu
          · exact .inr ⟨q, hq, r, hr, i, j, y, hq', hr', hp'⟩
        · rcases h p hp with hpu | ⟨q, hq, r, hr, i, j, y, hq', hr', hp'⟩
          · exact .inl hpu
          · exact .inr ⟨q, hq, r, hr, {i, j}, hq' ▸ hpair_mem i j, i, hl_mem i j,
              {i, j}, hq' ▸ hpair_mem i j, j, hr_mem i j,
              {i, y}, hr' ▸ hpair_mem i y, y, hr_mem i y, hq', hr', hp'⟩
    let ψ_ci := hci_d0.exists_formula.choose
    have hψ_ci := hci_d0.exists_formula.choose_spec
    let φ_sub : ZFFormula :=
      ZFFormula.all (ZFFormula.imp (ZFFormula.mem 0 1)
        (ZFFormula.ex (ZFFormula.and ψ_ci
          (ψ_ev.reindex fun | 0 => 5 | 1 => 6 | 2 => 0 | _ => 7))))
    let Rₙ := roPoset (S.iters n).poset
    let σ_Cr0 := (roCompleteEmbed (S.emb 0 n)).mapName C_r0_nm
    have hσCr0_m : σ_Cr0 ∈ M.carrier := (roCompleteEmbed (S.emb 0 n)).mapName_mem hCr0_nmm
    have hσCr0_n : IsName Rₙ.P σ_Cr0 := by
      have := (roCompleteEmbed (S.emb 0 n)).isName_mapName hCr0_nmn
      simpa [Nat.zero_add] using this
    let subL := [apply (τ_map n) e, check Rₙ.one (shiftIdxMap.{u} l n), iterZName S n, σ_Cr0,
      check Rₙ.one (zfNat (l + n)), check Rₙ.one (zfNat 1)]
    have hsubL_m : ∀ i, envOfList subL i ∈ M.carrier :=
      envOfList_forall (empty_mem M.carrier) fun w hw ↦ by
        simp only [subL, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl
        · exact apply_mem (hτ_m n) (TransitiveModel.trans hEm he_m)
        · exact check_mem Rₙ.one_mem (shiftIdxMap_mem l n)
        · exact (iterZName_isName S n).mem
        · exact hσCr0_m
        · exact check_mem Rₙ.one_mem (TransitiveModel.trans hωm (zfNat_mem_omega (l + n)))
        · exact check_mem Rₙ.one_mem h1m
    have hsubL_n : ∀ i, IsName Rₙ.P (envOfList subL i) :=
      envOfList_forall (isName_empty _) fun w hw ↦ by
        simp only [subL, List.mem_cons, List.not_mem_nil, or_false] at hw
        rcases hw with rfl | rfl | rfl | rfl | rfl | rfl
        · exact (hτ_spec n e he_m).1
        · exact isName_check Rₙ.one_mem_P _
        · exact (iterZName_isName S n).isName
        · exact hσCr0_n
        · exact isName_check Rₙ.one_mem_P _
        · exact isName_check Rₙ.one_mem_P _
    have hconcat_eq : ∀ {W : Set ZFSet.{u}} [TransitiveModel W] {u z t : ZFSet.{u}},
        u ∈ tuples W (cantorRealsIn W) (zfNat l) →
        z ∈ tuples W (cantorRealsIn W) (zfNat n) →
        (IsConcatIn u z (shiftIdxMap.{u} l n) t ∧
          (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ shiftIdxMap.{u} l n, ∃ r ∈ z, ∃ i j y,
            q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y)) →
        t = concatTuple l n u z := fun {W} _ {u z t} hu hz ⟨⟨h1, h2⟩, h3⟩ ↦ by
      have huf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hu
      have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz
      have hcf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp
        (concatTuple_mem_tuples cantorRealsIn_mem hu hz)
      ext p; constructor
      · intro hp
        rcases h3 p hp with hpu | ⟨q, hq, r, hr, i, j, y, hq', hr', hp'⟩
        · obtain ⟨k, hk, y, -, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hpu)
          obtain ⟨i, rfl⟩ := index_cases ((dom_eq_of_isFunc huf) ▸ (mem_dom.mpr ⟨y, hpu⟩))
          have hy_eq := apply_eq_of_mem (isFunction_of_isFunc huf) hpu
          have hce : apply (concatTuple l n u z) (zfNat i.val) = y := by
            rw [apply_concatTuple_lt' i.isLt, ← hy_eq]
          exact hce ▸ pair_apply_mem (isFunction_of_isFunc hcf)
            ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_iff.mpr (by omega))
        · subst hq' hr' hp'
          obtain ⟨a, rfl, rfl⟩ := mem_shiftIdxMap.mp hq
          have hy_eq := apply_eq_of_mem (isFunction_of_isFunc hzf) hr
          have hce : apply (concatTuple l n u z) (zfNat (l + a.val)) = y := by
            rw [apply_concatTuple_add' a.isLt, ← hy_eq]
          exact hce ▸ pair_apply_mem (isFunction_of_isFunc hcf)
            ((dom_eq_of_isFunc hcf).symm ▸ zfNat_mem_iff.mpr (by omega))
      · intro hp
        obtain ⟨k, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hcf.1 hp)
        have hk_lt : ∃ i < l + n, k = zfNat i := by
          have := mem_dom.mpr ⟨y, hp⟩
          rw [dom_eq_of_isFunc hcf] at this
          obtain ⟨i, rfl⟩ := index_cases this
          exact ⟨i.val, i.isLt, rfl⟩
        obtain ⟨i, hi, rfl⟩ := hk_lt
        have hy_eq := apply_eq_of_mem (isFunction_of_isFunc hcf) hp
        by_cases hlt : i < l
        · rw [apply_concatTuple_lt' hlt] at hy_eq
          exact h1 _ (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc huf)
            ((dom_eq_of_isFunc huf).symm ▸ zfNat_mem_iff.mpr hlt))
        · have hj : i - l < n := by omega
          have hce := apply_concatTuple_add' (l := l) (n := n) (z_l := u) (v := z) hj
          rw [show l + (i - l) = i by omega] at hce
          rw [hce] at hy_eq
          exact h2 _ (mem_shiftIdxMap.mpr ⟨⟨i - l, hj⟩, rfl,
            congrArg zfNat (by change i = l + (i - l); omega)⟩)
            _ (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc hzf)
              ((dom_eq_of_isFunc hzf).symm ▸ zfNat_mem_iff.mpr hj))
            _ _ _ rfl rfl
    have hsub_real : ∀ {G : Set ZFSet.{u}} (hG : IsGeneric Rₙ G),
        let G0 := projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G
        Realize (M.extend Rₙ hG).carrier φ_sub (val G ∘ envOfList subL) ↔
        ∀ u ∈ val G (apply (τ_map n) e), ∃ t ∈ (M.extend Rₙ hG).carrier,
          (IsConcatIn u (val G (iterZName S n)) (shiftIdxMap.{u} l n) t ∧
            (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ shiftIdxMap.{u} l n, ∃ r ∈ val G (iterZName S n),
              ∃ i j y, q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y)) ∧
          IsPointwiseEvalRel (M.extend Rₙ hG).carrier (readSlice (val G0 σ_ln) r₀ (l + n))
            (zfNat (l + n)) t (zfNat 1) := fun {G} hG ↦ by
      let G0 := projImage (roPoset (S.iters 0).poset) (roProjGraph (S.emb 0 n)) G
      have hG0 := projImage_generic (RT.proj 0 n)
        (show IsGeneric (roPoset (S.iters (0 + n)).poset) G from (Nat.zero_add n).symm ▸ hG)
      have hv_Cr0 : val G σ_Cr0 = readSlice (val G0 σ_ln) r₀ (l + n) := by
        have h1 := (roCompleteEmbed (S.emb 0 n)).val_mapName hCr0_nmn (G := G)
        have hpre : (roCompleteEmbed (S.emb 0 n)).preimage G = G0 :=
          (hproj_roEmbed 0 n ((Nat.zero_add n).symm ▸ hG)).symm
        rw [h1, hpre]
        exact val_readSliceName (roPoset (S.iters 0).poset) hσln_m hσln_n hr₀M (l + n) hG0
      have htrG : IsTransitiveClass (M.extend Rₙ hG).carrier :=
        fun _ _ hx hy ↦ TransitiveModel.trans hx hy
      have hρ_mem : ∀ {u t : ZFSet.{u}}, u ∈ (M.extend Rₙ hG).carrier →
          t ∈ (M.extend Rₙ hG).carrier → ∀ i,
          envCons t (envCons u (val G ∘ envOfList subL)) i ∈ (M.extend Rₙ hG).carrier :=
        fun {u t} hu ht i ↦ match i with
          | 0 => ht
          | 1 => hu
          | k + 2 => (Name.mk (hsubL_m k) (hsubL_n k)).value hG
      have hρ_ev_mem : ∀ {u t : ZFSet.{u}}, t ∈ (M.extend Rₙ hG).carrier → ∀ i,
          envCons t (envCons u (val G ∘ envOfList subL))
            (match i with | 0 => 5 | 1 => 6 | 2 => 0 | _ => 7) ∈ (M.extend Rₙ hG).carrier :=
        fun {_ t} ht i ↦ match i with
          | 0 => (Name.mk hσCr0_m hσCr0_n).value hG
          | 1 => by
            change val G (check Rₙ.one (zfNat (l + n))) ∈ _
            rw [val_check hG.one_mem]
            exact TransitiveModel.trans omega_mem (zfNat_mem_omega (l + n))
          | 2 => ht
          | _ + 3 => by
            change val G (check Rₙ.one (zfNat 1)) ∈ _
            rw [val_check hG.one_mem]
            exact TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
      have hρ_ev_eq : ∀ {u t : ZFSet.{u}},
          (envCons t (envCons u (val G ∘ envOfList subL)) ∘
            fun x ↦ match x with | 0 => 5 | 1 => 6 | 2 => 0 | _ => 7) =
          (fun | 0 => readSlice (val G0 σ_ln) r₀ (l + n)
               | 1 => zfNat (l + n)
               | 2 => t
               | _ => zfNat 1) := fun {_ _} ↦ funext fun i ↦ match i with
        | 0 => hv_Cr0
        | 1 => val_check hG.one_mem (zfNat (l + n))
        | 2 => rfl
        | _ + 3 => val_check hG.one_mem (zfNat 1)
      have hρ_ev_mem' : ∀ {u t : ZFSet.{u}}, t ∈ (M.extend Rₙ hG).carrier → ∀ i,
          (fun | 0 => readSlice (val G0 σ_ln) r₀ (l + n)
               | 1 => zfNat (l + n)
               | 2 => t
               | _ => zfNat 1) i ∈ (M.extend Rₙ hG).carrier :=
        fun {u t} ht i ↦ by rw [← hρ_ev_eq (u := u) (t := t)]; exact hρ_ev_mem ht i
      simp only [φ_sub]
      rw [realize_all]
      refine ⟨fun h u hu ↦ ?_, fun h u _ hu ↦ ?_⟩
      · have hum : u ∈ (M.extend Rₙ hG).carrier :=
          TransitiveModel.trans ((Name.mk (apply_mem (hτ_m n) (TransitiveModel.trans hEm he_m))
            (hτ_spec n e he_m).1).value hG) hu
        have h' := (realize_imp _ _ _ _).mp (h u hum)
        obtain ⟨t, ht, hconj⟩ := (realize_ex _ _ _).mp (h' ((realize_mem _ _ _ _).mpr hu))
        obtain ⟨hci, hev⟩ := (realize_and _ _ _ _).mp hconj
        refine ⟨t, ht, by
          have h := (hψ_ci.2 _ htrG _ (hρ_mem hum ht)).mp hci
          change IsConcatIn u (val G (iterZName S n)) (val G (check Rₙ.one
            (shiftIdxMap.{u} l n))) t ∧
            (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ val G (check Rₙ.one (shiftIdxMap.{u} l n)),
              ∃ r ∈ val G (iterZName S n), ∃ i j y,
                q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y) at h
          rwa [val_check hG.one_mem (shiftIdxMap.{u} l n)] at h, ?_⟩
        rw [Forcing.realize_reindex] at hev
        have hev' : Realize (M.extend Rₙ hG).carrier ψ_ev
            (fun | 0 => readSlice (val G0 σ_ln) r₀ (l + n)
                 | 1 => zfNat (l + n)
                 | 2 => t
                 | _ => zfNat 1) := (hρ_ev_eq (u := u) (t := t)) ▸ hev
        exact (hψ_ev _ _ (hρ_ev_mem' (u := u) ht)).mp hev'
      · obtain ⟨hmem, hnot⟩ := (realize_and _ _ _ _).mp hu
        have hu' : u ∈ val G (apply (τ_map n) e) := (realize_mem _ _ _ _).mp hmem
        have hum : u ∈ (M.extend Rₙ hG).carrier :=
          TransitiveModel.trans ((Name.mk (apply_mem (hτ_m n) (TransitiveModel.trans hEm he_m))
            (hτ_spec n e he_m).1).value hG) hu'
        obtain ⟨t, ht, hci, hev⟩ := h u hu'
        refine (realize_not _ _ _).mp hnot ((realize_ex _ _ _).mpr ⟨t, ht,
          (realize_and _ _ _ _).mpr ⟨(hψ_ci.2 _ htrG _ (hρ_mem hum ht)).mpr (by
            change IsConcatIn u (val G (iterZName S n))
                (val G (check Rₙ.one (shiftIdxMap.{u} l n))) t ∧
              (∀ p ∈ t, p ∈ u ∨ ∃ q ∈ val G (check Rₙ.one (shiftIdxMap.{u} l n)),
                ∃ r ∈ val G (iterZName S n), ∃ i j y,
                  q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y)
            rwa [val_check hG.one_mem (shiftIdxMap.{u} l n)]), ?_⟩⟩)
        rw [Forcing.realize_reindex]
        have hev' := (hψ_ev _ _ (hρ_ev_mem' (u := u) ht)).mpr hev
        exact (hρ_ev_eq (u := u) (t := t)).symm ▸ hev'
    have hsub_holds : Realize Wₙ φ_sub (val (GnOf n G_ln) ∘ envOfList subL) := by
      refine (hsub_real hGn).mpr fun u hu ↦ ?_
      have hu_int : u ∈ A_int := by
        rw [← he_eq, ← (hτ_spec n e he_m).2 _ hGnp, hWnp.1]; exact hu
      have hu_fib := (ZFSet.mem_inter.mp hu_int).1
      have hct_ev := hAfib_sub u hu_fib
      have hz_eq_n : dropFirst l n (val G_ln (iterZName S (l + n))) =
          val (GnOf n G_ln) (iterZName S n) := by
        cases n with
        | zero =>
          exact func_ext
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp
              (dropFirst_mem_tuples cantorRealsIn_mem (iterZName_mem_tuples S (l + 0) hG_ln)))
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp (iterZName_mem_tuples S 0 hGn))
            fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim
        | succ k => exact (hz_n_eq (Nat.succ_pos k)).symm
      rw [hz_eq_n] at hct_ev
      have hut : u ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat l) := by
        have h1 : u ∈ tuples (M.extend (normPoset (S.iters n).poset)
          (normFilter_generic hGnp)).carrier
            c.X (zfNat l) :=
          borel_sub (subset_genericExtension _ (normFilter_generic hGnp).one_mem hXm)
            (subset_genericExtension _ (normFilter_generic hGnp).one_mem hlm)
            (mem_positives.mp ((tbl n).cone.pos _ (normFilter_generic hGnp))).1
            (ZFSet.mem_inter.mp hu_int).2
        have h1' : u ∈ tuples Wₙ c.X (zfNat l) :=
          (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
              u ∈ tuples V₁ c.X (zfNat l) → u ∈ tuples V₂ c.X (zfNat l)) hEqW h1
        exact tuples_sub_cantor (subset_genericExtension _ hGn.one_mem hXm)
          (hXsub.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hGn.one_mem)))
          _ (zfNat_mem_omega l) h1'
      have hz_t := iterZName_mem_tuples S n hGn
      let t_ct := concatTuple l n u (val (GnOf n G_ln) (iterZName S n))
      have hct_t : t_ct ∈ tuples Wₙ (cantorRealsIn Wₙ) (zfNat (l + n)) :=
        concatTuple_mem_tuples cantorRealsIn_mem hut hz_t
      have htm : t_ct ∈ Wₙ :=
        TransitiveModel.trans (tuples_mem _ cantorRealsIn_mem _
          (TransitiveModel.trans omega_mem (zfNat_mem_omega (l + n)))) hct_t
      have hci_ct : IsConcatIn u (val (GnOf n G_ln) (iterZName S n)) (shiftIdxMap.{u} l n) t_ct ∧
          (∀ p ∈ t_ct, p ∈ u ∨ ∃ q ∈ shiftIdxMap.{u} l n, ∃ r ∈ val (GnOf n G_ln) (iterZName S n),
            ∃ i j y, q = ZFSet.pair i j ∧ r = ZFSet.pair i y ∧ p = ZFSet.pair j y) := by
        refine ⟨(isConcatIn_iff cantorRealsIn_mem hut hz_t hct_t (fun _ h ↦ h)).mpr rfl, ?_⟩
        intro p hp
        have hctf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + n))).mp hct_t
        obtain ⟨k, _, y, _, rfl⟩ := ZFSet.mem_prod.mp (hctf.1 hp)
        have hk_dom := mem_dom.mpr ⟨y, hp⟩
        rw [dom_eq_of_isFunc hctf] at hk_dom
        obtain ⟨i, rfl⟩ := index_cases hk_dom
        have hy_eq := apply_eq_of_mem (isFunction_of_isFunc hctf) hp
        by_cases hlt : i.val < l
        · rw [apply_concatTuple_lt' hlt] at hy_eq
          have huf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hut
          exact .inl (hy_eq ▸ pair_apply_mem (isFunction_of_isFunc huf)
            ((dom_eq_of_isFunc huf).symm ▸ zfNat_mem_iff.mpr hlt))
        · have hj : i.val - l < n := by omega
          have hce := apply_concatTuple_add' (l := l) (n := n) (z_l := u)
            (v := val (GnOf n G_ln) (iterZName S n)) hj
          rw [show l + (i.val - l) = i.val by omega] at hce
          rw [hce] at hy_eq
          have hzf := (mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hz_t
          exact .inr ⟨ZFSet.pair (zfNat (i.val - l)) (zfNat i.val),
            mem_shiftIdxMap.mpr ⟨⟨i.val - l, hj⟩, rfl,
              congrArg zfNat (by change i.val = l + (i.val - l); omega)⟩,
            ZFSet.pair (zfNat (i.val - l)) y,
            hy_eq ▸ pair_apply_mem (isFunction_of_isFunc hzf)
              ((dom_eq_of_isFunc hzf).symm ▸ zfNat_mem_iff.mpr hj),
            zfNat (i.val - l), zfNat i.val, y, rfl, rfl, rfl⟩
      have hCr0_eq : readSlice (val (projImage (roPoset (S.iters 0).poset)
          (roProjGraph (S.emb 0 n)) (GnOf n G_ln)) σ_ln) r₀ (l + n) = C_r0 := by
        rw [hpr_n]
      obtain ⟨_, -, hAr0_evn⟩ := hasEval_cantor_lift hW₀_n hC_r0_m hAr0_ev
      refine ⟨t_ct, htm, hci_ct, ?_⟩
      change IsPointwiseEvalRel Wₙ
        (readSlice (val (projImage (roPoset (S.iters 0).poset)
          (roProjGraph (S.emb 0 n)) (GnOf n G_ln)) σ_ln) r₀ (l + n))
        (zfNat (l + n)) t_ct (zfNat 1)
      rw [hCr0_eq]
      exact (isPointwiseEvalRel_iff hct_t).mpr
        ((evalCodeOn_iff_pointwiseEvalRk hAr0_evn hct_t).mp hct_ev)
    obtain ⟨r_p, hr_pG, hr_pf⟩ := (truth_lemma hGn φ_sub hsubL_m hsubL_n).mp hsub_holds
    have hr_p_ro := hGn.subset hr_pG
    obtain ⟨_, p₀, hp₀G, hp₀_in⟩ := (roPreFilter_generic hGn).2.1.symm ▸ hr_pG
    have hp₀P := (roPreFilter_generic hGn).1.subset hp₀G
    obtain ⟨a_p, ha_p, u_p, hu_p, hp₀_eq⟩ := ZFSet.mem_prod.mp hp₀P
    subst hp₀_eq
    let p := ZFSet.pair a_p (insert (ZFSet.pair δ e) u_p)
    have hpP : p ∈ (S'.iters n).poset.P :=
      (le_insert_entry_iet (S'.iters n) hδ ha_p hu_p he_m).1
    have hδ_not : δ ∉ dom u_p := fun hd ↦ by
      have := (mem_pool.mp hu_p).bound hd; exact ZFSet.mem_irrefl δ this
    have hres_p : restrict (insert (ZFSet.pair δ e) u_p) δ = u_p := by
      ext z; rw [mem_restrict]; constructor
      · rintro ⟨hz, hzd⟩
        rcases ZFSet.mem_insert_iff.mp hz with rfl | h
        · obtain ⟨x, hxδ, _, heq⟩ := hzd
          exact (ZFSet.mem_irrefl δ ((ZFSet.pair_inj.mp heq).1 ▸ hxδ)).elim
        · exact h
      · intro hz
        obtain ⟨x, _, y, _, rfl⟩ := ZFSet.mem_prod.mp ((mem_pool.mp hu_p).sub hz)
        exact ⟨ZFSet.mem_insert_of_mem _ hz,
          x, (mem_pool.mp hu_p).bound (mem_dom.mpr ⟨y, hz⟩), y, rfl⟩
    have hdom_p : δ ∈ dom (insert (ZFSet.pair δ e) u_p) :=
      mem_dom.mpr ⟨e, ZFSet.mem_insert _ _⟩
    have happ_p : apply (insert (ZFSet.pair δ e) u_p) δ = e :=
      apply_eq_of_mem (mem_pool.mp (ZFSet.pair_mem_prod.mp hpP).2).fn (ZFSet.mem_insert _ _)
    have hp0_le_rp : (roPoset (S.iters n).poset).Le (roElem (S.iters n).poset (ZFSet.pair a_p u_p))
        r_p := roCone_of_mem_ro hr_p_ro hp₀_in
    have hmp_p : MapProp n G_ln hG_ln (roElem (S.iters n).poset (ZFSet.pair a_p u_p))
        (apply (C_map n) e) (zfNat 1) := by
      refine ⟨hqbG, (roElem_mem_roFilter_iff _ hGnp hp₀P).mpr hp₀G |> fun h ↦ by
        rwa [hWnp.1] at h, .inr ?_⟩
      obtain ⟨_, A_e, _, hAe_ev, hAe_eq⟩ := hC_spec n e he_m (GnOf n G_ln) hGn
      have he_eq_B : A_e ∩ tuples Wₙ c.X (zfNat l) =
          A_fib ∩ (A_Bn ∩ tuples Wₙ c.X (zfNat l)) := by
        rw [hAe_eq, ← hBn_eq, he_eq]
      have hCe_name : ∀ m, IsName (roPoset (S.iters m).poset).P (apply (C_map m) e) :=
        fun m ↦ isName_iff.mpr fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hC_sub_n m he_m hz)
          obtain ⟨_, hax⟩ := mem_dom.mp ha
          obtain ⟨t, _, ht⟩ := mem_check.mp hax
          obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp ht
          exact ⟨check (roPoset (S.iters m).poset).one t, b, rfl, hb,
            isName_check (roPoset (S.iters m).poset).one_mem_P t⟩
      have htk_ev_int : evalCodeOn W_ln l (val (GnOf n G_ln) (apply (C_map n) e))
          (takeFirst l n (val G_ln (iterZName S (l + n)))) := by
        let C_int := pairInterCode Wₙ l
          (val (normFilter (S.iters 0).poset (roPreFilter (S.iters 0).poset (G0Of n G_ln))) C_B)
          C_fib0
        have hCint_m : C_int ∈ Wₙ := pairInterCode_mem_cs l (hW₀_n hCB_m0) hCfib0_m
        have hCint_ev : HasEval Wₙ (cantorRealsIn Wₙ) (zfNat l) C_int (A_Bn ∩ A_fib0) :=
          hasEval_pairInterCode cantorRealsIn_mem (hW₀_n hCB_m0) hCfib0_m hAB_evWn hAfib0_ev
        have hhit_int : evalCodeOn W_ln l C_int
            (takeFirst l n (val G_ln (iterZName S (l + n)))) :=
          (evalCodeOn_pairInterCode_sub hWₙ_ln l (hW₀_n hCB_m0) hCfib0_m hAB_evWn hAfib0_ev).mpr
            ⟨hevB_ln, hhit_fib0⟩
        have hsub_u : (A_Bn ∩ A_fib0) ∩ tuples Wₙ c.X (zfNat l) ⊆
            A_e ∩ tuples Wₙ c.X (zfNat l) := fun _ hz ↦ by
          rw [he_eq_B]
          exact ZFSet.mem_inter.mpr
            ⟨ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).2,
              (ZFSet.mem_inter.mp hz).2⟩,
             ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hz).1).1,
              (ZFSet.mem_inter.mp hz).2⟩⟩
        cases n with
        | zero =>
          have hCe0_m : val (GnOf 0 G_ln) (apply (C_map 0) e) ∈ W₀ :=
            (Name.mk (apply_mem (hC_m 0) (TransitiveModel.trans hEm he_m))
              (hCe_name 0)).value hG₀
          exact code_imp_of_sub_zero R hG₀ hG_ln rfl hCint_m hCe0_m hCint_ev hAe_ev
            hsub_u hhit_int
        | succ k =>
          let m := k + 1; have hmp : 0 < m := Nat.succ_pos k
          obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn m hmp hG₀
          have hpe₀' : HasPosExt W₀ c.X :=
            (by intro V₁ V₂ _ _ h; subst h; exact id :
              ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
                HasPosExt V₁ c.X → HasPosExt V₂ c.X) hW0p.2 (hpe _ hG0p)
          have hCem_m : val (GnOf m G_ln) (apply (C_map m) e) ∈ Wₙ :=
            (Name.mk (apply_mem (hC_m m) (TransitiveModel.trans hEm he_m))
              (hCe_name m)).value hGn
          exact code_imp_of_sub_padLeft R hl hG₀ hG_ln rfl hpe₀' hfm hff
            (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hmp _ hG₀).1 q hq)
            (fun G₁ hG₁ hpr q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hmp _ hG₀).2 G₁ hG₁ hpr q hq)
            hGn hpr_n (hz_n_eq hmp)
            (fun q hq ↦ by rw [hfe q hq]; exact hGn_iff hmp q hq)
            hCint_m hCem_m hCint_ev hAe_ev hsub_u hWₙ_ln hhit_int
      exact htk_ev_int
    have hfp_eq : apply (f n) p = mkCond n (apply (C_map n) e)
        (roElem (S.iters n).poset (ZFSet.pair a_p u_p)) (zfNat 1) := by
      rw [hf_app n p hpP a_p (insert (ZFSet.pair δ e) u_p) rfl]
      simp only [hres_p, hdom_p, ite_true, happ_p]
    have hfp_ro : apply (f n) p ∈ (roPoset (Ts.order n)).P := apply_mem_codomain (hf_f n) hpP
    refine ⟨p, hpP, roPoset_le.mpr ⟨hfp_ro, hB, fun q hq ↦ ?_⟩⟩
    have hq_b := (hmem_bp (RT.embed_mem l n q₀ hq₀)).mp ((mem_roCarrier.mp hfp_ro).2.1 hq)
    refine (mem_roCarrier.mp hB).2.2.2 q ((mem_roCarrier.mp hfp_ro).2.1 hq) fun q' hq' hq'q ↦ ?_
    obtain ⟨G_b, hGb, hq'G⟩ := exists_generic M (Ts.order n) hq'
    let G_ln' := upwardBelow (roPoset (S.iters (l + n)).poset) G_b
    obtain ⟨hGln', hqbG', -⟩ := below_to_generic (P := roPoset (S.iters (l + n)).poset)
      (hB := RT.embed_mem l n q₀ hq₀) hGb
    have hfp_G' : apply (f n) p ∈ roFilter (roPoset (S.iters (l + n)).poset) G_ln' :=
      (hmem_ro_below_iff n hGb hfp_ro).mp ⟨hfp_ro, q', hq'G, ro_down hfp_ro hq hq'q⟩
    rw [hfp_eq] at hfp_G'
    have hmp' := (hcond_mem_iff n (apply_mem (hC_m n) (TransitiveModel.trans hEm he_m))
      (roElem_mem_ro _ hp₀P) h1m (hC_sub_n n he_m)
      (fun _ G hG ↦ let ⟨_, A, hm, he, _⟩ := hC_spec n e he_m G hG; ⟨A, hm, he⟩) hGln').mp hfp_G'
    obtain ⟨hGn', hpr_n', hz_n', hiff_n', _, hWₙ'_ln⟩ := hGn_spec n hGln'
    have hG₀' := hG0_gen n hGln'
    have : TransitiveModel (genericExtension s.middle.carrier (roPoset (S.iters 0).poset).P
        (G0Of n G_ln')) := (M.extend (roPoset (S.iters 0).poset) hG₀').model
    have : TransitiveModel (genericExtension s.middle.carrier (roPoset (S.iters n).poset).P
        (GnOf n G_ln')) := (M.extend (roPoset (S.iters n).poset) hGn').model
    have hrp_G' : r_p ∈ GnOf n G_ln' := hGn'.upward hmp'.2.1 hr_p_ro hp0_le_rp
    have hsub' := (hsub_real hGn').mp ((truth_lemma hGn' φ_sub hsubL_m hsubL_n).mpr
      ⟨r_p, hrp_G', hr_pf⟩)
    obtain ⟨_, A_e', _, hAe'_ev, hAe'_eq⟩ := hC_spec n e he_m (GnOf n G_ln') hGn'
    have hW₀'_n' := ext_sub_of_proj0 R hG₀' hGn' hpr_n'
    obtain ⟨A_r0', hAr0'_m, hAr0'_ev⟩ := (hσln_spec _ hG₀').1 r₀ hr₀_b.1
    have hCr0'_m : readSlice (val (G0Of n G_ln') σ_ln) r₀ (l + n) ∈
        (M.extend (roPoset (S.iters 0).poset) hG₀').carrier := by
      rw [← val_readSliceName (roPoset (S.iters 0).poset) hσln_m hσln_n hr₀M (l + n) hG₀']
      exact (Name.mk hCr0_nmm hCr0_nmn).value hG₀'
    have hr0_G' : r₀ ∈ G_ln' := by
      refine ((hσln_spec _ hG₀').2 G_ln' hGln' rfl r₀ hr₀_b.1).mpr ?_
      have hev_e' := hmp'.2.2.resolve_left (zfNat_ne_of_ne (by decide : 1 ≠ 0))
      have hCe_name' : ∀ m, IsName (roPoset (S.iters m).poset).P (apply (C_map m) e) :=
        fun m ↦ isName_iff.mpr fun z hz ↦ by
          obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hC_sub_n m he_m hz)
          obtain ⟨_, hax⟩ := mem_dom.mp ha
          obtain ⟨t, _, ht⟩ := mem_check.mp hax
          obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp ht
          exact ⟨check (roPoset (S.iters m).poset).one t, b, rfl, hb,
            isName_check (roPoset (S.iters m).poset).one_mem_P t⟩
      cases n with
      | zero =>
        have hsub0 : A_e' ∩ tuples (M.extend (roPoset (S.iters 0).poset) hG₀').carrier c.X
          (zfNat l) ⊆
            A_r0' ∩ tuples (M.extend (roPoset (S.iters 0).poset) hG₀').carrier c.X (zfNat l) := by
          intro u hu
          have hut := tuples_sub_cantor (subset_genericExtension _ hG₀'.one_mem hXm)
            (hXsub.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hG₀'.one_mem)))
            _ (zfNat_mem_omega l) (ZFSet.mem_inter.mp hu).2
          have huτ : u ∈ val (GnOf 0 G_ln') (apply (τ_map 0) e) := by
            have := (hτ_spec 0 e he_m).2 _ (roPreFilter_generic hGn').1
            rw [(roPreFilter_generic hGn').2.1] at this
            rw [this, ← hAe'_eq]; exact hu
          obtain ⟨t, _, hci, hpt⟩ := hsub' u huτ
          have ht_eq := hconcat_eq hut (iterZName_mem_tuples S 0 hGn') hci
          have hct_u : t = u := ht_eq.trans (func_ext
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (l + 0))).mp
              (concatTuple_mem_tuples cantorRealsIn_mem hut (iterZName_mem_tuples S 0 hGn')))
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega l)).mp hut)
            fun idx hi ↦ by obtain ⟨i, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' i.isLt)
          rw [hct_u, hpr_n'] at hpt
          exact ZFSet.mem_inter.mpr ⟨(evalCodeOn_iff_of_hasEval hAr0'_ev).mp
            ((evalCodeOn_iff_pointwiseEvalRk hAr0'_ev hut).mpr
              ((isPointwiseEvalRel_iff (W := (s.middle.extend (roPoset (S.iters 0).poset)
                hG₀').carrier) (n := l + 0) hut).mp hpt)),
            (ZFSet.mem_inter.mp hu).2⟩
        have hCe0'_m : val (GnOf 0 G_ln') (apply (C_map 0) e) ∈
            (M.extend (roPoset (S.iters 0).poset) hG₀').carrier :=
          (Name.mk (apply_mem (hC_m 0) (TransitiveModel.trans hEm he_m))
            (hCe_name' 0)).value hG₀'
        have hres := code_imp_of_sub_zero R hG₀' hGln' rfl hCe0'_m hCr0'_m hAe'_ev hAr0'_ev
          hsub0 hev_e'
        have hz_eq0 : takeFirst l 0 (val G_ln' (iterZName S (l + 0))) =
            val G_ln' (iterZName S (l + 0)) := func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp
            (htake_mem (iterZName_mem_tuples S _ hGln')))
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega _)).mp (iterZName_mem_tuples S _ hGln'))
          fun idx hi ↦ by
            obtain ⟨i, rfl⟩ := index_cases hi
            exact tuple_apply (f := fun j : Fin l ↦
              apply (val G_ln' (iterZName S (l + 0))) (zfNat j.val)) i
        rwa [hz_eq0] at hres
      | succ k =>
        let m := k + 1; have hmp : 0 < m := Nat.succ_pos k
        obtain ⟨_, -, hAr0'_evn⟩ := hasEval_cantor_lift hW₀'_n' hCr0'_m hAr0'_ev
        have hz_m' : dropFirst l m (val G_ln' (iterZName S (l + m))) ∈
            tuples (M.extend (roPoset (S.iters m).poset) hGn').carrier
              (cantorRealsIn (M.extend (roPoset (S.iters m).poset) hGn').carrier) (zfNat m) := by
          rw [← hz_n' hmp]; exact iterZName_mem_tuples S m hGn'
        obtain ⟨C_fib', hCfib'_m, _, ⟨A_fib', _, hAfib'_ev⟩, hfib'_iff⟩ :=
          exists_substConstTailCode hl (hW₀'_n' hCr0'_m) hAr0'_evn hz_m'
        have hsub_m : A_e' ∩ tuples (M.extend (roPoset (S.iters m).poset) hGn').carrier
            c.X (zfNat l) ⊆
            A_fib' ∩ tuples (M.extend (roPoset (S.iters m).poset) hGn').carrier c.X (zfNat l) := by
          intro u hu
          have hut := tuples_sub_cantor (subset_genericExtension _ hGn'.one_mem hXm)
            (hXsub.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hGn'.one_mem)))
            _ (zfNat_mem_omega l) (ZFSet.mem_inter.mp hu).2
          have huτ : u ∈ val (GnOf m G_ln') (apply (τ_map m) e) := by
            have := (hτ_spec m e he_m).2 _ (roPreFilter_generic hGn').1
            rw [(roPreFilter_generic hGn').2.1] at this
            rw [this, ← hAe'_eq]; exact hu
          obtain ⟨t, _, hci, hpt⟩ := hsub' u huτ
          have ht_eq := hconcat_eq hut (iterZName_mem_tuples S m hGn') hci
          rw [ht_eq, hpr_n'] at hpt
          have hct_t := concatTuple_mem_tuples cantorRealsIn_mem hut (iterZName_mem_tuples S m hGn')
          have hev_ct := (evalCodeOn_iff_pointwiseEvalRk hAr0'_evn hct_t).mpr
            ((isPointwiseEvalRel_iff (n := l + m) hct_t).mp hpt)
          rw [hz_n' hmp] at hev_ct
          exact ZFSet.mem_inter.mpr ⟨(evalCodeOn_iff_of_hasEval hAfib'_ev).mp
            ((hfib'_iff _ (fun _ h ↦ h) u hut).mpr hev_ct), (ZFSet.mem_inter.mp hu).2⟩
        obtain ⟨fr, hfm, hff, hfe⟩ := hread_fn m hmp hG₀'
        have hpe₀'' : HasPosExt (M.extend (roPoset (S.iters 0).poset) hG₀').carrier c.X :=
          (by intro V₁ V₂ _ _ h; subst h; exact id :
            ∀ {V₁ V₂ : Set ZFSet.{u}} [TransitiveModel V₁] [TransitiveModel V₂] (_ : V₁ = V₂),
              HasPosExt V₁ c.X → HasPosExt V₂ c.X) (roPreFilter_generic hG₀').2.2
            (hpe _ (roPreFilter_generic hG₀').1)
        have hCem'_m : val (GnOf m G_ln') (apply (C_map m) e) ∈
            (M.extend (roPoset (S.iters m).poset) hGn').carrier :=
          (Name.mk (apply_mem (hC_m m) (TransitiveModel.trans hEm he_m))
            (hCe_name' m)).value hGn'
        have hres := code_imp_of_sub_padLeft R hl hG₀' hGln' rfl hpe₀'' hfm hff
          (fun q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hmp _ hG₀').1 q hq)
          (fun G₁ hG₁ hpr q hq ↦ by rw [hfe q hq]; exact (hσr_spec m hmp _ hG₀').2 G₁ hG₁ hpr q hq)
          hGn' hpr_n' (hz_n' hmp)
          (fun q hq ↦ by rw [hfe q hq]; exact hiff_n' hmp q hq)
          hCem'_m hCfib'_m hAe'_ev hAfib'_ev hsub_m hWₙ'_ln hev_e'
        have hres' := (hfib'_iff _ hWₙ'_ln _ (htake_mem
          (iterZName_mem_tuples S (l + m) hGln'))).mp hres
        rwa [concatTuple_takeFirst_dropFirst cantorRealsIn_mem
          (iterZName_mem_tuples S (l + m) hGln')] at hres'
    have hr0_Gb : r₀ ∈ G_b := by
      obtain ⟨_, c₀, hcG, hcr⟩ := hr0_G'
      exact hGb.upward hcG ((mem_roCarrier.mp hB).2.1 hr₀B)
        ((belowPoset_le (P := RT.order (l + n)) (hB := RT.embed_mem l n q₀ hq₀)).mpr
          ⟨hcr, ((hmem_bp (RT.embed_mem l n q₀ hq₀)).mp (hGb.subset hcG)).2, hr₀_b.2⟩)
    obtain ⟨w, hwG, hwr, hwq⟩ := hGb.directed hr0_Gb hq'G
    exact ⟨r₀, hr₀B, w, hGb.subset hwG, hwq, hwr⟩
  have hcompat : ∀ n k, ∀ p ∈ (S'.iters n).poset.P, ∀ q ∈ (S'.iters (n + k)).poset.P,
      (∃ a ∈ apply (f n) p, ∃ b ∈ apply (f (n + k)) q,
        (Ts.order (n + k)).Compat (apply (embQ n k).fn a) b) ↔
      (S'.iters (n + k)).poset.Compat (apply (S'.emb n k).fn p) q := by
    intro n k p hp q hq
    obtain ⟨a_p, -, u_p, -, hpeq⟩ := ZFSet.mem_prod.mp hp
    obtain ⟨a_q, -, u_q, -, hqeq⟩ := ZFSet.mem_prod.mp hq
    have hpe_mem := (S'.emb n k).apply_mem_P hp
    obtain ⟨a_p', -, u_p', -, hpe_eq⟩ := ZFSet.mem_prod.mp hpe_mem
    obtain ⟨_, hu_p, hp0P⟩ := hwitness n (hpeq ▸ hp)
    obtain ⟨_, hu_q, hq0P⟩ := hwitness (n + k) (hqeq ▸ hq)
    obtain ⟨_, hu_p', hp0'P⟩ := hwitness (n + k) (hpe_eq ▸ hpe_mem)
    have hσM : ∀ m {v}, v ∈ s.base.pool (insert δ δ) →
        (if δ ∈ dom v then apply (C_map m) (apply v δ) else ∅) ∈ M.carrier := fun m {v} hv ↦ by
      split_ifs with h
      · exact apply_mem (hC_m m) (TransitiveModel.trans hEm (valid_entry_mem hv h))
      · exact empty_mem M.carrier
    have hσs : ∀ m {v}, v ∈ s.base.pool (insert δ δ) →
        (if δ ∈ dom v then apply (C_map m) (apply v δ) else ∅) ⊆
          ZFSet.prod (dom (check (roPoset (S.iters m).poset).one (codeBase (zfNat l))))
            (roPoset (S.iters m).poset).P := fun m {v} hv ↦ by
      split_ifs with h
      · exact hC_sub_n m (valid_entry_mem hv h)
      · exact ZFSet.empty_subset _
    have hhM : ∀ {v : ZFSet.{u}}, (if δ ∈ dom v then zfNat 1 else ∅) ∈ M.carrier := fun {_} ↦ by
      split_ifs <;> [exact h1m; exact empty_mem M.carrier]
    constructor
    · rintro ⟨a, ha, b, hb, w, hw, hwa, hwb⟩
      have hwb_ro : w ∈ (roPoset (S.iters (l + (n + k))).poset).P :=
        ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp hw).1
      obtain ⟨G, hG, hwG⟩ := exists_generic M (roPoset (S.iters (l + (n + k))).poset) hwb_ro
      have hGc : IsGeneric (roPoset (S.iters ((l + n) + k)).poset) G := by
        simpa [Nat.add_assoc] using hG
      let G_ln := projImage (roPoset (S.iters (l + n)).poset) (roProjGraph (S.emb (l + n) k)) G
      have hGln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln :=
        projImage_generic (RT.proj (l + n) k) hGc
      have ha_b : a ∈ (Ts.order n).P :=
        (mem_roCarrier.mp (apply_mem_codomain (hf_f n) hp)).2.1 ha
      have ha_P : a ∈ (roPoset (S.iters (l + n)).poset).P :=
        ((hmem_bp (RT.embed_mem l n q₀ hq₀)).mp ha_b).1
      have hb_P : b ∈ (roPoset (S.iters (l + (n + k))).poset).P :=
        ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp
          ((mem_roCarrier.mp (apply_mem_codomain (hf_f (n + k)) hq)).2.1 hb)).1
      have haG : a ∈ G_ln := by
        have h1 := hG.upward hwG
          (((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp
            ((borelShiftEmb R l hq₀ n k).apply_mem_P ha_b)).1)
          ((belowPoset_le (hB := RT.embed_mem l (n + k) q₀ hq₀)).mp hwa).1
        rw [apply_borelShiftEmb R l hq₀ n k ha_b] at h1
        have hpeq' := hproj_roEmbed (l + n) k hGc
        change a ∈ projImage _ _ G
        rw [hpeq', CompleteEmbedding.preimage, Set.mem_ofPred_eq]; exact ⟨ha_P, h1⟩
      have hbG : b ∈ G := hG.upward hwG hb_P
        ((belowPoset_le (hB := RT.embed_mem l (n + k) q₀ hq₀)).mp hwb).1
      have hmp_p : MapProp n G_ln hGln
          (roElem (S.iters n).poset (ZFSet.pair a_p (restrict u_p δ)))
          (if δ ∈ dom u_p then apply (C_map n) (apply u_p δ) else ∅)
          (if δ ∈ dom u_p then zfNat 1 else ∅) :=
        (hcond_mem_iff n (hσM n hu_p) (roElem_mem_ro _ hp0P) hhM (hσs n hu_p)
          (hσ_ev_of n hu_p) hGln).mp
          ⟨hro_below_to_ro n (by
            rw [← hf_app n p hp a_p u_p hpeq]
            exact apply_mem_codomain (hf_f n) hp),
           a, haG, by rwa [← hf_app n p hp a_p u_p hpeq]⟩
      have hmp_p' := (hMapProp_emb n k hp hpeq hpe_eq hG).mp hmp_p
      have hmp_q : MapProp (n + k) G hG
          (roElem (S.iters (n + k)).poset (ZFSet.pair a_q (restrict u_q δ)))
          (if δ ∈ dom u_q then apply (C_map (n + k)) (apply u_q δ) else ∅)
          (if δ ∈ dom u_q then zfNat 1 else ∅) :=
        (hcond_mem_iff (n + k) (hσM (n + k) hu_q) (roElem_mem_ro _ hq0P) hhM (hσs (n + k) hu_q)
          (hσ_ev_of (n + k) hu_q) hG).mp
          ⟨hro_below_to_ro (n + k) (by rw [← hf_app
            (n + k) q hq a_q u_q hqeq]; exact apply_mem_codomain (hf_f (n + k)) hq),
           b, hbG, by rwa [← hf_app (n + k) q hq a_q u_q hqeq]⟩
      have hfp'_mem := (hcond_mem_iff (n + k) (hσM (n + k) hu_p') (roElem_mem_ro _ hp0'P) hhM
        (hσs (n + k) hu_p') (hσ_ev_of (n + k) hu_p') hG).mpr hmp_p'
      have hfq_mem := (hcond_mem_iff (n + k) (hσM (n + k) hu_q) (roElem_mem_ro _ hq0P) hhM
        (hσs (n + k) hu_q) (hσ_ev_of (n + k) hu_q) hG).mpr hmp_q
      obtain ⟨_, x₁, hx₁G, hx₁p'⟩ := hfp'_mem
      obtain ⟨_, x₂, hx₂G, hx₂q⟩ := hfq_mem
      obtain ⟨x, hxG, hx1, hx2⟩ := hG.directed hx₁G hx₂G
      have hfp'_ro := apply_mem_codomain (hf_f (n + k)) hpe_mem
      have hfq_ro := apply_mem_codomain (hf_f (n + k)) hq
      rw [hf_app (n + k) _ hpe_mem a_p' u_p' hpe_eq] at hfp'_ro
      rw [hf_app (n + k) _ hq a_q u_q hqeq] at hfq_ro
      have hx_b : x ∈ (Ts.order (n + k)).P :=
        (hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mpr ⟨hG.subset hxG,
          hx1.trans ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp
            ((mem_roCarrier.mp hfp'_ro).2.1 hx₁p')).2⟩
      have hle_p' : (roPoset (Ts.order (n + k))).Le (roElem (Ts.order (n + k)) x)
          (apply (f (n + k)) (apply (S'.emb n k).fn p)) := by
        rw [hf_app (n + k) _ hpe_mem a_p' u_p' hpe_eq]
        exact roCone_of_mem_ro hfp'_ro (ro_down hfp'_ro hx₁p'
          ((belowPoset_le (P := RT.order (l + (n + k)))
            (hB := RT.embed_mem l (n + k) q₀ hq₀)).mpr ⟨hx1,
            ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp hx_b).2,
            ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp
              ((mem_roCarrier.mp hfp'_ro).2.1 hx₁p')).2⟩))
      have hle_q : (roPoset (Ts.order (n + k))).Le (roElem (Ts.order (n + k)) x)
          (apply (f (n + k)) q) := by
        rw [hf_app (n + k) _ hq a_q u_q hqeq]
        exact roCone_of_mem_ro hfq_ro (ro_down hfq_ro hx₂q
          ((belowPoset_le (P := RT.order (l + (n + k)))
            (hB := RT.embed_mem l (n + k) q₀ hq₀)).mpr ⟨hx2,
            ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp hx_b).2,
            ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp
              ((mem_roCarrier.mp hfq_ro).2.1 hx₂q)).2⟩))
      exact hinc (n + k) _ hpe_mem q hq ⟨roElem (Ts.order (n + k)) x, roElem_mem_ro _ hx_b,
        hle_p', hle_q⟩
    · rintro ⟨r, hr, hrp, hrq⟩
      obtain ⟨x_r, _, y_r, _, hxy_r⟩ := ZFSet.mem_prod.mp hr
      let a_r := x_r; let u_r := y_r; have hreq : r = ZFSet.pair a_r u_r := hxy_r
      obtain ⟨G, hG, hmp_r⟩ := hmap_ex (n + k) hr hreq
      have hGc : IsGeneric (roPoset (S.iters ((l + n) + k)).poset) G := by
        simpa [Nat.add_assoc] using hG
      let G_ln := projImage (roPoset (S.iters (l + n)).poset) (roProjGraph (S.emb (l + n) k)) G
      have hGln : IsGeneric (roPoset (S.iters (l + n)).poset) G_ln :=
        projImage_generic (RT.proj (l + n) k) hGc
      obtain ⟨_, hu_r, hr0P⟩ := hwitness (n + k) (hreq ▸ hr)
      have hr_mem : apply (f (n + k)) r ∈ roFilter (roPoset (S.iters (l + (n + k))).poset) G := by
        rw [hf_app (n + k) r hr a_r u_r hreq]
        exact (hcond_mem_iff (n + k) (hσM (n + k) hu_r) (roElem_mem_ro _ hr0P) hhM
          (hσs (n + k) hu_r) (hσ_ev_of (n + k) hu_r) hG).mpr hmp_r
      obtain ⟨_, b₀, hb₀G, hb₀r⟩ := hr_mem
      have hb₀_p' : b₀ ∈ apply (f (n + k)) (apply (S'.emb n k).fn p) :=
        (roPoset_le.mp (hmono (n + k) r hr _ hpe_mem hrp)).2.2 hb₀r
      have hb₀_q : b₀ ∈ apply (f (n + k)) q :=
        (roPoset_le.mp (hmono (n + k) r hr q hq hrq)).2.2 hb₀r
      have hmp_p' := (hcond_mem_iff (n + k) (hσM (n + k) hu_p') (roElem_mem_ro _ hp0'P) hhM
        (hσs (n + k) hu_p') (hσ_ev_of (n + k) hu_p') hG).mp
        ⟨hro_below_to_ro (n + k) (by rw [← hf_app
          (n + k) _ hpe_mem a_p' u_p' hpe_eq]; exact apply_mem_codomain (hf_f (n + k)) hpe_mem),
         b₀, hb₀G, by rwa [← hf_app (n + k) _ hpe_mem a_p' u_p' hpe_eq]⟩
      have hmp_p := (hMapProp_emb n k hp hpeq hpe_eq hG).mpr hmp_p'
      obtain ⟨_, a, haG, hap⟩ := (hcond_mem_iff n (hσM n hu_p) (roElem_mem_ro _ hp0P) hhM
        (hσs n hu_p) (hσ_ev_of n hu_p) hGln).mpr hmp_p
      rw [← hf_app n p hp a_p u_p hpeq] at hap
      have ha_P : a ∈ (Ts.order n).P :=
        (mem_roCarrier.mp (apply_mem_codomain (hf_f n) hp)).2.1 hap
      have hae_G : apply (embQ n k).fn a ∈ G := by
        rw [apply_borelShiftEmb R l hq₀ n k ha_P]
        have hpeq' := hproj_roEmbed (l + n) k hGc
        change a ∈ projImage _ _ G at haG
        rw [hpeq'] at haG; exact haG.2
      obtain ⟨w, hwG, hwa, hwb⟩ := hG.directed hae_G hb₀G
      have hb₀_b : b₀ ∈ (Ts.order (n + k)).P :=
        (mem_roCarrier.mp (apply_mem_codomain (hf_f (n + k)) hq)).2.1 hb₀_q
      have hw_b : w ∈ (Ts.order (n + k)).P :=
        (hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mpr ⟨hG.subset hwG,
          hwb.trans ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp hb₀_b).2⟩
      exact ⟨a, hap, b₀, hb₀_q, w, hw_b,
        (belowPoset_le (P := RT.order (l + (n + k)))
          (hB := RT.embed_mem l (n + k) q₀ hq₀)).mpr
          ⟨hwa, ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp hw_b).2,
            ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp ((embQ n k).apply_mem_P ha_P)).2⟩,
        (belowPoset_le (P := RT.order (l + (n + k)))
          (hB := RT.embed_mem l (n + k) q₀ hq₀)).mpr
          ⟨hwb, ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp hw_b).2,
            ((hmem_bp (RT.embed_mem l (n + k) q₀ hq₀)).mp hb₀_b).2⟩⟩
  have hz_eq : ∀ n (H : Set ZFSet.{u}) (hH : IsGeneric (roPoset (S'.iters n).poset) H),
      let e := (roIso_of_dense_roMap (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)).symm
      val (e.toEmb.preimage H) (ForcingOrderIso.roEmbedName (Ts.order n) (Ts.z_name n)) =
        val H (iterZName S' n) := by
    intro n H hH e
    let H' := e.toEmb.preimage H
    have hH' : IsGeneric (roPoset (Ts.order n)) H' := e.toEmb.preimage_isGeneric hH
    obtain ⟨hGb, hH'_eq, -⟩ := roPreFilter_generic hH'
    obtain ⟨hG_ln, hqbG, -⟩ := below_to_generic (P := roPoset (S.iters (l + n)).poset)
      (hB := RT.embed_mem l n q₀ hq₀) hGb
    have hval_lhs : val H' (ForcingOrderIso.roEmbedName (Ts.order n) (Ts.z_name n)) =
        dropFirst l n (val (upwardBelow (roPoset (S.iters (l + n)).poset)
          (roPreFilter (Ts.order n) H')) (iterZName S (l + n))) := by
      have h1 := ForcingOrderIso.val_roEmbedName (Ts.order n) hGb (Ts.z_isName n).isName
      rw [hH'_eq] at h1
      rw [h1]
      exact val_dropFirstBelowName (roPoset (S.iters (l + n)).poset) (RT.embed_mem l n q₀ hq₀)
        hGb (iterZName_isName S (l + n)) hG_ln (iterZName_mem_tuples S (l + n) hG_ln)
    rw [hval_lhs]
    let G_ln := upwardBelow (roPoset (S.iters (l + n)).poset) (roPreFilter (Ts.order n) H')
    obtain ⟨hGn, _, hz_n_eq, _, _, _⟩ := hGn_spec n hG_ln
    have hGn_z : val (GnOf n G_ln) (iterZName S n) =
        dropFirst l n (val G_ln (iterZName S (l + n))) := by
      cases n with
      | zero =>
        exact func_ext
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp (iterZName_mem_tuples S 0 hGn))
          ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega 0)).mp
            (dropFirst_mem_tuples cantorRealsIn_mem (iterZName_mem_tuples S (l + 0) hG_ln)))
          fun _ hi ↦ (ZFSet.notMem_empty _ hi).elim
      | succ k => exact hz_n_eq (Nat.succ_pos k)
    rw [← hGn_z]
    obtain ⟨hHp, hH_eq, -⟩ := roPreFilter_generic hH
    obtain ⟨hGnp, hGn_eq, -⟩ := roPreFilter_generic hGn
    rw [← hH_eq, val_iterZName S' n hHp, ← hGn_eq, val_iterZName S n hGnp]
    have hbase_eq : (baseEmbedIter S' n).preimage (roPreFilter (S'.iters n).poset H) =
        (baseEmbedIter S n).preimage (roPreFilter (S.iters n).poset (GnOf n G_ln)) := by
      ext a
      have ha_iff : ∀ {P_tag₀ : TagPartition s.middle} {δ₀ : ZFSet.{u}}
          {S₀ : RemapStageData s c P_tag₀ δ₀} {G₀ : Set ZFSet.{u}},
          a ∈ (baseEmbedIter S₀ n).preimage G₀ ↔
          a ∈ (extraZeroLift s c n).P ∧ ZFSet.pair a ∅ ∈ G₀ := fun {P_tag₀ δ₀ S₀ G₀} ↦ by
        simp only [CompleteEmbedding.preimage, Set.mem_ofPred_eq]
        exact and_congr_right fun ha ↦ by
          rw [show apply (baseEmbedIter S₀ n).fn a = ZFSet.pair a ∅ from
            apply_eq_of_mem (isFunction_of_isFunc (baseEmbedIter S₀ n).isFunc)
              (Filling.pair_mem_pairSep.mpr ⟨ha, ZFSet.pair_mem_prod.mpr
                ⟨ha, mem_pool.mpr (s.base.empty_valid _)⟩, rfl⟩)]
      rw [ha_iff, ha_iff]; refine and_congr_right fun ha ↦ ?_
      have hpP : ZFSet.pair a ∅ ∈ (S'.iters n).poset.P :=
        ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid _)⟩
      have hres_e : restrict (∅ : ZFSet.{u}) δ = ∅ := by
        ext z; simp [mem_restrict]
      have hnd_e : δ ∉ dom (∅ : ZFSet.{u}) := by simp [mem_dom]
      have hfa : apply (f n) (ZFSet.pair a ∅) =
          mkCond n ∅ (roElem (S.iters n).poset (ZFSet.pair a ∅)) ∅ := by
        rw [hf_app n _ hpP a ∅ rfl]; simp [hres_e, hnd_e]
      have h1 : ZFSet.pair a ∅ ∈ roPreFilter (S'.iters n).poset H ↔
          apply (f n) (ZFSet.pair a ∅) ∈ H' := by
        have hfp_ro : apply (f n) (ZFSet.pair a ∅) ∈ (roPoset (Ts.order n)).P :=
          apply_mem_codomain (hf_f n) hpP
        have hset_eq : ZFSet.sep (fun p ↦ (roPoset (Ts.order n)).Le (apply (f n) p)
            (apply (f n) (ZFSet.pair a ∅))) (S'.iters n).poset.P =
            roElem (S'.iters n).poset (ZFSet.pair a ∅) := by
          ext q; rw [ZFSet.mem_sep, mem_roElem]
          refine and_congr_right fun hq ↦ ⟨fun hle r hr hrq ↦ ?_, fun hden_q ↦ ?_⟩
          · exact hinc n r hr _ hpP ⟨apply (f n) r, apply_mem_codomain (hf_f n) hr,
              (roPoset (Ts.order n)).le_refl _ (apply_mem_codomain (hf_f n) hr),
              (hmono n r hr q hq hrq).trans hle⟩
          · refine roPoset_le.mpr ⟨apply_mem_codomain (hf_f n) hq, hfp_ro, fun x hx ↦ ?_⟩
            have hxT := (mem_roCarrier.mp (apply_mem_codomain (hf_f n) hq)).2.1 hx
            refine (mem_roCarrier.mp hfp_ro).2.2.2 x hxT fun y hy hyx ↦ ?_
            obtain ⟨r, hr, hrf⟩ := hden n (roElem (Ts.order n) y) (roElem_mem_ro _ hy)
            have hcomp : (roPoset (Ts.order n)).Compat (apply (f n) r) (apply (f n) q) :=
              ⟨apply (f n) r, apply_mem_codomain (hf_f n) hr,
                (roPoset (Ts.order n)).le_refl _ (apply_mem_codomain (hf_f n) hr),
                hrf.trans ((roElem_le_iff_mem hy (apply_mem_codomain (hf_f n) hq)).mpr
                  (ro_down (apply_mem_codomain (hf_f n) hq) hx hyx))⟩
            obtain ⟨w, hw, hwr, hwq⟩ := hinc n r hr q hq hcomp
            obtain ⟨t, ht, htw, htp⟩ := hden_q w hw hwq
            obtain ⟨z, hz⟩ := ro_nonempty (apply_mem_codomain (hf_f n) ht)
            have hz_y := (roPoset_le.mp ((hmono n t ht r hr (htw.trans hwr)).trans hrf)).2.2 hz
            have hz_fp := (roPoset_le.mp (hmono n t ht _ hpP htp)).2.2 hz
            obtain ⟨u, hu, huz, huy⟩ := (mem_roElem.mp hz_y).2 z (mem_roElem.mp hz_y).1
              ((Ts.order n).le_refl _ (mem_roElem.mp hz_y).1)
            exact ⟨z, hz_fp, u, hu, huy, huz⟩
        have he_app : apply e.toEmb.fn (apply (f n) (ZFSet.pair a ∅)) =
            roElem (S'.iters n).poset (ZFSet.pair a ∅) := by
          let d := roIso_of_dense_roMap (hf_m n) (hf_f n) (hmono n) (hinc n) (hden n)
          rw [← hset_eq]
          exact apply_eq_of_mem (isFunction_of_isFunc d.invEmb.isFunc)
            (Filling.pair_mem_pairSep.mpr ⟨hfp_ro, hset_eq.symm ▸ roElem_mem_ro _ hpP, rfl⟩)
        have hmem_e : apply (f n) (ZFSet.pair a ∅) ∈ H' ↔
            roElem (S'.iters n).poset (ZFSet.pair a ∅) ∈ H := by
          rw [← he_app]; exact ⟨fun h ↦ h.2, fun h ↦ ⟨hfp_ro, h⟩⟩
        rw [hmem_e]
        have h' := (roElem_mem_roFilter_iff (S'.iters n).poset hHp hpP).symm
        rw [hH_eq] at h'; exact h'
      rw [h1, hfa, ← hH'_eq, hmem_ro_below_iff n hGb
        (by rw [← hfa]; exact apply_mem_codomain (hf_f n) hpP),
        hcond_mem_iff n (empty_mem _) (roElem_mem_ro _ (ZFSet.pair_mem_prod.mpr
          ⟨ha, mem_pool.mpr (s.base.empty_valid _)⟩)) (empty_mem _)
          (ZFSet.empty_subset _) (fun h ↦ (h rfl).elim) hG_ln]
      change (RT.embed l n q₀ ∈ G_ln ∧
        roElem (S.iters n).poset (ZFSet.pair a ∅) ∈ GnOf n G_ln ∧ _) ↔ _
      have h' := (roElem_mem_roFilter_iff (S.iters n).poset hGnp
        (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid _)⟩))
      rw [hGn_eq] at h'
      exact ⟨fun ⟨_, hr, _⟩ ↦ h'.mp hr, fun h ↦ ⟨hqbG, h'.mpr h, .inl rfl⟩⟩
    rw [hbase_eq]
  exact towerRO_of_dense_roMap_tower S' Ts embQ
    (fun n _ hp ↦ borelShiftEmb_zero R l hq₀ n hp)
    (fun m n k _ hp ↦ borelShiftEmb_comp R l hq₀ m n k hp)
    (fun n k _ hG ↦ borelShiftEmb_preimage_eq R l hq₀ n k hG)
    (fun n k p q hp hq ↦ by
      have hfe := apply_shift_borel_forget R l hq₀ n k hq
      have hfn := hfe ▸ apply_mem_codomain (Ts.proj n k).func hq
      rw [hfe, apply_borelShiftEmb R l hq₀ n k hp]
      exact borelShiftEmb_proj_compat R l hq₀ n k hp hq hfn)
    f hf_m hf_f hmono hinc hden hcompat hz_eq

end TopologyByExample.Forcing.CaptureWideModels
