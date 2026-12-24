/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitTheorem
public import TopologyByExample.Forcing.CaptureWideModels.BorelChoicePatCode

/-!
# Canonical pattern cells and tuple swaps for `borel_choice_k`

Supplies the remaining building blocks for the inductive step `borel_choice_k`
(`notes/forcing/eight-models/guides.md` lines 77–116):

1. `def_lexLt`: uniform definability of `lexLt x y`.
2. `canonMatches`, `canonCell`, `canonCell_borel`: canonical tie-breaking
   on `OutsidePat D r m j` (prefer `.const d` when `t[r + i] ∈ D`, else least
   `p : Fin r` for `.outer p`, else `.fresh`).
3. `exists_canonPat` and `canonMatches_unique`: every tuple in
   `tuples V X (zfNat (r + m))` belongs to a **unique** canonical pattern
   cell `(j, π)` with `j ≤ m`.
4. `canonMatches_substLast`: replacing every occurrence of the `lexLt`-largest
   fresh vertex with `d ∈ D` lands in `(j, π.substLast hd)` canonically.
5. `canonCellZF`, `canonCellZF_eq`, `canonCellZF_mem`, `def_canonCellZF`:
   internal `ZFSet` encoding of `canonCell` parameterized by `code ∈ patCode`.
6. `swapToR`: coordinate bijection swapping slot `r` (holding `y`) to slot
   `r + j` (leaving `a` and `z'` in order).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V20 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Definability of `lexLt` -/

/-- Uniform definability of `lexLt x y`. -/
theorem def_lexLt : Definable2 V fun x y ↦ lexLt x y := by
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  unfold lexLt
  zfdef [def_app (V := V), app_mem (V := V)]

/-- Helper: if `e` satisfies `π.sym w = .fresh q` and `π.matchesPat t`, then
`apply t (zfNat (r + w.val)) = apply t (zfNat (r + (π.freshWitness q).val))`. -/
private theorem apply_eq_freshWitness {D : ZFSet.{u}} {r m j : ℕ}
    {π : OutsidePat D r m j} {t : ZFSet.{u}} (hm : π.matchesPat t)
    {w : Fin m} {q : Fin j} (hw : π.sym w = .fresh q) :
    apply t (zfNat (r + w.val)) = apply t (zfNat (r + (π.freshWitness q).val)) := by
  have h := hm.1 w
  simpa only [hw] using h

/-! ### 2. Canonical pattern matching -/

/-- Canonical pattern matching: `π.matchesPat t` plus the tie-breaking rule
that `.outer p` is chosen only when the entry is outside `D` and `p` is the
least outer index with that value. -/
def canonMatches {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j) (t : ZFSet.{u}) : Prop :=
  π.matchesPat t ∧
  ∀ i : Fin m, ∀ p : Fin r, π.sym i = .outer p →
    apply t (zfNat (r + i.val)) ∉ D ∧
    ∀ p' : Fin r, p'.val < p.val → apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val)

/-- The canonical pattern cell `canonCell V X π ⊆ tuples V X (zfNat (r + m))`. -/
def canonCell (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) {D : ZFSet.{u}} {r m j : ℕ}
    (π : OutsidePat D r m j) : ZFSet.{u} :=
  ZFSet.sep (canonMatches π) (tuples V X (zfNat (r + m)))

