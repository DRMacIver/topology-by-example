/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.CohenChains.Syntax
import TopologyByExample.Forcing.CohenSymmetry.Maps
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations

/-!
# Reading the splitting rows on ℕ

Present the colourings by ordinary subsets of ℕ and index them by reals.
A finite family of sets of integers gives a finite family of representatives,
so the splitting property applies whenever the row avoids their supports.

This file adapts the Cohen compacta arguments written by Codex (OpenAI's AI model) working
under the direction of Deklan Webster. This file was written by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CohenMeets

open TransitiveModel SmallSplitting

open Set
open CohenSymmetry (Coding)

/-- A family of continuum many rows with countable exceptional sets that
can be combined by taking finite unions. -/
def FiniteSplitting : Prop :=
  ∃ (a : Set ℕ → Set ℕ) (s : Set ℕ → Set (Set ℕ)), (∀ A, (s A).Countable) ∧
    ∀ F : Set (Set ℕ), F.Finite → (⋂₀ F).Infinite → ∀ i, (∀ A ∈ F, i ∉ s A) →
      (⋂₀ F ∩ a i).Infinite ∧ (⋂₀ F \ a i).Infinite

private theorem small {κ L : ZFSet.{0}} (e : Coding (Set ℕ) κ)
    (h : IsCountableIn univ L) : (e.pre L).Countable := by
  have hs : e.image (e.pre L) ⊆ L := by
    intro z hz
    obtain ⟨x, rfl⟩ := ZFSet.mem_range.mp hz
    exact x.property
  exact countable_iff_nonempty_embedding.mpr
    (((e.restrict (e.pre L)).injection_iff Coding.naturals).mp
      (isCountableIn_of_subset (mem_univ _) (mem_univ _) hs h))

/-- The sentence in the ambient universe gives the ordinary splitting statement. -/
theorem finiteSplitting (h : RowsIn (univ : Set ZFSet.{0})) : FiniteSplitting := by
  obtain ⟨_, _, rfl, _, _, rfl, V, _, hv, κ, _, B, _, G, _, hk, hr, hm⟩ := h
  have he : V = powersetIn univ ZFSet.omega :=
    ZFSet.ext fun z ↦ (hv z (mem_univ _)).trans mem_powersetIn_univ.symm
  subst V
  obtain ⟨g⟩ := (Coding.reals.injection_iff (Coding.small κ)).mp hk
  let r := (Coding.small κ).enc ∘ g
  let e := Coding.ofInjection ((Coding.small κ).inj.comp g.injective)
  have ha (A : Set ℕ) : ∃ J ∈ B, (∀ n : ℕ, n ∈ A ↔ Hit J G (zfNat n)) ∧
      ∃ S : ZFSet.{0}, IsCountableIn univ S ∧
        ∀ i : Set ℕ, i ∉ e.pre S → Clean ZFSet.omega J ZFSet.omega (r i) := by
    obtain ⟨J, hj, h, S, _, hs, hc⟩ :=
      hr _ (mem_univ _) (Coding.naturals.image_sub A)
    exact ⟨J, hj, fun n ↦ Coding.naturals.mem_image.symm.trans (h _ (zfNat_mem_omega n)),
      S, hs, fun i ↦ hc _ ((Coding.small κ).mem (g i))⟩
  choose J hj hJ using ha
  choose S hs hc using fun A ↦ (hJ A).2
  refine ⟨fun i ↦ {n | Paint G (r i) (zfNat n) ∅}, fun A ↦ e.pre (S A),
    fun A ↦ small e (hs A), ?_⟩
  intro F hf hinf i hi
  obtain ⟨D, hd, hfin, hd'⟩ := exists_isFiniteIn_of_finite (M := univ)
    (hf.image J) (fun _ _ ↦ mem_univ _)
  have hsub : D ⊆ B := by
    intro z hz
    obtain ⟨A, _, rfl⟩ := (hd' z).mp hz
    exact hj A
  have hclean (z) (hz : z ∈ D) : Clean ZFSet.omega z ZFSet.omega (r i) := by
    obtain ⟨A, hA, rfl⟩ := (hd' z).mp hz
    exact hc A i (hi A hA)
  have hh (n : ℕ) : n ∈ ⋂₀ F ↔ ∀ z ∈ D, Hit z G (zfNat n) := by
    constructor
    · intro h z hz
      obtain ⟨A, hA, rfl⟩ := (hd' z).mp hz
      exact ((hJ A).1 n).mp (h A hA)
    exact fun h A hA ↦ ((hJ A).1 n).mpr (h _ ((hd' _).mpr ⟨A, hA, rfl⟩))
  have ht (m) (hm : m ∈ ZFSet.omega) :
      ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∀ z ∈ D, Hit z G n := by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨n, hn, hlt⟩ := hinf.exists_gt k
    exact ⟨_, zfNat_mem_omega n, zfNat_mem_iff.mpr hlt, (hh n).mp hn⟩
  have hx := hm D hd (finiteAt_iff.mpr hfin) hsub _ ((Coding.small κ).mem (g i)) hclean ht
  constructor
  · refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨z, hz, hlt, hn, hp⟩ := (hx _ (zfNat_mem_omega m)).1
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
    exact ⟨n, ⟨(hh n).mpr hn, hp⟩, zfNat_mem_iff.mp hlt⟩
  · refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨z, hz, hlt, hn, hp⟩ := (hx _ (zfNat_mem_omega m)).2
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hz
    exact ⟨n, ⟨(hh n).mpr hn, hp⟩, zfNat_mem_iff.mp hlt⟩

end TopologyByExample.Forcing.CohenMeets
