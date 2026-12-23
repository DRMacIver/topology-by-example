/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.NoTreeElim
import TopologyByExample.Forcing.CaptureHull.Formula
import TopologyByExample.Forcing.CaptureTargets.Targets
import TopologyByExample.Forcing.CaptureMarks.Destruction
import TopologyByExample.Forcing.CaptureTransition.Marking
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.SuslinNSVModel

/-!
# Final Souslin-tree elimination (`no_binary_souslin_tree_final`)

Combines `NoTreeElim` with `CaptureSymmetry.SourceData.symmetry`,
`CaptureFinal.NoTreeReflect`, `CaptureFinal.NoTree.equiv_of_same_at_cut`,
`CaptureMarks.Sound.destroys`, and `prod_generic_comm` to prove
`no_binary_souslin_tree_final`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull CaptureSymmetry CaptureMixed CaptureStages
open CaptureThreads CaptureCuts CaptureMarks CaptureEvents TreePoset ZFFormula

variable {M : CTM.{u}}

/-- Collect the second projections (forcing conditions) appearing in a name `η` of size
at most `ℵ₁`. -/
theorem ran_name_small {V : Set ZFSet.{u}} [TransitiveModel V] {P η : ZFSet.{u}}
    (hηV : η ∈ V) (hηN : IsName P η)
    (hηsz : HasInjectionIn V η (aleph1In V)) :
    ran η ∈ V ∧ ran η ⊆ P ∧ HasInjectionIn V (ran η) (aleph1In V) := by
  refine ⟨ran_mem hηV, fun p hp ↦ ?_, ?_⟩
  · obtain ⟨σ, hσp⟩ := mem_ran.mp hp
    obtain ⟨σ', p', he, hp', -⟩ := isName_iff.mp hηN _ hσp
    exact (ZFSet.pair_inj.mp he).2 ▸ hp'
  · let g := ZFSet.pairSep (fun pr p ↦ ∃ σ ∈ V, pr = ZFSet.pair σ p) η (ran η)
    have hgV : g ∈ V := pairSep_mem (by zfdef) hηV (ran_mem hηV)
    have hsurj : HasSurjectionIn V η (ran η) := by
      refine ⟨g, hgV, ⟨Filling.pairSep_subset, fun pr hpr ↦ ?_⟩, fun p hp ↦ ?_⟩
      · obtain ⟨σ, p, rfl, _, _⟩ := isName_iff.mp hηN _ hpr
        have hσV : σ ∈ V := memT' (memT' (memT' hηV hpr) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        exact ⟨p, Filling.pair_mem_pairSep.mpr ⟨hpr, mem_ran.mpr ⟨σ, hpr⟩, σ, hσV, rfl⟩,
          fun p' hp' ↦ by
            obtain ⟨σ', _, he⟩ := (Filling.pair_mem_pairSep.mp hp').2.2
            exact (ZFSet.pair_inj.mp he).2.symm⟩
      · obtain ⟨σ, hσp⟩ := mem_ran.mp hp
        have hσV : σ ∈ V := memT' (memT' (memT' hηV hσp) (ZFSet.mem_pair.mpr (.inl rfl)))
          (ZFSet.mem_singleton.mpr rfl)
        exact ⟨ZFSet.pair σ p, hσp, Filling.pair_mem_pairSep.mpr ⟨hσp, hp, σ, hσV, rfl⟩⟩
    exact hasInjectionIn_trans (ran_mem hηV) hηV aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hηV) hηV hsurj) hηsz

/-- A nice name whose top-level pairs have the form `(check one x, p)` with `p ∈ Q`
is a `Q`-name whenever `one ∈ Q`. -/
theorem isName_nice_of_subset {Q one η : ZFSet.{u}} (ho : one ∈ Q)
    (hpair : ∀ z ∈ η, ∃ x, ∃ p ∈ Q, z = ZFSet.pair (check one x) p) :
    IsName Q η :=
  isName_iff.mpr fun z hz ↦ by
    obtain ⟨x, p, hp, rfl⟩ := hpair z hz
    exact ⟨check one x, p, rfl, hp, isName_check ho x⟩

/-- Union of two sets of size `≤ ℵ₁` has size `≤ ℵ₁`. -/
theorem union_size_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] {A B : ZFSet.{u}}
    (hAV : A ∈ V) (hBV : B ∈ V)
    (hAsz : HasInjectionIn V A (aleph1In V)) (hBsz : HasInjectionIn V B (aleph1In V)) :
    HasInjectionIn V (A ∪ B) (aleph1In V) :=
  hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    hAV hBV hAsz hBsz

/-- Singleton has size `≤ ℵ₁`. -/
theorem singleton_size_aleph1 {V : Set ZFSet.{u}} [TransitiveModel V] {x : ZFSet.{u}}
    (hxV : x ∈ V) : HasInjectionIn V {x} (aleph1In V) :=
  hasInjectionIn_trans (singleton_mem hxV) omega_mem aleph1In_mem
    (isCountableIn_singleton hxV) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- A subset of `prod (aleph1In V) B` whose projection to `aleph1In V` is injective (i.e. a
partial function from `aleph1In V` to `B`) has size at most `aleph1In V`. -/
theorem func_on_aleph1_size {V : Set ZFSet.{u}} [TransitiveModel V] {f : ZFSet.{u}}
    (hfV : f ∈ V) (hf_fn : IsFunction f) (hf_dom : dom f ⊆ aleph1In V) :
    HasInjectionIn V f (aleph1In V) := by
  let g := ZFSet.pairSep (fun p ξ ↦ ∃ b ∈ V, p = ZFSet.pair ξ b) f (aleph1In V)
  refine ⟨g, pairSep_mem (by zfdef) hfV aleph1In_mem, ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩,
    fun p₁ hp₁ p₂ hp₂ ξ _ h₁ h₂ ↦ ?_⟩
  · obtain ⟨ξ, b, rfl⟩ := hf_fn.1 p hp
    have hbV : b ∈ V := memT' (memT' (memT' hfV hp) (ZFSet.mem_pair.mpr (.inr rfl)))
      (ZFSet.mem_pair.mpr (.inr rfl))
    exact ⟨ξ, Filling.pair_mem_pairSep.mpr ⟨hp, hf_dom (mem_dom.mpr ⟨b, hp⟩), b, hbV, rfl⟩,
      fun ξ' hξ' ↦ by
        obtain ⟨b', _, he⟩ := (Filling.pair_mem_pairSep.mp hξ').2.2
        exact (ZFSet.pair_inj.mp he).1.symm⟩
  · obtain ⟨b₁, _, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
    obtain ⟨b₂, _, rfl⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
    exact congrArg (ZFSet.pair ξ) (hf_fn.2 ξ b₁ b₂ hp₁ hp₂)

/-- `check one` is injective. -/
private theorem check_inj' (one : ZFSet.{u}) {x y : ZFSet.{u}}
    (h : check one x = check one y) : x = y := by
  induction x using ZFSet.inductionOn generalizing y with
  | h x ih =>
    ext z; constructor
    · intro hz
      obtain ⟨w, hwy, he⟩ := mem_check.mp (h ▸ mem_check.mpr ⟨z, hz, rfl⟩)
      exact (ih z hz (ZFSet.pair_inj.mp he).1) ▸ hwy
    · intro hz
      obtain ⟨w, hwx, he⟩ := mem_check.mp (h.symm ▸ mem_check.mpr ⟨z, hz, rfl⟩)
      exact (ih w hwx (ZFSet.pair_inj.mp he).1.symm) ▸ hwx

