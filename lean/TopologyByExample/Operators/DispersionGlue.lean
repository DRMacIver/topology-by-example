/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeAt
import TopologyByExample.Theorems.BiconnectedFiniteRemoval

/-!
# Gluing away from a dispersion point

Removing any point other than a dispersion point leaves a connected space.
If a homeomorphism of the wedge moved the gluing point strictly into one
summand, the projections of both punctured summands into that copy would
have to contain its dispersion point. This point has a singleton fibre,
contradicting disjointness of the two images.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set

namespace TopologyByExample.WedgeAt

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X] {p a b : X}

/-- In a connected space, removing any point other than a dispersion point
leaves a connected subspace. -/
public theorem preconnected_compl_of_ne_dispersion
    (hp : IsTotallyDisconnected ({p}ᶜ : Set X)) (ha : a ≠ p) :
    IsPreconnected ({a}ᶜ : Set X) := by
  by_contra h
  obtain ⟨U, V, hu, hv, he, hd⟩ := exists_separatedPair h
  have aux {S : Set X} (hs : S.Nonempty) (hs' : S ⊆ {a}ᶜ)
      (hc : IsPreconnected (insert a S)) : p ∈ S := by
    by_contra hn
    have hsub : insert a S ⊆ {p}ᶜ := insert_subset ha (fun x hx hxp ↦
      hn ((show x = p from hxp) ▸ hx))
    obtain ⟨x, hx⟩ := hs
    exact hs' hx (hp _ hsub hc (mem_insert_of_mem a hx) (mem_insert a S))
  have hpu := aux hu (subset_union_left.trans he.subset)
    (isPreconnected_insert_of_separatedPair ((union_comm _ _).trans he) ⟨hd.2, hd.1⟩)
  have hpv := aux hv (subset_union_right.trans he.subset)
    (isPreconnected_insert_of_separatedPair he hd)
  exact disjoint_left.mp hd.1 hpu (subset_closure hpv)

omit [TopologicalSpace X] [PreconnectedSpace X] in
private theorem inl_retractLeft {z : WedgeAt X X a b} (h : retractLeft z ≠ a) :
    inl (retractLeft z) = z := by
  cases z with
  | glue => exact (h rfl).elim
  | left x => exact inl_of_ne x.property
  | right _ => exact (h rfl).elim

variable [T1Space X] [Nontrivial X]

private theorem hits_left_dispersion {c : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (ha : a ≠ p) (hc : c ≠ p) {f : X → WedgeAt X X a b}
    (hf : Continuous f) (hi : Function.Injective f) (hfc : retractLeft (f c) ≠ a) :
    ∃ x, x ≠ c ∧ f x = inl p := by
  let g := retractLeft ∘ f
  have hg : Continuous g := continuous_retractLeft.comp hf
  suffices p ∈ g '' ({c}ᶜ : Set X) by
    obtain ⟨x, hx, he⟩ := this
    refine ⟨x, hx, ?_⟩
    rw [← he]
    exact (inl_retractLeft (ha.symm ∘ he.symm.trans)).symm
  by_contra hn
  have hsub : g '' ({c}ᶜ : Set X) ⊆ {p}ᶜ :=
    fun x hx hxp ↦ hn ((show x = p from hxp) ▸ hx)
  have hs := hp _ hsub ((preconnected_compl_of_ne_dispersion hp hc).image g hg.continuousOn)
  have hfin : (range g).Finite := by
    apply ((finite_singleton (g c)).insert (g p)).subset
    rintro _ ⟨x, rfl⟩
    by_cases hx : x = c
    · exact Or.inr (congrArg g hx)
    · exact Or.inl (hs ⟨x, hx, rfl⟩ ⟨p, hc.symm, rfl⟩)
  have hconst := (isPreconnected_range hg).isDiscrete_iff_subsingleton.mp hfin.isDiscrete
  obtain ⟨x, hx⟩ := exists_ne c
  have he : retractLeft (f c) = retractLeft (f x) :=
    hconst (mem_range_self c) (mem_range_self x)
  apply hx
  apply hi
  rw [← inl_retractLeft (z := f x) (he ▸ hfc), ← he, inl_retractLeft hfc]

private theorem retractLeft_glue {u v : X} (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (ha : a ≠ p) (hb : b ≠ p) (hu : u ≠ p)
    (e : WedgeAt X X a b ≃ₜ WedgeAt X X u v) : retractLeft (e glue) = u := by
  by_contra hn
  obtain ⟨x, hx, he⟩ := hits_left_dispersion hp hu ha (e.continuous.comp continuous_inl)
    (e.injective.comp inl_injective) (by simpa using hn)
  obtain ⟨y, -, he'⟩ := hits_left_dispersion hp hu hb (e.continuous.comp continuous_inr)
    (e.injective.comp inr_injective) (by simpa using hn)
  exact hx (inl_eq_inr_iff.mp (e.injective (he.trans he'.symm))).1

/-- Every homeomorphism fixes the gluing point of two copies of a connected
nontrivial T₁ space joined away from a dispersion point. -/
public theorem fix_glue_of_dispersion (hp : IsTotallyDisconnected ({p}ᶜ : Set X))
    (ha : a ≠ p) (hb : b ≠ p) (e : WedgeAt X X a b ≃ₜ WedgeAt X X a b) : e glue = glue := by
  have hl := retractLeft_glue hp ha hb ha e
  have hr : retractLeft (swap (e glue)) = b :=
    retractLeft_glue hp ha hb hb (e.trans swapHomeomorph)
  cases h : e glue with
  | glue => rfl
  | left x => rw [h] at hl; exact (x.property hl).elim
  | right y => rw [h] at hr; exact (y.property hr).elim

end TopologyByExample.WedgeAt
