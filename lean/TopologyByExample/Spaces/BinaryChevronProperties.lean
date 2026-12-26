/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Spaces.BinaryChevronBranches
public import TopologyByExample.Spaces.BinaryChevronCompact
import Mathlib.Data.Set.Finite.Lattice

/-!
# Neighbourhoods on full binary trees

Countably many coordinates give first countability in both topologies.
In the ordinary chevron topology the defined coordinates give a well-ordered
local base, so one gets radiality even for uncountable index sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BinaryChevron

universe u
variable {I : Type u} [LinearOrder I] {whole : Bool}

/-- The initial segment on which the point is defined. -/
def domain (x : Tree I whole) : Set I := {i | x.val i ≠ none}

/-- The defining basic neighbourhoods form a local base. -/
theorem nhds_basis (x : Tree I whole) :
    (𝓝 x).HasBasis (fun F : Finset I ↦ ∀ i ∈ F, x.val i ≠ none) (basic x) := by
  rw [hasBasis_iff]
  intro V
  constructor
  · intro hv
    obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
    obtain ⟨F, hF, hf⟩ := ho x hx
    exact ⟨F, hF, hf.trans hu⟩
  · rintro ⟨F, hF, hs⟩
    exact mem_of_superset ((isOpen_basic x hF).mem_nhds (mem_basic x F)) hs

/-- Nodes of finite length are isolated in both topologies. -/
theorem isolated_of_finite (x : Tree I whole) (hx : (domain x).Finite) :
    IsOpen ({x} : Set (Tree I whole)) := by
  rintro _ rfl
  refine ⟨hx.toFinset, fun i hi ↦ hx.mem_toFinset.mp hi, fun y hy ↦ hy.2 ?_⟩
  exact fun i hi ↦ hy.1 i (hx.mem_toFinset.mpr hi) i (Or.inl rfl)

/-- In the ordinary topology a node with a last bit is isolated. -/
theorem isolated_of_last (x : Tree I whole) (h : whole = true) {i : I}
    (hi : IsGreatest (domain x) i) : IsOpen ({x} : Set (Tree I whole)) := by
  rintro _ rfl
  refine ⟨{i}, fun j hj ↦ Finset.mem_singleton.mp hj ▸ hi.1, fun y hy ↦ hy.2 ?_⟩
  exact fun j hj ↦ hy.1 i (Finset.mem_singleton_self i) j (Or.inr ⟨h, hi.2 hj⟩)

/-- The empty string provides an isolated point. -/
instance : HasIsolatedPoint (Tree I whole) where
  exists_isOpen_singleton := by
    let x : Tree I whole := ⟨fun _ ↦ none, fun _ _ _ h ↦ (h rfl).elim⟩
    exact ⟨x, isolated_of_finite x ((finite_empty : (∅ : Set I).Finite).subset
      fun _ hi ↦ (hi rfl).elim)⟩

/-- There are only countably many finite sets of tests over a countable order. -/
instance [Countable I] : FirstCountableTopology (Tree I whole) where
  nhds_generated_countable x := (nhds_basis x).isCountablyGenerated

variable [WellFoundedLT I]

/-- Hausdorff separation for the full prefix tests. -/
theorem t2Space (h : whole = true) : T2Space (Tree I whole) := by
  subst whole
  infer_instance

/-- Fixing successively longer prefixes gives a well-ordered net to any closure point. -/
theorem radial (h : whole = true) : RadialSpace (Tree I whole) := by
  subst whole
  apply RadialSpace.of_net.{u, u}
  intro A x hx
  by_cases hd : (domain x).Nonempty
  · have : Nonempty (domain x) := hd.to_subtype
    have step (i : domain x) : ∃ y, y ∈ A ∧ y ∈ basic x {i.val} := by
      have hF : ∀ j ∈ ({i.val} : Finset I), x.val j ≠ none :=
        fun j hj ↦ Finset.mem_singleton.mp hj ▸ i.property
      obtain ⟨y, hy, ha⟩ := mem_closure_iff.mp hx _ (isOpen_basic x hF) (mem_basic x _)
      exact ⟨y, ha, hy⟩
    choose f hf hm using step
    refine ⟨domain x, inferInstance, inferInstance, inferInstance, f, hf,
      tendsto ?_ (Eventually.of_forall fun i ↦ (hm i).2)⟩
    intro i hi
    refine (eventually_ge_atTop (⟨i, hi⟩ : domain x)).mono fun k hk j hj ↦ ?_
    exact (hm k).1 k.val (Finset.mem_singleton_self _) j
      (Or.inr ⟨rfl, (hj.elim le_of_eq And.right).trans hk⟩)
  · have ho := isolated_of_finite x (not_nonempty_iff_eq_empty.mp hd ▸ finite_empty)
    obtain ⟨y, rfl, ha⟩ := mem_closure_iff.mp hx _ ho rfl
    exact ⟨PUnit.{u + 1}, inferInstance, inferInstance, inferInstance, fun _ ↦ y,
      fun _ ↦ ha, tendsto_const_nhds⟩

/-- If each initial observation is finite, the three-valued coordinate map embeds
the tree in a countable product of finite discrete spaces. -/
theorem secondCountable [Countable I] (h : ∀ i : I, (Iic i).Finite) :
    SecondCountableTopology (Tree I whole) := by
  let : TopologicalSpace (Option Bool) := ⊥
  have : DiscreteTopology (Option Bool) := ⟨rfl⟩
  have hc : Continuous (Tree.val : Tree I whole → I → Option Bool) := by
    apply continuous_pi
    intro i
    apply continuous_discrete_rng.mpr
    rintro (_ | b)
    · intro x hx
      have hd : (domain x).Finite := (h i).subset fun j hj ↦
        le_of_not_gt fun hij ↦ x.initial hij.le hj hx
      obtain ⟨F, hF, hf⟩ := isolated_of_finite x hd x rfl
      exact ⟨F, hF, fun y hy ↦ (show y = x from hf hy) ▸ hx⟩
    · exact isOpen_at i (A := {some b}) nofun
  exact (hc.isClosedEmbedding fun _ _ e ↦ Tree.ext e).isEmbedding.isInducing.secondCountableTopology

end TopologyByExample.BinaryChevron
