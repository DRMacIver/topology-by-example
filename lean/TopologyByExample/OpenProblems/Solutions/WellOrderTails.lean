/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Spaces.CuratedPruningPass2Spaces
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Noetherian spaces on well-orders

All opens are upper sets and distinguish the order. On the countable ordinals
with an extra endpoint, the endpoint has uncountable cofinality. Requiring
its neighborhoods to contain an ordinal keeps countable intersections open
and destroys countable tightness.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.WellOrderTails

open FrontierMined

variable {I : Type} [LinearOrder I] [WellFoundedLT I] [TopologicalSpace I]

private theorem noeth (upper : ∀ U : Set I, IsOpen U → IsUpperSet U) : NoetherianSpace I := by
  rw [noetherianSpace_iff_isCompact]
  intro S
  rcases S.eq_empty_or_nonempty with rfl | hn
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.2 fun V hV hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (wellFounded_lt.min_mem S hn))
  classical
  refine ⟨{i}, fun x hx ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  exact upper _ (hV i) (le_of_not_gt (wellFounded_lt.not_lt_min S hx)) hi

private theorem rigid (le : ∀ x y : I, x ≤ y ↔ ∀ U : Set I, IsOpen U → x ∈ U → y ∈ U) :
    RigidSpace I := by
  have mono (f : I ≃ₜ I) {x y} (h : x ≤ y) : f x ≤ f y :=
    (le _ _).mpr fun U ho hx ↦ (le _ _).mp h _ (ho.preimage f.continuous) hx
  have inc (f : I ≃ₜ I) (x : I) : x ≤ f x := by
    induction x using WellFoundedLT.induction with
    | ind x ih =>
      by_contra! h
      have := mono f.symm (ih (f x) h)
      simp only [Homeomorph.symm_apply_apply] at this
      exact h.not_ge this
  refine ⟨fun f ↦ Homeomorph.ext fun x ↦ le_antisymm ?_ (inc f x)⟩
  simpa using inc f.symm (f x)

omit [LinearOrder I] [WellFoundedLT I] in
private theorem hl [NoetherianSpace I] : HereditarilyLindelofSpace I :=
  ⟨fun S _ ↦ (noetherianSpace_iff_isCompact.mp ‹_› S).isLindelof⟩

section Alex

open Topology.IsUpperSet

variable (A : Type) [LinearOrder A] [WellFoundedLT A]

local instance : LinearOrder (Topology.WithUpperSet A) := inferInstanceAs (LinearOrder A)

private theorem alexNoeth : NoetherianSpace (Topology.WithUpperSet A) := by
  have : WellFoundedLT (Topology.WithUpperSet A) := inferInstanceAs (WellFoundedLT A)
  exact noeth fun _ ho ↦ isOpen_iff_isUpperSet.mp ho

private theorem alexRigid : RigidSpace (Topology.WithUpperSet A) := by
  have : WellFoundedLT (Topology.WithUpperSet A) := inferInstanceAs (WellFoundedLT A)
  apply rigid
  intro x y
  exact ⟨fun h _ ho ↦ isOpen_iff_isUpperSet.mp ho h, fun h ↦
    h _ (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)) self_mem_Ici⟩

private abbrev Big := Topology.WithUpperSet SupercontinuumWellOrder

private theorem big : 2 ^ 𝔠 < #Big := SupercontinuumWellOrder.card_gt

private theorem weight : ¬WeightAtMostContinuum Big := by
  intro h
  obtain ⟨B, hb, hc⟩ := h.out
  have mem (x : Big) : Ici x ∈ B := by
    obtain ⟨U, hU, hx, hu⟩ := hb.exists_subset_of_mem_open (self_mem_Ici (a := x))
      (isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x))
    rwa [show Ici x = U from Subset.antisymm
      (fun _ hy ↦ isOpen_iff_isUpperSet.mp (hb.isOpen hU) hy hx) hu]
  have i : #Big ≤ #B := mk_le_of_injective (f := fun x ↦ (⟨Ici x, mem x⟩ : B)) fun _ _ he ↦
    Ici_injective (congrArg Subtype.val he)
  exact (big.trans_le (i.trans hc)).not_ge (cantor 𝔠).le

