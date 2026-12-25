/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelCodeN0
public import TopologyByExample.Forcing.CaptureWideModels.IndExtBorelExt
public import TopologyByExample.Forcing.CaptureWideModels.IndExtFanFinish
public import TopologyByExample.Forcing.CaptureTheta.DetCodeOps

/-!
# Reading Case 2 Borel-cone conditions into `N₀`

Constructs, for any condition `p = (a_p, u_p) ∈ (S'.iters m).poset.P ∩ N` with
`δ ∈ dom u_p`, a deterministic Cantor code `C_p ∈ N₀ = N[G₀ ∩ N]` of arity
`l + m` such that `∃ A_p ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (l + m)) C_p A_p`
and `C_p` evaluates `p_base ∈ G_m ∧ z_l ∈ val (normFilter G_m) τ_p` in every
full generic extension `G₁` on `S.iters (l + m)` extending `G₀`.

Key idea (avoiding `powersetIn W₀ (codeBase (zfNat (l + m))) ∈ H_θ^{W₀}` and
`cantorRealsIn W₀ ∈ H_θ^{W₀}`): every code constructed in the transfinite
recursion `F : α × finSeqs ω → H_θ^{W₀}` is a subset of the countable set
`codeBase (zfNat (l + m))`, so `F` itself belongs to `H_θ^{W₀}` and reflects
directly into `N₀` via `elem_witness_of_HTheta` using `HThetaFormula` helpers
for `consSeq`, `negCode`, `unionCode`, `pairUnionCode`, `pairInterCode`, and
`padLeftCode`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta CaptureFan
open CaptureBorelStep TagPartition
open Tools (HThetaFormula HThetaTerm elem_witness_of_HTheta)

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. Countable surjection in `N` and `HThetaFormula` code combinators -/

/-- Extract a surjection `f ∈ N` with `ZFSet.IsFunc ω B f` for any nonempty countable
`B ∈ N`. -/
theorem exists_omega_surj_in_N_br {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N B : ZFSet.{u}}
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (h0N : (∅ : ZFSet.{u}) ∈ N) (hBN : B ∈ N) (hBcnt : IsCountableIn M B)
    (hne : ∃ b, b ∈ B) :
    ∃ f ∈ N, ZFSet.IsFunc ZFSet.omega.{u} B f ∧
      ∀ b ∈ B, ∃ k ∈ ZFSet.omega.{u}, apply f k = b := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hBm : B ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hBN)).1
  obtain ⟨b₀, hb₀⟩ := hne
  obtain ⟨g, hgm, hg⟩ := hBcnt
  let f := ZFSet.sep (fun p ↦ ∃ k ∈ ZFSet.omega.{u},
      (∃ b ∈ B, ZFSet.pair b k ∈ g ∧ p = ZFSet.pair k b) ∨
      ((∀ b ∈ B, ZFSet.pair b k ∉ g) ∧ p = ZFSet.pair k b₀)) (ZFSet.prod ZFSet.omega.{u} B)
  have hfm : f ∈ M := by
    have _ : b₀ ∈ M := TransitiveModel.trans hBm hb₀
    exact sep_mem_of_definable (by zfdef) (prod_mem omega_mem hBm)
  have hff : ZFSet.IsFunc ZFSet.omega.{u} B f := ⟨ZFSet.sep_subset, fun k hk ↦ by
    by_cases hex : ∃ b ∈ B, ZFSet.pair b k ∈ g
    · obtain ⟨b, hb, hbk⟩ := hex
      refine ⟨b, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩, k, hk,
          Or.inl ⟨b, hb, hbk, rfl⟩⟩, fun b' hb' ↦ ?_⟩
      rcases (ZFSet.mem_sep.mp hb').2 with ⟨_, _, hdisj⟩
      rcases hdisj with ⟨b'', hb'', hbk'', he⟩ | ⟨hno, he⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact hg.2 b' hb'' b hb k hk hbk'' hbk
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp he
        exact (hno b hb hbk).elim
    · push Not at hex
      refine ⟨b₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hb₀⟩, k, hk,
          Or.inr ⟨hex, rfl⟩⟩, fun b' hb' ↦ ?_⟩
      rcases (ZFSet.mem_sep.mp hb').2 with ⟨_, _, ⟨b'', hb'', hbk'', he⟩ | ⟨_, he⟩⟩
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact (hex b' hb'' hbk'').elim
      · exact (ZFSet.pair_inj.mp he).2⟩
  have hfsurj : ∀ b ∈ B, ∃ k ∈ ZFSet.omega.{u}, apply f k = b := fun b hb ↦ by
    obtain ⟨k, hbk, _⟩ := hg.1.2 b hb
    have hk : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hg.1.1 hbk)).2
    exact ⟨k, hk, apply_eq_of_mem (isFunction_of_isFunc hff)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩, k, hk, Or.inl ⟨b, hb, hbk, rfl⟩⟩)⟩
  have hfH : f ∈ heredCardLtIn M θ := by
    have hωH := omega_mem_heredCardLtIn hθM hθReg.1 hωθ
    exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hfm
      (prod_mem_heredCardLtIn hθM hθReg hωθ hωH (hEl.1 hBN)) ZFSet.sep_subset
  have hdef : HThetaFormula M θ fun ρ ↦
      (∀ p ∈ ρ 0, ∃ k ∈ ρ 1, ∃ b ∈ ρ 2, p = ZFSet.pair k b) ∧
      (∀ k ∈ ρ 1, ∃ b ∈ ρ 2, ZFSet.pair k b ∈ ρ 0 ∧
        ∀ b' ∈ ρ 2, ZFSet.pair k b' ∈ ρ 0 → b' = b) ∧
      ∀ b ∈ ρ 2, ∃ k ∈ ρ 1, ZFSet.pair k b ∈ ρ 0 := by htheta_auto
  obtain ⟨f', hf'N, hsub', htot', hsurj'⟩ :=
    elem_witness_of_HTheta hθM hθReg hωθ hEl hdef (l := [ZFSet.omega.{u}, B])
      (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl <;> assumption)
      ⟨∅, h0N⟩
      ⟨f, hfH,
        fun p hp ↦ let ⟨k, hk, b, hb, he⟩ := ZFSet.mem_prod.mp (hff.1 hp); ⟨k, hk, b, hb, he⟩,
        fun k hk ↦ let ⟨b, hkb, hu⟩ := hff.2 k hk
          ⟨b, (ZFSet.pair_mem_prod.mp (hff.1 hkb)).2, hkb, fun b' _ hb' ↦ hu b' hb'⟩,
        fun b hb ↦ let ⟨k, hk, he⟩ := hfsurj b hb
          ⟨k, hk, he ▸ pair_apply_mem (isFunction_of_isFunc hff)
            (dom_eq_of_isFunc hff ▸ hk)⟩⟩
  have hf'f : ZFSet.IsFunc ZFSet.omega.{u} B f' :=
    ⟨fun p hp ↦ let ⟨k, hk, b, hb, he⟩ := hsub' p hp; he ▸ ZFSet.pair_mem_prod.mpr ⟨hk, hb⟩,
     fun k hk ↦ let ⟨b, _, hkb, hu⟩ := htot' k hk
       ⟨b, hkb, fun b' hb' ↦ hu b' (ZFSet.pair_mem_prod.mp (by
         obtain ⟨_, _, b'', hb'', he⟩ := hsub' _ hb'
         obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
         exact ZFSet.pair_mem_prod.mpr ⟨hk, hb''⟩)).2 hb'⟩⟩
  exact ⟨f', hf'N, hf'f, fun b hb ↦
    let ⟨k, hk, hkb⟩ := hsurj' b hb
    ⟨k, hk, apply_eq_of_mem (isFunction_of_isFunc hf'f) hkb⟩⟩

/-- `∅ ∈ finSeqs ZFSet.omega`. -/
theorem empty_mem_finSeqs_cr_cr : (∅ : ZFSet.{u}) ∈ finSeqs ZFSet.omega.{u} :=
  mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

private theorem pair_mem_coords_H {W : Set ZFSet.{u}} [TransitiveModel W] {θ a b : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ)
    (h : ZFSet.pair a b ∈ heredCardLtIn W θ) :
    a ∈ heredCardLtIn W θ ∧ b ∈ heredCardLtIn W θ := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have h1 : ({a} : ZFSet.{u}) ∈ ZFSet.pair a b := by
    unfold ZFSet.pair; exact ZFSet.mem_insert _ _
  have h2 : ({a, b} : ZFSet.{u}) ∈ ZFSet.pair a b := by
    unfold ZFSet.pair; exact ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)
  exact ⟨hH _ (hH _ h h1) (ZFSet.mem_singleton.mpr rfl),
    hH _ (hH _ h h2) (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))⟩

/-- `codeBase (zfNat n) ∈ heredCardLtIn W θ`. -/
theorem codeBase_mem_H_cr {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ) (n : ℕ) :
    codeBase.{u} (zfNat n) ∈ heredCardLtIn W θ := by
  have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ hωH
  have hnH : zfNat.{u} n ∈ heredCardLtIn W θ := hH _ hωH (zfNat_mem_omega n)
  have h0H : zfNat.{u} 0 ∈ heredCardLtIn W θ := hH _ hωH (zfNat_mem_omega 0)
  have h1H : zfNat.{u} 1 ∈ heredCardLtIn W θ := hH _ hωH (zfNat_mem_omega 1)
  have h2H : zfNat.{u} 2 ∈ heredCardLtIn W θ := hH _ hωH (zfNat_mem_omega 2)
  have hclH : codeLabel.{u} (zfNat n) ∈ heredCardLtIn W θ := by
    have hp := prod_mem_heredCardLtIn hθW hθReg hωθ hωH
      (prod_mem_heredCardLtIn hθW hθReg hωθ hnH
        (prod_mem_heredCardLtIn hθW hθReg hωθ hωH hωH))
    have hsepH : ZFSet.sep (fun y ↦
        ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
          y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))
        (ZFSet.prod ZFSet.omega.{u}
          (ZFSet.prod (zfNat n) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}))) ∈
        heredCardLtIn W θ :=
      subset_mem_heredCardLtIn_of_mem hθW hθReg.1
        (sep_mem_of_definable (by
          have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
          have _ : zfNat.{u} n ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
          have _ : ZFSet.omega.{u} ∈ W := omega_mem
          zfdef) ((mem_heredCardLtIn hθW hθReg.1).mp hp).1) hp ZFSet.sep_subset
    have hpairH : ({zfNat.{u} 0, zfNat 1} : ZFSet.{u}) ∈ heredCardLtIn W θ :=
      insert_mem_heredCardLtIn hθW hθReg hωθ h0H (singleton_mem_heredCardLtIn hθW hθReg hωθ h1H)
    exact union_mem_heredCardLtIn hθW hθReg hωθ hpairH hsepH
  exact prod_mem_heredCardLtIn hθW hθReg hωθ hfsH hclH

/-- `HThetaFormula` asserting `ZFSet.IsFunc (ρ idom) (ρ icod) (ρ ifn)`. -/
theorem ht_isFunc {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (idom icod ifn : ℕ) :
    HThetaFormula W θ fun ρ ↦ ZFSet.IsFunc (ρ idom) (ρ icod) (ρ ifn) := by
  have h1 : HThetaFormula W θ fun ρ ↦
      (∀ p ∈ ρ ifn, ∃ a ∈ ρ idom, ∃ b ∈ ρ icod, p = ZFSet.pair a b) ∧
      (∀ a ∈ ρ idom, ∃ b ∈ ρ icod, ZFSet.pair a b ∈ ρ ifn ∧
        ∀ b' ∈ ρ icod, ZFSet.pair a b' ∈ ρ ifn → b' = b) := by
    have ha : HThetaFormula W θ fun ρ ↦
        ∀ p ∈ ρ ifn, ∃ a ∈ ρ idom, ∃ b ∈ ρ icod, p = ZFSet.pair a b := by
      let hd := (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (ifn + 1))).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (idom + 2))).and
          (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (icod + 3))).and
            (HThetaFormula.eq (.var 2)
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)))))))))
      have hH := heredCardLtIn_isTransitive hθW hθReg.1
      exact hd.of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h p hp ↦ let ⟨a, _, ha, b, _, hb, he⟩ := h p (hH _ (hρ ifn) hp) hp
            ⟨a, ha, b, hb, he⟩,
          fun h p _ hp ↦ let ⟨a, ha, b, hb, he⟩ := h p hp
            ⟨a, hH _ (hρ idom) ha, ha, b, hH _ (hρ icod) hb, hb, he⟩⟩
    have hb : HThetaFormula W θ fun ρ ↦
        ∀ a ∈ ρ idom, ∃ b ∈ ρ icod, ZFSet.pair a b ∈ ρ ifn ∧
          ∀ b' ∈ ρ icod, ZFSet.pair a b' ∈ ρ ifn → b' = b := by
      let hd := (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (idom + 1))).imp
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (icod + 2))).and
          ((HThetaFormula.mem
              (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var (ifn + 2))).and
           (HThetaFormula.all ((HThetaFormula.mem (.var 0) (.var (icod + 3))).imp
              ((HThetaFormula.mem
                  (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 0)) (.var (ifn + 3))).imp
               (HThetaFormula.eq (.var 0) (.var 1))))))))))
      have hH := heredCardLtIn_isTransitive hθW hθReg.1
      exact hd.of_iff fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        exact ⟨fun h a ha ↦ by
            obtain ⟨b, _, hb, hm, hu⟩ := h a (hH _ (hρ idom) ha) ha
            exact ⟨b, hb, hm, fun b' hb' hm' ↦ hu b' (hH _ (hρ icod) hb') hb' hm'⟩,
          fun h a _ ha ↦ let ⟨b, hb, hm, hu⟩ := h a ha
            ⟨b, hH _ (hρ icod) hb, hb, hm, fun b' _ hb' hm' ↦ hu b' hb' hm'⟩⟩
    exact ha.and hb
  exact h1.of_iff fun ρ _ ↦ ⟨fun ⟨ha, hb⟩ ↦
      ⟨fun p hp ↦ let ⟨a, h1, b, h2, he⟩ := ha p hp; he ▸ ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩,
       fun a h1 ↦ let ⟨b, _, h2, hu⟩ := hb a h1
         ⟨b, h2, fun b' h2' ↦ hu b' (by
           obtain ⟨_, _, b'', hb'', he⟩ := ha _ h2'
           exact (ZFSet.pair_inj.mp he).2 ▸ hb'') h2'⟩⟩,
    fun h ↦ ⟨fun p hp ↦ let ⟨a, h1, b, h2, he⟩ := ZFSet.mem_prod.mp (h.1 hp); ⟨a, h1, b, h2, he⟩,
      fun a h1 ↦ let ⟨b, h2, hu⟩ := h.2 a h1
        ⟨b, (ZFSet.pair_mem_prod.mp (h.1 h2)).2, h2, fun b' _ h2' ↦ hu b' h2'⟩⟩⟩

/-- `HThetaFormula` asserting `ρ iout = consSeq (ρ ik) (ρ is)` given `ρ iω = ω`,
`ρ i0 = zfNat 0`, `ρ ik ∈ ω`, `ρ is ∈ finSeqs ω`. -/
theorem ht_isConsSeq_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (iout ik is iω i0 : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 →
      ρ ik ∈ ZFSet.omega.{u} → ρ is ∈ finSeqs ZFSet.omega.{u} →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ ρ iout = consSeq (ρ ik) (ρ is)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let hd : HThetaFormula W θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W θ, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ρ ik) ∨
        ∃ i ∈ ρ iω, ∃ y ∈ ρ iω, ∃ j ∈ ρ iω,
          ZFSet.pair j y ∈ ρ is ∧ i = insert j j ∧ w = ZFSet.pair i y := by
    let f := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (.var 0) (.var (iout + 1)))
      ((HThetaFormula.eq (.var 0)
          (HThetaTerm.pair hθW hθReg hωθ (.var (i0 + 1)) (.var (ik + 1)))).or
       (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 2))).and
         (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 3))).and
           (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 4))).and
             ((HThetaFormula.mem
                 (HThetaTerm.pair hθW hθReg hωθ (.var 0) (.var 1)) (.var (is + 4))).and
              ((HThetaFormula.eq (.var 2)
                  (HThetaTerm.insert hθW hθReg hωθ (.var 0) (.var 0))).and
               (HThetaFormula.eq (.var 3)
                  (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 1)))))))))))))
    exact f.of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun w ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl (or_congr_right ?_)
      exact ⟨fun ⟨i, _, hi, y, _, hy, j, _, hj, h1, h2, h3⟩ ↦ ⟨i, hi, y, hy, j, hj, h1, h2, h3⟩,
        fun ⟨i, hi, y, hy, j, hj, h1, h2, h3⟩ ↦
          ⟨i, hH _ (hρ iω) hi, hi, y, hH _ (hρ iω) hy, hy, j, hH _ (hρ iω) hj, hj, h1, h2, h3⟩⟩
  obtain ⟨φ, hφ⟩ := hd
  refine ⟨φ, fun ρ hρ hωe h0e hke hse ↦ (hφ ρ hρ).trans ?_⟩
  have hc_m : consSeq (ρ ik) (ρ is) ∈ heredCardLtIn W θ := by
    have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
    have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ hωH
    exact hH _ hfsH (consSeq_mem_finSeqs hse hke)
  rw [hωe, h0e]
  have hmem_c : ∀ w, w ∈ consSeq (ρ ik) (ρ is) ↔
      w = ZFSet.pair (zfNat 0) (ρ ik) ∨
      ∃ i ∈ ZFSet.omega.{u}, ∃ y ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u},
        ZFSet.pair j y ∈ ρ is ∧ i = insert j j ∧ w = ZFSet.pair i y := fun w ↦ by
    obtain ⟨n, hn, hsf⟩ := mem_finSeqs.mp hse
    unfold consSeq
    rw [ZFSet.mem_insert_iff]
    refine or_congr_right ?_
    constructor
    · intro hw
      obtain ⟨i, hi, y, hy, rfl, j, hjd, hij, hyj⟩ := ZFSet.mem_pairSep.mp hw
      have hjd_w : j ∈ ZFSet.omega.{u} :=
        isOrdinal_omega.isTransitive.mem_trans (dom_eq_of_isFunc hsf ▸ hjd) hn
      exact ⟨i, hi, y, hy, j, hjd_w, hyj ▸ pair_apply_mem (isFunction_of_isFunc hsf) hjd, hij, rfl⟩
    · rintro ⟨i, hi, y, hy, j, _, hjy, hij, rfl⟩
      exact Filling.pair_mem_pairSep.mpr ⟨hi, hy, j, mem_dom.mpr ⟨y, hjy⟩, hij,
        (apply_eq_of_mem (isFunction_of_isFunc hsf) hjy).symm⟩
  constructor
  · intro h; ext w
    by_cases hw : w ∈ heredCardLtIn W θ
    · exact (h w hw).trans (hmem_c w).symm
    · exact ⟨fun h' ↦ (hw (hH _ (hρ iout) h')).elim, fun h' ↦ (hw (hH _ hc_m h')).elim⟩
  · intro he w _; rw [he]; exact hmem_c w

/-- `HThetaFormula` asserting `ρ iout = negCode (ρ ic)` assuming `ρ ic ⊆ codeBase (zfNat n)`. -/
theorem ht_isNegCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (n iout ic iω i0 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ ifsq = finSeqs ZFSet.omega.{u} →
      ρ ic ⊆ codeBase (zfNat n) →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ ρ iout = negCode (ρ ic)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  obtain ⟨φc, hφc⟩ := ht_isConsSeq_iff hθW hθReg hωθ 0 (i0 + 4) 2 (iω + 4) (i0 + 4)
  let f : HThetaFormula W θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W θ, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ρ i0) ∨
        ∃ s ∈ ρ ifsq, ∃ y ∈ heredCardLtIn W θ, ZFSet.pair s y ∈ ρ ic ∧
          ∃ t ∈ ρ ifsq, Realize { z | z ∈ heredCardLtIn W θ } φc
            (envCons t (envCons y (envCons s (envCons w ρ)))) ∧
          w = ZFSet.pair t y := by
    let raw := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (.var 0) (.var (iout + 1)))
      ((HThetaFormula.eq (.var 0)
          (HThetaTerm.pair hθW hθReg hωθ (.var (i0 + 1)) (.var (i0 + 1)))).or
       (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (ifsq + 2))).and
         (HThetaFormula.ex ((HThetaFormula.mem
             (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var (ic + 3))).and
           (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (ifsq + 4))).and
             ((⟨φc, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
              (HThetaFormula.eq (.var 3)
                (HThetaTerm.pair hθW hθReg hωθ (.var 0) (.var 1))))))))))))
    exact raw.of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun w ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl (or_congr_right ?_)
      exact ⟨fun ⟨s, _, hs, y, hyH, hsy, t, _, ht, hcs, hw⟩ ↦ ⟨s, hs, y, hyH, hsy, t, ht, hcs, hw⟩,
        fun ⟨s, hs, y, hyH, hsy, t, ht, hcs, hw⟩ ↦
          ⟨s, hH _ (hρ ifsq) hs, hs, y, hyH, hsy, t, hH _ (hρ ifsq) ht, ht, hcs, hw⟩⟩
  obtain ⟨φ, hφ⟩ := f
  refine ⟨φ, fun ρ hρ hωe h0e hfse hcsub ↦ (hφ ρ hρ).trans ?_⟩
  have hnc_m : negCode (ρ ic) ∈ heredCardLtIn W θ := by
    have hcbH := codeBase_mem_H_cr hθW hθReg hωθ n
    have hneg_sub : negCode (ρ ic) ⊆ codeBase (zfNat n) := by
      intro w hw; unfold negCode at hw
      rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
      · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
        exact ZFSet.pair_mem_prod.mpr
          ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
           (ZFSet.pair_mem_prod.mp (hcsub hsy)).2⟩
    exact subset_mem_heredCardLtIn_of_mem hθW hθReg.1
      (negCode_mem ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ic)).1) hcbH hneg_sub
  have hmem_n : ∀ w, w ∈ negCode (ρ ic) ↔
      w = ZFSet.pair (zfNat 0) (zfNat 0) ∨
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ heredCardLtIn W θ, ZFSet.pair s y ∈ ρ ic ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, t = consSeq (zfNat 0) s ∧ w = ZFSet.pair t y := fun w ↦ by
    unfold negCode shiftRel
    rw [ZFSet.mem_insert_iff]
    refine or_congr Iff.rfl ?_
    constructor
    · intro hw
      obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
      have hyH := (pair_mem_coords_H hθW hθReg (hH _ (hρ ic) hsy)).2
      exact ⟨s, hs, _, hyH, hsy, consSeq (zfNat 0) s,
        consSeq_mem_finSeqs hs (zfNat_mem_omega 0), rfl, rfl⟩
    · rintro ⟨s, hs, y, _, hsy, t, _, rfl, rfl⟩
      exact (CaptureBorelStep.mem_shiftTable (zfNat_mem_omega 0)).mpr
        ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), mem_ran.mpr ⟨s, hsy⟩, s, hs, rfl, hsy⟩
  rw [h0e, hfse]
  have hcs_eq : ∀ w ∈ heredCardLtIn W θ, ∀ s ∈ finSeqs ZFSet.omega.{u},
      ∀ y ∈ heredCardLtIn W θ, ∀ t ∈ finSeqs ZFSet.omega.{u},
      Realize { z | z ∈ heredCardLtIn W θ } φc
        (envCons t (envCons y (envCons s (envCons w ρ)))) ↔ t = consSeq (zfNat 0) s :=
    fun w hw s hs y hy t ht ↦ by
      have hρ' : ∀ i, envCons t (envCons y (envCons s (envCons w ρ))) i ∈ heredCardLtIn W θ :=
        fun i ↦ by
          rcases i with _ | _ | _ | _ | i
          · exact hH _ (finSeqs_mem_heredCardLtIn hθW hθReg hωθ
              (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)) ht
          · exact hy
          · exact hH _ (finSeqs_mem_heredCardLtIn hθW hθReg hωθ
              (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)) hs
          · exact hw
          · exact hρ i
      have := hφc _ hρ' (by simp [envCons_succ, hωe])
        (by simp [envCons_succ, h0e])
        (by simp [envCons_succ, h0e, zfNat_mem_omega])
        (by simp [envCons_zero, envCons_succ, hs])
      simpa [envCons_zero, envCons_succ, h0e] using this
  constructor
  · intro h; ext w
    by_cases hw : w ∈ heredCardLtIn W θ
    · rw [hmem_n w, h w hw]
      refine or_congr_right (exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦
        and_congr_left fun _ ↦ hcs_eq w hw s hs y hy t ht)
    · exact ⟨fun h' ↦ (hw (hH _ (hρ iout) h')).elim, fun h' ↦ (hw (hH _ hnc_m h')).elim⟩
  · intro he w hw; rw [he, hmem_n w]
    refine or_congr_right (exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_left fun _ ↦ (hcs_eq w hw s hs y hy t ht).symm)

