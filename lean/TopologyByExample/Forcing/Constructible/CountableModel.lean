/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.ModelTheory.Skolem
public import TopologyByExample.Forcing.Constructible.CondensationLemma
public import TopologyByExample.Forcing.Constructible.Reflection

/-!
# A countable transitive model of the axiom of constructibility

There is a countable transitive model of ZFC and the axiom of constructibility, obtained from the
constructible universe by the Löwenheim–Skolem theorem and the Mostowski collapse.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula FirstOrder FirstOrder.Language
open scoped Cardinal

/-- Subtype representing Gödel's constructible class `L` as a `setLang`-structure. -/
private abbrev LObj : Type (u + 1) := { x : ZFSet.{u} // x ∈ constructibleClass.{u} }

private instance instSetLangStructureLObj : setLang.Structure LObj.{u} where
  funMap f := Empty.elim f
  RelMap {n} r xs :=
    match n, r with
    | 2, () => (xs 0).val ∈ (xs 1).val

private theorem realize_varTerm_substructure_L {S : setLang.Substructure LObj.{u}}
    {m n i : ℕ} (hi : i < m + 1 + n)
    {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}}
    (hxs : ∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val.val)
    (hv : ∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val.val) :
    ((varTerm m n i).realize (Sum.elim v xs)).val.val = ρ i := by
  unfold varTerm
  split_ifs with h₁ h₂
  · simp only [Term.realize_var, Sum.elim_inr]
    exact (hxs i h₁).symm
  · simp only [Term.realize_var, Sum.elim_inl]
    exact (hv i (by omega) hi).symm
  · omega

