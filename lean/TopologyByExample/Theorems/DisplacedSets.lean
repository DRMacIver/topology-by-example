/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.DoorRecognition
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import Mathlib.Topology.Irreducible
import TopologyByExample.Theorems.TinyBundle055
import Mathlib.Order.Zorn
import Mathlib.Tactic.TypeStar

/-!
# Fixed points from displaced sets

In an irresolvable hyperconnected space, a set disjoint from its
homeomorphic image cannot be dense. Maximality of such a set forces
the homeomorphism to be the identity on a nonempty open set. The same
argument works for the ultrafilter in the description of a door space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem maximal_displaced_set (e : X ≃ₜ X) :
    ∃ A : Set X, Maximal (fun S ↦ ∀ x ∈ S, e x ∉ S) A := by
  apply zorn_subset {S : Set X | ∀ x ∈ S, e x ∉ S}
  intro C hc hchain
  refine ⟨⋃₀ C, ?_, fun S hs x hx ↦ ⟨S, hs, hx⟩⟩
  rintro x ⟨S, hs, hx⟩ ⟨T, ht, hy⟩
  rcases hchain.total hs ht with h | h
  · exact hc ht x (h hx) hy
  · exact hc hs x hx (h hy)

/-- A set disjoint from its image can be chosen so that it and its two
neighbouring translates cover every point moved by the homeomorphism. -/
theorem exists_displaced_set (e : X ≃ₜ X) :
    ∃ A : Set X, (∀ y ∈ A, e y ∉ A) ∧ ∀ x ∉ A, e x ∉ A → e.symm x ∉ A → e x = x := by
  obtain ⟨A, ha, hm⟩ := maximal_displaced_set e
  refine ⟨A, ha, fun x hx hfx hgx ↦ ?_⟩
  by_contra hne
  have h : ∀ y ∈ insert x A, e y ∉ insert x A := by
    rintro y (rfl | hy) (he | hey)
    · exact hne he
    · exact hfx hey
    · exact hgx ((e.symm_apply_eq.mpr he.symm).symm ▸ hy)
    exact ha y hy hey
  exact hx (hm h (subset_insert _ _) (mem_insert _ _))

/-- Every self-homeomorphism of a hyperconnected irresolvable space is the identity
on some nonempty open set. -/
theorem exists_open_fixed_of_preirreducible [PreirreducibleSpace X]
    (hr : ¬ ResolvableSpace X) (e : X ≃ₜ X) :
    ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ ∀ x ∈ U, e x = x := by
  obtain ⟨A, ha, hfix⟩ := exists_displaced_set e
  have hn : ¬ Dense A := by
    intro hd
    refine hr ⟨A, e '' A, hd, e.surjective.denseRange.dense_image e.continuous hd,
      Set.disjoint_left.mpr ?_⟩
    rintro _ hy ⟨x, hx, rfl⟩
    exact ha x hx hy
  rw [dense_iff_inter_open] at hn
  push Not at hn
  obtain ⟨U, hu, hnu, hdis⟩ := hn
  have out {x : X} (hx : x ∈ U) : x ∉ A :=
    fun ha ↦ eq_empty_iff_forall_notMem.mp hdis x ⟨hx, ha⟩
  have hv := hu.preimage e.continuous
  have hw := hu.preimage e.symm.continuous
  have hvn := nonempty_preirreducible_inter hu hv hnu (hnu.preimage e.surjective)
  refine ⟨(U ∩ e ⁻¹' U) ∩ e.symm ⁻¹' U, (hu.inter hv).inter hw,
    nonempty_preirreducible_inter (hu.inter hv) hw hvn (hnu.preimage e.symm.surjective), ?_⟩
  rintro x ⟨⟨hx, hfx⟩, hgx⟩
  exact hfix x (out hx) (out hfx) (out hgx)

/-- A hyperconnected irresolvable space has the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty_of_preirreducible_not_resolvable
    [PreirreducibleSpace X] (hr : ¬ ResolvableSpace X) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨_, _, ⟨x, hx⟩, h⟩ := exists_open_fixed_of_preirreducible hr e
  exact ⟨x, h x hx⟩

/-- Every homeomorphism of a nondiscrete door space has a fixed point. -/
theorem DoorSpace.hfpp_of_not_discrete [DoorSpace X] (hd : ¬ DiscreteTopology X) :
    HomeomorphismFixedPointProperty X := by
  by_cases ha : AlmostDiscreteSpace X
  · exact almostDiscrete_hfpp
  obtain ⟨F, hF⟩ := DoorSpace.ultrafilterPresentation hd ha
  rw [discreteTopology_iff_isOpen_singleton, not_forall] at hd
  obtain ⟨p, hp⟩ := hd
  have keep (e : X ≃ₜ X) {U : Set X} (hu : U ∈ F) : e ⁻¹' U ∈ F := by
    have ho := (hF (insert (e p) U)).mpr (.inl (mem_of_superset hu (subset_insert _ _)))
    have hl := ((hF _).mp (ho.preimage e.continuous)).resolve_right fun h ↦
      hp (h p (mem_insert _ _))
    have hc : ({p}ᶜ : Set X) ∈ F :=
      Ultrafilter.compl_mem_iff_notMem.mpr fun h ↦ hp ((hF _).mpr (.inl h))
    exact mem_of_superset (inter_mem hl hc) fun x hx ↦
      hx.1.resolve_left (fun he ↦ hx.2 (e.injective he))
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨A, hm, hfix⟩ := exists_displaced_set e
  have hu : Aᶜ ∈ F := by
    apply Ultrafilter.compl_mem_iff_notMem.mpr
    intro h
    obtain ⟨x, hx, hfx⟩ := Ultrafilter.nonempty_of_mem (inter_mem h (keep e h) : A ∩ e ⁻¹' A ∈ F)
    exact hm x hx hfx
  obtain ⟨x, hx, hfx, hgx⟩ := Ultrafilter.nonempty_of_mem
    (inter_mem hu (inter_mem (keep e hu) (keep e.symm hu)) :
      Aᶜ ∩ (e ⁻¹' Aᶜ ∩ e.symm ⁻¹' Aᶜ) ∈ F)
  exact ⟨x, hfix x hx hfx hgx⟩

end TopologyByExample
