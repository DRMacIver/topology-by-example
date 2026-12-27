/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductComponents
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A restriction on supported homeomorphisms of mixed weak powers

A homeomorphism fixing one point must preserve its component, yet no
component of the mixed weak power is a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct.Switch

variable {I G : Type} [One G] [TopologicalSpace G] [T1Space G] [PreconnectedSpace G]
  [Nontrivial G] {L : Set I} [Infinite I]

theorem not_strongly_locally_homogeneous :
    ¬StronglyLocallyHomogeneousSpace (Mixed G L) := by
  intro h
  obtain ⟨i⟩ := (inferInstance : Nonempty I)
  obtain ⟨a, b, hn⟩ := exists_pair_ne G
  let x := line L i a
  let y := line L i b
  let g (z : Mixed G L) := value (z.val i)
  have hg : Continuous g := value_continuous.comp (continuous_coord i)
  have hxy : g x ≠ b := by simpa [x, g, line_at, value] using hn
  have hyy : g y = b := by simp [g, y, line_at, value]
  obtain ⟨U, ho, hx, hu, hf⟩ := h.out x (g ⁻¹' {b}ᶜ)
    (isClosed_singleton.isOpen_compl.preimage hg) hxy
  have hs : U ⊆ connectedComponent y := by
    intro z hz
    obtain ⟨f, he, hs⟩ := hf x hx z hz
    have hy : f y = y := hs y fun hy ↦ hu hy hyy
    refine (component_iff y z).mpr fun k ↦ ?_
    have hm := fixed_status (f.continuous.comp (line_continuous i)) a b k
    change active ((f x).val k) = active ((f y).val k) at hm
    rwa [he, hy] at hm
  exact no_connected_neighbourhood (mem_of_superset (ho.mem_nhds hx) hs)
    isPreconnected_connectedComponent

end TopologyByExample.WeakProduct.Switch
