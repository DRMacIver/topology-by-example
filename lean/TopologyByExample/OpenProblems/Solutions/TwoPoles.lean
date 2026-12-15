/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.KCSquare

/-!
# The one-point Lindelöf extension of a discrete space with its limit point doubled

Isolate all reals except 0 and 1. At either of these two points take the
cocountable neighbourhoods. The space is a T₁ P-space, so its compact sets
are finite, but the two poles cannot be separated. Every space with only
finitely many nonisolated points is hereditarily paracompact.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TwoPoles

open FrontierMined

private theorem para {Y : Type} [TopologicalSpace Y] {P : Set Y}
    (hf : P.Finite) (hi : ∀ y ∉ P, IsOpen ({y} : Set Y)) : ParacompactSpace Y := by
  classical
  refine ⟨fun ι U ho hcov ↦ ?_⟩
  choose a ha using fun y : Y ↦ mem_iUnion.mp (show y ∈ ⋃ i, U i by rw [hcov]; trivial)
  let V := ⋃ y ∈ P, U (a y)
  let F (y : Y) := if y ∈ P then U (a y) else if y ∈ V then ∅ else {y}
  have hsub (y : Y) : F y ⊆ U (a y) := by
    unfold F
    split_ifs <;> simp [ha]
  have hp : P ⊆ V := fun y hy ↦ mem_iUnion₂.mpr ⟨y,hy,ha y⟩
  have hv : IsOpen V := isOpen_biUnion fun _ _ ↦ ho _
  refine ⟨Y,F,?_,?_,?_,fun y ↦ ⟨_, hsub y⟩⟩
  · intro y
    unfold F
    split_ifs with hy
    · exact ho _
    · exact isOpen_empty
    · exact hi y hy
  · apply eq_univ_of_forall
    intro y
    by_cases h : y ∈ V
    · obtain ⟨z,hz,h⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨z,by simpa [F,hz] using h⟩
    · exact mem_iUnion.mpr ⟨y,by simp [F,mt (@hp y) h,h]⟩
  · intro y
    by_cases h : y ∈ V
    · refine ⟨V,hv.mem_nhds h,hf.subset ?_⟩
      rintro z ⟨x,hx,hv⟩
      by_contra hz
      by_cases h' : z ∈ V
      · simp [F,hz,h'] at hx
      · have he : x = z := by simpa [F,hz,h'] using hx
        exact h' (he ▸ hv)
    · refine ⟨{y},(hi y (mt (@hp y) h)).mem_nhds rfl,(hf.insert y).subset ?_⟩
      rintro z ⟨x,hx,(rfl : x = y)⟩
      by_cases hz : z ∈ P
      · exact Or.inr hz
      by_cases h' : z ∈ V
      · simp [F,hz,h'] at hx
      · exact Or.inl (show x = z by simpa [F,hz,h'] using hx).symm

private theorem hereditary {Y : Type} [TopologicalSpace Y] {P : Set Y}
    (hf : P.Finite) (hi : ∀ y ∉ P, IsOpen ({y} : Set Y)) :
    HereditarilyParacompactSpace Y := by
  refine ⟨fun S ↦ para (hf.preimage
    (show InjOn (Subtype.val : S → Y) _ from Subtype.val_injective.injOn)) ?_⟩
  intro x hx
  convert (hi x hx).preimage (continuous_subtypeVal (p := (· ∈ S))) using 1
  ext y
  exact (Subtype.val_injective.eq_iff).symm

private def X := ℝ

private def a : X := (0 : ℝ)
private def b : X := (1 : ℝ)
private def P : Set X := {a,b}
private theorem ne : a ≠ b := zero_ne_one (α := ℝ)

private instance : Uncountable X := inferInstanceAs (Uncountable ℝ)

private instance : TopologicalSpace X where
  IsOpen U := ∀ x ∈ P, x ∈ U → Uᶜ.Countable
  isOpen_univ := by simp
  isOpen_inter U V hu hv x hx h := by
    rw [compl_inter]
    exact (hu x hx h.1).union (hv x hx h.2)
  isOpen_sUnion F hF x hx h := by
    obtain ⟨U,hu,hx'⟩ := h
    exact (hF U hu x hx hx').mono (compl_subset_compl.mpr (subset_sUnion_of_mem hu))

private theorem isolated (x : X) (hx : x ∉ P) : IsOpen ({x} : Set X) :=
  fun _ h (he : _ = x) ↦ (hx (he ▸ h)).elim

private theorem closed {A : Set X} (h : A.Countable) : IsClosed A :=
  isOpen_compl_iff.mp (fun _ _ _ ↦ by simpa using h)

private instance : T1Space X := ⟨fun _ ↦ closed (countable_singleton _)⟩

private instance : HereditarilyParacompactSpace X :=
  hereditary (show P.Finite by simp [P]) isolated

private instance : PSpace X := by
  constructor
  intro U hu
  obtain ⟨s,ho,rfl⟩ := hu.eq_iInter_nat
  intro x hx h
  rw [compl_iInter]
  exact countable_iUnion fun n ↦ ho n x hx (mem_iInter.mp h n)

private instance : AnticompactSpace X := anticompactSpace_of_pSpace_of_t1Space

private instance : KCSquare X := kcSquare_of_t1Space_of_anticompactSpace

private instance : KCSpace X := kcSpace_of_kcSquare

private instance : SequentiallyDiscreteSpace X := by
  constructor
  intro u x h
  have hc : IsClosed (range u \ {x}) := closed ((countable_range u).mono sdiff_subset)
  filter_upwards [h.eventually (hc.isOpen_compl.eventually_mem (by simp))] with n hn
  exact by_contradiction fun he ↦ hn ⟨mem_range_self _,he⟩

private instance : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases h : S ⊆ P
  · obtain ⟨x,hx⟩ := hs
    have hc : IsClosed (S \ {x}) := closed (((show P.Finite by simp [P]).subset h).countable.mono
      sdiff_subset)
    exact ⟨x,hx,_,hc.isOpen_compl.mem_nhds (by simp),by grind⟩
  obtain ⟨y,hy,hn⟩ := not_subset.mp h
  exact ⟨y,hy,_,(isolated y hn).mem_nhds rfl,inter_subset_left⟩

private theorem inseparable_poles {U : Set X} (ho : IsOpen U) (ha : a ∈ U) :
    b ∈ closure U := by
  apply mem_closure_iff.mpr
  intro V hv hb
  have hc : (V ∩ U)ᶜ.Countable := by
    rw [compl_inter]
    exact (hv b (by simp [P]) hb).union (ho a (by simp [P]) ha)
  by_contra h
  rw [not_nonempty_iff_eq_empty.mp h,compl_empty] at hc
  exact not_countable_univ hc

private theorem not_t2 : ¬ T2Space X := by
  intro h
  obtain ⟨U,V,hu,hv,ha,hb,hd⟩ := t2_separation ne
  exact (not_disjoint_iff_nonempty_inter.mpr
    (mem_closure_iff.mp (inseparable_poles hu ha) V hv hb)) hd.symm

private theorem not_normal : ¬ NormalSpace X := fun _ ↦ not_t2 inferInstance

private theorem not_realcompact : ¬ RealcompactSpace X :=
  fun h ↦ not_t2 h.isClosedEmbedding_realEvaluation.isEmbedding.t2Space

private theorem not_semiregular : ¬ SemiregularSpace X := by
  intro h
  obtain ⟨U,hr,ha,hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (show a ∈ ({b}ᶜ : Set X) from ne) isClosed_singleton.isOpen_compl
  have hu := h.isTopologicalBasis.isOpen hr
  have he : interior (closure U) = U := hr
  have ho : IsOpen (closure U) := by
    intro _ _ _
    exact (hu a (by simp [P]) ha).mono (compl_subset_compl.mpr subset_closure)
  exact hsub ((ho.interior_eq.symm.trans he) ▸ inseparable_poles hu ha) rfl

private theorem not_zero : ¬ ZeroDimensionalSpace X := by
  intro h
  obtain ⟨U,hu,ha,hsub⟩ :=
    (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp h).exists_subset_of_mem_open
      (show a ∈ ({b}ᶜ : Set X) from ne) isClosed_singleton.isOpen_compl
  exact hsub (hu.isClosed.closure_eq ▸ inseparable_poles hu.isOpen ha) rfl

/-- TBE-OP-7205. KC holds because all compact sets are finite. -/
public theorem op7205 : Curated100Frontier7205 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-7307. The square is KC but the poles cannot be separated. -/
public theorem op7307 : Curated100Frontier7307 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-7448. A convergent sequence is eventually constant. -/
public theorem op7448 : Curated100Frontier7448 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- TBE-OP-7467. Every realcompact space is Hausdorff. -/
public theorem op7467 : Curated100Frontier7467 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7472. Even KC of the square does not yield realcompactness. -/
public theorem op7472 : Curated100Frontier7472 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-7753. The poles obstruct a real embedding. -/
public theorem op7753 : Curated100Frontier7753 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_realcompact⟩

/-- TBE-OP-8361. Clopen sets cannot separate the two poles. -/
public theorem op8361 : Curated100Frontier8361 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_t2 inferInstance⟩

/-- TBE-OP-8505. Regular open sets cannot separate the poles. -/
public theorem op8505 : Curated100Frontier8505 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-8703. No clopen basis exists at either pole. -/
public theorem op8703 : Curated100Frontier8703 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_zero⟩

/-- TBE-OP-9035. The closure of every neighbourhood of a pole is open. -/
public theorem op9035 : Curated100Frontier9035 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-9208. Semiregularity fails despite sequential discreteness. -/
public theorem op9208 : Curated100Frontier9208 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_semiregular⟩

/-- TBE-OP-11124. This scattered T₁ P-space is totally disconnected. -/
public theorem op11124 : Curated100Frontier11124 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_t2⟩

end TopologyByExample.OpenProblems.Solutions.TwoPoles
