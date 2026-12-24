/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tools.RoNorm
public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Elementary submodel genericity and two-step coupling

Extracts a self-contained, zero-`Capture*`-dependency API for genericity
relative to a countable elementary submodel `N ≺ H(θ)^M` (without requiring
Power Set in `N`):

1. `IsElemGeneric P N H`: filter genericity relative to `N`, with basic
   helpers (`subset_P`, `subset_N`, `compat`, `meets_denseBelow`,
   `eq_of_subset`, `elem_generic_inter`).
2. `exists_elem_max_antichain_countable` and
   `isElemGeneric_of_meets_countable_max_antichain`: under `HasCCC M.carrier P`,
   meeting every countable maximal antichain `𝒜 ∈ N` (`𝒜 ⊆ N`) implies
   `IsElemGeneric P N H`.
3. Generic two-step `N`-genericity coupling theorems abstracting the common
   `coupleFilter_isElemGeneric` and `extendsElem` arguments across `S`, `L`,
   and `C_l ↾ B` steps:
   - `couple_isElemGeneric_of_dense_reduce`
   - `couple_isElemGeneric_of_maxAntichain`
   - `projImage_inter_eq_of_sub`
   - `couple_isElemGeneric_and_proj`
4. Bridge to `IsNGenericIn` and `elemSubmodel_generic_extension`:
   - `isElemGeneric_of_isNGenericIn`
   - `elemSubmodel_of_isNGenericIn`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Tools

open TransitiveModel ZFFormula

/-! ### 1. `IsElemGeneric` and basic API -/

/-- Genericity of a filter `H` for a forcing poset `P` relative to a
submodel `N` (typically countable `N ≺ H(θ)^V`). -/
structure IsElemGeneric {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (N : ZFSet.{u}) (H : Set ZFSet.{u}) : Prop where
  /-- Every member of `H` lies in `P.P ∩ N`. -/
  subset : ∀ p ∈ H, p ∈ P.P ∧ p ∈ N
  /-- `P.one ∈ H`. -/
  one_mem : P.one ∈ H
  /-- Upward closure inside `P.P ∩ N`. -/
  upward : ∀ {p q}, p ∈ H → q ∈ P.P → q ∈ N → P.Le p q → q ∈ H
  /-- Downward directedness inside `H`. -/
  directed : ∀ {p q}, p ∈ H → q ∈ H → ∃ r ∈ H, P.Le r p ∧ P.Le r q
  /-- Meets every dense subset of `P` belonging to `N`. -/
  meets_dense : ∀ E ∈ N, P.IsDense E → ∃ p ∈ H, p ∈ E

namespace IsElemGeneric

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {N : ZFSet.{u}} {H : Set ZFSet.{u}}

/-- Every element of `H` belongs to `P.P`. -/
theorem subset_P (hH : IsElemGeneric P N H) {p : ZFSet.{u}} (hp : p ∈ H) : p ∈ P.P :=
  (hH.subset p hp).1

/-- Every element of `H` belongs to `N`. -/
theorem subset_N (hH : IsElemGeneric P N H) {p : ZFSet.{u}} (hp : p ∈ H) : p ∈ N :=
  (hH.subset p hp).2

/-- Any two elements of `H` are compatible in `P`. -/
theorem compat (hH : IsElemGeneric P N H) {p q : ZFSet.{u}} (hp : p ∈ H) (hq : q ∈ H) :
    P.Compat p q :=
  let ⟨r, hr, hrp, hrq⟩ := hH.directed hp hq
  ⟨r, hH.subset_P hr, hrp, hrq⟩

end IsElemGeneric

/-- Helper: `ω ∈ θ` whenever `θ` is a regular cardinal in `V` with `aleph1In V ∈ θ`. -/
theorem omega_mem_of_aleph1_mem {V : Set ZFSet.{u}} [TransitiveModel V]
    {θ : ZFSet.{u}} (hθReg : IsRegularCardinalIn V θ) (h1θ : aleph1In V ∈ θ) :
    ZFSet.omega.{u} ∈ θ :=
  hθReg.1.1.isTransitive (aleph1In V) h1θ omega_mem_aleph1In

/-- Helper: `isPair x y p` realization characterization inside a transitive set `H`. -/
private theorem pair_eq_iff_realize {H : ZFSet.{u}} (hH : H.IsTransitive)
    {x y p : ℕ} {ρ : ℕ → ZFSet.{u}} (hp : ρ p ∈ H) :
    Realize { z | z ∈ H } (isPair x y p) ρ ↔ ρ p = ZFSet.pair (ρ x) (ρ y) :=
  realize_isPair (fun _ _ hu hv ↦ hH _ hu hv) hp

/-- Helper: if `D ∈ N` and `P.P ∈ N` with `N ≺ H(θ)^M`, then `D ∩ P.P ∈ N`. -/
private theorem inter_P_mem_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N D : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hDN : D ∈ N) :
    D ∩ P.P ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hDM : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
  have hIM : D ∩ P.P ∈ M.carrier := by
    have heq : D ∩ P.P = ZFSet.sep (fun r ↦ r ∈ D) P.P :=
      ZFSet.ext fun r ↦ by simp [ZFSet.mem_inter, and_comm]
    rw [heq]
    exact sep_mem_of_definable (DefinablePred.mem_const hDM 0) P.P_mem
  have hIH : D ∩ P.P ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hIM (hEl.1 hPN)
      fun _ hz ↦ (ZFSet.mem_inter.mp hz).2
  exact elemSubmodel_sep_mem hEl hH (φ := .mem 0 1) (ρ := fun _ ↦ D) (fun _ ↦ hDN)
    hPN hIH (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) fun r hr ↦ by
      simp only [ZFSet.mem_inter, realize_mem, envCons_zero, envCons_succ]
      exact ⟨And.left, fun h ↦ ⟨h, hr⟩⟩

