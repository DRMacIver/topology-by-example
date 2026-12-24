/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoiceHitRun

/-!
# Definability of test sets and `exists_hit_set_and_aux_base`

Finishes the hitting-set construction of
`notes/forcing/eight-models/guides.md` lines 77–91:

1. `def_evalPosTestZF`: uniform definability of `T = evalPosTestZF alg r N blen bseq`.
2. `preservePosSetZF_mem`, `def_preservePosSetZF`, `preservePosSetZF_borel`:
   membership, definability, and Borelness of `preservePosSetZF`.
3. `isCountableIn_insert`: adding one element preserves `IsCountableIn V`.
4. `exists_hit_set_and_aux_base`: constructs the countable hitting set `D ⊆ X`
   and the internal countable `BorelReqFIP (powersetAlg ...) (r + 1) 𝒞_D` base
   family containing all avoidance and positivity-preservation requests.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V17 (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-- Helper: adding a single element preserves `IsCountableIn V`. -/
theorem isCountableIn_insert {a S : ZFSet.{u}} (ham : a ∈ V) (hSm : S ∈ V)
    (hSc : IsCountableIn V S) : IsCountableIn V (insert a S) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hsing : IsCountableIn V {a} := by
    let g := ZFSet.pairSep (fun _ y ↦ y = zfNat 0) {a} ZFSet.omega.{u}
    refine ⟨g, pairSep_mem (by have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V17 0; zfdef)
      (insert_mem ham (empty_mem V)) hω,
      ⟨Filling.pairSep_subset, fun z hz ↦ ⟨zfNat 0,
        Filling.pair_mem_pairSep.mpr ⟨hz, zfNat_mem_omega 0, rfl⟩,
        fun _ h ↦ (Filling.pair_mem_pairSep.mp h).2.2⟩⟩,
      fun z₁ hz₁ z₂ hz₂ _ _ _ _ ↦ by
        rw [ZFSet.mem_singleton.mp hz₁, ZFSet.mem_singleton.mp hz₂]⟩
  have hEq : insert a S = {a} ∪ S := ZFSet.ext fun z ↦ by
    simp [ZFSet.mem_insert_iff, ZFSet.mem_union, ZFSet.mem_singleton]
  rw [hEq]; exact isCountableIn_union (insert_mem ham (empty_mem V)) hSm hsing hSc

/-- Helper: `z = insert x x` is definable. -/
theorem def_more_eq : Definable2 V fun z x ↦ z = insert x x := by
  have h : Definable2 V fun z x ↦ ∀ w ∈ V, w ∈ z ↔ w = x ∨ w ∈ x := by zfdef
  exact h.of_iff fun ρ hρ ↦ by
    have him := insert_mem (hρ 1) (hρ 1)
    constructor
    · intro hall; refine ZFSet.ext fun w ↦ ?_
      by_cases hm : w ∈ V
      · rw [hall w hm, ZFSet.mem_insert_iff]
      · exact ⟨fun h1 ↦ (hm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (hm (TransitiveModel.trans him h1)).elim⟩
    · intro he w _; rw [he, ZFSet.mem_insert_iff]

/-! ### 1. Uniform definability of `evalPosTestZF` -/

/-- Uniform definability of `N ∈ ω ∧ T = evalPosTestZF alg r N blen bseq`. -/
theorem def_evalPosTestZF (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ) :
    DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧ ρ 0 = evalPosTestZF alg r (ρ 1) (ρ 2) (ρ 3) := by
  have _ : zfNat.{u} 0 ∈ V := zfNat_mem_V17 0
  have _ : zfNat.{u} 1 ∈ V := zfNat_mem_V17 1
  have _ : zfNat.{u} 2 ∈ V := zfNat_mem_V17 2
  have _ : ZFSet.omega.{u} ∈ V := omega_mem
  have hmore := def_more_eq (V := V)
  have hT := def_tuples_eq hx
  have hec := def_evalConjZF hx r ext
  have hpd_at : Definable3 V fun N1 C t ↦
      ∃ m : ℕ, N1 = zfNat m ∧ t ∈ tuples V X (zfNat m) ∧ alg.pos m C t := by
    have hp' : DefinablePred V fun ρ ↦
        ∃ m : ℕ, ρ 0 = zfNat m ∧ ρ 2 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 1) (ρ 2) :=
      (hpd.reindex fun | 0 => 0 | 1 => 1 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
    exact hp'
  have hcheck : DefinablePred V fun ρ ↦
      ∀ j ∈ ρ 1, ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
        apply (ρ 2) j = ZFSet.pair pflag (ZFSet.pair len seq) ∧
        ∃ C ∈ V, C = evalConjZF V X r ext (ρ 3) len seq ∧
          ((pflag = zfNat 0 ∧ ∃ m : ℕ, ρ 3 = zfNat m ∧
              ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m C (ρ 0)) ∨
           (pflag = zfNat 1 ∧ ¬ (∃ m : ℕ, ρ 3 = zfNat m ∧
              ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m C (ρ 0)))) := by
    have hec' : DefinablePred V fun ρ ↦
        ρ 0 = evalConjZF V X r ext (ρ 8) (ρ 2) (ρ 1) :=
      (hec.reindex fun | 0 => 0 | 1 => 8 | 2 => 2 | _ => 1).of_iff fun _ _ ↦ Iff.rfl
    have hpd' : DefinablePred V fun ρ ↦
        ∃ m : ℕ, ρ 8 = zfNat m ∧ ρ 5 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 0) (ρ 5) :=
      (hpd_at.reindex fun | 0 => 8 | 1 => 0 | _ => 5).of_iff fun _ _ ↦ Iff.rfl
    zfdef [def_app (V := V), app_mem (V := V), hec', hpd']
  have hdef : DefinablePred V fun ρ ↦
      ρ 1 ∈ ZFSet.omega.{u} ∧
      ∃ N1 ∈ V, N1 = insert (ρ 1) (ρ 1) ∧
      ∃ TN1 ∈ V, TN1 = tuples V X N1 ∧
      ∀ t ∈ V, t ∈ ρ 0 ↔ t ∈ TN1 ∧
        (∀ i ∈ ρ 1, apply t (ρ 1) ≠ apply t i) ∧
        ∀ j ∈ ρ 2, ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
          apply (ρ 3) j = ZFSet.pair pflag (ZFSet.pair len seq) ∧
          ∃ C ∈ V, C = evalConjZF V X r ext N1 len seq ∧
            ((pflag = zfNat 0 ∧ ∃ m : ℕ, N1 = zfNat m ∧
                t ∈ tuples V X (zfNat m) ∧ alg.pos m C t) ∨
             (pflag = zfNat 1 ∧ ¬ (∃ m : ℕ, N1 = zfNat m ∧
                t ∈ tuples V X (zfNat m) ∧ alg.pos m C t))) := by
    have hch' : DefinablePred V fun ρ ↦
        ∀ j ∈ ρ 5, ∃ pflag ∈ zfNat.{u} 2, ∃ len ∈ ZFSet.omega.{u}, ∃ seq ∈ V,
          apply (ρ 6) j = ZFSet.pair pflag (ZFSet.pair len seq) ∧
          ∃ C ∈ V, C = evalConjZF V X r ext (ρ 2) len seq ∧
            ((pflag = zfNat 0 ∧ ∃ m : ℕ, ρ 2 = zfNat m ∧
                ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m C (ρ 0)) ∨
             (pflag = zfNat 1 ∧ ¬ (∃ m : ℕ, ρ 2 = zfNat m ∧
                ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m C (ρ 0)))) :=
      (hcheck.reindex fun | 0 => 0 | 1 => 5 | 2 => 6 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
    zfdef [hmore, hT, def_app (V := V), app_mem (V := V), hch']
  exact hdef.of_iff fun ρ hρ ↦ by
    constructor
    · rintro ⟨hNω, _, _, rfl, _, _, rfl, hall⟩
      refine ⟨hNω, ?_⟩
      have hEm := evalPosTestZF_mem hx alg hpd r hNω (hρ 2) (hρ 3)
      obtain ⟨n, hn⟩ := mem_omega_iff.mp hNω
      have hN1eq : insert (ρ 1) (ρ 1) = zfNat (n + 1) := by rw [hn]; rfl
      refine ZFSet.ext fun t ↦ ?_
      by_cases htm : t ∈ V
      · rw [hall t htm, evalPosTestZF, ZFSet.mem_sep]
        refine and_congr_right fun ht ↦ and_congr_right fun _ ↦
          forall_congr' fun j ↦ imp_congr_right fun _ ↦
          exists_congr fun pf ↦ and_congr_right fun _ ↦
          exists_congr fun len ↦ and_congr_right fun _ ↦
          exists_congr fun seq ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦
          exists_congr fun C ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ by
            constructor
            · rintro (⟨h0, m', hm', _, hp⟩ | ⟨h1, hnp⟩)
              · exact ⟨m', hm', .inl ⟨h0, hp⟩⟩
              · exact ⟨n + 1, hN1eq, .inr ⟨h1, fun hp ↦ hnp ⟨n + 1, hN1eq, hN1eq ▸ ht, hp⟩⟩⟩
            · rintro ⟨m', hm', (⟨h0, hp⟩ | ⟨h1, hnp⟩)⟩
              · exact .inl ⟨h0, m', hm', hm' ▸ ht, hp⟩
              · refine .inr ⟨h1, fun ⟨m'', hm'', _, hp⟩ ↦ ?_⟩
                have : m'' = m' := zfNat_injective (hm''.symm.trans hm')
                subst this; exact hnp hp
      · exact ⟨fun h1 ↦ (htm (TransitiveModel.trans (hρ 0) h1)).elim,
          fun h1 ↦ (htm (TransitiveModel.trans hEm h1)).elim⟩
    · rintro ⟨hNω, hEq⟩
      obtain ⟨n, hn⟩ := mem_omega_iff.mp hNω
      have hN1eq : insert (ρ 1) (ρ 1) = zfNat (n + 1) := by rw [hn]; rfl
      have hN1m := insert_mem (hρ 1) (hρ 1)
      refine ⟨hNω, _, hN1m, rfl, _, tuples_mem _ hx _ hN1m, rfl, fun t _ ↦ ?_⟩
      rw [hEq, evalPosTestZF, ZFSet.mem_sep]
      refine and_congr_right fun ht ↦ and_congr_right fun _ ↦
        forall_congr' fun j ↦ imp_congr_right fun _ ↦
        exists_congr fun pf ↦ and_congr_right fun _ ↦
        exists_congr fun len ↦ and_congr_right fun _ ↦
        exists_congr fun seq ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦
        exists_congr fun C ↦ and_congr_right fun _ ↦
        and_congr_right fun _ ↦ by
          constructor
          · rintro ⟨m', hm', (⟨h0, hp⟩ | ⟨h1, hnp⟩)⟩
            · exact .inl ⟨h0, m', hm', hm' ▸ ht, hp⟩
            · refine .inr ⟨h1, fun ⟨m'', hm'', _, hp⟩ ↦ ?_⟩
              have : m'' = m' := zfNat_injective (hm''.symm.trans hm')
              subst this; exact hnp hp
          · rintro (⟨h0, m', hm', _, hp⟩ | ⟨h1, hnp⟩)
            · exact ⟨m', hm', .inl ⟨h0, hp⟩⟩
            · exact ⟨n + 1, hN1eq, .inr ⟨h1, fun hp ↦ hnp ⟨n + 1, hN1eq, hN1eq ▸ ht, hp⟩⟩⟩

/-! ### 2. Definability of `preservePosSetZF` -/

/-- `preservePosSetZF` belongs to `V` for `k ∈ ω`. -/
theorem preservePosSetZF_mem (hx : X ∈ V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (hpd : alg.PosDef) (r : ℕ)
    {k len seq : ZFSet.{u}} (hkω : k ∈ ZFSet.omega.{u}) (hlm : len ∈ V) (hsm : seq ∈ V) :
    preservePosSetZF alg r k len seq ∈ V := by
  have hkm : k ∈ V := TransitiveModel.trans omega_mem hkω
  obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hkω
  have hNm : ordAdd (zfNat (r + 1)) (zfNat kn) ∈ V :=
    ordAdd_mem (zfNat_mem_V17 (r + 1)) hkm
  have hN1m : ordAdd (ordAdd (zfNat (r + 1)) (zfNat kn)) (zfNat 1) ∈ V :=
    ordAdd_mem hNm (zfNat_mem_V17 1)
  have hCm := evalConjZF_mem hx r ext hNm hlm hsm
  have _ : zfNat.{u} r ∈ V := zfNat_mem_V17 r
  have _ : zfNat.{u} (r + 1) ∈ V := zfNat_mem_V17 (r + 1)
  have _ : zfNat.{u} (r + 1 + kn) ∈ V := zfNat_mem_V17 (r + 1 + kn)
  have _ := hkm; have _ := hCm; have _ := tuples_mem _ hx _ (zfNat_mem_V17 (r + 1 + kn))
  have hadd := definable3_ordAdd (M := V)
  have hadd_m : ∀ a ∈ V, ∀ b ∈ V, ordAdd a b ∈ V := fun _ ha _ hb ↦ ordAdd_mem ha hb
  have hpd_at : Definable1 V fun s ↦
      s ∈ tuples V X (zfNat (r + 1 + kn)) ∧ alg.pos (r + 1 + kn)
        (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat kn)) len seq) s := by
    have h : Definable1 V fun s ↦ ∃ m : ℕ, zfNat (r + 1 + kn) = zfNat m ∧
        s ∈ tuples V X (zfNat m) ∧ alg.pos m
          (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat kn)) len seq) s := by
      have hp' : DefinablePred V fun ρ ↦
          ∃ m : ℕ, ρ 1 = zfNat m ∧ ρ 0 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 2) (ρ 0) :=
        (hpd.reindex fun | 0 => 1 | 1 => 2 | _ => 0).of_iff fun _ _ ↦ Iff.rfl
      have h1 : Definable1 V fun s ↦ ∃ N₀ ∈ V, N₀ = zfNat (r + 1 + kn) ∧
          ∃ C₀ ∈ V, C₀ = evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat kn)) len seq ∧
          ∃ m : ℕ, N₀ = zfNat m ∧ s ∈ tuples V X (zfNat m) ∧ alg.pos m C₀ s := by
        have hp2 : DefinablePred V fun ρ ↦
            ∃ m : ℕ, ρ 1 = zfNat m ∧ ρ 2 ∈ tuples V X (zfNat m) ∧ alg.pos m (ρ 0) (ρ 2) :=
          (hpd.reindex fun | 0 => 1 | 1 => 0 | _ => 2).of_iff fun _ _ ↦ Iff.rfl
        zfdef [hp2]
      exact h1.of_iff fun _ _ ↦
        ⟨fun ⟨_, _, rfl, _, _, rfl, h'⟩ ↦ h',
         fun h' ↦ ⟨_, zfNat_mem_V17 (r + 1 + kn), rfl, _, hCm, rfl, h'⟩⟩
    exact h.of_iff fun _ _ ↦
      ⟨fun ⟨m, hm, h'⟩ ↦ by have := zfNat_injective hm.symm; subst this; exact h',
       fun h' ↦ ⟨r + 1 + kn, rfl, h'⟩⟩
  have hdef : Definable1 V fun t ↦
      ((∀ i ∈ zfNat.{u} r, apply t (zfNat r) ≠ apply t i) ∧
       (∀ j ∈ zfNat.{u} kn, ∃ w ∈ V, w = ordAdd (zfNat (r + 1)) j ∧
          apply t (zfNat r) ≠ apply t w)) →
      (∀ t₁ ∈ tuples V X (zfNat (r + 1 + kn)),
        (∀ i ∈ zfNat (r + 1 + kn), apply t₁ i = apply t i) →
        ∀ t₂ ∈ tuples V X (zfNat (r + 1 + kn)),
          (∀ i ∈ zfNat (r + 1 + kn), (i = zfNat r → apply t₂ i = apply t (zfNat (r + 1 + kn))) ∧
            (i ≠ zfNat r → apply t₂ i = apply t i)) →
          ((t₁ ∈ tuples V X (zfNat (r + 1 + kn)) ∧ alg.pos (r + 1 + kn)
              (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat kn)) len seq) t₁) ↔
           (t₂ ∈ tuples V X (zfNat (r + 1 + kn)) ∧ alg.pos (r + 1 + kn)
              (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat kn)) len seq) t₂))) := by
    zfdef [hadd, hadd_m, def_app (V := V), app_mem (V := V), hpd_at]
  have hEq : preservePosSetZF alg r (zfNat kn) len seq = ZFSet.sep (fun t ↦
      ((∀ i ∈ zfNat.{u} r, apply t (zfNat r) ≠ apply t i) ∧
       (∀ j ∈ zfNat.{u} kn, ∃ w ∈ V, w = ordAdd (zfNat (r + 1)) j ∧
          apply t (zfNat r) ≠ apply t w)) →
      (∀ t₁ ∈ tuples V X (zfNat (r + 1 + kn)),
        (∀ i ∈ zfNat (r + 1 + kn), apply t₁ i = apply t i) →
        ∀ t₂ ∈ tuples V X (zfNat (r + 1 + kn)),
          (∀ i ∈ zfNat (r + 1 + kn), (i = zfNat r → apply t₂ i = apply t (zfNat (r + 1 + kn))) ∧
            (i ≠ zfNat r → apply t₂ i = apply t i)) →
          ((t₁ ∈ tuples V X (zfNat (r + 1 + kn)) ∧ alg.pos (r + 1 + kn)
              (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat kn)) len seq) t₁) ↔
           (t₂ ∈ tuples V X (zfNat (r + 1 + kn)) ∧ alg.pos (r + 1 + kn)
              (evalConjZF V X r ext (ordAdd (zfNat (r + 1)) (zfNat kn)) len seq) t₂))))
      (tuples V X (ordAdd (ordAdd (zfNat (r + 1)) (zfNat kn)) (zfNat 1))) :=
    ZFSet.ext fun t ↦ by
      simp only [preservePosSetZF, ZFSet.mem_sep]
      refine and_congr_right fun _ ↦ imp_congr
        (and_congr_right fun _ ↦ forall_congr' fun j ↦ imp_congr_right fun hj ↦
          ⟨fun h ↦ ⟨_, hadd_m _ (zfNat_mem_V17 (r + 1)) _ (TransitiveModel.trans hkm hj), rfl, h⟩,
           fun ⟨_, _, rfl, h⟩ ↦ h⟩) ?_
      rw [ordAdd_zfNat]
      constructor
      · rintro ⟨m, hm, hall⟩
        have hme : m = r + 1 + kn := zfNat_injective hm.symm; subst hme
        intro t₁ ht₁ h1 t₂ ht₂ h2
        simpa [ht₁, ht₂] using hall t₁ ht₁ h1 t₂ ht₂ h2
      · intro hall
        refine ⟨r + 1 + kn, rfl, fun t₁ ht₁ h1 t₂ ht₂ h2 ↦ ?_⟩
        simpa [ht₁, ht₂] using hall t₁ ht₁ h1 t₂ ht₂ h2
  rw [hEq]; exact sep_mem_of_definable hdef (tuples_mem _ hx _ hN1m)

