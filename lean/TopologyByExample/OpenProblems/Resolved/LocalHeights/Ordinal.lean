/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.Axioms.Independence.DiamondStat
import TopologyByExample.OpenProblems.Resolved.LocalHeights.Rows
import TopologyByExample.Theorems.WeaklyUniformL.Construction
import Mathlib.Tactic

/-!
# A point-countable k-network with no point-countable cs* network

Use the left-separated label space with a weakly uniform base under
diamond for stationary systems. A closure argument at a countable
ordinal rules out a countable family capturing the vertical sequences.
This also rules out a presentation as a closed image of a metrizable
space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter TopologicalSpace Topology Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LocalHeights

open Space SpecialAronszajn CountableStages WeaklyUniformL Opit2Ch01To17

private theorem obstruction (u : Rules) (Q : Set (Set (Space Stage))) (hq : Q.Countable) :
    @Catches Stage u.space Q → False := by
  classical
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  let _ : TopologicalSpace Stage := u.space
  let Hit (A : Set (Space Stage)) (P : Packet) (a : Stage) :=
    (∃ k, dot a k ∈ A) ∧ ∀ p ∈ P.val, a ∉ u.U p
  have maybe (A : Set (Space Stage)) (P : Packet) :
      ∃ a, (∃ b, Hit A P b) → Hit A P a := by
    by_cases h : ∃ b, Hit A P b
    · obtain ⟨b, hb⟩ := h
      exact ⟨b, fun _ ↦ hb⟩
    exact ⟨Classical.arbitrary _, fun he ↦ (h he).elim⟩
  choose f hf using maybe
  let S (i : Stage) := ⋃ A ∈ Q, f A '' {P : Packet | P.val ⊆ through i}
  have hs (i : Stage) : (S i).Countable :=
    hq.biUnion fun A _ ↦ (packets_countable (through_countable i)).image _
  obtain ⟨E, he, hclosed⟩ := CountableStages.closed_club S hs
  obtain ⟨a⟩ := (inferInstance : Nonempty Stage)
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨δ, hδ, hδb⟩ := he.isCofinal b
  have hne : (Iio δ).Nonempty := ⟨a, hb.trans_le hδb⟩
  let T := {p ∈ below δ | δ ∉ u.U p}
  obtain ⟨n, hn⟩ := numbering T ((below_countable δ).mono (show T ⊆ below δ from
    fun _ h ↦ h.1))
  obtain ⟨m, hm⟩ := numbering Q hq
  let P (A : Set (Space Stage)) : Packet := ⟨_, hn (m A)⟩
  have old (A : Set (Space Stage)) (ha : A ∈ Q) : f A (P A) < δ := by
    obtain ⟨i, hi, ht⟩ := finite_bound (P A).prop (fun _ h ↦ h.1.1) hne
    exact hclosed δ hδ i hi (mem_iUnion₂.mpr ⟨A, ha, mem_image_of_mem _ ht⟩)
  let R := {A ∈ Q | ∃ k, dot δ k ∈ A}
  have hit (A : Set (Space Stage)) (ha : A ∈ R) :
      Hit A (P A) (f A (P A)) :=
    hf A _ ⟨δ, ha.2, fun _ h ↦ h.1.2⟩
  choose! k hk using fun A (ha : A ∈ R) ↦ (hit A ha).1
  let g (A : Set (Space Stage)) := dot (f A (P A)) (k A)
  have ho : IsOpen (g '' R)ᶜ := by
    refine open_iff.mpr fun _ z ↦ ?_
    by_cases hz : z < δ
    · obtain ⟨j, hj⟩ := Rules.skip_finite z (u.pair hz.ne)
      let p : Label := (z, j)
      have hp : p ∈ T := ⟨hz, fun h ↦ hj ⟨u.mem_U z j, h⟩⟩
      obtain ⟨l, hl⟩ := ((hm (n p)).image k).bddAbove
      refine ⟨u.U p, u.open_U p, u.mem_U z j, l + 1, ?_⟩
      rintro y hy ⟨A, ha, rfl⟩
      obtain ⟨hy', hle⟩ := dot_strip.mp hy
      have hlt : m A < n p := lt_of_not_ge fun h ↦ (hit A ha).2 p ⟨hp, h⟩ hy'
      exact Nat.not_lt.mpr (hl (mem_image_of_mem k ⟨ha.1, hlt.le⟩)) hle
    refine ⟨u.U (z, 0), u.open_U _, u.mem_U z _, 0, ?_⟩
    rintro y hy ⟨A, ha, rfl⟩
    have hl : z ≤ f A (P A) := u.row_bound _ (dot_strip.mp hy).1
    exact hz (hl.trans_lt (old A ha.1))
  intro hc
  have ht : top ∈ (g '' R)ᶜ := by rintro ⟨A, _, h⟩; cases h
  obtain ⟨A, ha, hsub, hd⟩ := hc _ ho ht δ
  exact hsub (hk A ⟨ha, hd⟩) (mem_image_of_mem g ⟨ha, hd⟩)

private theorem witness (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ∃ (D : Type) (_ : TopologicalSpace D), Nonempty D ∧ FirstCountableTopology D ∧
      LindelofSpace D ∧ (∃ B : Set (Set D), IsTopologicalBasis B ∧
        ∀ x, {A ∈ B | x ∈ A}.Countable) ∧
      ¬ ∃ Q : Set (Set (Space D)), Q.Countable ∧ Catches Q := by
  have : Infinite Stage := aleph0_le_mk_iff.mp (stages.symm ▸ aleph0_lt_aleph_one.le)
  obtain ⟨u⟩ := rules (diamondOn_of_diamondStat
    (h _ aleph0_lt_aleph_one isRegular_aleph_one) _ IsStationary.univ)
  let _ := u.space
  have := u.hereditary
  have hc (z : Stage) : {A ∈ range u.U | z ∈ A}.Countable := by
    apply ((through_countable z).image u.U).mono
    rintro _ ⟨⟨p, rfl⟩, hz⟩
    exact ⟨p, u.row_bound z hz, rfl⟩
  have hf : FirstCountableTopology Stage :=
    ⟨fun z ↦ HasCountableBasis.isCountablyGenerated ⟨u.basis.nhds_hasBasis (a := z), hc z⟩⟩
  refine ⟨Stage, u.space, inferInstance, hf, inferInstance, ⟨_, u.basis, hc⟩, ?_⟩
  rintro ⟨Q, hq, hQ⟩
  exact obstruction u Q hq hQ

/-- TBE-OP-1386 fails under diamond for stationary systems. -/
public theorem not_op1386 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ LiuTanakaFrechetPointCountableKNetworkNoSOmegaOne := by
  obtain ⟨D, _, _, _, _, ⟨_, hb, hc⟩, hn⟩ := witness h
  intro H
  obtain ⟨_, hp, hq⟩ := H (Space D) inferInstance inferInstance inferInstance
    (network hb hc) no_fan
  exact hn (of_cs hp hq)

/-- TBE-OP-1039 fails under diamond for stationary systems. -/
public theorem not_op1039 (h : OrdinalCombinatorics.DiamondForStationarySystems) :
    ¬ LiuTanakaFrechetStratifiablePointCountableKNetworkLasnev := by
  obtain ⟨D, _, _, _, _, ⟨_, hb, hc⟩, hn⟩ := witness h
  intro H
  obtain ⟨_, _, f, _, hf, hcl, hs⟩ := H (Space D) stratifiable inferInstance (network hb hc)
  exact hn (of_closed f hf hcl hs)

end TopologyByExample.OpenProblems.Resolved.LocalHeights
