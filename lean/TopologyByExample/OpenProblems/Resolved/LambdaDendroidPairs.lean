/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import TopologyByExample.OpenProblems.Resolved.CircleMaps
import Mathlib.Tactic

/-!
# The second symmetric product of a λ-dendroid is unicoherent

Let `X` be a hereditarily unicoherent, hereditarily decomposable metric continuum. All maps of `X`
to the circle lift to the real line, so the same holds for `X × X`. The lift of a symmetric map is
symmetric, as the difference of the lift and its transpose is constant and vanishes on the
diagonal. So all maps of the second symmetric product to the circle lift, and this implies
unicoherence.

A negative answer to the question is reported in the literature, with a proof by inverse limits.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.LambdaDendroidPairs

open CircleMaps

variable {X : Type} [TopologicalSpace X] [T2Space X]

private instance [CompactSpace X] : T2Space (VietorisHyperspace X) := by
  have key (K L : VietorisHyperspace X) (h : ¬ K.val ⊆ L.val) :
      ∃ u v : Set (VietorisHyperspace X), IsOpen u ∧ IsOpen v ∧ K ∈ u ∧ L ∈ v ∧
        Disjoint u v := by
    obtain ⟨x, hx, hx'⟩ := not_subset.1 h
    obtain ⟨U, V, hU, hV, hxU, hLV, hUV⟩ := SeparatedNhds.of_isCompact_isCompact
      (isCompact_singleton (x := x)) L.property.1.isCompact (disjoint_singleton_left.2 hx')
    refine ⟨{F | (F.val ∩ U).Nonempty}, {F | F.val ⊆ V}, .basic _ (Or.inr ⟨U, hU, rfl⟩),
      .basic _ (Or.inl ⟨V, hV, rfl⟩), ⟨x, hx, hxU rfl⟩, hLV, disjoint_left.2 ?_⟩
    rintro F ⟨y, hy, hyU⟩ hF
    exact disjoint_left.1 hUV hyU (hF hy)
  refine ⟨fun K L hKL ↦ ?_⟩
  by_cases h : K.val ⊆ L.val
  · obtain ⟨u, v, h1, h2, h3, h4, h5⟩ := key L K fun h' ↦ hKL (Subtype.ext (h.antisymm h'))
    exact ⟨v, u, h2, h1, h4, h3, h5.symm⟩
  · exact key K L h

/-- The unordered pair of two points. -/
private def pair (z : X × X) : SymmetricProductSpace X 2 :=
  ⟨⟨{z.1, z.2}, (toFinite _).isClosed, z.1, Or.inl rfl⟩, toFinite _,
    (ncard_insert_le _ _).trans (by rw [ncard_singleton])⟩

private theorem continuous_pair : Continuous (pair (X := X)) := by
  refine continuous_induced_rng.2 (continuous_generateFrom_iff.2 ?_)
  rintro _ (⟨U, hU, rfl⟩ | ⟨U, hU, rfl⟩)
  · have h : {z : X × X | ({z.1, z.2} : Set X) ⊆ U} = U ×ˢ U := by
      ext z; simp [insert_subset_iff]
    change IsOpen {z : X × X | ({z.1, z.2} : Set X) ⊆ U}
    rw [h]
    exact hU.prod hU
  · have h : {z : X × X | (({z.1, z.2} : Set X) ∩ U).Nonempty} =
        Prod.fst ⁻¹' U ∪ Prod.snd ⁻¹' U := by
      ext z
      constructor
      · rintro ⟨x, rfl | hx, hxU⟩
        · exact Or.inl hxU
        · obtain rfl : x = z.2 := hx
          exact Or.inr hxU
      · rintro (h | h)
        · exact ⟨z.1, Or.inl rfl, h⟩
        · exact ⟨z.2, Or.inr rfl, h⟩
    change IsOpen {z : X × X | (({z.1, z.2} : Set X) ∩ U).Nonempty}
    rw [h]
    exact (hU.preimage continuous_fst).union (hU.preimage continuous_snd)