/-- Helper: `{ r ∈ P.P | P.Le r p ∨ ¬ P.Compat r p } ∈ N` when `p, P.P, P.le ∈ N`. -/
private theorem decide_mem_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N p : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (hpN : p ∈ N) :
    ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hT : IsTransitiveClass { z | z ∈ heredCardLtIn M.carrier θ } :=
    fun _ _ hu hv ↦ hH _ hu hv
  have hpm : p ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hpN)).1
  have hDM : ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P ∈ M.carrier :=
    sep_mem_of_definable
      (((def_le_right P hpm).or (def_compat_right P hpm).not).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  have hDH : ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P ∈
      heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hDM (hEl.1 hPN) ZFSet.sep_subset
  let φ : ZFFormula :=
    .or (.ex (.and (isPair 1 3 0) (.mem 0 2)))
        (.not (.ex (.and (.mem 0 4)
          (.and (.ex (.and (isPair 1 2 0) (.mem 0 3)))
                (.ex (.and (isPair 1 4 0) (.mem 0 3)))))))
  refine elemSubmodel_sep_mem hEl hH (φ := φ)
    (ρ := envCons P.le (envCons p (fun _ ↦ P.P)))
    (fun i ↦ by rcases i with _ | _ | _ <;> assumption)
    hPN hDH ZFSet.sep_subset fun r _ ↦ ?_
  rw [ZFSet.mem_sep]
  have hle_iff : (∃ z ∈ heredCardLtIn M.carrier θ,
        Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 3 0)
          (envCons z (envCons r (envCons P.le (envCons p (fun _ ↦ P.P))))) ∧
        z ∈ P.le) ↔ P.Le r p :=
    ⟨fun ⟨z, hz, hp, hm⟩ ↦ by
        have he := (pair_eq_iff_realize hH hz).mp hp
        simp only [envCons_zero, envCons_succ] at he
        change ZFSet.pair r p ∈ P.le; rwa [← he],
      fun h ↦ by
        have hm : ZFSet.pair r p ∈ P.le := h
        exact ⟨ZFSet.pair r p, hH _ (hEl.1 hLeN) hm,
          (pair_eq_iff_realize hH (hH _ (hEl.1 hLeN) hm)).mpr rfl, hm⟩⟩
  have hcmp_iff : (∃ u ∈ heredCardLtIn M.carrier θ, u ∈ P.P ∧
        (∃ z ∈ heredCardLtIn M.carrier θ,
          Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 2 0)
            (envCons z (envCons u (envCons r (envCons P.le (envCons p (fun _ ↦ P.P)))))) ∧
          z ∈ P.le) ∧
        (∃ z ∈ heredCardLtIn M.carrier θ,
          Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 4 0)
            (envCons z (envCons u (envCons r (envCons P.le (envCons p (fun _ ↦ P.P)))))) ∧
          z ∈ P.le)) ↔ P.Compat r p :=
    ⟨fun ⟨u, _, huP, ⟨z₁, hz₁, hp₁, hm₁⟩, ⟨z₂, hz₂, hp₂, hm₂⟩⟩ ↦ by
        have e₁ := (pair_eq_iff_realize hH hz₁).mp hp₁
        have e₂ := (pair_eq_iff_realize hH hz₂).mp hp₂
        simp only [envCons_zero, envCons_succ] at e₁ e₂
        exact ⟨u, huP, by change ZFSet.pair u r ∈ P.le; rwa [← e₁],
          by change ZFSet.pair u p ∈ P.le; rwa [← e₂]⟩,
      fun ⟨u, huP, h1, h2⟩ ↦ by
        have hm₁ : ZFSet.pair u r ∈ P.le := h1
        have hm₂ : ZFSet.pair u p ∈ P.le := h2
        exact ⟨u, hH _ (hEl.1 hPN) huP, huP,
          ⟨ZFSet.pair u r, hH _ (hEl.1 hLeN) hm₁,
            (pair_eq_iff_realize hH (hH _ (hEl.1 hLeN) hm₁)).mpr rfl, hm₁⟩,
          ⟨ZFSet.pair u p, hH _ (hEl.1 hLeN) hm₂,
            (pair_eq_iff_realize hH (hH _ (hEl.1 hLeN) hm₂)).mpr rfl, hm₂⟩⟩⟩
  simp only [φ, realize_or, realize_not, realize_ex, realize_and, realize_mem,
    envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, h⟩ ↦ h.imp hle_iff.mpr (not_congr hcmp_iff).mpr,
    fun h ↦ ⟨by assumption, h.imp hle_iff.mp (not_congr hcmp_iff).mp⟩⟩

/-- Helper: `{ r ∈ P.P | (P.Le r p ∧ P.Le r q) ∨ ¬ P.Compat r p ∨ ¬ P.Compat r q } ∈ N`
when `p, q, P.P, P.le ∈ N`. -/
private theorem decide_pair_mem_N {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N p q : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (hpN : p ∈ N) (hqN : q ∈ N) :
    ZFSet.sep (fun r ↦ P.Le r p ∧ P.Le r q ∨ (¬ P.Compat r p ∨ ¬ P.Compat r q)) P.P ∈ N := by
  have hH := heredCardLtIn_isTransitive hθM hθReg.1
  have hpm : p ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hpN)).1
  have hqm : q ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hqN)).1
  have hEM : ZFSet.sep
      (fun r ↦ P.Le r p ∧ P.Le r q ∨ (¬ P.Compat r p ∨ ¬ P.Compat r q)) P.P ∈ M.carrier :=
    sep_mem_of_definable
      ((((def_le_right P hpm).and (def_le_right P hqm)).or
        ((def_compat_right P hpm).not.or (def_compat_right P hqm).not)).of_iff fun _ _ ↦ Iff.rfl)
      P.P_mem
  have hEH : ZFSet.sep
      (fun r ↦ P.Le r p ∧ P.Le r q ∨ (¬ P.Compat r p ∨ ¬ P.Compat r q)) P.P ∈
      heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM (hEl.1 hPN) ZFSet.sep_subset
  let φc (v : ℕ) : ZFFormula :=
    .ex (.and (.mem 0 5)
      (.and (.ex (.and (isPair 1 2 0) (.mem 0 3)))
            (.ex (.and (isPair 1 v 0) (.mem 0 3)))))
  let φ : ZFFormula :=
    .or (.and (.ex (.and (isPair 1 3 0) (.mem 0 2)))
              (.ex (.and (isPair 1 4 0) (.mem 0 2))))
        (.or (.not (φc 4)) (.not (φc 5)))
  refine elemSubmodel_sep_mem hEl hH (φ := φ)
    (ρ := envCons P.le (envCons p (envCons q (fun _ ↦ P.P))))
    (fun i ↦ by rcases i with _ | _ | _ | _ <;> assumption)
    hPN hEH ZFSet.sep_subset fun r hrP ↦ ?_
  have hle_i (idx : ℕ) (t : ZFSet.{u})
      (ht : envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P)))) (idx - 1) = t)
      (hidx : 1 ≤ idx) :
      (∃ z ∈ heredCardLtIn M.carrier θ,
        Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 idx 0)
          (envCons z (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P)))))) ∧
        z ∈ P.le) ↔ P.Le r t :=
    ⟨fun ⟨z, hz, hp, hm⟩ ↦ by
        have he := (pair_eq_iff_realize hH hz).mp hp
        have h1 : envCons z (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P)))))
            idx = t := by
          cases idx with
          | zero => omega
          | succ k => exact ht
        rw [h1] at he
        simp only [envCons_zero, envCons_succ] at he
        change ZFSet.pair r t ∈ P.le; rwa [← he],
      fun h ↦ by
        have hm : ZFSet.pair r t ∈ P.le := h
        have h1 : envCons (ZFSet.pair r t)
            (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P))))) idx = t := by
          cases idx with
          | zero => omega
          | succ k => exact ht
        refine ⟨ZFSet.pair r t, hH _ (hEl.1 hLeN) hm, ?_, hm⟩
        exact (pair_eq_iff_realize hH (hH _ (hEl.1 hLeN) hm)).mpr (by rw [h1]; rfl)⟩
  have hcmp_i (v : ℕ) (t : ZFSet.{u})
      (ht : envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P)))) (v - 2) = t)
      (hv : 2 ≤ v) :
      Realize { w | w ∈ heredCardLtIn M.carrier θ } (φc v)
        (envCons r (envCons P.le (envCons p (envCons q (fun _ ↦ P.P))))) ↔ P.Compat r t := by
    simp only [φc, realize_ex, realize_and, realize_mem, envCons_zero, envCons_succ]
    constructor
    · rintro ⟨u, _, huP, ⟨z₁, hz₁, hp₁, hm₁⟩, ⟨z₂, hz₂, hp₂, hm₂⟩⟩
      have e₁ := (pair_eq_iff_realize hH hz₁).mp hp₁
      have e₂ := (pair_eq_iff_realize hH hz₂).mp hp₂
      have hv_eq : envCons z₂ (envCons u (envCons r (envCons P.le
          (envCons p (envCons q (fun _ ↦ P.P)))))) v = t := by
        rcases v with _ | _ | k
        · omega
        · omega
        · exact ht
      simp only [envCons_zero, envCons_succ] at e₁ e₂
      rw [hv_eq] at e₂
      exact ⟨u, huP, by change ZFSet.pair u r ∈ P.le; rwa [← e₁],
        by change ZFSet.pair u t ∈ P.le; rwa [← e₂]⟩
    · rintro ⟨u, huP, h1, h2⟩
      have hm₁ : ZFSet.pair u r ∈ P.le := h1
      have hm₂ : ZFSet.pair u t ∈ P.le := h2
      have hv_eq : envCons (ZFSet.pair u t) (envCons u (envCons r (envCons P.le
          (envCons p (envCons q (fun _ ↦ P.P)))))) v = t := by
        rcases v with _ | _ | k
        · omega
        · omega
        · exact ht
      exact ⟨u, hH _ (hEl.1 hPN) huP, huP,
        ⟨ZFSet.pair u r, hH _ (hEl.1 hLeN) hm₁,
          (pair_eq_iff_realize hH (hH _ (hEl.1 hLeN) hm₁)).mpr rfl, hm₁⟩,
        ⟨ZFSet.pair u t, hH _ (hEl.1 hLeN) hm₂,
          (pair_eq_iff_realize hH (hH _ (hEl.1 hLeN) hm₂)).mpr (by rw [hv_eq]; rfl), hm₂⟩⟩
  rw [ZFSet.mem_sep]
  simp only [φ, realize_or, realize_and, realize_not, realize_ex, realize_mem,
    envCons_zero, envCons_succ]
  have hlp := hle_i 3 p rfl (by omega)
  have hlq := hle_i 4 q rfl (by omega)
  have hcp := hcmp_i 4 p rfl (by omega)
  have hcq := hcmp_i 5 q rfl (by omega)
  exact ⟨fun ⟨_, h⟩ ↦ h.imp (fun ⟨h1, h2⟩ ↦ ⟨hlp.mpr h1, hlq.mpr h2⟩)
      (fun h ↦ h.imp (not_congr hcp).mpr (not_congr hcq).mpr),
    fun h ↦ ⟨hrP, h.imp (fun ⟨h1, h2⟩ ↦ ⟨hlp.mp h1, hlq.mp h2⟩)
      (fun h ↦ h.imp (not_congr hcp).mp (not_congr hcq).mp)⟩⟩

