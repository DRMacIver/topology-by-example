/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.ScottUniversalSequence
public import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.OpenProblems.Resolved.FirstScottEquivalence
import TopologyByExample.Theorems.FirstCountableScottSobriety

/-!
# A restricted counterexample problem equivalent to TBE-OP-6120

The reduction to a sequence is recorded here together with the
consequence of first-countable Scott sobriety that the sequence is
impossible.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace
open TopologyByExample.ScottLowerBounds

namespace TopologyByExample.OpenProblems.Scott6120

/-- A sequence converges to every point, yet each point dominates just
finitely many of its terms. All terms dominate one fixed point whose
principal ideal admits no countable family of open sets detecting its order.
Every finite set of terms has a decreasing sequence of upper bounds, with
no lower bound above even two distinct terms of the original sequence. -/
@[expose] def ConfigurationAt {X : Type} [TopologicalSpace X] (x : X) (p : ℕ → X) : Prop :=
  ¬ ScottIdeals.CountableTests x ∧
    (∀ i, SpecLE x (p i)) ∧ (∀ y, Tendsto p atTop (𝓝 y)) ∧
    (∀ z : X, {i | SpecLE (p i) z}.Finite) ∧
    (∀ i j, i < j → ¬ SpecLE (p i) (p j) ∧ ¬ SpecLE (p j) (p i)) ∧
    ∀ F : Set ℕ, F.Finite → ∃ a : ℕ → X, (∀ k, SpecLE (a (k + 1)) (a k)) ∧
      (∀ i ∈ F, p i ∈ bounds a) ∧
      ∀ i j, i < j → ∀ z ∈ bounds a, SpecLE (p i) z → ¬ SpecLE (p j) z

/-- The space contains a point and sequence as above. -/
@[expose] def Configuration (X : Type) [TopologicalSpace X] : Prop :=
  ∃ x : X, ∃ p : ℕ → X, ConfigurationAt x p

/-- A countable π-base suffices for the construction once the space
is irreducible and has no greatest point. -/
theorem configuration_of_piWeight {X : Type} [TopologicalSpace X] [DSpace X]
    [ScottTopologySpace X] [LocallyCompactSpace X] [IrreducibleSpace X]
    (hpi : CountablePiWeight X) (htop : ¬ ∃ z : X, ∀ y, SpecLE y z) :
    Configuration X := by
  obtain ⟨x, p, hx, hp, hlim, hanti, hab⟩ := universal_obstruction_of_piWeight hpi htop
  refine ⟨x, p, hx, hp, hlim, ?_, hanti, ?_⟩
  · intro z
    obtain ⟨y, hy⟩ := not_forall.mp (fun h ↦ htop ⟨z, h⟩)
    obtain ⟨n, hn⟩ := eventually_atTop.mp ((hlim y).eventually
      (isClosed_closure.isOpen_compl.mem_nhds
        (show y ∈ (closure ({z} : Set X))ᶜ from hy)))
    exact (finite_Iio n).subset fun i hi ↦ lt_of_not_ge fun h ↦ hn i h hi
  · intro F hF
    obtain ⟨n, hn⟩ := hF.bddAbove
    obtain ⟨a, ha, hb, hsep⟩ := hab n
    exact ⟨a, ha, fun i hi ↦ hb i (hn hi), hsep⟩

/-- The original profile exists exactly when this restricted configuration
occurs in a first-countable locally compact Scott dcpo. -/
theorem op6120_iff :
    DomainProfiles.DomainProfile00001000100101000000100 ↔
      ∃ (X : Type) (_ : TopologicalSpace X), DSpace X ∧ ScottTopologySpace X ∧
        FirstCountableTopology X ∧ LocallyCompactSpace X ∧ Configuration X := by
  constructor
  · rintro ⟨X, _, _, _, _, -, _, -, _, -, -, -, -, -, hs⟩
    obtain ⟨A, -, hi, _, hf, hl, hd, ht, htop, -⟩ := separable_counterexample hs
    have : IrreducibleSpace A := Subtype.irreducibleSpace hi
    exact ⟨A, _, hd, ht, hf, hl, configuration_of_piWeight separable_pi htop⟩
  rintro ⟨X, _, _, _, _, _, x, p, -, -, hlim, hfin, -, -⟩
  apply Resolved.FirstScottEquivalence.of_not_sober (X := X)
  intro hs
  have hi : IsIrreducible (univ : Set X) := by
    refine ⟨⟨x, mem_univ _⟩, ?_⟩
    rintro U V hu hv ⟨u, -, hU⟩ ⟨v, -, hV⟩
    obtain ⟨i, hi⟩ := (((hlim u).eventually (hu.mem_nhds hU)).and
      ((hlim v).eventually (hv.mem_nhds hV))).exists
    exact ⟨p i, mem_univ _, hi⟩
  obtain ⟨z, hz⟩ := QuasiSober.sober hi isClosed_univ
  exact infinite_univ ((hfin z).subset fun i _ ↦
    specLE_iff_specializes.mpr (hz.specializes (mem_univ (p i))))

/-- In fact universal convergence already supplies an upper bound for
every term, contradicting the finiteness condition in the configuration. -/
theorem not_configuration {X : Type} [TopologicalSpace X] [DSpace X] [ScottTopologySpace X]
    [FirstCountableTopology X] [LocallyCompactSpace X] : ¬ Configuration X := by
  rintro ⟨_, p, _, _, hlim, hfin, _⟩
  obtain ⟨z, hz⟩ := FirstCountableScott.greatest_of_universal hlim
  exact infinite_univ ((hfin z).subset fun i _ ↦ hz (p i))

end TopologyByExample.OpenProblems.Scott6120
