/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelGaps.Pieces.Partition
public import TopologyByExample.Theorems.BorelGaps.Pieces.Accumulation

/-!
# Assembling a monochromatic region

Decompose a restriction into the countably many generated pieces
and the fiber over the residue. If the residue has just one colour
on this region, its fiber is a free summand for that colour. Once
this proves generation on one side, take the orthogonal for the other.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X Y Z : Type} {p : X → (ℕ → Bool)} {I : Bool → Set (Set X)}
  {C : Bool → Set (ℕ → Bool)} {V : Set (ℕ → Bool)} {i : Bool}

/-- Successive restrictions are restriction along the composite map. -/
theorem traceAlong_traceAlong (f : Y → X) (g : Z → Y) (J : Set (Set X)) :
    traceAlong g (traceAlong f J) = traceAlong (f ∘ g) J := by
  ext A
  change f '' (g '' A) ∈ J ↔ (f ∘ g) '' A ∈ J
  rw [image_image, Function.comp_def]

variable [Countable X]

/-- Combine the countable partition with a separate label for the residue. -/
theorem residue_labelling (ho : ∀ i, orth (I i) = I (!i)) :
    ∃ k : (ℕ → Bool) → Option ℕ, (∀ z, k z = none ↔ z ∈ residue p I) ∧
      ∀ n, IsOpen {z | k z = some n} ∧ GeneratedOn p I {z | k z = some n} := by
  obtain ⟨U, hu, hd, he⟩ := residue_partition (p := p) ho
  obtain ⟨k, hk, hw⟩ := label_partition hd he
  refine ⟨k, hk, fun n ↦ ?_⟩
  rw [show {z | k z = some n} = U n from Set.ext (hw n)]
  exact ⟨(hu n).1.isOpen, (hu n).2⟩

/-- Every closed region whose residue is contained in a single colour
has both ideals generated on all restrictions there. -/
theorem generatedOn_of_monochrome (ho : ∀ i, orth (I i) = I (!i))
    (he : ∀ i A, A ∈ I i ↔ ∀ z, Acc p A z → z ∈ C i)
    (hv : IsClosed V) (hm : residue p I ∩ V ⊆ C i) : GeneratedOn p I V := by
  obtain ⟨k, hk, hu⟩ := residue_labelling (p := p) ho
  intro Y f hf hfV j
  have : Countable Y := hf.countable
  apply generated_traceAlong_pair (i := i) ho hf _ j
  let g := k ∘ p ∘ f
  refine generated_of_fibers g ?_ (traceAlong_mem_iff_fibers (bipolar_of_mutual ho i)
    (he i) hv hfV hm hk (fun n ↦ (hu n).1))
  intro a
  rw [traceAlong_traceAlong]
  cases a with
  | none =>
    have hs : ∀ y : {y // g y = none}, p ((f ∘ Subtype.val) y) ∈ residue p I ∩ V :=
      fun y ↦ ⟨(hk _).mp y.property, hfV _⟩
    rw [traceAlong_eq_univ_of_closed (he i) ((isClosed_residue p I).inter hv) hm hs]
    exact generated_univ _
  | some n =>
    exact (hu n).2 (f ∘ Subtype.val) (hf.comp Subtype.val_injective)
      (fun y ↦ y.property) i

end TopologyByExample.Alpha.Transversal.Separation
