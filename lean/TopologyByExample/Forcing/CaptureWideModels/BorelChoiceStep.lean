/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceCanon

/-!
# Step relations and assembly helpers for `borel_choice_k`

Provides the internal definable Borel constructions used in the inductive
step of `borel_choice_k` (`notes/forcing/eight-models/guides.md` lines 77–116):

1. `isCountableIn_image_of_def`, `isCountableIn_biUnion_def`,
   `borel_finUnion_le`, `borel_biUnion_of_countable`, `borel_coord_eq_const`.
2. `substLastCode_mem_V`, `def_reindexTuple_eq`.
3. `dropYAndD`, `stepB`, `stepB_borel`, `stepB_mem`, `def_stepB`:
   builds the Borel set `{ (a, y, z', d) | d ∈ D ∧ (a, z') ∈ Ψ_j(A, substLast code d) }`
   for the `j + 1` recursive call on `powersetAlg`.
4. `extractFresh`, `def_extractFresh`, `assemblePhi`, `assemblePhi_mem`,
   `assemblePhi_borel`, `def_assemblePhi`, `mem_assemblePhi_of_canon`:
   assembles `Φ_A` across `j ≤ k` and `code ∈ patCode V D r k j` using the
   disjoint canonical pattern partition (`exists_canonPat`, `canonMatches_unique`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V21 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: `zfFinSeq m f ∈ V` whenever every `f i ∈ V`. -/
private theorem zfFinSeq_mem_V21 {m : ℕ} {f : Fin m → ZFSet.{u}} (hf : ∀ i, f i ∈ V) :
    zfFinSeq m f ∈ V := by
  induction m with
  | zero => exact empty_mem V
  | succ m ih =>
    exact insert_mem (pair_mem (zfNat_mem_V21 m) (hf (Fin.last m)))
      (ih fun i ↦ hf i.castSucc)

/-- `substLastCode m j code d ∈ V` whenever `code, d ∈ V`. -/
theorem substLastCode_mem_V {m j : ℕ} {code d : ZFSet.{u}} (hcm : code ∈ V) (hdm : d ∈ V) :
    substLastCode m j code d ∈ V :=
  zfFinSeq_mem_V21 fun i ↦ by
    by_cases he : apply code (zfNat i.val) = ZFSet.pair (zfNat 2) (zfNat j)
    · simp only [he, ↓reduceIte]; exact pair_mem (zfNat_mem_V21 0) hdm
    · simp only [he, ↓reduceIte]; exact apply_mem hcm (zfNat_mem_V21 i.val)

/-! ### 1. Basic `IsCountableIn` and `borel` helpers -/

/-- The image of a countable set under a definable total function is countable. -/
theorem isCountableIn_image_of_def {A B : ZFSet.{u}} (hAm : A ∈ V) (hBm : B ∈ V)
    (hAc : IsCountableIn V A) (R : ZFSet.{u} → ZFSet.{u} → Prop)
    (hdef : Definable2 V R)
    (htot : ∀ a ∈ A, ∃! b, b ∈ B ∧ R a b) :
    let S := ZFSet.sep (fun b ↦ ∃ a ∈ A, R a b) B
    S ∈ V ∧ IsCountableIn V S := by
  let S := ZFSet.sep (fun b ↦ ∃ a ∈ A, R a b) B
  have hSm : S ∈ V := sep_mem_of_definable (by have _ := hAm; zfdef [hdef]) hBm
  let g := ZFSet.pairSep R A S
  have hgm : g ∈ V := pairSep_mem hdef hAm hSm
  have hgf : ZFSet.IsFunc A S g := ⟨Filling.pairSep_subset, fun a ha ↦ by
    obtain ⟨b, ⟨hbB, hab⟩, huniq⟩ := htot a ha
    refine ⟨b, Filling.pair_mem_pairSep.mpr ⟨ha, ZFSet.mem_sep.mpr ⟨hbB, a, ha, hab⟩, hab⟩,
      fun b' hb' ↦ huniq b' ⟨ZFSet.sep_subset (Filling.pair_mem_pairSep.mp hb').2.1,
        (Filling.pair_mem_pairSep.mp hb').2.2⟩⟩⟩
  have hrg : ran g = S := ZFSet.ext fun b ↦ by
    rw [mem_ran]
    refine ⟨fun ⟨_, h⟩ ↦ (ZFSet.pair_mem_prod.mp (hgf.1 h)).2, fun hb ↦ ?_⟩
    obtain ⟨-, a, ha, hab⟩ := ZFSet.mem_sep.mp hb
    exact ⟨a, Filling.pair_mem_pairSep.mpr ⟨ha, hb, hab⟩⟩
  exact ⟨hSm, by change IsCountableIn V S; rw [← hrg]; exact countable_range hAm hAc hgm hgf⟩

/-- Internal countable union of a definable family indexed by a countable set `I`. -/
theorem isCountableIn_biUnion_def {I U : ZFSet.{u}} (hIm : I ∈ V) (hUm : U ∈ V)
    (hIc : IsCountableIn V I) (F : ZFSet.{u} → ZFSet.{u})
    (hdef : Definable2 V fun out i ↦ out = F i)
    (hFmem : ∀ i ∈ I, F i ∈ V) (hFsub : ∀ i ∈ I, F i ⊆ U)
    (hFcnt : ∀ i ∈ I, IsCountableIn V (F i)) :
    let S := ZFSet.sep (fun x ↦ ∃ i ∈ I, x ∈ F i) U
    S ∈ V ∧ IsCountableIn V S := by
  let S := ZFSet.sep (fun x ↦ ∃ i ∈ I, x ∈ F i) U
  have hSm : S ∈ V := by
    have _ := hIm
    have hd : Definable1 V fun x ↦ ∃ i ∈ I, ∃ Y ∈ V, Y = F i ∧ x ∈ Y := by zfdef [hdef]
    exact sep_mem_of_definable (hd.of_iff fun ρ _ ↦ exists_congr fun i ↦ and_congr_right fun hi ↦
      ⟨fun ⟨_, _, he, hx⟩ ↦ he ▸ hx, fun hx ↦ ⟨_, hFmem i hi, rfl, hx⟩⟩) hUm
  by_cases hne : ∃ i₀, i₀ ∈ I
  · obtain ⟨i₀, hi₀⟩ := hne
    obtain ⟨e, hem, her⟩ := exists_funsIn_ran_eq_of_isCountableIn hIm hIm (fun _ h ↦ h) hIc hi₀
    obtain ⟨heV, hef⟩ := (mem_funsIn omega_mem hIm).mp hem
    let g := ZFSet.pairSep (fun n Y ↦ ∃ i ∈ I, ZFSet.pair n i ∈ e ∧ Y = F i)
      ZFSet.omega.{u} (powersetIn V U)
    have hgm : g ∈ V := by
      have _ := hIm; have _ := heV
      exact pairSep_mem (by zfdef [hdef]) omega_mem (powersetIn_mem hUm)
    have hgf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V U) g :=
      ⟨Filling.pairSep_subset, fun n hn ↦ by
        let i := apply e n
        have hiI : i ∈ I := apply_mem_codomain hef hn
        refine ⟨F i, Filling.pair_mem_pairSep.mpr
          ⟨hn, (mem_powersetIn hUm).mpr ⟨hFmem i hiI, hFsub i hiI⟩,
            i, hiI, CaptureVertices.graph hef hn, rfl⟩,
          fun Y hY ↦ ?_⟩
        obtain ⟨_, _, i', _, hni', rfl⟩ := Filling.pair_mem_pairSep.mp hY
        have : i' = i := (isFunction_of_isFunc hef).2 n i' i hni' (CaptureVertices.graph hef hn)
        rw [this]⟩
    have hSeq : S = ZFSet.sUnion (ran g) := ZFSet.ext fun x ↦ by
      rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨_, i, hiI, hxF⟩
        obtain ⟨n, hn⟩ := mem_ran.mp (her.symm ▸ hiI)
        have hnω : n ∈ ZFSet.omega.{u} := (ZFSet.pair_mem_prod.mp (hef.1 hn)).1
        exact ⟨F i, mem_ran.mpr ⟨n, Filling.pair_mem_pairSep.mpr
          ⟨hnω, (mem_powersetIn hUm).mpr ⟨hFmem i hiI, hFsub i hiI⟩, i, hiI, hn, rfl⟩⟩, hxF⟩
      · rintro ⟨Y, hY, hxY⟩
        obtain ⟨n, hn⟩ := mem_ran.mp hY
        obtain ⟨_, _, i, hiI, _, rfl⟩ := Filling.pair_mem_pairSep.mp hn
        exact ⟨hFsub i hiI hxY, i, hiI, hxY⟩
    refine ⟨hSm, by
      change IsCountableIn V S; rw [hSeq]
      exact hasInjectionIn_sUnion_of_indexed_countable omega_mem
        hasInjectionIn_omega_prod_omega hgm (isFunction_of_isFunc hgf) (dom_eq_of_isFunc hgf)
        fun n hn ↦ by
          have hiI : apply e n ∈ I := apply_mem_codomain hef hn
          have hgn : apply g n = F (apply e n) := apply_eq_of_mem (isFunction_of_isFunc hgf)
            (Filling.pair_mem_pairSep.mpr ⟨hn, (mem_powersetIn hUm).mpr ⟨hFmem _ hiI, hFsub _ hiI⟩,
              apply e n, hiI, CaptureVertices.graph hef hn, rfl⟩)
          rw [hgn]; exact hFcnt _ hiI⟩
  · push Not at hne
    have hS0 : S = ∅ := ZFSet.ext fun x ↦
      ⟨fun h ↦ by obtain ⟨_, i, hi, _⟩ := ZFSet.mem_sep.mp h; exact (hne i hi).elim,
       fun h ↦ (ZFSet.notMem_empty x h).elim⟩
    exact ⟨hSm, by change IsCountableIn V S; rw [hS0]; exact isCountableIn_empty⟩