/-- Every binary sequence of height `< ω₁` added by a `NoNew` forcing preserving `ω₁`
already lies in `binPairs V`. -/
theorem souslin_subset_binPairs_ground {V : CTM.{u}} {Q : ForcingPoset V.carrier}
    (hno : NoNewReals.NoNew Q) {J : Set ZFSet.{u}} (hJ : IsGeneric Q J)
    (h1 : aleph1In (V.extend Q hJ).carrier = aleph1In V.carrier)
    {T : ZFSet.{u}} (hTU : T ∈ (V.extend Q hJ).carrier)
    (hT : IsBinarySouslinTreeIn (V.extend Q hJ).carrier T) :
    T ⊆ binPairs V.carrier := by
  let U := (V.extend Q hJ).carrier
  let : TransitiveModel V.carrier := V.model
  let : TransitiveModel U := (V.extend Q hJ).model
  have hsub : V.carrier ⊆ U := subset_genericExtension Q hJ.one_mem
  intro t ht
  obtain ⟨α, hα1, hf⟩ := hT.1 t ht
  have hαV : α ∈ V.carrier := memT' aleph1In_mem (show α ∈ aleph1In V.carrier from h1 ▸ hα1)
  have htU : t ∈ U := memT' hTU ht
  have ht_cnt : IsCountableIn U t := by
    let g := ZFSet.pairSep (fun p β ↦ ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair β b) t α
    have hgU : g ∈ U := pairSep_mem (by
      have := hsub (memT' omega_mem (zfNat_mem_omega 2)); zfdef) htU (hsub hαV)
    refine isCountableIn_of_hasInjectionIn htU (hsub hαV)
      ⟨g, hgU, ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩, fun p₁ hp₁ p₂ hp₂ β _ h₁ h₂ ↦ ?_⟩
      (hasInjectionIn_of_mem_cardSuccIn omega_mem (show α ∈ aleph1In U from hα1))
    · obtain ⟨β, hβ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
      exact ⟨β, Filling.pair_mem_pairSep.mpr ⟨hp, hβ, b, hb, rfl⟩, fun γ hγ ↦ by
        obtain ⟨b', _, he⟩ := (Filling.pair_mem_pairSep.mp hγ).2.2
        exact (ZFSet.pair_inj.mp he).1.symm⟩
    · obtain ⟨b₁, _, rfl⟩ := (Filling.pair_mem_pairSep.mp h₁).2.2
      obtain ⟨b₂, _, he⟩ := (Filling.pair_mem_pairSep.mp h₂).2.2
      rw [he]
      have hβ := (ZFSet.pair_mem_prod.mp (hf.1 hp₁)).1
      obtain ⟨_, _, hu⟩ := hf.2 β hβ
      have hp₂' : ZFSet.pair β b₂ ∈ t := by rw [← he]; exact hp₂
      exact congrArg (ZFSet.pair β) ((hu b₁ hp₁).trans (hu b₂ hp₂').symm)
  have ht_sub : t ⊆ ZFSet.prod (aleph1In V.carrier) (zfNat.{u} 2) := fun z hz ↦ by
    obtain ⟨β, hβ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    have hα1' : α ∈ aleph1In V.carrier := h1 ▸ hα1
    exact ZFSet.pair_mem_prod.mpr
      ⟨isOrdinal_aleph1In.mem_trans hβ hα1', hb⟩
  have hPV : ZFSet.prod (aleph1In V.carrier) (zfNat.{u} 2) ∈ V.carrier :=
    prod_mem aleph1In_mem (memT' omega_mem (zfNat_mem_omega 2))
  exact (mem_powersetIn hPV).mpr ⟨hno J hJ _ hPV t htU ht_sub ht_cnt, ht_sub⟩

/-- Helper: reconstruct `τ_T` inside any transitive model `W_star` containing `W_{i₁}`, `S_flat`,
`ζ_graph`, and `ν_graph`. -/
private theorem reconstruct_tree_name {W_κ W_star : Set ZFSet.{u}}
    [TransitiveModel W_κ] [TransitiveModel W_star]
    {S τ_T fS gT S_flat ζ_graph ν_graph e_tc P₁P one : ZFSet.{u}}
    (h1_eq : aleph1In W_star = aleph1In W_κ)
    (h2_mem : zfNat.{u} 2 ∈ W_star)
    (hone_mem : one ∈ W_star)
    (hP1_mem : P₁P ∈ W_star)
    (he_tc_mem : e_tc ∈ W_star)
    (hSf_mem : S_flat ∈ W_star)
    (hζ_mem : ζ_graph ∈ W_star)
    (hν_mem : ν_graph ∈ W_star)
    (hSbp : ∀ s ∈ S, s ∈ powersetIn W_κ (ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2)))
    (hfSf : ZFSet.IsFunc (aleph1In W_κ) S fS)
    (hfSs : ∀ x ∈ S, ∃ ξ ∈ aleph1In W_κ, ZFSet.pair ξ x ∈ fS)
    (hgTf : ZFSet.IsFunc (aleph1In W_κ) τ_T gT)
    (hgTs : ∀ z ∈ τ_T, ∃ ξ ∈ aleph1In W_κ, ZFSet.pair ξ z ∈ gT)
    (hτPairs : ∀ z ∈ τ_T, ∃ x ∈ S, ∃ r ∈ P₁P, z = ZFSet.pair (check one x) r)
    (hSf_mem_iff : ∀ ζ q, q ∈ ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2) → ζ ∈ aleph1In W_κ →
      (ZFSet.pair ζ q ∈ S_flat ↔ q ∈ apply fS ζ))
    (hζ_iff : ∀ ξ ζ, ZFSet.pair ξ ζ ∈ ζ_graph ↔
      ξ ∈ aleph1In W_κ ∧ ζ ∈ aleph1In W_κ ∧
      (∃ x ∈ S, ∃ r ∈ P₁P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x) ∧
      ∀ ζ' ∈ ζ, ¬ ∃ x ∈ S, ∃ r ∈ P₁P,
        apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ' = x)
    (hνf : ZFSet.IsFunc (aleph1In W_κ) (ZFSet.prod (aleph1In W_κ) e_tc) ν_graph → True)
    (hν_fn : IsFunction ν_graph)
    (hν_dom : dom ν_graph = aleph1In W_κ)
    (hν_rel : ∀ ξ ∈ aleph1In W_κ, ∃ x ∈ S, ∃ r ∈ P₁P,
      apply gT ξ = ZFSet.pair (check one x) r ∧ ZFSet.pair (apply ν_graph ξ) r ∈ e_tc)
    (he_tc_uniq : ∀ ν r₁ r₂, ZFSet.pair ν r₁ ∈ e_tc → ZFSet.pair ν r₂ ∈ e_tc → r₁ = r₂) :
    τ_T ∈ W_star := by
  let _ := hνf
  have h1_mem : aleph1In W_κ ∈ W_star := h1_eq ▸ aleph1In_mem
  let hck : Definable2 W_star (fun x c ↦ c = check one x) := definable2_check hone_mem
  let recPair (ξ pr : ZFSet.{u}) : Prop :=
    ∃ ζ ∈ aleph1In W_κ, ZFSet.pair ξ ζ ∈ ζ_graph ∧
    ∃ x ∈ W_star,
      (∀ q ∈ W_star, q ∈ x ↔ q ∈ ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2) ∧
        ZFSet.pair ζ q ∈ S_flat) ∧
    ∃ ν ∈ W_star, ZFSet.pair ξ ν ∈ ν_graph ∧
    ∃ r ∈ P₁P, ZFSet.pair ν r ∈ e_tc ∧ pr = ZFSet.pair (check one x) r
  have hrec_def : Definable2 W_star recPair := by
    have := h1_mem; have := hζ_mem; have := hSf_mem
    have := prod_mem h1_mem h2_mem
    have := hν_mem; have := hP1_mem; have := he_tc_mem
    have hd : Definable2 W_star fun ξ pr ↦
        ∃ ζ ∈ aleph1In W_κ, ZFSet.pair ξ ζ ∈ ζ_graph ∧
        ∃ x ∈ W_star,
          (∀ q ∈ W_star, q ∈ x ↔ q ∈ ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2) ∧
            ZFSet.pair ζ q ∈ S_flat) ∧
        ∃ ν ∈ W_star, ZFSet.pair ξ ν ∈ ν_graph ∧
        ∃ r ∈ P₁P, ZFSet.pair ν r ∈ e_tc ∧
          ∃ c ∈ W_star, c = check one x ∧ pr = ZFSet.pair c r := by zfdef [hck]
    exact hd.of_iff fun _ _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
      and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦ exists_congr fun _ ↦ and_congr_right fun _ ↦
      and_congr_right fun _ ↦
        ⟨fun ⟨_, _, he, hpr⟩ ↦ he ▸ hpr,
         fun hpr ↦ ⟨check one x, check_mem hone_mem hx, rfl, hpr⟩⟩
  have hrec_iff {ξ pr : ZFSet.{u}} (hξ : ξ ∈ aleph1In W_κ) :
      recPair ξ pr ↔ pr = apply gT ξ := by
    constructor
    · rintro ⟨ζ, hζ1, hξζ, x, hxS', hxiff, ν, _, hξν, r, _, hνr, rfl⟩
      obtain ⟨_, _, ⟨x₀, _, r₀, _, hg₀, hfx₀⟩, _⟩ := (hζ_iff ξ ζ).mp hξζ
      have hfx : x = apply fS ζ := by
        have hfxS : apply fS ζ ∈ S := apply_mem_codomain hfSf hζ1
        have hfx_sub := ((mem_powersetIn (prod_mem aleph1In_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mp (hSbp _ hfxS)).2
        ext q; by_cases hq : q ∈ W_star
        · rw [hxiff q hq]
          exact ⟨fun ⟨hp, hs⟩ ↦ (hSf_mem_iff ζ q hp hζ1).mp hs,
            fun hq' ↦ ⟨hfx_sub hq', (hSf_mem_iff ζ q (hfx_sub hq') hζ1).mpr hq'⟩⟩
        · exact ⟨fun h ↦ (hq (memT' hxS' h)).elim,
            fun h ↦ (hq (memT' (prod_mem h1_mem h2_mem) (hfx_sub h))).elim⟩
      have hνeq : ν = apply ν_graph ξ := (apply_eq_of_mem hν_fn hξν).symm
      obtain ⟨_, _, r₁, _, hg₁, hνe⟩ := hν_rel ξ hξ
      have hr₁_eq : r₁ = r₀ := (ZFSet.pair_inj.mp (hg₁.symm.trans hg₀)).2
      have hreq : r = r₀ := (he_tc_uniq ν r r₁ hνr (hνeq ▸ hνe)).trans hr₁_eq
      rw [hfx, hfx₀, hreq, hg₀]
    · rintro rfl
      have hm_ex : ∃ ζ ∈ aleph1In W_κ,
          ∃ x ∈ S, ∃ r ∈ P₁P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x := by
        obtain ⟨x, hxS, r, hrP, hge⟩ := hτPairs (apply gT ξ) (apply_mem_codomain hgTf hξ)
        obtain ⟨ζ, hζ1, hζx⟩ := hfSs x hxS
        exact ⟨ζ, hζ1, x, hxS, r, hrP, hge, apply_eq_of_mem (isFunction_of_isFunc hfSf) hζx⟩
      obtain ⟨ζ, hζ1, hζm, hζmin⟩ := exists_mem_min_ord isOrdinal_aleph1In hm_ex
      obtain ⟨x, hxS, r, hrP, hge, hfx⟩ := hζm
      have hξζ : ZFSet.pair ξ ζ ∈ ζ_graph :=
        (hζ_iff ξ ζ).mpr ⟨hξ, hζ1, ⟨x, hxS, r, hrP, hge, hfx⟩, hζmin⟩
      let x_rec := ZFSet.sep (fun q ↦ ZFSet.pair ζ q ∈ S_flat)
        (ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2))
      have hx_rec_W : x_rec ∈ W_star :=
        sep_mem_of_definable (by have := hSf_mem; have := memT' h1_mem hζ1; zfdef)
          (prod_mem h1_mem h2_mem)
      have hx_eq : x_rec = x := by
        have hx_sub := ((mem_powersetIn (prod_mem aleph1In_mem
          (TransitiveModel.trans omega_mem (zfNat_mem_omega 2)))).mp (hSbp _ hxS)).2
        ext q; rw [ZFSet.mem_sep]
        exact ⟨fun ⟨hp, hs⟩ ↦ hfx ▸ (hSf_mem_iff ζ q hp hζ1).mp hs,
          fun hq ↦ ⟨hx_sub hq, (hSf_mem_iff ζ q (hx_sub hq) hζ1).mpr (hfx.symm ▸ hq)⟩⟩
      let ν := apply ν_graph ξ
      have hξν : ZFSet.pair ξ ν ∈ ν_graph := pair_apply_mem hν_fn (hν_dom.symm ▸ hξ)
      obtain ⟨_, _, r', _, hge', hνr'⟩ := hν_rel ξ hξ
      have hreq : r = r' := (ZFSet.pair_inj.mp (hge.symm.trans hge')).2
      exact ⟨ζ, hζ1, hξζ, x_rec, hx_rec_W, fun _ _ ↦ ZFSet.mem_sep,
        ν, memT' (ran_mem hν_mem) (mem_ran.mpr ⟨ξ, hξν⟩), hξν,
        r, hrP, hreq ▸ hνr', by rw [hx_eq, hge]⟩
  obtain ⟨Rτ, hRτ_star, hRτ_iff⟩ := replacement_of_definable hrec_def h1_mem fun ξ hξ ↦ by
    obtain ⟨g, hge⟩ := mem_dom.mp ((dom_eq_of_isFunc hgTf).symm ▸ hξ)
    have hgeq : g = apply gT ξ := (apply_eq_of_mem (isFunction_of_isFunc hgTf) hge).symm
    obtain ⟨ζ, _, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpr⟩ :=
      (hrec_iff hξ).mpr hgeq
    refine ⟨g, ⟨(hpr ▸ pair_mem (check_mem hone_mem hxS') (memT' hP1_mem hrP)),
      ζ, by assumption, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpr⟩,
      fun g' ⟨_, hg'⟩ ↦ ((hrec_iff hξ).mp hg').trans hgeq.symm⟩
  have hτ_eq_R : τ_T = Rτ := by
    ext pr; rw [hRτ_iff]; constructor
    · intro hpr
      obtain ⟨ξ, hξ, hξpr⟩ := hgTs pr hpr
      have hgeq : pr = apply gT ξ := (apply_eq_of_mem (isFunction_of_isFunc hgTf) hξpr).symm
      obtain ⟨ζ, hζ1, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpe⟩ :=
        (hrec_iff hξ).mpr hgeq
      exact ⟨hpe ▸ pair_mem (check_mem hone_mem hxS') (memT' hP1_mem hrP),
        ξ, hξ, ζ, hζ1, hξζ, x, hxS', hxiff, ν, hνW', hξν, r, hrP, hνr, hpe⟩
    · rintro ⟨_, ξ, hξ, hrec⟩
      rw [(hrec_iff hξ).mp hrec]
      exact apply_mem_codomain hgTf hξ
  exact hτ_eq_R ▸ hRτ_star

/-- Helper: given a nice `hor_κ`-name `η` of size `≤ ℵ₁` whose conditions all lie in a target
poset `Q`, `η` is a nice `Q`-name. -/
private theorem isName_nice_of_ran_subset {N : CTM.{u}} {Q : ForcingPoset N.carrier}
    {η U one : ZFSet.{u}}
    (hone : one = Q.one) (hU : U ⊆ Q.P)
    (hp : ∀ z ∈ η, ∃ x, ∃ p ∈ N.carrier, z = ZFSet.pair (check one x) p)
    (hsub : ran η ⊆ U) : IsName Q.P η :=
  isName_nice_of_subset Q.one_mem_P fun z hz ↦ by
    obtain ⟨x, p, _, he⟩ := hp z hz
    exact ⟨x, p, hU (hsub (mem_ran.mpr ⟨_, he ▸ hz⟩)), hone ▸ he⟩

/-- Helper: bound the conditions appearing in three nice `hor_κ`-names of size `≤ ℵ₁` and a
single condition `p₀_raw` below a common proper cut `i_* ∈ κ` above `i₁`. -/
private theorem exists_cut_for_three_nice_names
    {N₁ : CTM.{u}} {d : CaptureHorizontal.ChainData N₁}
    {κ i₁ p₀_raw η_S η_ζ η_ν : ZFSet.{u}}
    (hκ_eq : d.κ = κ) (hκO : κ.IsOrdinal) (hκ_N : d.κ = aleph2In N₁.carrier)
    (hi₁ : i₁ ∈ κ) (hκδ : κ ∈ d.δ)
    (hp₀_in : p₀_raw ∈ (d.horPoset hκδ).P)
    (hηSN : η_S ∈ N₁.carrier) (hηSisN : IsName (d.horPoset hκδ).P η_S)
    (hηSsz : HasInjectionIn N₁.carrier η_S (aleph1In N₁.carrier))
    (hηSp : ∀ z ∈ η_S, ∃ x, ∃ p ∈ (d.horPoset hκδ).P,
      z = ZFSet.pair (check (d.horPoset hκδ).one x) p)
    (hηζN : η_ζ ∈ N₁.carrier) (hηζisN : IsName (d.horPoset hκδ).P η_ζ)
    (hηζsz : HasInjectionIn N₁.carrier η_ζ (aleph1In N₁.carrier))
    (hηζp : ∀ z ∈ η_ζ, ∃ x, ∃ p ∈ (d.horPoset hκδ).P,
      z = ZFSet.pair (check (d.horPoset hκδ).one x) p)
    (hηνN : η_ν ∈ N₁.carrier) (hηνisN : IsName (d.horPoset hκδ).P η_ν)
    (hηνsz : HasInjectionIn N₁.carrier η_ν (aleph1In N₁.carrier))
    (hηνp : ∀ z ∈ η_ν, ∃ x, ∃ p ∈ (d.horPoset hκδ).P,
      z = ZFSet.pair (check (d.horPoset hκδ).one x) p) :
    ∃ i_star, ∃ _hi_star : i_star ∈ κ, ∃ hi_star_δ : i_star ∈ d.δ,
      i₁ ⊆ i_star ∧
      IsName (d.horPoset hi_star_δ).P η_S ∧
      IsName (d.horPoset hi_star_δ).P η_ζ ∧
      IsName (d.horPoset hi_star_δ).P η_ν ∧
      p₀_raw ∈ (d.horPoset hi_star_δ).P := by
  let : TransitiveModel N₁.carrier := N₁.model
  obtain ⟨hrS_N, hrS_sub, hrS_sz⟩ := ran_name_small hηSN hηSisN hηSsz
  obtain ⟨hrζ_N, hrζ_sub, hrζ_sz⟩ := ran_name_small hηζN hηζisN hηζsz
  obtain ⟨hrν_N, hrν_sub, hrν_sz⟩ := ran_name_small hηνN hηνisN hηνsz
  let U_cond := ({p₀_raw} ∪ ran η_S) ∪ (ran η_ζ ∪ ran η_ν)
  have hp₀N : p₀_raw ∈ N₁.carrier := memT' (d.horPoset hκδ).P_mem hp₀_in
  have hUc_N : U_cond ∈ N₁.carrier :=
    union_mem (union_mem (singleton_mem hp₀N) hrS_N) (union_mem hrζ_N hrν_N)
  have hUc_sub : U_cond ⊆ (d.horPoset (ZFSet.mem_insert d.κ d.κ)).P := fun p hp ↦ by
    have hp' : p ∈ (d.horPoset hκδ).P := by
      rcases ZFSet.mem_union.mp hp with hp | hp <;> rcases ZFSet.mem_union.mp hp with hp | hp
      · exact (ZFSet.mem_singleton.mp hp) ▸ hp₀_in
      · exact hrS_sub hp
      · exact hrζ_sub hp
      · exact hrν_sub hp
    change p ∈ (d.horPoset (ZFSet.mem_insert d.κ d.κ)).P
    have he : d.horPoset (ZFSet.mem_insert d.κ d.κ) = d.horPoset hκδ := by
      congr 1
    exact he.symm ▸ hp'
  have hUc_sz : HasInjectionIn N₁.carrier U_cond (aleph1In N₁.carrier) :=
    union_size_aleph1 (union_mem (singleton_mem hp₀N) hrS_N) (union_mem hrζ_N hrν_N)
      (union_size_aleph1 (singleton_mem hp₀N) hrS_N (singleton_size_aleph1 hp₀N) hrS_sz)
      (union_size_aleph1 hrζ_N hrν_N hrζ_sz hrν_sz)
  obtain ⟨j, hjd, hU_j⟩ := exists_hor_cut_of_small_subset d hκ_N hUc_N hUc_sub hUc_sz
  let i_star := i₁ ∪ j
  have hi_star : i_star ∈ κ := by
    have hjκ : j ∈ κ := hκ_eq ▸ hjd
    rcases (hκO.mem hi₁).mem_trichotomous (hκO.mem hjκ) with hlt | rfl | hgt
    · have : i_star = j := ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_union.mp h).elim
          (fun hx ↦ (hκO.mem hjκ).isTransitive _ hlt hx) id,
        fun h ↦ ZFSet.mem_union.mpr (.inr h)⟩
      exact this ▸ hjκ
    · have : i_star = i₁ := ZFSet.ext fun x ↦ by simp [i_star]
      exact this ▸ hi₁
    · have : i_star = i₁ := ZFSet.ext fun x ↦ ⟨fun h ↦ (ZFSet.mem_union.mp h).elim id
          (fun hx ↦ (hκO.mem hi₁).isTransitive _ hgt hx),
        fun h ↦ ZFSet.mem_union.mpr (.inl h)⟩
      exact this ▸ hi₁
  have hi₁_le_star : i₁ ⊆ i_star := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hj_le_star : j ⊆ i_star := fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hi_star_δ : i_star ∈ d.δ := d.δ_ord.mem_trans (hκ_eq ▸ hi_star) (ZFSet.mem_insert d.κ d.κ)
  have hUc_star : U_cond ⊆ (d.horPoset hi_star_δ).P := fun p hp ↦
    (d.hor_cut (d.δ_ord.mem_trans hjd (ZFSet.mem_insert d.κ d.κ)) hi_star_δ hj_le_star).sub
      (hU_j hp)
  have hone_eq : (d.horPoset hκδ).one = (d.horPoset hi_star_δ).one :=
    (d.hor_top hκδ).trans (d.hor_top hi_star_δ).symm
  have hp_pair (η : ZFSet.{u})
      (h : ∀ z ∈ η, ∃ x, ∃ p ∈ (d.horPoset hκδ).P,
        z = ZFSet.pair (check (d.horPoset hκδ).one x) p) :
      ∀ z ∈ η, ∃ x, ∃ p ∈ N₁.carrier, z = ZFSet.pair (check (d.horPoset hκδ).one x) p :=
    fun z hz ↦ let ⟨x, p, hp, he⟩ := h z hz; ⟨x, p, memT' (d.horPoset hκδ).P_mem hp, he⟩
  refine ⟨i_star, hi_star, hi_star_δ, hi₁_le_star,
    isName_nice_of_ran_subset hone_eq hUc_star (hp_pair _ hηSp) (fun _ h ↦
      ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr h)))),
    isName_nice_of_ran_subset hone_eq hUc_star (hp_pair _ hηζp) (fun _ h ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inl h)))),
    isName_nice_of_ran_subset hone_eq hUc_star (hp_pair _ hηνp) (fun _ h ↦
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_union.mpr (.inr h)))),
    hUc_star (ZFSet.mem_union.mpr
      (.inl (ZFSet.mem_union.mpr (.inl (ZFSet.mem_singleton.mpr rfl)))))⟩

