/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceFull

/-!
# Countable finite-conjunction closure and `m = 0` FIP Borel choices

Prepares the internal countable machinery for the full `m : ℕ` Borel choice
theorem (`notes/forcing/eight-models/guides.md` lines 40–116):

1. `isCountableIn_prod_bc`, `isCountableIn_funsIn_nat`, and
   `isCountableIn_finSeqs_bc`: closure of `IsCountableIn V` under binary
   products and finite sequences (`finSeqs`).
2. `BorelReqFIP`: the positive finite intersection property for an internal
   countable set `𝒞 ∈ V` of pairs `(zfNat k, Q)` (`Q ∈ borel V X (r + k + ext)`)
   at every outer parameter `a ∈ tuples V X (zfNat r)`.
3. `reqFinClosure`: internal countable family of `(zfNat N, M)` pairs
   representing all finite conjunctions of `liftReq`s of members of `𝒞`,
   with `reqFinClosure_mem`, `reqFinClosure_countable`, `reqFinClosure_fip`,
   and `reqFinClosure_pair`.
4. `borel_choice_zero_fip`: clean wrapper around
   `BorelChoiceInd.borel_choice_zero_seq` producing an internal decision map
   `Φ ∈ V` for any internal countable family `𝒜` of arity-`0` requests while
   preserving `BorelReqFIP`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V6 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Countability helpers -/

/-- Binary product of two countable sets in `V` is countable in `V`. -/
theorem isCountableIn_prod_bc {A B : ZFSet.{u}} (hAm : A ∈ V) (hBm : B ∈ V)
    (hAc : IsCountableIn V A) (hBc : IsCountableIn V B) :
    IsCountableIn V (ZFSet.prod A B) := by
  obtain ⟨e₁, he₁m, he₁f, he₁i⟩ := hAc
  obtain ⟨e₂, he₂m, he₂f, he₂i⟩ := hBc
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hdef : Definable2 V fun p q ↦ ∃ a ∈ A, ∃ b ∈ B,
      p = ZFSet.pair a b ∧ q = ZFSet.pair (apply e₁ a) (apply e₂ b) := by
    zfdef [def_app (V := V), app_mem (V := V)]
  let F := ZFSet.pairSep (fun p q ↦ ∃ a ∈ A, ∃ b ∈ B,
      p = ZFSet.pair a b ∧ q = ZFSet.pair (apply e₁ a) (apply e₂ b))
      (ZFSet.prod A B) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hFm : F ∈ V := pairSep_mem hdef (prod_mem hAm hBm) (prod_mem hω hω)
  have hFf : ZFSet.IsFunc (ZFSet.prod A B) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) F :=
    ⟨Filling.pairSep_subset, fun p hp ↦ by
      obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hp
      exact ⟨ZFSet.pair (apply e₁ a) (apply e₂ b), Filling.pair_mem_pairSep.mpr
        ⟨hp, ZFSet.pair_mem_prod.mpr
          ⟨apply_mem_codomain he₁f ha, apply_mem_codomain he₂f hb⟩, a, ha, b, hb, rfl, rfl⟩,
        fun q hq ↦ by
          obtain ⟨a', -, b', -, he, rfl⟩ := (Filling.pair_mem_pairSep.mp hq).2.2
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; rfl⟩⟩
  have hFi : HasInjectionIn V (ZFSet.prod A B) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u}) :=
    ⟨F, hFm, hFf, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 ↦ by
      obtain ⟨a₁, ha₁, b₁, hb₁, rfl, hq1⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
      obtain ⟨a₂, ha₂, b₂, hb₂, rfl, hq2⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
      obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp (hq1.symm.trans hq2)
      have ha := he₁i a₁ ha₁ a₂ ha₂ _ (apply_mem_codomain he₁f ha₁)
        (pair_apply_mem (isFunction_of_isFunc he₁f) ((dom_eq_of_isFunc he₁f).symm ▸ ha₁))
        (he1 ▸ pair_apply_mem (isFunction_of_isFunc he₁f) ((dom_eq_of_isFunc he₁f).symm ▸ ha₂))
      have hb := he₂i b₁ hb₁ b₂ hb₂ _ (apply_mem_codomain he₂f hb₁)
        (pair_apply_mem (isFunction_of_isFunc he₂f) ((dom_eq_of_isFunc he₂f).symm ▸ hb₁))
        (he2 ▸ pair_apply_mem (isFunction_of_isFunc he₂f) ((dom_eq_of_isFunc he₂f).symm ▸ hb₂))
      rw [ha, hb]⟩
  exact hasInjectionIn_trans (prod_mem hAm hBm) (prod_mem hω hω) hω hFi
    hasInjectionIn_omega_prod_omega

