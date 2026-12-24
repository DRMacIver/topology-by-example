/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.BoolEval
public import TopologyByExample.Forcing.CaptureTheta.RegularOpen
public import TopologyByExample.Forcing.Layer015

/-!
# Nice names and uniform forcing helpers for `CaptureTheta`

We provide three compact, reusable forcing helpers powered by `TreePoset.Uniform`
and `Layer011.definable_forces`:

1. `niceSubNames P B`: canonical `M.carrier`-set of nice `P`-names covering every
   subset `A ∈ powersetIn M[G] B` (for any ground set `B ∈ M.carrier`).
2. `exists_roClose_forced`: for any `TreePoset.Uniform` predicate `R`, the
   regular-open closure `roClose P { q ∈ P.P | ∀ G hG, q ∈ G → R M[G] (val G ∘ ρ) }`
   lies in `M.carrier` (via `Layer011.definable_forces` and `forces_iff_forall_generic`).
3. `exists_family_name_of_uniform`: builds a `P`-name `U_name` evaluating in every
   `P`-generic `G` to the graph `{ ⟨t, A⟩ | t ∈ finSeqs ω, A ∈ powersetIn M[G] ω,
   R M[G] (t, A, val G ∘ f) }` for any `TreePoset.Uniform` predicate `R`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep TreePoset

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}

/-! ### 1. Nice `P`-names for subsets of a ground set `B ∈ M.carrier` -/

/-- Helper: `ZFSet.range (fun x : B ↦ check P.one x.val) ∈ M.carrier`. -/
theorem checkImg_mem (P : ForcingPoset M.carrier) {B : ZFSet.{u}} (hB : B ∈ M.carrier) :
    ZFSet.range (fun x : B ↦ check P.one x.val) ∈ M.carrier := by
  have hchk := definable2_check (M := M.carrier) P.one_mem
  obtain ⟨Y, hYm, hY⟩ := replacement_of_definable hchk hB fun x hx ↦
    ⟨check P.one x, ⟨check_mem P.one_mem (TransitiveModel.trans hB hx), rfl⟩,
     fun _ h ↦ h.2⟩
  have heq : ZFSet.range (fun x : B ↦ check P.one x.val) = Y := ZFSet.ext fun c ↦ by
    rw [ZFSet.mem_range]
    constructor
    · rintro ⟨⟨x, hx⟩, rfl⟩
      exact (hY _).mpr ⟨check_mem P.one_mem (TransitiveModel.trans hB hx), x, hx, rfl⟩
    · intro hc
      obtain ⟨_, x, hx, hcx⟩ := (hY c).mp hc
      exact ⟨⟨x, hx⟩, hcx.symm⟩
  exact heq ▸ hYm

/-- The ground set of nice `P`-names for subsets of `B ∈ M.carrier`. -/
def niceSubNames (P : ForcingPoset M.carrier) (B : ZFSet.{u}) : ZFSet.{u} :=
  powersetIn M.carrier (ZFSet.prod (ZFSet.range fun x : B ↦ check P.one x.val) P.P)

/-- `niceSubNames P B ∈ M.carrier`. -/
theorem niceSubNames_mem (P : ForcingPoset M.carrier) {B : ZFSet.{u}} (hB : B ∈ M.carrier) :
    niceSubNames P B ∈ M.carrier :=
  powersetIn_mem (prod_mem (checkImg_mem P hB) P.P_mem)

/-- Every element of `niceSubNames P B` is a `P.P`-name in `M.carrier`. -/
theorem isName_of_mem_niceSubNames {B τ : ZFSet.{u}} (hB : B ∈ M.carrier)
    (hτ : τ ∈ niceSubNames P B) :
    τ ∈ M.carrier ∧ IsName P.P τ := by
  obtain ⟨hτm, hτs⟩ := (mem_powersetIn (prod_mem (checkImg_mem P hB) P.P_mem)).mp hτ
  refine ⟨hτm, isName_iff.mpr fun z hz ↦ ?_⟩
  obtain ⟨c, hc, p, hp, rfl⟩ := ZFSet.mem_prod.mp (hτs hz)
  obtain ⟨⟨x, _⟩, rfl⟩ := ZFSet.mem_range.mp hc
  exact ⟨check P.one x, p, rfl, hp, isName_check P.one_mem_P x⟩

