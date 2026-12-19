/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ArclessAttachmentCore
import Mathlib.Topology.Separation.Connected

/-!
# Distinguishing copies by their roots

Outside the core the components are precisely the punctured copies. Their closures
are copies of a single rigid space with distinct roots. An interchange would
therefore induce a self-homeomorphism taking one root to a different one.
Each copy is fixed pointwise, so the core is fixed by density as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T] [T2Space X]
  [T2Space T] [ConnectedSpace T] [Nontrivial T] {d : ℕ → X} {r : ℕ → T}

/-- A homeomorphism preserving the complement of the core sends each copy
into the closure of the punctured copy that it meets there. -/
private theorem maps_leaf (e : Space d r ≃ₜ Space d r)
    (he : MapsTo e.symm (range (core d r)) (range (core d r)))
    (hc : ∀ n, IsPreconnected ({r n}ᶜ : Set T))
    {n m : ℕ} {z : Space d r} (hn : z ∈ active d r n) (hm : e z ∈ active d r m) :
    range (e ∘ leaf d r n) ⊆ range (leaf d r m) := by
  let f : ({r n}ᶜ : Set T) → Space d r := fun t ↦ e (leaf d r n t)
  have hf : Continuous f := e.continuous.comp
    ((continuous_leaf d r n).comp continuous_subtypeVal)
  have hcl : IsClopen (f ⁻¹' active d r m) := by
    refine clopen_active hf fun t ht ↦ ?_
    have hw : leaf d r n t.val = e.symm (core d r (d m)) := e.eq_symm_apply.mpr ht
    apply not_core_of_active (active_leaf (d := d) (r := r) (n := n) t.property)
    rw [hw]
    exact he (mem_range_self _)
  let : PreconnectedSpace ({r n}ᶜ : Set T) := isPreconnected_iff_preconnectedSpace.mp (hc n)
  have ha : f ⁻¹' active d r m = univ := by
    apply hcl.eq_univ
    refine ⟨⟨_, hn⟩, ?_⟩
    change e (leaf d r n (z.val.2 n)) ∈ active d r m
    rwa [← eq_leaf hn]
  have hsub : ({r n}ᶜ : Set T) ⊆ (e ∘ leaf d r n) ⁻¹' range (leaf d r m) := by
    intro t ht
    have hu : f ⟨t, ht⟩ ∈ active d r m := ha.symm.subset (mem_univ _)
    exact ⟨_, (eq_leaf hu).symm⟩
  rintro _ ⟨t, rfl⟩
  exact closure_minimal hsub ((isClosedEmbedding_leaf d r m).isClosed_range.preimage
    (e.continuous.comp (continuous_leaf d r n))) (dense_compl_singleton (r n) t)

/-- Distinct roots in a rigid space prevent permutations between the attached copies. -/
theorem rigid_attachment [RigidSpace T]
    (hfin : ∀ t : T, Finite (ConnectedComponents ({t}ᶜ : Set T)))
    (hd : DenseRange d) (hj : ∀ n, ∃ j : ℕ → ℕ, Injective j ∧ ∀ k, d (j k) = d n)
    (hr : Injective r) (hc : ∀ n, IsPreconnected ({r n}ᶜ : Set T)) :
    RigidSpace (Space d r) := by
  constructor
  intro e
  have he := maps_core hfin hd hj e
  have he' := maps_core hfin hd hj e.symm
  have hfix (n : ℕ) : e ∘ leaf d r n = leaf d r n := by
    obtain ⟨t, ht⟩ := exists_ne (r n)
    have hn : leaf d r n t ∈ active d r n := active_leaf ht
    have hnc : e (leaf d r n t) ∉ range (core d r) := fun h ↦
      not_core_of_active hn (by simpa only [e.symm_apply_apply] using he' h)
    obtain ⟨m, hm⟩ := exists_active_of_not_core hnc
    have hrng : range (e ∘ leaf d r n) = range (leaf d r m) := by
      refine Subset.antisymm (maps_leaf e he' hc hn hm) ?_
      have hh := maps_leaf e.symm he hc hm (by rw [e.symm_apply_apply]; exact hn)
      rintro _ ⟨v, rfl⟩
      obtain ⟨w, hw⟩ := hh (mem_range_self v)
      exact ⟨w, e.eq_symm_apply.mp hw⟩
    let i := (e.isEmbedding.comp (isClosedEmbedding_leaf d r n).isEmbedding).toHomeomorph
    let j := (isClosedEmbedding_leaf d r m).isEmbedding.toHomeomorph
    have hout := RigidSpace.out ((i.trans (Homeomorph.setCongr hrng)).trans j.symm)
    have heq : e ∘ leaf d r n = leaf d r m := by
      funext x
      have hx : j.symm ((Homeomorph.setCongr hrng) (i x)) = x := DFunLike.congr_fun hout x
      exact congrArg Subtype.val (j.symm_apply_eq.mp hx)
    have hx : leaf d r m (r n) ∈ range (core d r) := by
      rw [← heq, comp_apply, leaf_root]
      exact he (mem_range_self _)
    have hnm : n = m := hr (by
      by_contra hf
      exact not_core_of_active (active_leaf hf) hx)
    exact hnm.symm ▸ heq
  have hcore : e ∘ core d r = core d r := by
    apply (e.continuous.comp (continuous_core d r)).ext_on hd (continuous_core d r)
    rintro _ ⟨n, rfl⟩
    simpa only [comp_apply, leaf_root] using congrFun (hfix n) (r n)
  ext z : 1
  rcases core_or_leaf z with ⟨x, rfl⟩ | ⟨n, t, rfl⟩
  · exact congrFun hcore x
  · exact congrFun (hfix n) t

end TopologyByExample.ArclessAttachment
