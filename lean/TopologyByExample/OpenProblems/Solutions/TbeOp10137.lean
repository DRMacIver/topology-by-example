/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.GadgetPoset
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.AntiSequential

/-!
# A rigid space with no countable dispersion set and no injective convergent sequence (TBE-OP-10137)

Let `W` be a well-ordered set (here `ω₁`). The poset `GadgetPoset W` has a point `v a` for each
`a : W` and, for each pair `a < b`, two points `m a b < v b` and `n a b < m a b`, with also
`n a b < v a`. Give it the topology whose open sets are its upper sets.

* Every point has finitely many points above it, so every compact set is finite and there is no
  injective convergent sequence.
* Homeomorphisms are order automorphisms. Such an automorphism permutes the maximal points
  `v a`, the points `n a b` (minimal, not maximal) and the points `m a b` (neither). The gadget
  over a pair `a < b` records which of `v a`, `v b` is the larger, so the induced permutation of
  `W` is strictly monotone in both directions, hence the identity, and then the automorphism is
  the identity: the space is rigid.
* For uncountable `W`, a countable set `D` involves countably many indices, so some pair `a < b`
  avoids them; the upper set of `n a b` misses `D`, has a least element, hence is preconnected,
  and has more than one point. So `D` is not a dispersion set.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10137

open TopologyByExample.OpenProblems.FrontierMined

open GadgetPoset

/-- The gadget poset over an uncountable well-order, in the upper set topology, is rigid, has no
countable dispersion set and has no injective convergent sequence. -/
theorem curated100Frontier10137 : Curated100Frontier10137 := by
  let : TopologicalSpace (GadgetPoset OmegaOne) := Topology.upperSet _
  refine ⟨GadgetPoset OmegaOne, inferInstance, ⟨fun h ↦ ?_⟩, fun ⟨D, hD, hdisp⟩ ↦ ?_, ?_⟩
  · -- a homeomorphism is an order automorphism
    have hmono : ∀ g : GadgetPoset OmegaOne ≃ₜ GadgetPoset OmegaOne, Monotone g := fun g ↦
      IsUpperSet.monotone_iff_continuous.2 g.continuous
    let e : GadgetPoset OmegaOne ≃o GadgetPoset OmegaOne :=
      { toEquiv := h.toEquiv
        map_rel_iff' := fun {x y} ↦ ⟨fun hxy ↦ by
          simpa using hmono h.symm hxy, fun hxy ↦ hmono h hxy⟩ }
    ext x
    exact congrArg (· x) (eq_refl e)
  · -- a countable set misses the gadget over some pair
    set A : Set OmegaOne := ⋃ x ∈ D, x.support
    have hA : A.Countable := hD.biUnion fun x _ ↦ (support_finite x).countable
    have hinf : Aᶜ.Infinite := fun hf ↦
      Set.not_countable_univ (by simpa using hA.union hf.countable)
    have key : ∀ a b : OmegaOne, a ∉ A → b ∉ A → a < b → False := by
      intro a b ha hb h
      have hT : Ici (n a b h) ⊆ Dᶜ := by
        intro y hy hyD
        have hy' : a ∈ y.support ∨ b ∈ y.support := by
          cases y <;> simp_all [le_def, le, support]
        rcases hy' with hy' | hy'
        · exact ha (mem_biUnion hyD hy')
        · exact hb (mem_biUnion hyD hy')
      have hpre : IsPreconnected (Ici (n a b h)) := by
        rintro u w hu hw hTuw ⟨y, hyT, hyu⟩ ⟨z, hzT, hzw⟩
        rcases hTuw (self_mem_Ici (a := n a b h)) with hxu | hxw
        · exact ⟨z, hzT, IsUpperSet.isOpen_iff_isUpperSet.1 hu hzT hxu, hzw⟩
        · exact ⟨y, hyT, hyu, IsUpperSet.isOpen_iff_isUpperSet.1 hw hyT hxw⟩
      have := hdisp _ hT hpre (self_mem_Ici (a := n a b h))
        (show v a ∈ Ici (n a b h) from Or.inl rfl)
      cases this
    obtain ⟨a, ha, b, hb, hab⟩ := hinf.nontrivial
    rcases hab.lt_or_gt with h | h
    · exact key a b ha hb h
    · exact key b a hb ha h
  · have : AnticompactSpace (GadgetPoset OmegaOne) :=
      ⟨fun _ hs ↦ IsUpperSet.finite_of_isCompact GadgetPoset.finite_Ici hs⟩
    exact not_hasNontrivialConvergentSequence_of_anticompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp10137
