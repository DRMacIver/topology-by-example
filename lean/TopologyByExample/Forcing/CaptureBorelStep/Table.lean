/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Guides
public import TopologyByExample.Forcing.CapturePatterns.Size

/-!
# Cardinality of the Borel σ-algebra under CH

Under `CHIn V`, the Borel σ-algebra `borel V X m` on any finite power of
any set `X ∈ V` has size at most `ℵ₁`, because:

1. `cylinders_countable`: there are only countably many one-coordinate
   cylinders (indexed by `m × ω × ω`).
2. `generated_size_aleph1`: for any `U, G ∈ V` with `G ⊆ 𝒫(U)` and
   `HasInjectionIn V G (aleph1In V)`, the σ-algebra `generated V U G`
   is covered by an `ω₁`-recursion whose levels `L α` stay bounded by
   `ℵ₁` using `CapturePatterns.size_countable_subsets` and regularity
   of `ω₁` (`CaptureVertices.bound_requests`).
3. `borel_size_aleph1` and `positives_size_aleph1`: immediate corollaries.
4. `exists_cone_enumeration`: every `C_m ↾ B` admits a surjective
   `aleph1In V`-enumeration under `CHIn V`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta CapturePatterns
open TreePoset (ctbl ctbl_mem mem_ctbl)

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X U G m B : ZFSet.{u}}