/-- Finite sequences `funsIn V (zfNat n) A` over a countable set `A ∈ V` are countable in `V`. -/
theorem isCountableIn_funsIn_nat {A : ZFSet.{u}} (hAm : A ∈ V) (hAc : IsCountableIn V A) :
    ∀ n : ℕ, IsCountableIn V (funsIn V (zfNat n) A) := by
  intro n
  induction n with
  | zero =>
    have hEq : funsIn V (zfNat 0) A = {∅} := ZFSet.ext fun f ↦ by
      rw [mem_funsIn (zfNat_mem_V6 0) hAm, ZFSet.mem_singleton]
      constructor
      · rintro ⟨_, hf⟩
        refine ZFSet.ext fun z ↦ ⟨fun hz ↦ ?_, fun hz ↦ (ZFSet.notMem_empty z hz).elim⟩
        obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp (hf.1 hz)
        exact (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim
      · rintro rfl
        exact ⟨empty_mem V, fun z hz ↦ (ZFSet.notMem_empty z hz).elim,
          fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩
    rw [hEq]
    have h0 : zfNat.{u} 0 ∈ V := zfNat_mem_V6 0
    refine ⟨{ZFSet.pair ∅ (zfNat 0)}, singleton_mem (pair_mem (empty_mem V) h0),
      ⟨fun z hz ↦ by
        rw [ZFSet.mem_singleton.mp hz]
        exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, zfNat_mem_omega 0⟩,
       fun x hx ↦ by
        rw [ZFSet.mem_singleton.mp hx]
        exact ⟨zfNat 0, ZFSet.mem_singleton.mpr rfl, fun y hy ↦
          (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩⟩,
      fun x₁ hx₁ x₂ hx₂ _ _ _ _ ↦ by
        rw [ZFSet.mem_singleton.mp hx₁, ZFSet.mem_singleton.mp hx₂]⟩
  | succ n ih =>
    have hnm : zfNat.{u} n ∈ V := zfNat_mem_V6 n
    have hsnm : zfNat.{u} (n + 1) ∈ V := zfNat_mem_V6 (n + 1)
    have hFn : funsIn V (zfNat n) A ∈ V := funsIn_mem hnm hAm
    have hFsn : funsIn V (zfNat (n + 1)) A ∈ V := funsIn_mem hsnm hAm
    have hpc := isCountableIn_prod_bc hFn hAm ih hAc
    let F := ZFSet.pairSep (fun f p ↦ ∃ g ∈ funsIn V (zfNat n) A, ∃ a ∈ A,
      p = ZFSet.pair g a ∧ a = apply f (zfNat n) ∧
      (∀ i ∈ zfNat n, ZFSet.pair i (apply g i) ∈ f))
      (funsIn V (zfNat (n + 1)) A) (ZFSet.prod (funsIn V (zfNat n) A) A)
    have hdef : Definable2 V fun f p ↦ ∃ g ∈ funsIn V (zfNat n) A, ∃ a ∈ A,
        p = ZFSet.pair g a ∧ a = apply f (zfNat n) ∧
        (∀ i ∈ zfNat n, ZFSet.pair i (apply g i) ∈ f) := by
      have _ := hFn; have _ := hAm; have _ := hnm
      zfdef [def_app (V := V), app_mem (V := V)]
    have hFm : F ∈ V := pairSep_mem hdef hFsn (prod_mem hFn hAm)
    have hFf : ZFSet.IsFunc (funsIn V (zfNat (n + 1)) A)
        (ZFSet.prod (funsIn V (zfNat n) A) A) F :=
      ⟨Filling.pairSep_subset, fun f hf ↦ by
        obtain ⟨hfm, hff⟩ := (mem_funsIn hsnm hAm).mp hf
        let g := ZFSet.sep (fun z ↦ ∃ i ∈ zfNat n, ∃ y ∈ A, z = ZFSet.pair i y) f
        have hgm : g ∈ V := sep_mem_of_definable (by zfdef) hfm
        have hgf : ZFSet.IsFunc (zfNat n) A g :=
          ⟨fun z hz ↦ by
            obtain ⟨_, i, hi, y, hy, rfl⟩ := ZFSet.mem_sep.mp hz
            exact ZFSet.pair_mem_prod.mpr ⟨hi, hy⟩,
           fun i hi ↦ by
            obtain ⟨y, hy, hu⟩ := hff.2 i (by
              obtain ⟨s, rfl⟩ := index_cases hi
              exact index_mem (⟨s.val, by omega⟩ : Fin (n + 1)))
            have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp (hff.1 hy)).2
            exact ⟨y, ZFSet.mem_sep.mpr ⟨hy, i, hi, y, hyA, rfl⟩,
              fun y' hy' ↦ hu y' (ZFSet.mem_sep.mp hy').1⟩⟩
        have hg_in : g ∈ funsIn V (zfNat n) A := (mem_funsIn hnm hAm).mpr ⟨hgm, hgf⟩
        have ha_in : apply f (zfNat n) ∈ A :=
          apply_mem_codomain hff (zfNat_mem_iff.mpr (Nat.lt_succ_self n))
        refine ⟨ZFSet.pair g (apply f (zfNat n)), Filling.pair_mem_pairSep.mpr
          ⟨hf, ZFSet.pair_mem_prod.mpr ⟨hg_in, ha_in⟩, g, hg_in, _, ha_in, rfl, rfl,
            fun i hi ↦ (ZFSet.mem_sep.mp (pair_apply_mem (isFunction_of_isFunc hgf)
              ((dom_eq_of_isFunc hgf).symm ▸ hi))).1⟩,
          fun p hp ↦ ?_⟩
        obtain ⟨g', hg', a', _, rfl, ha', hsub⟩ := (Filling.pair_mem_pairSep.mp hp).2.2
        have hgg : g' = g := func_ext ((mem_funsIn hnm hAm).mp hg').2 hgf fun i hi ↦ by
          have hg'_mem : ZFSet.pair i (apply g' i) ∈ f := hsub i hi
          have hg_mem : ZFSet.pair i (apply g i) ∈ f :=
            (ZFSet.mem_sep.mp (pair_apply_mem (isFunction_of_isFunc hgf)
              ((dom_eq_of_isFunc hgf).symm ▸ hi))).1
          exact (isFunction_of_isFunc hff).2 i _ _ hg'_mem hg_mem
        rw [hgg, ha']⟩
    have hFi : HasInjectionIn V (funsIn V (zfNat (n + 1)) A)
        (ZFSet.prod (funsIn V (zfNat n) A) A) :=
      ⟨F, hFm, hFf, fun f₁ hf₁ f₂ hf₂ p _ h1 h2 ↦ by
        obtain ⟨g, hg, a, _, rfl, ha1, hs1⟩ := (Filling.pair_mem_pairSep.mp h1).2.2
        obtain ⟨g', _, a', _, heq, ha2, hs2⟩ := (Filling.pair_mem_pairSep.mp h2).2.2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        refine func_ext ((mem_funsIn hsnm hAm).mp hf₁).2 ((mem_funsIn hsnm hAm).mp hf₂).2
          fun i hi ↦ ?_
        obtain ⟨s, rfl⟩ := index_cases hi
        by_cases hlt : s.val < n
        · have hsi : zfNat s.val ∈ zfNat n := index_mem ⟨s.val, hlt⟩
          exact (apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn hsnm hAm).mp hf₁).2)
              (hs1 _ hsi)).trans
            (apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn hsnm hAm).mp hf₂).2)
              (hs2 _ hsi)).symm
        · have hsn : s.val = n := by omega
          rw [hsn, ← ha1, ← ha2]⟩
    exact hasInjectionIn_trans hFsn (prod_mem hFn hAm) omega_mem hFi hpc