/-- `HThetaFormula` asserting `ρ iout = unionCode n (ρ iG)` assuming `ρ iG` is a function on `ω`
with every `apply (ρ iG) k ⊆ codeBase (zfNat n)`. -/
theorem ht_isUnionCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (n iout iG iω i0 i1 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 →
      ρ ifsq = finSeqs ZFSet.omega.{u} →
      (∀ k ∈ ZFSet.omega.{u}, apply (ρ iG) k ⊆ codeBase (zfNat n)) →
      ZFSet.IsFunc ZFSet.omega.{u} (heredCardLtIn W θ) (ρ iG) →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ ρ iout = unionCode n (ρ iG)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  -- De Bruijn inside `∀ w, ∃ k, ∃ C, ∃ s, ∃ y, ∃ t`: t=0, y=1, s=2, C=3, k=4, w=5, ρ=(·+6)
  obtain ⟨φc, hφc⟩ := ht_isConsSeq_iff hθW hθReg hωθ 0 4 2 (iω + 6) (i0 + 6)
  let raw : HThetaFormula W θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W θ, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ρ i1) ∨
        ∃ k ∈ ρ iω, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair k C ∈ ρ iG ∧
          ∃ s ∈ ρ ifsq, ∃ y ∈ heredCardLtIn W θ, ZFSet.pair s y ∈ C ∧
          ∃ t ∈ ρ ifsq, Realize { z | z ∈ heredCardLtIn W θ } φc
            (envCons t (envCons y (envCons s (envCons C (envCons k (envCons w ρ)))))) ∧
          w = ZFSet.pair t y := by
    let f := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (.var 0) (.var (iout + 1)))
      ((HThetaFormula.eq (.var 0)
          (HThetaTerm.pair hθW hθReg hωθ (.var (i0 + 1)) (.var (i1 + 1)))).or
       (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 2))).and
         (HThetaFormula.ex ((HThetaFormula.mem
             (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var (iG + 3))).and
           (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (ifsq + 4))).and
             (HThetaFormula.ex ((HThetaFormula.mem
                 (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var 2)).and
               (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (ifsq + 6))).and
                 ((⟨φc, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                  (HThetaFormula.eq (.var 5)
                    (HThetaTerm.pair hθW hθReg hωθ (.var 0) (.var 1))))))))))))))))
    exact f.of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun w ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl (or_congr_right ?_)
      exact ⟨fun ⟨k, _, hk, C, hCH, hkC, s, _, hs, y, hyH, hsy, t, _, ht, hcs, hw⟩ ↦
          ⟨k, hk, C, hCH, hkC, s, hs, y, hyH, hsy, t, ht, hcs, hw⟩,
        fun ⟨k, hk, C, hCH, hkC, s, hs, y, hyH, hsy, t, ht, hcs, hw⟩ ↦
          ⟨k, hH _ (hρ iω) hk, hk, C, hCH, hkC, s, hH _ (hρ ifsq) hs, hs, y, hyH, hsy,
           t, hH _ (hρ ifsq) ht, ht, hcs, hw⟩⟩
  obtain ⟨φ, hφ⟩ := raw
  refine ⟨φ, fun ρ hρ hωe h0e h1e hfse hsub hGf ↦ (hφ ρ hρ).trans ?_⟩
  have huc_m : unionCode n (ρ iG) ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1
      (unionCode_mem n ((mem_heredCardLtIn hθW hθReg.1).mp (hρ iG)).1)
      (codeBase_mem_H_cr hθW hθReg hωθ n)
      (fun w hw ↦ by
        unfold unionCode at hw
        rcases ZFSet.mem_insert_iff.mp hw with rfl | h
        · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
            ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
        · exact (ZFSet.mem_sep.mp h).1)
  have hmem_u : ∀ w, w ∈ unionCode n (ρ iG) ↔
      w = ZFSet.pair (zfNat 0) (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ C ∈ heredCardLtIn W θ, ZFSet.pair k C ∈ ρ iG ∧
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ heredCardLtIn W θ, ZFSet.pair s y ∈ C ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, t = consSeq k s ∧ w = ZFSet.pair t y := fun w ↦ by
    rw [mem_unionCode hsub]
    refine or_congr_right ?_
    constructor
    · rintro ⟨k, hk, s, y, hsy, rfl⟩
      have hkC := pair_apply_mem (isFunction_of_isFunc hGf) (dom_eq_of_isFunc hGf ▸ hk)
      have hCH := (pair_mem_coords_H hθW hθReg (hH _ (hρ iG) hkC)).2
      have hs := (ZFSet.pair_mem_prod.mp (hsub k hk hsy)).1
      have hyH := (pair_mem_coords_H hθW hθReg (hH _ hCH hsy)).2
      exact ⟨k, hk, apply (ρ iG) k, hCH, hkC, s, hs, y, hyH, hsy, consSeq k s,
        consSeq_mem_finSeqs hs hk, rfl, rfl⟩
    · rintro ⟨k, hk, C, _, hkC, s, _, y, _, hsy, t, _, rfl, rfl⟩
      exact ⟨k, hk, s, y, (apply_eq_of_mem (isFunction_of_isFunc hGf) hkC).symm ▸ hsy, rfl⟩
  rw [hωe, h0e, h1e, hfse]
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ (omega_mem_heredCardLtIn hθW hθReg.1 hωθ)
  have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
  have hcs_eq : ∀ w ∈ heredCardLtIn W θ, ∀ k ∈ ZFSet.omega.{u}, ∀ C ∈ heredCardLtIn W θ,
      ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ heredCardLtIn W θ, ∀ t ∈ finSeqs ZFSet.omega.{u},
      Realize { z | z ∈ heredCardLtIn W θ } φc
        (envCons t (envCons y (envCons s (envCons C (envCons k (envCons w ρ)))))) ↔
      t = consSeq k s := fun w hw k hk C hC s hs y hy t ht ↦ by
    have hρ' : ∀ i, envCons t (envCons y (envCons s (envCons C (envCons k (envCons w ρ))))) i ∈
        heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | _ | i
      · exact hH _ hfsH ht
      · exact hy
      · exact hH _ hfsH hs
      · exact hC
      · exact hH _ hωH hk
      · exact hw
      · exact hρ i
    have := hφc _ hρ' (by simp [envCons_succ, hωe])
      (by simp [envCons_succ, h0e])
      (by simp [envCons_zero, envCons_succ, hk])
      (by simp [envCons_zero, envCons_succ, hs])
    simpa [envCons_zero, envCons_succ] using this
  constructor
  · intro h; ext w
    by_cases hw : w ∈ heredCardLtIn W θ
    · rw [hmem_u w, h w hw]
      refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun C ↦ and_congr_right fun hC ↦ and_congr_right fun _ ↦
        exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦
        and_congr_left fun _ ↦ hcs_eq w hw k hk C hC s hs y hy t ht)
    · exact ⟨fun h' ↦ (hw (hH _ (hρ iout) h')).elim, fun h' ↦ (hw (hH _ huc_m h')).elim⟩
  · intro he w hw; rw [he, hmem_u w]
    refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun C ↦ and_congr_right fun hC ↦ and_congr_right fun _ ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_left fun _ ↦ (hcs_eq w hw k hk C hC s hs y hy t ht).symm)

/-- Membership in `pairUnionCode W n C₁ C₂` without mentioning `powersetIn`. -/
theorem mem_pairUnionCode_br {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {C₁ C₂ w : ZFSet.{u}}
    (hC₁m : C₁ ∈ W) (hC₂m : C₂ ∈ W)
    (hC₁s : C₁ ⊆ codeBase (zfNat n)) (hC₂s : C₂ ⊆ codeBase (zfNat n)) :
    w ∈ pairUnionCode W n C₁ C₂ ↔
      w = ZFSet.pair ∅ (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ s y,
        ((k = zfNat 0 ∧ ZFSet.pair s y ∈ C₁) ∨ (k ≠ zfNat 0 ∧ ZFSet.pair s y ∈ C₂)) ∧
        w = ZFSet.pair (consSeq k s) y := by
  let F := ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hcb_m : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
  have hFm : F ∈ W := pairSep_mem (by zfdef) omega_mem (powersetIn_mem hcb_m)
  have hFf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) F :=
    ⟨Filling.pairSep_subset, fun k hk ↦ by
      by_cases h0 : k = zfNat 0
      · exact ⟨C₁, Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcb_m).mpr ⟨hC₁m, hC₁s⟩,
          .inl ⟨h0, rfl⟩⟩, fun C' hC' ↦ (Filling.pair_mem_pairSep.mp hC').2.2.elim
            (·.2) (fun hn ↦ (hn.1 h0).elim)⟩
      · exact ⟨C₂, Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcb_m).mpr ⟨hC₂m, hC₂s⟩,
          .inr ⟨h0, rfl⟩⟩, fun C' hC' ↦ (Filling.pair_mem_pairSep.mp hC').2.2.elim
            (fun he ↦ (h0 he.1).elim) (·.2)⟩⟩
  have happ : ∀ k ∈ ZFSet.omega.{u},
      apply F k = (by classical exact if k = zfNat 0 then C₁ else C₂) := by
    classical
    intro k hk
    split_ifs with h0
    · exact apply_eq_of_mem (isFunction_of_isFunc hFf)
        (Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcb_m).mpr ⟨hC₁m, hC₁s⟩, .inl ⟨h0, rfl⟩⟩)
    · exact apply_eq_of_mem (isFunction_of_isFunc hFf)
        (Filling.pair_mem_pairSep.mpr ⟨hk, (mem_powersetIn hcb_m).mpr ⟨hC₂m, hC₂s⟩, .inr ⟨h0, rfl⟩⟩)
  have hsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n) := fun k hk ↦ by
    rw [happ k hk]; by_cases h0 : k = zfNat 0 <;> simp [h0, hC₁s, hC₂s]
  change w ∈ unionCode n F ↔ _
  rw [mem_unionCode hsub]
  refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦ ?_)
  rw [happ k hk]
  by_cases h0 : k = zfNat 0
  · simp only [h0, ↓reduceIte, true_and, ne_eq, not_true_eq_false, false_and, or_false]
  · simp only [h0, ↓reduceIte, false_and, ne_eq, not_false_eq_true, true_and, false_or]

/-- `HThetaFormula` asserting `ρ iout = pairUnionCode W n (ρ ic1) (ρ ic2)` assuming
`ρ ic1, ρ ic2 ⊆ codeBase (zfNat n)`. -/
theorem ht_isPairUnionCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (n iout ic1 ic2 iω i0 i1 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 →
      ρ ifsq = finSeqs ZFSet.omega.{u} →
      ρ ic1 ⊆ codeBase (zfNat n) → ρ ic2 ⊆ codeBase (zfNat n) →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = pairUnionCode W n (ρ ic1) (ρ ic2)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  -- Inside `∀ w, ∃ k, ∃ s, ∃ y, ∃ t`: t=0, y=1, s=2, k=3, w=4, ρ=(·+5)
  obtain ⟨φc, hφc⟩ := ht_isConsSeq_iff hθW hθReg hωθ 0 3 2 (iω + 5) (i0 + 5)
  let raw : HThetaFormula W θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W θ, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ρ i1) ∨
        ∃ k ∈ ρ iω, ∃ s ∈ ρ ifsq, ∃ y ∈ heredCardLtIn W θ,
          ((k = ρ i0 ∧ ZFSet.pair s y ∈ ρ ic1) ∨
           (k ≠ ρ i0 ∧ ZFSet.pair s y ∈ ρ ic2)) ∧
          ∃ t ∈ ρ ifsq, Realize { z | z ∈ heredCardLtIn W θ } φc
            (envCons t (envCons y (envCons s (envCons k (envCons w ρ))))) ∧
          w = ZFSet.pair t y := by
    let f := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (.var 0) (.var (iout + 1)))
      ((HThetaFormula.eq (.var 0)
          (HThetaTerm.pair hθW hθReg hωθ (.var (i0 + 1)) (.var (i1 + 1)))).or
       (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 2))).and
         (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (ifsq + 3))).and
           (HThetaFormula.ex
             ((((HThetaFormula.eq (.var 2) (.var (i0 + 4))).and
                (HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0))
                  (.var (ic1 + 4)))).or
               ((HThetaFormula.eq (.var 2) (.var (i0 + 4))).not.and
                (HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0))
                  (.var (ic2 + 4))))).and
              (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (ifsq + 5))).and
                ((⟨φc, fun _ _ ↦ Iff.rfl⟩ : HThetaFormula W θ _).and
                 (HThetaFormula.eq (.var 4)
                   (HThetaTerm.pair hθW hθReg hωθ (.var 0) (.var 1))))))))))))))
    exact f.of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun w ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl (or_congr_right ?_)
      exact ⟨fun ⟨k, _, hk, s, _, hs, y, hyH, hdis, t, _, ht, hcs, hw⟩ ↦
          ⟨k, hk, s, hs, y, hyH, hdis, t, ht, hcs, hw⟩,
        fun ⟨k, hk, s, hs, y, hyH, hdis, t, ht, hcs, hw⟩ ↦
          ⟨k, hH _ (hρ iω) hk, hk, s, hH _ (hρ ifsq) hs, hs, y, hyH, hdis,
           t, hH _ (hρ ifsq) ht, ht, hcs, hw⟩⟩
  obtain ⟨φ, hφ⟩ := raw
  refine ⟨φ, fun ρ hρ hωe h0e h1e hfse h1s h2s ↦ (hφ ρ hρ).trans ?_⟩
  have h1m : ρ ic1 ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ic1)).1
  have h2m : ρ ic2 ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ic2)).1
  have hpu_sub : pairUnionCode W n (ρ ic1) (ρ ic2) ⊆ codeBase (zfNat n) := fun w hw ↦ by
    rw [mem_pairUnionCode_br h1m h2m h1s h2s] at hw
    rcases hw with rfl | ⟨k, hk, s, y, hdis, rfl⟩
    · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
        ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
    · rcases hdis with ⟨_, h⟩ | ⟨_, h⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs (ZFSet.pair_mem_prod.mp (h1s h)).1 hk,
          (ZFSet.pair_mem_prod.mp (h1s h)).2⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs (ZFSet.pair_mem_prod.mp (h2s h)).1 hk,
          (ZFSet.pair_mem_prod.mp (h2s h)).2⟩
  have hpu_H : pairUnionCode W n (ρ ic1) (ρ ic2) ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1
      (unionCode_mem n (pairSep_mem (by zfdef) omega_mem
        (powersetIn_mem (codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))))))
      (codeBase_mem_H_cr hθW hθReg hωθ n) hpu_sub
  rw [hωe, h0e, h1e, hfse]
  have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
  have hfsH := finSeqs_mem_heredCardLtIn hθW hθReg hωθ hωH
  have hcs_eq : ∀ w ∈ heredCardLtIn W θ, ∀ k ∈ ZFSet.omega.{u},
      ∀ s ∈ finSeqs ZFSet.omega.{u}, ∀ y ∈ heredCardLtIn W θ, ∀ t ∈ finSeqs ZFSet.omega.{u},
      Realize { z | z ∈ heredCardLtIn W θ } φc
        (envCons t (envCons y (envCons s (envCons k (envCons w ρ))))) ↔
      t = consSeq k s := fun w hw k hk s hs y hy t ht ↦ by
    have hρ' : ∀ i, envCons t (envCons y (envCons s (envCons k (envCons w ρ)))) i ∈
        heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | _ | _ | _ | i
      · exact hH _ hfsH ht
      · exact hy
      · exact hH _ hfsH hs
      · exact hH _ hωH hk
      · exact hw
      · exact hρ i
    have := hφc _ hρ' (by simp [envCons_succ, hωe])
      (by simp [envCons_succ, h0e])
      (by simp [envCons_zero, envCons_succ, hk])
      (by simp [envCons_zero, envCons_succ, hs])
    simpa [envCons_zero, envCons_succ] using this
  have hmem_p : ∀ w, w ∈ pairUnionCode W n (ρ ic1) (ρ ic2) ↔
      w = ZFSet.pair (zfNat 0) (zfNat 1) ∨
      ∃ k ∈ ZFSet.omega.{u}, ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ heredCardLtIn W θ,
        ((k = zfNat 0 ∧ ZFSet.pair s y ∈ ρ ic1) ∨
         (k ≠ zfNat 0 ∧ ZFSet.pair s y ∈ ρ ic2)) ∧
        ∃ t ∈ finSeqs ZFSet.omega.{u}, t = consSeq k s ∧ w = ZFSet.pair t y := fun w ↦ by
    rw [mem_pairUnionCode_br h1m h2m h1s h2s]
    refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦ ?_)
    constructor
    · rintro ⟨s, y, hdis, rfl⟩
      have hsy_H : s ∈ finSeqs ZFSet.omega.{u} ∧ y ∈ heredCardLtIn W θ := by
        rcases hdis with ⟨_, h⟩ | ⟨_, h⟩
        · exact ⟨(ZFSet.pair_mem_prod.mp (h1s h)).1,
            (pair_mem_coords_H hθW hθReg (hH _ (hρ ic1) h)).2⟩
        · exact ⟨(ZFSet.pair_mem_prod.mp (h2s h)).1,
            (pair_mem_coords_H hθW hθReg (hH _ (hρ ic2) h)).2⟩
      exact ⟨s, hsy_H.1, y, hsy_H.2, hdis, consSeq k s, consSeq_mem_finSeqs hsy_H.1 hk, rfl, rfl⟩
    · rintro ⟨s, _, y, _, hdis, t, _, rfl, rfl⟩; exact ⟨s, y, hdis, rfl⟩
  constructor
  · intro h; ext w
    by_cases hw : w ∈ heredCardLtIn W θ
    · rw [hmem_p w, h w hw]
      refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
        exists_congr fun s ↦ and_congr_right fun hs ↦
        exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
        exists_congr fun t ↦ and_congr_right fun ht ↦
        and_congr_left fun _ ↦ hcs_eq w hw k hk s hs y hy t ht)
    · exact ⟨fun h' ↦ (hw (hH _ (hρ iout) h')).elim, fun h' ↦ (hw (hH _ hpu_H h')).elim⟩
  · intro he w hw; rw [he, hmem_p w]
    refine or_congr_right (exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun s ↦ and_congr_right fun hs ↦
      exists_congr fun y ↦ and_congr_right fun hy ↦ and_congr_right fun _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
      and_congr_left fun _ ↦ (hcs_eq w hw k hk s hs y hy t ht).symm)

