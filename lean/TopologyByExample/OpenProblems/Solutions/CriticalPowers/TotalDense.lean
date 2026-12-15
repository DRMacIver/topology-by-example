/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
import Mathlib.Topology.Algebra.Group.Quotient

/-!
# Total density implies total minimality

For a continuous surjection q from a subgroup D of a compact group K, close
the graph of q in the product. Above the identity in the target this closed
graph defines a closed subgroup M of K, intersecting D in the kernel of q.
By total density this kernel is dense in M. Thus if the closure of the graph
restricted to the complement of the saturation of U met a fibre over q(U),
we could translate back into U using a kernel element. Projecting off the
compact factor now shows that q(U) is open.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public section
namespace TopologyByExample.OpenProblems.Solutions.CriticalPowers
open Set Function Topology TopologicalSpace

/-- A totally dense subgroup of a compact Hausdorff group is totally minimal. -/
theorem total_of_dense {D K : Type} [CommGroup D] [CommGroup K]
    [TopologicalSpace D] [TopologicalSpace K] [IsTopologicalGroup K]
    [CompactSpace K] [T2Space K] (f : D →* K) (hf : IsEmbedding f)
    (hd : ∀ H : Subgroup K, IsClosed (H : Set K) → ∀ x ∈ H,
      x ∈ closure ((H : Set K) ∩ Set.range f)) : IsTotallyMinimalGroup D := by
  have : IsTopologicalGroup D := hf.toIsInducing.isTopologicalGroup f
  refine ⟨this, hf.t2Space, ?_⟩
  intro H _ _ q hH hT hq hs U hU
  let g := f.prod q
  let M := g.range.topologicalClosure.comap (MonoidHom.inl K H)
  have hMc : IsClosed (M : Set K) :=
    g.range.isClosed_topologicalClosure.preimage
      (show Continuous (MonoidHom.inl K H) from continuous_id.prodMk continuous_const)
  have hker (d : D) (h : f d ∈ M) : q d = 1 := by
    by_contra hne
    obtain ⟨V, W, hv, hw, hvd, hw1, hvw⟩ := t2_separation hne
    obtain ⟨O, ho, he⟩ := hf.toIsInducing.isOpen_iff.mp (hv.preimage hq)
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [he]; exact hvd
    change (f d, (1 : H)) ∈ closure (Set.range g) at h
    obtain ⟨_, ⟨hx, hy⟩, a, rfl⟩ :=
      mem_closure_iff.mp h (O ×ˢ W) (ho.prod hw) ⟨hfd, hw1⟩
    have ha : a ∈ f ⁻¹' O := hx
    rw [he] at ha
    exact hvw.ne_of_mem ha hy rfl
  let C := closure (g '' (q ⁻¹' (q '' U)ᶜ))
  have he : (q '' U)ᶜ = Prod.snd '' C := by
    ext y
    constructor
    · intro hy
      obtain ⟨d, rfl⟩ := hs y
      exact ⟨g d, subset_closure ⟨d, hy, rfl⟩, rfl⟩
    rintro ⟨⟨k, y⟩, hk, rfl⟩ ⟨d, hdU, rfl⟩
    have hk' : (k, q d) ∈ g.range.topologicalClosure :=
      closure_mono (image_subset_range _ _) hk
    have hm : k⁻¹ * f d ∈ M := by
      have ht := g.range.topologicalClosure.mul_mem
        (g.range.topologicalClosure.inv_mem hk')
        (show (f d, q d) ∈ g.range.topologicalClosure from
          g.range.le_topologicalClosure ⟨d, rfl⟩)
      change (k⁻¹ * f d, (1 : H)) ∈ g.range.topologicalClosure
      change (k⁻¹ * f d, (q d)⁻¹ * q d) ∈ g.range.topologicalClosure at ht
      rwa [inv_mul_cancel] at ht
    obtain ⟨O, ho, hu⟩ := hf.toIsInducing.isOpen_iff.mp hU
    have hfd : f d ∈ O := show d ∈ f ⁻¹' O by rw [hu]; exact hdU
    obtain ⟨_, ha, hm', a, rfl⟩ := mem_closure_iff.mp (hd M hMc _ hm)
      ((k * ·) ⁻¹' O) (ho.preimage (continuous_const.mul continuous_id))
      (show k * (k⁻¹ * f d) ∈ O by simpa)
    obtain ⟨_, hb, b, hbad, rfl⟩ := mem_closure_iff.mp hk
      ((fun z : K × H ↦ z.1 * f a) ⁻¹' O)
      (ho.preimage (continuous_fst.mul continuous_const)) ha
    have hb' : b * a ∈ f ⁻¹' O := by
      rw [mem_preimage, map_mul]
      exact hb
    rw [hu] at hb'
    exact hbad ⟨b * a, hb', by rw [map_mul, hker a hm', mul_one]⟩
  rw [← isClosed_compl_iff, he]
  exact isClosedMap_snd_of_compactSpace C isClosed_closure

end TopologyByExample.OpenProblems.Solutions.CriticalPowers