/-- Every canonical pattern cell belongs to `borel V X (zfNat (r + m))`. -/
theorem canonCell_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {D : ZFSet.{u}} (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D)
    {r m j : ℕ} (π : OutsidePat D r m j) :
    canonCell V X π ∈ borel V X (zfNat (r + m)) := by
  have hbase := OutsidePat.cell_borel hx hreals hDm hDX hDc π
  have htie_i : ∀ i : Fin m,
      ZFSet.sep (fun t ↦ ∀ p : Fin r, π.sym i = .outer p →
        apply t (zfNat (r + i.val)) ∉ D ∧
        ∀ p' : Fin r, p'.val < p.val → apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
        (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := fun i ↦ by
    cases hs : π.sym i with
    | const _ =>
      convert tuples_mem_borel' hx (r + m) using 1; ext t; simp
    | fresh _ =>
      convert tuples_mem_borel' hx (r + m) using 1; ext t; simp
    | outer p =>
      have hnd := borel_notMem_set hx hreals (m := r + m)
        (index_mem (⟨r + i.val, by omega⟩ : Fin (r + m))) hDm hDX hDc
      have hne_fin : ∀ s : Finset (Fin r),
          ZFSet.sep (fun t ↦ ∀ p' ∈ s, p'.val < p.val →
            apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
            (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := fun s ↦ by
        induction s using Finset.cons_induction with
        | empty => convert tuples_mem_borel' hx (r + m) using 1; ext t; simp
        | cons p' s hp' ih =>
          by_cases hlt : p'.val < p.val
          · have hb := borel_ne_coords hx hreals (m := r + m)
              (index_mem (⟨r + i.val, by omega⟩ : Fin (r + m)))
              (index_mem (⟨p'.val, by omega⟩ : Fin (r + m)))
            have hEq : ZFSet.sep (fun t ↦ ∀ q ∈ Finset.cons p' s hp', q.val < p.val →
                apply t (zfNat (r + i.val)) ≠ apply t (zfNat q.val))
                (tuples V X (zfNat (r + m))) =
                ZFSet.sep (fun t ↦ apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
                  (tuples V X (zfNat (r + m))) ∩
                ZFSet.sep (fun t ↦ ∀ q ∈ s, q.val < p.val →
                  apply t (zfNat (r + i.val)) ≠ apply t (zfNat q.val))
                  (tuples V X (zfNat (r + m))) := by
              ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons,
                forall_eq_or_imp, hlt, forall_const]; tauto
            rw [hEq]; exact borel_inter hx (zfNat_mem_V20 (r + m)) hb ih
          · convert ih using 1; ext t
            simp only [ZFSet.mem_sep, Finset.mem_cons, forall_eq_or_imp, hlt,
              false_implies, true_and]
      have hEq : ZFSet.sep (fun t ↦ ∀ p₀ : Fin r, (PatSym.outer p : PatSym r j) = .outer p₀ →
          apply t (zfNat (r + i.val)) ∉ D ∧
          ∀ p' : Fin r, p'.val < p₀.val → apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
          (tuples V X (zfNat (r + m))) =
          ZFSet.sep (fun t ↦ apply t (zfNat (r + i.val)) ∉ D) (tuples V X (zfNat (r + m))) ∩
          ZFSet.sep (fun t ↦ ∀ p' ∈ (Finset.univ : Finset (Fin r)), p'.val < p.val →
            apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
            (tuples V X (zfNat (r + m))) := by
        ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, PatSym.outer.injEq, forall_eq',
          Finset.mem_univ, forall_const]; tauto
      rw [hEq]; exact borel_inter hx (zfNat_mem_V20 (r + m)) hnd (hne_fin Finset.univ)
  have htie : ∀ s : Finset (Fin m),
      ZFSet.sep (fun t ↦ ∀ i ∈ s, ∀ p : Fin r, π.sym i = .outer p →
        apply t (zfNat (r + i.val)) ∉ D ∧
        ∀ p' : Fin r, p'.val < p.val → apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
        (tuples V X (zfNat (r + m))) ∈ borel V X (zfNat (r + m)) := fun s ↦ by
    induction s using Finset.cons_induction with
    | empty => convert tuples_mem_borel' hx (r + m) using 1; ext t; simp
    | cons i s hi ih =>
      have hEq : ZFSet.sep (fun t ↦ ∀ a ∈ Finset.cons i s hi, ∀ p : Fin r, π.sym a = .outer p →
          apply t (zfNat (r + a.val)) ∉ D ∧
          ∀ p' : Fin r, p'.val < p.val → apply t (zfNat (r + a.val)) ≠ apply t (zfNat p'.val))
          (tuples V X (zfNat (r + m))) =
          ZFSet.sep (fun t ↦ ∀ p : Fin r, π.sym i = .outer p →
            apply t (zfNat (r + i.val)) ∉ D ∧
            ∀ p' : Fin r, p'.val < p.val → apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
            (tuples V X (zfNat (r + m))) ∩
          ZFSet.sep (fun t ↦ ∀ a ∈ s, ∀ p : Fin r, π.sym a = .outer p →
            apply t (zfNat (r + a.val)) ∉ D ∧
            ∀ p' : Fin r, p'.val < p.val → apply t (zfNat (r + a.val)) ≠ apply t (zfNat p'.val))
            (tuples V X (zfNat (r + m))) := by
        ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter, Finset.mem_cons, forall_eq_or_imp]; tauto
      rw [hEq]; exact borel_inter hx (zfNat_mem_V20 (r + m)) (htie_i i) ih
  have hEq : canonCell V X π =
      π.cell V X ∩ ZFSet.sep (fun t ↦ ∀ i ∈ (Finset.univ : Finset (Fin m)),
        ∀ p : Fin r, π.sym i = .outer p →
          apply t (zfNat (r + i.val)) ∉ D ∧
          ∀ p' : Fin r, p'.val < p.val → apply t (zfNat (r + i.val)) ≠ apply t (zfNat p'.val))
        (tuples V X (zfNat (r + m))) := by
    ext t; simp only [canonCell, OutsidePat.cell, canonMatches, ZFSet.mem_sep, ZFSet.mem_inter,
      Finset.mem_univ, forall_const]; tauto
  rw [hEq]; exact borel_inter hx (zfNat_mem_V20 (r + m)) hbase (htie Finset.univ)

/-- Helper: every `t ∈ tuples V X (zfNat (r + m))` belongs to a canonical
pattern cell `(j, π)` with `j ≤ m`. -/
theorem exists_canonPat (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    (D : ZFSet.{u}) {r m : ℕ} {t : ZFSet.{u}} (ht : t ∈ tuples V X (zfNat (r + m))) :
    ∃ (j : ℕ) (_ : j ≤ m) (π : OutsidePat D r m j), t ∈ canonCell V X π := by
  classical
  obtain ⟨j, hj, π₀, hcell⟩ := OutsidePat.exists_pat hx hreals D ht
  have hm₀ := (ZFSet.mem_sep.mp hcell).2
  let π : OutsidePat D r m j :=
    { sym := fun i ↦
        if hD : apply t (zfNat (r + i.val)) ∈ D then .const (apply t (zfNat (r + i.val)))
        else if hO : ∃ n : ℕ, n < r ∧ apply t (zfNat (r + i.val)) = apply t (zfNat n) then
          .outer ⟨Nat.find hO, (Nat.find_spec hO).1⟩
        else
          match π₀.sym i with
          | .fresh q => .fresh q
          | .const d => .const d
          | .outer p => .outer p
      const_mem := fun i d hd ↦ by
        split_ifs at hd with hD hO
        · cases hd; exact hD
        · cases hs : π₀.sym i with
          | const c => simp only [hs] at hd; cases hd; exact π₀.const_mem i d hs
          | outer _ => simp only [hs] at hd; exact nomatch hd
          | fresh _ => simp only [hs] at hd; exact nomatch hd
      fresh_surj := fun q ↦ by
        obtain ⟨i, hi⟩ := π₀.fresh_surj q
        have hv : apply t (zfNat (r + i.val)) = apply t (zfNat (r + (π₀.freshWitness q).val)) :=
          apply_eq_freshWitness hm₀ hi
        have hD : apply t (zfNat (r + i.val)) ∉ D := hv ▸ hm₀.2.1 q
        have hO : ¬ ∃ n : ℕ, n < r ∧ apply t (zfNat (r + i.val)) = apply t (zfNat n) := by
          rintro ⟨n, hn, he⟩; exact hm₀.2.2.1 q ⟨n, hn⟩ (hv ▸ he)
        exact ⟨i, by rw [dite_eq_right hD, dite_eq_right hO, hi]⟩ }
  have hsym_fresh : ∀ i q, π.sym i = .fresh q ↔ π₀.sym i = .fresh q := fun i q ↦ by
    dsimp only [π]
    split_ifs with hD hO
    · constructor
      · intro h; exact nomatch h
      · intro h; exact (hm₀.2.1 q (apply_eq_freshWitness hm₀ h ▸ hD)).elim
    · constructor
      · intro h; exact nomatch h
      · intro h; obtain ⟨n, hn, he⟩ := hO
        exact (hm₀.2.2.1 q ⟨n, hn⟩ (apply_eq_freshWitness hm₀ h ▸ he)).elim
    · cases hs : π₀.sym i with
      | const _ => simp
      | outer _ => simp
      | fresh _ => simp
  have hfw : ∀ q : Fin j,
      apply t (zfNat (r + (π.freshWitness q).val)) =
      apply t (zfNat (r + (π₀.freshWitness q).val)) := fun q ↦
    apply_eq_freshWitness hm₀ ((hsym_fresh _ q).mp (π.sym_freshWitness q))
  refine ⟨j, hj, π, ZFSet.mem_sep.mpr ⟨ht, ⟨⟨fun i ↦ ?_, fun q ↦ ?_, fun q p ↦ ?_,
    fun q₁ q₂ hlt ↦ ?_⟩, fun i p hp ↦ ?_⟩⟩⟩
  · have hcase : ∀ s, π.sym i = s →
        match s with
        | .const d => apply t (zfNat (r + i.val)) = d
        | .outer p => apply t (zfNat (r + i.val)) = apply t (zfNat p.val)
        | .fresh q => apply t (zfNat (r + i.val)) =
            apply t (zfNat (r + (π.freshWitness q).val)) := by
      intro s hs; dsimp only [π] at hs
      split_ifs at hs with hD hO
      · rw [← hs]
      · rw [← hs]; exact (Nat.find_spec hO).2
      · cases h0 : π₀.sym i with
        | const d =>
          rw [h0] at hs; rw [← hs]
          have := hm₀.1 i; simpa only [h0] using this
        | outer p =>
          rw [h0] at hs; rw [← hs]
          have := hm₀.1 i; simpa only [h0] using this
        | fresh q =>
          rw [h0] at hs; rw [← hs]; dsimp only; rw [hfw q]
          exact apply_eq_freshWitness hm₀ h0
    have h := hcase (π.sym i) rfl
    cases hs : π.sym i <;> simp only [hs] at h ⊢ <;> exact h
  · rw [hfw q]; exact hm₀.2.1 q
  · rw [hfw q]; exact hm₀.2.2.1 q p
  · rw [hfw q₁, hfw q₂]; exact hm₀.2.2.2 q₁ q₂ hlt
  · dsimp only [π] at hp
    split_ifs at hp with hD hO
    · have hEq : Nat.find hO = p.val := congrArg Fin.val (PatSym.outer.inj hp)
      refine ⟨hD, fun p' hp' he ↦ ?_⟩
      have hmin : ¬ (p'.val < r ∧ apply t (zfNat (r + i.val)) = apply t (zfNat p'.val)) :=
        Nat.find_min hO (by omega)
      exact hmin ⟨p'.isLt, he⟩
    · cases h0 : π₀.sym i with
      | const _ => simp only [h0] at hp; exact nomatch hp
      | fresh _ => simp only [h0] at hp; exact nomatch hp
      | outer p₀ =>
        have := hm₀.1 i; simp only [h0] at this
        exact (hO ⟨p₀.val, p₀.isLt, this⟩).elim

/-- Helper: two strictly `lexLt`-increasing enumerations of the same finite
subset of `omegaFunsIn V` have the same length and coincide pointwise. -/
private theorem lex_enum_unique {j₁ j₂ : ℕ} {f₁ : Fin j₁ → ZFSet.{u}} {f₂ : Fin j₂ → ZFSet.{u}}
    (hm₁ : ∀ q, f₁ q ∈ omegaFunsIn V) (hm₂ : ∀ q, f₂ q ∈ omegaFunsIn V)
    (hi₁ : ∀ q₁ q₂ : Fin j₁, q₁.val < q₂.val → lexLt (f₁ q₁) (f₁ q₂))
    (hi₂ : ∀ q₁ q₂ : Fin j₂, q₁.val < q₂.val → lexLt (f₂ q₁) (f₂ q₂))
    (hs₁ : ∀ q₁, ∃ q₂, f₁ q₁ = f₂ q₂) (hs₂ : ∀ q₂, ∃ q₁, f₂ q₂ = f₁ q₁) :
    ∃ h : j₁ = j₂, ∀ q : Fin j₁, f₁ q = f₂ (q.cast h) := by
  have hle : ∀ n : ℕ, (h1 : n < j₁) → (h2 : n < j₂) → f₁ ⟨n, h1⟩ = f₂ ⟨n, h2⟩ := fun n ↦ by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      intro h1 h2
      rcases lexLt_trichotomous (hm₁ ⟨n, h1⟩) (hm₂ ⟨n, h2⟩) with hlt | he | hgt
      · obtain ⟨q₂, hq₂⟩ := hs₁ ⟨n, h1⟩
        have hq₂lt : q₂.val < n := by
          by_contra hge; push Not at hge
          rcases lt_or_eq_of_le hge with hgt' | heq
          · exact lexLt_irrefl _ (lexLt_trans (hm₂ q₂) hlt (hi₂ ⟨n, h2⟩ q₂ hgt') |> fun h ↦ by
              rwa [← hq₂] at h)
          · have : q₂ = ⟨n, h2⟩ := Fin.ext heq.symm
            rw [this] at hq₂; exact lexLt_irrefl _ (hq₂ ▸ hlt)
        have hEq := ih q₂.val hq₂lt (by omega) q₂.isLt
        have hlt' : lexLt (f₁ ⟨q₂.val, by omega⟩) (f₁ ⟨n, h1⟩) :=
          hi₁ ⟨q₂.val, by omega⟩ ⟨n, h1⟩ hq₂lt
        rw [hEq, ← hq₂] at hlt'
        exact (lexLt_irrefl _ hlt').elim
      · exact he
      · obtain ⟨q₁, hq₁⟩ := hs₂ ⟨n, h2⟩
        have hq₁lt : q₁.val < n := by
          by_contra hge; push Not at hge
          rcases lt_or_eq_of_le hge with hgt' | heq
          · exact lexLt_irrefl _ (lexLt_trans (hm₁ q₁) hgt (hi₁ ⟨n, h1⟩ q₁ hgt') |> fun h ↦ by
              rwa [← hq₁] at h)
          · have : q₁ = ⟨n, h1⟩ := Fin.ext heq.symm
            rw [this] at hq₁; exact lexLt_irrefl _ (hq₁ ▸ hgt)
        have hEq := ih q₁.val hq₁lt q₁.isLt (by omega)
        have hlt' : lexLt (f₂ ⟨q₁.val, by omega⟩) (f₂ ⟨n, h2⟩) :=
          hi₂ ⟨q₁.val, by omega⟩ ⟨n, h2⟩ hq₁lt
        rw [← hEq, ← hq₁] at hlt'
        exact (lexLt_irrefl _ hlt').elim
  have hj : j₁ = j₂ := by
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · obtain ⟨q₁, hq₁⟩ := hs₂ ⟨j₁, h⟩
      have hEq := hle q₁.val q₁.isLt (by omega)
      exact lexLt_irrefl _ (hq₁.symm ▸ hEq.symm ▸ hi₂ ⟨q₁.val, by omega⟩ ⟨j₁, h⟩ q₁.isLt)
    · obtain ⟨q₂, hq₂⟩ := hs₁ ⟨j₂, h⟩
      have hEq := hle q₂.val (by omega) q₂.isLt
      exact lexLt_irrefl _ (hq₂.symm ▸ hEq ▸ hi₁ ⟨q₂.val, by omega⟩ ⟨j₂, h⟩ q₂.isLt)
  exact ⟨hj, fun q ↦ hle q.val q.isLt (hj ▸ q.isLt)⟩

/-- Canonical pattern matching is unique: if `t` canonically matches both
`(j₁, π₁)` and `(j₂, π₂)`, then `j₁ = j₂` and `encodePat π₁ = encodePat π₂`. -/
theorem canonMatches_unique (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {D : ZFSet.{u}} {r m j₁ j₂ : ℕ}
    {π₁ : OutsidePat D r m j₁} {π₂ : OutsidePat D r m j₂} {t : ZFSet.{u}}
    (ht : t ∈ tuples V X (zfNat (r + m)))
    (h1 : canonMatches π₁ t) (h2 : canonMatches π₂ t) :
    j₁ = j₂ ∧ encodePat π₁ = encodePat π₂ := by
  have htf := (mem_tuples hx (zfNat_mem_omega (r + m))).mp ht
  have hf_re : ∀ i : Fin m, apply t (zfNat (r + i.val)) ∈ omegaFunsIn V := fun i ↦
    hreals (apply_mem_codomain htf (index_mem ⟨r + i.val, by omega⟩))
  have hsub₁ : ∀ q₁ : Fin j₁, ∃ q₂ : Fin j₂,
      apply t (zfNat (r + (π₁.freshWitness q₁).val)) =
      apply t (zfNat (r + (π₂.freshWitness q₂).val)) := fun q₁ ↦ by
    let w := π₁.freshWitness q₁
    cases hs : π₂.sym w with
    | const d =>
      have := h2.1.1 w; simp only [hs] at this
      exact (h1.1.2.1 q₁ (this ▸ π₂.const_mem w d hs)).elim
    | outer p =>
      have := h2.1.1 w; simp only [hs] at this
      exact (h1.1.2.2.1 q₁ p this).elim
    | fresh q₂ => exact ⟨q₂, apply_eq_freshWitness h2.1 hs⟩
  have hsub₂ : ∀ q₂ : Fin j₂, ∃ q₁ : Fin j₁,
      apply t (zfNat (r + (π₂.freshWitness q₂).val)) =
      apply t (zfNat (r + (π₁.freshWitness q₁).val)) := fun q₂ ↦ by
    let w := π₂.freshWitness q₂
    cases hs : π₁.sym w with
    | const d =>
      have := h1.1.1 w; simp only [hs] at this
      exact (h2.1.2.1 q₂ (this ▸ π₁.const_mem w d hs)).elim
    | outer p =>
      have := h1.1.1 w; simp only [hs] at this
      exact (h2.1.2.2.1 q₂ p this).elim
    | fresh q₁ => exact ⟨q₁, apply_eq_freshWitness h1.1 hs⟩
  obtain ⟨hj, hfeq⟩ := lex_enum_unique
    (fun q ↦ hf_re (π₁.freshWitness q)) (fun q ↦ hf_re (π₂.freshWitness q))
    h1.1.2.2.2 h2.1.2.2.2 hsub₁ hsub₂
  have hsym_eq : ∀ i : Fin m, encodeSym (π₁.sym i) = encodeSym (π₂.sym i) := fun i ↦ by
    cases hs1 : π₁.sym i with
    | const d₁ =>
      have hv1 : apply t (zfNat (r + i.val)) = d₁ := by
        have := h1.1.1 i; simpa only [hs1] using this
      have hD : apply t (zfNat (r + i.val)) ∈ D := hv1 ▸ π₁.const_mem i d₁ hs1
      cases hs2 : π₂.sym i with
      | const d₂ =>
        have hv2 : apply t (zfNat (r + i.val)) = d₂ := by
          have := h2.1.1 i; simpa only [hs2] using this
        dsimp only [encodeSym]; rw [← hv1, ← hv2]
      | outer p₂ => exact ((h2.2 i p₂ hs2).1 hD).elim
      | fresh q₂ => exact (h2.1.2.1 q₂ (apply_eq_freshWitness h2.1 hs2 ▸ hD)).elim
    | outer p₁ =>
      have hv1 : apply t (zfNat (r + i.val)) = apply t (zfNat p₁.val) := by
        have := h1.1.1 i; simpa only [hs1] using this
      have hnd1 := (h1.2 i p₁ hs1).1
      cases hs2 : π₂.sym i with
      | const d₂ =>
        have hv2 : apply t (zfNat (r + i.val)) = d₂ := by
          have := h2.1.1 i; simpa only [hs2] using this
        exact (hnd1 (hv2 ▸ π₂.const_mem i d₂ hs2)).elim
      | outer p₂ =>
        have hv2 : apply t (zfNat (r + i.val)) = apply t (zfNat p₂.val) := by
          have := h2.1.1 i; simpa only [hs2] using this
        have hpeq : p₁.val = p₂.val := by
          rcases lt_trichotomy p₁.val p₂.val with hlt | heq | hgt
          · exact ((h2.2 i p₂ hs2).2 p₁ hlt hv1).elim
          · exact heq
          · exact ((h1.2 i p₁ hs1).2 p₂ hgt hv2).elim
        dsimp only [encodeSym]; rw [hpeq]
      | fresh q₂ =>
        exact (h2.1.2.2.1 q₂ p₁ (apply_eq_freshWitness h2.1 hs2 ▸ hv1)).elim
    | fresh q₁ =>
      have hv1 := apply_eq_freshWitness h1.1 hs1
      cases hs2 : π₂.sym i with
      | const d₂ =>
        have hv2 : apply t (zfNat (r + i.val)) = d₂ := by
          have := h2.1.1 i; simpa only [hs2] using this
        exact (h1.1.2.1 q₁ (hv1 ▸ hv2 ▸ π₂.const_mem i d₂ hs2)).elim
      | outer p₂ =>
        have hv2 : apply t (zfNat (r + i.val)) = apply t (zfNat p₂.val) := by
          have := h2.1.1 i; simpa only [hs2] using this
        exact (h1.1.2.2.1 q₁ p₂ (hv1 ▸ hv2)).elim
      | fresh q₂ =>
        have hv2 := apply_eq_freshWitness h2.1 hs2
        have hqeq : apply t (zfNat (r + (π₁.freshWitness q₁).val)) =
            apply t (zfNat (r + (π₂.freshWitness (q₁.cast hj)).val)) := hfeq q₁
        have hval_eq : apply t (zfNat (r + (π₂.freshWitness q₂).val)) =
            apply t (zfNat (r + (π₂.freshWitness (q₁.cast hj)).val)) :=
          hv2.symm.trans (hv1.trans hqeq)
        have hqv : q₁.val = q₂.val := by
          rcases lt_trichotomy q₁.val q₂.val with hlt | heq | hgt
          · exact (lexLt_irrefl _ (hval_eq ▸ h2.1.2.2.2 (q₁.cast hj) q₂ hlt)).elim
          · exact heq
          · exact (lexLt_irrefl _ (hval_eq ▸ h2.1.2.2.2 q₂ (q₁.cast hj) hgt)).elim
        dsimp only [encodeSym]; rw [hqv]
  exact ⟨hj, congrArg (zfFinSeq m) (funext hsym_eq)⟩

/-- Replace every occurrence of the `lexLt`-largest fresh vertex in `t`
by `d ∈ D`. -/
def substLastTuple {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m (j + 1))
    (t d : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq (r + m) fun p ↦
    if h1 : p.val < r then apply t (zfNat p.val)
    else
      match π.sym ⟨p.val - r, by omega⟩ with
      | .fresh q => if q.val = j then d else apply t (zfNat p.val)
      | _ => apply t (zfNat p.val)

/-- `substLastTuple` preserves `canonMatches` **exact**, mapping `(j + 1, π)`
to `(j, π.substLast hd)` even if `d ∈ ran a`. -/
theorem canonMatches_substLast (hx : X ∈ V) {D : ZFSet.{u}} (hDX : D ⊆ X)
    {r m j : ℕ} (π : OutsidePat D r m (j + 1)) {t d : ZFSet.{u}}
    (ht : t ∈ tuples V X (zfNat (r + m))) (hm : canonMatches π t) (hd : d ∈ D) :
    let t' := substLastTuple π t d
    t' ∈ tuples V X (zfNat (r + m)) ∧ canonMatches (π.substLast hd) t' ∧
    (∀ p : Fin r, apply t' (zfNat p.val) = apply t (zfNat p.val)) ∧
    (∀ q : Fin j,
      apply t' (zfNat (r + ((π.substLast hd).freshWitness q).val)) =
      apply t (zfNat (r + (π.freshWitness ⟨q.val, by omega⟩).val))) := by
  have htf := (mem_tuples hx (zfNat_mem_omega (r + m))).mp ht
  have ht'T : substLastTuple π t d ∈ tuples V X (zfNat (r + m)) :=
    (mem_tuples hx (zfNat_mem_omega (r + m))).mpr (tuple_func fun p ↦ by
      by_cases h1 : p.val < r
      · rw [dite_eq_left h1]; exact apply_mem_codomain htf (index_mem p)
      · rw [dite_eq_right h1]
        cases π.sym ⟨p.val - r, by omega⟩ with
        | const _ => exact apply_mem_codomain htf (index_mem p)
        | outer _ => exact apply_mem_codomain htf (index_mem p)
        | fresh q =>
          by_cases hq : q.val = j
          · simp only [hq, ↓reduceIte]; exact hDX hd
          · simp only [hq, ↓reduceIte]; exact apply_mem_codomain htf (index_mem p))
  have houter : ∀ p : Fin r,
      apply (substLastTuple π t d) (zfNat p.val) = apply t (zfNat p.val) := fun p ↦ by
    dsimp only [substLastTuple]
    have hlt := tuple_apply (fun p' : Fin (r + m) ↦
      if h1 : p'.val < r then apply t (zfNat p'.val)
      else match π.sym ⟨p'.val - r, by omega⟩ with
        | .fresh q => if q.val = j then d else apply t (zfNat p'.val)
        | _ => apply t (zfNat p'.val)) ⟨p.val, by omega⟩
    exact hlt.trans (dite_eq_left p.isLt)
  have hinner_eq : ∀ i : Fin m,
      apply (substLastTuple π t d) (zfNat (r + i.val)) =
      match π.sym i with
      | .fresh q => if q.val = j then d else apply t (zfNat (r + i.val))
      | _ => apply t (zfNat (r + i.val)) := fun i ↦ by
    dsimp only [substLastTuple]
    have hlt := tuple_apply (fun p' : Fin (r + m) ↦
      if h1 : p'.val < r then apply t (zfNat p'.val)
      else match π.sym ⟨p'.val - r, by omega⟩ with
        | .fresh q => if q.val = j then d else apply t (zfNat p'.val)
        | _ => apply t (zfNat p'.val)) ⟨r + i.val, by omega⟩
    refine hlt.trans ?_
    rw [dite_eq_right (by omega : ¬ r + i.val < r)]
    have hsub : (⟨r + i.val - r, by omega⟩ : Fin m) = i := Fin.ext (by dsimp; omega)
    rw [hsub]
  have hfw_eq : ∀ q : Fin j,
      apply (substLastTuple π t d) (zfNat (r + ((π.substLast hd).freshWitness q).val)) =
      apply t (zfNat (r + (π.freshWitness ⟨q.val, by omega⟩).val)) := fun q ↦ by
    have hs := (π.substLast hd).sym_freshWitness q
    change (match π.sym ((π.substLast hd).freshWitness q) with
      | PatSym.const c => PatSym.const c
      | PatSym.outer p => PatSym.outer p
      | PatSym.fresh q' =>
          if h : q'.val < j then PatSym.fresh ⟨q'.val, h⟩ else PatSym.const d) =
      PatSym.fresh q at hs
    cases ho : π.sym ((π.substLast hd).freshWitness q) with
    | const _ => rw [ho] at hs; exact nomatch hs
    | outer _ => rw [ho] at hs; exact nomatch hs
    | fresh q' =>
      rw [ho] at hs; dsimp only at hs
      by_cases hlt : q'.val < j
      · rw [dite_eq_left hlt] at hs
        have hqv : q'.val = q.val := congrArg Fin.val (PatSym.fresh.inj hs)
        have hq'eq : q' = ⟨q.val, by omega⟩ := Fin.ext hqv
        rw [hinner_eq, ho]; dsimp only; rw [ite_eq_right (by omega : q'.val ≠ j)]
        rw [← hq'eq]; exact apply_eq_freshWitness hm.1 ho
      · rw [dite_eq_right hlt] at hs; exact nomatch hs
  refine ⟨ht'T, ⟨⟨fun i ↦ ?_, fun q ↦ ?_, fun q p ↦ ?_, fun q₁ q₂ hlt ↦ ?_⟩, fun i p hp ↦ ?_⟩,
    houter, hfw_eq⟩
  · have h := hinner_eq i
    have hcase : ∀ s : PatSym r j, (π.substLast hd).sym i = s →
        match s with
        | PatSym.const c => apply (substLastTuple π t d) (zfNat (r + i.val)) = c
        | PatSym.outer p =>
            apply (substLastTuple π t d) (zfNat (r + i.val)) =
              apply (substLastTuple π t d) (zfNat p.val)
        | PatSym.fresh q =>
            apply (substLastTuple π t d) (zfNat (r + i.val)) =
              apply (substLastTuple π t d) (zfNat (r + ((π.substLast hd).freshWitness q).val)) := by
      intro s hs_sub
      change (match π.sym i with
        | PatSym.const c => PatSym.const c | PatSym.outer p => PatSym.outer p
        | PatSym.fresh q =>
            if h : q.val < j then PatSym.fresh ⟨q.val, h⟩ else PatSym.const d) = s at hs_sub
      cases hs : π.sym i with
      | const c =>
        rw [hs] at h hs_sub; dsimp only at h hs_sub; rw [← hs_sub, h]
        have := hm.1.1 i; simpa only [hs] using this
      | outer p =>
        rw [hs] at h hs_sub; dsimp only at h hs_sub; rw [← hs_sub]
        dsimp only; rw [h, houter p]
        have := hm.1.1 i; simpa only [hs] using this
      | fresh q =>
        rw [hs] at h hs_sub; dsimp only at h hs_sub
        by_cases hlt : q.val < j
        · rw [dite_eq_left hlt] at hs_sub; rw [← hs_sub]
          dsimp only; rw [h, ite_eq_right (by omega : q.val ≠ j), hfw_eq ⟨q.val, hlt⟩]
          exact apply_eq_freshWitness hm.1 hs
        · rw [dite_eq_right hlt] at hs_sub; rw [← hs_sub]
          dsimp only; rw [h, ite_eq_left (by omega : q.val = j)]
    exact hcase ((π.substLast hd).sym i) rfl
  · rw [hfw_eq q]; exact hm.1.2.1 ⟨q.val, by omega⟩
  · rw [hfw_eq q, houter p]; exact hm.1.2.2.1 ⟨q.val, by omega⟩ p
  · rw [hfw_eq q₁, hfw_eq q₂]; exact hm.1.2.2.2 ⟨q₁.val, by omega⟩ ⟨q₂.val, by omega⟩ hlt
  · change (match π.sym i with
      | PatSym.const c => PatSym.const c | PatSym.outer p => PatSym.outer p
      | PatSym.fresh q =>
          if h : q.val < j then PatSym.fresh ⟨q.val, h⟩ else PatSym.const d) =
      PatSym.outer p at hp
    cases hs : π.sym i with
    | const _ => rw [hs] at hp; exact nomatch hp
    | fresh q =>
      rw [hs] at hp; dsimp only at hp
      by_cases hlt : q.val < j <;> simp only [hlt, ↓reduceDIte] at hp <;> exact nomatch hp
    | outer p₀ =>
      rw [hs] at hp; obtain ⟨rfl⟩ := PatSym.outer.inj hp
      have h := hinner_eq i; rw [hs] at h; rw [h]
      exact ⟨(hm.2 i p hs).1, fun p' hp' ↦ by rw [houter p']; exact (hm.2 i p hs).2 p' hp'⟩

/-! ### 3. Internal `ZFSet` encoding of `canonCell` -/

/-- Internal `ZFSet` definition of `canonCell` parameterized by `code ∈ patCode`. -/
def canonCellZF (V : Set ZFSet.{u}) [TransitiveModel V] (X D : ZFSet.{u})
    (r m j : ℕ) (code : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦
    (∀ i ∈ zfNat.{u} m,
      (∃ d ∈ D, apply code i = ZFSet.pair (zfNat 0) d ∧ apply t (ordAdd (zfNat r) i) = d) ∨
      (∃ p ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) p ∧
        apply t (ordAdd (zfNat r) i) = apply t p ∧
        apply t (ordAdd (zfNat r) i) ∉ D ∧
        ∀ p' ∈ p, apply t (ordAdd (zfNat r) i) ≠ apply t p') ∨
      (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
        apply t (ordAdd (zfNat r) i) ∉ D ∧
        (∀ p ∈ zfNat.{u} r, apply t (ordAdd (zfNat r) i) ≠ apply t p) ∧
        ∀ w ∈ zfNat.{u} m, apply code w = ZFSet.pair (zfNat 2) q →
          apply t (ordAdd (zfNat r) i) = apply t (ordAdd (zfNat r) w))) ∧
    (∀ q₁ ∈ zfNat.{u} j, ∀ q₂ ∈ zfNat.{u} j, q₁ ∈ q₂ →
      ∀ w₁ ∈ zfNat.{u} m, ∀ w₂ ∈ zfNat.{u} m,
        apply code w₁ = ZFSet.pair (zfNat 2) q₁ →
        apply code w₂ = ZFSet.pair (zfNat 2) q₂ →
        lexLt (apply t (ordAdd (zfNat r) w₁)) (apply t (ordAdd (zfNat r) w₂))))
    (tuples V X (zfNat (r + m)))

/-- `canonCellZF` agrees exactly with `canonCell` on `encodePat π`. -/
theorem canonCellZF_eq {D : ZFSet.{u}} {r m j : ℕ} (π : OutsidePat D r m j) :
    canonCellZF V X D r m j (encodePat π) = canonCell V X π := by
  ext t
  simp only [canonCellZF, canonCell, canonMatches, OutsidePat.matchesPat, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ?_
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨⟨fun i ↦ ?_, fun q ↦ ?_, fun q p ↦ ?_, fun q₁ q₂ hlt ↦ ?_⟩, fun i p hp ↦ ?_⟩
    · have hi := h1 (zfNat i.val) (index_mem i)
      rw [ordAdd_zfNat] at hi
      dsimp only [encodePat] at hi; rw [tuple_apply _ i] at hi
      cases hs : π.sym i with
      | const d =>
        simp only [hs, encodeSym] at hi
        rcases hi with ⟨_, _, he, hv⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩
        · exact hv.trans (ZFSet.pair_inj.mp he).2.symm
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      | outer p =>
        simp only [hs, encodeSym] at hi
        rcases hi with ⟨_, _, he, _⟩ | ⟨_, _, he, hv, _⟩ | ⟨_, _, he, _⟩
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
        · exact hv.trans (congrArg (apply t) (ZFSet.pair_inj.mp he).2.symm)
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      | fresh q =>
        simp only [hs, encodeSym] at hi
        rcases hi with ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, he, _, _, hsame⟩
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
        · have hw := hsame (zfNat (π.freshWitness q).val) (index_mem _) (by
            rw [tuple_apply _ (π.freshWitness q), π.sym_freshWitness q]; dsimp only [encodeSym]
            exact congrArg (ZFSet.pair (zfNat 2)) (ZFSet.pair_inj.mp he).2)
          rwa [ordAdd_zfNat] at hw
    · have hi := h1 (zfNat (π.freshWitness q).val) (index_mem _)
      rw [ordAdd_zfNat] at hi; dsimp only [encodePat] at hi
      rw [tuple_apply _ (π.freshWitness q), π.sym_freshWitness q] at hi
      simp only [encodeSym] at hi
      rcases hi with ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, _, hnd, _⟩
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      · exact hnd
    · have hi := h1 (zfNat (π.freshWitness q).val) (index_mem _)
      rw [ordAdd_zfNat] at hi; dsimp only [encodePat] at hi
      rw [tuple_apply _ (π.freshWitness q), π.sym_freshWitness q] at hi
      simp only [encodeSym] at hi
      rcases hi with ⟨_, _, he, _⟩ | ⟨_, _, he, _⟩ | ⟨_, _, _, _, hne, _⟩
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      · exact hne (zfNat p.val) (index_mem p)
    · have hw := h2 (zfNat q₁.val) (index_mem q₁) (zfNat q₂.val) (index_mem q₂)
        (zfNat_mem_iff.mpr hlt) (zfNat (π.freshWitness q₁).val) (index_mem _)
        (zfNat (π.freshWitness q₂).val) (index_mem _)
        (by dsimp only [encodePat]; rw [tuple_apply _ _, π.sym_freshWitness q₁]; rfl)
        (by dsimp only [encodePat]; rw [tuple_apply _ _, π.sym_freshWitness q₂]; rfl)
      rwa [ordAdd_zfNat, ordAdd_zfNat] at hw
    · have hi := h1 (zfNat i.val) (index_mem i)
      rw [ordAdd_zfNat] at hi
      dsimp only [encodePat] at hi; rw [tuple_apply _ i, hp] at hi
      simp only [encodeSym] at hi
      rcases hi with ⟨_, _, he, _⟩ | ⟨_, _, he, _, hnd, hmin⟩ | ⟨_, _, he, _⟩
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      · have hpv : zfNat p.val = _ := (ZFSet.pair_inj.mp he).2
        exact ⟨hnd, fun p' hp' ↦ hmin (zfNat p'.val) (hpv ▸ zfNat_mem_iff.mpr hp')⟩
      · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
  · rintro ⟨hm, htie⟩
    refine ⟨fun i hi ↦ ?_, fun q₁ hq₁ q₂ hq₂ hlt w₁ hw₁ w₂ hw₂ he₁ he₂ ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := index_cases hi
      rw [ordAdd_zfNat]; dsimp only [encodePat]; rw [tuple_apply _ s]
      cases hs : π.sym s with
      | const d =>
        exact .inl ⟨d, π.const_mem s d hs, rfl, by have := hm.1 s; simpa only [hs] using this⟩
      | outer p =>
        refine .inr (.inl ⟨zfNat p.val, index_mem p, rfl,
          by have := hm.1 s; simpa only [hs] using this,
          (htie s p hs).1, fun p' hp' ↦ ?_⟩)
        obtain ⟨p'', rfl⟩ := index_cases hp'
        exact (htie s p hs).2 ⟨p''.val, lt_trans p''.isLt p.isLt⟩ (zfNat_mem_iff.mp hp')
      | fresh q =>
        refine .inr (.inr ⟨zfNat q.val, index_mem q, rfl,
          apply_eq_freshWitness hm hs ▸ hm.2.1 q,
          fun p hp ↦ by
            obtain ⟨p', rfl⟩ := index_cases hp
            exact apply_eq_freshWitness hm hs ▸ hm.2.2.1 q p',
          fun w hw hwe ↦ ?_⟩)
        obtain ⟨w', rfl⟩ := index_cases hw
        rw [ordAdd_zfNat]
        rw [tuple_apply _ w'] at hwe
        cases hsw : π.sym w' with
        | const _ =>
          simp only [hsw, encodeSym] at hwe
          exact absurd (zfNat_injective (ZFSet.pair_inj.mp hwe).1) (by omega)
        | outer _ =>
          simp only [hsw, encodeSym] at hwe
          exact absurd (zfNat_injective (ZFSet.pair_inj.mp hwe).1) (by omega)
        | fresh q' =>
          simp only [hsw, encodeSym] at hwe
          have : q' = q := Fin.ext (zfNat_injective (ZFSet.pair_inj.mp hwe).2)
          subst this
          exact (apply_eq_freshWitness hm hs).trans (apply_eq_freshWitness hm hsw).symm
    · obtain ⟨q₁', rfl⟩ := index_cases hq₁
      obtain ⟨q₂', rfl⟩ := index_cases hq₂
      obtain ⟨w₁', rfl⟩ := index_cases hw₁
      obtain ⟨w₂', rfl⟩ := index_cases hw₂
      rw [ordAdd_zfNat, ordAdd_zfNat]
      dsimp only [encodePat] at he₁ he₂
      rw [tuple_apply _ w₁'] at he₁; rw [tuple_apply _ w₂'] at he₂
      have hw₁f : π.sym w₁' = .fresh q₁' := by
        cases h : π.sym w₁' <;> simp only [h, encodeSym] at he₁
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he₁).1) (by omega)
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he₁).1) (by omega)
        · exact congrArg PatSym.fresh (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp he₁).2))
      have hw₂f : π.sym w₂' = .fresh q₂' := by
        cases h : π.sym w₂' <;> simp only [h, encodeSym] at he₂
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he₂).1) (by omega)
        · exact absurd (zfNat_injective (ZFSet.pair_inj.mp he₂).1) (by omega)
        · exact congrArg PatSym.fresh (Fin.ext (zfNat_injective (ZFSet.pair_inj.mp he₂).2))
      rw [apply_eq_freshWitness hm hw₁f, apply_eq_freshWitness hm hw₂f]
      exact hm.2.2.2 q₁' q₂' (zfNat_mem_iff.mp hlt)

/-- `canonCellZF` belongs to `V`. -/
theorem canonCellZF_mem (hx : X ∈ V) {D code : ZFSet.{u}} (hDm : D ∈ V) (hcm : code ∈ V)
    (r m j : ℕ) : canonCellZF V X D r m j code ∈ V := by
  have _ := hDm; have _ := hcm
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V20 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V20 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V20 2
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V20 r
  have _ : zfNat.{u} m ∈ V := zfNat_mem_V20 m
  have _ : zfNat.{u} j ∈ V := zfNat_mem_V20 j
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hdef : Definable1 V fun t ↦
      (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
        ((∃ d ∈ D, apply code i = ZFSet.pair (zfNat 0) d ∧ apply t ri = d) ∨
         (∃ p ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) p ∧
            apply t ri = apply t p ∧ apply t ri ∉ D ∧ ∀ p' ∈ p, apply t ri ≠ apply t p') ∨
         (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
            apply t ri ∉ D ∧ (∀ p ∈ zfNat.{u} r, apply t ri ≠ apply t p) ∧
            ∀ w ∈ zfNat.{u} m, apply code w = ZFSet.pair (zfNat 2) q →
              ∃ rw' ∈ V, rw' = ordAdd (zfNat r) w ∧ apply t ri = apply t rw'))) ∧
      (∀ q₁ ∈ zfNat.{u} j, ∀ q₂ ∈ zfNat.{u} j, q₁ ∈ q₂ →
        ∀ w₁ ∈ zfNat.{u} m, ∀ w₂ ∈ zfNat.{u} m,
          apply code w₁ = ZFSet.pair (zfNat 2) q₁ →
          apply code w₂ = ZFSet.pair (zfNat 2) q₂ →
          ∃ r1 ∈ V, r1 = ordAdd (zfNat r) w₁ ∧
          ∃ r2 ∈ V, r2 = ordAdd (zfNat r) w₂ ∧
          ∃ v1 ∈ V, v1 = apply t r1 ∧
          ∃ v2 ∈ V, v2 = apply t r2 ∧
          lexLt v1 v2) := by
    zfdef [hadd, hadd_m, def_lexLt (V := V), def_app (V := V), app_mem (V := V)]
  have hEq : canonCellZF V X D r m j code =
      ZFSet.sep (fun t ↦
        (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
          ((∃ d ∈ D, apply code i = ZFSet.pair (zfNat 0) d ∧ apply t ri = d) ∨
           (∃ p ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) p ∧
              apply t ri = apply t p ∧ apply t ri ∉ D ∧ ∀ p' ∈ p, apply t ri ≠ apply t p') ∨
           (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
              apply t ri ∉ D ∧ (∀ p ∈ zfNat.{u} r, apply t ri ≠ apply t p) ∧
              ∀ w ∈ zfNat.{u} m, apply code w = ZFSet.pair (zfNat 2) q →
                ∃ rw' ∈ V, rw' = ordAdd (zfNat r) w ∧ apply t ri = apply t rw'))) ∧
        (∀ q₁ ∈ zfNat.{u} j, ∀ q₂ ∈ zfNat.{u} j, q₁ ∈ q₂ →
          ∀ w₁ ∈ zfNat.{u} m, ∀ w₂ ∈ zfNat.{u} m,
            apply code w₁ = ZFSet.pair (zfNat 2) q₁ →
            apply code w₂ = ZFSet.pair (zfNat 2) q₂ →
            ∃ r1 ∈ V, r1 = ordAdd (zfNat r) w₁ ∧
            ∃ r2 ∈ V, r2 = ordAdd (zfNat r) w₂ ∧
            ∃ v1 ∈ V, v1 = apply t r1 ∧
            ∃ v2 ∈ V, v2 = apply t r2 ∧
            lexLt v1 v2)) (tuples V X (zfNat (r + m))) :=
    ZFSet.ext fun t ↦ by
      simp only [canonCellZF, ZFSet.mem_sep]
      refine and_congr_right fun htT ↦ and_congr ?_ ?_
      · exact forall_congr' fun i ↦ imp_congr_right fun hi ↦
          ⟨fun hd ↦ ⟨_, hadd_m _ (zfNat_mem_V20 r) _ (TransitiveModel.trans (zfNat_mem_V20 m) hi),
             rfl, hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
               (fun ⟨q, hq, he, hnd, hne, hall⟩ ↦ .inr (.inr ⟨q, hq, he, hnd, hne,
                 fun w hw hwe ↦ ⟨_, hadd_m _ (zfNat_mem_V20 r) _
                   (TransitiveModel.trans (zfNat_mem_V20 m) hw), rfl, hall w hw hwe⟩⟩)))⟩,
           fun ⟨_, _, rfl, hd⟩ ↦ hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
             (fun ⟨q, hq, he, hnd, hne, hall⟩ ↦ .inr (.inr ⟨q, hq, he, hnd, hne,
               fun w hw hwe ↦ let ⟨_, _, e, hv⟩ := hall w hw hwe; e ▸ hv⟩)))⟩
      · have htm := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V20 (r + m))) htT
        exact forall_congr' fun _ ↦ imp_congr_right fun _ ↦
          forall_congr' fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          forall_congr' fun w₁ ↦ imp_congr_right fun hw₁ ↦
          forall_congr' fun w₂ ↦ imp_congr_right fun hw₂ ↦
          imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
            ⟨fun h ↦
              let hr1 := hadd_m _ (zfNat_mem_V20 r) _ (TransitiveModel.trans (zfNat_mem_V20 m) hw₁)
              let hr2 := hadd_m _ (zfNat_mem_V20 r) _ (TransitiveModel.trans (zfNat_mem_V20 m) hw₂)
              ⟨_, hr1, rfl, _, hr2, rfl, _, apply_mem htm hr1, rfl, _, apply_mem htm hr2, rfl, h⟩,
             fun ⟨_, _, e1, _, _, e2, _, _, ev1, _, _, ev2, h⟩ ↦ by
               rwa [← e1, ← e2, ← ev1, ← ev2]⟩
  rw [hEq]; exact sep_mem_of_definable hdef (tuples_mem _ hx _ (zfNat_mem_V20 (r + m)))

/-- Uniform definability of `out = canonCellZF V X D r m j code`. -/
theorem def_canonCellZF (hx : X ∈ V) {D : ZFSet.{u}} (hDm : D ∈ V) (r m j : ℕ) :
    Definable2 V fun out code ↦ out = canonCellZF V X D r m j code := by
  have _ := hDm
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V20 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V20 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V20 2
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V20 r
  have _ : zfNat.{u} m ∈ V := zfNat_mem_V20 m
  have _ : zfNat.{u} j ∈ V := zfNat_mem_V20 j
  have _ := tuples_mem _ hx _ (zfNat_mem_V20 (r + m))
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hdef : Definable2 V fun out code ↦
      ∀ t ∈ V, t ∈ out ↔ t ∈ tuples V X (zfNat (r + m)) ∧
        (∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
          ((∃ d ∈ D, apply code i = ZFSet.pair (zfNat 0) d ∧ apply t ri = d) ∨
           (∃ p ∈ zfNat.{u} r, apply code i = ZFSet.pair (zfNat 1) p ∧
              apply t ri = apply t p ∧ apply t ri ∉ D ∧ ∀ p' ∈ p, apply t ri ≠ apply t p') ∨
           (∃ q ∈ zfNat.{u} j, apply code i = ZFSet.pair (zfNat 2) q ∧
              apply t ri ∉ D ∧ (∀ p ∈ zfNat.{u} r, apply t ri ≠ apply t p) ∧
              ∀ w ∈ zfNat.{u} m, apply code w = ZFSet.pair (zfNat 2) q →
                ∃ rw' ∈ V, rw' = ordAdd (zfNat r) w ∧ apply t ri = apply t rw'))) ∧
        (∀ q₁ ∈ zfNat.{u} j, ∀ q₂ ∈ zfNat.{u} j, q₁ ∈ q₂ →
          ∀ w₁ ∈ zfNat.{u} m, ∀ w₂ ∈ zfNat.{u} m,
            apply code w₁ = ZFSet.pair (zfNat 2) q₁ →
            apply code w₂ = ZFSet.pair (zfNat 2) q₂ →
            ∃ r1 ∈ V, r1 = ordAdd (zfNat r) w₁ ∧
            ∃ r2 ∈ V, r2 = ordAdd (zfNat r) w₂ ∧
            ∃ v1 ∈ V, v1 = apply t r1 ∧
            ∃ v2 ∈ V, v2 = apply t r2 ∧
            lexLt v1 v2) := by
    zfdef [hadd, hadd_m, def_lexLt (V := V), def_app (V := V), app_mem (V := V)]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hcm := canonCellZF_mem hx hDm (hρ 1) r m j
    have hiff : ∀ t ∈ V,
        ((∀ i ∈ zfNat.{u} m, ∃ ri ∈ V, ri = ordAdd (zfNat r) i ∧
          ((∃ d ∈ D, apply (ρ 1) i = ZFSet.pair (zfNat 0) d ∧ apply t ri = d) ∨
           (∃ p ∈ zfNat.{u} r, apply (ρ 1) i = ZFSet.pair (zfNat 1) p ∧
              apply t ri = apply t p ∧ apply t ri ∉ D ∧ ∀ p' ∈ p, apply t ri ≠ apply t p') ∨
           (∃ q ∈ zfNat.{u} j, apply (ρ 1) i = ZFSet.pair (zfNat 2) q ∧
              apply t ri ∉ D ∧ (∀ p ∈ zfNat.{u} r, apply t ri ≠ apply t p) ∧
              ∀ w ∈ zfNat.{u} m, apply (ρ 1) w = ZFSet.pair (zfNat 2) q →
                ∃ rw' ∈ V, rw' = ordAdd (zfNat r) w ∧ apply t ri = apply t rw'))) ∧
        (∀ q₁ ∈ zfNat.{u} j, ∀ q₂ ∈ zfNat.{u} j, q₁ ∈ q₂ →
          ∀ w₁ ∈ zfNat.{u} m, ∀ w₂ ∈ zfNat.{u} m,
            apply (ρ 1) w₁ = ZFSet.pair (zfNat 2) q₁ →
            apply (ρ 1) w₂ = ZFSet.pair (zfNat 2) q₂ →
            ∃ r1 ∈ V, r1 = ordAdd (zfNat r) w₁ ∧
            ∃ r2 ∈ V, r2 = ordAdd (zfNat r) w₂ ∧
            ∃ v1 ∈ V, v1 = apply t r1 ∧
            ∃ v2 ∈ V, v2 = apply t r2 ∧
            lexLt v1 v2)) ↔
        ((∀ i ∈ zfNat.{u} m,
          (∃ d ∈ D, apply (ρ 1) i = ZFSet.pair (zfNat 0) d ∧ apply t (ordAdd (zfNat r) i) = d) ∨
          (∃ p ∈ zfNat.{u} r, apply (ρ 1) i = ZFSet.pair (zfNat 1) p ∧
            apply t (ordAdd (zfNat r) i) = apply t p ∧ apply t (ordAdd (zfNat r) i) ∉ D ∧
            ∀ p' ∈ p, apply t (ordAdd (zfNat r) i) ≠ apply t p') ∨
          (∃ q ∈ zfNat.{u} j, apply (ρ 1) i = ZFSet.pair (zfNat 2) q ∧
            apply t (ordAdd (zfNat r) i) ∉ D ∧
            (∀ p ∈ zfNat.{u} r, apply t (ordAdd (zfNat r) i) ≠ apply t p) ∧
            ∀ w ∈ zfNat.{u} m, apply (ρ 1) w = ZFSet.pair (zfNat 2) q →
              apply t (ordAdd (zfNat r) i) = apply t (ordAdd (zfNat r) w))) ∧
        (∀ q₁ ∈ zfNat.{u} j, ∀ q₂ ∈ zfNat.{u} j, q₁ ∈ q₂ →
          ∀ w₁ ∈ zfNat.{u} m, ∀ w₂ ∈ zfNat.{u} m,
            apply (ρ 1) w₁ = ZFSet.pair (zfNat 2) q₁ →
            apply (ρ 1) w₂ = ZFSet.pair (zfNat 2) q₂ →
            lexLt (apply t (ordAdd (zfNat r) w₁)) (apply t (ordAdd (zfNat r) w₂)))) := fun t htm ↦
      and_congr
        (forall_congr' fun i ↦ imp_congr_right fun hi ↦
          ⟨fun ⟨_, _, rfl, hd⟩ ↦ hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
             (fun ⟨q, hq, he, hnd, hne, hall⟩ ↦ .inr (.inr ⟨q, hq, he, hnd, hne,
               fun w hw hwe ↦ let ⟨_, _, e, hv⟩ := hall w hw hwe; e ▸ hv⟩))),
           fun hd ↦ ⟨_, hadd_m _ (zfNat_mem_V20 r) _ (TransitiveModel.trans (zfNat_mem_V20 m) hi),
             rfl, hd.elim .inl (fun h2 ↦ h2.elim (.inr ∘ .inl)
               (fun ⟨q, hq, he, hnd, hne, hall⟩ ↦ .inr (.inr ⟨q, hq, he, hnd, hne,
                 fun w hw hwe ↦ ⟨_, hadd_m _ (zfNat_mem_V20 r) _
                   (TransitiveModel.trans (zfNat_mem_V20 m) hw), rfl, hall w hw hwe⟩⟩)))⟩⟩)
        (forall_congr' fun _ ↦ imp_congr_right fun _ ↦
          forall_congr' fun _ ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
          forall_congr' fun w₁ ↦ imp_congr_right fun hw₁ ↦
          forall_congr' fun w₂ ↦ imp_congr_right fun hw₂ ↦
          imp_congr_right fun _ ↦ imp_congr_right fun _ ↦
            ⟨fun ⟨_, _, e1, _, _, e2, _, _, ev1, _, _, ev2, h⟩ ↦ by
               rwa [← e1, ← e2, ← ev1, ← ev2],
             fun h ↦
               let hr1 := hadd_m _ (zfNat_mem_V20 r) _ (TransitiveModel.trans (zfNat_mem_V20 m) hw₁)
               let hr2 := hadd_m _ (zfNat_mem_V20 r) _ (TransitiveModel.trans (zfNat_mem_V20 m) hw₂)
               ⟨_, hr1, rfl, _, hr2, rfl, _, apply_mem htm hr1, rfl, _, apply_mem htm hr2, rfl, h⟩⟩)
    constructor
    · intro hall; refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, canonCellZF, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ hiff t htm
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hcm h1)).elim⟩
    · intro he t htm; rw [he, canonCellZF, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ (hiff t htm).symm

/-! ### 4. Coordinate swap `swapToR` and its inverse `swapFromR` -/

/-- Maps `(a, z', y) ∈ X^{r + j + 1}` to `(a, y, z') ∈ X^{r + 1 + j}`. -/
def swapToR (r j : ℕ) (i : Fin (r + 1 + j)) : Fin (r + j + 1) :=
  if h1 : i.val < r then ⟨i.val, by omega⟩
  else if h2 : i.val = r then ⟨r + j, by omega⟩
  else ⟨i.val - 1, by omega⟩

/-- Inverse map: maps `(a, y, z') ∈ X^{r + 1 + j}` to `(a, z', y) ∈ X^{r + j + 1}`. -/
def swapFromR (r j : ℕ) (i : Fin (r + j + 1)) : Fin (r + 1 + j) :=
  if h1 : i.val < r then ⟨i.val, by omega⟩
  else if h2 : i.val < r + j then ⟨i.val + 1, by omega⟩
  else ⟨r, by omega⟩

/-- `swapFromR` is left inverse to `swapToR`. -/
theorem swapFromR_swapToR (r j : ℕ) (i : Fin (r + 1 + j)) :
    swapFromR r j (swapToR r j i) = i := by
  apply Fin.ext; dsimp only [swapToR, swapFromR]
  by_cases h1 : i.val < r
  · simp [h1]
  · by_cases h2 : i.val = r
    · simp [h2]
    · have hi : i.val < r + 1 + j := i.isLt
      simp only [h1, h2, ↓reduceDIte, show i.val - 1 < r + j by omega,
        show ¬ i.val - 1 < r by omega]
      omega

/-- `swapToR` is left inverse to `swapFromR`. -/
theorem swapToR_swapFromR (r j : ℕ) (i : Fin (r + j + 1)) :
    swapToR r j (swapFromR r j i) = i := by
  apply Fin.ext; dsimp only [swapToR, swapFromR]
  by_cases h1 : i.val < r
  · simp [h1]
  · by_cases h2 : i.val < r + j
    · simp [h1, h2, show ¬ i.val + 1 < r by omega, show i.val + 1 ≠ r by omega]
    · have hi : i.val < r + j + 1 := i.isLt
      simp [h1, h2]; omega

end TopologyByExample.Forcing.CaptureWideModels
