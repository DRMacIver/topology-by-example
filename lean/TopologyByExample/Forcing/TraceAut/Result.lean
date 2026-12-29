/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TraceAut.Outer
public import TopologyByExample.Forcing.TraceAut.Interpolate
public import TopologyByExample.Forcing.TowerAutomorphisms.Principle
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Cardinals.Dominating
import TopologyByExample.Forcing.Cardinals.Hessenberg

/-!
# An automorphism from countably generated cuts

The filtration bounds the number of self-maps of the natural numbers.
Exclude them all during the back and forth, then select one representative
of the image of each set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.TraceAut

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {T F a b : ZFSet.{u}}

local notation "W" => aleph1In V
local notation "κ" => aleph2In V

theorem Filtration.small_reals (ht : Filtration V T) :
    HasInjectionIn V (subsets V) κ := by
  have hk := aleph2In_mem (M := V)
  have hw := aleph1In_mem (M := V)
  have hm := ht.mem
  have hs : HasInjectionIn V (ZFSet.prod κ W) κ :=
    hasInjectionIn_prod_of_bounds hk isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
      hk hw (hasInjectionIn_of_subset hk subset_rfl) (hasInjectionIn_of_subset hw
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In))
  refine hasInjectionIn_trans subsets_mem (prod_mem hk hw) hk
    (hasInjectionIn_prod_of_cover subsets_mem hk hw (R := fun i x ↦ x ∈ apply T i)
      (by zfdef) ht.cover ?_) hs
  intro i hi
  have he : ZFSet.sep (fun x ↦ x ∈ apply T i) (subsets V) = apply T i :=
    ZFSet.ext fun _ ↦ ⟨fun h ↦ (ZFSet.mem_sep.mp h).2,
      fun h ↦ ZFSet.mem_sep.mpr ⟨ht.sub hi h, h⟩⟩
  rw [he]
  exact ht.small _ hi

private theorem maps (ht : Filtration V T) : HasSurjectionIn V κ (omegaFunsIn V) := by
  obtain ⟨f, hf, hff, -⟩ := hasInjectionIn_of_subset (omega_mem (M := V)) subset_rfl
  have h0 := mem_omegaFunsIn.mpr ⟨hf, hff⟩
  exact hasSurjectionIn_of_hasInjectionIn omegaFunsIn_mem aleph2In_mem h0
    (hasInjectionIn_trans omegaFunsIn_mem subsets_mem aleph2In_mem
      rnd_hasInjectionIn_omegaFunsIn_powerset ht.small_reals)

private theorem almost_iff (ha : a ∈ subsets V) :
    AlmostSubset a b ↔ ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i → i ∈ a → i ∈ b := by
  constructor
  · rintro ⟨k, hk, h⟩
    exact ⟨_, hk, fun i _ hki hi ↦ h i hi hki⟩
  rintro ⟨k, hk, h⟩
  exact ⟨_, hk, fun i hi hki ↦ h i ((mem_subsets.mp ha).2 hi) hki hi⟩

private theorem agree {x : ZFSet.{u}} (h : Iso V F)
    (ha : ZFSet.pair x a ∈ F) (hb : ZFSet.pair x b ∈ F) :
    ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, k ∈ i → (i ∈ a ↔ i ∈ b) := by
  have ht : AlmostSubset x x := AlmostSubset.of_subset subset_rfl
  obtain ⟨k, hk, h₁⟩ := (h.iff ha hb).mp ht
  obtain ⟨l, hl, h₂⟩ := (h.iff hb ha).mp ht
  obtain ⟨m, hm, h⟩ := omega_max hk hl
  exact ⟨_, hm, fun i hi hmi ↦ ⟨fun ha ↦ h₁ i ha (h _ hi hmi).1,
    fun hb ↦ h₂ i hb (h _ hi hmi).2⟩⟩

/-- A filtration by algebras with countably generated cuts, together with
`cov(ℳ) > ℵ₁`, yields a nontrivial automorphism of the quotient. -/
theorem Filtration.nontrivialAutomorphismIn (ht : Filtration V T)
    (hc : ¬ MeagreCoveringEqAleph1In V) : NontrivialAutomorphismIn V := by
  obtain ⟨E, he, hef, hes⟩ := maps ht
  obtain ⟨F, hf, h, hfull, hno⟩ := exists_graph ht
    (interpolates_of_not_meagreCoveringEqAleph1In hc) he
  obtain ⟨G, hg, hgf, hgs⟩ := exists_selector_of_definable (subsets_mem (V := V))
    subsets_mem
    (P := fun x y ↦ ZFSet.pair x y ∈ F) (by zfdef)
    (fun x hx ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp (hfull x hx).1
      exact ⟨y, h.right hy, hy⟩)
  have hsub : ∀ {x y}, ZFSet.pair x y ∈ G → ZFSet.pair x y ∈ F := by
    intro x y hy
    rw [← apply_eq_of_mem (isFunction_of_isFunc hgf) hy]
    exact hgs _ (ZFSet.pair_mem_prod.mp (hgf.1 hy)).1
  refine ⟨G, hg, hgf, ⟨fun x hx y hy a ha b hb hxa hyb ↦ ?_, fun y hy ↦ ?_⟩, ?_⟩
  · rw [← almost_iff hx, ← almost_iff ha]
    exact h.iff (hsub hxa) (hsub hyb)
  · obtain ⟨x, hxy⟩ := mem_ran.mp (hfull y hy).2
    have hx := h.left hxy
    exact ⟨x, hx, _, apply_mem_codomain hgf hx, pair_apply_mem_of_isFunc hgf hx,
      agree h (hgs x hx) hxy⟩
  intro g hm hfg hind
  obtain ⟨i, hi, hi'⟩ := hes _ (mem_omegaFunsIn.mpr ⟨hm, hfg⟩)
  obtain rfl := (pair_mem_iff_apply_eq hef hi).mp hi'
  obtain ⟨x, hx, y, -, hxy, hn⟩ := hno _ hi
  obtain ⟨k, hk, h₁⟩ := agree h hxy (hgs _ hx)
  obtain ⟨l, hl, h₂⟩ := hind _ hx _ (apply_mem_codomain hgf hx) (pair_apply_mem_of_isFunc hgf hx)
  obtain ⟨m, hm, h⟩ := omega_max hk hl
  exact hn ⟨_, hm, fun j hj hmj ↦ (h₁ j hj (h _ hj hmj).1).trans (h₂ j hj (h _ hj hmj).2)⟩

assert_standard_axioms Filtration.nontrivialAutomorphismIn

end TopologyByExample.Forcing.TraceAut
