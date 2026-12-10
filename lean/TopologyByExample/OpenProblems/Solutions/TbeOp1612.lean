/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.OpenProblems.Solutions.JonesTContinuous.Basic
import TopologyByExample.OpenProblems.Solutions.WeakSelections.Basic
import TopologyByExample.Spaces.NonUrysohn
import Mathlib.Topology.Instances.CantorSet
import Mathlib.Topology.Sets.Closeds

/-!
# Compact-hyperspace selections and total separation

Gutev and Nogura's Question 17 in *Open Problems in Topology II* uses total separation
by clopen sets. V. Gutev, *Weak orderability of second countable spaces*, Fund. Math.
196 (2007), 275–287, establishes that this hypothesis suffices. Cover the off-diagonal by products
of complementary clopens and pass to a countable subcover. The associated continuous
injection into Cantor space gives a continuous injection into the line. Choose the
unique minimizer of this real coordinate on each nonempty compact set.

The previous catalogue encoding only required connected components to be singletons.
We record the failure of this weaker variant as well.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch01To17

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1612

variable {X : Type*} [TopologicalSpace X]

/-- Countably many clopen tests separate the points of a second-countable totally
separated space and hence give a continuous injective real-valued function. -/
public theorem exists_continuous_real_injection [SecondCountableTopology X]
    [TotallySeparatedSpace X] : ∃ g : X → ℝ, Continuous g ∧ Function.Injective g := by
  classical
  let D : Set (X × X) := {p | p.1 ≠ p.2}
  let U (C : TopologicalSpace.Clopens X) : Set (X × X) := (C : Set X) ×ˢ (C : Set X)ᶜ
  have hcov : D ⊆ ⋃ C, U C := by
    rintro ⟨x,y⟩ hxy
    obtain ⟨V, hV, hx, hy⟩ := exists_isClopen_of_totally_separated hxy
    exact mem_iUnion.mpr ⟨⟨V, hV⟩, hx, hy⟩
  obtain ⟨c, hc⟩ := (HereditarilyLindelofSpace.isLindelof D).indexed_countable_subcover U
    (fun C => C.isClopen.isOpen.prod C.isClopen.compl.isOpen) hcov
  let g (x : X) (n : ℕ) : Bool := ((c n : Set X).boolIndicator x)
  have hg : Continuous g := continuous_pi fun n =>
    (continuous_boolIndicator_iff_isClopen _).mpr (c n).isClopen
  have hi : Function.Injective g := by
    intro x y h
    by_contra hxy
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc (show (x,y) ∈ D from hxy))
    apply hn.2
    exact ((c n : Set X).mem_iff_boolIndicator y).mpr
      ((congrFun h n).symm.trans (((c n : Set X).mem_iff_boolIndicator x).mp hn.1))
  exact ⟨fun x => (cantorSetHomeomorphNatToBool.symm (g x)).val,
    continuous_subtypeVal.comp (cantorSetHomeomorphNatToBool.symm.continuous.comp hg),
    Subtype.val_injective.comp (cantorSetHomeomorphNatToBool.symm.injective.comp hi)⟩