/-- Every `N`-generic filter meets every set `D ∈ N` that is dense below some `p ∈ H`. -/
theorem IsElemGeneric.meets_denseBelow {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N p D : ZFSet.{u}} {H : Set ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    (hH : IsElemGeneric P N H) (hp : p ∈ H) (hDN : D ∈ N) (hD : P.IsDenseBelow p D) :
    ∃ r ∈ H, r ∈ D ∧ P.Le r p := by
  have hHTrans := heredCardLtIn_isTransitive hθM hθReg.1
  have hpN := hH.subset_N hp
  have hDM : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
  have hpm : p ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hpN)).1
  let E := ZFSet.sep (fun r ↦ (r ∈ D ∧ P.Le r p) ∨ ¬ P.Compat r p) P.P
  have hEM : E ∈ M.carrier :=
    sep_mem_of_definable
      ((((DefinablePred.mem_const hDM 0).and (def_le_right P hpm)).or
        (def_compat_right P hpm).not).of_iff fun _ _ ↦ Iff.rfl) P.P_mem
  have hEH : E ∈ heredCardLtIn M.carrier θ :=
    subset_mem_heredCardLtIn_of_mem hθM hθReg.1 hEM (hEl.1 hPN) ZFSet.sep_subset
  let φ : ZFFormula :=
    .or (.and (.mem 0 1) (.ex (.and (isPair 1 4 0) (.mem 0 3))))
        (.not (.ex (.and (.mem 0 5)
          (.and (.ex (.and (isPair 1 2 0) (.mem 0 4)))
                (.ex (.and (isPair 1 5 0) (.mem 0 4)))))))
  have hEN : E ∈ N := by
    refine elemSubmodel_sep_mem hEl hHTrans (φ := φ)
      (ρ := envCons D (envCons P.le (envCons p (fun _ ↦ P.P))))
      (fun i ↦ by rcases i with _ | _ | _ | _ <;> assumption)
      hPN hEH ZFSet.sep_subset fun r hrP ↦ ?_
    have hle_iff : (∃ z ∈ heredCardLtIn M.carrier θ,
          Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 4 0)
            (envCons z (envCons r (envCons D (envCons P.le (envCons p (fun _ ↦ P.P)))))) ∧
          z ∈ P.le) ↔ P.Le r p :=
      ⟨fun ⟨z, hz, hp', hm⟩ ↦ by
          have he := (pair_eq_iff_realize hHTrans hz).mp hp'
          simp only [envCons_zero, envCons_succ] at he
          change ZFSet.pair r p ∈ P.le; rwa [← he],
        fun h ↦ by
          have hm : ZFSet.pair r p ∈ P.le := h
          exact ⟨ZFSet.pair r p, hHTrans _ (hEl.1 hLeN) hm,
            (pair_eq_iff_realize hHTrans (hHTrans _ (hEl.1 hLeN) hm)).mpr rfl, hm⟩⟩
    have hcmp_iff : (∃ u ∈ heredCardLtIn M.carrier θ, u ∈ P.P ∧
          (∃ z ∈ heredCardLtIn M.carrier θ,
            Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 2 0)
              (envCons z (envCons u (envCons r (envCons D
                (envCons P.le (envCons p (fun _ ↦ P.P))))))) ∧ z ∈ P.le) ∧
          (∃ z ∈ heredCardLtIn M.carrier θ,
            Realize { w | w ∈ heredCardLtIn M.carrier θ } (isPair 1 5 0)
              (envCons z (envCons u (envCons r (envCons D
                (envCons P.le (envCons p (fun _ ↦ P.P))))))) ∧ z ∈ P.le)) ↔ P.Compat r p :=
      ⟨fun ⟨u, _, huP, ⟨z₁, hz₁, hp₁, hm₁⟩, ⟨z₂, hz₂, hp₂, hm₂⟩⟩ ↦ by
          have e₁ := (pair_eq_iff_realize hHTrans hz₁).mp hp₁
          have e₂ := (pair_eq_iff_realize hHTrans hz₂).mp hp₂
          simp only [envCons_zero, envCons_succ] at e₁ e₂
          exact ⟨u, huP, by change ZFSet.pair u r ∈ P.le; rwa [← e₁],
            by change ZFSet.pair u p ∈ P.le; rwa [← e₂]⟩,
        fun ⟨u, huP, h1, h2⟩ ↦ by
          have hm₁ : ZFSet.pair u r ∈ P.le := h1
          have hm₂ : ZFSet.pair u p ∈ P.le := h2
          exact ⟨u, hHTrans _ (hEl.1 hPN) huP, huP,
            ⟨ZFSet.pair u r, hHTrans _ (hEl.1 hLeN) hm₁,
              (pair_eq_iff_realize hHTrans (hHTrans _ (hEl.1 hLeN) hm₁)).mpr rfl, hm₁⟩,
            ⟨ZFSet.pair u p, hHTrans _ (hEl.1 hLeN) hm₂,
              (pair_eq_iff_realize hHTrans (hHTrans _ (hEl.1 hLeN) hm₂)).mpr rfl, hm₂⟩⟩⟩
    rw [ZFSet.mem_sep]
    simp only [φ, realize_or, realize_and, realize_not, realize_ex, realize_mem,
      envCons_zero, envCons_succ]
    exact ⟨fun ⟨_, h⟩ ↦ h.imp (fun ⟨hd, hl⟩ ↦ ⟨hd, hle_iff.mpr hl⟩) (not_congr hcmp_iff).mpr,
      fun h ↦ ⟨hrP, h.imp (fun ⟨hd, hl⟩ ↦ ⟨hd, hle_iff.mp hl⟩) (not_congr hcmp_iff).mp⟩⟩
  have hED : P.IsDense E := fun r hr ↦ by
    by_cases hc : P.Compat r p
    · obtain ⟨w, hwP, hwr, hwp⟩ := hc
      obtain ⟨d, hdD, hdw⟩ := hD w hwP hwp
      exact ⟨d, ZFSet.mem_sep.mpr ⟨hdw.mem_left, .inl ⟨hdD, hdw.trans hwp⟩⟩, hdw.trans hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
  obtain ⟨r, hrH, hrE⟩ := hH.meets_dense E hEN hED
  rcases (ZFSet.mem_sep.mp hrE).2 with ⟨hrD, hrp⟩ | hnc
  · exact ⟨r, hrH, hrD, hrp⟩
  · exfalso; exact hnc (hH.compat hrH hp)

