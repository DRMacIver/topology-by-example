/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.WideGroups.Lift
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Countable compactness from cyclic generators of the sequence quotients

Sequences with an ultrafilter limit in the group form a submodule. If their
classes contain the chosen generators, then every sequence covered by that
label has a limit along its ultrafilter.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Cardinal Topology

namespace TopologyByExample.OpenProblems.Resolved.WideGroups

open Submodule PowerSpectrum TopologicalSpace

variable {G : Type} [AddCommGroup G]

local notation "π" => cls (G := G)

section Convergence

variable [TopologicalSpace G] [IsTopologicalAddGroup G]

/-- All sequences converging along the given ultrafilter. -/
def convergent (p : Ultrafilter ℕ) : Submodule ℤ (ℕ → G) where
  carrier := {x | ∃ y, Tendsto x p (𝓝 y)}
  zero_mem' := ⟨0, tendsto_const_nhds⟩
  add_mem' := by
    rintro x y ⟨a, ha⟩ ⟨b, hb⟩
    exact ⟨a + b, ha.add hb⟩
  smul_mem' := by
    rintro c x ⟨a, ha⟩
    exact ⟨c • a, ha.const_smul c⟩

theorem limit_of_span {p : Ultrafilter ℕ} {S : Set (Reduced p G)}
    (s : S → ℕ → G) (e : S → G) (hs : ∀ j, π p (s j) = j.val)
    (ht : ∀ j, Tendsto (s j) p (𝓝 (e j))) {x : ℕ → G}
    (hx : π p x ∈ span ℤ S) : ∃ y, Tendsto x p (𝓝 y) := by
  have hle : span ℤ S ≤ (convergent p).map (π p) := by
    refine span_le.mpr fun y hy ↦ ⟨s ⟨y, hy⟩, ⟨_, ht _⟩, hs _⟩
  obtain ⟨u, ⟨v, hv⟩, he⟩ := hle hx
  have hz : π p (x - u) = 0 := by rw [map_sub, he, sub_self]
  obtain ⟨a, ha⟩ := class_zero.mp hz
  exact ⟨a + v, (hv.const_add a).congr'
    (ha.mono fun n hn ↦ (sub_eq_iff_eq_add.mp hn).symm)⟩

end Convergence

theorem topology (P : Labels Label) (S : ∀ i, Set (Reduced (P.p i) G))
    (s : ∀ i, S i → ℕ → G) (e : ∀ i, S i → G)
    (hs : ∀ i j, π (P.p i) (s i j) = j.val)
    (hspan : ∀ x : ℕ → G, ∃ i, π (P.p i) x ∈ span ℤ (S i))
    (h : ∀ x : G, x ≠ 0 → ∃ φ : G →+ UnitAddCircle, φ x ≠ 0 ∧
      ∀ i j, Tendsto (φ ∘ s i j) (P.p i) (𝓝 (φ (e i j)))) :
    ∃ t : TopologicalSpace G, @IsTopologicalAddGroup G t _ ∧ @T2Space G t ∧
      @CountablyCompactSpace G t := by
  let J := {x : G // x ≠ 0}
  choose φ hφ ht using fun x : J ↦ h x.val x.property
  let χ : G →+ (J → UnitAddCircle) := {
    toFun := fun y x ↦ φ x y
    map_zero' := funext fun x ↦ map_zero _
    map_add' := fun y z ↦ funext fun x ↦ map_add _ y z }
  have hi : Injective χ := by
    intro x y he
    by_contra hne
    let j : J := ⟨x - y, sub_ne_zero.mpr hne⟩
    exact hφ j (by rw [map_sub]; exact sub_eq_zero.mpr (congrFun he j))
  let t := induced χ inferInstance
  have he : IsEmbedding χ := ⟨⟨rfl⟩, hi⟩
  have : IsTopologicalAddGroup G := isTopologicalAddGroup_induced χ
  have ht' (i) (j : S i) : Tendsto (s i j) (P.p i) (𝓝 (e i j)) :=
    he.isInducing.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun z ↦ ht z i j)
  refine ⟨t, inferInstance, he.t2Space, isCountablyCompact_univ_iff.mp
    (isCountablyCompact_iff_seq_clusterPt.mpr fun x _ ↦ ?_)⟩
  obtain ⟨i, hx⟩ := hspan x
  obtain ⟨y, hy⟩ := limit_of_span _ _ (hs i) (ht' i) hx
  exact ⟨y, mem_univ _, mapClusterPt_iff_ultrafilter.mpr ⟨_, P.tails i, hy⟩⟩

end TopologyByExample.OpenProblems.Resolved.WideGroups