/-- Helper: inject `A` into `C` from a definable total functional-in-reverse
relation `R ⊆ A × C`. -/
private theorem hasInj_of_rel {A C : ZFSet.{u}} (hA : A ∈ V) (hC : C ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (htot : ∀ a ∈ A, ∃ c ∈ C, R a c)
    (hinj : ∀ a₁ ∈ A, ∀ a₂ ∈ A, ∀ c ∈ C, R a₁ c → R a₂ c → a₁ = a₂) :
    HasInjectionIn V A C := by
  obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hA hC hR htot
  refine ⟨f, hfm, hff, fun a₁ ha₁ a₂ ha₂ c hc h1 h2 ↦ ?_⟩
  have he1 : c = apply f a₁ := (apply_eq_of_mem (isFunction_of_isFunc hff) h1).symm
  have he2 : c = apply f a₂ := (apply_eq_of_mem (isFunction_of_isFunc hff) h2).symm
  exact hinj a₁ ha₁ a₂ ha₂ c hc (he1 ▸ hfr a₁ ha₁) (he2 ▸ hfr a₂ ha₂)

/-- Well-foundedness of `∈` gives a minimal ordinal satisfying a predicate. -/
private theorem exists_min {P : ZFSet.{u} → Prop} {β₀ : ZFSet.{u}} (h₀ : P β₀) :
    ∃ β, P β ∧ ∀ γ ∈ β, ¬ P γ := by
  induction β₀ using ZFSet.inductionOn with
  | h β ih =>
    by_cases h : ∃ γ ∈ β, P γ
    · obtain ⟨γ, hγ, hPγ⟩ := h
      exact ih γ hγ hPγ
    · exact ⟨β, h₀, fun γ hγ hPγ ↦ h ⟨γ, hγ, hPγ⟩⟩

/-- Cardinality of a union indexed by an ordinal `α ⊆ aleph1In V` of sets of
size at most `ℵ₁`. -/
private theorem sUnion_size_aleph1 {α L : ZFSet.{u}}
    (hα : α ⊆ aleph1In V) (hαm : α ∈ V) (hαord : α.IsOrdinal) (hLm : L ∈ V)
    (hLfn : IsFunction L)
    (hLdom : ∀ β ∈ α, β ∈ dom L)
    (hLsize : ∀ β ∈ α, HasInjectionIn V (apply L β) (aleph1In V)) :
    HasInjectionIn V (ZFSet.sUnion (ran (restrict L α))) (aleph1In V) := by
  have hκ := aleph1In_mem (M := V)
  have hdom : HasInjectionIn V α (aleph1In V) := hasInjectionIn_of_subset hαm hα
  have hran : ZFSet.sUnion (ran (restrict L α)) ∈ V :=
    sUnion_mem (ran_mem (restrict_mem hLm hαm))
  obtain ⟨g, hgm, -, hgi⟩ := exists_selector_of_definable hαm
    (powersetIn_mem (prod_mem hran hκ))
    (P := fun β e ↦ ZFSet.IsFunc (apply L β) (aleph1In V) e ∧
      ∀ x₁ ∈ apply L β, ∀ x₂ ∈ apply L β, ∀ y ∈ aleph1In V,
        ZFSet.pair x₁ y ∈ e → ZFSet.pair x₂ y ∈ e → x₁ = x₂)
    (by zfdef [def_app, app_mem])
    (fun β hβ ↦ by
      obtain ⟨e, hem, hef, hei⟩ := hLsize β hβ
      refine ⟨e, (mem_powersetIn (prod_mem hran hκ)).mpr ⟨hem, ?_⟩, hef, hei⟩
      intro z hz
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
      have hp : ZFSet.pair β (apply L β) ∈ restrict L α :=
        pair_mem_restrict.mpr ⟨pair_apply_mem hLfn (hLdom β hβ), hβ⟩
      exact ZFSet.pair_mem_prod.mpr
        ⟨ZFSet.mem_sUnion.mpr ⟨apply L β, mem_ran.mpr ⟨β, hp⟩, hx⟩, hy⟩)
  have hP := size_product 1 hαm hκ hdom (hasInjectionIn_of_subset hκ fun _ h ↦ h)
  refine hasInjectionIn_trans hran (prod_mem hαm hκ) hκ ?_ hP
  refine hasInj_of_rel hran (prod_mem hαm hκ)
    (R := fun A p ↦ ∃ β ∈ α, ∃ ξ ∈ aleph1In V,
      p = ZFSet.pair β ξ ∧ ZFSet.pair A ξ ∈ apply g β ∧ ∀ γ ∈ β, A ∉ apply L γ)
    (by zfdef [def_app, app_mem]) ?_ ?_
  · intro A hA
    obtain ⟨S', hS', hAS'⟩ := ZFSet.mem_sUnion.mp hA
    obtain ⟨β₀, hβ₀⟩ := mem_ran.mp hS'
    obtain ⟨hp₀, hβ₀α⟩ := pair_mem_restrict.mp hβ₀
    have hAβ₀ : A ∈ apply L β₀ := apply_eq_of_mem hLfn hp₀ ▸ hAS'
    obtain ⟨β, ⟨hβα, hAβ⟩, hβmin⟩ :=
      exists_min (P := fun γ ↦ γ ∈ α ∧ A ∈ apply L γ) ⟨hβ₀α, hAβ₀⟩
    have hξ := apply_mem_codomain (hgi β hβα).1 hAβ
    exact ⟨ZFSet.pair β (apply (apply g β) A), ZFSet.pair_mem_prod.mpr ⟨hβα, hξ⟩,
      β, hβα, _, hξ, rfl, graph (hgi β hβα).1 hAβ,
      fun γ hγ hAγ ↦ hβmin γ hγ ⟨hαord.isTransitive β hβα hγ, hAγ⟩⟩
  · intro A₁ _ A₂ _ p _ h1 h2
    obtain ⟨β₁, hβ₁, ξ₁, hξ₁, rfl, hp₁, -⟩ := h1
    obtain ⟨β₂, _, ξ₂, _, heq, hp₂, -⟩ := h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hA₁ := (ZFSet.pair_mem_prod.mp ((hgi β₁ hβ₁).1.1 hp₁)).1
    have hA₂ := (ZFSet.pair_mem_prod.mp ((hgi β₁ hβ₁).1.1 hp₂)).1
    exact (hgi β₁ hβ₁).2 A₁ hA₁ A₂ hA₂ ξ₁ hξ₁ hp₁ hp₂

/-- Every one-coordinate cylinder is uniquely determined by `(i, j, k) ∈ m × ω × ω`,
so `cylinders V X m` is countable in `V`. -/
theorem cylinders_countable (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    IsCountableIn V (cylinders V X m) := by
  have hmv : m ∈ V := trans omega_mem hm
  have hD := prod_mem hmv (prod_mem omega_mem omega_mem)
  have hDc : IsCountableIn V (ZFSet.prod m (ZFSet.prod ZFSet.omega ZFSet.omega)) :=
    isCountableIn_prod hmv (prod_mem omega_mem omega_mem)
      (hasInjectionIn_of_subset hmv (isOrdinal_omega.isTransitive m hm))
      (isCountableIn_prod omega_mem omega_mem
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h)
        (hasInjectionIn_of_subset omega_mem fun _ h ↦ h))
  let R (A p : ZFSet.{u}) :=
    ∃ i ∈ m, ∃ j ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u},
      p = ZFSet.pair i (ZFSet.pair j k) ∧ Cylinder (tuples V X m) A i j k
  have hT := tuples_mem _ hx _ hmv
  have hR : Definable2 V R := by
    unfold R Cylinder
    zfdef [def_app, app_mem]
  have htot : ∀ A ∈ cylinders V X m,
      ∃ p ∈ ZFSet.prod m (ZFSet.prod ZFSet.omega ZFSet.omega), R A p := by
    intro A hA
    obtain ⟨-, -, i, hi, j, hj, k, hk, hc⟩ := (mem_cylinders hx hmv).mp hA
    exact ⟨ZFSet.pair i (ZFSet.pair j k),
      ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr ⟨hj, hk⟩⟩,
      i, hi, j, hj, k, hk, rfl, hc⟩
  have huniq : ∀ A ∈ cylinders V X m, ∀ A' ∈ cylinders V X m,
      ∀ p ∈ ZFSet.prod m (ZFSet.prod ZFSet.omega ZFSet.omega),
      R A p → R A' p → A = A' := by
    intro A hA A' hA' p _ h1 h2
    obtain ⟨-, hAs, -⟩ := (mem_cylinders hx hmv).mp hA
    obtain ⟨-, hA's, -⟩ := (mem_cylinders hx hmv).mp hA'
    obtain ⟨i₁, -, j₁, -, k₁, -, rfl, hc₁⟩ := h1
    obtain ⟨i₂, -, j₂, -, k₂, -, heq, hc₂⟩ := h2
    obtain ⟨rfl, heq'⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq'
    ext t
    exact ⟨fun ht ↦ (hc₂ t (hAs ht)).mpr ((hc₁ t (hAs ht)).mp ht),
      fun ht ↦ (hc₁ t (hA's ht)).mpr ((hc₂ t (hA's ht)).mp ht)⟩
  exact SouslinPair.countable_of_relation (cylinders_mem _ hx _ hmv) hD hDc hR htot huniq

