/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LadderSystemProfile
public import TopologyByExample.Spaces.LadderSystemNonreflection
public import TopologyByExample.Spaces.LadderSystemAlmostDisjoint
public import TopologyByExample.Spaces.LadderSystemOrdinalExamples
public import TopologyByExample.Spaces.LadderSystemSmall
public import TopologyByExample.Spaces.LadderSystemMaximalChoice
public import TopologyByExample.Spaces.LadderSystemMaximalSeparation

/-!
# Examples of ladder systems

Disjoint ladders, ranked ladders on ordinals and maximal systems
illustrate different separation and covering behaviours.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.LadderSystems

open Set Cardinal Order TopologicalSpace DowkerAlephTwo

/-- One private row of nodes for each tip. -/
def rows (I : Type) : Data I (I × ℕ) where
  s i n := (i, n)
  inj _ _ _ he := congrArg Prod.snd he
  apart {i j} he := ⟨0, by
    rintro n _ ⟨m, h⟩
    exact he (congrArg Prod.fst h.symm)⟩

theorem rows_separated (I : Type) : (rows I).Separated univ :=
  ⟨fun _ ↦ 0, fun _ _ _ _ _ _ _ _ he ↦ congrArg Prod.fst he⟩

theorem rows_size : #Omega1 = ℵ₁ ∧ #(Omega1 × ℕ) = ℵ₁ :=
  ⟨mk_omega1, first_size_ranked.2⟩

/-- The index set of a chosen maximal family on the first uncountable ordinal. -/
abbrev MaximalTips : Type := (maximal_sequences Omega1).choose

theorem uncountable_of_size {Y : Type} {κ : Cardinal} (hκ : ℵ₀ < κ) (h : #Y = κ) :
    ¬Countable Y :=
  fun _ ↦ hκ.not_ge (h.symm.trans_le mk_le_aleph0)

theorem uncountable_of_aleph_one {I N : Type} (h : #I = ℵ₁ ∧ #N = ℵ₁) :
    ¬Countable I ∧ ¬Countable N :=
  ⟨uncountable_of_size aleph0_lt_aleph_one h.1, uncountable_of_size aleph0_lt_aleph_one h.2⟩

theorem uncountable_of_aleph_two {I N : Type} (h : #I = aleph 2 ∧ #N = aleph 2) :
    ¬Countable I ∧ ¬Countable N := by
  have hk : (ℵ₀ : Cardinal) < aleph 2 :=
    aleph0_lt_aleph_one.trans (aleph_lt_aleph.mpr one_lt_two)
  exact ⟨uncountable_of_size hk h.1, uncountable_of_size hk h.2⟩

theorem uncountable_first : ¬ Countable Omega1 :=
  uncountable_of_size aleph0_lt_aleph_one mk_omega1

namespace Data

open Space

variable {I N : Type} (A : Data I N)

theorem nonempty (hn : ¬Countable N) : Nonempty A.Space := by
  have : Nonempty N := not_isEmpty_iff.mp fun _ ↦ hn inferInstance
  exact ⟨node (Classical.arbitrary N)⟩

theorem nontrivial (hn : ¬Countable N) : Nontrivial A.Space := by
  have : Infinite N := not_finite_iff_infinite.mp fun _ ↦ hn inferInstance
  obtain ⟨u, v, huv⟩ := exists_pair_ne N
  exact ⟨node u, node v, fun he ↦ huv (node.inj he)⟩

theorem not_pseudonormal_of_maximal (hn : ¬Countable N) (h : A.Maximal) :
    ¬ PseudonormalSpace A.Space := by
  have : Infinite I := not_finite_iff_infinite.mp fun _ ↦ h.uncountable hn inferInstance
  exact h.not_pseudonormal

theorem not_compact_of_uncountable (hi : ¬ Countable I) : ¬ CompactSpace A.Space := by
  have : Infinite I := not_finite_iff_infinite.mp fun _ ↦ hi inferInstance
  exact A.not_compact

theorem subspace_equivalences (Y : Set A.Space) :
    (MetrizableSpace Y ↔ ∃ f, CutsWithin Y f) ∧
    (HasPointCountableBase Y ↔ MetrizableSpace Y) ∧
    (MetaLindelofSpace Y ↔ MetrizableSpace Y) ∧
    (CollectionwiseHausdorffSpace Y ↔ MetrizableSpace Y) :=
  ⟨metrizable_subspace_iff, pointCountable_subspace_iff, metaLindelof_subspace_iff,
    collectionwiseHausdorff_subspace_iff⟩

theorem equivalences :
    (MetrizableSpace A.Space ↔ A.Separated univ) ∧
    (HasPointCountableBase A.Space ↔ MetrizableSpace A.Space) ∧
    (MetaLindelofSpace A.Space ↔ MetrizableSpace A.Space) ∧
    (CollectionwiseHausdorffSpace A.Space ↔ MetrizableSpace A.Space) :=
  ⟨A.metrizable_iff, A.pointCountable_iff, A.metaLindelof_iff, A.collectionwiseHausdorff_iff⟩

theorem development_equivalences :
    (Develop.Developable A.Space ↔ A.Graded) ∧
    (IsGδ A.tips ↔ A.Graded) ∧ (GDeltaSpace A.Space ↔ A.Graded) :=
  ⟨A.developable_iff, A.tips_gdelta_iff, A.gdelta_iff⟩

end Data

end TopologyByExample.LadderSystems
