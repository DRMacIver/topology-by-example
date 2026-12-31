/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTwoKSubgroup
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CantorCompacta
import TopologyByExample.Theorems.AlphaTwoUpgradeDyadic
import TopologyByExample.Theorems.PolishSpacesExamples
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# The Cantor set obstruction to k-Menger groups

A nontrivial convergent sequence gives an infinite compact subgroup
in a nonarchimedean Hausdorff k-Menger group. Such a subgroup is
uncountable and contains a copy of the Cantor set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha.CompactTails

open CoverGames

universe u


variable {G : Type u} [TopologicalSpace G] [AddGroup G] [T2Space G]

private theorem finite [IsTopologicalAddGroup G] [CompactSpace G] [Countable G] :
    Finite G := by
  obtain ⟨a, b, hb⟩ := nonempty_interior_of_iUnion_of_closed (f := fun a : G ↦ ({a} : Set G))
    (fun _ ↦ isClosed_singleton) (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x, rfl⟩)
  have hba : b = a := interior_subset hb
  have ha : IsOpen ({a} : Set G) := by
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro _ rfl
    exact mem_interior_iff_mem_nhds.mp (hba ▸ hb)
  have : DiscreteTopology G := (AddAction.IsPretransitive.discreteTopology_iff G a).mpr ha
  exact finite_of_compact_of_discrete

variable [NonarchimedeanAddGroup G]

/-- A converging injection forces an uncountable compact subgroup. -/
theorem uncountable (h : Wins .compact .fin .sequence G)
    (hs : HasNontrivialConvergentSequence G) :
    ∃ K : AddSubgroup G, IsCompact (K : Set G) ∧ ¬ Countable K := by
  obtain ⟨s, x, hi, ht⟩ := hs.out
  let t (n) := s n - x
  have hh : Tendsto t atTop (𝓝 0) := by
    simpa [t] using ht.sub (tendsto_const_nhds (x := x))
  obtain ⟨n, hn⟩ := compact_tail h hh
  let K := tail t n
  have : CompactSpace K := isCompact_iff_compactSpace.mp hn
  refine ⟨K, hn, fun hc ↦ ?_⟩
  let e (i : ℕ) : K := ⟨t (n + i), tail_mem (Nat.le_add_right n i)⟩
  have he : Injective e := fun i j hij ↦ Nat.add_left_cancel
    (hi (sub_left_inj.mp (show s (n + i) - x = s (n + j) - x from congrArg Subtype.val hij)))
  have : Finite K := finite
  have : Finite ℕ := Finite.of_injective e he
  exact _root_.not_finite ℕ

/-- With a converging injection the group has a Cantor subspace. -/
theorem cantor (h : Wins .compact .fin .sequence G) (hs : HasNontrivialConvergentSequence G) :
    ContainsCantorSet G := by
  obtain ⟨K, hk, hu⟩ := uncountable h hs
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : AdmitsTopologicalGroupStructure K :=
    PolishSpaces.admitsTopologicalGroupStructure_of_addGroup
  have : DyadicSpace K := CompactGroup.dyadic_of_admits
  exact (ContainsCantorSet.of_dyadic hu).embedding IsEmbedding.subtypeVal

/-- If there is no Cantor set, all five α-properties hold. -/
theorem one (h : Wins .compact .fin .sequence G) (hc : ¬ ContainsCantorSet G) :
    Space .one G := of_no_sequence fun hs ↦ hc (cantor h hs)

/-- In particular countable such groups have α₁. -/
theorem one_of_countable [Countable G] (h : Wins .compact .fin .sequence G) :
    Space .one G := by
  apply of_no_sequence
  intro hs
  obtain ⟨K, -, hn⟩ := uncountable h hs
  exact hn inferInstance

end TopologyByExample.Alpha.CompactTails