/-- Two `N`-generic filters on a forcing poset `P` with `F₁ ⊆ F₂` are equal. -/
theorem elem_generic_eq_of_subset {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {N θ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    {F₁ F₂ : Set ZFSet.{u}}
    (h1 : IsElemGeneric P N F₁) (h2 : IsElemGeneric P N F₂) (hsub : F₁ ⊆ F₂) :
    F₁ = F₂ := by
  refine Set.ext fun p ↦ ⟨fun h ↦ hsub h, fun hp2 ↦ ?_⟩
  obtain ⟨hpP, hpN⟩ := h2.subset p hp2
  let D := ZFSet.sep (fun r ↦ P.Le r p ∨ ¬ P.Compat r p) P.P
  have hDN : D ∈ N := decide_mem_N hθM hθReg hEl hPN hLeN hpN
  have hDD : P.IsDense D := fun r hr ↦ by
    by_cases hc : P.Compat r p
    · obtain ⟨w, hwP, hwr, hwp⟩ := hc
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hwP, .inl hwp⟩, hwr⟩
    · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr hc⟩, P.le_refl r hr⟩
  obtain ⟨r, hr1, hrD⟩ := h1.meets_dense D hDN hDD
  rcases (ZFSet.mem_sep.mp hrD).2 with hrp | hnc
  · exact h1.upward hr1 hpP hpN hrp
  · exfalso; exact hnc (h2.compat (hsub hr1) hp2)

/-! ### 2. Countable maximal-antichain `N`-genericity criterion -/

/-- Under `HasCCC M.carrier P`, every dense subset `E ∈ N` of `P` (with
`P.P, P.le ∈ N`) contains a maximal antichain `A ∈ N` of `P` satisfying
`A ⊆ N` and `IsCountableIn M.carrier A`. -/
theorem exists_elem_max_antichain_countable {M : CTM.{u}} {P : ForcingPoset M.carrier}
    (hccc : HasCCC M.carrier P)
    {θ N E : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLN : P.le ∈ N) (hEN : E ∈ N)
    (hEP : E ⊆ P.P) (hED : P.IsDense E) :
    ∃ A ∈ N, A ⊆ E ∧ A ⊆ N ∧ IsCountableIn M.carrier A ∧ P.IsMaxAntichain A := by
  have hωθ := omega_mem_of_aleph1_mem hθReg h1θ
  obtain ⟨A, hAN, hAMax, hAE⟩ :=
    elemSubmodel_exists_maxAntichain_in hθM hθReg hEl P hPN hLN hEN hEP hED
  have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
  have hAcnt : IsCountableIn M.carrier A := hccc A hAM hAMax.1
  have hAsubN : A ⊆ N := elemSubmodel_countable_subset hθM hθReg hωθ hEl hAN hAcnt
  exact ⟨A, hAN, hAE, hAsubN, hAcnt, hAMax⟩

/-- Under `HasCCC M.carrier P` and `N ≺ H(θ)^M` containing `P.P, P.le, P.one`,
a filter `H ⊆ P.P ∩ N` is `N`-generic if and only if it meets every countable
maximal antichain `𝒜 ∈ N` of `P` with `𝒜 ⊆ N`. -/
theorem isElemGeneric_of_meets_countable_max_antichain {M : CTM.{u}}
    {P : ForcingPoset M.carrier} (hccc : HasCCC M.carrier P)
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N)
    {H : Set ZFSet.{u}}
    (hsub : ∀ p ∈ H, p ∈ P.P ∧ p ∈ N)
    (hone : P.one ∈ H)
    (hup : ∀ {p q}, p ∈ H → q ∈ P.P → q ∈ N → P.Le p q → q ∈ H)
    (hdir : ∀ {p q}, p ∈ H → q ∈ H → ∃ r ∈ H, P.Le r p ∧ P.Le r q)
    (hmeet : ∀ A ∈ N, A ⊆ N → IsCountableIn M.carrier A → P.IsMaxAntichain A →
      ∃ a ∈ H, a ∈ A) :
    IsElemGeneric P N H :=
  ⟨hsub, hone, hup, hdir, fun D hDN hDD ↦ by
    have hIN := inter_P_mem_N hθM hθReg hEl hPN hDN
    have hID : P.IsDense (D ∩ P.P) := fun r hr ↦
      let ⟨d, hd, hdr⟩ := hDD r hr
      ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdr.mem_left⟩, hdr⟩
    obtain ⟨A, hAN, hAI, hAsubN, hAcnt, hAMax⟩ :=
      exists_elem_max_antichain_countable hccc hθM hθReg h1θ hEl hPN hLeN hIN
        (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) hID
    obtain ⟨a, haH, haA⟩ := hmeet A hAN hAsubN hAcnt hAMax
    exact ⟨a, haH, (ZFSet.mem_inter.mp (hAI haA)).1⟩⟩

/-- Intersecting a full `M`-generic filter `G` on a ccc poset `P` with a
countable elementary submodel `N ≺ H(θ)^M` yields an `N`-generic filter. -/
theorem elem_generic_inter {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {N θ : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hccc : HasCCC M.carrier P)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (h1N : P.one ∈ N)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsElemGeneric P N { p | p ∈ G ∧ p ∈ N } := by
  refine isElemGeneric_of_meets_countable_max_antichain hccc hθM hθReg h1θ hEl hPN hLeN
    (fun p hp ↦ ⟨hG.subset hp.1, hp.2⟩) ⟨hG.one_mem, h1N⟩
    (fun hp hqP hqN hle ↦ ⟨hG.upward hp.1 hqP hle, hqN⟩) ?_ ?_
  · rintro p q ⟨hpG, hpN⟩ ⟨hqG, hqN⟩
    let E := ZFSet.sep (fun r ↦ P.Le r p ∧ P.Le r q ∨ (¬ P.Compat r p ∨ ¬ P.Compat r q)) P.P
    have hEN := decide_pair_mem_N hθM hθReg hEl hPN hLeN hpN hqN
    have hED : P.IsDense E := fun r hr ↦ by
      by_cases h1 : P.Compat r p
      · obtain ⟨u, huP, hur, hup⟩ := h1
        by_cases h2 : P.Compat u q
        · obtain ⟨v, hvP, hvu, hvq⟩ := h2
          exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inl ⟨hvu.trans hup, hvq⟩⟩, hvu.trans hur⟩
        · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr (.inr h2)⟩, hur⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl h1)⟩, P.le_refl r hr⟩
    obtain ⟨A, hAN, hAE, hAsubN, _, hAMax⟩ :=
      exists_elem_max_antichain_countable hccc hθM hθReg h1θ hEl hPN hLeN hEN ZFSet.sep_subset hED
    have hTM := TransitiveModel.trans (M := M.carrier)
    let F := ZFSet.sep (fun r ↦ ∃ a ∈ A, P.Le r a) P.P
    have hFM : F ∈ M.carrier := by
      have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
      exact sep_mem_of_definable
        ((DefinablePred.bex_const hTM hAM (P.delta0_le 1 0).toDefinable).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]) P.P_mem
    have hFD : P.IsDense F := fun r hr ↦
      let ⟨a, ha, u, huP, hur, hua⟩ := hAMax.2 r hr
      ⟨u, ZFSet.mem_sep.mpr ⟨huP, a, ha, hua⟩, hur⟩
    obtain ⟨r₀, hr₀G, hr₀F⟩ := hG.meets_dense F hFM hFD
    obtain ⟨a, haA, hra⟩ := (ZFSet.mem_sep.mp hr₀F).2
    have haG : a ∈ G := hG.upward hr₀G (ZFSet.sep_subset (hAE haA)) hra
    rcases (ZFSet.mem_sep.mp (hAE haA)).2 with ⟨hap, haq⟩ | hno | hno
    · exact ⟨a, ⟨haG, hAsubN haA⟩, hap, haq⟩
    · obtain ⟨u, huG, hua, hup⟩ := hG.directed haG hpG
      exact (hno ⟨u, hG.subset huG, hua, hup⟩).elim
    · obtain ⟨u, huG, hua, huq⟩ := hG.directed haG hqG
      exact (hno ⟨u, hG.subset huG, hua, huq⟩).elim
  · intro A hAN hAsubN _ hAMax
    have hTM := TransitiveModel.trans (M := M.carrier)
    let F := ZFSet.sep (fun r ↦ ∃ a ∈ A, P.Le r a) P.P
    have hFM : F ∈ M.carrier := by
      have hAM : A ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hAN)).1
      exact sep_mem_of_definable
        ((DefinablePred.bex_const hTM hAM (P.delta0_le 1 0).toDefinable).of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ]) P.P_mem
    have hFD : P.IsDense F := fun r hr ↦
      let ⟨a, ha, u, huP, hur, hua⟩ := hAMax.2 r hr
      ⟨u, ZFSet.mem_sep.mpr ⟨huP, a, ha, hua⟩, hur⟩
    obtain ⟨r₀, hr₀G, hr₀F⟩ := hG.meets_dense F hFM hFD
    obtain ⟨a, haA, hra⟩ := (ZFSet.mem_sep.mp hr₀F).2
    exact ⟨a, ⟨hG.upward hr₀G (hAMax.1.1 haA) hra, hAsubN haA⟩, haA⟩