/-- Countable union of `funsIn V n A` over `n ∈ ω` is countable in `V`. -/
theorem isCountableIn_finSeqs_in {A : ZFSet.{u}} (hAm : A ∈ V) (hAc : IsCountableIn V A) :
    IsCountableIn V (ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, f ∈ funsIn V n A)
      (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u} A))) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  let P := powersetIn V (ZFSet.prod ZFSet.omega.{u} A)
  have hPm : P ∈ V := powersetIn_mem (prod_mem hω hAm)
  have hEq : ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, f ∈ funsIn V n A) P =
      ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, f ∈ funsIn V n A)
        (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u} A)) := ZFSet.ext fun f ↦ by
    simp only [ZFSet.mem_sep, ZFSet.mem_powerset]
    constructor
    · rintro ⟨hf, n, hn, hf'⟩
      exact ⟨((mem_powersetIn (prod_mem hω hAm)).mp hf).2, n, hn, hf'⟩
    · rintro ⟨_, n, hn, hf'⟩
      obtain ⟨hfm, hff⟩ := (mem_funsIn (TransitiveModel.trans hω hn) hAm).mp hf'
      refine ⟨(mem_powersetIn (prod_mem hω hAm)).mpr ⟨hfm, fun z hz ↦ ?_⟩, n, hn, hf'⟩
      obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive n hn hi, ha⟩
  rw [← hEq]
  let g := ZFSet.pairSep (fun n S ↦ S = funsIn V n A) ZFSet.omega.{u} (powersetIn V P)
  have hdef_f : Definable2 V fun n S ↦ S = funsIn V n A := by
    have _ := hAm; have _ := hω
    have h : Definable2 V fun n S ↦ ∀ f ∈ V, f ∈ S ↔ ZFSet.IsFunc n A f := by zfdef
    exact h.of_iff fun ρ hρ ↦ by
      have hfm : funsIn V (ρ 0) A ∈ V := funsIn_mem (hρ 0) hAm
      constructor
      · intro hall; refine ZFSet.ext fun f ↦ ?_
        by_cases hfm' : f ∈ V
        · rw [hall f hfm', mem_funsIn (hρ 0) hAm]; exact ⟨fun hf ↦ ⟨hfm', hf⟩, And.right⟩
        · exact ⟨fun h1 ↦ (hfm' (TransitiveModel.trans (hρ 1) h1)).elim,
            fun h1 ↦ (hfm' (TransitiveModel.trans hfm h1)).elim⟩
      · intro he f hfm'; rw [he, mem_funsIn (hρ 0) hAm]; exact ⟨And.right, fun hf ↦ ⟨hfm', hf⟩⟩
  have hgm : g ∈ V := pairSep_mem hdef_f hω (powersetIn_mem hPm)
  have hsub_P : ∀ n ∈ ZFSet.omega.{u}, funsIn V n A ∈ powersetIn V P := fun n hn ↦ by
    have hnm := TransitiveModel.trans hω hn
    refine (mem_powersetIn hPm).mpr ⟨funsIn_mem hnm hAm, fun f hf ↦ ?_⟩
    obtain ⟨hfm, hff⟩ := (mem_funsIn hnm hAm).mp hf
    refine (mem_powersetIn (prod_mem hω hAm)).mpr ⟨hfm, fun z hz ↦ ?_⟩
    obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive n hn hi, ha⟩
  have hgf : ZFSet.IsFunc ZFSet.omega.{u} (powersetIn V P) g :=
    ⟨Filling.pairSep_subset, fun n hn ↦ ⟨funsIn V n A,
      Filling.pair_mem_pairSep.mpr ⟨hn, hsub_P n hn, rfl⟩,
      fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩
  have hU_eq : ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, f ∈ funsIn V n A) P =
      ZFSet.sUnion (ran g) := ZFSet.ext fun f ↦ by
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨hfP, n, hn, hfn⟩
      exact ⟨funsIn V n A, mem_ran.mpr ⟨n, Filling.pair_mem_pairSep.mpr ⟨hn, hsub_P n hn, rfl⟩⟩,
        hfn⟩
    · rintro ⟨S, hS, hfS⟩
      obtain ⟨n, hnS⟩ := mem_ran.mp hS
      obtain ⟨hn, _, rfl⟩ := Filling.pair_mem_pairSep.mp hnS
      exact ⟨((mem_powersetIn hPm).mp (hsub_P n hn)).2 hfS, n, hn, hfS⟩
  rw [hU_eq]
  exact hasInjectionIn_sUnion_of_indexed_countable hω hasInjectionIn_omega_prod_omega hgm
    (isFunction_of_isFunc hgf) (dom_eq_of_isFunc hgf) fun n hn ↦ by
      have heq : apply g n = funsIn V n A := apply_eq_of_mem (isFunction_of_isFunc hgf)
        (Filling.pair_mem_pairSep.mpr ⟨hn, hsub_P n hn, rfl⟩)
      rw [heq]
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact isCountableIn_funsIn_nat hAm hAc k

/-- `isCountableIn_finSeqs_in` restated for `funsIn V n A` inside `powersetIn`. -/
theorem isCountableIn_finSeqs_pair {A : ZFSet.{u}} (hAm : A ∈ V) (hAc : IsCountableIn V A) :
    IsCountableIn V (ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ funsIn V n A,
      p = ZFSet.pair n f) (ZFSet.prod ZFSet.omega.{u}
        (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u} A)))) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hP := powersetIn_mem (prod_mem hω hAm)
  let U := ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, f ∈ funsIn V n A)
    (powersetIn V (ZFSet.prod ZFSet.omega.{u} A))
  have hUm : U ∈ V := by
    have _ := hAm; have _ := hω
    have hdef_u : Definable1 V fun f ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A f := by zfdef
    have hEq_u : U = ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.IsFunc n A f)
        (powersetIn V (ZFSet.prod ZFSet.omega.{u} A)) := ZFSet.ext fun f ↦ by
      simp only [U, ZFSet.mem_sep]
      exact and_congr_right fun hfP ↦ exists_congr fun n ↦ and_congr_right fun hn ↦ by
        rw [mem_funsIn (TransitiveModel.trans hω hn) hAm]
        exact ⟨And.right, fun hf ↦ ⟨TransitiveModel.trans hP hfP, hf⟩⟩
    rw [hEq_u]; exact sep_mem_of_definable hdef_u hP
  have hUc : IsCountableIn V U := by
    have hEq : U = ZFSet.sep (fun f ↦ ∃ n ∈ ZFSet.omega.{u}, f ∈ funsIn V n A)
        (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u} A)) := ZFSet.ext fun f ↦ by
      simp only [U, ZFSet.mem_sep, ZFSet.mem_powerset]
      constructor
      · rintro ⟨hf, h⟩; exact ⟨((mem_powersetIn (prod_mem hω hAm)).mp hf).2, h⟩
      · rintro ⟨_, n, hn, hf'⟩
        obtain ⟨hfm, hff⟩ := (mem_funsIn (TransitiveModel.trans hω hn) hAm).mp hf'
        exact ⟨(mem_powersetIn (prod_mem hω hAm)).mpr ⟨hfm, fun z hz ↦ by
          obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive n hn hi, ha⟩⟩, n, hn, hf'⟩
    rw [hEq]; exact isCountableIn_finSeqs_in hAm hAc
  refine isCountableIn_of_subset ?_ (prod_mem hω hUm) ?_
    (isCountableIn_prod_bc hω hUm (hasInjectionIn_of_subset hω fun _ h ↦ h) hUc)
  · have _ := hAm; have _ := hω
    have hdef_p : Definable1 V fun p ↦
        ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ V, ZFSet.IsFunc n A f ∧ p = ZFSet.pair n f := by zfdef
    have hEq : ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ funsIn V n A,
        p = ZFSet.pair n f) (ZFSet.prod ZFSet.omega.{u}
          (ZFSet.powerset (ZFSet.prod ZFSet.omega.{u} A))) =
      ZFSet.sep (fun p ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ V, ZFSet.IsFunc n A f ∧
        p = ZFSet.pair n f) (ZFSet.prod ZFSet.omega.{u}
          (powersetIn V (ZFSet.prod ZFSet.omega.{u} A))) := ZFSet.ext fun p ↦ by
      simp only [ZFSet.mem_sep, ZFSet.mem_prod, ZFSet.mem_powerset]
      constructor
      · rintro ⟨_, n, hn, f, hf, rfl⟩
        obtain ⟨hfm, hff⟩ := (mem_funsIn (TransitiveModel.trans hω hn) hAm).mp hf
        exact ⟨⟨n, hn, f, (mem_powersetIn (prod_mem hω hAm)).mpr ⟨hfm, fun z hz ↦ by
          obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive n hn hi, ha⟩⟩, rfl⟩,
          n, hn, f, hfm, hff, rfl⟩
      · rintro ⟨_, n, hn, f, hfm, hff, rfl⟩
        exact ⟨⟨n, hn, f, fun z hz ↦ by
          obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
          exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive n hn hi, ha⟩, rfl⟩,
          n, hn, f, (mem_funsIn (TransitiveModel.trans hω hn) hAm).mpr ⟨hfm, hff⟩, rfl⟩
    rw [hEq]; exact sep_mem_of_definable hdef_p (prod_mem hω hP)
  · intro p hp
    obtain ⟨_, n, hn, f, hf, rfl⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨hfm, hff⟩ := (mem_funsIn (TransitiveModel.trans hω hn) hAm).mp hf
    exact ZFSet.pair_mem_prod.mpr ⟨hn, ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn (prod_mem hω hAm)).mpr ⟨hfm, fun z hz ↦ by
        obtain ⟨i, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive n hn hi, ha⟩⟩, n, hn, hf⟩⟩