/-- Helper: `preservePosSetZF` is Borel for `tc = (len, seq) ∈ testPool (r + 1 + k)`. -/
theorem preservePosSetZF_borel (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) {ext : ℕ}
    (alg : BorelChoiceAlg V X ext) (r : ℕ) {𝒞𝒜 : ZFSet.{u}}
    (h𝒞𝒜m : 𝒞𝒜 ∈ V) (h𝒞𝒜cnt : IsCountableIn V 𝒞𝒜)
    (h𝒞𝒜b : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈ borel V X (zfNat (r + m + ext)),
      p = ZFSet.pair (zfNat m) R)
    {k len : ℕ} {seq : ZFSet.{u}}
    (hseq : seq ∈ funsIn V (zfNat len) (litPool V X r 𝒞𝒜 (zfNat (r + 1 + k)))) :
    preservePosSetZF alg r (zfNat k) (zfNat len) seq ∈ borel V X (zfNat (r + 1 + k + 1)) := by
  have h𝒞𝒜amb : ∀ p ∈ 𝒞𝒜, ∃ m : ℕ, ∃ R ∈
      powersetIn V (powersetIn V (ZFSet.prod ZFSet.omega.{u} X)), p = ZFSet.pair (zfNat m) R :=
    fun p hp ↦ let ⟨m, R, hRb, he⟩ := h𝒞𝒜b p hp; ⟨m, R, borel_sub_amb hx _ hRb, he⟩
  have hLm := (litPool_mem_countable hx r h𝒞𝒜m h𝒞𝒜cnt h𝒞𝒜amb (zfNat_mem_omega (r + 1 + k))).1
  obtain ⟨lits, hlen_eq, -, hlits_b, hCeq⟩ := decode_lits_of_isFunc hx r ext h𝒞𝒜b hLm hseq
  have hCb : evalConjZF V X r ext (zfNat (r + 1 + k)) (zfNat len) seq ∈
      borel V X (zfNat (r + 1 + k + ext)) := by
    rw [hCeq]; exact evalLits_borel hx r ext (r + 1 + k) lits hlits_b
  have hEq : preservePosSetZF alg r (zfNat k) (zfNat len) seq = preservePosSet alg r k lits := by
    ext t; simp only [preservePosSetZF, preservePosSet, ordAdd_zfNat, hCeq, ZFSet.mem_sep]
    refine and_congr_right fun ht ↦ imp_congr ?_ ?_
    · refine and_congr
        ⟨fun h i ↦ h (zfNat i.val) (index_mem i),
         fun h i hi ↦ by obtain ⟨s, rfl⟩ := index_cases hi; exact h s⟩
        ⟨fun h j ↦ by
           have := h (zfNat j.val) (index_mem j); rwa [ordAdd_zfNat] at this,
         fun h j hj ↦ by
           obtain ⟨s, rfl⟩ := index_cases hj; rw [ordAdd_zfNat]; exact h s⟩
    · have ht1_m : reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t ∈
          tuples V X (zfNat (r + 1 + k)) := reindexTuple_mem_tuples hx (dropLastD r k) ht
      have ht2_m : reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t ∈
          tuples V X (zfNat (r + 1 + k)) := reindexTuple_mem_tuples hx (replaceYWithD r k) ht
      have ht1_eq : ∀ s ∈ tuples V X (zfNat (r + 1 + k)),
          (∀ i ∈ zfNat (r + 1 + k), apply s i = apply t i) ↔
          s = reindexTuple (r + 1 + k + 1) (r + 1 + k) (dropLastD r k) t := fun s hs ↦
        ⟨fun hall ↦ func_ext ((mem_tuples hx (zfNat_mem_omega _)).mp hs)
          ((mem_tuples hx (zfNat_mem_omega _)).mp ht1_m) fun i hi ↦ by
            obtain ⟨u, rfl⟩ := index_cases hi
            rw [hall _ hi, apply_reindexTuple (dropLastD r k) t u]; rfl,
         fun he i hi ↦ by
            obtain ⟨u, rfl⟩ := index_cases hi
            rw [he, apply_reindexTuple (dropLastD r k) t u]; rfl⟩
      have ht2_eq : ∀ s ∈ tuples V X (zfNat (r + 1 + k)),
          (∀ i ∈ zfNat (r + 1 + k),
            (i = zfNat r → apply s i = apply t (zfNat (r + 1 + k))) ∧
            (i ≠ zfNat r → apply s i = apply t i)) ↔
          s = reindexTuple (r + 1 + k + 1) (r + 1 + k) (replaceYWithD r k) t := fun s hs ↦
        ⟨fun hall ↦ func_ext ((mem_tuples hx (zfNat_mem_omega _)).mp hs)
          ((mem_tuples hx (zfNat_mem_omega _)).mp ht2_m) fun i hi ↦ by
            obtain ⟨u, rfl⟩ := index_cases hi
            rw [apply_reindexTuple (replaceYWithD r k) t u]; dsimp only [replaceYWithD]
            by_cases hr : u.val = r
            · rw [dite_eq_left hr]; exact (hall _ hi).1 (congrArg zfNat hr)
            · rw [dite_eq_right hr]; exact (hall _ hi).2 (fun h ↦ hr (zfNat_injective h)),
         fun he i hi ↦ by
            obtain ⟨u, rfl⟩ := index_cases hi
            rw [he, apply_reindexTuple (replaceYWithD r k) t u]; dsimp only [replaceYWithD]
            exact ⟨fun h ↦ by rw [dite_eq_left (zfNat_injective h)],
              fun h ↦ by rw [dite_eq_right (fun hr ↦ h (congrArg zfNat hr))]⟩⟩
      constructor
      · rintro ⟨m, hm, hall⟩
        have hme : m = r + 1 + k := zfNat_injective hm.symm; subst hme
        exact hall _ ht1_m ((ht1_eq _ ht1_m).mpr rfl) _ ht2_m ((ht2_eq _ ht2_m).mpr rfl)
      · intro hiff
        refine ⟨r + 1 + k, rfl, fun t₁ ht₁ h1 t₂ ht₂ h2 ↦ ?_⟩
        rw [(ht1_eq t₁ ht₁).mp h1, (ht2_eq t₂ ht₂).mp h2]; exact hiff
  rw [hEq]; exact preservePosSet_borel hx hreals alg r k lits hlits_b

end TopologyByExample.Forcing.CaptureWideModels