/-- Helper: construct the least-index map `ζ_graph ⊆ ω₁ × ω₁` matching each `gT(ξ)` to `fS(ζ)`. -/
private theorem build_zeta_graph {W_κ : Set ZFSet.{u}} [TransitiveModel W_κ]
    {S fS gT P₁P one : ZFSet.{u}}
    (hSW : S ∈ W_κ) (hfSW : fS ∈ W_κ) (hgTW : gT ∈ W_κ) (hP1W : P₁P ∈ W_κ) (honeW : one ∈ W_κ) :
    let matchZ (ξ ζ : ZFSet.{u}) : Prop :=
      ∃ x ∈ S, ∃ r ∈ P₁P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x
    ∃ ζ_graph ∈ W_κ,
      (∀ pr, pr ∈ ζ_graph ↔ ∃ ξ ∈ aleph1In W_κ, ∃ ζ ∈ aleph1In W_κ,
        pr = ZFSet.pair ξ ζ ∧ matchZ ξ ζ ∧ ∀ ζ' ∈ ζ, ¬ matchZ ξ ζ') ∧
      IsFunction ζ_graph ∧
      HasInjectionIn W_κ ζ_graph (aleph1In W_κ) := by
  have h1W_mem : aleph1In W_κ ∈ W_κ := aleph1In_mem
  let hck : Definable2 W_κ (fun x c ↦ c = check one x) := definable2_check honeW
  let matchZ (ξ ζ : ZFSet.{u}) : Prop :=
    ∃ x ∈ S, ∃ r ∈ P₁P, apply gT ξ = ZFSet.pair (check one x) r ∧ apply fS ζ = x
  have hmatch_def : Definable2 W_κ matchZ := by
    have := hSW; have := hP1W; have := hgTW; have := hfSW
    have happ := CaptureIteration.apply_def (V := W_κ)
    have hd : Definable2 W_κ fun ξ ζ ↦
        ∃ x ∈ S, ∃ r ∈ P₁P, ∃ g ∈ W_κ, g = apply gT ξ ∧
          ∃ c ∈ W_κ, c = check one x ∧ g = ZFSet.pair c r ∧
          ∃ fx ∈ W_κ, fx = apply fS ζ ∧ fx = x := by zfdef [happ, hck]
    exact hd.of_iff fun ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
      exists_congr fun r ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, rfl, _, _, rfl, hg', _, _, rfl, hfx⟩ ↦ ⟨hg', hfx⟩,
         fun ⟨hg', hfx⟩ ↦ ⟨apply gT (ρ 0), apply_mem hgTW (hρ 0), rfl,
           check one x, check_mem honeW (memT' hSW hx), rfl, hg',
           apply fS (ρ 1), apply_mem hfSW (hρ 1), rfl, hfx⟩⟩
  let ζ_graph := ZFSet.sep (fun pr ↦ ∃ ξ ∈ aleph1In W_κ, ∃ ζ ∈ aleph1In W_κ,
      pr = ZFSet.pair ξ ζ ∧ matchZ ξ ζ ∧ ∀ ζ' ∈ ζ, ¬ matchZ ξ ζ')
    (ZFSet.prod (aleph1In W_κ) (aleph1In W_κ))
  have hζ_W : ζ_graph ∈ W_κ := sep_mem_of_definable (by
    have := h1W_mem; zfdef [hmatch_def]) (prod_mem h1W_mem h1W_mem)
  have hζ_iff : ∀ pr, pr ∈ ζ_graph ↔ ∃ ξ ∈ aleph1In W_κ, ∃ ζ ∈ aleph1In W_κ,
      pr = ZFSet.pair ξ ζ ∧ matchZ ξ ζ ∧ ∀ ζ' ∈ ζ, ¬ matchZ ξ ζ' := fun pr ↦ by
    rw [ZFSet.mem_sep]; constructor
    · rintro ⟨-, h⟩; exact h
    · rintro ⟨ξ, hξ, ζ, hζ, rfl, hm, hn⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hζ⟩, ξ, hξ, ζ, hζ, rfl, hm, hn⟩
  have hζ_fn : IsFunction ζ_graph :=
    ⟨fun _ h ↦ let ⟨ξ, _, ζ, _, e, _⟩ := (hζ_iff _).mp h; ⟨ξ, ζ, e⟩,
     fun ξ ζ₁ ζ₂ h₁ h₂ ↦ by
       obtain ⟨ξ₁, _, ζ₁', h1ζ₁, he₁, hm₁, hn₁⟩ := (hζ_iff _).mp h₁
       obtain ⟨ξ₂, _, ζ₂', h1ζ₂, he₂, hm₂, hn₂⟩ := (hζ_iff _).mp h₂
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
       obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
       rcases (isOrdinal_aleph1In.mem h1ζ₁).mem_trichotomous (isOrdinal_aleph1In.mem h1ζ₂)
         with hlt | rfl | hgt
       · exact (hn₂ ζ₁ hlt hm₁).elim
       · rfl
       · exact (hn₁ ζ₂ hgt hm₂).elim⟩
  refine ⟨ζ_graph, hζ_W, hζ_iff, hζ_fn,
    func_on_aleph1_size hζ_W hζ_fn fun ξ hξ ↦ by
      obtain ⟨ζ, hζ⟩ := mem_dom.mp hξ
      exact ((hζ_iff _).mp hζ).choose_spec.1 |> fun _ ↦
        (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hζ)).1⟩

