/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Compression

/-!
# Putting almost disjoint families over the same Cantor labels

A labelled family has one trace for each binary sequence. Every isolated
point also has a label, and along each trace the labels converge to its
index. Reindexing an arbitrary family with bijective limit labels gives
such a family without changing its Ψ-space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open PsiPartitions

/-- A family whose infinitely many isolated points along each trace
have labels converging to the index of the trace. -/
structure Labelled where
  /-- One trace for each Cantor label. -/
  data : Data Bits
  /-- The labels of the isolated points. -/
  label : ℕ → Bits
  /-- Convergence on each trace. -/
  limit : ∀ x U, IsOpen U → x ∈ U → (data.trace x \ label ⁻¹' U).Finite

namespace Labelled

/-- The compactum associated with a labelled family. -/
abbrev compactum (A : Labelled) := OnePoint A.data.Space

/-- The Ψ-space of a labelled family admits a continuous injection
into the square of Cantor space. -/
theorem injection (A : Labelled) :
    ∃ g : A.data.Space → Bits × Bits, Continuous g ∧ Injective g :=
  A.data.continuous_injection_of_labels (u := A.label) injective_id A.limit

/-- The common topological properties of compactified labelled families. -/
theorem profile (A : Labelled) :
    let X := A.compactum
    CompactSpace X ∧ T2Space X ∧ SeparableSpace X ∧ HereditarilyRealcompactSpace X ∧
      cbDerivedSetIter 3 (univ : Set X) = ∅ ∧ StronglyFrechetUrysohn X ∧ Space .three X :=
  profile_of_injection _ A.injection

variable {I : Type} {u : ℕ → Bits} {v : I → Bits}

/-- Convergence to distinct limits already ensures almost disjointness. -/
def dataOfLimits (t : I → Set ℕ) (hi : ∀ i, (t i).Infinite) (hv : Injective v)
    (hu : ∀ i U, IsOpen U → v i ∈ U → (t i \ u ⁻¹' U).Finite) : Data I where
  trace := t
  infinite := hi
  finite a b hab := by
    obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation (hv.ne hab)
    refine ((hu a U hU hx).union (hu b V hV hy)).subset ?_
    intro p hp
    by_cases h : u p ∈ U
    · exact .inr ⟨hp.2, fun h' ↦ disjoint_left.mp hd h h'⟩
    exact .inl ⟨hp.1, h⟩

/-- Reindex a family by its bijective limit labels, preserving its
underlying almost disjoint family and hence its entire Ψ-space. -/
theorem reindex (A : Data I) (hv : Bijective v)
    (hu : ∀ i U, IsOpen U → v i ∈ U → (A.trace i \ u ⁻¹' U).Finite) :
    ∃ B : Labelled, range B.data.trace = range A.trace := by
  let e := (Equiv.ofBijective v hv).symm
  have hl (x : Bits) (U : Set Bits) (ho : IsOpen U) (hx : x ∈ U) :
      (A.trace (e x) \ u ⁻¹' U).Finite := by
    apply hu _ _ ho
    rwa [show v (e x) = x from e.symm_apply_apply x]
  refine ⟨⟨dataOfLimits (A.trace ∘ e) (fun _ ↦ A.infinite _) injective_id hl, u, hl⟩, ?_⟩
  change range (A.trace ∘ e) = _
  rw [range_comp, e.surjective.range_eq, image_univ]

/-- All five α-properties are preserved by reindexing. -/
theorem space_iff {A : Data I} {B : Labelled} (h : range B.data.trace = range A.trace)
    {k : Kind} : Space k B.compactum ↔ Space k (OnePoint A.Space) := by
  unfold compactum Data.Space
  rw [h]

end Labelled

end TopologyByExample.Alpha
