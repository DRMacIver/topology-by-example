/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.BorelChoice

/-!
# Borel lexicographic order, coordinate reindexing, and `BorelChoiceAlg`

First half of `notes/forcing/eight-models/guides.md` lines 40–116
("Borel choices"):

1. `lexLt` on `omegaFunsIn V`: strict linear order (`irrefl`, `trans`,
   `trichotomous`), plus `borel_lexLt_coords`.
2. `reindexTuple` and `borel_reindex`: pulling back a Borel set along any
   coordinate map `σ : Fin m → Fin n` preserves Borelness.
3. `BorelChoiceAlg V X ext`: minimal interface for a parameterized Boolean
   algebra with Borel finite-meet positivity test, with both instances:
   - `powersetAlg V X D` (`ext = 1`, nonempty on countable `D ⊆ X`),
   - `borelConeAlg V X l B` (`ext = l`, `Positive V X (zfNat l)` from
     `positive_fiber_borel_of_ext`).
4. `borel_choice_zero`: the single-step `m = 0` Borel choice theorem with
   outer parameters `a ∈ tuples V X (zfNat r)` (`guides.md` lines 59–69).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CaptureBorelStep

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X : ZFSet.{u}}

/-- Helper: `zfNat n ∈ V`. -/
private theorem zfNat_mem_V' (n : ℕ) : zfNat.{u} n ∈ V :=
  TransitiveModel.trans omega_mem (zfNat_mem_omega n)

/-! ### 1. Borel lexicographic linear order on `omegaFunsIn V` -/

/-- Strict lexicographic order on `omegaFunsIn V`. -/
def lexLt (x y : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega.{u},
    (∀ i ∈ k, apply x i = apply y i) ∧ apply x k ∈ apply y k

/-- `lexLt` is irreflexive. -/
theorem lexLt_irrefl (x : ZFSet.{u}) : ¬ lexLt x x := fun ⟨k, _, _, hk⟩ ↦
  ZFSet.mem_irrefl (apply x k) hk

/-- `lexLt` is transitive on `omegaFunsIn V`. -/
theorem lexLt_trans {x y z : ZFSet.{u}}
    (hz : z ∈ omegaFunsIn V) (hxy : lexLt x y) (hyz : lexLt y z) : lexLt x z := by
  obtain ⟨k₁, hk₁, he₁, hlt₁⟩ := hxy
  obtain ⟨k₂, hk₂, he₂, hlt₂⟩ := hyz
  have h1o := isOrdinal_omega.mem hk₁
  have h2o := isOrdinal_omega.mem hk₂
  have hord_z : ∀ k ∈ ZFSet.omega.{u}, (apply z k).IsOrdinal := fun k hk ↦
    isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hz).2 hk)
  rcases h1o.mem_trichotomous h2o with h12 | rfl | h21
  · refine ⟨k₁, hk₁, fun i hi ↦ (he₁ i hi).trans (he₂ i (h2o.isTransitive k₁ h12 hi)), ?_⟩
    rw [← he₂ k₁ h12]; exact hlt₁
  · exact ⟨k₁, hk₁, fun i hi ↦ (he₁ i hi).trans (he₂ i hi),
      (hord_z k₁ hk₁).isTransitive _ hlt₂ hlt₁⟩
  · refine ⟨k₂, hk₂, fun i hi ↦ (he₁ i (h1o.isTransitive k₂ h21 hi)).trans (he₂ i hi), ?_⟩
    rw [he₁ k₂ h21]; exact hlt₂

/-- `lexLt` is trichotomous on `omegaFunsIn V`. -/
theorem lexLt_trichotomous {x y : ZFSet.{u}}
    (hx : x ∈ omegaFunsIn V) (hy : y ∈ omegaFunsIn V) :
    lexLt x y ∨ x = y ∨ lexLt y x := by
  by_cases he : x = y
  · exact .inr (.inl he)
  · have hxf := (mem_omegaFunsIn.mp hx).2
    have hyf := (mem_omegaFunsIn.mp hy).2
    have hex : ∃ n : ℕ, apply x (zfNat n) ≠ apply y (zfNat n) := by
      by_contra hall; push Not at hall
      exact he (func_ext hxf hyf fun k hk ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hk; exact hall n)
    classical
    let n₀ := Nat.find hex
    have hne : apply x (zfNat n₀) ≠ apply y (zfNat n₀) := Nat.find_spec hex
    have hmin : ∀ i ∈ zfNat n₀, apply x i = apply y i := fun i hi ↦ by
      obtain ⟨_, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n₀) hi)
      by_contra h
      exact Nat.find_min hex (zfNat_mem_iff.mp hi) h
    have ho₁ := isOrdinal_omega.mem (apply_mem_codomain hxf (zfNat_mem_omega n₀))
    have ho₂ := isOrdinal_omega.mem (apply_mem_codomain hyf (zfNat_mem_omega n₀))
    rcases ho₁.mem_trichotomous ho₂ with h | h | h
    · exact .inl ⟨zfNat n₀, zfNat_mem_omega n₀, hmin, h⟩
    · exact (hne h).elim
    · exact .inr (.inr ⟨zfNat n₀, zfNat_mem_omega n₀, fun i hi ↦ (hmin i hi).symm, h⟩)

