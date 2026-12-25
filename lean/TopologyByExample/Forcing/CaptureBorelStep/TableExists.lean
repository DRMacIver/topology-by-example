/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.BuildTable
public import TopologyByExample.Forcing.Constructible.Axioms

/-!
# Existence of complete `BorelTable`s from guide families

We prove:

1. `interClosure`: given any ground set `Pool₀ ⊆ checkPool M P D` of size
   at most `ℵ₁`, construct an `ℵ₁`-sized ground set `Pool ⊆ checkPool M P D`
   containing `Pool₀` and closed under `interName P D`, preserving any
   property closed under binary intersections (in particular `val G a ∈ val G F`).
2. `exists_borel_table_of_guides`: given a `BorelConeName P X l B` (with
   `∅ ∈ l` and `X ⊆ ω^ω` over a ccc prefix `P` of size `≤ ℵ₁` under `CHIn`)
   and any `aleph1In M.carrier`-indexed ground family `g` of `P`-names forced
   to be `BorelFilter`s covering `(cone.poset hg).P` in every generic
   extension, construct a complete `BorelTable P X l B T` whose guide `n`
   realizes exactly `val G (apply g n)`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta
open CaptureIteration CapturePatterns CaptureFormula TreePoset
open RandomGuess (checks checks_mem mem_checks)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
  {X l B D F g Pool₀ e a₀ : ZFSet.{u}}

/-- Helper: `zfNat m ∈ zfNat n` whenever `m < n`. -/
private theorem zfNat_mem_zfNat {m n : ℕ} (h : m < n) :
    zfNat.{u} m ∈ zfNat.{u} n := by
  induction n with
  | zero => exact (Nat.not_lt_zero m h).elim
  | succ n ih =>
    rcases Nat.lt_succ_iff_lt_or_eq.mp h with hlt | rfl
    · exact ZFSet.mem_insert_of_mem _ (ih hlt)
    · exact ZFSet.mem_insert _ _

/-- Helper: `zfNat m ∈ zfNat n → m < n`. -/
private theorem mem_zfNat_iff {m n : ℕ} :
    zfNat.{u} m ∈ zfNat.{u} n ↔ m < n := by
  constructor
  · intro h
    induction n with
    | zero => exact (ZFSet.notMem_empty _ h).elim
    | succ n ih =>
      rcases ZFSet.mem_insert_iff.mp h with heq | hmem
      · rw [zfNat_injective heq]; exact Nat.lt_succ_self n
      · exact Nat.lt_succ_of_lt (ih hmem)
  · exact zfNat_mem_zfNat

/-- Helper: extensional definability of a binary operation inside `V`. -/
private theorem definable_op₂ {V : Set ZFSet.{u}} [TransitiveModel V]
    (op : ZFSet.{u} → ZFSet.{u} → ZFSet.{u})
    (hmem : ∀ a ∈ V, ∀ b ∈ V, op a b ∈ V)
    (h : Definable3 V fun z a b ↦ z ∈ op a b) :
    Definable3 V fun y a b ↦ y = op a b := by
  have hd : Definable3 V fun y a b ↦ ∀ z ∈ V, z ∈ y ↔ z ∈ op a b := by zfdef [h]
  refine hd.of_iff fun ρ hρ ↦ ?_
  constructor
  · intro hiff
    refine ZFSet.ext fun z ↦ ⟨fun hzy ↦ ?_, fun hzo ↦ ?_⟩
    · exact (hiff z (TransitiveModel.trans (hρ 0) hzy)).mp hzy
    · exact (hiff z (TransitiveModel.trans (hmem (ρ 1) (hρ 1) (ρ 2) (hρ 2)) hzo)).mpr hzo
  · intro heq z _
    rw [show ρ 0 = op (ρ 1) (ρ 2) from heq]

/-- Helper: `aleph1In V × aleph1In V` injects into `aleph1In V`. -/
private theorem size_aleph1_prod {V : Set ZFSet.{u}} [TransitiveModel V] :
    HasInjectionIn V (ZFSet.prod (aleph1In V) (aleph1In V)) (aleph1In V) := by
  have ha := aleph1In_mem (M := V)
  exact size_product 1 ha ha (hasInjectionIn_of_subset ha fun _ h ↦ h)
    (hasInjectionIn_of_subset ha fun _ h ↦ h)

/-- Helper: `ω × aleph1In V` injects into `aleph1In V`. -/
private theorem size_omega_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] :
    HasInjectionIn V (ZFSet.prod ZFSet.omega.{u} (aleph1In V)) (aleph1In V) :=
  size_product 1 omega_mem aleph1In_mem
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    (hasInjectionIn_of_subset aleph1In_mem fun _ h ↦ h)

/-- Helper: `A ∪ B` has size `≤ ℵ₁` when `A` and `B` do. -/
private theorem size_union_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V]
    {A B : ZFSet.{u}} (hA : A ∈ V) (hB : B ∈ V)
    (hsA : HasInjectionIn V A (aleph1In V))
    (hsB : HasInjectionIn V B (aleph1In V)) :
    HasInjectionIn V (A ∪ B) (aleph1In V) := by
  have h2m : ZFSet.omega.{u} ∈ V := omega_mem
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  have h01 : zfNat.{u} 0 ≠ zfNat 1 := by intro h; have := zfNat_injective h; omega
  obtain ⟨fA, hfAm, hfAf, hfAi⟩ := hsA
  obtain ⟨fB, hfBm, hfBf, hfBi⟩ := hsB
  let R (x p : ZFSet.{u}) :=
    (x ∈ A ∧ p = ZFSet.pair (zfNat 0) (apply fA x)) ∨
    (x ∉ A ∧ x ∈ B ∧ p = ZFSet.pair (zfNat 1) (apply fB x))
  have hR : Definable2 V R := by
    have h0m : zfNat.{u} 0 ∈ V := TransitiveModel.trans h2m h0w
    have h1m : zfNat.{u} 1 ∈ V := TransitiveModel.trans h2m h1w
    unfold R; zfdef [def_app, app_mem]
  have hcod : ZFSet.prod ZFSet.omega.{u} (aleph1In V) ∈ V := prod_mem h2m aleph1In_mem
  obtain ⟨e, hem, hef, her⟩ := exists_selector_of_definable (union_mem hA hB) hcod hR
    fun x hx ↦ by
      by_cases h : x ∈ A
      · exact ⟨ZFSet.pair (zfNat 0) (apply fA x),
          ZFSet.pair_mem_prod.mpr ⟨h0w, apply_mem_codomain hfAf h⟩, .inl ⟨h, rfl⟩⟩
      · have hxB : x ∈ B := (ZFSet.mem_union.mp hx).resolve_left h
        exact ⟨ZFSet.pair (zfNat 1) (apply fB x),
          ZFSet.pair_mem_prod.mpr ⟨h1w, apply_mem_codomain hfBf hxB⟩, .inr ⟨h, hxB, rfl⟩⟩
  refine hasInjectionIn_trans (union_mem hA hB) hcod aleph1In_mem ⟨e, hem, hef, ?_⟩
    size_omega_aleph1
  intro x₁ hx₁ x₂ hx₂ p _ h1 h2
  have e1 := apply_eq_of_mem (isFunction_of_isFunc hef) h1
  have e2 := apply_eq_of_mem (isFunction_of_isFunc hef) h2
  rcases her x₁ hx₁ with ⟨h1A, r1⟩ | ⟨h1n, h1B, r1⟩ <;>
  rcases her x₂ hx₂ with ⟨h2A, r2⟩ | ⟨h2n, h2B, r2⟩
  · have hfa := (ZFSet.pair_inj.mp (r1.symm.trans (e1.trans (e2.symm.trans r2)))).2
    exact hfAi x₁ h1A x₂ h2A (apply fA x₁) (apply_mem_codomain hfAf h1A)
      (graph hfAf h1A) (hfa ▸ graph hfAf h2A)
  · exact (h01 (ZFSet.pair_inj.mp (r1.symm.trans (e1.trans (e2.symm.trans r2)))).1).elim
  · exact (h01 (ZFSet.pair_inj.mp (r2.symm.trans (e2.trans (e1.symm.trans r1)))).1).elim
  · have hfb := (ZFSet.pair_inj.mp (r1.symm.trans (e1.trans (e2.symm.trans r2)))).2
    exact hfBi x₁ h1B x₂ h2B (apply fB x₁) (apply_mem_codomain hfBf h1B)
      (graph hfBf h1B) (hfb ▸ graph hfBf h2B)

/-- Helper: a singleton `{a}` injects into `aleph1In V`. -/
private theorem size_singleton_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V]
    {a : ZFSet.{u}} (ha : a ∈ V) :
    HasInjectionIn V {a} (aleph1In V) := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In V :=
    omega_subset_aleph1In (M := V) ZFSet.omega_zero
  let f : ZFSet.{u} := {ZFSet.pair a ∅}
  have hf : f ∈ V := singleton_mem (pair_mem ha (empty_mem V))
  refine ⟨f, hf, ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩, fun x₁ hx₁ x₂ hx₂ _ _ _ _ ↦ ?_⟩
  · rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, h0⟩
  · rw [ZFSet.mem_singleton.mp hx]
    exact ⟨∅, ZFSet.mem_singleton.mpr rfl, fun y hy ↦ (ZFSet.pair_inj.mp
      (ZFSet.mem_singleton.mp hy)).2⟩
  · rw [ZFSet.mem_singleton.mp hx₁, ZFSet.mem_singleton.mp hx₂]

/-- Definability of `c = interName P D a b`. -/
private theorem def_interName (hD : D ∈ M.carrier) :
    Definable3 M.carrier (fun c a b ↦ c = interName P D a b) := by
  have hPm := P.P_mem
  have hck : Definable2 M.carrier (fun y t ↦ y = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  refine definable_op₂ (interName P D)
    (fun a ha b hb ↦ TransitiveModel.trans (checkPool_mem hD)
      (interName_mem_checkPool hD ha hb)) ?_
  have h : Definable3 M.carrier (fun z a b ↦
      z ∈ ZFSet.prod (checks ∅ D) P.P ∧ ∃ t ∈ D, ∃ p ∈ P.P,
        z = ZFSet.pair (check ∅ t) p ∧
        (∃ q ∈ P.P, P.Le p q ∧ ZFSet.pair (check ∅ t) q ∈ a) ∧
        (∃ r ∈ P.P, P.Le p r ∧ ZFSet.pair (check ∅ t) r ∈ b)) := by
    have hpr := prod_mem (checks_mem (empty_mem M.carrier) hD) hPm
    zfdef [hck, hcm, CapturePatterns.le_def P]
  exact h.of_iff fun _ _ ↦ by
    change (_ ∈ _ ∧ _) ↔ _ ∈ interName P D _ _
    rw [interName, ZFSet.mem_sep]

/-- The alphabet `aleph1In V × aleph1In V` used to encode finite
`interName`-derivation programs. -/
def progAlpha (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.prod (aleph1In V) (aleph1In V)

/-- The space `finSeqs (aleph1In V × aleph1In V)` of finite derivation
programs. -/
def progSpace (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  finSeqs (progAlpha V)

/-- `progSpace V` belongs to `V`. -/
theorem progSpace_mem {V : Set ZFSet.{u}} [TransitiveModel V] :
    progSpace V ∈ V :=
  finSeqs_mem_of_mem (prod_mem aleph1In_mem aleph1In_mem)

/-- `progSpace V` injects into `aleph1In V`. -/
theorem progSpace_size {V : Set ZFSet.{u}} [TransitiveModel V] :
    HasInjectionIn V (progSpace V) (aleph1In V) := by
  have hκ := aleph1In_mem (M := V)
  have hα := prod_mem hκ hκ
  exact hasInjectionIn_trans progSpace_mem (finSeqs_mem_of_mem hκ) hκ
    (hasInjectionIn_finSeqs_map hα hκ size_aleph1_prod)
    (hasInjectionIn_finSeqs_card hκ isCardinalIn_aleph1In omega_subset_aleph1In
      (finSeqs_mem_of_mem hκ))

/-- The empty program belongs to `progSpace V`. -/
private theorem empty_mem_progSpace {V : Set ZFSet.{u}} [TransitiveModel V] :
    (∅ : ZFSet.{u}) ∈ progSpace V :=
  mem_finSeqs.mpr ⟨∅, ZFSet.omega_zero,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
      fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩

/-- Every `progSpace V` admits a surjection from `aleph1In V`. -/
private theorem exists_progSpace_surj {V : Set ZFSet.{u}} [TransitiveModel V] :
    ∃ surj ∈ V, ZFSet.IsFunc (aleph1In V) (progSpace V) surj ∧
      ∀ prog ∈ progSpace V, ∃ ξ ∈ aleph1In V, apply surj ξ = prog := by
  have hκ := aleph1In_mem (M := V)
  have hP := progSpace_mem (V := V)
  obtain ⟨inj, hjm, hjf, hji⟩ := progSpace_size (V := V)
  let R (ξ prog : ZFSet.{u}) :=
    (∃ q ∈ progSpace V, ZFSet.pair q ξ ∈ inj ∧ prog = q) ∨
    ((∀ q ∈ progSpace V, ZFSet.pair q ξ ∉ inj) ∧ prog = ∅)
  have hR : Definable2 V R := by unfold R; zfdef
  obtain ⟨surj, hsm, hsf, hsr⟩ := exists_selector_of_definable hκ hP hR fun ξ _ ↦ by
    by_cases h : ∃ q ∈ progSpace V, ZFSet.pair q ξ ∈ inj
    · obtain ⟨q, hq, hqj⟩ := h
      exact ⟨q, hq, .inl ⟨q, hq, hqj, rfl⟩⟩
    · push Not at h
      exact ⟨∅, empty_mem_progSpace, .inr ⟨h, rfl⟩⟩
  refine ⟨surj, hsm, hsf, fun prog hp ↦ ?_⟩
  let ξ := apply inj prog
  have hξ : ξ ∈ aleph1In V := apply_mem_codomain hjf hp
  have h2 : ZFSet.pair prog ξ ∈ inj := graph hjf hp
  refine ⟨ξ, hξ, ?_⟩
  rcases hsr ξ hξ with ⟨q, hq, hqj, heq⟩ | ⟨hnone, -⟩
  · exact heq.trans (hji q hq prog hp ξ hξ hqj h2)
  · exact (hnone prog hp h2).elim

/-- A finite sequence `s` is a valid `interName`-derivation from `(Pool₀, e)`
encoded by program `prog`. -/
def ValidDeriv (P : ForcingPoset M.carrier) (D Pool₀ e prog s : ZFSet.{u}) : Prop :=
  dom s ∈ ZFSet.omega.{u} ∧ dom s ≠ ∅ ∧ dom s = dom prog ∧
  ∀ i ∈ dom s,
    (∃ ξ ∈ aleph1In M.carrier, apply prog i = ZFSet.pair ∅ ξ ∧
      ∃ a ∈ Pool₀, ZFSet.pair a ξ ∈ e ∧ apply s i = a) ∨
    (∃ j ∈ i, ∃ k ∈ i, apply prog i = ZFSet.pair (insert j j) k ∧
      apply s i = interName P D (apply s j) (apply s k))

/-- Helper: definability of `y = insert x x`. -/
private theorem def_succ_eq {V : Set ZFSet.{u}} [TransitiveModel V] :
    Definable2 V fun y x ↦ y = insert x x := by
  refine CaptureTraces.definable_op₁ (fun x ↦ insert x x)
    (fun _ hx ↦ insert_mem hx hx) ?_
  have h : Definable2 V fun z x ↦ z ∈ x ∨ z = x := by zfdef
  exact h.of_iff fun _ _ ↦ by
    change _ ∈ _ ∨ _ = _ ↔ _ ∈ insert _ _
    rw [ZFSet.mem_insert_iff, or_comm]

/-- Definability of `ValidDeriv` bundled in `pe = ZFSet.pair Pool₀ e`. -/
private theorem def_validDeriv_pair (hD : D ∈ M.carrier) :
    Definable3 M.carrier fun pe prog s ↦
      ∃ Pool₀ ∈ M.carrier, ∃ e ∈ M.carrier,
        pe = ZFSet.pair Pool₀ e ∧ ValidDeriv P D Pool₀ e prog s := by
  have hω := omega_mem (M := M.carrier)
  have hκ := aleph1In_mem (M := M.carrier)
  have h0m := empty_mem M.carrier
  have hd_inter := def_interName (P := P) hD
  have hdom : ∀ x ∈ M.carrier, dom x ∈ M.carrier := fun _ hx ↦ dom_mem hx
  have hins_m : ∀ x ∈ M.carrier, insert x x ∈ M.carrier := fun _ hx ↦ insert_mem hx hx
  have hdef_ins := def_succ_eq (V := M.carrier)
  unfold ValidDeriv
  zfdef [def_dom, def_app, app_mem, hdom, hd_inter, hdef_ins, hins_m]

/-- Helper: injectivity of `x ↦ insert x x` on `ω`. -/
private theorem succ_inj_omega {j₁ j₂ : ZFSet.{u}}
    (hj₁ : j₁ ∈ ZFSet.omega.{u}) (hj₂ : j₂ ∈ ZFSet.omega.{u})
    (h : insert j₁ j₁ = insert j₂ j₂) : j₁ = j₂ := by
  obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp hj₁
  obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp hj₂
  have h12 : zfNat.{u} (n₁ + 1) = zfNat (n₂ + 1) := h
  exact congrArg zfNat (Nat.succ.inj (zfNat_injective h12))

/-- A program `prog` uniquely determines its derivation sequence `s`. -/
private theorem validDeriv_unique
    (he_inj : ∀ a₁ ∈ Pool₀, ∀ a₂ ∈ Pool₀, ∀ ξ ∈ aleph1In M.carrier,
      ZFSet.pair a₁ ξ ∈ e → ZFSet.pair a₂ ξ ∈ e → a₁ = a₂)
    {prog s₁ s₂ : ZFSet.{u}}
    (hs₁ : s₁ ∈ finSeqs (checkPool M P D)) (hs₂ : s₂ ∈ finSeqs (checkPool M P D))
    (h₁ : ValidDeriv P D Pool₀ e prog s₁)
    (h₂ : ValidDeriv P D Pool₀ e prog s₂) : s₁ = s₂ := by
  obtain ⟨hdom_w, -, hdeq₁, hstep₁⟩ := h₁
  obtain ⟨-, -, hdeq₂, hstep₂⟩ := h₂
  have hdeq : dom s₁ = dom s₂ := hdeq₁.trans hdeq₂.symm
  obtain ⟨n, hn⟩ := mem_omega_iff.mp hdom_w
  have hval : ∀ m : ℕ, m < n → apply s₁ (zfNat m) = apply s₂ (zfNat m) := by
    intro m
    induction m using Nat.strongRecOn with
    | ind m ih =>
      intro hmn
      have hm_d₁ : zfNat m ∈ dom s₁ := hn ▸ zfNat_mem_zfNat hmn
      have hm_d₂ : zfNat m ∈ dom s₂ := hdeq ▸ hm_d₁
      have hm_w : zfNat m ∈ ZFSet.omega.{u} := zfNat_mem_omega m
      rcases hstep₁ _ hm_d₁ with
        ⟨ξ₁, hξ₁, hp₁, a₁, ha₁, hpe₁, hs₁a⟩ | ⟨j₁, hj₁, k₁, hk₁, hp₁, hs₁i⟩ <;>
      rcases hstep₂ _ hm_d₂ with
        ⟨ξ₂, hξ₂, hp₂, a₂, ha₂, hpe₂, hs₂a⟩ | ⟨j₂, hj₂, k₂, hk₂, hp₂, hs₂i⟩
      · have hξ : ξ₁ = ξ₂ := (ZFSet.pair_inj.mp (hp₁.symm.trans hp₂)).2
        subst hξ
        rw [hs₁a, hs₂a]
        exact he_inj a₁ ha₁ a₂ ha₂ ξ₁ hξ₁ hpe₁ hpe₂
      · exfalso
        have h0 := (ZFSet.pair_inj.mp (hp₁.symm.trans hp₂)).1
        exact ZFSet.notMem_empty j₂ (h0 ▸ ZFSet.mem_insert j₂ j₂)
      · exfalso
        have h0 := (ZFSet.pair_inj.mp (hp₂.symm.trans hp₁)).1
        exact ZFSet.notMem_empty j₁ (h0 ▸ ZFSet.mem_insert j₁ j₁)
      · obtain ⟨hjj, hkk⟩ := ZFSet.pair_inj.mp (hp₁.symm.trans hp₂)
        have hj₁w : j₁ ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hm_w hj₁
        have hj₂w : j₂ ∈ ZFSet.omega.{u} := isOrdinal_omega.isTransitive _ hm_w hj₂
        have hj_eq : j₁ = j₂ := succ_inj_omega hj₁w hj₂w hjj
        subst hj_eq
        subst hkk
        obtain ⟨mj, rfl⟩ := mem_omega_iff.mp hj₁w
        obtain ⟨mk, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hm_w hk₁)
        have hjm : mj < m := mem_zfNat_iff.mp hj₁
        have hkm : mk < m := mem_zfNat_iff.mp hk₁
        rw [hs₁i, hs₂i, ih mj hjm (hjm.trans hmn), ih mk hkm (hkm.trans hmn)]
  obtain ⟨_, _, hf₁⟩ := mem_finSeqs.mp hs₁
  obtain ⟨_, _, hf₂⟩ := mem_finSeqs.mp hs₂
  have hfn₁ : IsFunction s₁ := isFunction_of_isFunc hf₁
  have hfn₂ : IsFunction s₂ := isFunction_of_isFunc hf₂
  exact ZFSet.ext fun z ↦ by
    constructor
    · intro hz
      obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf₁.1 hz)
      have hid : i ∈ dom s₁ := (dom_eq_of_isFunc hf₁).symm ▸ hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hdom_w hid)
      have hmn : m < n := mem_zfNat_iff.mp (by rw [← hn]; exact hid)
      have hy : y = apply s₁ (zfNat m) := (apply_eq_of_mem hfn₁ hz).symm
      rw [hy, hval m hmn]
      exact graph hf₂ (by rw [← dom_eq_of_isFunc hf₂, ← hdeq]; exact hid)
    · intro hz
      obtain ⟨i, hi, y, -, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 hz)
      have hid : i ∈ dom s₂ := (dom_eq_of_isFunc hf₂).symm ▸ hi
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (hdeq ▸ hdom_w) hid)
      have hmn : m < n := mem_zfNat_iff.mp (by rw [← hn, hdeq]; exact hid)
      have hy : y = apply s₂ (zfNat m) := (apply_eq_of_mem hfn₂ hz).symm
      rw [hy, ← hval m hmn]
      exact graph hf₁ (by rw [← dom_eq_of_isFunc hf₁, hdeq]; exact hid)

