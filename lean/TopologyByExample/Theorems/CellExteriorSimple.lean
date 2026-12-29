/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellFundamentalGroup
import TopologyByExample.Theorems.CWComplexExclusionsBase
import Mathlib.Topology.Connected.LocallyPathConnected
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Simple connectedness after removing a top cell

If a cell of dimension at least three is attached to a closed subset,
simple connectedness of the whole CW-complex forces simple connectedness
of that subset. The punctured cell supplies the connected overlap.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CWComplexes

variable {X : Type*} [TopologicalSpace X]

private theorem connected_piece [ConnectedSpace X] {U V : Set X} (hu : IsOpen U)
    (hv : IsOpen V) (hc : U ∪ V = univ) (ht : IsConnected (U ∩ V)) : IsConnected U := by
  refine ⟨ht.nonempty.mono inter_subset_left, fun S T hs ht' hst hS hT ↦ ?_⟩
  by_contra hn
  have touch {P Q : Set X} (hp : IsOpen P) (hq : IsOpen Q)
      (hs : U ⊆ P ∪ Q) (hp' : (U ∩ P).Nonempty) (hq' : (U ∩ Q).Nonempty)
      (hd : ¬(U ∩ (P ∩ Q)).Nonempty) : (U ∩ V ∩ Q).Nonempty := by
    have he : univ ⊆ (P ∪ V) ∪ (U ∩ Q) := by
      rw [← hc]
      rintro x (hx|hx)
      · exact (hs hx).elim (fun h ↦ Or.inl (Or.inl h)) (fun h ↦ Or.inr ⟨hx,h⟩)
      · exact Or.inl (Or.inr hx)
    obtain ⟨x, hx, hpx⟩ := hp'
    obtain ⟨y, hy⟩ := hq'
    obtain ⟨z, -, hz, hzu, hzq⟩ := isConnected_univ.isPreconnected _ _ (hp.union hv)
      (hu.inter hq) he ⟨x, trivial, Or.inl hpx⟩ ⟨y, trivial, hy⟩
    exact ⟨z, ⟨hzu, hz.resolve_left (fun h ↦ hd ⟨z, hzu, h, hzq⟩)⟩, hzq⟩
  have h₁ := touch hs ht' hst hS hT hn
  have h₂ := touch ht' hs (by rwa [union_comm]) hT hS (by rwa [inter_comm T S])
  obtain ⟨z, hz, hz'⟩ := ht.isPreconnected _ _ hs ht' (inter_subset_left.trans hst) h₂ h₁
  exact hn ⟨z, hz.1, hz'⟩

variable [T2Space X] [CWComplexSpace X] [SimplyConnectedSpace X] {A : Set X} {n : ℕ}

/-- Simple connectedness passes to the closed complement of an open cell
of dimension at least three. -/
theorem CellAttach.simple_exterior (a : CellAttach X A (n + 3)) : SimplyConnectedSpace A := by
  have := cw_locallyPathConnected (X := X)
  have hu : IsOpen ({a.center}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hc : {a.center}ᶜ ∪ Aᶜ = (univ : Set X) := by
    apply eq_univ_of_forall
    intro x
    by_cases h : x = a.center
    · exact Or.inr (h.symm ▸ a.center_mem_compl)
    · exact Or.inl h
  have hp := connected_piece hu a.isClosed_A.isOpen_compl hc
    a.puncturedCell_simplyConnected.isPathConnected.isConnected
  have := isPathConnected_iff_pathConnectedSpace.mp (hu.isConnected_iff_isPathConnected.mp hp)
  have := pathConnectedSpace_of_homotopyEquiv a.puncturedHomotopyEquiv.symm
  rw [simply_connected_iff_loops_nullhomotopic]
  refine ⟨inferInstance, fun x γ ↦ ?_⟩
  have h : (.of ⟦γ⟧ : FundamentalGroup A x) = 1 :=
    (a.fundamentalGroup_inclusion x).injective (Subsingleton.elim _ _)
  exact Quotient.exact (congrArg CategoryTheory.End.asHom h)

assert_standard_axioms CellAttach.simple_exterior

end TopologyByExample.CWComplexes
