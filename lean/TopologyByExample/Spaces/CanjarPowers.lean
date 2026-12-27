/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CanjarBasic
public import TopologyByExample.Theorems.ReznichenkoUltrafilter
public import TopologyByExample.Theorems.OmegaSelectionPowers
import TopologyByExample.Theorems.LeafBundle006
import all TopologyByExample.Theorems.ReznichenkoUltrafilter

/-!
# The finite powers of an ultrafilter in Cantor space

Following Chodounský, Repovš and Zdomskyy, use the continuous map
which adds the same filter member to each of a tuple of arbitrary sets.
Every finite tuple of filter members contains its common intersection.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Canjar

open CoverGames ReznichenkoUltrafilter

/-- A power of the ultrafilter subspace, with the product topology. -/
abbrev Power (p : Ultrafilter ℕ) (J : Type) := J → Space p

variable {p : Ultrafilter ℕ} {J : Type}

/-- The characteristic function of any member is a point of the subspace. -/
theorem point {s : Set ℕ} (hs : s ∈ p) : ∃ x : Space p, ones x.val = s := by
  classical
  let y : Bits := fun n ↦ decide (n ∈ s)
  have he : ones y = s := by ext; simp [ones, y]
  have hm : ones y ∈ p := he.symm ▸ hs
  exact ⟨⟨y, hm⟩, he⟩

/-- Add a fixed member to each of a tuple of arbitrary subsets of the naturals. -/
def merge (u : Space p × (J → Bits)) : Power p J := fun j ↦
  ⟨fun n ↦ u.1.val n || u.2 j n, mem_of_superset (f := p.toFilter) u.1.property (by
    intro n hn
    change u.1.val n = true at hn
    change (u.1.val n || u.2 j n) = true
    simp [hn])⟩

/-- The union map is continuous coordinatewise. -/
theorem continuous_merge : Continuous (merge (p := p) (J := J)) := by
  have hc : Continuous (fun b : Bool × Bool ↦ b.1 || b.2) := continuous_of_discreteTopology
  apply continuous_pi
  intro j
  apply Continuous.subtype_mk
  apply continuous_pi
  intro n
  have h₁ : Continuous (fun u : Space p × (J → Bits) ↦ u.1.val n) :=
    (continuous_apply n).comp (continuous_subtypeVal.comp continuous_fst)
  have h₂ : Continuous (fun u : Space p × (J → Bits) ↦ u.2 j n) :=
    (continuous_apply n).comp ((continuous_apply j).comp continuous_snd)
  exact hc.comp (h₁.prodMk h₂)

/-- The map hits every finite tuple of ultrafilter members. -/
theorem surjective_merge [Finite J] : Surjective (merge (p := p) (J := J)) := by
  intro y
  have ha : (⋂ j, ones (y j).val) ∈ p.toFilter := iInter_mem.mpr fun j ↦ (y j).property
  obtain ⟨x, hx⟩ := point (p := p) ha
  refine ⟨(x, fun j ↦ (y j).val), funext fun j ↦ Subtype.ext (funext fun n ↦ ?_)⟩
  change (x.val n || (y j).val n) = (y j).val n
  cases ht : x.val n with
  | false => simp
  | true =>
    have hm : n ∈ ones x.val := ht
    rw [hx] at hm
    have he : (y j).val n = true := mem_iInter.mp hm j
    simp [he]

/-- Finite powers preserve the Menger property of ultrafilter subspaces. -/
theorem menger_power [Finite J] (h : Wins .point .fin .sequence (Space p)) :
    Wins .point .fin .sequence (Power p J) :=
  SatX3.wins_of_surjective continuous_merge surjective_merge (SatX3.wins_prod_compact h)

/-- Since the finite powers are Menger, each of them is even ω-Menger. -/
theorem omega_menger_power [Finite J] (h : Wins .point .fin .sequence (Space p)) :
    Wins .omega .fin .sequence (Power p J) :=
  (omega_selection_of_fin fun _ ↦ menger_power h).omega_power J

/-- A nonempty power continuously maps onto the original subspace. -/
theorem of_power [Nonempty J] (h : Wins .point .fin .sequence (Power p J)) :
    Wins .point .fin .sequence (Space p) := by
  obtain ⟨j⟩ := ‹Nonempty J›
  exact SatX3.wins_of_surjective (continuous_apply j) (fun x ↦ ⟨fun _ ↦ x, rfl⟩) h

end TopologyByExample.Canjar