/-- Definable characterization of `A = U \ C`. -/
private def IsDiff (U A C : ZFSet.{u}) : Prop :=
  ∀ x ∈ U, x ∈ A ↔ x ∉ C

/-- Definable characterization of `A = ZFSet.sUnion C`. -/
private def IsUnionOf (U A C : ZFSet.{u}) : Prop :=
  ∀ x ∈ U, x ∈ A ↔ ∃ D ∈ C, x ∈ D

private theorem isDiff_iff {A C : ZFSet.{u}} (hA : A ⊆ U) :
    IsDiff U A C ↔ A = U \ C := by
  constructor
  · intro h
    ext x
    rw [ZFSet.mem_sdiff]
    exact ⟨fun hx ↦ ⟨hA hx, (h x (hA hx)).mp hx⟩,
      fun ⟨hxU, hxC⟩ ↦ (h x hxU).mpr hxC⟩
  · rintro rfl x hxU
    simp [ZFSet.mem_sdiff, hxU]

private theorem isUnionOf_iff {A C : ZFSet.{u}} (hA : A ⊆ U) (hC : ∀ D ∈ C, D ⊆ U) :
    IsUnionOf U A C ↔ A = ZFSet.sUnion C := by
  constructor
  · intro h
    ext x
    rw [ZFSet.mem_sUnion]
    exact ⟨fun hx ↦ (h x (hA hx)).mp hx,
      fun ⟨D, hD, hxD⟩ ↦ (h x (hC D hD hxD)).mpr ⟨D, hD, hxD⟩⟩
  · rintro rfl x hxU
    simp [ZFSet.mem_sUnion]

/-- One step of the Borel hierarchy over `U`. -/
private def borelStep (V : Set ZFSet.{u}) [TransitiveModel V] (U S : ZFSet.{u}) : ZFSet.{u} :=
  S ∪ ZFSet.sep (fun A ↦ ∃ C ∈ S, IsDiff U A C) (powersetIn V U) ∪
    ZFSet.sep (fun A ↦ ∃ C ∈ ctbl V S, IsUnionOf U A C) (powersetIn V U)

private theorem borelStep_mem (hU : U ∈ V) {S : ZFSet.{u}} (hS : S ∈ V) :
    borelStep V U S ∈ V := by
  have hPU := powersetIn_mem hU
  have hct := ctbl_mem hS
  have h1 : ZFSet.sep (fun A ↦ ∃ C ∈ S, IsDiff U A C) (powersetIn V U) ∈ V :=
    sep_mem_of_definable (by unfold IsDiff; zfdef) hPU
  have h2 : ZFSet.sep (fun A ↦ ∃ C ∈ ctbl V S, IsUnionOf U A C) (powersetIn V U) ∈ V :=
    sep_mem_of_definable (by unfold IsUnionOf; zfdef) hPU
  exact union_mem (union_mem hS h1) h2

private theorem borelStep_sub_pow {S : ZFSet.{u}}
    (hS : S ⊆ powersetIn V U) : borelStep V U S ⊆ powersetIn V U := by
  intro A hA
  rcases ZFSet.mem_union.mp hA with h | h
  · rcases ZFSet.mem_union.mp h with h | h
    · exact hS h
    · exact ZFSet.sep_subset h
  · exact ZFSet.sep_subset h