/-- Finite union of Borel sets over `j ≤ k` is Borel. -/
theorem borel_finUnion_le (hx : X ∈ V) {m : ℕ} (k : ℕ) (F : ℕ → ZFSet.{u})
    (hF : ∀ j ≤ k, F j ∈ borel V X (zfNat m)) :
    ZFSet.sep (fun t ↦ ∃ j : ℕ, j ≤ k ∧ t ∈ F j) (tuples V X (zfNat m)) ∈
      borel V X (zfNat m) := by
  induction k with
  | zero =>
    have hEq : ZFSet.sep (fun t ↦ ∃ j : ℕ, j ≤ 0 ∧ t ∈ F j) (tuples V X (zfNat m)) = F 0 :=
      ZFSet.ext fun t ↦ by
        simp only [ZFSet.mem_sep, Nat.le_zero, exists_eq_left]
        exact ⟨And.right, fun ht ↦ ⟨borel_sub hx (zfNat_mem_V21 m) (hF 0 le_rfl) ht, ht⟩⟩
    rw [hEq]; exact hF 0 le_rfl
  | succ k ih =>
    have hEq : ZFSet.sep (fun t ↦ ∃ j : ℕ, j ≤ k + 1 ∧ t ∈ F j) (tuples V X (zfNat m)) =
        ZFSet.sep (fun t ↦ ∃ j : ℕ, j ≤ k ∧ t ∈ F j) (tuples V X (zfNat m)) ∪ F (k + 1) :=
      ZFSet.ext fun t ↦ by
        simp only [ZFSet.mem_sep, ZFSet.mem_union]
        constructor
        · rintro ⟨ht, j, hj, hmem⟩
          rcases Nat.lt_or_eq_of_le hj with hlt | rfl
          · exact .inl ⟨ht, j, Nat.le_of_lt_succ hlt, hmem⟩
          · exact .inr hmem
        · rintro (⟨ht, j, hj, hmem⟩ | hmem)
          · exact ⟨ht, j, Nat.le_succ_of_le hj, hmem⟩
          · exact ⟨borel_sub hx (zfNat_mem_V21 m) (hF (k + 1) le_rfl) hmem, k + 1, le_rfl, hmem⟩
    rw [hEq]
    exact borel_union' hx (zfNat_mem_V21 m) (ih fun j hj ↦ hF j (Nat.le_succ_of_le hj))
      (hF (k + 1) le_rfl)