private theorem realize_toBoundedFormula_substructure_L {S : setLang.Substructure LObj.{u}}
    {m : ℕ} :
    ∀ {n : ℕ} (φ : ZFFormula), φ.freeBound ≤ m + 1 + n →
      ∀ {v : Fin (m + 1) → S} {xs : Fin n → S} {ρ : ℕ → ZFSet.{u}},
      (∀ j (hj : j < n), ρ j = (xs ⟨n - 1 - j, by omega⟩).val.val) →
      (∀ j (hj₁ : n ≤ j) (hj₂ : j < m + 1 + n), ρ j = (v ⟨j - n, by omega⟩).val.val) →
      ((toBoundedFormula m n φ).Realize v xs ↔
        Realize (Subtype.val '' (S : Set LObj.{u})) φ ρ)
  | n, .mem i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i) ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j) ((le_max_right _ _).trans hbd)
    have hti := realize_varTerm_substructure_L (S := S) hi hxs hv
    have htj := realize_varTerm_substructure_L (S := S) hj hxs hv
    simp only [toBoundedFormula, BoundedFormula.realize_rel]
    change (((varTerm m n i).realize (Sum.elim v xs)).val.val ∈
        ((varTerm m n j).realize (Sum.elim v xs)).val.val) ↔ ρ i ∈ ρ j
    rw [hti, htj]
  | n, .eq i j, hbd, v, xs, ρ, hxs, hv => by
    have hi : i < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self i) ((le_max_left _ _).trans hbd)
    have hj : j < m + 1 + n := lt_of_lt_of_le (Nat.lt_succ_self j) ((le_max_right _ _).trans hbd)
    have hti := realize_varTerm_substructure_L (S := S) hi hxs hv
    have htj := realize_varTerm_substructure_L (S := S) hj hxs hv
    simp only [toBoundedFormula, BoundedFormula.realize_bdEqual]
    rw [show (((varTerm m n i).realize (Sum.elim v xs)) =
          ((varTerm m n j).realize (Sum.elim v xs))) ↔
        ((varTerm m n i).realize (Sum.elim v xs)).val.val =
          ((varTerm m n j).realize (Sum.elim v xs)).val.val from
      ⟨fun h => congrArg (fun x => x.val.val) h, fun h => Subtype.ext (Subtype.ext h)⟩,
      hti, htj]
    rfl
  | n, .not φ, hbd, v, xs, ρ, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_not, realize_not]
    exact not_congr (realize_toBoundedFormula_substructure_L φ hbd hxs hv)
  | n, .and φ ψ, hbd, v, xs, ρ, hxs, hv => by
    simp only [toBoundedFormula, BoundedFormula.realize_inf, realize_and]
    exact and_congr
      (realize_toBoundedFormula_substructure_L φ ((le_max_left _ _).trans hbd) hxs hv)
      (realize_toBoundedFormula_substructure_L ψ ((le_max_right _ _).trans hbd) hxs hv)
  | n, .ex φ, hbd, v, xs, ρ, hxs, hv => by
    have hbd' : φ.freeBound ≤ m + 1 + (n + 1) := by simp only [ZFFormula.freeBound] at hbd; omega
    simp only [toBoundedFormula, BoundedFormula.realize_ex, realize_ex]
    constructor
    · rintro ⟨a, ha⟩
      refine ⟨a.val.val, ⟨a.val, a.prop, rfl⟩,
        (realize_toBoundedFormula_substructure_L φ hbd' (v := v) (xs := Fin.snoc xs a)
          (ρ := envCons a.val.val ρ) ?_ ?_).mp ha⟩
      · intro j hj
        cases j with
        | zero => simp only [envCons_zero, Fin.snoc, add_tsub_cancel_right, tsub_zero,
            lt_self_iff_false, ↓reduceDIte, Nat.add_one_sub_one, Nat.sub_zero, cast_eq]
        | succ j =>
          have hj' : j < n := Nat.lt_of_succ_lt_succ hj
          have hidx : (⟨n - 1 - j, by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := rfl
          have hsub : n + 1 - 1 - (j + 1) = n - 1 - j := by omega
          simp only [envCons_succ, hsub, hidx, Fin.snoc_castSucc]
          exact hxs j hj'
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hsub : j + 1 - (n + 1) = j - n := by omega
          simp only [envCons_succ, hsub]
          exact hv j (by omega) (by omega)
    · rintro ⟨x, ⟨a, haS, rfl⟩, hR⟩
      refine ⟨⟨a, haS⟩,
        (realize_toBoundedFormula_substructure_L φ hbd' (v := v) (xs := Fin.snoc xs ⟨a, haS⟩)
          (ρ := envCons a.val ρ) ?_ ?_).mpr hR⟩
      · intro j hj
        cases j with
        | zero => simp only [envCons_zero, Fin.snoc, add_tsub_cancel_right, tsub_zero,
            lt_self_iff_false, ↓reduceDIte, Nat.add_one_sub_one, Nat.sub_zero, cast_eq]
        | succ j =>
          have hj' : j < n := Nat.lt_of_succ_lt_succ hj
          have hidx : (⟨n - 1 - j, by omega⟩ : Fin (n + 1)) =
              Fin.castSucc ⟨n - 1 - j, by omega⟩ := rfl
          have hsub : n + 1 - 1 - (j + 1) = n - 1 - j := by omega
          simp only [envCons_succ, hsub, hidx, Fin.snoc_castSucc]
          exact hxs j hj'
      · intro j hj₁ hj₂
        cases j with
        | zero => omega
        | succ j =>
          have hsub : j + 1 - (n + 1) = j - n := by omega
          simp only [envCons_succ, hsub]
          exact hv j (by omega) (by omega)

private theorem realize_elementarySubstructure_L (S : setLang.ElementarySubstructure LObj.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ Subtype.val '' (S : Set LObj.{u})) :
    Realize (Subtype.val '' (S : Set LObj.{u})) φ ρ ↔ Realize constructibleClass.{u} φ ρ := by
  let m := φ.freeBound
  let v : Fin (m + 1) → S := fun k =>
    ⟨(hρ k.val).choose, (hρ k.val).choose_spec.1⟩
  have hvS : ∀ j (_ : 0 ≤ j) (hj₂ : j < m + 1 + 0), ρ j = (v ⟨j - 0, by omega⟩).val.val :=
    fun j _ hj₂ => ((hρ j).choose_spec.2).symm
  have h1 := realize_toBoundedFormula_substructure_L (S := S.toSubstructure) (m := m) (n := 0)
    φ (by omega) (v := v) (xs := Fin.elim0) (ρ := ρ) (fun _ h => (Nat.not_lt_zero _ h).elim) hvS
  have hTop : Subtype.val '' ((⊤ : setLang.Substructure LObj.{u}) : Set LObj.{u}) =
      constructibleClass.{u} := by
    ext z; simp only [Set.mem_image, Substructure.coe_top, Set.mem_univ, true_and]
    exact ⟨fun ⟨a, ha⟩ => ha ▸ a.prop, fun hz => ⟨⟨z, hz⟩, rfl⟩⟩
  let vTop : Fin (m + 1) → (⊤ : setLang.Substructure LObj.{u}) := fun k => ⟨(v k).val, trivial⟩
  have h2 := realize_toBoundedFormula_substructure_L (S := (⊤ : setLang.Substructure LObj.{u}))
    (m := m) (n := 0) φ (by omega) (v := vTop) (xs := Fin.elim0) (ρ := ρ)
    (fun _ h => (Nat.not_lt_zero _ h).elim) hvS
  rw [hTop] at h2
  have hTop_eq : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ v) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize vTop Fin.elim0 := by
    change Formula.Realize (toBoundedFormula m 0 φ) (Subtype.val ∘ v) ↔
      Formula.Realize (toBoundedFormula m 0 φ) vTop
    exact (Substructure.realize_formula_top (L := setLang) (M := LObj.{u})
      (φ := toBoundedFormula m 0 φ) (v := vTop)).symm
  have hElem : (toBoundedFormula m 0 φ).Realize (Subtype.val ∘ v) Fin.elim0 ↔
      (toBoundedFormula m 0 φ).Realize v Fin.elim0 :=
    S.isElementary (toBoundedFormula m 0 φ) v
  exact h1.symm.trans (hElem.symm.trans (hTop_eq.trans h2))