/-- `HThetaFormula` asserting `ρ iout = pairInterCode W n (ρ ic1) (ρ ic2)` assuming
`ρ ic1, ρ ic2 ⊆ codeBase (zfNat n)`. -/
theorem ht_isPairInterCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (n iout ic1 ic2 iω i0 i1 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 →
      ρ ifsq = finSeqs ZFSet.omega.{u} →
      ρ ic1 ⊆ codeBase (zfNat n) → ρ ic2 ⊆ codeBase (zfNat n) →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = pairInterCode W n (ρ ic1) (ρ ic2)) := by
  have hcbH := codeBase_mem_H_cr hθW hθReg hωθ n
  -- Bind `n1` (2), `n2` (1), `u` (0); outer `ρ` shifted by 3.
  obtain ⟨φn1, hφn1⟩ := ht_isNegCode_iff hθW hθReg hωθ n 2 (ic1 + 3) (iω + 3) (i0 + 3) (ifsq + 3)
  obtain ⟨φn2, hφn2⟩ := ht_isNegCode_iff hθW hθReg hωθ n 1 (ic2 + 3) (iω + 3) (i0 + 3) (ifsq + 3)
  obtain ⟨φu, hφu⟩ := ht_isPairUnionCode_iff hθW hθReg hωθ n 0 2 1
    (iω + 3) (i0 + 3) (i1 + 3) (ifsq + 3)
  obtain ⟨φno, hφno⟩ := ht_isNegCode_iff hθW hθReg hωθ n (iout + 3) 0 (iω + 3) (i0 + 3) (ifsq + 3)
  let φ : ZFFormula := .ex (.ex (.ex (.and φn1 (.and φn2 (.and φu φno)))))
  have hneg_sub : ∀ C : ZFSet.{u}, C ⊆ codeBase (zfNat n) → negCode C ⊆ codeBase (zfNat n) :=
    fun C hC w hw ↦ by
      unfold negCode at hw
      rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
      · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
        exact ZFSet.pair_mem_prod.mpr
          ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0),
           (ZFSet.pair_mem_prod.mp (hC hsy)).2⟩
  refine ⟨φ, fun ρ hρ hωe h0e h1e hfse h1s h2s ↦ ?_⟩
  simp only [φ, realize_ex, realize_and, Set.mem_ofPred_eq]
  have h1m : ρ ic1 ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ic1)).1
  have h2m : ρ ic2 ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ic2)).1
  have hn1H := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (negCode_mem h1m) hcbH
    (hneg_sub _ h1s)
  have hn2H := subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (negCode_mem h2m) hcbH
    (hneg_sub _ h2s)
  have hpu_sub : pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)) ⊆ codeBase (zfNat n) :=
    fun w hw ↦ by
      rw [mem_pairUnionCode_br (negCode_mem h1m) (negCode_mem h2m)
        (hneg_sub _ h1s) (hneg_sub _ h2s)] at hw
      rcases hw with rfl | ⟨k, hk, s, y, hdis, rfl⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
      · rcases hdis with ⟨_, h⟩ | ⟨_, h⟩
        · exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs
            (ZFSet.pair_mem_prod.mp (hneg_sub _ h1s h)).1 hk,
            (ZFSet.pair_mem_prod.mp (hneg_sub _ h1s h)).2⟩
        · exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs
            (ZFSet.pair_mem_prod.mp (hneg_sub _ h2s h)).1 hk,
            (ZFSet.pair_mem_prod.mp (hneg_sub _ h2s h)).2⟩
  have hpuH : pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)) ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1
      (unionCode_mem n (pairSep_mem (by
        have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)
        have _ : negCode (ρ ic1) ∈ W := negCode_mem h1m
        have _ : negCode (ρ ic2) ∈ W := negCode_mem h2m
        zfdef) (omega_mem (M := W))
        (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem
          (zfNat_mem_omega n))))))
      hcbH hpu_sub
  constructor
  · rintro ⟨n1, hn1, n2, hn2, u, hu, f1, f2, fu, fo⟩
    have hρ' : ∀ i, envCons u (envCons n2 (envCons n1 ρ)) i ∈ heredCardLtIn W θ := fun i ↦ by
      rcases i with _ | _ | _ | i <;> simp [envCons_zero, envCons_succ, hu, hn2, hn1, hρ]
    have e1 := (hφn1 _ hρ' (by simp [envCons_succ, hωe])
      (by simp [envCons_succ, h0e])
      (by simp [envCons_succ, hfse]) h1s).mp f1
    have e2 := (hφn2 _ hρ' (by simp [envCons_succ, hωe])
      (by simp [envCons_succ, h0e])
      (by simp [envCons_succ, hfse]) h2s).mp f2
    simp only [envCons_zero, envCons_succ] at e1 e2
    have eu := (hφu _ hρ' (by simp [envCons_succ, hωe])
      (by simp [envCons_succ, h0e])
      (by simp [envCons_succ, h1e])
      (by simp [envCons_succ, hfse])
      (by simp [envCons_zero, envCons_succ, e1, hneg_sub _ h1s])
      (by simp [envCons_zero, envCons_succ, e2, hneg_sub _ h2s])).mp fu
    simp only [envCons_zero, envCons_succ, e1, e2] at eu
    have eo := (hφno _ hρ' (by simp [envCons_succ, hωe])
      (by simp [envCons_succ, h0e])
      (by simp [envCons_succ, hfse])
      (by simp [envCons_zero, eu, hpu_sub])).mp fo
    simpa [envCons_zero, envCons_succ, eu, pairInterCode] using eo
  · intro he
    refine ⟨negCode (ρ ic1), hn1H, negCode (ρ ic2), hn2H,
      pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)), hpuH, ?_, ?_, ?_, ?_⟩
    · have hρ' : ∀ i, envCons (pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)))
          (envCons (negCode (ρ ic2)) (envCons (negCode (ρ ic1)) ρ)) i ∈ heredCardLtIn W θ :=
        fun i ↦ by rcases i with _ | _ | _ | i <;>
          simp [envCons_zero, envCons_succ, hpuH, hn2H, hn1H, hρ]
      exact (hφn1 _ hρ' (by simp [envCons_succ, hωe])
        (by simp [envCons_succ, h0e])
        (by simp [envCons_succ, hfse]) h1s).mpr (by simp [envCons_zero, envCons_succ])
    · have hρ' : ∀ i, envCons (pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)))
          (envCons (negCode (ρ ic2)) (envCons (negCode (ρ ic1)) ρ)) i ∈ heredCardLtIn W θ :=
        fun i ↦ by rcases i with _ | _ | _ | i <;>
          simp [envCons_zero, envCons_succ, hpuH, hn2H, hn1H, hρ]
      exact (hφn2 _ hρ' (by simp [envCons_succ, hωe])
        (by simp [envCons_succ, h0e])
        (by simp [envCons_succ, hfse]) h2s).mpr (by simp [envCons_zero, envCons_succ])
    · have hρ' : ∀ i, envCons (pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)))
          (envCons (negCode (ρ ic2)) (envCons (negCode (ρ ic1)) ρ)) i ∈ heredCardLtIn W θ :=
        fun i ↦ by rcases i with _ | _ | _ | i <;>
          simp [envCons_zero, envCons_succ, hpuH, hn2H, hn1H, hρ]
      exact (hφu _ hρ' (by simp [envCons_succ, hωe])
        (by simp [envCons_succ, h0e])
        (by simp [envCons_succ, h1e])
        (by simp [envCons_succ, hfse])
        (by simp [envCons_zero, envCons_succ, hneg_sub _ h1s])
        (by simp [envCons_zero, envCons_succ, hneg_sub _ h2s])).mpr
        (by simp [envCons_zero, envCons_succ])
    · have hρ' : ∀ i, envCons (pairUnionCode W n (negCode (ρ ic1)) (negCode (ρ ic2)))
          (envCons (negCode (ρ ic2)) (envCons (negCode (ρ ic1)) ρ)) i ∈ heredCardLtIn W θ :=
        fun i ↦ by rcases i with _ | _ | _ | i <;>
          simp [envCons_zero, envCons_succ, hpuH, hn2H, hn1H, hρ]
      exact (hφno _ hρ' (by simp [envCons_succ, hωe])
        (by simp [envCons_succ, h0e])
        (by simp [envCons_succ, hfse])
        (by simp [envCons_zero, hpu_sub])).mpr
        (by simpa [envCons_zero, envCons_succ, pairInterCode] using he)

/-- `HThetaFormula` asserting `ρ iout = padLeftCode l m (ρ ic)` assuming
`ρ ish = shiftIdxMap l m` and `ρ ic ⊆ codeBase (zfNat m)`. -/
theorem ht_isPadLeftCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (l m iout ic iω i0 i1 i2 ifsq izn icl ish : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 → ρ i2 = zfNat 2 →
      ρ ifsq = finSeqs ZFSet.omega.{u} → ρ izn = zfNat m →
      ρ icl = codeLabel (zfNat m) → ρ ish = shiftIdxMap l m →
      ρ ic ⊆ codeBase (zfNat m) →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ ρ iout = padLeftCode l m (ρ ic)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let raw : HThetaFormula W θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W θ, w ∈ ρ iout ↔
        ∃ s ∈ ρ ifsq, ∃ y ∈ ρ icl, ZFSet.pair s y ∈ ρ ic ∧
          ((y = ρ i0 ∧ w = ZFSet.pair s y) ∨
           (y = ρ i1 ∧ w = ZFSet.pair s y) ∨
           (∃ i ∈ ρ izn, ∃ j ∈ ρ iω, ∃ b ∈ ρ iω, ∃ i' ∈ heredCardLtIn W θ,
             ZFSet.pair i i' ∈ ρ ish ∧
             y = ZFSet.pair (ρ i2) (ZFSet.pair i (ZFSet.pair j b)) ∧
             w = ZFSet.pair s (ZFSet.pair (ρ i2) (ZFSet.pair i' (ZFSet.pair j b))))) := by
    let f := HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (.var 0) (.var (iout + 1)))
      (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (ifsq + 2))).and
        (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (icl + 3))).and
          ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)) (.var (ic + 3))).and
           (((HThetaFormula.eq (.var 0) (.var (i0 + 3))).and
              (HThetaFormula.eq (.var 2) (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)))).or
            (((HThetaFormula.eq (.var 0) (.var (i1 + 3))).and
               (HThetaFormula.eq (.var 2) (HThetaTerm.pair hθW hθReg hωθ (.var 1) (.var 0)))).or
             (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (izn + 4))).and
               (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 5))).and
                 (HThetaFormula.ex ((HThetaFormula.mem (.var 0) (.var (iω + 6))).and
                   (HThetaFormula.ex
                     ((HThetaFormula.mem (HThetaTerm.pair hθW hθReg hωθ (.var 3) (.var 0))
                         (.var (ish + 7))).and
                      ((HThetaFormula.eq (.var 4)
                          (HThetaTerm.pair hθW hθReg hωθ (.var (i2 + 7))
                            (HThetaTerm.pair hθW hθReg hωθ (.var 3)
                              (HThetaTerm.pair hθW hθReg hωθ (.var 2) (.var 1))))).and
                       (HThetaFormula.eq (.var 6)
                          (HThetaTerm.pair hθW hθReg hωθ (.var 5)
                            (HThetaTerm.pair hθW hθReg hωθ (.var (i2 + 7))
                              (HThetaTerm.pair hθW hθReg hωθ (.var 0)
                                (HThetaTerm.pair hθW hθReg hωθ (.var 2)
                                  (.var 1)))))))))))))))))))))))
    exact f.of_iff fun ρ hρ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine forall_congr' fun w ↦ imp_congr_right fun _ ↦ iff_congr Iff.rfl ?_
      exact ⟨fun ⟨s, _, hs, y, _, hy, hsy, hdis⟩ ↦
          ⟨s, hs, y, hy, hsy, hdis.elim .inl (fun h ↦ h.elim (.inr ∘ .inl)
            (fun ⟨i, _, hi, j, _, hj, b, _, hb, i', hi', hsh, hy', hw'⟩ ↦
              .inr (.inr ⟨i, hi, j, hj, b, hb, i', hi', hsh, hy', hw'⟩)))⟩,
        fun ⟨s, hs, y, hy, hsy, hdis⟩ ↦
          ⟨s, hH _ (hρ ifsq) hs, hs, y, hH _ (hρ icl) hy, hy, hsy,
           hdis.elim .inl (fun h ↦ h.elim (.inr ∘ .inl)
             (fun ⟨i, hi, j, hj, b, hb, i', hi', hsh, hy', hw'⟩ ↦
               .inr (.inr ⟨i, hH _ (hρ izn) hi, hi, j, hH _ (hρ iω) hj, hj,
                 b, hH _ (hρ iω) hb, hb, i', hi', hsh, hy', hw'⟩)))⟩⟩
  obtain ⟨φ, hφ⟩ := raw
  refine ⟨φ, fun ρ hρ hωe h0e h1e h2e hfse hzne hcle hshe hcs ↦ (hφ ρ hρ).trans ?_⟩
  have h1m : ρ ic ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp (hρ ic)).1
  have hpl_H : padLeftCode l m (ρ ic) ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (padLeftCode_mem h1m)
      (codeBase_mem_H_cr hθW hθReg hωθ (l + m)) ZFSet.sep_subset
  rw [hωe, h0e, h1e, h2e, hfse, hzne, hcle, hshe]
  have hωH := omega_mem_heredCardLtIn hθW hθReg.1 hωθ
  have hsh_iff : ∀ {i i'}, i ∈ zfNat m →
      (ZFSet.pair i i' ∈ shiftIdxMap.{u} l m ↔ i' = padLeftIdx l m i) := fun {i i'} hi ↦ by
    obtain ⟨k, rfl⟩ := index_cases hi
    rw [padLeftIdx_nat k.isLt, mem_shiftIdxMap]
    constructor
    · rintro ⟨a, ha, rfl⟩
      have := zfNat_injective ha
      congr 1; omega
    · rintro rfl; exact ⟨k, rfl, rfl⟩
  have hmem_p : ∀ w, w ∈ padLeftCode l m (ρ ic) ↔
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat m), ZFSet.pair s y ∈ ρ ic ∧
        ((y = zfNat 0 ∧ w = ZFSet.pair s y) ∨
         (y = zfNat 1 ∧ w = ZFSet.pair s y) ∨
         (∃ i ∈ zfNat m, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
           ∃ i' ∈ heredCardLtIn W θ, ZFSet.pair i i' ∈ shiftIdxMap.{u} l m ∧
           y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
           w = ZFSet.pair s (ZFSet.pair (zfNat 2) (ZFSet.pair i' (ZFSet.pair j b))))) := fun w ↦ by
    unfold padLeftCode; rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨_, s, hs, y, hy, hsy, hdis⟩
      refine ⟨s, hs, y, hy, hsy, hdis.elim .inl (fun h ↦ h.elim (.inr ∘ .inl)
        (fun ⟨i, hi, j, hj, b, hb, hy', hw'⟩ ↦ ?_))⟩
      have hi'H : padLeftIdx l m i ∈ heredCardLtIn W θ :=
        hH _ hωH (isOrdinal_omega.isTransitive.mem_trans (padLeftIdx_mem hi)
          (zfNat_mem_omega (l + m)))
      exact .inr (.inr ⟨i, hi, j, hj, b, hb, padLeftIdx l m i, hi'H,
        (hsh_iff hi).mpr rfl, hy', hw'⟩)
    · rintro ⟨s, hs, y, hy, hsy, hdis⟩
      refine ⟨?_, s, hs, y, hy, hsy, hdis.elim .inl (fun h ↦ h.elim (.inr ∘ .inl)
        (fun ⟨i, hi, j, hj, b, hb, i', _, hsh, hy', hw'⟩ ↦
          .inr (.inr ⟨i, hi, j, hj, b, hb, hy', (hsh_iff hi).mp hsh ▸ hw'⟩)))⟩
      rcases hdis with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨i, hi, j, hj, b, hb, i', _, hsh, _, rfl⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
      · exact ZFSet.pair_mem_prod.mpr ⟨hs,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
      · have hi'm := (hsh_iff hi).mp hsh ▸ padLeftIdx_mem hi
        refine ZFSet.pair_mem_prod.mpr ⟨hs, ZFSet.mem_union.mpr (.inr ?_)⟩
        exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨hi'm, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
          i', hi'm, j, hj, b, hb, rfl⟩
  constructor
  · intro h; ext w
    by_cases hw : w ∈ heredCardLtIn W θ
    · exact (h w hw).trans (hmem_p w).symm
    · exact ⟨fun h' ↦ (hw (hH _ (hρ iout) h')).elim, fun h' ↦ (hw (hH _ hpl_H h')).elim⟩
  · intro he w _; rw [he, hmem_p w]

/-! ### 2. `HThetaFormula` helpers for `emptyCode`, `cylCode`, `unionCode`, recursion -/

/-- `evalCodeOn` on `pairUnionCode`. -/
theorem evalCodeOn_pairUnionCode {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {C₁ C₂ A₁ A₂ z : ZFSet.{u}}
    (hC₁m : C₁ ∈ W) (hC₂m : C₂ ∈ W)
    (he₁ : HasEval W (cantorRealsIn W) (zfNat n) C₁ A₁)
    (he₂ : HasEval W (cantorRealsIn W) (zfNat n) C₂ A₂) :
    evalCodeOn W n (pairUnionCode W n C₁ C₂) z ↔
      evalCodeOn W n C₁ z ∨ evalCodeOn W n C₂ z := by
  rw [evalCodeOn_iff_of_hasEval (hasEval_pairUnionCode cantorRealsIn_mem hC₁m hC₂m he₁ he₂),
    evalCodeOn_iff_of_hasEval he₁, evalCodeOn_iff_of_hasEval he₂, ZFSet.mem_union]

/-- Every `emptyCode` is a subset of `codeBase (zfNat n)`. -/
theorem emptyCode_sub {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} :
    emptyCode W n ⊆ codeBase (zfNat n) := by
  unfold emptyCode pairInterCode negCode
  intro w hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
    have hu_sub : ∀ w', w' ∈ pairUnionCode W n (negCode (cylCode 0 0 0))
        (negCode (cylCode 0 0 1)) → w' ∈ codeBase (zfNat n) := fun w' hw' ↦ by
      unfold pairUnionCode unionCode at hw'
      rcases ZFSet.mem_insert_iff.mp hw' with rfl | h
      · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
      · exact (ZFSet.mem_sep.mp h).1
    exact ZFSet.pair_mem_prod.mpr
      ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), (ZFSet.pair_mem_prod.mp (hu_sub _ hsy)).2⟩

/-- Every `cylCode i j b` (with `i < n`) is a subset of `codeBase (zfNat n)`. -/
theorem cylCode_sub {n i j b : ℕ} (hi : i < n) :
    cylCode.{u} i j b ⊆ codeBase (zfNat n) := by
  unfold cylCode
  intro w hw
  rw [ZFSet.mem_singleton.mp hw]
  exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr, ZFSet.mem_union.mpr (.inr
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hi,
        ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega j, zfNat_mem_omega b⟩⟩⟩,
      zfNat i, zfNat_mem_iff.mpr hi, zfNat j, zfNat_mem_omega j,
      zfNat b, zfNat_mem_omega b, rfl⟩))⟩

/-- `cylCode` written from `ZFSet` indices `i, j, b`. -/
def cylCodeSet (i j b : ZFSet.{u}) : ZFSet.{u} :=
  {ZFSet.pair (∅ : ZFSet.{u}) (ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))}

/-- `cylCodeSet (zfNat i) (zfNat j) (zfNat b) = cylCode i j b`. -/
theorem cylCodeSet_eq (i j b : ℕ) :
    cylCodeSet (zfNat.{u} i) (zfNat.{u} j) (zfNat.{u} b) = cylCode.{u} i j b := rfl

/-- `cylCodeSet i j b` is a subset of `codeBase (zfNat n)` for `i ∈ zfNat n`, `j, b ∈ ω`. -/
theorem cylCodeSet_sub {n : ℕ} {i j b : ZFSet.{u}}
    (hi : i ∈ zfNat n) (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    cylCodeSet i j b ⊆ codeBase (zfNat n) := by
  intro w hw
  rw [ZFSet.mem_singleton.mp hw]
  exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr, ZFSet.mem_union.mpr (.inr
    (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
      ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩⟩,
      i, hi, j, hj, b, hb, rfl⟩))⟩

/-- `HThetaFormula` asserting `ρ iout = cylCodeSet (ρ ii) (ρ ij) (ρ ib)`. -/
theorem ht_isCylCodeSet_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (iout ii ij ib i0 i2 : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ i0 = zfNat 0 → ρ i2 = zfNat 2 →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔
        ρ iout = cylCodeSet (ρ ii) (ρ ij) (ρ ib)) := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  let raw : HThetaFormula W θ fun ρ ↦
      ∀ w ∈ heredCardLtIn W θ, w ∈ ρ iout ↔
        w = ZFSet.pair (ρ i0) (ZFSet.pair (ρ i2)
          (ZFSet.pair (ρ ii) (ZFSet.pair (ρ ij) (ρ ib)))) :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (.var 0) (.var (iout + 1)))
      (HThetaFormula.eq (.var 0)
        (HThetaTerm.pair hθW hθReg hωθ (.var (i0 + 1))
          (HThetaTerm.pair hθW hθReg hωθ (.var (i2 + 1))
            (HThetaTerm.pair hθW hθReg hωθ (.var (ii + 1))
              (HThetaTerm.pair hθW hθReg hωθ (.var (ij + 1)) (.var (ib + 1))))))))
  obtain ⟨φ, hφ⟩ := raw
  refine ⟨φ, fun ρ hρ h0e h2e ↦ (hφ ρ hρ).trans ?_⟩
  rw [h0e, h2e]
  have hcylH : cylCodeSet (ρ ii) (ρ ij) (ρ ib) ∈ heredCardLtIn W θ :=
    singleton_mem_heredCardLtIn hθW hθReg hωθ
      (pair_mem_heredCardLtIn hθW hθReg hωθ (hρ i0 |> fun h ↦ by rwa [h0e] at h)
        (pair_mem_heredCardLtIn hθW hθReg hωθ (hρ i2 |> fun h ↦ by rwa [h2e] at h)
          (pair_mem_heredCardLtIn hθW hθReg hωθ (hρ ii)
            (pair_mem_heredCardLtIn hθW hθReg hωθ (hρ ij) (hρ ib)))))
  constructor
  · intro h; ext w
    by_cases hw : w ∈ heredCardLtIn W θ
    · exact (h w hw).trans (by unfold cylCodeSet; rw [ZFSet.mem_singleton]; rfl)
    · exact ⟨fun h' ↦ (hw (hH _ (hρ iout) h')).elim, fun h' ↦ (hw (hH _ hcylH h')).elim⟩
  · intro he w _; rw [he]; unfold cylCodeSet; rw [ZFSet.mem_singleton]; rfl