/-- A continuous real-valued injection gives a continuous selection of nonempty
compact sets, even when the inverse on its entire image is discontinuous. -/
public theorem selector_of_injection (g : X → ℝ) (hg : Continuous g)
    (hi : Function.Injective g) :
    ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val := by
  classical
  choose s hs hmin using fun K : CompactSubsetHyperspace X =>
    K.property.exists_isMinOn K.val.property.2 hg.continuousOn
  refine ⟨s, ?_, hs⟩
  have hsub {U : Set X} (hU : IsOpen U) :
      IsOpen {K : CompactSubsetHyperspace X | K.val.val ⊆ U} :=
    (WijsmanBaire.isOpen_upper hU).preimage continuous_subtypeVal
  have hhit {U : Set X} (hU : IsOpen U) :
      IsOpen {K : CompactSubsetHyperspace X | (K.val.val ∩ U).Nonempty} :=
    (WijsmanBaire.isOpen_lower hU).preimage continuous_subtypeVal
  rw [continuous_def]
  intro U hU
  rw [isOpen_iff_mem_nhds]
  intro K hK
  change s K ∈ U at hK
  by_cases hem : (K.val.val ∩ Uᶜ).Nonempty
  · obtain ⟨z, hz, hzmin⟩ := (K.property.inter_right hU.isClosed_compl).exists_isMinOn hem
      hg.continuousOn
    have hlt : g (s K) < g z := lt_of_le_of_ne (isMinOn_iff.mp (hmin K) _ hz.1)
      (fun h => hz.2 (hi h ▸ hK))
    obtain ⟨v, hsv, hvz⟩ := exists_between hlt
    have h1 : K.val.val ⊆ U ∪ g ⁻¹' Ioi v := by
      intro x hx
      by_cases hxU : x ∈ U
      · exact Or.inl hxU
      · exact Or.inr (hvz.trans_le (isMinOn_iff.mp hzmin _ ⟨hx, hxU⟩))
    have h2 : (K.val.val ∩ g ⁻¹' Iio v).Nonempty := ⟨s K, hs K, hsv⟩
    filter_upwards [(hsub (hU.union (isOpen_Ioi.preimage hg))).mem_nhds h1,
      (hhit (isOpen_Iio.preimage hg)).mem_nhds h2] with T hT ht
    obtain ⟨w, hw, hwv⟩ := ht
    rcases hT (hs T) with h | h
    · exact h
    · exact ((isMinOn_iff.mp (hmin T) _ hw).trans_lt hwv).not_ge h.le |>.elim
  · have hKU : K.val.val ⊆ U := by
      intro x hx
      by_contra hxU
      exact hem ⟨x, hx, hxU⟩
    filter_upwards [(hsub hU).mem_nhds hKU] with T hT using hT (hs T)

/-- The affirmative answer with the source's clopen separation hypothesis. -/
public theorem selector [SecondCountableTopology X] [TotallySeparatedSpace X] :
    ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val := by
  obtain ⟨g, hg, hi⟩ := exists_continuous_real_injection (X := X)
  exact selector_of_injection g hg hi

private theorem no_weak_selection : ¬ HasWeakSelection NonUrysohn := by
  rintro ⟨w, hw, hsym, hsel⟩
  let R (x y : NonUrysohn) := w (x,y) = x
  have hR : WeakSelections.IsTourn R := WeakSelections.isTourn_of_selection hsym hsel
  have hS : WeakSelections.Sep R := WeakSelections.sep_of_selection hw hsel
  have impossible (i j : Bool) (hne : i ≠ j)
      (hr : R (.pole i) (.pole j)) : False := by
    obtain ⟨U, hU, V, hV, hUV⟩ := hS _ _ hr (fun h => hne (NonUrysohn.pole.inj h))
    obtain ⟨N, _, hN⟩ := (NonUrysohn.hasBasis_nhds_pole i).mem_iff.mp hU
    obtain ⟨M, _, hM⟩ := (NonUrysohn.hasBasis_nhds_pole j).mem_iff.mp hV
    let b := max N M
    have hc (n : ℕ) (hn : b ≤ n) :
        NonUrysohn.mid n ∈ closure U ∧ NonUrysohn.mid n ∈ closure V :=
      ⟨closure_mono hN (NonUrysohn.mid_mem_closure_poleNhd ((le_max_left ..).trans hn)),
       closure_mono hM (NonUrysohn.mid_mem_closure_poleNhd ((le_max_right ..).trans hn))⟩
    have hclosed : closure U ×ˢ closure V ⊆ {p : NonUrysohn × NonUrysohn | R p.1 p.2} := by
      rw [← closure_prod_eq]
      exact closure_minimal (fun p hp => (hUV p.1 hp.1 p.2 hp.2).1) (hS.isClosed_graph hR)
    have h0 := hc b le_rfl
    have h1 := hc (b+1) (Nat.le_succ _)
    have h := hR.antisymm (.mid b) (.mid (b+1))
      (hclosed (a := (.mid b, .mid (b+1))) ⟨h0.1, h1.2⟩)
      (hclosed (a := (.mid (b+1), .mid b)) ⟨h1.1, h0.2⟩)
    exact (Nat.lt_succ_self b).ne (NonUrysohn.mid.inj h)
  rcases hR.total (.pole false) (.pole true) with h | h
  · exact impossible false true (by decide) h
  · exact impossible true false (by decide) h

/-- Replacing total separation by Mathlib's total disconnectedness makes the assertion false. -/
public theorem not_component_variant :
    ¬ ∀ (X : Type) [TopologicalSpace X], Infinite X → T2Space X → SecondCountableTopology X →
      TotallyDisconnectedSpace X →
      ∃ s : CompactSubsetHyperspace X → X, Continuous s ∧ ∀ K, s K ∈ K.val.val := by
  intro h
  have hinf : Infinite NonUrysohn := Infinite.of_injective NonUrysohn.mid
    (fun _ _ => NonUrysohn.mid.inj)
  obtain ⟨s, hs, hsel⟩ := h NonUrysohn hinf inferInstance inferInstance inferInstance
  let pair (p : NonUrysohn × NonUrysohn) : CompactSubsetHyperspace NonUrysohn :=
    ⟨JonesTContinuous.vpair p, ((Set.finite_singleton p.2).insert p.1).isCompact⟩
  apply no_weak_selection
  refine ⟨s ∘ pair, hs.comp (JonesTContinuous.continuous_vpair.subtype_mk _), ?_, ?_⟩
  · intro x y
    apply congrArg s
    apply Subtype.ext
    apply Subtype.ext
    exact Set.pair_comm x y
  · intro x y
    exact hsel (pair (x,y))

/-- Gutev and Nogura's Question 17, with clopen separation as defined in their chapter. -/
public theorem proved : GutevNoguraSecondCountableTotallyDisconnectedCompactSelection := by
  intro X _ _ _ _ _
  exact selector

end TopologyByExample.OpenProblems.Solutions.TbeOp1612
