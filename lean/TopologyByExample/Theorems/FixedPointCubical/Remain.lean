/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointCubical.Inner

/-!
# Recognising the retained components

A closed subset locally agreeing with the original set along it
retains whole components. The same connectedness argument identifies
a half by its germ along the seam.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FixedPointIndex.Cubical

open Metric Set Filter
open scoped Topology

variable {X : Type*} [MetricSpace X] {π : X → Pt} {x y z : X}
  {a b c : Pt} {r t : ℝ} {S T : Set X}

variable {A B C D E : Set X}

theorem clopen_subset (h : IsPreconnected A) (hs : IsClosed S)
    (hn : (A ∩ S).Nonempty) (hv : ∀ x ∈ A ∩ S, ∀ᶠ y in 𝓝 x, y ∈ A → y ∈ S) : A ⊆ S := by
  by_contra ht
  obtain ⟨x, hx, ht⟩ := not_subset.mp ht
  have hu : A ⊆ S ∪ closure (A \ S) :=
    fun y hy ↦ or_iff_not_imp_left.mpr fun he ↦ subset_closure ⟨hy, he⟩
  obtain ⟨y, hy, hs', hc⟩ := isPreconnected_closed_iff.mp h S (closure (A \ S))
    hs isClosed_closure hu hn ⟨x, hx, subset_closure ⟨hx, ht⟩⟩
  obtain ⟨z, hz, ha, hb⟩ := mem_closure_iff_nhds.mp hc _ (hv y ⟨hy, hs'⟩)
  exact hb (hz ha)

theorem Split.determine (h : Split S C A B) (k : Split S C D E)
    (hc : C.Nonempty) (he : ∀ x ∈ C, ∀ᶠ y in 𝓝 x, y ∈ A → y ∈ D) : A ⊆ D := by
  apply clopen_subset h.left_connected.isPreconnected k.left.isClosed
    (hc.mono (subset_inter h.into k.into))
  rintro x ⟨_, hx⟩
  by_cases ht : x ∈ C
  · exact he x ht
  exact (k.away hx ht).mono fun _ hy ha ↦ hy.mp (h.subset ha)

theorem retained (hs : IsClosed S) (ht : S ⊆ T)
    (he : ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ T → y ∈ S) : parts S ⊆ parts T := by
  intro C hc
  obtain ⟨x, hx⟩ := (Component.connected hc).nonempty
  have hx' := Component.subset hc hx
  let D := connectedComponentIn T x
  have hd : Component T D := component_of (ht hx')
  have hx'' : x ∈ D := mem_connectedComponentIn (ht hx')
  have hh : D ⊆ S := by
    apply clopen_subset hd.connected.isPreconnected hs ⟨x, hx'', hx'⟩
    exact fun z hz ↦ (he z hz.2).mono fun _ hy ha ↦ hy (hd.subset ha)
  have heq : D = C := subset_antisymm
    (Component.maximal hc hd.connected.isPreconnected hh ⟨x, hx, hx''⟩)
    (hd.maximal (Component.connected hc).isPreconnected ((Component.subset hc).trans ht)
      ⟨x, hx'', hx⟩)
  exact heq ▸ hd

theorem fewer (hs : IsClosed S) (hf : (parts T).Finite)
    (hc : Component T C) (hn : Disjoint S C) (ht : S ⊆ T)
    (he : ∀ x ∈ S, ∀ᶠ y in 𝓝 x, y ∈ T → y ∈ S) :
    (parts S).ncard < (parts T).ncard := by
  apply ncard_lt_ncard _ hf
  refine ⟨retained hs ht he, fun hh ↦ ?_⟩
  obtain ⟨x, hx⟩ := hc.connected.nonempty
  exact disjoint_left.mp hn (Component.subset (hh hc) hx) hx

end TopologyByExample.FixedPointIndex.Cubical
