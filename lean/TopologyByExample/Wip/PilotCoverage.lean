/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.PilotAlgebra

/-!
# Counting the extended construction families

The torsion-free sums reuse the bridge parameter space with a different meaning
for its last pair of bits. Sums with a projective plane have a separate index
since neither dispersion nor trivial first homology can hold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Pilot

/-- The last two bits now stand for finite generation and *nontrivial* first homology.
The implication excludes exactly the pair of signs already provided by bridges. -/
def freeSigns : BridgeIndex → Signs
  | (a, b, z, p, w, d, k, f) =>
    algebraSigns a b z p f.val.1 d.val.1 d.val.2 k.val.2 k.val.1 true (!f.val.2) w

/-- A circle, discrete naturals, or their sum. -/
theorem freeWitness (i : BridgeIndex) :
    ∃ (X : Type) (_ : TopologicalSpace X), (freeSigns i).Matches X := by
  obtain ⟨a, b, z, p, w, ⟨⟨D, m⟩, hd⟩, ⟨⟨c, s⟩, hc⟩, ⟨⟨g, h⟩, hf⟩⟩ := i
  cases g <;> cases h
  · exact algebraRows (D' := True) hd hc (by simpa using natSummand) fun _ ↦ trivial
  · exact algebraRows (D' := True) hd hc (by simpa using natSummand.add circleSummand)
      fun _ ↦ trivial
  · exact (Bool.false_ne_true (hf rfl)).elim
  · exact algebraRows (D' := True) hd hc (by simpa using circleSummand) fun _ ↦ trivial

/-- Free parameters a,b,z,p,w,m,g and the ordered pair (c,s). -/
abbrev ProjectiveIndex := Bool × Bool × Bool × Bool × Bool × Bool × Bool × OrderedBits

/-- Attach a projective plane and optionally add countably many points. -/
def projectiveSigns : ProjectiveIndex → Signs
  | (a, b, z, p, w, m, g, k) => algebraSigns a b z p g false m k.val.2 k.val.1 false false w

/-- The projective plane gives torsion, and discrete naturals control finite generation. -/
theorem projectiveWitness (i : ProjectiveIndex) :
    ∃ (X : Type) (_ : TopologicalSpace X), (projectiveSigns i).Matches X := by
  obtain ⟨a, b, z, p, w, m, g, ⟨⟨c, s⟩, hc⟩⟩ := i
  cases g
  · exact algebraRows (D' := False) (by simp) hc (by simpa using projectiveSummand.add natSummand)
      (by simp)
  · exact algebraRows (D' := False) (by simp) hc (by simpa using projectiveSummand) (by simp)

/-- The union of the three disjoint parameter spaces. -/
abbrev FullIndex := Index ⊕ BridgeIndex ⊕ ProjectiveIndex

/-- Read a pilot row from any of the families. -/
def fullSigns : FullIndex → Signs := Sum.elim signs (Sum.elim freeSigns projectiveSigns)

/-- All the assignments represented in this union are realized. -/
theorem fullWitness (i : FullIndex) :
    ∃ (X : Type) (_ : TopologicalSpace X), (fullSigns i).Matches X := by
  rcases i with i | i | i
  · exact witness i
  · exact freeWitness i
  · exact projectiveWitness i

/-- Use the disjoint union instance for the first two families. -/
local instance : Fintype Index := inferInstanceAs (Fintype (BridgeIndex ⊕ ExtraIndex))

/-- The number of different construction indices. -/
theorem full_card : Fintype.card FullIndex = 2133 := by
  have ht : Fintype.card OrderedBits = 3 := by decide
  rw [Fintype.card_sum, index_card, Fintype.card_sum, bridge_card]
  simp [ProjectiveIndex, Fintype.card_prod, ht]

/-- The three families are distinguished by torsion, finite generation and first homology.
Within each, all parameters can be recovered from the signs. -/
theorem fullSigns_injective : Function.Injective fullSigns := by
  have old (i : Index) : (signs i).g = true ∧ (signs i).t = true ∧ (signs i).h = true := by
    cases i <;> exact ⟨rfl, rfl, rfl⟩
  have sep (i : Index) (j : BridgeIndex) : signs i ≠ freeSigns j := by
    obtain ⟨a, b, z, p, w, d, k, f⟩ := j
    intro he
    have hg : f.val.1 = true := (congrArg Signs.g he.symm).trans (old i).1
    have hh : (!f.val.2) = true := (congrArg Signs.h he.symm).trans (old i).2.2
    simp [f.property hg] at hh
  have torsion (i : Index) (j : ProjectiveIndex) : signs i ≠ projectiveSigns j :=
    fun he ↦ Bool.false_ne_true ((congrArg Signs.t he.symm).trans (old i).2.1)
  have torsion' (i : BridgeIndex) (j : ProjectiveIndex) : freeSigns i ≠ projectiveSigns j :=
    fun he ↦ Bool.false_ne_true (congrArg Signs.t he.symm)
  rintro (i | j | k) (i' | j' | k') he
  · exact congrArg Sum.inl (signs_injective he)
  · exact (sep i j' he).elim
  · exact (torsion i k' he).elim
  · exact (sep i' j he.symm).elim
  · obtain ⟨a, b, z, p, w, ⟨⟨D, m⟩, hd⟩, ⟨⟨c, s⟩, hc⟩, ⟨⟨g, h⟩, hf⟩⟩ := j
    obtain ⟨a', b', z', p', w', ⟨⟨D', m'⟩, hd'⟩, ⟨⟨c', s'⟩, hc'⟩, ⟨⟨g', h'⟩, hf'⟩⟩ := j'
    have eq : h = h' := by
      simpa using congrArg Bool.not (show (!h) = (!h') from congrArg Signs.h he)
    subst h'
    cases he
    rfl
  · exact (torsion' j k' he).elim
  · exact (torsion i' k he.symm).elim
  · exact (torsion' j' k he.symm).elim
  · obtain ⟨_, _, _, _, _, _, _, ⟨⟨_, _⟩, _⟩⟩ := k
    obtain ⟨_, _, _, _, _, _, _, ⟨⟨_, _⟩, _⟩⟩ := k'
    cases he
    rfl

/-- At least 2133 distinct assignments of all sixteen pilot properties have a witness. -/
theorem coverage :
    ∃ S : Finset Signs, S.card = 2133 ∧
      ∀ r ∈ S, ∃ (X : Type) (_ : TopologicalSpace X), r.Matches X := by
  let e : FullIndex ↪ Signs := ⟨fullSigns, fullSigns_injective⟩
  refine ⟨Finset.univ.map e, by rw [Finset.card_map, Finset.card_univ, full_card], ?_⟩
  intro r hr
  obtain ⟨i, _, rfl⟩ := Finset.mem_map.mp hr
  exact fullWitness i

end TopologyByExample.Pilot
