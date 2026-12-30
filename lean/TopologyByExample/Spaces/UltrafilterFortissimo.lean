/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UniformAttachment
public import TopologyByExample.Theorems.ClosedUltrafilter
public import TopologyByExample.Theorems.Subspaces.Selection
public import TopologyByExample.Theorems.FortissimoLookups

/-!
# A hyperconnected Fortissimo extension and finite-memory strategies

The space is the ultrafilter attachment to a Fortissimo space with every point marked and
the natural numbers as core.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterFortissimo

noncomputable section

open CoverGames

/-- Adjoin a countably infinite open ultrafilter part to a Fortissimo space. -/
abbrev Space (A : Type) := UltrafilterAttachment (hyperfilter ℕ) (univ : Set (Fortissimo A))

variable {A : Type}

instance : Nontrivial (Space A) :=
  (show Function.Injective (UltrafilterAttachment.core : ℕ → Space A) from
    Sum.inl_injective).nontrivial

private instance : TotallyDisconnectedSpace (Fortissimo A) := by
  have : TotallySeparatedSpace (Fortissimo A) :=
    totallySeparatedSpace_iff_exists_isClopen.mpr fun x y h ↦ by
      obtain ⟨U, hu, hx, hs⟩ := (isTopologicalBasis_isClopen (X := Fortissimo A)).mem_nhds_iff.mp
        (isOpen_ne.mem_nhds h)
      exact ⟨U, hu, hx, fun hy ↦ hs hy rfl⟩
  infer_instance

theorem t1 : T1Space (Space A) := by
  constructor
  rintro (n | d)
  · rw [← isOpen_compl_iff]
    refine ⟨?_, fun _ _ _ ↦ mem_hyperfilter_of_finite_compl ?_⟩
    · have h : UltrafilterAttachment.base ⁻¹'
          ({UltrafilterAttachment.core n}ᶜ : Set (Space A)) = univ :=
        eq_univ_of_forall fun _ h ↦ Sum.inr_ne_inl h
      rw [show Sum.inl n = (UltrafilterAttachment.core n : Space A) from rfl, h]
      exact isOpen_univ
    · rw [preimage_compl, compl_compl]
      exact (finite_singleton _).preimage Sum.inl_injective.injOn
  · change IsClosed ({UltrafilterAttachment.base d} : Set (Space A))
    simpa only [image_singleton] using
      (UltrafilterAttachment.isClosedEmbedding_base (F := hyperfilter ℕ)
        (K := (univ : Set (Fortissimo A)))).isClosedMap {d} isClosed_singleton

theorem hyperconnected : PreirreducibleSpace (Space A) :=
  UltrafilterAttachment.hyperconnected _ _

theorem dispersion : HasCountableDispersionSet (Space A) :=
  UltrafilterAttachment.countable_dispersion

theorem biconnected : BiconnectedSpace (Space A) :=
  UltrafilterAttachment.biconnectedSpace fun _ _ h ↦ by rwa [inter_univ]

/-- After deleting any point, the rest of the core is still infinite and connected. -/
theorem no_dispersion_point : ¬HasDispersionPoint (Space A) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let c : ℕ → Space A := UltrafilterAttachment.core
  have hc : Function.Injective c := Sum.inl_injective
  let S : Set ℕ := {n | c n ≠ p}
  have hf : Sᶜ.Finite := by
    refine Set.Subsingleton.finite fun m hm n hn ↦ hc ?_
    have hm' : ¬ c m ≠ p := hm
    have hn' : ¬ c n ≠ p := hn
    exact (not_not.mp hm').trans (not_not.mp hn').symm
  have hS : S ∈ hyperfilter ℕ := mem_hyperfilter_of_finite_compl hf
  have hs : IsPreconnected (c '' S) := by
    rintro U V hu hv _ ⟨_, ⟨m, _, rfl⟩, hm⟩ ⟨_, ⟨n, _, rfl⟩, hn⟩
    obtain ⟨k, hk, hk'⟩ := (hyperfilter ℕ).nonempty_of_mem
      (inter_mem hS (inter_mem (hu.2 (c m) hm trivial) (hv.2 (c n) hn trivial)))
    exact ⟨c k, mem_image_of_mem c hk, hk'⟩
  have ht : (c '' S).Subsingleton := hp _ (by rintro _ ⟨n, hn, rfl⟩; exact hn) hs
  have hfin : S.Finite := ht.finite.of_finite_image hc.injOn
  exact infinite_univ (α := ℕ) ((hfin.union hf).subset fun n _ ↦ em (n ∈ S))

theorem finite_compacta : AnticompactSpace (Space A) :=
  UltrafilterAttachment.anticompact _ _

theorem winning : Wins .point .one .history (Space A) := by
  apply UltrafilterAttachment.strategic Fortissimo.point
  intro u hu hx
  have h := (Fortissimo.isOpen_iff.mp hu hx).image Fortissimo.some
  rw [← preimage_compl, Fortissimo.image_some_preimage_some (not_not.mpr hx)] at h
  exact h

/-- On finite and compact targets, the previous and current covers do not suffice. -/
theorem obstruction [Uncountable A] {k : Kind} (hk : k ≠ .point) :
    ¬ Wins k .fin .two (Space A) :=
  fun h ↦ Fortissimo.not_twoMarkov_targets hk
    (h.of_closedEmbedding UltrafilterAttachment.isClosedEmbedding_base)

theorem no_two_compact [Uncountable A] : ¬ Wins .compact .fin .two (Space A) :=
  obstruction (by intro h; cases h)

theorem no_two_finite [Uncountable A] : ¬ Wins .omega .fin .two (Space A) :=
  obstruction (by intro h; cases h)

theorem no_markov [Uncountable A] : ¬ Wins .compact .fin .current (Space A) :=
  fun h ↦ no_two_compact h.two

open Cardinal in
theorem cardinality : Cardinal.mk (Space ℝ) = Cardinal.continuum := by
  change #(ℕ ⊕ Option ℝ) = 𝔠
  rw [mk_sum, lift_uzero, lift_uzero, mk_nat, mk_option, add_one_eq (aleph0_le_mk ℝ), mk_real,
    add_eq_right aleph0_le_continuum aleph0_le_continuum]

end

end TopologyByExample.UltrafilterFortissimo