/-- `HThetaFormula` asserting `ρ iout = emptyCode W n` (for `0 < n`). -/
theorem ht_isEmptyCode_iff {W : Set ZFSet.{u}} [TransitiveModel W] {θ : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {n : ℕ} (hn : 0 < n) (iout iω i0 i1 i2 ifsq : ℕ) :
    ∃ φ : ZFFormula, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ heredCardLtIn W θ) →
      ρ iω = ZFSet.omega.{u} → ρ i0 = zfNat 0 → ρ i1 = zfNat 1 → ρ i2 = zfNat 2 →
      ρ ifsq = finSeqs ZFSet.omega.{u} →
      (Realize { z | z ∈ heredCardLtIn W θ } φ ρ ↔ ρ iout = emptyCode W n) := by
  obtain ⟨φ0, hφ0⟩ := ht_isCylCodeSet_iff hθW hθReg hωθ 1 (i0 + 2) (i0 + 2) (i0 + 2)
    (i0 + 2) (i2 + 2)
  obtain ⟨φ1, hφ1⟩ := ht_isCylCodeSet_iff hθW hθReg hωθ 0 (i0 + 2) (i0 + 2) (i1 + 2)
    (i0 + 2) (i2 + 2)
  obtain ⟨φi, hφi⟩ := ht_isPairInterCode_iff hθW hθReg hωθ n (iout + 2) 1 0
    (iω + 2) (i0 + 2) (i1 + 2) (ifsq + 2)
  let φ : ZFFormula := .ex (.ex (.and φ0 (.and φ1 φi)))
  refine ⟨φ, fun ρ hρ hωe h0e h1e h2e hfse ↦ ?_⟩
  have hc0_eq : cylCodeSet (zfNat.{u} 0) (zfNat 0) (zfNat 0) = cylCode 0 0 0 := rfl
  have hc1_eq : cylCodeSet (zfNat.{u} 0) (zfNat 0) (zfNat 1) = cylCode 0 0 1 := rfl
  have hc0H : cylCode.{u} 0 0 0 ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (cylCode_mem 0 0 0)
      (codeBase_mem_H_cr hθW hθReg hωθ n) (cylCode_sub hn)
  have hc1H : cylCode.{u} 0 0 1 ∈ heredCardLtIn W θ :=
    subset_mem_heredCardLtIn_of_mem hθW hθReg.1 (cylCode_mem 0 0 1)
      (codeBase_mem_H_cr hθW hθReg hωθ n) (cylCode_sub hn)
  simp only [φ, realize_ex, realize_and, Set.mem_ofPred_eq]
  constructor
  · rintro ⟨c0, hc0, c1, hc1, h0, h1, hi⟩
    have hce0 : c0 = cylCode 0 0 0 := by
      have := (hφ0 (envCons c1 (envCons c0 ρ)) (fun i ↦ by
        rcases i with _ | _ | i <;> [exact hc1; exact hc0; exact hρ i]) h0e h2e).mp h0
      simpa [envCons_zero, envCons_succ, h0e, hc0_eq] using this
    have hce1 : c1 = cylCode 0 0 1 := by
      have := (hφ1 (envCons c1 (envCons c0 ρ)) (fun i ↦ by
        rcases i with _ | _ | i <;> [exact hc1; exact hc0; exact hρ i]) h0e h2e).mp h1
      simpa [envCons_zero, envCons_succ, h0e, h1e, hc1_eq] using this
    have := (hφi (envCons c1 (envCons c0 ρ)) (fun i ↦ by
      rcases i with _ | _ | i <;> [exact hc1; exact hc0; exact hρ i])
      hωe h0e h1e hfse (by simpa [envCons_zero, envCons_succ, hce0] using cylCode_sub hn)
      (by simpa [envCons_zero, envCons_succ, hce1] using cylCode_sub hn)).mp hi
    simpa [envCons_zero, envCons_succ, hce0, hce1, emptyCode] using this
  · intro he
    refine ⟨cylCode 0 0 0, hc0H, cylCode 0 0 1, hc1H, ?_, ?_, ?_⟩
    · exact (hφ0 _ (fun i ↦ by
        rcases i with _ | _ | i <;> [exact hc1H; exact hc0H; exact hρ i]) h0e h2e).mpr
        (by simp [envCons_zero, envCons_succ, h0e, hc0_eq])
    · exact (hφ1 _ (fun i ↦ by
        rcases i with _ | _ | i <;> [exact hc1H; exact hc0H; exact hρ i]) h0e h2e).mpr
        (by simp [envCons_zero, envCons_succ, h0e, h1e, hc1_eq])
    · have hc0s : cylCode.{u} 0 0 0 ⊆ codeBase (zfNat n) := cylCode_sub hn
      have hc1s : cylCode.{u} 0 0 1 ⊆ codeBase (zfNat n) := cylCode_sub hn
      exact (hφi _ (fun i ↦ by
        rcases i with _ | _ | i <;> [exact hc1H; exact hc0H; exact hρ i])
        hωe h0e h1e hfse hc0s hc1s).mpr
        (by simpa [envCons_zero, envCons_succ, emptyCode] using he)

/-- `hasEval` for `cylCodeSet`. -/
theorem hasEval_cylCodeSet {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {i j b : ZFSet.{u}} (hi : i ∈ zfNat n) (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u}) :
    ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (cylCodeSet i j b) A := by
  obtain ⟨i', rfl⟩ := index_cases hi
  obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb
  have _ : zfNat.{u} i' ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega i')
  have _ : zfNat.{u} j' ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega j')
  have _ : zfNat.{u} b' ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega b')
  have ht_mem : tuples W (cantorRealsIn W) (zfNat n) ∈ W :=
    tuples_mem (cantorRealsIn W) (cantorRealsIn_mem (M := W)) (zfNat n)
      (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  refine ⟨cylSet W (cantorRealsIn W) (zfNat n) (zfNat i') (zfNat j') (zfNat b'),
    sep_mem_of_definable ?_ ht_mem,
    hasEval_cylCode cantorRealsIn_mem i'.isLt j' b'⟩
  have hdef : Definable1 W fun z ↦
      ∃ zi ∈ W, zi = apply z (zfNat i') ∧
      ∃ zb ∈ W, zb = apply zi (zfNat j') ∧ zb = zfNat b' := by
    zfdef [def_app, app_mem]
  exact hdef.of_iff fun ρ hρ ↦ by
    constructor
    · rintro ⟨_, _, rfl, _, _, rfl, hb'⟩; exact hb'
    · intro h
      have hzi : apply (ρ 0) (zfNat i') ∈ W :=
        apply_mem (hρ 0) (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega i'))
      exact ⟨_, hzi, rfl, _,
        apply_mem hzi (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega j')), rfl, h⟩

/-- `evalCodeOn` for `cylCodeSet`. -/
theorem evalCodeOn_cylCodeSet {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {i j b z : ZFSet.{u}} (hi : i ∈ zfNat n) (hj : j ∈ ZFSet.omega.{u}) (hb : b ∈ ZFSet.omega.{u})
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (cylCodeSet i j b) z ↔ apply (apply z i) j = b := by
  obtain ⟨i', rfl⟩ := index_cases hi
  obtain ⟨j', rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨b', rfl⟩ := mem_omega_iff.mp hb
  exact evalCodeOn_cylCode i'.isLt j' b' hz

/-- `hasEval` for `emptyCode`. -/
theorem hasEval_emptyCode' {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} (hn : 0 < n) :
    ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (emptyCode W n) A :=
  ⟨∅, empty_mem W, hasEval_emptyCode cantorRealsIn_mem hn⟩

/-- Every `codeBase (zfNat n)` is countable in any transitive model `W`. -/
theorem isCountableIn_codeBase {W : Set ZFSet.{u}} [TransitiveModel W]
    (n : ℕ) : IsCountableIn W (codeBase (zfNat n)) := by
  have hωW : ZFSet.omega.{u} ∈ W := omega_mem
  have h0W : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)
  have h1W : zfNat.{u} 1 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 1)
  have h2W : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2)
  have hnW : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)
  have hfs : IsCountableIn W (finSeqs ZFSet.omega.{u}) := isCountableIn_finSeqs_omega
  have hcl_m : codeLabel.{u} (zfNat n) ∈ W :=
    union_mem (insert_mem h0W (singleton_mem h1W))
      (sep_mem_of_definable (by zfdef)
        (prod_mem hωW (prod_mem hnW (prod_mem hωW hωW))))
  have hcl : IsCountableIn W (codeLabel (zfNat n)) := by
    have h2 : IsCountableIn W ({zfNat.{u} 0, zfNat 1} : ZFSet.{u}) :=
      isCountableIn_insert h0W (singleton_mem h1W)
        (isCountableIn_insert h1W (empty_mem W) isCountableIn_empty)
    have h3 : IsCountableIn W (ZFSet.prod (zfNat n)
        (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})) :=
      isCountableIn_prod_bc hnW (prod_mem hωW hωW)
        (isCountableIn_zfNat n)
        (isCountableIn_prod_bc hωW hωW isCountableIn_omega isCountableIn_omega)
    let S := ZFSet.prod (zfNat n) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
    have hSm : S ∈ W := prod_mem hnW (prod_mem hωW hωW)
    let L := ZFSet.sep (fun y ↦ ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)))
      (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.prod (zfNat n) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})))
    have hLm : L ∈ W := sep_mem_of_definable (by zfdef)
      (prod_mem hωW (prod_mem hnW (prod_mem hωW hωW)))
    have hleaf : IsCountableIn W L := by
      obtain ⟨g, hgm, hg⟩ := h3
      let h := ZFSet.pairSep (fun y k ↦
          ∃ i ∈ zfNat n, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
            ZFSet.pair (ZFSet.pair i (ZFSet.pair j b)) k ∈ g) L ZFSet.omega.{u}
      refine ⟨h, pairSep_mem (by zfdef) hLm hωW,
        ⟨Filling.pairSep_subset, fun y hy ↦ ?_⟩, fun y1 hy1 y2 hy2 k hk h1 h2 ↦ ?_⟩
      · obtain ⟨_, i, hi, j, hj, b, hb, rfl⟩ := ZFSet.mem_sep.mp hy
        have hpS : ZFSet.pair i (ZFSet.pair j b) ∈ S :=
          ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hb⟩⟩
        obtain ⟨k, hpkg, huniq⟩ := hg.1.2 _ hpS
        have hk : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hg.1.1 hpkg)).2
        refine ⟨k, Filling.pair_mem_pairSep.mpr ⟨hy, hk, i, hi, j, hj, b, hb, rfl, hpkg⟩,
          fun k' hk' ↦ ?_⟩
        obtain ⟨i', _, j', _, b', _, hye, hpg'⟩ := (Filling.pair_mem_pairSep.mp hk').2.2
        have hpe := (ZFSet.pair_inj.mp hye).2
        exact huniq k' (hpe ▸ hpg')
      · obtain ⟨i1, hi1, j1, hj1, b1, hb1, hy1e, hpg1⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
        obtain ⟨i2, hi2, j2, hj2, b2, hb2, hy2e, hpg2⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
        have hp1 : ZFSet.pair i1 (ZFSet.pair j1 b1) ∈ S :=
          ZFSet.pair_mem_prod.mpr ⟨hi1, ZFSet.pair_mem_prod.mpr ⟨hj1, hb1⟩⟩
        have hp2 : ZFSet.pair i2 (ZFSet.pair j2 b2) ∈ S :=
          ZFSet.pair_mem_prod.mpr ⟨hi2, ZFSet.pair_mem_prod.mpr ⟨hj2, hb2⟩⟩
        have hpe := hg.2 _ hp1 _ hp2 k hk hpg1 hpg2
        rw [hy1e, hy2e, hpe]
    exact isCountableIn_union (insert_mem h0W (singleton_mem h1W)) hLm h2 hleaf
  exact isCountableIn_prod_bc (finSeqs_mem_of_mem hωW) hcl_m hfs hcl

/-- Helper: every `ZFSet.IsFunc D (heredCardLtIn W θ) F` with countable `D ∈ H_θ^W`
belongs to `heredCardLtIn W θ`. -/
theorem func_mem_heredCardLtIn_of_countable {W : Set ZFSet.{u}} [TransitiveModel W]
    {θ D F : ZFSet.{u}}
    (hθW : θ ∈ W) (hθReg : IsRegularCardinalIn W θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hDH : D ∈ heredCardLtIn W θ) (hDcnt : IsCountableIn W D)
    (hFm : F ∈ W) (hFf : ZFSet.IsFunc D (heredCardLtIn W θ) F) :
    F ∈ heredCardLtIn W θ := by
  have hH := heredCardLtIn_isTransitive hθW hθReg.1
  have hFsub : F ⊆ heredCardLtIn W θ := fun z hz ↦ by
    obtain ⟨d, hd, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    exact pair_mem_heredCardLtIn hθW hθReg hωθ (hH _ hDH hd) hy
  have hFcnt : IsCountableIn W F := by
    obtain ⟨g, hgm, hg⟩ := hDcnt
    let h := ZFSet.pairSep (fun z k ↦ ∃ d ∈ D, ∃ y ∈ heredCardLtIn W θ,
        z = ZFSet.pair d y ∧ ZFSet.pair d k ∈ g) F ZFSet.omega.{u}
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have _ : D ∈ W := ((mem_heredCardLtIn hθW hθReg.1).mp hDH).1
    have _ : g ∈ W := hgm
    have _ : heredCardLtIn W θ ∈ W := heredCardLtIn_mem hθW
    refine ⟨h, pairSep_mem (by zfdef) hFm omega_mem, ⟨Filling.pairSep_subset, fun z hz ↦ ?_⟩,
      fun z1 hz1 z2 hz2 k hk h1 h2 ↦ ?_⟩
    · obtain ⟨d, hd, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
      obtain ⟨k, hdk, huniq⟩ := hg.1.2 d hd
      have hk : k ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hg.1.1 hdk)).2
      refine ⟨k, Filling.pair_mem_pairSep.mpr ⟨hz, hk, d, hd, y, hy, rfl, hdk⟩,
        fun k' hk' ↦ ?_⟩
      obtain ⟨d', _, _, _, he, hdk'⟩ := (Filling.pair_mem_pairSep.mp hk').2.2
      exact huniq k' ((ZFSet.pair_inj.mp he).1 ▸ hdk')
    · obtain ⟨d1, hd1, y1, _, rfl, hg1⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨d2, hd2, y2, _, rfl, hg2⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      have hde : d1 = d2 := hg.2 d1 hd1 d2 hd2 k hk hg1 hg2
      subst hde
      exact congrArg (ZFSet.pair d1) ((isFunction_of_isFunc hFf).2 d1 _ _ hz1 hz2)
  exact mem_heredCardLtIn_of_subset hθW hθReg hωθ hFm hFsub ⟨ZFSet.omega, hωθ, hFcnt⟩

/-! ### 3. Generic-independent countable reading name -/

/-- Local `HThetaFormula` helper for `ZFSet.pair (a ρ) (b ρ) ∈ c ρ`. -/
private theorem htheta_pair_mem_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    {a b c : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : HThetaTerm M θ a) (hb : HThetaTerm M θ b) (hc : HThetaTerm M θ c) :
    HThetaFormula M θ fun ρ ↦ ZFSet.pair (a ρ) (b ρ) ∈ c ρ :=
  HThetaFormula.mem (HThetaTerm.pair hθM hθReg hωθ ha hb) hc

private theorem envOfList_mem_N {N : ZFSet.{u}} (h0N : (∅ : ZFSet.{u}) ∈ N)
    {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N) (i : ℕ) : envOfList l i ∈ N := by
  induction l generalizing i with
  | nil => dsimp [envOfList]; exact h0N
  | cons a t ih =>
    cases i with
    | zero => exact hl a (List.mem_cons_self ..)
    | succ j => exact ih (fun x hx ↦ hl x (List.mem_cons_of_mem _ hx)) j

private theorem htheta_bex_ff {M : Set ZFSet.{u}} [TransitiveModel M]
    (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    {a : (ℕ → ZFSet.{u}) → ZFSet.{u}} {P : (ℕ → ZFSet.{u}) → Prop}
    (ha : HThetaTerm M θ a) (hP : HThetaFormula M θ P) :
    HThetaFormula M θ fun ρ ↦ ∃ z ∈ a ρ, P (envCons z ρ) :=
  (HThetaFormula.ex ((HThetaFormula.mem (HThetaTerm.var 0) ha.shift).and hP)).of_iff
    fun ρ hρ ↦ exists_congr fun _ ↦
      ⟨fun ⟨_, hz, hp⟩ ↦ ⟨hz, hp⟩,
       fun ⟨hz, hp⟩ ↦ ⟨heredCardLtIn_isTransitive hθM hθReg.1 _ (ha.mem ρ hρ) hz, hz, hp⟩⟩

/-- Local helper: if `f ∈ N` is a function with `a ∈ N` in `dom f`, then `apply f a ∈ N`. -/
private theorem elemSubmodel_apply_ff {M : CTM.{u}} {θ N f a : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hfN : f ∈ N) (haN : a ∈ N) : apply f a ∈ N :=
  elemSubmodel_apply_mem_h hθM hθReg hEl hfN haN

/-- Local helper: `ZFSet.prod A B ∈ N` when `A, B ∈ N`. -/
private theorem elemSubmodel_prod_ff {M : CTM.{u}} {θ N A B : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hAN : A ∈ N) (hBN : B ∈ N) : ZFSet.prod A B ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hpH := prod_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hAN) (hEl.1 hBN)
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∀ z ∈ heredCardLtIn M.carrier θ, z ∈ ρ 0 ↔ ∃ a ∈ ρ 1, ∃ b ∈ ρ 2, z = ZFSet.pair a b := by
    exact (HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (htheta_bex_ff hθM hθReg (HThetaTerm.var 2)
        (htheta_bex_ff hθM hθReg (HThetaTerm.var 4)
          (HThetaFormula.eq (HThetaTerm.var 2)
            (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))))))
  obtain ⟨P, hPN, hPR⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [A, B])
    (by simp only [List.mem_cons, List.not_mem_nil, or_false]
        rintro _ (rfl | rfl) <;> assumption)
    ⟨A, hAN⟩ ⟨ZFSet.prod A B, hpH, fun z _ ↦ ZFSet.mem_prod⟩
  have heq : P = ZFSet.prod A B := ZFSet.ext fun z ↦ by
    by_cases hz : z ∈ heredCardLtIn M.carrier θ
    · exact (hPR z hz).trans ZFSet.mem_prod.symm
    · exact ⟨fun h ↦ (hz (hH _ (hEl.1 hPN) h)).elim, fun h ↦ (hz (hH _ hpH h)).elim⟩
  exact heq ▸ hPN

