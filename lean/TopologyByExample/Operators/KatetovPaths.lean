/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovSequences
public import TopologyByExample.Theorems.CoarseningSingular
public import TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.TinyBundle013

/-!
# Sequences and homotopy groups in the Katětov extension

For a T₁ space, view the extension as a
topological sum with a discrete remainder. This changes the topology
but preserves convergent sequences with their limits and therefore
continuous maps from sequential domains.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.KatetovExtension

open CWComplexes

/-- The disjoint sum of the original space and the discrete remainder. -/
abbrev Split (X : Type*) [TopologicalSpace X] :=
  X ⊕ ((range (base : X → KatetovExtension X))ᶜ : Set (KatetovExtension X))

variable {X : Type*} [TopologicalSpace X]

/-- Forget that the two parts of the extension have been made open. -/
def join : Split X ≃ KatetovExtension X := by
  classical
  exact (Equiv.sumCongr embedding.isEmbedding.toHomeomorph.toEquiv
    (Equiv.refl _)).trans (Equiv.Set.sumCompl _)

theorem continuous_join : Continuous (join (X := X)) := by
  have he : ⇑(join (X := X)) = Sum.elim base Subtype.val := funext fun x ↦ by
    cases x <;> rfl
  rw [he]
  exact embedding.continuous.sumElim continuous_subtypeVal

variable [T1Space X]

/-- A sequence tending to an added point is eventually constant. -/
theorem eventually_added {u : ℕ → KatetovExtension X}
    {p : KatetovTrace X} (ht : Tendsto u atTop (𝓝 (added p))) :
    ∀ᶠ n in atTop, u n = added p := by
  have hm : ∀ᶠ n in atTop, u n ∉ range base := by
    by_contra hf
    obtain ⟨f, h, he⟩ := frequently_iff_seq_forall.mp (show ∃ᶠ n in atTop, u n ∈ range base from hf)
    obtain ⟨x, hx⟩ := range_seqClosed_of_t1 (x := u ∘ f) he (ht.comp h)
    cases hx
  exact ((ht.eventually ((open_insert_range _).eventually_mem (mem_insert _ _))).and hm).mono
    fun _ h ↦ h.1.resolve_right h.2

/-- The sum and the extension have the same convergent sequences with their limits. -/
def seqEquiv : SeqEquiv (Split X) (KatetovExtension X) where
  e := join
  forward := continuous_join.seqContinuous
  backward := by
    rintro u (x | p) ht
    · have he (y : X) : join.symm (base y) = Sum.inl y := join.symm_apply_apply (Sum.inl y)
      refine tendsto_nhds.mpr fun U ho hx ↦ ?_
      rw [he] at hx
      have hw := (embedding.isOpenMap _ (ho.preimage continuous_inl)).eventually_mem
        (mem_image_of_mem base hx)
      refine (ht.eventually hw).mono fun n hn ↦ ?_
      obtain ⟨y, hy, h⟩ := hn
      rwa [Function.comp_apply, ← h, he]
    exact tendsto_const_nhds.congr' ((eventually_added ht).mono fun n hn ↦
      congrArg join.symm hn.symm)

/-- Equality of fundamental groups at corresponding points reflects commutativity. -/
theorem reflect_abelian
    (h : AbelianFundamentalGroupSpace (KatetovExtension X)) :
    AbelianFundamentalGroupSpace X := by
  have hs : AbelianFundamentalGroupSpace (Split X) := by
    refine ⟨fun x a b ↦ ?_⟩
    apply ((seqEquiv (X := X)).fundamentalEquiv x).injective
    rw [map_mul, map_mul, h.out]
  exact (sum_abelianFundamentalGroup_iff.mp hs).1

/-- Finiteness of fundamental groups passes back to the original space. -/
theorem reflect_finite
    (h : FiniteFundamentalGroupSpace (KatetovExtension X)) : FiniteFundamentalGroupSpace X := by
  have hs : FiniteFundamentalGroupSpace (Split X) := by
    refine ⟨fun x ↦ ?_⟩
    have := h.out ((seqEquiv (X := X)).e x)
    exact Finite.of_injective _ ((seqEquiv (X := X)).fundamentalEquiv x).injective
  exact (sum_finiteFundamentalGroup_iff.mp hs).1

/-- Finite generation of fundamental groups passes back to the original space. -/
theorem reflect_fg
    (h : FinitelyGeneratedFundamentalGroupSpace (KatetovExtension X)) :
    FinitelyGeneratedFundamentalGroupSpace X := by
  have hs : FinitelyGeneratedFundamentalGroupSpace (Split X) := by
    refine ⟨fun x ↦ ?_⟩
    have := h.out ((seqEquiv (X := X)).e x)
    let e := ((seqEquiv (X := X)).fundamentalEquiv x).symm
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective
  exact (sum_finitelyGeneratedFundamentalGroup_iff.mp hs).1

/-- Torsion-freeness of fundamental groups passes back to the original space. -/
theorem reflect_torsionFree
    (h : TorsionFreeFundamentalGroupSpace (KatetovExtension X)) :
    TorsionFreeFundamentalGroupSpace X := by
  have hs : TorsionFreeFundamentalGroupSpace (Split X) := by
    refine ⟨fun x g n hn hg ↦ ?_⟩
    apply ((seqEquiv (X := X)).fundamentalEquiv x).injective
    rw [map_one]
    exact h.out _ _ n hn (by rw [← map_pow, hg, map_one])
  exact (sum_torsionFreeFundamentalGroup_iff.mp hs).1

/-- The higher homotopy groups at old points are unchanged. -/
theorem reflect_aspherical
    (h : AsphericalSpace (KatetovExtension X)) : AsphericalSpace X := by
  have hs : AsphericalSpace (Split X) := by
    refine ⟨fun x n hn ↦ ?_⟩
    have := h.out ((seqEquiv (X := X)).e x) n hn
    exact ((seqEquiv (X := X)).homotopyEquiv x n).injective.subsingleton
  exact (sum_aspherical_iff.mp hs).1

/-- Homotopies lift through the inverse of the bijection because the square is sequential. -/
theorem reflect_semiSimple
    (h : LocalHomotopy.SemiSimple (KatetovExtension X)) : LocalHomotopy.SemiSimple X := by
  have hs : LocalHomotopy.SemiSimple (Split X) := by
    intro x
    obtain ⟨U, hu, hc⟩ := h (join x)
    refine ⟨_, continuous_join.continuousAt.preimage_mem_nhds hu, fun p hp ↦ ?_⟩
    obtain ⟨H⟩ := hc (p.map continuous_join) hp
    exact ⟨{
      toFun := join.symm ∘ H
      continuous_toFun := (seqEquiv (X := X)).symm.continuous_comp H.continuous
      map_zero_left := fun t ↦ (congrArg join.symm (H.apply_zero t)).trans
        (join.symm_apply_apply (p t))
      map_one_left := fun t ↦ (congrArg join.symm (H.apply_one t)).trans
        (join.symm_apply_apply x)
      prop' := fun s t ht ↦ (congrArg join.symm (H.prop' s t ht)).trans
        (join.symm_apply_apply (p t))
    }⟩
  exact (LocalHomotopy.sum_semiSimple_iff.mp hs).1

end TopologyByExample.KatetovExtension
