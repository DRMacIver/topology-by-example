/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Regular
public import Mathlib.Data.Nat.Pairing

/-!
# Regular diagonal tests from Urysohn targets

Products of closed neighbourhoods in countably based Urysohn spaces
supply the exclusions needed to make the diagonal a regular Gδ.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Topology TopologicalSpace

variable {X Y Z : Type*} [TopologicalSpace X]
  [TopologicalSpace Y] [SecondCountableTopology Y] [T25Space Y]
  [TopologicalSpace Z] [SecondCountableTopology Z] [T25Space Z]

/-- Countably many open diagonal neighbourhoods detect inequality in the image. -/
theorem diagonal_test {f : X → Y} (hf : Continuous f) :
    ∃ U : ℕ → Set (X × X), (∀ n, IsOpen (U n) ∧ diagonal X ⊆ U n) ∧
      ∀ x y, (∀ n, (x, y) ∈ closure (U n)) → f x = f y := by
  classical
  obtain ⟨B, hb⟩ := exists_seq_basis Y
  let A (n : ℕ) := f ⁻¹' closure (B n)
  let V (i j : ℕ) := if Disjoint (A i) (A j) then (A i ×ˢ A j)ᶜ else Set.univ
  refine ⟨fun n ↦ V n.unpair.1 n.unpair.2, fun n ↦ ?_, ?_⟩
  · dsimp [V]
    split
    · rename_i hd
      have hc (i : ℕ) : IsClosed (A i) := isClosed_closure.preimage hf
      refine ⟨((hc _).prod (hc _)).isOpen_compl, ?_⟩
      rintro ⟨x, y⟩ h k
      change x = y at h
      subst y
      exact disjoint_left.mp hd k.1 k.2
    exact ⟨isOpen_univ, subset_univ _⟩
  intro x y he
  by_contra hn
  obtain ⟨R, hr, S, hs, hd⟩ := exists_nhds_disjoint_closure hn
  obtain ⟨_, ⟨i, rfl⟩, hi, hir⟩ := hb.mem_nhds_iff.mp hr
  obtain ⟨_, ⟨j, rfl⟩, hj, hjs⟩ := hb.mem_nhds_iff.mp hs
  have hd' : Disjoint (A i) (A j) :=
    (hd.mono (closure_mono hir) (closure_mono hjs)).preimage f
  have hm := he (Nat.pair i j)
  simp only [V, Nat.unpair_pair, ite_eq_left hd'] at hm
  have ho (n : ℕ) := (hb.isOpen (mem_range_self n)).preimage hf
  obtain ⟨p, hp, hq⟩ := mem_closure_iff.mp hm _ ((ho i).prod (ho j)) ⟨hi, hj⟩
  exact hq ⟨subset_closure hp.1, subset_closure hp.2⟩

/-- Two jointly injective continuous coordinates into second countable
Urysohn spaces suffice for a regular Gδ diagonal. -/
theorem regular_diagonal {f : X → Y} {g : X → Z} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ x y, f x = f y → g x = g y → x = y) :
    ∃ U : ℕ → Set (X × X), (∀ n, IsOpen (U n) ∧ diagonal X ⊆ U n) ∧
      (⋂ n, closure (U n)) = diagonal X := by
  obtain ⟨U, hu, heu⟩ := diagonal_test hf
  obtain ⟨V, hv, hev⟩ := diagonal_test hg
  have hm (n : ℕ) := subset_inter (hu n).2 (hv n).2
  refine ⟨fun n ↦ U n ∩ V n, fun n ↦ ⟨(hu n).1.inter (hv n).1, hm n⟩,
    Subset.antisymm ?_ (subset_iInter fun n ↦ (hm n).trans subset_closure)⟩
  rintro ⟨x, y⟩ hx
  exact h x y (heu x y fun n ↦ closure_mono inter_subset_left (mem_iInter.mp hx n))
    (hev x y fun n ↦ closure_mono inter_subset_right (mem_iInter.mp hx n))

end TopologyByExample.FibrePatches
