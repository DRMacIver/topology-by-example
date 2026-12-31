/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Trace

/-!
# Corresponding copies in two extensions

The carrier of a coded copy determines the listing and original order by
bounded formulas. Corresponding names are therefore decoded to corresponding
conditions, even when their orders were chosen in different generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel ProperIteration NamedOrder NoNewReals

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K p p' : ZFSet.{u}}

namespace Bridge

variable (B : Bridge P C θ K G H)
variable {Q : ForcingPoset (M.extend P B.source).carrier}
variable {R : ForcingPoset (M.extend P B.target).carrier}
variable {U : ForcingPoset (M.extend P B.source).carrier}
variable {V : ForcingPoset (M.extend P B.target).carrier}
variable (A : Coding Q U) (D : Coding R V) (hP : Link P K G H Q.P R.P)

include B hP

/-- Evaluation carries the listing and the root of the transitive closure
to the listing and the root in the other extension. -/
theorem listing_of_coding : Link P K G H A.κ D.κ ∧ Link P K G H A.s D.s ∧
    Link P K G H (code U) (code V) := by
  have h := A.data B.left (B.mem_left hP)
  rw [A.carrier, D.carrier] at hP
  obtain ⟨κ, hκ⟩ := B.image h.index
  have eκ : κ = D.κ := D.lists.kapF_iff.mp ((B.transfer Lists.delta_kapF
    (.cons hκ (.cons hP .nil))).mp (A.lists.kapF_iff.mpr rfl))
  subst κ
  obtain ⟨s, hs⟩ := B.image h.listing
  have es : s = D.s := D.lists.surF_iff.mp ((B.transfer Lists.delta_surF
    (.cons hs (.cons hκ (.cons hP .nil)))).mp (A.lists.surF_iff.mpr rfl))
  subst s
  obtain ⟨x, hx⟩ := B.image h.code_mem
  have ex : x = code V := D.lists.root_iff.mp
    ((B.transfer ((PureDelta0.mem_ran 0 1).and (PureDelta0.ball_ran 1 (PureDelta0.mem 1 0).not))
      (.cons hx (.cons hs .nil))).mp (A.lists.root_iff.mpr rfl))
  exact ⟨hκ, hs, ex ▸ hx⟩

/-- The decoding map itself is carried to the corresponding map. -/
theorem decoding_of_coding : Link P K G H A.π D.π ∧
    Link P K G H U.one V.one := by
  have h := A.data B.left (B.mem_left hP)
  obtain ⟨hκ, hs, hc⟩ := B.listing_of_coding A D hP
  obtain ⟨p, hp⟩ := B.image h.conds
  have ep : p = V.P := tag_mem_code.1.mp
    ((B.transfer (PureDelta0.tagged_mem 0 0 1) (.cons hp (.cons hc .nil))).mp
      (tag_mem_code.1.mpr (rfl : U.P = _)))
  subst p
  obtain ⟨o, ho⟩ := B.image h.one
  have eo : o = V.one := tag_mem_code.2.2.mp
    ((B.transfer (PureDelta0.tagged_mem 2 0 1) (.cons ho (.cons hc .nil))).mp
      (tag_mem_code.2.2.mpr (rfl : U.one = _)))
  subst o
  rw [A.carrier, D.carrier] at hP
  obtain ⟨π, hπ⟩ := B.image h.map
  have eπ : π = D.π := Lists.mapF_iff.mp ((B.transfer Lists.delta_mapF
    (.cons hπ (.cons hP (.cons hp (.cons hκ (.cons hs (.cons ho .nil))))))).mp
      (Lists.mapF_iff.mpr (rfl : A.π = _)))
  exact ⟨eπ ▸ hπ, ho⟩

/-- Corresponding conditions are mapped to corresponding conditions. -/
theorem decoded_of_coding (hp : p ∈ Q.P) (h : Link P K G H p p') :
    Link P K G H (apply A.π p) (apply D.π p') := by
  have hp' := (B.mem_iff h hP).mp hp
  obtain ⟨x, hx⟩ := B.image (A.map_model B.left (B.mem_left hP) hp (B.mem_left h))
  have he := (D.copy.pair_iff hp').mp ((B.mem_iff (B.pair h hx) (B.decoding_of_coding A D hP).1).mp
    ((A.copy.pair_iff hp).mpr rfl))
  exact he.symm ▸ hx

end Bridge

end TopologyByExample.Forcing.PointProduct.Single
