/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinResolution.Continuity
public import TopologyByExample.Theorems.LuzinResolution.Network
public import TopologyByExample.Theorems.LuzinResolution.ShortTime
import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Homotopy.Contractible
import Mathlib.Tactic.FunProp

/-!
# Contracting maps into open subsets

A map hitting countably many exceptional fibres has metrizable
image. A continuous positive stopping time keeps its push homotopy
inside any prescribed open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinResolution

open scoped unitInterval

variable {E : Set ℝ} {M : Type*} [TopologicalSpace M]

/-- The positive-height part of a subset. -/
def above (U : Set (Space E)) : Set (Space E) := {p | 0 < v p ∧ p ∈ U}

/-- Inclusion of the positive-height part into the subset. -/
def inside (U : Set (Space E)) : C(above U, U) :=
  ⟨fun p ↦ ⟨p.val, p.property.2⟩, continuous_subtypeVal.subtype_mk _⟩

/-- It is convenient to specify homotopies in the ambient space. -/
theorem homotopic_in {U : Set (Space E)} {f g : C(M, U)}
    (H : I × M → Space E) (hc : Continuous H)
    (hu : ∀ a, H a ∈ U) (h₀ : ∀ p, H (0, p) = f p) (h₁ : ∀ p, H (1, p) = g p) :
    f.Homotopic g :=
  ⟨⟨⟨fun a ↦ ⟨H a, hu a⟩, hc.subtype_mk _⟩, fun p ↦ Subtype.ext (h₀ p),
    fun p ↦ Subtype.ext (h₁ p)⟩⟩

/-- A map hitting only countably many exceptional fibres can be moved,
inside any open target, to positive height. -/
theorem move {U : Set (Space E)} (hu : IsOpen U) (f : C(M, U))
    (hs : (sites (range (fun m ↦ (f m).val))).Countable) :
    ∃ g : C(M, above U), f.Homotopic ((inside U).comp g) := by
  obtain ⟨A⟩ := correction hs
  let K := range (fun m ↦ (f m).val)
  have : SecondCountableTopology K := secondCountable_of_sites hs
  let i (m) : K := ⟨(f m).val, mem_range_self m⟩
  have hi : Continuous i := (continuous_subtypeVal.comp f.continuous).subtype_mk _
  let H (a : I × K) := A.push a.1 a.2.val
  have hc : Continuous H := A.push_map continuous_subtypeVal (by rw [Subtype.range_val])
  have hz (p : K) : H (0, p) ∈ U := by
    rw [show H (0, p) = p.val from A.push_zero p.val]
    obtain ⟨m, hm⟩ := p.property
    exact hm ▸ (f m).property
  obtain ⟨δ, hd, hp, hsmall⟩ := short_time (hu.preimage hc) hz
  let e := δ ∘ i
  have he : Continuous e := hd.comp hi
  have h' (m) : H (e m, i m) ∈ above U :=
    ⟨A.positive (e m) (hp _) _, hsmall (i m) (e m) le_rfl⟩
  let g : C(M, above U) := ⟨fun m ↦ ⟨H (e m, i m), h' m⟩,
    (hc.comp (he.prodMk hi)).subtype_mk _⟩
  refine ⟨g, homotopic_in (fun a ↦ H (a.1 * e a.2, i a.2))
    (hc.comp ((continuous_fst.mul (he.comp continuous_snd)).prodMk (hi.comp continuous_snd)))
    (fun a ↦ hsmall _ _ unitInterval.mul_le_right) ?_ ?_⟩
  · intro m
    simp [H, i]
  intro m
  rw [one_mul]
  rfl

/-- Contracting the positive part now suffices. -/
theorem null_of_above {U : Set (Space E)} (hu : IsOpen U)
    (ha : ContractibleSpace (above U)) (f : C(M, U))
    (hs : (sites (range (fun m ↦ (f m).val))).Countable) :
    f.Nullhomotopic := by
  obtain ⟨g, hg⟩ := move hu f hs
  obtain ⟨p, hp⟩ := ((id_nullhomotopic (above U)).comp_right (inside U)).comp_left g
  exact ⟨p, hg.trans hp⟩

/-- For thin sites every map of a second countable domain
satisfies the countability hypothesis. -/
theorem Thin.null_of_above [SecondCountableTopology M] (h : Thin E)
    {U : Set (Space E)} (hu : IsOpen U)
    (ha : ContractibleSpace (above U)) (f : C(M, U)) :
    f.Nullhomotopic :=
  LuzinResolution.null_of_above hu ha f
    (h.countable_sites (continuous_subtypeVal.comp f.continuous))

end TopologyByExample.LuzinResolution
