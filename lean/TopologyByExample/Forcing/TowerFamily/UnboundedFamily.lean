/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Ground
import all TopologyByExample.Forcing.CanjarIteration.Ground
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Increasing unbounded families when `𝔟 = ℵ₁`

If `𝔟 = ℵ₁`, then there is an increasing unbounded family of length `ω₁`, whose sections are the
sets below the graphs of functions. The continuum hypothesis is not needed: by recursion, choose a
function above the earlier ones and above the next member of an unbounded family of size `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem pair_apply {F ξ a b : ZFSet.{u}} (hF : ZFSet.IsFunc a b F) (hξ : ξ ∈ a) :
    ZFSet.pair ξ (apply F ξ) ∈ F := by
  obtain ⟨y, hy, -⟩ := hF.2 ξ hξ
  rwa [apply_eq_of_mem (isFunction_of_isFunc hF) hy]

/-- If `𝔟 = ℵ₁`, there is an increasing sequence of length `ω₁` which no function bounds. -/
private theorem exists_unbounded_sequence (hb : BoundingNumberEqAleph1In N) : ∃ T ∈ N,
    ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧
    (∀ η ∈ aleph1In N, ∀ ξ ∈ η, Below (apply T ξ) (apply T η)) ∧
    ∀ g ∈ omegaFunsIn N, ∃ η ∈ aleph1In N, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      m ⊆ n ∧ apply g n ∈ apply (apply T η) n := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  have h0 : (∅ : ZFSet.{u}) ∈ N := empty_mem N
  have hc : IsCountableIn N ∅ :=
    isCountableIn_of_subset h0 hω (ZFSet.empty_subset _) isCountableIn_omega
  obtain ⟨z, hz, -⟩ := exists_above h0 hc h0 fun i hi ↦ (ZFSet.notMem_empty i hi).elim
  obtain ⟨A, hA, hAi, hAs, hAu⟩ := hb
  obtain ⟨a, ha, -⟩ := hAu z hz
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hA h1 ha hAi
  have hff' : ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) f :=
    ⟨fun p hp ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hAs hy⟩, hff.2⟩
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h1 isOrdinal_aleph1In hF hz
    (definable_step hF hf)
  have key (η : ZFSet.{u}) (hη : η ∈ aleph1In N) : Step (omegaFunsIn N) f η (restrict T η)
      (apply T η) := by
    obtain ⟨h, hh, h2, h3⟩ := exists_next hη hT hTf hf hff'
    exact hTs η hη ⟨h, hh, fun ξ hξ g hg hξg ↦ h2 ξ hξ g hg (mem_restrict.mp hξg).1, h3⟩
  refine ⟨T, hT, hTf, fun η hη ξ hξ ↦ ?_, fun g hg ↦ ?_⟩
  · have hξ1 : ξ ∈ aleph1In N := isOrdinal_aleph1In.isTransitive _ hη hξ
    exact (key η hη).1 ξ hξ _ (apply_mem_codomain hTf hξ1)
      (mem_restrict.mpr ⟨pair_apply hTf hξ1, ξ, hξ, _, rfl⟩)
  · obtain ⟨h, hh, hhg⟩ := hAu g hg
    obtain ⟨η, hη, hηh⟩ := hfs h hh
    obtain ⟨k, hk, hkT⟩ := (key η hη).2 h (hAs hh) hηh
    refine ⟨η, hη, fun m hm ↦ ?_⟩
    by_contra! hno
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
    refine hhg ⟨zfNat (max a b), zfNat_mem_omega _, fun n hn hmn ↦ ?_⟩
    have hhf := (mem_omegaFunsIn.mp (hAs hh)).2
    have hgf := (mem_omegaFunsIn.mp hg).2
    have hTηf := (mem_omegaFunsIn.mp (apply_mem_codomain hTf hη)).2
    have hhn := apply_mem_codomain hhf hn
    have hgn := apply_mem_codomain hgf hn
    have hTn := apply_mem_codomain hTηf hn
    have hlt := hkT n hn ((zfNat_subset_iff.mpr (le_max_right a b)).trans hmn) _ hhn
      (pair_apply hhf hn) _ hTn (pair_apply hTηf hn)
    have hnot := hno n hn ((zfNat_subset_iff.mpr (le_max_left a b)).trans hmn)
    rcases (isOrdinal_omega.mem hgn).mem_trichotomous (isOrdinal_omega.mem hhn) with h | h | h
    · exact (hnot ((isOrdinal_omega.mem hTn).isTransitive _ hlt h)).elim
    · exact h ▸ fun _ h ↦ h
    · exact (isOrdinal_omega.mem hgn).isTransitive _ h

/-- **An increasing unbounded family from `𝔟 = ℵ₁`.** Its sections are the sets below the graphs of
functions. This is `exists_family` with a weaker hypothesis than the continuum hypothesis. -/
theorem exists_family_of_boundingNumberEqAleph1In (hb : BoundingNumberEqAleph1In N) :
    ∃ B ∈ N, Unbounded N (aleph1In N) B ∧ Increasing (aleph1In N) B ∧
      ∃ T ∈ N, ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧ ∀ ξ n v,
        ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph1In N ∧ v ∈ apply (apply T ξ) n := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  obtain ⟨T, hT, hTf, hTi, hTd⟩ := exists_unbounded_sequence hb
  have hfn {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :=
    (mem_omegaFunsIn.mp (apply_mem_codomain hTf hξ)).2
  let B := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    x = ZFSet.pair ξ (ZFSet.pair n v) ∧ ∃ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ T ∧
      ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g ∧ v ∈ b)
    (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hB : B ∈ N := by
    refine sep_mem' (prod_mem h1 (prod_mem hω hω)) ?_
    definable_terms
  have hBm {ξ n v : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n v) ∈ B ↔ ξ ∈ aleph1In N ∧
      n ∈ ZFSet.omega.{u} ∧ v ∈ apply (apply T ξ) n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hξ, hn, hv⟩ ↦ ?_⟩
    · rintro ⟨-, ξ', hξ, n', hn, v', -, he, g, hg, hξg, b, -, hnb, hvb⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h1 h2 h3
      refine ⟨hξ, hn, ?_⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hTf) hξg,
        apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hg).2) hnb]
    · have hb := apply_mem_codomain (hfn hξ) hn
      have hv' := isOrdinal_omega.isTransitive _ hb hv
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hv'⟩⟩, ξ, hξ, n, hn, v, hv',
        rfl, _, apply_mem_codomain hTf hξ, pair_apply hTf hξ, _, hb, pair_apply (hfn hξ) hn, hv⟩
  refine ⟨B, hB, fun D hD htot ↦ ?_, fun ξ hξ η hη hlt ↦ ?_, T, hT, hTf,
    fun ξ n v h ↦ ⟨(hBm.mp h).1, (hBm.mp h).2.2⟩⟩
  · obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
      (P := fun n v ↦ ZFSet.pair n v ∈ D) hω hω (by
        unfold Definable2
        definable_terms) htot
    obtain ⟨η, hη, h⟩ := hTd g (mem_omegaFunsIn.mpr ⟨hg, hgf⟩)
    refine ⟨η, hη, fun m hm ↦ ?_⟩
    obtain ⟨n, hn, hmn, h⟩ := h m hm
    exact ⟨n, hn, hmn, _, apply_mem_codomain hgf hn, hgs n hn, hBm.mpr ⟨hη, hn, h⟩⟩
  · obtain ⟨m, hm, h⟩ := hTi η hη ξ hlt
    refine ⟨m, hm, fun n hn hmn v hv ↦ hBm.mpr ⟨hη, hn, ?_⟩⟩
    have hb := apply_mem_codomain (hfn hη) hn
    exact (isOrdinal_omega.mem hb).isTransitive _ (h n hn hmn _ (apply_mem_codomain (hfn hξ) hn)
      (pair_apply (hfn hξ) hn) _ hb (pair_apply (hfn hη) hn)) (hBm.mp hv).2.2

end TopologyByExample.Forcing.CanjarIteration