/-! ### 2. `BorelReqFIP` and finite-conjunction evaluation -/

/-- A request family `𝒞` (a set of pairs `(zfNat k, Q)` with
`Q ∈ borel V X (zfNat (r + k + ext))`) satisfies the positive finite
intersection property in `alg` at outer arity `r`. -/
def BorelReqFIP {ext : ℕ} (alg : BorelChoiceAlg V X ext) (r : ℕ) (𝒞 : ZFSet.{u}) : Prop :=
  (∀ p ∈ 𝒞, ∃ k : ℕ, ∃ Q ∈ borel V X (zfNat (r + k + ext)), p = ZFSet.pair (zfNat k) Q) ∧
  ∀ (s : List (Σ _ : ℕ, ZFSet.{u} × ZFSet.{u})),
    (∀ e ∈ s, ZFSet.pair (zfNat e.1) e.2.1 ∈ 𝒞 ∧ e.2.2 ∈ tuples V X (zfNat e.1)) →
    ∀ a ∈ tuples V X (zfNat r),
      alg.pos r (ZFSet.sep (fun t ↦ ∀ e ∈ s,
        concatTuple (r + e.1) ext (concatTuple r e.1 a e.2.2)
          (zfFinSeq ext fun i ↦ apply t (zfNat (r + i.val))) ∈ e.2.1)
        (tuples V X (zfNat (r + ext)))) a

/-- Empty request set trivially satisfies `BorelReqFIP` whenever every
`tuples V X (zfNat ext)` is positive at every `a ∈ tuples V X (zfNat r)`. -/
theorem borelReqFIP_empty {ext : ℕ} (alg : BorelChoiceAlg V X ext) (r : ℕ)
    (htop : ∀ a ∈ tuples V X (zfNat r), alg.pos r (tuples V X (zfNat (r + ext))) a) :
    BorelReqFIP alg r ∅ :=
  ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun s hs a ha ↦ by
    cases s with
    | nil =>
      convert htop a ha using 1
      ext t; simp
    | cons e _ =>
      exact (ZFSet.notMem_empty _ (hs e List.mem_cons_self).1).elim⟩

/-- Helper: `concatTuple r ext a z` agrees with `z` on the last `ext` coordinates. -/
theorem reindex_tail_concat (hx : X ∈ V) {r ext : ℕ} {a z : ZFSet.{u}}
    (ha : a ∈ tuples V X (zfNat r)) (hz : z ∈ tuples V X (zfNat ext)) :
    (zfFinSeq ext fun i ↦ apply (concatTuple r ext a z) (zfNat (r + i.val))) = z := by
  have hct := concatTuple_mem_tuples hx ha hz
  have hf1 := tuple_func fun i : Fin ext ↦
    apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega (r + ext))).mp hct)
      (index_mem (⟨r + i.val, by omega⟩ : Fin (r + ext)))
  have hf2 := (mem_tuples hx (zfNat_mem_omega ext)).mp hz
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  rw [tuple_apply (i := s)]
  change apply (zfFinSeq (r + ext) fun t : Fin (r + ext) ↦
    if t.val < r then apply a (zfNat t.val) else apply z (zfNat (t.val - r)))
    (zfNat (r + s.val)) = _
  rw [tuple_apply (i := ⟨r + s.val, by omega⟩),
    ite_eq_right (by omega : ¬ r + s.val < r)]
  congr 1; congr 1; dsimp; omega

/-! ### 3. `m = 0` Borel choice preserving `BorelReqFIP` -/

/-- Helper: concatenate a list of `(k, Q)` requests into one Borel set
in `borel V X (zfNat (r + sumLen s + ext))`. -/
def sumLen (s : List (Σ _ : ℕ, ZFSet.{u})) : ℕ :=
  match s with
  | [] => 0
  | ⟨k, _⟩ :: rest => k + sumLen rest

/-- Evaluate the meet of a list `s` of `(k, Q)` requests (each taking its own
disjoint slice of inner variables of length `k`) in `tuples V X (zfNat (r + sumLen s + ext))`. -/
def meetOfList (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r ext : ℕ) (s : List (Σ _ : ℕ, ZFSet.{u})) : ZFSet.{u} :=
  match s with
  | [] => tuples V X (zfNat (r + 0 + ext))
  | ⟨k, Q⟩ :: rest =>
    let N := k + sumLen rest
    liftReq V X r k 0 N ext (by omega) Q ∩
    ZFSet.sep (fun t ↦
      reindexTuple (r + N + ext) (r + sumLen rest + ext)
        (slotMap r (sumLen rest) k N ext (by omega)) t ∈
      meetOfList V X r ext rest)
      (tuples V X (zfNat (r + N + ext)))

/-- `meetOfList` belongs to `borel V X (zfNat (r + sumLen s + ext))`. -/
theorem meetOfList_borel (hx : X ∈ V) (r ext : ℕ)
    (s : List (Σ _ : ℕ, ZFSet.{u}))
    (hs : ∀ e ∈ s, e.2 ∈ borel V X (zfNat (r + e.1 + ext))) :
    meetOfList V X r ext s ∈ borel V X (zfNat (r + sumLen s + ext)) := by
  induction s with
  | nil => exact tuples_mem_borel' hx (r + sumLen [] + ext)
  | cons hd rest ih =>
    rcases hd with ⟨k, Q⟩
    have hQ : Q ∈ borel V X (zfNat (r + k + ext)) := hs ⟨k, Q⟩ List.mem_cons_self
    have hrest := ih fun e he ↦ hs e (List.mem_cons_of_mem _ he)
    exact borel_inter hx (zfNat_mem_V6 (r + (k + sumLen rest) + ext))
      (liftReq_borel hx r k 0 (k + sumLen rest) ext (by omega) hQ)
      (borel_reindex hx (slotMap r (sumLen rest) k (k + sumLen rest) ext (by omega))
        hrest)

/-- Concatenation of a list of inner parameter tuples. -/
def concatParams (u : List (Σ _ : ℕ, ZFSet.{u})) : ZFSet.{u} :=
  match u with
  | [] => ∅
  | ⟨k, x⟩ :: rest => concatTuple k (sumLen rest) x (concatParams rest)

/-- `concatParams` lands in `tuples V X (zfNat (sumLen u))`. -/
theorem concatParams_mem_tuples (hx : X ∈ V) (u : List (Σ _ : ℕ, ZFSet.{u}))
    (hu : ∀ e ∈ u, e.2 ∈ tuples V X (zfNat e.1)) :
    concatParams u ∈ tuples V X (zfNat (sumLen u)) := by
  induction u with
  | nil => exact empty_mem_tuples0 hx
  | cons hd rest ih =>
    rcases hd with ⟨k, x⟩
    exact concatTuple_mem_tuples hx (hu ⟨k, x⟩ List.mem_cons_self)
      (ih fun e he ↦ hu e (List.mem_cons_of_mem _ he))