/-- Local helper: `ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d) H ∈ N`. -/
private theorem elemSubmodel_checkImg_ff {M : CTM.{u}} {θ N one A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ) (hωθ : ZFSet.omega.{u} ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (h1N : one ∈ N) (hAN : A ∈ N) :
    ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d) (heredCardLtIn M.carrier θ) ∈ N := by
  have h1m : one ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 h1N)).1
  have hAm : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  let I := ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d) (heredCardLtIn M.carrier θ)
  have hIm : I ∈ M.carrier := by
    have heq : I = ZFSet.sep (fun ck ↦ ∃ d ∈ A, ck = check one d)
        (heredCardLtIn M.carrier θ) := rfl
    have hdef : Definable1 M.carrier fun ck ↦ ∃ d ∈ A, ck = check one d := by
      have h := definable2_check (M := M.carrier) h1m
      zfdef [h]
    exact sep_mem_of_definable hdef (heredCardLtIn_mem hθM)
  have hIH : I ∈ heredCardLtIn M.carrier θ := by
    obtain ⟨_, κ, hκθ, hinj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)
    have hκm : κ ∈ M.carrier := TransitiveModel.trans hθM hκθ
    have hsub : I ⊆ heredCardLtIn M.carrier θ := ZFSet.sep_subset
    have hdef : Definable2 M.carrier fun d ck ↦ ck = check one d :=
      (definable2_check (M := M.carrier) h1m).of_iff fun _ _ ↦ Iff.rfl
    have hsurj : HasSurjectionIn M.carrier A I := by
      let g := ZFSet.sep (fun p ↦ ∃ d ∈ A, p = ZFSet.pair d (check one d)) (ZFSet.prod A I)
      have hgm : g ∈ M.carrier := by
        have h : Definable1 M.carrier fun p ↦ ∃ d ∈ A, ∃ ck ∈ I,
            ck = check one d ∧ p = ZFSet.pair d ck := by zfdef [hdef]
        refine sep_mem_of_definable (h.of_iff fun _ _ ↦ exists_congr fun d ↦
          and_congr_right fun hd ↦
            ⟨fun ⟨_, _, hc, hp⟩ ↦ hc ▸ hp,
             fun hp ↦ ⟨check one d, ZFSet.mem_sep.mpr
               ⟨check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) (hH _ (hEl.1 hAN) hd),
                d, hd, rfl⟩, rfl, hp⟩⟩)
          (prod_mem hAm hIm)
      refine ⟨g, hgm, ⟨ZFSet.sep_subset, fun d hd ↦ ?_⟩, fun ck hck ↦ ?_⟩
      · refine ⟨check one d, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
          ⟨hd, ZFSet.mem_sep.mpr
            ⟨check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1N) (hH _ (hEl.1 hAN) hd),
             d, hd, rfl⟩⟩, d, hd, rfl⟩, fun ck hck ↦ ?_⟩
        obtain ⟨d', _, he⟩ := (ZFSet.mem_sep.mp hck).2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl
      · obtain ⟨d, hd, rfl⟩ := (ZFSet.mem_sep.mp hck).2
        exact ⟨d, hd, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hck⟩, d, hd, rfl⟩⟩
    have hlt : HasInjectionIn M.carrier I κ :=
      hasInjectionIn_trans hIm hAm hκm (hasInjectionIn_of_hasSurjectionIn hIm hAm hsurj)
        (hasInjectionIn_trans hAm (tc_mem hAm) hκm
          (hasInjectionIn_of_subset hAm (subset_tc A)) hinj)
    exact mem_heredCardLtIn_of_subset hθM hθReg hωθ hIm hsub ⟨κ, hκθ, hlt⟩
  have hfm : HThetaFormula M.carrier θ fun ρ ↦
      ∀ ck ∈ heredCardLtIn M.carrier θ, ck ∈ ρ 0 ↔ ∃ d ∈ ρ 2, ck = check (ρ 1) d :=
    HThetaFormula.all (HThetaFormula.iff
      (HThetaFormula.mem (HThetaTerm.var 0) (HThetaTerm.var 1))
      (htheta_bex_ff hθM hθReg (HThetaTerm.var 3)
        (HThetaFormula.eq (HThetaTerm.var 1)
          (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 0)))))
  obtain ⟨I', hI'N, hI'R⟩ := elem_witness_of_HTheta hθM hθReg hωθ hEl hfm
    (l := [one, A])
    (by simp only [List.mem_cons, List.not_mem_nil, or_false]; rintro _ (rfl | rfl) <;> assumption)
    ⟨A, hAN⟩ ⟨I, hIH, fun ck hck ↦ by
      simp only [I, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ZFSet.mem_sep, hck, true_and]⟩
  have heq : I' = I := ZFSet.ext fun ck ↦ by
    by_cases hck : ck ∈ heredCardLtIn M.carrier θ
    · exact (hI'R ck hck).trans (by
        simp only [I, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ZFSet.mem_sep, hck, true_and])
    · exact ⟨fun h ↦ (hck (hH _ (hEl.1 hI'N) h)).elim,
        fun h ↦ (hck (hH _ hIH h)).elim⟩
  change I ∈ N; rw [← heq]; exact hI'N

/-- Local `N`-reflection of `ZFSet.sep P A ∈ N` from a realized `ZFFormula`. -/
private theorem sep_mem_N_of_realize_ff {M : CTM.{u}} {θ N A : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N) (h0N : (∅ : ZFSet.{u}) ∈ N)
    (hAN : A ∈ N) {l : List ZFSet.{u}} (hl : ∀ x ∈ l, x ∈ N)
    {P : ZFSet.{u} → Prop} {φ : ZFFormula}
    (hiff : ∀ r ∈ A, P r ↔ Realize { z | z ∈ heredCardLtIn M.carrier θ } φ
      (envCons r (envOfList l))) :
    ZFSet.sep P A ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hHM : heredCardLtIn M.carrier θ ∈ M.carrier := heredCardLtIn_mem hθM
  have hrel : ∀ ψ : ZFFormula, DefinablePred M.carrier fun ρ ↦
      Realize { z | z ∈ heredCardLtIn M.carrier θ } ψ ρ := fun ψ ↦ by
    induction ψ with
    | mem i j => exact DefinablePred.mem ⟨∅, empty_mem M.carrier⟩ i j
    | eq i j => exact DefinablePred.eq ⟨∅, empty_mem M.carrier⟩ i j
    | not _ ih => exact ih.not
    | and _ _ ih₁ ih₂ => exact ih₁.and ih₂
    | ex _ ih => exact DefinablePred.bex_const TransitiveModel.trans hHM ih
  have hAm : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  have hPm : ZFSet.sep P A ∈ M.carrier := by
    obtain ⟨ψ, τ, hτ, hψ⟩ := hrel φ
    let σ := envOfList l
    have hσ : ∀ i, σ i ∈ M.carrier := fun i ↦
      ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 (envOfList_mem_N h0N hl i))).1
    let τ' : ℕ → ZFSet.{u} := fun i ↦ if i % 2 = 0 then σ (i / 2) else τ (i / 2)
    have hdef : Definable1 M.carrier fun r ↦
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φ (envCons r σ) := by
      let reidx : ℕ → ℕ := fun i ↦
        if i = 0 then 0 else if i % 2 = 0 then 2 * i - 3 else 2 * i + 1
      refine ⟨ψ.reindex reidx, τ',
        fun i ↦ by dsimp [τ']; split_ifs <;> [exact hσ _; exact hτ _], fun ρ hρ ↦ ?_⟩
      rw [realize_reindex]
      have heq : (interleave ρ τ' ∘ reidx) = interleave (envCons (ρ 0) σ) τ :=
        funext fun i ↦ by
          dsimp only [Function.comp_apply]
          by_cases h0 : i = 0
          · subst h0
            rw [show reidx 0 = 0 from rfl, show (0 : ℕ) = 2 * 0 from rfl,
              interleave_even, interleave_even]; rfl
          · by_cases he : i % 2 = 0
            · obtain ⟨k, hk⟩ : ∃ k, i = 2 * k + 2 := ⟨i / 2 - 1, by omega⟩
              subst hk
              rw [show reidx (2 * k + 2) = 2 * (2 * k) + 1 by simp [reidx]; omega,
                interleave_odd, show 2 * k + 2 = 2 * (k + 1) by omega, interleave_even]
              simp [τ', envCons_succ]
            · obtain ⟨k, hk⟩ : ∃ k, i = 2 * k + 1 := ⟨i / 2, by omega⟩
              subst hk
              rw [show reidx (2 * k + 1) = 2 * (2 * k + 1) + 1 by simp [reidx],
                interleave_odd, interleave_odd]
              simp [τ', show (2 * k + 1) / 2 = k by omega]
      rw [heq]
      exact hψ (envCons (ρ 0) σ) fun i ↦ by cases i with | zero => exact hρ 0 | succ j => exact hσ j
    have heq : ZFSet.sep P A = ZFSet.sep (fun r ↦
        Realize { z | z ∈ heredCardLtIn M.carrier θ } φ (envCons r σ)) A :=
      ZFSet.ext fun r ↦ by simp only [ZFSet.mem_sep, and_congr_right_iff]; exact hiff r
    rw [heq]; exact sep_mem_of_definable hdef hAm
  have hPH := subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hPm (hEl.1 hAN) ZFSet.sep_subset
  exact elemSubmodel_sep_mem hEl hH (envOfList_mem_N h0N hl) hAN hPH ZFSet.sep_subset
    fun r hr ↦ by
      rw [ZFSet.mem_sep]
      exact ⟨fun ⟨_, hp⟩ ↦ (hiff r hr).mp hp, fun h ↦ ⟨hr, (hiff r hr).mpr h⟩⟩

/-- Soundness of `leafPos`/`leafNeg` for `On (zfNat n) y a` over any transitive model `W`. -/
private theorem leaf_sound_on_ff {W : Set ZFSet.{u}} [TransitiveModel W]
    {n : ℕ} {i j k y a : ZFSet.{u}}
    (hi : i ∈ zfNat.{u} n) (hj : j ∈ ZFSet.omega.{u})
    (hy : y ∈ tuples W (cantorRealsIn W) (zfNat n))
    (hon : CaptureVertices.On (zfNat n) y a) :
    (a ∈ leafPos s c n i j k → apply (apply y i) j = k) ∧
    (a ∈ leafNeg s c n i j k → apply (apply y i) j ≠ k) := by
  have hyi : apply y i ∈ cantorRealsIn W :=
    apply_mem_codomain ((mem_tuples (cantorRealsIn_mem (M := W)) (zfNat_mem_omega n)).mp hy) hi
  obtain ⟨_, hyd⟩ := mem_cantorRealsIn.mp hyi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hj
  let t := restrict (apply y i) (zfNat (m + 1))
  have ht_sub : t ⊆ apply y i := fun _ hz ↦ (mem_restrict.mp hz).1
  have ht_mem : t ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨zfNat (m + 1), zfNat_mem_omega (m + 1),
      ⟨fun z hz ↦ by
        obtain ⟨hzx, l, hl, w, rfl⟩ := mem_restrict.mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨hl, (ZFSet.pair_mem_prod.mp (hyd.1 hzx)).2⟩,
       fun l hl ↦ by
        have hlω : l ∈ ZFSet.omega.{u} :=
          let ⟨r', _, he⟩ := mem_zfNat_nat_iff.mp hl; he ▸ zfNat_mem_omega r'
        obtain ⟨w, hw, hwu⟩ := hyd.2 l hlω
        exact ⟨w, mem_restrict.mpr ⟨hw, l, hl, w, rfl⟩,
          fun w' hw' ↦ hwu w' (mem_restrict.mp hw').1⟩⟩⟩
  have ht_a := hon i hi t ht_mem ht_sub
  obtain ⟨w, hw, _⟩ := hyd.2 (zfNat m) (zfNat_mem_omega m)
  have hwt : ZFSet.pair (zfNat m) w ∈ t :=
    mem_restrict.mpr ⟨hw, zfNat m, mem_zfNat_nat_iff.mpr ⟨m, Nat.lt_succ_self m, rfl⟩, w, rfl⟩
  have hval_eq : apply t (zfNat m) = apply (apply y i) (zfNat m) :=
    (apply_eq_of_mem (isFunction_restrict (isFunction_of_isFunc hyd)) hwt).trans
      (apply_eq_of_mem (isFunction_of_isFunc hyd) hw).symm
  exact ⟨fun hp ↦ hval_eq ▸ (ZFSet.mem_sep.mp hp).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩),
    fun hn ↦ hval_eq ▸ (ZFSet.mem_sep.mp hn).2.2 t ht_a (mem_dom.mpr ⟨w, hwt⟩)⟩

set_option linter.longDeclaration false in
/-- Soundness of `CodeDecRel` in any full `M`-generic extension `W₁ = M[G₁]`
with `emb.preimage G₁ = G₀` and `p₀ ∈ G₀`. -/
private theorem codeDec_sound_W1_ff
    {S : RemapStageData s c P_tag δ} {n : ℕ}
    {C_name C_nice p₀ Hpos Hneg A q : ZFSet.{u}}
    (hCN : C_name ∈ s.middle.carrier) (hCName : IsName (S.iters 0).poset.P C_name)
    (hCnm : C_nice ∈ s.middle.carrier)
    (hHpos_m : Hpos ∈ s.middle.carrier) (hHneg_m : Hneg ∈ s.middle.carrier)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) (hp₀G : p₀ ∈ G₀)
    (hC_eq : val G₀ C_name = evalNicePair G₀ (codeBase (zfNat (0 + n))) C_nice)
    (hC_rsub : C_nice ⊆ ZFSet.prod (codeBase (zfNat (0 + n))) (S.iters 0).poset.P)
    (hDec : CodeDecRel s c δ (S.emb 0 n) (0 + n) C_nice p₀ Hpos Hneg)
    (hEv : HasEval (s.middle.extend (S.iters 0).poset hG₀).carrier
      (cantorRealsIn (s.middle.extend (S.iters 0).poset hG₀).carrier)
      (zfNat (0 + n)) (val G₀ C_name) A)
    (hroot : ∀ r ∈ (S.iters (0 + n)).poset.P,
      (S.iters (0 + n)).poset.Le r (apply (S.emb 0 n).fn p₀) →
      ((S.iters (0 + n)).poset.Le r q → ZFSet.pair ∅ r ∉ Hneg) ∧
      (¬ (S.iters (0 + n)).poset.Compat r q → ZFSet.pair ∅ r ∉ Hpos))
    (hqP : q ∈ (S.iters (0 + n)).poset.P)
    {G₁ : Set ZFSet.{u}} (hG₁ : IsGeneric (S.iters (0 + n)).poset G₁)
    (hproj : (S.emb 0 n).preimage G₁ = G₀) :
    let W₁ := (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
    let y := val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁) (iterZName S (0 + n))
    q ∈ G₁ ↔ evalCodeOn W₁ (0 + n) (val G₀ C_name) y := by
  intro W₁ y
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let W₀ := (s.middle.extend P₀ hG₀).carrier
  have hW₀W₁ : W₀ ⊆ W₁ := fun x hx ↦ by
    obtain ⟨σ, hσm, hσn, rfl⟩ := hx
    exact ⟨emb.mapName σ, emb.mapName_mem hσm, emb.isName_mapName hσn,
      (emb.val_mapName hσn).trans (by rw [hproj])⟩
  have hC_m : val G₀ C_name ∈ W₀ := ⟨C_name, hCN, hCName, rfl⟩
  have hBCm : codeBase (zfNat (0 + n)) ∈ M :=
    codeBase_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega (0 + n)))
  have hC_sub : val G₀ C_name ⊆ codeBase (zfNat (0 + n)) := hEv.1
  have hlift_tag : ∀ {u}, u ∈ val G₀ C_name →
      ∃ p ∈ G₀, P₀.Le p p₀ ∧ ForcesInNice P₀ C_nice p u := fun hu ↦ by
    obtain ⟨p₁, hp₁G, hF₁⟩ :=
      (mem_evalNicePair_iff_forcesInNice hG₀ hBCm hCnm hC_rsub (hC_sub hu)).mp (hC_eq ▸ hu)
    obtain ⟨p, hpG, hpp₁, hpp₀⟩ := hG₀.directed hp₁G hp₀G
    exact ⟨p, hpG, hpp₀, hF₁.mono (hG₀.subset hpG) hpp₁⟩
  have hproj_mem : ∀ {p}, p ∈ G₀ → apply emb.fn p ∈ G₁ := fun hp ↦
    (hproj.symm ▸ hp : _ ∈ emb.preimage G₁).2
  have hp₀_G1 : apply emb.fn p₀ ∈ G₁ := hproj_mem hp₀G
  have hy_tup : y ∈ tuples W₁ (cantorRealsIn W₁) (zfNat (0 + n)) := by
    have ⟨hH₁, hW₁⟩ := Tools.ro_generic_of hG₁
    have hz := iterZName_mem_tuples S (0 + n) hH₁
    have hcast : ∀ {U₁ U₂ : Set ZFSet.{u}} [TransitiveModel U₁] [TransitiveModel U₂]
        {z : ZFSet.{u}}, U₁ = U₂ →
        z ∈ tuples U₁ (cantorRealsIn U₁) (zfNat (0 + n)) →
        z ∈ tuples U₂ (cantorRealsIn U₂) (zfNat (0 + n)) := by rintro _ _ _ _ _ rfl; exact id
    exact hcast hW₁ hz
  have hy_on : ∀ a ∈ (extraZeroLift s c (0 + n)).P,
      a ∈ (baseEmbedIter S (0 + n)).preimage G₁ → CaptureVertices.On (zfNat (0 + n)) y a := by
    intro a _ haG i hi
    have hGb := generic_down_ground ((baseEmbedIter S (0 + n)).preimage_isGeneric hG₁)
    have hv : y = val ((baseEmbedIter S (0 + n)).preimage G₁) (sacksTupleName c (0 + n)) :=
      val_iterZName S (0 + n) hG₁
    rw [hv, apply_val_sacksTupleName c hGb hi]
    exact inTreeBody_of_generic c hGb hi haG
  have hbase_mem : ∀ {a u}, a ∈ (extraZeroLift s c (0 + n)).P → u ∈ s.base.pool δ →
      ZFSet.pair a u ∈ G₁ → a ∈ (baseEmbedIter S (0 + n)).preimage G₁ := fun {a u} ha hu hwG ↦
    ⟨ha, by
      rw [apply_baseEmbedIter S (0 + n) ha]
      exact hG₁.upward hwG (ZFSet.pair_mem_prod.mpr ⟨ha, mem_pool.mpr (s.base.empty_valid δ)⟩)
        ((S.iters (0 + n)).le_iff.mpr ⟨ha, hu, ha, mem_pool.mpr (s.base.empty_valid δ),
          (extraZeroLift s c (0 + n)).le_refl a ha,
          (S.iters (0 + n)).extends_of_subset ha (mem_pool.mp hu) (s.base.empty_valid δ)
            fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩)⟩
  obtain ⟨A₁, _, hEv₁⟩ := hasEval_cantor_lift hW₀W₁ hC_m hEv
  have hEv₁_keep := hEv₁
  obtain ⟨_, _, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, _⟩ := hEv₁
  have hmain : ∀ β, ∀ nd ∈ dom E, apply rk' nd = β →
      (∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos ∨ ZFSet.pair nd r ∈ Hneg) →
      (y ∈ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hpos) ∧
      (y ∉ apply E nd ↔ ∃ r ∈ G₁, ZFSet.pair nd r ∈ Hneg) := by
    intro β; induction β using ZFSet.inductionOn with
    | h β ih =>
      intro nd hnd hβ ⟨r_h, hr_hG, hr_h⟩
      have hsf : nd ∈ finSeqs ZFSet.omega.{u} := by
        rcases hce.node nd hnd with ⟨_, _, _, _, _, _, hc, _⟩ | ⟨hc, _, _, _⟩ | ⟨hc, _, _⟩ <;>
          exact (ZFSet.pair_mem_prod.mp (hC_sub hc)).1
      rcases hce.node nd hnd with ⟨i, hi, j, hj, k, hk, hc, hEs⟩ |
        ⟨hc, hch, hrk, hEs⟩ | ⟨hc, hch, hEs⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        have hcyl : y ∈ apply E nd ↔ apply (apply y i) j = k := by
          rw [hEs, cylSet, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwp' := hDec.pos_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inl hwp')).1 hwp'
          exact hcyl.mpr ((leaf_sound_on_ff hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).1 ha_l)
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          obtain ⟨a, ha, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hG₁.subset hwG)
          have hwn' := hDec.neg_down nd r _ hrH (hG₁.subset hwG) hwr
          have ha_l := (hDec.leaf nd hsf i hi j hj k hk p (hG₀.subset hpG) hFp
            a ha u hu (hG₁.subset hwG) hwp (Or.inr hwn')).2 hwn'
          exact (leaf_sound_on_ff hi hj hy_tup
            (hy_on a ha (hbase_mem ha hu hwG))).2 ha_l (hcyl.mp hm)
        exact ⟨⟨fun hm ↦ hr_h.elim (fun h ↦ ⟨r_h, hr_hG, h⟩)
            (fun h ↦ (hneg_i r_h hr_hG h hm).elim), fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
      · obtain ⟨p, hpG, _, hFp⟩ := hlift_tag hc
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hch_dec : ∃ r ∈ G₁, ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hpos ∨
            ZFSet.pair (snocSeq nd (zfNat 0)) r ∈ Hneg :=
          hr_h.elim
            (fun h ↦ ⟨w₀, hw₀G, Or.inr
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1
                (hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
            (fun h ↦ ⟨w₀, hw₀G, Or.inl
              ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).2.1
                (hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h))⟩)
        obtain ⟨ihp, ihn⟩ := ih _ (hβ ▸ hrk) _ hch rfl hch_dec
        have hcmp : y ∈ apply E nd ↔ y ∉ apply E (snocSeq nd (zfNat 0)) := by
          rw [hEs, mem_neg]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩,
          ⟨fun hnm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ ?_⟩⟩
        · obtain ⟨r, hrG, hrN⟩ := ihn.mp (hcmp.mp hm)
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).1
            (hDec.neg_down _ r w hrN (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact hcmp.mpr (ihn.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).1
              (hDec.pos_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
        · obtain ⟨r, hrG, hrP⟩ := ihp.mp (not_not.mp (hcmp.not.mp hnm))
          obtain ⟨w, hwG, hwr, hww₀⟩ := hG₁.directed hrG hw₀G
          exact ⟨w, hwG, ((hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG)
              (hww₀.trans hw₀p)).2.2
            (hr_h.imp
              (fun h ↦ hDec.pos_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h))
              (fun h ↦ hDec.neg_down nd r_h w h (hG₁.subset hwG) (hww₀.trans hw₀h)))).2
            (hDec.pos_down _ r w hrP (hG₁.subset hwG) hwr)⟩
        · obtain ⟨w, hwG, hwr, hwp⟩ := hG₁.directed hrG (hproj_mem hpG)
          exact fun hm ↦ hcmp.mp hm (ihp.mpr ⟨w, hwG,
            (hDec.compl nd hsf p (hG₀.subset hpG) hFp w (hG₁.subset hwG) hwp).2.1
              (hDec.neg_down nd r w hrH (hG₁.subset hwG) hwr)⟩)
      · obtain ⟨p, hpG, hpp₀, hFp⟩ := hlift_tag hc
        have hu_iff : y ∈ apply E nd ↔ ∃ k ∈ ZFSet.omega.{u}, y ∈ apply E (snocSeq nd k) := by
          rw [hEs, ZFSet.mem_sep]; exact ⟨And.right, fun h ↦ ⟨hy_tup, h⟩⟩
        have hndm : nd ∈ M := TransitiveModel.trans (finSeqs_mem_of_mem omega_mem) hsf
        have hpos_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hpos → y ∈ apply E nd := fun r hrG hrH ↦ by
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hpos_w := hDec.pos_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          let Dw := ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair (snocSeq nd k) q' ∈ Hpos) Pₙ.P
          have hDw_den : Pₙ.IsDense Dw := fun q' hq' ↦ by
            by_cases hc' : Pₙ.Compat q' w₀
            · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
              obtain ⟨r₁, hr₁, hr₁w₁, k, hk, hr₁H⟩ :=
                (hDec.union nd hsf p (hG₀.subset hpG) hFp w₀ (hG₁.subset hw₀G) hw₀p).1 hpos_w
                  w₁ hw₁ hw₁w₀
              exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr ⟨k, hk, hr₁H⟩⟩, hr₁w₁.trans hw₁q'⟩
            · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
          have hDw_m : Dw ∈ M := sep_mem_of_definable (by
            have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
            have _ : Hpos ∈ M := hHpos_m
            have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
            have _ : ZFSet.omega.{u} ∈ M := omega_mem
            have hdom_d : Definable1 M fun x ↦ x = dom nd := by
              have hd : Definable1 M fun x ↦ ∀ i ∈ M, i ∈ x ↔ ∃ y' ∈ M, ZFSet.pair i y' ∈ nd := by
                zfdef
              exact hd.of_iff fun ρ hρ ↦ by
                dsimp only; rw [internal_ext (hρ 0) (dom_mem hndm)]
                exact forall₂_congr fun i _ ↦ iff_congr Iff.rfl (by
                  rw [mem_dom]; exact exists_congr fun y' ↦
                    ⟨fun ⟨_, h⟩ ↦ h, fun h ↦
                      ⟨TransitiveModel.trans (ran_mem hndm) (mem_ran.mpr ⟨i, h⟩), h⟩⟩)
            have hsn_d : Definable2 M fun a' b ↦ a' = snocSeq nd b := by
              have hd : Definable2 M fun a' b ↦
                  ∃ d ∈ M, d = dom nd ∧ ∀ z ∈ M, z ∈ a' ↔ z = ZFSet.pair d b ∨ z ∈ nd := by
                zfdef [hdom_d]
              exact hd.of_iff fun ρ hρ ↦ by
                constructor
                · rintro ⟨d, _, rfl, hall⟩; exact ZFSet.ext fun z ↦ by
                    by_cases hz : z ∈ M
                    · exact (hall z hz).trans ZFSet.mem_insert_iff.symm
                    · exact ⟨fun h ↦ (hz (TransitiveModel.trans (hρ 0) h)).elim,
                        fun h ↦ (hz (TransitiveModel.trans (snocSeq_mem hndm (hρ 1)) h)).elim⟩
                · intro he
                  exact ⟨dom nd, dom_mem hndm, rfl, fun z _ ↦ by
                    rw [he]; exact ZFSet.mem_insert_iff⟩
            have hd : Definable1 M fun q' ↦
                ¬ (∃ z ∈ Pₙ.P, ZFSet.pair z q' ∈ Pₙ.le ∧ ZFSet.pair z w₀ ∈ Pₙ.le) ∨
                ∃ k ∈ ZFSet.omega.{u}, ∃ sk ∈ M, sk = snocSeq nd k ∧
                  ZFSet.pair sk q' ∈ Hpos := by zfdef [hsn_d]
            exact hd.of_iff fun ρ _ ↦ or_congr Iff.rfl
              (exists_congr fun k ↦ and_congr_right fun hk ↦
                ⟨fun ⟨_, _, he, hm⟩ ↦ he ▸ hm,
                 fun hm ↦ ⟨_, snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk),
                   rfl, hm⟩⟩)) Pₙ.P_mem
          obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense Dw hDw_m hDw_den
          rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | ⟨k, hk, hr₁H⟩
          · obtain ⟨z, hzG, hzq', hzw₀⟩ := hG₁.directed hq'G hw₀G
            exact (hnc ⟨z, hG₁.subset hzG, hzq', hzw₀⟩).elim
          · obtain ⟨hck, hrk⟩ := hch k hk
            obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨q', hq'G, Or.inl hr₁H⟩
            exact hu_iff.mpr ⟨k, hk, ihp.mpr ⟨q', hq'G, hr₁H⟩⟩
        have hDk_hit : ∀ {w₀ k}, w₀ ∈ G₁ → Pₙ.Le w₀ (apply emb.fn p) →
            (ZFSet.pair nd w₀ ∈ Hpos ∨ ZFSet.pair nd w₀ ∈ Hneg) → k ∈ ZFSet.omega.{u} →
            ∃ w ∈ G₁, Pₙ.Le w w₀ ∧
              (ZFSet.pair (snocSeq nd k) w ∈ Hpos ∨ ZFSet.pair (snocSeq nd k) w ∈ Hneg) :=
          fun {w₀ k} hw₀G hw₀p hor₀ hk ↦ by
            have hDk_den : Pₙ.IsDense (ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P) := fun q' hq' ↦ by
              by_cases hc' : Pₙ.Compat q' w₀
              · obtain ⟨w₁, hw₁, hw₁q', hw₁w₀⟩ := hc'
                obtain ⟨r₁, hr₁, hr₁w₁, hor⟩ :=
                  hDec.dense_union_child nd hsf w₀ (hG₁.subset hw₀G) hor₀ k hk
                    p (hG₀.subset hpG) hpp₀ hw₀p hFp w₁ hw₁ hw₁w₀
                exact ⟨r₁, ZFSet.mem_sep.mpr ⟨hr₁, Or.inr hor⟩, hr₁w₁.trans hw₁q'⟩
              · exact ⟨q', ZFSet.mem_sep.mpr ⟨hq', Or.inl hc'⟩, Pₙ.le_refl q' hq'⟩
            have hDk_m : ZFSet.sep (fun q' ↦ ¬ Pₙ.Compat q' w₀ ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hpos ∨
                ZFSet.pair (snocSeq nd k) q' ∈ Hneg) Pₙ.P ∈ M :=
              sep_mem_of_definable (by
                have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
                have _ : Hpos ∈ M := hHpos_m; have _ : Hneg ∈ M := hHneg_m
                have _ : w₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hw₀G)
                have _ : snocSeq nd k ∈ M :=
                  snocSeq_mem hndm (TransitiveModel.trans (M := M) omega_mem hk)
                unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
            obtain ⟨q', hq'G, hq'D⟩ := hG₁.meets_dense _ hDk_m hDk_den
            obtain ⟨w, hwG, hww₀, hwq'⟩ := hG₁.directed hw₀G hq'G
            refine ⟨w, hwG, hww₀, ?_⟩
            rcases (ZFSet.mem_sep.mp hq'D).2 with hnc | h | h
            · exact (hnc ⟨w, hG₁.subset hwG, hwq', hww₀⟩).elim
            · exact Or.inl (hDec.pos_down _ q' w h (hG₁.subset hwG) hwq')
            · exact Or.inr (hDec.neg_down _ q' w h (hG₁.subset hwG) hwq')
        have hneg_i : ∀ r ∈ G₁, ZFSet.pair nd r ∈ Hneg → y ∉ apply E nd := fun r hrG hrH hm ↦ by
          obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
          obtain ⟨w₀, hw₀G, hw₀r, hw₀p⟩ := hG₁.directed hrG (hproj_mem hpG)
          have hneg_w := hDec.neg_down nd r w₀ hrH (hG₁.subset hw₀G) hw₀r
          obtain ⟨w, hwG, hww₀, hdec_k⟩ := hDk_hit hw₀G hw₀p (Or.inr hneg_w) hk
          have hck_neg : ZFSet.pair (snocSeq nd k) w ∈ Hneg :=
            hdec_k.resolve_left ((hDec.union nd hsf p (hG₀.subset hpG) hFp w₀
              (hG₁.subset hw₀G) hw₀p).2.2 hneg_w k hk w (hG₁.subset hwG) hww₀)
          obtain ⟨hck, hrk⟩ := hch k hk
          obtain ⟨_, ihn⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, Or.inr hck_neg⟩
          exact ihn.mpr ⟨w, hwG, hck_neg⟩ hyk
        refine ⟨⟨fun hm ↦ ?_, fun ⟨r, hrG, hrH⟩ ↦ hpos_i r hrG hrH⟩,
          ⟨fun hnm ↦ hr_h.elim (fun h ↦ (hnm (hpos_i r_h hr_hG h)).elim)
            (fun h ↦ ⟨r_h, hr_hG, h⟩), fun ⟨r, hrG, hrH⟩ ↦ hneg_i r hrG hrH⟩⟩
        obtain ⟨k, hk, hyk⟩ := hu_iff.mp hm
        obtain ⟨w₀, hw₀G, hw₀h, hw₀p⟩ := hG₁.directed hr_hG (hproj_mem hpG)
        have hor₀ := hr_h.imp
          (fun h ↦ hDec.pos_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
          (fun h ↦ hDec.neg_down nd r_h w₀ h (hG₁.subset hw₀G) hw₀h)
        obtain ⟨w, hwG, hww₀, hdec_k⟩ := hDk_hit hw₀G hw₀p hor₀ hk
        obtain ⟨hck, hrk⟩ := hch k hk
        obtain ⟨ihp, _⟩ := ih _ (hβ ▸ hrk) _ hck rfl ⟨w, hwG, hdec_k⟩
        obtain ⟨r₁, hr₁G, hr₁H⟩ := ihp.mp hyk
        obtain ⟨z, hzG, hzw, hzr₁⟩ := hG₁.directed hwG hr₁G
        have hor_z := hor₀.imp
          (fun h ↦ hDec.pos_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
          (fun h ↦ hDec.neg_down nd w₀ z h (hG₁.subset hzG) (hzw.trans hww₀))
        exact ⟨z, hzG, (hDec.union nd hsf p (hG₀.subset hpG) hFp z (hG₁.subset hzG)
          ((hzw.trans hww₀).trans hw₀p)).2.1 hor_z
          ⟨k, hk, hDec.pos_down _ r₁ z hr₁H (hG₁.subset hzG) hzr₁⟩⟩
  have hDr_den : Pₙ.IsDense (ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P) := fun r hr ↦ by
    by_cases hc' : Pₙ.Compat r (apply emb.fn p₀)
    · obtain ⟨w, hw, hwr, hwp⟩ := hc'
      obtain ⟨w', hw', hw'w, hor⟩ := hDec.dense_root w hw hwp
      exact ⟨w', ZFSet.mem_sep.mpr ⟨hw', Or.inr hor⟩, hw'w.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, Or.inl hc'⟩, Pₙ.le_refl r hr⟩
  have hDr_m : ZFSet.sep (fun r ↦ ¬ Pₙ.Compat r (apply emb.fn p₀) ∨
      ZFSet.pair ∅ r ∈ Hpos ∨ ZFSet.pair ∅ r ∈ Hneg) Pₙ.P ∈ M :=
    sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : apply emb.fn p₀ ∈ M := TransitiveModel.trans Pₙ.P_mem (hG₁.subset hp₀_G1)
      have _ : (∅ : ZFSet.{u}) ∈ M := empty_mem M
      have _ := hHpos_m; have _ := hHneg_m
      unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
  obtain ⟨r₀, hr₀G, hr₀D⟩ := hG₁.meets_dense _ hDr_m hDr_den
  have hdec0 : ZFSet.pair ∅ r₀ ∈ Hpos ∨ ZFSet.pair ∅ r₀ ∈ Hneg := by
    rcases (ZFSet.mem_sep.mp hr₀D).2 with hnc | hor
    · obtain ⟨z, hzG, hzr₀, hzp₀⟩ := hG₁.directed hr₀G hp₀_G1
      exact (hnc ⟨z, hG₁.subset hzG, hzr₀, hzp₀⟩).elim
    · exact hor
  obtain ⟨hpos0, hneg0⟩ := hmain (apply rk' ∅) ∅ hdom0 rfl ⟨r₀, hr₀G, hdec0⟩
  have hev_iff : evalCodeOn W₁ (0 + n) (val G₀ C_name) y ↔ y ∈ apply E ∅ := by
    have hE0 : HasEval W₁ (cantorRealsIn W₁) (zfNat (0 + n)) (val G₀ C_name) (apply E ∅) :=
      ⟨hC_sub, hEv₁_keep.2.1, E, hEm₁, α', hα'₁, rk', hrk'₁, hce, hdom0, rfl⟩
    refine ⟨fun ⟨B, _, hB, hyB⟩ ↦
      (hasEval_mem_iff (fun _ h ↦ h) (cantorRealsIn_mem (M := W₁))
        (zfNat_mem_omega (0 + n)) hE0 hB y hy_tup).mpr hyB,
      fun hm ↦ ⟨apply E ∅, apply_mem hEm₁ (empty_mem W₁), hE0, hm⟩⟩
  rw [hev_iff]
  constructor
  · intro hqG
    obtain ⟨w, hwG, hwq, hwp⟩ := hG₁.directed hqG hp₀_G1
    by_contra hny
    obtain ⟨r, hrG, hrH⟩ := hneg0.mp hny
    obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
    exact (hroot z (hG₁.subset hzG) (hzw.trans hwp)).1 (hzw.trans hwq)
      (hDec.neg_down ∅ r z hrH (hG₁.subset hzG) hzr)
  · intro hyE
    obtain ⟨r, hrG, hrH⟩ := hpos0.mp hyE
    by_contra hnq
    let Dq := ZFSet.sep (fun w ↦ Pₙ.Le w q ∨ ¬ Pₙ.Compat w q) Pₙ.P
    have hDq_m : Dq ∈ M := sep_mem_of_definable (by
      have _ := Pₙ.P_mem; have _ := Pₙ.le_mem
      have _ : q ∈ M := TransitiveModel.trans Pₙ.P_mem hqP
      unfold ForcingPoset.Compat ForcingPoset.Le; zfdef) Pₙ.P_mem
    obtain ⟨w, hwG, hwD⟩ := hG₁.meets_dense Dq hDq_m fun w hw ↦ by
      by_cases hc' : Pₙ.Compat w q
      · obtain ⟨z, hz, hzw, hzq⟩ := hc'
        exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, Or.inl hzq⟩, hzw⟩
      · exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, Or.inr hc'⟩, Pₙ.le_refl w hw⟩
    rcases (ZFSet.mem_sep.mp hwD).2 with hwq | hnc
    · exact hnq (hG₁.upward hwG hqP hwq)
    · obtain ⟨z, hzG, hzw, hzr⟩ := hG₁.directed hwG hrG
      obtain ⟨z', hz'G, hz'z, hz'p⟩ := hG₁.directed hzG hp₀_G1
      have hnc' : ¬ Pₙ.Compat z' q := fun ⟨u, hu, huz', huq⟩ ↦
        hnc ⟨u, hu, huz'.trans (hz'z.trans hzw), huq⟩
      exact (hroot z' (hG₁.subset hz'G) hz'p).2 hnc'
        (hDec.pos_down ∅ r z' hrH (hG₁.subset hz'G) (hz'z.trans hzr))

set_option maxHeartbeats 400000 in
-- Reflecting the `HThetaFormula` defining `G_name` over `H_θ` uses extra heartbeats.
/-- Version of `read_countable_set_name` quantified uniformly over every `M`-generic `G₀`
on `(S.iters 0).poset` (only the `G₁`-soundness conjunct is needed for Case 2). -/
theorem read_countable_set_name_all
    {S : RemapStageData s c P_tag δ}
    {params : ZFSet.{u}} {gm : GoodCutModel s θ} (mp : ModelParams S params gm)
    (R : TowerRO S)
    (h1_0N : (S.iters 0).poset.one ∈ gm.middleSubmodel)
    (h0N : (∅ : ZFSet.{u}) ∈ gm.middleSubmodel)
    {n : ℕ} (hn : 0 < n) (hEmb0N : (S.emb 0 n).fn ∈ gm.middleSubmodel)
    {B : ZFSet.{u}} (hBN : B ∈ gm.middleSubmodel)
    (hBsub : B ⊆ (S.iters (0 + n)).poset.P) (hBcnt : IsCountableIn s.middle.carrier B) :
    ∃ G_name ∈ gm.middleSubmodel, IsName (S.iters 0).poset.P G_name ∧
      ∀ G₀, ∀ hG₀ : IsGeneric (S.iters 0).poset G₀,
        let W₀ := (s.middle.extend (S.iters 0).poset hG₀).carrier
        ∀ q ∈ B,
          let Cq := ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name) (codeBase (zfNat (0 + n)))
          Cq ∈ W₀ ∧
          (∃ A ∈ W₀, HasEval W₀ (cantorRealsIn W₀) (zfNat (0 + n)) Cq A) ∧
          (∀ G₁, ∀ hG₁ : IsGeneric (S.iters (0 + n)).poset G₁,
            (S.emb 0 n).preimage G₁ = G₀ →
            (q ∈ G₁ ↔ evalCodeOn (s.middle.extend (S.iters (0 + n)).poset hG₁).carrier
              (0 + n) Cq
              (val (CaptureTheta.roFilter (S.iters (0 + n)).poset G₁)
                (iterZName S (0 + n))))) := by
  let M := s.middle.carrier
  let P₀ := (S.iters 0).poset
  let Pₙ := (S.iters (0 + n)).poset
  let emb := S.emb 0 n
  let N := gm.middleSubmodel
  have hθM := s.ground_sub gm.theta_mem
  have hθReg := mp.theta_reg_M
  have h1θ := mp.aleph1_lt_theta
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  have hEl := mp.elem.2.2
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hP₀N := mp.iterP_mem 0
  have hL₀N := mp.iterLe_mem 0
  have hωN : ZFSet.omega.{u} ∈ N := elemSubmodel_omega_mem hθM hθReg hωθ hEl ⟨∅, h0N⟩
  have hcbN : codeBase (zfNat (0 + n)) ∈ N := codeBase_mem_N hθM hθReg hωθ hEl hωN (0 + n)
  have hBsubN : B ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hBN hBcnt
  obtain ⟨Φ, hΦN, hΦfn, _, hΦspec⟩ :=
    exists_goodCodeDec_map_in_N mp R h1_0N h0N hn hEmb0N hBN hBsub hBcnt
  let cb := codeBase (zfNat (0 + n))
  let domN := ZFSet.prod B cb
  let P_pred : ZFSet.{u} → Prop := fun z ↦
    ∃ q ∈ B, ∃ u ∈ cb, ∃ r ∈ P₀.P, z = ZFSet.pair (check P₀.one (ZFSet.pair q u)) r ∧
      ∃ A ∈ heredCardLtIn M θ, ∃ g ∈ heredCardLtIn M θ,
        ZFSet.pair q (ZFSet.pair A g) ∈ Φ ∧
        ∃ p₀ ∈ A, P₀.Le r p₀ ∧
          ∃ C ∈ heredCardLtIn M θ, ∃ rk ∈ heredCardLtIn M θ,
          ∃ Hp ∈ heredCardLtIn M θ, ∃ Hn ∈ heredCardLtIn M θ,
            ZFSet.pair p₀ (ZFSet.pair (ZFSet.pair C rk) (ZFSet.pair Hp Hn)) ∈ g ∧
            ∃ r' ∈ P₀.P, P₀.Le r r' ∧ ZFSet.pair u r' ∈ C
  let U_sup := ZFSet.prod (ZFSet.sep (fun ck ↦ ∃ d ∈ domN, ck = check P₀.one d)
    (heredCardLtIn M θ)) P₀.P
  let G_name := ZFSet.sep P_pred U_sup
  have hG_sup_sub : ∀ q ∈ B, ∀ u ∈ cb, ∀ r ∈ P₀.P,
      ZFSet.pair (check P₀.one (ZFSet.pair q u)) r ∈ U_sup := fun q hq u hu r hr ↦
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sep.mpr
      ⟨check_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 h1_0N)
          (pair_mem_heredCardLtIn hθM hθReg hωθ (hH _ (hEl.1 hBN) hq) (hH _ (hEl.1 hcbN) hu)),
       ZFSet.pair q u, ZFSet.pair_mem_prod.mpr ⟨hq, hu⟩, rfl⟩, hr⟩
  have hGname_N : G_name ∈ N := by
    have hdomN : domN ∈ N := elemSubmodel_prod_ff hθM hθReg hωθ hEl hBN hcbN
    have hckN := elemSubmodel_checkImg_ff hθM hθReg hωθ hEl h1_0N hdomN
    have hUsupN := elemSubmodel_prod_ff hθM hθReg hωθ hEl hckN hP₀N
    have hfm : HThetaFormula M θ fun ρ ↦
        ∃ q ∈ ρ 1, ∃ u ∈ ρ 2, ∃ r ∈ ρ 3,
          ρ 0 = ZFSet.pair (check (ρ 5) (ZFSet.pair q u)) r ∧
          ∃ A ∈ heredCardLtIn M θ, ∃ g ∈ heredCardLtIn M θ,
            ZFSet.pair q (ZFSet.pair A g) ∈ ρ 6 ∧
            ∃ p₀ ∈ A, ZFSet.pair r p₀ ∈ ρ 4 ∧
              ∃ C ∈ heredCardLtIn M θ, ∃ rk ∈ heredCardLtIn M θ,
              ∃ Hp ∈ heredCardLtIn M θ, ∃ Hn ∈ heredCardLtIn M θ,
                ZFSet.pair p₀ (ZFSet.pair (ZFSet.pair C rk) (ZFSet.pair Hp Hn)) ∈ g ∧
                ∃ r' ∈ ρ 3, ZFSet.pair r r' ∈ ρ 4 ∧ ZFSet.pair u r' ∈ C :=
      htheta_bex_ff hθM hθReg (HThetaTerm.var 1)
        (htheta_bex_ff hθM hθReg (HThetaTerm.var 3)
          (htheta_bex_ff hθM hθReg (HThetaTerm.var 5)
            ((HThetaFormula.eq (HThetaTerm.var 3)
                (HThetaTerm.pair hθM hθReg hωθ
                  (HThetaTerm.check hθM hθReg hωθ (HThetaTerm.var 8)
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 2) (HThetaTerm.var 1)))
                  (HThetaTerm.var 0))).and
              (HThetaFormula.ex (HThetaFormula.ex
                ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 4)
                    (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0))
                    (HThetaTerm.var 11)).and
                  (htheta_bex_ff hθM hθReg (HThetaTerm.var 1)
                    ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 0)
                        (HThetaTerm.var 10)).and
                      (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex (HThetaFormula.ex
                        ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 4)
                            (HThetaTerm.pair hθM hθReg hωθ
                              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 3) (HThetaTerm.var 2))
                              (HThetaTerm.pair hθM hθReg hωθ (HThetaTerm.var 1) (HThetaTerm.var 0)))
                            (HThetaTerm.var 5)).and
                          (htheta_bex_ff hθM hθReg (HThetaTerm.var 13)
                            ((htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 8) (HThetaTerm.var 0)
                                (HThetaTerm.var 15)).and
                              (htheta_pair_mem_ff hθM hθReg hωθ (HThetaTerm.var 9)
                                (HThetaTerm.var 0) (HThetaTerm.var 4)))))))))))))))))
    obtain ⟨φ, hφ⟩ := hfm
    let l : List ZFSet.{u} := [B, cb, P₀.P, P₀.le, P₀.one, Φ]
    have hl : ∀ x ∈ l, x ∈ N := by
      intro x hx; simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption
    exact sep_mem_N_of_realize_ff hθM hθReg hEl h0N hUsupN hl (φ := φ) fun z hz ↦
      (by simp only [P_pred, ForcingPoset.Le, l, envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ] : _ ↔ _).trans
        (hφ _ fun i ↦ by cases i with
          | zero => exact hH _ (hEl.1 hUsupN) hz
          | succ j => exact hEl.1 (envOfList_mem_N h0N hl j)).symm
  have hGname_is : IsName P₀.P G_name := by
    rw [IsName]; intro z hz
    obtain ⟨_, q, _, u, _, r, hr, rfl, _⟩ := ZFSet.mem_sep.mp hz
    exact ⟨⟨check P₀.one (ZFSet.pair q u), mem_dom.mpr ⟨r, hz⟩⟩, r, hr, rfl,
      isName_check P₀.one_mem_P _⟩
  refine ⟨G_name, hGname_N, hGname_is, fun G₀ hG₀ q hqB ↦ ?_⟩
  obtain ⟨A_q, g_q, hqΦ, hAq_mac, hgf, _, hgw⟩ := hΦspec q hqB
  have hqN : q ∈ N := hBsubN hqB
  have hqP : q ∈ Pₙ.P := hBsub hqB
  have hpr_eq : ZFSet.pair A_q g_q = apply Φ q := (apply_eq_of_mem hΦfn hqΦ).symm
  have hpr_N : ZFSet.pair A_q g_q ∈ N := hpr_eq ▸ elemSubmodel_apply_ff hθM hθReg hEl hΦN hqN
  have ⟨hAq_N, hgq_N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hpr_N
  have hAq_cnt : IsCountableIn M A_q :=
    S.cccs 0 A_q ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAq_N)).1 hAq_mac.1
  have hAq_subN : A_q ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hAq_N hAq_cnt
  have hden : P₀.IsDense (ZFSet.sep (fun p ↦ ∃ a ∈ A_q, P₀.Le p a) P₀.P) := fun p hp ↦ by
    obtain ⟨a, ha, z, hz, hzp, hza⟩ := hAq_mac.2 p hp
    exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, a, ha, hza⟩, hzp⟩
  have hD_m : ZFSet.sep (fun p ↦ ∃ a ∈ A_q, P₀.Le p a) P₀.P ∈ M :=
    sep_mem_of_definable (by
      have _ := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAq_N)).1
      have _ := P₀.le_mem
      unfold ForcingPoset.Le; zfdef) P₀.P_mem
  obtain ⟨z, hzG, hzD⟩ := hG₀.meets_dense _ hD_m hden
  obtain ⟨p₀, hp₀A, hzp₀⟩ := (ZFSet.mem_sep.mp hzD).2
  have hp₀G : p₀ ∈ G₀ := hG₀.upward hzG (hAq_mac.1.1 hp₀A) hzp₀
  have hp₀N : p₀ ∈ N := hAq_subN hp₀A
  obtain ⟨C_nice, rk_nice, Hpos, Hneg, hp₀g, hGood⟩ := hgw p₀ hp₀A
  have hw_N : ZFSet.pair (ZFSet.pair C_nice rk_nice) (ZFSet.pair Hpos Hneg) ∈ N :=
    (apply_eq_of_mem hgf hp₀g) ▸ elemSubmodel_apply_ff hθM hθReg hEl hgq_N hp₀N
  have ⟨hw1N, hw2N⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hw_N
  have ⟨hCN, hrkN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hw1N
  have ⟨hHpN, hHnN⟩ := elemSubmodel_pair_proj_mem hθM hθReg hEl hw2N
  have hCq_eq : ZFSet.sep (fun u ↦ ZFSet.pair q u ∈ val G₀ G_name) cb =
      evalNicePair G₀ cb C_nice := by
    refine ZFSet.ext fun u ↦ ?_
    simp only [ZFSet.mem_sep, evalNicePair]
    refine and_congr_right fun hu ↦ ?_
    constructor
    · intro hmem
      obtain ⟨σ, r, hpair, hrG, he⟩ := Forcing.mem_val.mp hmem
      obtain ⟨_, q', _, u', _, r'', hr'', hez, A', _, g', _, hqΦ', p₀', hp₀'A, hrp₀',
        C', _, rk', _, Hp', _, Hn', _, hp₀'g', r', hr'P, hrr', hur'⟩ := ZFSet.mem_sep.mp hpair
      obtain ⟨hσe, rfl⟩ := ZFSet.pair_inj.mp hez
      subst hσe
      rw [val_check hG₀.one_mem] at he
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hpr1, hpr2⟩ := ZFSet.pair_inj.mp (hΦfn.2 q' _ _ hqΦ' hqΦ)
      subst hpr1; subst hpr2
      have hp₀eq : p₀' = p₀ := by
        by_contra hne
        have hp₀'G := hG₀.upward hrG (hAq_mac.1.1 hp₀'A) hrp₀'
        exact hAq_mac.1.2 p₀' hp₀'A p₀ hp₀A hne (hG₀.compat hp₀'G hp₀G)
      subst hp₀eq
      have hgw_e := ZFSet.pair_inj.mp (hgf.2 p₀' _ _ hp₀'g' hp₀g)
      have hCe := (ZFSet.pair_inj.mp hgw_e.1).1
      subst hCe
      exact ⟨r', hG₀.upward hrG hr'P hrr', hur'⟩
    · rintro ⟨r', hr'G, hur'⟩
      obtain ⟨r, hrG, hrp₀, hrr'⟩ := hG₀.directed hp₀G hr'G
      have hrP := hG₀.subset hrG
      have hr'P := hG₀.subset hr'G
      refine Forcing.mem_val.mpr ⟨check P₀.one (ZFSet.pair q u), r,
        ZFSet.mem_sep.mpr ⟨hG_sup_sub q hqB u hu r hrP, q, hqB, u, hu, r, hrP, rfl,
          A_q, hEl.1 hAq_N, g_q, hEl.1 hgq_N, hqΦ, p₀, hp₀A, hrp₀,
          C_nice, hEl.1 hCN, rk_nice, hEl.1 hrkN, Hpos, hEl.1 hHpN, Hneg, hEl.1 hHnN, hp₀g,
          r', hr'P, hrr', hur'⟩,
        hrG, val_check hG₀.one_mem _⟩
  rw [hCq_eq]
  have hCnm : C_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCN)).1
  have hrknm : rk_nice ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hrkN)).1
  have hHpm : Hpos ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHpN)).1
  have hHnm : Hneg ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hHnN)).1
  let C_name := nameOfNice P₀.one cb P₀.P C_nice
  have hCname_N : C_name ∈ N := nameOfNice_mem_N hθM hθReg hωθ hEl h1_0N hcbN hP₀N hCN
  have hCname_M : C_name ∈ M := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hCname_N)).1
  have hCname_is : IsName P₀.P C_name := isName_nameOfNice P₀.one_mem_P
  have hC_val : val G₀ C_name = evalNicePair G₀ cb C_nice := val_nameOfNice hG₀ hGood.1.2.1
  obtain ⟨A, hAm, hEv⟩ := hasEval_of_isCodeRankNice hG₀ hp₀G hCnm hrknm hGood.1
  exact ⟨hC_val ▸ ⟨C_name, hCname_M, hCname_is, rfl⟩, ⟨A, hAm, hEv⟩,
    fun G₁ hG₁ hproj ↦ hC_val ▸ codeDec_sound_W1_ff hCname_M hCname_is hCnm hHpm hHnm hG₀ hp₀G
      hC_val hGood.1.2.1 hGood.2.1 (hC_val.symm ▸ hEv) hGood.2.2 hqP hG₁ hproj⟩