/-- Every value produced by a valid derivation satisfies any predicate `Q`
holding on `Pool₀` and closed under `interName P D` on `checkPool M P D`. -/
private theorem validDeriv_preserves
    {prog s : ZFSet.{u}}
    (hs : s ∈ finSeqs (checkPool M P D))
    (hvalid : ValidDeriv P D Pool₀ e prog s)
    (Q : ZFSet.{u} → Prop)
    (h0Q : ∀ a ∈ Pool₀, Q a)
    (hQint : ∀ a ∈ checkPool M P D, ∀ b ∈ checkPool M P D,
      Q a → Q b → Q (interName P D a b)) :
    ∀ i ∈ dom s, Q (apply s i) := by
  obtain ⟨hdom_w, -, -, hstep⟩ := hvalid
  obtain ⟨d, -, hsf⟩ := mem_finSeqs.mp hs
  have hdeq : dom s = d := dom_eq_of_isFunc hsf
  obtain ⟨n, hn⟩ := mem_omega_iff.mp hdom_w
  intro i hi
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hdom_w hi)
  have hmn : m < n := mem_zfNat_iff.mp (by rw [← hn]; exact hi)
  induction m using Nat.strongRecOn with
  | ind m ih =>
    have hm_d : zfNat m ∈ dom s := hn ▸ zfNat_mem_zfNat hmn
    rcases hstep _ hm_d with ⟨_, _, _, a, ha, -, hsa⟩ | ⟨j, hj, k, hk, -, hsi⟩
    · exact hsa ▸ h0Q a ha
    · have hjw := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hj
      have hkw := isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hk
      obtain ⟨mj, rfl⟩ := mem_omega_iff.mp hjw
      obtain ⟨mk, rfl⟩ := mem_omega_iff.mp hkw
      have hjm : mj < m := mem_zfNat_iff.mp hj
      have hkm : mk < m := mem_zfNat_iff.mp hk
      have hjd : zfNat mj ∈ dom s := hn ▸ zfNat_mem_zfNat (hjm.trans hmn)
      have hkd : zfNat mk ∈ dom s := hn ▸ zfNat_mem_zfNat (hkm.trans hmn)
      have hAj := apply_mem_codomain hsf (by rw [← hdeq]; exact hjd)
      have hAk := apply_mem_codomain hsf (by rw [← hdeq]; exact hkd)
      rw [hsi]
      exact hQint _ hAj _ hAk (ih mj hjm hjd (hjm.trans hmn)) (ih mk hkm hkd (hkm.trans hmn))

/-- Helper: build a length-1 derivation `(prog, s)` for any `a ∈ Pool₀`. -/
private theorem validDeriv_single (hCP_sub : Pool₀ ⊆ checkPool M P D)
    (he_func : ZFSet.IsFunc Pool₀ (aleph1In M.carrier) e)
    {a : ZFSet.{u}} (ha : a ∈ Pool₀) :
    let prog : ZFSet.{u} := {ZFSet.pair ∅ (ZFSet.pair ∅ (apply e a))}
    let s : ZFSet.{u} := {ZFSet.pair ∅ a}
    prog ∈ progSpace M.carrier ∧ s ∈ finSeqs (checkPool M P D) ∧
      ValidDeriv P D Pool₀ e prog s ∧ dom s = zfNat 1 ∧ apply s (zfNat 0) = a := by
  have h0w : zfNat.{u} 0 ∈ ZFSet.omega.{u} := zfNat_mem_omega 0
  have h1w : zfNat.{u} 1 ∈ ZFSet.omega.{u} := zfNat_mem_omega 1
  have h01 : zfNat.{u} 0 ∈ zfNat 1 := zfNat_mem_zfNat (by omega)
  have h0κ : (∅ : ZFSet.{u}) ∈ aleph1In M.carrier :=
    omega_subset_aleph1In (M := M.carrier) h0w
  have hξ : apply e a ∈ aleph1In M.carrier := apply_mem_codomain he_func ha
  let prog : ZFSet.{u} := {ZFSet.pair ∅ (ZFSet.pair ∅ (apply e a))}
  let s : ZFSet.{u} := {ZFSet.pair ∅ a}
  have hpf : ZFSet.IsFunc (zfNat 1) (progAlpha M.carrier) prog := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨h01, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξ⟩⟩
    · have hi0 : i = ∅ := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ h1w hi)
        have : k < 1 := mem_zfNat_iff.mp hi
        have hk0 : k = 0 := by omega
        subst hk0; rfl
      subst hi0
      exact ⟨ZFSet.pair ∅ (apply e a), ZFSet.mem_singleton.mpr rfl,
        fun y hy ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
  have hsf : ZFSet.IsFunc (zfNat 1) (checkPool M P D) s := by
    refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
    · rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨h01, hCP_sub ha⟩
    · have hi0 : i = ∅ := by
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ h1w hi)
        have : k < 1 := mem_zfNat_iff.mp hi
        have hk0 : k = 0 := by omega
        subst hk0; rfl
      subst hi0
      exact ⟨a, ZFSet.mem_singleton.mpr rfl,
        fun y hy ↦ (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2⟩
  have hd_p : dom prog = zfNat 1 := dom_eq_of_isFunc hpf
  have hd_s : dom s = zfNat 1 := dom_eq_of_isFunc hsf
  have hap : apply prog ∅ = ZFSet.pair ∅ (apply e a) :=
    apply_eq_of_mem (isFunction_of_isFunc hpf) (ZFSet.mem_singleton.mpr rfl)
  have has : apply s ∅ = a :=
    apply_eq_of_mem (isFunction_of_isFunc hsf) (ZFSet.mem_singleton.mpr rfl)
  refine ⟨mem_finSeqs.mpr ⟨zfNat 1, h1w, hpf⟩, mem_finSeqs.mpr ⟨zfNat 1, h1w, hsf⟩,
    ⟨hd_s ▸ h1w, fun h ↦ by
      have h0s : zfNat 0 ∈ dom s := hd_s ▸ h01
      rw [h] at h0s
      exact ZFSet.notMem_empty _ h0s, hd_s.trans hd_p.symm, ?_⟩,
    hd_s, has⟩
  intro i hi
  have hi0 : i = ∅ := by
    have : i ∈ zfNat 1 := hd_s ▸ hi
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ h1w this)
    have : k < 1 := mem_zfNat_iff.mp this
    have hk0 : k = 0 := by omega
    subst hk0; rfl
  subst hi0
  exact .inl ⟨apply e a, hξ, hap, a, ha, graph he_func ha, has⟩

/-- Build an internal finite sequence `f : zfNat n → A` inside `V`. -/
private def mkFinSeq (f : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u}
  | 0 => ∅
  | k + 1 => insert (ZFSet.pair (zfNat k) (f k)) (mkFinSeq f k)