where
  /-- Helper: `∅ ∈ tuples V X (zfNat 0)`. -/
  empty_mem_tuples0 (hx : X ∈ V) : (∅ : ZFSet.{u}) ∈ tuples V X (zfNat 0) :=
    (mem_tuples hx (zfNat_mem_omega 0)).mpr
      ⟨fun z hz ↦ (ZFSet.notMem_empty z hz).elim,
       fun i hi ↦ (ZFSet.notMem_empty i (by simp [zfNat] at hi)).elim⟩

/-- Reindexing `(a, concatTuple k₁ k₂ u₁ u₂, z)` along `slotMap` extracts the
slice `(a, u₁, z)` or `(a, u₂, z)`. -/
theorem reindex_slotMap_concat (hx : X ∈ V) {r k₁ k₂ ext : ℕ}
    {a u₁ u₂ z : ZFSet.{u}}
    (ha : a ∈ tuples V X (zfNat r)) (h1 : u₁ ∈ tuples V X (zfNat k₁))
    (h2 : u₂ ∈ tuples V X (zfNat k₂)) (hz : z ∈ tuples V X (zfNat ext)) :
    reindexTuple (r + (k₁ + k₂) + ext) (r + k₁ + ext)
      (slotMap r k₁ 0 (k₁ + k₂) ext (by omega))
      (concatTuple (r + (k₁ + k₂)) ext (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂)) z) =
    concatTuple (r + k₁) ext (concatTuple r k₁ a u₁) z := by
  have hu := concatTuple_mem_tuples hx h1 h2
  have hau := concatTuple_mem_tuples hx ha hu
  have hct := concatTuple_mem_tuples hx hau hz
  have hf1 := (mem_tuples hx (zfNat_mem_omega (r + k₁ + ext))).mp
    (reindexTuple_mem_tuples hx (slotMap r k₁ 0 (k₁ + k₂) ext (by omega)) hct)
  have hf2 := (mem_tuples hx (zfNat_mem_omega (r + k₁ + ext))).mp
    (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha h1) hz)
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  rw [apply_reindexTuple (slotMap r k₁ 0 (k₁ + k₂) ext (by omega)) _ s]
  dsimp only [slotMap]
  by_cases hlt1 : s.val < r
  · rw [dite_eq_left hlt1]
    change apply (zfFinSeq (r + (k₁ + k₂) + ext) fun t ↦
      if t.val < r + (k₁ + k₂) then apply (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂))
        (zfNat t.val)
      else apply z (zfNat (t.val - (r + (k₁ + k₂))))) (zfNat s.val) = _
    rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left (by dsimp; omega)]
    change apply (zfFinSeq (r + (k₁ + k₂)) fun t ↦
      if t.val < r then apply a (zfNat t.val)
      else apply (concatTuple k₁ k₂ u₁ u₂) (zfNat (t.val - r)))
      (zfNat s.val) = _
    rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left hlt1]
    change _ = apply (zfFinSeq (r + k₁ + ext) fun t ↦
      if t.val < r + k₁ then apply (concatTuple r k₁ a u₁) (zfNat t.val)
      else apply z (zfNat (t.val - (r + k₁)))) (zfNat s.val)
    rw [tuple_apply (i := s), ite_eq_left (by omega)]
    change _ = apply (zfFinSeq (r + k₁) fun t ↦
      if t.val < r then apply a (zfNat t.val) else apply u₁ (zfNat (t.val - r))) (zfNat s.val)
    rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left hlt1]
  · by_cases hlt2 : s.val < r + k₁
    · rw [dite_eq_right hlt1, dite_eq_left hlt2]
      change apply (zfFinSeq (r + (k₁ + k₂) + ext) fun t ↦
        if t.val < r + (k₁ + k₂) then apply (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂))
          (zfNat t.val)
        else apply z (zfNat (t.val - (r + (k₁ + k₂))))) (zfNat (r + 0 + (s.val - r))) = _
      rw [tuple_apply (i := ⟨r + 0 + (s.val - r), by omega⟩), ite_eq_left (by dsimp; omega)]
      change apply (zfFinSeq (r + (k₁ + k₂)) fun t ↦
        if t.val < r then apply a (zfNat t.val)
        else apply (concatTuple k₁ k₂ u₁ u₂) (zfNat (t.val - r))) (zfNat (r + 0 + (s.val - r))) = _
      rw [tuple_apply (i := ⟨r + 0 + (s.val - r), by omega⟩), ite_eq_right (by dsimp; omega)]
      change apply (zfFinSeq (k₁ + k₂) fun t ↦
        if t.val < k₁ then apply u₁ (zfNat t.val) else apply u₂ (zfNat (t.val - k₁)))
        (zfNat (r + 0 + (s.val - r) - r)) = _
      rw [tuple_apply (i := ⟨r + 0 + (s.val - r) - r, by omega⟩), ite_eq_left (by dsimp; omega)]
      change _ = apply (zfFinSeq (r + k₁ + ext) fun t ↦
        if t.val < r + k₁ then apply (concatTuple r k₁ a u₁) (zfNat t.val)
        else apply z (zfNat (t.val - (r + k₁)))) (zfNat s.val)
      rw [tuple_apply (i := s), ite_eq_left hlt2]
      change _ = apply (zfFinSeq (r + k₁) fun t ↦
        if t.val < r then apply a (zfNat t.val) else apply u₁ (zfNat (t.val - r))) (zfNat s.val)
      rw [tuple_apply (i := ⟨s.val, hlt2⟩), ite_eq_right hlt1]
      congr 1; congr 1; dsimp; omega
    · rw [dite_eq_right hlt1, dite_eq_right hlt2]
      change apply (zfFinSeq (r + (k₁ + k₂) + ext) fun t ↦
        if t.val < r + (k₁ + k₂) then apply (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂))
          (zfNat t.val)
        else apply z (zfNat (t.val - (r + (k₁ + k₂)))))
        (zfNat (r + (k₁ + k₂) + (s.val - (r + k₁)))) = _
      rw [tuple_apply (i := ⟨r + (k₁ + k₂) + (s.val - (r + k₁)), by omega⟩),
        ite_eq_right (by dsimp; omega)]
      change apply z (zfNat (r + (k₁ + k₂) + (s.val - (r + k₁)) - (r + (k₁ + k₂)))) =
        apply (zfFinSeq (r + k₁ + ext) fun t ↦
          if t.val < r + k₁ then apply (concatTuple r k₁ a u₁) (zfNat t.val)
          else apply z (zfNat (t.val - (r + k₁)))) (zfNat s.val)
      rw [tuple_apply (i := s), ite_eq_right hlt2]
      congr 1; congr 1; omega