private instance : NoetherianSpace Big := alexNoeth _
private instance : RigidSpace Big := alexRigid _
private instance : HereditarilyLindelofSpace Big := hl
private instance : PSpace Big where
  isOpen_of_isGδ := by
    intro S hs
    obtain ⟨U, ho, rfl⟩ := hs.eq_iInter_nat
    exact isOpen_iff_isUpperSet.mpr (isUpperSet_iInter fun n ↦ isOpen_iff_isUpperSet.mp (ho n))

end Alex

private structure Line where
  val : ℝ

open scoped Classical in
private noncomputable instance : LinearOrder Line := linearOrderOfSTO WellOrderingRel

private instance : WellFoundedLT Line :=
  ⟨(IsWellOrder.wf (α := Line) (r := WellOrderingRel)).apply⟩

private theorem continuum_example : Curated100Frontier10946 := by
  let e : Line ≃ ℝ := ⟨Line.val, Line.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  exact ⟨Topology.WithUpperSet Line, inferInstance,
    (mk_congr e).trans mk_real, alexNoeth Line, alexRigid Line⟩

private abbrev Last := WithTop OmegaOne

local instance lastTopology : TopologicalSpace Last where
  IsOpen U := IsUpperSet U ∧ (⊤ ∈ U → ∃ a : OmegaOne, (a : Last) ∈ U)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨max a b, hU.1 (WithTop.coe_le_coe.mpr (le_max_left _ _)) ha,
      hV.1 (WithTop.coe_le_coe.mpr (le_max_right _ _)) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion (fun U h ↦ (hS U h).1), fun h ↦ ?_⟩
    obtain ⟨U, hU, ht⟩ := mem_sUnion.mp h
    obtain ⟨a, ha⟩ := (hS U hU).2 ht
    exact ⟨a, mem_sUnion.mpr ⟨U, hU, ha⟩⟩

private theorem tail (a : OmegaOne) : IsOpen (Ici (a : Last)) :=
  ⟨IsUpperSet.Ici _, fun _ ↦ ⟨a, self_mem_Ici⟩⟩

private instance : NoetherianSpace Last := noeth fun _ ho ↦ ho.1

private instance : RigidSpace Last := by
  apply rigid
  intro x y
  refine ⟨fun h _ ho ↦ ho.1 h, fun h ↦ ?_⟩
  induction x using WithTop.recTopCoe with
  | coe a => exact h _ (tail a) self_mem_Ici
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact le_rfl
    | coe b =>
      obtain ⟨a, ha⟩ := exists_gt b
      exact (ha.not_ge (WithTop.coe_le_coe.mp (h _ (tail a) (mem_Ici.mpr le_top)))).elim

private instance : PSpace Last where
  isOpen_of_isGδ := by
    intro S h
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    refine ⟨isUpperSet_iInter (fun n ↦ (ho n).1), fun ht ↦ ?_⟩
    choose a ha using fun n ↦ (ho n).2 (mem_iInter.mp ht n)
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
    exact ⟨b, mem_iInter.mpr fun n ↦
      (ho n).1 (WithTop.coe_le_coe.mpr (hb (mem_range_self n))) (ha n)⟩

private instance : HereditarilyLindelofSpace Last := hl

private instance : LocallyCompactSpace Last where
  local_compact_nhds _ N h := ⟨N, h, subset_rfl, noetherianSpace_iff_isCompact.mp inferInstance N⟩

private instance : CoreCompactSpace Last := coreCompactSpace_of_locallyCompactSpace

private theorem tight : ¬CountablyTightSpace Last := by
  intro h
  let S := range (fun a : OmegaOne ↦ (a : Last))
  have ht : ⊤ ∈ closure S := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨a, ha⟩ := ho.2 hu
    exact ⟨_, ha, mem_range_self a⟩
  obtain ⟨C, hc, hcnt, ht⟩ := h.out S ⊤ ht
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable
    (hcnt.preimage (f := fun a : OmegaOne ↦ (a : Last)) WithTop.coe_injective)
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨x, hx, hxc⟩ := mem_closure_iff.mp ht _ (tail a) (mem_Ici.mpr le_top)
  obtain ⟨c, rfl⟩ := hc hxc
  exact ha.not_ge ((WithTop.coe_le_coe.mp hx).trans (hb hxc))

