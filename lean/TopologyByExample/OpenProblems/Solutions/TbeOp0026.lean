/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.Solutions.CpIntervalSquare.Matching
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# The Cantor set and the interval have nonhomeomorphic pointwise function spaces

The question appears on p. 134 of the *Encyclopedia of General Topology* in
Section C-14, on spaces of functions in pointwise convergence. A homeomorphism would
give a countable family of closed matchings between the interval and Cantor space.
Each matching projects homeomorphically onto a closed, totally disconnected subset of
the interval. Baire's theorem rules out such a cover of the interval.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0026

/-- An interval cannot be covered by the domains of countably many closed partial
matchings to a compact Hausdorff totally disconnected space. Each domain is itself
compact and totally disconnected. Baire's theorem would give it a nonempty open
interval, contradicting connectedness. -/
theorem no_matching_cover {X J : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [TotallyDisconnectedSpace X] [Countable J] (R : J → Set (unitInterval × X))
    (hc : ∀ j, IsClosed (R j))
    (hfirst : ∀ j y x x', (y, x) ∈ R j → (y, x') ∈ R j → x = x')
    (hsecond : ∀ j x y y', (y, x) ∈ R j → (y', x) ∈ R j → y = y')
    (hcover : ∀ y, ∃ j x, (y, x) ∈ R j) : False := by
  let p (j : J) (z : R j) := z.val.1
  let q (j : J) (z : R j) := z.val.2
  have compact (j : J) : CompactSpace (R j) := isCompact_iff_compactSpace.mp (hc j).isCompact
  have hp (j : J) : IsClosedEmbedding (p j) := by
    apply (continuous_fst.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨y, x⟩, hz⟩ ⟨⟨y', x'⟩, hz'⟩ hy
    change y = y' at hy
    subst y'
    exact Subtype.ext (Prod.ext rfl (hfirst j y x x' hz hz'))
  have hq (j : J) : IsClosedEmbedding (q j) := by
    apply (continuous_snd.comp continuous_subtypeVal).isClosedEmbedding
    rintro ⟨⟨y, x⟩, hz⟩ ⟨⟨y', x'⟩, hz'⟩ hx
    change x = x' at hx
    subst x'
    exact Subtype.ext (Prod.ext (hsecond j x y y' hz hz') rfl)
  have htd (j : J) : IsTotallyDisconnected (range (p j)) :=
    (hp j).isEmbedding.isTotallyDisconnected_range.mpr <|
      (hq j).isEmbedding.isTotallyDisconnected_range.mp
        (isTotallyDisconnected_of_totallyDisconnectedSpace _)
  have hun : (⋃ j, range (p j)) = univ := by
    apply eq_univ_of_forall
    intro y
    obtain ⟨j, x, h⟩ := hcover y
    exact mem_iUnion.mpr ⟨j, ⟨⟨(y, x), h⟩, rfl⟩⟩
  obtain ⟨j, h⟩ := nonempty_interior_of_iUnion_of_closed (fun j ↦ (hp j).isClosed_range) hun
  obtain ⟨a, b, hab, hs⟩ := isOpen_interior.exists_Ioo_subset h
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨d, hcd, hdb⟩ := exists_between hcb
  exact hcd.ne ((htd j _ (hs.trans interior_subset) isPreconnected_Ioo)
    (show c ∈ Ioo a b from ⟨hac, hcb⟩) (show d ∈ Ioo a b from ⟨hac.trans hcd, hdb⟩))

/-- The pointwise function spaces of Cantor space and the unit interval are not homeomorphic. -/
theorem disproved : ¬ CpTheoryAndFunctionSpaces.CpCantorHomeoCpInterval := by
  rintro ⟨h⟩
  obtain ⟨R, hc, hfirst, hsecond, hcover⟩ := CpIntervalSquare.closed_matching_cover
    h h.continuous h.symm h.symm.continuous h.apply_symm_apply
  exact no_matching_cover R hc hfirst hsecond hcover

end TopologyByExample.OpenProblems.Solutions.TbeOp0026
