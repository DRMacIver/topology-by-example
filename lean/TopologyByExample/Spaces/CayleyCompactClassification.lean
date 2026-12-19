/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CayleyCompactTranslation
public import TopologyByExample.Spaces.CayleyCompactRigidity

/-!
# All automorphisms of the compact labelled Cayley graph

Ordinary vertices form an invariant subset of both vertex classes.
On them a pair of permutations preserving the labels must be given by
one left translation. This prescribes the homeomorphism on every
ordinary arrow and these arrows are dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace unitInterval

namespace TopologyByExample.Cayley.Compact

open PuncturedRigidSquareSum (puncture puncture_injective)


namespace Orbit

variable {G B : Type} [Group G] [TopologicalSpace B] (A : Orbit G B)
  [CompactSpace B] [T2Space B] [TotallyDisconnectedSpace B]

theorem vertex_perm (h : A.Space ≃ₜ A.Space) (i : Bool) :
    ∃ p : G → G, ∀ g : G, h (A.diagram.vertex i (A.incl g)) =
      A.diagram.vertex i (A.incl (p g)) := by
  let D := A.diagram
  have he : h '' range (D.vertex i) = range (D.vertex i) := by
    refine Subset.antisymm (image_subset_iff.mpr (D.maps_nodes h i)) ?_
    intro z hz
    exact ⟨_, D.maps_nodes h.symm i hz, h.apply_symm_apply z⟩
  let f := (D.embeds_vertex i).toIsEmbedding.toHomeomorph
  let a := (h.image (range (D.vertex i))).trans (Homeomorph.setCongr he)
  let b := f.trans (a.trans f.symm)
  have ho (g : G) : ∃ k, A.incl k = b (A.incl g) :=
    A.invariant b (mem_range_self g)
  choose p hp using ho
  refine ⟨p, fun g ↦ ?_⟩
  exact congrArg Subtype.val (f.symm_apply_eq.mp (hp g).symm)

private theorem image_arrow (h : A.Space ≃ₜ A.Space)
    {g k g' k' : G} (hg : h (A.diagram.vertex false (A.incl g)) =
      A.diagram.vertex false (A.incl g')) (hk : h (A.diagram.vertex true (A.incl k)) =
      A.diagram.vertex true (A.incl k')) (j : Bits) :
    g'⁻¹ * k' = g⁻¹ * k ∧ ∀ x, h (A.diagram.put (A.arrow g k j) x) =
      A.diagram.put (A.arrow g' k' j) x := by
  obtain ⟨⟨⟨⟨u, v, t⟩, hr⟩, l⟩, hm, hv, hp⟩ := A.diagram.preserves h (A.arrow g k j)
  have hu : u = A.incl g' := A.diagram.vertex_injective _ ((hv false).symm.trans hg)
  have hw : v = A.incl k' := A.diagram.vertex_injective _ ((hv true).symm.trans hk)
  have hl : (t, l) = (A.label (g⁻¹ * k), j) := height_injective hm
  subst u v
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj hl
  have he := A.label.injective (A.unique g' k' _ hr)
  refine ⟨he.symm, fun x ↦ ?_⟩
  exact (hp x).trans (congrArg (fun e ↦ A.diagram.put e x)
    (Prod.ext (Subtype.ext (Prod.ext rfl (Prod.ext rfl (congrArg A.label he)))) rfl))

theorem shift_surjective : Surjective A.shift := by
  intro h
  obtain ⟨p, hp⟩ := A.vertex_perm h false
  obtain ⟨q, hq⟩ := A.vertex_perm h true
  have eq (g k) := (A.image_arrow h (hp g) (hq k) (fun _ ↦ false)).1
  have hq' (k) : q k = p 1 * k := by
    have ht := eq 1 k
    rw [inv_one, one_mul] at ht
    exact inv_mul_eq_iff_eq_mul.mp ht
  have hp' (g) : p g = p 1 * g := by
    have ht := eq g g
    rw [inv_mul_cancel, inv_mul_eq_one] at ht
    exact ht.trans (hq' g)
  refine ⟨p 1, A.ext_ordinary fun g k j x ↦ ?_⟩
  have hh := (A.image_arrow h (hp g) (hq k) j).2 x
  rw [hp' g, hq' k] at hh
  exact (A.shift_arrow (p 1) g k j x).trans hh.symm

end Orbit

end TopologyByExample.Cayley.Compact
