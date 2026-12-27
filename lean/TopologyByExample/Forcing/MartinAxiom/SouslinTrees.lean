/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.Cardinals.CountableFunctions
import TopologyByExample.Forcing.Cohen.Poset
import TopologyByExample.Forcing.Definability.Choice

/-!
# Martin's axiom and Souslin trees

A normal binary Souslin tree is a ccc poset. A filter which meets the dense sets of nodes of height
above `α`, for all `α < ω₁`, gives a branch of length `ω₁`, and the immediate successors off the
branch are an uncountable antichain. So under Martin's axiom for `ℵ₁` dense sets there is no such
tree.

* `souslinTree_empty_and_inj`: a Souslin tree has at most `ℵ₁` nodes.
* `souslinTree_no_cofinal_branch`: a Souslin tree has no branch of length `ω₁`.
* `IsBinarySouslinTreeIn.not_hasFiltersFor`: some `ℵ₁` dense sets of a Souslin tree are not met by
  a filter.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T : ZFSet.{u}}

/-- Every normal binary Souslin tree `T ∈ M` contains `∅` and injects into `ω₁^M`. -/
theorem souslinTree_empty_and_inj (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) :
    (∅ : ZFSet.{u}) ∈ T ∧ HasInjectionIn M T (aleph1In M) := by
  refine ⟨empty_mem_souslinTree hT, ?_⟩
  have h1 := aleph1In_mem (M := M)
  have hlev (α) (hα : α ∈ aleph1In M) : ZFSet.sep (fun t ↦ dom t = α) T ∈ M :=
    sep_mem_of_definable (by have := trans h1 hα; zfdef) hTM
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable h1 (powersetIn_mem hTM)
    (P := fun α X ↦ X ⊆ T ∧ ∀ t ∈ T, t ∈ X ↔ dom t = α) (by zfdef) fun α hα ↦
      ⟨_, (mem_powersetIn hTM).mpr ⟨hlev α hα, ZFSet.sep_subset⟩, ZFSet.sep_subset,
        fun t ht ↦ ZFSet.mem_sep.trans (and_iff_right ht)⟩
  have hFF := isFunction_of_isFunc hFf
  have hr := ran_mem hF
  refine hasInjectionIn_trans hTM (sUnion_mem hr) h1 (hasInjectionIn_of_subset hTM fun t ht ↦ ?_)
    (hasInjectionIn_sUnion_of_aleph1 hr (hasInjectionIn_ran_of_func h1 hF hFf) fun X hX ↦ ?_)
  · obtain ⟨α, hα, htf⟩ := hT.1 t ht
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨α, pair_apply_mem hFF
      ((dom_eq_of_isFunc hFf).symm ▸ hα)⟩, ((hFR α hα).2 t ht).mpr (dom_eq_of_isFunc htf)⟩
  · -- A level of the tree is an antichain.
    obtain ⟨α, hα⟩ := mem_ran.mp hX
    have hα1 := (ZFSet.pair_mem_prod.mp (hFf.1 hα)).1
    obtain ⟨hXT, hXα⟩ := apply_eq_of_mem hFF hα ▸ hFR α hα1
    have hXM := trans hr hX
    refine hasInjectionIn_trans hXM omega_mem h1 (hT.2.2.2.2.2 X hXM hXT fun s hs t ht hne hst ↦
      hne ?_) (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
    obtain ⟨_, -, hsf⟩ := hT.1 s (hXT hs)
    obtain ⟨_, -, htf⟩ := hT.1 t (hXT ht)
    exact eq_of_subset_of_dom_eq hsf htf hst
      (((hXα s (hXT hs)).mp hs).trans ((hXα t (hXT ht)).mp ht).symm)

/-- A normal binary Souslin tree has no branch of length `ω₁` in the model. -/
theorem souslinTree_no_cofinal_branch {B : ZFSet.{u}} (hTM : T ∈ M)
    (hT : IsBinarySouslinTreeIn M T) (hBM : B ∈ M)
    (hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B)
    (hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T) : False := by
  have h1 := aleph1In_mem (M := M)
  have h2 := trans (M := M) omega_mem (zfNat_mem_omega 2)
  have hBF := isFunction_of_isFunc hBFunc
  have hdom {α : ZFSet.{u}} (hα : α ∈ aleph1In M) : dom (restrict B α) = α := by
    rw [dom_restrict, dom_eq_of_isFunc hBFunc]
    exact ZFSet.ext fun x ↦ ZFSet.mem_inter.trans (and_iff_right_of_imp fun h ↦
      isOrdinal_aleph1In.isTransitive _ hα h)
  -- For each `α`, the node which leaves the branch at `α`.
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable h1 hTM
    (P := fun α t ↦ ∃ b ∈ zfNat.{u} 2, b ≠ apply B α ∧ t = insert (ZFSet.pair α b) (restrict B α))
    (by zfdef) fun α hα ↦ by
      obtain ⟨b, hb, hne⟩ : ∃ b ∈ zfNat.{u} 2, b ≠ apply B α := by
        by_cases h : zfNat.{u} 0 = apply B α
        · exact ⟨_, zfNat_one_mem_two, fun h' ↦
            absurd (zfNat_injective (h.trans h'.symm)) zero_ne_one⟩
        · exact ⟨_, zfNat_zero_mem_two, h⟩
      have h := hT.2.2.2.1 _ (hRestrT α hα) b hb
      rw [hdom hα] at h
      exact ⟨_, h, b, hb, hne, rfl⟩
  have key (α) (hα : α ∈ aleph1In M) (β) (hβ : β ∈ aleph1In M) (h : apply F α ⊆ apply F β) :
      α = β := by
    obtain ⟨b, -, hb, he⟩ := hFR α hα
    obtain ⟨c, -, -, he'⟩ := hFR β hβ
    have hm := h (he ▸ ZFSet.mem_insert _ _)
    rw [he'] at hm
    rcases ZFSet.mem_insert_iff.mp hm with hm | hm
    · exact (ZFSet.pair_inj.mp hm).1
    · exact (hb (apply_eq_of_mem hBF (pair_mem_restrict.mp hm).1).symm).elim
  have hc := hT.2.2.2.2.2 (ran F) (ran_mem hF) (fun t ht ↦ ?_) fun s hs t ht hne hst ↦ hne ?_
  · have hFF := isFunction_of_isFunc hFf
    exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn h1 (ran_mem hF)
      ⟨F, hF, isInjection_of_apply_inj (dom_eq_of_isFunc hFf ▸ hFF.isFunc_dom_ran)
        fun α hα β hβ e ↦ key α hα β hβ fun _ h ↦ e ▸ h⟩ hc)
  · obtain ⟨α, hα⟩ := mem_ran.mp ht
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hα)).2
  · obtain ⟨α, hα⟩ := mem_ran.mp hs
    obtain ⟨β, hβ⟩ := mem_ran.mp ht
    have hFF := isFunction_of_isFunc hFf
    obtain rfl := apply_eq_of_mem hFF hα
    obtain rfl := apply_eq_of_mem hFF hβ
    rw [key α (ZFSet.pair_mem_prod.mp (hFf.1 hα)).1 β (ZFSet.pair_mem_prod.mp (hFf.1 hβ)).1 hst]

/-- Some `ℵ₁` dense sets of a Souslin tree are not met by a filter in the model. -/
theorem IsBinarySouslinTreeIn.not_hasFiltersFor (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) :
    ¬ HasFiltersFor M (souslinTreePoset T hTM hT) (aleph1In M) := by
  intro hf
  have h1 := aleph1In_mem (M := M)
  obtain ⟨H, hH, hHT, -, -, hdir, hm⟩ := hf.exists_filter h1 h1 (hasInjectionIn_refl h1)
    (R := fun α t ↦ α ∈ dom t) (by zfdef) fun α hα t ht ↦ by
      obtain ⟨γ, hγ, htf⟩ := hT.1 t ht
      have hαo := isOrdinal_aleph1In.mem hα
      by_cases h : α ∈ dom t
      · exact ⟨t, (souslinTreePoset_le_iff hTM hT).mpr ⟨ht, ht, fun _ h ↦ h⟩, h⟩
      · have hαγ : dom t ⊆ insert α α := by
          rw [dom_eq_of_isFunc htf] at h ⊢
          rcases ZFSet.IsOrdinal.mem_trichotomous hαo (isOrdinal_aleph1In.mem hγ) with h' | rfl | h'
          · exact (h h').elim
          · exact fun _ h ↦ ZFSet.mem_insert_of_mem _ h
          · exact fun _ h ↦ ZFSet.mem_insert_of_mem _ (hαo.isTransitive _ h' h)
        obtain ⟨s, hs, hsd, hts⟩ := hT.2.2.2.2.1 t ht _ (isLimitOrdinal_aleph1In.2.2 α hα) hαγ
        exact ⟨s, (souslinTreePoset_le_iff hTM hT).mpr ⟨hs, ht, hts⟩, hsd ▸ ZFSet.mem_insert _ _⟩
  have hle {s t : ZFSet.{u}} (h : (souslinTreePoset T hTM hT).Le s t) : t ⊆ s :=
    ((souslinTreePoset_le_iff hTM hT).mp h).2.2
  have hB : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) (ZFSet.sUnion H) := by
    refine ⟨fun z hz ↦ ?_, fun α hα ↦ ?_⟩
    · obtain ⟨s, hs, hz⟩ := ZFSet.mem_sUnion.mp hz
      obtain ⟨γ, hγ, hsf⟩ := hT.1 s (hHT hs)
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ hξ, hb⟩
    · obtain ⟨s, hs, hαs⟩ := hm α hα
      obtain ⟨b, hb⟩ := mem_dom.mp hαs
      refine ⟨b, ZFSet.mem_sUnion.mpr ⟨s, hs, hb⟩, fun c hc ↦ ?_⟩
      obtain ⟨t, ht, hc⟩ := ZFSet.mem_sUnion.mp hc
      obtain ⟨r, hr, hrs, hrt⟩ := hdir s hs t ht
      obtain ⟨_, -, hrf⟩ := hT.1 r (hHT hr)
      exact (isFunction_of_isFunc hrf).2 _ _ _ (hle hrt hc) (hle hrs hb)
  refine souslinTree_no_cofinal_branch hTM hT (sUnion_mem hH) hB fun α hα ↦ ?_
  obtain ⟨s, hs, hαs⟩ := hm α hα
  have he : restrict (ZFSet.sUnion H) α =
      ZFSet.sep (fun p ↦ ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) s := by
    obtain ⟨δ, hδ, hsf⟩ := hT.1 s (hHT hs)
    have hαδ : α ∈ δ := dom_eq_of_isFunc hsf ▸ hαs
    ext z
    rw [mem_restrict, ZFSet.mem_sep]
    constructor
    · rintro ⟨hz, γ, hγ, b, rfl⟩
      obtain ⟨c, hc, -⟩ := hsf.2 γ ((isOrdinal_aleph1In.mem hδ).isTransitive _ hαδ hγ)
      obtain rfl := (isFunction_of_isFunc hB).2 _ _ _ hz (ZFSet.mem_sUnion.mpr ⟨s, hs, hc⟩)
      exact ⟨hc, γ, hγ, b, (ZFSet.pair_mem_prod.mp (hsf.1 hc)).2, rfl⟩
    · rintro ⟨hz, γ, hγ, b, -, rfl⟩
      exact ⟨ZFSet.mem_sUnion.mpr ⟨s, hs, hz⟩, γ, hγ, b, rfl⟩
  exact he ▸ hT.2.2.1 s (hHT hs) α hαs

/-- Some family of `ℵ₁` dense sets of a Souslin tree is not met by any directed set. -/
theorem IsBinarySouslinTreeIn.exists_not_filter (hTM : T ∈ M) (hT : IsBinarySouslinTreeIn M T) :
    ∃ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) ∧
      (∀ D ∈ 𝒟, (souslinTreePoset T hTM hT).IsDense D) ∧
      ∀ H ∈ M, H ⊆ T →
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (souslinTreePoset T hTM hT).Le r p ∧
          (souslinTreePoset T hTM hT).Le r q) →
        ¬ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  by_contra h
  exact hT.not_hasFiltersFor hTM fun 𝒟 h𝒟 hi hd ↦ by_contra fun hf ↦ h ⟨𝒟, h𝒟, hi, hd,
    fun H hH hHT hdir hm ↦ hf (ForcingPoset.exists_filter_of_meets hH hHT hdir hm)⟩

/-- Martin's axiom for `ℵ₁` dense sets implies that there is no normal binary Souslin tree. -/
theorem martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn
    (hMA : MartinAxiomAleph1In M) : ¬ ExistsBinarySouslinTreeIn M := fun ⟨_, hTM, hT⟩ ↦
  hT.not_hasFiltersFor hTM
    (hMA _ (souslinTreePoset_hasCCC _ hTM hT) (souslinTree_empty_and_inj hTM hT).2)

end TopologyByExample.Forcing
