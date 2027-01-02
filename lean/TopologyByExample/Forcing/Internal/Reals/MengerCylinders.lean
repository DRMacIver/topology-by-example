/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.Mp
public import TopologyByExample.Forcing.Internal.Reals.CodedBasis
public import TopologyByExample.Forcing.Principles.CantorTrees
import TopologyByExample.Forcing.Sequence.Binary

/-!
# Reading Menger selection from cylinders and rectangles

The string codes used in forcing are a basis of the ordinary Cantor space. Its levels
of bounded length are finite. We interpret the two model predicates by the basis test,
including for empty subspaces. Both interpretations are equivalences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open CoverGames Set TopologicalSpace TransitiveModel CantorTree UniverseCode

namespace Cylinders

private abbrev Word := {s : ZFSet.{0} // s ∈ rndBinSeqs}

private theorem basis_basic : IsTopologicalBasis (range fun s : Word ↦ basic s.val) := by
  apply isTopologicalBasis_of_isOpen_of_nhds
  · rintro _ ⟨s, rfl⟩
    exact isOpen_basic s.property
  intro x U hx hu
  obtain ⟨n, hn⟩ := exists_initial hu hx
  exact ⟨_, mem_range_self (⟨_, initial_mem x n⟩ : Word),
    fun _ h ↦ (mem_restrict.mp h).1, hn⟩

private noncomputable def cantorBasis (X : Set (ℕ → Bool)) : CodedBasis X Word rndBinSeqs where
  code := Subtype.val
  mem := Subtype.property
  inj := Subtype.val_injective
  basic s := Subtype.val ⁻¹' basic s.val
  basis := by
    have h := basis_basic.induced (Subtype.val : X → (ℕ → Bool))
    rw [← range_comp] at h
    exact h
  level k := {s | dom s.val ⊆ zfNat k}
  finite k := Set.Finite.of_injOn (f := Subtype.val)
    (t := {s | s ∈ rndBinSeqs ∧ dom s ⊆ zfNat k})
    (fun s hs ↦ ⟨s.property, hs⟩) Subtype.val_injective.injOn (BinarySequence.finite_level k)
  exhaust s := by
    obtain ⟨m, hm⟩ := mem_omega_iff.mp
      (finSeqs_dom_mem_omega (rndBinSeqs_subset_finSeqs s.property))
    exact ⟨m, fun k hk ↦ show dom s.val ⊆ zfNat k from hm.symm ▸ zfNat_subset_iff.mpr hk⟩

private theorem all_points {X : Set (ℕ → Bool)} {P : ZFSet.{0} → Prop} :
    (∀ x ∈ cantor.subsetCode X, P x) ↔ ∀ x : X, P (cantor.enc x.val) := by
  rw [cantor.all_subset_iff, Subtype.forall]

private theorem ex_bounds {P : ZFSet.{0} → Prop} :
    (∃ f ∈ omegaFunsIn Set.univ, P f) ↔ ∃ f : ℕ → ℕ, P (nat.graph nat f) := by
  rw [← nat.ex_graph_iff nat]
  simp only [mem_omegaFunsIn, and_assoc]

end Cylinders

open Cylinders

/-- The bounded-length test is exactly Menger selection on a subspace of Cantor space. -/
theorem Menger.univ_iff (X : Set (ℕ → Bool)) :
    Menger Set.univ (cantor.subsetCode X) ↔ Wins .point .fin .sequence X := by
  rw [← (cantorBasis X).test_iff]
  unfold Menger Cylinders.Covers Selects CodedBasis.Test
  simp only [nat.all_iff, nat.ex_iff, all_points, ex_bounds, nat.apply_graph, cantorBasis,
    Subtype.exists, exists_prop, mem_ofPred_eq]
  rfl

/-- The rectangular test is exactly Menger selection on the topological product. -/
theorem MengerProduct.univ_iff (X Y : Set (ℕ → Bool)) :
    MengerProduct Set.univ (cantor.subsetCode X) (cantor.subsetCode Y) ↔
      Wins .point .fin .sequence (↥X × ↥Y) := by
  rw [← ((cantorBasis X).prod (cantorBasis Y)).test_iff]
  unfold MengerProduct CoversProduct SelectsProduct CodedBasis.Test
  simp only [nat.all_iff, nat.ex_iff, all_points, ex_bounds, nat.apply_graph, CodedBasis.prod,
    cantorBasis, Prod.exists, Prod.forall, Subtype.exists, exists_prop, mem_prod, mem_ofPred_eq]
  rfl

/-- Reading `Mp` in the universe gives productivity on all subspaces of the Cantor space. -/
theorem Mp.univ_iff_cantor : Mp (Set.univ : Set ZFSet.{0}) ↔
    ∀ X Y : Set (ℕ → Bool), Wins .point .fin .sequence X →
      Wins .point .fin .sequence Y → Wins .point .fin .sequence (↥X × ↥Y) := by
  rw [iff_cylinders]
  unfold MpCylinders
  simp only [cantor.pow.all_iff, show cantor.pow.enc = cantor.subsetCode from rfl,
    Menger.univ_iff, MengerProduct.univ_iff]

end TopologyByExample.Forcing.Internal
