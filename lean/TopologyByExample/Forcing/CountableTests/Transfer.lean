/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CountableTests.Targets

/-!
# Transport through a reference row

Only coordinates carrying a tag also present at the reference row are
constrained by a pattern. Transport the witnesses in the reverse
direction through that same row to ensure compatibility.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PropertyDCohen

open CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M]
  {D F J R S a i j n p t s u x y : ZFSet.{u}}

/-- Link i to j through the designated reference row a. -/
def Via (S a i j x y : ZFSet.{u}) : Prop :=
  ∃ z, Link S i a x z ∧ Link S a j z y

/-- Composition of the two witness transfers. -/
theorem transfer (h : Twins M D F J R S) (ha : a ∈ J) (hi : i ∈ J) (hj : j ∈ J)
    (hn : n ∈ D) (hu : Hit F i n u) :
    ∃ q, Hit F j n q ∧ Traced (Via S a i j) u q := by
  obtain ⟨v, hv, hv'⟩ := h.transfer i hi a ha _ hn u hu
  obtain ⟨q, hq, hq'⟩ := h.transfer a ha j hj _ hn v hv
  refine ⟨q, hq, fun y m b hy ↦ ?_⟩
  obtain ⟨z, hz, hz'⟩ := hq' _ _ _ hy
  obtain ⟨x, hx, hx'⟩ := hv' _ _ _ hz'
  exact ⟨x, ⟨z, hx, hz⟩, hx'⟩

/-- The inverse composite copies the bits necessary for compatibility. -/
theorem copies_back (hp : Copies (Link S j a) p t) (ht : Copies (Link S a i) t s) :
    Copies (fun y x ↦ Via S a i j x y) p s := by
  rintro y x ⟨z, ⟨m, hm, hx, hz⟩, n, hn, hz', hy⟩ k b h
  exact ht z x ⟨m, hm, hz, hx⟩ k b (hp y z ⟨n, hn, hy, hz'⟩ k b h)

/-- A root coordinate in the image could only have come from itself. -/
theorem fixed (h : Twins M D F J R S) (ha : a ∈ J) (hi : i ∈ J) (hj : j ∈ J)
    (hy : y ∈ R) (hv : Via S a i j x y) : x = y := by
  obtain ⟨z, hx, hz⟩ := hv
  have he := (h.transport _ ha _ hj).left hz (h.fixed _ ha _ hj _ hy)
  subst z
  exact (h.transport _ hi _ ha).left hx (h.fixed _ hi _ ha _ hy)

end TopologyByExample.Forcing.PropertyDCohen
