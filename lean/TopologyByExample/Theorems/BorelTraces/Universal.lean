/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelTraces.Basic
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Order

/-!
# A universal third additive set for each second-countable space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BorelTraces

open Set Topology TopologicalSpace

/-- The Cantor space used for codes. -/
abbrev Cantor := ℕ → Bool

variable (X : Type*) [TopologicalSpace X] [SecondCountableTopology X]

/-- A bit for each basic open set, with two indices for the union and intersection. -/
def entry (i j : ℕ) : Set (Cantor × X) :=
  ⋃ b : countableBasis X,
    {c : Cantor | c (Nat.pair i (Nat.pair j (Encodable.encode b))) = true} ×ˢ b.val

theorem entry_open (i j : ℕ) : IsOpen (entry X i j) := by
  apply isOpen_iUnion
  intro b
  apply IsOpen.prod _ ((isBasis_countableBasis X).isOpen b.property)
  have ho (k : ℕ) : IsOpen {c : Cantor | c k = true} := by
    have hc : Continuous (fun c : Cantor ↦ c k) := continuous_apply k
    exact (isOpen_discrete ({true} : Set Bool)).preimage hc
  exact ho _

/-- A universal countable union of countable intersections of open sets. -/
def universal : Set (Cantor × X) := ⋃ i, ⋂ j, entry X i j

theorem universal_sigmaThree : SigmaThree (universal X) :=
  ⟨_, fun i ↦ IsGδ.iInter_of_isOpen (entry_open X i), rfl⟩

variable {X}

open scoped Classical in
private def code (U : ℕ → ℕ → Set X) : Cantor := fun n ↦
  decide (∃ b : countableBasis X, Encodable.encode b = n.unpair.2.unpair.2 ∧
    b.val ⊆ U n.unpair.1 n.unpair.2.unpair.1)

private theorem code_entry {U : ℕ → ℕ → Set X} (h : ∀ i j, IsOpen (U i j))
    (i j : ℕ) (x : X) : (code U, x) ∈ entry X i j ↔ x ∈ U i j := by
  constructor
  · intro hm
    obtain ⟨b, hb, hx⟩ := mem_iUnion.mp hm
    change code U (Nat.pair i (Nat.pair j (Encodable.encode b))) = true at hb
    simp only [code, Nat.unpair_pair, decide_eq_true_eq] at hb
    obtain ⟨d, hd, hs⟩ := hb
    obtain rfl := Encodable.encode_injective hd
    exact hs hx
  · intro hx
    obtain ⟨V, hv, hV, hs⟩ :=
      (isBasis_countableBasis X).mem_nhds_iff.mp ((h i j).mem_nhds hx)
    refine mem_iUnion.mpr ⟨⟨V, hv⟩, ?_, hV⟩
    change code U (Nat.pair i (Nat.pair j _)) = true
    simp only [code, Nat.unpair_pair, decide_eq_true_eq]
    exact ⟨⟨V, hv⟩, rfl, hs⟩

/-- Every third additive set is a section. -/
theorem SigmaThree.section_exists {A : Set X} (h : SigmaThree A) :
    ∃ c : Cantor, ∀ x : X, (c, x) ∈ universal X ↔ x ∈ A := by
  obtain ⟨V, hV, rfl⟩ := h
  choose U hU e using fun i ↦ (hV i).eq_iInter_nat
  refine ⟨code U, fun x ↦ ?_⟩
  simp only [universal, mem_iUnion, mem_iInter, code_entry hU, e]

/-- Every section has the indicated complexity. -/
theorem section_sigmaThree (c : Cantor) :
    SigmaThree {x : X | (c, x) ∈ universal X} :=
  (universal_sigmaThree X).preimage (continuous_const.prodMk continuous_id)

end TopologyByExample.BorelTraces