/-- Countable union of Borel sets indexed by a countable set `I ∈ V`. -/
theorem borel_biUnion_of_countable (hx : X ∈ V) {m : ℕ} {I : ZFSet.{u}}
    (hIm : I ∈ V) (hIc : IsCountableIn V I) (F : ZFSet.{u} → ZFSet.{u})
    (hdef : Definable2 V fun out i ↦ out = F i)
    (hFb : ∀ i ∈ I, F i ∈ borel V X (zfNat m)) :
    ZFSet.sep (fun t ↦ ∃ i ∈ I, t ∈ F i) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hBm := borel_mem _ hx _ (zfNat_mem_V21 m)
  obtain ⟨Sm, hSc⟩ := isCountableIn_image_of_def hIm hBm hIc (fun i S ↦ S = F i)
    (hdef.reindex fun | 0 => 1 | _ => 0)
    (fun i hi ↦ ⟨F i, ⟨hFb i hi, rfl⟩, fun _ h ↦ h.2⟩)
  let S := ZFSet.sep (fun B ↦ ∃ i ∈ I, B = F i) (borel V X (zfNat m))
  have hEq : ZFSet.sep (fun t ↦ ∃ i ∈ I, t ∈ F i) (tuples V X (zfNat m)) = ZFSet.sUnion S :=
    ZFSet.ext fun t ↦ by
      simp only [ZFSet.mem_sep, ZFSet.mem_sUnion, S]
      constructor
      · rintro ⟨_, i, hi, ht⟩; exact ⟨F i, ⟨hFb i hi, i, hi, rfl⟩, ht⟩
      · rintro ⟨B, ⟨_, i, hi, rfl⟩, ht⟩
        exact ⟨borel_sub hx (zfNat_mem_V21 m) (hFb i hi) ht, i, hi, ht⟩
  rw [hEq]
  exact (borel_closed hx (zfNat_mem_V21 m)).join S Sm ZFSet.sep_subset hSc

/-- `{ t ∈ tuples V X (zfNat m) | apply t i = d }` is Borel for `d ∈ X`. -/
theorem borel_coord_eq_const (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {m : ℕ} {i d : ZFSet.{u}} (hi : i ∈ zfNat m) (hd : d ∈ X) :
    ZFSet.sep (fun t ↦ apply t i = d) (tuples V X (zfNat m)) ∈ borel V X (zfNat m) := by
  have hc := borel_closed hx (zfNat_mem_V21 m)
  have hEq : ZFSet.sep (fun t ↦ apply t i = d) (tuples V X (zfNat m)) =
      neg (tuples V X (zfNat m)) (ZFSet.sep (fun t ↦ apply t i ≠ d) (tuples V X (zfNat m))) := by
    ext t; simp only [ZFSet.mem_sep, mem_neg]
    exact ⟨fun ⟨ht, he⟩ ↦ ⟨ht, fun ⟨_, hn⟩ ↦ hn he⟩,
      fun ⟨ht, hn⟩ ↦ ⟨ht, by by_contra h; exact hn ⟨ht, h⟩⟩⟩
  rw [hEq]; exact hc.compl _ (borel_ne_const hx hreals hi hd)

/-- Uniform definability of `u ∈ tuples V X (zfNat m) ∧ u = reindexTuple n m σ t`
for any fixed coordinate map `σ : Fin m → Fin n`. -/
theorem def_reindexTuple_eq (hx : X ∈ V) {n m : ℕ} (σ : Fin m → Fin n) :
    Definable2 V fun u t ↦
      u ∈ tuples V X (zfNat m) ∧ u = reindexTuple n m σ t := by
  have hfin : ∀ s : Finset (Fin m), Definable2 V fun u t ↦
      ∀ i ∈ s, apply u (zfNat i.val) = apply t (zfNat (σ i).val) := fun s ↦ by
    induction s using Finset.cons_induction with
    | empty => exact (by zfdef : Definable2 V fun _ _ ↦ True).of_iff fun _ _ ↦ by simp
    | cons i s hi ih =>
      have _ : zfNat.{u} i.val ∈ V := zfNat_mem_V21 i.val
      have _ : zfNat.{u} (σ i).val ∈ V := zfNat_mem_V21 (σ i).val
      exact (by zfdef [ih, def_app (V := V), app_mem (V := V)] : Definable2 V fun u t ↦
        apply u (zfNat i.val) = apply t (zfNat (σ i).val) ∧
        ∀ a ∈ s, apply u (zfNat a.val) = apply t (zfNat (σ a).val)).of_iff
        fun _ _ ↦ by simp only [Finset.mem_cons, forall_eq_or_imp]
  have hU := hfin Finset.univ
  have _ := tuples_mem _ hx _ (zfNat_mem_V21 m)
  exact (by zfdef [hU] : Definable2 V fun u t ↦ u ∈ tuples V X (zfNat m) ∧
    ∀ i ∈ (Finset.univ : Finset (Fin m)),
      apply u (zfNat i.val) = apply t (zfNat (σ i).val)).of_iff fun ρ _ ↦
    and_congr_right fun hu ↦ by
      constructor
      · intro hall
        have h1 := (mem_tuples hx (zfNat_mem_omega m)).mp hu
        have h2 := tuple_func
          (f := fun i : Fin m ↦ apply (ρ 1) (zfNat (σ i).val)) (A := X) fun i ↦ by
          have := hall i (Finset.mem_univ i)
          rw [← this]; exact apply_mem_codomain h1 (index_mem i)
        exact func_ext h1 h2 fun idx hidx ↦ by
          obtain ⟨i, rfl⟩ := index_cases hidx
          rw [hall i (Finset.mem_univ i)]; dsimp only [reindexTuple]; rw [tuple_apply _ i]
      · intro he i _; rw [he]; exact apply_reindexTuple σ _ i

/-! ### 2. `dropYAndD` and `stepB` -/

/-- Maps `(a, z') ∈ X^{r + j}` into `(a, y, z', d) ∈ X^{r + 1 + j + 1}`. -/
def dropYAndD (r j : ℕ) (i : Fin (r + j)) : Fin (r + 1 + j + 1) :=
  if i.val < r then ⟨i.val, by omega⟩ else ⟨i.val + 1, by omega⟩

/-- For `(A, code) ∈ 𝒜 × patCode V D r k (j + 1)`, defines the Borel set
`{ (a, y, z', d) | d ∈ D ∧ (a, z') ∈ Ψ_j(A, substLastCode k j code d) }`. -/
def stepB (V : Set ZFSet.{u}) [TransitiveModel V] (X D : ZFSet.{u})
    (r k j : ℕ) (Ψ A code : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ apply t (zfNat (r + 1 + j)) ∈ D ∧
    reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t ∈
      apply Ψ (ZFSet.pair A (substLastCode k j code (apply t (zfNat (r + 1 + j))))))
    (tuples V X (zfNat (r + 1 + j + 1)))

/-- `stepB` belongs to `V`. -/
theorem stepB_mem (hx : X ∈ V) {D Ψ A code : ZFSet.{u}}
    (hDm : D ∈ V) (hΨm : Ψ ∈ V) (hAm : A ∈ V) (hcm : code ∈ V) (r k j : ℕ) :
    stepB V X D r k j Ψ A code ∈ V := by
  have _ := hDm; have _ := hΨm; have _ := hAm; have _ := hcm
  have _ : zfNat.{u} (r + 1 + j) ∈ V := zfNat_mem_V21 (r + 1 + j)
  have hdef_re := def_reindexTuple_eq hx (dropYAndD r j)
  have hs := def_substLastCode (V := V) k j
  have hdef : Definable1 V fun t ↦
      ∃ d ∈ D, d = apply t (zfNat (r + 1 + j)) ∧
      ∃ sc ∈ V, sc = substLastCode k j code d ∧
      ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + j)) ∧
        u = reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t) ∧
        u ∈ apply Ψ (ZFSet.pair A sc) := by
    zfdef [hs, hdef_re, def_app (V := V), app_mem (V := V)]
  have hEq : stepB V X D r k j Ψ A code =
      ZFSet.sep (fun t ↦ ∃ d ∈ D, d = apply t (zfNat (r + 1 + j)) ∧
        ∃ sc ∈ V, sc = substLastCode k j code d ∧
        ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + j)) ∧
          u = reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t) ∧
          u ∈ apply Ψ (ZFSet.pair A sc)) (tuples V X (zfNat (r + 1 + j + 1))) :=
    ZFSet.ext fun t ↦ by
      simp only [stepB, ZFSet.mem_sep]
      exact and_congr_right fun ht ↦
        ⟨fun ⟨hd, hmem⟩ ↦
          let hdm := TransitiveModel.trans hDm hd
          ⟨_, hd, rfl, _, substLastCode_mem_V hcm hdm, rfl,
           _, TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V21 (r + j)))
             (reindexTuple_mem_tuples hx (dropYAndD r j) ht),
           ⟨reindexTuple_mem_tuples hx _ ht, rfl⟩, hmem⟩,
         fun ⟨d, hd, he, _, _, hsc, _, _, ⟨_, hu⟩, hmem⟩ ↦ ⟨he ▸ hd, by rwa [← he, ← hsc, ← hu]⟩⟩
  rw [hEq]; exact sep_mem_of_definable hdef (tuples_mem _ hx _ (zfNat_mem_V21 (r + 1 + j + 1)))

