/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.CodingLink
public import TopologyByExample.Forcing.PointChains.Copies

/-!
# The decoding of a point order commutes with evaluation

The carrier of the coded order determines the listing and the original
order by bounded formulas. Therefore corresponding names are decoded to
corresponding original conditions, even when their two orders were
chosen in different generic extensions.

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
variable (A : Diagram Q) (D : Diagram R) (hP : Link P K G H Q.P R.P)

include B hP

/-- Evaluation carries the listing and the root of the transitive closure
to the listing and the root in the other extension. -/
theorem listing : Link P K G H A.κ D.κ ∧ Link P K G H A.s D.s ∧
    Link P K G H (code A.single.poset) (code D.single.poset) :=
  B.listing_of_coding A.coding D.coding hP

/-- The decoding map itself is carried to the corresponding map. -/
theorem decoding : Link P K G H A.π D.π ∧
    Link P K G H A.single.poset.one D.single.poset.one :=
  B.decoding_of_coding A.coding D.coding hP

/-- Corresponding conditions are mapped to corresponding conditions. -/
theorem decoded (hp : p ∈ Q.P) (h : Link P K G H p p') :
    Link P K G H (apply A.π p) (apply D.π p') :=
  B.decoded_of_coding A.coding D.coding hP hp h

/-- The two tables, ideals and sets of reals are determined by
the largest condition of the original order. -/
theorem parameters : Link P K G H A.τ D.τ ∧ Link P K G H A.φ D.φ ∧ Link P K G H A.J D.J ∧
    Link P K G H (realsIn (M.extend P B.source).carrier) (realsIn (M.extend P B.target).carrier) ∧
    Link P K G H (rlsq (M.extend P B.source).carrier) (rlsq (M.extend P B.target).carrier) := by
  have h := (B.decoding A D hP).2
  rw [eq_mk A.single.poset.one_mem_P, eq_mk D.single.poset.one_mem_P] at h
  obtain ⟨hl, hr⟩ := B.unpair (B.unpair h).2
  obtain ⟨ht, hf⟩ := B.unpair hl
  obtain ⟨hφ, hJ⟩ := B.unpair hf
  obtain ⟨hR, hs⟩ := B.unpair (B.unpair hr).1
  exact ⟨(B.unpair ht).2, hφ, hJ, hR, hs⟩

end Bridge

end TopologyByExample.Forcing.PointProduct.Single
