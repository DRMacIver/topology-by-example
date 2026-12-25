/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepCfOmega
public import TopologyByExample.Forcing.CaptureBorelStep.CodeComplete

/-!
# Code-forcing witness discharge for `hasPosExt_ext_of_code_elem`

Discharges the code-forcing witness inside `gm.middleSubmodel` feeding
`WideHooksPrepCfOmega.hasPosExt_ext_of_code_elem`:

1. `tuples_middle_of_ext`: every finite tuple `t ∈ tuples W₀ c.X (zfNat m)` in
   a generic extension `W₀ = s.middle[G₀]` already belongs to
   `tuples s.middle.carrier c.X (zfNat m)`.
2. `codeDec_elem_bundle_of_middle`: turns any `CodeDecRel` witness
   `(C_nice, p₀, Hpos, Hneg) ∈ s.middle.carrier` into the full
   `gm.middleSubmodel`-internal bundle (`nameOfNice_mem_N`, `niceOfCodeName_mem_N`,
   `elem_sep_D₀_mem_N`, `elem_sep_hit_mem_N`, `elem_sep_wit_mem_N`).
3. `code_forcing_witness_of_codeDec`: constructs `(G_x, G_xy, q)` satisfying
   every conclusion of `hasPosExt_ext_of_code_elem`'s `hcode` premise from
   `IndGenAt`, `TowerRO` (via `indGenAt_and_extendsElem_of_towerRO`), and
   `codeDec_sound_and_elem_iff`.
4. `hasPosExt_ext_of_towerRO_codeDec`: composes `hasPosExt_ext_of_code_elem`
   with `code_forcing_witness_of_codeDec` to produce the exact `hpos_ext_ext`
   hypothesis of `IndExtState.limit_cf_omega_done`!

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureBorelStep

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ : ZFSet.{u}}

/-! ### 1. Finite tuples in `W₀` already lie in `s.middle` -/

/-- Any finite tuple `t ∈ tuples W₀ c.X (zfNat m)` over a generic extension
`W₀ = s.middle[G₀]` already belongs to `tuples s.middle.carrier c.X (zfNat m)`. -/
theorem tuples_middle_of_ext {P₀ : ForcingPoset s.middle.carrier}
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric P₀ G₀)
    {m : ℕ} {t : ZFSet.{u}}
    (ht : t ∈ tuples (s.middle.extend P₀ hG₀).carrier c.X (zfNat m)) :
    t ∈ tuples s.middle.carrier c.X (zfNat m) := by
  have hXM : c.X ∈ s.middle.carrier := s.ground_sub c.mem_X
  have hXW : c.X ∈ (s.middle.extend P₀ hG₀).carrier :=
    subset_genericExtension P₀ hG₀.one_mem hXM
  exact (mem_tuples hXM (zfNat_mem_omega m)).mpr
    ((mem_tuples hXW (zfNat_mem_omega m)).mp ht)

/-- Helper: `concatTuple m l x y ∈ tuples s.middle.carrier c.X (zfNat (m + l))`. -/
theorem concatTuple_mem_middle {m l : ℕ} {x y : ZFSet.{u}}
    (hx : x ∈ tuples s.middle.carrier c.X (zfNat m))
    (hy : y ∈ tuples s.middle.carrier c.X (zfNat l)) :
    concatTuple m l x y ∈ tuples s.middle.carrier c.X (zfNat (m + l)) :=
  concatTuple_mem_tuples (s.ground_sub c.mem_X) hx hy

