/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Sine
public import TopologyByExample.Slices.Dispersion.SumPoint

/-!
# Counting distinct realized assignments

The bridge theorem has seven fully independent bits and two pairs of
bits with three choices each. Keep only those assignments from the
six-coordinate family that are outside this set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- The pilot coordinates in increasing bit order. -/
structure Signs where
  /-- α₁. -/
  a : Bool
  /-- Baire. -/
  b : Bool
  /-- Countable-dimensional. -/
  z : Bool
  /-- Countable π-weight. -/
  p : Bool
  /-- Finitely generated total homology. -/
  g : Bool
  /-- Has a countable dispersion set. -/
  D : Bool
  /-- Locally arc connected. -/
  l : Bool
  /-- Semilocally contractible. -/
  m : Bool
  /-- Strongly paracompact. -/
  s : Bool
  /-- Subparacompact. -/
  c : Bool
  /-- Torsion-free fundamental groups. -/
  t : Bool
  /-- Trivial first homology. -/
  h : Bool
  /-- Weight at most the continuum. -/
  w : Bool
  /-- Arc connected. -/
  A : Bool
  /-- Fixed-point property. -/
  F : Bool
  /-- Has a cut point. -/
  C : Bool

open LocalHomotopy in
/-- All facts are equivalences, including at the negative coordinates. -/
def Signs.Matches (r : Signs) (X : Type) [TopologicalSpace X] : Prop :=
  (Alpha.Space .one X ↔ r.a) ∧ (BaireSpace X ↔ r.b) ∧
    (CountableDimensionalSpace X ↔ r.z) ∧ (CountablePiWeight X ↔ r.p) ∧
    (FinitelyGeneratedHomologySpace X ↔ r.g) ∧ (HasCountableDispersionSet X ↔ r.D) ∧
    (LocallyArcConnectedSpace X ↔ r.l) ∧ (SemiContractible X ↔ r.m) ∧
    (StronglyParacompactSpace X ↔ r.s) ∧ (SubparacompactSpace X ↔ r.c) ∧
    (TorsionFreeFundamentalGroupSpace X ↔ r.t) ∧ (TrivialFirstHomologySpace X ↔ r.h) ∧
    (WeightAtMostContinuum X ↔ r.w) ∧ (ArcConnectedSpace X ↔ r.A) ∧
    (FixedPointProperty X ↔ r.F) ∧ (HasCutPoint X ↔ r.C)

