/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tools.RoNorm
public import TopologyByExample.Forcing.Tools.HThetaFormula

/-!
# Bridge wiring `RoNorm.{normElem, normPoset}` into `HThetaFormula` and `DefTerm`

Connects the top-normalization API from `Tools/RoNorm.lean` to the compositional
`HThetaFormula` / `DefTerm` / `DefinablePred` machinery of `Tools/HThetaFormula.lean`
(zero `Capture*` or `Wip*` imports):

1. `normElem` matches `HThetaFormula.normElemFn` definitionally (`normElem_eq_normElemFn`),
   giving `hthetaTerm_normElem`, `defTerm_normElem`, and `normElem_mem_N`.
2. Relational `normDomRel` and `normLeRel` agree definitionally with `(normPoset P).P`
   and `(normPoset P).le` (`normDomRel_eq`, `normLeRel_eq`), stay in `heredCardLtIn M θ`
   (`normDomRel_mem_heredCardLtIn`, `normLeRel_mem_heredCardLtIn`,
   `normPoset_P_mem_heredCardLtIn`, `normPoset_le_mem_heredCardLtIn`), and yield
   `hthetaTerm_normPoset_P`, `hthetaTerm_normPoset_le`, `normPoset_P_mem_N`, and
   `normPoset_le_mem_N`.
3. Order and compatibility relations on `normPoset`: `htheta_normPoset_le`,
   `htheta_normPoset_compat`, `definable2_normPoset_le`, and
   `definable2_normPoset_compat`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel

/-! ### 1. `normElem` bridges -/

/-- `Tools.normElem` agrees definitionally with `Tools.normElemFn`. -/
theorem normElem_eq_normElemFn (one p : ZFSet.{u}) :
    normElem one p = normElemFn one p := rfl

/-- `HThetaTerm` for `normElem (tone ρ) (tp ρ)`. -/
theorem hthetaTerm_normElem {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {tone tp : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht1 : HThetaTerm M θ tone) (htp : HThetaTerm M θ tp) :
    HThetaTerm M θ (fun ρ ↦ normElem (tone ρ) (tp ρ)) :=
  HThetaTerm.normElemFn hθM hθReg hωθ ht1 htp

/-- `DefTerm` for `normElem one (t ρ)` with fixed `one ∈ M`. -/
theorem defTerm_normElem {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} (hone : one ∈ M)
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) :
    DefTerm M (fun ρ ↦ normElem one (t ρ)) :=
  defTerm_normElemFn hone ht

/-- Closure of `N ≺ H(θ)^M` under `normElem`. -/
theorem normElem_mem_N {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ N one p : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M θ) N)
    (hone : one ∈ N) (hp : p ∈ N) :
    normElem one p ∈ N := by
  have ht := hthetaTerm_normElem hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
  have hyH : normElem one p ∈ heredCardLtIn M θ :=
    normElemFn_mem_heredCardLtIn_h hθM hθReg hωθ (hEl.1 hp)
  refine elem_unique_mem_of_HTheta hθM hθReg hωθ hEl ht.graph
    (l := [one, p])
    (fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl <;> assumption)
    ⟨one, hone⟩ hyH fun x _ ↦ ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]

/-! ### 2. Relational `normDomRel`, `normLeRel`, and `H(θ)^M` closure -/

/-- Relational domain `{ normElem one p | p ∈ P }` underlying `(normPoset P).P`. -/
def normDomRel (P one : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ x = ∅ ∨ ∃ p ∈ P, p ≠ one ∧ x = {p}) (insert ∅ (ZFSet.powerset P))

/-- Relational ordering `{ (normElem one p, normElem one q) | (p, q) ∈ le }`
underlying `(normPoset P).le`. -/
def normLeRel (P le one : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x y ↦
    ∃ p ∈ P, ∃ q ∈ P, x = normElem one p ∧ y = normElem one q ∧ ZFSet.pair p q ∈ le)
    (normDomRel P one) (normDomRel P one)