private theorem seq : ¬SequentialSpace Last :=
  fun _ ↦ tight CompactHausdorff.sequential_countablyTight

private theorem frechet : ¬FrechetUrysohnSpace Last := fun _ ↦ seq inferInstance
private theorem first : ¬FirstCountableTopology Last := fun _ ↦ seq inferInstance

public section

/-- TBE-OP-9759. Noetherian, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op9759 : Curated100Frontier9759 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10194. Alexandrov, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10194 : Curated100Frontier10194 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10216. First countable, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10216 : Curated100Frontier10216 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10340. Noetherian, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10340 : Curated100Frontier10340 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10596. Hereditarily Lindelöf, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10596 : Curated100Frontier10596 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10597. Hereditarily Lindelöf, rigid, weight exceeding $\mathfrak{c}$. -/
theorem op10597 : Curated100Frontier10597 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10649. Alexandrov, hereditarily Lindelöf, weight exceeding $\mathfrak{c}$. -/
theorem op10649 : Curated100Frontier10649 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10775. Noetherian, rigid, cardinality at least $\mathfrak{c}$. -/
theorem op10775 : Curated100Frontier10775 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, (lt_trans (cantor _) big).not_gt⟩

/-- TBE-OP-10844. First countable, Noetherian, weight exceeding $\mathfrak{c}$. -/
theorem op10844 : Curated100Frontier10844 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10864. Noetherian, P-space, weight exceeding $\mathfrak{c}$. -/
theorem op10864 : Curated100Frontier10864 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, weight⟩

/-- TBE-OP-10881. Hereditarily Lindelöf, rigid, cardinality exceeding $2^{\mathfrak{c}}$. -/
theorem op10881 : Curated100Frontier10881 :=
  ⟨Big, inferInstance, inferInstance, inferInstance, big.not_ge⟩

/-- TBE-OP-10946. Cardinality equal to $\mathfrak{c}$, Noetherian, rigid. -/
theorem op10946 : Curated100Frontier10946 :=
  continuum_example

/-- TBE-OP-7926. Noetherian, rigid, uncountable tightness. -/
theorem op7926 : Curated100Frontier7926 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-8127. Core-compact, P-space, not first countable. -/
theorem op8127 : Curated100Frontier8127 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8398. Locally compact, P-space, not first countable. -/
theorem op8398 : Curated100Frontier8398 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-8798. Core-compact, P-space, not Fréchet–Urysohn. -/
theorem op8798 : Curated100Frontier8798 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8811. Noetherian, P-space, not sequential. -/
theorem op8811 : Curated100Frontier8811 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8812. Noetherian, rigid, not sequential. -/
theorem op8812 : Curated100Frontier8812 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-8893. Noetherian, P-space, not Fréchet–Urysohn. -/
theorem op8893 : Curated100Frontier8893 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-8936. Locally compact, P-space, not Fréchet–Urysohn. -/
theorem op8936 : Curated100Frontier8936 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9009. Noetherian, P-space, uncountable tightness. -/
theorem op9009 : Curated100Frontier9009 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9085. Locally compact, P-space, uncountable tightness. -/
theorem op9085 : Curated100Frontier9085 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9130. Locally compact, P-space, not sequential. -/
theorem op9130 : Curated100Frontier9130 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9135. Noetherian, rigid, not Fréchet–Urysohn. -/
theorem op9135 : Curated100Frontier9135 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, frechet⟩

/-- TBE-OP-9165. Noetherian, P-space, not first countable. -/
theorem op9165 : Curated100Frontier9165 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9392. Core-compact, P-space, not sequential. -/
theorem op9392 : Curated100Frontier9392 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, seq⟩

/-- TBE-OP-9584. Hereditarily Lindelöf, rigid, uncountable tightness. -/
theorem op9584 : Curated100Frontier9584 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

/-- TBE-OP-9728. Noetherian, rigid, not first countable. -/
theorem op9728 : Curated100Frontier9728 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, first⟩

/-- TBE-OP-9903. Core-compact, P-space, uncountable tightness. -/
theorem op9903 : Curated100Frontier9903 :=
  ⟨Last, inferInstance, inferInstance, inferInstance, tight⟩

end

end TopologyByExample.OpenProblems.Solutions.WellOrderTails
