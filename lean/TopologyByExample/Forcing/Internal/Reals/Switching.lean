/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Collapse
public import TopologyByExample.Forcing.Internal.Reals.MpModels
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Following Menger factors through two forcing extensions

Start with a model of CH, iterate Miller forcing and then collapse the continuum
back to ℵ₁. In the middle model every old subspace of Cantor space is Menger.
The original product now has a selection for its diagonal cover, necessarily
coded by a new real. The collapse keeps this product Menger, but adds two new
sets of the same reals whose product is not Menger.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal.Mp

open TransitiveModel Cylinders

section

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
variable {X Y A : ZFSet.{u}}

/-- A CH ground has at most ℵ₁ binary reals in the extension, so productivity
there makes every ground subspace of Cantor space Menger. -/
theorem old_menger (h : M ⊆ N) (hc : CHIn M) (hp : Mp N)
    (hx : X ∈ powersetIn M (cantorRealsIn M)) :
    X ∈ powersetIn N (cantorRealsIn N) ∧ Menger N X := by
  obtain ⟨hX, hs⟩ := (mem_powersetIn cantorRealsIn_mem).mp hx
  refine ⟨(mem_powersetIn cantorRealsIn_mem).mpr ⟨h hX, fun x hx ↦ ?_⟩, ?_⟩
  · obtain ⟨hm, hf⟩ := mem_cantorRealsIn.mp (hs hx)
    exact mem_cantorRealsIn.mpr ⟨h hm, hf⟩
  have hi := hasInjectionIn_trans cantorRealsIn_mem (powersetIn_mem omega_mem) aleph1In_mem
    hasInjectionIn_cantorRealsIn_powerset_omega hc
  obtain ⟨f, hf, hfi⟩ := smallIn_of_subset hX cantorRealsIn_mem hs hi
  exact Menger.of_small (fun hd ↦ not_of_dominatingNumberEqAleph1In hd hp) (h hX)
    (hasInjectionIn_trans (h hX) (h aleph1In_mem) aleph1In_mem ⟨f, h hf, hfi⟩
      (hasInjectionIn_of_subset (h aleph1In_mem) (aleph1In_subset_of_subset h)))

/-- Each old counterexample from a model of CH becomes a pair of Menger factors
with Menger product in every extension satisfying productivity. -/
theorem Counterexample.becomes_menger (c : Counterexample M X Y) (h : M ⊆ N) (hc : CHIn M)
    (hp : Mp N) : Menger N X ∧ Menger N Y ∧ MengerProduct N X Y := by
  obtain ⟨hx, hm⟩ := old_menger h hc hp c.left
  obtain ⟨hy, hn⟩ := old_menger h hc hp c.right
  exact ⟨hm, hn, iff_cylinders.mp hp X hx Y hy hm hn⟩

/-- The fixed diagonal cover of the old product receives a genuinely new selection. -/
theorem BlockFamily.new_selection (c : BlockFamily M A) (h : M ⊆ N) (hc : CHIn M)
    (hp : Mp N) : ∃ f ∈ omegaFunsIn N, f ∉ M ∧
      SelectsProduct (side M A ∅) (side M A (zfNat 1)) diagonalCover f := by
  have hm := (c.counterexample.becomes_menger h hc hp).2.2
  obtain ⟨f, hf, hs⟩ := hm _ diagonalCover_mem c.covers
  exact ⟨f, hf, fun hfm ↦ c.not_selects
    (mem_omegaFunsIn.mpr ⟨hfm, (mem_omegaFunsIn.mp hf).2⟩) hs, hs⟩

end

variable {M : CTM.{u}} {G H : Set ZFSet.{u}}

/-- The Miller iteration makes all earlier products Menger. Its new reals can
be detected by their selections for the old diagonal cover. -/
theorem miller_adds_selection (hc : CHIn M.carrier) (hG : IsGeneric (millerIterPoset M) G) :
    ∃ X Y, Counterexample M.carrier X Y ∧ MengerProduct (M.extend _ hG).carrier X Y ∧
      CoversProduct X Y diagonalCover ∧
      (∀ f ∈ omegaFunsIn M.carrier, ¬ SelectsProduct X Y diagonalCover f) ∧
      ∃ f ∈ omegaFunsIn (M.extend _ hG).carrier,
        f ∉ M.carrier ∧ SelectsProduct X Y diagonalCover f := by
  have hp := (miller_extension hc hG).2
  have h : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  obtain ⟨A, c⟩ := exists_blockFamily_of_chIn hc
  exact ⟨_, _, c.counterexample, (c.counterexample.becomes_menger h hc hp).2.2,
    c.covers, fun _ hf ↦ c.not_selects hf, c.new_selection h hc hp⟩

/-- In a Miller extension followed by a countably closed collapse, every original
product remains Menger after the collapse. Both new factors are sets of
reals of the middle model, absent there as sets. -/
theorem miller_then_collapse (hc : CHIn M.carrier) (hG : IsGeneric (millerIterPoset M) G)
    (hH : IsGeneric (collapsePoset (M.extend _ hG).carrier) H) :
    let N := M.extend _ hG
    let W := N.extend _ hH
    ¬ Mp M.carrier ∧ Mp N.carrier ∧ SameReals N.carrier W.carrier ∧
      (∀ X Y, Counterexample M.carrier X Y → MengerProduct W.carrier X Y) ∧
      ∃ X Y, X ∉ N.carrier ∧ Y ∉ N.carrier ∧ Counterexample W.carrier X Y := by
  obtain ⟨hn, hp⟩ := miller_extension hc hG
  have h := (collapse_both hH).1
  exact ⟨hn, hp, h, fun _ _ c ↦ (MengerProduct.sameReals_iff h).mpr
    (c.becomes_menger (N := (M.extend _ hG).carrier)
      (subset_genericExtension _ hG.one_mem) hc hp).2.2,
    collapse_adds_factors hH hp⟩

assert_standard_axioms miller_adds_selection
assert_standard_axioms miller_then_collapse

end TopologyByExample.Forcing.Internal.Mp
