/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.CanjarIteration.Promise
public import TopologyByExample.Forcing.Combinatorics.Axioms
import TopologyByExample.Forcing.Combinatorics.Scales

/-!
# The unbounded family of the ground model

The continuum hypothesis gives a sequence of functions of length `ω₁` that increases modulo
finite sets and dominates every function. The sets below the graphs form an increasing unbounded
family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The continuum hypothesis gives an increasing unbounded family of length `ω₁`. Its sections are
the sets below the graphs of functions. -/
theorem exists_family (hCH : CHIn N) : ∃ B ∈ N, Unbounded N (aleph1In N) B ∧
    Increasing (aleph1In N) B ∧
    (∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ZFSet.pair ξ (ZFSet.pair n w) ∈ B) ∧
    ∃ T ∈ N, ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧ ∀ ξ n v,
      ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph1In N ∧ v ∈ apply (apply T ξ) n := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph1In N ∈ N := aleph1In_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  obtain ⟨T, hT, hTf, hTi, hTd⟩ := Scale.exists_scale hCH
  have hfn {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) :=
    ((mem_funsIn hω hω).mp (apply_mem_codomain hTf hξ)).2
  have hval {F ξ a b : ZFSet.{u}} (hFf : ZFSet.IsFunc a b F) (hξ : ξ ∈ a) :
      ZFSet.pair ξ (apply F ξ) ∈ F := by
    obtain ⟨y, hy, -⟩ := hFf.2 ξ hξ
    rwa [apply_eq_of_mem (isFunction_of_isFunc hFf) hy]
  have homega {a b : ZFSet.{u}} (ha : a ∈ b) (hb : b ∈ ZFSet.omega.{u}) : a ∈ ZFSet.omega.{u} :=
    isOrdinal_omega.isTransitive _ hb ha
  let B := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph1In N, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    x = ZFSet.pair ξ (ZFSet.pair n v) ∧ ∃ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ T ∧
      ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g ∧ v ∈ b)
    (ZFSet.prod (aleph1In N) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hB : B ∈ N := by
    refine sep_mem' (prod_mem h1 (prod_mem hω hω)) ?_
    zfdef
  have hBm {ξ n v : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n v) ∈ B ↔ ξ ∈ aleph1In N ∧
      n ∈ ZFSet.omega.{u} ∧ v ∈ apply (apply T ξ) n := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hξ, hn, hv⟩ ↦ ?_⟩
    · rintro ⟨-, ξ', hξ, n', hn, v', -, he, g, hg, hξg, b, -, hnb, hvb⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      obtain ⟨h2, h3⟩ := ZFSet.pair_inj.mp h2
      subst h1 h2 h3
      refine ⟨hξ, hn, ?_⟩
      rwa [apply_eq_of_mem (isFunction_of_isFunc hTf) hξg,
        apply_eq_of_mem (isFunction_of_isFunc ((mem_funsIn hω hω).mp hg).2) hnb]
    · have hb := apply_mem_codomain (hfn hξ) hn
      have hv' := homega hv hb
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.pair_mem_prod.mpr ⟨hn, hv'⟩⟩, ξ, hξ, n, hn, v, hv',
        rfl, _, apply_mem_codomain hTf hξ, hval hTf hξ, _, hb, hval (hfn hξ) hn, hv⟩
  refine ⟨B, hB, fun D hD htot ↦ ?_, fun ξ hξ η hη hlt ↦ ?_, fun ξ n v w hwv h ↦ ?_, T, hT, hTf,
    fun ξ n v h ↦ ⟨(hBm.mp h).1, (hBm.mp h).2.2⟩⟩
  · obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
      (P := fun n v ↦ ZFSet.pair n v ∈ D) hω hω (by
        unfold Definable2
        zfdef) htot
    obtain ⟨η, hη, k, hk, hkg⟩ := hTd g ((mem_funsIn hω hω).mpr ⟨hg, hgf⟩)
    refine ⟨η, hη, fun m hm ↦ ?_⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
    have hn := zfNat_mem_omega.{u} (max a b)
    have hgn := apply_mem_codomain hgf hn
    exact ⟨_, hn, zfNat_subset_iff.mpr (le_max_left a b), _, hgn, hgs _ hn, hBm.mpr ⟨hη, hn,
      hkg _ hn (zfNat_subset_iff.mpr (le_max_right a b)) _ hgn (hval hgf hn) _
        (apply_mem_codomain (hfn hη) hn) (hval (hfn hη) hn)⟩⟩
  · obtain ⟨m, hm, h⟩ := hTi η hη ξ hlt
    refine ⟨m, hm, fun n hn hmn v hv ↦ hBm.mpr ⟨hη, hn, ?_⟩⟩
    have hb := apply_mem_codomain (hfn hη) hn
    exact (isOrdinal_omega.mem hb).isTransitive _ (h n hn hmn _ (apply_mem_codomain (hfn hξ) hn)
      (hval (hfn hξ) hn) _ hb (hval (hfn hη) hn)) (hBm.mp hv).2.2
  · obtain ⟨hξ, hn, hv⟩ := hBm.mp h
    exact hBm.mpr ⟨hξ, hn, (isOrdinal_omega.mem (apply_mem_codomain (hfn hξ) hn)).isTransitive _
      hv hwv⟩

end TopologyByExample.Forcing.CanjarIteration
