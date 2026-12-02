/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosBlockHistory
public import TopologyByExample.Spaces.NyikosSuccessor

/-!
# Fixed separation records through the ordinal history

A bookkeeping record names one actual subset of the final carrier and its
first-coordinate bound. Its topological validity is checked in successive
stages by restriction. Thus passage to an open union retains the same set,
including the exact finite-height closedness requirement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

/-- A fixed bounded subset of the original carrier, with its closedness height. -/
structure Record where
  /-- The same point set is used at every subsequent stage. -/
  carrier : Set Point
  /-- A strict bound for its physical first coordinates. -/
  bound : OmegaOne
  support : ∀ x ∈ carrier, (physicalEquiv x).1 < bound
  /-- `none` requires global closedness, while `some k` requires a closed trace below `k`. -/
  cut : Option ℕ

namespace Record

/-- The topological invariant of a record in a space mapped into the original carrier. -/
structure Valid (r : Record) {X : Type*} [TopologicalSpace X] (f : X → Point) : Prop where
  isOpen : IsOpen (f ⁻¹' r.carrier)
  closed : match r.cut with
    | none => IsClosed (f ⁻¹' r.carrier)
    | some k => IsOpen {x | (f x).2.2 < k ∧ f x ∉ r.carrier}

/-- Restricting a valid record along a continuous map preserves validity. -/
theorem Valid.preimage {r : Record} {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : Y → Point} (h : r.Valid f) {g : X → Y} (hg : Continuous g) : r.Valid (f ∘ g) := by
  constructor
  · exact h.isOpen.preimage hg
  · cases hc : r.cut with
    | none =>
      have hF : IsClosed (f ⁻¹' r.carrier) := by simpa only [hc] using h.closed
      exact hF.preimage hg
    | some k =>
      have hF : IsOpen {x | (f x).2.2 < k ∧ f x ∉ r.carrier} := by
        simpa only [hc] using h.closed
      exact hF.preimage hg

/-- Validity at all sufficiently late completed stages gives validity before the next block. -/
theorem valid_history {a : OmegaOne} (H : History a) (r : Record) (b : Iio a)
    (h : ∀ c : Iio a, b ≤ c → r.Valid (fun x : H.Stage c ↦ x.val)) :
    r.Valid (fun x : H.Space ↦ x.val) := by
  constructor
  · exact H.isOpen_of_eventually_isOpen b (fun c hc ↦ (h c hc).isOpen)
  · cases hc : r.cut with
    | none =>
      apply H.isClosed_of_eventually_isClosed b
      intro c hbc
      change IsClosed ((fun x : H.Stage c ↦ x.val) ⁻¹' r.carrier)
      simpa only [hc] using (h c hbc).closed
    | some k =>
      apply H.isOpen_of_eventually_isOpen b
      intro c hbc
      change IsOpen {x : H.Stage c | x.val.2.2 < k ∧ x.val ∉ r.carrier}
      simpa only [hc] using (h c hbc).closed

/-- The actual original-carrier point corresponding to an initial-strip point. -/
def physicalPoint {a : OmegaOne} (x : InitialStrip a) : Point := physicalEquiv.symm x.val

/-- Converting a bounded valid original record to the successor selection interface. -/
def toSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : Record) (hr : r.bound < a) (hvalid : r.Valid (physicalPoint (a := a))) :
    SeparationSet a where
  carrier := physicalPoint ⁻¹' r.carrier
  bound := r.bound
  below := hr
  support x hx := by
    have h := r.support (physicalPoint x) hx
    simpa only [physicalPoint, physicalEquiv.apply_symm_apply] using h
  cut := r.cut
  isOpen := hvalid.isOpen
  closed := by
    cases hc : r.cut with
    | none => simpa only [hc] using hvalid.closed
    | some k =>
      have hheight (x : InitialStrip a) : (physicalPoint x).2.2 = x.val.2 :=
        congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
      simpa only [hc, hheight, mem_preimage] using hvalid.closed

/-- A newly selected separation set becomes a fixed subset of the original carrier. -/
def ofSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) : Record where
  carrier := physicalEquiv ⁻¹' (Subtype.val '' r.carrier)
  bound := r.bound
  support := by
    rintro x ⟨y, hy, he⟩
    rw [← he]
    exact r.support y hy
  cut := r.cut

/-- The fixed record restricts back to the exact newly selected separation set. -/
theorem ofSeparationSet_preimage {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) : physicalPoint ⁻¹' (ofSeparationSet r).carrier = r.carrier := by
  ext x
  change physicalEquiv (physicalEquiv.symm x.val) ∈ Subtype.val '' r.carrier ↔ _
  rw [physicalEquiv.apply_symm_apply]
  exact Subtype.val_injective.mem_set_image

/-- A newly selected separation set has the required original-carrier validity. -/
theorem valid_ofSeparationSet {a : OmegaOne} [TopologicalSpace (InitialStrip a)]
    (r : SeparationSet a) : (ofSeparationSet r).Valid (physicalPoint (a := a)) := by
  constructor
  · rw [ofSeparationSet_preimage]
    exact r.isOpen
  · have hheight (x : InitialStrip a) : (physicalPoint x).2.2 = x.val.2 :=
      congrArg Prod.snd (physicalEquiv.apply_symm_apply x.val)
    have hcar (x : InitialStrip a) :
        physicalPoint x ∈ (ofSeparationSet r).carrier ↔ x ∈ r.carrier := by
      change x ∈ physicalPoint ⁻¹' (ofSeparationSet r).carrier ↔ _
      rw [ofSeparationSet_preimage]
    change match r.cut with
      | none => IsClosed ((physicalPoint (a := a)) ⁻¹' (ofSeparationSet r).carrier)
      | some k => IsOpen {x : InitialStrip a | (physicalPoint x).2.2 < k ∧
          physicalPoint x ∉ (ofSeparationSet r).carrier}
    cases hc : r.cut with
    | none =>
      rw [ofSeparationSet_preimage]
      simpa only [hc] using r.closed
    | some k =>
      simp_rw [hheight, hcar]
      simpa only [hc] using r.closed

end Record

end TopologyByExample.NyikosDowker