/-- `normDomRel P.P P.one = (normPoset P).P` definitionally. -/
theorem normDomRel_eq {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    normDomRel P.P P.one = (normPoset P).P := rfl

/-- `normLeRel P.P P.le P.one = (normPoset P).le` definitionally. -/
theorem normLeRel_eq {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    normLeRel P.P P.le P.one = (normPoset P).le := rfl

private theorem def_normElem_eq_M {M : Set ZFSet.{u}} [TransitiveModel M]
    {one : ZFSet.{u}} (hone : one ∈ M) :
    Definable2 M fun x p ↦ x = normElem one p := by
  have hN := TransitiveModel.nonempty (M := M)
  have hT := TransitiveModel.trans (M := M)
  have hsing : Definable2 M fun x p ↦ ∀ z ∈ M, z ∈ x ↔ z = p :=
    (DefinablePred.all ((DefinablePred.mem hN 0 1).iff (DefinablePred.eq hN 0 2))).of_iff
      fun _ _ ↦ by simp only [envCons_zero, envCons_succ]
  have hd : Definable2 M fun x p ↦
      (p = one ∧ x = ∅) ∨ (p ≠ one ∧ ∀ z ∈ M, z ∈ x ↔ z = p) :=
    ((DefinablePred.eq_const hone 1).and (DefinablePred.eq_const (empty_mem M) 0)).or
      ((DefinablePred.eq_const hone 1).not.and hsing)
  exact hd.of_iff fun ρ hρ ↦ by
    have hs_iff : (∀ z ∈ M, z ∈ ρ 0 ↔ z = ρ 1) ↔ ρ 0 = {ρ 1} := by
      constructor
      · intro h; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ M
        · rw [ZFSet.mem_singleton]; exact h z hz
        · exact ⟨fun hm ↦ (hz (hT (hρ 0) hm)).elim,
            fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
      · intro he z _; rw [he, ZFSet.mem_singleton]
    dsimp only; rw [hs_iff]
    unfold normElem; split_ifs with h <;> simp [h]

/-- `normDomRel P₀ one` belongs to `M` whenever `P₀, one ∈ M`. -/
theorem normDomRel_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₀ one : ZFSet.{u}} (hP₀ : P₀ ∈ M) (hone : one ∈ M) :
    normDomRel P₀ one ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have hsing : Definable2 M fun x p ↦ x = ({p} : ZFSet.{u}) :=
    (DefinablePred.all ((DefinablePred.mem hN 0 1).iff (DefinablePred.eq hN 0 2))).of_iff
      fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (hT (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_singleton]
  have heq : normDomRel P₀ one =
      ZFSet.sep (fun x ↦ x = ∅ ∨ ∃ p ∈ P₀, p ≠ one ∧ x = {p})
        (insert ∅ (powersetIn M P₀)) := by
    ext x; rw [normDomRel, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_left fun h ↦ ?_
    rcases h with rfl | ⟨p, hp, _, rfl⟩
    · exact iff_of_true (ZFSet.mem_insert _ _) (ZFSet.mem_insert _ _)
    · simp only [ZFSet.mem_insert_iff, ZFSet.mem_powerset, mem_powersetIn hP₀]
      refine or_congr_right ?_
      exact ⟨fun hsub ↦ ⟨singleton_mem (hT hP₀ hp), hsub⟩, And.right⟩
  rw [heq]
  have hdef : Definable1 M fun x ↦ x = ∅ ∨ ∃ p ∈ P₀, p ≠ one ∧ x = {p} :=
    (DefinablePred.eq_const (empty_mem M) 0).or
      (DefinablePred.bex_const hT hP₀
        ((DefinablePred.eq_const hone 0).not.and
          (hsing.reindex fun | 0 => 1 | _ => 0)))
  exact sep_mem_of_definable hdef (insert_mem (empty_mem M) (powersetIn_mem hP₀))

/-- `normLeRel P₀ le one` belongs to `M` whenever `P₀, le, one ∈ M`. -/
theorem normLeRel_mem {M : Set ZFSet.{u}} [TransitiveModel M]
    {P₀ le one : ZFSet.{u}} (hP₀ : P₀ ∈ M) (hle : le ∈ M) (hone : one ∈ M) :
    normLeRel P₀ le one ∈ M := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have hne := def_normElem_eq_M hone
  have hd : Definable2 M fun x y ↦
      ∃ p ∈ P₀, ∃ q ∈ P₀, x = normElem one p ∧ y = normElem one q ∧ ZFSet.pair p q ∈ le :=
    (DefinablePred.bex_const hT hP₀
      (DefinablePred.bex_const hT hP₀
        ((hne.reindex fun | 0 => 2 | _ => 1).and
          ((hne.reindex fun | 0 => 3 | _ => 0).and
            (Delta0Pred.pair_mem_const hT hN hle 1 0).toDefinable)))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ, Function.comp_apply]
  exact pairSep_mem hd (normDomRel_mem hP₀ hone) (normDomRel_mem hP₀ hone)

/-- `normDomRel P₀ one` lies in `H(θ)^M` whenever `P₀, one ∈ H(θ)^M`. -/
theorem normDomRel_mem_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ P₀ one : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hP₀ : P₀ ∈ heredCardLtIn M θ) (hone : one ∈ heredCardLtIn M θ) :
    normDomRel P₀ one ∈ heredCardLtIn M θ := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have honeM := ((mem_heredCardLtIn hθM hθReg.1).mp hone).1
  obtain ⟨hP₀M, κ, hκθ, htcP_inj⟩ := (mem_heredCardLtIn hθM hθReg.1).mp hP₀
  have hndM : normDomRel P₀ one ∈ M := normDomRel_mem hP₀M honeM
  let nonEmpty := ZFSet.sep (fun x ↦ x ≠ ∅) (normDomRel P₀ one)
  have hneM : nonEmpty ∈ M :=
    sep_mem_of_definable (P := fun x ↦ x ≠ ∅)
      ((DefinablePred.eq_const (empty_mem M) 0).not.of_iff fun _ _ ↦ Iff.rfl) hndM
  have hsing : Definable2 M fun x p ↦ x = ({p} : ZFSet.{u}) :=
    (DefinablePred.all ((DefinablePred.mem hN 0 1).iff (DefinablePred.eq hN 0 2))).of_iff
      fun ρ hρ ↦ by
        simp only [envCons_zero, envCons_succ]
        constructor
        · intro h; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ M
          · rw [ZFSet.mem_singleton]; exact h z hz
          · exact ⟨fun hm ↦ (hz (hT (hρ 0) hm)).elim,
              fun hm ↦ (hz ((ZFSet.mem_singleton.mp hm) ▸ hρ 1)).elim⟩
        · intro he z _; rw [he, ZFSet.mem_singleton]
  let g := ZFSet.pairSep (fun x p ↦ x = {p}) nonEmpty P₀
  have hgM : g ∈ M := pairSep_mem hsing hneM hP₀M
  have hgInj : IsInjection nonEmpty P₀ g :=
    ⟨⟨pairSep_subset_prod, fun x hx ↦ by
        obtain ⟨hxnd, hxne⟩ := ZFSet.mem_sep.mp hx
        rcases (ZFSet.mem_sep.mp hxnd).2 with rfl | ⟨p, hp, _, rfl⟩
        · exact (hxne rfl).elim
        · exact ⟨p, pair_mem_pairSep_iff.mpr ⟨hx, hp, rfl⟩,
            fun _ h ↦ ZFSet.singleton_injective (pair_mem_pairSep_iff.mp h).2.2.symm⟩⟩,
     fun _ _ _ _ _ _ h1 h2 ↦
      (pair_mem_pairSep_iff.mp h1).2.2.trans (pair_mem_pairSep_iff.mp h2).2.2.symm⟩
  let empS : ZFSet.{u} := {∅}
  have hempM : empS ∈ M := singleton_mem (empty_mem M)
  have htc_sub : tc (normDomRel P₀ one) ⊆ (empS ∪ nonEmpty) ∪ tc P₀ := by
    refine tc_subset_of_isTransitive ?_ ?_
    · intro x hx
      rcases (ZFSet.mem_sep.mp hx).2 with rfl | ⟨p, hp, hne, rfl⟩
      · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl))))
      · refine ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr
          (ZFSet.mem_sep.mpr ⟨hx, fun h ↦
            ZFSet.notMem_empty p (h ▸ ZFSet.mem_singleton.mpr rfl)⟩))))
    · intro x hx y hy
      rcases ZFSet.mem_union.mp hx with hxe | hxtc
      · rcases ZFSet.mem_union.mp hxe with he | hne
        · exact (ZFSet.notMem_empty y ((ZFSet.mem_singleton.mp he) ▸ hy)).elim
        · obtain ⟨hxnd, hxne⟩ := ZFSet.mem_sep.mp hne
          rcases (ZFSet.mem_sep.mp hxnd).2 with rfl | ⟨p, hp, _, rfl⟩
          · exact (hxne rfl).elim
          · exact ZFSet.mem_union.mpr (.inr
              ((ZFSet.mem_singleton.mp hy) ▸ subset_tc P₀ hp))
      · exact ZFSet.mem_union.mpr (.inr (isTransitive_tc P₀ x hxtc hy))
  classical
  let μ := if ZFSet.omega.{u} ⊆ κ then κ else ZFSet.omega.{u}
  have hμM : μ ∈ M := by
    dsimp only [μ]; split_ifs
    · exact hT hθM hκθ
    · exact omega_mem
  have hμθ : μ ∈ θ := by
    dsimp only [μ]; split_ifs
    · exact hκθ
    · exact hωθ
  have hκOrd : κ.IsOrdinal := hθReg.1.1.mem hκθ
  have hWμ : ZFSet.omega.{u} ⊆ μ := by
    dsimp only [μ]; split_ifs with h
    · exact h
    · exact fun _ hx ↦ hx
  have hκμ : κ ⊆ μ := by
    dsimp only [μ]; split_ifs with h
    · exact fun _ hx ↦ hx
    · rcases ZFSet.IsOrdinal.mem_trichotomous hκOrd isOrdinal_omega with hlt | heq | hgt
      · exact isOrdinal_omega.isTransitive κ hlt
      · exact heq ▸ fun _ hx ↦ hx
      · exact (h (hκOrd.isTransitive _ hgt)).elim
  have hcard_μ : IsCardinalIn M (cardIn M μ) := isCardinalIn_cardIn hμM
  have hω_card : IsCardinalIn M ZFSet.omega.{u} := isCardinalIn_alephNatIn 0
  have hW_cμ : ZFSet.omega.{u} ⊆ cardIn M μ := by
    have hinj := hasInjectionIn_trans omega_mem hμM (cardIn_mem hμM)
      (hasInjectionIn_of_subset omega_mem hWμ) (hasInjectionIn_cardIn hμM)
    rcases ZFSet.IsOrdinal.mem_trichotomous isOrdinal_omega hcard_μ.1 with hlt | heq | hgt
    · exact hcard_μ.1.isTransitive _ hlt
    · exact heq ▸ fun _ hx ↦ hx
    · exact (hω_card.2 _ hgt hinj).elim
  have hcμ_θ : cardIn M μ ∈ θ :=
    (cardIn_mem_iff hμM hθM hθReg.1.1).mpr ⟨μ, hμθ, hasInjectionIn_of_subset hμM fun _ h ↦ h⟩
  have hemp_cμ : HasInjectionIn M empS (cardIn M μ) :=
    hasInjectionIn_trans hempM omega_mem (cardIn_mem hμM)
      (hasInjectionIn_of_subset hempM fun _ hx ↦ by
        rw [ZFSet.mem_singleton.mp hx]; exact ZFSet.omega_zero)
      (hasInjectionIn_of_subset omega_mem hW_cμ)
  have htc_cμ : HasInjectionIn M (tc P₀) (cardIn M μ) :=
    hasInjectionIn_trans (tc_mem hP₀M) (hT hθM hκθ) (cardIn_mem hμM) htcP_inj
      (hasInjectionIn_trans (hT hθM hκθ) hμM (cardIn_mem hμM)
        (hasInjectionIn_of_subset (hT hθM hκθ) hκμ) (hasInjectionIn_cardIn hμM))
  have hne_cμ : HasInjectionIn M nonEmpty (cardIn M μ) :=
    hasInjectionIn_trans hneM (tc_mem hP₀M) (cardIn_mem hμM)
      (hasInjectionIn_trans hneM hP₀M (tc_mem hP₀M) ⟨g, hgM, hgInj⟩
        (hasInjectionIn_of_subset hP₀M (subset_tc P₀)))
      htc_cμ
  have hU_cμ : HasInjectionIn M ((empS ∪ nonEmpty) ∪ tc P₀) (cardIn M μ) :=
    hasInjectionIn_union_of_card (cardIn_mem hμM) hcard_μ hW_cμ
      (union_mem hempM hneM) (tc_mem hP₀M)
      (hasInjectionIn_union_of_card (cardIn_mem hμM) hcard_μ hW_cμ hempM hneM hemp_cμ hne_cμ)
      htc_cμ
  exact (mem_heredCardLtIn hθM hθReg.1).mpr
    ⟨hndM, cardIn M μ, hcμ_θ,
      hasInjectionIn_trans (tc_mem hndM) (union_mem (union_mem hempM hneM) (tc_mem hP₀M))
        (cardIn_mem hμM) (hasInjectionIn_of_subset (tc_mem hndM) htc_sub) hU_cμ⟩