/-- Helper: `Distinct (zfNat (m + l)) (concatTuple m l x y)` from distinctness
and disjointness of `x` and `y`. -/
theorem distinct_concatTuple {m l : ℕ} {x y : ZFSet.{u}}
    (hxd : Distinct (zfNat m) x) (hyd : Distinct (zfNat l) y)
    (hdj : ∀ j : Fin m, ∀ q : Fin l, apply x (zfNat j.val) ≠ apply y (zfNat q.val)) :
    Distinct (zfNat (m + l)) (concatTuple m l x y) := by
  intro i hi j hj hij
  obtain ⟨i', rfl⟩ := index_cases hi
  obtain ⟨j', rfl⟩ := index_cases hj
  have hci : apply (concatTuple m l x y) (zfNat i'.val) =
      if i'.val < m then apply x (zfNat i'.val) else apply y (zfNat (i'.val - m)) :=
    tuple_apply (f := fun r : Fin (m + l) ↦
      if r.val < m then apply x (zfNat r.val) else apply y (zfNat (r.val - m))) i'
  have hcj : apply (concatTuple m l x y) (zfNat j'.val) =
      if j'.val < m then apply x (zfNat j'.val) else apply y (zfNat (j'.val - m)) :=
    tuple_apply (f := fun r : Fin (m + l) ↦
      if r.val < m then apply x (zfNat r.val) else apply y (zfNat (r.val - m))) j'
  rw [hci, hcj] at hij
  by_cases h1 : i'.val < m <;> by_cases h2 : j'.val < m
  · rw [ite_eq_left h1, ite_eq_left h2] at hij
    exact hxd _ (index_mem (⟨i'.val, h1⟩ : Fin m)) _ (index_mem (⟨j'.val, h2⟩ : Fin m)) hij
  · rw [ite_eq_left h1, ite_eq_right h2] at hij
    exact (hdj ⟨i'.val, h1⟩ ⟨j'.val - m, by omega⟩ hij).elim
  · rw [ite_eq_right h1, ite_eq_left h2] at hij
    exact (hdj ⟨j'.val, h2⟩ ⟨i'.val - m, by omega⟩ hij.symm).elim
  · rw [ite_eq_right h1, ite_eq_right h2] at hij
    have heq := hyd _ (index_mem (⟨i'.val - m, by omega⟩ : Fin l)) _
      (index_mem (⟨j'.val - m, by omega⟩ : Fin l)) hij
    exact congrArg zfNat (by have := zfNat_injective heq; dsimp only at this; omega)

/-! ### 2. `codeDec` forcing-witness package -/

/-- Exact `CodeDecRel` witness package in `gm.middleSubmodel` for a Borel set
`B_pb ∈ borel W₀ c.X (zfNat n)` evaluated by a code `C_pb ∈ W₀`. -/
structure PullbackCodeDec (S : RemapStageData s c P_tag δ)
    {params θ : ZFSet.{u}} (gm : GoodCutModel s θ)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (n : ℕ) (B_pb : ZFSet.{u}) : Prop where
  /-- Code, nice name, base condition, decision sets, and evaluation witnesses. -/
  exists_witness : ∃ (C_pb C_name p₀ Hpos Hneg E₀ α rk : ZFSet.{u}),
    C_name ∈ gm.middleSubmodel ∧ IsName (S.iters 0).poset.P C_name ∧
    val G₀ C_name = C_pb ∧
    p₀ ∈ G₀ ∧ p₀ ∈ gm.middleSubmodel ∧
    (S.emb 0 n).fn ∈ gm.middleSubmodel ∧
    CodeDecRel s c δ (S.emb 0 n) (0 + n)
      (niceOfCodeName (S.iters 0).poset (0 + n) C_name) p₀ Hpos Hneg ∧
    Hpos ∈ gm.middleSubmodel ∧ Hneg ∈ gm.middleSubmodel ∧
    IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat (0 + n)) C_pb E₀ α rk ∧
    E₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
    α ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
    rk ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
    ∅ ∈ dom E₀ ∧ C_pb ⊆ codeBase (zfNat (0 + n)) ∧
    (∀ u ∈ C_pb, u ∈ gm.middleSubmodel) ∧
    (∀ u ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ (S.iters 0).poset.Le q p₀ ∧
        (ForcesInNice (S.iters 0).poset
            (niceOfCodeName (S.iters 0).poset (0 + n) C_name) q u ∨
         ∀ q' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q' q →
           ¬ ForcesInNice (S.iters 0).poset
             (niceOfCodeName (S.iters 0).poset (0 + n) C_name) q' u) ∨
        ¬ (S.iters 0).poset.Compat q p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel) ∧
    (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
      ZFSet.sep (fun r ↦ ¬ (S.iters (0 + n)).poset.Compat r ep ∨
        ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters (0 + n)).poset.P ∈
        gm.middleSubmodel) ∧
    (∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ ¬ (S.iters (0 + n)).poset.Compat q w₀ ∨
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t j) q ∈ Hpos)
        (S.iters (0 + n)).poset.P ∈ gm.middleSubmodel) ∧
    (∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat n),
      t ∈ B_pb ↔ t ∈ apply E₀ ∅)

set_option linter.longDeclaration false in
/-- Helper: cast `IsElemGeneric` / `MatchesBase` / `ExtendsElem` across `k = 0 + k`. -/
private theorem codeDec_sound_zero_add {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {k : ℕ} {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {t_tup : ZFSet.{u}} (ht : t_tup ∈ tuples s.middle.carrier c.X (zfNat k))
    {G : Set ZFSet.{u}} (hG_el : IsElemGeneric (S.iters k).poset gm.middleSubmodel G)
    (hG_mb : MatchesBase S k gm.middleSubmodel t_tup G)
    (hG_ext : ExtendsElem S 0 k gm.middleSubmodel G₀ G)
    {C_name p₀ Hpos Hneg E₀ α rk : ZFSet.{u}}
    (hCN : C_name ∈ gm.middleSubmodel) (hCName : IsName (S.iters 0).poset.P C_name)
    (hp₀G : p₀ ∈ G₀)
    (hDec : CodeDecRel s c δ (S.emb 0 k) (0 + k)
      (niceOfCodeName (S.iters 0).poset (0 + k) C_name) p₀ Hpos Hneg)
    (hEval : IsCodeEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat (0 + k)) (val G₀ C_name) E₀ α rk)
    (hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + k)))
    (hmem_tag_N : ∀ u ∈ val G₀ C_name, u ∈ gm.middleSubmodel)
    (hsD : ∀ u ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ (S.iters 0).poset.Le q p₀ ∧
        (ForcesInNice (S.iters 0).poset
            (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q u ∨
         ∀ q' ∈ (S.iters 0).poset.P, (S.iters 0).poset.Le q' q →
           ¬ ForcesInNice (S.iters 0).poset
             (niceOfCodeName (S.iters 0).poset (0 + k) C_name) q' u) ∨
        ¬ (S.iters 0).poset.Compat q p₀) (S.iters 0).poset.P ∈ gm.middleSubmodel)
    (hsH : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ ep ∈ gm.middleSubmodel,
      ZFSet.sep (fun r ↦ ¬ (S.iters (0 + k)).poset.Compat r ep ∨
        ZFSet.pair t r ∈ Hpos ∨ ZFSet.pair t r ∈ Hneg) (S.iters (0 + k)).poset.P ∈
        gm.middleSubmodel)
    (hsW : ∀ t ∈ finSeqs ZFSet.omega.{u}, ∀ w₀ ∈ gm.middleSubmodel,
      ZFSet.sep (fun q ↦ ¬ (S.iters (0 + k)).poset.Compat q w₀ ∨
        ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq t j) q ∈ Hpos)
        (S.iters (0 + k)).poset.P ∈ gm.middleSubmodel)
    (hdom0 : ∅ ∈ dom E₀)
    (hdec0 : ∃ r ∈ G, ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) :
    (t_tup ∈ apply E₀ ∅ ↔ ∃ r ∈ G, ZFSet.pair ∅ r ∈ Hpos) ∧
    (t_tup ∉ apply E₀ ∅ ↔ ∃ r ∈ G, ZFSet.pair ∅ r ∈ Hneg) := by
  have hk : k = 0 + k := (Nat.zero_add k).symm
  have hG_el' : IsElemGeneric (S.iters (0 + k)).poset gm.middleSubmodel G := by
    simpa only [Nat.zero_add] using hG_el
  have hG_mb' : MatchesBase S (0 + k) gm.middleSubmodel t_tup G := by
    simpa only [Nat.zero_add] using hG_mb
  have ht' : t_tup ∈ tuples s.middle.carrier c.X (zfNat (0 + k)) := by
    simpa only [Nat.zero_add] using ht
  exact codeDec_sound_and_elem_iff mp h1_0N h0N hG₀ ht' hG_el' hG_mb' hG_ext
    hCN hCName hp₀G hDec hEval hC_sub hmem_tag_N hsD hsH hsW ∅ hdom0 hdec0

set_option linter.longDeclaration false in
/-- Discharge the `(G_x, G_xy, q)` code-forcing witness of
`WideHooksPrepCfOmega.hasPosExt_ext_of_code_elem` directly from `IndGenAt`,
`TowerRO` (`indGenAt_and_extendsElem_of_towerRO`), `codeDec_sound_and_elem_iff`,
and a `PullbackCodeDec` witness inside `gm.middleSubmodel`. -/
theorem code_forcing_witness_of_codeDec {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}} {gm : GoodCutModel s θ}
    (mp : ModelParams S params gm) (R : TowerRO S)
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (hEmbN : ∀ a b, (S.emb a b).fn ∈ gm.middleSubmodel)
    (hemb_appN : ∀ a b, ∀ p ∈ (S.iters a).poset.P, p ∈ gm.middleSubmodel →
      apply (S.emb a b).fn p ∈ gm.middleSubmodel)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {V₀ : ZFSet.{u}}
    (hV₀N₀ : V₀ ⊆ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀)
    {r l m : ℕ} {B : ZFSet.{u}}
    (spec : Fin r → Sum ZFSet.{u} (Fin m))
    (hpb_dec : PullbackCodeDec (params := params) S gm G₀ hG₀ (m + l)
      (pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec))
    {x_out y : ZFSet.{u}}
    (hxo : x_out ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat m))
    (hxo_d : Distinct (zfNat m) x_out)
    (hxo_nN : ∀ j : Fin m, apply x_out (zfNat j.val) ∉
      genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀)
    (hy : y ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l))
    (hyd : Distinct (zfNat l) y)
    (hynN : ∀ q : Fin l, apply y (zfNat q.val) ∉
      genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀)
    (hdj : ∀ j : Fin m, ∀ q : Fin l,
      apply x_out (zfNat j.val) ≠ apply y (zfNat q.val))
    (hpb : concatTuple m l x_out y ∈
      pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec) :
    ∃ (G_x _G_xy : Set ZFSet.{u}) (q : ZFSet.{u}),
      x_out ∈ tuples s.middle.carrier c.X (zfNat m) ∧
      (∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        ∀ p, p ∈ G_x ↔ p ∈ g) ∧
      IsElemGeneric (S.iters m).poset gm.middleSubmodel G_x ∧
      MatchesBase S m gm.middleSubmodel x_out G_x ∧
      ExtendsElem S 0 m gm.middleSubmodel G₀ G_x ∧
      q ∈ (S.iters (m + l)).poset.P ∧ q ∈ gm.middleSubmodel ∧
      (∀ p ∈ G_x, (S.iters (m + l)).poset.Compat (apply (S.emb m l).fn p) q) ∧
      (∀ z ∈ tuples s.middle.carrier c.X (zfNat l),
        Distinct (zfNat l) z →
        CaptureVertices.Avoids (zfNat l) z gm.middleSubmodel →
        CaptureVertices.Avoids (zfNat l) z V₀ →
        (∀ i ∈ zfNat m, ∀ j ∈ zfNat l, apply x_out i ≠ apply z j) →
        ∀ (G_xz : Set ZFSet.{u}),
          (∃ g ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
            ∀ p, p ∈ G_xz ↔ p ∈ g) →
          IsElemGeneric (S.iters (m + l)).poset gm.middleSubmodel G_xz →
          MatchesBase S (m + l) gm.middleSubmodel (concatTuple m l x_out z) G_xz →
          ExtendsElem S 0 (m + l) gm.middleSubmodel G₀ G_xz →
          q ∈ G_xz →
          concatTuple m l x_out z ∈
            pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
              c.X B r l m spec) := by
  let P₀ := (S.iters 0).poset
  let Pml := (S.iters (m + l)).poset
  let N := gm.middleSubmodel
  let N₀ := genericSubmodel P₀ N G₀
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have h0N : (∅ : ZFSet.{u}) ∈ N := empty_mem_N' mp
  have h1_0N : P₀.one ∈ N := iter_one_mem_elem mp 0
  have hN_sub_N₀ : N ⊆ N₀ := fun z hz ↦
    (mem_genericSubmodel_iff P₀ hG₀.one_mem).mpr
      ⟨check P₀.one z, Tools.check_mem_N hθM hθReg hωθ hEl h1_0N hz,
        isName_check P₀.one_mem_P z, val_check hG₀.one_mem z⟩
  have hxo_M : x_out ∈ tuples s.middle.carrier c.X (zfNat m) := tuples_middle_of_ext hG₀ hxo
  have hy_M : y ∈ tuples s.middle.carrier c.X (zfNat l) := tuples_middle_of_ext hG₀ hy
  have hxy_M : concatTuple m l x_out y ∈ tuples s.middle.carrier c.X (zfNat (m + l)) :=
    concatTuple_mem_middle hxo_M hy_M
  have hxy_W₀ : concatTuple m l x_out y ∈ tuples W₀ c.X (zfNat (m + l)) :=
    concatTuple_mem_tuples (subset_genericExtension P₀ hG₀.one_mem (s.ground_sub c.mem_X)) hxo hy
  have hxo_N : CaptureVertices.Avoids (zfNat m) x_out N := fun i hi hm ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    exact hxo_nN j (hN_sub_N₀ hm)
  have hxo_V : CaptureVertices.Avoids (zfNat m) x_out V₀ := fun i hi hm ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    exact hxo_nN j (hV₀N₀ hm)
  have hy_N : CaptureVertices.Avoids (zfNat l) y N := fun i hi hm ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    exact hynN j (hN_sub_N₀ hm)
  have hy_V : CaptureVertices.Avoids (zfNat l) y V₀ := fun i hi hm ↦ by
    obtain ⟨j, rfl⟩ := index_cases hi
    exact hynN j (hV₀N₀ hm)
  have hxy_d : Distinct (zfNat (m + l)) (concatTuple m l x_out y) :=
    distinct_concatTuple hxo_d hyd hdj
  have hxy_N : CaptureVertices.Avoids (zfNat (m + l)) (concatTuple m l x_out y) N := by
    intro i hi; obtain ⟨j, rfl⟩ := index_cases hi
    have hc : apply (concatTuple m l x_out y) (zfNat j.val) =
        if j.val < m then apply x_out (zfNat j.val) else apply y (zfNat (j.val - m)) :=
      tuple_apply (f := fun r : Fin (m + l) ↦
        if r.val < m then apply x_out (zfNat r.val) else apply y (zfNat (r.val - m))) j
    rw [hc]; split_ifs with hlt
    · exact hxo_N _ (index_mem (⟨j.val, hlt⟩ : Fin m))
    · exact hy_N _ (index_mem (⟨j.val - m, by omega⟩ : Fin l))
  have hxy_V : CaptureVertices.Avoids (zfNat (m + l)) (concatTuple m l x_out y) V₀ := by
    intro i hi; obtain ⟨j, rfl⟩ := index_cases hi
    have hc : apply (concatTuple m l x_out y) (zfNat j.val) =
        if j.val < m then apply x_out (zfNat j.val) else apply y (zfNat (j.val - m)) :=
      tuple_apply (f := fun r : Fin (m + l) ↦
        if r.val < m then apply x_out (zfNat r.val) else apply y (zfNat (r.val - m))) j
    rw [hc]; split_ifs with hlt
    · exact hxo_V _ (index_mem (⟨j.val, hlt⟩ : Fin m))
    · exact hy_V _ (index_mem (⟨j.val - m, by omega⟩ : Fin l))
  obtain ⟨hInd, hExt_fn⟩ :=
    indGenAt_and_extendsElem_of_towerRO mp R hpow_P0 (hEmbN 0) (hemb_appN 0) hG₀ V₀
  obtain ⟨G_x, hGxm, hGxel, hGxmb, hGxext⟩ := hInd m x_out hxo_M hxo_d hxo_N hxo_V
  obtain ⟨G_xy, _, hGxyel, hGxymb, hGxyext⟩ :=
    hInd (m + l) (concatTuple m l x_out y) hxy_M hxy_d hxy_N hxy_V
  have hGxext' : ExtendsElem S 0 m N G₀ G_x := fun p hpP hpN ↦
    (hGxext p hpP hpN).trans (exists_congr fun w ↦ and_congr_right fun _ ↦
      (show ∀ {a b : ℕ} (_ : a = b) {u v : ZFSet.{u}},
        (S.iters a).poset.Le u v ↔ (S.iters b).poset.Le u v from
          by rintro _ _ rfl _ _; exact Iff.rfl) (Nat.zero_add m).symm)
  have hGxyext' : ExtendsElem S 0 (m + l) N G₀ G_xy := fun p hpP hpN ↦
    (hGxyext p hpP hpN).trans (exists_congr fun w ↦ and_congr_right fun _ ↦
      (show ∀ {a b : ℕ} (_ : a = b) {u v : ZFSet.{u}},
        (S.iters a).poset.Le u v ↔ (S.iters b).poset.Le u v from
          by rintro _ _ rfl _ _; exact Iff.rfl) (Nat.zero_add (m + l)).symm)
  have hnk : ExtendsElem S m l N G_x G_xy :=
    hExt_fn (hEmbN m l) (hemb_appN m l) hxo_M hxo_d hxo_N hy_M
      hGxel hGxyel hGxmb hGxymb hGxext' hGxyext'
  obtain ⟨C_pb, C_name, p₀, Hpos, Hneg, E₀, α, rk,
    hCN, hCName, hval_C, hp₀G, hp₀N, hEmb0N, hDec, hHposN, hHnegN,
    hce, _, _, _, hdom0, hC_sub, hmem_tag_N, hsD, hsH, hsW, hB_iff⟩ :=
    hpb_dec.exists_witness
  -- Find `q ∈ G_xy` with `ZFSet.pair ∅ q ∈ Hpos` via `hDec.dense_root`
  -- and `codeDec_sound_and_elem_iff`.
  have hep₀_Gxy : apply (S.emb 0 (m + l)).fn p₀ ∈ G_xy := by
    obtain ⟨w, hwG, hwl⟩ := (hGxyext' p₀ (hG₀.subset hp₀G) hp₀N).mp hp₀G
    have hamp_P : apply (S.emb 0 (m + l)).fn p₀ ∈ Pml.P :=
      (show ∀ {a b : ℕ} (_ : a = b) {u : ZFSet.{u}},
        u ∈ (S.iters a).poset.P → u ∈ (S.iters b).poset.P from
          by rintro _ _ rfl _ h; exact h) (Nat.zero_add (m + l))
        ((S.emb 0 (m + l)).apply_mem_P (hG₀.subset hp₀G))
    have hamp_N : apply (S.emb 0 (m + l)).fn p₀ ∈ N :=
      hemb_appN 0 (m + l) p₀ (hG₀.subset hp₀G) hp₀N
    exact hGxyel.upward hwG hamp_P hamp_N
      ((show ∀ {a b : ℕ} (_ : a = b) {u v : ZFSet.{u}},
        (S.iters a).poset.Le u v → (S.iters b).poset.Le u v from
          by rintro _ _ rfl _ _ h; exact h) (Nat.zero_add (m + l)) hwl)
  have hep₀_N : apply (S.emb 0 (m + l)).fn p₀ ∈ N := (hGxyel.subset _ hep₀_Gxy).2
  have hD_root_N := hsD
  have hD_root_0 : ZFSet.sep (fun r ↦
      ¬ (S.iters (0 + (m + l))).poset.Compat r (apply (S.emb 0 (m + l)).fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) (S.iters (0 + (m + l))).poset.P ∈ N :=
    hsH ∅ empty_mem_finSeqs_omega (apply (S.emb 0 (m + l)).fn p₀) hep₀_N
  have hD_root : ZFSet.sep (fun r ↦
      ¬ Pml.Compat r (apply (S.emb 0 (m + l)).fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pml.P ∈ N := by
    simpa only [Nat.zero_add] using hD_root_0
  have hD_root_dense : Pml.IsDense (ZFSet.sep (fun r ↦
      ¬ Pml.Compat r (apply (S.emb 0 (m + l)).fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pml.P) := fun r hr ↦ by
    by_cases hc : Pml.Compat r (apply (S.emb 0 (m + l)).fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc
      have hcast_le : ∀ {a b : ℕ} (_ : a = b) {u v : ZFSet.{u}},
          (S.iters a).poset.Le u v → (S.iters b).poset.Le u v := by
        rintro _ _ rfl _ _ h; exact h
      have hcast_P : ∀ {a b : ℕ} (_ : a = b) {u : ZFSet.{u}},
          u ∈ (S.iters a).poset.P → u ∈ (S.iters b).poset.P := by
        rintro _ _ rfl _ h; exact h
      obtain ⟨r', hr', hr'w, hor⟩ := hDec.dense_root w
        (hcast_P (Nat.zero_add (m + l)).symm hw) (hcast_le (Nat.zero_add (m + l)).symm hwp)
      exact ⟨r', ZFSet.mem_sep.mpr ⟨hcast_P (Nat.zero_add (m + l)) hr', .inr hor⟩,
        (hcast_le (Nat.zero_add (m + l)) hr'w).trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inl hc⟩, Pml.le_refl r hr⟩
  obtain ⟨q, hqGxy, hqD⟩ := hGxyel.meets_dense _ hD_root hD_root_dense
  have hq_dec : ZFSet.pair ∅ q ∈ Hpos ∨ ZFSet.pair ∅ q ∈ Hneg :=
    (ZFSet.mem_sep.mp hqD).2.resolve_left fun hnc ↦
      let ⟨w, hwG, hwr, hwp⟩ := hGxyel.directed hqGxy hep₀_Gxy
      hnc ⟨w, (hGxyel.subset w hwG).1, hwr, hwp⟩
  have hEval' : IsCodeEval W₀ (cantorRealsIn W₀) (zfNat (0 + (m + l))) (val G₀ C_name) E₀ α rk :=
    hval_C.symm ▸ hce
  obtain ⟨hpos_xy, _⟩ :=
    codeDec_sound_zero_add mp h1_0N h0N hG₀ hxy_M hGxyel hGxymb hGxyext'
      hCN hCName hp₀G hDec hEval' (hval_C.symm ▸ hC_sub) (hval_C.symm ▸ hmem_tag_N)
      hD_root_N hsH hsW hdom0 ⟨q, hqGxy, hq_dec⟩
  have hq_pos : ZFSet.pair ∅ q ∈ Hpos := by
    have h1 := hpos_xy.mp ((hB_iff _ hxy_W₀).mp hpb)
    obtain ⟨r', hr'G, hr'pos⟩ := h1
    by_contra hq_npos
    have hq_neg : ZFSet.pair ∅ q ∈ Hneg := hq_dec.resolve_left hq_npos
    obtain ⟨w, hwG, hwr, hwq⟩ := hGxyel.directed hr'G hqGxy
    have hwP' : w ∈ (S.iters (0 + (m + l))).poset.P := by
      simpa only [Nat.zero_add] using (hGxyel.subset w hwG).1
    have hwr' : (S.iters (0 + (m + l))).poset.Le w r' := by simpa only [Nat.zero_add] using hwr
    have hwq' : (S.iters (0 + (m + l))).poset.Le w q := by simpa only [Nat.zero_add] using hwq
    exact hDec.disj _ (hDec.pos_down ∅ r' w hr'pos hwP' hwr')
      (hDec.neg_down ∅ q w hq_neg hwP' hwq')
  have hcomp_q : ∀ p ∈ G_x, Pml.Compat (apply (S.emb m l).fn p) q := fun p hpG ↦ by
    obtain ⟨hpP, hpN⟩ := hGxel.subset p hpG
    obtain ⟨w, hwG, hwl⟩ := (hnk p hpP hpN).mp hpG
    obtain ⟨z, hzG, hzw, hzq⟩ := hGxyel.directed hwG hqGxy
    exact ⟨z, (hGxyel.subset z hzG).1, hzw.trans hwl, hzq⟩
  refine ⟨G_x, G_xy, q, hxo_M, hGxm, hGxel, hGxmb, hGxext',
    (hGxyel.subset q hqGxy).1, (hGxyel.subset q hqGxy).2, hcomp_q, ?_⟩
  intro z hz_M _ _ _ _ G_xz _ hGxzel hGxzmb hGxzext hqGxz
  have hxz_M := concatTuple_mem_middle hxo_M hz_M
  have hxz_W₀ : concatTuple m l x_out z ∈ tuples W₀ c.X (zfNat (m + l)) :=
    (mem_tuples (V := (s.middle.extend P₀ hG₀).carrier)
      (subset_genericExtension P₀ hG₀.one_mem (s.ground_sub c.mem_X))
      (zfNat_mem_omega (m + l))).mpr
      ((mem_tuples (s.ground_sub c.mem_X) (zfNat_mem_omega (m + l))).mp hxz_M)
  obtain ⟨hpos_xz, _⟩ :=
    codeDec_sound_zero_add mp h1_0N h0N hG₀ hxz_M hGxzel hGxzmb hGxzext
      hCN hCName hp₀G hDec hEval' (hval_C.symm ▸ hC_sub) (hval_C.symm ▸ hmem_tag_N)
      hD_root_N hsH hsW hdom0 ⟨q, hqGxz, .inl hq_pos⟩
  exact (hB_iff _ hxz_W₀).mpr (hpos_xz.mpr ⟨q, hqGxz, hq_pos⟩)

/-- Compose `hasPosExt_ext_of_code_elem` with `code_forcing_witness_of_codeDec`
to produce the exact `hpos_ext_ext` hypothesis of `IndExtState.limit_cf_omega_done`. -/
theorem hasPosExt_ext_of_towerRO_codeDec {S : RemapStageData s c P_tag δ}
    {params θ : ZFSet.{u}}
    (hpow_P0 : powersetIn s.middle.carrier (S.iters 0).poset.P ∈
      heredCardLtIn s.middle.carrier θ)
    (G₀ : Set ZFSet.{u}) (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hdata : ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ (gm : GoodCutModel s θ) (_mp : ModelParams S params gm) (_R : TowerRO S) (V₀ : ZFSet.{u}),
        (∀ a b, (S.emb a b).fn ∈ gm.middleSubmodel) ∧
        (∀ a b, ∀ p ∈ (S.iters a).poset.P, p ∈ gm.middleSubmodel →
          apply (S.emb a b).fn p ∈ gm.middleSubmodel) ∧
        V₀ ∈ s.middle.carrier ∧ V₀ ⊆ c.X ∧ IsCountableIn s.middle.carrier V₀ ∧
        V₀ ⊆ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        c.X ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        B ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧
        ElemExtAt S gm G₀ hG₀ V₀ ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a →
            a ∈ genericSubmodel (S.iters 0).poset gm.middleSubmodel G₀ ∧ a ∈ c.X) →
          PullbackCodeDec (params := params) S gm G₀ hG₀ (m + l)
            (pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec)) :
    ∀ r l B,
      B ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat (r + l)) →
      ∃ θ₀ ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsRegularCardinalIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀ ∧
      ∃ N ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
        IsCountableElemSubmodel (s.middle.extend (S.iters 0).poset hG₀).carrier N
          (heredCardLtIn (s.middle.extend (S.iters 0).poset hG₀).carrier θ₀) ∧
        c.X ∈ N ∧ B ∈ N ∧
        ∀ (m : ℕ) (spec : Fin r → Sum ZFSet.{u} (Fin m)),
          (∀ i a, spec i = .inl a → a ∈ N ∧ a ∈ c.X) →
          ∀ x_out ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat m),
            Distinct (zfNat m) x_out →
            (∀ j : Fin m, apply x_out (zfNat j.val) ∉ N) →
            ∀ y ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l),
              Distinct (zfNat l) y →
              (∀ q : Fin l, apply y (zfNat q.val) ∉ N) →
              (∀ j : Fin m, ∀ q : Fin l,
                apply x_out (zfNat j.val) ≠ apply y (zfNat q.val)) →
              concatTuple m l x_out y ∈
                pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier c.X B r l m spec →
              Positive (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l)
                (ZFSet.sep (fun z ↦
                  concatTuple m l x_out z ∈
                    pullbackSpec (s.middle.extend (S.iters 0).poset hG₀).carrier
                      c.X B r l m spec)
                  (tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (zfNat l))) :=
  hasPosExt_ext_of_code_elem hpow_P0 G₀ hG₀ fun r l B hB ↦ by
    obtain ⟨gm, mp, R, V₀, hEmbN, hemb_appN, hV₀m, hV₀X, hV₀c, hV₀N₀, hXN₀, hBN₀,
      hExt, hpb⟩ := hdata r l B hB
    exact ⟨gm, mp, V₀, hV₀m, hV₀X, hV₀c, hV₀N₀, hXN₀, hBN₀,
      indGenAt_of_towerRO mp R hpow_P0 (hEmbN 0) (hemb_appN 0) hG₀ V₀, hExt,
      fun m spec hconst x_out hxo hxo_d hxo_nN y hy hyd hynN hdj hmem ↦
        code_forcing_witness_of_codeDec mp R hpow_P0 hEmbN hemb_appN hG₀ hV₀N₀
          spec (hpb m spec hconst) hxo hxo_d hxo_nN hy hyd hynN hdj hmem⟩

end TopologyByExample.Forcing.CaptureWideModels