/-- Helper: `{ t ∈ tuples V X (zfNat m) | apply (apply t i) k ∈ apply (apply t j) k }`
is Borel when `X ⊆ omegaFunsIn V`. -/
private theorem borel_coord_lt_at (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) {m : ℕ}
    {i j : ZFSet.{u}} (hi : i ∈ zfNat m) (hj : j ∈ zfNat m)
    {k : ZFSet.{u}} (hk : k ∈ ZFSet.omega.{u}) :
    ZFSet.sep (fun t ↦ apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m)) ∈
      borel V X (zfNat m) := by
  have hc := borel_closed hx (zfNat_mem_V' m)
  have hBm := borel_mem _ hx _ (zfNat_mem_V' m)
  have hTm := tuples_mem _ hx _ (zfNat_mem_V' m)
  have him : i ∈ V := TransitiveModel.trans (zfNat_mem_V' m) hi
  have hjm : j ∈ V := TransitiveModel.trans (zfNat_mem_V' m) hj
  have hkm : k ∈ V := TransitiveModel.trans omega_mem hk
  have hpiece_m : ∀ a ∈ V, ∀ b ∈ V,
      ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun t ↦ apply (apply t j) k = b) (tuples V X (zfNat m)) ∈ V :=
    fun _ _ _ _ ↦ inter_mem (sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm)
      (sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm)
  have hdef_p : Definable3 V fun S a b ↦
      S = ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun t ↦ apply (apply t j) k = b) (tuples V X (zfNat m)) := by
    have _ := hTm; have _ := him; have _ := hjm; have _ := hkm
    have h : Definable3 V fun S a b ↦ ∀ t ∈ V, t ∈ S ↔
        t ∈ tuples V X (zfNat m) ∧ apply (apply t i) k = a ∧ apply (apply t j) k = b := by
      zfdef [def_app, app_mem]
    exact h.of_iff fun ρ hρ ↦ by
      have hsm := hpiece_m _ (hρ 1) _ (hρ 2)
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases ht : t ∈ V
        · rw [hall t ht]; simp only [ZFSet.mem_inter, ZFSet.mem_sep]; tauto
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
      · intro he t _; rw [he]; simp only [ZFSet.mem_inter, ZFSet.mem_sep]; tauto
  let P := ZFSet.sep (fun p ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
    p = ZFSet.pair a b ∧ a ∈ b) (ZFSet.prod ZFSet.omega.{u} ZFSet.omega.{u})
  have hPm : P ∈ V := sep_mem_of_definable (by zfdef) (prod_mem omega_mem omega_mem)
  have hPcnt : IsCountableIn V P :=
    isCountableIn_of_subset hPm (prod_mem omega_mem omega_mem) ZFSet.sep_subset
      hasInjectionIn_omega_prod_omega
  let 𝒞 := ZFSet.sep (fun S ↦ ∃ p ∈ P, ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
    p = ZFSet.pair a b ∧
    S = ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
      ZFSet.sep (fun t ↦ apply (apply t j) k = b) (tuples V X (zfNat m))) (borel V X (zfNat m))
  have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by zfdef [hdef_p]) hBm
  have h𝒞cnt : IsCountableIn V 𝒞 := by
    let g := ZFSet.pairSep (fun p S ↦ ∃ a ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      p = ZFSet.pair a b ∧
      S = ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun t ↦ apply (apply t j) k = b) (tuples V X (zfNat m))) P 𝒞
    have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_p]) hPm h𝒞m
    have hgf : ZFSet.IsFunc P 𝒞 g := by
      refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
      obtain ⟨_, a, ha, b, hb, rfl, _⟩ := ZFSet.mem_sep.mp hp
      have hSb := borel_inter hx (zfNat_mem_V' m)
        (coordinate hx (zfNat_mem_V' m) hi hk ha)
        (coordinate hx (zfNat_mem_V' m) hj hk hb)
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hp,
        ZFSet.mem_sep.mpr ⟨hSb, ZFSet.pair a b, hp, a, ha, b, hb, rfl, rfl⟩,
        a, ha, b, hb, rfl, rfl⟩, fun S hS ↦ ?_⟩
      obtain ⟨a', _, b', _, hpair, hSe⟩ := (Filling.pair_mem_pairSep.mp hS).2.2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair; exact hSe
    have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨p, hpS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hpS)).2
      · intro hS
        obtain ⟨-, p, hp, a, ha, b, hb, rfl, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨ZFSet.pair a b, Filling.pair_mem_pairSep.mpr ⟨hp, hS, a, ha, b, hb, rfl, rfl⟩⟩
    rw [← hran]; exact countable_range hPm hPcnt hgm hgf
  have hEq : ZFSet.sep (fun t ↦ apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m)) =
      ZFSet.sUnion 𝒞 := by
    ext t; simp only [ZFSet.mem_sep, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨ht, hlt⟩
      have htf := (mem_tuples hx (zfNat_mem_omega m)).mp ht
      have ha := apply_mem_codomain (mem_omegaFunsIn.mp (hreals (apply_mem_codomain htf hi))).2 hk
      have hb := apply_mem_codomain (mem_omegaFunsIn.mp (hreals (apply_mem_codomain htf hj))).2 hk
      have hp : ZFSet.pair (apply (apply t i) k) (apply (apply t j) k) ∈ P :=
        ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩, _, ha, _, hb, rfl, hlt⟩
      have hSb := borel_inter hx (zfNat_mem_V' m)
        (coordinate hx (zfNat_mem_V' m) hi hk ha)
        (coordinate hx (zfNat_mem_V' m) hj hk hb)
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hSb, _, hp, _, ha, _, hb, rfl, rfl⟩,
        ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨ht, rfl⟩, ZFSet.mem_sep.mpr ⟨ht, rfl⟩⟩⟩
    · rintro ⟨S, hS, htS⟩
      obtain ⟨-, p, hp, a, _, b, _, rfl, rfl⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨-, a', _, b', _, hpair, hab⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp htS
      exact ⟨(ZFSet.mem_sep.mp h1).1, by
        rw [(ZFSet.mem_sep.mp h1).2, (ZFSet.mem_sep.mp h2).2]; exact hab⟩
  rw [hEq]; exact hc.join 𝒞 h𝒞m ZFSet.sep_subset h𝒞cnt

/-- `{ t ∈ tuples V X (zfNat m) | lexLt (apply t i) (apply t j) }` is Borel. -/
theorem borel_lexLt_coords (hx : X ∈ V) (hreals : X ⊆ omegaFunsIn V) {m : ℕ}
    {i j : ZFSet.{u}} (hi : i ∈ zfNat m) (hj : j ∈ zfNat m) :
    ZFSet.sep (fun t ↦ lexLt (apply t i) (apply t j)) (tuples V X (zfNat m)) ∈
      borel V X (zfNat m) := by
  have hc := borel_closed hx (zfNat_mem_V' m)
  have hBm := borel_mem _ hx _ (zfNat_mem_V' m)
  have hTm := tuples_mem _ hx _ (zfNat_mem_V' m)
  have him : i ∈ V := TransitiveModel.trans (zfNat_mem_V' m) hi
  have hjm : j ∈ V := TransitiveModel.trans (zfNat_mem_V' m) hj
  have hEq_at : ∀ k ∈ ZFSet.omega.{u},
      ZFSet.sep (fun t ↦ apply (apply t i) k = apply (apply t j) k) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m) := fun k hk ↦ by
    have hkm : k ∈ V := TransitiveModel.trans omega_mem hk
    have hpiece_m : ∀ a ∈ V,
        ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
          ZFSet.sep (fun t ↦ apply (apply t j) k = a) (tuples V X (zfNat m)) ∈ V :=
      fun _ _ ↦ inter_mem (sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm)
        (sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm)
    have hdef_a : Definable2 V fun S a ↦
        S = ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
          ZFSet.sep (fun t ↦ apply (apply t j) k = a) (tuples V X (zfNat m)) := by
      have _ := hTm; have _ := him; have _ := hjm; have _ := hkm
      have h : Definable2 V fun S a ↦ ∀ t ∈ V, t ∈ S ↔
          t ∈ tuples V X (zfNat m) ∧ apply (apply t i) k = a ∧ apply (apply t j) k = a := by
        zfdef [def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ by
        have hsm := hpiece_m _ (hρ 1)
        constructor
        · intro hall; refine ZFSet.ext fun t ↦ ?_
          by_cases ht : t ∈ V
          · rw [hall t ht]; simp only [ZFSet.mem_inter, ZFSet.mem_sep]; tauto
          · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
        · intro he t _; rw [he]; simp only [ZFSet.mem_inter, ZFSet.mem_sep]; tauto
    let 𝒞 := ZFSet.sep (fun S ↦ ∃ a ∈ ZFSet.omega.{u},
      S = ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun t ↦ apply (apply t j) k = a) (tuples V X (zfNat m))) (borel V X (zfNat m))
    have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by zfdef [hdef_a]) hBm
    have h𝒞cnt : IsCountableIn V 𝒞 := by
      let g := ZFSet.pairSep (fun a S ↦
        S = ZFSet.sep (fun t ↦ apply (apply t i) k = a) (tuples V X (zfNat m)) ∩
          ZFSet.sep (fun t ↦ apply (apply t j) k = a) (tuples V X (zfNat m))) ZFSet.omega.{u} 𝒞
      have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_a]) omega_mem h𝒞m
      have hgf : ZFSet.IsFunc ZFSet.omega.{u} 𝒞 g := by
        refine ⟨Filling.pairSep_subset, fun a ha ↦ ?_⟩
        have hSb := borel_inter hx (zfNat_mem_V' m)
          (coordinate hx (zfNat_mem_V' m) hi hk ha)
          (coordinate hx (zfNat_mem_V' m) hj hk ha)
        refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨ha,
          ZFSet.mem_sep.mpr ⟨hSb, a, ha, rfl⟩, rfl⟩,
          fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
      have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
        rw [mem_ran]
        constructor
        · rintro ⟨a, haS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 haS)).2
        · intro hS
          obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp hS
          exact ⟨a, Filling.pair_mem_pairSep.mpr ⟨ha, hS, rfl⟩⟩
      rw [← hran]
      exact countable_range omega_mem (hasInjectionIn_of_subset omega_mem fun _ hz ↦ hz) hgm hgf
    have hE : ZFSet.sep (fun t ↦ apply (apply t i) k = apply (apply t j) k) (tuples V X (zfNat m)) =
        ZFSet.sUnion 𝒞 := by
      ext t; simp only [ZFSet.mem_sep, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨ht, he⟩
        have htf := (mem_tuples hx (zfNat_mem_omega m)).mp ht
        have ha := apply_mem_codomain
          (mem_omegaFunsIn.mp (hreals (apply_mem_codomain htf hi))).2 hk
        have hSb := borel_inter hx (zfNat_mem_V' m)
          (coordinate hx (zfNat_mem_V' m) hi hk ha)
          (coordinate hx (zfNat_mem_V' m) hj hk ha)
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hSb, _, ha, rfl⟩,
          ZFSet.mem_inter.mpr ⟨ZFSet.mem_sep.mpr ⟨ht, rfl⟩, ZFSet.mem_sep.mpr ⟨ht, he.symm⟩⟩⟩
      · rintro ⟨S, hS, htS⟩
        obtain ⟨-, a, _, rfl⟩ := ZFSet.mem_sep.mp hS
        obtain ⟨h1, h2⟩ := ZFSet.mem_inter.mp htS
        exact ⟨(ZFSet.mem_sep.mp h1).1, (ZFSet.mem_sep.mp h1).2.trans (ZFSet.mem_sep.mp h2).2.symm⟩
    rw [hE]; exact hc.join 𝒞 h𝒞m ZFSet.sep_subset h𝒞cnt
  have hpiece_k : ∀ k ∈ ZFSet.omega.{u},
      ZFSet.sep (fun t ↦ (∀ r ∈ k, apply (apply t i) r = apply (apply t j) r) ∧
        apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m)) ∈
        borel V X (zfNat m) := fun k hk ↦ by
    have hkm : k ∈ V := TransitiveModel.trans omega_mem hk
    have hlt_b := borel_coord_lt_at hx hreals hi hj hk
    have hdef_r : Definable2 V fun S r ↦
        S = ZFSet.sep (fun t ↦ apply (apply t i) r = apply (apply t j) r)
          (tuples V X (zfNat m)) := by
      have _ := hTm; have _ := him; have _ := hjm
      have hPm : ∀ r ∈ V,
          ZFSet.sep (fun t ↦ apply (apply t i) r = apply (apply t j) r)
            (tuples V X (zfNat m)) ∈ V :=
        fun _ _ ↦ sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm
      have h : Definable2 V fun S r ↦ ∀ t ∈ V, t ∈ S ↔
          t ∈ tuples V X (zfNat m) ∧ apply (apply t i) r = apply (apply t j) r := by
        zfdef [def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ by
        have hsm := hPm _ (hρ 1)
        constructor
        · intro hall; refine ZFSet.ext fun t ↦ ?_
          by_cases ht : t ∈ V
          · rw [hall t ht, ZFSet.mem_sep]
          · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
        · intro he t _; rw [he, ZFSet.mem_sep]
    let 𝒟 := ZFSet.sep (fun S ↦ ∃ r ∈ k,
      S = ZFSet.sep (fun t ↦ apply (apply t i) r = apply (apply t j) r) (tuples V X (zfNat m)))
      (borel V X (zfNat m))
    have h𝒟m : 𝒟 ∈ V := sep_mem_of_definable (by zfdef [hdef_r]) hBm
    have h𝒟cnt : IsCountableIn V 𝒟 := by
      let g := ZFSet.pairSep (fun r S ↦
        S = ZFSet.sep (fun t ↦ apply (apply t i) r = apply (apply t j) r) (tuples V X (zfNat m)))
        k 𝒟
      have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_r]) hkm h𝒟m
      have hgf : ZFSet.IsFunc k 𝒟 g := by
        refine ⟨Filling.pairSep_subset, fun r hr ↦ ?_⟩
        refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hr,
          ZFSet.mem_sep.mpr ⟨hEq_at r (isOrdinal_omega.isTransitive k hk hr), r, hr, rfl⟩, rfl⟩,
          fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
      have hran : ran g = 𝒟 := ZFSet.ext fun S ↦ by
        rw [mem_ran]
        constructor
        · rintro ⟨r, hrS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hrS)).2
        · intro hS
          obtain ⟨-, r, hr, rfl⟩ := ZFSet.mem_sep.mp hS
          exact ⟨r, Filling.pair_mem_pairSep.mpr ⟨hr, hS, rfl⟩⟩
      rw [← hran]
      exact countable_range hkm
        (hasInjectionIn_of_subset hkm fun _ hz ↦ isOrdinal_omega.isTransitive k hk hz) hgm hgf
    have hall_b := borel_sInter' hx (zfNat_mem_V' m) h𝒟m ZFSet.sep_subset h𝒟cnt
    have hE : ZFSet.sep (fun t ↦ (∀ r ∈ k, apply (apply t i) r = apply (apply t j) r) ∧
        apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m)) =
        ZFSet.sep (fun t ↦ ∀ S ∈ 𝒟, t ∈ S) (tuples V X (zfNat m)) ∩
        ZFSet.sep (fun t ↦ apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m)) := by
      ext t; simp only [ZFSet.mem_sep, ZFSet.mem_inter]
      constructor
      · rintro ⟨ht, hall, hlt⟩
        refine ⟨⟨ht, fun S hS ↦ ?_⟩, ht, hlt⟩
        obtain ⟨-, r, hr, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ZFSet.mem_sep.mpr ⟨ht, hall r hr⟩
      · rintro ⟨⟨ht, hall⟩, -, hlt⟩
        exact ⟨ht, fun r hr ↦ (ZFSet.mem_sep.mp (hall _ (ZFSet.mem_sep.mpr
          ⟨hEq_at r (isOrdinal_omega.isTransitive k hk hr), r, hr, rfl⟩))).2, hlt⟩
    rw [hE]; exact borel_inter hx (zfNat_mem_V' m) hall_b hlt_b
  have hdef_k : Definable2 V fun S k ↦
      S = ZFSet.sep (fun t ↦ (∀ r ∈ k, apply (apply t i) r = apply (apply t j) r) ∧
        apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m)) := by
    have _ := hTm; have _ := him; have _ := hjm
    have hPm : ∀ k ∈ V,
        ZFSet.sep (fun t ↦ (∀ r ∈ k, apply (apply t i) r = apply (apply t j) r) ∧
          apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m)) ∈ V :=
      fun _ _ ↦ sep_mem_of_definable (by zfdef [def_app, app_mem]) hTm
    have h : Definable2 V fun S k ↦ ∀ t ∈ V, t ∈ S ↔
        t ∈ tuples V X (zfNat m) ∧ (∀ r ∈ k, apply (apply t i) r = apply (apply t j) r) ∧
          apply (apply t i) k ∈ apply (apply t j) k := by zfdef [def_app, app_mem]
    exact h.of_iff fun ρ hρ ↦ by
      have hsm := hPm _ (hρ 1)
      constructor
      · intro hall; refine ZFSet.ext fun t ↦ ?_
        by_cases ht : t ∈ V
        · rw [hall t ht, ZFSet.mem_sep]
        · exact ⟨fun h1 ↦ (ht (TransitiveModel.trans (hρ 0) h1)).elim,
            fun h1 ↦ (ht (TransitiveModel.trans hsm h1)).elim⟩
      · intro he t _; rw [he, ZFSet.mem_sep]
  let 𝒞 := ZFSet.sep (fun S ↦ ∃ k ∈ ZFSet.omega.{u},
    S = ZFSet.sep (fun t ↦ (∀ r ∈ k, apply (apply t i) r = apply (apply t j) r) ∧
      apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m))) (borel V X (zfNat m))
  have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by zfdef [hdef_k]) hBm
  have h𝒞cnt : IsCountableIn V 𝒞 := by
    let g := ZFSet.pairSep (fun k S ↦
      S = ZFSet.sep (fun t ↦ (∀ r ∈ k, apply (apply t i) r = apply (apply t j) r) ∧
        apply (apply t i) k ∈ apply (apply t j) k) (tuples V X (zfNat m))) ZFSet.omega.{u} 𝒞
    have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_k]) omega_mem h𝒞m
    have hgf : ZFSet.IsFunc ZFSet.omega.{u} 𝒞 g := by
      refine ⟨Filling.pairSep_subset, fun k hk ↦ ?_⟩
      refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hk,
        ZFSet.mem_sep.mpr ⟨hpiece_k k hk, k, hk, rfl⟩, rfl⟩,
        fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
    have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
      rw [mem_ran]
      constructor
      · rintro ⟨k, hkS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hkS)).2
      · intro hS
        obtain ⟨-, k, hk, rfl⟩ := ZFSet.mem_sep.mp hS
        exact ⟨k, Filling.pair_mem_pairSep.mpr ⟨hk, hS, rfl⟩⟩
    rw [← hran]
    exact countable_range omega_mem (hasInjectionIn_of_subset omega_mem fun _ hz ↦ hz) hgm hgf
  have hE : ZFSet.sep (fun t ↦ lexLt (apply t i) (apply t j)) (tuples V X (zfNat m)) =
      ZFSet.sUnion 𝒞 := by
    ext t; simp only [ZFSet.mem_sep, ZFSet.mem_sUnion, lexLt]
    constructor
    · rintro ⟨ht, k, hk, hall, hlt⟩
      exact ⟨_, ZFSet.mem_sep.mpr ⟨hpiece_k k hk, k, hk, rfl⟩,
        ZFSet.mem_sep.mpr ⟨ht, hall, hlt⟩⟩
    · rintro ⟨S, hS, htS⟩
      obtain ⟨-, k, hk, rfl⟩ := ZFSet.mem_sep.mp hS
      obtain ⟨ht, hall, hlt⟩ := ZFSet.mem_sep.mp htS
      exact ⟨ht, k, hk, hall, hlt⟩
  rw [hE]; exact hc.join 𝒞 h𝒞m ZFSet.sep_subset h𝒞cnt

/-! ### 2. Coordinate reindexing preserves Borelness -/

/-- Reindex an `n`-tuple into an `m`-tuple via `σ : Fin m → Fin n`. -/
def reindexTuple (n m : ℕ) (σ : Fin m → Fin n) (t : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq m fun i ↦ apply t (zfNat (σ i).val)

/-- `reindexTuple` maps `tuples V X (zfNat n)` into `tuples V X (zfNat m)`. -/
theorem reindexTuple_mem_tuples (hx : X ∈ V) {n m : ℕ} (σ : Fin m → Fin n)
    {t : ZFSet.{u}} (ht : t ∈ tuples V X (zfNat n)) :
    reindexTuple n m σ t ∈ tuples V X (zfNat m) :=
  (mem_tuples hx (zfNat_mem_omega m)).mpr (tuple_func fun i ↦
    apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp ht) (index_mem (σ i)))

/-- Applying `reindexTuple n m σ t` at `zfNat i.val` returns `apply t (zfNat (σ i).val)`. -/
theorem apply_reindexTuple {n m : ℕ} (σ : Fin m → Fin n) (t : ZFSet.{u}) (i : Fin m) :
    apply (reindexTuple n m σ t) (zfNat i.val) = apply t (zfNat (σ i).val) :=
  tuple_apply (fun j ↦ apply t (zfNat (σ j).val)) i

/-- Pulling back a Borel set along any finite coordinate map `σ : Fin m → Fin n`
preserves Borelness. -/
theorem borel_reindex (hx : X ∈ V) {n m : ℕ} (σ : Fin m → Fin n)
    {A : ZFSet.{u}} (hA : A ∈ borel V X (zfNat m)) :
    ZFSet.sep (fun t ↦ reindexTuple n m σ t ∈ A) (tuples V X (zfNat n)) ∈
      borel V X (zfNat n) := by
  have hdef_σ : ∀ (k : ℕ) (f : Fin k → Fin n),
      Definable2 V fun y x ↦ x ∈ tuples V X (zfNat n) ∧ y = reindexTuple n k f x := by
    intro k
    induction k with
    | zero =>
      intro f
      have hT := tuples_mem _ hx _ (zfNat_mem_V' n)
      have h : Definable2 V fun y x ↦ x ∈ tuples V X (zfNat n) ∧ y = ∅ := by zfdef
      exact h.of_iff fun ρ _ ↦ and_congr_right fun _ ↦ by
        have heq : reindexTuple n 0 f (ρ 1) = ∅ := by
          unfold reindexTuple
          refine ZFSet.ext fun z ↦ ?_
          simp only [ZFSet.notMem_empty, iff_false]
          intro hz
          have hf := (tuple_func (m := 0) (A := ∅) (fun i ↦ i.elim0)).1 hz
          obtain ⟨i, hi, _, _, _⟩ := ZFSet.mem_prod.mp hf
          exact ZFSet.notMem_empty i hi
        rw [heq]
    | succ k ih =>
      intro f
      have hih := ih (fun i ↦ f ⟨i.val, by omega⟩)
      have hT := tuples_mem _ hx _ (zfNat_mem_V' n)
      have _ : zfNat.{u} k ∈ V := zfNat_mem_V' k
      have _ : zfNat.{u} (f ⟨k, Nat.lt_succ_self k⟩).val ∈ V := zfNat_mem_V' _
      have h : Definable2 V fun y x ↦ x ∈ tuples V X (zfNat n) ∧
          ∃ w ∈ V, (x ∈ tuples V X (zfNat n) ∧
            w = reindexTuple n k (fun i ↦ f ⟨i.val, by omega⟩) x) ∧
            ∃ d ∈ V, d = apply x (zfNat (f ⟨k, Nat.lt_succ_self k⟩).val) ∧
              ∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair (zfNat k) d ∨ z ∈ w := by
        zfdef [hih, def_app, app_mem]
      exact h.of_iff fun ρ hρ ↦ and_congr_right fun hxt ↦ by
        have hw_m := TransitiveModel.trans (tuples_mem _ hx _ (zfNat_mem_V' k))
          (reindexTuple_mem_tuples hx (fun i ↦ f ⟨i.val, by omega⟩) hxt)
        have hd_m := app_mem _ (hρ 1) _ (zfNat_mem_V' (f ⟨k, Nat.lt_succ_self k⟩).val)
        have hEq_s : reindexTuple n (k + 1) f (ρ 1) =
            snocTuple k (reindexTuple n k (fun i ↦ f ⟨i.val, by omega⟩) (ρ 1))
              (apply (ρ 1) (zfNat (f ⟨k, Nat.lt_succ_self k⟩).val)) := by
          have hf1 := (mem_tuples hx (zfNat_mem_omega (k + 1))).mp
            (reindexTuple_mem_tuples hx f hxt)
          have hf2 := (mem_tuples hx (zfNat_mem_omega (k + 1))).mp
            (snocTuple_mem_tuples hx
              (reindexTuple_mem_tuples hx (fun i ↦ f ⟨i.val, by omega⟩) hxt)
              (apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp hxt)
                (index_mem (f ⟨k, Nat.lt_succ_self k⟩))))
          refine func_ext hf1 hf2 fun i hi ↦ ?_
          obtain ⟨s, rfl⟩ := index_cases hi
          rw [apply_reindexTuple f (ρ 1) s]
          by_cases hlt : s.val < k
          · rw [apply_snocTuple_lt hx
              (reindexTuple_mem_tuples hx (fun i ↦ f ⟨i.val, by omega⟩) hxt)
              (apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp hxt)
                (index_mem (f ⟨k, Nat.lt_succ_self k⟩)))
              (index_mem ⟨s.val, hlt⟩)]
            exact (apply_reindexTuple (fun i ↦ f ⟨i.val, by omega⟩) (ρ 1) ⟨s.val, hlt⟩).symm
          · have hsk : s.val = k := by omega
            have hseq : s = ⟨k, Nat.lt_succ_self k⟩ := Fin.ext hsk
            rw [hseq, apply_snocTuple_last hx
              (reindexTuple_mem_tuples hx (fun i ↦ f ⟨i.val, by omega⟩) hxt)
              (apply_mem_codomain ((mem_tuples hx (zfNat_mem_omega n)).mp hxt)
                (index_mem (f ⟨k, Nat.lt_succ_self k⟩)))]
        have hsm := insert_mem (pair_mem (zfNat_mem_V' k) hd_m) hw_m
        constructor
        · rintro ⟨w, _, ⟨_, rfl⟩, d, _, rfl, hall⟩
          rw [hEq_s]
          refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ V
          · rw [hall z hz, snocTuple, ZFSet.mem_insert_iff]
          · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (hz (TransitiveModel.trans hsm h1)).elim⟩
        · intro he
          refine ⟨_, hw_m, ⟨hxt, rfl⟩, _, hd_m, rfl, fun z _ ↦ ?_⟩
          rw [he, hEq_s, snocTuple, ZFSet.mem_insert_iff]
  refine borel_preimage_of_cyl hx (reindexTuple n m σ)
    (fun _ ht ↦ reindexTuple_mem_tuples hx σ ht) (hdef_σ m σ) (fun C hC ↦ ?_) hA
  obtain ⟨-, -, i, hi, j, hj, k, hk, hCiff⟩ := (mem_cylinders hx (zfNat_mem_V' m)).mp hC
  obtain ⟨s, rfl⟩ := index_cases hi
  have hEq : ZFSet.sep (fun t ↦ reindexTuple n m σ t ∈ C) (tuples V X (zfNat n)) =
      ZFSet.sep (fun t ↦ apply (apply t (zfNat (σ s).val)) j = k) (tuples V X (zfNat n)) :=
    ZFSet.ext fun t ↦ by
      simp only [ZFSet.mem_sep]
      exact and_congr_right fun ht ↦
        (hCiff _ (reindexTuple_mem_tuples hx σ ht)).trans
          (by rw [apply_reindexTuple σ t s])
  rw [hEq]
  exact coordinate hx (zfNat_mem_V' n) (index_mem (σ s)) hj hk

/-! ### 3. `BorelChoiceAlg` and the `m = 0` Borel choice theorem -/

/-- A parameterized Boolean algebra on `X` with fiber arity `ext` whose
finite-meet positivity test is Borel (`guides.md` lines 40–69). -/
structure BorelChoiceAlg (V : Set ZFSet.{u}) [TransitiveModel V] (X : ZFSet.{u}) (ext : ℕ) where
  /-- Positivity of the fiber of `R ∈ borel V X (zfNat (m + ext))` at `x ∈ tuples V X (zfNat m)`. -/
  pos : ℕ → ZFSet.{u} → ZFSet.{u} → Prop
  /-- Monotonicity in `R`. -/
  pos_mono : ∀ m R₁ R₂ x, R₁ ⊆ R₂ → pos m R₁ x → pos m R₂ x
  /-- Finite additivity (if a union is positive, one side is positive). -/
  pos_union : ∀ m R₁ R₂ x, R₁ ∈ V → R₂ ∈ V → x ∈ V →
    pos m (R₁ ∪ R₂) x → pos m R₁ x ∨ pos m R₂ x
  /-- Empty set is never positive. -/
  pos_empty : ∀ m x, ¬ pos m ∅ x
  /-- Congruence on tuples extending the parameter `x`. -/
  pos_congr : ∀ m R₁ R₂ x, x ∈ tuples V X (zfNat m) →
    (∀ z ∈ tuples V X (zfNat ext), concatTuple m ext x z ∈ R₁ ↔ concatTuple m ext x z ∈ R₂) →
    (pos m R₁ x ↔ pos m R₂ x)
  /-- Positivity of a Borel relation is Borel in the parameters. -/
  pos_borel : ∀ m R, R ∈ borel V X (zfNat (m + ext)) →
    ZFSet.sep (pos m R) (tuples V X (zfNat m)) ∈ borel V X (zfNat m)
  /-- Compatibility with coordinate reindexing of the parameter block. -/
  pos_reindex : ∀ {m n : ℕ} (σ : Fin m → Fin n) (R : ZFSet.{u}) (x : ZFSet.{u}),
    x ∈ tuples V X (zfNat n) →
    let σ' : Fin (m + ext) → Fin (n + ext) := fun i ↦
      if h : i.val < m then ⟨(σ ⟨i.val, h⟩).val, by omega⟩ else ⟨n + (i.val - m), by omega⟩
    pos m R (reindexTuple n m σ x) ↔
      pos n (ZFSet.sep (fun t ↦ reindexTuple (n + ext) (m + ext) σ' t ∈ R)
        (tuples V X (zfNat (n + ext)))) x

/-- Instance 1: nonempty subsets of a countable set `D ⊆ X` (`ext = 1`). -/
def powersetAlg (hx : X ∈ V) {D : ZFSet.{u}}
    (hDm : D ∈ V) (hDX : D ⊆ X) (hDc : IsCountableIn V D) : BorelChoiceAlg V X 1 where
  pos m R x := ∃ d ∈ D, snocTuple m x d ∈ R
  pos_mono _ _ _ _ hs := fun ⟨d, hd, hm⟩ ↦ ⟨d, hd, hs hm⟩
  pos_union _ _ _ _ _ _ _ := fun ⟨d, hd, hm⟩ ↦
    (ZFSet.mem_union.mp hm).elim (fun h ↦ .inl ⟨d, hd, h⟩) (fun h ↦ .inr ⟨d, hd, h⟩)
  pos_empty _ _ := fun ⟨_, _, hm⟩ ↦ ZFSet.notMem_empty _ hm
  pos_congr := fun m R₁ R₂ x hxt hiff ↦ exists_congr fun d ↦ and_congr_right fun hd ↦ by
    have h1 : snocTuple m x d = concatTuple m 1 x (zfFinSeq 1 fun _ ↦ d) :=
      snocTuple_eq_concatTuple hx hxt (hDX hd)
    rw [h1]
    exact hiff (zfFinSeq 1 fun _ ↦ d)
      ((mem_tuples hx (zfNat_mem_omega 1)).mpr (tuple_func fun _ ↦ hDX hd))
  pos_borel m R hR := by
    have hBm := borel_mem _ hx _ (zfNat_mem_V' m)
    have hTm := tuples_mem _ hx _ (zfNat_mem_V' m)
    have hc := borel_closed hx (zfNat_mem_V' m)
    have hsnoc_d : Definable3 V fun y x d ↦ y = snocTuple m x d := by
      have _ : zfNat.{u} m ∈ V := zfNat_mem_V' m
      have h : Definable3 V fun y x d ↦
          ∀ z ∈ V, z ∈ y ↔ z = ZFSet.pair (zfNat m) d ∨ z ∈ x := by zfdef
      exact h.of_iff fun ρ hρ ↦ by
        have hsm := insert_mem (pair_mem (zfNat_mem_V' m) (hρ 2)) (hρ 1)
        constructor
        · intro hall; refine ZFSet.ext fun z ↦ ?_
          by_cases hz : z ∈ V
          · rw [hall z hz, snocTuple, ZFSet.mem_insert_iff]
          · exact ⟨fun h1 ↦ (hz (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (hz (TransitiveModel.trans hsm h1)).elim⟩
        · intro he z _; rw [he, snocTuple, ZFSet.mem_insert_iff]
    have hsnoc_m : ∀ x ∈ V, ∀ d ∈ V, snocTuple m x d ∈ V :=
      fun _ hx' _ hd' ↦ insert_mem (pair_mem (zfNat_mem_V' m) hd') hx'
    have hRm : R ∈ V := TransitiveModel.trans (borel_mem _ hx _ (zfNat_mem_V' (m + 1))) hR
    have hPm : ∀ d ∈ V, ZFSet.sep (fun x ↦ snocTuple m x d ∈ R) (tuples V X (zfNat m)) ∈ V :=
      fun _ _ ↦ sep_mem_of_definable (by zfdef [hsnoc_d, hsnoc_m]) hTm
    have hdef_d : Definable2 V fun S d ↦
        S = ZFSet.sep (fun x ↦ snocTuple m x d ∈ R) (tuples V X (zfNat m)) := by
      have _ := hTm; have _ := hRm
      have h : Definable2 V fun S d ↦ ∀ x ∈ V, x ∈ S ↔
          x ∈ tuples V X (zfNat m) ∧ snocTuple m x d ∈ R := by zfdef [hsnoc_d, hsnoc_m]
      exact h.of_iff fun ρ hρ ↦ by
        have hsm := hPm _ (hρ 1)
        constructor
        · intro hall; refine ZFSet.ext fun x ↦ ?_
          by_cases hxm : x ∈ V
          · rw [hall x hxm, ZFSet.mem_sep]
          · exact ⟨fun h1 ↦ (hxm (TransitiveModel.trans (hρ 0) h1)).elim,
              fun h1 ↦ (hxm (TransitiveModel.trans hsm h1)).elim⟩
        · intro he x _; rw [he, ZFSet.mem_sep]
    let 𝒞 := ZFSet.sep (fun S ↦ ∃ d ∈ D,
      S = ZFSet.sep (fun x ↦ snocTuple m x d ∈ R) (tuples V X (zfNat m))) (borel V X (zfNat m))
    have h𝒞m : 𝒞 ∈ V := sep_mem_of_definable (by zfdef [hdef_d]) hBm
    have h𝒞cnt : IsCountableIn V 𝒞 := by
      let g := ZFSet.pairSep (fun d S ↦
        S = ZFSet.sep (fun x ↦ snocTuple m x d ∈ R) (tuples V X (zfNat m))) D 𝒞
      have hgm : g ∈ V := pairSep_mem (by zfdef [hdef_d]) hDm h𝒞m
      have hgf : ZFSet.IsFunc D 𝒞 g := by
        refine ⟨Filling.pairSep_subset, fun d hd ↦ ?_⟩
        refine ⟨_, Filling.pair_mem_pairSep.mpr ⟨hd,
          ZFSet.mem_sep.mpr ⟨borel_snoc_const hx (hDX hd) hR, d, hd, rfl⟩, rfl⟩,
          fun S hS ↦ (Filling.pair_mem_pairSep.mp hS).2.2⟩
      have hran : ran g = 𝒞 := ZFSet.ext fun S ↦ by
        rw [mem_ran]
        constructor
        · rintro ⟨d, hdS⟩; exact (ZFSet.pair_mem_prod.mp (hgf.1 hdS)).2
        · intro hS
          obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
          exact ⟨d, Filling.pair_mem_pairSep.mpr ⟨hd, hS, rfl⟩⟩
      rw [← hran]; exact countable_range hDm hDc hgm hgf
    have hE : ZFSet.sep (fun x ↦ ∃ d ∈ D, snocTuple m x d ∈ R) (tuples V X (zfNat m)) =
        ZFSet.sUnion 𝒞 := by
      ext x; simp only [ZFSet.mem_sep, ZFSet.mem_sUnion]
      constructor
      · rintro ⟨hxt, d, hd, hm⟩
        exact ⟨_, ZFSet.mem_sep.mpr ⟨borel_snoc_const hx (hDX hd) hR, d, hd, rfl⟩,
          ZFSet.mem_sep.mpr ⟨hxt, hm⟩⟩
      · rintro ⟨S, hS, hxS⟩
        obtain ⟨-, d, hd, rfl⟩ := ZFSet.mem_sep.mp hS
        obtain ⟨hxt, hm⟩ := ZFSet.mem_sep.mp hxS
        exact ⟨hxt, d, hd, hm⟩
    rw [hE]; exact hc.join 𝒞 h𝒞m ZFSet.sep_subset h𝒞cnt
  pos_reindex := fun {m n} σ R x hxt ↦ by
    let σ' : Fin (m + 1) → Fin (n + 1) := fun i ↦
      if h : i.val < m then ⟨(σ ⟨i.val, h⟩).val, by omega⟩ else ⟨n + (i.val - m), by omega⟩
    refine exists_congr fun d ↦ and_congr_right fun hd ↦ ?_
    have hst := snocTuple_mem_tuples hx hxt (hDX hd)
    have hEq : reindexTuple (n + 1) (m + 1) σ' (snocTuple n x d) =
        snocTuple m (reindexTuple n m σ x) d := by
      have hf1 := (mem_tuples hx (zfNat_mem_omega (m + 1))).mp (reindexTuple_mem_tuples hx σ' hst)
      have hf2 := (mem_tuples hx (zfNat_mem_omega (m + 1))).mp
        (snocTuple_mem_tuples hx (reindexTuple_mem_tuples hx σ hxt) (hDX hd))
      refine func_ext hf1 hf2 fun i hi ↦ ?_
      obtain ⟨s, rfl⟩ := index_cases hi
      rw [apply_reindexTuple σ' _ s]
      by_cases hlt : s.val < m
      · dsimp only [σ']
        rw [dite_eq_left hlt,
          apply_snocTuple_lt hx hxt (hDX hd) (index_mem (σ ⟨s.val, hlt⟩)),
          apply_snocTuple_lt hx (reindexTuple_mem_tuples hx σ hxt) (hDX hd)
            (index_mem ⟨s.val, hlt⟩),
          apply_reindexTuple σ x ⟨s.val, hlt⟩]
      · have hseq : s.val = m := by omega
        dsimp only [σ']
        rw [dite_eq_right hlt]
        rw [show zfNat (⟨n + (s.val - m), by omega⟩ : Fin (n + 1)).val = zfNat n from
            congrArg zfNat (by dsimp; omega),
          apply_snocTuple_last hx hxt (hDX hd),
          show zfNat s.val = zfNat m from congrArg zfNat hseq,
          apply_snocTuple_last hx (reindexTuple_mem_tuples hx σ hxt) (hDX hd)]
    rw [ZFSet.mem_sep]
    change _ ↔ snocTuple n x d ∈ tuples V X (zfNat (n + 1)) ∧
      reindexTuple (n + 1) (m + 1) σ' (snocTuple n x d) ∈ R
    rw [hEq]
    exact ⟨fun hm ↦ ⟨hst, hm⟩, And.right⟩

end TopologyByExample.Forcing.CaptureWideModels
