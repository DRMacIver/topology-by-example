/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Definable
public import TopologyByExample.Forcing.CanjarIteration.Promise
public import TopologyByExample.Forcing.Combinatorics.Axioms
public import TopologyByExample.Forcing.Combinatorics.Scales

/-!
# The unbounded family of the ground model

The sets below the graphs of a sequence of functions which increases modulo finite sets form an
increasing family, and this family is unbounded if no function bounds the sequence. The continuum
hypothesis gives such a sequence of length `ω₁`, and so does the weaker hypothesis `𝔟 = ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CanjarIteration

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- **Families below graphs.** The sets below the graphs of an increasing sequence of functions form
an increasing family. -/
theorem exists_family_of_sequence {κ T : ZFSet.{u}} (hκ : κ ∈ N) (hT : T ∈ N)
    (hTf : ZFSet.IsFunc κ (omegaFunsIn N) T)
    (hTi : ∀ η ∈ κ, ∀ ξ ∈ η, Scale.Below (apply T ξ) (apply T η)) :
    ∃ B ∈ N, Increasing κ B ∧
      (∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
        ZFSet.pair ξ (ZFSet.pair n w) ∈ B) ∧
      ∀ ξ n v, ZFSet.pair ξ (ZFSet.pair n v) ∈ B ↔
        ξ ∈ κ ∧ n ∈ ZFSet.omega.{u} ∧ v ∈ apply (apply T ξ) n := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hF : omegaFunsIn N ∈ N := funsIn_mem hω hω
  have hfn {ξ : ZFSet.{u}} (hξ : ξ ∈ κ) :=
    (mem_omegaFunsIn.mp (apply_mem_codomain hTf hξ)).2
  have hval {F ξ a b : ZFSet.{u}} (hFf : ZFSet.IsFunc a b F) (hξ : ξ ∈ a) :
      ZFSet.pair ξ (apply F ξ) ∈ F :=
    pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hξ)
  let B := ZFSet.sep (fun x ↦ ∃ ξ ∈ κ, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    x = ZFSet.pair ξ (ZFSet.pair n v) ∧ ∃ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ T ∧
      ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g ∧ v ∈ b)
    (ZFSet.prod κ (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hB : B ∈ N := by
    refine sep_mem' (prod_mem hκ (prod_mem hω hω)) ?_
    zfdef
  have hBm (ξ n v : ZFSet.{u}) : ZFSet.pair ξ (ZFSet.pair n v) ∈ B ↔ ξ ∈ κ ∧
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
        rfl, _, apply_mem_codomain hTf hξ, hval hTf hξ, _, hb, hval (hfn hξ) hn, hv⟩
  refine ⟨B, hB, fun ξ hξ η hη hlt ↦ ?_, fun ξ n v w hwv h ↦ ?_, hBm⟩
  · obtain ⟨m, hm, h⟩ := (hTi η hη ξ hlt).apply_mem (hfn hξ) (hfn hη)
    exact ⟨m, hm, fun n hn hmn v hv ↦ (hBm _ _ _).mpr ⟨hη, hn, (isOrdinal_omega.mem
      (apply_mem_codomain (hfn hη) hn)).isTransitive _ (h n hn hmn) ((hBm _ _ _).mp hv).2.2⟩⟩
  · obtain ⟨hξ, hn, hv⟩ := (hBm _ _ _).mp h
    exact (hBm _ _ _).mpr ⟨hξ, hn, (isOrdinal_omega.mem
      (apply_mem_codomain (hfn hξ) hn)).isTransitive _ hv hwv⟩

/-- If each function is infinitely often strictly below a member of the sequence, then the family of
the sets below the graphs is unbounded. -/
theorem exists_unbounded_family_of_sequence {κ T : ZFSet.{u}} (hκ : κ ∈ N) (hT : T ∈ N)
    (hTf : ZFSet.IsFunc κ (omegaFunsIn N) T)
    (hTi : ∀ η ∈ κ, ∀ ξ ∈ η, Scale.Below (apply T ξ) (apply T η))
    (hTu : ∀ g ∈ omegaFunsIn N, ∃ η ∈ κ, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u},
      m ⊆ n ∧ apply g n ∈ apply (apply T η) n) :
    ∃ B ∈ N, Unbounded N κ B ∧ Increasing κ B ∧
      (∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B →
        ZFSet.pair ξ (ZFSet.pair n w) ∈ B) ∧
      ∃ T ∈ N, ZFSet.IsFunc κ (omegaFunsIn N) T ∧ ∀ ξ n v,
        ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ κ ∧ v ∈ apply (apply T ξ) n := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨B, hB, hinc, hdown, hBm⟩ := exists_family_of_sequence hκ hT hTf hTi
  refine ⟨B, hB, fun D hD htot ↦ ?_, hinc, hdown, T, hT, hTf, fun ξ n v h ↦
    ⟨((hBm _ _ _).mp h).1, ((hBm _ _ _).mp h).2.2⟩⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
    (P := fun n v ↦ ZFSet.pair n v ∈ D) hω hω (by
      unfold Definable2
      zfdef) htot
  obtain ⟨η, hη, h⟩ := hTu g (mem_omegaFunsIn.mpr ⟨hg, hgf⟩)
  refine ⟨η, hη, fun m hm ↦ ?_⟩
  obtain ⟨n, hn, hmn, h⟩ := h m hm
  exact ⟨n, hn, hmn, _, apply_mem_codomain hgf hn, hgs n hn, (hBm _ _ _).mpr ⟨hη, hn, h⟩⟩

/-- The continuum hypothesis gives an increasing unbounded family of length `ω₁`. Its sections are
the sets below the graphs of functions. -/
theorem exists_family (hCH : CHIn N) : ∃ B ∈ N, Unbounded N (aleph1In N) B ∧
    Increasing (aleph1In N) B ∧
    (∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ZFSet.pair ξ (ZFSet.pair n w) ∈ B) ∧
    ∃ T ∈ N, ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧ ∀ ξ n v,
      ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph1In N ∧ v ∈ apply (apply T ξ) n := by
  obtain ⟨T, hT, hTf, hTi, hTd⟩ := Scale.exists_scale hCH
  refine exists_unbounded_family_of_sequence aleph1In_mem hT hTf hTi fun g hg ↦ ?_
  obtain ⟨η, hη, h⟩ := hTd g hg
  exact ⟨η, hη, h.often (mem_omegaFunsIn.mp hg).2
    (mem_omegaFunsIn.mp (apply_mem_codomain hTf hη)).2⟩

/-- If `𝔟 = ℵ₁`, then there is an increasing unbounded family of length `ω₁`. Its sections are the
sets below the graphs of functions. -/
theorem exists_family_of_boundingNumberEqAleph1In (hb : BoundingNumberEqAleph1In N) :
    ∃ B ∈ N, Unbounded N (aleph1In N) B ∧ Increasing (aleph1In N) B ∧
      ∃ T ∈ N, ZFSet.IsFunc (aleph1In N) (omegaFunsIn N) T ∧ ∀ ξ n v,
        ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph1In N ∧ v ∈ apply (apply T ξ) n := by
  obtain ⟨z, hz⟩ := Scale.exists_mem_omegaFunsIn (N := N)
  obtain ⟨A, hA, hAi, hAs, hAu⟩ := hb
  obtain ⟨a, ha, -⟩ := hAu z hz
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hA aleph1In_mem ha hAi
  obtain ⟨T, hT, hTf, hTi, hTb⟩ := Scale.exists_increasing_above_aleph1 hf ⟨fun p hp ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hAs hy⟩, hff.2⟩
  suffices hTu : ∀ g ∈ omegaFunsIn N, ∃ η ∈ aleph1In N, ∀ m ∈ ZFSet.omega.{u},
      ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ apply g n ∈ apply (apply T η) n by
    obtain ⟨B, hB, hu, hinc, -, h⟩ :=
      exists_unbounded_family_of_sequence aleph1In_mem hT hTf hTi hTu
    exact ⟨B, hB, hu, hinc, h⟩
  intro g hg
  obtain ⟨h, hh, hhg⟩ := hAu g hg
  obtain ⟨η, hη, hηh⟩ := hfs h hh
  have hhf := (mem_omegaFunsIn.mp (hAs hh)).2
  have hgf := (mem_omegaFunsIn.mp hg).2
  have hTηf := (mem_omegaFunsIn.mp (apply_mem_codomain hTf hη)).2
  have hb := hTb η hη
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) hηh] at hb
  obtain ⟨k, hk, hkT⟩ := hb.apply_mem hhf hTηf
  refine ⟨η, hη, fun m hm ↦ ?_⟩
  by_contra! hno
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  refine hhg ⟨zfNat (max a b), zfNat_mem_omega _, fun n hn hmn ↦ ?_⟩
  have hgn := isOrdinal_omega.mem (apply_mem_codomain hgf hn)
  have hlt := hkT n hn ((zfNat_subset_iff.mpr (le_max_right a b)).trans hmn)
  have hnot := hno n hn ((zfNat_subset_iff.mpr (le_max_left a b)).trans hmn)
  rcases hgn.mem_trichotomous (isOrdinal_omega.mem (apply_mem_codomain hhf hn)) with h | h | h
  · exact (hnot ((isOrdinal_omega.mem (apply_mem_codomain hTηf hn)).isTransitive _ hlt h)).elim
  · exact h ▸ fun _ h ↦ h
  · exact hgn.isTransitive _ h

end TopologyByExample.Forcing.CanjarIteration