/-- `normLeRel P₀ le one` lies in `H(θ)^M` whenever `P₀, le, one ∈ H(θ)^M`. -/
theorem normLeRel_mem_heredCardLtIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ P₀ le one : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    (hP₀ : P₀ ∈ heredCardLtIn M θ) (hle : le ∈ heredCardLtIn M θ)
    (hone : one ∈ heredCardLtIn M θ) :
    normLeRel P₀ le one ∈ heredCardLtIn M θ := by
  have hndH := normDomRel_mem_heredCardLtIn hθM hθReg hωθ hP₀ hone
  have hmem := normLeRel_mem
    ((mem_heredCardLtIn hθM hθReg.1).mp hP₀).1
    ((mem_heredCardLtIn hθM hθReg.1).mp hle).1
    ((mem_heredCardLtIn hθM hθReg.1).mp hone).1
  exact subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hmem
    (prod_mem_heredCardLtIn hθM hθReg hωθ hndH hndH) pairSep_subset_prod

/-- `(normPoset P).P` belongs to `H(θ)^M` whenever `P.P ∈ H(θ)^M`. -/
theorem normPoset_P_mem_heredCardLtIn {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hP : P.P ∈ heredCardLtIn M.carrier θ) :
    (normPoset P).P ∈ heredCardLtIn M.carrier θ :=
  normDomRel_mem_heredCardLtIn hθM hθReg hωθ hP
    (heredCardLtIn_isTransitive hθM hθReg.1 _ hP P.one_mem_P)