@[nolint unusedArguments]
private theorem mkFinSeq_spec {V : Set ZFSet.{u}} [TransitiveModel V]
    {A : ZFSet.{u}} (f : ℕ → ZFSet.{u}) (n : ℕ) (hf : ∀ k < n, f k ∈ A) :
    mkFinSeq f n ∈ finSeqs A ∧
    ZFSet.IsFunc (zfNat n) A (mkFinSeq f n) ∧
    dom (mkFinSeq f n) = zfNat n ∧
    ∀ k < n, apply (mkFinSeq f n) (zfNat k) = f k := by
  induction n with
  | zero =>
    have hF : ZFSet.IsFunc (zfNat 0) A ∅ :=
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
    exact ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0, hF⟩, hF, dom_eq_of_isFunc hF,
      fun _ h ↦ (Nat.not_lt_zero _ h).elim⟩
  | succ n ih =>
    obtain ⟨-, hF', hdom', happ'⟩ := ih (fun k hk ↦ hf k (Nat.lt_succ_of_lt hk))
    have hfn : f n ∈ A := hf n (Nat.lt_succ_self n)
    have hF : ZFSet.IsFunc (zfNat (n + 1)) A (mkFinSeq f (n + 1)) := by
      refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
      · rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_zfNat (Nat.lt_succ_self n), hfn⟩
        · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hF'.1 hz')
          obtain ⟨k, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hx)
          exact ZFSet.pair_mem_prod.mpr
            ⟨zfNat_mem_zfNat (Nat.lt_succ_of_lt (mem_zfNat_iff.mp hx)), hy⟩
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) hx)
        have hkn : k < n + 1 := mem_zfNat_iff.mp hx
        rcases Nat.lt_succ_iff_lt_or_eq.mp hkn with hlt | rfl
        · obtain ⟨y, hy, huniq⟩ := hF'.2 (zfNat k) (zfNat_mem_zfNat hlt)
          refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun y' hy' ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hp | hy''
          · exfalso
            have := zfNat_injective (ZFSet.pair_inj.mp hp).1
            omega
          · exact huniq y' hy''
        · refine ⟨f k, ZFSet.mem_insert _ _, fun y' hy' ↦ ?_⟩
          rcases ZFSet.mem_insert_iff.mp hy' with hp | hy''
          · exact (ZFSet.pair_inj.mp hp).2
          · exfalso
            have hx' := (ZFSet.pair_mem_prod.mp (hF'.1 hy'')).1
            exact (Nat.lt_irrefl k (mem_zfNat_iff.mp hx')).elim
    refine ⟨mem_finSeqs.mpr ⟨zfNat (n + 1), zfNat_mem_omega (n + 1), hF⟩, hF,
      dom_eq_of_isFunc hF, fun k hk ↦ ?_⟩
    rcases Nat.lt_succ_iff_lt_or_eq.mp hk with hlt | rfl
    · have hmem : ZFSet.pair (zfNat k) (f k) ∈ mkFinSeq f (n + 1) :=
        ZFSet.mem_insert_of_mem _ (happ' k hlt ▸ graph hF' (hdom' ▸ zfNat_mem_zfNat hlt))
      exact apply_eq_of_mem (isFunction_of_isFunc hF) hmem
    · exact apply_eq_of_mem (isFunction_of_isFunc hF) (ZFSet.mem_insert _ _)

/-- Shift an encoded derivation instruction by `m₁`. -/
private def shiftInstr (m₁ : ℕ) (q : ZFSet.{u}) : ZFSet.{u} :=
  let _ := Classical.propDecidable (∃ j k : ℕ, q = ZFSet.pair (zfNat (j + 1)) (zfNat k))
  if h : ∃ j k : ℕ, q = ZFSet.pair (zfNat (j + 1)) (zfNat k) then
    ZFSet.pair (zfNat (Classical.choose h + m₁ + 1))
      (zfNat (Classical.choose (Classical.choose_spec h) + m₁))
  else q

/-- Helper: concatenate two valid derivations and append their `interName`. -/
private theorem validDeriv_concat (hD : D ∈ M.carrier)
    {prog₁ s₁ prog₂ s₂ : ZFSet.{u}} {n₁ n₂ : ℕ}
    (hp₁ : prog₁ ∈ progSpace M.carrier) (hs₁ : s₁ ∈ finSeqs (checkPool M P D))
    (hp₂ : prog₂ ∈ progSpace M.carrier) (hs₂ : s₂ ∈ finSeqs (checkPool M P D))
    (hv₁ : ValidDeriv P D Pool₀ e prog₁ s₁) (hd₁ : dom s₁ = zfNat (n₁ + 1))
    (hv₂ : ValidDeriv P D Pool₀ e prog₂ s₂) (hd₂ : dom s₂ = zfNat (n₂ + 1)) :
    let m₁ := n₁ + 1
    let m₂ := n₂ + 1
    let c := interName P D (apply s₁ (zfNat n₁)) (apply s₂ (zfNat n₂))
    ∃ prog ∈ progSpace M.carrier, ∃ s ∈ finSeqs (checkPool M P D),
      ValidDeriv P D Pool₀ e prog s ∧
      dom s = zfNat (m₁ + m₂ + 1) ∧ apply s (zfNat (m₁ + m₂)) = c := by
  let m₁ := n₁ + 1
  let m₂ := n₂ + 1
  let N := m₁ + m₂ + 1
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hNw : zfNat.{u} N ∈ ZFSet.omega.{u} := zfNat_mem_omega N
  obtain ⟨_, _, hsf₁⟩ := mem_finSeqs.mp hs₁
  obtain ⟨_, _, hsf₂⟩ := mem_finSeqs.mp hs₂
  obtain ⟨_, _, hpf₁⟩ := mem_finSeqs.mp hp₁
  obtain ⟨_, _, hpf₂⟩ := mem_finSeqs.mp hp₂
  have hdp₁ : dom prog₁ = zfNat m₁ := hv₁.2.2.1.symm.trans hd₁
  have hdp₂ : dom prog₂ = zfNat m₂ := hv₂.2.2.1.symm.trans hd₂
  have hA₁ : apply s₁ (zfNat n₁) ∈ checkPool M P D :=
    apply_mem_codomain hsf₁ ((dom_eq_of_isFunc hsf₁).symm ▸ hd₁ ▸ zfNat_mem_zfNat (by omega))
  have hA₂ : apply s₂ (zfNat n₂) ∈ checkPool M P D :=
    apply_mem_codomain hsf₂ ((dom_eq_of_isFunc hsf₂).symm ▸ hd₂ ▸ zfNat_mem_zfNat (by omega))
  let c := interName P D (apply s₁ (zfNat n₁)) (apply s₂ (zfNat n₂))
  have hc : c ∈ checkPool M P D :=
    interName_mem_checkPool hD (TransitiveModel.trans hCP hA₁) (TransitiveModel.trans hCP hA₂)
  let sval (i : ℕ) : ZFSet.{u} :=
    if i < m₁ then apply s₁ (zfNat i)
    else if i < m₁ + m₂ then apply s₂ (zfNat (i - m₁))
    else c
  let pval (i : ℕ) : ZFSet.{u} :=
    if i < m₁ then apply prog₁ (zfNat i)
    else if i < m₁ + m₂ then shiftInstr m₁ (apply prog₂ (zfNat (i - m₁)))
    else ZFSet.pair (zfNat (n₁ + 1)) (zfNat (m₁ + n₂))
  have hsval_mem : ∀ i < N, sval i ∈ checkPool M P D := by
    intro i hi
    dsimp only [sval]
    split_ifs with h1 h2
    · exact apply_mem_codomain hsf₁
        ((dom_eq_of_isFunc hsf₁).symm ▸ hd₁ ▸ zfNat_mem_zfNat h1)
    · exact apply_mem_codomain hsf₂
        ((dom_eq_of_isFunc hsf₂).symm ▸ hd₂ ▸ zfNat_mem_zfNat (by omega))
    · exact hc
  have hpval_mem : ∀ i < N, pval i ∈ progAlpha M.carrier := by
    intro i hi
    dsimp only [pval]
    split_ifs with h1 h2
    · exact apply_mem_codomain hpf₁
        ((dom_eq_of_isFunc hpf₁).symm ▸ hdp₁ ▸ zfNat_mem_zfNat h1)
    · dsimp only [shiftInstr]
      split_ifs with hjk
      · exact ZFSet.pair_mem_prod.mpr
          ⟨omega_subset_aleph1In (M := M.carrier) (zfNat_mem_omega _),
            omega_subset_aleph1In (M := M.carrier) (zfNat_mem_omega _)⟩
      · exact apply_mem_codomain hpf₂
          ((dom_eq_of_isFunc hpf₂).symm ▸ hdp₂ ▸ zfNat_mem_zfNat (by omega))
    · exact ZFSet.pair_mem_prod.mpr
        ⟨omega_subset_aleph1In (M := M.carrier) (zfNat_mem_omega _),
          omega_subset_aleph1In (M := M.carrier) (zfNat_mem_omega _)⟩
  let s := mkFinSeq sval N
  let prog := mkFinSeq pval N
  obtain ⟨hsm, -, hds, happs⟩ := mkFinSeq_spec (V := M.carrier) sval N hsval_mem
  obtain ⟨hpm, -, hdp, happp⟩ := mkFinSeq_spec (V := M.carrier) pval N hpval_mem
  have hlast : apply s (zfNat (m₁ + m₂)) = c := by
    rw [happs (m₁ + m₂) (by omega)]
    dsimp only [sval]
    have hn1 : ¬ m₁ + m₂ < m₁ := by omega
    have hn2 : ¬ m₁ + m₂ < m₁ + m₂ := by omega
    simp only [hn1, hn2, ↓reduceIte]
  refine ⟨prog, hpm, s, hsm, ?_, hds, hlast⟩
  refine ⟨hds ▸ hNw,
    fun h ↦ by
      have h0s : zfNat 0 ∈ dom s := by rw [hds]; exact zfNat_mem_zfNat (by omega)
      rw [h] at h0s
      exact ZFSet.notMem_empty _ h0s,
    hds.trans hdp.symm, fun x hx ↦ ?_⟩
  have hxw : x ∈ zfNat N := hds ▸ hx
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hNw hxw)
  have hiN : i < N := mem_zfNat_iff.mp hxw
  rw [happp i hiN, happs i hiN]
  dsimp only [pval, sval]
  by_cases h1 : i < m₁
  · simp only [h1, ↓reduceIte]
    have hi₁ : zfNat i ∈ dom s₁ := hd₁ ▸ zfNat_mem_zfNat h1
    rcases hv₁.2.2.2 (zfNat i) hi₁ with
      ⟨ξ, hξ, hp, a, ha, hae, hsa⟩ | ⟨j, hj, k, hk, hp, hsi⟩
    · exact .inl ⟨ξ, hξ, hp, a, ha, hae, hsa⟩
    · obtain ⟨mj, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega i) hj)
      obtain ⟨mk, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (zfNat_mem_omega i) hk)
      have hjm : mj < i := mem_zfNat_iff.mp hj
      have hkm : mk < i := mem_zfNat_iff.mp hk
      refine .inr ⟨zfNat mj, hj, zfNat mk, hk, hp, ?_⟩
      rw [happs mj (by omega), happs mk (by omega)]
      dsimp only [sval]
      simp only [show mj < m₁ by omega, show mk < m₁ by omega, ↓reduceIte]
      exact hsi
  · by_cases h2 : i < m₁ + m₂
    · simp only [h1, h2, ↓reduceIte]
      have hi₂ : zfNat (i - m₁) ∈ dom s₂ := hd₂ ▸ zfNat_mem_zfNat (by omega)
      rcases hv₂.2.2.2 (zfNat (i - m₁)) hi₂ with
        ⟨ξ, hξ, hp, a, ha, hae, hsa⟩ | ⟨j, hj, k, hk, hp, hsi⟩
      · have hnot : ¬ ∃ j' k' : ℕ, apply prog₂ (zfNat (i - m₁)) =
            ZFSet.pair (zfNat (j' + 1)) (zfNat k') := by
          rintro ⟨j', _, hq⟩
          have h0 := (ZFSet.pair_inj.mp (hp.symm.trans hq)).1
          exact ZFSet.notMem_empty (zfNat j') (h0 ▸ ZFSet.mem_insert _ _)
        exact .inl ⟨ξ, hξ, by rw [shiftInstr, dite_eq_right hnot]; exact hp, a, ha, hae, hsa⟩
      · obtain ⟨mj, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (i - m₁)) hj)
        obtain ⟨mk, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (i - m₁)) hk)
        have hjm : mj < i - m₁ := mem_zfNat_iff.mp hj
        have hkm : mk < i - m₁ := mem_zfNat_iff.mp hk
        have hex : ∃ j' k' : ℕ, apply prog₂ (zfNat (i - m₁)) =
            ZFSet.pair (zfNat (j' + 1)) (zfNat k') := ⟨mj, mk, hp⟩
        have hch1 : Classical.choose hex = mj := by
          have := (ZFSet.pair_inj.mp
            ((Classical.choose_spec (Classical.choose_spec hex)).symm.trans hp)).1
          exact Nat.succ.inj (zfNat_injective this)
        have hch2 : Classical.choose (Classical.choose_spec hex) = mk := by
          have := (ZFSet.pair_inj.mp
            ((Classical.choose_spec (Classical.choose_spec hex)).symm.trans hp)).2
          exact zfNat_injective this
        refine .inr ⟨zfNat (mj + m₁), zfNat_mem_zfNat (by omega),
          zfNat (mk + m₁), zfNat_mem_zfNat (by omega), ?_, ?_⟩
        · have hsh : shiftInstr m₁ (apply prog₂ (zfNat (i - m₁))) =
              ZFSet.pair (zfNat (mj + m₁ + 1)) (zfNat (mk + m₁)) := by
            unfold shiftInstr
            dsimp only
            by_cases h' : ∃ j' k' : ℕ, apply prog₂ (zfNat (i - m₁)) =
                ZFSet.pair (zfNat (j' + 1)) (zfNat k')
            · rw [dite_eq_left h']
              have h1' : Classical.choose h' = mj := by
                have := (ZFSet.pair_inj.mp
                  ((Classical.choose_spec (Classical.choose_spec h')).symm.trans hp)).1
                exact Nat.succ.inj (zfNat_injective this)
              have h2' : Classical.choose (Classical.choose_spec h') = mk := by
                have := (ZFSet.pair_inj.mp
                  ((Classical.choose_spec (Classical.choose_spec h')).symm.trans hp)).2
                exact zfNat_injective this
              rw [h2', h1']
            · exact (h' hex).elim
          rw [hsh]; rfl
        · rw [happs (mj + m₁) (by omega), happs (mk + m₁) (by omega)]
          dsimp only [sval]
          simp only [show ¬ mj + m₁ < m₁ by omega, show mj + m₁ < m₁ + m₂ by omega,
            show ¬ mk + m₁ < m₁ by omega, show mk + m₁ < m₁ + m₂ by omega,
            show mj + m₁ - m₁ = mj by omega, show mk + m₁ - m₁ = mk by omega, ↓reduceIte]
          exact hsi
    · simp only [h1, h2, ↓reduceIte]
      have hieq : i = m₁ + m₂ := by omega
      subst hieq
      refine .inr ⟨zfNat n₁, zfNat_mem_zfNat (by omega),
        zfNat (m₁ + n₂), zfNat_mem_zfNat (by omega), rfl, ?_⟩
      rw [happs n₁ (by omega), happs (m₁ + n₂) (by omega)]
      dsimp only [sval]
      simp only [show n₁ < m₁ by omega, show ¬ m₁ + n₂ < m₁ by omega,
        show m₁ + n₂ < m₁ + m₂ by omega, show m₁ + n₂ - m₁ = n₂ by omega, ↓reduceIte]
      rfl

/-- Close any `ℵ₁`-sized subset `Pool₀ ⊆ checkPool M P D` under `interName P D`,
preserving size `≤ ℵ₁` and any binary-intersection-closed predicate `Q`. -/
theorem interClosure (hD : D ∈ M.carrier)
    (h0m : Pool₀ ∈ M.carrier) (h0sub : Pool₀ ⊆ checkPool M P D)
    (h0size : HasInjectionIn M.carrier Pool₀ (aleph1In M.carrier)) :
    ∃ Pool ∈ M.carrier, Pool ⊆ checkPool M P D ∧ Pool₀ ⊆ Pool ∧
      HasInjectionIn M.carrier Pool (aleph1In M.carrier) ∧
      (∀ a ∈ Pool, ∀ b ∈ Pool, interName P D a b ∈ Pool) ∧
      ∀ (Q : ZFSet.{u} → Prop),
        (∀ a ∈ Pool₀, Q a) →
        (∀ a ∈ checkPool M P D, ∀ b ∈ checkPool M P D,
          Q a → Q b → Q (interName P D a b)) →
        ∀ a ∈ Pool, Q a := by
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hFP := finSeqs_mem_of_mem hCP
  have hPr := progSpace_mem (V := M.carrier)
  have hω := omega_mem (M := M.carrier)
  obtain ⟨e, hem, hef, hei⟩ := h0size
  let pe : ZFSet.{u} := ZFSet.pair Pool₀ e
  have hpe : pe ∈ M.carrier := pair_mem h0m hem
  let Pool := ZFSet.sep (fun c ↦ ∃ prog ∈ progSpace M.carrier,
    ∃ s ∈ finSeqs (checkPool M P D), ValidDeriv P D Pool₀ e prog s ∧
      ∃ n ∈ ZFSet.omega.{u}, dom s = insert n n ∧ c = apply s n) (checkPool M P D)
  have hdv := def_validDeriv_pair (M := M) (P := P) hD
  have hdef_ins := def_succ_eq (V := M.carrier)
  have hdom_m : ∀ x ∈ M.carrier, dom x ∈ M.carrier := fun _ hx ↦ dom_mem hx
  have hins_m : ∀ x ∈ M.carrier, insert x x ∈ M.carrier := fun _ hx ↦ insert_mem hx hx
  have hdv2 : Definable2 M.carrier fun prog s ↦ ValidDeriv P D Pool₀ e prog s := by
    have h : Definable2 M.carrier fun prog s ↦
        ∃ p' ∈ M.carrier, ∃ e' ∈ M.carrier,
          pe = ZFSet.pair p' e' ∧ ValidDeriv P D p' e' prog s := by
      zfdef [hdv]
    exact h.of_iff fun _ _ ↦ by
      constructor
      · rintro ⟨_, -, _, -, hpair, hv⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
        exact hv
      · intro hv; exact ⟨Pool₀, h0m, e, hem, rfl, hv⟩
  have hPool_mem : Pool ∈ M.carrier :=
    sep_mem_of_definable (by zfdef [hdv2, def_dom, def_app, app_mem, hdom_m, hdef_ins, hins_m])
      hCP
  have hPool_size : HasInjectionIn M.carrier Pool (aleph1In M.carrier) := by
    let R (c prog : ZFSet.{u}) :=
      ∃ s ∈ finSeqs (checkPool M P D), ValidDeriv P D Pool₀ e prog s ∧
        ∃ n ∈ ZFSet.omega.{u}, dom s = insert n n ∧ c = apply s n
    have hR : Definable2 M.carrier R := by
      unfold R; zfdef [hdv2, def_dom, def_app, app_mem, hdom_m, hdef_ins, hins_m]
    obtain ⟨f, hfm, hff, hfr⟩ := exists_selector_of_definable hPool_mem hPr hR
      fun c hc ↦ (ZFSet.mem_sep.mp hc).2
    refine hasInjectionIn_trans hPool_mem hPr aleph1In_mem ⟨f, hfm, hff, ?_⟩ progSpace_size
    intro c₁ hc₁ c₂ hc₂ prog _ h1 h2
    have e1 : apply f c₁ = prog := apply_eq_of_mem (isFunction_of_isFunc hff) h1
    have e2 : apply f c₂ = prog := apply_eq_of_mem (isFunction_of_isFunc hff) h2
    obtain ⟨s₁, hs₁, hv₁, n₁, hn₁, hdn₁, hc₁eq⟩ := hfr c₁ hc₁
    obtain ⟨s₂, hs₂, hv₂, n₂, hn₂, hdn₂, hc₂eq⟩ := hfr c₂ hc₂
    rw [e1] at hv₁; rw [e2] at hv₂
    have hs_eq : s₁ = s₂ := validDeriv_unique hei hs₁ hs₂ hv₁ hv₂
    subst hs_eq
    have hn_eq : n₁ = n₂ := succ_inj_omega hn₁ hn₂ (hdn₁.symm.trans hdn₂)
    rw [hc₁eq, hc₂eq, hn_eq]
  refine ⟨Pool, hPool_mem, ZFSet.sep_subset, ?_, hPool_size, ?_, ?_⟩
  · intro a ha
    obtain ⟨hp, hs, hv, hd, happ⟩ := validDeriv_single h0sub hef ha
    exact ZFSet.mem_sep.mpr
      ⟨h0sub ha, _, hp, _, hs, hv, zfNat 0, zfNat_mem_omega 0, hd, happ.symm⟩
  · intro a ha b hb
    obtain ⟨-, prog₁, hp₁, s₁, hs₁, hv₁, n₁, hn₁, hdn₁, haeq⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨-, prog₂, hp₂, s₂, hs₂, hv₂, n₂, hn₂, hdn₂, hbeq⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨k₁, rfl⟩ := mem_omega_iff.mp hn₁
    obtain ⟨k₂, rfl⟩ := mem_omega_iff.mp hn₂
    obtain ⟨prog, hp, s, hs, hv, hds, hlast⟩ :=
      validDeriv_concat hD hp₁ hs₁ hp₂ hs₂ hv₁ hdn₁ hv₂ hdn₂
    rw [haeq, hbeq]
    have hcm : interName P D (apply s₁ (zfNat k₁)) (apply s₂ (zfNat k₂)) ∈ checkPool M P D := by
      obtain ⟨_, _, hsf₁⟩ := mem_finSeqs.mp hs₁
      obtain ⟨_, _, hsf₂⟩ := mem_finSeqs.mp hs₂
      have hA₁ := apply_mem_codomain hsf₁
        (by rw [← dom_eq_of_isFunc hsf₁, hdn₁]; exact zfNat_mem_zfNat (Nat.lt_succ_self k₁))
      have hA₂ := apply_mem_codomain hsf₂
        (by rw [← dom_eq_of_isFunc hsf₂, hdn₂]; exact zfNat_mem_zfNat (Nat.lt_succ_self k₂))
      exact interName_mem_checkPool hD (TransitiveModel.trans hCP hA₁)
        (TransitiveModel.trans hCP hA₂)
    exact ZFSet.mem_sep.mpr ⟨hcm, prog, hp, s, hs, hv,
      zfNat (k₁ + 1 + (k₂ + 1)), zfNat_mem_omega _, hds, hlast.symm⟩
  · intro Q h0Q hQint a ha
    obtain ⟨-, prog, -, s, hs, hv, n, -, hdn, rfl⟩ := ZFSet.mem_sep.mp ha
    exact validDeriv_preserves hs hv Q h0Q hQint n (by rw [hdn]; exact ZFSet.mem_insert n n)

/-- Definability of `u = opairName one b f` for a fixed `b ∈ M.carrier`. -/
private theorem def_opairName_right {one b : ZFSet.{u}}
    (ho : one ∈ M.carrier) (hb : b ∈ M.carrier) :
    Definable2 M.carrier fun u f ↦ u = opairName one b f := by
  let s0 := upairName one b b
  have h1m : s0 ∈ M.carrier := upair_mem (pair_mem hb ho) (pair_mem hb ho)
  have hpair_one : Definable2 M.carrier fun z a ↦ z = ZFSet.pair a one := by
    zfdef
  have hup : Definable3 M.carrier fun y a c ↦ y = upairName one a c := by
    refine definable_op₂ (upairName one)
      (fun a ha c hc ↦ upair_mem (pair_mem ha ho) (pair_mem hc ho)) ?_
    have h1 : Definable3 M.carrier fun z a c ↦ z = ZFSet.pair a one :=
      (hpair_one.reindex (fun | 0 => 0 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : Definable3 M.carrier fun z a c ↦ z = ZFSet.pair c one :=
      (hpair_one.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
    exact (h1.or h2).of_iff fun _ _ ↦ by
      change _ ↔ _ ∈ insert _ {_}
      simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton]
  have h : Definable2 M.carrier fun u f ↦
      ∃ t ∈ M.carrier, t = upairName one b f ∧ u = upairName one s0 t := by
    have h1 : DefinablePred M.carrier fun ρ ↦ ρ 0 = upairName one b (ρ 2) := by
      have hex : DefinablePred M.carrier fun ρ ↦
          ∃ bb ∈ M.carrier, bb = b ∧ ρ 0 = upairName one bb (ρ 2) :=
        DefinablePred.ex'
          (P := fun bb σ ↦ bb = b ∧ σ 0 = upairName one bb (σ 2))
          (DefinablePred.and (DefinablePred.eq_const hb 0)
            (hup.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)))
      exact hex.of_iff fun _ _ ↦
        ⟨fun ⟨_, _, rfl, he⟩ ↦ he, fun he ↦ ⟨b, hb, rfl, he⟩⟩
    have h2 : DefinablePred M.carrier fun ρ ↦ ρ 1 = upairName one s0 (ρ 0) := by
      have hex : DefinablePred M.carrier fun ρ ↦
          ∃ ss ∈ M.carrier, ss = s0 ∧ ρ 1 = upairName one ss (ρ 0) :=
        DefinablePred.ex'
          (P := fun ss σ ↦ ss = s0 ∧ σ 1 = upairName one ss (σ 0))
          (DefinablePred.and (DefinablePred.eq_const h1m 0)
            (hup.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)))
      exact hex.of_iff fun _ _ ↦
        ⟨fun ⟨_, _, rfl, he⟩ ↦ he, fun he ↦ ⟨s0, h1m, rfl, he⟩⟩
    exact DefinablePred.ex'
      (P := fun t σ ↦ t = upairName one b (σ 1) ∧ σ 0 = upairName one s0 t)
      (DefinablePred.and h1 h2)
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨_, _, rfl, he⟩ ↦ he,
    fun he ↦ ⟨upairName one b (ρ 1),
      upair_mem (pair_mem hb ho) (pair_mem (hρ 1) ho), rfl, he⟩⟩

/-- Helper: definability of the guide-pool relation `P0Rel`. -/
private theorem def_p0Rel (hD : D ∈ M.carrier) (hlv : l ∈ M.carrier)
    (hgm : g ∈ M.carrier) {b₀ xl : ZFSet.{u}}
    (hb₀m : b₀ ∈ M.carrier) (hxlm : xl ∈ M.carrier) (hBm : B ∈ M.carrier)
    (hoM : P.one ∈ M.carrier) :
    Definable2 M.carrier fun n p ↦
      ∀ a' ∈ checkPool M P D,
        a' ∈ p ↔ a' = b₀ ∨ ∃ a ∈ niceCodeNames M.carrier P.P P.le l,
          ∃ bf ∈ M.carrier,
            (∃ fn ∈ M.carrier, ZFSet.pair n fn ∈ g ∧ bf = opairName P.one B fn) ∧
          ∀ z ∈ ZFSet.prod (checks ∅ D) P.P,
            z ∈ a' ↔ ∃ t ∈ D, ∃ q ∈ P.P, z = ZFSet.pair (check ∅ t) q ∧
              evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) a xl bf := by
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hPm := P.P_mem
  have hlem := P.le_mem
  have hNC := niceCodeNames_mem P.P_mem P.le_mem hlv
  have hop := def_opairName_right (M := M) hoM hBm
  have hprod_ck := prod_mem (checks_mem (empty_mem M.carrier) hD) hPm
  have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
    ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
    fun _ hx ↦ check_mem (empty_mem M.carrier) hx
  have htr : IsTransitiveClass M.carrier := TransitiveModel.trans
  have hpair3 : Definable3 M.carrier fun z x y ↦ z = ZFSet.pair x y := by zfdef
  have hmem2 : Definable2 M.carrier fun x y ↦ x ∈ y := by zfdef
  have hforc_p : DefinablePred M.carrier fun ρ ↦
      evalFilterTest.Forced M.carrier P.P P.le (ρ 0) (check ∅ (ρ 1)) (ρ 4) xl (ρ 3) :=
    evalFilterTest.forced_term (.const hPm) (.const hlem) (.var 0)
      (check_term (.var 1)) (.var 4) (.const hxlm) (.var 3)
  have hpair_ck : DefinablePred M.carrier fun ρ ↦
      ρ 2 = ZFSet.pair (check ∅ (ρ 1)) (ρ 0) := by
    have hex : DefinablePred M.carrier fun ρ ↦
        ∃ c ∈ M.carrier, c = check ∅ (ρ 1) ∧ ρ 2 = ZFSet.pair c (ρ 0) :=
      DefinablePred.ex' (P := fun c σ ↦ c = check ∅ (σ 1) ∧ σ 2 = ZFSet.pair c (σ 0))
        (DefinablePred.and
          (hck.reindex (fun | 0 => 0 | _ => 2))
          (hpair3.reindex (fun | 0 => 3 | 1 => 0 | _ => 1)))
    exact hex.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, rfl, he⟩ ↦ he, fun he ↦ ⟨_, hcm _ (hρ 1), rfl, he⟩⟩
  have hq_ex : DefinablePred M.carrier fun ρ ↦
      ∃ q ∈ P.P, ρ 1 = ZFSet.pair (check ∅ (ρ 0)) q ∧
        evalFilterTest.Forced M.carrier P.P P.le q (check ∅ (ρ 0)) (ρ 3) xl (ρ 2) :=
    DefinablePred.bex_const htr hPm (hpair_ck.and hforc_p)
  have ht_ex : DefinablePred M.carrier fun ρ ↦
      ∃ t ∈ D, ∃ q ∈ P.P, ρ 0 = ZFSet.pair (check ∅ t) q ∧
        evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) (ρ 2) xl (ρ 1) :=
    DefinablePred.bex_const htr hD hq_ex
  have hmem_iff : DefinablePred M.carrier fun ρ ↦
      ∀ z ∈ ZFSet.prod (checks ∅ D) P.P,
        z ∈ ρ 3 ↔ ∃ t ∈ D, ∃ q ∈ P.P, z = ZFSet.pair (check ∅ t) q ∧
          evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) (ρ 1) xl (ρ 0) :=
    DefinablePred.ball_const htr hprod_ck
      ((hmem2.reindex (fun | 0 => 0 | _ => 4)).iff ht_ex)
  have hbf_ex : DefinablePred M.carrier fun ρ ↦
      ∃ bf ∈ M.carrier,
        (∃ fn ∈ M.carrier, ZFSet.pair (ρ 2) fn ∈ g ∧ bf = opairName P.one B fn) ∧
        ∀ z ∈ ZFSet.prod (checks ∅ D) P.P,
          z ∈ ρ 1 ↔ ∃ t ∈ D, ∃ q ∈ P.P, z = ZFSet.pair (check ∅ t) q ∧
            evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) (ρ 0) xl bf := by
    have hbf_p' : DefinablePred M.carrier fun ρ ↦
        ∃ fn ∈ M.carrier, ZFSet.pair ((fun n ↦ ρ (n + 1)) 2) fn ∈ g ∧
          ρ 0 = opairName P.one B fn := by
      have hpair_g : DefinablePred M.carrier fun ρ ↦ ZFSet.pair (ρ 4) (ρ 0) ∈ g := by
        have hpr_eq : DefinablePred M.carrier fun ρ ↦ ρ 0 = ZFSet.pair (ρ 5) (ρ 1) :=
          (hpair3.reindex (fun | 0 => 0 | 1 => 5 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
        have hex : DefinablePred M.carrier fun ρ ↦
            ∃ pr ∈ g, pr = ZFSet.pair (ρ 4) (ρ 0) :=
          DefinablePred.bex_const htr hgm (hpr_eq.of_iff fun _ _ ↦ Iff.rfl)
        exact hex.of_iff fun _ _ ↦
          ⟨fun ⟨_, hpr, he⟩ ↦ he ▸ hpr, fun h ↦ ⟨_, h, rfl⟩⟩
      have hop_fn : DefinablePred M.carrier fun ρ ↦ ρ 1 = opairName P.one B (ρ 0) :=
        (hop.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
      exact DefinablePred.ex'
        (P := fun fn σ ↦ ZFSet.pair (σ 3) fn ∈ g ∧ σ 0 = opairName P.one B fn)
        (DefinablePred.and hpair_g hop_fn)
    exact DefinablePred.ex'
      (P := fun bf σ ↦
        (∃ fn ∈ M.carrier, ZFSet.pair (σ 2) fn ∈ g ∧ bf = opairName P.one B fn) ∧
        ∀ z ∈ ZFSet.prod (checks ∅ D) P.P,
          z ∈ σ 1 ↔ ∃ t ∈ D, ∃ q ∈ P.P, z = ZFSet.pair (check ∅ t) q ∧
            evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) (σ 0) xl bf)
      (DefinablePred.and hbf_p' (hmem_iff.reindex
        (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 2 | _ => 0)))
  have hnc_ex : DefinablePred M.carrier fun ρ ↦
      ∃ a ∈ niceCodeNames M.carrier P.P P.le l,
        ∃ bf ∈ M.carrier,
          (∃ fn ∈ M.carrier, ZFSet.pair (ρ 1) fn ∈ g ∧ bf = opairName P.one B fn) ∧
          ∀ z ∈ ZFSet.prod (checks ∅ D) P.P,
            z ∈ ρ 0 ↔ ∃ t ∈ D, ∃ q ∈ P.P, z = ZFSet.pair (check ∅ t) q ∧
              evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) a xl bf :=
    DefinablePred.bex_const htr hNC hbf_ex
  have heq_b0 : DefinablePred M.carrier fun ρ ↦ ρ 0 = b₀ := by zfdef
  have ha'_iff := (hmem2.reindex (fun | 0 => 0 | _ => 2)).iff (heq_b0.or hnc_ex)
  exact DefinablePred.ball_const htr hCP ha'_iff

/-- Helper: definability of the pool-and-injection selector relation `ER`. -/
private theorem def_guideER (hD : D ∈ M.carrier) {P0Rel : ZFSet.{u} → ZFSet.{u} → Prop}
    (hP0Rel_def : Definable2 M.carrier P0Rel) :
    Definable2 M.carrier fun n pe ↦
      ∃ p ∈ powersetIn M.carrier (checkPool M P D),
        ∃ e ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)),
          pe = ZFSet.pair p e ∧ P0Rel n p ∧ ZFSet.IsFunc p (aleph1In M.carrier) e ∧
          ∀ a₁ ∈ p, ∀ a₂ ∈ p, ∀ ξ ∈ aleph1In M.carrier,
            ZFSet.pair a₁ ξ ∈ e → ZFSet.pair a₂ ξ ∈ e → a₁ = a₂ := by
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hpow := powersetIn_mem hCP
  have htr : IsTransitiveClass M.carrier := TransitiveModel.trans
  have hpair3 : Definable3 M.carrier fun z x y ↦ z = ZFSet.pair x y := by zfdef
  have hpe : DefinablePred M.carrier fun ρ ↦ ρ 3 = ZFSet.pair (ρ 1) (ρ 0) :=
    (hpair3.reindex (fun | 0 => 3 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hrel : DefinablePred M.carrier fun ρ ↦ P0Rel (ρ 2) (ρ 1) :=
    (hP0Rel_def.reindex (fun | 0 => 2 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
  have hfn : DefinablePred M.carrier fun ρ ↦ ZFSet.IsFunc (ρ 1) (aleph1In M.carrier) (ρ 0) := by
    have hif : Definable3 M.carrier fun p k e ↦ ZFSet.IsFunc p k e := by zfdef
    have hk : DefinablePred M.carrier fun ρ ↦
        ∃ k ∈ M.carrier, k = aleph1In M.carrier ∧ ZFSet.IsFunc (ρ 1) k (ρ 0) :=
      DefinablePred.ex' (P := fun k σ ↦ k = aleph1In M.carrier ∧ ZFSet.IsFunc (σ 1) k (σ 0))
        (DefinablePred.and (DefinablePred.eq_const hκ 0)
          (hif.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)))
    exact hk.of_iff fun _ _ ↦ ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf, fun hf ↦ ⟨_, hκ, rfl, hf⟩⟩
  have hinj : DefinablePred M.carrier fun ρ ↦
      ∀ a₁ ∈ ρ 1, ∀ a₂ ∈ ρ 1, ∀ ξ ∈ aleph1In M.carrier,
        ZFSet.pair a₁ ξ ∈ ρ 0 → ZFSet.pair a₂ ξ ∈ ρ 0 → a₁ = a₂ := by
    have hpair_mem : Definable3 M.carrier fun a ξ e ↦ ZFSet.pair a ξ ∈ e := by zfdef
    have hm1 : DefinablePred M.carrier fun ρ ↦ ZFSet.pair (ρ 2) (ρ 0) ∈ ρ 3 :=
      (hpair_mem.reindex (fun | 0 => 2 | 1 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    have hm2 : DefinablePred M.carrier fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) ∈ ρ 3 :=
      (hpair_mem.reindex (fun | 0 => 1 | 1 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    have heq : DefinablePred M.carrier fun ρ ↦ ρ 2 = ρ 1 :=
      ((by zfdef : Definable2 M.carrier fun x y ↦ x = y).reindex
        (fun | 0 => 2 | _ => 1)).of_iff fun _ _ ↦ Iff.rfl
    exact (DefinablePred.ball htr 1 (DefinablePred.ball htr 2
      (DefinablePred.ball_const htr hκ ((hm1.and hm2).imp heq)))).of_iff fun _ _ ↦ by
        simp [envCons_zero, envCons_succ]
  have hp_body := DefinablePred.bex_const htr (powersetIn_mem (prod_mem hCP hκ))
    (hpe.and (hrel.and (hfn.and hinj)))
  exact (DefinablePred.bex_const htr hpow hp_body).of_iff fun _ _ ↦ by
    simp [envCons_zero, envCons_succ]

/-- Helper: definability of the guide-table relation `TRel`. -/
private theorem def_tableRel (hD : D ∈ M.carrier) {E surj b₀ : ZFSet.{u}}
    (hEm : E ∈ M.carrier) (hsurj_m : surj ∈ M.carrier)
    (hsurj_f : ZFSet.IsFunc (aleph1In M.carrier) (progSpace M.carrier) surj)
    (hb₀m : b₀ ∈ M.carrier) :
    Definable2 M.carrier fun entry c ↦
      ∃ n ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier,
        entry = ZFSet.pair n ξ ∧
        ∃ p ∈ powersetIn M.carrier (checkPool M P D),
        ∃ e ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)),
          ZFSet.pair p e = apply E n ∧
          ((∃ s ∈ finSeqs (checkPool M P D),
              ValidDeriv P D p e (apply surj ξ) s ∧
              ∃ k ∈ ZFSet.omega.{u}, dom s = insert k k ∧ c = apply s k) ∨
           ((¬ ∃ s ∈ finSeqs (checkPool M P D),
              ValidDeriv P D p e (apply surj ξ) s) ∧ c = b₀)) := by
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hFP := finSeqs_mem_of_mem hCP
  have hPr := progSpace_mem (V := M.carrier)
  have hκ := aleph1In_mem (M := M.carrier)
  have hω := omega_mem (M := M.carrier)
  have hpow := powersetIn_mem hCP
  have hdv := def_validDeriv_pair (M := M) (P := P) hD
  have hdef_ins := def_succ_eq (V := M.carrier)
  have hdom_m : ∀ x ∈ M.carrier, dom x ∈ M.carrier := fun _ hx ↦ dom_mem hx
  have htr : IsTransitiveClass M.carrier := TransitiveModel.trans
  have hpr_d : Definable3 M.carrier fun z x y ↦ z = ZFSet.pair x y := by zfdef
  have happ_d : Definable3 M.carrier fun y f x ↦ y = apply f x := def_app
  have hdom_d : Definable2 M.carrier fun y x ↦ y = dom x :=
    CaptureTraces.definable_op₁ dom (fun _ hx ↦ dom_mem hx) (by zfdef)
  have hvd_pe : DefinablePred M.carrier fun ρ ↦
      ∃ pe ∈ M.carrier, pe = ZFSet.pair (ρ 2) (ρ 1) ∧
        ∃ pr ∈ progSpace M.carrier, pr = apply surj (ρ 3) ∧
          ∃ p' ∈ M.carrier, ∃ e' ∈ M.carrier,
            pe = ZFSet.pair p' e' ∧ ValidDeriv P D p' e' pr (ρ 0) := by
    have happ_s : Definable2 M.carrier fun pr ξ ↦ pr = apply surj ξ := by
      have h := happ_d.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)
      have hex : DefinablePred M.carrier fun ρ ↦
          ∃ sf ∈ M.carrier, sf = surj ∧ ρ 0 = apply sf (ρ 1) :=
        DefinablePred.ex' (P := fun sf σ ↦ sf = surj ∧ σ 0 = apply sf (σ 1))
          (DefinablePred.and (DefinablePred.eq_const hsurj_m 0) h)
      exact hex.of_iff fun _ _ ↦
        ⟨fun ⟨_, _, rfl, he⟩ ↦ he, fun he ↦ ⟨surj, hsurj_m, rfl, he⟩⟩
    have hinner : DefinablePred M.carrier fun ρ ↦
        ρ 0 = apply surj (ρ 5) ∧
          ∃ p' ∈ M.carrier, ∃ e' ∈ M.carrier,
            ρ 1 = ZFSet.pair p' e' ∧ ValidDeriv P D p' e' (ρ 0) (ρ 2) :=
      DefinablePred.and ((happ_s.reindex (fun | 0 => 0 | _ => 5)).of_iff fun _ _ ↦ Iff.rfl)
        ((hdv.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl)
    have hpr_ex := DefinablePred.bex_const htr hPr hinner
    have hpe_and := DefinablePred.and
      ((hpr_d.reindex (fun | 0 => 0 | 1 => 3 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl)
      hpr_ex
    exact DefinablePred.ex'
      (P := fun pe σ ↦ pe = ZFSet.pair (σ 2) (σ 1) ∧
        ∃ pr ∈ progSpace M.carrier, pr = apply surj (σ 3) ∧
          ∃ p' ∈ M.carrier, ∃ e' ∈ M.carrier,
            pe = ZFSet.pair p' e' ∧ ValidDeriv P D p' e' pr (σ 0))
      hpe_and
  have hvd_eq {p e ξ s : ZFSet.{u}} (hp : p ∈ M.carrier) (he : e ∈ M.carrier)
      (hξ : ξ ∈ aleph1In M.carrier) :
      (∃ pe ∈ M.carrier, pe = ZFSet.pair p e ∧
        ∃ pr ∈ progSpace M.carrier, pr = apply surj ξ ∧
          ∃ p' ∈ M.carrier, ∃ e' ∈ M.carrier,
            pe = ZFSet.pair p' e' ∧ ValidDeriv P D p' e' pr s) ↔
        ValidDeriv P D p e (apply surj ξ) s := by
    constructor
    · rintro ⟨_, -, h1, _, -, rfl, _, -, _, -, h2, hv⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h1.symm.trans h2)
      exact hv
    · intro hv
      exact ⟨ZFSet.pair p e, pair_mem hp he, rfl,
        apply surj ξ, apply_mem_codomain hsurj_f hξ, rfl, p, hp, e, he, rfl, hv⟩
  have hlast_k : DefinablePred M.carrier fun ρ ↦
      ∃ k ∈ ZFSet.omega.{u}, dom (ρ 0) = insert k k ∧ ρ 6 = apply (ρ 0) k := by
    have h1 : DefinablePred M.carrier fun ρ ↦ dom (ρ 1) = insert (ρ 0) (ρ 0) := by
      have hdm := hdom_d.reindex (fun | 0 => 0 | _ => 2)
      have his := hdef_ins.reindex (fun | 0 => 0 | _ => 1)
      have hex := DefinablePred.ex'
        (P := fun d σ ↦ d = dom (σ 1) ∧ d = insert (σ 0) (σ 0))
        (DefinablePred.and hdm his)
      exact hex.of_iff fun ρ hρ ↦
        ⟨fun ⟨_, _, hd, hi⟩ ↦ hd.symm.trans hi,
         fun he ↦ ⟨dom (ρ 1), hdom_m _ (hρ 1), rfl, he⟩⟩
    have h2 : DefinablePred M.carrier fun ρ ↦ ρ 7 = apply (ρ 1) (ρ 0) :=
      (happ_d.reindex (fun | 0 => 7 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    exact DefinablePred.bex_const htr hω (DefinablePred.and h1 h2)
  have hsex_ok : DefinablePred M.carrier fun ρ ↦
      ∃ s ∈ finSeqs (checkPool M P D),
        (∃ pe ∈ M.carrier, pe = ZFSet.pair (ρ 1) (ρ 0) ∧
          ∃ pr ∈ progSpace M.carrier, pr = apply surj (ρ 2) ∧
            ∃ p' ∈ M.carrier, ∃ e' ∈ M.carrier,
              pe = ZFSet.pair p' e' ∧ ValidDeriv P D p' e' pr s) ∧
        ∃ k ∈ ZFSet.omega.{u}, dom s = insert k k ∧ ρ 5 = apply s k :=
    (DefinablePred.bex_const htr hFP (DefinablePred.and hvd_pe hlast_k)).of_iff fun _ _ ↦ by
      simp [envCons_zero, envCons_succ]
  have hsex_any : DefinablePred M.carrier fun ρ ↦
      ∃ s ∈ finSeqs (checkPool M P D),
        ∃ pe ∈ M.carrier, pe = ZFSet.pair (ρ 1) (ρ 0) ∧
          ∃ pr ∈ progSpace M.carrier, pr = apply surj (ρ 2) ∧
            ∃ p' ∈ M.carrier, ∃ e' ∈ M.carrier,
              pe = ZFSet.pair p' e' ∧ ValidDeriv P D p' e' pr s :=
    (DefinablePred.bex_const htr hFP hvd_pe).of_iff fun _ _ ↦ by
      simp [envCons_zero, envCons_succ]
  have hdisj := hsex_ok.or (hsex_any.not.and (DefinablePred.eq_const hb₀m 5))
  have hpe_E : DefinablePred M.carrier fun ρ ↦ ZFSet.pair (ρ 1) (ρ 0) = apply E (ρ 3) := by
    have happ_E : Definable2 M.carrier fun y x ↦ y = apply E x := by
      have h := happ_d.reindex (fun | 0 => 1 | 1 => 0 | _ => 2)
      have hex : DefinablePred M.carrier fun ρ ↦
          ∃ ef ∈ M.carrier, ef = E ∧ ρ 0 = apply ef (ρ 1) :=
        DefinablePred.ex' (P := fun ef σ ↦ ef = E ∧ σ 0 = apply ef (σ 1))
          (DefinablePred.and (DefinablePred.eq_const hEm 0) h)
      exact hex.of_iff fun _ _ ↦
        ⟨fun ⟨_, _, rfl, he⟩ ↦ he, fun he ↦ ⟨E, hEm, rfl, he⟩⟩
    have h1 := happ_E.reindex (fun | 0 => 0 | _ => 4)
    have h2 := hpr_d.reindex (fun | 0 => 0 | 1 => 2 | _ => 1)
    have hex := DefinablePred.ex'
      (P := fun v σ ↦ v = apply E (σ 3) ∧ v = ZFSet.pair (σ 1) (σ 0))
      (DefinablePred.and h1 h2)
    exact hex.of_iff fun ρ hρ ↦
      ⟨fun ⟨_, _, ha, hp⟩ ↦ hp.symm.trans ha,
       fun he ↦ ⟨apply E (ρ 3), app_mem (f := E) hEm (ρ 3) (hρ 3), rfl, he.symm⟩⟩
  have he_ex := DefinablePred.bex_const htr (powersetIn_mem (prod_mem hCP hκ))
    (DefinablePred.and hpe_E hdisj)
  have hp_ex := DefinablePred.bex_const htr hpow he_ex
  have hent_eq := (hpr_d.reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
  have hξ_ex := DefinablePred.bex_const htr hκ (DefinablePred.and hent_eq hp_ex)
  have hn_ex := DefinablePred.bex_const htr hκ hξ_ex
  refine hn_ex.of_iff fun ρ _ ↦ ?_
  simp only [envCons_zero, envCons_succ, Function.comp_apply]
  refine exists_congr fun n ↦ and_congr_right fun _ ↦
    exists_congr fun ξ ↦ and_congr_right fun hξ ↦
      and_congr_right fun _ ↦ exists_congr fun p ↦ and_congr_right fun hp ↦
        exists_congr fun e ↦ and_congr_right fun he ↦ and_congr_right fun _ ↦ ?_
  have hpm : p ∈ M.carrier := TransitiveModel.trans hpow hp
  have hem : e ∈ M.carrier := TransitiveModel.trans (powersetIn_mem (prod_mem hCP hκ)) he
  refine or_congr
    (exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_left fun _ ↦ hvd_eq hpm hem hξ)
    (and_congr_left fun _ ↦ not_congr
      (exists_congr fun s ↦ and_congr_right fun _ ↦ hvd_eq hpm hem hξ))

/-- Helper: `table_meet` for `build_guide_table` via `validDeriv_concat`. -/
private theorem guide_table_meet (hD : D ∈ M.carrier) (ho : P.one = ∅)
    {T surj b₀ : ZFSet.{u}} {P0 en : ZFSet.{u} → ZFSet.{u}}
    (hTfunc : ZFSet.IsFunc (entries M.carrier true) (checkPool M P D) T)
    (hP0_sub : ∀ n ∈ aleph1In M.carrier, P0 n ⊆ checkPool M P D)
    (hb₀_in_P0 : ∀ n ∈ aleph1In M.carrier, b₀ ∈ P0 n)
    (hen_spec : ∀ {n : ZFSet.{u}}, n ∈ aleph1In M.carrier →
      ZFSet.IsFunc (P0 n) (aleph1In M.carrier) (en n) ∧
      ∀ a₁ ∈ P0 n, ∀ a₂ ∈ P0 n, ∀ ξ ∈ aleph1In M.carrier,
        ZFSet.pair a₁ ξ ∈ en n → ZFSet.pair a₂ ξ ∈ en n → a₁ = a₂)
    (hsurj_f : ZFSet.IsFunc (aleph1In M.carrier) (progSpace M.carrier) surj)
    (hsurj_onto : ∀ prog ∈ progSpace M.carrier, ∃ ξ ∈ aleph1In M.carrier, apply surj ξ = prog)
    (hT_char : ∀ {n ξ : ZFSet.{u}}, n ∈ aleph1In M.carrier → ξ ∈ aleph1In M.carrier →
      (∃ s ∈ finSeqs (checkPool M P D),
        ValidDeriv P D (P0 n) (en n) (apply surj ξ) s ∧
        ∃ k ∈ ZFSet.omega.{u}, dom s = insert k k ∧
          apply T (ZFSet.pair n ξ) = apply s k) ∨
      ((¬ ∃ s ∈ finSeqs (checkPool M P D),
        ValidDeriv P D (P0 n) (en n) (apply surj ξ) s) ∧
        apply T (ZFSet.pair n ξ) = b₀))
    {n ξ η : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier)
    (hξ : ξ ∈ aleph1In M.carrier) (hη : η ∈ aleph1In M.carrier) :
    ∃ ζ ∈ aleph1In M.carrier, ∀ G, IsGeneric P G →
      val G (apply T (ZFSet.pair n ζ)) =
        val G (apply T (ZFSet.pair n ξ)) ∩ val G (apply T (ZFSet.pair n η)) := by
  obtain ⟨hef, hei⟩ := hen_spec hn
  have to_deriv {ζ : ZFSet.{u}} (hζ : ζ ∈ aleph1In M.carrier) :
      ∃ prog ∈ progSpace M.carrier, ∃ s ∈ finSeqs (checkPool M P D),
        ValidDeriv P D (P0 n) (en n) prog s ∧
        ∃ k : ℕ, dom s = zfNat (k + 1) ∧ apply s (zfNat k) = apply T (ZFSet.pair n ζ) := by
    rcases hT_char hn hζ with ⟨s, hs, hv, k, hk, hdk, heq⟩ | ⟨-, heq⟩
    · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hk
      exact ⟨apply surj ζ, apply_mem_codomain hsurj_f hζ, s, hs, hv, m, hdk, heq.symm⟩
    · obtain ⟨hp, hs, hv, hd, happ⟩ :=
        validDeriv_single (hP0_sub n hn) hef (hb₀_in_P0 n hn)
      exact ⟨_, hp, _, hs, hv, 0, hd, happ.trans heq.symm⟩
  obtain ⟨prog₁, hp₁, s₁, hs₁, hv₁, k₁, hdk₁, hval₁⟩ := to_deriv hξ
  obtain ⟨prog₂, hp₂, s₂, hs₂, hv₂, k₂, hdk₂, hval₂⟩ := to_deriv hη
  obtain ⟨prog, hp, s, hs, hv, hds, hlast⟩ :=
    validDeriv_concat hD hp₁ hs₁ hp₂ hs₂ hv₁ hdk₁ hv₂ hdk₂
  obtain ⟨ζ, hζ, hζp⟩ := hsurj_onto prog hp
  refine ⟨ζ, hζ, fun G hg ↦ ?_⟩
  rcases hT_char hn hζ with ⟨s', hs', hv', k', hk', hdk', heq⟩ | ⟨hno, -⟩
  · rw [hζp] at hv'
    have hs_eq : s' = s := validDeriv_unique hei hs' hs hv' hv
    subst hs_eq
    have hk_eq : k' = zfNat (k₁ + 1 + (k₂ + 1)) :=
      succ_inj_omega hk' (zfNat_mem_omega _) (hdk'.symm.trans hds)
    rw [heq, hk_eq, hlast, hval₁, hval₂]
    exact val_interName ho hD
      (apply_mem_codomain hTfunc ((mem_entries (wide := true)).mpr ⟨hn, hξ⟩))
      (apply_mem_codomain hTfunc ((mem_entries (wide := true)).mpr ⟨hn, hη⟩)) hg
  · exact (hno ⟨s, hs, hζp.symm ▸ hv⟩).elim

/-- Helper: build the guide-table `T` and prove all properties from the
selected `(P0 n, en n)` family `E`. -/
private theorem build_guide_table (cone : BorelConeName P X l B)
    (hgFil : ∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ _hg).carrier X l (val G B) (val G (apply g n)))
    (hgCover : ∀ G, ∀ hg : IsGeneric P G, ∀ A ∈ (cone.poset hg).P,
      ∃ n ∈ aleph1In M.carrier, A ∈ val G (apply g n))
    {b₀ E surj : ZFSet.{u}} {P0 en : ZFSet.{u} → ZFSet.{u}}
    (hb₀ : b₀ ∈ checkPool M P (tuples M.carrier X l))
    (hb₀_val : ∀ G, IsGeneric P G → val G b₀ = val G B)
    (hP0_spec : ∀ n ∈ aleph1In M.carrier,
      P0 n ∈ M.carrier ∧ P0 n ⊆ checkPool M P (tuples M.carrier X l) ∧
      (∀ G, IsGeneric P G → ∀ a ∈ P0 n, val G a ∈ val G (apply g n)) ∧
      (∀ G, IsGeneric P G → ∀ A ∈ val G (apply g n), ∃ a ∈ P0 n, val G a = A))
    (hb₀_in_P0 : ∀ n ∈ aleph1In M.carrier, b₀ ∈ P0 n)
    (hP0Rel_iff : ∀ {n p : ZFSet.{u}}, n ∈ aleph1In M.carrier →
      p ∈ powersetIn M.carrier (checkPool M P (tuples M.carrier X l)) →
      ((∀ a' ∈ checkPool M P (tuples M.carrier X l),
        a' ∈ p ↔ a' = b₀ ∨ ∃ a ∈ niceCodeNames M.carrier P.P P.le l,
          ∃ bf ∈ M.carrier,
            (∃ fn ∈ M.carrier, ZFSet.pair n fn ∈ g ∧ bf = opairName P.one B fn) ∧
          ∀ z ∈ ZFSet.prod (checks ∅ (tuples M.carrier X l)) P.P,
            z ∈ a' ↔ ∃ t ∈ tuples M.carrier X l, ∃ q ∈ P.P,
              z = ZFSet.pair (check ∅ t) q ∧
              evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) a
                (opairName P.one (check ∅ X) (check ∅ l)) bf) ↔ p = P0 n))
    (hEm : E ∈ M.carrier)
    (hEr : ∀ n ∈ aleph1In M.carrier,
      ∃ p ∈ powersetIn M.carrier (checkPool M P (tuples M.carrier X l)),
        ∃ e ∈ powersetIn M.carrier
          (ZFSet.prod (checkPool M P (tuples M.carrier X l)) (aleph1In M.carrier)),
          apply E n = ZFSet.pair p e ∧
          (∀ a' ∈ checkPool M P (tuples M.carrier X l),
            a' ∈ p ↔ a' = b₀ ∨ ∃ a ∈ niceCodeNames M.carrier P.P P.le l,
              ∃ bf ∈ M.carrier,
                (∃ fn ∈ M.carrier, ZFSet.pair n fn ∈ g ∧ bf = opairName P.one B fn) ∧
              ∀ z ∈ ZFSet.prod (checks ∅ (tuples M.carrier X l)) P.P,
                z ∈ a' ↔ ∃ t ∈ tuples M.carrier X l, ∃ q ∈ P.P,
                  z = ZFSet.pair (check ∅ t) q ∧
                  evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) a
                    (opairName P.one (check ∅ X) (check ∅ l)) bf) ∧
          ZFSet.IsFunc p (aleph1In M.carrier) e ∧
          ∀ a₁ ∈ p, ∀ a₂ ∈ p, ∀ ξ ∈ aleph1In M.carrier,
            ZFSet.pair a₁ ξ ∈ e → ZFSet.pair a₂ ξ ∈ e → a₁ = a₂)
    (hen_def : ∀ n, en n =
      let _ := Classical.propDecidable (∃ e, ZFSet.pair (P0 n) e = apply E n)
      if h : ∃ e, ZFSet.pair (P0 n) e = apply E n then Classical.choose h else ∅)
    (hen_spec : ∀ {n : ZFSet.{u}}, n ∈ aleph1In M.carrier →
      ZFSet.IsFunc (P0 n) (aleph1In M.carrier) (en n) ∧
      ∀ a₁ ∈ P0 n, ∀ a₂ ∈ P0 n, ∀ ξ ∈ aleph1In M.carrier,
        ZFSet.pair a₁ ξ ∈ en n → ZFSet.pair a₂ ξ ∈ en n → a₁ = a₂)
    (hsurj_m : surj ∈ M.carrier)
    (hsurj_f : ZFSet.IsFunc (aleph1In M.carrier) (progSpace M.carrier) surj)
    (hsurj_onto : ∀ prog ∈ progSpace M.carrier, ∃ ξ ∈ aleph1In M.carrier, apply surj ξ = prog) :
    ∃ T, BorelTable P X l B T ∧
      (∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier, ∀ A,
        (∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair n ξ)) = A) ↔
          A ∈ val G (apply g n)) ∧
      (∀ n ∈ aleph1In M.carrier, ∀ a ∈ P0 n,
        ∃ ξ ∈ aleph1In M.carrier, apply T (ZFSet.pair n ξ) = a) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have ho : P.one = ∅ := cone.top
  have hb₀m : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  have hTRel := def_tableRel (P := P) hD hEm hsurj_m hsurj_f hb₀m
  let T := ZFSet.pairSep (fun entry c ↦
      ∃ n ∈ aleph1In M.carrier, ∃ ξ ∈ aleph1In M.carrier,
        entry = ZFSet.pair n ξ ∧
        ∃ p ∈ powersetIn M.carrier (checkPool M P D),
        ∃ e ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)),
          ZFSet.pair p e = apply E n ∧
          ((∃ s ∈ finSeqs (checkPool M P D),
              ValidDeriv P D p e (apply surj ξ) s ∧
              ∃ k ∈ ZFSet.omega.{u}, dom s = insert k k ∧ c = apply s k) ∨
           ((¬ ∃ s ∈ finSeqs (checkPool M P D),
              ValidDeriv P D p e (apply surj ξ) s) ∧ c = b₀)))
    (entries M.carrier true) (checkPool M P D)
  have hTmem : T ∈ M.carrier := pairSep_mem hTRel (entries_mem true) hCP
  have hTfunc : ZFSet.IsFunc (entries M.carrier true) (checkPool M P D) T := by
    refine ⟨Filling.pairSep_subset, fun entry hentry ↦ ?_⟩
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hentry
    obtain ⟨p, hpp, e, hep, hpe, -, -, hei⟩ := hEr n hn
    by_cases hex : ∃ s ∈ finSeqs (checkPool M P D),
        ValidDeriv P D p e (apply surj ξ) s
    · obtain ⟨s, hs, hv⟩ := hex
      obtain ⟨k, hk, hdk⟩ : ∃ k ∈ ZFSet.omega.{u}, dom s = insert k k := by
        obtain ⟨m, hm⟩ := mem_omega_iff.mp hv.1
        cases m with
        | zero => exact (hv.2.1 hm).elim
        | succ m => exact ⟨zfNat m, zfNat_mem_omega m, hm⟩
      obtain ⟨_, _, hsf⟩ := mem_finSeqs.mp hs
      have hcCP : apply s k ∈ checkPool M P D :=
        apply_mem_codomain hsf ((dom_eq_of_isFunc hsf).symm ▸ hdk ▸ ZFSet.mem_insert k k)
      refine ⟨apply s k, Filling.pair_mem_pairSep.mpr ⟨hentry, hcCP,
        n, hn, ξ, hξ, rfl, p, hpp, e, hep, hpe.symm, .inl ⟨s, hs, hv, k, hk, hdk, rfl⟩⟩,
        fun c' hc' ↦ ?_⟩
      obtain ⟨-, -, n', -, ξ', -, hpair, p', -, e', -, hpe', hbr⟩ :=
        Filling.pair_mem_pairSep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hpe_eq : p' = p ∧ e' = e := ZFSet.pair_inj.mp (hpe'.trans hpe)
      rcases hpe_eq with ⟨rfl, rfl⟩
      rcases hbr with ⟨s', hs', hv', k', hk', hdk', rfl⟩ | ⟨hno, -⟩
      · have hs_eq : s' = s := validDeriv_unique hei hs' hs hv' hv
        subst hs_eq
        have hk_eq : k' = k := succ_inj_omega hk' hk (hdk'.symm.trans hdk)
        rw [hk_eq]
      · exact (hno ⟨s, hs, hv⟩).elim
    · refine ⟨b₀, Filling.pair_mem_pairSep.mpr ⟨hentry, hb₀,
        n, hn, ξ, hξ, rfl, p, hpp, e, hep, hpe.symm, .inr ⟨hex, rfl⟩⟩,
        fun c' hc' ↦ ?_⟩
      obtain ⟨-, -, n', -, ξ', -, hpair, p', -, e', -, hpe', hbr⟩ :=
        Filling.pair_mem_pairSep.mp hc'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
      have hpe_eq : p' = p ∧ e' = e := ZFSet.pair_inj.mp (hpe'.trans hpe)
      rcases hpe_eq with ⟨rfl, rfl⟩
      rcases hbr with ⟨s', hs', hv', _⟩ | ⟨-, rfl⟩
      · exact (hex ⟨s', hs', hv'⟩).elim
      · rfl
  have hT_char {n ξ : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier)
      (hξ : ξ ∈ aleph1In M.carrier) :
      (∃ s ∈ finSeqs (checkPool M P D),
        ValidDeriv P D (P0 n) (en n) (apply surj ξ) s ∧
        ∃ k ∈ ZFSet.omega.{u}, dom s = insert k k ∧
          apply T (ZFSet.pair n ξ) = apply s k) ∨
      ((¬ ∃ s ∈ finSeqs (checkPool M P D),
        ValidDeriv P D (P0 n) (en n) (apply surj ξ) s) ∧
        apply T (ZFSet.pair n ξ) = b₀) := by
    have hentry : ZFSet.pair n ξ ∈ entries M.carrier true :=
      (mem_entries (wide := true)).mpr ⟨hn, hξ⟩
    have hmem := graph hTfunc hentry
    obtain ⟨-, -, n', -, ξ', -, hpair, p, hpp, e, -, hpe, hbr⟩ :=
      Filling.pair_mem_pairSep.mp hmem
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    obtain ⟨p', -, e', -, hpe', hrel', -, -⟩ := hEr n hn
    have hpe_eq : p = p' ∧ e = e' := ZFSet.pair_inj.mp (hpe.trans hpe')
    rcases hpe_eq with ⟨rfl, rfl⟩
    have hp_eq : p = P0 n := (hP0Rel_iff hn hpp).mp hrel'
    have hex : ∃ e'', ZFSet.pair (P0 n) e'' = apply E n := ⟨e, hp_eq ▸ hpe⟩
    have he_eq : e = en n := by
      rw [hen_def n]
      dsimp only
      rw [dite_eq_left hex]
      exact (ZFSet.pair_inj.mp (hpe.trans (Classical.choose_spec hex).symm)).2
    rwa [hp_eq, he_eq] at hbr
  have hT_in_filter : ∀ G, ∀ hg : IsGeneric P G,
      ∀ n ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier,
      val G (apply T (ZFSet.pair n ξ)) ∈ val G (apply g n) := by
    intro G hg n hn ξ hξ
    rcases hT_char hn hξ with ⟨s, hs, hv, k, -, hdk, heq⟩ | ⟨-, heq⟩
    · rw [heq]
      refine validDeriv_preserves hs hv (fun c ↦ val G c ∈ val G (apply g n))
        ((hP0_spec n hn).2.2.1 G hg) ?_ k (by rw [hdk]; exact ZFSet.mem_insert k k)
      intro a ha b hb hQa hQb
      rw [val_interName ho hD ha hb hg]
      exact (hgFil G hg n hn).inter_mem _ hQa _ hQb
    · rw [heq, hb₀_val G hg]
      exact (hgFil G hg n hn).top_mem
  have hT_p0 : ∀ n ∈ aleph1In M.carrier, ∀ a ∈ P0 n,
      ∃ ξ ∈ aleph1In M.carrier, apply T (ZFSet.pair n ξ) = a := by
    intro n hn a ha
    obtain ⟨hef, hei⟩ := hen_spec hn
    obtain ⟨hp, hs, hv, hd, happ⟩ := validDeriv_single (hP0_spec n hn).2.1 hef ha
    obtain ⟨ξ, hξ, hξp⟩ := hsurj_onto _ hp
    refine ⟨ξ, hξ, ?_⟩
    rcases hT_char hn hξ with ⟨s', hs', hv', k', hk', hdk', heq⟩ | ⟨hno, -⟩
    · rw [hξp] at hv'
      have hs_eq : s' = _ := validDeriv_unique hei hs' hs hv' hv
      subst hs_eq
      have hk_eq : k' = zfNat 0 := succ_inj_omega hk' (zfNat_mem_omega 0) (hdk'.symm.trans hd)
      rw [heq, hk_eq, happ]
    · exact (hno ⟨_, hs, hξp.symm ▸ hv⟩).elim
  have hT_hits : ∀ G, ∀ hg : IsGeneric P G,
      ∀ n ∈ aleph1In M.carrier, ∀ A ∈ val G (apply g n),
      ∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair n ξ)) = A := by
    intro G hg n hn A hA
    obtain ⟨a, ha, hval⟩ := (hP0_spec n hn).2.2.2 G hg A hA
    obtain ⟨ξ, hξ, heq⟩ := hT_p0 n hn a ha
    exact ⟨ξ, hξ, heq ▸ hval⟩
  refine ⟨T, ⟨cone, hTmem, isFunction_of_isFunc hTfunc, ?_, ?_, ?_, ?_, ?_⟩, ?_, hT_p0⟩
  · intro p hp; exact apply_mem_codomain hTfunc hp
  · intro p hp; exact isName_of_mem_checkPool ho hD (apply_mem_codomain hTfunc hp)
  · intro G hg p hp
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hp
    exact mem_restrictBelow.mpr ((hgFil G hg n hn).sub _ (hT_in_filter G hg n hn ξ hξ))
  · intro G hg A hA
    obtain ⟨n, hn, hAn⟩ := hgCover G hg A hA
    obtain ⟨ξ, hξ, hval⟩ := hT_hits G hg n hn A hAn
    exact ⟨ZFSet.pair n ξ, (mem_entries (wide := true)).mpr ⟨hn, hξ⟩, hval⟩
  · intro n ξ η hn hξ hη
    exact guide_table_meet hD ho hTfunc (fun m hm ↦ (hP0_spec m hm).2.1) hb₀_in_P0
      hen_spec hsurj_f hsurj_onto hT_char hn hξ hη
  · intro G hg n hn A
    constructor
    · rintro ⟨ξ, hξ, rfl⟩
      exact hT_in_filter G hg n hn ξ hξ
    · exact hT_hits G hg n hn A

/-- Given a `BorelConeName P X l B` (with `∅ ∈ l`, `X ⊆ ω^ω`, `CHIn`, `|P| ≤ ℵ₁`)
and an `aleph1In M.carrier`-indexed ground family `g` of `P`-names forced to be
`BorelFilter`s covering `(cone.poset hg).P` in every generic extension, build
a complete `BorelTable P X l B T` whose guide `n` realizes exactly
`val G (apply g n)`. -/
theorem exists_borel_table_of_guides (cone : BorelConeName P X l B)
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hgm : g ∈ M.carrier) (hgf : IsFunction g)
    (hgdom : ∀ n ∈ aleph1In M.carrier, n ∈ dom g)
    (hgName : ∀ n ∈ aleph1In M.carrier, Name P (apply g n))
    (hgFil : ∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ _hg).carrier X l (val G B) (val G (apply g n)))
    (hgCover : ∀ G, ∀ _hg : IsGeneric P G, ∀ A ∈ (cone.poset _hg).P,
      ∃ n ∈ aleph1In M.carrier, A ∈ val G (apply g n)) :
    ∃ T, BorelTable P X l B T ∧
      ∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier, ∀ A,
        (∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair n ξ)) = A) ↔
          A ∈ val G (apply g n) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem
  have ho : P.one = ∅ := cone.top
  have hoM : P.one ∈ M.carrier := P.one_mem
  obtain ⟨b₀, hb₀, hb₀_val⟩ := normalize_to_checkPool ho hD cone.bName (fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    change val G B ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone.hx cone.hl hg]
    exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1)
  have hb₀m : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  let P0 (n : ZFSet.{u}) : ZFSet.{u} := insert b₀ (filterPool0 P X l B (apply g n))
  have hP0_spec (n : ZFSet.{u}) (hn : n ∈ aleph1In M.carrier) :
      P0 n ∈ M.carrier ∧ P0 n ⊆ checkPool M P D ∧
      HasInjectionIn M.carrier (P0 n) (aleph1In M.carrier) ∧
      (∀ G, ∀ _hg : IsGeneric P G, ∀ a ∈ P0 n, val G a ∈ val G (apply g n)) ∧
      (∀ G, ∀ _hg : IsGeneric P G, ∀ A ∈ val G (apply g n), ∃ a ∈ P0 n, val G a = A) := by
    obtain ⟨hm, hsub, hsz, hmem, hcov⟩ :=
      filterPool0_spec cone hCH hsize hl0 hreals (hgName n hn) (fun G hg ↦ hgFil G hg n hn)
    have hP0eq : P0 n = {b₀} ∪ filterPool0 P X l B (apply g n) := by ext z; simp [P0]
    refine ⟨insert_mem hb₀m hm,
      fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hb₀) (hsub ·),
      hP0eq ▸ size_union_aleph1 (singleton_mem hb₀m) hm (size_singleton_aleph1 hb₀m) hsz,
      fun G hg a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim
        (fun h ↦ h ▸ hb₀_val G hg ▸ (hgFil G hg n hn).top_mem)
        (hmem G hg a ·),
      fun G hg A hA ↦ let ⟨a, ha, hv⟩ := hcov G hg A hA; ⟨a, ZFSet.mem_insert_of_mem _ ha, hv⟩⟩
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxlm : xl ∈ M.carrier :=
    opairName_mem hoM (check_mem (empty_mem _) cone.hx) (check_mem (empty_mem _) hlv)
  have hpow := powersetIn_mem hCP
  have hprod_ck := prod_mem (checks_mem (empty_mem M.carrier) hD) hPm
  let P0Rel (n p : ZFSet.{u}) : Prop :=
    ∀ a' ∈ checkPool M P D,
      a' ∈ p ↔ a' = b₀ ∨ ∃ a ∈ niceCodeNames M.carrier P.P P.le l,
        ∃ bf ∈ M.carrier,
          (∃ fn ∈ M.carrier, ZFSet.pair n fn ∈ g ∧ bf = opairName P.one B fn) ∧
        ∀ z ∈ ZFSet.prod (checks ∅ D) P.P,
          z ∈ a' ↔ ∃ t ∈ D, ∃ q ∈ P.P, z = ZFSet.pair (check ∅ t) q ∧
            evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) a xl bf
  have hP0Rel_def : Definable2 M.carrier P0Rel :=
    def_p0Rel hD hlv hgm hb₀m hxlm cone.bName.mem hoM
  have hP0Rel_iff {n p : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier)
      (hp : p ∈ powersetIn M.carrier (checkPool M P D)) : P0Rel n p ↔ p = P0 n := by
    obtain ⟨-, hpsub⟩ := (mem_powersetIn hCP).mp hp
    have hP0sub := (hP0_spec n hn).2.1
    have hfn_eq {bf : ZFSet.{u}} :
        (∃ fn ∈ M.carrier, ZFSet.pair n fn ∈ g ∧ bf = opairName P.one B fn) ↔
          bf = opairName P.one B (apply g n) := by
      constructor
      · rintro ⟨fn, -, hpair, rfl⟩; rw [apply_eq_of_mem hgf hpair]
      · rintro rfl; exact ⟨apply g n, (hgName n hn).mem, pair_apply_mem hgf (hgdom n hn), rfl⟩
    constructor
    · intro hrel
      refine ZFSet.ext fun a' ↦ ⟨fun ha' ↦ ?_, fun ha' ↦ ?_⟩
      · have haCP := hpsub ha'
        rcases (hrel a' haCP).mp ha' with rfl | ⟨a, ha, bf, -, hbf, hmem⟩
        · exact ZFSet.mem_insert a' _
        · rw [hfn_eq.mp hbf] at hmem
          refine ZFSet.mem_insert_of_mem b₀ ?_
          dsimp only [filterPool0]
          refine ZFSet.mem_sep.mpr ⟨haCP, a, ha, ?_⟩
          have hsub_a' : a' ⊆ ZFSet.prod (checks ∅ D) P.P :=
            ((mem_powersetIn hprod_ck).mp haCP).2
          exact ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hsub_a' hz,
            (hmem z (hsub_a' hz)).mp hz⟩, fun hz ↦ (hmem z (ZFSet.mem_sep.mp hz).1).mpr
              (ZFSet.mem_sep.mp hz).2⟩
      · have haCP := hP0sub ha'
        refine (hrel a' haCP).mpr ?_
        rcases ZFSet.mem_insert_iff.mp ha' with rfl | ha''
        · exact .inl rfl
        · right
          dsimp only [filterPool0] at ha''
          obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp ha''
          exact ⟨a, ha, opairName P.one B (apply g n),
            opairName_mem hoM cone.bName.mem (hgName n hn).mem, hfn_eq.mpr rfl,
            fun z hzp ↦ ZFSet.mem_sep.trans (and_iff_right hzp)⟩
    · rintro rfl a' haCP
      dsimp only [P0, filterPool0]
      rw [ZFSet.mem_insert_iff]
      refine or_congr Iff.rfl ?_
      rw [ZFSet.mem_sep, and_iff_right haCP]
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ⟨a, ha, opairName P.one B (apply g n),
          opairName_mem hoM cone.bName.mem (hgName n hn).mem, hfn_eq.mpr rfl,
          fun z hzp ↦ ZFSet.mem_sep.trans (and_iff_right hzp)⟩
      · rintro ⟨a, ha, bf, -, hbf, hmem⟩
        rw [hfn_eq.mp hbf] at hmem
        refine ⟨a, ha, ZFSet.ext fun z ↦ ?_⟩
        have hsub_a' : a' ⊆ ZFSet.prod (checks ∅ D) P.P :=
          ((mem_powersetIn hprod_ck).mp haCP).2
        exact ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hsub_a' hz, (hmem z (hsub_a' hz)).mp hz⟩,
          fun hz ↦ (hmem z (ZFSet.mem_sep.mp hz).1).mpr (ZFSet.mem_sep.mp hz).2⟩
  let Eamb := ZFSet.prod (powersetIn M.carrier (checkPool M P D))
    (powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)))
  have hEamb : Eamb ∈ M.carrier := prod_mem hpow (powersetIn_mem (prod_mem hCP hκ))
  let ER (n pe : ZFSet.{u}) : Prop :=
    ∃ p ∈ powersetIn M.carrier (checkPool M P D),
      ∃ e ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)),
        pe = ZFSet.pair p e ∧ P0Rel n p ∧ ZFSet.IsFunc p (aleph1In M.carrier) e ∧
        ∀ a₁ ∈ p, ∀ a₂ ∈ p, ∀ ξ ∈ aleph1In M.carrier,
          ZFSet.pair a₁ ξ ∈ e → ZFSet.pair a₂ ξ ∈ e → a₁ = a₂
  have hER : Definable2 M.carrier ER := def_guideER hD hP0Rel_def
  obtain ⟨E, hEm, -, hEr⟩ := exists_selector_of_definable hκ hEamb hER fun n hn ↦ by
    obtain ⟨hpm, hpsub, ⟨e, hem, hef, hei⟩, -, -⟩ := hP0_spec n hn
    have hppow : P0 n ∈ powersetIn M.carrier (checkPool M P D) :=
      (mem_powersetIn hCP).mpr ⟨hpm, hpsub⟩
    have hepow : e ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)) :=
      (mem_powersetIn (prod_mem hCP hκ)).mpr ⟨hem, fun z hz ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hpsub hx, hy⟩⟩
    exact ⟨ZFSet.pair (P0 n) e, ZFSet.pair_mem_prod.mpr ⟨hppow, hepow⟩,
      P0 n, hppow, e, hepow, rfl, (hP0Rel_iff hn hppow).mpr rfl, hef, hei⟩
  let en (n : ZFSet.{u}) : ZFSet.{u} :=
    let _ := Classical.propDecidable (∃ e, ZFSet.pair (P0 n) e = apply E n)
    if h : ∃ e, ZFSet.pair (P0 n) e = apply E n then Classical.choose h else ∅
  have hen_spec {n : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier) :
      ZFSet.IsFunc (P0 n) (aleph1In M.carrier) (en n) ∧
      ∀ a₁ ∈ P0 n, ∀ a₂ ∈ P0 n, ∀ ξ ∈ aleph1In M.carrier,
        ZFSet.pair a₁ ξ ∈ en n → ZFSet.pair a₂ ξ ∈ en n → a₁ = a₂ := by
    obtain ⟨p, hpp, e, -, hpe, hrel, hef, hei⟩ := hEr n hn
    have hp_eq : p = P0 n := (hP0Rel_iff hn hpp).mp hrel
    have hex : ∃ e', ZFSet.pair (P0 n) e' = apply E n := ⟨e, hp_eq ▸ hpe.symm⟩
    have hsnd : en n = e := by
      dsimp only [en]; rw [dite_eq_left hex]
      exact (ZFSet.pair_inj.mp ((Classical.choose_spec hex).trans (hp_eq ▸ hpe))).2
    rw [hsnd, ← hp_eq]; exact ⟨hef, hei⟩
  obtain ⟨surj, hsurj_m, hsurj_f, hsurj_onto⟩ := exists_progSpace_surj (V := M.carrier)
  obtain ⟨T, hT, hG, _⟩ := build_guide_table cone hgFil hgCover hb₀ hb₀_val
    (fun n hn ↦ let ⟨h1, h2, _, h4, h5⟩ := hP0_spec n hn; ⟨h1, h2, h4, h5⟩)
    (fun _ _ ↦ ZFSet.mem_insert b₀ _) (fun hn hp ↦ hP0Rel_iff hn hp) hEm hEr (fun _ ↦ rfl) hen_spec
    hsurj_m hsurj_f hsurj_onto
  exact ⟨T, hT, hG⟩

