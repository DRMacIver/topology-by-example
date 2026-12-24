/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.PosExtStage
public import TopologyByExample.Forcing.CaptureRank.Successor
public import TopologyByExample.Forcing.CaptureTheta.ReadingFan
public import TopologyByExample.Forcing.CaptureEvents.Induction
import TopologyByExample.Forcing.FormulaMeta.Lib

/-!
# Preservation of `HasPosExt` across Laver-fan (`L`) steps

Proves `hasPosExt_of_fan_step`: any ultrafilter Laver-fan forcing
`F : CaptureFan.System W.carrier` satisfying `CaptureRank.Limits F X (zfNat m)`
for every `m : ℕ` preserves `HasPosExt W.carrier X` into every
`F.poset`-generic extension `W[H]`.

Proof:
1. Represent any `S ∈ borel W[H] X (zfNat (r + l))` as `eval T E H` for a
   `CaptureEvents.Borel F.poset X (zfNat (r + l)) E` event via
   `CaptureEvents.named_of_mem`.
2. By `CaptureRank.successor`, each pure-truth slice
   `S_s = { t ∈ T | Value F (At E) s t }` is a ground Borel set in `W`.
3. Apply `HasPosExt W.carrier X` to each `S_s` and take the countable union
   `D₀ = ⋃_{s ∈ finSeqs ω} D_s ∈ W.carrier`.
4. If a fresh tuple `y` avoiding `D₀ ∪ ran x` lies in `S_x` yet
   `¬ Positive W[H] X (zfNat l) S_x`, use `CaptureTheta.fan_nonpos_covered_ground`
   to cover `S_x` by a ground countable set `E₀ ∈ W.carrier`, obtain `q ∈ H`
   forcing the canonical name of `S_x` to miss every distinct tuple avoiding `E₀`,
   pick `w ∈ H` below both `q` and a witness of `At E p (x, y)`, apply
   `HasPosExt` to `S_{stem w}` to obtain `z ∈ (S_{stem w})_x` avoiding `E₀ ∪ ran x`,
   and intersect `w` with the condition witnessing `Value F (At E) (stem w) (x, z)`
   via `CaptureFan.Stem.inter` for a contradiction.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureFan CaptureEvents CaptureRank
open CaptureTheta CaptureIteration CaptureFormula TreePoset

