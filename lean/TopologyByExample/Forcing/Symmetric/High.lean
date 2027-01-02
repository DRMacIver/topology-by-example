/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.BoundedPartial
public import TopologyByExample.Forcing.Symmetric.Rows.Swap
public import TopologyByExample.Forcing.Symmetric.Sequences
public import TopologyByExample.Forcing.Preservation.PartialFunctions
public import TopologyByExample.Forcing.Preservation.Agreement

/-!
# Failure of Choice above any prescribed size

Given an infinite ground cardinal κ, add a square matrix of bits of side
κ⁺, with conditions and supports of size at most κ. The symmetric extension
satisfies ZF + DC and has a family which cannot be well-ordered. The sets
of size at most κ keep all their old subsets and acquire no new subsets.
Functions from any such domain into any old set are also unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Symmetric.High

open TransitiveModel

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (κ : InfiniteCardinalIn M)

/-- Use the first ordinal which does not inject into κ. -/
abbrev side := cardSuccIn M κ.val

theorem side_mem : side κ ∈ M := cardSuccIn_mem κ.mem

/-- Partial matrices ordered by extension. -/
abbrev forcing : ForcingPoset M :=
  κ.bound.forcing (prod_mem (side_mem κ) (side_mem κ)) (zfNat_mem 2)

theorem mem_iff {p : ZFSet.{u}} :
    p ∈ (forcing κ).P ↔ p ∈ M ∧
      p ⊆ ZFSet.prod (ZFSet.prod (side κ) (side κ)) (zfNat 2) ∧
      IsFunction p ∧ HasInjectionIn M (dom p) κ.val :=
  κ.bound.mem_partialFuns (prod_mem (side_mem κ) (side_mem κ)) (zfNat_mem 2)

theorem le_iff {p q : ZFSet.{u}} :
    (forcing κ).Le p q ↔ p ∈ (forcing κ).P ∧ q ∈ (forcing κ).P ∧ q ⊆ p :=
  supersetPoset_le

/-- The action on the rows is the same as for the basic Cohen model. -/
def matrix : RowForcing M where
  I := side κ
  J := side κ
  rows_mem := side_mem κ
  cols_mem := side_mem κ
  conditions := κ.bound
  supports := κ.bound
  unused _ _ ha hb :=
    unused_row κ.bound (side_mem κ) (not_hasInjectionIn_cardSuccIn κ.mem) ha hb
  wide := not_hasInjectionIn_cardSuccIn κ.mem
  poset := forcing κ
  top := rfl
  mem_iff := mem_iff κ
  le_iff := le_iff κ
  compat := compat_of_partial_functions κ.mem κ.card κ.infinite (mem_iff κ) (le_iff κ)

/-- The symmetric system for the high matrix forcing. -/
abbrev system := (matrix κ).system

theorem closed : ClosedBelow (forcing κ) (side κ) :=
  ClosedBelow.of_partial_functions κ.mem κ.card κ.infinite (mem_iff κ) (le_iff κ)

theorem countablyClosed : IsCountablyClosedIn M (forcing κ) :=
  (closed κ).sigma ((mem_cardSuccIn_iff κ.mem omega_mem isOrdinal_omega).mpr
    (hasInjectionIn_of_subset omega_mem κ.infinite))

theorem closedAt : (system κ).basis.ClosedAt κ.val := by
  intro F hf hs hc
  have hm := (matrix κ).names_mem
  refine (κ.bound.mem_subsets hm).mpr ⟨sUnion_mem hf, fun t ht ↦ ?_,
    κ.sUnion hf hc fun _ ha ↦
      ((κ.bound.mem_subsets hm).mp (hs ha)).2.2⟩
  obtain ⟨a, ha, ht⟩ := ZFSet.mem_sUnion.mp ht
  exact ((κ.bound.mem_subsets hm).mp (hs ha)).2.1 ht

theorem sigmaClosed : (system κ).basis.SigmaClosed :=
  (closedAt κ).mono omega_mem κ.mem (hasInjectionIn_of_subset omega_mem κ.infinite)

end

variable {M : CTM.{u}} (κ : InfiniteCardinalIn M.carrier)
  {G : Set ZFSet.{u}} (hG : IsGeneric (forcing κ) G)

/-- A countable transitive model packaged with the DC instance. -/
def model : CTMOf DependentChoiceIn :=
  ((system κ).extend (M := M) hG).withHypothesis
    (System.dependentChoice (N := M) (T := system κ) hG (sigmaClosed κ) (countablyClosed κ))

theorem no_choice : ¬ ChoiceIn (model κ hG).carrier :=
  (matrix κ).no_choice M.countable hG

/-- The ground-to-symmetric comparison only uses the closure of the forcing.
It is independent of the choice of support system. -/
def agreement (S : System (forcing κ)) : Agreement M.carrier (S.extension G) where
  cutoff := side κ
  short :=
    ((closed κ).sequences (side_mem κ) (isOrdinal_cardSuccIn κ.mem) hG).intermediate
      (S.subset hG) (S.subset_generic G)
  omega := (mem_cardSuccIn_iff κ.mem omega_mem isOrdinal_omega).mpr
    (hasInjectionIn_of_subset omega_mem κ.infinite)

theorem sequences :
    ShortSequences M.carrier (model κ hG).carrier (side κ) :=
  (agreement κ hG (system κ)).short

/-- Even for an object first appearing in the symmetric model, all
short sequences of its elements in the full extension are symmetric. -/
theorem sequences_to_full :
    ShortSequences (model κ hG).carrier (M.extend (forcing κ) hG).carrier (side κ) :=
  System.sequences_below (S := system κ) hG
    (fun _ h ↦ (closedAt κ).mono (trans (side_mem κ) h) κ.mem
      (hasInjectionIn_of_mem_cardSuccIn κ.mem h))
    ((closed κ).sequences (side_mem κ) (isOrdinal_cardSuccIn κ.mem) hG)

theorem powerset_eq {X : ZFSet.{u}} (hx : X ∈ M.carrier) (hi : HasInjectionIn M.carrier X κ.val) :
    powersetIn (model κ hG).carrier X = powersetIn M.carrier X :=
  (sequences κ hG).powersetIn_eq (mem_cardSuccIn_of_isOrdinal κ.mem κ.card.1) hx hi

/-- Preserve any prescribed power set, even when its ground cardinality
is much larger than the continuum. -/
theorem exists_model {X : ZFSet.{u}} (hx : X ∈ M.carrier) :
    ∃ N : CTMOf.{u} DependentChoiceIn, M.carrier ⊆ N.carrier ∧ ¬ ChoiceIn N.carrier ∧
      powersetIn N.carrier X = powersetIn M.carrier X := by
  obtain ⟨κ, hi⟩ := InfiniteCardinalIn.exists_above hx
  obtain ⟨G, hg, _⟩ := exists_generic_of_countable M.countable (forcing κ)
    (forcing κ).one_mem_P
  exact ⟨model κ hg, (system κ).subset hg, no_choice κ hg, powerset_eq κ hg hx hi⟩

end TopologyByExample.Forcing.Symmetric.High
