/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
public import TopologyByExample.Theorems.OnePointWithTop
public import Mathlib.Topology.Compactification.OnePoint.Basic

/-!
# Compact charts for the graph space

Keep the points with at least one false bit. On the chart where bit α is false, the time, marker
sequence and first α+1 bits recover the point. This makes each chart compact and first
countable. Every countable set misses a common bit and therefore has compact closure.

This file was written by Codex (OpenAI’s AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function TopologyByExample
open scoped Topology OnePoint

noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
variable {D : Type} [TopologicalSpace D] [CompactSpace D] [T2Space D]
variable (m : OmegaOne → D) (hm : ∀ a, IsClopen ({m a} : Set D))

/-- The clopen part of the compactification on which a chosen bit vanishes. -/
def chart (a : OmegaOne) : Set (Z m) := {p | p.val.2.2 a = false}

omit [CompactSpace D] [T2Space D] in
/-- A single bit defines a clopen chart. -/
theorem clopen_chart (a : OmegaOne) : IsClopen (chart m a) :=
  (isClopen_discrete ({false} : Set Bool)).preimage
    ((continuous_apply a).comp (continuous_snd.comp (continuous_snd.comp continuous_subtypeVal)))

instance z_compact : CompactSpace (Z m) := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
instance chart_compact (a : OmegaOne) : CompactSpace (chart m a) :=
  isCompact_iff_compactSpace.mp (clopen_chart m a).isClosed.isCompact

/-- Projection to time, sequence, and bits up to the chart index. -/
def proj (a : OmegaOne) (p : chart m a) : OnePoint ℕ × Seq D × (Iic a → Bool) :=
  (p.val.val.1,p.val.val.2.1,fun i ↦ p.val.val.2.2 i)

omit [CompactSpace D] [T2Space D] in
/-- The coordinate projection of a chart is continuous. -/
theorem cont_proj (a : OmegaOne) : Continuous (proj m a) := by unfold proj; fun_prop

include hm in
/-- The retained countably many bits suffice to recover any point of this chart. -/
theorem inj_proj (a : OmegaOne) : Injective (proj m a) := by
  intro p q eqn
  have htime := congrArg Prod.fst eqn
  have hz := congrArg (fun x ↦ x.2.1) eqn
  have htime' : p.val.val.1 = q.val.val.1 := htime
  have hi (i : Iic a) := congrArg (fun x ↦ x.2.2 i) eqn
  apply Subtype.ext
  apply Subtype.ext
  apply Prod.ext htime'
  change p.val.val.2.1 = q.val.val.2.1 at hz
  apply Prod.ext hz
  funext i
  by_cases ia : i ≤ a
  · exact hi ⟨i,ia⟩
  by_cases hp : p.val.val.1 = ∞
  · have p0 : p.val.val.2.2 i = false := by
      by_contra! h
      have h1 := remainder_order m p.val.property hp (lt_of_not_ge ia)
        (Bool.eq_true_of_not_eq_false h)
      exact nomatch (h1.symm.trans p.property : true = false)
    have q0 : q.val.val.2.2 i = false := by
      by_contra! h
      have h1 := remainder_order m q.val.property (htime'.symm.trans hp) (lt_of_not_ge ia)
        (Bool.eq_true_of_not_eq_false h)
      exact nomatch (h1.symm.trans q.property : true = false)
    exact p0.trans q0.symm
  · obtain ⟨n,hn⟩ : p.val.val.1 ∈ range ((↑) : ℕ → OnePoint ℕ) := by
      by_contra hn
      have hh : p.val.val.1 ∈ (range ((↑) : ℕ → OnePoint ℕ))ᶜ := hn
      rw [OnePoint.compl_range_coe] at hh
      exact hp hh
    obtain ⟨z,hp⟩ := finite_slice m hm p.val.property hn.symm
    obtain ⟨z',hq⟩ := finite_slice m hm q.val.property (htime'.symm.trans hn.symm)
    have hzz : z = z' := by
      simpa only [←hp,←hq,graph] using hz
    rw [←hp,←hq,hzz]

include hm in
/-- A chart inherits first countability from its smaller ambient product. -/
theorem chart_fc [FirstCountableTopology D] (a : OmegaOne) :
    FirstCountableTopology (chart m a) := by
  let : SecondCountableTopology (OnePoint ℕ) :=
    (onePointHomeomorphWithTop ℕ).isEmbedding.secondCountableTopology
  let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  exact ((cont_proj m a).isClosedEmbedding (inj_proj m hm a)).isEmbedding.firstCountableTopology

omit [CompactSpace D] [T2Space D] in
/-- Every point of a chart belongs to the example. -/
theorem chart_sub (a : OmegaOne) : chart m a ⊆ Xset m := fun _ hp ↦ ⟨a,hp⟩

include hm in
/-- The open chart neighborhoods give countable local bases. -/
theorem space_fc [FirstCountableTopology D] : FirstCountableTopology (X m) := by
  constructor
  intro x
  obtain ⟨a,ha⟩ := x.property
  let y : chart m a := ⟨x.val,ha⟩
  let : FirstCountableTopology (chart m a) := chart_fc m hm a
  have e := Topology.IsOpenEmbedding.inclusion (chart_sub m a)
    ((clopen_chart m a).isOpen.preimage continuous_subtypeVal)
  change (𝓝 (inclusion (chart_sub m a) y)).IsCountablyGenerated
  rw [← e.map_nhds_eq]
  infer_instance

include hm in
/-- Each point of the example has countably many true bits. -/
theorem countable_bits (hi : Injective m) (x : X m) :
    {i | x.val.val.2.2 i = true}.Countable := by
  by_cases h : x.val.val.1 = ∞
  · obtain ⟨a,ha⟩ := x.property
    refine (OmegaOne.countable_Iic a).mono ?_
    intro i hx
    change i ≤ a
    by_contra! hh
    have h1 := remainder_order m x.val.property h hh hx
    exact nomatch (h1.symm.trans ha : true = false)
  · obtain ⟨n,hn⟩ : x.val.val.1 ∈ range ((↑) : ℕ → OnePoint ℕ) := by
      by_contra hn
      have hh : x.val.val.1 ∈ (range ((↑) : ℕ → OnePoint ℕ))ᶜ := hn
      rw [OnePoint.compl_range_coe] at hh
      exact h hh
    obtain ⟨z,hz⟩ := finite_slice m hm x.val.property hn.symm
    simpa only [←hz,graph] using small_code m hi n z

/-- The chart as a subset of the example. -/
def inChart (a : OmegaOne) : Set (X m) := Subtype.val ⁻¹' chart m a

omit [T2Space D] in
/-- The false-bit chart is compact in the example. -/
theorem compact_inChart (a : OmegaOne) : IsCompact (inChart m a) := by
  have eqn : range (inclusion (chart_sub m a)) = inChart m a := Set.range_inclusion _
  exact eqn ▸ isCompact_range (continuous_inclusion (chart_sub m a))

include hm in
/-- Every countable set is contained in a compact chart and has compact closure. -/
theorem omega_bounded (hi : Injective m) (C : Set (X m)) (hc : C.Countable) :
    IsCompact (closure C) := by
  let S := ⋃ x ∈ C, {i | x.val.val.2.2 i = true}
  have hs : S.Countable := hc.biUnion fun x _ ↦ countable_bits m hm hi x
  obtain ⟨a,ha⟩ := (Set.ne_univ_iff_exists_notMem S).mp (fun e ↦ not_countable_univ (e ▸ hs))
  have sub : C ⊆ inChart m a := by
    intro x hx
    change x.val.val.2.2 a = false
    by_contra! h
    exact ha (mem_iUnion.mpr ⟨x,mem_iUnion.mpr ⟨hx,Bool.eq_true_of_not_eq_false h⟩⟩)
  exact (compact_inChart m a).of_isClosed_subset isClosed_closure
    (closure_minimal sub (compact_inChart m a).isClosed)

end TopologyByExample.OpenProblems.Solutions.TbeOp0532.Graph