/-- Uniform definability of `out = stepB V X D r k j Ψ A code` in `(out, p)`
where `p = ZFSet.pair A code`. -/
theorem def_stepB (hx : X ∈ V) {D Ψ : ZFSet.{u}} (hDm : D ∈ V) (hΨm : Ψ ∈ V) (r k j : ℕ) :
    Definable2 V fun out p ↦ ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
      out = stepB V X D r k j Ψ A code := by
  have _ := hDm; have _ := hΨm
  have _ : zfNat.{u} (r + 1 + j) ∈ V := zfNat_mem_V21 (r + 1 + j)
  have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + 1 + j + 1))
  have hdef_re := def_reindexTuple_eq hx (dropYAndD r j)
  have hs := def_substLastCode (V := V) k j
  have hdef : Definable2 V fun out p ↦
      ∃ A ∈ V, ∃ code ∈ V, p = ZFSet.pair A code ∧
      ∀ t ∈ V, t ∈ out ↔ t ∈ tuples V X (zfNat (r + 1 + j + 1)) ∧
        ∃ d ∈ D, d = apply t (zfNat (r + 1 + j)) ∧
        ∃ sc ∈ V, sc = substLastCode k j code d ∧
        ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + j)) ∧
          u = reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t) ∧
          u ∈ apply Ψ (ZFSet.pair A sc) := by
    zfdef [hs, hdef_re, def_app (V := V), app_mem (V := V)]
  exact hdef.of_iff fun ρ hρ ↦ exists_congr fun A ↦ and_congr_right fun hAm ↦
    exists_congr fun code ↦ and_congr_right fun hcm ↦ and_congr_right fun _ ↦ by
      have hsm := stepB_mem hx hDm hΨm hAm hcm r k j
      have hiff : ∀ t,
          (t ∈ tuples V X (zfNat (r + 1 + j + 1)) ∧
            ∃ d ∈ D, d = apply t (zfNat (r + 1 + j)) ∧
            ∃ sc ∈ V, sc = substLastCode k j code d ∧
            ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + j)) ∧
              u = reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t) ∧
              u ∈ apply Ψ (ZFSet.pair A sc)) ↔
          t ∈ stepB V X D r k j Ψ A code := fun t ↦ by
        simp only [stepB, ZFSet.mem_sep]
        exact and_congr_right fun ht ↦
          ⟨fun ⟨d, hd, he, _, _, hsc, _, _, ⟨_, hu⟩, hmem⟩ ↦ ⟨he ▸ hd, by rwa [← he, ← hsc, ← hu]⟩,
           fun ⟨hd, hmem⟩ ↦
            let hdm := TransitiveModel.trans hDm hd
            ⟨_, hd, rfl, _, substLastCode_mem_V hcm hdm, rfl,
             _, TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V21 (r + j)))
               (reindexTuple_mem_tuples hx (dropYAndD r j) ht),
             ⟨reindexTuple_mem_tuples hx _ ht, rfl⟩, hmem⟩⟩
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases htm : t ∈ V
        · rw [hall t htm, hiff t]
        · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (htm (TransitiveModel.trans hsm h1)).elim⟩
      · intro he t _; rw [he, hiff t]

