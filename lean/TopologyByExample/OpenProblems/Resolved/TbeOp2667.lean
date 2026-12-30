/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Resolved.FiniteControlMoore
import all TopologyByExample.OpenProblems.Resolved.ScatteredMobi
import TopologyByExample.Theorems.Disconnectedness
import Mathlib.Topology.MetricSpace.Thickening

/-!
# The normal MOBI hierarchy under finite control

Bennett and Chaber observe that the normal Moore space conjecture collapses the normal
MOBI hierarchy. We use the finite control principle, certified relative to a supercompact
cardinal by `FiniteControl.principleConsistent`. The development for an open map is the one
from `ScatteredMobi`. For a perfect map the sets of points whose whole fibre lies close to a
given fibre form the required development.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Function Metric
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2667

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem open_develop [MetrizableSpace X] {f : X → Y} (hf : IsOpenBicompactMap f) :
    IsDevelopableSpace Y := by
  obtain ⟨C⟩ := ScatteredMobi.develop hf
  refine ⟨C.cover, fun n ↦ ⟨C.isOpen n, ?_⟩, fun x U hu hx ↦ ?_⟩
  · exact eq_univ_of_forall fun y ↦ mem_sUnion.mpr (C.exists_mem n y)
  obtain ⟨n, hn⟩ := C.refines x U hu hx
  exact ⟨n, fun _ ⟨V, ⟨hv, hxv⟩, hy⟩ ↦ hn V hv hxv hy⟩

private theorem collapse (h : FiniteControl.Principle) (hy : GeneralAndOrdered.IsMOBI4 Y) :
    MetrizableSpace Y := by
  obtain ⟨n, A, t, hm, ht, hf, ⟨e⟩⟩ := hy
  have aux (j : Fin (n + 1)) : MetrizableSpace (A j) := by
    induction j using Fin.induction with
    | zero => exact hm
    | succ i ih =>
      have : MetrizableSpace (A ⟨i.val, Nat.lt_succ_of_lt i.isLt⟩) := ih
      obtain ⟨f, hc, ho, hs, hk⟩ := hf i
      obtain ⟨hn, h1⟩ := ht i.succ (Nat.succ_ne_zero _)
      have hb : IsOpenBicompactMap f := ⟨hc, ho, hs, fun y ↦ ⟨hk y, inferInstance⟩⟩
      exact FiniteControl.metrizable h ⟨inferInstance, h1, open_develop hb⟩
  have := aux (Fin.last n)
  exact e.symm.isEmbedding.metrizableSpace

private theorem gen_metric (h : FiniteControl.Principle) {n : ℕ}
    {F : ∀ A : Type, TopologicalSpace A → Set A → Prop}
    (hy : InMobiGen @IsT4Class @AnySpaceClass F n Y) : MetrizableSpace Y := by
  obtain ⟨A, t, hm, -, ht, hf, he⟩ := hy
  refine collapse h ⟨n, A, t, hm, ht, fun i ↦ ?_, he⟩
  obtain ⟨f, ⟨hc, ho, hs, hk⟩, -⟩ := hf i
  exact ⟨f, hc, ho, hs, fun y ↦ (hk y).1⟩

private theorem metric_gen [MetrizableSpace Y] (n : ℕ)
    {F : ∀ A : Type, TopologicalSpace A → Set A → Prop}
    (hf : ∀ y : Y, F Y inferInstance {y}) : InMobiGen @IsT4Class @AnySpaceClass F n Y := by
  refine ⟨fun _ ↦ Y, fun _ ↦ inferInstanceAs (TopologicalSpace Y),
    inferInstanceAs (MetrizableSpace Y), trivial, fun _ _ ↦ ⟨inferInstance, inferInstance⟩,
    fun _ ↦ ⟨id, ⟨continuous_id, (Homeomorph.refl Y).isOpenMap, surjective_id,
      fun _ ↦ ⟨isCompact_singleton, inferInstance⟩⟩, hf⟩, ⟨Homeomorph.refl _⟩⟩

/-- TBE-OP-2667. Every finite chain can be replaced by two identity maps. -/
public theorem proved2667 (h : FiniteControl.Principle) : Mobi4EqualsSecondGeneration := by
  rintro Y t ⟨n, hy⟩
  have := gen_metric h hy
  exact metric_gen 2 fun _ ↦ trivial

/-- TBE-OP-3819. Even one map suffices. -/
public theorem proved3819 (h : FiniteControl.Principle) : Mobi4BoundedGeneration := by
  refine ⟨0, ?_⟩
  rintro Y t ⟨n, hy⟩
  have := gen_metric h hy
  exact metric_gen 1 fun _ ↦ trivial

/-- TBE-OP-3820. Countable products of metrizable spaces are metrizable. -/
public theorem proved3820 (h : FiniteControl.Principle) : Mobi4CountablyProductive := by
  intro A t ha
  have : ∀ i, MetrizableSpace (A i) := fun i ↦ gen_metric h (ha i).choose_spec
  exact ⟨0, metric_gen 1 fun _ ↦ trivial⟩

