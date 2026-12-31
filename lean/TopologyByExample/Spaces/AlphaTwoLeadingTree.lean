/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaTwoLeadingLabels
public import TopologyByExample.Spaces.AlphaTwoTree
import TopologyByExample.Spaces.AlphaRoot

/-!
# A countable homogeneous Ramsey space without the second α-property

Use the nonempty increasing words as labels of the coordinates of the
group. Every dense subset contains a copy of the original tree and so
fails the second α-property. Bisequentiality gives the third property.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.Alpha.LeadingTree

/-- The empty word. -/
def root : Tree.Point := (∅ : Finset ℕ)

/-- Enumerate the words different from the empty word. -/
def code : ℕ ≃ {x : Tree.Point // x ≠ root} := by
  let f (n : ℕ) : {x : Tree.Point // x ≠ root} :=
    ⟨({n} : Finset ℕ), (Finset.singleton_nonempty n).ne_empty⟩
  have : Infinite {x : Tree.Point // x ≠ root} := Infinite.of_injective f
    (fun i j he ↦ Finset.singleton_inj.mp (congrArg Subtype.val he))
  exact (nonempty_equiv_of_countable (α := ℕ) (β := {x : Tree.Point // x ≠ root})).some

/-- The countable free abelian group labelled by nonempty words. -/
abbrev Carrier := Leading.Group code

/-- Addition is jointly continuous, so this is a paratopological group. -/
theorem addition : Continuous (fun p : Carrier × Carrier ↦ p.1 + p.2) := continuous_add

/-- Translation gives homogeneity. -/
theorem homogeneous : HomogeneousSpace Carrier := Leading.homogeneous code

/-- The topology separates points. -/
theorem t1 : T1Space Carrier := by
  have := Tree.separation.1
  infer_instance

/-- The permitted labels give a base of clopen sets. -/
theorem zero_dimensional : ZeroDimensionalSpace Carrier := by
  have := Tree.separation.1
  infer_instance

/-- The label map transfers bisequentiality from the tree. -/
theorem bisequential : Bisequential Carrier := Leading.bisequential Tree.bisequential code

/-- The group is Fréchet–Urysohn. -/
theorem frechet : FrechetUrysohnSpace Carrier := bisequential.frechet

/-- The group has the iterated-limit Ramsey property. -/
theorem ramsey : Ramsey Carrier := bisequential.ramsey

/-- Infinitely many rows can be met in infinite sets. -/
theorem alpha_three : Space .three Carrier := ramsey.three

/-- The nonempty words are isolated. -/
theorem isolated (d : Tree.Point) (h : d ≠ root) : IsOpen {d} :=
  fun he ↦ (h (mem_singleton_iff.mp he).symm).elim

/-- Every dense subset still has the third α-property and fails the second. -/
theorem dense_profile {D : Set Carrier} (hd : Dense D) :
    Space .three D ∧ ¬Space .two D := by
  have := Tree.separation.1
  obtain ⟨f, hf⟩ := Leading.dense_embedding isolated hd
  have := alpha_three
  exact ⟨of_embedding IsEmbedding.subtypeVal, fun h ↦ Tree.negative (of_embedding hf)⟩

/-- A copy of the tree witnesses failure of the second α-property. -/
theorem not_alpha_two : ¬Space .two Carrier :=
  fun _ ↦ (dense_profile (dense_univ : Dense (univ : Set Carrier))).2
    (of_embedding IsEmbedding.subtypeVal)

/-- The failure of the second α-property rules out first countability. -/
theorem not_first_countable : ¬FirstCountableTopology Carrier :=
  fun _ ↦ not_alpha_two (one_two firstCountable)

end TopologyByExample.Alpha.LeadingTree