/-- Second-slice analogue of `reindex_slotMap_concat`. -/
theorem reindex_slotMap_concat_right (hx : X ∈ V) {r k₁ k₂ ext : ℕ}
    {a u₁ u₂ z : ZFSet.{u}}
    (ha : a ∈ tuples V X (zfNat r)) (h1 : u₁ ∈ tuples V X (zfNat k₁))
    (h2 : u₂ ∈ tuples V X (zfNat k₂)) (hz : z ∈ tuples V X (zfNat ext)) :
    reindexTuple (r + (k₁ + k₂) + ext) (r + k₂ + ext)
      (slotMap r k₂ k₁ (k₁ + k₂) ext (by omega))
      (concatTuple (r + (k₁ + k₂)) ext (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂)) z) =
    concatTuple (r + k₂) ext (concatTuple r k₂ a u₂) z := by
  have hu := concatTuple_mem_tuples hx h1 h2
  have hau := concatTuple_mem_tuples hx ha hu
  have hct := concatTuple_mem_tuples hx hau hz
  have hf1 := (mem_tuples hx (zfNat_mem_omega (r + k₂ + ext))).mp
    (reindexTuple_mem_tuples hx (slotMap r k₂ k₁ (k₁ + k₂) ext (by omega)) hct)
  have hf2 := (mem_tuples hx (zfNat_mem_omega (r + k₂ + ext))).mp
    (concatTuple_mem_tuples hx (concatTuple_mem_tuples hx ha h2) hz)
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨s, rfl⟩ := index_cases hi
  rw [apply_reindexTuple (slotMap r k₂ k₁ (k₁ + k₂) ext (by omega)) _ s]
  dsimp only [slotMap]
  by_cases hlt1 : s.val < r
  · rw [dite_eq_left hlt1]
    change apply (zfFinSeq (r + (k₁ + k₂) + ext) fun t ↦
      if t.val < r + (k₁ + k₂) then apply (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂))
        (zfNat t.val)
      else apply z (zfNat (t.val - (r + (k₁ + k₂))))) (zfNat s.val) = _
    rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left (by dsimp; omega)]
    change apply (zfFinSeq (r + (k₁ + k₂)) fun t ↦
      if t.val < r then apply a (zfNat t.val)
      else apply (concatTuple k₁ k₂ u₁ u₂) (zfNat (t.val - r)))
      (zfNat s.val) = _
    rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left hlt1]
    change _ = apply (zfFinSeq (r + k₂ + ext) fun t ↦
      if t.val < r + k₂ then apply (concatTuple r k₂ a u₂) (zfNat t.val)
      else apply z (zfNat (t.val - (r + k₂)))) (zfNat s.val)
    rw [tuple_apply (i := s), ite_eq_left (by omega)]
    change _ = apply (zfFinSeq (r + k₂) fun t ↦
      if t.val < r then apply a (zfNat t.val) else apply u₂ (zfNat (t.val - r))) (zfNat s.val)
    rw [tuple_apply (i := ⟨s.val, by omega⟩), ite_eq_left hlt1]
  · by_cases hlt2 : s.val < r + k₂
    · rw [dite_eq_right hlt1, dite_eq_left hlt2]
      change apply (zfFinSeq (r + (k₁ + k₂) + ext) fun t ↦
        if t.val < r + (k₁ + k₂) then apply (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂))
          (zfNat t.val)
        else apply z (zfNat (t.val - (r + (k₁ + k₂))))) (zfNat (r + k₁ + (s.val - r))) = _
      rw [tuple_apply (i := ⟨r + k₁ + (s.val - r), by omega⟩), ite_eq_left (by dsimp; omega)]
      change apply (zfFinSeq (r + (k₁ + k₂)) fun t ↦
        if t.val < r then apply a (zfNat t.val)
        else apply (concatTuple k₁ k₂ u₁ u₂) (zfNat (t.val - r))) (zfNat (r + k₁ + (s.val - r))) = _
      rw [tuple_apply (i := ⟨r + k₁ + (s.val - r), by omega⟩), ite_eq_right (by dsimp; omega)]
      change apply (zfFinSeq (k₁ + k₂) fun t ↦
        if t.val < k₁ then apply u₁ (zfNat t.val) else apply u₂ (zfNat (t.val - k₁)))
        (zfNat (r + k₁ + (s.val - r) - r)) = _
      rw [tuple_apply (i := ⟨r + k₁ + (s.val - r) - r, by omega⟩), ite_eq_right (by dsimp; omega)]
      change _ = apply (zfFinSeq (r + k₂ + ext) fun t ↦
        if t.val < r + k₂ then apply (concatTuple r k₂ a u₂) (zfNat t.val)
        else apply z (zfNat (t.val - (r + k₂)))) (zfNat s.val)
      rw [tuple_apply (i := s), ite_eq_left hlt2]
      change _ = apply (zfFinSeq (r + k₂) fun t ↦
        if t.val < r then apply a (zfNat t.val) else apply u₂ (zfNat (t.val - r))) (zfNat s.val)
      rw [tuple_apply (i := ⟨s.val, hlt2⟩), ite_eq_right hlt1]
      congr 1; congr 1; dsimp; omega
    · rw [dite_eq_right hlt1, dite_eq_right hlt2]
      change apply (zfFinSeq (r + (k₁ + k₂) + ext) fun t ↦
        if t.val < r + (k₁ + k₂) then apply (concatTuple r (k₁ + k₂) a (concatTuple k₁ k₂ u₁ u₂))
          (zfNat t.val)
        else apply z (zfNat (t.val - (r + (k₁ + k₂)))))
        (zfNat (r + (k₁ + k₂) + (s.val - (r + k₂)))) = _
      rw [tuple_apply (i := ⟨r + (k₁ + k₂) + (s.val - (r + k₂)), by omega⟩),
        ite_eq_right (by dsimp; omega)]
      change apply z (zfNat (r + (k₁ + k₂) + (s.val - (r + k₂)) - (r + (k₁ + k₂)))) =
        apply (zfFinSeq (r + k₂ + ext) fun t ↦
          if t.val < r + k₂ then apply (concatTuple r k₂ a u₂) (zfNat t.val)
          else apply z (zfNat (t.val - (r + k₂)))) (zfNat s.val)
      rw [tuple_apply (i := s), ite_eq_right hlt2]
      congr 1; congr 1; omega

/-- Helper: build `reqPair` meet of two Borel sets `M₁, M₂` at total inner
arity `N₁ + N₂`. -/
def pairMeet (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u})
    (r N₁ N₂ ext : ℕ) (M₁ M₂ : ZFSet.{u}) : ZFSet.{u} :=
  liftReq V X r N₁ 0 (N₁ + N₂) ext (by omega) M₁ ∩
  liftReq V X r N₂ N₁ (N₁ + N₂) ext (by omega) M₂

/-- `pairMeet` is Borel whenever `M₁, M₂` are Borel. -/
theorem pairMeet_borel (hx : X ∈ V) (r N₁ N₂ ext : ℕ) {M₁ M₂ : ZFSet.{u}}
    (h1 : M₁ ∈ borel V X (zfNat (r + N₁ + ext)))
    (h2 : M₂ ∈ borel V X (zfNat (r + N₂ + ext))) :
    pairMeet V X r N₁ N₂ ext M₁ M₂ ∈ borel V X (zfNat (r + (N₁ + N₂) + ext)) :=
  borel_inter hx (zfNat_mem_V6 (r + (N₁ + N₂) + ext))
    (liftReq_borel hx r N₁ 0 (N₁ + N₂) ext (by omega) h1)
    (liftReq_borel hx r N₂ N₁ (N₁ + N₂) ext (by omega) h2)

