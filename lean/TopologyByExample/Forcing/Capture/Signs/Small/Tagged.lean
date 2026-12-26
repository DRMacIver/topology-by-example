/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Represent

/-!
# Labels for constant and moving germs

A constant germ keeps its value. A moving germ receives a variable
with the current tag, coded by the vertex for its first array and
the chosen parameter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

namespace Germ

open CaptureVertices Partition

variable {A E P U r w c f g h x y z t v k a d η : ZFSet.{u}}

/-- The fresh variable attached to a presentation at a given tag. -/
def variableAt (k r w g y : ZFSet.{u}) :=
  ZFSet.pair k (ZFSet.pair (apply w (apply r g)) y)

/-- A germ has a fresh label, with the indicated first presentation. -/
def Fresh (S A E r w c k f x z : ZFSet.{u}) :=
  ∃ g ∈ A, ∃ y ∈ S, Represents S A E r c f x g y ∧ z = variableAt k r w g y

/-- The label of a germ, retaining all constants. -/
def Tagged (S A E P r w c k f x z : ZFSet.{u}) :=
  fixed P f x z ∨ (¬ ∃ y ∈ S, fixed P f x y) ∧ Fresh S A E r w c k f x z

/-- All possible fresh labels have the indicated tag. -/
def HasTag (k z : ZFSet.{u}) : Prop := ∃ v, z = ZFSet.pair k v

/-- A fresh label has the current tag. -/
theorem Fresh.hasTag (p : Fresh S A E r w c k f x z) : HasTag k z := by
  obtain ⟨_, -, _, -, -, rfl⟩ := p
  exact ⟨_, rfl⟩

namespace Catalogue

variable (C : Catalogue V S X B A E P r w c)

include C

/-- Every germ has a label, unique even without any restriction on the input tag. -/
theorem tagged (F : Frame V S X B) (hk : k ∈ S) (hf : f ∈ A) (hx : x ∈ S) :
    ∃! z, z ∈ S ∧ Tagged S A E P r w c k f x z := by
  by_cases hp : ∃ y ∈ S, fixed P f x y
  · obtain ⟨y, hy, hh⟩ := hp
    refine ⟨_, ⟨hy, .inl hh⟩, ?_⟩
    rintro z ⟨hz, he | h⟩
    · exact C.unique hf hx hz hy he hh
    exact (h.1 ⟨_, hy, hh⟩).elim
  obtain ⟨g, y, h⟩ := C.represents F.alg hf hx
  have hy := h.param C F.alg
  have hv := F.vertex (C.vertex h.1)
  refine ⟨_, ⟨F.alg.pair hk (F.alg.pair hv hy), .inr ⟨hp, g, h.1, y, hy, h, rfl⟩⟩, ?_⟩
  rintro z ⟨hz, he | ⟨-, g', -, y', -, h', rfl⟩⟩
  · exact (hp ⟨_, hz, he⟩).elim
  obtain ⟨rfl, rfl⟩ := C.unique_repr F.alg hf hx h h'
  rfl

/-- Equal germs receive the same label. -/
theorem same_tagged (a : Algebra S B) (hf : f ∈ A) (hg : g ∈ A) (hx : x ∈ S)
    (hy : y ∈ S) (hz : z ∈ S) (he : same E f g x y) (p : Tagged S A E P r w c k f x z) :
    Tagged S A E P r w c k g y z := by
  rcases p with hp | ⟨hp, d, hd, v, hv, hh, rfl⟩
  · exact .inl (C.stable hf hg hx hy hz he hp)
  refine .inr ⟨?_, d, hd, v, hv, C.change a hf hg hx hy hh he, rfl⟩
  rintro ⟨u, hu, hc⟩
  exact hp ⟨_, hu, C.stable hg hf hy hx hu (C.symm hf hg hx hy he) hc⟩

/-- If the current tag is absent from both inputs, labels distinguish germs. -/
theorem same_of_tagged (hf : f ∈ A) (hg : g ∈ A) (hx : x ∈ S) (hy : y ∈ S) (hz : z ∈ S)
    (nf : fixed P f x z → ¬ HasTag k z) (ng : fixed P g y z → ¬ HasTag k z)
    (p : Tagged S A E P r w c k f x z) (q : Tagged S A E P r w c k g y z) :
    same E f g x y := by
  rcases p with hp | ⟨-, hp⟩ <;> rcases q with hq | ⟨-, hq⟩
  · exact C.agrees hf hg hx hy hz hp hq
  · exact (nf hp hq.hasTag).elim
  · exact (ng hq hp.hasTag).elim
  obtain ⟨f', hf', x', hx', hp, rfl⟩ := hp
  obtain ⟨g', hg', y', hy', hq, he⟩ := hq
  obtain ⟨h, rfl⟩ := ZFSet.pair_inj.mp (ZFSet.pair_inj.mp he).2
  obtain rfl := C.injective hf' hg' h
  exact C.trans hf hf' hg hx hx' hy hp.2.2.1 (C.symm hg hf' hy hx' hq.2.2.1)

end Catalogue

end Germ

end TopologyByExample.Forcing.CaptureSmall
