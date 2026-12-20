/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MixedPowersJoinLattice
public import TopologyByExample.Theorems.MixedPowersSpectrum

/-!
# Prescribing tightness on products of joins

The same group carries an order copy of a whole power set by Hausdorff
group topologies. A coordinate occurs once per member of the list of joins
containing it. These multiplicities alone control the tightness of the
corresponding product, up to the necessary lower bound from its size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology
open TopologyByExample.Cardinals

namespace TopologyByExample.MixedPowers
open FrechetJoin OpenProblems.Solutions.OkunevProduct OpenProblems.Solutions.TbeOp0838

variable {I J K : Type}

/-- Record each membership of a coordinate in a set in the list separately. -/
def label (S : J → Set I) (x : Σ j, S j) : I := x.2.val

/-- Use the topology selected by the jth set in the jth copy of the group. -/
abbrev selected (τ : Set I → TopologicalSpace K) (S : J → Set I) :
    TopologicalSpace (J → K) :=
  Pi.topologicalSpace (Y := fun _ : J ↦ K) (t₂ := fun j ↦ τ (S j))

private def flatten (Y : I → Type) [∀ i, TopologicalSpace (Y i)] (S : J → Set I) :
    ((j : J) → (i : S j) → Y i) ≃ₜ ((x : Σ j, S j) → Y (label S x)) where
  toFun z x := z x.1 x.2
  invFun z j i := z ⟨j, i⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_pi fun x ↦ (continuous_apply x.2).comp (continuous_apply x.1)
  continuous_invFun := continuous_pi fun j ↦ continuous_pi fun i ↦
    continuous_apply (⟨j, i⟩ : Σ j, S j)

/-- The product of the selected topologies has exactly the tightness of the
product over occurrences of coordinates, with one occurrence per membership. -/
theorem selected_tightness (Y : I → Type) [∀ i, AddCommGroup (Y i)]
    [∀ i, TopologicalSpace (Y i)] [∀ i, T1Space (Y i)] [∀ i, Nontrivial (Y i)]
    (S : J → Set I) (hs : ∀ j, (S j).Nonempty) :
    @tightness (J → Egrp ((i : I) → Y i)) (selected (joined Y) S) =
      tightness ((x : Σ j, S j) → Y (label S x)) := by
  have : ∀ j, Nontrivial ((i : S j) → Y i) := by
    intro j
    classical
    let i : S j := Classical.choice (hs j).to_subtype
    obtain ⟨b, hb⟩ := exists_ne (0 : Y i)
    refine ⟨Pi.single i b, 0, fun h ↦ hb ?_⟩
    simpa only [Pi.single_eq_same, Pi.zero_apply] using congrFun h i
  have h := tested_product_all (Y := fun j ↦ (i : S j) → Y i)
    (fun j ↦ read Y (S j)) (fun j ↦ read_onto Y (S j))
  exact h.trans (tightness_homeomorph (flatten Y S))

/-- Tightness at an individual join. -/
theorem joined_tightness (Y : I → Type) [∀ i, AddCommGroup (Y i)]
    [∀ i, TopologicalSpace (Y i)] (S : Set I) :
    @tightness (Egrp ((i : I) → Y i)) (joined Y S) = tightness ((i : S) → Y i) := by
  let H := (i : I) → Y i
  let := joined Y S
  have h := tested_product (Y := fun _ : Unit ↦ (i : S) → Y i)
    (fun _ ↦ read Y S) (fun _ ↦ read_onto Y S)
  exact (tightness_homeomorph (Homeomorph.piUnique fun _ : Unit ↦ ↥(Egrp H))).symm.trans
    (h.trans (tightness_homeomorph (Homeomorph.piUnique fun _ : Unit ↦ (i : S) → Y i)))

private theorem boolean (Y : I → Type) [∀ i, AddCommGroup (Y i)]
    (h : ∀ i, ∀ y : Y i, y + y = 0) (x : Egrp ((i : I) → Y i)) : x + x = 0 :=
  Subtype.ext (Prod.ext (funext fun i ↦ h i (x.val.1 i))
    (funext fun n ↦ funext fun i ↦ h i (ofDisc (x.val.2 n) i)))

open Classical in
/-- A single Boolean group realises the prescribed pattern of tightness for all
finite products of nonempty joins, and simultaneously for all infinite lists. -/
theorem exists_join_spectrum [Finite I] {U : Set (I → ℕ)} (hu : IsUpperSet U) (hz : 0 ∉ U) :
    ∃ (K : Type) (_ : AddCommGroup K) (τ : Set I → TopologicalSpace K),
      (∀ x : K, x + x = 0) ∧
      (∀ S, letI := τ S
            IsTopologicalAddGroup K ∧ T2Space K) ∧
      @FirstCountableTopology K (τ ∅) ∧
      (∀ S T, τ S ≤ τ T ↔ T ⊆ S) ∧
      (∀ (J : Type) [Nonempty J] (S : J → Set I), τ (⋃ j, S j) = ⨅ j, τ (S j)) ∧
      (∀ (J : Type) [Nonempty J] [Finite J] (S : J → Set I), (∀ j, (S j).Nonempty) →
        @tightness (J → K) (selected τ S) = if multiplicities (label S) ∈ U then L else M) ∧
      ∀ (J : Type) [Nonempty J] (S : J → Set I), (∀ j, (S j).Nonempty) →
        @tightness (J → K) (selected τ S) =
          max (#(Σ j, S j)) (if Hits U (label S) then L else M) := by
  obtain ⟨Y, g, t, hy, ht, hi⟩ := exists_groups_all_products hu hz
  have : ∀ i, IsTopologicalAddGroup (Y i) := fun i ↦ (hy i).1
  have : ∀ i, T2Space (Y i) := fun i ↦ (hy i).2.1
  have : ∀ i, Nontrivial (Y i) := fun i ↦ (hy i).2.2.1
  refine ⟨Egrp ((i : I) → Y i), inferInstance, joined Y, boolean Y (fun i ↦ (hy i).2.2.2.1),
    joined_properties Y, ?_, fun _ _ ↦ joined_le_iff Y, fun _ _ ↦ joined_union Y, ?_, ?_⟩
  · rw [joined_empty]
    exact (coarse_properties _).2.2
  · intro J _ _ S hs
    have : Nonempty (Σ j, S j) :=
      ⟨⟨Classical.arbitrary J, Classical.choice (hs _).to_subtype⟩⟩
    refine (selected_tightness Y S hs).trans
      ((tightness_homeomorph (regroup Y (label S))).symm.trans ?_)
    change max ℵ₀ (OpenProblems.topTightness _) = _
    rw [ht _ (multiplicities_ne_zero _)]
    apply max_eq_right
    split
    · exact large_L.le
    · exact large_M.le
  · intro J _ S hs
    have : Nonempty (Σ j, S j) :=
      ⟨⟨Classical.arbitrary J, Classical.choice (hs _).to_subtype⟩⟩
    refine (selected_tightness Y S hs).trans ?_
    change max ℵ₀ (OpenProblems.topTightness _) = _
    rw [hi _ (label S)]
    apply max_eq_right
    refine le_trans ?_ (le_max_right _ _)
    split
    · exact large_L.le
    · exact large_M.le

end TopologyByExample.MixedPowers