/-! ### 4. Borel evaluation code recursion inside `N₀` -/

/-- Auxiliary: `unionCode n g ⊆ codeBase (zfNat n)`. -/
theorem unionCode_sub {n : ℕ} {g : ZFSet.{u}} :
    unionCode n g ⊆ codeBase (zfNat n) := fun w hw ↦ by
  unfold unionCode at hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | h
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))⟩
  · exact (ZFSet.mem_sep.mp h).1

/-- Auxiliary: `negCode C ⊆ codeBase (zfNat n)` when `C ⊆ codeBase (zfNat n)`. -/
theorem negCode_sub {n : ℕ} {C : ZFSet.{u}} (hC : C ⊆ codeBase (zfNat n)) :
    negCode C ⊆ codeBase (zfNat n) := fun w hw ↦ by
  unfold negCode at hw
  rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
  · exact ZFSet.pair_mem_prod.mpr ⟨empty_mem_finSeqs_cr_cr,
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
  · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
    exact ZFSet.pair_mem_prod.mpr
      ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), (ZFSet.pair_mem_prod.mp (hC hsy)).2⟩

/-- Auxiliary: `pairUnionCode W n C₁ C₂ ⊆ codeBase (zfNat n)`. -/
theorem pairUnionCode_sub {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} {C₁ C₂ : ZFSet.{u}} :
    pairUnionCode W n C₁ C₂ ⊆ codeBase (zfNat n) := unionCode_sub

