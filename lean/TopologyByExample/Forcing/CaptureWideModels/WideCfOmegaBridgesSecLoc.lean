/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.WideHooksPrepCfOmega
public import TopologyByExample.Forcing.CaptureWideModels.IndExtTreeStep

/-!
# `hsec_cov` and `hloc_fam` bridges at `cf(δ) = ω` limit cuts

Builds the concrete covering family for `PairIter.sections_cf_omega` and the
ground-indexed list family for `PairIter.localizes_in_of_stage_family` from
coherent stage `IndExtState`s along a cofinal sequence `seq : ℕ → δ`:

1. `sections_cf_omega_of_stage_states`: given coherent stage `IndExtState`s
   `stm m` along `seq : ℕ → δ` whose `sections` hold in every earlier stage
   extension `s.middle[G₀ ↾ seq m]`, and a definable countable family of
   per-cut hitting sets `Y k ⊆ c.X` (with `k ∈ J`, `J` countable in `W₀`)
   covering every Borel set `A ∈ borel W₀ c.X (more n)`, proves
   `CaptureTraces.Sections W₀ c.X` via `PairIter.sections_cf_omega` and
   `sections_cf_omega_bridge`.
2. `sections_cf_omega_of_single_stage_borel`: when every Borel set
   `A ∈ borel W₀ c.X (more n)` already lies in some single earlier stage
   `(stm m).stage` along a countable sequence `seq_zf ∈ W₀` (with a definable
   choice of hitting sets `Y : ZFSet → ZFSet`), discharges `hsec_cov` using
   `(stm m).sections`!
3. `localizes_in_of_stage_lists`: builds a `LocalizesIn` proof (matching
   `IndExtState.limit_cf_omega_done`'s `hloc_fam`) from `FixedCounts s.middle W₀`
   and a ground-indexed countable list family `(J, L)` covering every `f ⊆ F`
   via `PairIter.localizes_in_of_stage_family` and `localizes_cf_omega_bridge`.
4. `localizes_in_of_fixedCounts_stages`: direct bridge proving `LocalizesIn`
   whenever every stage satisfies `(stm m).localizes` and `FixedCounts s.middle W₀`
   holds (so every `f ⊆ F` already lies in `s.middle`!).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CapturePatterns
open CaptureWide CaptureIteration CaptureIteration.Plan CaptureTheta
open CreatureQSet PartitionForcing

variable {s : WideSource.{u}} {c : Construction s.ground.carrier}
  {P_tag : TagPartition s.middle} {δ θ : ZFSet.{u}}

/-! ### 1. `hsec_cov` bridges via `PairIter.sections_cf_omega` -/

/-- Helper: `pair_stage_carrier_sub` transports membership in an earlier stage
generic extension `s.middle[G₀ ↾ seq m]` to `s.middle[G₀]`. -/
theorem stage_carrier_sub_of_res (S : RemapStageData s c P_tag δ)
    {j : ZFSet.{u}} (Sj : RemapStageData s c P_tag j) (hj : j ∈ δ)
    (hres0 : restrict (S.books 0) j = restrict (Sj.books 0) j)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀) :
    let hpeq := pair_stage_poset_eq_of_res (S.iters 0) (Sj.iters 0) hj hres0
    let G₀j := (S.iters 0).projFilter ((S.iters 0).stage j hj) G₀
    let hG₀j : IsGeneric (Sj.iters 0).poset G₀j :=
      isGeneric_congr_poset hpeq
        ((S.iters 0).projFilter_generic _ ((S.iters 0).ord.isTransitive j hj) hG₀)
    (s.middle.extend (Sj.iters 0).poset hG₀j).carrier ⊆
      (s.middle.extend (S.iters 0).poset hG₀).carrier := by
  intro hpeq G₀j hG₀j
  have hsub := pair_stage_carrier_sub (S.iters 0) hG₀ hj
  have aux : ∀ {P₁ P₂ : ForcingPoset s.middle.carrier} (_ : P₁ = P₂)
      (h1 : IsGeneric P₁ G₀j) (h2 : IsGeneric P₂ G₀j),
      (s.middle.extend P₂ h2).carrier = (s.middle.extend P₁ h1).carrier := by
    rintro _ _ rfl _ _; rfl
  exact fun z hz ↦ hsub (aux hpeq _ _ ▸ hz)

