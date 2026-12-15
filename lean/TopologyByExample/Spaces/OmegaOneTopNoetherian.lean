/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.WellOrderUpperSets

/-!
# The countable ordinals with an upper-set endpoint

The countable ordinals with an extra endpoint `⊤`, with the topology whose open sets are the
upper sets, a set containing `⊤` being open only when it also contains a countable ordinal.
The endpoint has uncountable cofinality, so countable intersections of open sets are open
(the space is a P-space), while the order on the space is recovered from the topology (it is
rigid) and every subspace is compact (it is Noetherian). Because every neighbourhood of `⊤`
contains a tail of the ordinals but no countable set of ordinals has `⊤` in its closure, the
space is not countably tight, hence neither sequential, Fréchet–Urysohn nor first countable.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- The countable ordinals `OmegaOne` with an endpoint `⊤` added, with the topology whose
open sets are the upper sets `U` such that `⊤ ∈ U` implies that `U` contains a countable
ordinal. It is a type synonym for `WithTop OmegaOne`. -/
def OmegaOneTopNoetherian : Type := WithTop OmegaOne

namespace OmegaOneTopNoetherian

noncomputable instance instLinearOrder : LinearOrder OmegaOneTopNoetherian :=
  inferInstanceAs (LinearOrder (WithTop OmegaOne))

instance instWellFoundedLT : WellFoundedLT OmegaOneTopNoetherian :=
  inferInstanceAs (WellFoundedLT (WithTop OmegaOne))

instance instOrderTop : OrderTop OmegaOneTopNoetherian :=
  inferInstanceAs (OrderTop (WithTop OmegaOne))

/-- The countable ordinal `a`, as a point of the space. -/
def coe (a : OmegaOne) : OmegaOneTopNoetherian := WithTop.some a

theorem coe_le_coe {a b : OmegaOne} : coe a ≤ coe b ↔ a ≤ b := WithTop.coe_le_coe

theorem coe_le_top (a : OmegaOne) : coe a ≤ ⊤ := le_top

theorem coe_injective : Function.Injective coe := WithTop.coe_injective

/-- Every point is either `⊤` or a countable ordinal. -/
theorem eq_top_or_exists_coe (x : OmegaOneTopNoetherian) : x = ⊤ ∨ ∃ a, x = coe a :=
  WithTop.recTopCoe (motive := fun x : WithTop OmegaOne ↦ x = ⊤ ∨ ∃ a, x = WithTop.some a)
    (Or.inl rfl) (fun a ↦ Or.inr ⟨a, rfl⟩) x

/-- The topology: the upper sets which contain a countable ordinal whenever they contain `⊤`. -/
instance instTopologicalSpace : TopologicalSpace OmegaOneTopNoetherian where
  IsOpen U := IsUpperSet U ∧ (⊤ ∈ U → ∃ a : OmegaOne, coe a ∈ U)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨max a b, hU.1 (coe_le_coe.mpr (le_max_left _ _)) ha,
      hV.1 (coe_le_coe.mpr (le_max_right _ _)) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion (fun U h ↦ (hS U h).1), fun h ↦ ?_⟩
    obtain ⟨U, hU, ht⟩ := mem_sUnion.mp h
    obtain ⟨a, ha⟩ := (hS U hU).2 ht
    exact ⟨a, mem_sUnion.mpr ⟨U, hU, ha⟩⟩

theorem isOpen_Ici_coe (a : OmegaOne) : IsOpen (Ici (coe a)) :=
  ⟨IsUpperSet.Ici _, fun _ ↦ ⟨a, self_mem_Ici⟩⟩

/-- The space is Noetherian. -/
instance instNoetherianSpace : NoetherianSpace OmegaOneTopNoetherian :=
  noetherianSpace_of_isOpen_isUpperSet fun _ ho ↦ ho.1

/-- The space is rigid. -/
instance instRigidSpace : RigidSpace OmegaOneTopNoetherian := by
  apply rigidSpace_of_le_iff_forall_isOpen
  intro x y
  refine ⟨fun h _ ho ↦ ho.1 h, fun h ↦ ?_⟩
  rcases eq_top_or_exists_coe x with rfl | ⟨a, rfl⟩
  · rcases eq_top_or_exists_coe y with rfl | ⟨b, rfl⟩
    · exact le_rfl
    · obtain ⟨a, ha⟩ := exists_gt b
      exact (ha.not_ge (coe_le_coe.mp (h _ (isOpen_Ici_coe a) (mem_Ici.mpr le_top)))).elim
  · exact h _ (isOpen_Ici_coe a) self_mem_Ici

/-- The space is a P-space: a countable family of countable ordinals is bounded. -/
instance instPSpace : PSpace OmegaOneTopNoetherian where
  isOpen_of_isGδ := by
    intro S h
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    refine ⟨isUpperSet_iInter (fun n ↦ (ho n).1), fun ht ↦ ?_⟩
    choose a ha using fun n ↦ (ho n).2 (mem_iInter.mp ht n)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    exact ⟨b, mem_iInter.mpr fun n ↦
      (ho n).1 (coe_le_coe.mpr (hb (mem_range_self n))) (ha n)⟩

/-- The space is hereditarily Lindelöf. -/
instance instHereditarilyLindelofSpace : HereditarilyLindelofSpace OmegaOneTopNoetherian :=
  SizeTwoGapResolutions.hereditarilyLindelofSpace_of_noetherian

/-- The space is locally compact: every subspace is compact. -/
instance instLocallyCompactSpace : LocallyCompactSpace OmegaOneTopNoetherian where
  local_compact_nhds _ N h :=
    ⟨N, h, subset_rfl, noetherianSpace_iff_isCompact.mp inferInstance N⟩

/-- The space is core-compact. -/
instance instCoreCompactSpace : CoreCompactSpace OmegaOneTopNoetherian :=
  coreCompactSpace_of_locallyCompactSpace

/-- The space is not countably tight: `⊤` lies in the closure of the countable ordinals, but not
in the closure of any countable set of them. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace OmegaOneTopNoetherian := by
  intro h
  let S := range coe
  have ht : ⊤ ∈ closure S := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨a, ha⟩ := ho.2 hu
    exact ⟨_, ha, mem_range_self a⟩
  obtain ⟨C, hc, hcnt, ht⟩ := h.out S ⊤ ht
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (hcnt.preimage (f := coe) coe_injective)
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨x, hx, hxc⟩ := mem_closure_iff.mp ht _ (isOpen_Ici_coe a) (mem_Ici.mpr le_top)
  obtain ⟨c, rfl⟩ := hc hxc
  exact ha.not_ge ((coe_le_coe.mp hx).trans (hb hxc))

/-- The space is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace OmegaOneTopNoetherian :=
  fun _ ↦ not_countablyTightSpace CompactHausdorff.sequential_countablyTight

/-- The space is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace OmegaOneTopNoetherian :=
  fun _ ↦ not_sequentialSpace inferInstance

/-- The space is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology OmegaOneTopNoetherian :=
  fun _ ↦ not_sequentialSpace inferInstance

end OmegaOneTopNoetherian

end TopologyByExample