/-- `Uniform` helper: `ρ a ∈ ρ b`. -/
private theorem u_mem_pel (a b : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ a ∈ ρ b :=
  CaptureFormula.mem (.var a) (.var b)

/-- `Uniform` helper: `ρ a ⊆ ρ b`. -/
private theorem u_sub_pel (a b : ℕ) : Uniform.{u} fun _ _ ρ ↦ ρ a ⊆ ρ b :=
  CaptureFormula.sub (.var a) (.var b)

/-- `Uniform` helper: `∃ x ∈ ρ a, P V (envCons x ρ)`. -/
private theorem u_ex_mem_pel {a : ℕ}
    {P : ∀ (_V : Set ZFSet.{u}) [TransitiveModel _V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform.{u} P) :
    Uniform.{u} fun V _ ρ ↦ ∃ x ∈ ρ a, P V (envCons x ρ) :=
  (Uniform.ex ((u_mem_pel 0 (a + 1)).and h)).of_iff fun _ _ _ hρ ↦
    ⟨fun ⟨x, _, hxa, hp⟩ ↦ ⟨x, hxa, hp⟩,
     fun ⟨x, hxa, hp⟩ ↦ ⟨x, TransitiveModel.trans (hρ a) hxa, hxa, hp⟩⟩

/-- `Uniform` helper: `∀ x ∈ ρ a, P V (envCons x ρ)`. -/
private theorem u_all_mem_pel {a : ℕ}
    {P : ∀ (_V : Set ZFSet.{u}) [TransitiveModel _V], (ℕ → ZFSet.{u}) → Prop}
    (h : Uniform.{u} P) :
    Uniform.{u} fun V _ ρ ↦ ∀ x ∈ ρ a, P V (envCons x ρ) :=
  (u_ex_mem_pel h.not).not.of_iff fun _ _ _ _ ↦
    ⟨fun hno x hxa ↦ by_contra fun hn ↦ hno ⟨x, hxa, hn⟩,
     fun hall ⟨x, hxa, hn⟩ ↦ hn (hall x hxa)⟩

/-- `Uniform` helper: `ρ 0 ∈ tuples V (ρ 1) (zfNat l)`. -/
private theorem u_mem_tuples_pel (l : ℕ) :
    Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ tuples V (ρ 1) (zfNat l) := by
  have hfn := FormulaMeta.term_funsIn (FormulaMeta.term_zfNat.{u} l) (.var 1)
  have heq : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ funsIn V (zfNat l) (ρ 1) :=
    (Uniform.ex ((u_mem_pel 1 0).and hfn.graph)).of_iff fun V _ ρ hρ ↦
      ⟨fun ⟨_, _, h1, h2⟩ ↦ h2 ▸ h1,
       fun h ↦ ⟨funsIn V (zfNat l) (ρ 1),
         funsIn_mem (TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)) (hρ 1),
         h, rfl⟩⟩
  exact heq.of_iff fun V _ ρ hρ ↦ by
    have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
    rw [mem_tuples (hρ 1) (zfNat_mem_omega l), mem_funsIn hlm (hρ 1)]
    exact ⟨fun h ↦ h.2,
      fun h ↦ ⟨TransitiveModel.trans (tuples_mem _ (hρ 1) _ hlm)
        ((mem_tuples (hρ 1) (zfNat_mem_omega l)).mpr h), h⟩⟩

/-- `Requirement` asserting that `Sx` contains no distinct `l`-tuple from `X`
avoiding `E₀`. -/
private def fanHitReq (l : ℕ) : Requirement.{u} where
  test := fun V _ Sx X E₀ _ ↦
    ∀ z ∈ tuples V X (zfNat l), Distinct (zfNat l) z →
      CaptureVertices.Avoids (zfNat l) z E₀ → z ∉ Sx
  uniform := by
    have htu : Uniform.{u} fun V _ ρ ↦ ρ 0 ∈ tuples V (ρ 2) (zfNat l) :=
      (u_mem_tuples_pel l).reindex fun | 0 => 0 | _ => 2
    have hdist : Uniform.{u} fun _ _ ρ ↦ Distinct (zfNat l) (ρ 0) := by
      have hbody : Uniform.{u} fun _ _ ρ ↦
          ∀ i ∈ zfNat l, ∀ j ∈ zfNat l,
            i ≠ j → apply (ρ 0) i ≠ apply (ρ 0) j := by
        have h1 : Uniform.{u} fun _ _ ρ ↦
            ρ 1 = ρ 0 ∨ apply (ρ 2) (ρ 1) ≠ apply (ρ 2) (ρ 0) :=
          (CaptureFormula.eq (.var 1) (.var 0)).or
            (CaptureFormula.eq (FormulaMeta.term_apply (.var 2) (.var 1))
              (FormulaMeta.term_apply (.var 2) (.var 0))).not
        have h2 := (Uniform.ex ((u_mem_pel 0 1).and (Uniform.ex ((u_mem_pel 0 2).and
          (h1.reindex fun | 0 => 0 | 1 => 1 | _ => 3).not)))).not
        exact (Uniform.ex ((CaptureFormula.eq (.var 0) (FormulaMeta.term_zfNat.{u} l)).and
          (h2.reindex fun | 0 => 0 | _ => 1))).of_iff fun V _ ρ hρ ↦ by
          have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
          constructor
          · rintro ⟨m, _, rfl, hn⟩ i hi j hj hij hEq
            exact hn ⟨i, TransitiveModel.trans hlm hi, hi,
              j, TransitiveModel.trans hlm hj, hj, fun h ↦ h.elim hij (· hEq)⟩
          · intro hall
            classical
            refine ⟨zfNat l, hlm, rfl, fun ⟨i, _, hi, j, _, hj, hn⟩ ↦ ?_⟩
            exact hn (if h : i = j then .inl h else .inr (hall i hi j hj h))
      exact hbody.of_iff fun _ _ _ _ ↦ by
        unfold Distinct
        exact forall₂_congr fun i _ ↦ forall₂_congr fun j _ ↦
          ⟨fun h heq ↦ by_contra fun hne ↦ h hne heq,
           fun h hne heq ↦ hne (h heq)⟩
    have hav : Uniform.{u} fun _ _ ρ ↦ CaptureVertices.Avoids (zfNat l) (ρ 0) (ρ 3) := by
      have hbody : Uniform.{u} fun _ _ ρ ↦
          ∀ i ∈ zfNat l, apply (ρ 0) i ∉ ρ 3 := by
        have h1 : Uniform.{u} fun _ _ ρ ↦ apply (ρ 1) (ρ 0) ∉ ρ 4 :=
          (CaptureFormula.mem (FormulaMeta.term_apply (.var 1) (.var 0)) (.var 4)).not
        exact (Uniform.ex ((CaptureFormula.eq (.var 0) (FormulaMeta.term_zfNat.{u} l)).and
          (u_all_mem_pel (a := 0) (h1.reindex fun | 0 => 0 | 1 => 2 | _ => 5)))).of_iff
          fun V _ ρ _ ↦ by
            have hlm : zfNat.{u} l ∈ V :=
              TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
            constructor
            · rintro ⟨m, _, rfl, hall⟩ i hi; exact hall i hi
            · intro hall; exact ⟨zfNat l, hlm, rfl, hall⟩
      exact hbody.of_iff fun _ _ _ _ ↦ Iff.rfl
    have hbody : Uniform.{u} fun V _ ρ ↦
        ρ 0 ∈ tuples V (ρ 2) (zfNat l) → Distinct (zfNat l) (ρ 0) →
          CaptureVertices.Avoids (zfNat l) (ρ 0) (ρ 3) → ρ 0 ∉ ρ 1 :=
      (htu.and (hdist.and (hav.and (u_mem_pel 0 1)))).not.of_iff fun _ _ _ _ ↦ by
        tauto
    exact (Uniform.ex hbody.not).not.of_iff fun V _ ρ hρ ↦ by
      have hlm : zfNat.{u} l ∈ V := TransitiveModel.trans (M := V) omega_mem (zfNat_mem_omega l)
      constructor
      · intro hno z hz hd ha hmem
        exact hno ⟨z, TransitiveModel.trans (tuples_mem _ (hρ 1) _ hlm) hz, by tauto⟩
      · rintro hall ⟨z, _, hn⟩
        exact hn (fun hz hd ha hmem ↦ hall z hz hd ha hmem)

/-- Helper: `ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l))`
is Borel whenever `S ∈ borel V X (zfNat (r + l))`. -/
private theorem borel_fiber_left {V : Set ZFSet.{u}} [TransitiveModel V] {X x S : ZFSet.{u}}
    (hx : X ∈ V) {r l : ℕ} (hxt : x ∈ tuples V X (zfNat r))
    (hS : S ∈ borel V X (zfNat (r + l))) :
    ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l)) ∈
      borel V X (zfNat l) := by
  let m_sw : Fin (r + l) → Fin (l + r) := fun i ↦
    if h : i.val < r then ⟨l + i.val, by omega⟩ else ⟨i.val - r, by omega⟩
  let S_sw := ZFSet.sep (fun t ↦ reindexTuple (l + r) (r + l) m_sw t ∈ S)
    (tuples V X (zfNat (l + r)))
  have hfib := borel_fix_right hx (borel_reindex hx m_sw hS) hxt
  have heq : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples V X (zfNat l)) =
      ZFSet.sep (fun z ↦ concatTuple l r z x ∈ S_sw) (tuples V X (zfNat l)) := by
    ext z; simp only [S_sw, ZFSet.mem_sep]
    refine and_congr_right fun hzt ↦ ?_
    have hct1 := concatTuple_mem_tuples hx hxt hzt
    have hct2 := concatTuple_mem_tuples hx hzt hxt
    have hre : reindexTuple (l + r) (r + l) m_sw (concatTuple l r z x) = concatTuple r l x z :=
      func_ext
        ((mem_tuples hx (zfNat_mem_omega (r + l))).mp (reindexTuple_mem_tuples hx m_sw hct2))
        ((mem_tuples hx (zfNat_mem_omega (r + l))).mp hct1) fun idx hidx ↦ by
          obtain ⟨i, rfl⟩ := index_cases hidx
          rw [apply_reindexTuple m_sw _ i]
          by_cases hi : i.val < r
          · have hsw : (m_sw i).val = l + i.val := by simp [m_sw, hi]
            rw [hsw, apply_concatTuple_add' hi, apply_concatTuple_lt' hi]
          · have hsw : (m_sw i).val = i.val - r := by simp [m_sw, hi]
            have hlt : i.val - r < l := by have := i.isLt; omega
            have hge : i.val = r + (i.val - r) := by omega
            rw [hsw, apply_concatTuple_lt' hlt, hge, apply_concatTuple_add' hlt]
            congr 2; omega
    rw [hre]; exact ⟨fun h ↦ ⟨hct2, h⟩, fun h ↦ h.2⟩
  rwa [heq]

