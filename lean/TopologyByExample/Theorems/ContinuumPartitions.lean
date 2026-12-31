/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar

/-!
# A partition principle bounding weight in countable dimension

Dow and Juhász, *All spaces of countable spread can be small*, §4, give a
partition relation which rules out a long strongly left separated
sequence in a hereditarily Lindelöf space. We use the relation directly
on such sequences, then count open sets on regular pieces. The consistency
of the partition principle is a separate set-theoretic question.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

/-- A consequence of Dow and Juhász's property (∗) and $2^{<𝔠} = 𝔠$.
The sets $U_i$ give the successors of $i$ joined to $i$ in colour one.
Only the membership of $j$ for $i < j$ matters. -/
def ContinuumPartition : Prop :=
  ∃ (I : Type) (_ : LinearOrder I) (_ : WellFoundedLT I),
    #I = 𝔠 ∧ (∀ i : I, 2 ^ #(Iio i) ≤ 𝔠) ∧
    ∀ U : I → Set I,
      (∃ S : Set I, ¬S.Countable ∧ ∀ i ∈ S, ∀ j ∈ S, i < j → j ∉ U i) ∨
      ∃ S : Set I, (∀ i, ∃ j ∈ S, i < j) ∧ ∀ A ⊆ S, A.Countable →
        ∃ j : I, ∀ i ∈ A, i < j ∧ j ∈ U i

namespace ContinuumPartition