/-- `stepB` is Borel whenever `Ψ` maps `𝒜 × patCode V D r k j` into
`borel V X (zfNat (r + j))`. -/
theorem stepB_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {D 𝒜 Ψ A code : ZFSet.{u}} (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D)
    {r k j : ℕ} (h𝒜m : 𝒜 ∈ V) (hΨm : Ψ ∈ V)
    (hΨf : ZFSet.IsFunc (ZFSet.prod 𝒜 (patCode V D r k j)) (borel V X (zfNat (r + j))) Ψ)
    (hA : A ∈ 𝒜) (hcode : code ∈ patCode V D r k (j + 1)) :
    stepB V X D r k j Ψ A code ∈ borel V X (zfNat (r + 1 + j + 1)) := by
  let piece (d : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun t ↦ apply t (zfNat (r + 1 + j)) = d) (tuples V X (zfNat (r + 1 + j + 1))) ∩
    ZFSet.sep (fun t ↦ reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t ∈
      apply Ψ (ZFSet.pair A (substLastCode k j code d))) (tuples V X (zfNat (r + 1 + j + 1)))
  have hEq : stepB V X D r k j Ψ A code =
      ZFSet.sep (fun t ↦ ∃ d ∈ D, t ∈ piece d) (tuples V X (zfNat (r + 1 + j + 1))) :=
    ZFSet.ext fun t ↦ by
      simp only [stepB, piece, ZFSet.mem_sep, ZFSet.mem_inter]
      exact and_congr_right fun ht ↦
        ⟨fun ⟨hd, hmem⟩ ↦ ⟨apply t (zfNat (r + 1 + j)), hd, ⟨ht, rfl⟩, ht, hmem⟩,
         fun ⟨_, hd, ⟨_, rfl⟩, _, hmem⟩ ↦ ⟨hd, hmem⟩⟩
  rw [hEq]
  have hAm := TransitiveModel.trans h𝒜m hA
  have hcm := TransitiveModel.trans (patCode_mem hDm r k (j + 1)) hcode
  have hdef_re := def_reindexTuple_eq hx (dropYAndD r j)
  have hs := def_substLastCode (V := V) k j
  have hdef_p : Definable2 V fun out d ↦ out = piece d := by
    have _ := hAm; have _ := hcm; have _ := hΨm
    have _ : zfNat.{u} (r + 1 + j) ∈ V := zfNat_mem_V21 (r + 1 + j)
    have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + 1 + j + 1))
    have hd1 : Definable2 V fun out d ↦
        ∀ t ∈ V, t ∈ out ↔ t ∈ tuples V X (zfNat (r + 1 + j + 1)) ∧
          apply t (zfNat (r + 1 + j)) = d ∧
          ∃ sc ∈ V, sc = substLastCode k j code d ∧
          ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + j)) ∧
            u = reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t) ∧
            u ∈ apply Ψ (ZFSet.pair A sc) := by
      zfdef [hs, hdef_re, def_app (V := V), app_mem (V := V)]
    exact hd1.of_iff fun ρ hρ ↦ by
      have hsc_m := substLastCode_mem_V (m := k) (j := j) hcm (hρ 1)
      have hp_m : piece (ρ 1) ∈ V := inter_mem
        (sep_mem_of_definable (by have _ := hρ 1; zfdef [def_app (V := V), app_mem (V := V)])
          (tuples_mem _ hx _ (zfNat_mem_V21 (r + 1 + j + 1))))
        (by
          have hset_eq : ZFSet.sep (fun t ↦ reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t ∈
              apply Ψ (ZFSet.pair A (substLastCode k j code (ρ 1))))
              (tuples V X (zfNat (r + 1 + j + 1))) =
              ZFSet.sep (fun t ↦ ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + j)) ∧
                u = reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t) ∧
                u ∈ apply Ψ (ZFSet.pair A (substLastCode k j code (ρ 1))))
              (tuples V X (zfNat (r + 1 + j + 1))) := ZFSet.ext fun t ↦ by
            simp only [ZFSet.mem_sep]
            exact and_congr_right fun ht ↦
              ⟨fun hm ↦ ⟨_, TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V21 (r + j)))
                (reindexTuple_mem_tuples hx _ ht), ⟨reindexTuple_mem_tuples hx _ ht, rfl⟩, hm⟩,
               fun ⟨_, _, ⟨_, hu⟩, hm⟩ ↦ hu ▸ hm⟩
          rw [hset_eq]
          have _ := apply_mem hΨm (pair_mem hAm hsc_m)
          exact sep_mem_of_definable (by zfdef [hdef_re])
            (tuples_mem _ hx _ (zfNat_mem_V21 (r + 1 + j + 1))))
      have hiff : ∀ t,
          (t ∈ tuples V X (zfNat (r + 1 + j + 1)) ∧
            apply t (zfNat (r + 1 + j)) = ρ 1 ∧
            ∃ sc ∈ V, sc = substLastCode k j code (ρ 1) ∧
            ∃ u ∈ V, (u ∈ tuples V X (zfNat (r + j)) ∧
              u = reindexTuple (r + 1 + j + 1) (r + j) (dropYAndD r j) t) ∧
              u ∈ apply Ψ (ZFSet.pair A sc)) ↔ t ∈ piece (ρ 1) := fun t ↦ by
        simp only [piece, ZFSet.mem_inter, ZFSet.mem_sep]
        constructor
        · rintro ⟨ht, ha, _, _, rfl, _, _, ⟨_, rfl⟩, hmem⟩; exact ⟨⟨ht, ha⟩, ht, hmem⟩
        · rintro ⟨⟨ht, ha⟩, _, hmem⟩
          exact ⟨ht, ha, _, hsc_m, rfl,
            _, TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V21 (r + j)))
              (reindexTuple_mem_tuples hx _ ht), ⟨reindexTuple_mem_tuples hx _ ht, rfl⟩, hmem⟩
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases htm : t ∈ V
        · rw [hall t htm, hiff t]
        · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (htm (TransitiveModel.trans hp_m h1)).elim⟩
      · intro he t _; rw [he, hiff t]
  refine borel_biUnion_of_countable hx hDm hDc piece hdef_p fun d hd ↦ ?_
  have h1 := borel_coord_eq_const hx hreals
    (index_mem (⟨r + 1 + j, Nat.lt_succ_self _⟩ : Fin (r + 1 + j + 1))) (hDX hd)
  have hsc := substLastCode_mem hDm hcode hd
  have hΨb := apply_mem_codomain hΨf (ZFSet.pair_mem_prod.mpr ⟨hA, hsc⟩)
  exact borel_inter hx (zfNat_mem_V21 (r + 1 + j + 1)) h1
    (borel_reindex hx (dropYAndD r j) hΨb)

/-! ### 3. Extracting fresh witnesses and assembling `Φ_A` -/

/-- Given `code ∈ patCode V D r k j` and `t ∈ canonCellZF ... code`, extracts
`(a, z_0, ..., z_{j-1}) ∈ tuples V X (zfNat (r + j))`. -/
@[nolint unusedArguments]
def isExtractFresh (V : Set ZFSet.{u}) [TransitiveModel V] (r k j : ℕ)
    (code t u : ZFSet.{u}) : Prop :=
  (∀ p ∈ zfNat.{u} r, apply u p = apply t p) ∧
  (∀ q ∈ zfNat.{u} j, ∀ w ∈ zfNat.{u} k, apply code w = ZFSet.pair (zfNat 2) q →
    apply u (ordAdd (zfNat r) q) = apply t (ordAdd (zfNat r) w))