/-- Auxiliary: `pairInterCode W n C₁ C₂ ⊆ codeBase (zfNat n)`. -/
theorem pairInterCode_sub {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} {C₁ C₂ : ZFSet.{u}} :
    pairInterCode W n C₁ C₂ ⊆ codeBase (zfNat n) := negCode_sub pairUnionCode_sub

/-- Auxiliary: `pairUnionCode W n C₁ C₂ ∈ W`. -/
theorem pairUnionCode_mem {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} {C₁ C₂ : ZFSet.{u}}
    (hC₁ : C₁ ∈ W) (hC₂ : C₂ ∈ W) : pairUnionCode W n C₁ C₂ ∈ W :=
  unionCode_mem n (pairSep_mem (by
    have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)
    zfdef) (omega_mem (M := W))
    (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)))))

/-- Auxiliary: `pairInterCode W n C₁ C₂ ∈ W`. -/
theorem pairInterCode_mem {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ} {C₁ C₂ : ZFSet.{u}}
    (hC₁ : C₁ ∈ W) (hC₂ : C₂ ∈ W) : pairInterCode W n C₁ C₂ ∈ W :=
  negCode_mem (pairUnionCode_mem (negCode_mem hC₁) (negCode_mem hC₂))

/-- Leaf-branch code for node `s` in the Borel evaluation recursion. -/
def leafStepCode (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (e_lbl R_C s : ZFSet.{u}) : ZFSet.{u} :=
  let n := l + m
  let g := ZFSet.pairSep (fun k C ↦
      (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
        C = pairInterCode W n (apply R_C (ZFSet.pair s (apply e_lbl k))) (cylCodeSet i j b)) ∨
      ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
        apply e_lbl k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
        C = emptyCode W n))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  unionCode n g

/-- Negation-branch code for node `s` at rank `γ` in the Borel evaluation recursion. -/
def negStepCode (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (e_α R_C R_rk F γ s : ZFSet.{u}) : ZFSet.{u} :=
  let n := l + m
  let g := ZFSet.pairSep (fun k C ↦
      (apply e_α k ∈ γ ∧
        C = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s (zfNat 0)) (apply e_α k)))
          (negCode (apply F (ZFSet.pair (apply e_α k) (snocSeq s (zfNat 0)))))) ∨
      (apply e_α k ∉ γ ∧ C = emptyCode W n))
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  pairInterCode W n (apply R_C (ZFSet.pair s (zfNat 0))) (unionCode n g)

/-- Countable-union-branch code for node `s` at rank `γ` in the Borel evaluation recursion. -/
def unStepCode (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (e_α R_C R_rk F γ s : ZFSet.{u}) : ZFSet.{u} :=
  let n := l + m
  let g := ZFSet.pairSep (fun k C ↦
      let h := ZFSet.pairSep (fun j C' ↦
          (apply e_α j ∈ γ ∧
            C' = pairInterCode W n (apply R_rk (ZFSet.pair (snocSeq s k) (apply e_α j)))
              (apply F (ZFSet.pair (apply e_α j) (snocSeq s k)))) ∨
          (apply e_α j ∉ γ ∧ C' = emptyCode W n))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
      C = unionCode n h)
    ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  pairInterCode W n (apply R_C (ZFSet.pair s (zfNat 1))) (unionCode n g)

/-- Combined recursion step code for node `s` at rank `γ`. -/
def borelRecStepCode (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (e_α e_lbl R_C R_rk F γ s : ZFSet.{u}) : ZFSet.{u} :=
  pairUnionCode W (l + m) (leafStepCode W l m e_lbl R_C s)
    (pairUnionCode W (l + m) (negStepCode W l m e_α R_C R_rk F γ s)
      (unStepCode W l m e_α R_C R_rk F γ s))

/-- Transfinite-recursion predicate for a Borel code table `F` on `α × finSeqs ω`. -/
def IsBorelRecTable (W : Set ZFSet.{u}) [TransitiveModel W] (l m : ℕ)
    (α e_α e_lbl R_C R_rk F : ZFSet.{u}) : Prop :=
  ZFSet.IsFunc (ZFSet.prod α (finSeqs ZFSet.omega.{u}))
    (powersetIn W (codeBase (zfNat (l + m)))) F ∧
  ∀ γ ∈ α, ∀ s ∈ finSeqs ZFSet.omega.{u},
    apply F (ZFSet.pair γ s) = borelRecStepCode W l m e_α e_lbl R_C R_rk F γ s

/-- Helper: definability of `D = negCode C` for `C ⊆ codeBase (zfNat n)`. -/
theorem def_negCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] (n : ℕ) :
    Definable2 W fun C D ↦ C ⊆ codeBase (zfNat n) ∧ D = negCode C := by
  have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have _ : zfNat.{u} n ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have _ : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have _ : codeLabel (zfNat.{u} n) ∈ W :=
    union_mem (insert_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      (singleton_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))))
      (sep_mem_of_definable (by zfdef)
        (prod_mem omega_mem (prod_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
          (prod_mem omega_mem omega_mem))))
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have hcs_m : ∀ a ∈ W, ∀ b ∈ W, consSeq a b ∈ W :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W) ha hb
  have h : Definable2 W fun C D ↦ C ⊆ codeBase (zfNat n) ∧
      ∀ w ∈ W, w ∈ D ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
          ZFSet.pair s y ∈ C ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := by
    zfdef [CaptureBorelStep.def_consSeq, hcs_m]
  refine h.of_iff fun ρ hρ ↦ and_congr_right fun hsub ↦ ?_
  have hmem_n : ∀ w, w ∈ negCode (ρ 0) ↔ w = ZFSet.pair ∅ (zfNat 0) ∨
      ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ y ∈ codeLabel (zfNat n),
        ZFSet.pair s y ∈ ρ 0 ∧ w = ZFSet.pair (consSeq (zfNat 0) s) y := fun w ↦ by
    unfold negCode; rw [ZFSet.mem_insert_iff]
    refine or_congr_right ⟨fun hw ↦ ?_, fun ⟨s, hs, _, _, hsy, he⟩ ↦ ?_⟩
    · obtain ⟨_, _, _, _, rfl, s, hs, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hw
      exact ⟨s, hs, _, (ZFSet.pair_mem_prod.mp (hsub hsy)).2, hsy, rfl⟩
    · rw [he]
      exact (mem_shiftTable (zfNat_mem_omega 0)).mpr
        ⟨consSeq_mem_finSeqs hs (zfNat_mem_omega 0), mem_ran.mpr ⟨s, hsy⟩, s, hs, rfl, hsy⟩
  constructor
  · intro hall; exact ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W
      · exact (hall w hw).trans (hmem_n w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans (negCode_mem (hρ 0)) h1)).elim⟩
  · intro he w _; rw [he]; exact hmem_n w

/-- Helper: definability of `D = unionCode n F`. -/
theorem def_unionCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] (n : ℕ) :
    Definable2 W fun F D ↦ D = unionCode n F := by
  have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 0)
  have _ : zfNat.{u} 1 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 1)
  have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  have _ : zfNat.{u} n ∈ W := TransitiveModel.trans omega_mem (zfNat_mem_omega n)
  have _ : finSeqs ZFSet.omega.{u} ∈ W := finSeqs_mem_of_mem omega_mem
  have _ : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have _ : codeLabel (zfNat.{u} n) ∈ W :=
    union_mem (insert_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 0))
      (singleton_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega 1))))
      (sep_mem_of_definable (by zfdef)
        (prod_mem omega_mem (prod_mem (TransitiveModel.trans omega_mem (zfNat_mem_omega n))
          (prod_mem omega_mem omega_mem))))
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have _ : ZFSet.omega.{u} ∈ W := omega_mem
  have hcs_m : ∀ a ∈ W, ∀ b ∈ W, consSeq a b ∈ W :=
    fun _ ha _ hb ↦ CaptureBorelStep.consSeq_mem (V := W) ha hb
  have h : Definable2 W fun F D ↦ ∀ w ∈ W, w ∈ D ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      (w ∈ codeBase (zfNat n) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ y ∈ codeLabel (zfNat n), ∃ C ∈ W, C = apply F k ∧
          ZFSet.pair t y ∈ C ∧ w = ZFSet.pair (consSeq k t) y) := by
    zfdef [def_app, app_mem, CaptureBorelStep.def_consSeq, hcs_m]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hmem_u : ∀ w, w ∈ unionCode n (ρ 0) ↔ w = ZFSet.pair ∅ (zfNat 1) ∨
      (w ∈ codeBase (zfNat n) ∧ ∃ k ∈ ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
        ∃ y ∈ codeLabel (zfNat n), ∃ C ∈ W, C = apply (ρ 0) k ∧
          ZFSet.pair t y ∈ C ∧ w = ZFSet.pair (consSeq k t) y) := fun w ↦ by
    unfold unionCode; rw [ZFSet.mem_insert_iff, ZFSet.mem_sep]
    refine or_congr_right (and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦
      exists_congr fun t ↦ and_congr_right fun _ ↦ exists_congr fun y ↦ and_congr_right fun _ ↦
        ⟨fun ⟨hm, he⟩ ↦ ⟨apply (ρ 0) k,
            apply_mem (hρ 0) (TransitiveModel.trans omega_mem hk), rfl, hm, he⟩,
         fun ⟨_, _, he, hm, hw⟩ ↦ ⟨he ▸ hm, hw⟩⟩)
  constructor
  · intro hall; exact ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W
      · exact (hall w hw).trans (hmem_u w).symm
      · exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans (unionCode_mem n (hρ 0)) h1)).elim⟩
  · intro he w _; rw [he]; exact hmem_u w

/-- Helper: definability of `D = pairUnionCode W n C₁ C₂`. -/
theorem def_pairUnionCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] (n : ℕ) :
    Definable3 W fun C₁ C₂ D ↦ D = pairUnionCode W n C₁ C₂ := by
  have _ : zfNat.{u} 0 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 0)
  have _ : ZFSet.omega.{u} ∈ W := omega_mem
  have _ : powersetIn W (codeBase (zfNat n)) ∈ W :=
    powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)))
  have hdef_u : Definable2 W fun F D ↦ D = unionCode n F := def_unionCode_cr (W := W) n
  have h : Definable3 W fun C₁ C₂ D ↦ ∃ F ∈ W,
      (∀ z ∈ F, ∃ k ∈ ZFSet.omega.{u}, ∃ C ∈ powersetIn W (codeBase (zfNat n)),
        z = ZFSet.pair k C ∧ ((k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂))) ∧
      (∀ k ∈ ZFSet.omega.{u}, ∀ C ∈ powersetIn W (codeBase (zfNat n)),
        ((k = zfNat 0 ∧ C = C₁) ∨ (k ≠ zfNat 0 ∧ C = C₂)) → ZFSet.pair k C ∈ F) ∧
      D = unionCode n F := by zfdef [hdef_u]
  refine h.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨F, _, h1, h2, hD⟩
    have he : F = ZFSet.pairSep
        (fun k C ↦ (k = zfNat 0 ∧ C = ρ 0) ∨ (k ≠ zfNat 0 ∧ C = ρ 1))
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) :=
      ZFSet.ext fun z ↦ ⟨fun hz ↦ by
        obtain ⟨k, hk, C, hC, rfl, hp⟩ := h1 z hz
        exact Filling.pair_mem_pairSep.mpr ⟨hk, hC, hp⟩,
      fun hz ↦ by
        obtain ⟨k, hk, C, hC, rfl, hp⟩ := ZFSet.mem_pairSep.mp hz
        exact h2 k hk C hC hp⟩
    rw [hD, he]; rfl
  · intro hD
    refine ⟨ZFSet.pairSep (fun k C ↦ (k = zfNat 0 ∧ C = ρ 0) ∨ (k ≠ zfNat 0 ∧ C = ρ 1))
      ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))),
      pairSep_mem (by
        have _ : ρ 0 ∈ W := hρ 0
        have _ : ρ 1 ∈ W := hρ 1
        zfdef) (omega_mem (M := W))
        (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem
          (zfNat_mem_omega n)))),
      fun z hz ↦ by
        obtain ⟨k, hk, C, hC, rfl, hp⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨k, hk, C, hC, rfl, hp⟩,
      fun k hk C hC hp ↦ Filling.pair_mem_pairSep.mpr ⟨hk, hC, hp⟩, hD⟩

/-- Helper: definability of `D = pairInterCode W n C₁ C₂` for `C₁, C₂ ⊆ codeBase (zfNat n)`. -/
theorem def_pairInterCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] (n : ℕ) :
    Definable3 W fun C₁ C₂ D ↦
      C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ := by
  have hdef_n : Definable2 W fun C D ↦ C ⊆ codeBase (zfNat n) ∧ D = negCode C :=
    def_negCode_cr (W := W) n
  have hdef_pu : Definable3 W fun C₁ C₂ D ↦ D = pairUnionCode W n C₁ C₂ :=
    def_pairUnionCode_cr (W := W) n
  have h : Definable3 W fun C₁ C₂ D ↦
      ∃ n1 ∈ W, (C₁ ⊆ codeBase (zfNat n) ∧ n1 = negCode C₁) ∧
      ∃ n2 ∈ W, (C₂ ⊆ codeBase (zfNat n) ∧ n2 = negCode C₂) ∧
      ∃ u ∈ W, u = pairUnionCode W n n1 n2 ∧
      (u ⊆ codeBase (zfNat n) ∧ D = negCode u) := by
    zfdef [hdef_n, hdef_pu]
  exact h.of_iff fun ρ hρ ↦ by
    constructor
    · rintro ⟨n1, _, ⟨h1, rfl⟩, n2, _, ⟨h2, rfl⟩, u, _, rfl, ⟨_, hD⟩⟩
      exact ⟨h1, h2, hD⟩
    · rintro ⟨h1, h2, hD⟩
      exact ⟨negCode (ρ 0), negCode_mem (hρ 0), ⟨h1, rfl⟩,
        negCode (ρ 1), negCode_mem (hρ 1), ⟨h2, rfl⟩,
        pairUnionCode W n (negCode (ρ 0)) (negCode (ρ 1)),
        pairUnionCode_mem (negCode_mem (hρ 0)) (negCode_mem (hρ 1)), rfl,
        ⟨pairUnionCode_sub, hD⟩⟩