/-- `(normPoset P).le` belongs to `H(θ)^M` whenever `P.P ∈ H(θ)^M` and `P.le ∈ H(θ)^M`. -/
theorem normPoset_le_mem_heredCardLtIn {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hP : P.P ∈ heredCardLtIn M.carrier θ)
    (hLe : P.le ∈ heredCardLtIn M.carrier θ) :
    (normPoset P).le ∈ heredCardLtIn M.carrier θ :=
  normLeRel_mem_heredCardLtIn hθM hθReg hωθ hP hLe
    (heredCardLtIn_isTransitive hθM hθReg.1 _ hP P.one_mem_P)

/-! ### 3. `HThetaTerm` and `HThetaFormula` for `normPoset` -/

/-- `HThetaTerm` for `normDomRel (tP ρ) (tone ρ)` (i.e. `(normPoset _).P`). -/
theorem hthetaTerm_normPoset_P {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {tP tone : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htP : HThetaTerm M θ tP) (ht1 : HThetaTerm M θ tone) :
    HThetaTerm M θ (fun ρ ↦ normDomRel (tP ρ) (tone ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = normDomRel (ρ 1) (ρ 2)) := by
    have hspec : HThetaFormula M θ (fun ρ ↦
        ∀ x ∈ heredCardLtIn M θ, x ∈ ρ 0 ↔
          x = ∅ ∨ ∃ p ∈ ρ 1, p ≠ ρ 2 ∧ x = {p}) :=
      HThetaFormula.all ((HThetaFormula.memVar 0 1).iff
        ((HThetaFormula.eq (HThetaTerm.var 0) (HThetaTerm.empty hθM hθReg.1 hωθ)).or
          (HThetaFormula.bex hθM hθReg.1 2
            ((HThetaFormula.neVar 0 4).and
              (HThetaFormula.eq (HThetaTerm.var 1)
                (HThetaTerm.singleton hθM hθReg hωθ (HThetaTerm.var 0)))))))
    exact hspec.of_iff fun ρ hρ ↦ by
      have hsub : ∀ x, x ∈ normDomRel (ρ 1) (ρ 2) ↔
          x = ∅ ∨ ∃ p ∈ ρ 1, p ≠ ρ 2 ∧ x = {p} := fun x ↦ by
        rw [normDomRel, ZFSet.mem_sep]
        refine ⟨And.right, fun h ↦ ⟨?_, h⟩⟩
        rcases h with rfl | ⟨p, hp, _, rfl⟩
        · exact ZFSet.mem_insert _ _
        · exact ZFSet.mem_insert_of_mem _
            (ZFSet.mem_powerset.mpr fun _ hz ↦ (ZFSet.mem_singleton.mp hz) ▸ hp)
      have hndH : ∀ x, x ∈ normDomRel (ρ 1) (ρ 2) → x ∈ heredCardLtIn M θ := fun x hx ↦ by
        rcases (hsub x).mp hx with rfl | ⟨p, hp, _, rfl⟩
        · exact empty_mem_heredCardLtIn hθM hθReg.1 hωθ
        · exact singleton_mem_heredCardLtIn hθM hθReg hωθ (hHTrans _ (hρ 1) hp)
      constructor
      · intro hall; refine ZFSet.ext fun x ↦ ?_
        by_cases hx : x ∈ heredCardLtIn M θ
        · exact (hall x hx).trans (hsub x).symm
        · exact ⟨fun h ↦ (hx (hHTrans _ (hρ 0) h)).elim, fun h ↦ (hx (hndH x h)).elim⟩
      · intro he x _; rw [he]; exact hsub x
  exact ⟨fun ρ hρ ↦ normDomRel_mem_heredCardLtIn hθM hθReg hωθ (htP.mem ρ hρ) (ht1.mem ρ hρ),
    HThetaFormula.app₃ (R := fun y P o ↦ y = normDomRel P o) hrel
      (HThetaTerm.var 0) htP.shift ht1.shift⟩

/-- `HThetaTerm` for `normLeRel (tP ρ) (tLe ρ) (tone ρ)` (i.e. `(normPoset _).le`). -/
theorem hthetaTerm_normPoset_le {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) {tP tLe tone : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htP : HThetaTerm M θ tP) (htLe : HThetaTerm M θ tLe) (ht1 : HThetaTerm M θ tone) :
    HThetaTerm M θ (fun ρ ↦ normLeRel (tP ρ) (tLe ρ) (tone ρ)) := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hrel : HThetaFormula M θ (fun ρ ↦ ρ 0 = normLeRel (ρ 1) (ρ 2) (ρ 3)) := by
    have hspec : HThetaFormula M θ (fun ρ ↦
        ∀ z ∈ heredCardLtIn M θ, z ∈ ρ 0 ↔
          ∃ p ∈ ρ 1, ∃ q ∈ ρ 1,
            z = ZFSet.pair (normElem (ρ 3) p) (normElem (ρ 3) q) ∧
            ZFSet.pair p q ∈ ρ 2) :=
      HThetaFormula.all ((HThetaFormula.memVar 0 1).iff
        (HThetaFormula.bex hθM hθReg.1 2
          (HThetaFormula.bex hθM hθReg.1 3
            ((HThetaFormula.eq (HThetaTerm.var 2)
                (HThetaTerm.pair hθM hθReg hωθ
                  (hthetaTerm_normElem hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 1))
                  (hthetaTerm_normElem hθM hθReg hωθ (HThetaTerm.var 6) (HThetaTerm.var 0)))).and
              (HThetaFormula.of_poset_le hθM hθReg.1 (HThetaTerm.var 5)
                (HThetaTerm.var 1) (HThetaTerm.var 0))))))
    exact hspec.of_iff fun ρ hρ ↦ by
      have hsub : ∀ z, z ∈ normLeRel (ρ 1) (ρ 2) (ρ 3) ↔
          ∃ p ∈ ρ 1, ∃ q ∈ ρ 1,
            z = ZFSet.pair (normElem (ρ 3) p) (normElem (ρ 3) q) ∧
            ZFSet.pair p q ∈ ρ 2 := fun z ↦ by
        rw [normLeRel, ZFSet.mem_pairSep]
        constructor
        · rintro ⟨_, _, _, _, rfl, p, hp, q, hq, rfl, rfl, hle⟩
          exact ⟨p, hp, q, hq, rfl, hle⟩
        · rintro ⟨p, hp, q, hq, rfl, hle⟩
          have hmem_d : ∀ r ∈ ρ 1, normElem (ρ 3) r ∈ normDomRel (ρ 1) (ρ 3) := fun r hr ↦ by
            rw [normDomRel, ZFSet.mem_sep]
            by_cases h : r = ρ 3
            · simp only [normElem, h, ↓reduceIte]
              exact ⟨ZFSet.mem_insert _ _, .inl trivial⟩
            · simp only [normElem, h, ↓reduceIte]
              exact ⟨ZFSet.mem_insert_of_mem _ (ZFSet.mem_powerset.mpr fun _ hz ↦
                (ZFSet.mem_singleton.mp hz) ▸ hr), .inr ⟨r, hr, h, rfl⟩⟩
          exact ⟨normElem (ρ 3) p, hmem_d p hp, normElem (ρ 3) q, hmem_d q hq,
            rfl, p, hp, q, hq, rfl, rfl, hle⟩
      have hleH : ∀ z, z ∈ normLeRel (ρ 1) (ρ 2) (ρ 3) → z ∈ heredCardLtIn M θ := fun z hz ↦ by
        obtain ⟨p, hp, q, hq, rfl, -⟩ := (hsub z).mp hz
        exact pair_mem_heredCardLtIn hθM hθReg hωθ
          (normElemFn_mem_heredCardLtIn_h hθM hθReg hωθ (hHTrans _ (hρ 1) hp))
          (normElemFn_mem_heredCardLtIn_h hθM hθReg hωθ (hHTrans _ (hρ 1) hq))
      constructor
      · intro hall; refine ZFSet.ext fun z ↦ ?_
        by_cases hz : z ∈ heredCardLtIn M θ
        · exact (hall z hz).trans (hsub z).symm
        · exact ⟨fun h ↦ (hz (hHTrans _ (hρ 0) h)).elim, fun h ↦ (hz (hleH z h)).elim⟩
      · intro he z _; rw [he]; exact hsub z
  exact ⟨fun ρ hρ ↦ normLeRel_mem_heredCardLtIn hθM hθReg hωθ
      (htP.mem ρ hρ) (htLe.mem ρ hρ) (ht1.mem ρ hρ),
    HThetaFormula.app₄ (R := fun y P le o ↦ y = normLeRel P le o) hrel
      (HThetaTerm.var 0) htP.shift htLe.shift ht1.shift⟩

/-- `HThetaFormula` for ordering in `normPoset`. -/
theorem htheta_normPoset_le {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    {tLe tp tq tone : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htLe : HThetaTerm M θ tLe) (htp : HThetaTerm M θ tp)
    (htq : HThetaTerm M θ tq) (ht1 : HThetaTerm M θ tone) :
    HThetaFormula M θ (fun ρ ↦
      ZFSet.pair (normElem (tone ρ) (tp ρ)) (normElem (tone ρ) (tq ρ)) ∈ tLe ρ) :=
  HThetaFormula.of_poset_le hθM hθReg.1 htLe
    (hthetaTerm_normElem hθM hθReg hωθ ht1 htp)
    (hthetaTerm_normElem hθM hθReg hωθ ht1 htq)

/-- `HThetaFormula` for compatibility in `normPoset`. -/
theorem htheta_normPoset_compat {M : Set ZFSet.{u}} [TransitiveModel M]
    {θ : ZFSet.{u}} (hθM : θ ∈ M) (hθReg : IsRegularCardinalIn M θ)
    (hωθ : ZFSet.omega.{u} ∈ θ)
    {tP tLe tp tq tone : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (htP : HThetaTerm M θ tP) (htLe : HThetaTerm M θ tLe)
    (htp : HThetaTerm M θ tp) (htq : HThetaTerm M θ tq) (ht1 : HThetaTerm M θ tone) :
    HThetaFormula M θ (fun ρ ↦
      ∃ w ∈ tP ρ,
        ZFSet.pair w (normElem (tone ρ) (tp ρ)) ∈ tLe ρ ∧
        ZFSet.pair w (normElem (tone ρ) (tq ρ)) ∈ tLe ρ) :=
  HThetaFormula.of_poset_compat hθM hθReg.1 htP htLe
    (hthetaTerm_normElem hθM hθReg hωθ ht1 htp)
    (hthetaTerm_normElem hθM hθReg hωθ ht1 htq)

/-- `Definable2 M.carrier (normPoset P).Le`. -/
theorem definable2_normPoset_le {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Definable2 M.carrier (normPoset P).Le :=
  definable2_poset_le (normPoset P)

/-- `Definable2 M.carrier (normPoset P).Compat`. -/
theorem definable2_normPoset_compat {M : CTM.{u}} (P : ForcingPoset M.carrier) :
    Definable2 M.carrier (normPoset P).Compat :=
  definable2_poset_compat (normPoset P)

/-- `(normPoset P).P ∈ N` whenever `P.P, P.one ∈ N` in `N ≺ H(θ)^M`. -/
theorem normPoset_P_mem_N {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hP : P.P ∈ N) (hone : P.one ∈ N) :
    (normPoset P).P ∈ N := by
  have hyH : normDomRel P.P P.one ∈ heredCardLtIn M.carrier θ :=
    normPoset_P_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hP)
  have ht := hthetaTerm_normPoset_P hθM hθReg hωθ (HThetaTerm.var 0) (HThetaTerm.var 1)
  refine elem_unique_mem_of_HTheta hθM hθReg hωθ hEl ht.graph
    (l := [P.P, P.one])
    (fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl <;> assumption)
    ⟨P.P, hP⟩ hyH fun x _ ↦ ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  rw [normDomRel_eq]

/-- `(normPoset P).le ∈ N` whenever `P.P, P.le, P.one ∈ N` in `N ≺ H(θ)^M`. -/
theorem normPoset_le_mem_N {M : CTM.{u}} (P : ForcingPoset M.carrier)
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hωθ : ZFSet.omega.{u} ∈ θ) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hP : P.P ∈ N) (hLe : P.le ∈ N) (hone : P.one ∈ N) :
    (normPoset P).le ∈ N := by
  have hyH : normLeRel P.P P.le P.one ∈ heredCardLtIn M.carrier θ :=
    normPoset_le_mem_heredCardLtIn hθM hθReg hωθ (hEl.1 hP) (hEl.1 hLe)
  have ht := hthetaTerm_normPoset_le hθM hθReg hωθ
    (HThetaTerm.var 0) (HThetaTerm.var 1) (HThetaTerm.var 2)
  refine elem_unique_mem_of_HTheta hθM hθReg hωθ hEl ht.graph
    (l := [P.P, P.le, P.one])
    (fun x hx ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hx
      rcases hx with rfl | rfl | rfl <;> assumption)
    ⟨P.P, hP⟩ hyH fun x _ ↦ ?_
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  rw [normLeRel_eq]

end TopologyByExample.Forcing.Tools
