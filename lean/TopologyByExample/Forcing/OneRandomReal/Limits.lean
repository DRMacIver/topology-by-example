/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Cardinals.Countable
public import TopologyByExample.Forcing.Cardinals.Injection
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.ProperPreservation.Decided

/-!
# Eventual membership in a sequence of relatively closed unions

On a set of `ℵ₁` reals, if `𝔟 > ℵ₁`, eventual membership in a sequence of countable unions
of closed sets is again a countable union of closed sets, relatively to the given set. At
each point choose the index of a closed witness whenever possible. A common eventual bound
reduces the countable unions to finite ones for all sufficiently late terms at that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel ProperPreservation

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X Y : ZFSet.{u}}

/-- Bound the witnesses to any definable sequence of existential assertions on a small set. -/
private theorem bound_witnesses (hb : ¬ BoundingNumberEqAleph1In V)
    (hX : X ∈ V) (hXs : HasInjectionIn V X (aleph1In V))
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R) :
    ∃ g ∈ omegaFunsIn V, ∀ x ∈ X, ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, N ⊆ n →
      (∃ j ∈ ZFSet.omega.{u}, R x n j) → ∃ j ∈ ZFSet.omega.{u}, j ⊆ apply g n ∧ R x n j := by
  have hω := omega_mem (M := V)
  have hΩ := omegaFunsIn_mem (M := V)
  let T (x f : ZFSet.{u}) := ∀ n ∈ ZFSet.omega.{u}, (∃ j ∈ ZFSet.omega.{u}, R x n j) →
    ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair n k ∈ f → R x n k
  have hT : Definable2 V T := by unfold T; zfdef [hR]
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hX hΩ hT fun x hx ↦ by
    have hxV := trans hX hx
    obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun n k ↦
      (∃ j ∈ ZFSet.omega.{u}, R x n j) → R x n k) hω hω (by zfdef [hR]) fun n _ ↦ by
        by_cases h : ∃ j ∈ ZFSet.omega.{u}, R x n j
        · obtain ⟨j, hj, hr⟩ := h
          exact ⟨j, hj, fun _ ↦ hr⟩
        · exact ⟨∅, ZFSet.omega_zero, fun h' ↦ (h h').elim⟩
    refine ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, fun n hn h k _ hk ↦ ?_⟩
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hff) hk
    exact hfs n hn h
  have hsub : ran F ⊆ omegaFunsIn V := by
    intro f hf
    obtain ⟨x, hx⟩ := mem_ran.mp hf
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hx)).2
  have hsmall := hasInjectionIn_trans (ran_mem hF) hX aleph1In_mem
    (hasInjectionIn_ran_of_func hX hF hFf) hXs
  have h : ¬ ∀ g ∈ omegaFunsIn V, ∃ f ∈ ran F, ¬ EventuallyLe f g :=
    fun h ↦ hb ⟨_, ran_mem hF, hsmall, hsub, h⟩
  push Not at h
  obtain ⟨g, hg, h⟩ := h
  refine ⟨g, hg, fun x hx ↦ ?_⟩
  have hfx := apply_mem_codomain hFf hx
  have hf := (mem_omegaFunsIn.mp hfx).2
  have hr : apply F x ∈ ran F := mem_ran.mpr
    ⟨x, pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hx)⟩
  obtain ⟨N, hN, hle⟩ := h _ hr
  refine ⟨N, hN, fun n hn hNn he ↦ ⟨_, apply_mem_codomain hf hn, hle n hn hNn, ?_⟩⟩
  exact hFs x hx n hn he _ (apply_mem_codomain hf hn)
    (pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn))

/-- If every sufficiently long prefix can be certified using finitely many alternatives,
one alternative certifies all prefixes. -/
private theorem compact_choice {x q : ZFSet.{u}} (hx : ZFSet.IsFunc ZFSet.omega (zfNat 2) x)
    (hq : q ∈ ZFSet.omega) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (h : ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → ∃ j ∈ ZFSet.omega.{u}, j ⊆ q ∧
      ∀ t ∈ rndBinSeqs.{u}, t ⊆ s → R j t) :
    ∃ j ∈ ZFSet.omega.{u}, ∀ t ∈ rndBinSeqs.{u}, t ⊆ x → R j t := by
  obtain ⟨q, rfl⟩ := mem_omega_iff.mp hq
  by_contra! hno
  have hex (j : ℕ) : ∃ k : ℕ, ∃ t ∈ rndBinSeqs.{u}, t ⊆ x ∧
      ZFSet.IsFunc (zfNat k) (zfNat 2) t ∧ ¬ R (zfNat j) t := by
    obtain ⟨t, ht, htx, hn⟩ := hno _ (zfNat_mem_omega j)
    obtain ⟨k, hk, htf⟩ := mem_finSeqs.mp ht
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    exact ⟨k, t, ht, htx, htf, hn⟩
  choose k hk using hex
  obtain ⟨m, hm⟩ := ((Set.finite_Iic q).image k).bddAbove
  have hs : restrict x (zfNat m) ∈ rndBinSeqs :=
    mem_finSeqs.mpr ⟨_, zfNat_mem_omega m,
      (mem_rndLevel (zfNat_mem_omega m)).mp (restrict_mem_rndLevel_of_cantor hx m)⟩
  obtain ⟨j, hj, hjq, hcert⟩ := h _ hs (fun _ h ↦ (mem_restrict.mp h).1)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨t, ht, htx, htf, hn⟩ := hk j
  have hkm := zfNat_subset_iff.mpr (hm ⟨j, zfNat_subset_iff.mp hjq, rfl⟩)
  refine hn (hcert t ht fun z hz ↦ ?_)
  obtain ⟨a, ha, b, _, rfl⟩ := ZFSet.mem_prod.mp (htf.1 hz)
  exact mem_restrict.mpr ⟨htx hz, a, hkm ha, b, rfl⟩