set_option linter.longDeclaration false in
/-- Strengthened version of `exists_borel_table_of_guides` that additionally
guarantees every `niceCodeNames` Borel code evaluating inside guide `n`
appears at a single `G`-independent index `ξ ∈ aleph1In M.carrier`. -/
theorem exists_borel_table_of_guides_code (cone : BorelConeName P X l B)
    (hCH : CHIn M.carrier) (hsize : HasInjectionIn M.carrier P.P (aleph1In M.carrier))
    (hl0 : (∅ : ZFSet.{u}) ∈ l)
    (hreals : ∀ x ∈ X, x ∈ ZFSet.funs ZFSet.omega.{u} ZFSet.omega.{u})
    (hgm : g ∈ M.carrier) (hgf : IsFunction g)
    (hgdom : ∀ n ∈ aleph1In M.carrier, n ∈ dom g)
    (hgName : ∀ n ∈ aleph1In M.carrier, Name P (apply g n))
    (hgFil : ∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier,
      BorelFilter (M.extend _ _hg).carrier X l (val G B) (val G (apply g n)))
    (hgCover : ∀ G, ∀ _hg : IsGeneric P G, ∀ A ∈ (cone.poset _hg).P,
      ∃ n ∈ aleph1In M.carrier, A ∈ val G (apply g n)) :
    ∃ T, BorelTable P X l B T ∧
      (∀ G, ∀ _hg : IsGeneric P G, ∀ n ∈ aleph1In M.carrier, ∀ A,
        (∃ ξ ∈ aleph1In M.carrier, val G (apply T (ZFSet.pair n ξ)) = A) ↔
          A ∈ val G (apply g n)) ∧
      (∀ n ∈ aleph1In M.carrier, ∀ a ∈ niceCodeNames M.carrier P.P P.le l,
        ∃ ξ ∈ aleph1In M.carrier, ∀ G, ∀ hg : IsGeneric P G,
          ∀ A ∈ val G (apply g n),
            HasEval (M.extend _ hg).carrier X l (val G a) A →
              val G (apply T (ZFSet.pair n ξ)) = A) := by
  let D := tuples M.carrier X l
  have hlv : l ∈ M.carrier := TransitiveModel.trans omega_mem cone.hl
  have hD : D ∈ M.carrier := tuples_mem _ cone.hx _ hlv
  have hCP := checkPool_mem (M := M) (P := P) hD
  have hκ := aleph1In_mem (M := M.carrier)
  have hPm := P.P_mem
  have ho : P.one = ∅ := cone.top
  have hoM : P.one ∈ M.carrier := P.one_mem
  obtain ⟨b₀, hb₀, hb₀_val⟩ := normalize_to_checkPool ho hD cone.bName (fun G hg ↦ by
    have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
    change val G B ⊆ tuples M.carrier X l
    rw [← tuples_eq_ground cone.hx cone.hl hg]
    exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1)
  have hb₀m : b₀ ∈ M.carrier := TransitiveModel.trans hCP hb₀
  let P0 (n : ZFSet.{u}) : ZFSet.{u} := insert b₀ (filterPool0 P X l B (apply g n))
  have hP0_spec (n : ZFSet.{u}) (hn : n ∈ aleph1In M.carrier) :
      P0 n ∈ M.carrier ∧ P0 n ⊆ checkPool M P D ∧
      HasInjectionIn M.carrier (P0 n) (aleph1In M.carrier) ∧
      (∀ G, ∀ _hg : IsGeneric P G, ∀ a ∈ P0 n, val G a ∈ val G (apply g n)) ∧
      (∀ G, ∀ _hg : IsGeneric P G, ∀ A ∈ val G (apply g n), ∃ a ∈ P0 n, val G a = A) := by
    obtain ⟨hm, hsub, hsz, hmem, hcov⟩ :=
      filterPool0_spec cone hCH hsize hl0 hreals (hgName n hn) (fun G hg ↦ hgFil G hg n hn)
    have hP0eq : P0 n = {b₀} ∪ filterPool0 P X l B (apply g n) := by ext z; simp [P0]
    refine ⟨insert_mem hb₀m hm,
      fun z hz ↦ (ZFSet.mem_insert_iff.mp hz).elim (· ▸ hb₀) (hsub ·),
      hP0eq ▸ size_union_aleph1 (singleton_mem hb₀m) hm (size_singleton_aleph1 hb₀m) hsz,
      fun G hg a ha ↦ (ZFSet.mem_insert_iff.mp ha).elim
        (fun h ↦ h ▸ hb₀_val G hg ▸ (hgFil G hg n hn).top_mem)
        (hmem G hg a ·),
      fun G hg A hA ↦ let ⟨a, ha, hv⟩ := hcov G hg A hA; ⟨a, ZFSet.mem_insert_of_mem _ ha, hv⟩⟩
  let xl := opairName P.one (check ∅ X) (check ∅ l)
  have hxlm : xl ∈ M.carrier :=
    opairName_mem hoM (check_mem (empty_mem _) cone.hx) (check_mem (empty_mem _) hlv)
  have hpow := powersetIn_mem hCP
  have hprod_ck := prod_mem (checks_mem (empty_mem M.carrier) hD) hPm
  let P0Rel (n p : ZFSet.{u}) : Prop :=
    ∀ a' ∈ checkPool M P D,
      a' ∈ p ↔ a' = b₀ ∨ ∃ a ∈ niceCodeNames M.carrier P.P P.le l,
        ∃ bf ∈ M.carrier,
          (∃ fn ∈ M.carrier, ZFSet.pair n fn ∈ g ∧ bf = opairName P.one B fn) ∧
        ∀ z ∈ ZFSet.prod (checks ∅ D) P.P,
          z ∈ a' ↔ ∃ t ∈ D, ∃ q ∈ P.P, z = ZFSet.pair (check ∅ t) q ∧
            evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) a xl bf
  have hP0Rel_def : Definable2 M.carrier P0Rel :=
    def_p0Rel hD hlv hgm hb₀m hxlm cone.bName.mem hoM
  have hP0Rel_iff {n p : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier)
      (hp : p ∈ powersetIn M.carrier (checkPool M P D)) : P0Rel n p ↔ p = P0 n := by
    obtain ⟨-, hpsub⟩ := (mem_powersetIn hCP).mp hp
    have hP0sub := (hP0_spec n hn).2.1
    have hfn_eq {bf : ZFSet.{u}} :
        (∃ fn ∈ M.carrier, ZFSet.pair n fn ∈ g ∧ bf = opairName P.one B fn) ↔
          bf = opairName P.one B (apply g n) := by
      constructor
      · rintro ⟨fn, -, hpair, rfl⟩; rw [apply_eq_of_mem hgf hpair]
      · rintro rfl; exact ⟨apply g n, (hgName n hn).mem, pair_apply_mem hgf (hgdom n hn), rfl⟩
    constructor
    · intro hrel
      refine ZFSet.ext fun a' ↦ ⟨fun ha' ↦ ?_, fun ha' ↦ ?_⟩
      · have haCP := hpsub ha'
        rcases (hrel a' haCP).mp ha' with rfl | ⟨a, ha, bf, -, hbf, hmem⟩
        · exact ZFSet.mem_insert a' _
        · rw [hfn_eq.mp hbf] at hmem
          refine ZFSet.mem_insert_of_mem b₀ ?_
          dsimp only [filterPool0]
          refine ZFSet.mem_sep.mpr ⟨haCP, a, ha, ?_⟩
          have hsub_a' : a' ⊆ ZFSet.prod (checks ∅ D) P.P :=
            ((mem_powersetIn hprod_ck).mp haCP).2
          exact ZFSet.ext fun z ↦ ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hsub_a' hz,
            (hmem z (hsub_a' hz)).mp hz⟩, fun hz ↦ (hmem z (ZFSet.mem_sep.mp hz).1).mpr
              (ZFSet.mem_sep.mp hz).2⟩
      · have haCP := hP0sub ha'
        refine (hrel a' haCP).mpr ?_
        rcases ZFSet.mem_insert_iff.mp ha' with rfl | ha''
        · exact .inl rfl
        · right
          dsimp only [filterPool0] at ha''
          obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp ha''
          exact ⟨a, ha, opairName P.one B (apply g n),
            opairName_mem hoM cone.bName.mem (hgName n hn).mem, hfn_eq.mpr rfl,
            fun z hzp ↦ ZFSet.mem_sep.trans (and_iff_right hzp)⟩
    · rintro rfl a' haCP
      dsimp only [P0, filterPool0]
      rw [ZFSet.mem_insert_iff]
      refine or_congr Iff.rfl ?_
      rw [ZFSet.mem_sep, and_iff_right haCP]
      constructor
      · rintro ⟨a, ha, rfl⟩
        exact ⟨a, ha, opairName P.one B (apply g n),
          opairName_mem hoM cone.bName.mem (hgName n hn).mem, hfn_eq.mpr rfl,
          fun z hzp ↦ ZFSet.mem_sep.trans (and_iff_right hzp)⟩
      · rintro ⟨a, ha, bf, -, hbf, hmem⟩
        rw [hfn_eq.mp hbf] at hmem
        refine ⟨a, ha, ZFSet.ext fun z ↦ ?_⟩
        have hsub_a' : a' ⊆ ZFSet.prod (checks ∅ D) P.P :=
          ((mem_powersetIn hprod_ck).mp haCP).2
        exact ⟨fun hz ↦ ZFSet.mem_sep.mpr ⟨hsub_a' hz, (hmem z (hsub_a' hz)).mp hz⟩,
          fun hz ↦ (hmem z (ZFSet.mem_sep.mp hz).1).mpr (ZFSet.mem_sep.mp hz).2⟩
  let Eamb := ZFSet.prod (powersetIn M.carrier (checkPool M P D))
    (powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)))
  have hEamb : Eamb ∈ M.carrier := prod_mem hpow (powersetIn_mem (prod_mem hCP hκ))
  let ER (n pe : ZFSet.{u}) : Prop :=
    ∃ p ∈ powersetIn M.carrier (checkPool M P D),
      ∃ e ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)),
        pe = ZFSet.pair p e ∧ P0Rel n p ∧ ZFSet.IsFunc p (aleph1In M.carrier) e ∧
        ∀ a₁ ∈ p, ∀ a₂ ∈ p, ∀ ξ ∈ aleph1In M.carrier,
          ZFSet.pair a₁ ξ ∈ e → ZFSet.pair a₂ ξ ∈ e → a₁ = a₂
  have hER : Definable2 M.carrier ER := def_guideER hD hP0Rel_def
  obtain ⟨E, hEm, -, hEr⟩ := exists_selector_of_definable hκ hEamb hER fun n hn ↦ by
    obtain ⟨hpm, hpsub, ⟨e, hem, hef, hei⟩, -, -⟩ := hP0_spec n hn
    have hppow : P0 n ∈ powersetIn M.carrier (checkPool M P D) :=
      (mem_powersetIn hCP).mpr ⟨hpm, hpsub⟩
    have hepow : e ∈ powersetIn M.carrier (ZFSet.prod (checkPool M P D) (aleph1In M.carrier)) :=
      (mem_powersetIn (prod_mem hCP hκ)).mpr ⟨hem, fun z hz ↦ by
        obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hef.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hpsub hx, hy⟩⟩
    exact ⟨ZFSet.pair (P0 n) e, ZFSet.pair_mem_prod.mpr ⟨hppow, hepow⟩,
      P0 n, hppow, e, hepow, rfl, (hP0Rel_iff hn hppow).mpr rfl, hef, hei⟩
  let en (n : ZFSet.{u}) : ZFSet.{u} :=
    let _ := Classical.propDecidable (∃ e, ZFSet.pair (P0 n) e = apply E n)
    if h : ∃ e, ZFSet.pair (P0 n) e = apply E n then Classical.choose h else ∅
  have hen_spec {n : ZFSet.{u}} (hn : n ∈ aleph1In M.carrier) :
      ZFSet.IsFunc (P0 n) (aleph1In M.carrier) (en n) ∧
      ∀ a₁ ∈ P0 n, ∀ a₂ ∈ P0 n, ∀ ξ ∈ aleph1In M.carrier,
        ZFSet.pair a₁ ξ ∈ en n → ZFSet.pair a₂ ξ ∈ en n → a₁ = a₂ := by
    obtain ⟨p, hpp, e, -, hpe, hrel, hef, hei⟩ := hEr n hn
    have hp_eq : p = P0 n := (hP0Rel_iff hn hpp).mp hrel
    have hex : ∃ e', ZFSet.pair (P0 n) e' = apply E n := ⟨e, hp_eq ▸ hpe.symm⟩
    have hsnd : en n = e := by
      dsimp only [en]; rw [dite_eq_left hex]
      exact (ZFSet.pair_inj.mp ((Classical.choose_spec hex).trans (hp_eq ▸ hpe))).2
    rw [hsnd, ← hp_eq]; exact ⟨hef, hei⟩
  obtain ⟨surj, hsurj_m, hsurj_f, hsurj_onto⟩ := exists_progSpace_surj (V := M.carrier)
  obtain ⟨T, hT, hG, hT_p0⟩ := build_guide_table cone hgFil hgCover hb₀ hb₀_val
    (fun n hn ↦ let ⟨h1, h2, _, h4, h5⟩ := hP0_spec n hn; ⟨h1, h2, h4, h5⟩)
    (fun _ _ ↦ ZFSet.mem_insert b₀ _) (fun hn hp ↦ hP0Rel_iff hn hp) hEm hEr (fun _ ↦ rfl) hen_spec
    hsurj_m hsurj_f hsurj_onto
  refine ⟨T, hT, hG, fun n hn a ha ↦ ?_⟩
  let bf := opairName P.one B (apply g n)
  let decA := ZFSet.sep (fun z ↦ ∃ t ∈ D, ∃ q ∈ P.P,
    z = ZFSet.pair (check ∅ t) q ∧
      evalFilterTest.Forced M.carrier P.P P.le q (check ∅ t) a xl bf)
    (ZFSet.prod (checks ∅ D) P.P)
  have hNC := niceCodeNames_mem P.P_mem P.le_mem hlv
  have hbfN : Name P bf := ⟨opairName_mem hoM cone.bName.mem (hgName n hn).mem,
    opairName_isName P.one_mem_P cone.bName.isName (hgName n hn).isName⟩
  have hxlN : Name P xl := ⟨hxlm,
    opairName_isName P.one_mem_P (check_name ho cone.hx).isName (check_name ho hlv).isName⟩
  have hdec_m : decA ∈ M.carrier := by
    have hck : Definable2 M.carrier (fun c t ↦ c = check ∅ t) :=
      ((definable2_check (M := M.carrier) (empty_mem M.carrier)).reindex
        (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have hcm : ∀ x ∈ M.carrier, check ∅ x ∈ M.carrier :=
      fun _ hx ↦ check_mem (empty_mem M.carrier) hx
    have hf2 : Definable2 M.carrier
        (fun p t ↦ evalFilterTest.Forced M.carrier P.P P.le p (check ∅ t) a xl bf) :=
      evalFilterTest.forced_term (.const hPm) (.const P.le_mem) (.var 0)
        (check_term (.var 1)) (.const (TransitiveModel.trans hNC ha))
        (.const hxlm) (.const hbfN.mem)
    exact sep_mem_of_definable (by zfdef [hck, hcm, hf2]) hprod_ck
  have hdec_in : decA ∈ P0 n := by
    dsimp only [P0, filterPool0]
    exact ZFSet.mem_insert_of_mem b₀ (ZFSet.mem_sep.mpr
      ⟨(mem_powersetIn hprod_ck).mpr ⟨hdec_m, ZFSet.sep_subset⟩, a, ha, rfl⟩)
  obtain ⟨ξ, hξ, heq⟩ := hT_p0 n hn decA hdec_in
  refine ⟨ξ, hξ, fun G hg A hAF hAE ↦ ?_⟩
  rw [heq]
  have h0 : (∅ : ZFSet.{u}) ∈ G := ho ▸ hg.one_mem
  have hsub : M.carrier ⊆ (M.extend P hg).carrier := subset_genericExtension P hg.one_mem
  have haN : Name P a := niceCodeName_isName ho hlv ha
  have hxlV : val G xl = ZFSet.pair X l := by
    rw [val_opairName hg.one_mem, val_check h0, val_check h0]
  have hbfV : val G bf = ZFSet.pair (val G B) (val G (apply g n)) :=
    val_opairName hg.one_mem B (apply g n)
  have hAD : A ⊆ D := by
    have hBsub : val G B ⊆ D := by
      change val G B ⊆ tuples M.carrier X l
      rw [← tuples_eq_ground cone.hx cone.hl hg]
      exact borel_sub (hsub cone.hx) (hsub hlv) (mem_positives.mp (cone.pos G hg)).1
    exact ((hgFil G hg n hn).sub A hAF).2.trans hBsub
  refine ZFSet.ext fun t ↦ ⟨fun ht ↦ ?_, fun ht ↦ ?_⟩
  · obtain ⟨c, p, hcp, hpG, hct⟩ := Forcing.mem_val.mp ht
    obtain ⟨-, t₀, ht₀, p₀, hp₀, hpair, hf⟩ := ZFSet.mem_sep.mp hcp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpair
    have htt : t = t₀ := hct.symm.trans (val_check h0 t₀)
    subst htt
    have htest := (evalFilterTest.forced_iff
      (check_name ho (TransitiveModel.trans hD ht₀)) haN hxlN hbfN hp₀).mp hf G hg hpG
    obtain ⟨X', -, l', -, B', -, F', -, hxl', hbf', hdisj⟩ := htest
    rw [hxlV] at hxl'; rw [hbfV] at hbf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hxl'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hbf'
    rw [val_check h0] at hdisj
    rcases hdisj with ⟨A', -, hA'E, htA'⟩ | ⟨hno, -⟩
    · exact hAE.unique hA'E ▸ htA'
    · exact (hno ⟨A, hAF, hAE⟩).elim
  · have htD := hAD ht
    have hc := check_name ho (TransitiveModel.trans hD htD)
    have htest : evalFilterTest.test (M.extend _ hg).carrier
        (val G (check ∅ t)) (val G a) (val G xl) (val G bf) :=
      ⟨X, hsub cone.hx, l, hsub hlv, val G B, cone.bName.value hg,
        val G (apply g n), (hgName n hn).value hg, hxlV, hbfV,
        .inl ⟨A, hAF, hAE, (val_check h0 t).symm ▸ ht⟩⟩
    obtain ⟨p, hpG, hf⟩ := (evalFilterTest.truth hc haN hxlN hbfN hg).mp htest
    exact Forcing.mem_val.mpr ⟨check ∅ t, p, ZFSet.mem_sep.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨mem_checks.mpr ⟨t, htD, rfl⟩, hg.subset hpG⟩,
        t, htD, p, hg.subset hpG, rfl, hf⟩, hpG, val_check h0 t⟩

end TopologyByExample.Forcing.CaptureBorelStep
