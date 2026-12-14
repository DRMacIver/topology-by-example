/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp6664.Consequences
public import TopologyByExample.Spaces.BiconnectedGroups.DiscreteMark
public import TopologyByExample.Spaces.BiconnectedGroups.Tight
public import TopologyByExample.Spaces.BiconnectedGroups.Extension

/-!
# A biconnected Hausdorff abelian group of cardinality continuum

Choose a countable seed with monochromatic traces on parabolas and extend its
rational span to meet all cuts. The resulting subgroup is dense and separable
in a product of continuum many planes. Two families of extra generators witness
uncountable tightness and the presence of a closed discrete set of cardinality
continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem cover_seed (d : ℕ → Coordinate → ℝ × ℝ) :
    ∃ u : Coordinate → Coordinate → ℝ × ℝ, ∀ x ∈ Submodule.span ℚ (range d), x ∈ range u := by
  have hcard : #(Submodule.span ℚ (range d)) ≤ #Coordinate := by
    rw [cardinal_coordinate, ← Finsupp.range_linearCombination]
    change #(range (Finsupp.linearCombination ℚ d)) ≤ 𝔠
    refine mk_range_le.trans ?_
    rw [mk_finsupp_lift_of_infinite, lift_id, lift_id, mk_nat]
    exact max_le aleph0_lt_continuum.le (mk_le_aleph0.trans aleph0_lt_continuum.le)
  obtain ⟨e⟩ := hcard
  refine ⟨fun i ↦ (invFun e i).val, fun x hx ↦ ⟨e ⟨x, hx⟩, ?_⟩⟩
  exact congrArg Subtype.val (leftInverse_invFun e.injective ⟨x, hx⟩)

/-- The subgroup and its basic properties. -/
theorem group_exists : ∃ G : Space (ℝ × ℝ), BiconnectedSpace G ∧ #G = 𝔠 ∧
    Dense (G : Set (Coordinate → ℝ × ℝ)) ∧ SeparableSpace G ∧ ¬CountablyTightSpace G ∧
    (∃ d m, Trace parabola d G ∧ WallDense parabola d m ∧
      range d ⊆ (G : Set (Coordinate → ℝ × ℝ))) ∧
    ∃ p : ℝ → G, Injective p ∧ IsClosed (range p) ∧ DiscreteTopology (range p) := by
  obtain ⟨d, m, hd, ht, hw⟩ := parabola_seed_exists
  have h : Supply parabola d := ⟨parabola_free, parabola_cut d m hd hw⟩
  obtain ⟨u, hu⟩ := cover_seed d
  let A := ℝ ⊕ (Finset Coordinate × ℕ × ℝ)
  let U : A → Coordinate → Set (ℝ × ℝ) := Sum.elim (fun _ ↦ discreteOpen u) tightOpen
  have ho : ∀ b i, IsOpen (U b i) := by
    rintro (a|a) i
    · exact discreteOpen_open u i
    exact tightOpen_open a i
  have hn : ∀ b i, (U b i).Nonempty := by
    rintro (a|a) i
    · exact discreteOpen_nonempty u i
    exact tightOpen_nonempty a i
  have hA : #A ≤ 𝔠 := by
    have : Infinite Coordinate := by
      rw [← aleph0_le_mk_iff, cardinal_coordinate]
      exact aleph0_lt_continuum.le
    unfold A
    rw [mk_sum, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_prod, lift_id, lift_id,
      mk_finset_of_infinite, cardinal_coordinate, mk_real, mk_nat, aleph0_mul_continuum,
      continuum_mul_self, continuum_add_self]
  obtain ⟨G, hb, hc, hs, htG, hg, s, p, hph, hp⟩ :=
    h.exists_group hd continuous_parabola parabola_sign plane_separates ht hA U ho hn
  let s₁ : ℝ ↪ Stage := ⟨fun r ↦ s (Sum.inl r), fun _ _ he ↦ Sum.inl.inj (s.injective he)⟩
  let s₂ : (Finset Coordinate × ℕ × ℝ) ↪ Stage :=
    ⟨fun a ↦ s (Sum.inr a), fun _ _ he ↦ Sum.inr.inj (s.injective he)⟩
  let v (r : ℝ) : G := p (Sum.inl r)
  have hdis := marker_closed_discrete G s₁ v u (fun r ↦ hp (Sum.inl r))
    (fun r ↦ hph (Sum.inl r)) (fun x ↦ (hg x).imp_left (hu x.val))
  have htight := marker_not_countablyTight G s₂ (fun a ↦ p (Sum.inr a)) (fun a ↦ hp (Sum.inr a))
  exact ⟨G, hb, hc, (show Dense (range d) from hd).mono hs, subgroup_separable G hd hs,
    htight, ⟨d, m, htG, hw, hs⟩, v, hdis⟩

/-- The chosen rational subspace of the product of planes. -/
def exampleGroup : Space (ℝ × ℝ) := group_exists.choose

/-- The underlying topological group. -/
abbrev Example := ↥exampleGroup

instance : BiconnectedSpace Example := group_exists.choose_spec.1
instance : SeparableSpace Example := group_exists.choose_spec.2.2.2.1
instance : AdmitsTopologicalGroupStructure Example :=
  PolishSpaces.admitsTopologicalGroupStructure_of_addGroup

/-- The group has cardinality exactly the continuum. -/
theorem cardinal_example : #Example = 𝔠 := group_exists.choose_spec.2.1

/-- The group is dense in the full product. -/
theorem dense_example : Dense (exampleGroup : Set (Coordinate → ℝ × ℝ)) :=
  group_exists.choose_spec.2.2.1

/-- The group has uncountable tightness. -/
theorem not_countablyTight_example : ¬CountablyTightSpace Example :=
  group_exists.choose_spec.2.2.2.2.1

/-- A closed discrete subset of cardinality continuum. -/
theorem closed_discrete_example :
    ∃ p : ℝ → Example, Injective p ∧ IsClosed (range p) ∧ DiscreteTopology (range p) :=
  group_exists.choose_spec.2.2.2.2.2.2

/-- In each coordinate the entire trace is contained in the countable seed. -/
theorem trace_example :
    ∃ d m, Trace parabola d exampleGroup ∧ WallDense parabola d m ∧
      range d ⊆ (exampleGroup : Set (Coordinate → ℝ × ℝ)) :=
  group_exists.choose_spec.2.2.2.2.2.1

/-- The group is not first countable. -/
theorem not_firstCountable_example : ¬FirstCountableTopology Example :=
  subgroup_not_firstCountable exampleGroup dense_example

/-- The group is not pseudocompact. -/
theorem not_pseudocompact_example : ¬PseudocompactSpace Example :=
  subgroup_not_pseudocompact exampleGroup dense_example

/-- The group contains a nontrivial convergent sequence. -/
theorem convergent_example : HasNontrivialConvergentSequence Example :=
  subgroup_convergent exampleGroup dense_example

end TopologyByExample.BiconnectedGroups