private theorem pair_surjective : Function.Surjective (pair (X := X)) := by
  rintro ⟨⟨F, hF, x, hx⟩, hfin, hcard⟩
  suffices h : ∃ y, F = {x, y} by
    obtain ⟨y, rfl⟩ := h
    exact ⟨(x, y), rfl⟩
  by_cases h : ∃ y ∈ F, y ≠ x
  · obtain ⟨y, hy, hyx⟩ := h
    refine ⟨y, (eq_of_subset_of_ncard_le (insert_subset hx (singleton_subset_iff.2 hy)) ?_
      hfin).symm⟩
    rw [ncard_pair hyx.symm]
    exact hcard
  · push Not at h
    refine ⟨x, ?_⟩
    ext y
    constructor
    · intro hy; exact Or.inl (h y hy)
    · rintro (rfl | hy)
      · exact hx
      · exact mem_singleton_iff.1 hy ▸ hx

private theorem pair_eq {x y x' y' : X} (h : pair (x, y) = pair (x', y')) :
    (x = x' ∧ y = y') ∨ (x = y' ∧ y = x') := by
  have h1 : ({x, y} : Set X) = {x', y'} := congrArg (fun F ↦ F.val.val) h
  exact pair_eq_pair_iff.1 h1

private theorem isContinuum_pairs (hX : IsContinuum X) :
    IsContinuum (SymmetricProductSpace X 2) := by
  obtain ⟨⟨x, y, hxy⟩, hcomp, hconn, -⟩ := hX
  refine ⟨⟨pair (x, x), pair (y, y), fun h ↦ ?_⟩, pair_surjective.compactSpace continuous_pair,
    pair_surjective.connectedSpace continuous_pair, IsEmbedding.subtypeVal.t2Space⟩
  rcases pair_eq h with h | h <;> exact hxy h.1

private theorem lifts_pairs [CompactSpace X] [ConnectedSpace X] (hX : Lifts X) :
    Lifts (SymmetricProductSpace X 2) := by
  have : T2Space (SymmetricProductSpace X 2) := IsEmbedding.subtypeVal.t2Space
  intro G hG
  obtain ⟨φ, hφ, hφ'⟩ := hX.prod hX (G ∘ pair) (hG.comp continuous_pair)
  have hsymm (x y : X) : φ (x, y) = φ (y, x) := by
    have h1 := sub_eq_sub (isPreconnected_univ (α := X × X)) (φ := φ) (ψ := φ ∘ Prod.swap)
      hφ.continuousOn (hφ.comp continuous_swap).continuousOn (fun p _ ↦ by
        change _ = Circle.exp (φ (p.2, p.1))
        rw [← hφ', ← hφ']
        exact congrArg G (Subtype.ext (Subtype.ext (pair_comm _ _))))
      (mem_univ (x, y)) (mem_univ (x, x))
    simp only [Function.comp_apply, Prod.swap_prod_mk, sub_self] at h1
    linarith
  have hq : IsQuotientMap (pair (X := X)) :=
    (continuous_pair.isClosedMap).isQuotientMap continuous_pair pair_surjective
  let ψ (F : SymmetricProductSpace X 2) : ℝ := φ (Function.surjInv pair_surjective F)
  have h1 : ψ ∘ pair = φ := by
    funext ⟨x, y⟩
    have h2 := Function.surjInv_eq pair_surjective (pair (x, y))
    change φ (Function.surjInv pair_surjective (pair (x, y))) = _
    generalize Function.surjInv pair_surjective (pair (x, y)) = w at h2
    obtain ⟨x', y'⟩ := w
    rcases pair_eq h2 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · rfl
    · exact hsymm _ _
  refine ⟨ψ, hq.continuous_iff.2 (h1 ▸ hφ), fun F ↦ ?_⟩
  change G F = Circle.exp (φ (Function.surjInv pair_surjective F))
  rw [← hφ']
  exact congrArg G (Function.surjInv_eq pair_surjective F).symm

/-- **TBE-OP-3331.** The second symmetric product of a hereditarily unicoherent, hereditarily
decomposable metric continuum is unicoherent. -/
public theorem op3331 : ¬ Opit2Ch18To37.CharatonikLambdaDendroidNonUnicoherentF2 := by
  rintro ⟨X, _, ⟨hX, -⟩, h1, h2, h3⟩
  obtain ⟨-, hcomp, hconn, hT2⟩ := id hX
  exact h3 (isUnicoherent_of_lifts (isContinuum_pairs hX)
    (lifts_pairs (lifts_of_hereditarily h1 h2)))

end TopologyByExample.OpenProblems.Resolved.LambdaDendroidPairs
