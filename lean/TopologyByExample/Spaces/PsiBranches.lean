/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PsiEnumerations
public import TopologyByExample.Spaces.PsiProfiles
public import Mathlib.Topology.Separation.GDelta
import Mathlib.Topology.MetricSpace.PiNat

/-!
# Ψ-spaces on branches of the binary tree

A set of branches admits a partitioner precisely when both sides are
relatively Gδ. This gives the normality and pseudonormality criteria of
Rodrigues, Ronchim and Szeptycki, *Special sets of reals and weak forms
of normality on Isbell–Mrówka spaces*, Propositions 2.2 and 3.3 and
Corollary 2.3.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.PsiPartitions

open Ellentuck

/-- The Cantor space of infinite binary strings. -/
abbrev Bits := ℕ → Bool

/-- A λ-set has all countable subsets relatively Gδ. -/
def LambdaSet (X : Set Bits) : Prop := ∀ S : Set X, S.Countable → IsGδ S

/-- A Q-set has all subsets relatively Gδ. -/
def QSet (X : Set Bits) : Prop := ∀ S : Set X, IsGδ S

/-- The traces are the sets of finite initial segments of the chosen branches. -/
def branches (X : Set Bits) : Data X where
  trace x := range (prefixCode x.val)
  infinite x := (branch x.val).property
  finite _ _ h := finite_inter_branch fun e ↦ h (Subtype.ext e)

namespace branches

variable {X : Set Bits}

private theorem code_eq {x y : Bits} {n : ℕ}
    (h : y ∈ PiNat.cylinder x n) : prefixCode y n = prefixCode x n := by
  unfold prefixCode bitPrefix
  congr 2
  exact funext fun i ↦ PiNat.mem_cylinder_iff.mp h i i.isLt

/-- Membership of a prefix of a fixed length depends only on its cylinder. -/
theorem isOpen_codes (Z : Set ℕ) (n : ℕ) :
    IsOpen {x : X | prefixCode x.val n ∈ Z} := by
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have ho := (PiNat.isOpen_cylinder (fun _ ↦ Bool) x.val n).preimage
    (show Continuous (Subtype.val : X → Bits) from continuous_subtypeVal)
  apply mem_of_superset (ho.mem_nhds (show x ∈ _ from PiNat.self_mem_cylinder x.val n))
  intro y hy
  exact show prefixCode y.val n ∈ Z from (code_eq hy).symm ▸ hx

/-- All sufficiently long prefixes of a branch determine cylinders lying
inside any prescribed open neighbourhood. -/
theorem eventually_codes {U : Set X} (ho : IsOpen U) {x : X} (hx : x ∈ U) :
    ∀ᶠ n in atTop, ∀ y : X, prefixCode y.val n = prefixCode x.val n → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨_, ⟨z, k, rfl⟩, hk, hs⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open
      (show x.val ∈ V from hx) hv
  rw [← PiNat.mem_cylinder_iff_eq.mp hk] at hs
  filter_upwards [eventually_ge_atTop k] with n hn y hy
  exact hs (PiNat.mem_cylinder_iff.mpr fun i hi ↦ prefixCode_agree hy (hi.trans_le hn))

private theorem isGδ_of_eventually {S : Set X} {Z : Set ℕ}
    (h : ∀ x : X, ∀ᶠ n in atTop, prefixCode x.val n ∈ Z ↔ x ∈ S) : IsGδ S := by
  let U (k : ℕ) := ⋃ n ≥ k, {x : X | prefixCode x.val n ∈ Z}
  have ho (k : ℕ) : IsOpen (U k) := isOpen_iUnion fun n ↦
    isOpen_iUnion fun _ ↦ isOpen_codes Z n
  refine isGδ_iff_eq_iInter_nat.mpr ⟨U, ho, ?_⟩
  ext x
  constructor
  · intro hx
    refine mem_iInter.mpr fun k ↦ ?_
    obtain ⟨n, hn, he⟩ := ((eventually_ge_atTop k).and (h x)).exists
    exact mem_iUnion₂.mpr ⟨n, hn, he.mpr hx⟩
  intro hx
  obtain ⟨k, hk⟩ := eventually_atTop.1 (h x)
  obtain ⟨n, hn, he⟩ := mem_iUnion₂.mp (show x ∈ U k from mem_iInter.mp hx k)
  exact (hk n hn).mp he