private theorem borelStep_size (hCH : CHIn V) (hU : U ∈ V) {S : ZFSet.{u}}
    (hS : S ∈ V) (hSp : S ⊆ powersetIn V U) (hsize : HasInjectionIn V S (aleph1In V)) :
    HasInjectionIn V (borelStep V U S) (aleph1In V) := by
  have hκ := aleph1In_mem (M := V)
  have hcard := isCardinalIn_aleph1In (M := V)
  have hw := omega_subset_aleph1In (M := V)
  have hPU := powersetIn_mem hU
  let S₁ := ZFSet.sep (fun A ↦ ∃ C ∈ S, IsDiff U A C) (powersetIn V U)
  let S₂ := ZFSet.sep (fun A ↦ ∃ C ∈ ctbl V S, IsUnionOf U A C) (powersetIn V U)
  have hS₁m : S₁ ∈ V := sep_mem_of_definable (by unfold IsDiff; zfdef) hPU
  have hS₂m : S₂ ∈ V :=
    have hct := ctbl_mem hS
    sep_mem_of_definable (by unfold IsUnionOf; zfdef) hPU
  have hS₁ : HasInjectionIn V S₁ (aleph1In V) := by
    have hinj := hasInj_of_rel hS₁m hS (R := IsDiff U) (by unfold IsDiff; zfdef)
      (fun A hA ↦ (ZFSet.mem_sep.mp hA).2)
      (fun A₁ h₁ A₂ h₂ C _ hC₁ hC₂ ↦ by
        rw [(isDiff_iff ((mem_powersetIn hU).mp (ZFSet.sep_subset h₁)).2).mp hC₁,
          (isDiff_iff ((mem_powersetIn hU).mp (ZFSet.sep_subset h₂)).2).mp hC₂])
    exact hasInjectionIn_trans hS₁m hS hκ hinj hsize
  have hS₂ : HasInjectionIn V S₂ (aleph1In V) := by
    have hct := ctbl_mem hS
    have hinj := hasInj_of_rel hS₂m hct (R := IsUnionOf U) (by unfold IsUnionOf; zfdef)
      (fun A hA ↦ (ZFSet.mem_sep.mp hA).2)
      (fun A₁ h₁ A₂ h₂ C hC hC₁ hC₂ ↦ by
        have hCsub : ∀ D ∈ C, D ⊆ U := fun D hD ↦
          ((mem_powersetIn hU).mp (hSp (((mem_ctbl hS).mp hC).2.1 hD))).2
        rw [(isUnionOf_iff ((mem_powersetIn hU).mp (ZFSet.sep_subset h₁)).2 hCsub).mp hC₁,
          (isUnionOf_iff ((mem_powersetIn hU).mp (ZFSet.sep_subset h₂)).2 hCsub).mp hC₂])
    exact hasInjectionIn_trans hS₂m hct hκ hinj (size_countable_subsets 0 hCH hS hsize)
  have h12 : HasInjectionIn V (S ∪ S₁) (aleph1In V) :=
    hasInjectionIn_union_of_card hκ hcard hw hS hS₁m hsize hS₁
  exact hasInjectionIn_union_of_card hκ hcard hw (union_mem hS hS₁m) hS₂m h12 hS₂