/-! ### 3. Generic two-step `N`-genericity coupling theorems -/

/-- Two-step `N`-genericity coupling via dense-set reduction: given an
`N`-generic filter `G_x` on `P`, a filter `G' ⊆ P'.P ∩ N` is `N`-generic on `P'`
whenever every dense `D ∈ N` of `P'` reduces to a dense `E ∈ N` of `P` whose
hits in `G_x` yield hits in `G' ∩ D`. -/
theorem couple_isElemGeneric_of_dense_reduce {V : Set ZFSet.{u}} [TransitiveModel V]
    {P P' : ForcingPoset V} {N : ZFSet.{u}}
    {G_x G' : Set ZFSet.{u}} (hGx : IsElemGeneric P N G_x)
    (hsub : ∀ p ∈ G', p ∈ P'.P ∧ p ∈ N)
    (hone : P'.one ∈ G')
    (hup : ∀ {p q}, p ∈ G' → q ∈ P'.P → q ∈ N → P'.Le p q → q ∈ G')
    (hdir : ∀ {p q}, p ∈ G' → q ∈ G' → ∃ r ∈ G', P'.Le r p ∧ P'.Le r q)
    (hreduce : ∀ D ∈ N, P'.IsDense D →
      ∃ E ∈ N, P.IsDense E ∧ ∀ r ∈ G_x, r ∈ E → ∃ p' ∈ G', p' ∈ D) :
    IsElemGeneric P' N G' :=
  ⟨hsub, hone, hup, hdir, fun D hDN hDD ↦ by
    obtain ⟨E, hEN, hED, hhit⟩ := hreduce D hDN hDD
    obtain ⟨r, hrGx, hrE⟩ := hGx.meets_dense E hEN hED
    exact hhit r hrGx hrE⟩

/-- Two-step `N`-genericity coupling via countable maximal antichains:
abstracts the common `coupleFilter_isElemGeneric` pattern across `S`, `L`, and
`C_l ↾ B` successor steps. Given a ccc poset `P'` with `P'.P, P'.le ∈ N`, an
`N`-generic filter `G_x` on `P`, and a filter `G' ⊆ P'.P ∩ N`, if every
countable maximal antichain `𝒜 ∈ N` of `P'` (`𝒜 ⊆ N`) reduces to a dense
`E ∈ N` of `P` whose hits in `G_x` yield hits in `G' ∩ 𝒜`, then `G'` is
`N`-generic on `P'`. -/
theorem couple_isElemGeneric_of_maxAntichain {M : CTM.{u}}
    {P P' : ForcingPoset M.carrier} (hccc' : HasCCC M.carrier P')
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hP'N : P'.P ∈ N) (hLe'N : P'.le ∈ N)
    {G_x G' : Set ZFSet.{u}} (hGx : IsElemGeneric P N G_x)
    (hsub : ∀ p ∈ G', p ∈ P'.P ∧ p ∈ N)
    (hone : P'.one ∈ G')
    (hup : ∀ {p q}, p ∈ G' → q ∈ P'.P → q ∈ N → P'.Le p q → q ∈ G')
    (hdir : ∀ {p q}, p ∈ G' → q ∈ G' → ∃ r ∈ G', P'.Le r p ∧ P'.Le r q)
    (hreduce : ∀ A ∈ N, A ⊆ N → IsCountableIn M.carrier A → P'.IsMaxAntichain A →
      ∃ E ∈ N, P.IsDense E ∧ ∀ r ∈ G_x, r ∈ E → ∃ a ∈ G', a ∈ A) :
    IsElemGeneric P' N G' :=
  isElemGeneric_of_meets_countable_max_antichain hccc' hθM hθReg h1θ hEl hP'N hLe'N
    hsub hone hup hdir fun A hAN hAsubN hAcnt hAMax ↦ by
      obtain ⟨E, hEN, hED, hhit⟩ := hreduce A hAN hAsubN hAcnt hAMax
      obtain ⟨r, hrGx, hrE⟩ := hGx.meets_dense E hEN hED
      exact hhit r hrGx hrE

/-- Projection compatibility helper: if `G'` projects into `G_x` along `g`,
`G_x` is `N`-generic on `P`, and every `q ∈ G_x` is bounded above by some
`apply g p` with `p ∈ G'`, then `projImage P g G' ∩ N = G_x`. -/
theorem projImage_inter_eq_of_cover {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {N g : ZFSet.{u}} {G_x G' : Set ZFSet.{u}}
    (hGx : IsElemGeneric P N G_x)
    (hproj : ∀ p ∈ G', apply g p ∈ G_x)
    (hcover : ∀ q ∈ G_x, ∃ p ∈ G', P.Le (apply g p) q) :
    { q | q ∈ projImage P g G' ∧ q ∈ N } = G_x := by
  ext q; constructor
  · rintro ⟨⟨hqP, p, hpG', hle⟩, hqN⟩
    exact hGx.upward (hproj p hpG') hqP hqN hle
  · intro hqGx
    obtain ⟨p, hpG', hle⟩ := hcover q hqGx
    exact ⟨⟨hGx.subset_P hqGx, p, hpG', hle⟩, hGx.subset_N hqGx⟩

/-- Combined two-step `N`-genericity coupling and projection compatibility:
given a projection `hπ : HasProjection P P' g` (with `P.P, P.le, P'.P, P'.le ∈ N`),
an `N`-generic `G_x` on `P`, and a filter `G' ⊆ P'.P ∩ N` projecting into `G_x`
whose countable maximal-antichain hits reduce to dense sets in `P` belonging to
`N`, concludes `IsElemGeneric P' N G'` and `projImage P g G' ∩ N = G_x`. -/
theorem couple_isElemGeneric_and_proj {M : CTM.{u}}
    {P P' : ForcingPoset M.carrier} {g : ZFSet.{u}}
    (hπ : HasProjection P P' g) (hccc' : HasCCC M.carrier P')
    {θ N : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (h1θ : aleph1In M.carrier ∈ θ)
    (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hP'N : P'.P ∈ N) (hLe'N : P'.le ∈ N)
    {G_x G' : Set ZFSet.{u}} (hGx : IsElemGeneric P N G_x)
    (hsub : ∀ p ∈ G', p ∈ P'.P ∧ p ∈ N)
    (hone : P'.one ∈ G')
    (hup : ∀ {p q}, p ∈ G' → q ∈ P'.P → q ∈ N → P'.Le p q → q ∈ G')
    (hdir : ∀ {p q}, p ∈ G' → q ∈ G' → ∃ r ∈ G', P'.Le r p ∧ P'.Le r q)
    (hproj : ∀ p ∈ G', apply g p ∈ G_x)
    (hcover : ∀ q ∈ G_x, ∃ p ∈ G', P.Le (apply g p) q)
    (hreduce : ∀ A ∈ N, A ⊆ N → IsCountableIn M.carrier A → P'.IsMaxAntichain A →
      ∃ E ∈ N, P.IsDense E ∧ ∀ r ∈ G_x, r ∈ E → ∃ a ∈ G', a ∈ A) :
    let _ := hπ
    IsElemGeneric P' N G' ∧ { q | q ∈ projImage P g G' ∧ q ∈ N } = G_x :=
  ⟨couple_isElemGeneric_of_maxAntichain hccc' hθM hθReg h1θ hEl hP'N hLe'N
    hGx hsub hone hup hdir hreduce,
   projImage_inter_eq_of_cover hGx hproj hcover⟩

/-! ### 4. Bridge to `IsNGenericIn` and `elemSubmodel_generic_extension` -/

/-- If `q ∈ G` is `(N, P)`-generic (`IsNGenericIn M.carrier P N q`) and `G` is
`M`-generic on `P` (with `P.P, P.le, P.one ∈ N`, `N ≺ H(θ)^M`), then `G ∩ N`
is `N`-generic on `P` (without needing `HasCCC`). -/
theorem isElemGeneric_of_isNGenericIn {M : CTM.{u}} {P : ForcingPoset M.carrier}
    {θ N q : ZFSet.{u}}
    (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hNM : N ∈ M.carrier) (hEl : IsElemSubmodel (heredCardLtIn M.carrier θ) N)
    (hPN : P.P ∈ N) (hLeN : P.le ∈ N) (h1N : P.one ∈ N)
    (hqGen : IsNGenericIn M.carrier P N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hqG : q ∈ G) :
    IsElemGeneric P N { p | p ∈ G ∧ p ∈ N } := by
  have hhit : ∀ D ∈ N, D ⊆ P.P → P.IsDense D → ∃ a ∈ G, a ∈ D ∧ a ∈ N := by
    intro D hDN hDSub hDense
    have hDM : D ∈ M.carrier := ((mem_heredCardLtIn hθM hθReg.1).mp (hEl.1 hDN)).1
    obtain ⟨a, haG, haDN⟩ :=
      generic_meets_dense_inter_submodel P hNM hDM hDN hDSub hDense hqGen hG hqG
    exact ⟨a, haG, (ZFSet.mem_inter.mp haDN).1, (ZFSet.mem_inter.mp haDN).2⟩
  refine ⟨fun p hp ↦ ⟨hG.subset hp.1, hp.2⟩, ⟨hG.one_mem, h1N⟩,
    fun hp hqP hqN hle ↦ ⟨hG.upward hp.1 hqP hle, hqN⟩, ?_, ?_⟩
  · rintro p q' ⟨hpG, hpN⟩ ⟨hq'G, hq'N⟩
    let E := ZFSet.sep (fun r ↦ P.Le r p ∧ P.Le r q' ∨ (¬ P.Compat r p ∨ ¬ P.Compat r q')) P.P
    have hEN := decide_pair_mem_N hθM hθReg hEl hPN hLeN hpN hq'N
    have hED : P.IsDense E := fun r hr ↦ by
      by_cases h1 : P.Compat r p
      · obtain ⟨u, huP, hur, hup⟩ := h1
        by_cases h2 : P.Compat u q'
        · obtain ⟨v, hvP, hvu, hvq⟩ := h2
          exact ⟨v, ZFSet.mem_sep.mpr ⟨hvP, .inl ⟨hvu.trans hup, hvq⟩⟩, hvu.trans hur⟩
        · exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, .inr (.inr h2)⟩, hur⟩
      · exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, .inr (.inl h1)⟩, P.le_refl r hr⟩
    obtain ⟨a, haG, haE, haN⟩ := hhit E hEN ZFSet.sep_subset hED
    rcases (ZFSet.mem_sep.mp haE).2 with ⟨hap, haq'⟩ | hno | hno
    · exact ⟨a, ⟨haG, haN⟩, hap, haq'⟩
    · obtain ⟨u, huG, hua, hup⟩ := hG.directed haG hpG
      exact (hno ⟨u, hG.subset huG, hua, hup⟩).elim
    · obtain ⟨u, huG, hua, huq'⟩ := hG.directed haG hq'G
      exact (hno ⟨u, hG.subset huG, hua, huq'⟩).elim
  · intro D hDN hDD
    have hIN := inter_P_mem_N hθM hθReg hEl hPN hDN
    have hID : P.IsDense (D ∩ P.P) := fun r hr ↦
      let ⟨d, hd, hdr⟩ := hDD r hr
      ⟨d, ZFSet.mem_inter.mpr ⟨hd, hdr.mem_left⟩, hdr⟩
    obtain ⟨a, haG, haI, haN⟩ := hhit (D ∩ P.P) hIN (fun _ hz ↦ (ZFSet.mem_inter.mp hz).2) hID
    exact ⟨a, ⟨haG, haN⟩, (ZFSet.mem_inter.mp haI).1⟩

/-- Wrapper around `elemSubmodel_generic_extension` for `IsCountableElemSubmodel`. -/
theorem elemSubmodel_of_isNGenericIn (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {θ N q : ZFSet.{u}} (hθM : θ ∈ M.carrier) (hθReg : IsRegularCardinalIn M.carrier θ)
    (hWθ : ZFSet.omega.{u} ∈ θ)
    (hPowH : TransitiveModel.powersetIn M.carrier poset.P ∈ heredCardLtIn M.carrier θ)
    (hEl : IsCountableElemSubmodel M.carrier N (heredCardLtIn M.carrier θ))
    (hPN : poset.P ∈ N) (hLeN : poset.le ∈ N)
    (hqGen : IsNGenericIn M.carrier poset N q)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (hqG : q ∈ G) :
    IsCountableElemSubmodel (M.extend poset hG).carrier
      (genericSubmodel poset N G) (heredCardLtIn (M.extend poset hG).carrier θ) :=
  elemSubmodel_generic_extension M poset hθM hθReg hWθ hPowH hEl hPN hLeN hqGen hG hqG

end TopologyByExample.Forcing.Tools
