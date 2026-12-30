/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SouslinPowers.Diamond
public import TopologyByExample.Theorems.ProjectiveFree.Tree
public import TopologyByExample.Theorems.ProjectiveTree.Space

/-!
# Projections omitting one binary word

Choose a family of binary projections indexed by a finite set.
Any proper set of bits can be assigned arbitrarily. The only
missing word on the whole index set is the all-zero word.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectivePowers

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {I : Type} {n : ℕ}

/-- Joint data for binary projections of an integer tree. -/
structure Family (I : Type) where
  /-- Integer-valued rows. -/
  rows : Ω → Row
  /-- The basic splitting and reflection conditions. -/
  free : Free rows
  /-- Reflection for arbitrary finite tuples of rows. -/
  reflects : Reflects rows
  /-- One binary projection for each index. -/
  enc : I → Encoding
  /-- All proper subsets of the projections are independent. -/
  independent : ∀ (s : Set I), (∃ i, i ∉ s) → ∀ b : I → Bool, ∃ k, ∀ i ∈ s, (enc i).bit k = b i
  /-- The word of all zeros never occurs. -/
  omitted : ∀ k, ∃ i, (enc i).bit k = true
  /-- The joint marking at each height. -/
  marks : OmegaOne → I → Node
  /-- Every tuple of names occurs cofinally often. -/
  fresh : ∀ v a, ∃ b, a ≤ b ∧ marks b = v

open Cardinal hiding univ

/-- On a finite index set there are at most aleph one joint markings. -/
theorem mk_marks (I : Type) [Finite I] : #(I → Node) ≤ ℵ₁ := by
  have h : #Ω = ℵ₁ := (mk_congr levels.toEquiv).trans mk_height
  have hm : #Node = ℵ₁ := by
    change #(Ω × ℕ) = _
    rw [mk_prod,lift_id,lift_id,mk_nat,h,
      mul_eq_left aleph0_lt_aleph_one.le aleph0_lt_aleph_one.le aleph0_ne_zero]
  let := Fintype.ofFinite I
  rw [mk_arrow,lift_id,lift_id,hm,mk_fintype,power_natCast]
  exact power_nat_le aleph0_lt_aleph_one.le

/-- Under diamond one can realize the required data for any finite
number of projections greater than one. -/
theorem exists_family (h : OrdinalCombinatorics.Diamond) (I : Type)
    [Finite I] [Nontrivial I] : Nonempty (Family I) := by
  classical
  let B := {v : I → Bool // ∃ i, v i = true}
  obtain ⟨i₀⟩ := (inferInstance : Nonempty I)
  have : Nonempty B := ⟨⟨fun _ ↦ true,i₀,rfl⟩⟩
  obtain ⟨e,he⟩ := exists_surjective_nat B
  let b (i : I) (k : ℤ) := (e k.toNat).val i
  have hind (s : Set I) (hs : ∃ i, i ∉ s) (v : I → Bool) : ∃ k, ∀ i ∈ s, b i k = v i := by
    obtain ⟨j,hj⟩ := hs
    let w : B := ⟨fun i ↦ if i ∈ s then v i else true,j,ite_eq_right hj⟩
    obtain ⟨m,hm⟩ := he w
    refine ⟨m,fun i hi ↦ ?_⟩
    unfold b
    rw [Int.toNat_natCast,hm]
    exact ite_eq_left hi
  have honto (i) : Surjective (b i) := by
    intro a
    obtain ⟨j,hj⟩ := exists_ne i
    obtain ⟨k,hk⟩ := hind {i} ⟨j,hj⟩ (fun _ ↦ a)
    exact ⟨k,hk i rfl⟩
  obtain ⟨f,hf,hr⟩ := exists_tree h
  obtain ⟨m,hm⟩ := recurring (mk_marks I)
  exact ⟨f,hf,hr,fun i ↦ ⟨b i,honto i⟩,hind,fun k ↦ (e k.toNat).property,m,hm⟩

end TopologyByExample.ProjectivePowers
