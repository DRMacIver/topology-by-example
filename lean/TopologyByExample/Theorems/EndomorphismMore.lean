/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EndomorphismSeries
public import TopologyByExample.Theorems.HomeomorphismGroupExamples2
public import TopologyByExample.Theorems.DomainTheorySeedValues
public import TopologyByExample.Spaces.FreeUltrafilterTopology
public import TopologyByExample.Spaces.OpcArensFort

/-!
# Many self-maps from lifts and pointwise choices

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.MoreEndomorphisms

open HomeoGroups

private theorem lift {X : Type} [TopologicalSpace X]
    (h : CountableEndomorphisms (OnePoint X)) : CountableHomeomorphismGroup X := by
  have := (countableHomeos_of_countableEndomorphisms (X := OnePoint X)).out
  refine ⟨Function.Injective.countable (f := onePointHomeoLift (X := X)) ?_⟩
  intro f g he
  ext x
  exact Option.some.inj (DFunLike.congr_fun he (OnePoint.some x))

theorem rationals : ¬CountableEndomorphisms (OnePoint ℚ) :=
  fun h ↦ rat_not_countableHomeo (lift h)

theorem square : ¬CountableEndomorphisms (OnePoint ℚ × OnePoint ℚ) := by
  intro h
  have := h.out
  let g : C(OnePoint ℚ, OnePoint ℚ) → C(OnePoint ℚ × OnePoint ℚ, OnePoint ℚ × OnePoint ℚ) :=
    fun f ↦ ⟨fun p ↦ (f p.1, p.2), (f.continuous.comp continuous_fst).prodMk continuous_snd⟩
  apply rationals
  refine ⟨Function.Injective.countable (f := g) ?_⟩
  intro f f' he
  exact ContinuousMap.ext fun x ↦ congrArg Prod.fst (DFunLike.congr_fun he (x, x))

private theorem choices {X : Type} [TopologicalSpace X] (p : X) (A : Set X)
    (ha : A.Infinite) (hc : ∀ f : X → X, (∀ x, f x = x ∨ f x = p) →
      (∀ x ∉ A, f x = x) → Continuous f) : ¬CountableEndomorphisms X := by
  classical
  intro h
  have := h.out
  have := binary_uncountable
  let e := (ha.sdiff (finite_singleton p)).natEmbedding
  let g (b : ℕ → Bool) (x : X) := if ∃ n, e n = x ∧ b n then p else x
  let G (b : ℕ → Bool) : C(X, X) := ⟨g b, hc _ (fun x ↦ by unfold g; split <;> simp)
    (fun x hx ↦ ite_eq_right (by rintro ⟨n, rfl, _⟩; exact hx (e n).property.1))⟩
  apply not_injective_uncountable_countable G
  intro b c he
  funext n
  have hne : (e n : X) ≠ p := (e n).property.2
  have ht : g b (e n) = g c (e n) := DFunLike.congr_fun he _
  have inj (i : ℕ) : (e i : X) = e n ↔ i = n :=
    Subtype.val_injective.eq_iff.trans e.injective.eq_iff
  simp only [g, inj, exists_eq_left] at ht
  cases hb : b n <;> cases hc : c n <;> simp_all

theorem spectrum : ¬CountableEndomorphisms (PrimeSpectrum ℤ) := by
  rw [Homeomorph.countableEndomorphisms_iff
    DomainTheorySeedValues.primeSpectrumIntHomeomorphSpecInt]
  have := not_finite_iff_infinite.mp SpecIntSpace.not_finite
  apply choices (⟨none⟩ : SpecIntSpace) univ infinite_univ
  intro f hf _
  apply continuous_def.mpr
  intro U hU
  rcases SpecIntSpace.isOpen_iff.mp hU with rfl | ⟨hg, hfin⟩
  · simp
  refine SpecIntSpace.isOpen_iff.mpr (.inr ⟨?_, hfin.subset ?_⟩)
  · rw [mem_preimage, (hf ⟨none⟩).elim id id]
    exact hg
  intro x hx hu
  exact hx (by rw [mem_preimage]; rcases hf x with h | h <;> rw [h] <;> assumption)