/-- For `π : OutsidePat D r k j`, the coordinate map extracting `(a, z_0, ..., z_{j-1})`
from `(a, u)`. -/
def freshMap {D : ZFSet.{u}} {r k j : ℕ} (π : OutsidePat D r k j)
    (i : Fin (r + j)) : Fin (r + k) :=
  if h : i.val < r then ⟨i.val, by omega⟩
  else ⟨r + (π.freshWitness ⟨i.val - r, by omega⟩).val, by omega⟩

/-- On `t ∈ canonCell V X π`, `isExtractFresh` characterizes
`u = reindexTuple (r + k) (r + j) (freshMap π) t` uniquely. -/
theorem isExtractFresh_iff (hx : X ∈ V) {D : ZFSet.{u}} {r k j : ℕ}
    (π : OutsidePat D r k j) {t u : ZFSet.{u}}
    (ht : t ∈ canonCell V X π) (hu : u ∈ tuples V X (zfNat (r + j))) :
    isExtractFresh V r k j (encodePat π) t u ↔
      u = reindexTuple (r + k) (r + j) (freshMap π) t := by
  have ⟨htT, hm, _⟩ := ZFSet.mem_sep.mp ht
  have huf := (mem_tuples hx (zfNat_mem_omega (r + j))).mp hu
  have hrf := (mem_tuples hx (zfNat_mem_omega (r + j))).mp
    (reindexTuple_mem_tuples hx (freshMap π) htT)
  constructor
  · rintro ⟨h1, h2⟩
    refine func_ext huf hrf fun i hi ↦ ?_
    obtain ⟨s, rfl⟩ := index_cases hi
    rw [apply_reindexTuple (freshMap π) t s]
    dsimp only [freshMap]
    by_cases hlt : s.val < r
    · rw [dite_eq_left hlt]; exact h1 (zfNat s.val) (zfNat_mem_iff.mpr hlt)
    · rw [dite_eq_right hlt]
      have hres := h2 (zfNat (s.val - r)) (zfNat_mem_iff.mpr (by omega))
        (zfNat (π.freshWitness ⟨s.val - r, by omega⟩).val) (index_mem _)
        (by dsimp only [encodePat]; rw [tuple_apply _ _, π.sym_freshWitness _]; rfl)
      rwa [ordAdd_zfNat, ordAdd_zfNat, show r + (s.val - r) = s.val by omega] at hres
  · rintro rfl
    refine ⟨fun p hp ↦ ?_, fun q hq w hw he ↦ ?_⟩
    · obtain ⟨s, rfl⟩ := index_cases hp
      rw [apply_reindexTuple (freshMap π) t ⟨s.val, by omega⟩]
      dsimp only [freshMap]; rw [dite_eq_left s.isLt]
    · obtain ⟨q', rfl⟩ := index_cases hq
      obtain ⟨w', rfl⟩ := index_cases hw
      rw [ordAdd_zfNat, ordAdd_zfNat,
        apply_reindexTuple (freshMap π) t ⟨r + q'.val, by omega⟩]
      dsimp only [freshMap]
      rw [dite_eq_right (by omega : ¬ r + q'.val < r)]
      have hsub : (⟨r + q'.val - r, by omega⟩ : Fin j) = q' := Fin.ext (by dsimp; omega)
      have hfw_eq' : (π.freshWitness ⟨r + q'.val - r, by omega⟩).val = (π.freshWitness q').val :=
        congrArg (fun x ↦ (π.freshWitness x).val) hsub
      change apply t (zfNat (r + (π.freshWitness ⟨r + q'.val - r, by omega⟩).val)) =
        apply t (zfNat (r + w'.val))
      rw [hfw_eq']
      dsimp only [encodePat] at he; rw [tuple_apply _ w'] at he
      cases hsw : π.sym w' with
      | const _ =>
        rw [hsw] at he; dsimp only [encodeSym] at he
        exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      | outer _ =>
        rw [hsw] at he; dsimp only [encodeSym] at he
        exact absurd (zfNat_injective (ZFSet.pair_inj.mp he).1) (by omega)
      | fresh q'' =>
        rw [hsw] at he; dsimp only [encodeSym] at he
        have : q'' = q' := Fin.ext (zfNat_injective (ZFSet.pair_inj.mp he).2)
        subst this
        have h1' := hm.1 w'; rw [hsw] at h1'; exact h1'.symm

/-- Uniform definability of `isExtractFresh V r k j code t u`. -/
theorem def_isExtractFresh (r k j : ℕ) :
    Definable3 V fun code t u ↦ isExtractFresh V r k j code t u := by
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V21 2
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V21 r
  have _ : zfNat.{u} k ∈ V := zfNat_mem_V21 k
  have _ : zfNat.{u} j ∈ V := zfNat_mem_V21 j
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have h : Definable3 V fun code t u ↦
      (∀ p ∈ zfNat.{u} r, apply u p = apply t p) ∧
      (∀ q ∈ zfNat.{u} j, ∀ w ∈ zfNat.{u} k, apply code w = ZFSet.pair (zfNat 2) q →
        ∃ rq ∈ V, rq = ordAdd (zfNat r) q ∧
        ∃ rw' ∈ V, rw' = ordAdd (zfNat r) w ∧
        apply u rq = apply t rw') := by
    zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V)]
  exact h.of_iff fun _ _ ↦ and_congr_right fun _ ↦
    forall_congr' fun q ↦ imp_congr_right fun hq ↦
    forall_congr' fun w ↦ imp_congr_right fun hw ↦ imp_congr_right fun _ ↦
      ⟨fun ⟨_, _, e1, _, _, e2, hv⟩ ↦ by rwa [← e1, ← e2],
       fun hv ↦ ⟨_, hadd_m _ (zfNat_mem_V21 r) _ (TransitiveModel.trans (zfNat_mem_V21 j) hq),
         rfl, _, hadd_m _ (zfNat_mem_V21 r) _ (TransitiveModel.trans (zfNat_mem_V21 k) hw),
         rfl, hv⟩⟩

/-- Slice `j` of the assembled `Φ_A`: union over `code ∈ patCode V D r k j`. -/
def assembleSlice (V : Set ZFSet.{u}) [TransitiveModel V] (X D : ZFSet.{u})
    (r k j : ℕ) (Ψ A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ ∃ code ∈ patCode V D r k j,
    t ∈ canonCellZF V X D r k j code ∧
    ∃ u ∈ tuples V X (zfNat (r + j)),
      isExtractFresh V r k j code t u ∧ u ∈ apply Ψ (ZFSet.pair A code))
    (tuples V X (zfNat (r + k)))

/-- `assembleSlice` belongs to `V`. -/
theorem assembleSlice_mem (hx : X ∈ V) {D Ψ A : ZFSet.{u}}
    (hDm : D ∈ V) (hΨm : Ψ ∈ V) (hAm : A ∈ V) (r k j : ℕ) :
    assembleSlice V X D r k j Ψ A ∈ V := by
  have _ := patCode_mem hDm r k j
  have _ := hΨm; have _ := hAm
  have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + j))
  have hc := def_canonCellZF hx hDm r k j
  have he := def_isExtractFresh (V := V) r k j
  have hdef : Definable1 V fun t ↦ ∃ code ∈ patCode V D r k j,
      (∃ C ∈ V, C = canonCellZF V X D r k j code ∧ t ∈ C) ∧
      ∃ u ∈ tuples V X (zfNat (r + j)),
        isExtractFresh V r k j code t u ∧ u ∈ apply Ψ (ZFSet.pair A code) := by
    zfdef [hc, he, def_app (V := V), app_mem (V := V)]
  have hEq : assembleSlice V X D r k j Ψ A =
      ZFSet.sep (fun t ↦ ∃ code ∈ patCode V D r k j,
        (∃ C ∈ V, C = canonCellZF V X D r k j code ∧ t ∈ C) ∧
        ∃ u ∈ tuples V X (zfNat (r + j)),
          isExtractFresh V r k j code t u ∧ u ∈ apply Ψ (ZFSet.pair A code))
        (tuples V X (zfNat (r + k))) := ZFSet.ext fun t ↦ by
    simp only [assembleSlice, ZFSet.mem_sep]
    exact and_congr_right fun _ ↦ exists_congr fun code ↦ and_congr_right fun hcode ↦
      and_congr_left fun _ ↦ Iff.intro
        (fun ht ↦ ⟨_, canonCellZF_mem hx hDm
          (TransitiveModel.trans (patCode_mem hDm r k j) hcode) r k j, rfl, ht⟩)
        (fun ⟨_, _, heq, ht⟩ ↦ heq ▸ ht)
  rw [hEq]; exact sep_mem_of_definable hdef (tuples_mem _ hx _ (zfNat_mem_V21 (r + k)))

/-- `assembleSlice` is Borel whenever `D` is countable and `Ψ` maps
`𝒜 × patCode V D r k j` into `borel V X (zfNat (r + j))`. -/
theorem assembleSlice_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {D 𝒜 Ψ A : ZFSet.{u}} (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D)
    {r k j : ℕ} (h𝒜m : 𝒜 ∈ V) (hΨm : Ψ ∈ V)
    (hΨf : ZFSet.IsFunc (ZFSet.prod 𝒜 (patCode V D r k j)) (borel V X (zfNat (r + j))) Ψ)
    (hA : A ∈ 𝒜) :
    assembleSlice V X D r k j Ψ A ∈ borel V X (zfNat (r + k)) := by
  let piece (code : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun t ↦ t ∈ canonCellZF V X D r k j code ∧
      ∃ u ∈ tuples V X (zfNat (r + j)),
        isExtractFresh V r k j code t u ∧ u ∈ apply Ψ (ZFSet.pair A code))
      (tuples V X (zfNat (r + k)))
  have hEq : assembleSlice V X D r k j Ψ A =
      ZFSet.sep (fun t ↦ ∃ code ∈ patCode V D r k j, t ∈ piece code)
        (tuples V X (zfNat (r + k))) := ZFSet.ext fun t ↦ by
    simp only [assembleSlice, piece, ZFSet.mem_sep]
    exact and_congr_right fun ht ↦ exists_congr fun code ↦ and_congr_right fun _ ↦
      ⟨fun h ↦ ⟨ht, h⟩, And.right⟩
  rw [hEq]
  have hAm := TransitiveModel.trans h𝒜m hA
  have hdef_p : Definable2 V fun out code ↦ out = piece code := by
    have _ := hAm; have _ := hΨm
    have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + j))
    have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + k))
    have hc := def_canonCellZF hx hDm r k j
    have he := def_isExtractFresh (V := V) r k j
    have hd : Definable2 V fun out code ↦
        ∀ t ∈ V, t ∈ out ↔ t ∈ tuples V X (zfNat (r + k)) ∧
          (∃ C ∈ V, C = canonCellZF V X D r k j code ∧ t ∈ C) ∧
          ∃ u ∈ tuples V X (zfNat (r + j)),
            isExtractFresh V r k j code t u ∧ u ∈ apply Ψ (ZFSet.pair A code) := by
      zfdef [hc, he, def_app (V := V), app_mem (V := V)]
    exact hd.of_iff fun ρ hρ ↦ by
      have hcm := canonCellZF_mem hx hDm (hρ 1) r k j
      have hpm : piece (ρ 1) ∈ V := by
        have _ := hρ 1
        have _ := apply_mem hΨm (pair_mem hAm (hρ 1))
        exact sep_mem_of_definable (by
          have _ := hcm; have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + j))
          zfdef [he]) (tuples_mem _ hx _ (zfNat_mem_V21 (r + k)))
      have hiff : ∀ t,
          (t ∈ tuples V X (zfNat (r + k)) ∧
            (∃ C ∈ V, C = canonCellZF V X D r k j (ρ 1) ∧ t ∈ C) ∧
            ∃ u ∈ tuples V X (zfNat (r + j)),
              isExtractFresh V r k j (ρ 1) t u ∧ u ∈ apply Ψ (ZFSet.pair A (ρ 1))) ↔
          t ∈ piece (ρ 1) := fun t ↦ by
        simp only [piece, ZFSet.mem_sep]
        exact and_congr_right fun _ ↦ and_congr_left fun _ ↦
          ⟨fun ⟨_, _, heq, ht⟩ ↦ heq ▸ ht, fun ht ↦ ⟨_, hcm, rfl, ht⟩⟩
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases htm : t ∈ V
        · rw [hall t htm, hiff t]
        · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (htm (TransitiveModel.trans hpm h1)).elim⟩
      · intro heq t _; rw [heq, hiff t]
  refine borel_biUnion_of_countable hx (patCode_mem hDm r k j)
    (patCode_countable hDm hDc r k j) piece hdef_p fun code hcode ↦ ?_
  let π := decodePat hDm hcode
  have henc : encodePat π = code := encodePat_decodePat hDm hcode
  have hpiece_eq : piece code =
      canonCell V X π ∩ ZFSet.sep (fun t ↦
        reindexTuple (r + k) (r + j) (freshMap π) t ∈ apply Ψ (ZFSet.pair A code))
        (tuples V X (zfNat (r + k))) := ZFSet.ext fun t ↦ by
    simp only [piece, ZFSet.mem_sep, ZFSet.mem_inter, ← henc, canonCellZF_eq]
    refine ⟨fun ⟨ht, hct, u, hu, hex, hmem⟩ ↦ ?_,
      fun ⟨hct, ht, hmem⟩ ↦ ⟨ht, hct, reindexTuple (r + k) (r + j) (freshMap π) t,
        reindexTuple_mem_tuples hx (freshMap π) ht,
        (isExtractFresh_iff hx π hct (reindexTuple_mem_tuples hx (freshMap π) ht)).mpr rfl, hmem⟩⟩
    exact ⟨hct, ht, by rwa [← (isExtractFresh_iff hx π hct hu).mp hex]⟩
  rw [hpiece_eq]
  exact borel_inter hx (zfNat_mem_V21 (r + k))
    (canonCell_borel hx hreals hDm hDX hDc π)
    (borel_reindex hx (freshMap π) (apply_mem_codomain hΨf (ZFSet.pair_mem_prod.mpr ⟨hA, hcode⟩)))

/-- Uniform definability of `out = assembleSlice V X D r k j Ψ A`. -/
theorem def_assembleSlice (hx : X ∈ V) {D Ψ : ZFSet.{u}} (hDm : D ∈ V) (hΨm : Ψ ∈ V)
    (r k j : ℕ) : Definable2 V fun out A ↦ out = assembleSlice V X D r k j Ψ A := by
  have _ := patCode_mem hDm r k j
  have _ := hΨm
  have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + j))
  have _ := tuples_mem _ hx _ (zfNat_mem_V21 (r + k))
  have hc := def_canonCellZF hx hDm r k j
  have he := def_isExtractFresh (V := V) r k j
  have hdef : Definable2 V fun out A ↦
      ∀ t ∈ V, t ∈ out ↔ t ∈ tuples V X (zfNat (r + k)) ∧
        ∃ code ∈ patCode V D r k j,
          (∃ C ∈ V, C = canonCellZF V X D r k j code ∧ t ∈ C) ∧
          ∃ u ∈ tuples V X (zfNat (r + j)),
            isExtractFresh V r k j code t u ∧ u ∈ apply Ψ (ZFSet.pair A code) := by
    zfdef [hc, he, def_app (V := V), app_mem (V := V)]
  exact hdef.of_iff fun ρ hρ ↦ by
    have hsm := assembleSlice_mem hx hDm hΨm (hρ 1) r k j
    have hiff : ∀ t,
        (t ∈ tuples V X (zfNat (r + k)) ∧
          ∃ code ∈ patCode V D r k j,
            (∃ C ∈ V, C = canonCellZF V X D r k j code ∧ t ∈ C) ∧
            ∃ u ∈ tuples V X (zfNat (r + j)),
              isExtractFresh V r k j code t u ∧ u ∈ apply Ψ (ZFSet.pair (ρ 1) code)) ↔
        t ∈ assembleSlice V X D r k j Ψ (ρ 1) := fun t ↦ by
      simp only [assembleSlice, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ exists_congr fun code ↦ and_congr_right fun hcode ↦
        and_congr_left fun _ ↦
          ⟨fun ⟨_, _, heq, ht⟩ ↦ heq ▸ ht,
           fun ht ↦ ⟨_, canonCellZF_mem hx hDm
             (TransitiveModel.trans (patCode_mem hDm r k j) hcode) r k j, rfl, ht⟩⟩
    constructor
    · intro hall; refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, hiff t]
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hsm h1)).elim⟩
    · intro heq t _; rw [heq, hiff t]