/-- TBE-OP-2668. The identity map gives a development of every metrizable space. -/
public theorem proved2668 (h : FiniteControl.Principle) : Mobi4SecondGenDevelopable := by
  intro Y t hy
  have := gen_metric h hy
  exact open_develop (f := id) ⟨continuous_id, IsOpenMap.id, surjective_id,
    fun _ ↦ ⟨isCompact_singleton, inferInstance⟩⟩

/-- TBE-OP-2663. Every member is metrizable and hence metacompact. -/
public theorem proved2663 (h : FiniteControl.Principle) :
    GeneralAndOrdered.Mobi4Metacompact := by
  intro Y t hy
  have := collapse h hy
  let := metrizableSpaceMetric Y
  infer_instance

/-- TBE-OP-4726. The two identity maps have singleton fibres. -/
public theorem proved4726 (h : FiniteControl.Principle) :
    Mobi4ScatteredVsIsolatedFibersSecondGen := by
  intro Y t hy
  have := gen_metric h hy
  exact metric_gen 2 fun y ↦ inferInstanceAs (ScatteredSpace ↥({y} : Set Y))

private theorem perfect_develop [MetrizableSpace X] {f : X → Y} (hf : IsPerfectMap f) :
    IsDevelopableSpace Y := by
  let := metrizableSpaceMetric X
  let V (r : ℝ) (b : Y) := (f '' (thickening r (f ⁻¹' {b}))ᶜ)ᶜ
  have ho (r b) : IsOpen (V r b) :=
    (hf.2.1 _ isOpen_thickening.isClosed_compl).isOpen_compl
  have hb {r : ℝ} (hr : 0 < r) (b : Y) : b ∈ V r b := by
    rintro ⟨x, hx, he⟩
    exact hx (self_subset_thickening hr _ he)
  have hs {r b} : f ⁻¹' V r b ⊆ thickening r (f ⁻¹' {b}) := by
    intro x hx
    by_contra hn
    exact hx ⟨x, hn, rfl⟩
  let r (n : ℕ) := 1 / ((n : ℝ) + 1)
  refine ⟨fun n ↦ range (V (r n)), fun n ↦ ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨b, rfl⟩
    exact ho _ _
  · exact eq_univ_of_forall fun b ↦ mem_sUnion.mpr
      ⟨_, mem_range_self b, hb (by unfold r; positivity) b⟩
  intro y U hu hy
  obtain ⟨ε, he, hε⟩ := (hf.2.2.2 y).exists_thickening_subset_open (hu.preimage hf.1)
    (preimage_mono (singleton_subset_iff.mpr hy))
  obtain ⟨δ, hd, hδ⟩ := (hf.2.2.2 y).exists_thickening_subset_open
    ((ho (ε / 2) y).preimage hf.1)
    (preimage_mono (singleton_subset_iff.mpr (hb (half_pos he) y)))
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (lt_min hd (half_pos he))
  obtain ⟨h₁, h₂⟩ : r n < δ ∧ r n < ε / 2 := lt_min_iff.mp hn
  refine ⟨n, ?_⟩
  rintro z ⟨_, ⟨⟨b, rfl⟩, (hyb : y ∈ V (r n) b)⟩, (hzb : z ∈ V (r n) b)⟩
  have hby : b ∈ V (ε / 2) y := by
    obtain ⟨x, hx⟩ := hf.2.2.1 y
    obtain ⟨a, ha, hxa⟩ := mem_thickening_iff.mp (hs (show f x ∈ V (r n) b from hx ▸ hyb))
    rw [← show f a = b from ha]
    exact hδ (mem_thickening_iff.mpr ⟨x, hx, (dist_comm _ _).trans_lt (hxa.trans h₁)⟩)
  obtain ⟨w, rfl⟩ := hf.2.2.1 z
  obtain ⟨a, ha, hwa⟩ := mem_thickening_iff.mp (hs (show w ∈ f ⁻¹' V (r n) b from hzb))
  obtain ⟨x, hx, hax⟩ := mem_thickening_iff.mp
    (hs (show f a ∈ V (ε / 2) y from (show f a = b from ha) ▸ hby))
  apply hε (a := w)
  refine mem_thickening_iff.mpr ⟨x, hx, ?_⟩
  exact (dist_triangle w a x).trans_lt
    ((add_lt_add (hwa.trans h₂) hax).trans_eq (add_halves ε))

/-- TBE-OP-3058. The perfect image is developable and normal, hence metrizable. -/
public theorem proved3058 (h : FiniteControl.Principle) :
    Mobi4InvariantUnderPerfectMaps := by
  rintro X Y t u ⟨n, hx⟩ hn h1 f hf
  have := gen_metric h hx
  have : MetrizableSpace Y := FiniteControl.metrizable h
    ⟨inferInstance, h1, perfect_develop hf⟩
  exact ⟨0, metric_gen 1 fun _ ↦ trivial⟩

end TopologyByExample.OpenProblems.Resolved.TbeOp2667
