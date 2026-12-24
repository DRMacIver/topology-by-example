/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceInd

/-!
# Outside-vertex pattern decomposition for `m > 0` Borel choices

Formalizes the finite pattern partition of `tuples V X (zfNat (r + m))` from
`notes/forcing/eight-models/guides.md` lines 77–116 ("Borel choices"):

1. `PatSym r j`: one symbol per inner coordinate `i : Fin m` — either a
   constant `d : ZFSet` (from the countable hitting set `D`), an outer
   coordinate `p : Fin r`, or a fresh outside vertex `q : Fin j`.
2. `OutsidePat r m j`: a surjective assignment `Fin m → PatSym r j` onto
   `Fin j` (so every fresh vertex `q : Fin j` actually occurs in the tuple).
3. `OutsidePat.eval`: instantiates `(a, z)` (`a ∈ X^r`, `z ∈ X^j`) into the
   resulting `(r + m)`-tuple `concatTuple r m a u`.
4. `OutsidePat.cell`: the subset of `tuples V X (zfNat (r + m))` matching
   pattern `π` with `z_0 <_{lex} ... <_{lex} z_{j-1}` and every `z_q` outside
   `D ∪ ran a`.
5. `OutsidePat.cell_borel`: every pattern cell belongs to
   `borel V X (zfNat (r + m))`.
6. `OutsidePat.exists_pat`: every `t ∈ tuples V X (zfNat (r + m))` belongs
   to some cell `(j, π)` with `j ≤ m` (proved using the strict linear order
   `lexLt` on `X ⊆ omegaFunsIn V`).
7. `OutsidePat.substLast`: substituting the `lexLt`-largest fresh vertex
   `j'` with a constant `d ∈ D` yields a pattern of strictly smaller outside
   count `j'`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V5 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Pattern symbols and outside-vertex patterns -/

/-- A pattern symbol for an inner coordinate relative to a countable set `D`,
`r` outer parameters, and `j` fresh vertices outside `D ∪ ran a`. -/
inductive PatSym (r j : ℕ) : Type (u + 1)
  | const (d : ZFSet.{u})
  | outer (p : Fin r)
  | fresh (q : Fin j)

/-- A pattern assigning each of `m` inner coordinates to a symbol in `D`,
`Fin r`, or `Fin j`, with every fresh index `q : Fin j` occurring at least once. -/
structure OutsidePat (D : ZFSet.{u}) (r m j : ℕ) : Type (u + 1) where
  /-- Assignment of a symbol to each inner coordinate. -/
  sym : Fin m → PatSym r j
  /-- Every constant symbol lies in `D`. -/
  const_mem : ∀ i d, sym i = .const d → d ∈ D
  /-- Every fresh index `q : Fin j` is used by some coordinate `i : Fin m`. -/
  fresh_surj : ∀ q : Fin j, ∃ i : Fin m, sym i = .fresh q

namespace OutsidePat

/-- Choose a canonical witness index `i : Fin m` for each fresh vertex `q : Fin j`. -/
def freshWitness {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j) (q : Fin j) : Fin m :=
  (π.fresh_surj q).choose

/-- `π.sym (π.freshWitness q) = .fresh q`. -/
theorem sym_freshWitness {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j) (q : Fin j) :
    π.sym (π.freshWitness q) = .fresh q :=
  (π.fresh_surj q).choose_spec

/-- Evaluate a single pattern symbol on `(a, z)`. -/
def evalSym {r j : ℕ} (a z : ZFSet.{u}) : PatSym r j → ZFSet.{u}
  | .const d => d
  | .outer p => apply a (zfNat p.val)
  | .fresh q => apply z (zfNat q.val)

/-- Evaluate a pattern `π` on `(a, z)` to produce an `m`-tuple `u`. -/
def evalInner {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j)
    (a z : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq m fun i ↦ evalSym a z (π.sym i)

/-- `π.evalInner a z ∈ tuples V X (zfNat m)`. -/
theorem evalInner_mem_tuples (hx : X ∈ V) {D : ZFSet.{u}} (hDX : D ⊆ X)
    {r m j : ℕ} (π : OutsidePat D r m j) {a z : ZFSet.{u}}
    (hat : a ∈ tuples V X (zfNat r)) (hzt : z ∈ tuples V X (zfNat j)) :
    π.evalInner a z ∈ tuples V X (zfNat m) := by
  refine (mem_tuples hx (zfNat_mem_omega m)).mpr (tuple_func fun i ↦ ?_)
  cases h : π.sym i with
  | const d => exact hDX (π.const_mem i d h)
  | outer p =>
    exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega r)).mp hat) (index_mem p)
  | fresh q =>
    exact apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega j)).mp hzt) (index_mem q)