open Cardinals

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A space of large weight has a long sequence with a closed neighbourhood of
each point missing every earlier point. -/
private theorem left_sequence [RegularSpace X] {I : Type} [LinearOrder I] [WellFoundedLT I]
    (hb : ∀ i : I, 2 ^ #(Iio i) ≤ 𝔠) (hw : ¬WeightAtMostContinuum X) :
    ∃ (x : I → X) (V : I → Set X), (∀ i, IsOpen (V i)) ∧ (∀ i, x i ∈ V i) ∧
      ∀ i, ∀ j < i, x j ∉ closure (V i) := by
  classical
  have step (i : I) (f : Iio i → X) : ∃ p, p ∉ closure (range f) := by
    by_contra! hd
    apply hw
    apply weight_le_continuum_iff.mp
    refine (weight_le_two_pow_density X).trans ?_
    have he : #(range f) ≤ lift.{u} #(Iio i) := by
      simpa only [lift_uzero] using mk_range_le_lift (f := f)
    have h := lift_le.{u}.mpr (hb i)
    rw [lift_power, lift_ofNat, lift_continuum] at h
    have hh := density_le_of_dense (show Dense (range f) from hd)
    refine (power_le_power_left (by norm_num : (2 : Cardinal.{u}) ≠ 0) hh).trans ?_
    rcases le_total #(range f) ℵ₀ with hf | hf
    · rw [max_eq_left hf, two_power_aleph0]
    · rw [max_eq_right hf]
      exact (power_le_power_left (by norm_num) he).trans h
  choose next hs using step
  let x : I → X := wellFounded_lt.fix fun i old ↦ next i (fun j ↦ old j j.property)
  have hx (i : I) : x i ∈ (closure (x '' Iio i))ᶜ := by
    have he : x i = next i (fun j ↦ x j) := WellFounded.fix_eq _ _ _
    rw [he, image_eq_range]
    exact hs _ _
  choose V ho hv hc using fun i ↦ isCompact_singleton.exists_isOpen_closure_subset
    (by simpa [nhdsSet_singleton] using isClosed_closure.isOpen_compl.mem_nhds (hx i) :
      (closure (x '' Iio i))ᶜ ∈ 𝓝ˢ {x i})
  exact ⟨x, V, ho, fun i ↦ hv i rfl, fun i j hj hjv ↦
    hc i hjv (subset_closure (mem_image_of_mem _ hj))⟩

variable [HereditarilyLindelofSpace X]

/-- The regular case only requires hereditary Lindelöfness and regularity,
with no separation condition on the points. -/
theorem regular (hp : ContinuumPartition) [RegularSpace X] : WeightAtMostContinuum X := by
  classical
  by_contra hw
  obtain ⟨I, lo, wf, -, hb, hp⟩ := hp
  obtain ⟨x, V, ho, hv, hc⟩ := left_sequence hb hw
  rcases hp (fun i ↦ x ⁻¹' closure (V i)) with ⟨S, hs, hS⟩ | ⟨S, hs, hS⟩
  · have hcov : x '' S ⊆ ⋃ i ∈ S, V i := by
      rintro _ ⟨i, hi, rfl⟩
      exact mem_biUnion hi (hv i)
    obtain ⟨A, ha, hct, hcov'⟩ := (HereditarilyLindelofSpace.isLindelof _
      ).elim_countable_subcover_image (fun i _ ↦ ho i) hcov
    apply hs
    apply hct.mono
    intro i hi
    obtain ⟨j, hj, hvj⟩ := mem_iUnion₂.mp (hcov' (mem_image_of_mem _ hi))
    rcases lt_trichotomy i j with h | rfl | h
    · exact (hc j i h (subset_closure hvj)).elim
    · exact hj
    · exact (hS j (ha hj) i hi h (subset_closure hvj)).elim
  · have hcov : range x ⊆ ⋃ i ∈ S, (closure (V i))ᶜ := by
      rintro _ ⟨i, rfl⟩
      obtain ⟨j, hj, hij⟩ := hs i
      exact mem_biUnion hj (hc j i hij)
    obtain ⟨A, ha, hct, hcov'⟩ := (HereditarilyLindelofSpace.isLindelof _
      ).elim_countable_subcover_image (fun _ _ ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨j, hj⟩ := hS A ha hct
    obtain ⟨i, hi, hn⟩ := mem_iUnion₂.mp (hcov' (mem_range_self j))
    exact hn (hj i hi).2

/-- A basis of size at most continuum suffices to bound all open sets
when every open set is Lindelöf. -/
theorem opens_of_weight (hw : WeightAtMostContinuum X) : #{U : Set X | IsOpen U} ≤ 𝔠 := by
  classical
  obtain ⟨B, hb, hs⟩ := hw.out
  let f (s : ℕ → B) := ⋃ i, (s i).val
  have hf : #(ℕ → B) ≤ 𝔠 := by
    rw [mk_arrow, lift_uzero, mk_nat, lift_aleph0]
    exact (power_le_power_right hs).trans_eq continuum_power_aleph0
  refine le_trans (b := #(insert ∅ (range f) : Set (Set X))) (mk_le_mk_of_subset ?_)
    (mk_insert_le.trans (add_le_of_le aleph0_le_continuum (mk_range_le.trans hf)
      (one_le_aleph0.trans aleph0_le_continuum)))
  intro U hu
  rcases U.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact Or.inl rfl
  let C := {V : B | V.val ⊆ U}
  have hc : U ⊆ ⋃ V ∈ C, V.val := by
    intro y hy
    obtain ⟨V, hv, hyV, hvU⟩ := hb.exists_subset_of_mem_open hy hu
    exact mem_biUnion (show (⟨V, hv⟩ : B) ∈ C from hvU) hyV
  obtain ⟨D, hd, hct, hcov⟩ :=
    (HereditarilyLindelofSpace.isLindelof U).elim_countable_subcover_image
      (fun V _ ↦ hb.isOpen V.property) hc
  obtain ⟨V, hv, -⟩ := mem_iUnion₂.mp (hcov hx)
  obtain ⟨s, rfl⟩ := hct.exists_eq_range ⟨V, hv⟩
  refine Or.inr ⟨s, Subset.antisymm (iUnion_subset fun i ↦ hd (mem_range_self i)) ?_⟩
  simpa only [biUnion_range, f] using hcov

omit [HereditarilyLindelofSpace X] in
/-- Count open sets piece by piece without any closedness assumption on the pieces. -/
theorem opens_cover (A : ℕ → Set X) (ha : ⋃ n, A n = univ)
    (h : ∀ n, #{U : Set (A n) | IsOpen U} ≤ 𝔠) :
    #{U : Set X | IsOpen U} ≤ 𝔠 := by
  let O (Y : Type u) [TopologicalSpace Y] := {U : Set Y | IsOpen U}
  let f (U : O X) (n : ℕ) : O (A n) :=
    ⟨Subtype.val ⁻¹' U.val, U.property.preimage continuous_subtypeVal⟩
  have hi : Function.Injective f := by
    intro U V h
    apply Subtype.ext
    ext x
    obtain ⟨n, hn⟩ := mem_iUnion.mp (ha.symm ▸ mem_univ x : x ∈ ⋃ n, A n)
    exact Set.ext_iff.mp (congrArg Subtype.val (congrFun h n)) ⟨x, hn⟩
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_pi]
  refine (Cardinal.prod_le_prod _ (fun _ : ℕ ↦ (𝔠 : Cardinal.{u})) h).trans ?_
  rw [Cardinal.prod_const, lift_uzero, mk_nat, lift_aleph0, continuum_power_aleph0]

/-- A countable cover by regular subspaces suffices in a hereditarily Lindelöf space. -/
theorem opens_regular_cover (hp : ContinuumPartition)
    (A : ℕ → Set X) (ha : ⋃ n, A n = univ) (hr : ∀ n, RegularSpace (A n)) :
    #{U : Set X | IsOpen U} ≤ 𝔠 :=
  opens_cover A ha (fun n ↦ opens_of_weight (X := A n) (regular hp))

/-- The countable-dimensional consequence of the continuum partition principle. -/
theorem dimensional (hp : ContinuumPartition) [CountableDimensionalSpace X] :
    WeightAtMostContinuum X := by
  obtain ⟨A, ha, hd⟩ := CountableDimensionalSpace.out (X := X)
  exact ⟨_, isTopologicalBasis_opens, opens_regular_cover hp A ha fun n ↦ by
    have := hd n
    infer_instance⟩

end ContinuumPartition

end TopologyByExample