private theorem isExtensionalIn_elementarySubstructure_L
    (S : setLang.ElementarySubstructure LObj.{u}) :
    IsExtensionalIn (Subtype.val '' (S : Set LObj.{u})) := by
  let Sc := Subtype.val '' (S : Set LObj.{u})
  intro x hx y hy hxy
  have h0Sc : (∅ : ZFSet.{u}) ∈ Sc := by
    have hL : Realize constructibleClass.{u} (.ex (ZFFormula.isEmpty 0)) (fun _ => x) :=
      ⟨∅, TransitiveModel.empty_mem constructibleClass.{u},
        (realize_isEmpty isTransitiveClass_constructibleClass
          (TransitiveModel.empty_mem constructibleClass.{u})).mpr rfl⟩
    rw [← realize_elementarySubstructure_L S _ _ (fun _ => hx)] at hL
    obtain ⟨e, heSc, he0⟩ := hL
    have heL := (realize_elementarySubstructure_L S (ZFFormula.isEmpty 0) (envCons e (fun _ => x))
      (fun i => by cases i <;> assumption)).mp he0
    have heEq : e = ∅ := (realize_isEmpty isTransitiveClass_constructibleClass
      (by obtain ⟨a, _, rfl⟩ := heSc; exact a.prop)).mp heL
    exact heEq ▸ heSc
  let extF : ZFFormula :=
    (ZFFormula.all ((ZFFormula.mem 0 1).iff (ZFFormula.mem 0 2))).imp (.eq 0 1)
  have hρ : ∀ i, envOfList [x, y] i ∈ Sc := fun i => by
    rcases i with _ | _ | i <;> [exact hx; exact hy; exact h0Sc]
  have hL : Realize constructibleClass.{u} extF (envOfList [x, y]) := by
    simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
      envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    intro h
    obtain ⟨ax, _, rfl⟩ := hx; obtain ⟨ay, _, rfl⟩ := hy
    ext z
    exact ⟨fun hz => (h z (isTransitiveClass_constructibleClass ax.prop hz)).mp hz,
      fun hz => (h z (isTransitiveClass_constructibleClass ay.prop hz)).mpr hz⟩
  rw [← realize_elementarySubstructure_L S extF (envOfList [x, y]) hρ] at hL
  simp only [extF, realize_imp, realize_all, realize_iff, realize_mem, realize_eq,
    envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ] at hL
  exact hL hxy

