/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Ground
public import TopologyByExample.Forcing.Cardinals.Dominating
public import TopologyByExample.Forcing.Cardinals.DominatingSentence
public import TopologyByExample.Forcing.Cohen.Dominating
public import TopologyByExample.Forcing.Combinatorics.Scales
public import TopologyByExample.Forcing.Sequence.BinaryAll
import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Unbounded families of length `ω₂`

* `exists_long_family`: if `𝔟` is not `ℵ₁` and there are only `ℵ₂` functions on the natural
  numbers, then there is an increasing unbounded family of length `ω₂`. Its sections are the sets
  below the graphs of functions.
* `not_dominatingNumberEqAleph1In_of_family`: if there is an increasing unbounded family of length
  `ω₂` whose sections are bounded by functions, then `𝔡` is not `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
The use of the shared forcing lemmas was written by Codex (OpenAI's AI model)
working under the direction of Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel CanjarIteration Scale

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- If `𝔟` is not `ℵ₁`, then a set of at most `ℵ₁` functions has a strict upper bound. -/
private theorem exists_strict_bound (hb : ¬ BoundingNumberEqAleph1In N) {E : ZFSet.{u}}
    (hE : E ∈ N) (hEF : E ⊆ omegaFunsIn N) (hEi : HasInjectionIn N E (aleph1In N)) :
    ∃ h ∈ omegaFunsIn N, ∀ g ∈ E, Below g h := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨h, hh, hEh⟩ : ∃ h ∈ omegaFunsIn N, ∀ g ∈ E, EventuallyLe g h := by
    by_contra! hno
    exact hb ⟨E, hE, hEi, hEF, hno⟩
  obtain ⟨hhN, hhf⟩ := mem_omegaFunsIn.mp hh
  obtain ⟨k, hk, hkf, hks⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
    (P := fun n v ↦ ∀ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ h → b ∈ v) hω hω (by
      unfold Definable2
      zfdef) fun n hn ↦ ⟨_, ZFSet.omega_succ (apply_mem_codomain hhf hn), fun b _ hb ↦ by
        rw [apply_eq_of_mem (isFunction_of_isFunc hhf) hb]
        exact ZFSet.mem_insert _ _⟩
  refine ⟨k, mem_omegaFunsIn.mpr ⟨hk, hkf⟩, fun g hg ↦ ?_⟩
  obtain ⟨m, hm, hle⟩ := hEh g hg
  refine ⟨m, hm, fun n hn hmn a ha hna b hb hnb ↦ ?_⟩
  have h1 := hle n hn hmn
  have hgf := (mem_omegaFunsIn.mp (hEF hg)).2
  have hhn := apply_mem_codomain hhf hn
  have h2 := hks n hn _ hhn (pair_apply_mem_of_isFunc hhf hn)
  rw [apply_eq_of_mem (isFunction_of_isFunc hkf) hnb] at h2
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hna] at h1
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  obtain ⟨c, hc⟩ := mem_omega_iff.mp hhn
  rw [hc] at h1 h2
  exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp h1).trans_lt (zfNat_mem_iff.mp h2))

/-- There is an increasing dominating sequence of length `ω₂`. -/
private theorem exists_long_scale (hb : ¬ BoundingNumberEqAleph1In N)
    (hi : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N)) : ∃ T ∈ N,
    ZFSet.IsFunc (aleph2In N) (omegaFunsIn N) T ∧
    (∀ η ∈ aleph2In N, ∀ ξ ∈ η, Below (apply T ξ) (apply T η)) ∧
    ∀ g ∈ omegaFunsIn N, ∃ η ∈ aleph2In N, Below g (apply T η) := by
  have h2 : aleph2In N ∈ N := aleph2In_mem
  have hF : omegaFunsIn N ∈ N := omegaFunsIn_mem
  have h0 := empty_mem N
  obtain ⟨z, hz, -⟩ := exists_strict_bound hb h0 (ZFSet.empty_subset _)
    (hasInjectionIn_of_subset h0 (ZFSet.empty_subset _))
  obtain ⟨f, hf, hff, hfs⟩ := hasSurjectionIn_of_hasInjectionIn hF h2 hz
    (hasInjectionIn_trans hF (powersetIn_mem omega_mem) h2 rnd_hasInjectionIn_omegaFunsIn_powerset
      hi)
  obtain ⟨T, hT, hTf, hTi, hTb⟩ := exists_increasing_above (Φ := fun _ ↦ True) h2
    isOrdinal_aleph2In (omega_subset_alephNatIn 2 ZFSet.omega_zero) hf hff (by
      unfold Definable1
      zfdef) fun η hη t ht htf ↦ by
        have hη' := (isLimitOrdinal_aleph2In (M := N)).2.2 η hη
        have hr := ran_mem ht
        obtain ⟨h, hh, hht⟩ := exists_strict_bound hb hr (fun g hg ↦ by
          obtain ⟨ξ, hξ⟩ := mem_ran.mp hg
          exact (ZFSet.pair_mem_prod.mp (htf.1 hξ)).2) (hasInjectionIn_trans hr (trans h2 hη')
            aleph1In_mem (hasInjectionIn_of_hasSurjectionIn hr (trans h2 hη') ⟨t, ht,
              ⟨fun z hz ↦ by
                obtain ⟨ξ, hξ, g, -, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
                exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hz⟩⟩, htf.2⟩, fun g hg ↦ by
                obtain ⟨ξ, hξ⟩ := mem_ran.mp hg
                exact ⟨ξ, (ZFSet.pair_mem_prod.mp (htf.1 hξ)).1, hξ⟩⟩)
            (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hη'))
        exact ⟨h, hh, trivial, fun ξ hξ ↦ hht _ (apply_mem_ran_of_isFunc htf hξ)⟩
  refine ⟨T, hT, hTf, hTi, fun g hg ↦ ?_⟩
  obtain ⟨η, hη, hηg⟩ := hfs g hg
  exact ⟨η, hη, apply_eq_of_mem (isFunction_of_isFunc hff) hηg ▸ (hTb η hη).1⟩

/-- **An increasing unbounded family of length `ω₂`.** It exists when `𝔟` is not `ℵ₁` and
`𝔠 ≤ ℵ₂`. Its sections are the sets below the graphs of functions. -/
theorem exists_long_family (hb : ¬ BoundingNumberEqAleph1In N)
    (hi : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N)) :
    ∃ B ∈ N, Unbounded N (aleph2In N) B ∧ Increasing (aleph2In N) B ∧
    (∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ZFSet.pair ξ (ZFSet.pair n w) ∈ B) ∧
    ∃ T ∈ N, ZFSet.IsFunc (aleph2In N) (omegaFunsIn N) T ∧ ∀ ξ n v,
      ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph2In N ∧ v ∈ apply (apply T ξ) n := by
  obtain ⟨T, hT, hTf, hTi, hTd⟩ := exists_long_scale hb hi
  refine exists_unbounded_family_of_sequence aleph2In_mem hT hTf hTi fun g hg ↦ ?_
  obtain ⟨η, hη, h⟩ := hTd g hg
  exact ⟨η, hη, h.often (mem_omegaFunsIn.mp hg).2
    (mem_omegaFunsIn.mp (apply_mem_codomain hTf hη)).2⟩

/-- An increasing unbounded family of length `ω₂` whose sections are bounded by functions shows that
`𝔡` is not `ℵ₁`. -/
theorem not_dominatingNumberEqAleph1In_of_family {B T : ZFSet.{u}} (hB : B ∈ N)
    (hu : Unbounded N (aleph2In N) B) (hinc : Increasing (aleph2In N) B)
    (hT : ∀ ξ ∈ aleph2In N, apply T ξ ∈ omegaFunsIn N)
    (hBT : ∀ ξ n v, ZFSet.pair ξ (ZFSet.pair n v) ∈ B → v ∈ apply (apply T ξ) n) :
    ¬ DominatingNumberEqAleph1In N := by
  rintro ⟨E, hE, hEi, hEF, hd⟩
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h2 : aleph2In N ∈ N := aleph2In_mem
  obtain ⟨s, hs, hsf, hss⟩ := exists_selector_of_definable (I := E) (B := aleph2In N)
    (P := fun g ξ ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ⊆ n ∧ ∃ v ∈ ZFSet.omega.{u},
      ZFSet.pair n v ∈ g ∧ ZFSet.pair ξ (ZFSet.pair n v) ∈ B) hE h2 (by
      unfold Definable2
      zfdef) fun g hg ↦ by
        obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp (hEF hg)
        exact hu g hgN fun n hn ↦ ⟨_, apply_mem_codomain hgf hn, pair_apply_mem_of_isFunc hgf hn⟩
  have hr := ran_mem hs
  have hrs : ran s ⊆ aleph2In N := fun y hy ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact (ZFSet.pair_mem_prod.mp (hsf.1 hx)).2
  have hri : HasInjectionIn N (ran s) (aleph1In N) :=
    hasInjectionIn_trans hr hE aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn hr hE ⟨s, hs, ⟨fun z hz ↦ by
        obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hsf.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hsf.2⟩, fun y hy ↦ by
        obtain ⟨x, hx⟩ := mem_ran.mp hy
        exact ⟨x, (ZFSet.pair_mem_prod.mp (hsf.1 hx)).1, hx⟩⟩) hEi
  obtain ⟨ρ, hρ, hρs⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 hr hrs hri
  have hρf := (mem_omegaFunsIn.mp (hT ρ hρ)).2
  obtain ⟨g, hg, k, hk, hle⟩ := hd _ (hT ρ hρ)
  have hgf := (mem_omegaFunsIn.mp (hEF hg)).2
  have hsg := apply_mem_ran_of_isFunc hsf hg
  obtain ⟨m, hm, h⟩ := hinc _ (hrs hsg) ρ hρ (hρs hsg)
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hn, hmn, v, hv, hnv, hvB⟩ := hss g hg _ (zfNat_mem_omega (max a b))
  have h1 := hBT _ _ _ (h n hn ((zfNat_subset_iff.mpr (le_max_left a b)).trans hmn) v hvB)
  have h3 := hle n hn ((zfNat_subset_iff.mpr (le_max_right a b)).trans hmn) h1
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hnv] at h3
  exact ZFSet.mem_irrefl v h3

end TopologyByExample.Forcing.CompactnessFails