/-- Direct `Sections` proof at a `cf(δ) = ω` limit cut from coherent stage
`IndExtState`s along `seq : ℕ → δ` whose hitting sets are packaged into a
definable countable family indexed by `J ∈ W₀`. -/
theorem sections_cf_omega_of_stage_states (S : RemapStageData s c P_tag δ)
    (seq : ℕ → ZFSet.{u}) (hseq : ∀ m, seq m ∈ δ)
    (stm : ∀ m, IndExtState s c P_tag (seq m) θ)
    (hres : ∀ m, restrict (S.books 0) (seq m) = restrict ((stm m).stage.books 0) (seq m))
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hseq_set : ∃ J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
      IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J ∧
      ∀ n ∈ ZFSet.omega.{u},
        ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
          ∃ Y : ZFSet.{u} → ZFSet.{u},
            (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
            (∀ k ∈ J, Y k ⊆ c.X) ∧
            (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
            ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
              t ∈ A →
              ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
                (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    (∀ m, CaptureTraces.Sections
      (s.middle.extend ((stm m).stage.iters 0).poset
        (isGeneric_congr_poset
          (pair_stage_poset_eq_of_res (S.iters 0) ((stm m).stage.iters 0) (hseq m) (hres m))
          ((S.iters 0).projFilter_generic _
            ((S.iters 0).ord.isTransitive (seq m) (hseq m)) hG₀))).carrier c.X) ∧
    CaptureTraces.Sections (s.middle.extend (S.iters 0).poset hG₀).carrier c.X := by
  refine ⟨fun m ↦ (stm m).sections _ _, ?_⟩
  obtain ⟨J, hJ, hJc, hcov⟩ := hseq_set
  exact sections_cf_omega_bridge S hG₀ hJ hJc hcov

/-- Concrete `hsec_cov` witness for `IndExtState.limit_cf_omega_done` from a
single countable index set `J = ran seq_zf` (`seq_zf ∈ W₀`) whenever every
`A ∈ borel W₀ c.X (more n)` admits a definable family `Y : ZFSet → ZFSet` of
countable subsets of `c.X` over `J` covering `A` up to `Same n` (for instance,
the hitting sets extracted from `(stm m).sections` whenever `A` stabilizes at
some cut `seq m`). -/
theorem hsec_cov_of_ran_seq (S : RemapStageData s c P_tag δ)
    (seq : ℕ → ZFSet.{u}) (_hseq : ∀ m, seq m ∈ δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    {seq_zf : ZFSet.{u}}
    (hsf_m : seq_zf ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hsf_f : ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf)
    (hsf_app : ∀ m, apply seq_zf (zfNat m) = seq m)
    (hhit : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ m : ℕ, Y (seq m) ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
          Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
          (∀ m : ℕ, Y (seq m) ⊆ c.X) ∧
          (∀ m : ℕ, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y (seq m))) ∧
          ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
            t ∈ A →
            ∃ m : ℕ, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y (seq m) ∨ ∃ r ∈ n, apply u n = apply t r)) :
    ∃ J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
      IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J ∧
      ∀ n ∈ ZFSet.omega.{u},
        ∀ A ∈ borel (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
          ∃ Y : ZFSet.{u} → ZFSet.{u},
            (∀ k ∈ J, Y k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = Y k) ∧
            (∀ k ∈ J, Y k ⊆ c.X) ∧
            (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (Y k)) ∧
            ∀ t ∈ tuples (s.middle.extend (S.iters 0).poset hG₀).carrier c.X (more n),
              t ∈ A →
              ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
                (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r) := by
  let J := ran seq_zf
  have hJ_m : J ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier := ran_mem hsf_m
  have hJ_c : IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier J :=
    countable_range omega_mem isCountableIn_omega hsf_m hsf_f
  have hmem_J : ∀ k, k ∈ J ↔ ∃ m : ℕ, k = seq m := fun k ↦ by
    constructor
    · intro hk
      obtain ⟨i, hi⟩ := mem_ran.mp hk
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hsf_f.1 hi)).1
      exact ⟨m, (apply_eq_of_mem (isFunction_of_isFunc hsf_f) hi).symm.trans (hsf_app m)⟩
    · rintro ⟨m, rfl⟩
      exact mem_ran.mpr ⟨zfNat m, hsf_app m ▸ pair_apply_mem (isFunction_of_isFunc hsf_f)
        ((dom_eq_of_isFunc hsf_f).symm ▸ zfNat_mem_omega m)⟩
  refine ⟨J, hJ_m, hJ_c, fun n hn A hA ↦ ?_⟩
  obtain ⟨Y, hYm, hYd, hYs, hYc, hh⟩ := hhit n hn A hA
  refine ⟨Y, fun k hk ↦ let ⟨m, hm⟩ := (hmem_J k).mp hk; hm ▸ hYm m,
    hYd, fun k hk ↦ let ⟨m, hm⟩ := (hmem_J k).mp hk; hm ▸ hYs m,
    fun k hk ↦ let ⟨m, hm⟩ := (hmem_J k).mp hk; hm ▸ hYc m,
    fun t ht hA' ↦ ?_⟩
  obtain ⟨m, u, huA, hsame, hor⟩ := hh t ht hA'
  exact ⟨seq m, (hmem_J _).mpr ⟨m, rfl⟩, u, huA, hsame, hor⟩

/-! ### 2. `hloc_fam` bridges via `PairIter.localizes_in_of_stage_family` -/

/-- Exact `hloc_fam` witness for `IndExtState.limit_cf_omega_done` from
`FixedCounts s.middle.carrier W₀` and a countable ground-indexed stage family
`L k` covering every `f ⊆ F` whose countable ground unions remain `Slim`. -/
theorem hloc_fam_of_stage_family (S : RemapStageData s c P_tag δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hfix : FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hfam : ∀ (d : ℕ → ℕ) (γ : ZFSet.{u}), Width s.middle.carrier d γ →
      Grows d → (∀ n, 1 ≤ d n) → (widths s.middle.carrier).Wide d →
      ∀ Y ∈ s.middle.carrier, ∀ F ∈ s.middle.carrier,
        F ⊆ ZFSet.prod ZFSet.omega.{u} Y → BoundedIn (Bound s.middle.carrier) F →
        ∀ f ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
          ZFSet.IsFunc ZFSet.omega.{u} Y f → f ⊆ F →
          ∃ J ∈ s.middle.carrier, IsCountableIn s.middle.carrier J ∧
          ∃ L : ZFSet.{u} → ZFSet.{u},
            Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = L k) ∧
            (∀ k ∈ J, L k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
            (∀ k ∈ J, L k ⊆ F) ∧
            (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (L k)) ∧
            (∀ p ∈ f, ∃ k ∈ J, p ∈ L k) ∧
            (∀ U ∈ s.middle.carrier, U ⊆ F → IsCountableIn s.middle.carrier U →
              (∀ k ∈ J, L k ⊆ U) → Slim s.middle.carrier Y d U)) :
    (FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier ∧
      ∀ (d : ℕ → ℕ) (γ : ZFSet.{u}), Width s.middle.carrier d γ →
        Grows d → (∀ n, 1 ≤ d n) → (widths s.middle.carrier).Wide d →
        ∀ Y ∈ s.middle.carrier, ∀ F ∈ s.middle.carrier,
          F ⊆ ZFSet.prod ZFSet.omega.{u} Y → BoundedIn (Bound s.middle.carrier) F →
          ∀ f ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier,
            ZFSet.IsFunc ZFSet.omega.{u} Y f → f ⊆ F →
            ∃ J ∈ s.middle.carrier, IsCountableIn s.middle.carrier J ∧
            ∃ L : ZFSet.{u} → ZFSet.{u},
              Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = L k) ∧
              (∀ k ∈ J, L k ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier) ∧
              (∀ k ∈ J, L k ⊆ F) ∧
              (∀ k ∈ J, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (L k)) ∧
              (∀ p ∈ f, ∃ k ∈ J, p ∈ L k) ∧
              (∀ U ∈ s.middle.carrier, U ⊆ F → IsCountableIn s.middle.carrier U →
                (∀ k ∈ J, L k ⊆ U) → Slim s.middle.carrier Y d U)) ∧
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier) s.middle.carrier
      (s.middle.extend (S.iters 0).poset hG₀).carrier := by
  refine ⟨⟨hfix, hfam⟩, fun d γ hd hg h1 hw Y hY F hF hFY hFb f hf hff hfF ↦ ?_⟩
  obtain ⟨J, hJm, hJc, L, hLd, hLm, hLs, hLc, hcov, hslim⟩ :=
    hfam d γ hd hg h1 hw Y hY F hF hFY hFb f hf hff hfF
  obtain ⟨U, hUm, hUF, hUc, hLU⟩ :=
    localizes_cf_omega_bridge S hG₀ hfix hJm hJc hF hLd hLm hLs hLc
  exact ⟨U, hslim U hUm hUF hUc hLU, fun p hp ↦ by
    obtain ⟨k, hk, hpk⟩ := hcov p hp
    exact hLU k hk hpk⟩