/-- Membership in `pairMeet` on concatenated tuples. -/
theorem mem_pairMeet_concat (hx : X ∈ V) {r N₁ N₂ ext : ℕ} {M₁ M₂ a u₁ u₂ z : ZFSet.{u}}
    (ha : a ∈ tuples V X (zfNat r)) (h1 : u₁ ∈ tuples V X (zfNat N₁))
    (h2 : u₂ ∈ tuples V X (zfNat N₂)) (hz : z ∈ tuples V X (zfNat ext)) :
    concatTuple (r + (N₁ + N₂)) ext
      (concatTuple r (N₁ + N₂) a (concatTuple N₁ N₂ u₁ u₂)) z ∈
      pairMeet V X r N₁ N₂ ext M₁ M₂ ↔
    concatTuple (r + N₁) ext (concatTuple r N₁ a u₁) z ∈ M₁ ∧
    concatTuple (r + N₂) ext (concatTuple r N₂ a u₂) z ∈ M₂ := by
  have hct := concatTuple_mem_tuples hx
    (concatTuple_mem_tuples hx ha (concatTuple_mem_tuples hx h1 h2)) hz
  simp only [pairMeet, ZFSet.mem_inter, liftReq, ZFSet.mem_sep, hct, true_and,
    reindex_slotMap_concat hx ha h1 h2 hz,
    reindex_slotMap_concat_right hx ha h1 h2 hz]

