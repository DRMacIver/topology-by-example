/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelCodeLift
public import TopologyByExample.Forcing.CaptureTheta.DetCodeRect
public import TopologyByExample.Forcing.CaptureTheta.CodeReading

/-!
# Code-level maximal Borel guides across `ReadTableTower`

Defines `liftedGuideCode`, the code-evaluated version of `liftedGuide` that
works cleanly when `x_n = val G_n (T.z_name n)` lies in `W_n \ W₀`:

1. `liftedGuideCode`: a positive Borel set `A ∈ positives W_n X (zfNat l)`
   with `A ⊆ B₀` belongs to `liftedGuideCode` at `(r, n)` iff it is
   represented by a `W₀`-Cantor code `C` on `n + l` at `x_n` whose operator
   image `Φ_r(n)(S ∩ X^{n+l})` has a `W₀`-Cantor code `D` satisfied by `x_n`.
2. `liftedGuideCode_top_mem`, `liftedGuideCode_inter_mem`,
   `liftedGuideCode_upward`, and `liftedGuideCode_decide`: full
   `BorelFilter` and `IsBorelUltra` axioms for `n > 0` (and `n = 0` directly
   via `L.ultra_zero`), all proved using `evalCodeOn_nonpos_false_zero` and
   `pos_of_mem_Φ_ext`.
3. `liftedGuideCode_covers`: every `A ∈ positives W_n X (zfNat l)` with
   `A ⊆ B₀` lies in `liftedGuideCode` at some `r ∈ aleph1In W₀` (via
   `exists_cantor_code_seq_of_read_table` + `L.covers_seed`).
4. `liftedGuideCode_mono`: coherence across right-padding `n → n + 1`
   (`A ∈ liftedGuideCode ... n → A ∈ liftedGuideCode ... (n + 1)` whenever
   `A ∈ W_{n+1}`), using `reindexCodeOf` + `L.padRight_disagree_nonpos` +
   `evalCodeOn_nonpos_false_zero`.