set_option linter.longDeclaration false in
/-- Any ultrafilter Laver-fan forcing `F : CaptureFan.System W.carrier` satisfying
`CaptureRank.Limits F X (zfNat m)` for all `m : ℕ` preserves `HasPosExt W.carrier X`. -/
theorem hasPosExt_of_fan_step {W : CTM.{u}} (F : CaptureFan.System W.carrier)
    {X : ZFSet.{u}} (hX : X ∈ W.carrier) (htr : TraceCCC W.carrier X)
    (hlim : ∀ m : ℕ, CaptureRank.Limits F X (zfNat m))
    (hpe : HasPosExt W.carrier X)
    {H : Set ZFSet.{u}} (hK : IsGeneric F.poset H) :
    HasPosExt (W.extend F.poset hK).carrier X := by
  let W' := (W.extend F.poset hK).carrier
  have hWW' : W.carrier ⊆ W' := subset_genericExtension F.poset hK.one_mem
  have hcc : HasCCC W.carrier F.poset := isSigmaCentredIn_implies_hasCCC _ F.isSigmaCentred
  intro r l S hS
  have hrlw : zfNat.{u} (r + l) ∈ ZFSet.omega.{u} := zfNat_mem_omega (r + l)
  have hrlm : zfNat.{u} (r + l) ∈ W.carrier := TransitiveModel.trans omega_mem hrlw
  have hlw : zfNat.{u} l ∈ ZFSet.omega.{u} := zfNat_mem_omega l
  have hlm : zfNat.{u} l ∈ W.carrier := TransitiveModel.trans omega_mem hlw
  have hrw : zfNat.{u} r ∈ ZFSet.omega.{u} := zfNat_mem_omega r
  have hrm : zfNat.{u} r ∈ W.carrier := TransitiveModel.trans omega_mem hrw
  let T := tuples W.carrier X (zfNat (r + l))
  have hTm : T ∈ W.carrier := tuples_mem _ hX _ hrlm
  have hTl_m : tuples W.carrier X (zfNat l) ∈ W.carrier := tuples_mem _ hX _ hlm
  have hS_gen : S ∈ generated W' T (cylinders W.carrier X (zfNat (r + l))) := by
    change S ∈ generated W' (tuples W' X (zfNat (r + l))) (cylinders W' X (zfNat (r + l))) at hS
    rwa [tuples_ext hWW' hX hrlw, cylinders_ext hWW' hX hrlw] at hS
  obtain ⟨E, hE, hEval⟩ := CaptureEvents.named_of_mem hcc (cylinders_basis hX hrlm) hK hS_gen
  have hEm : E ∈ W.carrier := hE.toCode.mem
  let Slice (s : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun t ↦ Value F (At E) s t) T
  have hSlice_b : ∀ s ∈ finSeqs ZFSet.omega.{u}, Slice s ∈ borel W.carrier X (zfNat (r + l)) :=
    fun s hs ↦ CaptureRank.successor hX hrlw htr (hlim (r + l)) hE hs
  have hAtE_def : Definable2 W.carrier (At E) := by
    have _ := hEm
    have hd := CaptureEvents.def_at (V := W.carrier)
    exact (by zfdef [hd] : Definable2 W.carrier fun p t ↦ At E p t)
  have hSlice_def : Definable2 W.carrier fun s C ↦ s ∈ finSeqs ZFSet.omega.{u} ∧ C = Slice s := by
    have hval := CaptureRank.def_value F hAtE_def
    have hfm : finSeqs ZFSet.omega.{u} ∈ W.carrier := finSeqs_mem_of_mem omega_mem
    have h : Definable2 W.carrier fun s C ↦
        s ∈ finSeqs ZFSet.omega.{u} ∧
        ∀ t ∈ W.carrier, t ∈ C ↔ t ∈ T ∧ Value F (At E) s t := by
      zfdef [hval]
    exact h.of_iff fun ρ hρ ↦ and_congr_right fun hs ↦ by
      have hm_s : Slice (ρ 0) ∈ W.carrier :=
        TransitiveModel.trans (borel_mem _ hX _ hrlm) (hSlice_b _ hs)
      constructor
      · intro hh; refine ZFSet.ext fun t ↦ ?_
        by_cases htm : t ∈ W.carrier
        · exact (hh t htm).trans ZFSet.mem_sep.symm
        · exact ⟨fun hm ↦ (htm (TransitiveModel.trans (hρ 1) hm)).elim,
            fun hm ↦ (htm (TransitiveModel.trans hm_s hm)).elim⟩
      · intro he t _; rw [he]; exact ZFSet.mem_sep
  let Good (s D : ZFSet.{u}) : Prop :=
    D ⊆ X ∧ IsCountableIn W.carrier D ∧
      ∀ x ∈ tuples W.carrier X (zfNat r),
        Positive W.carrier X (zfNat l)
          (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ Slice s) (tuples W.carrier X (zfNat l))) ↔
          ∃ y ∈ tuples W.carrier X (zfNat l), Distinct (zfNat l) y ∧
            CaptureVertices.Avoids (zfNat l) y D ∧
            (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
            concatTuple r l x y ∈ Slice s
  have hGood_def : Definable2 W.carrier Good := by
    have hcnt := definable1_isCountableIn (M := W.carrier)
    have hdist_r : Definable1 W.carrier (Distinct (zfNat l)) := by
      unfold Distinct; zfdef [def_app, app_mem]
    have hav_r : Definable2 W.carrier (CaptureVertices.Avoids (zfNat l)) := by
      unfold CaptureVertices.Avoids; zfdef [def_app, app_mem]
    have hcat_def : Definable3 W.carrier fun t x y ↦
        x ∈ tuples W.carrier X (zfNat r) ∧ y ∈ tuples W.carrier X (zfNat l) ∧
        t = concatTuple r l x y := by
      have hd : Definable3 W.carrier fun t x y ↦
          x ∈ tuples W.carrier X (zfNat r) ∧ y ∈ tuples W.carrier X (zfNat l) ∧
          t ∈ T ∧
          (∀ i ∈ zfNat r, apply t i = apply x i) ∧
          (∀ q ∈ zfNat l, apply t (ordAdd (zfNat r) q) = apply y q) := by
        have h1 : Definable2 W.carrier fun t x ↦ ∀ i ∈ zfNat r, apply t i = apply x i := by
          zfdef [def_app, app_mem]
        have h2 : Definable2 W.carrier fun t y ↦
            ∀ q ∈ zfNat l, apply t (ordAdd (zfNat r) q) = apply y q := by
          have hfin : ∀ k : ℕ, Definable2 W.carrier fun t y ↦
              ∀ i : ℕ, i < k → apply t (zfNat (r + i)) = apply y (zfNat i) := by
            intro k; induction k with
            | zero =>
              exact (by zfdef : Definable2 W.carrier fun _ _ ↦ True).of_iff fun _ _ ↦ by simp
            | succ k ih =>
              have hk : Definable2 W.carrier fun t y ↦
                  apply t (zfNat (r + k)) = apply y (zfNat k) := by
                have _ : zfNat.{u} (r + k) ∈ W.carrier :=
                  W.model.trans omega_mem (zfNat_mem_omega (r + k))
                have _ : zfNat.{u} k ∈ W.carrier :=
                  W.model.trans omega_mem (zfNat_mem_omega k)
                zfdef [def_app, app_mem]
              exact (ih.and hk).of_iff fun _ _ ↦
                ⟨fun ⟨h1, h2⟩ i hi ↦ (Nat.lt_succ_iff_lt_or_eq.mp hi).elim (h1 i) (· ▸ h2),
                 fun h ↦ ⟨fun i hi ↦ h i (Nat.lt_succ_of_lt hi), h k (Nat.lt_succ_self k)⟩⟩
          exact (hfin l).of_iff fun _ _ ↦
            ⟨fun h q hq ↦ by
                obtain ⟨i, rfl⟩ := index_cases hq
                rw [ordAdd_zfNat]; exact h i.val i.isLt,
             fun h i hi ↦ by
                have := h (zfNat i) (zfNat_mem_iff.mpr hi)
                rwa [ordAdd_zfNat] at this⟩
        have hTr_m : tuples W.carrier X (zfNat r) ∈ W.carrier := tuples_mem _ hX _ hrm
        have _ : zfNat.{u} r ∈ W.carrier := hrm
        have _ : zfNat.{u} l ∈ W.carrier := hlm
        zfdef [h1, h2, hTr_m, hTl_m, hTm]
      exact hd.of_iff fun ρ _ ↦ and_congr_right fun hxt ↦ and_congr_right fun hyt ↦ by
        have hct := concatTuple_mem_tuples hX hxt hyt
        constructor
        · rintro ⟨htt, h1, h2⟩
          exact func_ext ((mem_tuples hX hrlw).mp htt)
            ((mem_tuples hX hrlw).mp hct) fun idx hidx ↦ by
            obtain ⟨i, rfl⟩ := index_cases hidx
            by_cases hi : i.val < r
            · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
            · have he : i.val = r + (i.val - r) := by omega
              have hlt : i.val - r < l := by have := i.isLt; omega
              rw [he, apply_concatTuple_add' hlt, ← ordAdd_zfNat r (i.val - r)]
              exact h2 _ (zfNat_mem_iff.mpr hlt)
        · intro he; rw [he]
          exact ⟨hct,
            fun i hi ↦ by obtain ⟨k, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' k.isLt,
            fun q hq ↦ by
              obtain ⟨k, rfl⟩ := index_cases hq
              rw [ordAdd_zfNat]; exact apply_concatTuple_add' k.isLt⟩
    have hval := CaptureRank.def_value F hAtE_def
    have hmem_cat : Definable3 W.carrier fun s x y ↦
        x ∈ tuples W.carrier X (zfNat r) ∧ y ∈ tuples W.carrier X (zfNat l) ∧
        concatTuple r l x y ∈ Slice s := by
      have h : Definable3 W.carrier fun s x y ↦
          ∃ t ∈ T, (x ∈ tuples W.carrier X (zfNat r) ∧ y ∈ tuples W.carrier X (zfNat l) ∧
            t = concatTuple r l x y) ∧ Value F (At E) s t := by
        zfdef [hcat_def, hval]
      exact h.of_iff fun ρ _ ↦ by
        constructor
        · rintro ⟨t, _, ⟨hx', hy', rfl⟩, hv⟩
          exact ⟨hx', hy', ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hX hx' hy', hv⟩⟩
        · rintro ⟨hx', hy', hm⟩
          exact ⟨_, concatTuple_mem_tuples hX hx' hy', ⟨hx', hy', rfl⟩, (ZFSet.mem_sep.mp hm).2⟩
    have hpos_fib : Definable2 W.carrier fun s x ↦
        x ∈ tuples W.carrier X (zfNat r) ∧
        Positive W.carrier X (zfNat l)
          (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ Slice s) (tuples W.carrier X (zfNat l))) := by
      have _ : powersetIn W.carrier X ∈ W.carrier := powersetIn_mem hX
      have _ : tuples W.carrier X (zfNat r) ∈ W.carrier := tuples_mem _ hX _ hrm
      have h : Definable2 W.carrier fun s x ↦
          x ∈ tuples W.carrier X (zfNat r) ∧
          ∀ E₁ ∈ powersetIn W.carrier X, IsCountableIn W.carrier E₁ →
            ∃ z ∈ tuples W.carrier X (zfNat l), Distinct (zfNat l) z ∧
              CaptureVertices.Avoids (zfNat l) z E₁ ∧
              (x ∈ tuples W.carrier X (zfNat r) ∧ z ∈ tuples W.carrier X (zfNat l) ∧
                concatTuple r l x z ∈ Slice s) := by
        zfdef [hcnt, hdist_r, hav_r, hmem_cat]
      exact h.of_iff fun ρ _ ↦ and_congr_right fun hx' ↦ by
        constructor
        · intro hh E₁ hE₁m hE₁X hE₁c
          obtain ⟨z, hz, hd, ha, _, _, hs⟩ := hh E₁ ((mem_powersetIn hX).mpr ⟨hE₁m, hE₁X⟩) hE₁c
          exact ⟨z, hz, hd, ha, ZFSet.mem_sep.mpr ⟨hz, hs⟩⟩
        · intro hp E₁ hE₁p hE₁c
          obtain ⟨hE₁m, hE₁X⟩ := (mem_powersetIn hX).mp hE₁p
          obtain ⟨z, hz, hd, ha, hm⟩ := hp E₁ hE₁m hE₁X hE₁c
          exact ⟨z, hz, hd, ha, hx', hz, (ZFSet.mem_sep.mp hm).2⟩
    have hdisj_def : Definable2 W.carrier fun x y ↦
        ∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j := by
      zfdef [def_app, app_mem]
    have hgood_eq : Definable2 W.carrier fun s D ↦
        D ⊆ X ∧ IsCountableIn W.carrier D ∧
        ∀ x ∈ tuples W.carrier X (zfNat r),
          (x ∈ tuples W.carrier X (zfNat r) ∧
            Positive W.carrier X (zfNat l)
              (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ Slice s)
                (tuples W.carrier X (zfNat l)))) ↔
          ∃ y ∈ tuples W.carrier X (zfNat l), Distinct (zfNat l) y ∧
            CaptureVertices.Avoids (zfNat l) y D ∧
            (∀ i ∈ zfNat r, ∀ j ∈ zfNat l, apply x i ≠ apply y j) ∧
            (x ∈ tuples W.carrier X (zfNat r) ∧ y ∈ tuples W.carrier X (zfNat l) ∧
              concatTuple r l x y ∈ Slice s) := by
      have _ : tuples W.carrier X (zfNat r) ∈ W.carrier := tuples_mem _ hX _ hrm
      zfdef [hcnt, hpos_fib, hdist_r, hav_r, hdisj_def, hmem_cat]
    exact hgood_eq.of_iff fun _ _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun x hx' ↦ by
        rw [and_iff_right hx']
        exact iff_congr Iff.rfl (exists_congr fun y ↦ and_congr_right fun hy' ↦ by
          simp only [hx', hy', true_and])
  have hfm : finSeqs ZFSet.omega.{u} ∈ W.carrier := finSeqs_mem_of_mem omega_mem
  have hfc : IsCountableIn W.carrier (finSeqs ZFSet.omega.{u}) := isCountableIn_finSeqs_omega
  obtain ⟨df, hdfm, hdff, hdfspec⟩ := exists_selector_of_definable hfm (powersetIn_mem hX)
    hGood_def fun s hs ↦ by
      obtain ⟨D, hDm, hDX, hDc, hext⟩ := hpe r l (Slice s) (hSlice_b s hs)
      exact ⟨D, (mem_powersetIn hX).mpr ⟨hDm, hDX⟩, hDX, hDc, hext⟩
  let D₀ := ZFSet.sUnion (ran df)
  have hD₀m : D₀ ∈ W.carrier := sUnion_mem (ran_mem hdfm)
  have hD₀X : D₀ ⊆ X := fun a ha ↦ by
    obtain ⟨D, hD, haD⟩ := ZFSet.mem_sUnion.mp ha
    obtain ⟨s, hs⟩ := mem_ran.mp hD
    exact ((mem_powersetIn hX).mp (ZFSet.pair_mem_prod.mp (hdff.1 hs)).2).2 haD
  have hD₀c : IsCountableIn W.carrier D₀ :=
    isCountableIn_sUnion_of_isCountableIn (ran_mem hdfm)
      (countable_range hfm hfc hdfm hdff) fun D hD ↦ by
        obtain ⟨s, hs⟩ := mem_ran.mp hD
        have hsF := (ZFSet.pair_mem_prod.mp (hdff.1 hs)).1
        exact (apply_eq_of_mem (isFunction_of_isFunc hdff) hs).symm ▸ (hdfspec s hsF).2.1
  have hD₀c' : IsCountableIn W' D₀ := let ⟨g, hgm, hgi⟩ := hD₀c; ⟨g, hWW' hgm, hgi⟩
  have hD_sub : ∀ s ∈ finSeqs ZFSet.omega.{u}, apply df s ⊆ D₀ := fun s hs a ha ↦
    ZFSet.mem_sUnion.mpr ⟨apply df s, mem_ran.mpr ⟨s, CaptureVertices.graph hdff hs⟩, ha⟩
  refine ⟨D₀, hWW' hD₀m, hD₀X, hD₀c', fun x hxt ↦ ?_⟩
  have hxt0 : x ∈ tuples W.carrier X (zfNat r) := by rwa [← tuples_ext hWW' hX hrw]
  have htupl_eq : tuples W' X (zfNat l) = tuples W.carrier X (zfNat l) := tuples_ext hWW' hX hlw
  rw [htupl_eq]
  constructor
  · intro hpos
    have hrx_m : ran x ∈ W.carrier :=
      ran_mem (TransitiveModel.trans (tuples_mem _ hX _ hrm) hxt0)
    have hrx_X : ran x ⊆ X := fun a ha ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (((mem_tuples hX hrw).mp hxt0).1 hi)).2
    have hrx_c : IsCountableIn W.carrier (ran x) :=
      countable_range hrm
        (isCountableIn_of_subset hrm omega_mem
          (fun _ h ↦ isOrdinal_omega.isTransitive _ hrw h) isCountableIn_omega)
        (TransitiveModel.trans (tuples_mem _ hX _ hrm) hxt0)
        ((mem_tuples hX hrw).mp hxt0)
    have hrx_c' : IsCountableIn W' (ran x) := let ⟨g, hgm, hgi⟩ := hrx_c; ⟨g, hWW' hgm, hgi⟩
    obtain ⟨y, hyt, hyd, hya, hyS⟩ := hpos (D₀ ∪ ran x) (union_mem (hWW' hD₀m) (hWW' hrx_m))
      (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hD₀X ·) (hrx_X ·))
      (isCountableIn_union (hWW' hD₀m) (hWW' hrx_m) hD₀c' hrx_c')
    obtain ⟨_, hyS'⟩ := ZFSet.mem_sep.mp hyS
    refine ⟨y, by rwa [← htupl_eq], hyd,
      fun i hi ha ↦ hya i hi (ZFSet.mem_union.mpr (.inl ha)),
      fun i hi j hj heq ↦ hya j hj (ZFSet.mem_union.mpr (.inr
        (mem_ran.mpr ⟨i, heq ▸ pair_apply_mem
          (isFunction_of_isFunc ((mem_tuples hX hrw).mp hxt0))
          ((dom_eq_of_isFunc ((mem_tuples hX hrw).mp hxt0)).symm ▸ hi)⟩))),
      hyS'⟩
  · rintro ⟨y, hyt, hyd, hya, hdisj, hyS⟩
    by_contra hnot
    have hfib_b : ZFSet.sep (fun z ↦ concatTuple r l x z ∈ S) (tuples W' X (zfNat l)) ∈
        borel W' X (zfNat l) := borel_fiber_left (hWW' hX) hxt hS
    rw [htupl_eq] at hfib_b
    obtain ⟨E₀, hE₀m, hE₀X, hE₀c, hE₀hit⟩ :=
      CaptureTheta.fan_nonpos_covered_ground F hK hX hlw hfib_b hnot
    have hy_ev : concatTuple r l x y ∈ eval T E H := hEval.symm ▸ hyS
    obtain ⟨_, p, hpH, hpAt⟩ := ZFSet.mem_sep.mp hy_ev
    have hpF : CaptureEvents.Forces F.poset E p (concatTuple r l x y) :=
      fun r' hr' hrp ↦ ⟨r', hr', F.poset.le_refl r' hr', hE.toCode.down hrp hpAt⟩
    -- Build canonical `F.poset`-name for `S_x` and force `E₀`-covering!
    let Sx_name : ZFSet.{u} :=
      ZFSet.sep (fun pr ↦ ∃ z ∈ tuples W.carrier X (zfNat l), ∃ q ∈ F.poset.P,
        pr = ZFSet.pair (check F.poset.one z) q ∧ At E q (concatTuple r l x z))
        (ZFSet.prod (RandomGuess.checks F.poset.one (tuples W.carrier X (zfNat l))) F.poset.P)
    have hSx_m : Sx_name ∈ W.carrier := by
      have hck : Definable2 W.carrier fun w z ↦ w = check F.poset.one z :=
        ((definable2_check (M := W.carrier) F.poset.one_mem).reindex
          (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
      have hcm : ∀ z ∈ W.carrier, check F.poset.one z ∈ W.carrier :=
        fun _ hz ↦ check_mem F.poset.one_mem hz
      have hcat_at : Definable2 W.carrier fun q z ↦
          z ∈ tuples W.carrier X (zfNat l) ∧ q ∈ F.poset.P ∧ At E q (concatTuple r l x z) := by
        have h : Definable2 W.carrier fun q z ↦
            z ∈ tuples W.carrier X (zfNat l) ∧ q ∈ F.poset.P ∧
            ∃ t ∈ T, (∀ i ∈ zfNat r, apply t i = apply x i) ∧
              (∀ j ∈ zfNat l, apply t (ordAdd (zfNat r) j) = apply z j) ∧
              At E q t := by
          have h2 : Definable2 W.carrier fun t z ↦
              ∀ j ∈ zfNat l, apply t (ordAdd (zfNat r) j) = apply z j := by
            have hfin : ∀ k : ℕ, Definable2 W.carrier fun t z ↦
                ∀ i : ℕ, i < k → apply t (zfNat (r + i)) = apply z (zfNat i) := by
              intro k; induction k with
              | zero =>
                exact (by zfdef : Definable2 W.carrier fun _ _ ↦ True).of_iff fun _ _ ↦ by simp
              | succ k ih =>
                have hk : Definable2 W.carrier fun t z ↦
                    apply t (zfNat (r + k)) = apply z (zfNat k) := by
                  have _ : zfNat.{u} (r + k) ∈ W.carrier :=
                    W.model.trans omega_mem (zfNat_mem_omega (r + k))
                  have _ : zfNat.{u} k ∈ W.carrier :=
                    W.model.trans omega_mem (zfNat_mem_omega k)
                  zfdef [def_app, app_mem]
                exact (ih.and hk).of_iff fun _ _ ↦
                  ⟨fun ⟨h1, h2⟩ i hi ↦ (Nat.lt_succ_iff_lt_or_eq.mp hi).elim (h1 i) (· ▸ h2),
                   fun h ↦ ⟨fun i hi ↦ h i (Nat.lt_succ_of_lt hi), h k (Nat.lt_succ_self k)⟩⟩
            exact (hfin l).of_iff fun _ _ ↦
              ⟨fun h j hj ↦ by
                  obtain ⟨i, rfl⟩ := index_cases hj
                  rw [ordAdd_zfNat]; exact h i.val i.isLt,
               fun h i hi ↦ by
                  have := h (zfNat i) (zfNat_mem_iff.mpr hi)
                  rwa [ordAdd_zfNat] at this⟩
          have _ : x ∈ W.carrier := W.model.trans (tuples_mem _ hX _ hrm) hxt0
          have _ : zfNat.{u} r ∈ W.carrier := hrm
          have _ : zfNat.{u} l ∈ W.carrier := hlm
          have _ : tuples W.carrier X (zfNat l) ∈ W.carrier := hTl_m
          have _ : F.poset.P ∈ W.carrier := F.poset.P_mem
          have _ : T ∈ W.carrier := hTm
          zfdef [hAtE_def, def_app, app_mem, h2]
        exact h.of_iff fun ρ _ ↦ and_congr_right fun hz ↦ and_congr_right fun _ ↦ by
          have hct := concatTuple_mem_tuples hX hxt0 hz
          constructor
          · rintro ⟨t, htt, h1, h2, hat⟩
            have heq : t = concatTuple r l x (ρ 1) :=
              func_ext ((mem_tuples hX hrlw).mp htt) ((mem_tuples hX hrlw).mp hct) fun idx hidx ↦ by
                obtain ⟨i, rfl⟩ := index_cases hidx
                by_cases hi : i.val < r
                · rw [apply_concatTuple_lt' hi]; exact h1 _ (zfNat_mem_iff.mpr hi)
                · have he : i.val = r + (i.val - r) := by omega
                  have hlt : i.val - r < l := by have := i.isLt; omega
                  have ha := h2 _ (zfNat_mem_iff.mpr hlt)
                  rw [he, apply_concatTuple_add' hlt, ← ordAdd_zfNat r (i.val - r)]
                  exact ha
            exact heq ▸ hat
          · intro hat
            exact ⟨concatTuple r l x (ρ 1), hct,
              fun i hi ↦ by obtain ⟨k, rfl⟩ := index_cases hi; exact apply_concatTuple_lt' k.isLt,
              fun j hj ↦ by
                obtain ⟨k, rfl⟩ := index_cases hj
                rw [ordAdd_zfNat]; exact apply_concatTuple_add' k.isLt, hat⟩
      let isCheck (w z : ZFSet.{u}) : Prop := w = check F.poset.one z
      have hisCheck : Definable2 W.carrier isCheck := hck
      have hcat_ok : Definable2 W.carrier fun q z ↦
          z ∈ tuples W.carrier X (zfNat l) ∧ q ∈ F.poset.P ∧ At E q (concatTuple r l x z) :=
        hcat_at
      exact sep_mem_of_definable (by
        have h' : Definable1 W.carrier fun pr ↦
            ∃ z ∈ tuples W.carrier X (zfNat l), ∃ q ∈ F.poset.P,
              (∃ w ∈ W.carrier, isCheck w z ∧ pr = ZFSet.pair w q) ∧
              (z ∈ tuples W.carrier X (zfNat l) ∧ q ∈ F.poset.P ∧
                At E q (concatTuple r l x z)) := by
          have _ : tuples W.carrier X (zfNat l) ∈ W.carrier := hTl_m
          have _ : F.poset.P ∈ W.carrier := F.poset.P_mem
          zfdef [hisCheck, hcat_ok]
        exact h'.of_iff fun _ _ ↦ exists_congr fun z ↦ and_congr_right fun hz ↦
          exists_congr fun q ↦ and_congr_right fun hq ↦ by
            simp only [hz, hq, true_and]
            exact and_congr_left fun _ ↦
              ⟨fun ⟨_, _, hw, hp⟩ ↦ hw ▸ hp,
               fun hp ↦ ⟨check F.poset.one z, hcm z (W.model.trans hTl_m hz), rfl, hp⟩⟩)
        (prod_mem (RandomGuess.checks_mem F.poset.one_mem hTl_m) F.poset.P_mem)
    have hSx_N : Name F.poset Sx_name := ⟨hSx_m, isName_iff.mpr fun pr hpr ↦ by
      obtain ⟨-, z, hz, q, hq, rfl, -⟩ := ZFSet.mem_sep.mp hpr
      exact ⟨check F.poset.one z, q, rfl, hq,
        isName_check F.poset.one_mem_P z⟩⟩
    have hSx_val : ∀ H', ∀ hH' : IsGeneric F.poset H', ∀ z,
        z ∈ val H' Sx_name ↔
          z ∈ tuples W.carrier X (zfNat l) ∧ concatTuple r l x z ∈ eval T E H' := by
      intro H' hH' z; constructor
      · intro hz
        obtain ⟨σ, q, hσq, hqH, rfl⟩ := Forcing.mem_val.mp hz
        obtain ⟨-, z₀, hz₀, q', _, hpair, hat⟩ := ZFSet.mem_sep.mp hσq
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        rw [val_check hH'.one_mem]
        exact ⟨hz₀, ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hX hxt0 hz₀, q, hqH, hat⟩⟩
      · rintro ⟨hz, hev⟩
        obtain ⟨-, q, hqH, hat⟩ := ZFSet.mem_sep.mp hev
        refine Forcing.mem_val.mpr ⟨check F.poset.one z, q, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨RandomGuess.mem_checks.mpr ⟨z, hz, rfl⟩, hH'.subset hqH⟩,
            z, hz, q, hH'.subset hqH, rfl, hat⟩, hqH, val_check hH'.one_mem z⟩
    have hX_N : Name F.poset (check F.poset.one X) :=
      ⟨check_mem F.poset.one_mem hX, isName_check F.poset.one_mem_P X⟩
    have hE₀_N : Name F.poset (check F.poset.one E₀) :=
      ⟨check_mem F.poset.one_mem hE₀m, isName_check F.poset.one_mem_P E₀⟩
    have h0_N : Name F.poset ∅ :=
      ⟨empty_mem _, isName_iff.mpr fun z hz ↦ (ZFSet.notMem_empty z hz).elim⟩
    have htest_hit : (fanHitReq l).test W' (val H Sx_name)
        (val H (check F.poset.one X)) (val H (check F.poset.one E₀)) (val H ∅) := by
      rw [val_check hK.one_mem, val_check hK.one_mem]
      intro z hz hd ha hmem
      have hz0 : z ∈ tuples W.carrier X (zfNat l) := by rwa [← htupl_eq]
      exact hE₀hit z (htupl_eq.symm ▸ hz0) hd ha (ZFSet.mem_sep.mpr ⟨hz0,
        hEval ▸ ((hSx_val H hK z).mp hmem).2⟩)
    obtain ⟨q₀, hq₀H, hfq₀⟩ := ((fanHitReq l).truth hSx_N hX_N hE₀_N h0_N hK).mp htest_hit
    obtain ⟨w, hwH, hwp, hwq⟩ := hK.directed hpH hq₀H
    have hwP : w ∈ F.poset.P := hK.subset hwH
    obtain ⟨_, s, hsw⟩ := F.mem_poset.mp hwP
    have hs_fin : s ∈ finSeqs ZFSet.omega.{u} := (F.mem_poset.mp hwP).1.2.1 hsw.1
    have hwF : CaptureEvents.Forces F.poset E w (concatTuple r l x y) :=
      fun r' hr' hrw ↦ hpF r' hr' (hrw.trans hwp)
    have hval_y : Value F (At E) s (concatTuple r l x y) :=
      CaptureRank.value_iff.mpr ⟨w, hwP, hsw, hwF⟩
    have hDs_sub : apply df s ⊆ D₀ := hD_sub s hs_fin
    have hpos_s : Positive W.carrier X (zfNat l)
        (ZFSet.sep (fun z ↦ concatTuple r l x z ∈ Slice s) (tuples W.carrier X (zfNat l))) :=
      ((hdfspec s hs_fin).2.2 x hxt0).mpr
        ⟨y, htupl_eq ▸ hyt, hyd, fun i hi hm ↦ hya i hi (hDs_sub hm), hdisj,
          ZFSet.mem_sep.mpr ⟨concatTuple_mem_tuples hX hxt0 (htupl_eq ▸ hyt), hval_y⟩⟩
    have hrx_m : ran x ∈ W.carrier :=
      ran_mem (TransitiveModel.trans (tuples_mem _ hX _ hrm) hxt0)
    have hrx_X : ran x ⊆ X := fun a ha ↦ by
      obtain ⟨i, hi⟩ := mem_ran.mp ha
      exact (ZFSet.pair_mem_prod.mp (((mem_tuples hX hrw).mp hxt0).1 hi)).2
    have hrx_c : IsCountableIn W.carrier (ran x) :=
      countable_range hrm
        (isCountableIn_of_subset hrm omega_mem
          (fun _ h ↦ isOrdinal_omega.isTransitive _ hrw h) isCountableIn_omega)
        (TransitiveModel.trans (tuples_mem _ hX _ hrm) hxt0)
        ((mem_tuples hX hrw).mp hxt0)
    obtain ⟨z, hzt, hzd, hza, hzS⟩ := hpos_s (E₀ ∪ ran x) (union_mem hE₀m hrx_m)
      (fun a ha ↦ (ZFSet.mem_union.mp ha).elim (hE₀X ·) (hrx_X ·))
      (isCountableIn_union hE₀m hrx_m hE₀c hrx_c)
    have hval_z : Value F (At E) s (concatTuple r l x z) :=
      (ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hzS).2).2
    obtain ⟨p_z, hpzP, hspz, hpzF⟩ := CaptureRank.value_iff.mp hval_z
    obtain ⟨hinterP, _⟩ := hsw.inter hwP hspz hpzP
    have hle_w : F.poset.Le (w ∩ p_z) w := F.le_iff.mpr ⟨hinterP, hwP, fun _ h ↦
      (ZFSet.mem_inter.mp h).1⟩
    have hle_pz : F.poset.Le (w ∩ p_z) p_z := F.le_iff.mpr ⟨hinterP, hpzP, fun _ h ↦
      (ZFSet.mem_inter.mp h).2⟩
    obtain ⟨r_z, hr_zP, hr_z_le, hr_z_at⟩ := hpzF (w ∩ p_z) hinterP hle_pz
    obtain ⟨H', hH', hrzH⟩ := exists_generic W F.poset hr_zP
    have hq₀H' : q₀ ∈ H' :=
      hH'.upward hrzH (hK.subset hq₀H) ((hr_z_le.trans hle_w).trans hwq)
    have hz_in_Sx : z ∈ val H' Sx_name :=
      (hSx_val H' hH' z).mpr ⟨hzt, ZFSet.mem_sep.mpr
        ⟨concatTuple_mem_tuples hX hxt0 hzt, r_z, hrzH, hr_z_at⟩⟩
    have hhit' := ((fanHitReq l).forced_iff hSx_N hX_N hE₀_N h0_N (hK.subset hq₀H)).mp
      hfq₀ H' hH' hq₀H'
    have hhit'' : ∀ z ∈ tuples (W.extend F.poset hH').carrier X (zfNat l),
        Distinct (zfNat l) z → CaptureVertices.Avoids (zfNat l) z E₀ →
          z ∉ val H' Sx_name := by
      simpa only [fanHitReq, val_check hH'.one_mem] using hhit'
    exact hhit'' z (tuples_sub_of_subset (W := (W.extend F.poset hH').carrier)
      (subset_genericExtension F.poset hH'.one_mem) hX hlw hzt)
      hzd (fun i hi hm ↦ hza i hi (ZFSet.mem_union.mpr (.inl hm))) hz_in_Sx

end TopologyByExample.Forcing.CaptureWideModels