/-- Helper: flatten `fS : ω₁ → S` into `S_flat ⊆ ω₁ × (ω₁ × 2)` of size `≤ ℵ₁`. -/
private theorem build_S_flat {W_κ : Set ZFSet.{u}} [TransitiveModel W_κ]
    {a1 fS : ZFSet.{u}} (h1_eq : a1 = aleph1In W_κ) (hfSW : fS ∈ W_κ) :
    let BS := ZFSet.prod a1 (ZFSet.prod a1 (zfNat.{u} 2))
    let S_flat := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In W_κ, ∃ p ∈ apply fS ξ, z = ZFSet.pair ξ p) BS
    S_flat ∈ W_κ ∧ HasInjectionIn W_κ S_flat (aleph1In W_κ) := by
  subst h1_eq
  have h1W_mem : aleph1In W_κ ∈ W_κ := aleph1In_mem
  have h2W_mem : zfNat.{u} 2 ∈ W_κ := memT' omega_mem (zfNat_mem_omega 2)
  let BS := ZFSet.prod (aleph1In W_κ) (ZFSet.prod (aleph1In W_κ) (zfNat.{u} 2))
  have hBS_W : BS ∈ W_κ := prod_mem h1W_mem (prod_mem h1W_mem h2W_mem)
  let S_flat := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In W_κ, ∃ p ∈ apply fS ξ, z = ZFSet.pair ξ p) BS
  have hSf_W : S_flat ∈ W_κ := by
    have happ := CaptureIteration.apply_def (V := W_κ)
    have hd : Definable1 W_κ fun z ↦
        ∃ ξ ∈ aleph1In W_κ, ∃ X ∈ W_κ, X = apply fS ξ ∧ ∃ p ∈ X, z = ZFSet.pair ξ p := by
      have := hfSW; have := h1W_mem; zfdef [happ]
    exact sep_mem_of_definable (hd.of_iff fun _ _ ↦ exists_congr fun ξ ↦ and_congr_right fun hξ ↦
      ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨apply fS ξ, apply_mem hfSW (memT' h1W_mem hξ), rfl, h⟩⟩)
      hBS_W
  have h2sz : HasInjectionIn W_κ (zfNat.{u} 2) (aleph1In W_κ) :=
    hasInjectionIn_of_subset h2W_mem
      (fun _ h ↦ omega_subset_aleph1In (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) h))
  have hp1 := CapturePatterns.size_product 1 h1W_mem h2W_mem (hasInjectionIn_refl h1W_mem) h2sz
  have hBS_sz := CapturePatterns.size_product 1 h1W_mem (prod_mem h1W_mem h2W_mem)
    (hasInjectionIn_refl h1W_mem) hp1
  exact ⟨hSf_W, hasInjectionIn_trans hSf_W hBS_W h1W_mem
    (hasInjectionIn_of_subset hSf_W ZFSet.sep_subset) hBS_sz⟩

/-- Helper: given a `W_κ`-element `τ_T` that is a nice `order_{i₁}`-name supported on `S ⊆ binPairs`
of size `≤ ℵ₁`, find a proper cut `i_* ∈ κ` with `i₁ ⊆ i_*` such that `τ_T ∈ W_{i_*}` and
`p₀ ∈ (L₁.hor h_{i_*}).P`. -/
theorem descend_nice_tree_name {hP : PowerBase M} (sd : SourceData hP)
    {G : Set ZFSet.{u}}
    (hg : IsGeneric (symPrep M.carrier (aleph2In M.carrier) aleph2In_mem) G)
    {H_κ : Set ZFSet.{u}}
    (hH_κ : IsGeneric ((sd.toSource.layout hg).hor (sd.toSource.last hg)) H_κ)
    (h1_W : aleph1In ((sd.toSource.layout hg).world hH_κ).carrier =
      aleph1In (M.extend _ hg).carrier)
    {i₁ : ZFSet.{u}} (hi₁ : i₁ ∈ aleph2In M.carrier)
    {S τ_T p₀_raw : ZFSet.{u}}
    (hSW : S ∈ ((sd.toSource.layout hg).world hH_κ).carrier)
    (hSbp : S ⊆ binPairs ((sd.toSource.layout hg).world hH_κ).carrier)
    (hSsz : HasInjectionIn ((sd.toSource.layout hg).world hH_κ).carrier S
      (aleph1In ((sd.toSource.layout hg).world hH_κ).carrier))
    (hSne : ∃ s, s ∈ S)
    (hτW : τ_T ∈ ((sd.toSource.layout hg).world hH_κ).carrier)
    (hτsz : HasInjectionIn ((sd.toSource.layout hg).world hH_κ).carrier τ_T
      (aleph1In ((sd.toSource.layout hg).world hH_κ).carrier))
    (hτne : ∃ z, z ∈ τ_T)
    (hτPairs : ∀ z ∈ τ_T, ∃ x ∈ S,
      ∃ r ∈ ((sd.toSource.layout hg).order
        (((sd.toSource.layout hg).cut ((sd.toSource.layout hg).ord.mem_trans hi₁
          (sd.toSource.last hg)) (sd.toSource.last hg)
          (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ)).P,
      z = ZFSet.pair (check ((sd.toSource.layout hg).order hH_κ).one x) r)
    (hp₀_in : p₀_raw ∈ ((sd.toSource.layout hg).hor (sd.toSource.last hg)).P) :
    let L₁ := sd.toSource.layout hg
    let hκδ := sd.toSource.last hg
    ∃ i_star, ∃ hi_star : i_star ∈ aleph2In M.carrier, ∃ hi_star_δ : i_star ∈ L₁.δ,
      i₁ ⊆ i_star ∧
      τ_T ∈ (L₁.world ((L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic
        hH_κ)).carrier ∧
      p₀_raw ∈ (L₁.hor hi_star_δ).P := by
  let L₁ := sd.toSource.layout hg
  let N₁ := M.extend _ hg
  let d := sd.chainAt hg; let κ := aleph2In M.carrier
  let hκδ : κ ∈ L₁.δ := sd.toSource.last hg; let W_κ := (L₁.world hH_κ).carrier
  let : TransitiveModel N₁.carrier := N₁.model; let : TransitiveModel W_κ := (L₁.world hH_κ).model
  have hκ_eq : d.κ = κ := (sd.chain hg).choose_spec.1
  have hκ_N : d.κ = aleph2In N₁.carrier := hκ_eq.trans (sd.toSource.second hg).symm
  have hhor_ccc : HasCCC N₁.carrier (L₁.hor hκδ) := d.hor_ccc hκδ
  have hhor_2cc : HasAleph2CC N₁.carrier (L₁.hor hκδ) := fun A hA ha ↦
    hasInjectionIn_trans hA omega_mem aleph1In_mem (hhor_ccc A hA ha)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hi₁δ : i₁ ∈ L₁.δ := L₁.ord.mem_trans hi₁ hκδ
  let hH_i₁ := (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁)).generic hH_κ
  let P₁ := L₁.order hH_i₁
  have hP₁_sub : P₁.P ⊆ (L₁.order hH_κ).P := by
    have h1 := (L₁.old_eq hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁))
    have hc : Cut (L₁.old hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁)) (L₁.order hH_κ) := by
      let s := L₁.earlier hH_κ fun _ _ ↦ L₁.valid _
      have hκ_lim : Limit κ :=
        ⟨(ZFSet.isOrdinal_empty.subset_iff_eq_or_mem isLimitOrdinal_aleph2In.1).mp
            (ZFSet.empty_subset _) |>.resolve_left (Ne.symm isLimitOrdinal_aleph2In.2.1),
         fun h ↦ ZFSet.mem_irrefl _ (ZFSet.mem_sUnion.mpr
           ⟨_, isLimitOrdinal_aleph2In.2.2 _ h, ZFSet.mem_insert _ _⟩)⟩
      have heκ : L₁.order hH_κ = s.result hκ_lim.1 (L₁.cut_mem hH_κ) :=
        record_inj ((L₁.live hH_κ).code.symm.trans
          (L₁.at_limit hH_κ hκ_lim fun _ _ ↦ L₁.valid _).code)
      have h1s : s.order hi₁ = L₁.old hH_κ hi₁δ (isOrdinal_aleph2In.subset_of_mem hi₁) :=
        record_inj (((s.code hi₁).symm.trans (L₁.previous_value (L₁.empty hH_κ) hi₁)).trans
          (L₁.old_live hH_κ _ _).code)
      rw [← h1s, heκ]; exact s.toResult hκ_lim.1 (L₁.cut_mem hH_κ) hi₁
    intro r hr; exact hc.sub (h1.symm ▸ hr)
  -- Surjections `fS : ω₁ → S` and `gT : ω₁ → τ_T` in `W_κ`.
  obtain ⟨fS, hfSW, hfSf, hfSs⟩ :=
    hasSurjectionIn_of_hasInjectionIn hSW aleph1In_mem hSne.choose_spec hSsz
  obtain ⟨gT, hgTW, hgTf, hgTs⟩ :=
    hasSurjectionIn_of_hasInjectionIn hτW aleph1In_mem hτne.choose_spec hτsz
  have h1M : aleph1In W_κ ∈ N₁.carrier := h1_W ▸ aleph1In_mem
  have h1W_mem : aleph1In W_κ ∈ W_κ := aleph1In_mem
  have h2N : zfNat.{u} 2 ∈ N₁.carrier := memT' omega_mem (zfNat_mem_omega 2)
  -- (a) Flatten `S`: `S_flat ⊆ ω₁ × (ω₁ × 2) ∈ N₁`.
  let BS := ZFSet.prod (aleph1In N₁.carrier) (ZFSet.prod (aleph1In N₁.carrier) (zfNat.{u} 2))
  have hBS_N : BS ∈ N₁.carrier := prod_mem aleph1In_mem (prod_mem aleph1In_mem h2N)
  let S_flat := ZFSet.sep (fun z ↦ ∃ ξ ∈ aleph1In W_κ, ∃ p ∈ apply fS ξ, z = ZFSet.pair ξ p) BS
  obtain ⟨hSf_W, hSf_sz⟩ := build_S_flat h1_W.symm hfSW
  -- (b) Index map `ζ_graph ⊆ ω₁ × ω₁ ∈ N₁`: least `ζ` with `fS(ζ) = x_ξ`.
  let one := (L₁.order hH_κ).one
  have honeW : one ∈ W_κ := memT' (L₁.order hH_κ).P_mem (L₁.order hH_κ).one_mem_P
  let hck : Definable2 W_κ (fun x c ↦ c = check one x) := definable2_check honeW
  have hP1W : P₁.P ∈ W_κ :=
    (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁)).extension H_κ P₁.P_mem
  obtain ⟨ζ_graph, hζ_W, hζ_iff, hζ_fn, hζ_sz⟩ :=
    build_zeta_graph hSW hfSW hgTW hP1W honeW
  -- (c) Name map `ν_graph ⊆ ω₁ × tc (L₁.code i₁) ∈ N₁` for the conditions `r_ξ ∈ P₁.P`.
  let tcC := tc (L₁.code i₁)
  have hcode_mem_N : L₁.code i₁ ∈ N₁.carrier := (L₁.name hi₁δ).mem
  have htcC_N : tcC ∈ N₁.carrier := tc_mem hcode_mem_N
  have hcodeN : IsName (L₁.hor hi₁δ).P (L₁.code i₁) := (L₁.name hi₁δ).isName
  have hcodeV : val (part (L₁.hor hi₁δ) H_κ) (L₁.code i₁) = record P₁ := (L₁.live hH_i₁).code
  obtain ⟨E_tc, hE_tc_N, hE_tc_isN, hE_tc_val⟩ := exists_evalGraph_name (L₁.hor hi₁δ) htcC_N
  let e_tc := val (part (L₁.hor hi₁δ) H_κ) E_tc
  have he_tc_Wi₁ : e_tc ∈ (L₁.world hH_i₁).carrier := ⟨E_tc, hE_tc_N, hE_tc_isN, rfl⟩
  have hsub_i₁_κ : (L₁.world hH_i₁).carrier ⊆ W_κ :=
    (L₁.cut hi₁δ hκδ (isOrdinal_aleph2In.subset_of_mem hi₁)).extension H_κ
  have he_tc_W : e_tc ∈ W_κ := hsub_i₁_κ he_tc_Wi₁
  let matchN (ξ ν : ZFSet.{u}) : Prop :=
    ∃ x ∈ S, ∃ r ∈ P₁.P, apply gT ξ = ZFSet.pair (check one x) r ∧ ZFSet.pair ν r ∈ e_tc
  have hmatchN_def : Definable2 W_κ matchN := by
    have := hSW; have := hsub_i₁_κ P₁.P_mem; have := hgTW; have := he_tc_W
    have happ := CaptureIteration.apply_def (V := W_κ)
    have hd : Definable2 W_κ fun ξ ν ↦
        ∃ x ∈ S, ∃ r ∈ P₁.P, ∃ g ∈ W_κ, g = apply gT ξ ∧
          ∃ c ∈ W_κ, c = check one x ∧ g = ZFSet.pair c r ∧ ZFSet.pair ν r ∈ e_tc := by
      zfdef [happ, hck]
    exact hd.of_iff fun ρ hρ ↦ exists_congr fun x ↦ and_congr_right fun hx ↦
      exists_congr fun r ↦ and_congr_right fun _ ↦
        ⟨fun ⟨_, _, rfl, _, _, rfl, hg', he⟩ ↦ ⟨hg', he⟩,
         fun ⟨hg', he⟩ ↦ ⟨apply gT (ρ 0), apply_mem hgTW (hρ 0), rfl,
           check one x, check_mem honeW (memT' hSW hx), rfl, hg', he⟩⟩
  have hmatchN_ex : ∀ ξ ∈ aleph1In W_κ, ∃ ν ∈ W_κ, matchN ξ ν := fun ξ hξ ↦ by
    obtain ⟨x, hxS, r, hrP, he⟩ := hτPairs (apply gT ξ) (apply_mem_codomain hgTf hξ)
    obtain ⟨ν, hνtc, hνN, hνv⟩ := exists_cond_name_in_tc_of_record hcodeN hcodeV hrP
    exact ⟨ν, hsub_i₁_κ (subset_genericExtension _ hH_i₁.one_mem (memT' htcC_N hνtc)),
      x, hxS, r, hrP, he, (hE_tc_val hH_i₁.one_mem _).mpr ⟨ν, hνtc, hνN, hνv ▸ rfl⟩⟩
  obtain ⟨Bν, hBνW, hBνcov⟩ := collection_of_definable hmatchN_def h1W_mem hmatchN_ex
  obtain ⟨ν_graph, hνW, hνf, hνrel⟩ := exists_selector_of_definable h1W_mem hBνW hmatchN_def hBνcov
  have hν_sub : ν_graph ⊆ ZFSet.prod (aleph1In N₁.carrier) tcC := fun z hz ↦ by
    obtain ⟨ξ, hξ, ν, _, rfl⟩ := ZFSet.mem_prod.mp (hνf.1 hz)
    have hνeq := apply_eq_of_mem (isFunction_of_isFunc hνf) hz
    obtain ⟨_, _, _, _, _, he⟩ := hνrel ξ hξ
    obtain ⟨ν', hν'tc, -, hpe⟩ := (hE_tc_val hH_i₁.one_mem _).mp (hνeq.symm ▸ he)
    exact ZFSet.pair_mem_prod.mpr ⟨h1_W ▸ hξ, (ZFSet.pair_inj.mp hpe).1 ▸ hν'tc⟩
  have hν_sz : HasInjectionIn W_κ ν_graph (aleph1In W_κ) :=
    func_on_aleph1_size hνW (isFunction_of_isFunc hνf) (fun ξ hξ ↦ by
      obtain ⟨ν, hν⟩ := mem_dom.mp hξ
      exact (ZFSet.pair_mem_prod.mp (hνf.1 hν)).1)
  -- (d) Nice `hor_κ`-names of size `≤ ℵ₁` for `S_flat`, `ζ_graph`, and `ν_graph`.
  obtain ⟨_, _, _, _, η_S, hηSN, hηSisN, hηSv, hηSp, hηSsz⟩ :=
    exists_nice_name_of_small_subset N₁ (L₁.hor hκδ) hhor_2cc hH_κ h1_W
      hBS_N hSf_W ZFSet.sep_subset hSf_sz
  obtain ⟨_, _, _, _, η_ζ, hηζN, hηζisN, hηζv, hηζp, hηζsz⟩ :=
    exists_nice_name_of_small_subset N₁ (L₁.hor hκδ) hhor_2cc hH_κ h1_W
      (prod_mem aleph1In_mem aleph1In_mem) hζ_W
      (fun z hz ↦ by
        obtain ⟨a, ha, b, hb, rfl, -, -⟩ := (hζ_iff z).mp hz
        exact ZFSet.pair_mem_prod.mpr ⟨h1_W ▸ ha, h1_W ▸ hb⟩) hζ_sz
  obtain ⟨_, _, _, _, η_ν, hηνN, hηνisN, hηνv, hηνp, hηνsz⟩ :=
    exists_nice_name_of_small_subset N₁ (L₁.hor hκδ) hhor_2cc hH_κ h1_W
      (prod_mem aleph1In_mem htcC_N) hνW hν_sub hν_sz
  -- (e) Bound all conditions in `η_S, η_ζ, η_ν, p₀_raw` below `i_* ∈ κ` with `i₁ ⊆ i_*`.
  obtain ⟨i_star, hi_star, hi_star_δ, hi₁_le_star, hηS_star, hηζ_star, hην_star, hp₀_star⟩ :=
    exists_cut_for_three_nice_names (d := d) hκ_eq isOrdinal_aleph2In hκ_N hi₁ hκδ hp₀_in
      hηSN hηSisN hηSsz (fun z hz ↦ let ⟨x, _, p, hp, he⟩ := hηSp z hz; ⟨x, p, hp, he⟩)
      hηζN hηζisN hηζsz (fun z hz ↦ let ⟨x, _, p, hp, he⟩ := hηζp z hz; ⟨x, p, hp, he⟩)
      hηνN hηνisN hηνsz (fun z hz ↦ let ⟨x, _, p, hp, he⟩ := hηνp z hz; ⟨x, p, hp, he⟩)
  let hH_star := (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star)).generic hH_κ
  let W_star := (L₁.world hH_star).carrier
  let : TransitiveModel W_star := (L₁.world hH_star).model
  have hpart_i₁ : part (L₁.hor hi₁δ) (part (L₁.hor hi_star_δ) H_κ) = part (L₁.hor hi₁δ) H_κ := by
    ext p; simp only [mem_part]
    exact ⟨fun ⟨hp, hps⟩ ↦ ⟨hp, hps.2⟩,
      fun ⟨hp, hpH⟩ ↦ ⟨hp, (L₁.cut hi₁δ hi_star_δ hi₁_le_star).sub hp, hpH⟩⟩
  have hsub_i₁_star : (L₁.world hH_i₁).carrier ⊆ W_star := by
    have h1 := (L₁.cut hi₁δ hi_star_δ hi₁_le_star).extension (part (L₁.hor hi_star_δ) H_κ)
    rwa [hpart_i₁] at h1
  have hSf_star : S_flat ∈ W_star := by
    have hlift := (CaptureStages.lift
      (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
      hηS_star (G := H_κ)).2
    have h1 : val (part (L₁.hor hi_star_δ) H_κ) η_S = S_flat := hlift.trans hηSv
    exact h1 ▸ ⟨η_S, hηSN, hηS_star, rfl⟩
  have hζ_star : ζ_graph ∈ W_star := by
    have hlift := (CaptureStages.lift
      (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
      hηζ_star (G := H_κ)).2
    have h1 : val (part (L₁.hor hi_star_δ) H_κ) η_ζ = ζ_graph := hlift.trans hηζv
    exact h1 ▸ ⟨η_ζ, hηζN, hηζ_star, rfl⟩
  have hν_star : ν_graph ∈ W_star := by
    have hlift := (CaptureStages.lift
      (L₁.cut hi_star_δ hκδ (isOrdinal_aleph2In.subset_of_mem hi_star))
      hην_star (G := H_κ)).2
    have h1 : val (part (L₁.hor hi_star_δ) H_κ) η_ν = ν_graph := hlift.trans hηνv
    exact h1 ▸ ⟨η_ν, hηνN, hην_star, rfl⟩
  have h1_star_eq : aleph1In W_star = aleph1In W_κ :=
    (ccc_preserves_aleph1 _ (d.hor_ccc hi_star_δ) hH_star).trans h1_W.symm
  have hone_star_mem : one ∈ W_star := by
    have h1 : (L₁.order hH_κ).one = ∅ := (L₁.live hH_κ).top
    rw [show one = ∅ from h1]; exact empty_mem W_star
  have hτ_star : τ_T ∈ W_star :=
    reconstruct_tree_name h1_star_eq (memT' omega_mem (zfNat_mem_omega 2)) hone_star_mem
      (hsub_i₁_star P₁.P_mem) (hsub_i₁_star he_tc_Wi₁) hSf_star hζ_star hν_star
      (fun _ hs ↦ hSbp hs) hfSf hfSs hgTf hgTs hτPairs
      (fun ζ q hp hζ1 ↦ by
        rw [ZFSet.mem_sep]; constructor
        · rintro ⟨-, ζ', _, q', hq', he⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact hq'
        · intro hq'
          exact ⟨ZFSet.pair_mem_prod.mpr ⟨h1_W ▸ hζ1, h1_W ▸ hp⟩, ζ, hζ1, q, hq', rfl⟩)
      (fun ξ ζ ↦ by
        rw [hζ_iff]; constructor
        · rintro ⟨ξ', hξ', ζ', hζ', he, hm, hmin⟩
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact ⟨hξ', hζ', hm, hmin⟩
        · rintro ⟨hξ, hζ, hm, hmin⟩
          exact ⟨ξ, hξ, ζ, hζ, rfl, hm, hmin⟩)
      (fun _ ↦ trivial) (isFunction_of_isFunc hνf) (dom_eq_of_isFunc hνf) hνrel
      (fun ν r₁ r₂ h₁ h₂ ↦ by
        obtain ⟨ν₁, _, _, he₁⟩ := (hE_tc_val hH_i₁.one_mem _).mp h₁
        obtain ⟨ν₂, _, _, he₂⟩ := (hE_tc_val hH_i₁.one_mem _).mp h₂
        obtain ⟨h1e, h2e⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨h3e, h4e⟩ := ZFSet.pair_inj.mp he₂
        have : ν₁ = ν₂ := h1e.symm.trans h3e
        rw [h2e, this, ← h4e])
  refine ⟨i_star, hi_star, hi_star_δ, hi₁_le_star, hτ_star, hp₀_star⟩

end TopologyByExample.Forcing.CaptureFinal