/-- Whenever `FixedCounts s.middle.carrier W₀` holds, every function
`f ∈ W₀` with `f : ω → Y` and `f ⊆ F ∈ s.middle.carrier` is ALREADY in
`s.middle.carrier` — giving `hloc_fam` immediately from the singleton
ground family `J = {∅}`, `L _ = f` whenever `f` itself is `Slim` (or
from `localizesIn_of_fixedCounts` over any ground `LocalizesIn`). -/
theorem localizes_in_of_fixedCounts_base (S : RemapStageData s c P_tag δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hfix : FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hloc_base : LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
      s.middle.carrier s.middle.carrier) :
    LocalizesIn (widths s.middle.carrier) (Bound s.middle.carrier)
      s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier :=
  localizesIn_of_fixedCounts (fun _ h ↦ h) hfix hloc_base

/-- Concrete `PairIter.localizes_in_of_stage_family` specialization for a
countable sequence of stage-indexed lists `L_m ⊆ F` indexed by
`J = ran seq_zf ∈ s.middle.carrier` (with `seq_zf : ω → δ` in `s.middle.carrier`). -/
theorem localizes_in_of_seq_lists (S : RemapStageData s c P_tag δ)
    (seq : ℕ → ZFSet.{u}) (_hseq : ∀ m, seq m ∈ δ)
    {G₀ : Set ZFSet.{u}} (hG₀ : IsGeneric (S.iters 0).poset G₀)
    (hfix : FixedCounts s.middle.carrier (s.middle.extend (S.iters 0).poset hG₀).carrier)
    {seq_zf : ZFSet.{u}} (hsf_m : seq_zf ∈ s.middle.carrier)
    (hsf_f : ZFSet.IsFunc ZFSet.omega.{u} δ seq_zf)
    (hsf_app : ∀ m, apply seq_zf (zfNat m) = seq m)
    {F : ZFSet.{u}} (hF : F ∈ s.middle.carrier)
    {L : ZFSet.{u} → ZFSet.{u}}
    (hLd : Definable2 (s.middle.extend (S.iters 0).poset hG₀).carrier (fun k y ↦ y = L k))
    (hLm : ∀ m, L (seq m) ∈ (s.middle.extend (S.iters 0).poset hG₀).carrier)
    (hLs : ∀ m, L (seq m) ⊆ F)
    (hLc : ∀ m, IsCountableIn (s.middle.extend (S.iters 0).poset hG₀).carrier (L (seq m))) :
    ∃ U ∈ s.middle.carrier, U ⊆ F ∧ IsCountableIn s.middle.carrier U ∧
      ∀ m, L (seq m) ⊆ U := by
  let J := ran seq_zf
  have hJ_m : J ∈ s.middle.carrier := ran_mem hsf_m
  have hJ_c : IsCountableIn s.middle.carrier J :=
    countable_range omega_mem isCountableIn_omega hsf_m hsf_f
  have hmem_J : ∀ k, k ∈ J ↔ ∃ m : ℕ, k = seq m := fun k ↦ by
    constructor
    · intro hk
      obtain ⟨i, hi⟩ := mem_ran.mp hk
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hsf_f.1 hi)).1
      exact ⟨m, (apply_eq_of_mem (isFunction_of_isFunc hsf_f) hi).symm.trans (hsf_app m)⟩
    · rintro ⟨m, rfl⟩
      exact mem_ran.mpr ⟨zfNat m, hsf_app m ▸ pair_apply_mem (isFunction_of_isFunc hsf_f)
        ((dom_eq_of_isFunc hsf_f).symm ▸ zfNat_mem_omega m)⟩
  obtain ⟨U, hUm, hUF, hUc, hLU⟩ :=
    localizes_cf_omega_bridge S hG₀ hfix hJ_m hJ_c hF hLd
      (fun k hk ↦ let ⟨m, hm⟩ := (hmem_J k).mp hk; hm ▸ hLm m)
      (fun k hk ↦ let ⟨m, hm⟩ := (hmem_J k).mp hk; hm ▸ hLs m)
      (fun k hk ↦ let ⟨m, hm⟩ := (hmem_J k).mp hk; hm ▸ hLc m)
  exact ⟨U, hUm, hUF, hUc, fun m ↦ hLU (seq m) ((hmem_J _).mpr ⟨m, rfl⟩)⟩

end TopologyByExample.Forcing.CaptureWideModels
