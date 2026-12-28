/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Reduct
public import TopologyByExample.Forcing.NSVTower.Sentence
public import TopologyByExample.Forcing.Preservation.CCCClubs

/-!
# The posets of a tower in an extension by a ccc poset

Let `A` be an increasing tower of length `ω₁`, and write `P(A, C)` for its poset for the club `C`.

* `isReduct_nsvPoset`: if `C₀ ⊆ C` and `C₀` belongs to an inner model with the same `ω₁`, then
  `P(A, C)` is a reduct of the poset `P(A, C₀)` of the inner model.
* `ExistsSigmaCentredNSVTowerIn.extend`: a tower for which all `P(A, C)` are `σ`-centred has this
  property in every extension by a ccc poset, since each club of the extension contains a club of
  the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- If `C₀ ⊆ C` belongs to a smaller model with the same `ω₁`, then `P(A, C)` is a reduct of the
poset `P(A, C₀)` of this model. -/
theorem isReduct_nsvPoset {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (hMN : M ⊆ N) (h1 : aleph1In N = aleph1In M) {A C C₀ : ZFSet.{u}} (hA : A ∈ M) (hC₀ : C₀ ∈ M)
    (hAN : A ∈ N) (hC : C ∈ N) (hs : C₀ ⊆ C) :
    IsReduct (nsvPoset M A C₀ hA hC₀) (nsvPoset N A C hAN hC) := by
  have hsub : nsvPosetP N A C ⊆ nsvPosetP M A C₀ :=
    nsvPosetP_eq_of_aleph1_eq hMN h1 hC₀ ▸ nsvPosetP_anti hC (hMN hC₀) hs
  have hT := nsvTriplesIn_mem (M := N) hC
  refine ⟨hsub, fun p q hpq ↦ ?_, fun r hr ↦ ?_⟩
  · obtain ⟨F₀, -, F₁, -, rfl, -⟩ := mem_nsvPosetP.mp hpq.mem_left
    obtain ⟨G₀, -, G₁, -, rfl, -⟩ := mem_nsvPosetP.mp hpq.mem_right
    exact (nsvPoset_le_iff hA hC₀ (hsub hpq.mem_left) (hsub hpq.mem_right)).mpr
      ((nsvPoset_le_iff hAN hC hpq.mem_left hpq.mem_right).mp hpq)
  · obtain ⟨U₀, -, U₁, -, rfl, -⟩ := mem_nsvPosetP.mp hr
    have hr₀ : ZFSet.pair U₀ U₁ ∈ nsvPosetP N A C₀ :=
      (nsvPosetP_eq_of_aleph1_eq hMN h1 hC₀).symm ▸ hr
    obtain ⟨⟨h2, -, h4⟩, ⟨h5, -, h7⟩, hd⟩ := (pair_mem_nsvPosetP (hMN hC₀)).mp hr₀
    -- keep the intervals which belong to `C`
    have hq : ZFSet.pair (U₀ ∩ nsvTriplesIn N C) (U₁ ∩ nsvTriplesIn N C) ∈ nsvPosetP N A C :=
      (pair_mem_nsvPosetP hC).mpr
        ⟨⟨inter_mem h2 hT, fun t ht ↦ (ZFSet.mem_inter.mp ht).2, isFiniteIn_of_subset
          (inter_mem h2 hT) h2 (fun _ ht ↦ (ZFSet.mem_inter.mp ht).1) h4⟩,
        ⟨inter_mem h5 hT, fun t ht ↦ (ZFSet.mem_inter.mp ht).2, isFiniteIn_of_subset
          (inter_mem h5 hT) h5 (fun _ ht ↦ (ZFSet.mem_inter.mp ht).1) h7⟩, fun t ht t' ht' ↦
            hd t (ZFSet.mem_inter.mp ht).1 t' (ZFSet.mem_inter.mp ht').1⟩
    refine ⟨_, hq, fun p hp hrp ↦ ?_⟩
    obtain ⟨F₀, -, F₁, -, rfl, -⟩ := mem_nsvPosetP.mp hp
    obtain ⟨⟨-, h8, -⟩, ⟨-, h9, -⟩, -⟩ := (pair_mem_nsvPosetP hC).mp hp
    obtain ⟨h2, h3⟩ := (nsvPoset_le_iff hA hC₀ hr (hsub hp)).mp hrp
    exact (nsvPoset_le_iff hAN hC hq hp).mpr
      ⟨fun t ht ↦ ZFSet.mem_inter.mpr ⟨h2 ht, h8 ht⟩, fun t ht ↦ ZFSet.mem_inter.mpr ⟨h3 ht, h9 ht⟩⟩

/-- A tower whose posets `P(A, C)` are all `σ`-centred remains one in extensions by ccc posets. -/
theorem ExistsSigmaCentredNSVTowerIn.extend (M : CTM.{u})
    (h : ExistsSigmaCentredNSVTowerIn M.carrier) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    ExistsSigmaCentredNSVTowerIn (M.extend P hG).carrier := by
  obtain ⟨A, hA, hAt, hAs⟩ := h
  have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have h1 := ccc_aleph1In_eq M P hP hG
  refine ⟨A, hs hA, hAt.mono hs h1, fun C hC hCc ↦ ?_⟩
  obtain ⟨C₀, hC₀, hC₀c, hC₀C⟩ := ccc_club_contains_ground_club M P hP hG hC hCc
  exact (isReduct_nsvPoset hs h1 hA hC₀ (hs hA) hC hC₀C).isSigmaCentredIn hs (hAs C₀ hC₀ hC₀c)

end TopologyByExample.Forcing