/-- Evaluate a pattern `π` on `(a, z)` to produce the full `(r + m)`-tuple. -/
def eval {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j)
    (a z : ZFSet.{u}) : ZFSet.{u} :=
  concatTuple r m a (π.evalInner a z)

/-- The condition that `t ∈ tuples V X (zfNat (r + m))` matches pattern `π`
with its fresh witnesses strictly increasing in `lexLt` and outside `D ∪ ran a`. -/
def matchesPat {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j) (t : ZFSet.{u}) : Prop :=
  (∀ i : Fin m,
    match π.sym i with
    | .const d => apply t (zfNat (r + i.val)) = d
    | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
    | .fresh q => apply t (zfNat (r + i.val)) = apply t (zfNat (r + (π.freshWitness q).val))) ∧
  (∀ q : Fin j, apply t (zfNat (r + (π.freshWitness q).val)) ∉ D) ∧
  (∀ q : Fin j, ∀ p : Fin r,
    apply t (zfNat (r + (π.freshWitness q).val)) ≠ apply t (zfNat p.val)) ∧
  (∀ q₁ q₂ : Fin j, q₁.val < q₂.val →
    lexLt (apply t (zfNat (r + (π.freshWitness q₁).val)))
      (apply t (zfNat (r + (π.freshWitness q₂).val))))

/-- The pattern cell `Cell(j, π) ⊆ tuples V X (zfNat (r + m))`. -/
def cell (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) {D : ZFSet.{u}} {r m j : ℕ}
    (π : OutsidePat D r m j) : ZFSet.{u} :=
  ZFSet.sep π.matchesPat (tuples V X (zfNat (r + m)))

