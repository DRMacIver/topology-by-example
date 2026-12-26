/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CanjarIteration.Ground
public import TopologyByExample.Forcing.Examples.DominatingNumberBase
import all TopologyByExample.Forcing.CanjarIteration.Ground
import all TopologyByExample.Forcing.Examples.DominatingNumberBase
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Unbounded families of length `ω₂`

* `exists_long_family`: if `𝔟` is not `ℵ₁` and there are only `ℵ₂` functions on the natural
  numbers, then there is an increasing unbounded family of length `ω₂`. Its sections are the sets
  below the graphs of functions.
* `not_dominatingNumberEqAleph1In_of_family`: if there is an increasing unbounded family of length
  `ω₂` whose sections are bounded by functions, then `𝔡` is not `ℵ₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactnessFails

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N]

private theorem pair_apply {F ξ a b : ZFSet.{u}} (hF : ZFSet.IsFunc a b F) (hξ : ξ ∈ a) :
    ZFSet.pair ξ (apply F ξ) ∈ F := by
  obtain ⟨y, hy, -⟩ := hF.2 ξ hξ
  rwa [apply_eq_of_mem (isFunction_of_isFunc hF) hy]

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
      definable_terms) fun n hn ↦ ⟨_, ZFSet.omega_succ (apply_mem_codomain hhf hn), fun b _ hb ↦ by
        rw [apply_eq_of_mem (isFunction_of_isFunc hhf) hb]
        exact ZFSet.mem_insert _ _⟩
  refine ⟨k, mem_omegaFunsIn.mpr ⟨hk, hkf⟩, fun g hg ↦ ?_⟩
  obtain ⟨m, hm, hle⟩ := hEh g hg
  refine ⟨m, hm, fun n hn hmn a ha hna b hb hnb ↦ ?_⟩
  have h1 := hle n hn hmn
  have hgf := (mem_omegaFunsIn.mp (hEF hg)).2
  have hhn := apply_mem_codomain hhf hn
  have h2 := hks n hn _ hhn (pair_apply hhf hn)
  rw [apply_eq_of_mem (isFunction_of_isFunc hkf) hnb] at h2
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hna] at h1
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
  obtain ⟨c, hc⟩ := mem_omega_iff.mp hhn
  rw [hc] at h1 h2
  exact zfNat_mem_iff.mpr ((zfNat_subset_iff.mp h1).trans_lt (zfNat_mem_iff.mp h2))

/-- The step of the recursion. -/
private theorem exists_next_long (hb : ¬ BoundingNumberEqAleph1In N) {η T f : ZFSet.{u}}
    (hη : η ∈ aleph2In N) (hT : T ∈ N) (hTf : ZFSet.IsFunc (aleph2In N) (omegaFunsIn N) T)
    (hf : f ∈ N) (hff : ZFSet.IsFunc (aleph2In N) (omegaFunsIn N) f) : ∃ h ∈ omegaFunsIn N,
      (∀ ξ ∈ η, ∀ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ T → Below g h) ∧
      ∀ g ∈ omegaFunsIn N, ZFSet.pair η g ∈ f → Below g h := by
  have h2 : aleph2In N ∈ N := aleph2In_mem
  have hF : omegaFunsIn N ∈ N := omegaFunsIn_mem
  have hηN := trans h2 hη
  have hi := (isLimitOrdinal_aleph2In (M := N)).2.2 η hη
  have hiN := trans h2 hi
  have hsub : η ⊆ aleph2In N := isOrdinal_aleph2In.isTransitive _ hη
  let U := ZFSet.sep (fun x ↦ ∃ ξ ∈ insert η η, ∃ g ∈ omegaFunsIn N, x = ZFSet.pair ξ g ∧
      ((ξ ∈ η ∧ ZFSet.pair ξ g ∈ T) ∨ (ξ = η ∧ ZFSet.pair ξ g ∈ f)))
    (ZFSet.prod (insert η η) (omegaFunsIn N))
  have hU : U ∈ N := by
    refine sep_mem' (prod_mem hiN hF) ?_
    definable_terms
  have hUm {ξ g : ZFSet.{u}} : ZFSet.pair ξ g ∈ U ↔ g ∈ omegaFunsIn N ∧
      ((ξ ∈ η ∧ ZFSet.pair ξ g ∈ T) ∨ (ξ = η ∧ ZFSet.pair ξ g ∈ f)) := by
    refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hg, h⟩ ↦ ?_⟩
    · rintro ⟨-, ξ', -, g', hg, he, h⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp he
      subst h1 h2
      exact ⟨hg, h⟩
    · have hξ : ξ ∈ insert η η :=
        ZFSet.mem_insert_iff.mpr (h.elim (fun h ↦ .inr h.1) fun h ↦ .inl h.1)
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hg⟩, ξ, hξ, g, hg, rfl, h⟩
  have hUf : ZFSet.IsFunc (insert η η) (ran U) U := by
    refine ⟨fun x hx ↦ ?_, fun ξ hξ ↦ ?_⟩
    · obtain ⟨ξ, hξ, g, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hx).1
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, mem_ran.mpr ⟨ξ, hx⟩⟩
    · rcases ZFSet.mem_insert_iff.mp hξ with rfl | hξ
      · refine ⟨apply f ξ, hUm.mpr ⟨apply_mem_codomain hff hη, .inr ⟨rfl, pair_apply hff hη⟩⟩,
          fun g hg ↦ ?_⟩
        rcases (hUm.mp hg).2 with h | h
        · exact (ZFSet.mem_irrefl _ h.1).elim
        · exact (apply_eq_of_mem (isFunction_of_isFunc hff) h.2).symm
      · refine ⟨apply T ξ, hUm.mpr ⟨apply_mem_codomain hTf (hsub hξ), .inl ⟨hξ,
          pair_apply hTf (hsub hξ)⟩⟩, fun g hg ↦ ?_⟩
        rcases (hUm.mp hg).2 with h | h
        · exact (apply_eq_of_mem (isFunction_of_isFunc hTf) h.2).symm
        · exact (ZFSet.mem_irrefl η (by simpa [h.1] using hξ)).elim
  have hrU := ran_mem hU
  have hUi : HasInjectionIn N (ran U) (aleph1In N) :=
    hasInjectionIn_trans hrU hiN aleph1In_mem
      (hasInjectionIn_of_hasSurjectionIn hrU hiN ⟨U, hU, hUf, fun y hy ↦ by
        obtain ⟨x, hx⟩ := mem_ran.mp hy
        exact ⟨x, (ZFSet.pair_mem_prod.mp (hUf.1 hx)).1, hx⟩⟩)
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hi)
  obtain ⟨h, hh, hhU⟩ := exists_strict_bound hb hrU (fun g hg ↦ by
    obtain ⟨x, hx⟩ := mem_ran.mp hg
    exact (hUm.mp hx).1) hUi
  exact ⟨h, hh, fun ξ hξ g hg hξg ↦ hhU g (mem_ran.mpr ⟨ξ, hUm.mpr ⟨hg, .inl ⟨hξ, hξg⟩⟩⟩),
    fun g hg hηg ↦ hhU g (mem_ran.mpr ⟨η, hUm.mpr ⟨hg, .inr ⟨rfl, hηg⟩⟩⟩)⟩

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
  obtain ⟨T, hT, hTf, hTs⟩ := exists_recursion_of_definable h2 isOrdinal_aleph2In hF hz
    (definable_step hF hf)
  have key (η : ZFSet.{u}) (hη : η ∈ aleph2In N) : Step (omegaFunsIn N) f η (restrict T η)
      (apply T η) := by
    obtain ⟨h, hh, h3, h4⟩ := exists_next_long hb hη hT hTf hf hff
    exact hTs η hη ⟨h, hh, fun ξ hξ g hg hξg ↦ h3 ξ hξ g hg (mem_restrict.mp hξg).1, h4⟩
  refine ⟨T, hT, hTf, fun η hη ξ hξ ↦ ?_, fun g hg ↦ ?_⟩
  · have hξ2 : ξ ∈ aleph2In N := isOrdinal_aleph2In.isTransitive _ hη hξ
    exact (key η hη).1 ξ hξ _ (apply_mem_codomain hTf hξ2)
      (mem_restrict.mpr ⟨pair_apply hTf hξ2, ξ, hξ, _, rfl⟩)
  · obtain ⟨η, hη, hηg⟩ := hfs g hg
    exact ⟨η, hη, (key η hη).2 g hg hηg⟩

/-- **An increasing unbounded family of length `ω₂`.** It exists when `𝔟` is not `ℵ₁` and
`𝔠 ≤ ℵ₂`. Its sections are the sets below the graphs of functions. -/
theorem exists_long_family (hb : ¬ BoundingNumberEqAleph1In N)
    (hi : HasInjectionIn N (powersetIn N ZFSet.omega) (aleph2In N)) :
    ∃ B ∈ N, Unbounded N (aleph2In N) B ∧ Increasing (aleph2In N) B ∧
    (∀ ξ n v w, w ∈ v → ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ZFSet.pair ξ (ZFSet.pair n w) ∈ B) ∧
    ∃ T ∈ N, ZFSet.IsFunc (aleph2In N) (omegaFunsIn N) T ∧ ∀ ξ n v,
      ZFSet.pair ξ (ZFSet.pair n v) ∈ B → ξ ∈ aleph2In N ∧ v ∈ apply (apply T ξ) n := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have h1 : aleph2In N ∈ N := aleph2In_mem
  have hF : omegaFunsIn N ∈ N := omegaFunsIn_mem
  obtain ⟨T, hT, hTf, hTi, hTd⟩ := exists_long_scale hb hi
  have hfn {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph2In N) :=
    (mem_omegaFunsIn.mp (apply_mem_codomain hTf hξ)).2
  let B := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph2In N, ∃ n ∈ ZFSet.omega.{u}, ∃ v ∈ ZFSet.omega.{u},
    x = ZFSet.pair ξ (ZFSet.pair n v) ∧ ∃ g ∈ omegaFunsIn N, ZFSet.pair ξ g ∈ T ∧
      ∃ b ∈ ZFSet.omega.{u}, ZFSet.pair n b ∈ g ∧ v ∈ b)
    (ZFSet.prod (aleph2In N) (ZFSet.prod ZFSet.omega ZFSet.omega))
  have hB : B ∈ N := by
    refine sep_mem' (prod_mem h1 (prod_mem hω hω)) ?_
    definable_terms
  have hBm {ξ n v : ZFSet.{u}} : ZFSet.pair ξ (ZFSet.pair n v) ∈ B ↔ ξ ∈ aleph2In N ∧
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
  refine ⟨B, hB, fun D hD htot ↦ ?_, fun ξ hξ η hη hlt ↦ ?_, fun ξ n v w hwv h ↦ ?_, T, hT, hTf,
    fun ξ n v h ↦ ⟨(hBm.mp h).1, (hBm.mp h).2.2⟩⟩
  · obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (I := ZFSet.omega) (B := ZFSet.omega)
      (P := fun n v ↦ ZFSet.pair n v ∈ D) hω hω (by
        unfold Definable2
        definable_terms) htot
    obtain ⟨η, hη, k, hk, hkg⟩ := hTd g (mem_omegaFunsIn.mpr ⟨hg, hgf⟩)
    refine ⟨η, hη, fun m hm ↦ ?_⟩
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
    have hn := zfNat_mem_omega.{u} (max a b)
    have hgn := apply_mem_codomain hgf hn
    exact ⟨_, hn, zfNat_subset_iff.mpr (le_max_left a b), _, hgn, hgs _ hn, hBm.mpr ⟨hη, hn,
      hkg _ hn (zfNat_subset_iff.mpr (le_max_right a b)) _ hgn (pair_apply hgf hn) _
        (apply_mem_codomain (hfn hη) hn) (pair_apply (hfn hη) hn)⟩⟩
  · obtain ⟨m, hm, h⟩ := hTi η hη ξ hlt
    refine ⟨m, hm, fun n hn hmn v hv ↦ hBm.mpr ⟨hη, hn, ?_⟩⟩
    have hb := apply_mem_codomain (hfn hη) hn
    exact (isOrdinal_omega.mem hb).isTransitive _ (h n hn hmn _ (apply_mem_codomain (hfn hξ) hn)
      (pair_apply (hfn hξ) hn) _ hb (pair_apply (hfn hη) hn)) (hBm.mp hv).2.2
  · obtain ⟨hξ, hn, hv⟩ := hBm.mp h
    exact hBm.mpr ⟨hξ, hn, (isOrdinal_omega.mem (apply_mem_codomain (hfn hξ) hn)).isTransitive _
      hv hwv⟩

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
      definable_terms) fun g hg ↦ by
        obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp (hEF hg)
        exact hu g hgN fun n hn ↦ ⟨_, apply_mem_codomain hgf hn, pair_apply hgf hn⟩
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
  have hsg := mem_ran.mpr ⟨g, pair_apply hsf hg⟩
  obtain ⟨m, hm, h⟩ := hinc _ (hrs hsg) ρ hρ (hρs hsg)
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hk
  obtain ⟨n, hn, hmn, v, hv, hnv, hvB⟩ := hss g hg _ (zfNat_mem_omega (max a b))
  have h1 := hBT _ _ _ (h n hn ((zfNat_subset_iff.mpr (le_max_left a b)).trans hmn) v hvB)
  have h3 := hle n hn ((zfNat_subset_iff.mpr (le_max_right a b)).trans hmn) h1
  rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hnv] at h3
  exact ZFSet.mem_irrefl v h3

end TopologyByExample.Forcing.CompactnessFails