private theorem mostowski_transfer_L (S : setLang.ElementarySubstructure LObj.{u})
    (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) ''
      (Subtype.val '' (S : Set LObj.{u}))) :
    ∃ ρ' : ℕ → ZFSet.{u},
      (∀ i, ρ' i ∈ Subtype.val '' (S : Set LObj.{u})) ∧
      (∀ i, ρ' i ∈ constructibleClass.{u}) ∧
      (∀ i, mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) (ρ' i) = ρ i) ∧
      (Realize (mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) ''
          (Subtype.val '' (S : Set LObj.{u}))) φ ρ ↔
        Realize constructibleClass.{u} φ ρ') := by
  classical
  let Sc := Subtype.val '' (S : Set LObj.{u})
  let π := mostowskiCollapse Sc
  have hExt : IsExtensionalIn Sc := isExtensionalIn_elementarySubstructure_L S
  let ρ' : ℕ → ZFSet.{u} := fun i => (hρ i).choose
  have hρ'Sc : ∀ i, ρ' i ∈ Sc := fun i => (hρ i).choose_spec.1
  have hρ'L : ∀ i, ρ' i ∈ constructibleClass.{u} := fun i => by
    obtain ⟨a, _, ha⟩ := hρ'Sc i; exact ha ▸ a.prop
  have hρ'eq : ∀ i, π (ρ' i) = ρ i := fun i => (hρ i).choose_spec.2
  have hcomp : π ∘ ρ' = ρ := funext hρ'eq
  refine ⟨ρ', hρ'Sc, hρ'L, hρ'eq, ?_⟩
  rw [← hcomp, realize_mostowskiCollapse_image hExt φ ρ' hρ'Sc,
    realize_elementarySubstructure_L S φ ρ' hρ'Sc]

/-- Transfer `TransitiveModel` from `constructibleClass` to the Mostowski collapse of any
elementary substructure `S ⪯ LObj`. -/
private theorem transitiveModel_mostowskiCollapse_L
    (S : setLang.ElementarySubstructure LObj.{u}) :
    TransitiveModel (mostowskiCollapse (Subtype.val '' (S : Set LObj.{u})) ''
      (Subtype.val '' (S : Set LObj.{u}))) := by
  let Sc := Subtype.val '' (S : Set LObj.{u})
  let M := mostowskiCollapse Sc '' Sc
  have hTrans : IsTransitiveClass M := isTransitiveClass_mostowskiCollapse_image Sc
  have hScNe : Sc.Nonempty := by
    have : Nonempty LObj.{u} := ⟨⟨∅, TransitiveModel.empty_mem constructibleClass.{u}⟩⟩
    obtain ⟨a⟩ := (inferInstance : Nonempty S)
    exact ⟨a.val.val, a.val, a.prop, rfl⟩
  have hMNe : M.Nonempty := hScNe.image _
  have h0M : (∅ : ZFSet.{u}) ∈ M := by
    obtain ⟨m₀, hm₀⟩ := hMNe
    obtain ⟨φ, hφ⟩ := (PureFormula.ex (PureDelta0.isEmpty.{u} 0).toPureFormula)
    obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ (fun _ => m₀) (fun _ => hm₀)
    have hL : Realize constructibleClass.{u} φ ρ' :=
      (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
        ⟨∅, TransitiveModel.empty_mem constructibleClass.{u}, rfl⟩
    obtain ⟨e, heM, rfl⟩ := (hφ M hTrans (fun _ => m₀) (fun _ => hm₀)).mp (hiff.mpr hL)
    exact heM
  refine {
    trans := hTrans
    nonempty := ⟨∅, h0M⟩
    upair_mem := fun x y hx hy => by
      have hIsUp : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ρ 0 = ({ρ 1, ρ 2} : ZFSet.{u})) :=
        ((PureDelta0.ball 0 ((PureDelta0.eq 0 2).or (PureDelta0.eq 0 3))).and
          ((PureDelta0.mem 1 0).and (PureDelta0.mem 2 0))).of_iff fun ρ => by
          constructor
          · rintro ⟨h1, h2, h3⟩; ext z; rw [ZFSet.mem_pair]
            exact ⟨fun hz => h1 z hz, fun h => h.elim (fun h => h ▸ h2) (fun h => h ▸ h3)⟩
          · intro heq; rw [heq]
            exact ⟨fun z hz => ZFSet.mem_pair.mp hz, ZFSet.mem_pair.mpr (Or.inl rfl),
              ZFSet.mem_pair.mpr (Or.inr rfl)⟩
      obtain ⟨φ, hφ⟩ := PureFormula.ex hIsUp.toPureFormula
      let ρ := envCons x (envCons y (fun _ => ∅))
      have hρ : ∀ i, ρ i ∈ M := fun i => by
        rcases i with _ | _ | i <;> [exact hx; exact hy; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ ρ hρ
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          ⟨{ρ' 0, ρ' 1}, TransitiveModel.upair_mem (hρ'L 0) (hρ'L 1), rfl⟩
      obtain ⟨u, huM, huEq⟩ := (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
      exact huEq ▸ huM
    sUnion_mem := fun x hx => by
      obtain ⟨φ, hφ⟩ := PureFormula.ex (PureDelta0.isSUnion.{u} 1 0).toPureFormula
      let ρ := envCons x (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact hx; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ ρ hρ
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          ⟨ZFSet.sUnion (ρ' 0), TransitiveModel.sUnion_mem (hρ'L 0), rfl⟩
      obtain ⟨u, huM, huEq⟩ := (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
      exact huEq ▸ huM
    omega_mem := by
      obtain ⟨φ, hφ⟩ := PureFormula.ex (PureDelta0.isOmega.{u} 0).toPureFormula
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ (fun _ => ∅) (fun _ => h0M)
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          ⟨ZFSet.omega, TransitiveModel.omega_mem, rfl⟩
      obtain ⟨w, hwM, hwEq⟩ := (hφ M hTrans (fun _ => ∅) (fun _ => h0M)).mp (hiff.mpr hL)
      exact hwEq ▸ hwM
    powerset := fun x hx => by
      let powF : ZFFormula := .ex (.all ((ZFFormula.mem 0 1).iff (ZFFormula.subset 0 2)))
      let ρ := envCons x (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact hx; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S powF ρ hρ
      have hL : Realize constructibleClass.{u} powF ρ' := by
        obtain ⟨p, hpL, hp⟩ := TransitiveModel.powerset (hρ'L 0)
        refine ⟨p, hpL, ?_⟩
        rw [realize_all]; intro y hyL
        rw [realize_iff, realize_mem, realize_subset isTransitiveClass_constructibleClass hyL]
        simpa only [envCons_succ, envCons_zero, hyL, true_and] using hp y
      obtain ⟨p, hpM, hp⟩ := hiff.mpr hL
      rw [realize_all] at hp
      refine ⟨p, hpM, fun y => ⟨fun hyp => ?_, fun ⟨hyM, hsub⟩ => ?_⟩⟩
      · have hyM := hTrans hpM hyp
        have hy := hp y hyM
        rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
        exact ⟨hyM, hy.mp hyp⟩
      · have hy := hp y hyM
        rw [realize_iff, realize_mem, realize_subset hTrans hyM] at hy
        exact hy.mpr hsub
    separation := fun φ ρ hρ a ha => by
      let sepF : ZFFormula :=
        .ex (.all ((ZFFormula.mem 0 1).iff
          (.and (.mem 0 2) (φ.reindex (fun | 0 => 0 | n + 1 => n + 3)))))
      have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by cases i <;> [exact ha; exact hρ _]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S sepF (envCons a ρ) hρa
      have hL : Realize constructibleClass.{u} sepF ρ' := by
        obtain ⟨b, hbL, hb⟩ := TransitiveModel.separation φ (fun i => ρ' (i + 1))
          (fun i => hρ'L (i + 1)) (ρ' 0) (hρ'L 0)
        refine ⟨b, hbL, ?_⟩
        rw [realize_all]; intro x hxL
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex]
        have hcongr : Realize constructibleClass.{u} φ
              (envCons x (envCons b ρ') ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize constructibleClass.{u} φ (envCons x (fun i => ρ' (i + 1))) :=
          realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr]
        exact hb x
      obtain ⟨b, hbM, hb⟩ := hiff.mpr hL
      rw [realize_all] at hb
      refine ⟨b, hbM, fun x => ⟨fun hxb => ?_, fun ⟨hxa, hφx⟩ => ?_⟩⟩
      · have hxM := hTrans hbM hxb
        have hx := hb x hxM
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
        have hcongr : Realize M φ
              (envCons x (envCons b (envCons a ρ)) ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize M φ (envCons x ρ) := realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr] at hx
        exact hx.mp hxb
      · have hxM := hTrans ha hxa
        have hx := hb x hxM
        rw [realize_iff, realize_mem, realize_and, realize_mem, realize_reindex] at hx
        have hcongr : Realize M φ
              (envCons x (envCons b (envCons a ρ)) ∘ fun | 0 => 0 | n + 1 => n + 3) ↔
            Realize M φ (envCons x ρ) := realize_congr fun i _ => by cases i <;> rfl
        rw [hcongr] at hx
        exact hx.mpr ⟨hxa, hφx⟩
    collection := fun φ ρ hρ a ha hEx => by
      let collF : ZFFormula :=
        (ZFFormula.ball 0 (.ex (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 3)))).imp
          (.ex (ZFFormula.ball 1 (ZFFormula.bex 1
            (φ.reindex (fun | 0 => 1 | 1 => 0 | n + 2 => n + 4)))))
      have hρa : ∀ i, envCons a ρ i ∈ M := fun i => by cases i <;> [exact ha; exact hρ _]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S collF (envCons a ρ) hρa
      have hL : Realize constructibleClass.{u} collF ρ' := by
        rw [realize_imp, realize_ball_of_transitive isTransitiveClass_constructibleClass (hρ'L 0)]
        intro hPrem
        have hPrem' : ∀ x ∈ ρ' 0, ∃ y ∈ constructibleClass.{u},
            Realize constructibleClass.{u} φ (envCons x (envCons y (fun i => ρ' (i + 1)))) := by
          intro x hx
          obtain ⟨y, hyL, hR⟩ := hPrem x hx
          rw [realize_reindex] at hR
          exact ⟨y, hyL, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hR⟩
        obtain ⟨b, hbL, hb⟩ := TransitiveModel.collection φ (fun i => ρ' (i + 1))
          (fun i => hρ'L (i + 1)) (ρ' 0) (hρ'L 0) hPrem'
        refine ⟨b, hbL, ?_⟩
        rw [realize_ball_of_transitive isTransitiveClass_constructibleClass (by simpa using hρ'L 0)]
        intro x hx
        rw [realize_bex_of_transitive isTransitiveClass_constructibleClass (by simpa using hbL)]
        obtain ⟨y, hyb, hR⟩ := hb x hx
        refine ⟨y, hyb, ?_⟩
        rw [realize_reindex]
        exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hR
      have hM := hiff.mpr hL
      rw [realize_imp, realize_ball_of_transitive hTrans ha] at hM
      obtain ⟨b, hbM, hb⟩ := hM fun x hx => by
        obtain ⟨y, hyM, hR⟩ := hEx x hx
        refine ⟨y, hyM, ?_⟩
        rw [realize_reindex]
        exact (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mpr hR
      rw [realize_ball_of_transitive hTrans (by exact ha)] at hb
      refine ⟨b, hbM, fun x hx => ?_⟩
      have hbx := hb x hx
      rw [realize_bex_of_transitive hTrans (by exact hbM)] at hbx
      obtain ⟨y, hyb, hR⟩ := hbx
      rw [realize_reindex] at hR
      exact ⟨y, hyb, (realize_congr fun i _ => by rcases i with _ | _ | i <;> rfl).mp hR⟩
    choice := fun a ha => by
      have hChF : PureFormula (fun T (ρ : ℕ → ZFSet.{u}) =>
          ∃ α ∈ T, ZFSet.IsOrdinal α ∧ ∃ f ∈ T, ZFSet.IsFunc α (ρ 0) f ∧
            ∀ y ∈ ρ 0, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f) :=
        PureFormula.ex ((PureDelta0.isOrdinal 0).toPureFormula.and
          (PureFormula.ex ((PureDelta0.isFunc 1 2 0).and
            (PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2)))).toPureFormula))
      obtain ⟨φ, hφ⟩ := hChF
      let ρ := envCons a (fun _ => ∅)
      have hρ : ∀ i, ρ i ∈ M := fun i => by cases i <;> [exact ha; exact h0M]
      obtain ⟨ρ', _, hρ'L, _, hiff⟩ := mostowski_transfer_L S φ ρ hρ
      have hL : Realize constructibleClass.{u} φ ρ' :=
        (hφ constructibleClass.{u} isTransitiveClass_constructibleClass ρ' hρ'L).mpr
          (TransitiveModel.choice (hρ'L 0))
      exact (hφ M hTrans ρ hρ).mp (hiff.mpr hL)
  }

/-- **Existence of a Countable Transitive Model of `ZFC + V = L`**: there exists a countable
transitive model `M : CTM.{u}` satisfying `axL.{u}` (hence Gödel's Condensation Lemma, GCH,
`◇*`, and `◇` all hold in `M`). -/
theorem exists_ctm_axL : ∃ M : CTM.{u}, Satisfies M.carrier axL.{u} := by
  have hInf : Infinite LObj.{u} :=
    Infinite.of_injective
      (fun n : ℕ => (⟨zfNat.{u} n, ⟨Ordinal.omega0, zfNat_mem_lStage_omega n⟩⟩ : LObj.{u}))
      fun _ _ h => zfNat_injective (congrArg Subtype.val h)
  have h1 : Cardinal.aleph0 ≤ (Cardinal.aleph0 : Cardinal.{0}) := le_rfl
  have h2 : Cardinal.lift.{0} #(∅ : Set LObj.{u}) ≤
      Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) := by simp only [Cardinal.mk_eq_zero,
          Cardinal.lift_uzero, Cardinal.lift_aleph0, zero_le]
  have h3 : Cardinal.lift.{0} setLang.card ≤
      Cardinal.lift.{0} (Cardinal.aleph0 : Cardinal.{0}) := by simpa only [Cardinal.lift_eq_id,
          id_eq] using setLang_card_le_aleph0
  have h4 : Cardinal.lift.{u + 1} (Cardinal.aleph0 : Cardinal.{0}) ≤
      Cardinal.lift.{0} #LObj.{u} := by simp only [Cardinal.lift_aleph0, Cardinal.lift_uzero,
          Cardinal.aleph0_le_mk]
  obtain ⟨S, -, hcard⟩ :=
    FirstOrder.Language.exists_elementarySubstructure_card_eq
      (L := setLang) (M := LObj.{u}) ∅ Cardinal.aleph0 h1 h2 h3 h4
  have hS_cnt : (S : Set LObj.{u}).Countable := by
    rw [Set.countable_iff_exists_injective]
    have hmk : #S = Cardinal.aleph0 := by simpa only [Cardinal.lift_uzero,
        Cardinal.lift_aleph0] using hcard
    exact Set.countable_iff_exists_injective.mp
      (by simpa only using Cardinal.le_aleph0_iff_set_countable.mp hmk.le)
  let Sc : Set ZFSet.{u} := Subtype.val '' (S : Set LObj.{u})
  let M : Set ZFSet.{u} := mostowskiCollapse Sc '' Sc
  have hTM : TransitiveModel M := transitiveModel_mostowskiCollapse_L S
  have hCnt : M.Countable := (hS_cnt.image Subtype.val).image (mostowskiCollapse Sc)
  refine ⟨⟨M, hCnt⟩, ?_⟩
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  obtain ⟨ρ', _, _, _, hiff⟩ := mostowski_transfer_L S axL.{u} (fun _ => ∅) (fun _ => h0M)
  rw [← realize_of_isSentence isSentence_axL (fun _ => ∅), hiff,
    realize_of_isSentence isSentence_axL ρ']
  exact satisfies_axL_constructibleClass

end TopologyByExample.Forcing