/-- Every `A ∈ powersetIn M[G] B` (with `B ∈ M.carrier`) has a nice name in
`niceSubNames P B`. -/
theorem exists_niceSubName (hG : IsGeneric P G) {B A : ZFSet.{u}}
    (hB : B ∈ M.carrier) (hA : A ∈ powersetIn (M.extend P hG).carrier B) :
    ∃ τ ∈ niceSubNames P B, val G τ = A := by
  let N := M.extend P hG
  obtain ⟨σ, hσm, hσN, hσval⟩ :=
    ((mem_powersetIn (M := N.carrier) (subset_genericExtension P hG.one_mem hB)).mp hA).1
  have hAB : A ⊆ B :=
    ((mem_powersetIn (M := N.carrier) (subset_genericExtension P hG.one_mem hB)).mp hA).2
  have hfm := definable3_forcesMem P
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef_z : Definable1 M.carrier fun z ↦
      ∃ x ∈ B, ∃ p ∈ P.P, z = ZFSet.pair (check P.one x) p ∧
        ForcesMem P p (check P.one x) σ := by
    have hfm' : Definable2 M.carrier fun p c ↦ ForcesMem P p c σ :=
      ((hfm.reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hσm).of_iff fun _ _ ↦ Iff.rfl
    have h1 : Definable1 M.carrier fun z ↦
        ∃ x ∈ B, ∃ p ∈ P.P, ∃ c ∈ M.carrier, c = check P.one x ∧
          z = ZFSet.pair c p ∧ ForcesMem P p c σ := by
      have _ := P.P_mem
      exact (by zfdef [hchk, hfm'] : Definable1 M.carrier fun z ↦
        ∃ x ∈ B, ∃ p ∈ P.P, ∃ c ∈ M.carrier, c = check P.one x ∧
          z = ZFSet.pair c p ∧ ForcesMem P p c σ)
    exact h1.of_iff fun _ _ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
      exists_congr fun p ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, h1, h2⟩ ↦ he ▸ ⟨h1, h2⟩,
         fun ⟨h1, h2⟩ ↦ ⟨check P.one x, check_mem P.one_mem (TransitiveModel.trans hB hx),
           rfl, h1, h2⟩⟩
  let imgB := ZFSet.range fun x : B ↦ check P.one x.val
  have himg_mem : imgB ∈ M.carrier := checkImg_mem P hB
  let τ := ZFSet.sep (fun z ↦ ∃ x ∈ B, ∃ p ∈ P.P, z = ZFSet.pair (check P.one x) p ∧
      ForcesMem P p (check P.one x) σ) (ZFSet.prod imgB P.P)
  have hτm : τ ∈ M.carrier := sep_mem_of_definable hdef_z (prod_mem himg_mem P.P_mem)
  have hτ_in : τ ∈ niceSubNames P B :=
    (mem_powersetIn (prod_mem himg_mem P.P_mem)).mpr ⟨hτm, ZFSet.sep_subset⟩
  refine ⟨τ, hτ_in, ZFSet.ext fun x ↦ ?_⟩
  rw [mem_val]
  constructor
  · rintro ⟨μ, p, hμp, hpG, rfl⟩
    obtain ⟨_, x', hx', p', _, he, hf⟩ := ZFSet.mem_sep.mp hμp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hG.one_mem x', ← hσval]
    have := (truth_mem hG (check_mem P.one_mem (TransitiveModel.trans hB hx')) hσm
      (isName_check P.one_mem_P x') hσN).mpr ⟨p, hpG, hf⟩
    rwa [val_check hG.one_mem x'] at this
  · intro hxA
    have hxB : x ∈ B := hAB hxA
    have hxm : x ∈ M.carrier := TransitiveModel.trans hB hxB
    rw [← hσval] at hxA
    obtain ⟨p, hpG, hf⟩ := (truth_mem hG (check_mem P.one_mem hxm) hσm
      (isName_check P.one_mem_P x) hσN).mp (by rwa [val_check hG.one_mem x])
    exact ⟨check P.one x, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_range.mpr ⟨⟨x, hxB⟩, rfl⟩, hG.subset hpG⟩,
       x, hxB, p, hG.subset hpG, rfl, hf⟩, hpG, by rw [val_check hG.one_mem x]⟩

/-! ### 2. Definability of `Forces` with finite name environments -/

/-- `Forces P φ q (fun i ↦ if i < m then f i else ∅)` is definable in `M.carrier`. -/
theorem definable_forces_fin (P : ForcingPoset M.carrier) (φ : ZFFormula) :
    ∀ (m : ℕ) (f : ℕ → ZFSet.{u}), (∀ i, f i ∈ M.carrier) →
      Definable1 M.carrier fun q ↦
        Forces P φ q (fun i ↦ if i < m then f i else ∅) := by
  have hdf := definable_forces P φ
  have hspec : ∀ (k : ℕ) (f : ℕ → ZFSet.{u}), (∀ i, f i ∈ M.carrier) →
      DefinablePred M.carrier fun ρ ↦
        Forces P φ (ρ 0) (fun i ↦ if i < k then f i else ρ (i - k + 1)) := by
    intro k
    induction k with
    | zero =>
      intro f _
      exact hdf.of_iff fun ρ _ ↦ by
        simp only [Nat.not_lt_zero, ite_false, Nat.sub_zero]
    | succ k ih =>
      intro f hf
      have hprev := ih f hf
      have h1 := (hprev.reindex fun
          | 0 => 1
          | 1 => 0
          | n + 2 => n + 2).spec (hf k)
      exact h1.of_iff fun ρ _ ↦ by
        have heq : (fun i ↦ if i < k then f i
            else envCons (f k) ρ ((match i - k + 1 with
              | 0 => 1 | 1 => 0 | n + 2 => n + 2))) =
            (fun i ↦ if i < k + 1 then f i else ρ (i - (k + 1) + 1)) := by
          funext i
          by_cases hlt : i < k
          · simp [hlt, show i < k + 1 by omega]
          · by_cases heq : i = k
            · subst heq; simp [envCons]
            · simp [hlt, show ¬ i < k + 1 by omega,
                show i - k + 1 = (i - (k + 1)) + 2 by omega, envCons]
        change Forces P φ (ρ 0) _ ↔ Forces P φ (ρ 0) _
        exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)
  intro m f hf
  have h1 := ((hspec m f hf).reindex fun | 0 => 1 | _ => 0).spec (empty_mem M.carrier)
  exact h1.of_iff fun ρ _ ↦ by
    have heq : (fun i ↦ if i < m then f i
        else envCons ∅ ρ (match i - m + 1 with | 0 => 1 | _ => 0)) =
        (fun i ↦ if i < m then f i else ∅) := by
      funext i; by_cases h : i < m <;> simp [h, envCons]
    change Forces P φ (ρ 0) _ ↔ Forces P φ (ρ 0) _
    exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)

/-- Variant of `definable_forces_fin` with two free name parameters `t, τ` at slots `0, 1`
and fixed names `f` at slots `2, ..., m + 1`. -/
theorem definable3_forces_two (P : ForcingPoset M.carrier) (φ : ZFFormula)
    (m : ℕ) (f : ℕ → ZFSet.{u}) (hf : ∀ i, f i ∈ M.carrier) :
    Definable3 M.carrier fun q t τ ↦
      Forces P φ q (fun i ↦
        if i = 0 then t else if i = 1 then τ else if i < m + 2 then f (i - 2) else ∅) := by
  have hdf := definable_forces P φ
  have hspec : ∀ (k : ℕ),
      DefinablePred M.carrier fun ρ ↦
        Forces P φ (ρ 0) (fun i ↦
          if i = 0 then ρ 1
          else if i = 1 then ρ 2
          else if i < k + 2 then f (i - 2)
          else ρ (i - k + 1)) := by
    intro k
    induction k with
    | zero =>
      exact hdf.of_iff fun ρ _ ↦ by
        have heq : (fun i ↦ ρ (i + 1)) =
            (fun i ↦ if i = 0 then ρ 1 else if i = 1 then ρ 2
              else if i < 2 then f (i - 2) else ρ (i + 1)) := by
          funext i; match i with | 0 => simp | 1 => simp | n + 2 => simp
        change Forces P φ (ρ 0) _ ↔ Forces P φ (ρ 0) _
        exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)
    | succ k ih =>
      have h1 := (ih.reindex fun
          | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | n + 4 => n + 4).spec (hf k)
      exact h1.of_iff fun ρ _ ↦ by
        have heq : (fun i ↦
            if i = 0 then ρ 1
            else if i = 1 then ρ 2
            else if i < k + 2 then f (i - 2)
            else envCons (f k) ρ (match i - k + 1 with
              | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | n + 4 => n + 4)) =
            (fun i ↦
              if i = 0 then ρ 1
              else if i = 1 then ρ 2
              else if i < k + 3 then f (i - 2)
              else ρ (i - (k + 1) + 1)) := by
          funext i
          match i with
          | 0 => simp
          | 1 => simp
          | i + 2 =>
            by_cases hlt : i < k
            · simp [show i + 2 < k + 2 by omega, show i + 2 < k + 3 by omega]
            · by_cases heq : i = k
              · subst heq; simp [envCons]
              · have hgt : ¬ i + 2 < k + 2 := by omega
                have hgt2 : ¬ i + 2 < k + 3 := by omega
                have hm : i + 2 - k + 1 = (i - (k + 1)) + 4 := by omega
                have hm2 : i + 2 - (k + 1) + 1 = (i - (k + 1)) + 3 := by omega
                rw [ite_eq_right (Nat.succ_ne_zero _), ite_eq_right (by omega), ite_eq_right hgt,
                    ite_eq_right hgt2, hm, hm2]
                simp [envCons]
        change Forces P φ (ρ 0) _ ↔ Forces P φ (ρ 0) _
        exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)
  have h1 := ((hspec m).reindex fun | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0).spec (empty_mem M.carrier)
  exact h1.of_iff fun ρ _ ↦ by
    have heq : (fun i ↦
        if i = 0 then ρ 1
        else if i = 1 then ρ 2
        else if i < m + 2 then f (i - 2)
        else envCons ∅ ρ (match i - m + 1 with | 0 => 1 | 1 => 2 | 2 => 3 | _ => 0)) =
        (fun i ↦
          if i = 0 then ρ 1
          else if i = 1 then ρ 2
          else if i < m + 2 then f (i - 2)
          else ∅) := by
      funext i
      match i with
      | 0 => simp
      | 1 => simp
      | i + 2 =>
        by_cases hlt : i + 2 < m + 2
        · simp [hlt]
        · have hge : m ≤ i := by omega
          have hm : i + 2 - m + 1 = (i - m) + 3 := by omega
          rw [ite_eq_right (Nat.succ_ne_zero _), ite_eq_right (by omega), ite_eq_right hlt, hm]
          have : (i - m) + 3 = (i - m - 1) + 4 ∨ (i - m) + 3 = 3 := by omega
          rcases this with hd | h3
          · rw [hd, ite_eq_right (Nat.succ_ne_zero _), ite_eq_right (by omega), ite_eq_right hlt]
            rfl
          · rw [h3, ite_eq_right (Nat.succ_ne_zero _), ite_eq_right (by omega), ite_eq_right hlt]
            rfl
    change Forces P φ (ρ 0) _ ↔ Forces P φ (ρ 0) _
    exact Iff.of_eq (congrArg (Forces P φ (ρ 0)) heq)

/-! ### 3. `roClose` of a uniformly forced truth set belongs to `M.carrier` -/

/-- Helper: `Realize` only depends on variables `< φ.freeBound`. -/
private theorem realize_congr_fb {V : Set ZFSet.{u}} {φ : ZFFormula}
    {ρ₁ ρ₂ : ℕ → ZFSet.{u}} (heq : ∀ i < φ.freeBound, ρ₁ i = ρ₂ i) :
    Realize V φ ρ₁ ↔ Realize V φ ρ₂ := by
  induction φ generalizing ρ₁ ρ₂ with
  | mem i j =>
    have hi := heq i (by simp [ZFFormula.freeBound])
    have hj := heq j (by simp [ZFFormula.freeBound])
    simp [Realize, hi, hj]
  | eq i j =>
    have hi := heq i (by simp [ZFFormula.freeBound])
    have hj := heq j (by simp [ZFFormula.freeBound])
    simp [Realize, hi, hj]
  | not φ ih =>
    exact not_congr (ih heq)
  | and φ ψ ihφ ihψ =>
    exact and_congr
      (ihφ fun i hi ↦ heq i (by simp [ZFFormula.freeBound]; omega))
      (ihψ fun i hi ↦ heq i (by simp [ZFFormula.freeBound]; omega))
  | ex φ ih =>
    refine exists_congr fun x ↦ and_congr_right fun _ ↦ ih fun i hi ↦ ?_
    cases i with
    | zero => rfl
    | succ i =>
      exact heq i (by
        simp only [ZFFormula.freeBound] at hi ⊢; omega)

/-- Replacing a `P`-name environment outside `φ.freeBound` leaves `Forces P φ`
unchanged. -/
theorem forces_congr_freeBound (P : ForcingPoset M.carrier) (φ : ZFFormula)
    {p : ZFSet.{u}} (hp : p ∈ P.P) {ρ₁ ρ₂ : ℕ → ZFSet.{u}}
    (h1M : ∀ i, ρ₁ i ∈ M.carrier) (h1N : ∀ i, IsName P.P (ρ₁ i))
    (h2M : ∀ i, ρ₂ i ∈ M.carrier) (h2N : ∀ i, IsName P.P (ρ₂ i))
    (heq : ∀ i < φ.freeBound, ρ₁ i = ρ₂ i) :
    Forces P φ p ρ₁ ↔ Forces P φ p ρ₂ := by
  rw [forces_iff_forall_generic M P φ hp h1M h1N,
      forces_iff_forall_generic M P φ hp h2M h2N]
  exact forall_congr' fun G ↦ forall_congr' fun _ ↦ imp_congr_right fun _ ↦
    realize_congr_fb fun i hi ↦ by simp [heq i hi]

/-- For any `TreePoset.Uniform` predicate `R` and `P`-name environment `ρ`,
the regular-open set `roClose P { q ∈ P.P | ∀ G hG, q ∈ G →
R (M.extend P hG).carrier (val G ∘ ρ) }` belongs to `M.carrier`. -/
theorem exists_roClose_forced (P : ForcingPoset M.carrier)
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hR : Uniform.{u} R) {ρ : ℕ → ZFSet.{u}}
    (hρM : ∀ i, ρ i ∈ M.carrier) (hρN : ∀ i, IsName P.P (ρ i)) :
    ∃ r ∈ M.carrier, r ⊆ P.P ∧ IsRegular P r ∧
      r = roClose P (ZFSet.sep (fun q ↦ ∀ G, ∀ hG : IsGeneric P G, q ∈ G →
        R (M.extend P hG).carrier (val G ∘ ρ)) P.P) := by
  obtain ⟨φ, hφ⟩ := hR
  let ρ' : ℕ → ZFSet.{u} := fun i ↦ if i < φ.freeBound then ρ i else ∅
  have hρ'M : ∀ i, ρ' i ∈ M.carrier := fun i ↦ by
    dsimp only [ρ']; split <;> [exact hρM i; exact empty_mem M.carrier]
  have hρ'N : ∀ i, IsName P.P (ρ' i) := fun i ↦ by
    dsimp only [ρ']; split
    · exact hρN i
    · exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
  have hS_eq : ZFSet.sep (fun q ↦ Forces P φ q ρ') P.P =
      ZFSet.sep (fun q ↦ ∀ G, ∀ hG : IsGeneric P G, q ∈ G →
        R (M.extend P hG).carrier (val G ∘ ρ)) P.P := by
    ext q; simp only [ZFSet.mem_sep]
    refine and_congr_right fun hq ↦ ?_
    rw [forces_congr_freeBound P φ hq hρ'M hρ'N hρM hρN (fun i hi ↦ by simp [ρ', hi])]
    rw [forces_iff_forall_generic M P φ hq hρM hρN]
    refine forall_congr' fun G ↦ forall_congr' fun hG ↦ imp_congr_right fun _ ↦ ?_
    exact hφ (M.extend P hG).carrier (val G ∘ ρ) fun i ↦ ⟨ρ i, hρM i, hρN i, rfl⟩
  have hSm : ZFSet.sep (fun q ↦ Forces P φ q ρ') P.P ∈ M.carrier :=
    sep_mem_of_definable (definable_forces_fin P φ φ.freeBound ρ hρM) P.P_mem
  have hrm : roClose P (ZFSet.sep (fun q ↦ Forces P φ q ρ') P.P) ∈ M.carrier :=
    roClose_mem hSm
  exact ⟨_, hrm, roClose_sub, roClose_regular, by rw [← hS_eq]⟩

/-- Build a `P`-name `U_name ∈ M.carrier` evaluating in every `P`-generic `G`
to `{ ⟨t, A⟩ | t ∈ finSeqs ω, A ∈ powersetIn M[G] ω, R M[G] (t, A, val G ∘ f) }`. -/
theorem exists_family_name_of_uniform (P : ForcingPoset M.carrier)
    {R : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}
    (hR : Uniform.{u} R) (m : ℕ) (f : ℕ → ZFSet.{u})
    (hfM : ∀ i, f i ∈ M.carrier) (hfN : ∀ i, IsName P.P (f i)) :
    ∃ U_name ∈ M.carrier, CaptureIteration.Name P U_name ∧
      ∀ G, ∀ hG : IsGeneric P G,
        val G U_name = ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
          ∃ A ∈ powersetIn (M.extend P hG).carrier ZFSet.omega.{u},
            z = ZFSet.pair t A ∧
            R (M.extend P hG).carrier (fun i ↦
              if i = 0 then t else if i = 1 then A
              else if i < m + 2 then val G (f (i - 2)) else ∅))
          (ZFSet.prod (finSeqs ZFSet.omega.{u})
            (powersetIn (M.extend P hG).carrier ZFSet.omega.{u})) := by
  obtain ⟨φ, hφ⟩ := hR
  have hfm : finSeqs ZFSet.omega.{u} ∈ M.carrier := finSeqs_mem_of_mem omega_mem
  have hωm : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hnn : niceSubNames P ZFSet.omega.{u} ∈ M.carrier := niceSubNames_mem P hωm
  have hchk := definable2_check (M := M.carrier) P.one_mem
  have hdef_op : Definable3 M.carrier fun t τ w ↦
      w = opairName P.one (check P.one t) τ := by
    have h1 : Definable3 M.carrier fun t τ w ↦
        ∃ c ∈ M.carrier, c = check P.one t ∧ w = opairName P.one c τ := by
      zfdef [hchk, definable3_opairName P.one_mem]
    exact h1.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, he, hw⟩ ↦ by dsimp only at hw ⊢; rwa [← he],
       fun hw ↦ ⟨check P.one (ρ 0), check_mem P.one_mem (hρ 0), rfl, hw⟩⟩
  have hdef_f := definable3_forces_two P φ m f hfM
  have hdef_pool : Definable2 M.carrier fun z w ↦
      ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ niceSubNames P ZFSet.omega.{u},
        z = ZFSet.pair t τ ∧ w = opairName P.one (check P.one t) τ := by
    zfdef [hdef_op]
  obtain ⟨pool, hpool_m, hpool_iff⟩ :=
    replacement_of_definable hdef_pool (prod_mem hfm hnn) fun z hz ↦ by
      obtain ⟨t, ht, τ, hτ, rfl⟩ := ZFSet.mem_prod.mp hz
      have htm := TransitiveModel.trans hfm ht
      have hτm := (isName_of_mem_niceSubNames hωm hτ).1
      refine ⟨opairName P.one (check P.one t) τ,
        ⟨opairName_mem P.one_mem (check_mem P.one_mem htm) hτm,
         t, ht, τ, hτ, rfl, rfl⟩, ?_⟩
      rintro w' ⟨-, t', _, τ', _, hp, hw⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact hw
  let U_name := ZFSet.sep (fun z ↦ ∃ t ∈ finSeqs ZFSet.omega.{u},
      ∃ τ ∈ niceSubNames P ZFSet.omega.{u}, ∃ p ∈ P.P,
        z = ZFSet.pair (opairName P.one (check P.one t) τ) p ∧
        Forces P φ p (fun i ↦
          if i = 0 then check P.one t else if i = 1 then τ
          else if i < m + 2 then f (i - 2) else ∅))
      (ZFSet.prod pool P.P)
  have hUm : U_name ∈ M.carrier := by
    have hinner : DefinablePred M.carrier fun ρ ↦
        ∃ p ∈ P.P, ∃ w ∈ M.carrier, w = opairName P.one (check P.one (ρ 1)) (ρ 0) ∧
          ∃ c ∈ M.carrier, c = check P.one (ρ 1) ∧
          ρ 2 = ZFSet.pair w p ∧
          Forces P φ p (fun i ↦
            if i = 0 then c else if i = 1 then ρ 0
            else if i < m + 2 then f (i - 2) else ∅) := by
      have _ := P.P_mem
      zfdef [hdef_op, hchk, hdef_f]
    have hdef_u : Definable1 M.carrier fun z ↦
        ∃ t ∈ finSeqs ZFSet.omega.{u}, ∃ τ ∈ niceSubNames P ZFSet.omega.{u}, ∃ p ∈ P.P,
          ∃ w ∈ M.carrier, w = opairName P.one (check P.one t) τ ∧
          ∃ c ∈ M.carrier, c = check P.one t ∧
          z = ZFSet.pair w p ∧
          Forces P φ p (fun i ↦
            if i = 0 then c else if i = 1 then τ
            else if i < m + 2 then f (i - 2) else ∅) := by
      have h1 := DefinablePred.bex_const TransitiveModel.trans hnn hinner
      have h2 := DefinablePred.bex_const TransitiveModel.trans hfm h1
      exact h2.of_iff fun _ _ ↦ Iff.rfl
    exact sep_mem_of_definable (hdef_u.of_iff fun _ _ ↦
      exists_congr fun t ↦ and_congr_right fun ht ↦
        exists_congr fun τ ↦ and_congr_right fun hτ ↦
          exists_congr fun p ↦ and_congr_right fun _ ↦
            ⟨fun ⟨_, _, hw, _, _, hc, hz, hf⟩ ↦ ⟨hw ▸ hz, hc ▸ hf⟩,
             fun ⟨hz, hf⟩ ↦
               ⟨_, opairName_mem P.one_mem
                   (check_mem P.one_mem (TransitiveModel.trans (M := M.carrier) hfm ht))
                   (isName_of_mem_niceSubNames hωm hτ).1, rfl,
                _, check_mem P.one_mem (TransitiveModel.trans (M := M.carrier) hfm ht),
                rfl, hz, hf⟩⟩)
      (prod_mem hpool_m P.P_mem)
  have hUN : IsName P.P U_name := isName_iff.mpr fun z hz ↦ by
    obtain ⟨_, t, _, τ, hτ, p, hp, rfl, -⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, p, rfl, hp, isName_opairName P.one_mem_P (isName_check P.one_mem_P t)
      (isName_of_mem_niceSubNames hωm hτ).2⟩
  refine ⟨U_name, hUm, ⟨hUm, hUN⟩, fun G hG ↦ ZFSet.ext fun w ↦ ?_⟩
  rw [mem_val, ZFSet.mem_sep]
  constructor
  · rintro ⟨σ, p, hsp, hpG, rfl⟩
    obtain ⟨_, t, ht, τ, hτ, p', _, he, hf⟩ := ZFSet.mem_sep.mp hsp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have htm := TransitiveModel.trans hfm ht
    obtain ⟨hτm, hτN⟩ := isName_of_mem_niceSubNames hωm hτ
    let ρ : ℕ → ZFSet.{u} := fun i ↦
      if i = 0 then check P.one t else if i = 1 then τ
      else if i < m + 2 then f (i - 2) else ∅
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
      dsimp only [ρ]; split
      · exact check_mem P.one_mem htm
      · split
        · exact hτm
        · split <;> [exact hfM _; exact empty_mem M.carrier]
    have hρN : ∀ i, IsName P.P (ρ i) := fun i ↦ by
      dsimp only [ρ]; split
      · exact isName_check P.one_mem_P t
      · split
        · exact hτN
        · split
          · exact hfN _
          · exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    have hrel := (truth_lemma hG φ hρM hρN).mpr ⟨p, hpG, hf⟩
    have hR_val := (hφ (M.extend P hG).carrier (val G ∘ ρ)
      fun i ↦ ⟨ρ i, hρM i, hρN i, rfl⟩).mp hrel
    have hA_mem : val G τ ∈ powersetIn (M.extend P hG).carrier ZFSet.omega.{u} := by
      refine (mem_powersetIn omega_mem).mpr ⟨⟨τ, hτm, hτN, rfl⟩, fun x hx ↦ ?_⟩
      obtain ⟨μ, q, hμq, _, rfl⟩ := mem_val.mp hx
      obtain ⟨a, ha, b, hb, he_pair⟩ := ZFSet.mem_prod.mp
        (((mem_powersetIn (prod_mem (checkImg_mem P hωm) P.P_mem)).mp hτ).2 hμq)
      obtain ⟨hμa, -⟩ := ZFSet.pair_inj.mp he_pair
      obtain ⟨⟨c, hc⟩, rfl⟩ := ZFSet.mem_range.mp ha
      rw [hμa, val_check hG.one_mem]; exact hc
    have hval_eq : val G (opairName P.one (check P.one t) τ) = ZFSet.pair t (val G τ) := by
      rw [val_opairName hG.one_mem, val_check hG.one_mem]
    refine ⟨hval_eq ▸ ZFSet.pair_mem_prod.mpr ⟨ht, hA_mem⟩, t, ht, val G τ, hA_mem, hval_eq, ?_⟩
    convert hR_val using 1; funext i
    dsimp only [Function.comp_apply, ρ]
    match i with
    | 0 => simp [val_check hG.one_mem]
    | 1 => simp
    | i + 2 => by_cases hlt : i + 2 < m + 2 <;> simp [hlt, val_empty]
  · rintro ⟨-, t, ht, A, hA, rfl, hRA⟩
    obtain ⟨τ, hτ, hτval⟩ := exists_niceSubName hG hωm hA
    have htm := TransitiveModel.trans hfm ht
    obtain ⟨hτm, hτN⟩ := isName_of_mem_niceSubNames hωm hτ
    let ρ : ℕ → ZFSet.{u} := fun i ↦
      if i = 0 then check P.one t else if i = 1 then τ
      else if i < m + 2 then f (i - 2) else ∅
    have hρM : ∀ i, ρ i ∈ M.carrier := fun i ↦ by
      dsimp only [ρ]; split
      · exact check_mem P.one_mem htm
      · split
        · exact hτm
        · split <;> [exact hfM _; exact empty_mem M.carrier]
    have hρN : ∀ i, IsName P.P (ρ i) := fun i ↦ by
      dsimp only [ρ]; split
      · exact isName_check P.one_mem_P t
      · split
        · exact hτN
        · split
          · exact hfN _
          · exact isName_iff.mpr fun _ h ↦ (ZFSet.notMem_empty _ h).elim
    have hrel : Realize (genericExtension M.carrier P.P G) φ (val G ∘ ρ) :=
      (hφ (M.extend P hG).carrier (val G ∘ ρ) fun i ↦ ⟨ρ i, hρM i, hρN i, rfl⟩).mpr (by
        convert hRA using 1; funext i
        dsimp only [Function.comp_apply, ρ]
        match i with
        | 0 => simp [val_check hG.one_mem]
        | 1 => simp [hτval]
        | i + 2 => by_cases hlt : i + 2 < m + 2 <;> simp [hlt, val_empty])
    obtain ⟨p, hpG, hf⟩ := (truth_lemma hG φ hρM hρN).mp hrel
    have hmem_pool : opairName P.one (check P.one t) τ ∈ pool :=
      (hpool_iff (opairName P.one (check P.one t) τ)).mpr
        ⟨opairName_mem P.one_mem (check_mem P.one_mem htm) hτm,
         ZFSet.pair t τ, ZFSet.mem_prod.mpr ⟨t, ht, τ, hτ, rfl⟩, t, ht, τ, hτ, rfl, rfl⟩
    have hmem_U : ZFSet.pair (opairName P.one (check P.one t) τ) p ∈ U_name :=
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hmem_pool, hG.subset hpG⟩,
        t, ht, τ, hτ, p, hG.subset hpG, rfl, hf⟩
    exact ⟨opairName P.one (check P.one t) τ, p, hmem_U, hpG,
      by rw [val_opairName hG.one_mem, val_check hG.one_mem, hτval]⟩

end TopologyByExample.Forcing.CaptureTheta