/-- `pairMeet` projects positivity to both components via `alg.pos_reindex`
and `alg.pos_mono`. -/
theorem pairMeet_proj_pos (hx : X ∈ V) {ext : ℕ} (alg : BorelChoiceAlg V X ext)
    {r N₁ N₂ : ℕ} {M₁ M₂ S a u₁ u₂ : ZFSet.{u}}
    (ha : a ∈ tuples V X (zfNat r)) (h1 : u₁ ∈ tuples V X (zfNat N₁))
    (h2 : u₂ ∈ tuples V X (zfNat N₂))
    (hpos : alg.pos (r + (N₁ + N₂))
      (liftOuter V X r (N₁ + N₂) ext S ∩ pairMeet V X r N₁ N₂ ext M₁ M₂)
      (concatTuple r (N₁ + N₂) a (concatTuple N₁ N₂ u₁ u₂))) :
    alg.pos (r + N₁) (liftOuter V X r N₁ ext S ∩ M₁) (concatTuple r N₁ a u₁) ∧
    alg.pos (r + N₂) (liftOuter V X r N₂ ext S ∩ M₂) (concatTuple r N₂ a u₂) := by
  have hu := concatTuple_mem_tuples hx h1 h2
  have hau := concatTuple_mem_tuples hx ha hu
  let σ₁ : Fin (r + N₁) → Fin (r + (N₁ + N₂)) := fun i ↦ ⟨i.val, by omega⟩
  let σ₂ : Fin (r + N₂) → Fin (r + (N₁ + N₂)) := fun i ↦
    if h : i.val < r then ⟨i.val, by omega⟩ else ⟨r + N₁ + (i.val - r), by omega⟩
  have hσ₁_eq : reindexTuple (r + (N₁ + N₂)) (r + N₁) σ₁
      (concatTuple r (N₁ + N₂) a (concatTuple N₁ N₂ u₁ u₂)) = concatTuple r N₁ a u₁ := by
    have hf1 := (mem_tuples hx (zfNat_mem_omega (r + N₁))).mp (reindexTuple_mem_tuples hx σ₁ hau)
    have hf2 := (mem_tuples hx (zfNat_mem_omega (r + N₁))).mp (concatTuple_mem_tuples hx ha h1)
    refine func_ext hf1 hf2 fun i hi ↦ ?_
    obtain ⟨s, rfl⟩ := index_cases hi
    rw [apply_reindexTuple σ₁ _ s]
    dsimp only [σ₁]
    change apply (zfFinSeq (r + (N₁ + N₂)) fun t ↦
      if t.val < r then apply a (zfNat t.val)
      else apply (concatTuple N₁ N₂ u₁ u₂) (zfNat (t.val - r)))
      (zfNat s.val) =
      apply (zfFinSeq (r + N₁) fun t ↦
        if t.val < r then apply a (zfNat t.val) else apply u₁ (zfNat (t.val - r))) (zfNat s.val)
    by_cases hlt : s.val < r
    · rw [tuple_apply (i := (⟨s.val, by omega⟩ : Fin (r + (N₁ + N₂)))), tuple_apply (i := s),
        ite_eq_left (show (⟨s.val, by omega⟩ : Fin (r + (N₁ + N₂))).val < r from hlt),
        ite_eq_left hlt]
    · rw [tuple_apply (i := (⟨s.val, by omega⟩ : Fin (r + (N₁ + N₂)))), tuple_apply (i := s),
        ite_eq_right (show ¬ (⟨s.val, by omega⟩ : Fin (r + (N₁ + N₂))).val < r from hlt),
        ite_eq_right hlt]
      change apply (zfFinSeq (N₁ + N₂) fun t ↦
        if t.val < N₁ then apply u₁ (zfNat t.val) else apply u₂ (zfNat (t.val - N₁)))
        (zfNat (s.val - r)) = _
      rw [tuple_apply (i := (⟨s.val - r, by omega⟩ : Fin (N₁ + N₂))),
        ite_eq_left (show (⟨s.val - r, by omega⟩ : Fin (N₁ + N₂)).val < N₁ by
          change s.val - r < N₁; have := s.isLt; omega)]
  have hσ₂_eq : reindexTuple (r + (N₁ + N₂)) (r + N₂) σ₂
      (concatTuple r (N₁ + N₂) a (concatTuple N₁ N₂ u₁ u₂)) = concatTuple r N₂ a u₂ := by
    have hf1 := (mem_tuples hx (zfNat_mem_omega (r + N₂))).mp (reindexTuple_mem_tuples hx σ₂ hau)
    have hf2 := (mem_tuples hx (zfNat_mem_omega (r + N₂))).mp (concatTuple_mem_tuples hx ha h2)
    refine func_ext hf1 hf2 fun i hi ↦ ?_
    obtain ⟨s, rfl⟩ := index_cases hi
    rw [apply_reindexTuple σ₂ _ s]
    dsimp only [σ₂]
    by_cases hlt : s.val < r
    · rw [dite_eq_left hlt]
      change apply (zfFinSeq (r + (N₁ + N₂)) fun t ↦
        if t.val < r then apply a (zfNat t.val)
        else apply (concatTuple N₁ N₂ u₁ u₂) (zfNat (t.val - r))) (zfNat s.val) =
        apply (zfFinSeq (r + N₂) fun t ↦
          if t.val < r then apply a (zfNat t.val) else apply u₂ (zfNat (t.val - r))) (zfNat s.val)
      rw [tuple_apply (i := (⟨s.val, by omega⟩ : Fin (r + (N₁ + N₂)))), tuple_apply (i := s),
        ite_eq_left (show (⟨s.val, by omega⟩ : Fin (r + (N₁ + N₂))).val < r from hlt),
        ite_eq_left hlt]
    · rw [dite_eq_right hlt]
      change apply (zfFinSeq (r + (N₁ + N₂)) fun t ↦
        if t.val < r then apply a (zfNat t.val)
        else apply (concatTuple N₁ N₂ u₁ u₂) (zfNat (t.val - r))) (zfNat (r + N₁ + (s.val - r))) =
        apply (zfFinSeq (r + N₂) fun t ↦
          if t.val < r then apply a (zfNat t.val) else apply u₂ (zfNat (t.val - r))) (zfNat s.val)
      rw [tuple_apply (i := ⟨r + N₁ + (s.val - r), by omega⟩), tuple_apply (i := s),
        ite_eq_right (by dsimp; omega), ite_eq_right hlt]
      change apply (zfFinSeq (N₁ + N₂) fun t ↦
        if t.val < N₁ then apply u₁ (zfNat t.val) else apply u₂ (zfNat (t.val - N₁)))
        (zfNat (r + N₁ + (s.val - r) - r)) = _
      rw [tuple_apply (i := ⟨r + N₁ + (s.val - r) - r, by omega⟩), ite_eq_right (by dsimp; omega)]
      congr 1; congr 1; dsimp; omega
  have hlo_comp : ∀ (N : ℕ) (σ : Fin (r + N) → Fin (r + (N₁ + N₂)))
      (hσ_pre : ∀ i : Fin r, (σ ⟨i.val, by omega⟩).val = i.val)
      (t : ZFSet.{u}) (ht : t ∈ tuples V X (zfNat (r + (N₁ + N₂) + ext))),
      let σ' : Fin (r + N + ext) → Fin (r + (N₁ + N₂) + ext) := fun i ↦
        if h : i.val < r + N then ⟨(σ ⟨i.val, h⟩).val, by omega⟩
        else ⟨r + (N₁ + N₂) + (i.val - (r + N)), by omega⟩
      reindexTuple (r + N + ext) (r + 0 + ext) (slotMap r 0 0 N ext (Nat.zero_le N))
        (reindexTuple (r + (N₁ + N₂) + ext) (r + N + ext) σ' t) =
      reindexTuple (r + (N₁ + N₂) + ext) (r + 0 + ext)
        (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) t := by
    intro N σ hσ_pre t ht σ'
    have hf1 := (mem_tuples hx (zfNat_mem_omega (r + 0 + ext))).mp
      (reindexTuple_mem_tuples hx (slotMap r 0 0 N ext (Nat.zero_le N))
        (reindexTuple_mem_tuples hx σ' ht))
    have hf2 := (mem_tuples hx (zfNat_mem_omega (r + 0 + ext))).mp
      (reindexTuple_mem_tuples hx (slotMap r 0 0 (N₁ + N₂) ext (Nat.zero_le _)) ht)
    refine func_ext hf1 hf2 fun i hi ↦ ?_
    obtain ⟨s, rfl⟩ := index_cases hi
    rw [apply_reindexTuple, apply_reindexTuple, apply_reindexTuple]
    congr 1; congr 1
    dsimp only [slotMap, σ']
    by_cases hlt : s.val < r
    · rw [dite_eq_left hlt, dite_eq_left (by omega : s.val < r + N), dite_eq_left hlt]
      exact hσ_pre ⟨s.val, hlt⟩
    · rw [dite_eq_right hlt, dite_eq_right (by omega : ¬ s.val < r + 0),
        dite_eq_right (by omega : ¬ r + N + (s.val - (r + 0)) < r + N),
        dite_eq_right hlt, dite_eq_right (by omega : ¬ s.val < r + 0)]
      dsimp; omega
  constructor
  · rw [← hσ₁_eq]
    refine (alg.pos_reindex σ₁ (liftOuter V X r N₁ ext S ∩ M₁) _ hau).mpr ?_
    refine alg.pos_mono (r + (N₁ + N₂))
      (liftOuter V X r (N₁ + N₂) ext S ∩ pairMeet V X r N₁ N₂ ext M₁ M₂)
      _ _ (fun t ht ↦ ?_) hpos
    simp only [ZFSet.mem_inter, liftOuter, liftReq, ZFSet.mem_sep, pairMeet] at ht
    obtain ⟨⟨htT, hS⟩, hM1, _⟩ := ht
    have hcomp := hlo_comp N₁ σ₁ (fun _ ↦ rfl) t htT
    have hEqF : (fun i : Fin (r + N₁ + ext) ↦
        if h : i.val < r + N₁ then ⟨(σ₁ ⟨i.val, h⟩).val, by omega⟩
        else ⟨r + (N₁ + N₂) + (i.val - (r + N₁)), by omega⟩) =
        slotMap r N₁ 0 (N₁ + N₂) ext (by omega) := funext fun i ↦ by
      apply Fin.ext; dsimp only [σ₁, slotMap]
      by_cases h1 : i.val < r
      · simp [h1, show i.val < r + N₁ by omega]
      · by_cases h2 : i.val < r + N₁
        · simp [h1, h2]; omega
        · simp [h1, h2]
    refine ZFSet.mem_sep.mpr ⟨htT, ZFSet.mem_inter.mpr ⟨?_, ?_⟩⟩
    · unfold liftOuter liftReq
      refine ZFSet.mem_sep.mpr ⟨reindexTuple_mem_tuples hx _ htT, ?_⟩
      rw [hcomp]; exact hS
    · rw [hEqF]; exact hM1.2
  · rw [← hσ₂_eq]
    refine (alg.pos_reindex σ₂ (liftOuter V X r N₂ ext S ∩ M₂) _ hau).mpr ?_
    refine alg.pos_mono (r + (N₁ + N₂))
      (liftOuter V X r (N₁ + N₂) ext S ∩ pairMeet V X r N₁ N₂ ext M₁ M₂)
      _ _ (fun t ht ↦ ?_) hpos
    simp only [ZFSet.mem_inter, liftOuter, liftReq, ZFSet.mem_sep, pairMeet] at ht
    obtain ⟨⟨htT, hS⟩, _, hM2⟩ := ht
    have hcomp := hlo_comp N₂ σ₂
      (fun i ↦ by dsimp only [σ₂]; exact congrArg Fin.val (dite_eq_left i.isLt)) t htT
    have hEqF : (fun i : Fin (r + N₂ + ext) ↦
        if h : i.val < r + N₂ then ⟨(σ₂ ⟨i.val, h⟩).val, by omega⟩
        else ⟨r + (N₁ + N₂) + (i.val - (r + N₂)), by omega⟩) =
        slotMap r N₂ N₁ (N₁ + N₂) ext (by omega) := funext fun i ↦ by
      apply Fin.ext; dsimp only [σ₂, slotMap]
      by_cases h1 : i.val < r
      · simp [h1, show i.val < r + N₂ by omega]
      · by_cases h2 : i.val < r + N₂
        · simp [h1, h2]
        · simp [h1, h2]
    refine ZFSet.mem_sep.mpr ⟨htT, ZFSet.mem_inter.mpr ⟨?_, ?_⟩⟩
    · unfold liftOuter liftReq
      refine ZFSet.mem_sep.mpr ⟨reindexTuple_mem_tuples hx _ htT, ?_⟩
      rw [hcomp]; exact hS
    · rw [hEqF]; exact hM2.2

end TopologyByExample.Forcing.CaptureWideModels
