/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CoherentFan
public import TopologyByExample.Spaces.CrossFan
import all TopologyByExample.Spaces.CrossFan
import all TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Theorems.OrdinalCardinalities
public import TopologyByExample.Theorems.OrderedOrbitCounts
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Spaces.InjectiveMADCompact
public import TopologyByExample.Spaces.MultiFan
public import TopologyByExample.Spaces.RankExtension

/-!
# Cardinalities of row fans, rank extensions and an almost disjoint compactification

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample

/-- The coherent row fan consists of a countable grid and one point. -/
theorem CoherentFan.countable : Countable CoherentFan :=
  Function.Injective.countable
    (f := fun x ↦ match x with
      | CoherentFan.q => none
      | CoherentFan.pt i j => some (i, j))
    (by intro x y; cases x <;> cases y <;> simp)

/-- The two-limit row fan consists of a countable grid and two points. -/
theorem MultiFan.countable : Countable MultiFan :=
  Function.Injective.countable
    (f := fun x ↦ match x with
      | MultiFan.p => none
      | MultiFan.q => some none
      | MultiFan.pt i j => some (some (i, j)))
    (by intro x y; cases x <;> cases y <;> simp)

open CrossFan in
/-- Each row of the cross fan has size continuum. -/
theorem CrossFan.cardinality : #CrossFan = 𝔠 := by
  let e : CrossFan ≃ Option (Option (ℕ × (ℕ → ℕ))) :=
    { toFun := fun x ↦ match x with
        | p => none
        | q => some none
        | pt i j => some (some (i, j))
      invFun := fun x ↦ match x with
        | none => p
        | some none => q
        | some (some (i, j)) => pt i j
      left_inv := by intro x; cases x <;> rfl
      right_inv := by rintro (_ | _ | ⟨i, j⟩) <;> rfl }
  rw [mk_congr e, mk_option, mk_option, mk_prod, mk_arrow, mk_nat]
  simp only [lift_aleph0, aleph0_power_aleph0, lift_continuum, aleph0_mul_continuum,
    add_one_eq aleph0_le_continuum]

/-- The ground set is the power set of the naturals with one extra point. -/
theorem InjectiveMAD.cardinality_compactification : #InjectiveMAD.Compactification = 𝔠 := by
  let e : InjectiveMAD.Space ≃ Set ℕ :=
    ⟨InjectiveMAD.Space.bits, InjectiveMAD.Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  change #(Option InjectiveMAD.Space) = 𝔠
  rw [mk_option, mk_congr e, mk_set, mk_nat, two_power_aleph0, add_one_eq aleph0_le_continuum]

open Set

/-- The ordinal layer still has cardinality aleph one after adjoining two points. -/
theorem RankExtension.cardinality : #RankExtension = aleph 1 := by
  let e : RankExtension ≃ OmegaOne ⊕ Bool :=
    { toFun := fun x ↦ match x with
        | .pt a => .inl a
        | .apex b => .inr b
      invFun := Sum.elim RankExtension.pt RankExtension.apex
      left_inv := by intro x; cases x <;> rfl
      right_inv := by intro x; cases x <;> rfl }
  rw [mk_congr e, mk_sum, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_bool,
    Cardinal.add_eq_left (aleph0_le_aleph _)
      ((show (2 : Cardinal) ≤ ℵ₀ by simp).trans (aleph0_le_aleph _))]

/-- The ordinal layer already has infinite rank. -/
theorem RankExtension.not_finiteRank : ¬FiniteCantorBendixsonRankSpace RankExtension :=
  fun _ ↦ OmegaOne.not_finiteRank
    (PointExtension.rank_reflect RankExtension.openEmbedding_pt.isEmbedding)

/-- The open ordinal layer contains uncountably many disjoint open sets. -/
theorem RankExtension.not_ccc :
    ¬∀ S : Set (Set RankExtension), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  not_countableChainCondition_of_isOpenEmbedding RankExtension.openEmbedding_pt
    OmegaOne.not_countableChainCondition

private theorem rank_of_finite_exceptions {X : Type} [TopologicalSpace X] [T1Space X]
    (s : Set X) (hs : s.Finite) (ho : ∀ x ∉ s, IsOpen ({x} : Set X)) :
    FiniteCantorBendixsonRankSpace X := by
  have hsub : cbDerivedSet (univ : Set X) ⊆ s := by
    intro x hx
    by_contra h
    exact (closure_minimal (sdiff_subset_compl univ {x}) (ho x h).isClosed_compl hx.2)
      (mem_singleton x)
  refine ⟨2, eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  have he := ((hs.subset hsub).sdiff (t := {x})).isClosed
  have h := (he.closure_eq ▸ (show x ∈ closure (cbDerivedSet univ \ {x}) from hx.2))
  exact h.2 (mem_singleton _)

/-- Only two points of the cross fan can survive the first derivative. -/
theorem CrossFan.finiteRank : FiniteCantorBendixsonRankSpace CrossFan := by
  apply rank_of_finite_exceptions {CrossFan.p, CrossFan.q} (by simp)
  intro x h
  cases x <;> simp_all [CrossFan.open_pt]

/-- Only two points of the row fan can survive the first derivative. -/
theorem MultiFan.finiteRank : FiniteCantorBendixsonRankSpace MultiFan := by
  apply rank_of_finite_exceptions {MultiFan.p, MultiFan.q} (by simp)
  intro x h
  cases x <;> simp_all [MultiFan.open_pt]

/-- One row already has uncountably many open singletons. -/
theorem CrossFan.not_ccc :
    ¬∀ S : Set (Set CrossFan), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have hi : Function.Injective fun j ↦ ({CrossFan.pt 0 j} : Set CrossFan) :=
    fun _ _ e ↦ (CrossFan.pt.inj (singleton_injective e)).2
  have hn : ¬(univ : Set (ℕ → ℕ)).Countable := by
    intro hc
    obtain ⟨f, hf⟩ := hc.exists_eq_range ⟨0, trivial⟩
    let g (n : ℕ) := f n n + 1
    obtain ⟨i, hi⟩ := hf ▸ (mem_univ g : g ∈ (univ : Set (ℕ → ℕ)))
    exact Nat.ne_of_lt (Nat.lt_succ_self (f i i)) (congrFun hi i)
  refine hn
    (countable_of_injective_of_countable_image hi.injOn ?_)
  rw [image_univ]
  refine h _ ?_ ?_
  · rintro _ ⟨j, rfl⟩
    exact ⟨CrossFan.open_pt 0 j, singleton_nonempty _⟩
  rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hab
  exact disjoint_singleton.2 fun h ↦ hab (congrArg _ h)

end TopologyByExample