/-- Disjointness characterization: on `t ∈ canonCell V X π`, membership in
`⋃_{j ≤ k} assembleSlice ... (Ψ j) A` reduces to `freshMap π` in `Ψ j (A, encodePat π)`. -/
theorem mem_assemblePhi_of_canon (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V)
    {D : ZFSet.{u}} (hDm : D ∈ V) {r k j : ℕ} (hj : j ≤ k)
    (Ψ : ℕ → ZFSet.{u}) (hΨf : ∀ i ≤ k, IsFunction (Ψ i))
    {A t : ZFSet.{u}} (π : OutsidePat D r k j) (hct : t ∈ canonCell V X π) :
    (∃ i : ℕ, i ≤ k ∧ t ∈ assembleSlice V X D r k i (Ψ i) A) ↔
      reindexTuple (r + k) (r + j) (freshMap π) t ∈ apply (Ψ j) (ZFSet.pair A (encodePat π)) := by
  have _ := hΨf
  obtain ⟨htT, hm⟩ := ZFSet.mem_sep.mp hct
  constructor
  · rintro ⟨i, -, hi⟩
    obtain ⟨-, code, hcode, hcc, u, hu, hex, hmem⟩ := ZFSet.mem_sep.mp hi
    let π' := decodePat hDm hcode
    have henc : encodePat π' = code := encodePat_decodePat hDm hcode
    have hct' : t ∈ canonCell V X π' := by rwa [← henc, canonCellZF_eq] at hcc
    obtain ⟨he_ij, he_code⟩ := canonMatches_unique hx hreals htT hm (ZFSet.mem_sep.mp hct').2
    subst he_ij
    have hu_eq : u = reindexTuple (r + k) (r + j) (freshMap π) t := by
      have h1 := (isExtractFresh_iff hx π' hct' hu).mp (by rwa [henc])
      rw [h1]
      -- `freshMap π` and `freshMap π'` agree since `encodePat π = encodePat π'`
      have h2 : isExtractFresh V r k j (encodePat π') t u := by rwa [henc]
      rw [← he_code] at h2
      have h3 := (isExtractFresh_iff hx π hct hu).mp h2
      rw [← h1, ← h3]
    rw [he_code, henc]
    rwa [← hu_eq]
  · intro hmem
    refine ⟨j, hj, ZFSet.mem_sep.mpr ⟨htT, encodePat π, encodePat_mem hDm π,
      by rwa [canonCellZF_eq], reindexTuple (r + k) (r + j) (freshMap π) t,
      reindexTuple_mem_tuples hx (freshMap π) htT,
      (isExtractFresh_iff hx π hct (reindexTuple_mem_tuples hx (freshMap π) htT)).mpr rfl, hmem⟩⟩

end TopologyByExample.Forcing.CaptureWideModels