/-- Every pattern cell `π.cell V X` belongs to `borel V X (zfNat (r + m))`. -/
theorem cell_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {D : ZFSet.{u}} (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D)
    {r m j : ℕ} (π : OutsidePat D r m j) :
    π.cell V X ∈ borel V X (zfNat (r + m)) := by
  have h1 : ZFSet.sep (fun t ↦ ∀ i : Fin m,
      match π.sym i with
      | .const d => apply t (zfNat (r + i.val)) = d
      | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
      | .fresh q => apply t (zfNat (r + i.val)) = apply t (zfNat (r + (π.freshWitness q).val)))
      (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
    have hfin : ∀ (s : Finset (Fin m)),
        ZFSet.sep (fun t ↦ ∀ i ∈ s,
          match π.sym i with
          | .const d => apply t (zfNat (r + i.val)) = d
          | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
          | .fresh q => apply t (zfNat (r + i.val)) =
              apply t (zfNat (r + (π.freshWitness q).val)))
          (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        have hEq : ZFSet.sep (fun _ ↦ ∀ i ∈ (∅ : Finset (Fin m)),
            match π.sym i with
            | .const _ => True | .outer _ => True | .fresh _ => True)
            (tuples V X (zfNat (r + m))) = tuples V X (zfNat (r + m)) := by
          ext t; simp
        convert tuples_mem_borel' hx (r + m) using 1
        ext t; simp
      | cons i s hi ih =>
        have hi_b : ZFSet.sep (fun t ↦
            match π.sym i with
            | .const d => apply t (zfNat (r + i.val)) = d
            | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
            | .fresh q => apply t (zfNat (r + i.val)) =
                apply t (zfNat (r + (π.freshWitness q).val)))
            (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
          cases hs : π.sym i with
          | const d =>
            exact borel_eq_const hx hreals (index_mem ⟨r + i.val, by omega⟩)
              (hDX (π.const_mem i d hs))
          | outer p =>
            exact borel_eq_coords hx hreals (index_mem ⟨r + i.val, by omega⟩)
              (index_mem ⟨p.val, by omega⟩)
          | fresh q =>
            exact borel_eq_coords hx hreals (index_mem ⟨r + i.val, by omega⟩)
              (index_mem ⟨r + (π.freshWitness q).val, by omega⟩)
        have hEq : ZFSet.sep (fun t ↦ ∀ a ∈ Finset.cons i s hi,
            match π.sym a with
            | .const d => apply t (zfNat (r + a.val)) = d
            | .outer p => apply t (zfNat (r + a.val)) = apply t (zfNat p.val)
            | .fresh q => apply t (zfNat (r + a.val)) =
                apply t (zfNat (r + (π.freshWitness q).val)))
            (tuples V X (zfNat (r + m))) =
            ZFSet.sep (fun t ↦
              match π.sym i with
              | .const d => apply t (zfNat (r + i.val)) = d
              | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
              | .fresh q => apply t (zfNat (r + i.val)) =
                  apply t (zfNat (r + (π.freshWitness q).val)))
              (tuples V X (zfNat (r + m))) ∩
            ZFSet.sep (fun t ↦ ∀ a ∈ s,
              match π.sym a with
              | .const d => apply t (zfNat (r + a.val)) = d
              | .outer p => apply t (zfNat (r + a.val)) = apply t (zfNat p.val)
              | .fresh q => apply t (zfNat (r + a.val)) =
                  apply t (zfNat (r + (π.freshWitness q).val)))
              (tuples V X (zfNat (r + m))) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]
          tauto
        rw [hEq]; exact borel_inter hx (zfNat_mem_V5 (r + m)) hi_b ih
    convert hfin Finset.univ using 1
    ext t; simp
  have h2 : ZFSet.sep (fun t ↦ ∀ q : Fin j,
      apply t (zfNat (r + (π.freshWitness q).val)) ∉ D) (tuples V X (zfNat (r + m))) ∈
      borel V X (zfNat (r + m)) := by
    have hfin : ∀ s : Finset (Fin j),
        ZFSet.sep (fun t ↦ ∀ q ∈ s, apply t (zfNat (r + (π.freshWitness q).val)) ∉ D)
          (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        convert tuples_mem_borel' hx (r + m) using 1; ext t; simp
      | cons q s hq ih =>
        have hq_b := borel_notMem_set hx hreals (m := r + m)
          (index_mem (⟨r + (π.freshWitness q).val, by omega⟩ : Fin (r + m))) hDm hDX hDc
        have hEq : ZFSet.sep (fun t ↦ ∀ a ∈ Finset.cons q s hq,
            apply t (zfNat (r + (π.freshWitness a).val)) ∉ D) (tuples V X (zfNat (r + m))) =
            ZFSet.sep (fun t ↦ apply t (zfNat (r + (π.freshWitness q).val)) ∉ D)
              (tuples V X (zfNat (r + m))) ∩
            ZFSet.sep (fun t ↦ ∀ a ∈ s, apply t (zfNat (r + (π.freshWitness a).val)) ∉ D)
              (tuples V X (zfNat (r + m))) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]
          tauto
        rw [hEq]; exact borel_inter hx (zfNat_mem_V5 (r + m)) hq_b ih
    convert hfin Finset.univ using 1; ext t; simp
  have h3 : ZFSet.sep (fun t ↦ ∀ q : Fin j, ∀ p : Fin r,
      apply t (zfNat (r + (π.freshWitness q).val)) ≠ apply t (zfNat p.val))
      (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
    have hfin : ∀ s : Finset (Fin j × Fin r),
        ZFSet.sep (fun t ↦ ∀ qp ∈ s,
          apply t (zfNat (r + (π.freshWitness qp.1).val)) ≠ apply t (zfNat qp.2.val))
          (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        convert tuples_mem_borel' hx (r + m) using 1; ext t; simp
      | cons qp s hqp ih =>
        have hqp_b := borel_ne_coords hx hreals (m := r + m)
          (index_mem (⟨r + (π.freshWitness qp.1).val, by omega⟩ : Fin (r + m)))
          (index_mem (⟨qp.2.val, by omega⟩ : Fin (r + m)))
        have hEq : ZFSet.sep (fun t ↦ ∀ a ∈ Finset.cons qp s hqp,
            apply t (zfNat (r + (π.freshWitness a.1).val)) ≠ apply t (zfNat a.2.val))
            (tuples V X (zfNat (r + m))) =
            ZFSet.sep (fun t ↦ apply t (zfNat (r + (π.freshWitness qp.1).val)) ≠
              apply t (zfNat qp.2.val)) (tuples V X (zfNat (r + m))) ∩
            ZFSet.sep (fun t ↦ ∀ a ∈ s, apply t (zfNat (r + (π.freshWitness a.1).val)) ≠
              apply t (zfNat a.2.val)) (tuples V X (zfNat (r + m))) := by
          ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]
          tauto
        rw [hEq]; exact borel_inter hx (zfNat_mem_V5 (r + m)) hqp_b ih
    convert hfin Finset.univ using 1
    ext t; simp only [ZFSet.mem_sep, Finset.mem_univ, forall_const, Prod.forall]
  have h4 : ZFSet.sep (fun t ↦ ∀ q₁ q₂ : Fin j, q₁.val < q₂.val →
      lexLt (apply t (zfNat (r + (π.freshWitness q₁).val)))
        (apply t (zfNat (r + (π.freshWitness q₂).val))))
      (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
    have hfin : ∀ s : Finset (Fin j × Fin j),
        ZFSet.sep (fun t ↦ ∀ qq ∈ s, qq.1.val < qq.2.val →
          lexLt (apply t (zfNat (r + (π.freshWitness qq.1).val)))
            (apply t (zfNat (r + (π.freshWitness qq.2).val))))
          (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := by
      intro s
      induction s using Finset.cons_induction with
      | empty =>
        convert tuples_mem_borel' hx (r + m) using 1; ext t; simp
      | cons qq s hqq ih =>
        by_cases hlt : qq.1.val < qq.2.val
        · have hqq_b := borel_lexLt_coords hx hreals (m := r + m)
            (index_mem (⟨r + (π.freshWitness qq.1).val, by omega⟩ : Fin (r + m)))
            (index_mem (⟨r + (π.freshWitness qq.2).val, by omega⟩ : Fin (r + m)))
          have hEq : ZFSet.sep (fun t ↦ ∀ a ∈ Finset.cons qq s hqq, a.1.val < a.2.val →
              lexLt (apply t (zfNat (r + (π.freshWitness a.1).val)))
                (apply t (zfNat (r + (π.freshWitness a.2).val))))
              (tuples V X (zfNat (r + m))) =
              ZFSet.sep (fun t ↦ lexLt (apply t (zfNat (r + (π.freshWitness qq.1).val)))
                (apply t (zfNat (r + (π.freshWitness qq.2).val))))
                (tuples V X (zfNat (r + m))) ∩
              ZFSet.sep (fun t ↦ ∀ a ∈ s, a.1.val < a.2.val →
                lexLt (apply t (zfNat (r + (π.freshWitness a.1).val)))
                  (apply t (zfNat (r + (π.freshWitness a.2).val))))
                (tuples V X (zfNat (r + m))) := by
            ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp,
              hlt, forall_const]
            tauto
          rw [hEq]; exact borel_inter hx (zfNat_mem_V5 (r + m)) hqq_b ih
        · convert ih using 1
          ext t; simp only [ZFSet.mem_sep, Finset.mem_cons, forall_eq_or_imp, hlt,
            false_implies, true_and]
    convert hfin Finset.univ using 1
    ext t; simp only [ZFSet.mem_sep, Finset.mem_univ, forall_const, Prod.forall]
  have hEq : π.cell V X =
      (ZFSet.sep (fun t ↦ ∀ i : Fin m,
        match π.sym i with
        | .const d => apply t (zfNat (r + i.val)) = d
        | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
        | .fresh q => apply t (zfNat (r + i.val)) =
            apply t (zfNat (r + (π.freshWitness q).val))) (tuples V X (zfNat (r + m)))) ∩
      ((ZFSet.sep (fun t ↦ ∀ q : Fin j,
          apply t (zfNat (r + (π.freshWitness q).val)) ∉ D) (tuples V X (zfNat (r + m)))) ∩
       ((ZFSet.sep (fun t ↦ ∀ q : Fin j, ∀ p : Fin r,
          apply t (zfNat (r + (π.freshWitness q).val)) ≠ apply t (zfNat p.val))
          (tuples V X (zfNat (r + m)))) ∩
        (ZFSet.sep (fun t ↦ ∀ q₁ q₂ : Fin j, q₁.val < q₂.val →
          lexLt (apply t (zfNat (r + (π.freshWitness q₁).val)))
            (apply t (zfNat (r + (π.freshWitness q₂).val)))) (tuples V X (zfNat (r + m)))))) := by
    ext t; simp only [cell, matchesPat, ZFSet.mem_sep, ZFSet.mem_inter]; tauto
  rw [hEq]
  exact borel_inter hx (zfNat_mem_V5 (r + m)) h1
    (borel_inter hx (zfNat_mem_V5 (r + m)) h2
      (borel_inter hx (zfNat_mem_V5 (r + m)) h3 h4))

/-- Substitute the `lexLt`-largest fresh index `Fin.last j` with a constant `d ∈ D`. -/
def substLast {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m (j + 1))
    {d : ZFSet.{u}} (hd : d ∈ D) : OutsidePat D r m j where
  sym i :=
    match π.sym i with
    | .const c => .const c
    | .outer p => .outer p
    | .fresh q => if h : q.val < j then .fresh ⟨q.val, h⟩ else .const d
  const_mem i c h := by
    cases hs : π.sym i with
    | const c' =>
      simp only [hs] at h; cases h; exact π.const_mem i c hs
    | outer _ => simp [hs] at h
    | fresh q =>
      simp only [hs] at h
      by_cases hlt : q.val < j
      · simp [hlt] at h
      · simp only [hlt, ↓reduceDIte] at h; cases h; exact hd
  fresh_surj q := by
    obtain ⟨i, hi⟩ := π.fresh_surj ⟨q.val, by omega⟩
    exact ⟨i, by simp [hi, q.isLt]⟩

/-- Any finite set of elements of `omegaFunsIn V` can be enumerated strictly
increasingly in `lexLt`. -/
private theorem exists_lex_enum (S : Finset ZFSet.{u}) (hS : ∀ x ∈ S, x ∈ omegaFunsIn V) :
    ∃ (e : Fin S.card → ZFSet.{u}),
      (∀ q, e q ∈ S) ∧
      (∀ x ∈ S, ∃ q, e q = x) ∧
      (∀ q₁ q₂ : Fin S.card, q₁.val < q₂.val → lexLt (e q₁) (e q₂)) := by
  classical
  have hmax : ∀ (T : Finset ZFSet.{u}), T.Nonempty → (∀ x ∈ T, x ∈ omegaFunsIn V) →
      ∃ m ∈ T, ∀ x ∈ T, x = m ∨ lexLt x m := by
    intro T hT hTr
    induction T using Finset.cons_induction with
    | empty => exact (Finset.not_nonempty_empty hT).elim
    | cons a s ha ih =>
      by_cases hs : s.Nonempty
      · obtain ⟨m, hm, hall⟩ := ih hs fun x hx ↦ hTr x (Finset.mem_cons_of_mem hx)
        have hma := hTr m (Finset.mem_cons_of_mem hm)
        have ha' := hTr a (Finset.mem_cons_self a s)
        rcases lexLt_trichotomous ha' hma with hlt | heq | hgt
        · refine ⟨m, Finset.mem_cons_of_mem hm, fun x hx ↦ ?_⟩
          rcases Finset.mem_cons.mp hx with rfl | hxs
          · exact .inr hlt
          · exact hall x hxs
        · refine ⟨m, Finset.mem_cons_of_mem hm, fun x hx ↦ ?_⟩
          rcases Finset.mem_cons.mp hx with rfl | hxs
          · exact .inl heq
          · exact hall x hxs
        · refine ⟨a, Finset.mem_cons_self a s, fun x hx ↦ ?_⟩
          rcases Finset.mem_cons.mp hx with rfl | hxs
          · exact .inl rfl
          · rcases hall x hxs with rfl | hxm
            · exact .inr hgt
            · exact .inr (lexLt_trans ha' hxm hgt)
      · rw [Finset.not_nonempty_iff_eq_empty] at hs; subst hs
        exact ⟨a, Finset.mem_cons_self a ∅, fun x hx ↦
          .inl (by simpa using hx)⟩
  induction hn : S.card generalizing S with
  | zero =>
    have h0 : S = ∅ := Finset.card_eq_zero.mp hn
    subst h0
    exact ⟨fun q ↦ q.elim0, fun q ↦ q.elim0, fun x hx ↦ (Finset.notMem_empty x hx).elim,
      fun q ↦ q.elim0⟩
  | succ n ih =>
    have hne : S.Nonempty := Finset.card_pos.mp (by omega)
    obtain ⟨m, hmS, hml⟩ := hmax S hne hS
    let S' := S.erase m
    have hc' : S'.card = n := by rw [Finset.card_erase_of_mem hmS, hn]; rfl
    obtain ⟨e', h1', h2', h3'⟩ := ih S' (fun x hx ↦ hS x (Finset.mem_of_mem_erase hx)) hc'
    let e : Fin (n + 1) → ZFSet.{u} := fun q ↦
      if h : q.val < n then e' ⟨q.val, by omega⟩ else m
    refine ⟨e, fun q ↦ ?_, fun x hx ↦ ?_, fun q₁ q₂ hlt ↦ ?_⟩
    · dsimp only [e]; split_ifs with h
      · exact Finset.mem_of_mem_erase (h1' ⟨q.val, by omega⟩)
      · exact hmS
    · by_cases hxm : x = m
      · refine ⟨⟨n, Nat.lt_succ_self n⟩, ?_⟩
        dsimp only [e]; rw [dite_eq_right (Nat.lt_irrefl n), hxm]
      · obtain ⟨q', hq'⟩ := h2' x (Finset.mem_erase.mpr ⟨hxm, hx⟩)
        refine ⟨⟨q'.val, by omega⟩, ?_⟩
        dsimp only [e]; rw [dite_eq_left (by omega)]; exact hq'
    · dsimp only [e]
      have h1 : q₁.val < n := by omega
      rw [dite_eq_left h1]
      by_cases h2 : q₂.val < n
      · rw [dite_eq_left h2]; exact h3' ⟨q₁.val, by omega⟩ ⟨q₂.val, by omega⟩ hlt
      · rw [dite_eq_right h2]
        have hmem := h1' ⟨q₁.val, by omega⟩
        rcases hml _ (Finset.mem_of_mem_erase hmem) with he | hlt'
        · exact ((Finset.mem_erase.mp hmem).1 he).elim
        · exact hlt'

/-- Every tuple `t ∈ tuples V X (zfNat (r + m))` belongs to some pattern cell
`(j, π)` with `j ≤ m`. -/
theorem exists_pat (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (D : ZFSet.{u}) {r m : ℕ} {t : ZFSet.{u}} (ht : t ∈ tuples V X (zfNat (r + m))) :
    ∃ (j : ℕ) (_ : j ≤ m) (π : OutsidePat D r m j), t ∈ π.cell V X := by
  classical
  have htf := (mem_tuples hx (zfNat_mem_omega (r + m))).mp ht
  have hmem_re : ∀ i : Fin m, apply t (zfNat (r + i.val)) ∈ omegaFunsIn V := fun i ↦
    hreals (apply_mem_codomain htf (index_mem ⟨r + i.val, by omega⟩))
  let isOut (i : Fin m) : Prop :=
    apply t (zfNat (r + i.val)) ∉ D ∧
    ∀ p : Fin r, apply t (zfNat (r + i.val)) ≠ apply t (zfNat p.val)
  let outFin : Finset ZFSet.{u} :=
    (Finset.univ.filter isOut).image fun i ↦ apply t (zfNat (r + i.val))
  have hj_le : outFin.card ≤ m := by
    calc outFin.card ≤ (Finset.univ.filter isOut).card := Finset.card_image_le
      _ ≤ (Finset.univ : Finset (Fin m)).card := Finset.card_filter_le _ _
      _ = m := Fintype.card_fin m
  obtain ⟨e, he_mem, he_surj, he_mono⟩ := exists_lex_enum outFin fun x hx' ↦ by
    obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp hx'; exact hmem_re i
  have he_inj : ∀ q₁ q₂ : Fin outFin.card, e q₁ = e q₂ → q₁ = q₂ := fun q₁ q₂ hEq ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne (fun h ↦ hne (Fin.ext h)) with h | h
    · exact lexLt_irrefl _ (hEq ▸ he_mono q₁ q₂ h)
    · exact lexLt_irrefl _ (hEq ▸ he_mono q₂ q₁ h)
  let symFn (i : Fin m) : PatSym r outFin.card :=
    if hD : apply t (zfNat (r + i.val)) ∈ D then .const (apply t (zfNat (r + i.val)))
    else if hO : ∃ p : Fin r, apply t (zfNat (r + i.val)) = apply t (zfNat p.val) then
      .outer hO.choose
    else
      .fresh (he_surj (apply t (zfNat (r + i.val))) (Finset.mem_image.mpr
        ⟨i, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hD, fun p hp ↦ hO ⟨p, hp⟩⟩, rfl⟩)).choose
  let π : OutsidePat D r m outFin.card :=
    { sym := symFn
      const_mem := fun i d h ↦ by
        dsimp only [symFn] at h
        split_ifs at h with hD hO
        · cases h; exact hD
      fresh_surj := fun q ↦ by
        obtain ⟨i, hi, he⟩ := Finset.mem_image.mp (he_mem q)
        obtain ⟨hD, hno⟩ := (Finset.mem_filter.mp hi).2
        have hO : ¬ ∃ p : Fin r, apply t (zfNat (r + i.val)) = apply t (zfNat p.val) :=
          fun ⟨p, hp⟩ ↦ hno p hp
        refine ⟨i, ?_⟩
        dsimp only [symFn]
        rw [dite_eq_right hD, dite_eq_right hO]
        have hmem_i : apply t (zfNat (r + i.val)) ∈ outFin :=
          Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr
            ⟨Finset.mem_univ _, hD, fun p hp ↦ hO ⟨p, hp⟩⟩, rfl⟩
        exact congrArg PatSym.fresh (he_inj _ _ ((he_surj _ hmem_i).choose_spec.trans he)) }
  have hwit_val : ∀ q : Fin outFin.card,
      apply t (zfNat (r + (π.freshWitness q).val)) = e q := fun q ↦ by
    have hsw : symFn (π.freshWitness q) = .fresh q := π.sym_freshWitness q
    dsimp only [symFn] at hsw
    split_ifs at hsw with hD hO
    have hq := PatSym.fresh.inj hsw
    have hmem_w : apply t (zfNat (r + (π.freshWitness q).val)) ∈ outFin :=
      Finset.mem_image.mpr ⟨_, Finset.mem_filter.mpr
        ⟨Finset.mem_univ _, hD, fun p hp ↦ hO ⟨p, hp⟩⟩, rfl⟩
    exact ((he_surj _ hmem_w).choose_spec).symm.trans (congrArg e hq)
  refine ⟨outFin.card, hj_le, π, ZFSet.mem_sep.mpr ⟨ht, fun i ↦ ?_, fun q ↦ ?_, fun q p ↦ ?_,
    fun q₁ q₂ hlt ↦ ?_⟩⟩
  · have hstep : ∀ (s : PatSym r outFin.card), symFn i = s →
        match s with
        | .const d => apply t (zfNat (r + i.val)) = d
        | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
        | .fresh q => apply t (zfNat (r + i.val)) =
            apply t (zfNat (r + (π.freshWitness q).val)) := by
      intro s hs
      dsimp only [symFn] at hs
      split_ifs at hs with hD hO
      · rw [← hs]
      · rw [← hs]; exact hO.choose_spec
      · rw [← hs]; dsimp only; rw [hwit_val]
        have hmem_i : apply t (zfNat (r + i.val)) ∈ outFin :=
          Finset.mem_image.mpr ⟨i, Finset.mem_filter.mpr
            ⟨Finset.mem_univ _, hD, fun p hp ↦ hO ⟨p, hp⟩⟩, rfl⟩
        exact ((he_surj _ hmem_i).choose_spec).symm
    have h := hstep (π.sym i) rfl
    cases hs : π.sym i <;> simp only [hs] at h ⊢ <;> exact h
  · rw [hwit_val q]
    obtain ⟨i, hi, he⟩ := Finset.mem_image.mp (he_mem q)
    rw [← he]; exact (Finset.mem_filter.mp hi).2.1
  · rw [hwit_val q]
    obtain ⟨i, hi, he⟩ := Finset.mem_image.mp (he_mem q)
    rw [← he]; exact (Finset.mem_filter.mp hi).2.2 p
  · rw [hwit_val q₁, hwit_val q₂]
    exact he_mono q₁ q₂ hlt

end OutsidePat

end TopologyByExample.Forcing.CaptureWideModels