/-- An ordered pair of truth values with the first implying the second. -/
abbrev OrderedBits := {v : Bool × Bool // v.1 → v.2}

/-- Free coordinates a,b,z,p,w,D,m followed by (c,s) and (F,C). -/
abbrev BridgeIndex :=
  Bool × Bool × Bool × Bool × Bool × Bool × Bool × OrderedBits × OrderedBits

/-- Decode an index for bridges and their disjoint sums. -/
def bridgeSigns : BridgeIndex → Signs
  | (a, b, z, p, w, D, m, k, f) =>
    ⟨a, b, z, p, true, D, false, m, k.val.2, k.val.1,
      true, true, w, false, f.val.1, f.val.2⟩

/-- Keep only the assignments with local arcs or without a cut point.
The coordinate order is b,l,m,c,A,C. -/
abbrev ExtraIndex := {q : Bool × Bool × Bool × Bool × Bool × Bool //
  supported q.1 q.2.1 q.2.2.1 q.2.2.2.1 q.2.2.2.2.1 q.2.2.2.2.2 ∧
  (q.2.1 ∨ ¬q.2.2.2.2.2)}

/-- Decode an additional assignment coming from the first family. -/
def extraSigns (i : ExtraIndex) : Signs :=
  let (b, l, m, c, A, C) := i.val
  ⟨true, b, true, true, true, false, l, m, true, c, true, true, true, A, true, C⟩

/-- The two index sets are kept disjoint. -/
abbrev Index := BridgeIndex ⊕ ExtraIndex

/-- Read all sixteen bits from an index. -/
def signs : Index → Signs := Sum.elim bridgeSigns extraSigns

/-- No assignment is counted twice. -/
theorem signs_injective : Function.Injective signs := by
  have sep (i : BridgeIndex) (j : ExtraIndex) : bridgeSigns i ≠ extraSigns j := by
    obtain ⟨a, b, z, p, w, D, m, k, f⟩ := i
    obtain ⟨⟨b', l, m, c, A, C⟩, _, h⟩ := j
    intro he
    have hl : false = l := congrArg Signs.l he
    have hf : f.val.1 = true := congrArg Signs.F he
    have hc : f.val.2 = C := congrArg Signs.C he
    exact h.elim (fun h' ↦ Bool.false_ne_true (hl.trans h'))
      (fun h' ↦ h' (hc.symm.trans (f.property hf)))
  rintro (i | j) (i' | j') he
  · obtain ⟨a, b, z, p, w, D, m, ⟨⟨c, s⟩, hc⟩, ⟨⟨F, C⟩, hf⟩⟩ := i
    obtain ⟨a', b', z', p', w', D', m', ⟨⟨c', s'⟩, hc'⟩, ⟨⟨F', C'⟩, hf'⟩⟩ := i'
    cases he
    rfl
  · exact (sep i j' he).elim
  · exact (sep i' j he.symm).elim
  · obtain ⟨⟨_, _, _, _, _, _⟩, _⟩ := j
    obtain ⟨⟨_, _, _, _, _, _⟩, _⟩ := j'
    cases he
    rfl

/-- Size of the bridge index set. -/
theorem bridge_card : Fintype.card BridgeIndex = 1152 := by
  have ht : Fintype.card OrderedBits = 3 := by decide
  simp [BridgeIndex, Fintype.card_prod, ht]

/-- Extra signs contributed by the first family. -/
theorem extra_card : Fintype.card ExtraIndex = 21 := by decide

/-- The combined lower bound, counting only distinct assignments. -/
theorem index_card : Fintype.card Index = 1173 := by
  rw [Fintype.card_sum, bridge_card, extra_card]


/-- Construct a bridge, adjoining a disjoint point in the absence of a cut point. -/
theorem bridgeWitness (i : BridgeIndex) :
    ∃ (X : Type) (_ : TopologicalSpace X), (bridgeSigns i).Matches X := by
  obtain ⟨a, b, z, p, w, D, m, ⟨⟨c, s⟩, hc⟩, ⟨⟨F, C⟩, hf⟩⟩ := i
  have h : ∃ (X : Type) (_ : TopologicalSpace X), BridgeRow X a b z p D m s c w F True :=
    flexibleRows hc
  have hrow : ∃ (X : Type) (_ : TopologicalSpace X), BridgeRow X a b z p D m s c w F C := by
    by_cases hC : C = true
    · simpa only [hC, Bool.true_eq] using h
    have hF : F ≠ true := mt hf hC
    obtain ⟨X, t, hx⟩ := h
    exact ⟨X ⊕ Unit, inferInstance, by simpa [hF, hC] using hx.sumPoint⟩
  obtain ⟨X, t, hX⟩ := hrow
  exact ⟨X, t, by simpa [Signs.Matches, bridgeSigns, BridgeRow] using hX⟩

/-- The smaller family contributes full witnesses too. -/
theorem extraWitness (i : ExtraIndex) :
    ∃ (X : Type) (_ : TopologicalSpace X), (extraSigns i).Matches X := by
  obtain ⟨⟨b, l, m, c, A, C⟩, h, _⟩ := i
  obtain ⟨X, t, hX⟩ := realize h
  exact ⟨X, t, by simpa [Signs.Matches, extraSigns] using row_iff.mp hX⟩

/-- Every index denotes a realized row of the pilot. -/
theorem witness (i : Index) :
    ∃ (X : Type) (_ : TopologicalSpace X), (signs i).Matches X := by
  cases i with
  | inl j => exact bridgeWitness j
  | inr j => exact extraWitness j

/-- At least 1173 different sixteen-coordinate assignments are realized. -/
theorem lower_bound :
    ∃ S : Finset Signs, S.card = 1173 ∧
      ∀ r ∈ S, ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  let e : Index ↪ Signs := ⟨signs, signs_injective⟩
  refine ⟨Finset.univ.map e, by rw [Finset.card_map, Finset.card_univ, index_card], ?_⟩
  intro r hr
  obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hr
  exact witness i

end TopologyByExample.Pilot