open UltrafilterTopology in
theorem ultrafilter (F : Ultrafilter ℕ) : ¬CountableEndomorphisms (UltrafilterTopology F) := by
  let e := (equivNat F).symm
  let A := range (fun n : ℕ ↦ e (2*n))
  have ha : A.Infinite := infinite_range_of_injective (fun i j h ↦ by
    have := e.injective h; omega)
  have hb : Aᶜ.Infinite := by
    refine (infinite_range_of_injective (f := fun n : ℕ ↦ e (2*n+1))
      (fun i j h ↦ by have := e.injective h; omega)).mono ?_
    rintro _ ⟨n, rfl⟩ ⟨m, h⟩
    have := e.injective h
    omega
  obtain ⟨S, hs, hm⟩ : ∃ S : Set (UltrafilterTopology F), S.Infinite ∧ Sᶜ ∈ filter F := by
    by_cases h : A ∈ filter F
    · exact ⟨Aᶜ, hb, by simpa⟩
    exact ⟨A, ha, Ultrafilter.compl_mem_iff_notMem.mpr h⟩
  apply choices (e 0) S hs
  intro f _ hf
  apply continuous_def.mpr
  intro U hU
  rcases UltrafilterTopology.isOpen_iff.mp hU with h | rfl
  · apply UltrafilterTopology.isOpen_iff.mpr
    exact .inl (mem_of_superset (inter_mem h hm) fun x hx ↦ by
      rw [mem_preimage, hf x hx.2]; exact hx.1)
  simp



open ArensFort in
theorem arens : ¬CountableEndomorphisms (OnePoint ArensFort) := by
  let e (n : ℕ) : OnePoint ArensFort := OnePoint.some (equivProd.symm (1, n))
  have inj : Function.Injective e := fun _ _ h ↦
    (Prod.mk.inj (equivProd.symm.injective (Option.some.inj h))).2
  apply choices OnePoint.infty (range e) (infinite_range_of_injective inj)
  intro f hf he
  apply continuous_def.mpr
  intro U hU
  have hfi : f OnePoint.infty = OnePoint.infty := (hf _).elim id id
  by_cases hi : OnePoint.infty ∈ U
  · have hi' : OnePoint.infty ∈ f ⁻¹' U := by rwa [mem_preimage, hfi]
    apply (OnePoint.isOpen_iff_of_mem hi').mpr
    have hfin := finite_of_isCompact ((OnePoint.isOpen_iff_of_mem hi).mp hU).2
    have h : (OnePoint.some ⁻¹' (f ⁻¹' U))ᶜ.Finite := by
      refine hfin.subset ?_
      intro x hx hu
      apply hx
      rw [mem_preimage, mem_preimage]
      rcases hf (OnePoint.some x) with h | h <;> rw [h] <;> assumption
    exact ⟨h.isClosed, h.isCompact⟩
  have hi' : OnePoint.infty ∉ f ⁻¹' U := by rwa [mem_preimage, hfi]
  apply (OnePoint.isOpen_iff_of_notMem hi').mpr
  apply ArensFort.isOpen_iff.mpr
  intro hb
  have h : basePoint ∈ OnePoint.some ⁻¹' U := by
    rcases hf (OnePoint.some basePoint) with h | h
    · change OnePoint.some basePoint ∈ U
      exact h ▸ (show f (OnePoint.some basePoint) ∈ U from hb)
    exact (hi (h ▸ (show f (OnePoint.some basePoint) ∈ U from hb))).elim
  have hu := ArensFort.isOpen_iff.mp ((OnePoint.isOpen_iff_of_notMem hi).mp hU) h
  filter_upwards [hu, eventually_cofinite_ne 1] with m hm hne
  filter_upwards [hm] with n hn
  rw [mem_preimage, mem_preimage, he]
  · exact hn
  rintro ⟨k, hk⟩
  exact hne (Prod.mk.inj (equivProd.symm.injective (Option.some.inj hk))).1.symm

end TopologyByExample.MoreEndomorphisms