/-- Helper: definability of `D = {ZFSet.pair ∅ y}` (which equals `cylCodeSet i j b` for
`y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))`). -/
theorem def_cylOfLabel_cr {W : Set ZFSet.{u}} [TransitiveModel W] :
    Definable2 W fun y D ↦ D = {ZFSet.pair (∅ : ZFSet.{u}) y} := by
  have _ : (∅ : ZFSet.{u}) ∈ W := empty_mem W
  have h : Definable2 W fun y D ↦ ∀ w ∈ W, w ∈ D ↔ w = ZFSet.pair (∅ : ZFSet.{u}) y := by zfdef
  exact h.of_iff fun ρ hρ ↦ ⟨fun hall ↦ ZFSet.ext fun w ↦ by
      by_cases hw : w ∈ W
      · exact (hall w hw).trans ZFSet.mem_singleton.symm
      · have hc : ({ZFSet.pair (∅ : ZFSet.{u}) (ρ 0)} : ZFSet.{u}) ∈ W :=
          singleton_mem (pair_mem (empty_mem W) (hρ 0))
        exact ⟨fun h1 ↦ (hw (TransitiveModel.trans (hρ 1) h1)).elim,
          fun h1 ↦ (hw (TransitiveModel.trans hc h1)).elim⟩,
    fun he w _ ↦ by rw [he]; exact ZFSet.mem_singleton⟩

/-- Helper: `evalCodeOn W n C u` is `Definable2 W`. -/
theorem def_evalCodeOn_cr {W : Set ZFSet.{u}} [TransitiveModel W] (n : ℕ) :
    Definable2 W fun C u ↦ evalCodeOn W n C u := by
  have hcr : cantorRealsIn W ∈ W := cantorRealsIn_mem
  have hnv : zfNat.{u} n ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)
  have hdef_ev := def_hasEval (V := W) hcr hnv
  have h : Definable2 W fun C u ↦ ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) C A ∧ u ∈ A := by
    zfdef [hdef_ev]
  exact h.of_iff fun _ _ ↦ Iff.rfl

/-- Helper: `unionCode n g` has an evaluation set in `W` whenever every `apply g k` does. -/
theorem exists_hasEval_unionCode_cr {W : Set ZFSet.{u}} [TransitiveModel W] {n : ℕ}
    {g : ZFSet.{u}} (hgm : g ∈ W)
    (hgsub : ∀ k ∈ ZFSet.omega.{u}, apply g k ⊆ codeBase (zfNat n))
    (hev : ∀ k ∈ ZFSet.omega.{u}, ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply g k) A) :
    ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (unionCode n g) A := by
  classical
  let A_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
    if hk : k ∈ ZFSet.omega.{u} then (hev k hk).choose else ∅
  have hA_ev : ∀ k ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply g k) (A_fn k) :=
    fun k hk ↦ by dsimp only [A_fn]; rw [dite_eq_left hk]; exact (hev k hk).choose_spec.2
  have hUev := hasEval_unionCode cantorRealsIn_mem hgm hgsub hA_ev
  have ht_mem : tuples W (cantorRealsIn W) (zfNat n) ∈ W :=
    tuples_mem (cantorRealsIn W) (cantorRealsIn_mem (M := W)) (zfNat n)
      (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have hAm : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A_fn k)
      (tuples W (cantorRealsIn W) (zfNat n)) ∈ W := by
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdef_ec : Definable2 W fun C u ↦ evalCodeOn W n C u := def_evalCodeOn_cr (W := W) n
    have hdef : Definable1 W fun t ↦ ∃ k ∈ ZFSet.omega.{u},
        ∃ C ∈ W, C = apply g k ∧ evalCodeOn W n C t := by
      zfdef [def_app, app_mem, hdef_ec]
    have heq : ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, t ∈ A_fn k)
        (tuples W (cantorRealsIn W) (zfNat n)) =
      ZFSet.sep (fun t ↦ ∃ k ∈ ZFSet.omega.{u}, ∃ C ∈ W, C = apply g k ∧ evalCodeOn W n C t)
        (tuples W (cantorRealsIn W) (zfNat n)) := by
      ext t; simp only [ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ exists_congr fun k ↦ and_congr_right fun hk ↦ ?_
      constructor
      · intro ht; exact ⟨apply g k, apply_mem hgm (TransitiveModel.trans (M := W) omega_mem hk),
          rfl, (evalCodeOn_iff_of_hasEval (hA_ev k hk)).mpr ht⟩
      · rintro ⟨_, _, rfl, ht⟩; exact (evalCodeOn_iff_of_hasEval (hA_ev k hk)).mp ht
    rw [heq]; exact sep_mem_of_definable hdef ht_mem
  exact ⟨_, hAm, hUev⟩

set_option linter.longDeclaration false in
/-- Helper: `HasEval` of `leafStepCode` and its exact `evalCodeOn` characterization. -/
theorem hasEval_leafStepCode {W : Set ZFSet.{u}} [TransitiveModel W] {l m : ℕ}
    (hlm : 0 < l + m) {e_lbl R_C s : ZFSet.{u}}
    (he_m : e_lbl ∈ W) (hRC_m : R_C ∈ W) (hs_m : s ∈ W)
    (hRC_ev : ∀ y ∈ codeLabel (zfNat l),
      apply R_C (ZFSet.pair s y) ∈ W ∧
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m)) (apply R_C (ZFSet.pair s y)) A)
    (he_cod : ∀ k ∈ ZFSet.omega.{u}, apply e_lbl k ∈ codeLabel (zfNat l)) :
    leafStepCode W l m e_lbl R_C s ∈ W ∧
    (∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat (l + m))
      (leafStepCode W l m e_lbl R_C s) A) ∧
    ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
      ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat (l + m)),
        evalCodeOn W' (l + m) (leafStepCode W l m e_lbl R_C s) z ↔
          ∃ k ∈ ZFSet.omega.{u}, ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
            evalCodeOn W' (l + m) (apply R_C (ZFSet.pair s (apply e_lbl k))) z ∧
            apply (apply z i) j = b := by
  classical
  let n := l + m
  let P_g : ZFSet.{u} → ZFSet.{u} → Prop := fun k C ↦
    (∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
      C = pairInterCode W n (apply R_C (ZFSet.pair s (apply e_lbl k))) (cylCodeSet i j b)) ∨
    ((∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
      apply e_lbl k ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
      C = emptyCode W n)
  let g := ZFSet.pairSep P_g ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n)))
  have hgm : g ∈ W := by
    have _ : zfNat.{u} l ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega l)
    have _ : zfNat.{u} 2 ∈ W := TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2)
    have _ : emptyCode W n ∈ W := emptyCode_mem n
    have _ : ZFSet.omega.{u} ∈ W := omega_mem
    have hdef_cyl : Definable2 W fun y D ↦ D = {ZFSet.pair (∅ : ZFSet.{u}) y} :=
      def_cylOfLabel_cr (W := W)
    have hdef_pi : Definable3 W fun C₁ C₂ D ↦
        C₁ ⊆ codeBase (zfNat n) ∧ C₂ ⊆ codeBase (zfNat n) ∧ D = pairInterCode W n C₁ C₂ :=
      def_pairInterCode_cr (W := W) n
    have hdef : Definable2 W fun k C ↦ k ∈ ZFSet.omega.{u} ∧ P_g k C := by
      have h1 : Definable2 W fun k C ↦
          k ∈ ZFSet.omega.{u} ∧
          ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
            ∃ y ∈ W, y = apply e_lbl k ∧
            y = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
            ∃ c1 ∈ W, c1 = apply R_C (ZFSet.pair s y) ∧
            ∃ c2 ∈ W, c2 = {ZFSet.pair (∅ : ZFSet.{u}) y} ∧
            (c1 ⊆ codeBase (zfNat n) ∧ c2 ⊆ codeBase (zfNat n) ∧ C = pairInterCode W n c1 c2) :=
        by zfdef [def_app, app_mem, hdef_cyl, hdef_pi]
      have h2 : Definable2 W fun k C ↦
          k ∈ ZFSet.omega.{u} ∧
          (∀ i ∈ zfNat l, ∀ j ∈ ZFSet.omega.{u}, ∀ b ∈ ZFSet.omega.{u},
            ∃ y ∈ W, y = apply e_lbl k ∧
            y ≠ ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))) ∧
          C = emptyCode W n := by zfdef [def_app, app_mem]
      exact (h1.or h2).of_iff fun ρ _ ↦ by
        constructor
        · rintro (⟨hk, i, hi, j, hj, b, hb, _, _, rfl, hy, _, _, rfl, _, _, hc2, _, _, hC⟩ |
            ⟨hk, hno, hC⟩)
          · have hc2' : {ZFSet.pair (∅ : ZFSet.{u}) (apply e_lbl (ρ 0))} = cylCodeSet i j b := by
              rw [hy]; rfl
            exact ⟨hk, .inl ⟨i, hi, j, hj, b, hb, hy, hc2' ▸ hc2 ▸ hC⟩⟩
          · exact ⟨hk, .inr ⟨fun i hi j hj b hb ↦
              let ⟨_, _, rfl, hne⟩ := hno i hi j hj b hb; hne, hC⟩⟩
        · rintro ⟨hk, ⟨i, hi, j, hj, b, hb, hy, hC⟩ | ⟨hno, hC⟩⟩
          · have hyl := he_cod (ρ 0) hk
            have hc1m := (hRC_ev _ hyl).1
            have hc1s := (hRC_ev _ hyl).2.choose_spec.2.1
            have hc2m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
              (pair_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2))
                (pair_mem (TransitiveModel.trans
                  (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega l)) hi)
                  (pair_mem (TransitiveModel.trans (M := W) omega_mem hj)
                    (TransitiveModel.trans (M := W) omega_mem hb)))))
            have hil : i ∈ zfNat n := by
              obtain ⟨i', rfl⟩ := index_cases hi; exact zfNat_mem_iff.mpr (by omega)
            have hc2s := cylCodeSet_sub hil hj hb
            have hce : cylCodeSet i j b = {ZFSet.pair (∅ : ZFSet.{u}) (apply e_lbl (ρ 0))} := by
              rw [hy]; rfl
            exact .inl ⟨hk, i, hi, j, hj, b, hb, _, apply_mem he_m
              (TransitiveModel.trans (M := W) omega_mem hk), rfl, hy, _, hc1m, rfl,
              _, hc2m, hce, hc1s, hc2s, hC⟩
          · exact .inr ⟨hk, fun i hi j hj b hb ↦
              ⟨_, apply_mem he_m (TransitiveModel.trans (M := W) omega_mem hk), rfl,
               hno i hi j hj b hb⟩, hC⟩
    have heq_g : g = ZFSet.pairSep (fun k C ↦ k ∈ ZFSet.omega.{u} ∧ P_g k C)
        ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) :=
      ZFSet.ext fun z ↦ by
        simp only [g, ZFSet.mem_pairSep]
        exact exists_congr fun k ↦ and_congr_right fun hk ↦
          exists_congr fun C ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ ⟨fun h ↦ ⟨hk, h⟩, (·.2)⟩
    rw [heq_g]; exact pairSep_mem hdef omega_mem
      (powersetIn_mem (codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))))
  have hgf : IsFunction g := ⟨fun z hz ↦ by
      obtain ⟨_, _, _, _, rfl, _⟩ := ZFSet.mem_pairSep.mp hz; exact ⟨_, _, rfl⟩,
    fun _ _ _ h1 h2 ↦ by
      rcases (Filling.pair_mem_pairSep.mp h1).2.2 with ⟨i1, _, j1, _, b1, _, he1, hC1⟩ |
        ⟨hno1, hC1⟩ <;>
      rcases (Filling.pair_mem_pairSep.mp h2).2.2 with ⟨i2, _, j2, _, b2, _, he2, hC2⟩ |
        ⟨hno2, hC2⟩
      · have he := he1.symm.trans he2
        obtain ⟨_, he'⟩ := ZFSet.pair_inj.mp he
        obtain ⟨rfl, he''⟩ := ZFSet.pair_inj.mp he'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
        rw [hC1, hC2]
      · exact (hno2 i1 (by assumption) j1 (by assumption) b1 (by assumption) he1).elim
      · exact (hno1 i2 (by assumption) j2 (by assumption) b2 (by assumption) he2).elim
      · rw [hC1, hC2]⟩
  have hg_ev : ∀ k ∈ ZFSet.omega.{u},
      ∃ A ∈ W, HasEval W (cantorRealsIn W) (zfNat n) (apply g k) A ∧
        ∀ (W' : Set ZFSet.{u}) [TransitiveModel W'], W ⊆ W' →
          ∀ z ∈ tuples W' (cantorRealsIn W') (zfNat n),
            evalCodeOn W' n (apply g k) z ↔
              ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
                apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b)) ∧
                evalCodeOn W' n (apply R_C (ZFSet.pair s (apply e_lbl k))) z ∧
                apply (apply z i) j = b := fun k hk ↦ by
    by_cases hex : ∃ i ∈ zfNat l, ∃ j ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
        apply e_lbl k = ZFSet.pair (zfNat 2) (ZFSet.pair i (ZFSet.pair j b))
    · obtain ⟨i, hi, j, hj, b, hb, hy⟩ := hex
      have hil : i ∈ zfNat n := by
        obtain ⟨i', rfl⟩ := index_cases hi; exact zfNat_mem_iff.mpr (by omega)
      obtain ⟨hc1m, A1, hA1m, hA1ev⟩ := hRC_ev _ (he_cod k hk)
      obtain ⟨A2, hA2m, hA2ev⟩ := hasEval_cylCodeSet (W := W) hil hj hb
      have hC_sub : pairInterCode W n (apply R_C (ZFSet.pair s (apply e_lbl k)))
          (cylCodeSet i j b) ⊆ codeBase (zfNat n) := pairInterCode_sub
      have hc2m : cylCodeSet i j b ∈ W := singleton_mem (pair_mem (empty_mem W)
        (pair_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega 2))
          (pair_mem (TransitiveModel.trans
            (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega l)) hi)
            (pair_mem (TransitiveModel.trans (M := W) omega_mem hj)
              (TransitiveModel.trans (M := W) omega_mem hb)))))
      have hC_m : pairInterCode W n (apply R_C (ZFSet.pair s (apply e_lbl k)))
          (cylCodeSet i j b) ∈ W := pairInterCode_mem hc1m hc2m
      have happ : apply g k = pairInterCode W n (apply R_C (ZFSet.pair s (apply e_lbl k)))
          (cylCodeSet i j b) :=
        apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
          ⟨hk, (mem_powersetIn (codeBase_mem
            (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n)))).mpr ⟨hC_m, hC_sub⟩,
           .inl ⟨i, hi, j, hj, b, hb, hy, rfl⟩⟩)
      have hEv := hasEval_pairInterCode cantorRealsIn_mem hc1m hc2m hA1ev hA2ev
      refine ⟨A1 ∩ A2, inter_mem hA1m hA2m, happ ▸ hEv, fun W' _ hWW' z hz ↦ ?_⟩
      obtain ⟨_, _, hA1'ev⟩ := hasEval_cantor_lift hWW' hc1m hA1ev
      obtain ⟨_, _, hA2'ev⟩ := hasEval_cantor_lift hWW' hc2m hA2ev
      have hcbm := codeBase_mem (V := W)
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
      have hEq_pi : pairInterCode W n (apply R_C (ZFSet.pair s (apply e_lbl k)))
          (cylCodeSet i j b) = pairInterCode W' n (apply R_C (ZFSet.pair s (apply e_lbl k)))
          (cylCodeSet i j b) := by
        unfold pairInterCode pairUnionCode
        have hps : ZFSet.pairSep (fun k' C' ↦
              (k' = zfNat 0 ∧ C' = negCode (apply R_C (ZFSet.pair s (apply e_lbl k)))) ∨
              (k' ≠ zfNat 0 ∧ C' = negCode (cylCodeSet i j b)))
            ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) =
          ZFSet.pairSep (fun k' C' ↦
              (k' = zfNat 0 ∧ C' = negCode (apply R_C (ZFSet.pair s (apply e_lbl k)))) ∨
              (k' ≠ zfNat 0 ∧ C' = negCode (cylCodeSet i j b)))
            ZFSet.omega.{u} (powersetIn W' (codeBase (zfNat n))) := by
          ext w; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
          refine exists_congr fun k' ↦ and_congr_right fun _ ↦ exists_congr fun C' ↦ ?_
          constructor
          · rintro ⟨hC'p, hw, he⟩; exact ⟨(mem_powersetIn (hWW' hcbm)).mpr
              ⟨hWW' ((mem_powersetIn hcbm).mp hC'p).1, ((mem_powersetIn hcbm).mp hC'p).2⟩, hw, he⟩
          · rintro ⟨_, hw, he⟩; refine ⟨(mem_powersetIn hcbm).mpr ⟨?_, ?_⟩, hw, he⟩
            · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩
              · exact negCode_mem hc1m
              · exact negCode_mem hc2m
            · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩
              · exact negCode_sub hA1ev.1
              · exact negCode_sub hA2ev.1
        rw [hps]
      rw [happ, hEq_pi, evalCodeOn_pairInterCode (hWW' hc1m) (hWW' hc2m) hA1'ev hA2'ev,
        evalCodeOn_cylCodeSet hil hj hb hz]
      constructor
      · rintro ⟨h1, h2⟩; exact ⟨i, hi, j, hj, b, hb, hy, h1, h2⟩
      · rintro ⟨i', _, j', _, b', _, hy', h1, h2⟩
        obtain ⟨_, he'⟩ := ZFSet.pair_inj.mp (hy.symm.trans hy')
        obtain ⟨rfl, he''⟩ := ZFSet.pair_inj.mp he'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he''
        exact ⟨h1, h2⟩
    · push Not at hex
      have hcbm := codeBase_mem (V := W)
        (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
      have happ : apply g k = emptyCode W n :=
        apply_eq_of_mem hgf (Filling.pair_mem_pairSep.mpr
          ⟨hk, (mem_powersetIn hcbm).mpr ⟨emptyCode_mem n, emptyCode_sub⟩,
           .inr ⟨hex, rfl⟩⟩)
      obtain ⟨A0, hA0m, hA0ev⟩ := hasEval_emptyCode' (W := W) hlm
      refine ⟨A0, hA0m, happ ▸ hA0ev, fun W' _ hWW' _ _ ↦ ?_⟩
      have h0e : emptyCode W n = emptyCode W' n := by
        unfold emptyCode pairInterCode pairUnionCode
        have hps : ZFSet.pairSep (fun k' C' ↦
              (k' = zfNat 0 ∧ C' = negCode (cylCode 0 0 0)) ∨
              (k' ≠ zfNat 0 ∧ C' = negCode (cylCode 0 0 1)))
            ZFSet.omega.{u} (powersetIn W (codeBase (zfNat n))) =
          ZFSet.pairSep (fun k' C' ↦
              (k' = zfNat 0 ∧ C' = negCode (cylCode 0 0 0)) ∨
              (k' ≠ zfNat 0 ∧ C' = negCode (cylCode 0 0 1)))
            ZFSet.omega.{u} (powersetIn W' (codeBase (zfNat n))) := by
          ext w; rw [ZFSet.mem_pairSep, ZFSet.mem_pairSep]
          refine exists_congr fun k' ↦ and_congr_right fun _ ↦ exists_congr fun C' ↦ ?_
          constructor
          · rintro ⟨hC'p, hw, he⟩; exact ⟨(mem_powersetIn (hWW' hcbm)).mpr
              ⟨hWW' ((mem_powersetIn hcbm).mp hC'p).1, ((mem_powersetIn hcbm).mp hC'p).2⟩, hw, he⟩
          · rintro ⟨_, hw, he⟩; refine ⟨(mem_powersetIn hcbm).mpr ⟨?_, ?_⟩, hw, he⟩
            · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;>
                exact negCode_mem (cylCode_mem _ _ _)
            · rcases he with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;>
                exact negCode_sub (cylCode_sub hlm)
        rw [hps]
      rw [happ, h0e]
      exact ⟨fun h ↦ (evalCodeOn_emptyCode hlm h).elim,
        fun ⟨i, hi, j, hj, b, hb, hy, _⟩ ↦ (hex i hi j hj b hb hy).elim⟩
  let A_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
    if hk : k ∈ ZFSet.omega.{u} then (hg_ev k hk).choose else ∅
  have hA_ev : ∀ k ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply g k) (A_fn k) :=
    fun k hk ↦ by dsimp only [A_fn]; rw [dite_eq_left hk]; exact (hg_ev k hk).choose_spec.2.1
  have hgsub : ∀ k ∈ ZFSet.omega.{u}, apply g k ⊆ codeBase (zfNat n) := fun k hk ↦
    (hA_ev k hk).1
  obtain ⟨AU, hAUm, hAUev⟩ := exists_hasEval_unionCode_cr hgm hgsub
    (fun k hk ↦ ⟨(hg_ev k hk).choose, (hg_ev k hk).choose_spec.1, (hg_ev k hk).choose_spec.2.1⟩)
  refine ⟨unionCode_mem n hgm, ⟨AU, hAUm, hAUev⟩, fun W' _ hWW' z hz ↦ ?_⟩
  let A'_fn : ZFSet.{u} → ZFSet.{u} := fun k ↦
    if hk : k ∈ ZFSet.omega.{u} then
      (hasEval_cantor_lift hWW' (apply_mem hgm (TransitiveModel.trans (M := W) omega_mem hk))
        (hA_ev k hk)).choose
    else ∅
  have hA_ev' : ∀ k ∈ ZFSet.omega.{u},
      HasEval W' (cantorRealsIn W') (zfNat n) (apply g k) (A'_fn k) := fun k hk ↦ by
    dsimp only [A'_fn]; rw [dite_eq_left hk]
    exact (hasEval_cantor_lift hWW' (apply_mem hgm (TransitiveModel.trans (M := W) omega_mem hk))
      (hA_ev k hk)).choose_spec.2
  change evalCodeOn W' n (unionCode n g) z ↔ _
  rw [evalCodeOn_unionCode (hWW' hgm) hgsub hA_ev' hz]
  exact exists_congr fun k ↦ and_congr_right fun hk ↦
    (hg_ev k hk).choose_spec.2.2 W' hWW' z hz

end TopologyByExample.Forcing.CaptureWideModels