/-- Colour a node when its cylinder meets the first side at a stage
before the cylinder meets the second side. -/
theorem exists_partitioner {S : Set X} (hs : IsGδ S) (ht : IsGδ Sᶜ) :
    ∃ Z, (branches X).Partitions S Z := by
  obtain ⟨U, hu, he⟩ := hs.eq_iInter_nat
  obtain ⟨V, hv, hf⟩ := ht.eq_iInter_nat
  let Z := {c : ℕ | ∃ i n, (∃ y : X, prefixCode y.val n = c ∧ y ∉ V i) ∧
    ∀ j ≤ i, ∀ z : X, prefixCode z.val n = c → z ∈ U j}
  refine ⟨Z, (branches X).partitions_of_eventually
    (u := fun x ↦ prefixCode x.val) (fun _ ↦ rfl) ?_⟩
  intro x
  by_cases hx : x ∈ S
  · have hn : x ∉ ⋂ i, V i := by rwa [← hf, notMem_compl_iff]
    obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    have h : ∀ᶠ n in atTop, ∀ j ∈ Iic i, ∀ z : X,
        prefixCode z.val n = prefixCode x.val n → z ∈ U j :=
      (finite_Iic i).eventually_all.mpr fun j _ ↦ eventually_codes (hu j)
        (mem_iInter.mp (show x ∈ ⋂ k, U k from he ▸ hx) j)
    exact h.mono fun n hn ↦ iff_of_true ⟨i, n, ⟨x, rfl, hi⟩, hn⟩ hx
  have hn : x ∉ ⋂ i, U i := by rwa [← he]
  obtain ⟨i, hi⟩ := not_forall.mp (mt mem_iInter.mpr hn)
  have h : ∀ᶠ n in atTop, ∀ j ∈ Iio i, ∀ z : X,
      prefixCode z.val n = prefixCode x.val n → z ∈ V j :=
    (finite_Iio i).eventually_all.mpr fun j _ ↦ eventually_codes (hv j)
      (mem_iInter.mp (show x ∈ ⋂ k, V k from hf ▸ (show x ∈ Sᶜ from hx)) j)
  filter_upwards [h] with n hn
  refine iff_of_false ?_ hx
  rintro ⟨j, m, ⟨y, hy, hy'⟩, hz⟩
  obtain rfl := prefixCode_length hy
  rcases lt_or_ge j i with hj | hj
  · exact hy' (hn j hj y hy)
  exact hi (hz i hj x rfl)

/-- A partition of the branches admits a partitioner exactly when both sides
are relatively Gδ. -/
theorem partitioner_iff (S : Set X) :
    (∃ Z, (branches X).Partitions S Z) ↔ IsGδ S ∧ IsGδ Sᶜ := by
  refine ⟨?_, fun h ↦ exists_partitioner h.1 h.2⟩
  rintro ⟨Z, hz⟩
  have h := (branches X).eventually_of_partitions
    (u := fun x ↦ prefixCode x.val) (fun _ ↦ rfl) (fun _ ↦ prefixCode_injective _) hz
  exact ⟨isGδ_of_eventually h, isGδ_of_eventually (Z := Zᶜ)
    (fun x ↦ (h x).mono fun _ hn ↦ not_congr hn)⟩

/-- Pseudonormality of a branch Ψ-space characterizes λ-sets. -/
theorem pseudonormalSpace_iff (X : Set Bits) :
    PseudonormalSpace (branches X).Space ↔ LambdaSet X := by
  rw [(branches X).pseudonormalSpace_iff]
  exact ⟨fun h S hc ↦ ((partitioner_iff S).mp (h S hc)).1,
    fun h S hc ↦ exists_partitioner (h S hc) hc.isGδ_compl⟩

/-- Normality of a branch Ψ-space characterizes Q-sets. -/
theorem normalSpace_iff (X : Set Bits) :
    NormalSpace (branches X).Space ↔ QSet X := by
  rw [(branches X).normalSpace_iff]
  exact ⟨fun h S ↦ ((partitioner_iff S).mp (h S)).1,
    fun h S ↦ exists_partitioner (h S) (h Sᶜ)⟩

end branches

end TopologyByExample.PsiPartitions