5. `liftedGuideCode_mem_ext`: `liftedGuideCode ∈ W_n` for every `r ∈ aleph1In W₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureBorelStep

/-! ### 1. Definition and small code helpers -/

/-- Pointwise upward absoluteness of Cantor-space `HasEval` across `V ⊆ W`. -/
theorem hasEval_cantor_mem_iff {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) {k : ℕ} {C A₁ A₂ t : ZFSet.{u}}
    (h₁ : HasEval V (cantorRealsIn V) (zfNat k) C A₁)
    (h₂ : HasEval W (cantorRealsIn W) (zfNat k) C A₂)
    (ht : t ∈ tuples V (cantorRealsIn V) (zfNat k)) :
    t ∈ A₁ ↔ t ∈ A₂ := by
  have h₂' := hasEval_trace (V := W) (X := cantorRealsIn V) (hVW cantorRealsIn_mem)
    (cantorRealsIn_sub_of_subset hVW) h₂
  rw [hasEval_mem_iff hVW cantorRealsIn_mem (zfNat_mem_omega k) h₁ h₂' t ht, ZFSet.mem_inter]
  exact ⟨fun h ↦ h.1,
    fun h ↦ ⟨h, tuples_sub_of_subset hVW cantorRealsIn_mem (zfNat_mem_omega k) ht⟩⟩

/-- Helper: `padDropMapCode n k l` maps `Fin (n + l)` into `Fin ((n + k) + l)`
by skipping coordinates `n, …, n + k - 1`. -/
def padDropMapCode (n k l : ℕ) : Fin (n + l) → Fin ((n + k) + l) := fun i ↦
  if h : i.val < n then ⟨i.val, by omega⟩ else ⟨i.val + k, by have := i.isLt; omega⟩

/-- `reindexTuple ((n + k) + l) (n + l) (padDropMapCode n k l)` maps
`concatTuple (n + k) l u z` to `concatTuple n l (drop u) z`. -/
theorem reindex_padDropCode_concat {V : Set ZFSet.{u}} [TransitiveModel V]
    {Y : ZFSet.{u}} (hY : Y ∈ V) {n k l : ℕ} {u z : ZFSet.{u}}
    (hu : u ∈ tuples V Y (zfNat (n + k))) (hz : z ∈ tuples V Y (zfNat l)) :
    reindexTuple ((n + k) + l) (n + l) (padDropMapCode n k l) (concatTuple (n + k) l u z) =
      concatTuple n l (reindexTuple (n + k) n (Fin.castLE (Nat.le_add_right n k)) u) z := by
  have hdrop := reindexTuple_mem_tuples hY (Fin.castLE (Nat.le_add_right n k)) hu
  have hct1 := concatTuple_mem_tuples hY hu hz
  have hct2 := concatTuple_mem_tuples hY hdrop hz
  refine func_ext
    ((mem_tuples hY (zfNat_mem_omega (n + l))).mp
      (reindexTuple_mem_tuples hY (padDropMapCode n k l) hct1))
    ((mem_tuples hY (zfNat_mem_omega (n + l))).mp hct2) fun idx hidx ↦ ?_
  obtain ⟨i, rfl⟩ := index_cases hidx
  rw [apply_reindexTuple (padDropMapCode n k l) _ i]
  by_cases hi : i.val < n
  · have hlt : i.val < n + k := by omega
    have hpd : (padDropMapCode n k l i).val = i.val := by simp [padDropMapCode, hi]
    rw [hpd, apply_concatTuple_lt' hlt, apply_concatTuple_lt' hi,
      apply_reindexTuple (Fin.castLE (Nat.le_add_right n k)) u ⟨i.val, hi⟩]
    rfl
  · have hpd : (padDropMapCode n k l i).val = (n + k) + (i.val - n) := by
      simp only [padDropMapCode, hi, dite_false]; omega
    have hge : i.val = n + (i.val - n) := by omega
    rw [hpd, apply_concatTuple_add' (by omega), hge, apply_concatTuple_add' (by omega)]
    congr 2; omega

/-- Helper: `dropLast n u = reindexTuple (n + 1) n (Fin.castLE _) u` for Cantor tuples. -/
theorem dropLast_eq_reindex_lgc {V : Set ZFSet.{u}} [TransitiveModel V]
    {Y : ZFSet.{u}} (hY : Y ∈ V) {n : ℕ} {u : ZFSet.{u}}
    (hu : u ∈ tuples V Y (zfNat (n + 1))) :
    dropLast n u = reindexTuple (n + 1) n (Fin.castLE (Nat.le_add_right n 1)) u := by
  have huf := (mem_tuples hY (zfNat_mem_omega (n + 1))).mp hu
  have hdf := (mem_tuples hY (zfNat_mem_omega n)).mp (dropLast_mem_tuples hY hu)
  refine func_ext hdf
    ((mem_tuples hY (zfNat_mem_omega n)).mp
      (reindexTuple_mem_tuples hY (Fin.castLE (Nat.le_add_right n 1)) hu)) fun idx hidx ↦ ?_
  obtain ⟨q, rfl⟩ := index_cases hidx
  rw [apply_reindexTuple (Fin.castLE (Nat.le_add_right n 1)) u q]
  exact apply_dropLast huf (zfNat_mem_iff.mpr q.isLt)

/-- Helper: `evalCodeOn` of `negCode C` in any extension `W ⊇ V`. -/
theorem evalCodeOn_negCode_of_sub {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
    (hVW : V ⊆ W) {n : ℕ} {C A z : ZFSet.{u}} (hCm : C ∈ V)
    (hEv : HasEval V (cantorRealsIn V) (zfNat n) C A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (negCode C) z ↔ ¬ evalCodeOn W n C z := by
  obtain ⟨A', -, hA'ev⟩ := hasEval_cantor_lift hVW hCm hEv
  exact evalCodeOn_negCode hA'ev hz

/-- Helper: `evalCodeOn` of `pairUnionCode V n C₁ C₂` in any extension `W ⊇ V`. -/
theorem evalCodeOn_pairUnionCode_of_sub {V W : Set ZFSet.{u}}
    [TransitiveModel V] [TransitiveModel W] (hVW : V ⊆ W) {n : ℕ}
    {C₁ C₂ A₁ A₂ z : ZFSet.{u}} (h1 : C₁ ∈ V) (h2 : C₂ ∈ V)
    (he₁ : HasEval V (cantorRealsIn V) (zfNat n) C₁ A₁)
    (he₂ : HasEval V (cantorRealsIn V) (zfNat n) C₂ A₂) :
    evalCodeOn W n (pairUnionCode V n C₁ C₂) z ↔
      evalCodeOn W n C₁ z ∨ evalCodeOn W n C₂ z := by
  obtain ⟨B₁, -, hB₁⟩ := hasEval_cantor_lift hVW h1 he₁
  obtain ⟨B₂, -, hB₂⟩ := hasEval_cantor_lift hVW h2 he₂
  have hu := hasEval_pairUnionCode_of_sub hVW h1 h2 hB₁ hB₂
  rw [evalCodeOn_iff_of_hasEval hu, evalCodeOn_iff_of_hasEval hB₁, evalCodeOn_iff_of_hasEval hB₂,
    ZFSet.mem_union]

/-- Helper: `pairUnionCode V n C₁ C₂ ∈ V`. -/
theorem pairUnionCode_mem_lgc {V : Set ZFSet.{u}} [TransitiveModel V]
    {n : ℕ} {C₁ C₂ : ZFSet.{u}} (h1 : C₁ ∈ V) (h2 : C₂ ∈ V) :
    pairUnionCode V n C₁ C₂ ∈ V := by
  have hcb : codeBase.{u} (zfNat n) ∈ V :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  unfold pairUnionCode
  refine unionCode_mem n (pairSep_mem (by zfdef) omega_mem (powersetIn_mem hcb))

/-- Helper: `topCode V n ∈ V`. -/
theorem topCode_mem_lgc {V : Set ZFSet.{u}} [TransitiveModel V] (n : ℕ) :
    topCode V n ∈ V := by
  unfold topCode emptyCode
  exact negCode_mem (pairInterCode_mem_bcl (cylCode_mem 0 0 0) (cylCode_mem 0 0 1))

/-- Helper: `evalCodeOn_pairInterCode_sub` implication for `D₁ ∧ ¬ D₂`. -/
private theorem evalCodeOn_of_diff_nonpos {M : CTM.{u}} {X : ZFSet.{u}}
    (T : ReadTableTower M X) {n : ℕ} (hn : 0 < n)
    {G₀ G_n : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n)
    (hproj : projImage (T.order 0) (T.forget 0 n) G_n = G₀)
    {D₁ U₁ D₂ U₂ : ZFSet.{u}}
    (hD₁m : D₁ ∈ (M.extend (T.order 0) hG₀).carrier)
    (hD₁ev : HasEval (M.extend (T.order 0) hG₀).carrier
      (cantorRealsIn (M.extend (T.order 0) hG₀).carrier) (zfNat n) D₁ U₁)
    (hD₂m : D₂ ∈ (M.extend (T.order 0) hG₀).carrier)
    (hD₂ev : HasEval (M.extend (T.order 0) hG₀).carrier
      (cantorRealsIn (M.extend (T.order 0) hG₀).carrier) (zfNat n) D₂ U₂)
    (hnp : ¬ Positive (M.extend (T.order 0) hG₀).carrier X (zfNat n)
      ((U₁ ∩ ((tuples (M.extend (T.order 0) hG₀).carrier
        (cantorRealsIn (M.extend (T.order 0) hG₀).carrier) (zfNat n)) \ U₂)) ∩
        tuples (M.extend (T.order 0) hG₀).carrier X (zfNat n)))
    (htrue : evalCodeOn (M.extend (T.order n) hG_n).carrier n D₁ (val G_n (T.z_name n))) :
    evalCodeOn (M.extend (T.order n) hG_n).carrier n D₂ (val G_n (T.z_name n)) := by
  have _ := hn
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  have hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) := by
    simpa [Nat.zero_add] using T.proj 0 n
  have hW₀W : W₀ ⊆ (M.extend (T.order n) hG_n).carrier := by
    have hsub := projImage_ext_sub hπ hG_n
    have haux : ∀ {A B : Set ZFSet.{u}} (_ : A = B)
        (h1 : IsGeneric (T.order 0) A) (h2 : IsGeneric (T.order 0) B),
        (M.extend (T.order 0) h1).carrier ⊆ (M.extend (T.order n) hG_n).carrier →
        (M.extend (T.order 0) h2).carrier ⊆ (M.extend (T.order n) hG_n).carrier := by
      intro _ _ he _ _ h; subst he; exact h
    exact haux hproj (projImage_generic hπ hG_n) hG₀ hsub
  have hx₀ : X ∈ W₀ := subset_genericExtension _ hG₀.one_mem T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hG₀.one_mem))
  have hnD₂m : negCode D₂ ∈ W₀ := negCode_mem hD₂m
  have hnD₂ev := hasEval_negCode cantorRealsIn_mem hD₂ev
  let Cbad := pairInterCode W₀ n D₁ (negCode D₂)
  have hCbad_m : Cbad ∈ W₀ := pairInterCode_mem_bcl hD₁m hnD₂m
  have hCbad_ev := hasEval_trace hx₀ hXsub₀
    (hasEval_pairInterCode cantorRealsIn_mem hD₁m hnD₂m hD₁ev hnD₂ev)
  by_contra hfalse
  have hbad_true : evalCodeOn (M.extend (T.order n) hG_n).carrier n Cbad (val G_n (T.z_name n)) :=
    (evalCodeOn_pairInterCode_sub hW₀W n hD₁m hnD₂m hD₁ev hnD₂ev).mpr
      ⟨htrue, (evalCodeOn_negCode_of_sub hW₀W hD₂m hD₂ev (T.z_mem_tuples n G_n hG_n)).mpr hfalse⟩
  exact evalCodeOn_nonpos_false_zero T n hG₀ hG_n hproj hCbad_m hCbad_ev hnp hbad_true

/-- Helper: `B \ A ∈ borel V X l` when `A, B ∈ borel V X l`. -/
private theorem borel_sdiff_lgc {V : Set ZFSet.{u}} [TransitiveModel V] {X l A B : ZFSet.{u}}
    (hx : X ∈ V) (hl : l ∈ V) (hB : B ∈ borel V X l) (hA : A ∈ borel V X l) :
    B \ A ∈ borel V X l := by
  have heq : B \ A = B ∩ neg (tuples V X l) A := by
    ext z; simp only [ZFSet.mem_sdiff, ZFSet.mem_inter, neg, ZFSet.mem_sep]
    exact ⟨fun ⟨hzB, hzA⟩ ↦ ⟨hzB, borel_sub hx hl hB hzB, hzA⟩, fun ⟨hzB, _, hzA⟩ ↦ ⟨hzB, hzA⟩⟩
  rw [heq]; exact borel_inter hx hl hB ((borel_closed hx hl).compl A hA)

/-- Code-evaluated lifted Borel guide in `W_n` for `n > 0` (and directly from
`L.ultra_zero r` when `n = 0`). -/
def liftedGuideCode (W₀ W_n : Set ZFSet.{u}) [TransitiveModel W₀] [TransitiveModel W_n]
    (X B₀ Φ_tab r x_n : ZFSet.{u}) (l n : ℕ) : ZFSet.{u} :=
  if n = 0 then
    ZFSet.sep (fun A ↦ (∅ : ZFSet.{u}) ∈ apply (apply Φ_tab (ZFSet.pair r (zfNat 0))) A)
      (ZFSet.sep (fun A ↦ A ⊆ B₀) (positives W₀ X (zfNat l)))
  else
    ZFSet.sep (fun A ↦ A ⊆ B₀ ∧
      ∃ C ∈ W₀, ∃ S ∈ W₀, ∃ D ∈ W₀, ∃ U ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C S ∧
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) D U ∧
        U ∩ tuples W₀ X (zfNat n) =
          apply (apply Φ_tab (ZFSet.pair r (zfNat n))) (S ∩ tuples W₀ X (zfNat (n + l))) ∧
        evalCodeOn W_n n D x_n ∧
        (∀ z ∈ B₀, z ∈ A ↔ evalCodeOn W_n (n + l) C (concatTuple n l x_n z)))
      (positives W_n X (zfNat l))

/-- Membership characterization for `liftedGuideCode` when `0 < n`. -/
theorem mem_liftedGuideCode_pos {W₀ W_n : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W_n]
    {X B₀ Φ_tab r x_n A : ZFSet.{u}} {l n : ℕ} (hn : 0 < n) :
    A ∈ liftedGuideCode W₀ W_n X B₀ Φ_tab r x_n l n ↔
      A ∈ positives W_n X (zfNat l) ∧ A ⊆ B₀ ∧
      ∃ C ∈ W₀, ∃ S ∈ W₀, ∃ D ∈ W₀, ∃ U ∈ W₀,
        HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C S ∧
        HasEval W₀ (cantorRealsIn W₀) (zfNat n) D U ∧
        U ∩ tuples W₀ X (zfNat n) =
          apply (apply Φ_tab (ZFSet.pair r (zfNat n))) (S ∩ tuples W₀ X (zfNat (n + l))) ∧
        evalCodeOn W_n n D x_n ∧
        (∀ z ∈ B₀, z ∈ A ↔ evalCodeOn W_n (n + l) C (concatTuple n l x_n z)) := by
  unfold liftedGuideCode; simp [Nat.ne_of_gt hn, ZFSet.mem_sep]

/-- Helper: `W₀ ⊆ W_n` from projection. -/
private theorem sub_of_proj_lgc {M : CTM.{u}} {X : ZFSet.{u}}
    (T : ReadTableTower M X) (n : ℕ)
    {G₀ G_n : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n)
    (hproj : projImage (T.order 0) (T.forget 0 n) G_n = G₀) :
    (M.extend (T.order 0) hG₀).carrier ⊆ (M.extend (T.order n) hG_n).carrier := by
  have hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) := by
    simpa [Nat.zero_add] using T.proj 0 n
  have hsub := projImage_ext_sub hπ hG_n
  have haux : ∀ {A B : Set ZFSet.{u}} (_ : A = B)
      (h1 : IsGeneric (T.order 0) A) (h2 : IsGeneric (T.order 0) B),
      (M.extend (T.order 0) h1).carrier ⊆ (M.extend (T.order n) hG_n).carrier →
      (M.extend (T.order 0) h2).carrier ⊆ (M.extend (T.order n) hG_n).carrier := by
    intro _ _ he _ _ h; subst he; exact h
  exact haux hproj (projImage_generic hπ hG_n) hG₀ hsub

/-- Helper: every `A ∈ liftedGuideCode` (for `0 < n`) lies in `positives W_n X (zfNat l)`
and `A ⊆ B₀`. -/
theorem liftedGuideCode_sub {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {G₀ G_n : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    {r A : ZFSet.{u}}
    (hA : A ∈ liftedGuideCode (M.extend (T.order 0) hG₀).carrier
      (M.extend (T.order n) hG_n).carrier X B₀ L.Φ_tab r (val G_n (T.z_name n)) l n) :
    A ∈ positives (M.extend (T.order n) hG_n).carrier X (zfNat l) ∧ A ⊆ B₀ := by
  have h := (mem_liftedGuideCode_pos hn).mp hA
  exact ⟨h.1, h.2.1⟩

/-- Stage-0 `IsBorelUltra` directly from `L.ultra_zero`. -/
theorem liftedGuideCode_zero_isBorelUltra {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {l : ℕ}
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    {r : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend (T.order 0) hG₀).carrier) :
    IsBorelUltra (M.extend (T.order 0) hG₀).carrier X (zfNat l) B₀
      (liftedGuideCode (M.extend (T.order 0) hG₀).carrier
        (M.extend (T.order 0) hG₀).carrier X B₀ L.Φ_tab r (val G₀ (T.z_name 0)) l 0) := by
  unfold liftedGuideCode; simp only [ite_true]
  exact L.ultra_zero r hr

/-! ### 2. `IsBorelUltra` for `liftedGuideCode` -/

set_option linter.longDeclaration false in
/-- `liftedGuideCode` is a maximal Borel ultrafilter `IsBorelUltra` on `B₀`
in `W_n = M[G_n]` for every `0 < n` and every `r ∈ aleph1In W₀`. -/
theorem liftedGuideCode_isBorelUltra {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {G₀ G_n : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n)
    (hproj : projImage (T.order 0) (T.forget 0 n) G_n = G₀)
    (hpe : HasPosExt (M.extend (T.order 0) hG₀).carrier X)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend (T.order 0) hG₀).carrier X (zfNat l))
    (hB₀_pos : B₀ ∈ positives (M.extend (T.order n) hG_n).carrier X (zfNat l))
    {r : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend (T.order 0) hG₀).carrier) :
    IsBorelUltra (M.extend (T.order n) hG_n).carrier X (zfNat l) B₀
      (liftedGuideCode (M.extend (T.order 0) hG₀).carrier
        (M.extend (T.order n) hG_n).carrier X B₀ L.Φ_tab r (val G_n (T.z_name n)) l n) := by
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  let W_n := (M.extend (T.order n) hG_n).carrier
  let x_n := val G_n (T.z_name n)
  let F := liftedGuideCode W₀ W_n X B₀ L.Φ_tab r x_n l n
  have hW₀W : W₀ ⊆ W_n := sub_of_proj_lgc T n hG₀ hG_n hproj
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hx₀ : X ∈ W₀ := hMW₀ T.X_mem
  have hxW : X ∈ W_n := hW₀W hx₀
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hXsubW : X ⊆ cantorRealsIn W_n :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset (hMW₀.trans hW₀W))
  have hnm₀ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hlm₀ : zfNat.{u} l ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  have hnlm₀ : zfNat.{u} (n + l) ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l))
  have hlmW : zfNat.{u} l ∈ W_n := hW₀W hlm₀
  have hB₀sub : B₀ ⊆ tuples W₀ X (zfNat l) := borel_sub hx₀ hlm₀ (mem_positives.mp hB₀).1
  have hB₀subW : B₀ ⊆ tuples W_n X (zfNat l) := borel_sub hxW hlmW (mem_positives.mp hB₀_pos).1
  have hxn_cr : x_n ∈ tuples W_n (cantorRealsIn W_n) (zfNat n) := T.z_mem_tuples n G_n hG_n
  have hread_one : ∀ A ∈ borel W_n X (zfNat l),
      ∃ C ∈ W₀, ∃ S ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C S ∧
        ∀ z ∈ tuples W_n X (zfNat l),
          z ∈ A ↔ evalCodeOn W_n (n + l) C (concatTuple n l x_n z) := by
    intro A hAb
    have hAm : A ∈ W_n := TransitiveModel.trans (borel_mem X hxW (zfNat l) hlmW) hAb
    let Rseq := ZFSet.prod ZFSet.omega.{u} {A}
    have hRseq_m : Rseq ∈ W_n := prod_mem omega_mem (singleton_mem hAm)
    have hRseq_f : ZFSet.IsFunc ZFSet.omega.{u} (borel W_n X (zfNat l)) Rseq :=
      ⟨fun z hz ↦ by
          obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
          rw [ZFSet.mem_singleton.mp ha]
          exact ZFSet.pair_mem_prod.mpr ⟨hm, hAb⟩,
       fun m hm ↦ ⟨A, ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.mem_singleton.mpr rfl⟩,
          fun a ha ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp ha).2⟩⟩
    obtain ⟨f_read, hf_m, hf_f, hf_ev, hf_read⟩ := T.read_tab n hn G₀ hG₀
    obtain ⟨Cseq, hCseq, hCev, hCiff⟩ := exists_cantor_code_seq_of_read_table
      (T.ccc n) hMW₀ hx₀ hXsub₀ hn hG_n hW₀W hf_m hf_f hf_ev
      (fun q hq ↦ hf_read G_n hG_n hproj q hq) hxn_cr
      ((mem_funsIn omega_mem (borel_mem X hxW (zfNat l) hlmW)).mpr ⟨hRseq_m, hRseq_f⟩)
    obtain ⟨S, hSm, hSev⟩ := hCev (zfNat 0) (zfNat_mem_omega 0)
    have hCm : apply Cseq (zfNat 0) ∈ W₀ :=
      TransitiveModel.trans (powersetIn_mem (codeBase_mem hnlm₀))
        (apply_mem_codomain ((mem_funsIn omega_mem
          (powersetIn_mem (codeBase_mem hnlm₀))).mp hCseq).2 (zfNat_mem_omega 0))
    have hR0 : apply Rseq (zfNat 0) = A := apply_eq_of_mem (isFunction_of_isFunc hRseq_f)
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, ZFSet.mem_singleton.mpr rfl⟩)
    exact ⟨apply Cseq (zfNat 0), hCm, S, hSm, hSev, fun z hz ↦ by
      rw [← hR0]; exact hCiff (zfNat 0) (zfNat_mem_omega 0) z hz⟩
  have hcode_pos_in_F : ∀ {A C S D U : ZFSet.{u}}, A ⊆ B₀ →
      C ∈ W₀ → S ∈ W₀ → D ∈ W₀ → U ∈ W₀ →
      HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C S →
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) D U →
      U ∩ tuples W₀ X (zfNat n) =
        apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) (S ∩ tuples W₀ X (zfNat (n + l))) →
      evalCodeOn W_n n D x_n →
      (∀ z ∈ B₀, z ∈ A ↔ evalCodeOn W_n (n + l) C (concatTuple n l x_n z)) →
      A ∈ borel W_n X (zfNat l) →
      A ∈ F := by
    intro A C S D U hAB hCm hSm hDm hUm hCS hDU hUeq hDtrue hiff hAb
    have hpos_sep := pos_of_mem_Φ_ext T hn hG₀ hG_n hproj hpe L hB₀ hr hCm hCS hDm hDU hUeq hDtrue
    have heq_sep : ZFSet.sep (fun z ↦ evalCodeOn W_n (n + l) C (concatTuple n l x_n z)) B₀ = A := by
      ext z; simp only [ZFSet.mem_sep]
      exact ⟨fun ⟨hzB, he⟩ ↦ (hiff z hzB).mpr he, fun hzA ↦ ⟨hAB hzA, (hiff z (hAB hzA)).mp hzA⟩⟩
    rw [heq_sep] at hpos_sep
    exact (mem_liftedGuideCode_pos hn).mpr
      ⟨mem_positives.mpr ⟨hAb, hpos_sep⟩, hAB, C, hCm, S, hSm, D, hDm, U, hUm,
        hCS, hDU, hUeq, hDtrue, hiff⟩
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · -- sub
    intro A hA
    have h := (mem_liftedGuideCode_pos hn).mp hA
    exact ⟨h.1, h.2.1⟩
  · -- top_mem
    let C := topCode W₀ (n + l)
    let D := topCode W₀ n
    have hCm : C ∈ W₀ := topCode_mem_lgc (n + l)
    have hDm : D ∈ W₀ := topCode_mem_lgc n
    have hCS : HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C
        (tuples W₀ (cantorRealsIn W₀) (zfNat (n + l))) :=
      hasEval_topCode_of_sub (fun _ h ↦ h) (by omega)
    have hDU : HasEval W₀ (cantorRealsIn W₀) (zfNat n) D
        (tuples W₀ (cantorRealsIn W₀) (zfNat n)) :=
      hasEval_topCode_of_sub (fun _ h ↦ h) hn
    have hS_eq : tuples W₀ (cantorRealsIn W₀) (zfNat (n + l)) ∩ tuples W₀ X (zfNat (n + l)) =
        tuples W₀ X (zfNat (n + l)) :=
      ZFSet.ext fun t ↦ by
        simp only [ZFSet.mem_inter]
        exact ⟨And.right, fun ht ↦ ⟨tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega _) ht, ht⟩⟩
    have hU_eq : tuples W₀ (cantorRealsIn W₀) (zfNat n) ∩ tuples W₀ X (zfNat n) =
        apply (apply L.Φ_tab (ZFSet.pair r (zfNat n)))
          (tuples W₀ (cantorRealsIn W₀) (zfNat (n + l)) ∩ tuples W₀ X (zfNat (n + l))) := by
      rw [hS_eq]
      have hXb : tuples W₀ X (zfNat (n + l)) ∈ borel W₀ X (zfNat (n + l)) :=
        (hasEval_trace hx₀ hXsub₀ hCS).borel hx₀ hnlm₀ |> fun h ↦ by rwa [hS_eq] at h
      ext u; simp only [ZFSet.mem_inter]
      constructor
      · rintro ⟨_, hu⟩
        exact L.top_mem_Φ r hr hXb hu fun z hz ↦ concatTuple_mem_tuples hx₀ hu (hB₀sub hz)
      · intro huΦ
        have hu := ZFSet.pair_mem_prod.mp ((L.Φ_func r hr n).1
          (pair_apply_mem (isFunction_of_isFunc (L.Φ_func r hr n))
            ((dom_eq_of_isFunc (L.Φ_func r hr n)).symm ▸ hXb)) )
        have hdom := apply_mem_codomain (L.Φ_func r hr n) hXb
        have hut := borel_sub hx₀ hnm₀ hdom huΦ
        exact ⟨tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega _) hut, hut⟩
    have hDtrue : evalCodeOn W_n n D x_n := by
      have htopW : HasEval W_n (cantorRealsIn W_n) (zfNat n) D
          (tuples W_n (cantorRealsIn W_n) (zfNat n)) :=
        hasEval_topCode_of_sub hW₀W hn
      exact (evalCodeOn_iff_of_hasEval htopW).mpr hxn_cr
    have hCtrue : ∀ z ∈ B₀, z ∈ B₀ ↔ evalCodeOn W_n (n + l) C (concatTuple n l x_n z) := by
      intro z hz
      have htopW : HasEval W_n (cantorRealsIn W_n) (zfNat (n + l)) C
          (tuples W_n (cantorRealsIn W_n) (zfNat (n + l))) :=
        hasEval_topCode_of_sub hW₀W (by omega)
      have hcr_z := tuples_sub_cantor hxW hXsubW _ (zfNat_mem_omega l) (hB₀subW hz)
      exact ⟨fun _ ↦ (evalCodeOn_iff_of_hasEval htopW).mpr
          (concatTuple_mem_tuples cantorRealsIn_mem hxn_cr hcr_z), fun _ ↦ hz⟩
    exact (mem_liftedGuideCode_pos hn).mpr ⟨hB₀_pos, fun _ h ↦ h,
      C, hCm, _, hasEval_mem_val hCS, D, hDm, _, hasEval_mem_val hDU,
      hCS, hDU, hU_eq, hDtrue, hCtrue⟩
  · -- inter_mem
    intro A₁ h₁ A₂ h₂
    obtain ⟨hA₁p, hAB₁, C₁, hC₁m, S₁, hS₁m, D₁, hD₁m, U₁, hU₁m, hCS₁, hDU₁, hU₁eq, hD₁t, hiff₁⟩ :=
      (mem_liftedGuideCode_pos hn).mp h₁
    obtain ⟨hA₂p, _, C₂, hC₂m, S₂, hS₂m, D₂, hD₂m, U₂, hU₂m, hCS₂, hDU₂, hU₂eq, hD₂t, hiff₂⟩ :=
      (mem_liftedGuideCode_pos hn).mp h₂
    let C₃ := pairInterCode W₀ (n + l) C₁ C₂
    have hC₃m : C₃ ∈ W₀ := pairInterCode_mem_bcl hC₁m hC₂m
    have hCS₃ := hasEval_pairInterCode cantorRealsIn_mem hC₁m hC₂m hCS₁ hCS₂
    have hS₃m : S₁ ∩ S₂ ∈ W₀ := inter_mem hS₁m hS₂m
    let R₁ := S₁ ∩ tuples W₀ X (zfNat (n + l))
    let R₂ := S₂ ∩ tuples W₀ X (zfNat (n + l))
    let R₃ := (S₁ ∩ S₂) ∩ tuples W₀ X (zfNat (n + l))
    have hR₁b : R₁ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₁).borel hx₀ hnlm₀
    have hR₂b : R₂ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₂).borel hx₀ hnlm₀
    have hR₃b : R₃ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₃).borel hx₀ hnlm₀
    let Φ₃ := apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₃
    have hΦ₃b : Φ₃ ∈ borel W₀ X (zfNat n) := apply_mem_codomain (L.Φ_func r hr n) hR₃b
    obtain ⟨D₃, hD₃m, U₃, hU₃b, hDU₃, hU₃eq⟩ := exists_cantor_code_of_borel hx₀ hXsub₀ hn hΦ₃b
    have hU₃m : U₃ ∈ W₀ :=
      TransitiveModel.trans (borel_mem (cantorRealsIn W₀) cantorRealsIn_mem (zfNat n) hnm₀) hU₃b
    let D₁₂ := pairInterCode W₀ n D₁ D₂
    have hD₁₂m : D₁₂ ∈ W₀ := pairInterCode_mem_bcl hD₁m hD₂m
    have hDU₁₂ := hasEval_pairInterCode cantorRealsIn_mem hD₁m hD₂m hDU₁ hDU₂
    have hD₁₂t : evalCodeOn W_n n D₁₂ x_n :=
      (evalCodeOn_pairInterCode_sub hW₀W n hD₁m hD₂m hDU₁ hDU₂).mpr ⟨hD₁t, hD₂t⟩
    have hnp : ¬ Positive W₀ X (zfNat n)
        (((U₁ ∩ U₂) ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ U₃)) ∩
          tuples W₀ X (zfNat n)) := by
      intro hpos
      obtain ⟨u, hut, _, _, hum⟩ := hpos ∅ (empty_mem W₀) (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
        isCountableIn_empty
      have h12 := ZFSet.mem_inter.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).1
      have hnot : u ∉ U₃ :=
        (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).2).2
      have hm1 : u ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₁ :=
        hU₁eq ▸ ZFSet.mem_inter.mpr ⟨h12.1, hut⟩
      have hm2 : u ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₂ :=
        hU₂eq ▸ ZFSet.mem_inter.mpr ⟨h12.2, hut⟩
      have h3 : u ∈ Φ₃ := L.inter_mem_Φ r hr hR₁b hR₂b hR₃b hut hm1 hm2 fun _ _ ⟨hz1, hz2⟩ ↦
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hz1).1,
          (ZFSet.mem_inter.mp hz2).1⟩, (ZFSet.mem_inter.mp hz1).2⟩
      exact hnot (ZFSet.mem_inter.mp (hU₃eq.symm ▸ h3)).1
    have hD₃t := evalCodeOn_of_diff_nonpos T hn hG₀ hG_n hproj hD₁₂m hDU₁₂ hD₃m hDU₃ hnp hD₁₂t
    have hiff₃ : ∀ z ∈ B₀, z ∈ A₁ ∩ A₂ ↔ evalCodeOn W_n (n + l) C₃ (concatTuple n l x_n z) := by
      intro z hz
      rw [ZFSet.mem_inter, hiff₁ z hz, hiff₂ z hz,
        evalCodeOn_pairInterCode_sub hW₀W (n + l) hC₁m hC₂m hCS₁ hCS₂]
    exact hcode_pos_in_F (fun _ hz ↦ hAB₁ (ZFSet.mem_inter.mp hz).1)
      hC₃m hS₃m hD₃m hU₃m hCS₃ hDU₃ hU₃eq hD₃t hiff₃
      (borel_inter hxW hlmW (mem_positives.mp hA₁p).1 (mem_positives.mp hA₂p).1)
  · -- upward
    intro A hAF A' hA'p hA'B hAA'
    obtain ⟨_, hAB, C₁, hC₁m, S₁, hS₁m, D₁, hD₁m, U₁, hU₁m, hCS₁, hDU₁, hU₁eq, hD₁t, hiff₁⟩ :=
      (mem_liftedGuideCode_pos hn).mp hAF
    obtain ⟨C₂, hC₂m, S₂, hS₂m, hCS₂, hiff₂⟩ := hread_one A' (mem_positives.mp hA'p).1
    let R₁ := S₁ ∩ tuples W₀ X (zfNat (n + l))
    let R₂ := S₂ ∩ tuples W₀ X (zfNat (n + l))
    have hR₁b : R₁ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₁).borel hx₀ hnlm₀
    let C₃ := pairUnionCode W₀ (n + l) C₁ C₂
    have hC₃m : C₃ ∈ W₀ := pairUnionCode_mem_lgc hC₁m hC₂m
    have hCS₃ : HasEval W₀ (cantorRealsIn W₀) (zfNat (n + l)) C₃ (S₁ ∪ S₂) :=
      hasEval_pairUnionCode_of_sub (fun _ h ↦ h) hC₁m hC₂m hCS₁ hCS₂
    have hS₃m : S₁ ∪ S₂ ∈ W₀ := union_mem hS₁m hS₂m
    let R₃ := (S₁ ∪ S₂) ∩ tuples W₀ X (zfNat (n + l))
    have hR₃b : R₃ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₃).borel hx₀ hnlm₀
    let Φ₃ := apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₃
    have hΦ₃b : Φ₃ ∈ borel W₀ X (zfNat n) := apply_mem_codomain (L.Φ_func r hr n) hR₃b
    obtain ⟨D₃, hD₃m, U₃, hU₃b, hDU₃, hU₃eq⟩ := exists_cantor_code_of_borel hx₀ hXsub₀ hn hΦ₃b
    have hU₃m : U₃ ∈ W₀ :=
      TransitiveModel.trans (borel_mem (cantorRealsIn W₀) cantorRealsIn_mem (zfNat n) hnm₀) hU₃b
    have hnp : ¬ Positive W₀ X (zfNat n)
        ((U₁ ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ U₃)) ∩ tuples W₀ X (zfNat n)) := by
      intro hpos
      obtain ⟨u, hut, _, _, hum⟩ := hpos ∅ (empty_mem W₀) (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
        isCountableIn_empty
      have h1 : u ∈ U₁ ∩ tuples W₀ X (zfNat n) :=
        ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).1, hut⟩
      have hnot : u ∉ U₃ :=
        (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).2).2
      rw [hU₁eq] at h1
      have h3 : u ∈ Φ₃ := L.inter_mem_Φ r hr hR₁b hR₁b hR₃b hut h1 h1 fun _ _ hz ↦
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mp hz.1).1),
          (ZFSet.mem_inter.mp hz.1).2⟩
      rw [← hU₃eq] at h3
      exact hnot (ZFSet.mem_inter.mp h3).1
    have hD₃t := evalCodeOn_of_diff_nonpos T hn hG₀ hG_n hproj hD₁m hDU₁ hD₃m hDU₃ hnp hD₁t
    have hiff₃ : ∀ z ∈ B₀, z ∈ A' ↔ evalCodeOn W_n (n + l) C₃ (concatTuple n l x_n z) := by
      intro z hz
      rw [evalCodeOn_pairUnionCode_of_sub hW₀W hC₁m hC₂m hCS₁ hCS₂,
        ← hiff₁ z hz, ← hiff₂ z (hB₀subW hz)]
      exact ⟨fun h ↦ .inr h, fun h ↦ h.elim (fun h1 ↦ hAA' h1) id⟩
    exact (mem_liftedGuideCode_pos hn).mpr ⟨hA'p, hA'B,
      C₃, hC₃m, S₁ ∪ S₂, hS₃m, D₃, hD₃m, U₃, hU₃m, hCS₃, hDU₃, hU₃eq, hD₃t, hiff₃⟩
  · -- decide
    intro A hAp hAB
    have hAb : A ∈ borel W_n X (zfNat l) := (mem_positives.mp hAp).1
    obtain ⟨C₁, hC₁m, S₁, hS₁m, hCS₁, hiff₁⟩ := hread_one A hAb
    let C₂ := negCode C₁
    let S₂ := tuples W₀ (cantorRealsIn W₀) (zfNat (n + l)) \ S₁
    have hC₂m : C₂ ∈ W₀ := negCode_mem hC₁m
    have hCS₂ := hasEval_negCode cantorRealsIn_mem hCS₁
    have hS₂m : S₂ ∈ W₀ := hasEval_mem_val hCS₂
    let R₁ := S₁ ∩ tuples W₀ X (zfNat (n + l))
    let R₂ := S₂ ∩ tuples W₀ X (zfNat (n + l))
    have hR₁b : R₁ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₁).borel hx₀ hnlm₀
    have hR₂b : R₂ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₂).borel hx₀ hnlm₀
    let Φ₁ := apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₁
    let Φ₂ := apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₂
    have hΦ₁b : Φ₁ ∈ borel W₀ X (zfNat n) := apply_mem_codomain (L.Φ_func r hr n) hR₁b
    have hΦ₂b : Φ₂ ∈ borel W₀ X (zfNat n) := apply_mem_codomain (L.Φ_func r hr n) hR₂b
    obtain ⟨D₁, hD₁m, U₁, hU₁b, hDU₁, hU₁eq⟩ := exists_cantor_code_of_borel hx₀ hXsub₀ hn hΦ₁b
    obtain ⟨D₂, hD₂m, U₂, hU₂b, hDU₂, hU₂eq⟩ := exists_cantor_code_of_borel hx₀ hXsub₀ hn hΦ₂b
    have hU₁m : U₁ ∈ W₀ :=
      TransitiveModel.trans (borel_mem (cantorRealsIn W₀) cantorRealsIn_mem (zfNat n) hnm₀) hU₁b
    have hU₂m : U₂ ∈ W₀ :=
      TransitiveModel.trans (borel_mem (cantorRealsIn W₀) cantorRealsIn_mem (zfNat n) hnm₀) hU₂b
    let Du := pairUnionCode W₀ n D₁ D₂
    have hDum : Du ∈ W₀ := pairUnionCode_mem_lgc hD₁m hD₂m
    have hDu_ev := hasEval_pairUnionCode_of_sub (fun _ h ↦ h) hD₁m hD₂m hDU₁ hDU₂
    have hcov_empty : ¬ Positive W₀ X (zfNat n)
        ((tuples W₀ (cantorRealsIn W₀) (zfNat n) \ (U₁ ∪ U₂)) ∩ tuples W₀ X (zfNat n)) := by
      intro hpos
      obtain ⟨u, hut, _, _, hum⟩ := hpos ∅ (empty_mem W₀) (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)
        isCountableIn_empty
      have hnot := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp hum).1).2
      have hdis := L.decide_mem_Φ r hr hR₁b hR₂b hut fun z hz ↦ by
        by_cases hm : concatTuple n l u z ∈ S₁
        · exact .inl (ZFSet.mem_inter.mpr ⟨hm, concatTuple_mem_tuples hx₀ hut (hB₀sub hz)⟩)
        · exact .inr (ZFSet.mem_inter.mpr ⟨ZFSet.mem_sdiff.mpr
            ⟨tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega _)
              (concatTuple_mem_tuples hx₀ hut (hB₀sub hz)), hm⟩,
            concatTuple_mem_tuples hx₀ hut (hB₀sub hz)⟩)
      exact hnot (by
        rcases hdis with h1 | h2
        · have h1' : u ∈ Φ₁ := h1
          exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mp (hU₁eq.symm ▸ h1')).1)
        · have h2' : u ∈ Φ₂ := h2
          exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_inter.mp (hU₂eq.symm ▸ h2')).1))
    have hDu_true : evalCodeOn W_n n Du x_n := by
      by_contra hno
      have hneg_ev := hasEval_trace hx₀ hXsub₀ (hasEval_negCode cantorRealsIn_mem hDu_ev)
      exact evalCodeOn_nonpos_false_zero T n hG₀ hG_n hproj (negCode_mem hDum) hneg_ev hcov_empty
        ((evalCodeOn_negCode_of_sub hW₀W hDum hDu_ev hxn_cr).mpr hno)
    rcases (evalCodeOn_pairUnionCode_of_sub hW₀W hD₁m hD₂m hDU₁ hDU₂).mp hDu_true with h1 | h2
    · exact .inl (hcode_pos_in_F hAB hC₁m hS₁m hD₁m hU₁m hCS₁ hDU₁ hU₁eq h1
        (fun z hz ↦ hiff₁ z (hB₀subW hz)) hAb)
    · have hiff₂ : ∀ z ∈ B₀, z ∈ B₀ \ A ↔ evalCodeOn W_n (n + l) C₂ (concatTuple n l x_n z) := by
        intro z hz
        have hcr_z := tuples_sub_cantor hxW hXsubW _ (zfNat_mem_omega l) (hB₀subW hz)
        rw [ZFSet.mem_sdiff, hiff₁ z (hB₀subW hz),
          evalCodeOn_negCode_of_sub hW₀W hC₁m hCS₁
            (concatTuple_mem_tuples cantorRealsIn_mem hxn_cr hcr_z)]
        exact ⟨And.right, fun h ↦ ⟨hz, h⟩⟩
      have hBAb : B₀ \ A ∈ borel W_n X (zfNat l) :=
        borel_sdiff_lgc hxW hlmW (mem_positives.mp hB₀_pos).1 hAb
      exact .inr (hcode_pos_in_F (fun _ hz ↦ (ZFSet.mem_sdiff.mp hz).1)
        hC₂m hS₂m hD₂m hU₂m hCS₂ hDU₂ hU₂eq h2 hiff₂ hBAb)

/-! ### 3. Coverage, monotonicity across `n → n + 1`, and membership in `W_n` -/

/-- Stage-0 coverage directly from `L.covers_seed`. -/
theorem liftedGuideCode_zero_covers {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {l : ℕ}
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    {A : ZFSet.{u}} (hA : A ∈ positives (M.extend (T.order 0) hG₀).carrier X (zfNat l))
    (hAB : A ⊆ B₀) :
    ∃ r ∈ aleph1In (M.extend (T.order 0) hG₀).carrier,
      A ∈ liftedGuideCode (M.extend (T.order 0) hG₀).carrier
        (M.extend (T.order 0) hG₀).carrier X B₀ L.Φ_tab r (val G₀ (T.z_name 0)) l 0 := by
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  have hx₀ : X ∈ W₀ := subset_genericExtension _ hG₀.one_mem T.X_mem
  have hseed : Positive W₀ X (zfNat (0 + l))
      (ZFSet.sep (fun t ↦ zfFinSeq l (fun q ↦ apply t (zfNat (0 + q.val))) ∈ B₀) A) := by
    have h : Positive W₀ X (zfNat (0 + l)) A := by
      simpa [Nat.zero_add] using (mem_positives.mp hA).2
    refine positive_mono h fun t ht ↦ ?_
    have htf := (mem_tuples hx₀ (zfNat_mem_omega l)).mp
      (borel_sub hx₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega l))
        (mem_positives.mp hA).1 ht)
    have hseq : zfFinSeq l (fun q ↦ apply t (zfNat (0 + q.val))) = t :=
      func_ext (tuple_func fun q ↦ apply_mem_codomain htf (zfNat_mem_iff.mpr (by omega)))
        htf fun i hi ↦ by
          obtain ⟨q, rfl⟩ := index_cases hi
          simp
    exact ZFSet.mem_sep.mpr ⟨ht, by rw [hseq]; exact hAB ht⟩
  obtain ⟨r, hr, S₀, hS₀, hnp⟩ := L.covers_seed 0 A (by simpa using (mem_positives.mp hA).1) hseed
  refine ⟨r, hr, ?_⟩
  unfold liftedGuideCode; simp only [ite_true]
  have h0_mem : (∅ : ZFSet.{u}) ∈ apply (apply L.Φ_tab (ZFSet.pair r (zfNat 0))) A := by
    by_contra hnot
    apply hnp
    refine positive_mono (mem_positives.mp hS₀).2 fun u hu ↦ ?_
    have hu0 : u = ∅ := ZFSet.ext fun z ↦
      ⟨fun hz ↦ by
          have huf := (mem_tuples hx₀ (zfNat_mem_omega 0)).mp
            (borel_sub hx₀ (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
              (mem_positives.mp hS₀).1 hu)
          obtain ⟨i, hi, _, _, rfl⟩ := ZFSet.mem_prod.mp (huf.1 hz)
          exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim,
       fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    exact ZFSet.mem_sep.mpr ⟨hu, hu0.symm ▸ hnot⟩
  exact ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hA, hAB⟩, h0_mem⟩

set_option linter.longDeclaration false in
/-- Coverage: every `A ∈ positives W_n X (zfNat l)` with `A ⊆ B₀` (for `0 < n`)
belongs to `liftedGuideCode` at some `r ∈ aleph1In W₀`. -/
theorem liftedGuideCode_covers {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {G₀ G_n : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n)
    (hproj : projImage (T.order 0) (T.forget 0 n) G_n = G₀)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend (T.order 0) hG₀).carrier X (zfNat l))
    {A : ZFSet.{u}} (hA : A ∈ positives (M.extend (T.order n) hG_n).carrier X (zfNat l))
    (hAB : A ⊆ B₀) :
    ∃ r ∈ aleph1In (M.extend (T.order 0) hG₀).carrier,
      A ∈ liftedGuideCode (M.extend (T.order 0) hG₀).carrier
        (M.extend (T.order n) hG_n).carrier X B₀ L.Φ_tab r (val G_n (T.z_name n)) l n := by
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  let W_n := (M.extend (T.order n) hG_n).carrier
  let x_n := val G_n (T.z_name n)
  have hW₀W : W₀ ⊆ W_n := sub_of_proj_lgc T n hG₀ hG_n hproj
  have hMW₀ : M.carrier ⊆ W₀ := subset_genericExtension _ hG₀.one_mem
  have hx₀ : X ∈ W₀ := hMW₀ T.X_mem
  have hxW : X ∈ W_n := hW₀W hx₀
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset hMW₀)
  have hnm₀ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hlm₀ : zfNat.{u} l ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  have hnlm₀ : zfNat.{u} (n + l) ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l))
  have hlmW : zfNat.{u} l ∈ W_n := hW₀W hlm₀
  have hB₀sub : B₀ ⊆ tuples W₀ X (zfNat l) := borel_sub hx₀ hlm₀ (mem_positives.mp hB₀).1
  have hAb : A ∈ borel W_n X (zfNat l) := (mem_positives.mp hA).1
  have hAm : A ∈ W_n := TransitiveModel.trans (borel_mem X hxW (zfNat l) hlmW) hAb
  have hxn_cr : x_n ∈ tuples W_n (cantorRealsIn W_n) (zfNat n) := T.z_mem_tuples n G_n hG_n
  let Rseq := ZFSet.prod ZFSet.omega.{u} {A}
  have hRseq_m : Rseq ∈ W_n := prod_mem omega_mem (singleton_mem hAm)
  have hRseq_f : ZFSet.IsFunc ZFSet.omega.{u} (borel W_n X (zfNat l)) Rseq :=
    ⟨fun z hz ↦ by
        obtain ⟨m, hm, a, ha, rfl⟩ := ZFSet.mem_prod.mp hz
        rw [ZFSet.mem_singleton.mp ha]
        exact ZFSet.pair_mem_prod.mpr ⟨hm, hAb⟩,
     fun m hm ↦ ⟨A, ZFSet.pair_mem_prod.mpr ⟨hm, ZFSet.mem_singleton.mpr rfl⟩,
        fun a ha ↦ ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp ha).2⟩⟩
  obtain ⟨f_read, hf_m, hf_f, hf_ev, hf_read⟩ := T.read_tab n hn G₀ hG₀
  obtain ⟨Cseq, hCseq, hCev, hCiff⟩ := exists_cantor_code_seq_of_read_table
    (T.ccc n) hMW₀ hx₀ hXsub₀ hn hG_n hW₀W hf_m hf_f hf_ev
    (fun q hq ↦ hf_read G_n hG_n hproj q hq) hxn_cr
    ((mem_funsIn omega_mem (borel_mem X hxW (zfNat l) hlmW)).mpr ⟨hRseq_m, hRseq_f⟩)
  let C := apply Cseq (zfNat 0)
  obtain ⟨S, hSm, hCS⟩ := hCev (zfNat 0) (zfNat_mem_omega 0)
  have hCm : C ∈ W₀ :=
    TransitiveModel.trans (powersetIn_mem (codeBase_mem hnlm₀))
      (apply_mem_codomain ((mem_funsIn omega_mem
        (powersetIn_mem (codeBase_mem hnlm₀))).mp hCseq).2 (zfNat_mem_omega 0))
  have hR0 : apply Rseq (zfNat 0) = A := apply_eq_of_mem (isFunction_of_isFunc hRseq_f)
    (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, ZFSet.mem_singleton.mpr rfl⟩)
  have hiff : ∀ z ∈ B₀, z ∈ A ↔ evalCodeOn W_n (n + l) C (concatTuple n l x_n z) := fun z hz ↦ by
    rw [← hR0]
    exact hCiff (zfNat 0) (zfNat_mem_omega 0) z
      (tuples_sub_of_subset hW₀W hx₀ (zfNat_mem_omega l) (hB₀sub hz))
  -- Build a positive joint test `R_q = (S_q × (2^ω)^l) ∩ R` for some `q ∈ G_n`.
  -- We use `q = 1` (`S_q = (2^ω)^n`) directly! Wait: we want `x_n ∈ S₀`!
  -- Cover `G_n` using `R_q`? Since `L.covers_seed` returns `r, S₀` for each `q ∈ P`,
  -- the union over `q` of `S₀(q)` is dense in `P`!
  -- Better: in `W₀`, let `E_cover` be the set of `u ∈ X^n` that are covered by some `(r, S₀)`.
  -- Actually, directly: for ANY `p ∈ G_n`, find `q ≤ p` in `G_n` forcing `A` positive?
  -- No, `A ∈ positives W_n` is already witnessed in `W_n`, so in `W₀` there is `q ∈ G_n`
  -- such that `R_q ∩ (X^n × B₀)` is positive in `W₀`! Wait — we need `x_n ∈ S₀`!
  -- Even simpler: let `D_cov := { q ∈ (T.order n).P | ∃ r ∈ aleph1In W₀, ∃ S₀ ∈ positives W₀ X n,
  --   S_q ∩ S₀ is positive ∧ ... }`.
  -- For ANY `q₀ ∈ (T.order n).P`:
  --   Either `R_{q₀} ∩ (X^n × B₀)` is NOT positive in `W₀` (in which case `q₀ ∉ G_n`!),
  --   OR `L.covers_seed` gives `r, S₀` such that `S_{q₀} ∩ S₀` is positive
  --   (giving `q₁ ≤ q₀` in `S₀`!).
  -- So `D_cov` is dense above `q₀`, hence hits `G_n`!
  let R := S ∩ tuples W₀ X (zfNat (n + l))
  have hRb : R ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS).borel hx₀ hnlm₀
  have hR_pos_of_q : ∀ q ∈ G_n,
      let C_q := apply f_read q
      ∀ S_q ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat n) C_q S_q →
        Positive W₀ X (zfNat (n + l))
          (ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
            (ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R)) := by
    intro q hqG C_q S_q hSqm hSq_ev
    have hCq_m : C_q ∈ W₀ :=
      TransitiveModel.trans (powersetIn_mem (codeBase_mem hnm₀))
        (apply_mem_codomain hf_f (hG_n.subset hqG))
    have hq_true : evalCodeOn W_n n C_q x_n := (hf_read G_n hG_n hproj q (hG_n.subset hqG)).mp hqG
    intro E' hE'm hE'X hE'c
    obtain ⟨z, hzt, hzd, hza, hzA⟩ :=
      (mem_positives.mp hA).2 E' (hW₀W hE'm) hE'X (let ⟨f, hfm, hfi⟩ := hE'c; ⟨f, hW₀W hfm, hfi⟩)
    have hzB : z ∈ B₀ := hAB hzA
    have hz_t0 : z ∈ tuples W₀ X (zfNat l) := hB₀sub hzB
    have hz_cr0 := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega l) hz_t0
    obtain ⟨C_z, hCzm, _, ⟨A_z, hAzm, hAz_ev⟩, hCz_eval⟩ :=
      exists_substConstTailCode hn hCm hCS hz_cr0
    let C_hit := pairInterCode W₀ n C_z C_q
    have hChit_m : C_hit ∈ W₀ := pairInterCode_mem_bcl hCzm hCq_m
    have hChit_ev := hasEval_trace hx₀ hXsub₀
      (hasEval_pairInterCode cantorRealsIn_mem hCzm hCq_m hAz_ev hSq_ev)
    have hhit_true : evalCodeOn W_n n C_hit x_n :=
      (evalCodeOn_pairInterCode_sub hW₀W n hCzm hCq_m hAz_ev hSq_ev).mpr
        ⟨(hCz_eval W_n hW₀W x_n hxn_cr).mpr ((hiff z hzB).mp hzA), hq_true⟩
    have hhit_pos : Positive W₀ X (zfNat n) ((A_z ∩ S_q) ∩ tuples W₀ X (zfNat n)) := by
      by_contra hnp
      exact evalCodeOn_nonpos_false_zero T n hG₀ hG_n hproj hChit_m hChit_ev hnp hhit_true
    have hrz_m : ran z ∈ W₀ := ran_mem (TransitiveModel.trans (tuples_mem _ hx₀ _ hlm₀) hz_t0)
    have hrz_X : ran z ⊆ X := fun x hx ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (((mem_tuples hx₀ (zfNat_mem_omega l)).mp hz_t0).1 hi)).2
    have hrz_c : IsCountableIn W₀ (ran z) :=
      countable_range hlm₀
        (isCountableIn_of_subset hlm₀ omega_mem
          (fun _ h ↦ isOrdinal_omega.isTransitive _ (zfNat_mem_omega l) h) isCountableIn_omega)
        (TransitiveModel.trans (tuples_mem _ hx₀ _ hlm₀) hz_t0)
        ((mem_tuples hx₀ (zfNat_mem_omega l)).mp hz_t0)
    obtain ⟨u₀, hu₀t, hu₀d, hu₀a, hu₀hit⟩ := hhit_pos (E' ∪ ran z) (union_mem hE'm hrz_m)
      (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hE'X ·) (hrz_X ·))
      (isCountableIn_union hE'm hrz_m hE'c hrz_c)
    have hu₀_cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega n) hu₀t
    have hu₀_z : evalCodeOn W₀ n C_z u₀ :=
      ⟨A_z, hAzm, hAz_ev, (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu₀hit).1).1⟩
    have hu₀_q : u₀ ∈ S_q := (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu₀hit).1).2
    have hct_S : concatTuple n l u₀ z ∈ S := by
      obtain ⟨B', _, hB'ev, hB'm⟩ := (hCz_eval W₀ (fun _ h ↦ h) u₀ hu₀_cr).mp hu₀_z
      exact hCS.unique hB'ev ▸ hB'm
    have hct_t : concatTuple n l u₀ z ∈ tuples W₀ X (zfNat (n + l)) :=
      concatTuple_mem_tuples hx₀ hu₀t hz_t0
    refine ⟨concatTuple n l u₀ z, hct_t, ?_, ?_, ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr
      ⟨ZFSet.mem_inter.mpr ⟨hct_S, hct_t⟩, by rwa [dropLast_concatTuple hx₀ hu₀t hz_t0]⟩, ?_⟩⟩
    · intro i hi j hj heq
      obtain ⟨i', rfl⟩ := index_cases hi
      obtain ⟨j', rfl⟩ := index_cases hj
      by_cases h1 : i'.val < n <;> by_cases h2 : j'.val < n
      · rw [apply_concatTuple_lt' h1, apply_concatTuple_lt' h2] at heq
        exact hu₀d _ (zfNat_mem_iff.mpr h1) _ (zfNat_mem_iff.mpr h2) heq
      · exfalso
        rw [apply_concatTuple_lt' h1,
          show j'.val = n + (j'.val - n) by omega, apply_concatTuple_add' (by omega)] at heq
        exact hu₀a _ (zfNat_mem_iff.mpr h1) (ZFSet.mem_union.mpr (.inr
          (mem_ran.mpr ⟨zfNat (j'.val - n), heq.symm ▸ pair_apply_mem
            (isFunction_of_isFunc ((mem_tuples hx₀ (zfNat_mem_omega l)).mp hz_t0))
            ((dom_eq_of_isFunc ((mem_tuples hx₀ (zfNat_mem_omega l)).mp hz_t0)).symm ▸
              zfNat_mem_iff.mpr (by omega))⟩)))
      · exfalso
        rw [show i'.val = n + (i'.val - n) by omega, apply_concatTuple_add' (by omega),
          apply_concatTuple_lt' h2] at heq
        exact hu₀a _ (zfNat_mem_iff.mpr h2) (ZFSet.mem_union.mpr (.inr
          (mem_ran.mpr ⟨zfNat (i'.val - n), heq ▸ pair_apply_mem
            (isFunction_of_isFunc ((mem_tuples hx₀ (zfNat_mem_omega l)).mp hz_t0))
            ((dom_eq_of_isFunc ((mem_tuples hx₀ (zfNat_mem_omega l)).mp hz_t0)).symm ▸
              zfNat_mem_iff.mpr (by omega))⟩)))
      · rw [show i'.val = n + (i'.val - n) by omega, apply_concatTuple_add' (by omega),
          show j'.val = n + (j'.val - n) by omega, apply_concatTuple_add' (by omega)] at heq
        have := zfNat_injective (hzd _ (zfNat_mem_iff.mpr (by omega))
          _ (zfNat_mem_iff.mpr (by omega)) heq)
        congr 1; omega
    · intro i hi hxE
      obtain ⟨i', rfl⟩ := index_cases hi
      by_cases h1 : i'.val < n
      · rw [apply_concatTuple_lt' h1] at hxE
        exact hu₀a _ (zfNat_mem_iff.mpr h1) (ZFSet.mem_union.mpr (.inl hxE))
      · rw [show i'.val = n + (i'.val - n) by omega, apply_concatTuple_add' (by omega)] at hxE
        exact hza _ (zfNat_mem_iff.mpr (by omega)) hxE
    · have hseq : zfFinSeq l (fun q' ↦ apply (concatTuple n l u₀ z) (zfNat (n + q'.val))) = z :=
        func_ext (tuple_func fun q' ↦ apply_mem_codomain
            ((mem_tuples hx₀ (zfNat_mem_omega (n + l))).mp hct_t)
            (zfNat_mem_iff.mpr (by omega)))
          ((mem_tuples hx₀ (zfNat_mem_omega l)).mp hz_t0)
          fun i hi ↦ by
            obtain ⟨q', rfl⟩ := index_cases hi
            rw [tuple_apply (i := q')]; exact apply_concatTuple_add' q'.isLt
      rwa [hseq]
  -- Use the dense set `D_cov ⊆ Q.P` in `W₀` of conditions forcing either `x_n ∈ Φ_r(n)(R)`
  -- for some `r ∈ aleph1In W₀` or `R_q ∩ (X^n × B₀)` non-positive (impossible for `q ∈ G_n`).
  have hπ : HasProjection (T.order 0) (T.order n) (T.forget 0 n) := by
    simpa [Nat.zero_add] using T.proj 0 n
  let Q := quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ hG₀
  obtain ⟨hH, _⟩ := quotient_generic_of_proj hπ hG_n
  have hH' : IsGeneric Q G_n := by
    have aux : ∀ {G₁ G₂ : Set ZFSet.{u}} (_ : G₁ = G₂)
        (h1 : IsGeneric (T.order 0) G₁) (h2 : IsGeneric (T.order 0) G₂),
        IsGeneric (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h1) G_n →
        IsGeneric (quotientPoset (T.order 0) (T.order n) (T.forget 0 n) hπ h2) G_n := by
      intro _ _ he _ _ h; subst he; exact h
    exact aux hproj (projImage_generic hπ hG_n) hG₀ hH
  let Φn (r : ZFSet.{u}) := apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R
  have hΦn_b : ∀ r ∈ aleph1In W₀, Φn r ∈ borel W₀ X (zfNat n) := fun r hr ↦
    apply_mem_codomain (L.Φ_func r hr n) hRb
  let isCov (q : ZFSet.{u}) : Prop :=
    ∃ S_q ∈ borel W₀ (cantorRealsIn W₀) (zfNat n),
      HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) S_q ∧
      ((∃ r ∈ aleph1In W₀,
          ¬ Positive W₀ X (zfNat n) ((S_q ∩ tuples W₀ X (zfNat n)) \ Φn r)) ∨
        ¬ Positive W₀ X (zfNat (n + l))
          (ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
            (ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R)))
  let D_cov := ZFSet.sep isCov Q.P
  have hD_cov_m : D_cov ∈ W₀ := by
    have hcnt := definable1_isCountableIn (M := W₀)
    have hpos_def : ∀ {k : ℕ}, Definable1 W₀ (Positive W₀ X (zfNat k)) := fun {k} ↦ by
      have _ := hx₀
      have _ : zfNat.{u} k ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega k)
      have _ : tuples W₀ X (zfNat k) ∈ W₀ :=
        tuples_mem _ hx₀ _ (TransitiveModel.trans omega_mem (zfNat_mem_omega k))
      have _ : powersetIn W₀ X ∈ W₀ := powersetIn_mem hx₀
      have hd : Definable1 W₀ fun A ↦
          ∀ E ∈ powersetIn W₀ X, IsCountableIn W₀ E →
            ∃ t ∈ tuples W₀ X (zfNat k), Distinct (zfNat k) t ∧
              CaptureVertices.Avoids (zfNat k) t E ∧ t ∈ A := by
        unfold Distinct CaptureVertices.Avoids
        zfdef [hcnt, def_app, app_mem]
      exact hd.of_iff fun ρ _ ↦ by
        simp only [Positive, mem_powersetIn hx₀]
        exact ⟨fun h E hEm hEX hEc ↦ h E ⟨hEm, hEX⟩ hEc,
               fun h E ⟨hEm, hEX⟩ hEc ↦ h E hEm hEX hEc⟩
    have _ := Q.P_mem; have _ := hf_m; have _ := L.Φ_tab_mem
    have _ := hnm₀; have _ := hlm₀; have _ := hnlm₀
    have _ := borel_mem (cantorRealsIn W₀) cantorRealsIn_mem (zfNat n) hnm₀
    have _ := tuples_mem _ hx₀ _ hnm₀
    have _ := aleph1In_mem (M := W₀)
    have _ : R ∈ W₀ := TransitiveModel.trans (borel_mem X hx₀ (zfNat (n + l)) hnlm₀) hRb
    have _ : B₀ ∈ W₀ := TransitiveModel.trans (positives_mem hx₀ hlm₀) hB₀
    have htail_def : Definable1 W₀ fun S_q ↦
        ¬ Positive W₀ X (zfNat (n + l))
          (ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
            (ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R)) := by
      have hdl_def : Definable2 W₀ fun t u ↦
          u ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) ∧
          ∀ i ∈ zfNat n, apply u i = apply t i := by
        have _ := tuples_mem _ cantorRealsIn_mem _ hnm₀
        zfdef [def_app, app_mem]
      have hfin_eq : ∀ (k m : ℕ), Definable2 W₀ fun t z ↦
          ∀ j : Fin m, apply z (zfNat j.val) = apply t (zfNat (k + j.val)) := by
        intro k m
        induction m with
        | zero =>
          have h : Definable2 W₀ fun _ _ ↦ True := by zfdef
          exact h.of_iff fun _ _ ↦ ⟨fun _ j ↦ j.elim0, fun _ ↦ trivial⟩
        | succ m ih =>
          have hlast : Definable2 W₀ fun t z ↦
              apply z (zfNat m) = apply t (zfNat (k + m)) := by
            have _ : zfNat.{u} m ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega m)
            have _ : zfNat.{u} (k + m) ∈ W₀ :=
              TransitiveModel.trans omega_mem (zfNat_mem_omega (k + m))
            zfdef [def_app, app_mem]
          exact (ih.and hlast).of_iff fun _ _ ↦
            ⟨fun ⟨h1, h2⟩ j ↦ by
                rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ j.isLt) with hlt | he
                · exact h1 ⟨j.val, hlt⟩
                · exact (Fin.ext he : j = ⟨m, Nat.lt_succ_self m⟩) ▸ h2,
             fun hall ↦ ⟨fun j ↦ hall ⟨j.val, Nat.lt_succ_of_lt j.isLt⟩,
                hall ⟨m, Nat.lt_succ_self m⟩⟩⟩
      have hBm₀ : B₀ ∈ W₀ := TransitiveModel.trans (positives_mem hx₀ hlm₀) hB₀
      have hRm₀ : R ∈ W₀ := TransitiveModel.trans (borel_mem X hx₀ (zfNat (n + l)) hnlm₀) hRb
      have htl_def : Definable2 W₀ fun t z ↦
          z ∈ B₀ ∧ ∀ j : Fin l, apply z (zfNat j.val) = apply t (zfNat (n + j.val)) := by
        have _ := hBm₀
        have hf := hfin_eq n l
        exact (DefinablePred.and (by zfdef : DefinablePred W₀ fun ρ ↦ ρ 1 ∈ B₀) hf).of_iff
          fun _ _ ↦ Iff.rfl
      have hpos_nl := hpos_def (k := n + l)
      have hdl_iff : ∀ {S_q t : ZFSet.{u}}, t ∈ R →
          ((∃ u ∈ S_q, u ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) ∧
            ∀ i ∈ zfNat n, apply u i = apply t i) ↔ dropLast n t ∈ S_q) := by
        intro S_q t htR
        have htt := borel_sub hx₀ hnlm₀ hRb htR
        have htt_cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega _) htt
        constructor
        · rintro ⟨u, huS, hut, happ⟩
          have heq : u = dropLast n t := func_ext
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp hut)
            ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega n)).mp
              (dropLast_mem_tuples cantorRealsIn_mem htt_cr)) fun idx hidx ↦ by
                rw [happ idx hidx, apply_dropLast
                  ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + l))).mp htt_cr) hidx]
          rwa [← heq]
        · intro hmem
          exact ⟨dropLast n t, hmem, dropLast_mem_tuples cantorRealsIn_mem htt_cr,
            fun idx hidx ↦ apply_dropLast
              ((mem_tuples cantorRealsIn_mem (zfNat_mem_omega (n + l))).mp htt_cr) hidx⟩
      have htl_iff : ∀ {t : ZFSet.{u}}, t ∈ R →
          ((∃ z ∈ B₀, ∀ j : Fin l, apply z (zfNat j.val) = apply t (zfNat (n + j.val))) ↔
            zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀) := by
        intro t htR
        have htt := borel_sub hx₀ hnlm₀ hRb htR
        let s := zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val)))
        constructor
        · rintro ⟨z, hzB, happ⟩
          have heq : z = s := func_ext
            ((mem_tuples hx₀ (zfNat_mem_omega l)).mp (hB₀sub hzB))
            (tuple_func fun q' ↦ apply_mem_codomain
              ((mem_tuples hx₀ (zfNat_mem_omega (n + l))).mp htt)
              (zfNat_mem_iff.mpr (by omega)))
            fun idx hidx ↦ by
              obtain ⟨j, rfl⟩ := index_cases hidx; rw [happ j, tuple_apply (i := j)]
          rwa [heq] at hzB
        · intro hsB
          exact ⟨s, hsB, fun j ↦
            tuple_apply (f := fun q' ↦ apply t (zfNat (n + q'.val))) j⟩
      have hmem_Z : ∀ S_q ∈ W₀,
          ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
            (ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R) ∈ W₀ := fun S_q hSqm ↦ by
        have h1d : Definable1 W₀ fun t ↦
            ∃ u ∈ S_q, u ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) ∧
              ∀ i ∈ zfNat n, apply u i = apply t i := by
          have _ := hSqm; zfdef [hdl_def]
        have h1 : ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R ∈ W₀ := by
          have heq : ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R =
              ZFSet.sep (fun t ↦ ∃ u ∈ S_q, u ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) ∧
                ∀ i ∈ zfNat n, apply u i = apply t i) R :=
            ZFSet.ext fun t ↦ by
              simp only [ZFSet.mem_sep]
              exact and_congr_right fun htR ↦ (hdl_iff htR).symm
          rw [heq]; exact sep_mem_of_definable h1d hRm₀
        have h2d : Definable1 W₀ fun t ↦
            ∃ z ∈ B₀, ∀ j : Fin l, apply z (zfNat j.val) = apply t (zfNat (n + j.val)) := by
          have _ := hBm₀
          exact (DefinablePred.ex (htl_def.reindex (fun | 0 => 1 | _ => 0))).of_iff fun _ _ ↦
            exists_congr fun _ ↦ ⟨fun ⟨_, h1, h2⟩ ↦ ⟨h1, h2⟩,
              fun ⟨h1, h2⟩ ↦ ⟨TransitiveModel.trans hBm₀ h1, h1, h2⟩⟩
        have heq2 : ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
            (ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R) =
            ZFSet.sep (fun t ↦ ∃ z ∈ B₀, ∀ j : Fin l,
              apply z (zfNat j.val) = apply t (zfNat (n + j.val)))
              (ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R) :=
          ZFSet.ext fun t ↦ by
            simp only [ZFSet.mem_sep]
            exact and_congr_right fun ht ↦ (htl_iff ht.1).symm
        rw [heq2]; exact sep_mem_of_definable h2d h1
      have hd : Definable1 W₀ fun S_q ↦
          ∃ Z ∈ W₀, (∀ t ∈ W₀, t ∈ Z ↔ t ∈ R ∧
            (∃ u ∈ S_q, u ∈ tuples W₀ (cantorRealsIn W₀) (zfNat n) ∧
              ∀ i ∈ zfNat n, apply u i = apply t i) ∧
            (∃ z ∈ B₀, ∀ j : Fin l, apply z (zfNat j.val) = apply t (zfNat (n + j.val)))) ∧
            ¬ Positive W₀ X (zfNat (n + l)) Z := by
        have _ := hRm₀; have _ := hBm₀
        have _ := tuples_mem _ cantorRealsIn_mem _ hnm₀
        have hf := hfin_eq n l
        zfdef [hdl_def, hf, hpos_nl]
      exact hd.of_iff fun ρ hρ ↦ by
        constructor
        · rintro ⟨Z, hZm, hZiff, hnp⟩
          have hZeq : Z = ZFSet.sep (fun t ↦
              zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
              (ZFSet.sep (fun t ↦ dropLast n t ∈ ρ 0) R) := ZFSet.ext fun t ↦ by
            by_cases htm : t ∈ W₀
            · rw [hZiff t htm, ZFSet.mem_sep, ZFSet.mem_sep]
              exact ⟨fun ⟨htR, h1, h2⟩ ↦ ⟨⟨htR, (hdl_iff htR).mp h1⟩, (htl_iff htR).mp h2⟩,
                fun ⟨⟨htR, h1⟩, h2⟩ ↦ ⟨htR, (hdl_iff htR).mpr h1, (htl_iff htR).mpr h2⟩⟩
            · exact ⟨fun h ↦ (htm (TransitiveModel.trans hZm h)).elim,
                fun h ↦ (htm (TransitiveModel.trans hRm₀
                  (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp h).1).1)).elim⟩
          exact hZeq ▸ hnp
        · intro hnp
          let Z := ZFSet.sep (fun t ↦
              zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
              (ZFSet.sep (fun t ↦ dropLast n t ∈ ρ 0) R)
          refine ⟨Z, hmem_Z (ρ 0) (hρ 0), fun t _ ↦ ?_, hnp⟩
          simp only [Z, ZFSet.mem_sep]
          exact ⟨fun ⟨⟨htR, h1⟩, h2⟩ ↦ ⟨htR, (hdl_iff htR).mpr h1, (htl_iff htR).mpr h2⟩,
            fun ⟨htR, h1, h2⟩ ↦ ⟨⟨htR, (hdl_iff htR).mp h1⟩, (htl_iff htR).mp h2⟩⟩
    have hpos_n := hpos_def (k := n)
    have hcov_def : Definable1 W₀ isCov := by
      have hhe : Definable2 W₀ fun c S ↦ HasEval W₀ (cantorRealsIn W₀) (zfNat n) c S :=
        CaptureBorelStep.def_hasEval cantorRealsIn_mem hnm₀
      have hdiff_def : Definable2 W₀ fun S_q r ↦
          ¬ Positive W₀ X (zfNat n) ((S_q ∩ tuples W₀ X (zfNat n)) \ Φn r) := by
        have hd : Definable2 W₀ fun S_q r ↦
            ∃ Z ∈ W₀, (∀ u ∈ W₀, u ∈ Z ↔
              u ∈ S_q ∧ u ∈ tuples W₀ X (zfNat n) ∧
              u ∉ apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R) ∧
              ¬ Positive W₀ X (zfNat n) Z := by
          zfdef [hpos_n, def_app, app_mem]
        exact hd.of_iff fun ρ hρ ↦ by
          constructor
          · rintro ⟨Z, hZm, hZiff, hnp⟩
            have hZeq : Z = (ρ 0 ∩ tuples W₀ X (zfNat n)) \ Φn (ρ 1) := by
              ext u
              by_cases hum : u ∈ W₀
              · rw [hZiff u hum, ZFSet.mem_sdiff, ZFSet.mem_inter]; tauto
              · exact ⟨fun h ↦ (hum (TransitiveModel.trans hZm h)).elim,
                  fun h ↦ (hum (TransitiveModel.trans (hρ 0)
                    (ZFSet.mem_inter.mp (ZFSet.mem_sdiff.mp h).1).1)).elim⟩
            exact hZeq ▸ hnp
          · intro hnp
            let Z := (ρ 0 ∩ tuples W₀ X (zfNat n)) \ Φn (ρ 1)
            have hZm : Z ∈ W₀ := by
              have hval : Φn (ρ 1) ∈ W₀ :=
                app_mem _ (app_mem _ L.Φ_tab_mem _ (pair_mem (hρ 1) hnm₀)) _
                  (TransitiveModel.trans (borel_mem X hx₀ (zfNat (n + l)) hnlm₀) hRb)
              have hd' : Definable1 W₀ fun u ↦ u ∉ Φn (ρ 1) := by
                have _ := hval; zfdef
              exact sep_mem_of_definable hd' (inter_mem (hρ 0) (tuples_mem _ hx₀ _ hnm₀))
            exact ⟨Z, hZm, fun u _ ↦ by
              simp only [Z, Φn, ZFSet.mem_sdiff, ZFSet.mem_inter]; tauto, hnp⟩
      have hd : Definable1 W₀ fun q ↦
          ∃ S_q ∈ borel W₀ (cantorRealsIn W₀) (zfNat n),
            HasEval W₀ (cantorRealsIn W₀) (zfNat n) (apply f_read q) S_q ∧
            ((∃ r ∈ aleph1In W₀,
                ¬ Positive W₀ X (zfNat n) ((S_q ∩ tuples W₀ X (zfNat n)) \ Φn r)) ∨
              ¬ Positive W₀ X (zfNat (n + l))
                (ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
                  (ZFSet.sep (fun t ↦ dropLast n t ∈ S_q) R))) := by
        zfdef [hhe, hdiff_def, htail_def, def_app, app_mem]
      exact hd
    exact sep_mem_of_definable hcov_def Q.P_mem
  have hD_cov_dense : ∀ q₀ ∈ Q.P, ∃ q ∈ D_cov, Q.Le q q₀ := by
    intro q₀ hq₀
    have hq₀P : q₀ ∈ (T.order n).P := ((mem_quotientCarrier (hπ := hπ) hG₀).mp hq₀).1
    obtain ⟨S₀q, hS₀qm, hS₀q_ev⟩ := hf_ev q₀ hq₀P
    have hS₀qb : S₀q ∈ borel W₀ (cantorRealsIn W₀) (zfNat n) :=
      hS₀q_ev.borel cantorRealsIn_mem hnm₀
    let Rq := ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀)
      (ZFSet.sep (fun t ↦ dropLast n t ∈ S₀q) R)
    by_cases hpos : Positive W₀ X (zfNat (n + l)) Rq
    · have hRq_b : Rq ∈ borel W₀ X (zfNat (n + l)) := by
        have hpre_S := borel_reindex hx₀ (Fin.castLE (Nat.le_add_right n l))
          ((hasEval_trace hx₀ hXsub₀ hS₀q_ev).borel hx₀ hnm₀)
        have hpre_B := borel_reindex hx₀ (fun q' : Fin l ↦ (⟨n + q'.val, by omega⟩ : Fin (n + l)))
          (mem_positives.mp hB₀).1
        have heq : Rq = R ∩ (ZFSet.sep (fun t ↦
            reindexTuple (n + l) n (Fin.castLE (Nat.le_add_right n l)) t ∈
              S₀q ∩ tuples W₀ X (zfNat n)) (tuples W₀ X (zfNat (n + l))) ∩
          ZFSet.sep (fun t ↦
            reindexTuple (n + l) l (fun q' : Fin l ↦ ⟨n + q'.val, by omega⟩) t ∈ B₀)
            (tuples W₀ X (zfNat (n + l)))) := by
          ext t; simp only [Rq, ZFSet.mem_sep, ZFSet.mem_inter]
          constructor
          · rintro ⟨⟨htR, hdl⟩, htl⟩
            have htt := borel_sub hx₀ hnlm₀ hRb htR
            have hdl_eq : reindexTuple (n + l) n (Fin.castLE (Nat.le_add_right n l)) t =
                dropLast n t := func_ext
              ((mem_tuples hx₀ (zfNat_mem_omega n)).mp (reindexTuple_mem_tuples hx₀ _ htt))
              ((mem_tuples hx₀ (zfNat_mem_omega n)).mp (dropLast_mem_tuples hx₀ htt))
              fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                rw [apply_reindexTuple,
                  apply_dropLast ((mem_tuples hx₀ (zfNat_mem_omega (n + l))).mp htt)
                    (zfNat_mem_iff.mpr i.isLt)]; rfl
            have htl_eq : reindexTuple (n + l) l (fun q' : Fin l ↦ ⟨n + q'.val, by omega⟩) t =
                zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) := func_ext
              ((mem_tuples hx₀ (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples hx₀ _ htt))
              (tuple_func fun q' ↦ apply_mem_codomain
                ((mem_tuples hx₀ (zfNat_mem_omega (n + l))).mp htt)
                (zfNat_mem_iff.mpr (by omega))) fun idx hidx ↦ by
                obtain ⟨q', rfl⟩ := index_cases hidx
                rw [apply_reindexTuple, tuple_apply (i := q')]
            exact ⟨htR, ⟨htt, hdl_eq.symm ▸ hdl, hdl_eq.symm ▸ dropLast_mem_tuples hx₀ htt⟩,
              ⟨htt, htl_eq.symm ▸ htl⟩⟩
          · rintro ⟨htR, ⟨htt, hdl, _⟩, ⟨_, htl⟩⟩
            have hdl_eq : reindexTuple (n + l) n (Fin.castLE (Nat.le_add_right n l)) t =
                dropLast n t := func_ext
              ((mem_tuples hx₀ (zfNat_mem_omega n)).mp (reindexTuple_mem_tuples hx₀ _ htt))
              ((mem_tuples hx₀ (zfNat_mem_omega n)).mp (dropLast_mem_tuples hx₀ htt))
              fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                rw [apply_reindexTuple,
                  apply_dropLast ((mem_tuples hx₀ (zfNat_mem_omega (n + l))).mp htt)
                    (zfNat_mem_iff.mpr i.isLt)]; rfl
            have htl_eq : reindexTuple (n + l) l (fun q' : Fin l ↦ ⟨n + q'.val, by omega⟩) t =
                zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) := func_ext
              ((mem_tuples hx₀ (zfNat_mem_omega l)).mp (reindexTuple_mem_tuples hx₀ _ htt))
              (tuple_func fun q' ↦ apply_mem_codomain
                ((mem_tuples hx₀ (zfNat_mem_omega (n + l))).mp htt)
                (zfNat_mem_iff.mpr (by omega))) fun idx hidx ↦ by
                obtain ⟨q', rfl⟩ := index_cases hidx
                rw [apply_reindexTuple, tuple_apply (i := q')]
            exact ⟨⟨htR, hdl_eq ▸ hdl⟩, htl_eq ▸ htl⟩
        rw [heq]; exact borel_inter hx₀ hnlm₀ hRb (borel_inter hx₀ hnlm₀ hpre_S hpre_B)
      have hRq_seed : Positive W₀ X (zfNat (n + l))
          (ZFSet.sep (fun t ↦ zfFinSeq l (fun q' ↦ apply t (zfNat (n + q'.val))) ∈ B₀) Rq) :=
        positive_mono hpos fun t ht ↦ ZFSet.mem_sep.mpr ⟨ht, (ZFSet.mem_sep.mp ht).2⟩
      obtain ⟨r, hr, S_r, hS_r, hnp_r⟩ := L.covers_seed n Rq hRq_b hRq_seed
      let Φ_rq := apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) Rq
      have hΦ_rq_b : Φ_rq ∈ borel W₀ X (zfNat n) := apply_mem_codomain (L.Φ_func r hr n) hRq_b
      let S_hit := S_r ∩ Φ_rq
      have hShit_pos : Positive W₀ X (zfNat n) S_hit := by
        intro E' hE'm hE'X hE'c
        by_contra hnone; push Not at hnone
        refine hnp_r (fun E'' hE''m hE''X hE''c ↦ ?_)
        obtain ⟨u, hut, hud, hua, huS⟩ := (mem_positives.mp hS_r).2 (E' ∪ E'')
          (union_mem hE'm hE''m)
          (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hE'X ·) (hE''X ·))
          (isCountableIn_union hE'm hE''m hE'c hE''c)
        refine ⟨u, hut, hud, fun i hi hx ↦ hua i hi (ZFSet.mem_union.mpr (.inr hx)),
          ZFSet.mem_sep.mpr ⟨huS, fun hmem ↦
            hnone u hut hud (fun i hi hx ↦ hua i hi (ZFSet.mem_union.mpr (.inl hx)))
              (ZFSet.mem_inter.mpr ⟨huS, hmem⟩)⟩⟩
      obtain ⟨C_hit, hChit_m, U_hit, hUhit_b, hChit_ev, hUhit_eq⟩ :=
        exists_cantor_code_of_borel hx₀ hXsub₀ hn
          (borel_inter hx₀ hnm₀ (mem_positives.mp hS_r).1 hΦ_rq_b)
      have hChit_eval : HasEval W₀ X (zfNat n) C_hit S_hit := by
        have h := hasEval_trace hx₀ hXsub₀ hChit_ev
        rwa [hUhit_eq] at h
      obtain ⟨r_hit, hr_hit, hhit_eval⟩ :=
        T.code_pos_mem_quotient 0 n G₀ hG₀ C_hit S_hit hChit_m hChit_eval hShit_pos
      have hr_hitQ : r_hit ∈ Q.P := by
        obtain ⟨h1, h2⟩ := (mem_quotientCarrier (hπ := T.proj 0 n) hG₀).mp hr_hit
        exact (mem_quotientCarrier (hπ := hπ) hG₀).mpr
          ⟨by simpa [Nat.zero_add] using h1, by simpa [Nat.zero_add] using h2⟩
      -- `r_hit` forces `x_n ∈ Φ_rq ⊆ S₀q ∩ Φn r`, so `r_hit` is compatible with `q₀`!
      have hcompat : Q.Compat r_hit q₀ := by
        obtain ⟨H₁, hH₁, hr_in⟩ := exists_generic (M.extend (T.order 0) hG₀) Q hr_hitQ
        obtain ⟨G₁, hproj₁, hext₁⟩ := generic_of_quotientPoset_generic hπ hG₀ hH₁
        have hG₁_0n : IsGeneric (T.order (0 + n)) H₁ := by simpa [Nat.zero_add] using G₁
        have hW₀W₁ : W₀ ⊆ (M.extend (T.order n) G₁).carrier :=
          sub_of_proj_lgc T n hG₀ G₁ hproj₁
        have hev_h : evalCodeOn (M.extend (T.order n) G₁).carrier n C_hit
            (val H₁ (T.z_name n)) := by
          have h := hhit_eval H₁ hG₁_0n hr_in (by simpa [Nat.zero_add] using hproj₁)
          have hdrop := dropFirst_zero_eq_fls cantorRealsIn_mem (T.z_mem_tuples n H₁ G₁)
          have h' : evalCodeOn (M.extend (T.order n) G₁).carrier n C_hit
              (dropFirst 0 n (val H₁ (T.z_name n))) := by simpa [Nat.zero_add] using h
          rwa [hdrop] at h'
        have hnp_diff : ¬ Positive W₀ X (zfNat n)
            ((U_hit ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ S₀q)) ∩ tuples W₀ X (zfNat n)) := by
          intro hpos
          obtain ⟨u, hut, _, _, hum⟩ := hpos ∅ (empty_mem W₀)
            (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_empty
          have h1 := (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).1
          have hnot := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).2).2
          have huΦ : u ∈ Φ_rq := (ZFSet.mem_inter.mp (hUhit_eq ▸ ZFSet.mem_inter.mpr ⟨h1, hut⟩)).2
          have hfib := L.pos_of_mem_Φ r hr hRq_b hut huΦ
          obtain ⟨z, _, _, _, hzRq⟩ := hfib ∅ (empty_mem W₀)
            (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_empty
          have hdl := (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hzRq).2).1).2
          rw [dropLast_concatTuple hx₀ hut (hB₀sub (ZFSet.mem_sep.mp hzRq).1)] at hdl
          exact hnot hdl
        have hq₀_true : evalCodeOn (M.extend (T.order n) G₁).carrier n (apply f_read q₀)
            (val H₁ (T.z_name n)) :=
          evalCodeOn_of_diff_nonpos T hn hG₀ G₁ hproj₁ hChit_m hChit_ev
            (TransitiveModel.trans (powersetIn_mem (codeBase_mem hnm₀))
              (apply_mem_codomain hf_f hq₀P)) hS₀q_ev hnp_diff hev_h
        have hq₀_in : q₀ ∈ H₁ := (hf_read H₁ G₁ hproj₁ q₀ hq₀P).mpr hq₀_true
        obtain ⟨q₂, hq₂H, hq₂r, hq₂0⟩ := hH₁.directed hr_in hq₀_in
        exact ⟨q₂, hH₁.subset hq₂H, hq₂r, hq₂0⟩
      obtain ⟨q₂, hq₂Q, hq₂r, hq₂0⟩ := hcompat
      have hq₂P : q₂ ∈ (T.order n).P := ((mem_quotientCarrier (hπ := hπ) hG₀).mp hq₂Q).1
      obtain ⟨S₂q, hS₂qm, hS₂q_ev⟩ := hf_ev q₂ hq₂P
      have hnp_q₂ : ¬ Positive W₀ X (zfNat n) ((S₂q ∩ tuples W₀ X (zfNat n)) \ Φn r) := by
        intro hpos
        obtain ⟨C_diff, hCd_m, U_diff, hUd_b, hCd_ev, hUd_eq⟩ :=
          exists_cantor_code_of_borel hx₀ hXsub₀ hn
            (borel_sdiff_lgc hx₀ hnm₀ ((hasEval_trace hx₀ hXsub₀ hS₂q_ev).borel hx₀ hnm₀)
              (hΦn_b r hr))
        obtain ⟨r_d, hr_d, hd_eval⟩ :=
          T.code_pos_mem_quotient 0 n G₀ hG₀ C_diff _ hCd_m
            (hUd_eq ▸ hasEval_trace hx₀ hXsub₀ hCd_ev) hpos
        have hr_dQ : r_d ∈ Q.P := by
          obtain ⟨h1, h2⟩ := (mem_quotientCarrier (hπ := T.proj 0 n) hG₀).mp hr_d
          exact (mem_quotientCarrier (hπ := hπ) hG₀).mpr
            ⟨by simpa [Nat.zero_add] using h1, by simpa [Nat.zero_add] using h2⟩
        obtain ⟨H₂, hH₂, hd_in⟩ := exists_generic (M.extend (T.order 0) hG₀) Q hr_dQ
        obtain ⟨G₂, hproj₂, _⟩ := generic_of_quotientPoset_generic hπ hG₀ hH₂
        have hG₂_0n : IsGeneric (T.order (0 + n)) H₂ := by simpa [Nat.zero_add] using G₂
        have hW₀W₂ : W₀ ⊆ (M.extend (T.order n) G₂).carrier :=
          sub_of_proj_lgc T n hG₀ G₂ hproj₂
        have hev_d : evalCodeOn (M.extend (T.order n) G₂).carrier n C_diff
            (val H₂ (T.z_name n)) := by
          have h := hd_eval H₂ hG₂_0n hd_in (by simpa [Nat.zero_add] using hproj₂)
          have hdrop := dropFirst_zero_eq_fls cantorRealsIn_mem (T.z_mem_tuples n H₂ G₂)
          have h' : evalCodeOn (M.extend (T.order n) G₂).carrier n C_diff
              (dropFirst 0 n (val H₂ (T.z_name n))) := by simpa [Nat.zero_add] using h
          rwa [hdrop] at h'
        have hnp_dS2 : ¬ Positive W₀ X (zfNat n)
            ((U_diff ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ S₂q)) ∩
              tuples W₀ X (zfNat n)) := by
          intro hp; obtain ⟨u, hut, _, _, hum⟩ := hp ∅ (empty_mem W₀)
            (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_empty
          have h1 := (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).1
          have h2 := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).2).2
          exact h2 (ZFSet.mem_inter.mp (ZFSet.mem_sdiff.mp
            (hUd_eq ▸ ZFSet.mem_inter.mpr ⟨h1, hut⟩)).1).1
        have hq₂_in : q₂ ∈ H₂ := (hf_read H₂ G₂ hproj₂ q₂ hq₂P).mpr
          (evalCodeOn_of_diff_nonpos T hn hG₀ G₂ hproj₂ hCd_m hCd_ev
            (TransitiveModel.trans (powersetIn_mem (codeBase_mem hnm₀))
              (apply_mem_codomain hf_f hq₂P)) hS₂q_ev hnp_dS2 hev_d)
        have hrh_in : r_hit ∈ H₂ := hH₂.upward hq₂_in hr_hitQ hq₂r
        have hev_h : evalCodeOn (M.extend (T.order n) G₂).carrier n C_hit
            (val H₂ (T.z_name n)) := by
          have h := hhit_eval H₂ hG₂_0n hrh_in (by simpa [Nat.zero_add] using hproj₂)
          have hdrop := dropFirst_zero_eq_fls cantorRealsIn_mem (T.z_mem_tuples n H₂ G₂)
          have h' : evalCodeOn (M.extend (T.order n) G₂).carrier n C_hit
              (dropFirst 0 n (val H₂ (T.z_name n))) := by simpa [Nat.zero_add] using h
          rwa [hdrop] at h'
        obtain ⟨D_r, hDr_m, U_r, hUr_b, hDr_ev, hUr_eq⟩ :=
          exists_cantor_code_of_borel hx₀ hXsub₀ hn (hΦn_b r hr)
        have hnp_hr : ¬ Positive W₀ X (zfNat n)
            ((U_hit ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ U_r)) ∩
              tuples W₀ X (zfNat n)) := by
          intro hp; obtain ⟨u, hut, _, _, hum⟩ := hp ∅ (empty_mem W₀)
            (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_empty
          have h1 := (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).1
          have h2 := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).2).2
          have huΦ : u ∈ Φ_rq := (ZFSet.mem_inter.mp (hUhit_eq ▸ ZFSet.mem_inter.mpr ⟨h1, hut⟩)).2
          have huΦn : u ∈ Φn r := L.inter_mem_Φ r hr hRq_b hRq_b hRb hut huΦ huΦ
            fun _ _ hz ↦ (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hz.1).1).1
          exact h2 (ZFSet.mem_inter.mp (hUr_eq.symm ▸ huΦn)).1
        have hDr_true := evalCodeOn_of_diff_nonpos T hn hG₀ G₂ hproj₂ hChit_m hChit_ev
          hDr_m hDr_ev hnp_hr hev_h
        have hnp_du : ¬ Positive W₀ X (zfNat n)
            ((U_diff ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \
              (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ U_r))) ∩ tuples W₀ X (zfNat n)) := by
          intro hp; obtain ⟨u, hut, _, _, hum⟩ := hp ∅ (empty_mem W₀)
            (fun _ h ↦ (ZFSet.notMem_empty _ h).elim) isCountableIn_empty
          have h1 := (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).1
          have h2 := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hum).1).2).2
          have hnot_Φ := (ZFSet.mem_sdiff.mp (hUd_eq ▸ ZFSet.mem_inter.mpr ⟨h1, hut⟩)).2
          have hu_Ur : u ∈ U_r := by
            by_contra hn'
            exact h2 (ZFSet.mem_sdiff.mpr
              ⟨tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega _) hut, hn'⟩)
          exact hnot_Φ (hUr_eq ▸ ZFSet.mem_inter.mpr ⟨hu_Ur, hut⟩)
        have hnot_Dr := evalCodeOn_of_diff_nonpos T hn hG₀ G₂ hproj₂ hCd_m hCd_ev
          (negCode_mem hDr_m) (hasEval_negCode cantorRealsIn_mem hDr_ev) hnp_du hev_d
        exact (evalCodeOn_negCode_of_sub hW₀W₂ hDr_m hDr_ev (T.z_mem_tuples n H₂ G₂)).mp
          hnot_Dr hDr_true
      exact ⟨q₂, ZFSet.mem_sep.mpr ⟨hq₂Q, S₂q, hS₂q_ev.borel cantorRealsIn_mem hnm₀, hS₂q_ev,
        .inl ⟨r, hr, hnp_q₂⟩⟩, hq₂0⟩
    · exact ⟨q₀, ZFSet.mem_sep.mpr ⟨hq₀, S₀q, hS₀qb, hS₀q_ev, .inr hpos⟩, Q.le_refl q₀ hq₀⟩
  obtain ⟨q, hqG, hqD⟩ := hH'.meets_dense D_cov hD_cov_m hD_cov_dense
  obtain ⟨_, S_q, _, hSq_ev, hcase⟩ := ZFSet.mem_sep.mp hqD
  rcases hcase with ⟨r, hr, hnp_q⟩ | hnp_R
  · obtain ⟨D, hDm, U, hUb, hDU, hUeq⟩ := exists_cantor_code_of_borel hx₀ hXsub₀ hn (hΦn_b r hr)
    have hq_true : evalCodeOn W_n n (apply f_read q) x_n :=
      (hf_read G_n hG_n hproj q (hG_n.subset hqG)).mp hqG
    have hnp_diff : ¬ Positive W₀ X (zfNat n)
        ((S_q ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat n) \ U)) ∩ tuples W₀ X (zfNat n)) := by
      intro hp; refine hnp_q (positive_mono hp fun u hu ↦ ?_)
      have hut := (ZFSet.mem_inter.mp hu).2
      have h1 := (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu).1).1
      have h2 := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu).1).2).2
      exact ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨h1, hut⟩,
        fun hΦ ↦ h2 (ZFSet.mem_inter.mp (hUeq.symm ▸ hΦ)).1⟩
    have hDt := evalCodeOn_of_diff_nonpos T hn hG₀ hG_n hproj
      (TransitiveModel.trans (powersetIn_mem (codeBase_mem hnm₀))
        (apply_mem_codomain hf_f (hG_n.subset hqG))) hSq_ev hDm hDU hnp_diff hq_true
    exact ⟨r, hr, (mem_liftedGuideCode_pos hn).mpr ⟨hA, hAB, C, hCm, S, hSm,
      D, hDm, U,
      TransitiveModel.trans (borel_mem (cantorRealsIn W₀) cantorRealsIn_mem (zfNat n) hnm₀) hUb,
      hCS, hDU, hUeq, hDt, hiff⟩⟩
  · exact (hnp_R (hR_pos_of_q q hqG S_q (hasEval_mem_val hSq_ev) hSq_ev)).elim

/-- Coherence across right-padding `n → n + 1`: every `A ∈ liftedGuideCode ... n`
that belongs to `positives W_s X (zfNat l)` also belongs to `liftedGuideCode ... (n + 1)`. -/
theorem liftedGuideCode_mono {M : CTM.{u}} {X B₀ : ZFSet.{u}}
    (T : ReadTableTower M X) {n l : ℕ} (hn : 0 < n)
    {G₀ G_n G_s : Set ZFSet.{u}} (hG₀ : IsGeneric (T.order 0) G₀)
    (hG_n : IsGeneric (T.order n) G_n) (hG_s : IsGeneric (T.order (n + 1)) G_s)
    (hproj_n : projImage (T.order 0) (T.forget 0 n) G_n = G₀)
    (hproj_s : projImage (T.order 0) (T.forget 0 (n + 1)) G_s = G₀)
    (hstep : projImage (T.order n) (T.forget n 1) G_s = G_n)
    (_hpe : HasPosExt (M.extend (T.order 0) hG₀).carrier X)
    (L : BorelGuideLiftSeq (M.extend (T.order 0) hG₀).carrier X l B₀)
    (hB₀ : B₀ ∈ positives (M.extend (T.order 0) hG₀).carrier X (zfNat l))
    {r A : ZFSet.{u}} (hr : r ∈ aleph1In (M.extend (T.order 0) hG₀).carrier)
    (hA_s : A ∈ positives (M.extend (T.order (n + 1)) hG_s).carrier X (zfNat l))
    (hmem : A ∈ liftedGuideCode (M.extend (T.order 0) hG₀).carrier
      (M.extend (T.order n) hG_n).carrier X B₀ L.Φ_tab r (val G_n (T.z_name n)) l n) :
    A ∈ liftedGuideCode (M.extend (T.order 0) hG₀).carrier
      (M.extend (T.order (n + 1)) hG_s).carrier X B₀ L.Φ_tab r (val G_s (T.z_name (n + 1)))
      l (n + 1) := by
  let W₀ := (M.extend (T.order 0) hG₀).carrier
  let W_n := (M.extend (T.order n) hG_n).carrier
  let W_s := (M.extend (T.order (n + 1)) hG_s).carrier
  let x_n := val G_n (T.z_name n)
  let x_s := val G_s (T.z_name (n + 1))
  have hW₀W_n : W₀ ⊆ W_n := sub_of_proj_lgc T n hG₀ hG_n hproj_n
  have hW₀W_s : W₀ ⊆ W_s := sub_of_proj_lgc T (n + 1) hG₀ hG_s hproj_s
  have hW_nW_s : W_n ⊆ W_s := by
    have hsub := projImage_ext_sub (T.proj n 1) hG_s
    have haux : ∀ {G₁ G₂ : Set ZFSet.{u}} (_ : G₁ = G₂)
        (h1 : IsGeneric (T.order n) G₁) (h2 : IsGeneric (T.order n) G₂),
        (M.extend (T.order n) h1).carrier ⊆ W_s →
        (M.extend (T.order n) h2).carrier ⊆ W_s := by
      intro _ _ he _ _ h; subst he; exact h
    exact haux hstep (projImage_generic (T.proj n 1) hG_s) hG_n hsub
  have hx₀ : X ∈ W₀ := subset_genericExtension _ hG₀.one_mem T.X_mem
  have hXsub₀ : X ⊆ cantorRealsIn W₀ :=
    T.X_sub_cantor.trans (cantorRealsIn_sub_of_subset (subset_genericExtension _ hG₀.one_mem))
  have hnm₀ : zfNat.{u} n ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have hnsm₀ : zfNat.{u} (n + 1) ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega (n + 1))
  have hnlm₀ : zfNat.{u} (n + l) ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega (n + l))
  have hnslm₀ : zfNat.{u} ((n + 1) + l) ∈ W₀ :=
    TransitiveModel.trans omega_mem (zfNat_mem_omega ((n + 1) + l))
  have hlm₀ : zfNat.{u} l ∈ W₀ := TransitiveModel.trans omega_mem (zfNat_mem_omega l)
  have hB₀sub : B₀ ⊆ tuples W₀ X (zfNat l) := borel_sub hx₀ hlm₀ (mem_positives.mp hB₀).1
  have hxn_cr : x_n ∈ tuples W_n (cantorRealsIn W_n) (zfNat n) := T.z_mem_tuples n G_n hG_n
  have hxs_cr : x_s ∈ tuples W_s (cantorRealsIn W_s) (zfNat (n + 1)) :=
    T.z_mem_tuples (n + 1) G_s hG_s
  have hdrop : reindexTuple (n + 1) n (Fin.castLE (Nat.le_add_right n 1)) x_s = x_n := by
    rw [← dropLast_eq_reindex_lgc cantorRealsIn_mem hxs_cr,
      T.z_dropLast n 1 G_s hG_s, hstep]
  obtain ⟨-, hAB, C₁, hC₁m, S₁, hS₁m, D₁, hD₁m, U₁, hU₁m, hCS₁, hDU₁, hU₁eq, hD₁t, hiff₁⟩ :=
    (mem_liftedGuideCode_pos hn).mp hmem
  let C₂ := reindexCodeOf (n + l) ((n + 1) + l) (padDropMapCode n 1 l) C₁
  let S₂ := ZFSet.sep (fun t ↦
      reindexTuple ((n + 1) + l) (n + l) (padDropMapCode n 1 l) t ∈ S₁)
    (tuples W₀ (cantorRealsIn W₀) (zfNat ((n + 1) + l)))
  have hC₂m : C₂ ∈ W₀ := reindexCodeOf_mem _ hC₁m
  have hCS₂ := hasEval_reindexCodeOf cantorRealsIn_mem (padDropMapCode n 1 l) hC₁m hCS₁
  have hS₂m : S₂ ∈ W₀ := hasEval_mem_val hCS₂
  let D₁' := reindexCodeOf n (n + 1) (Fin.castLE (Nat.le_add_right n 1)) D₁
  let U₁' := ZFSet.sep (fun u ↦
      reindexTuple (n + 1) n (Fin.castLE (Nat.le_add_right n 1)) u ∈ U₁)
    (tuples W₀ (cantorRealsIn W₀) (zfNat (n + 1)))
  have hD₁'m : D₁' ∈ W₀ := reindexCodeOf_mem _ hD₁m
  have hDU₁' := hasEval_reindexCodeOf cantorRealsIn_mem
    (Fin.castLE (Nat.le_add_right n 1)) hD₁m hDU₁
  have hD₁'t : evalCodeOn W_s (n + 1) D₁' x_s := by
    rw [evalCodeOn_reindexCodeOf hW₀W_s _ hD₁m hDU₁ hxs_cr, hdrop]
    obtain ⟨A₁s, -, hA₁sev⟩ := hasEval_cantor_lift hW₀W_s hD₁m hDU₁
    obtain ⟨A₁n, -, hA₁nev⟩ := hasEval_cantor_lift hW₀W_n hD₁m hDU₁
    have hxn_in_A₁n : x_n ∈ A₁n := (evalCodeOn_iff_of_hasEval hA₁nev).mp hD₁t
    have hxn_in_s : x_n ∈ A₁s :=
      (hasEval_cantor_mem_iff hW_nW_s hA₁nev hA₁sev hxn_cr).mp hxn_in_A₁n
    exact (evalCodeOn_iff_of_hasEval hA₁sev).mpr hxn_in_s
  let R₁ := S₁ ∩ tuples W₀ X (zfNat (n + l))
  let R₂ := S₂ ∩ tuples W₀ X (zfNat ((n + 1) + l))
  have hR₁b : R₁ ∈ borel W₀ X (zfNat (n + l)) := (hasEval_trace hx₀ hXsub₀ hCS₁).borel hx₀ hnlm₀
  have hR₂b : R₂ ∈ borel W₀ X (zfNat ((n + 1) + l)) :=
    (hasEval_trace hx₀ hXsub₀ hCS₂).borel hx₀ hnslm₀
  let Φ₂ := apply (apply L.Φ_tab (ZFSet.pair r (zfNat (n + 1)))) R₂
  have hΦ₂b : Φ₂ ∈ borel W₀ X (zfNat (n + 1)) := apply_mem_codomain (L.Φ_func r hr (n + 1)) hR₂b
  obtain ⟨D₂, hD₂m, U₂, hU₂b, hDU₂, hU₂eq⟩ :=
    exists_cantor_code_of_borel hx₀ hXsub₀ (Nat.succ_pos n) hΦ₂b
  have hU₂m : U₂ ∈ W₀ :=
    TransitiveModel.trans (borel_mem (cantorRealsIn W₀) cantorRealsIn_mem (zfNat (n + 1)) hnsm₀)
      hU₂b
  have hdis := L.padRight_disagree_nonpos r hr hR₁b hR₂b fun u hu z hz ↦ by
    have hdu := reindexTuple_mem_tuples hx₀ (Fin.castLE (Nat.le_add_right n 1)) hu
    have hct1 := concatTuple_mem_tuples hx₀ hdu (hB₀sub hz)
    have hct2 := concatTuple_mem_tuples hx₀ hu (hB₀sub hz)
    simp only [R₁, R₂, S₂, ZFSet.mem_inter, ZFSet.mem_sep]
    rw [reindex_padDropCode_concat hx₀ hu (hB₀sub hz)]
    exact ⟨fun ⟨hS, _⟩ ↦ ⟨⟨tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega _) hct2, hS⟩, hct2⟩,
      fun ⟨⟨_, hS⟩, _⟩ ↦ ⟨hS, hct1⟩⟩
  have hnp : ¬ Positive W₀ X (zfNat (n + 1))
      ((U₁' ∩ (tuples W₀ (cantorRealsIn W₀) (zfNat (n + 1)) \ U₂)) ∩
        tuples W₀ X (zfNat (n + 1))) := by
    intro hpos
    refine hdis (positive_mono hpos fun u hu ↦ ?_)
    have hut := (ZFSet.mem_inter.mp hu).2
    have h1 := (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu).1).1
    have h2 := (ZFSet.mem_sdiff.mp (ZFSet.mem_inter.mp (ZFSet.mem_inter.mp hu).1).2).2
    refine ZFSet.mem_sep.mpr ⟨hut, fun hiff ↦ h2 ?_⟩
    have hdu := reindexTuple_mem_tuples hx₀ (Fin.castLE (Nat.le_add_right n 1)) hut
    have hmem1 : reindexTuple (n + 1) n (Fin.castLE (Nat.le_add_right n 1)) u ∈
        apply (apply L.Φ_tab (ZFSet.pair r (zfNat n))) R₁ :=
      hU₁eq ▸ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_sep.mp h1).2, hdu⟩
    have hmem2 : u ∈ Φ₂ := hiff.mp hmem1
    exact (ZFSet.mem_inter.mp (hU₂eq.symm ▸ hmem2)).1
  have hD₂t := evalCodeOn_of_diff_nonpos T (Nat.succ_pos n) hG₀ hG_s hproj_s
    hD₁'m hDU₁' hD₂m hDU₂ hnp hD₁'t
  have hiff₂ : ∀ z ∈ B₀, z ∈ A ↔ evalCodeOn W_s ((n + 1) + l) C₂ (concatTuple (n + 1) l x_s z) := by
    intro z hz
    have hz_cr := tuples_sub_cantor hx₀ hXsub₀ _ (zfNat_mem_omega l) (hB₀sub hz)
    have hz_crs := cantor_tuples_sub hW₀W_s l hz_cr
    have hct_cr := concatTuple_mem_tuples cantorRealsIn_mem hxs_cr hz_crs
    rw [evalCodeOn_reindexCodeOf hW₀W_s _ hC₁m hCS₁ hct_cr,
      reindex_padDropCode_concat cantorRealsIn_mem hxs_cr hz_crs,
      hdrop, hiff₁ z hz]
    obtain ⟨B₁n, -, hB₁n⟩ := hasEval_cantor_lift hW₀W_n hC₁m hCS₁
    obtain ⟨B₁s, -, hB₁s⟩ := hasEval_cantor_lift hW₀W_s hC₁m hCS₁
    rw [evalCodeOn_iff_of_hasEval hB₁n, evalCodeOn_iff_of_hasEval hB₁s]
    exact hasEval_cantor_mem_iff hW_nW_s hB₁n hB₁s
      (concatTuple_mem_tuples cantorRealsIn_mem hxn_cr (cantor_tuples_sub hW₀W_n l hz_cr))
  exact (mem_liftedGuideCode_pos (Nat.succ_pos n)).mpr
    ⟨hA_s, hAB, C₂, hC₂m, S₂, hS₂m, D₂, hD₂m, U₂, hU₂m, hCS₂, hDU₂, hU₂eq, hD₂t, hiff₂⟩

end TopologyByExample.Forcing.CaptureWideModels
