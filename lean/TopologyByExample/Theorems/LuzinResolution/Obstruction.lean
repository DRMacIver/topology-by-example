/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Triples
public import TopologyByExample.Theorems.LuzinResolution.Topology

/-!
# The projection is fully closed

Two disjoint closed sets can share a projected point only by
differing at one exceptional coordinate. Compactness makes the
list of necessary coordinates finite. Open colouring thus excludes
countable spread for uncountably many sites.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open FullyClosedMaps

variable {E : Set ℝ}

/-- Disjoint closed sets in the resolution have only finitely
many common projected points. -/
theorem fullyClosed (E : Set ℝ) : FullyClosed (base (E := E)) := by
  intro A B ha hb hd
  let K : Set (Space E × Space E) :=
    (A ×ˢ B) ∩ {a | base a.1 = base a.2}
  have hk : IsCompact K := ((ha.prod hb).inter
    (isClosed_eq (continuous_base.comp continuous_fst)
      (continuous_base.comp continuous_snd))).isCompact
  let U (x : E) := {a : Space E × Space E | z x a.1 ≠ z x a.2}
  have ho (x) : IsOpen (U x) :=
    isOpen_ne_fun ((continuous_z _).comp continuous_fst)
      ((continuous_z _).comp continuous_snd)
  have hu : K ⊆ ⋃ x, U x := by
    rintro ⟨p, q⟩ ⟨⟨hp, hq⟩, he⟩
    by_contra hn
    have he' : p = q := point_eq he fun x ↦ by_contra fun h' ↦ hn (mem_iUnion.mpr ⟨x, h'⟩)
    exact disjoint_left.mp hd hp (he'.symm ▸ hq)
  obtain ⟨F, hF⟩ := hk.elim_finite_subcover U ho hu
  refine (F.finite_toSet.image (fun x : E ↦ ((x : ℝ), (0 : ℝ), (0 : ℝ)))).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, q, hq, he⟩
  obtain ⟨x, hx, hne⟩ := mem_iUnion₂.mp (hF (show (p, q) ∈ K from ⟨⟨hp, hq⟩, he.symm⟩))
  have hv : Over p x := by_contra fun h ↦ hne (determined he.symm h)
  exact ⟨x, hx, Prod.ext hv.1.symm (Prod.ext hv.u_zero.symm hv.2.symm)⟩

/-- Every site in the prism gives a fibre with at least three points. -/
theorem countable_of_large (hb : ∀ x ∈ E, |x| ≤ 1)
    (hc : (largeFibres (base (E := E))).Countable) : E.Countable := by
  refine (hc.image Prod.fst).mono ?_
  intro x hx
  let y : E := ⟨x, hx⟩
  obtain ⟨p, hp⟩ := exists_over y (hb _ hx)
  obtain ⟨a, ha, ha'⟩ := hp.exists_value (-1) (by simp)
  obtain ⟨b, hb, hb'⟩ := hp.exists_value 0 (by simp)
  obtain ⟨c, hc, hc'⟩ := hp.exists_value 1 (by simp)
  refine ⟨base p, ⟨a, b, c, ha.base_eq hp, hb.base_eq hp, hc.base_eq hp, ?_, ?_, ?_⟩, hp.1⟩
  · exact fun he ↦ (show (-1 : ℝ) ≠ 0 by simp)
      (ha'.symm.trans ((congrArg (z y) he).trans hb'))
  · exact fun he ↦ (show (-1 : ℝ) ≠ 1 by norm_num)
      (ha'.symm.trans ((congrArg (z y) he).trans hc'))
  exact fun he ↦ zero_ne_one (hb'.symm.trans ((congrArg (z y) he).trans hc'))

/-- Under OCA at ℵ₁, countable spread alone forces the set of
exceptional sites in the prism to be countable. -/
theorem countable_of_oca [CountableSpread (Space E)]
    (h : SetTheory.OCAAleph1) (hb : ∀ x ∈ E, |x| ≤ 1) : E.Countable :=
  countable_of_large hb
    (countable_large h continuous_base continuous_base.isClosedMap (fullyClosed E))

end TopologyByExample.LuzinResolution