/-- On a set of at most `ℵ₁` points, an eventual test by countable unions of closed sets is
itself a countable union of closed sets if the bounding number is larger than `ℵ₁`. -/
theorem exists_limit_trees (hb : ¬ BoundingNumberEqAleph1In V)
    (hX : X ∈ V) (hXs : HasInjectionIn V X (aleph1In V)) (hXC : X ⊆ cantorRealsIn V)
    {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable3 V R)
    (h : ∀ x ∈ X, x ∈ Y ↔ ∀ᶠ n : ℕ in Filter.atTop, ∃ j ∈ ZFSet.omega.{u},
      ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → R (zfNat n) j s) :
    ∃ ℱ ∈ V, IsCountableIn V ℱ ∧ ∀ x ∈ X, x ∈ Y ↔ ∃ T ∈ ℱ, InTreeBody x T := by
  have hω := omega_mem (M := V)
  have hB := rndBinSeqs_mem (M := V)
  have hPB := powersetIn_mem hB
  let W (x n j : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ⊆ x → R n j s
  have hW : Definable3 V W := by unfold W; zfdef [hR]
  obtain ⟨g, hg, hbound⟩ := bound_witnesses hb hX hXs hW
  obtain ⟨hgV, hgf⟩ := mem_omegaFunsIn.mp hg
  let P (N s : ZFSet.{u}) := ∀ n ∈ ZFSet.omega.{u}, N ⊆ n →
    ∀ q ∈ ZFSet.omega.{u}, ZFSet.pair n q ∈ g → ∃ j ∈ ZFSet.omega.{u}, j ⊆ q ∧ W s n j
  have hP : Definable2 V P := by unfold P; zfdef [hW]
  let B (T N : ZFSet.{u}) := ∀ s ∈ rndBinSeqs.{u}, s ∈ T ↔ P N s
  have hBT : Definable2 V B := by unfold B; zfdef [hP]
  let ℱ := ZFSet.sep (fun T ↦ ∃ N ∈ ZFSet.omega.{u}, B T N) (powersetIn V rndBinSeqs)
  have hℱ : ℱ ∈ V := sep_mem_of_definable (by zfdef [hBT]) hPB
  have hsub {T} (hT : T ∈ ℱ) := ((mem_powersetIn hB).mp (ZFSet.mem_sep.mp hT).1).2
  refine ⟨ℱ, hℱ, ?_, fun x hx ↦ (h x hx).trans ⟨?_, ?_⟩⟩
  · refine hasInjectionIn_of_selector hℱ hω hBT (fun _ h ↦ (ZFSet.mem_sep.mp h).2)
      fun T hT T' hT' N _ ht ht' ↦ ?_
    exact ZFSet.ext fun s ↦ ⟨fun h ↦ (ht' s (hsub hT h)).mpr ((ht s (hsub hT h)).mp h),
      fun h ↦ (ht s (hsub hT' h)).mpr ((ht' s (hsub hT' h)).mp h)⟩
  · intro hy
    obtain ⟨N, hN, hb⟩ := hbound x hx
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp hy
    have hm := zfNat_mem_omega.{u} (max N k)
    have hmV := trans hω hm
    let T := ZFSet.sep (P (zfNat (max N k))) rndBinSeqs
    have hT : T ∈ V := sep_mem_of_definable (by zfdef [hP]) hB
    refine ⟨T, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hB).mpr ⟨hT, ZFSet.sep_subset⟩,
      _, hm, fun s hs ↦ ZFSet.mem_sep.trans (and_iff_right hs)⟩,
      fun s hs hsx ↦ ZFSet.mem_sep.mpr ⟨hs, ?_⟩⟩
    intro n hn hmn q _ hq
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hNn, hkn⟩ := max_le_iff.mp (zfNat_subset_iff.mp hmn)
    obtain ⟨j, hj, hle, hW⟩ := hb _ hn (zfNat_subset_iff.mpr hNn) (hk n hkn)
    obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hgf) hq
    exact ⟨j, hj, hle, fun t ht hts ↦ hW t ht fun _ h ↦ hsx (hts h)⟩
  · rintro ⟨T, hT, ht⟩
    obtain ⟨N, hN, hB⟩ := (ZFSet.mem_sep.mp hT).2
    obtain ⟨N, rfl⟩ := mem_omega_iff.mp hN
    refine Filter.eventually_atTop.mpr ⟨N, fun n hn ↦ ?_⟩
    have hωn := zfNat_mem_omega.{u} n
    have hq := apply_mem_codomain hgf hωn
    refine compact_choice (mem_cantorRealsIn.mp (hXC hx)).2 hq fun s hs hsx ↦ ?_
    exact (hB s hs).mp (ht s hs hsx) _ hωn (zfNat_subset_iff.mpr hn) _ hq
      (pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hωn))

end TopologyByExample.Forcing.CaptureSmall