/-- Auxiliary `ω₁`-recursion producing the Borel hierarchy sequence `L` over `(U, G)`. -/
private theorem exists_borel_levels (hU : U ∈ V) (hG : G ∈ V) (hGU : ∀ A ∈ G, A ⊆ U) :
    ∃ L ∈ V, ZFSet.IsFunc (aleph1In V) (powersetIn V (powersetIn V U)) L ∧
      ∀ α ∈ aleph1In V,
        apply L α = borelStep V U (G ∪ ZFSet.sUnion (ran (restrict L α))) := by
  have hκ := aleph1In_mem (M := V)
  have hPU := powersetIn_mem hU
  have hPP := powersetIn_mem hPU
  have hGsub : G ⊆ powersetIn V U := fun A hA ↦
    (mem_powersetIn hU).mpr ⟨trans hG hA, hGU A hA⟩
  let Prev (α f : ZFSet.{u}) : ZFSet.{u} := G ∪ ZFSet.sUnion (ran (restrict f α))
  let Step (α f y : ZFSet.{u}) : Prop :=
    ∀ A ∈ powersetIn V U, A ∈ y ↔
      (A ∈ G ∨ ∃ β ∈ α, ∃ S' ∈ V, ZFSet.pair β S' ∈ f ∧ A ∈ S') ∨
      (∃ C ∈ powersetIn V U,
        (C ∈ G ∨ ∃ β ∈ α, ∃ S' ∈ V, ZFSet.pair β S' ∈ f ∧ C ∈ S') ∧
        IsDiff U A C) ∨
      (∃ C ∈ ctbl V (powersetIn V U),
        (∀ D ∈ C, D ∈ G ∨
          ∃ β ∈ α, ∃ S' ∈ V, ZFSet.pair β S' ∈ f ∧ D ∈ S') ∧
        IsUnionOf U A C)
  have hStepDef : Definable3 V Step := by
    have hct := ctbl_mem hPU
    unfold Step IsDiff IsUnionOf
    zfdef
  have hP_iff {α f : ZFSet.{u}}
      (hfs : ∀ β S', ZFSet.pair β S' ∈ f → S' ∈ powersetIn V (powersetIn V U))
      (C : ZFSet.{u}) :
      C ∈ Prev α f ↔
        C ∈ G ∨ ∃ β ∈ α, ∃ S' ∈ V, ZFSet.pair β S' ∈ f ∧ C ∈ S' := by
    dsimp only [Prev]
    rw [ZFSet.mem_union, ZFSet.mem_sUnion]
    refine or_congr Iff.rfl ⟨fun ⟨S', hS', hCS'⟩ ↦ ?_,
      fun ⟨β, hβ, S', _, hp, hCS'⟩ ↦
        ⟨S', mem_ran.mpr ⟨β, pair_mem_restrict.mpr ⟨hp, hβ⟩⟩, hCS'⟩⟩
    obtain ⟨β, hβ⟩ := mem_ran.mp hS'
    obtain ⟨hp, hβα⟩ := pair_mem_restrict.mp hβ
    exact ⟨β, hβα, S', trans hPP (hfs β S' hp), hp, hCS'⟩
  have hStepTot : ∀ α ∈ aleph1In V, ∀ r ∈ V,
      ZFSet.IsFunc α (powersetIn V (powersetIn V U)) r →
      (∀ β ∈ α, Step β (restrict r β) (apply r β)) →
      ∃ y ∈ powersetIn V (powersetIn V U), Step α r y := by
    intro α hα r hrm hrf _
    have hαV := trans hκ hα
    have hfs : ∀ β S', ZFSet.pair β S' ∈ r → S' ∈ powersetIn V (powersetIn V U) :=
      fun _ _ hp ↦ (ZFSet.pair_mem_prod.mp (hrf.1 hp)).2
    have hS : Prev α r ∈ V := union_mem hG (sUnion_mem (ran_mem (restrict_mem hrm hαV)))
    have hSsub : Prev α r ⊆ powersetIn V U := by
      intro A hA
      rcases ZFSet.mem_union.mp hA with h | h
      · exact hGsub h
      · obtain ⟨S', hS', hAS'⟩ := ZFSet.mem_sUnion.mp h
        obtain ⟨β, hβ⟩ := mem_ran.mp hS'
        exact ((mem_powersetIn hPU).mp (hfs β S' (pair_mem_restrict.mp hβ).1)).2 hAS'
    refine ⟨borelStep V U (Prev α r),
      (mem_powersetIn hPU).mpr ⟨borelStep_mem hU hS, borelStep_sub_pow hSsub⟩, ?_⟩
    intro A hA
    unfold borelStep
    simp only [ZFSet.mem_union, ZFSet.mem_sep, hA, true_and]
    rw [or_assoc]
    have hiff := @hP_iff α r hfs
    refine or_congr (hiff A) (or_congr ?_ ?_)
    · exact ⟨fun ⟨C, hC, hd⟩ ↦ ⟨C, hSsub hC, (hiff C).mp hC, hd⟩,
        fun ⟨C, _, hC, hd⟩ ↦ ⟨C, (hiff C).mpr hC, hd⟩⟩
    · refine ⟨fun ⟨C, hC, hu⟩ ↦ ?_, fun ⟨C, hC, hall, hu⟩ ↦ ?_⟩
      · obtain ⟨hCm, hCs, hCc⟩ := (mem_ctbl hS).mp hC
        exact ⟨C, (mem_ctbl hPU).mpr ⟨hCm, fun D hD ↦ hSsub (hCs hD), hCc⟩,
          fun D hD ↦ (hiff D).mp (hCs hD), hu⟩
      · obtain ⟨hCm, -, hCc⟩ := (mem_ctbl hPU).mp hC
        exact ⟨C, (mem_ctbl hS).mpr ⟨hCm, fun D hD ↦ (hiff D).mpr (hall D hD), hCc⟩, hu⟩
  obtain ⟨L, hLfun, hLstep⟩ := exists_ord_seq_of_step hκ isOrdinal_aleph1In hPP
    ((mem_powersetIn hPU).mpr ⟨empty_mem _, ZFSet.empty_subset _⟩) hStepDef hStepTot
  obtain ⟨hLm, hLf⟩ := (mem_funsIn hκ hPP).mp hLfun
  refine ⟨L, hLm, hLf, fun α hα ↦ ?_⟩
  have hαV := trans hκ hα
  have hLαsub := ((mem_powersetIn hPU).mp (apply_mem_codomain hLf hα)).2
  have hrm := restrict_mem hLm hαV
  have hfs : ∀ β S', ZFSet.pair β S' ∈ restrict L α →
      S' ∈ powersetIn V (powersetIn V U) :=
    fun _ _ hp ↦ (ZFSet.pair_mem_prod.mp (hLf.1 (pair_mem_restrict.mp hp).1)).2
  have hSm : Prev α (restrict L α) ∈ V :=
    union_mem hG (sUnion_mem (ran_mem (restrict_mem hrm hαV)))
  have hSsub : Prev α (restrict L α) ⊆ powersetIn V U := by
    intro A hA
    rcases ZFSet.mem_union.mp hA with h | h
    · exact hGsub h
    · obtain ⟨S', hS', hAS'⟩ := ZFSet.mem_sUnion.mp h
      obtain ⟨β, hβ⟩ := mem_ran.mp hS'
      exact ((mem_powersetIn hPU).mp (hfs β S' (pair_mem_restrict.mp hβ).1)).2 hAS'
  have hiff := @hP_iff α (restrict L α) hfs
  have hres : restrict (restrict L α) α = restrict L α := by
    ext z
    rw [mem_restrict]
    exact ⟨And.left, fun h ↦ let ⟨_, β, hβ, y, heq⟩ := mem_restrict.mp h
      ⟨h, β, hβ, y, heq⟩⟩
  ext A
  by_cases hA : A ∈ powersetIn V U
  · rw [hLstep α hα A hA, borelStep]
    have hiff' : ∀ C, C ∈ G ∪ ZFSet.sUnion (ran (restrict L α)) ↔
        C ∈ G ∨ ∃ β ∈ α, ∃ S' ∈ V,
          ZFSet.pair β S' ∈ restrict L α ∧ C ∈ S' := by
      intro C
      simpa only [Prev, hres] using hiff C
    have hSsub' : G ∪ ZFSet.sUnion (ran (restrict L α)) ⊆ powersetIn V U := by
      simpa only [Prev, hres] using hSsub
    have hSm' : G ∪ ZFSet.sUnion (ran (restrict L α)) ∈ V := by
      simpa only [Prev, hres] using hSm
    have hmem : A ∈ G ∪ ZFSet.sUnion (ran (restrict L α)) ∨
        A ∈ ZFSet.sep (fun A ↦ ∃ C ∈ G ∪ ZFSet.sUnion (ran (restrict L α)), IsDiff U A C)
          (powersetIn V U) ∨
        A ∈ ZFSet.sep (fun A ↦ ∃ C ∈ ctbl V (G ∪ ZFSet.sUnion (ran (restrict L α))),
          IsUnionOf U A C) (powersetIn V U) ↔
        A ∈ G ∪ ZFSet.sUnion (ran (restrict L α)) ∪
          ZFSet.sep (fun A ↦ ∃ C ∈ G ∪ ZFSet.sUnion (ran (restrict L α)), IsDiff U A C)
            (powersetIn V U) ∪
          ZFSet.sep (fun A ↦ ∃ C ∈ ctbl V (G ∪ ZFSet.sUnion (ran (restrict L α))),
            IsUnionOf U A C) (powersetIn V U) := by
      simp only [ZFSet.mem_union]
      tauto
    refine Iff.trans ?_ hmem
    refine or_congr (hiff' A).symm (or_congr ?_ ?_)
    · rw [ZFSet.mem_sep, and_iff_right hA]
      exact ⟨fun ⟨C, _, hC, hd⟩ ↦ ⟨C, (hiff' C).mpr hC, hd⟩,
        fun ⟨C, hC, hd⟩ ↦ ⟨C, hSsub' hC, (hiff' C).mp hC, hd⟩⟩
    · rw [ZFSet.mem_sep, and_iff_right hA]
      refine ⟨fun ⟨C, hC, hall, hu⟩ ↦ ?_, fun ⟨C, hC, hu⟩ ↦ ?_⟩
      · obtain ⟨hCm, -, hCc⟩ := (mem_ctbl hPU).mp hC
        exact ⟨C, (mem_ctbl hSm').mpr
          ⟨hCm, fun D hD ↦ (hiff' D).mpr (hall D hD), hCc⟩, hu⟩
      · obtain ⟨hCm, hCs, hCc⟩ := (mem_ctbl hSm').mp hC
        exact ⟨C, (mem_ctbl hPU).mpr ⟨hCm, fun D hD ↦ hSsub' (hCs hD), hCc⟩,
          fun D hD ↦ (hiff' D).mp (hCs hD), hu⟩
  · exact ⟨fun h ↦ (hA (hLαsub h)).elim, fun h ↦ by
      have h' : A ∈ borelStep V U (Prev α (restrict L α)) := by
        simpa only [Prev, hres] using h
      exact (hA (borelStep_sub_pow hSsub h')).elim⟩

/-- Under `CHIn V`, the σ-algebra generated by any family `G` of size at most
`ℵ₁` has size at most `ℵ₁`. -/
theorem generated_size_aleph1 (hCH : CHIn V) (hU : U ∈ V) (hG : G ∈ V)
    (hGU : ∀ A ∈ G, A ⊆ U) (hsize : HasInjectionIn V G (aleph1In V)) :
    HasInjectionIn V (generated V U G) (aleph1In V) := by
  have hκ := aleph1In_mem (M := V)
  have hPU := powersetIn_mem hU
  have hGsub : G ⊆ powersetIn V U := fun A hA ↦
    (mem_powersetIn hU).mpr ⟨trans hG hA, hGU A hA⟩
  obtain ⟨L, hLm, hLf, hLval⟩ := exists_borel_levels hU hG hGU
  have hLsub (α) (hα : α ∈ aleph1In V) : apply L α ⊆ powersetIn V U :=
    ((mem_powersetIn hPU).mp (apply_mem_codomain hLf hα)).2
  let Bset := ZFSet.sUnion (ran L)
  have hBm : Bset ∈ V := sUnion_mem (ran_mem hLm)
  have hBsub : Bset ⊆ powersetIn V U := by
    intro A hA
    obtain ⟨S', hS', hAS'⟩ := ZFSet.mem_sUnion.mp hA
    obtain ⟨α, hα⟩ := mem_ran.mp hS'
    exact hLsub α (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1
      ((apply_eq_of_mem (isFunction_of_isFunc hLf) hα) ▸ hAS')
  have hGB : G ⊆ Bset := by
    intro A hA
    have h0 := omega_subset_aleph1In (M := V) ZFSet.omega_zero
    refine ZFSet.mem_sUnion.mpr ⟨apply L ∅, mem_ran.mpr ⟨∅, graph hLf h0⟩, ?_⟩
    rw [hLval ∅ h0]
    exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl hA)))))
  have hBclosed : SigmaClosed V U Bset := by
    refine ⟨fun A hA ↦ ((mem_powersetIn hU).mp (hBsub hA)).2, ?_, ?_⟩
    · intro A hA
      obtain ⟨S', hS', hAS'⟩ := ZFSet.mem_sUnion.mp hA
      obtain ⟨α, hα⟩ := mem_ran.mp hS'
      have hαk := (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1
      have hS'eq := apply_eq_of_mem (isFunction_of_isFunc hLf) hα
      have hnext : insert α α ∈ aleph1In V := isLimitOrdinal_aleph1In.2.2 α hαk
      have hAprev : A ∈ G ∪ ZFSet.sUnion (ran (restrict L (insert α α))) :=
        ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨apply L α,
          mem_ran.mpr ⟨α, pair_mem_restrict.mpr ⟨graph hLf hαk, ZFSet.mem_insert α α⟩⟩,
          hS'eq ▸ hAS'⟩))
      refine ZFSet.mem_sUnion.mpr ⟨apply L (insert α α),
        mem_ran.mpr ⟨insert α α, graph hLf hnext⟩, ?_⟩
      rw [hLval (insert α α) hnext]
      have hsd : U \ A ⊆ U := fun _ h ↦ (ZFSet.mem_sdiff.mp h).1
      exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hU).mpr ⟨sdiff_mem hU (trans hBm hA), hsd⟩,
          A, hAprev, (isDiff_iff hsd).mpr rfl⟩))))
    · intro C hCm hCB hCc
      have hR : Definable2 V (fun A α ↦ α ∈ aleph1In V ∧ A ∈ apply L α) := by
        zfdef [def_app, app_mem]
      obtain ⟨β, hβ, hbound⟩ := CaptureVertices.bound_requests hCm hCc hR fun A hA ↦ by
        obtain ⟨S', hS', hAS'⟩ := ZFSet.mem_sUnion.mp (hCB hA)
        obtain ⟨α, hα⟩ := mem_ran.mp hS'
        have hαk := (ZFSet.pair_mem_prod.mp (hLf.1 hα)).1
        exact ⟨α, hαk, hαk, apply_eq_of_mem (isFunction_of_isFunc hLf) hα ▸ hAS'⟩
      have hCsub : C ⊆ G ∪ ZFSet.sUnion (ran (restrict L β)) := by
        intro A hA
        obtain ⟨α, hαβ, -, hAα⟩ := hbound A hA
        exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sUnion.mpr ⟨apply L α,
          mem_ran.mpr ⟨α, pair_mem_restrict.mpr
            ⟨graph hLf (isOrdinal_aleph1In.isTransitive β hβ hαβ), hαβ⟩⟩, hAα⟩))
      have hSβm : G ∪ ZFSet.sUnion (ran (restrict L β)) ∈ V :=
        union_mem hG (sUnion_mem (ran_mem (restrict_mem hLm (trans hκ hβ))))
      have hCU : ∀ D ∈ C, D ⊆ U := fun D hD ↦ ((mem_powersetIn hU).mp (hBsub (hCB hD))).2
      have hUs : ZFSet.sUnion C ⊆ U := fun _ hx ↦
        let ⟨D, hD, hxD⟩ := ZFSet.mem_sUnion.mp hx; hCU D hD hxD
      refine ZFSet.mem_sUnion.mpr ⟨apply L β, mem_ran.mpr ⟨β, graph hLf hβ⟩, ?_⟩
      rw [hLval β hβ]
      exact ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨(mem_powersetIn hU).mpr ⟨sUnion_mem hCm, hUs⟩,
          C, (mem_ctbl hSβm).mpr ⟨hCm, hCsub, hCc⟩, (isUnionOf_iff hUs hCU).mpr rfl⟩))
  have hLsize : ∀ α ∈ aleph1In V, HasInjectionIn V (apply L α) (aleph1In V) := by
    intro α
    induction α using ZFSet.inductionOn with
    | h α ih =>
      intro hα
      have hαV := trans hκ hα
      have hprev_sub : G ∪ ZFSet.sUnion (ran (restrict L α)) ⊆ powersetIn V U := by
        intro A hA
        rcases ZFSet.mem_union.mp hA with h | h
        · exact hGsub h
        · obtain ⟨S', hS', hAS'⟩ := ZFSet.mem_sUnion.mp h
          obtain ⟨β, hβ⟩ := mem_ran.mp hS'
          exact ((mem_powersetIn hPU).mp
            (ZFSet.pair_mem_prod.mp (hLf.1 (pair_mem_restrict.mp hβ).1)).2).2 hAS'
      have hran_size := sUnion_size_aleph1 (isOrdinal_aleph1In.isTransitive α hα) hαV
        (isOrdinal_aleph1In.mem hα) hLm (isFunction_of_isFunc hLf)
        (fun β hβ ↦ (dom_eq_of_isFunc hLf).symm ▸ isOrdinal_aleph1In.isTransitive α hα hβ)
        (fun β hβ ↦ ih β hβ (isOrdinal_aleph1In.isTransitive α hα hβ))
      have hran_m := sUnion_mem (ran_mem (restrict_mem hLm hαV))
      have hUsize := hasInjectionIn_union_of_card hκ (isCardinalIn_aleph1In (M := V))
        (omega_subset_aleph1In (M := V)) hG hran_m hsize hran_size
      rw [hLval α hα]
      exact borelStep_size hCH hU (union_mem hG hran_m) hprev_sub hUsize
  have hBsize : HasInjectionIn V Bset (aleph1In V) := by
    have hresL : restrict L (aleph1In V) = L := by
      ext z; rw [mem_restrict]
      exact ⟨And.left, fun h ↦ let ⟨β, hβ, y, _, heq⟩ := ZFSet.mem_prod.mp (hLf.1 h)
        ⟨h, β, hβ, y, heq⟩⟩
    have hEq : Bset = ZFSet.sUnion (ran (restrict L (aleph1In V))) := by rw [hresL]
    rw [hEq]
    exact sUnion_size_aleph1 (fun _ h ↦ h) hκ isOrdinal_aleph1In hLm
      (isFunction_of_isFunc hLf) (fun β hβ ↦ (dom_eq_of_isFunc hLf).symm ▸ hβ) hLsize
  exact hasInjectionIn_trans (generated_mem _ hU _ hG) hBm hκ
    (hasInjectionIn_of_subset (generated_mem _ hU _ hG)
      (fun A hA ↦ ((mem_generated hU).mp hA).2.2 Bset hBm hBclosed hGB)) hBsize

/-- Under `CHIn V`, the Borel σ-algebra `borel V X m` has size at most `ℵ₁`
for every `X ∈ V` and finite arity `m ∈ ω`. -/
theorem borel_size_aleph1 (hCH : CHIn V) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    HasInjectionIn V (borel V X m) (aleph1In V) := by
  have hmv : m ∈ V := trans omega_mem hm
  have hU := tuples_mem _ hx _ hmv
  have hG := cylinders_mem _ hx _ hmv
  have hc := hasInjectionIn_trans hG omega_mem aleph1In_mem
    (cylinders_countable hx hm) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  exact generated_size_aleph1 hCH hU hG
    (fun A hA ↦ ((mem_cylinders hx hmv).mp hA).2.1) hc

/-- Under `CHIn V`, the set of positive Borel traces `positives V X m` has size
at most `ℵ₁`. -/
theorem positives_size_aleph1 (hCH : CHIn V) (hx : X ∈ V) (hm : m ∈ ZFSet.omega) :
    HasInjectionIn V (positives V X m) (aleph1In V) :=
  hasInjectionIn_trans (positives_mem hx (trans omega_mem hm))
    (borel_mem _ hx _ (trans omega_mem hm)) aleph1In_mem
    (hasInjectionIn_of_subset (positives_mem hx (trans omega_mem hm)) ZFSet.sep_subset)
    (borel_size_aleph1 hCH hx hm)

/-- Under `CHIn V`, every Case 2 cone `restrictBelow hx (trans omega_mem hm) hB`
admits a surjective `aleph1In V`-enumeration in `V`. -/
theorem exists_cone_enumeration (hCH : CHIn V) (hx : X ∈ V) (hm : m ∈ ZFSet.omega)
    (hB : B ∈ positives V X m) :
    ∃ e ∈ V, ZFSet.IsFunc (aleph1In V) (restrictBelow hx (trans omega_mem hm) hB).P e ∧
      ∀ A ∈ (restrictBelow hx (trans omega_mem hm) hB).P,
        ∃ ξ ∈ aleph1In V, apply e ξ = A :=
  exists_borel_enumeration hx (trans omega_mem hm) hB (positives_size_aleph1 hCH hx hm)

end TopologyByExample.Forcing.CaptureBorelStep
