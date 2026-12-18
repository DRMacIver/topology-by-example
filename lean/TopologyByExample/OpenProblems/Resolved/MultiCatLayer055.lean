/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster,
  Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.SetTheory.Cardinal.Free
import Mathlib.Topology.Compactness.LocallyFinite
import Mathlib.Topology.Ultrafilter
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Resolved.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.TopologicalGroups
public import TopologyByExample.Spaces.ForkTips
public import TopologyByExample.Theorems.Consolidated.TbeOp0049Part02
public import TopologyByExample.Theorems.Consolidated.TbeOp1608
public import TopologyByExample.Theorems.Consolidated.TreeLike
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Spaces.TinyBundle017
import TopologyByExample.Theorems.SparseTwin016

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer055`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactLayers.lean
section _Consolidated_001

/-!
# Paracompactness from locally relatively compact covers

No separation axiom is needed. Suppose a space admits a countable union
of locally finite families of open sets with compact closures, covering the
space. Assign each set a stage by which its closure is covered by the first
few families. Delete each closure from every later family. A point is still
covered at its first occurrence and now has a neighborhood missing every
sufficiently late family. Compactness of the closures allows each remaining
open to be split into finitely many pieces refining any given cover.

For Alexandrov spaces there is another argument. A compact closed
neighborhood can be covered by finitely many principal opens. This both
produces maximal principal opens and shows they form a locally finite cover.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.CompactLayers

open FrontierMined

variable {X : Type} [TopologicalSpace X] [LocallyRelativelyCompactSpace X]

private theorem layers {I : Type} (U : I → Set X) (r : I → ℕ)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ i, IsCompact (closure (U i)))
    (hcov : ∀ x, ∃ i, x ∈ U i)
    (hf : ∀ (K : Set X), IsCompact K → ∀ n, {i | r i ≤ n ∧ (U i ∩ K).Nonempty}.Finite) :
    ParacompactSpace X := by
  classical
  let W (n : ℕ) := ⋃ i : {i // r i ≤ n}, U i.val
  have hw (n) : IsOpen (W n) := isOpen_iUnion fun _ ↦ ho _
  have mono : Monotone W := by
    intro m n h x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact mem_iUnion.mpr ⟨⟨_, i.property.trans h⟩, hi⟩
  have cover (K : Set X) : K ⊆ ⋃ n, W n := by
    intro x _
    obtain ⟨i, hi⟩ := hcov x
    exact mem_iUnion.mpr ⟨r i, mem_iUnion.mpr ⟨⟨i, le_rfl⟩, hi⟩⟩
  choose b hb using fun i ↦ (hc i).elim_directed_cover W hw (cover _) mono.directed_le
  let J (n : ℕ) := {i // max (r i) (b i) < n}
  let F (n : ℕ) := ⋃ i : J n, closure (U i.val)
  have hF (n) : IsClosed (F n) := by
    have hlf : LocallyFinite fun i : J n ↦ U i.val := by
      intro x
      obtain ⟨K, hk, hx, hck⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
      refine ⟨K, hk.mem_nhds hx, ((hf _ hck n).preimage Subtype.val_injective.injOn).subset ?_⟩
      rintro i ⟨y, hy, hy'⟩
      exact ⟨(le_max_left _ _).trans i.property.le, y, hy, subset_closure hy'⟩
    exact hlf.closure.isClosed_iUnion fun _ ↦ isClosed_closure
  refine ⟨fun α V hv hvu ↦ ?_⟩
  choose t ht using fun i ↦ (hc i).elim_finite_subcover V hv
    (show closure (U i) ⊆ ⋃ a, V a by rw [hvu]; exact subset_univ _)
  let P := (i : I) × ↥(t i)
  let R (p : P) := (U p.1 \ F (r p.1)) ∩ V p.2.val
  refine ⟨P, R, fun p ↦ ((ho _).sdiff (hF _)).inter (hv _), ?_, ?_,
    fun p ↦ ⟨_, inter_subset_right⟩⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨i, hi, hmin⟩ := exists_minimalFor_of_wellFoundedLT (fun i ↦ x ∈ U i) r (hcov x)
    have hnot : x ∉ F (r i) := by
      intro h
      obtain ⟨j, hj⟩ := mem_iUnion.mp h
      obtain ⟨k, hk⟩ := mem_iUnion.mp (hb j.val hj)
      have hl := k.property.trans_lt (max_lt_iff.mp j.property).2
      exact hl.not_ge (hmin hk hl.le)
    obtain ⟨a, ha, hx⟩ := mem_iUnion₂.mp (ht i (subset_closure hi))
    exact mem_iUnion.mpr ⟨⟨i, a, ha⟩, ⟨hi, hnot⟩, hx⟩
  · intro x
    obtain ⟨i, hi⟩ := hcov x
    let N := max (r i) (b i)
    have hfin := hf _ (hc i) N
    refine ⟨U i, (ho i).mem_nhds hi,
      (hfin.biUnion (fun j _ ↦ finite_range (fun a : ↥(t j) ↦ (⟨j, a⟩ : P)))).subset ?_⟩
    rintro ⟨j, a⟩ ⟨y, ⟨⟨hy, hy'⟩, _⟩, hyi⟩
    have hle : r j ≤ N := le_of_not_gt fun h ↦
      hy' (mem_iUnion.mpr ⟨⟨i, h⟩, subset_closure hyi⟩)
    exact mem_iUnion₂.mpr ⟨j, ⟨hle, y, hy, subset_closure hyi⟩, a, rfl⟩

private theorem lindelof [LindelofSpace X] : ParacompactSpace X := by
  choose U ho hx hc using
    (LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure (X := X))
  obtain ⟨S, hs, hcov⟩ := isLindelof_univ.elim_countable_subcover U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have : Countable S := hs.to_subtype
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat S
  refine layers (fun i : S ↦ U i.val) r (fun _ ↦ ho _) (fun _ ↦ hc _) ?_ ?_
  · intro x
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
    exact ⟨⟨i, hi⟩, h⟩
  · exact fun _ _ n ↦ ((finite_Iic n).preimage hr.injOn).subset (fun _ h ↦ h.1)

private theorem sigma [SigmaLocallyFiniteBase X] : ParacompactSpace X := by
  obtain ⟨B, hb, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let I := {p : ℕ × Set X // p.2 ∈ B p.1 ∧ IsCompact (closure p.2)}
  let U (i : I) := i.val.2
  refine layers U (fun i ↦ i.val.1)
    (fun i ↦ hb.isOpen (mem_iUnion.mpr ⟨_, i.property.1⟩)) (fun i ↦ i.property.2) ?_ ?_
  · intro x
    obtain ⟨K, ho, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open hx ho
    obtain ⟨n, hn⟩ := mem_iUnion.mp hv
    exact ⟨⟨(n, V), hn, hc.of_isClosed_subset isClosed_closure (closure_mono hsub)⟩, hxv⟩
  · intro K hk n
    have hfin := (finite_Iic n).biUnion (fun m _ ↦
      ((hlf m).finite_nonempty_inter_compact hk).image (fun v : B m ↦ (m, v.val)))
    refine (hfin.preimage Subtype.val_injective.injOn).subset ?_
    rintro i ⟨hi, hx⟩
    exact mem_iUnion₂.mpr ⟨_, hi, ⟨_, i.property.1⟩, hx, rfl⟩


section Alexandrov

variable [AlexandrovDiscrete X]

private def cone (x : X) := nhdsKer {x}

omit [LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] in
private theorem cone_self (x : X) : x ∈ cone x :=
  mem_nhdsKer_singleton.mpr (specializes_refl _)

omit [LocallyRelativelyCompactSpace X] in
private theorem cone_open (x : X) : IsOpen (cone x) := isOpen_nhdsKer

omit [LocallyRelativelyCompactSpace X] in
private theorem cone_sub {x : X} {U : Set X} (ho : IsOpen U) (hx : x ∈ U) : cone x ⊆ U :=
  nhdsKer_singleton_subset_iff_mem_nhds.mpr (ho.mem_nhds hx)

private def family (X : Type) [TopologicalSpace X] :=
  {U : Set X | ∃ x : X, U = cone x ∧ ∀ y : X, x ∈ cone y → cone y ⊆ U}

omit [LocallyRelativelyCompactSpace X] in
private theorem finite_cones {K : Set X} (hk : IsCompact K) :
    ∃ t : Finset X, K ⊆ ⋃ x ∈ t, cone x :=
  hk.elim_finite_subcover cone cone_open (fun x _ ↦ mem_iUnion.mpr ⟨x, cone_self x⟩)

private theorem maximal_cone (x : X) : ∃ U ∈ family X, x ∈ U := by
  obtain ⟨K, -, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
  obtain ⟨t, ht⟩ := finite_cones hc
  let S := {y | y ∈ t ∧ x ∈ cone y}
  have hs : S.Nonempty := by
    obtain ⟨z, hz, h⟩ := mem_iUnion₂.mp (ht (subset_closure hx))
    exact ⟨z, hz, h⟩
  obtain ⟨y, ⟨-, hxy⟩, hm⟩ := (t.finite_toSet.subset
    (show S ⊆ (t : Set X) from fun _ h ↦ h.1)).exists_maximalFor cone S hs
  refine ⟨cone y, ⟨y, rfl, ?_⟩, hxy⟩
  intro z hyz
  have hxz := cone_sub (cone_open _) hyz hxy
  have hz : z ∈ closure K := (mem_nhdsKer_singleton.mp hxz).mem_closed
    isClosed_closure (subset_closure hx)
  obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.mp (ht hz)
  have hle := cone_sub (cone_open _) hzw
  exact hle.trans (hm ⟨hw, hle hxz⟩ ((cone_sub (cone_open _) hyz).trans hle))

private theorem alex : ParacompactSpace X := by
  refine ⟨fun α U ho hcov ↦ ⟨family X, Subtype.val, ?_, ?_, ?_, ?_⟩⟩
  · rintro ⟨_, x, rfl, _⟩
    exact cone_open _
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨T, ht, hx⟩ := maximal_cone x
    exact mem_iUnion.mpr ⟨⟨T, ht⟩, hx⟩
  · intro x
    obtain ⟨K, hk, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    obtain ⟨t, ht⟩ := finite_cones hc
    refine ⟨K, hk.mem_nhds hx,
      ((t.finite_toSet.image cone).preimage Subtype.val_injective.injOn).subset ?_⟩
    rintro ⟨_, y, rfl, hm⟩ ⟨z, hzy, hz⟩
    have hy : y ∈ closure K :=
      (mem_nhdsKer_singleton.mp hzy).mem_closed isClosed_closure (subset_closure hz)
    obtain ⟨w, hw, hyw⟩ := mem_iUnion₂.mp (ht hy)
    exact ⟨w, hw, Subset.antisymm (hm _ hyw) (cone_sub (cone_open _) hyw)⟩
  · rintro ⟨_, x, rfl, _⟩
    obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcov x
    exact ⟨i, cone_sub (ho i) hi⟩

end Alexandrov

private theorem anti_basis [AnticompactSpace X] : SigmaLocallyFiniteBase X := by
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have hl : LocallyFinite (cone (X := X)) := by
    intro x
    obtain ⟨K, ho, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    refine ⟨K, ho.mem_nhds hx, (AnticompactSpace.finite_of_isCompact _ hc).subset ?_⟩
    rintro y ⟨z, hzy, hz⟩
    exact (mem_nhdsKer_singleton.mp hzy).mem_closed isClosed_closure (subset_closure hz)
  refine ⟨fun _ ↦ range cone, ?_, fun _ ↦ hl.on_range⟩
  rw [iUnion_const]
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦
    ⟨_, mem_range_self x, cone_self x, cone_sub ho hx⟩
  rintro _ ⟨x, rfl⟩
  exact cone_open x

private theorem anti_hereditary [AnticompactSpace X] : HereditarilyParacompactSpace X := by
  have : SigmaLocallyFiniteBase X := anti_basis
  refine ⟨fun S ↦ ?_⟩
  have : LocallyRelativelyCompactSpace S := by
    apply locallyRelativelyCompactSpace_iff_closed.mpr
    intro x
    obtain ⟨K, hk, ho, hc⟩ := locallyRelativelyCompactSpace_iff_closed.mp
      (inferInstance : LocallyRelativelyCompactSpace X) x.val
    exact ⟨Subtype.val ⁻¹' K, continuous_subtypeVal.continuousAt hk,
      ho.preimage continuous_subtypeVal,
      ((AnticompactSpace.finite_of_isCompact _ hc).preimage Subtype.val_injective.injOn).isCompact⟩
  exact sigma

public section

/-- TBE-OP-7004. The hypotheses imply paracompactness. -/
theorem op7004 : ¬Curated100Frontier7004 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7842. The hypotheses imply metacompactness. -/
theorem op7842 : ¬Curated100Frontier7842 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7844. The hypotheses imply metacompactness. -/
theorem op7844 : ¬Curated100Frontier7844 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7887. The hypotheses imply paracompactness. -/
theorem op7887 : ¬Curated100Frontier7887 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7889. The hypotheses imply paracompactness. -/
theorem op7889 : ¬Curated100Frontier7889 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-7891. The hypotheses imply metacompactness. -/
theorem op7891 : ¬Curated100Frontier7891 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-8575. The hypotheses imply metacompactness. -/
theorem op8575 : ¬Curated100Frontier8575 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-8598. The hypotheses imply countable paracompactness. -/
theorem op8598 : ¬Curated100Frontier8598 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-8653. The hypotheses imply paracompactness. -/
theorem op8653 : ¬Curated100Frontier8653 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := lindelof
  exact h inferInstance

/-- TBE-OP-9147. The hypotheses imply metacompactness. -/
theorem op9147 : ¬Curated100Frontier9147 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-9179. The hypotheses imply paracompactness. -/
theorem op9179 : ¬Curated100Frontier9179 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-9425. The hypotheses imply paracompactness. -/
theorem op9425 : ¬Curated100Frontier9425 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := sigma
  exact h inferInstance

/-- TBE-OP-9480. The hypotheses imply countable paracompactness. -/
theorem op9480 : ¬Curated100Frontier9480 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := sigma
  exact h inferInstance

/-- TBE-OP-9604. The hypotheses imply countable paracompactness. -/
theorem op9604 : ¬Curated100Frontier9604 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-9824. The hypotheses imply paracompactness. -/
theorem op9824 : ¬Curated100Frontier9824 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-10276. The hypotheses imply metacompactness. -/
theorem op10276 : ¬Curated100Frontier10276 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := alex
  exact h inferInstance

/-- TBE-OP-10408. The hypotheses imply metacompactness. -/
theorem op10408 : ¬Curated100Frontier10408 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  have : ParacompactSpace X := sigma
  exact h inferInstance

/-- TBE-OP-10550. The hypotheses imply hereditary paracompactness. -/
theorem op10550 : ¬Curated100Frontier10550 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  exact h anti_hereditary

/-- TBE-OP-11071. The hypotheses imply a σ-locally finite base. -/
theorem op11071 : ¬Curated100Frontier11071 := by
  rintro ⟨X, t, h₁, h₂, h⟩
  exact h anti_basis

end

end TopologyByExample.OpenProblems.Solutions.CompactLayers

end _Consolidated_001

-- Source: HomogeneousSquare.lean
section _Consolidated_002

/-!
# Countably compact homogeneous envelopes

We answer Comfort's Questions 1B.3, 1B.4(b) and 1B.6 in *Open Problems in
Topology* (1990), pp. 323–324. Every countably compact Tychonoff space Y is a
retract of a countably compact homogeneous Tychonoff space. Taking Y to be
Novák's space gives such a homogeneous space whose square fails pseudocompactness.

For context see W. W. Comfort and J. van Mill, *On the product of homogeneous
spaces*, Topology Appl. 21 (1985), 297–308. Their work on homogeneous envelopes
and products motivated this construction.

## The orbit

We label a free group G by a function f into Y and take the subspace of Y^G
consisting of the rows x ↦ f(gx). Left multiplication permutes the columns
and acts transitively on the rows. The initial generator for y has label y,
and its row agrees with the identity row away from the identity column.
Thus the assignment of these rows is a continuous section of evaluation.

## Adding limits

For every nonidentity δ we maintain the rule

    f(gδ) = f(δ)  or  f(g) = f(δ⁻¹).

Thus if one column is injective on a subsequence, every other column takes
only finitely many values there. Countable compactness of Y now supplies a
free ultrafilter along which all columns converge. We adjoin one generator
for each requested sequence of rows to realize such a limit row h.

To label a reduced word, read its last new letter and the old suffix x.
For a positive new letter use its chosen h(x). For a negative one use f(x).
This preserves the rule for old differences by taking limits. For new δ
either its last new letter survives in the product or the inverse of that
letter and its preceding prefix form a suffix of the multiplier. In both
cases the rule follows. New columns are constant across the old rows and
the new positive generator rows, so all requested limits hold there too.

We assign generators in advance at each countable ordinal. The largest
ordinal in a reduced word determines its stage. Every sequence of words
lies below a common countable ordinal and receives a limit row.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Filter Set Topology TopologicalSpace FreeGroup
namespace TopologyByExample.OpenProblems.Solutions.HomogeneousSquare

section Words

variable {A Y : Type} [DecidableEq A]

/-- In a product of two reduced words only the boundary cancels. -/
private theorem split_reduce (u v : List (A × Bool)) (hu : IsReduced u) (hv : IsReduced v) :
    ∃ a b c, u = a ++ invRev c ∧ v = c ++ b ∧ reduce (u ++ v) = a ++ b := by
  induction u with
  | nil => exact ⟨[], v, [], rfl, rfl, hv.reduce_eq⟩
  | cons x l ih =>
    obtain ⟨a, b, c, e, rfl, h⟩ := ih (hu.infix ⟨[x], [], by simp⟩)
    rw [List.cons_append, reduce.cons, h]
    cases a with
    | nil =>
      simp only [List.nil_append] at e ⊢
      subst l
      cases b with
      | nil => exact ⟨[x], [], c, rfl, rfl, rfl⟩
      | cons y b =>
        by_cases he : x.1 = y.1 ∧ x.2 = !y.2
        · refine ⟨[], b, c ++ [y], ?_, by simp, ite_eq_left he⟩
          rw [invRev_append, List.nil_append]
          exact congrArg (· :: invRev c) (Prod.ext he.1 he.2)
        · exact ⟨[x], y :: b, c, rfl, rfl, ite_eq_right he⟩
    | cons y a =>
      subst l
      have he : ¬(x.1 = y.1 ∧ x.2 = !y.2) := by
        intro hxy
        have h₂ := (isReduced_cons_cons.mp hu).1 hxy.1
        have heq := h₂.symm.trans hxy.2
        simp only [Bool.eq_not_self] at heq
      exact ⟨x :: y :: a, b, c, rfl, rfl, ite_eq_right he⟩

private theorem split_mul (u v : FreeGroup A) :
    ∃ a b c, u.toWord = a ++ invRev c ∧ v.toWord = c ++ b ∧ (u * v).toWord = a ++ b := by
  rw [toWord_mul]
  exact split_reduce _ _ isReduced_toWord isReduced_toWord

section
omit [DecidableEq A]

variable (old : A → Prop)

/-- A word using only earlier generators. -/
private def Early (l : List (A × Bool)) := ∀ t ∈ l, old t.1

private theorem early_append {l r : List (A × Bool)} :
    Early old (l ++ r) ↔ Early old l ∧ Early old r := by
  simp only [Early, List.mem_append, or_imp, forall_and]

private theorem early_inv {l : List (A × Bool)} : Early old (invRev l) ↔ Early old l := by
  simp [Early, invRev, and_comm]

variable (f : FreeGroup A → Y) (H : A → FreeGroup A → Y)

open scoped Classical in
/-- Read the last new letter, interpreting the old suffix in the appropriate row. -/
private def read : List (A × Bool) → Y
  | [] => f 1
  | t :: l => if Early old l then
      if old t.1 then f (mk (t :: l))
      else if t.2 then H t.1 (mk l) else f (mk l)
    else read l

private theorem read_early {l : List (A × Bool)} (hl : Early old l) :
    read old f H l = f (mk l) := by
  cases l with
  | nil => rfl
  | cons t l =>
    have ht := hl t (by simp only [List.mem_cons, true_or])
    have h : Early old l := fun z hz ↦ hl z (List.mem_cons_of_mem _ hz)
    simp only [read, ite_eq_left ht, ite_eq_left h]

private theorem read_suffix (a : List (A × Bool)) {b : List (A × Bool)} (hb : ¬Early old b) :
    read old f H (a ++ b) = read old f H b := by
  induction a with
  | nil => rfl
  | cons t a ih =>
    rw [List.cons_append, read, ite_eq_right (fun h ↦ hb ((early_append old).mp h).2)]
    exact ih

variable {old f H}

end
variable {old : A → Prop} {f : FreeGroup A → Y} {H : A → FreeGroup A → Y}
private theorem early_mk {l : List (A × Bool)} (hl : Early old l) :
    Early old (mk l).toWord :=
  fun t ht ↦ hl t (FreeGroup.reduce.red.sublist.subset ht)

private theorem early_mul {a b : FreeGroup A} (ha : Early old a.toWord)
    (hb : Early old b.toWord) : Early old (a * b).toWord :=
  fun t ht ↦ ((early_append old).mpr ⟨ha, hb⟩) t (toWord_mul_sublist a b |>.subset ht)

private theorem early_inv_word {a : FreeGroup A} (ha : Early old a.toWord) :
    Early old a⁻¹.toWord := by rwa [toWord_inv, early_inv]

private def extend (old : A → Prop) (f : FreeGroup A → Y) (H : A → FreeGroup A → Y)
    (g : FreeGroup A) : Y := read old f H g.toWord

private theorem extend_early {g : FreeGroup A} (hg : Early old g.toWord) :
    extend old f H g = f g := by
  rw [extend, read_early _ _ _ hg, mk_toWord]

/-- For a new difference either its last new letter survives, or the multiplier
ends in exactly the inverse suffix responsible for the cancellation. -/
private theorem extend_new {δ : FreeGroup A} (hδ : ¬Early old δ.toWord) (g : FreeGroup A) :
    extend old f H (g * δ) = extend old f H δ ∨ extend old f H g = extend old f H δ⁻¹ := by
  obtain ⟨a, b, c, hg, hd, hp⟩ := split_mul g δ
  unfold extend
  by_cases hb : Early old b
  · have hc : ¬Early old (invRev c) := by
      rw [hd, early_append] at hδ
      rw [early_inv]
      exact fun h ↦ hδ ⟨h, hb⟩
    right
    rw [hg, toWord_inv, hd, invRev_append, read_suffix _ _ _ _ hc, read_suffix _ _ _ _ hc]
  · left
    rw [hp, hd, read_suffix _ _ _ _ hb, read_suffix _ _ _ _ hb]

private theorem extend_left {g z : FreeGroup A} (hg : Early old g.toWord)
    (hz : ¬Early old z.toWord) : extend old f H (g * z) = extend old f H z := by
  obtain ⟨a, b, c, hg', hd, hp⟩ := split_mul g z
  rw [hg', early_append, early_inv] at hg
  have hb : ¬ Early old b := by
    rw [hd, early_append] at hz
    exact fun h ↦ hz ⟨hg.2, h⟩
  rw [extend, extend, hp, hd, read_suffix _ _ _ _ hb, read_suffix _ _ _ _ hb]

private theorem extend_gen_new {z : FreeGroup A} (hz : ¬Early old z.toWord)
    (s : A) : extend old f H (of s * z) = extend old f H z := by
  rw [extend, extend, of, toWord_mk_mul_eq]
  cases hl : z.toWord with
  | nil => exact (hz (hl ▸ by simp [Early])).elim
  | cons t l =>
    rw [hl] at hz
    by_cases he : t = (s, false)
    · subst t
      have hs : Early old l → ¬old s := fun h ho ↦ hz (by simpa [Early, ho] using h)
      simp only [List.head?_cons, Bool.not_true, ite_true, List.tail_cons]
      by_cases h : Early old l
      · rw [read_early _ _ _ h, read, ite_eq_left h, ite_eq_right (hs h)]
        rfl
      · rw [read, ite_eq_right h]
    · simp only [List.head?_cons, Bool.not_true, Option.some.injEq, ite_eq_right he]
      rw [read, ite_eq_right hz]

private theorem extend_gen_old {s : A} (hs : ¬old s) {z : FreeGroup A} (hz : Early old z.toWord) :
    extend old f H (of s * z) = H s z := by
  have hne : z.toWord.head? ≠ some (s, false) :=
    fun h ↦ hs (hz _ (List.mem_of_mem_head? h))
  rw [extend, of, toWord_mk_mul_eq, Bool.not_true, ite_eq_right hne, read, ite_eq_left hz,
    ite_eq_right hs, mk_toWord]
  rfl

omit [DecidableEq A] in
private theorem split_last {a : List (A × Bool)} (ha : ¬Early old a) :
    ∃ u t v, a = u ++ t :: v ∧ ¬old t.1 ∧ Early old v := by
  induction a with
  | nil => exact (ha (by simp [Early])).elim
  | cons x l ih =>
    by_cases h : Early old l
    · exact ⟨[], x, l, rfl, fun ho ↦ ha (by simpa [Early, ho] using h), h⟩
    obtain ⟨u, t, v, heq, ht, hv⟩ := ih h
    exact ⟨x :: u, t, v, by rw [heq, List.cons_append], ht, hv⟩

omit [DecidableEq A] in
private theorem read_last (u : List (A × Bool)) {t : A × Bool} (ht : ¬old t.1)
    {v : List (A × Bool)} (hv : Early old v) :
    read old f H (u ++ t :: v) = (if t.2 then H t.1 else f) (mk v) := by
  have h : ¬Early old (t :: v) := fun h' ↦ ht (h' t (by simp only [List.mem_cons, true_or]))
  rw [read_suffix _ _ _ _ h, read, ite_eq_left hv, ite_eq_right ht]
  split <;> rfl

/-- For an old difference and a new multiplier, both values come from one
of the chosen rows, at two old arguments differing by the same element. -/
private theorem extend_right {δ g : FreeGroup A} (hδ : Early old δ.toWord)
    (hg : ¬Early old g.toWord) :
    ∃ t : A × Bool, ¬old t.1 ∧ ∃ x : FreeGroup A, Early old x.toWord ∧
      extend old f H g = (if t.2 then H t.1 else f) x ∧
      extend old f H (g * δ) = (if t.2 then H t.1 else f) (x * δ) := by
  obtain ⟨a, b, c, h₁, h₂, h₃⟩ := split_mul g δ
  rw [h₂, early_append] at hδ
  have hc := (early_inv old).mpr hδ.1
  rw [h₁, early_append] at hg
  obtain ⟨u, t, v, rfl, ht, hv⟩ := split_last (fun h ↦ hg ⟨h, hc⟩)
  have hv' := (early_append old).mpr ⟨hv, hc⟩
  refine ⟨t, ht, mk (v ++ invRev c), early_mk hv', ?_, ?_⟩
  · rw [extend, h₁, List.append_assoc, List.cons_append, read_last _ ht hv']
  · have he : mk (v ++ invRev c) * δ = mk (v ++ b) := by
      have hd : δ = mk (c ++ b) := by rw [← h₂, mk_toWord]
      rw [hd, ← mul_mk, ← mul_mk, ← mul_mk, ← inv_mk, mul_assoc, inv_mul_cancel_left]
    rw [extend, h₃, List.append_assoc, List.cons_append, he,
      read_last _ ht ((early_append old).mpr ⟨hv, hδ.2⟩)]

end Words

private theorem finite_limit {Y : Type} [TopologicalSpace Y] (p : Ultrafilter ℕ)
    (a : ℕ → Y) {E : Set Y} (hE : E.Finite) (ha : ∀ᶠ n in p, a n ∈ E) :
    ∃ y, Tendsto a p (𝓝 y) := by
  obtain ⟨y, _, hy⟩ := hE.isCompact.ultrafilter_le_nhds' (p.map a) ha
  exact ⟨y, hy⟩

/-- If two distinct columns cannot simultaneously avoid a fixed finite set, there
is a free ultrafilter along which all the columns have limits. -/
private theorem row_limits {Y G : Type} [TopologicalSpace Y] [CountablyCompactSpace Y] [Group G]
    (f : G → Y) (v : ℕ → G)
    (hv : ∀ x y : G, x ≠ y → ∃ E : Set Y, E.Finite ∧
      ∀ n : ℕ, f (v n * x) ∈ E ∨ f (v n * y) ∈ E) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ∀ x, ∃ y, Tendsto (fun n ↦ f (v n * x)) p (𝓝 y) := by
  classical
  let a : G → ℕ → Y := fun x n ↦ f (v n * x)
  by_cases h : ∀ x, (range (a x)).Finite
  · obtain ⟨p, hp⟩ := exists_ultrafilter_iff.mpr (inferInstance : (atTop : Filter ℕ).NeBot)
    exact ⟨p, hp, fun x ↦ finite_limit p (a x) (h x)
      (Eventually.of_forall fun n ↦ mem_range_self n)⟩
  push Not at h
  obtain ⟨x, hx⟩ := h
  let e := Set.Infinite.natEmbedding (range (a x)) hx
  choose u hu using fun n : ℕ ↦ (e n).property
  have hi : Function.Injective (a x ∘ u) := by
    intro n m he
    apply e.injective
    exact Subtype.ext ((hu n).symm.trans (he.trans (hu m)))
  have hu' : Function.Injective u := fun _ _ he ↦ hi (congrArg (a x) he)
  obtain ⟨b, _, hb⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (a x ∘ u) (Eventually.of_forall fun _ ↦ mem_univ _)
  obtain ⟨p, hp, hpb⟩ := mapClusterPt_iff_ultrafilter.mp hb
  have htop : Tendsto u atTop atTop := by
    simpa only [Nat.cofinite_eq_atTop] using hu'.tendsto_cofinite
  refine ⟨p.map u, (htop.mono_left hp), fun z ↦ ?_⟩
  by_cases hz : x = z
  · subst z
    exact ⟨b, tendsto_map'_iff.mpr hpb⟩
  obtain ⟨E, hE, he⟩ := hv x z hz
  apply finite_limit (p.map u) (a z) hE
  have hn : ∀ᶠ n in (p : Filter ℕ), (a x ∘ u) n ∉ E := by
    have ht : Tendsto (a x ∘ u) atTop cofinite := by
      simpa only [Nat.cofinite_eq_atTop] using hi.tendsto_cofinite
    exact (ht.mono_left hp).eventually hE.compl_mem_cofinite
  exact hn.mono fun n hn' ↦ (he (u n)).resolve_left hn'

section Limits
variable {A Y : Type} [DecidableEq A] [TopologicalSpace Y] [T2Space Y]
  [CountablyCompactSpace Y]

private def Strip (old : A → Prop) (f h : FreeGroup A → Y) : Prop :=
  ∀ δ : FreeGroup A, δ ≠ 1 → Early old δ.toWord →
    ∀ g : FreeGroup A, Early old g.toWord → h (g * δ) = f δ ∨ h g = f δ⁻¹

omit [TopologicalSpace Y] [T2Space Y] [CountablyCompactSpace Y] in
private theorem strip_extend {old : A → Prop} {f : FreeGroup A → Y}
    {H : A → FreeGroup A → Y} (hf : Strip old f f) (hH : ∀ s, Strip old f (H s))
    (δ : FreeGroup A) (hδ : δ ≠ 1) (g : FreeGroup A) :
    extend old f H (g * δ) = extend old f H δ ∨
    extend old f H g = extend old f H δ⁻¹ := by
  by_cases hd : Early old δ.toWord
  · rw [extend_early hd, extend_early (early_inv_word hd)]
    by_cases hg : Early old g.toWord
    · rw [extend_early hg, extend_early (early_mul hg hd)]
      exact hf δ hδ hd g hg
    obtain ⟨t, -, x, hx, h₁, h₂⟩ := extend_right (f := f) (H := H) hd hg
    rw [h₁, h₂]
    split
    · exact hH _ δ hδ hd x hx
    · exact hf δ hδ hd x hx
  exact extend_new hd g

private def Realizes (old : A → Prop) (f : FreeGroup A → Y) (v : ℕ → FreeGroup A)
    (h : FreeGroup A → Y) : Prop :=
  (∀ n, Early old (v n).toWord) →
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ∀ x : FreeGroup A, Early old x.toWord → Tendsto (fun n ↦ f (v n * x)) p (𝓝 (h x))

private theorem select_row {old : A → Prop} {f : FreeGroup A → Y} (v : ℕ → FreeGroup A)
    (hf : Strip old f f) :
    ∃ h : FreeGroup A → Y, Strip old f h ∧ Realizes old f v h := by
  classical
  by_cases hv : ∀ n, Early old (v n).toWord
  swap
  · exact ⟨f, hf, fun h ↦ (hv h).elim⟩
  let F (x : FreeGroup A) := if Early old x.toWord then f x else f 1
  have he (n : ℕ) (x : FreeGroup A) (hx : Early old x.toWord) :
      F (v n * x) = f (v n * x) := ite_eq_left (early_mul (hv n) hx)
  have hn (n : ℕ) (x : FreeGroup A) (hx : ¬Early old x.toWord) : F (v n * x) = f 1 := by
    apply ite_eq_right
    intro h
    apply hx
    simpa only [inv_mul_cancel_left] using early_mul (early_inv_word (hv n)) h
  obtain ⟨p, hp, hlim⟩ := row_limits F v (by
    intro x y hxy
    by_cases hx : Early old x.toWord
    swap
    · exact ⟨{f 1}, finite_singleton _, fun n ↦ Or.inl (hn n x hx)⟩
    by_cases hy : Early old y.toWord
    swap
    · exact ⟨{f 1}, finite_singleton _, fun n ↦ Or.inr (hn n y hy)⟩
    let δ := x⁻¹ * y
    refine ⟨{f δ, f δ⁻¹}, (finite_singleton _).insert _, fun n ↦ ?_⟩
    rw [he n x hx, he n y hy]
    have h : δ ≠ 1 := mt inv_mul_eq_one.mp hxy
    have h' := hf δ h (early_mul (early_inv_word hx) hy) _ (early_mul (hv n) hx)
    rw [mul_assoc, show x * δ = y from mul_inv_cancel_left _ _] at h'
    exact h'.symm.imp (fun h ↦ mem_insert_of_mem _ h) (fun h ↦ Or.inl h))
  choose H hH using hlim
  have ht (x : FreeGroup A) (hx : Early old x.toWord) :
      Tendsto (fun n ↦ f (v n * x)) p (𝓝 (H x)) := by
    simpa only [he _ x hx] using hH x
  refine ⟨H, ?_, fun _ ↦ ⟨p, hp, ht⟩⟩
  intro δ hδ hd g hg
  have hp' := (ht (g * δ) (early_mul hg hd)).prodMk_nhds (ht g hg)
  have hc : IsClosed {z : Y × Y | z.1 = f δ ∨ z.2 = f δ⁻¹} :=
    (isClosed_eq continuous_fst continuous_const).union
      (isClosed_eq continuous_snd continuous_const)
  apply hc.mem_of_tendsto hp'
  exact Eventually.of_forall fun n ↦ by
    simpa only [mul_assoc, mem_ofPred_eq] using hf δ hδ hd _ (early_mul (hv n) hg)

end Limits

open Cardinal in
/-- A common index type for the initial labels and all requests for sequence limits.
Taking sequences once suffices, since a sequence of sequences can be flattened. -/
private theorem exists_codes (Y : Type) [Nonempty Y] :
    ∃ (K : Type) (_ : Nonempty K) (base : K → Y)
      (code : K → ℕ → FreeGroup (OmegaOne × K)),
      Function.Surjective base ∧ Function.Surjective code := by
  classical
  let K := ℕ → OmegaOne × Y
  have ho : #OmegaOne ≤ #K :=
    mk_le_of_injective (f := fun x _ ↦ (x, Classical.arbitrary Y))
      (fun _ _ h ↦ congrArg Prod.fst (congrFun h 0))
  have hi : ℵ₀ ≤ #K := (aleph0_le_mk OmegaOne).trans ho
  have hpow : #K ^ ℵ₀ = #K := by
    unfold K
    rw [mk_arrow, lift_id, lift_id, mk_nat, ← power_mul,
      mul_eq_left le_rfl le_rfl aleph0_ne_zero]
  have he : #(ℕ → FreeGroup (OmegaOne × K)) = #K := by
    rw [mk_arrow, lift_id, lift_id, mk_nat, mk_freeGroup, mk_prod, lift_id, lift_id,
      mul_eq_right hi ho (mk_ne_zero _), max_eq_left hi, hpow]
  obtain ⟨e⟩ := Cardinal.eq.mp he.symm
  exact ⟨K, inferInstance, fun k ↦ (k 0).2, e, fun y ↦ ⟨fun _ ↦ (⊥, y), rfl⟩, e.surjective⟩

section Construction

variable {K Y : Type} [DecidableEq K]
private abbrev Word (K : Type) := FreeGroup (OmegaOne × K)

private def rank (x : Word K) : OmegaOne :=
  x.toWord.toFinset.sup fun t ↦ t.1.1

private def prior (α : OmegaOne) (t : OmegaOne × K) : Prop := t.1 < α

private theorem early_iff {x : Word K} {α : OmegaOne} (hα : ⊥ < α) :
    Early (prior α) x.toWord ↔ rank x < α := by
  simp only [rank, Finset.sup_lt_iff hα, List.mem_toFinset, Early, prior]

private theorem early_bot {x : Word K} :
    Early (prior ⊥) x.toWord ↔ x = 1 := by
  rw [← toWord_eq_nil_iff]
  simp only [Early, prior, not_lt_bot, imp_false, Prod.forall, Bool.forall_bool,
      List.eq_nil_iff_forall_not_mem]

private theorem not_early_rank {x : Word K} (hx : x ≠ 1) :
    ¬Early (prior (rank x)) x.toWord := by
  rcases eq_or_lt_of_le (bot_le : ⊥ ≤ rank x) with h | h
  · rwa [← h, early_bot]
  · rw [early_iff h]
    exact lt_irrefl _

private theorem rank_one : rank (1 : Word K) = ⊥ := by simp only [rank, toWord_one,
    List.toFinset_nil, Finset.sup_empty]

private theorem rank_of (s : OmegaOne × K) : rank (of s) = s.1 := by
  simp only [rank, of, toWord_mk, reduce.cons, Bool.true_eq, Bool.not_eq_eq_eq_not, Bool.not_true,
      reduce_nil, List.toFinset_cons, List.toFinset_nil, insert_empty_eq, Finset.sup_singleton]

private theorem rank_mul (x y : Word K) : rank (x * y) ≤ max (rank x) (rank y) := by
  rw [rank]
  refine Finset.sup_le fun t ht ↦ ?_
  rcases List.mem_append.mp ((toWord_mul_sublist x y).subset (List.mem_toFinset.mp ht))
    with hx | hy
  · exact le_max_of_le_left (Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hx))
  · exact le_max_of_le_right (Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hy))

private theorem rank_inv (x : Word K) : rank x⁻¹ ≤ rank x := by
  rw [rank, toWord_inv]
  refine Finset.sup_le fun t ht ↦ ?_
  have h := List.mem_toFinset.mp ht
  simp only [invRev, List.mem_map, List.mem_reverse] at h
  obtain ⟨u, hu, rfl⟩ := h
  exact Finset.le_sup (f := fun t ↦ t.1.1) (List.mem_toFinset.mpr hu)

variable [TopologicalSpace Y] [T2Space Y] [CountablyCompactSpace Y]
  (d : Y) (base : K → Y) (codes : K → ℕ → FreeGroup (OmegaOne × K))

open scoped Classical in
/-- At stage zero the new rows are the labels. At all later stages they
realize sequence limits chosen in the old columns. -/
private def entries (requests : K → ℕ → Word K) (α : OmegaOne) (f : Word K → Y)
    (s : OmegaOne × K) : Word K → Y :=
  if α = ⊥ then fun _ ↦ base s.2
  else if hf : Strip (prior α) f f then (select_row (requests s.2) hf).choose
  else f

private theorem entries_strip (α : OmegaOne) {f : Word K → Y}
    (hf : Strip (prior α) f f) (s : OmegaOne × K) :
    Strip (prior α) f (entries base codes α f s) := by
  by_cases ha : α = ⊥
  · subst α
    exact fun _ hδ hd ↦ (hδ (early_bot.mp hd)).elim
  rw [entries, ite_eq_right ha, dite_eq_left hf]
  exact (select_row (codes s.2) hf).choose_spec.1

private def stage : OmegaOne → Word K → Y :=
  wellFounded_lt.fix fun α rec ↦
    let f := fun x : Word K ↦ if h : rank x < α then rec (rank x) h x else d
    extend (prior α) f (entries base codes α f)

private def label (x : Word K) := stage d base codes (rank x) x

private def previous (α : OmegaOne) (x : Word K) : Y :=
  if rank x < α then label d base codes x else d

private theorem stage_eq (α : OmegaOne) :
    stage d base codes α = extend (prior α) (previous d base codes α)
      (entries base codes α (previous d base codes α)) := by
  rw [stage, WellFounded.fix_eq]
  simp only [dite_eq_ite]
  rfl

private theorem stage_stable {x : Word K} {α : OmegaOne} (hx : rank x ≤ α) :
    stage d base codes α x = label d base codes x := by
  rcases hx.eq_or_lt with h | h
  · rw [label, h]
  rw [stage_eq, extend_early ((early_iff (bot_le.trans_lt h)).mpr h),
    previous, ite_eq_left h]

private theorem previous_stable {x : Word K} {β α : OmegaOne}
    (hβα : β < α) (hx : rank x ≤ β) :
    previous d base codes α x = stage d base codes β x := by
  rw [previous, ite_eq_left (hx.trans_lt hβα), stage_stable d base codes hx]

private theorem previous_strip (α : OmegaOne) :
    Strip (prior α) (previous d base codes α) (previous d base codes α) := by
  induction α using (wellFounded_lt (α := OmegaOne)).induction with
  | h α ih =>
    intro δ hδ hd g hg
    have hα : ⊥ < α := bot_lt_iff_ne_bot.mpr fun h ↦
      hδ (early_bot.mp (h ▸ hd))
    let β := max (rank g) (rank δ)
    have hb : β < α := max_lt ((early_iff hα).mp hg) ((early_iff hα).mp hd)
    have hg' : rank g ≤ β := le_max_left _ _
    have hd' : rank δ ≤ β := le_max_right _ _
    rw [previous_stable d base codes hb (rank_mul g δ), previous_stable d base codes hb hd',
      previous_stable d base codes hb hg', previous_stable d base codes hb ((rank_inv δ).trans hd'),
      stage_eq]
    exact strip_extend (ih β hb) (entries_strip base codes β (ih β hb)) δ hδ g

private theorem label_old_new {g z : Word K} (h : rank g < rank z) :
    label d base codes (g * z) = label d base codes z := by
  have hz : z ≠ 1 := fun he ↦ by
    rw [he, rank_one] at h
    exact not_lt_of_ge bot_le h
  rw [← stage_stable d base codes ((rank_mul g z).trans (max_le h.le le_rfl)),
    label, stage_eq]
  exact extend_left ((early_iff (bot_le.trans_lt h)).mpr h) (not_early_rank hz)

private theorem label_gen_new (s : OmegaOne × K) {z : Word K} (hz : z ≠ 1)
    (h : s.1 ≤ rank z) : label d base codes (of s * z) = label d base codes z := by
  have hs : rank (of s) ≤ rank z := by rwa [rank_of]
  rw [← stage_stable d base codes ((rank_mul (of s) z).trans (max_le hs le_rfl)),
    label, stage_eq]
  exact extend_gen_new (not_early_rank hz) s

private theorem label_base (k : K) : label d base codes (of (⊥, k)) = base k := by
  rw [label, rank_of, stage_eq]
  conv_lhs => arg 4; rw [← mul_one (of (⊥, k))]
  rw [extend_gen_old (old := prior ⊥) (not_lt.mpr le_rfl) (early_bot.mpr rfl)]
  simp only [entries, ite_true]

private theorem realizes_sequence (α : OmegaOne) (hα : ⊥ < α)
    (k : K) (hv : ∀ n, rank (codes k n) < α) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧ ∀ x : Word K,
      Tendsto (fun n ↦ label d base codes (codes k n * x)) p
        (𝓝 (label d base codes (of (α, k) * x))) := by
  let f := previous d base codes α
  have hf := previous_strip d base codes α
  have hr : Realizes (prior α) f (codes k) (entries base codes α f (α, k)) := by
    rw [entries, ite_eq_right hα.ne', dite_eq_left hf]
    exact (select_row (codes k) hf).choose_spec.2
  obtain ⟨p, hp, hx⟩ := hr (fun n ↦ (early_iff hα).mpr (hv n))
  refine ⟨p, hp, fun x ↦ ?_⟩
  rcases lt_or_ge (rank x) α with h | h
  · have hl : rank (of (α, k) * x) ≤ α :=
      (rank_mul _ _).trans (max_le (rank_of _).le h.le)
    rw [← stage_stable d base codes hl, stage_eq,
      extend_gen_old (old := prior α) (not_lt.mpr le_rfl) ((early_iff hα).mpr h)]
    apply (hx x ((early_iff hα).mpr h)).congr'
    exact Eventually.of_forall fun n ↦ ite_eq_left ((rank_mul (codes k n) x).trans_lt
      (max_lt (hv n) h))
  · have hne : x ≠ 1 := fun he ↦ by
      rw [he, rank_one] at h
      exact hα.not_ge h
    rw [label_gen_new d base codes _ hne h]
    exact tendsto_const_nhds.congr' (Eventually.of_forall fun n ↦
      (label_old_new d base codes ((hv n).trans_le h)).symm)

end Construction

private theorem exists_labelling (Y : Type) [TopologicalSpace Y] [T2Space Y]
    [CountablyCompactSpace Y] [Nonempty Y] :
    ∃ (G : Type) (_ : Group G) (f : G → Y) (s : Y → G), (∀ y, f (s y) = y) ∧
      (∀ y (x : G), x ≠ 1 → f (s y * x) = f x) ∧
      ∀ v : ℕ → G, ∃ (p : Ultrafilter ℕ) (g : G), (p : Filter ℕ) ≤ atTop ∧
        ∀ x, Tendsto (fun n ↦ f (v n * x)) p (𝓝 (f (g * x))) := by
  classical
  obtain ⟨K, _, base, codes, hb, hc⟩ := exists_codes Y
  let d := Classical.arbitrary Y
  choose i hi using hb
  refine ⟨Word K, inferInstance, label d base codes, fun y ↦ of (⊥, i y),
    fun y ↦ (label_base d base codes _).trans (hi y),
    fun y x hx ↦ label_gen_new d base codes _ hx bot_le, ?_⟩
  intro v
  obtain ⟨k, rfl⟩ := hc v
  obtain ⟨α, hα, hv⟩ := OmegaOne.exists_gt_and_forall_gt ⊥ (fun n ↦ rank (codes k n))
  obtain ⟨p, hp, ht⟩ := realizes_sequence d base codes α hα k hv
  exact ⟨p, of (α, k), hp, ht⟩

section Orbit

variable {G Y : Type} [Group G] [TopologicalSpace Y]

private def row (f : G → Y) (g x : G) : Y := f (g * x)

/-- Left multiplication permutes the columns and hence translates the rows. -/
private def shift (f : G → Y) (k : G) (z : range (row f)) : range (row f) :=
  ⟨fun x ↦ z.val (k * x), by
    obtain ⟨g, hg⟩ := z.property
    exact ⟨g * k, by rw [← hg]; funext x; simp only [row, mul_assoc]⟩⟩

private theorem continuous_shift (f : G → Y) (k : G) : Continuous (shift f k) := by
  refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
  exact (continuous_apply (k * x)).comp continuous_subtypeVal

private theorem homogeneous (f : G → Y) : IsHomogeneousSpace (range (row f)) := by
  rintro ⟨_, g, rfl⟩ ⟨_, h, rfl⟩
  let k := g⁻¹ * h
  let e : range (row f) ≃ₜ range (row f) :=
    { toFun := shift f k
      invFun := shift f k⁻¹
      left_inv := fun z ↦ Subtype.ext (funext fun x ↦ by simp [shift])
      right_inv := fun z ↦ Subtype.ext (funext fun x ↦ by simp [shift])
      continuous_toFun := continuous_shift f k
      continuous_invFun := continuous_shift f k⁻¹ }
  refine ⟨e, Subtype.ext (funext fun x ↦ ?_)⟩
  change f (g * (k * x)) = f (h * x)
  simp only [← mul_assoc, mul_inv_cancel, one_mul, k]

private theorem compact_rows (f : G → Y) (hv : ∀ v : ℕ → G,
    ∃ (p : Ultrafilter ℕ) (g : G), (p : Filter ℕ) ≤ atTop ∧
      ∀ x, Tendsto (fun n ↦ f (v n * x)) p (𝓝 (f (g * x)))) :
    CountablyCompactSpace (range (row f)) := by
  refine isCountablyCompact_univ_iff.mp (IsCountablyCompact.of_seq_clusterPt fun z _ ↦ ?_)
  choose v h using fun n ↦ (z n).property
  obtain ⟨p, g, hp, hg⟩ := hv v
  refine ⟨⟨row f g, g, rfl⟩, mem_univ _, mapClusterPt_iff_ultrafilter.mpr
    ⟨p, hp, tendsto_subtype_rng.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)⟩⟩
  exact (hg x).congr (fun n ↦ congrFun (h n) x)

end Orbit

open TopologicalGroups Opit1GeneralContinuaAlgCp

/-- TBE-OP-3985. A countably compact Tychonoff space is a retract of such a
space that is homogeneous. The section varies only at the identity column. -/
public theorem op3985 : ComfortCountablyCompactRetractOfHomogeneous := by
  intro Y _ _ _
  rcases isEmpty_or_nonempty Y with h | h
  · exact ⟨Y, inferInstance, inferInstance, fun y ↦ isEmptyElim y, inferInstance,
      id, id, continuous_id, continuous_id, fun _ ↦ rfl⟩
  obtain ⟨G, _, f, s, hs, hc, hv⟩ := exists_labelling Y
  let i : Y → range (row f) := fun y ↦ ⟨row f (s y), s y, rfl⟩
  refine ⟨range (row f), inferInstance, inferInstance, homogeneous f, compact_rows f hv,
    i, fun z ↦ z.val 1, ?_, (continuous_apply 1).comp continuous_subtypeVal,
    fun y ↦ by simp only [row, mul_one, hs, i]⟩
  refine Continuous.subtype_mk (continuous_pi fun x ↦ ?_) _
  change Continuous (fun y ↦ f (s y * x))
  by_cases hx : x = 1
  · simp only [hx, mul_one, hs]
    exact continuous_id
  · simp only [fun y ↦ hc y x hx]
    exact continuous_const

/-- TBE-OP-0781. Evaluation maps the square continuously onto Novák's square. -/
public theorem op0781 : ComfortCountablyCompactHomogeneousNonPseudocompactSquareZfc := by
  obtain ⟨X, _, hT, hH, hC, i, r, _, hr, hi⟩ :=
    op3985 NovakSpace.Carrier inferInstance inferInstance
  refine ⟨X, inferInstance, hT, hH, hC, fun h ↦ NovakSpace.not_pseudocompactSpace_square ?_⟩
  have hs : Function.Surjective r := fun y ↦ ⟨i y, hi y⟩
  exact PseudocompactSpace.of_surjective (hr.prodMap hr) (hs.prodMap hs)

/-- TBE-OP-0897. The countably compact example is itself pseudocompact. -/
public theorem op0897 : ComfortPseudocompactHomogeneousNonPseudocompactSquare := by
  obtain ⟨X, _, hT, hH, hC, hn⟩ := op0781
  exact ⟨X, inferInstance, hT, hH, inferInstance, hn⟩

end TopologyByExample.OpenProblems.Solutions.HomogeneousSquare

end

end _Consolidated_002

-- Source: LinearlyLindelofFirstCountableCh.lean
section _Consolidated_003

/-!
# Under CH there is no first-countable linearly Lindelöf non-Lindelöf Tychonoff space

Arhangel'skii and Buzyakova proved that first-countable linearly Lindelöf spaces have at most `𝔠`
points; a linearly Lindelöf space of network weight below `ℵ_ω` is Lindelöf. Under CH this makes
every first-countable linearly Lindelöf Hausdorff space Lindelöf. The main library proves this
directly (`TopologyByExample.LinearlyLindelof.lindelofSpace_of_ch`), which refutes the statement
of TBE-OP-2979 in any model of CH (certified by `TopologyByExample.Forcing.chIndependentOfZFC`).
The statement of TBE-OP-0745 is the negation of that of TBE-OP-2979, so the same theorem proves
TBE-OP-0745 under CH.

This is a formalization of a published result and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearlyLindelofFirstCountableCh

/-- TBE-OP-2979: under CH, every first-countable linearly Lindelöf Tychonoff space is Lindelöf, so
the statement fails. -/
theorem not_op2979 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ Opit2Ch18To37.PavlovAlephOmegaLtCImpliesFirstCountableLinearlyLindelof := by
  rintro ⟨X, _, _, _, hLL, hnot⟩
  exact hnot (LinearlyLindelof.lindelofSpace_of_ch hCH hLL)

/-- TBE-OP-0745: under CH, every first-countable linearly Lindelöf Tychonoff space is Lindelöf. -/
theorem op0745_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PearlTopologyProceedings2.OxfordArhangelskiiFirstCountableLinearlyLindelofIsLindelof :=
  fun _ _ _ _ hLL ↦ LinearlyLindelof.lindelofSpace_of_ch hCH hLL

end TopologyByExample.OpenProblems.Solutions.LinearlyLindelofFirstCountableCh

end

end _Consolidated_003

-- Source: OdLikePlanarModels.lean
section _Consolidated_004

/-!
# Models of simple triods and four-ods

Explicit homeomorphisms relate the planar models to the finite coordinate-axis models.
They identify the four-od instance of Lewis’s hierarchy with the Cook–Ingram–Lelek question.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public noncomputable section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems
open Opit1GeneralContinuaAlgCp Opit2Ch18To37
namespace TopologyByExample.OpenProblems.Solutions.OdLike

namespace Od3

private abbrev K := ↥Opit1GeneralContinuaAlgCp.simpleTriodSet
private abbrev S := SimpleModSpace 3

private def signedArm (p : ℝ × ℝ) : Fin 3 → ℝ :=
  ![p.1, -p.1, p.2]

private lemma arm_le (p : K) (i : Fin 3) : signedArm p i ≤ 1 := by
  rcases p.property with h | h
  all_goals fin_cases i <;> simp [signedArm] <;> grind

private def arm (p : K) (i : Fin 3) : unitInterval :=
  ⟨max (signedArm p i) 0, le_max_right _ _, max_le (arm_le p i) zero_le_one⟩

private lemma arm_cont (i : Fin 3) : Continuous (fun p : K ↦ arm p i) := by
  apply Continuous.subtype_mk
  fin_cases i <;> dsimp [signedArm] <;> fun_prop

private def encode (p : K) : S :=
  ⟨arm p, by
    intro i j hi hj
    have hpos (k : Fin 3) (hk : arm p k ≠ 0) : 0 < signedArm p k := by
      contrapose! hk
      exact Subtype.ext (max_eq_right hk)
    have hi' := hpos i hi
    have hj' := hpos j hj
    rcases p.property with h | h
    all_goals fin_cases i <;> fin_cases j <;> simp_all [signedArm] <;> grind⟩

private def coords (a : S) : ℝ × ℝ :=
  ((a.val 0 : ℝ) - a.val 1, (a.val 2 : ℝ))

private lemma sparse (a : S) (i j : Fin 3) (h : i ≠ j) :
    (a.val i : ℝ) = 0 ∨ (a.val j : ℝ) = 0 := by
  by_contra! hn
  exact h (a.property i j (fun h ↦ hn.1 (congrArg Subtype.val h))
    (fun h ↦ hn.2 (congrArg Subtype.val h)))

private lemma decode_mem (a : S) : coords a ∈ Opit1GeneralContinuaAlgCp.simpleTriodSet := by
  change (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _)
  dsimp only [coords, ne_eq, Fin.isValue]
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  grind

private def decode (a : S) : K := ⟨coords a, decode_mem a⟩

private lemma encode_decode (a : S) : encode (decode a) = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  fin_cases i <;> simp [encode, arm, signedArm, decode, coords, max_def] <;> grind

private lemma decode_encode (p : K) : decode (encode p) = p := by
  apply Subtype.ext
  apply Prod.ext
  all_goals
    rcases p.property with h | h
    all_goals simp [decode, coords, encode, arm, signedArm, max_def]; grind

/-- The planar model of the simple 3-od is homeomorphic to the coordinate-axis model. -/
def planarEquiv : ↥Opit1GeneralContinuaAlgCp.simpleTriodSet ≃ₜ SimpleModSpace 3 where
  toFun := encode
  invFun := decode
  left_inv := decode_encode
  right_inv := encode_decode
  continuous_toFun := (continuous_pi (fun i ↦ arm_cont i)).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold coords
    have h (i : Fin 3) : Continuous (fun a : S ↦ (a.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    exact (h 0 |>.sub (h 1)).prodMk (h 2)

end Od3

namespace Od4

private abbrev K := ↥Opit1GeneralContinuaAlgCp.simpleFourOdSet
private abbrev S := SimpleModSpace 4

private def signedArm (p : ℝ × ℝ) : Fin 4 → ℝ :=
  ![p.1, -p.1, p.2, -p.2]

private lemma arm_le (p : K) (i : Fin 4) : signedArm p i ≤ 1 := by
  rcases p.property with h | h
  all_goals fin_cases i <;> simp [signedArm] <;> grind

private def arm (p : K) (i : Fin 4) : unitInterval :=
  ⟨max (signedArm p i) 0, le_max_right _ _, max_le (arm_le p i) zero_le_one⟩

private lemma arm_cont (i : Fin 4) : Continuous (fun p : K ↦ arm p i) := by
  apply Continuous.subtype_mk
  fin_cases i <;> dsimp [signedArm] <;> fun_prop

private def encode (p : K) : S :=
  ⟨arm p, by
    intro i j hi hj
    have hpos (k : Fin 4) (hk : arm p k ≠ 0) : 0 < signedArm p k := by
      contrapose! hk
      exact Subtype.ext (max_eq_right hk)
    have hi' := hpos i hi
    have hj' := hpos j hj
    rcases p.property with h | h
    all_goals fin_cases i <;> fin_cases j <;> simp_all [signedArm] <;> grind⟩

private def coords (a : S) : ℝ × ℝ :=
  ((a.val 0 : ℝ) - a.val 1, (a.val 2 : ℝ) - a.val 3)

private lemma sparse (a : S) (i j : Fin 4) (h : i ≠ j) :
    (a.val i : ℝ) = 0 ∨ (a.val j : ℝ) = 0 := by
  by_contra! hn
  exact h (a.property i j (fun h ↦ hn.1 (congrArg Subtype.val h))
    (fun h ↦ hn.2 (congrArg Subtype.val h)))

private lemma decode_mem (a : S) : coords a ∈ Opit1GeneralContinuaAlgCp.simpleFourOdSet := by
  change (_ ∧ _ ∧ _) ∨ (_ ∧ _ ∧ _)
  dsimp only [coords, ne_eq, Fin.isValue]
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  have hb3 := (a.val 3).property
  have hs03 := sparse a 0 3 (by decide)
  have hs13 := sparse a 1 3 (by decide)
  have hs23 := sparse a 2 3 (by decide)
  grind

private def decode (a : S) : K := ⟨coords a, decode_mem a⟩

private lemma encode_decode (a : S) : encode (decode a) = a := by
  apply Subtype.ext
  funext i
  apply Subtype.ext
  have hb0 := (a.val 0).property
  have hb1 := (a.val 1).property
  have hs01 := sparse a 0 1 (by decide)
  have hb2 := (a.val 2).property
  have hs02 := sparse a 0 2 (by decide)
  have hs12 := sparse a 1 2 (by decide)
  have hb3 := (a.val 3).property
  have hs03 := sparse a 0 3 (by decide)
  have hs13 := sparse a 1 3 (by decide)
  have hs23 := sparse a 2 3 (by decide)
  fin_cases i <;> simp [encode, arm, signedArm, decode, coords, max_def] <;> grind

private lemma decode_encode (p : K) : decode (encode p) = p := by
  apply Subtype.ext
  apply Prod.ext
  all_goals
    rcases p.property with h | h
    all_goals simp [decode, coords, encode, arm, signedArm, max_def]; grind

/-- The planar model of the simple 4-od is homeomorphic to the coordinate-axis model. -/
def planarEquiv : ↥Opit1GeneralContinuaAlgCp.simpleFourOdSet ≃ₜ SimpleModSpace 4 where
  toFun := encode
  invFun := decode
  left_inv := decode_encode
  right_inv := encode_decode
  continuous_toFun := (continuous_pi (fun i ↦ arm_cont i)).subtype_mk _
  continuous_invFun := by
    apply Continuous.subtype_mk
    unfold coords
    have h (i : Fin 4) : Continuous (fun a : S ↦ (a.val i : ℝ)) :=
      continuous_subtypeVal.comp ((continuous_apply i).comp continuous_subtypeVal)
    exact (h 0 |>.sub (h 1)).prodMk ((h 2).sub (h 3))

end Od4

/-- Composing with a target homeomorphism preserves the fibers of each approximating map. -/
theorem kLike_congr {A B X : Type} [TopologicalSpace A] [TopologicalSpace B] [MetricSpace X]
    (e : A ≃ₜ B) (h : IsKLikeContinuum A X) : IsKLikeContinuum B X := by
  refine ⟨h.1, fun ε hε ↦ ?_⟩
  obtain ⟨f, hf, hsur, hd⟩ := h.2 ε hε
  refine ⟨e ∘ f, e.continuous.comp hf, e.surjective.comp hsur, fun b x y hx hy ↦ ?_⟩
  exact hd (f x) x y rfl (e.injective (hy.trans hx.symm))

/-- The fourth level of the simple-od hierarchy gives the Cook–Ingram–Lelek example. -/
theorem hierarchy_implies_four_triod :
    LewisAtriodicNOdLikeHierarchy → CookIngramLelekAtriodicSimpleFourOdNotTriodLike := by
  intro h
  obtain ⟨X, m, ha, h4, h3⟩ := h 3 (by decide)
  exact ⟨X, m, ha, kLike_congr Od4.planarEquiv.symm h4, fun h ↦ h3 (kLike_congr Od3.planarEquiv h)⟩
assert_standard_axioms hierarchy_implies_four_triod
end TopologyByExample.OpenProblems.Solutions.OdLike

end

end _Consolidated_004

-- Source: TbeOp0049.lean
section _Consolidated_005

/-!
# Schauder's conjecture for Hausdorff real topological vector spaces

The proof uses the strategy of controlled chain maps and a Lefschetz trace from
R. Cauty, *Rétractes absolus de voisinage algébriques* (2005). We work directly on
the compact convex set. The symmetric midpoint operation gives a degree bound on
local mod-two homology by the external square splitting and the higher diagonal.
Finiteness in each remaining degree yields a controlled finite-rank approximation
on singular chains. A trace argument then forces a fixed point.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Schauder

open Set EncyclopediaAndHandbook

variable {E : Type} [AddCommGroup E] [Module ℝ E] [TopologicalSpace E]

omit [TopologicalSpace E] in
/-- Conversion from the catalogue's segment convention to Mathlib convexity. -/
private theorem convex_of_segments {D : Set E} (hd : IsConvexSubset D) : Convex ℝ D := by
  intro x hx y hy a b ha hb hab
  have h : 1 - b = a := by linarith
  simpa only [h] using hd x hx y hy b hb (by linarith)

/-- Midpoint gives the required symmetric operation. -/
theorem hasMean_of_convex [ContinuousAdd E] [ContinuousSMul ℝ E]
    {D : Set E} (hd : Convex ℝ D) : PearlTopologyProceedings2.HasMean D := by
  refine ⟨fun p ↦ ⟨(1 / 2 : ℝ) • (p.1 : E) + (1 / 2 : ℝ) • (p.2 : E),
    hd p.1.property p.2.property (by norm_num) (by norm_num) (by norm_num)⟩, by fun_prop, ?_, ?_⟩
  · intro x
    apply Subtype.ext
    dsimp only
    rw [← add_smul, show (1 / 2 : ℝ) + 1 / 2 = 1 by norm_num, one_smul]
  · exact fun x y ↦ Subtype.ext (add_comm _ _)

/-- Apply the square vanishing bound to the midpoint on the original compact convex set. -/
theorem schauder_of_squareVanishing (h : SquareVanishing) :
    SchauderConjectureHausdorffTvs := by
  intro E _ _ _ hE _ C hc hd hn
  have : ContinuousAdd E := ⟨hE.1⟩
  have : ContinuousSMul ℝ E := ⟨hE.2⟩
  have : CompactSpace C := isCompact_iff_compactSpace.mp hc
  have hconv := convex_of_segments hd
  have := hconv.contractibleSpace hn
  obtain ⟨m, hm, hdiag, hsym⟩ := hasMean_of_convex hconv
  have hv := localVanishing_of_squareVanishing h m hm hdiag hsym
  have hr := localFiniteRank_of_localVanishing (localContractions_of_convex hconv) hv
  exact fixedPoint_of_chainApproximation (chainApproximation_of_localFiniteRank hr)

open HigherDiagonal in
/-- Above a bound determined by the finite cover, a symmetric map on the union
of its squares kills small cycles after composition with the diagonal. -/
theorem squareVanishing : SquareVanishing := by
  apply vanishing_of_splitting
  intro P _ Q hQ
  exact (sing P).exists_splits Good good_closed good_inter (sing_detects P) Q hQ

/-- Every continuous self-map of a nonempty compact convex subset of a Hausdorff
real topological vector space has a fixed point. -/
theorem schauder : SchauderConjectureHausdorffTvs :=
  schauder_of_squareVanishing squareVanishing

end TopologyByExample.OpenProblems.Schauder

end

end _Consolidated_005

-- Source: TbeOp1608.lean
section _Consolidated_006

/-!
# A continuous decomposition of the plane with no hereditarily indecomposable element

This formalizes the negative answer of Carl R. Seaquist, *A continuous decomposition of the
plane into acyclic continua each of which contains an arc*, Topology Proceedings 25 (2000),
277–284, Theorem 1.1. We use normalized coordinates for the alternating shears in §§2–3.
Successive pairs are global charts. The points with uniformly bounded coordinate
differences form a class given by nested closed rectangles in those charts. Matching
the phase of the triangular wave gives openness of the quotient map. Two different
initial phases on the same affine branches give the endpoints of a segment in each fiber.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1608

/-- The decomposition with a segment in each fiber answers Rogers's question negatively. -/
theorem disproved :
    ¬ Opit1GeneralContinuaAlgCp.RogersContinuousPlaneDecompositionHereditarilyIndecomposable :=
  disprove_of_classes Rel rel_equivalence saturation_open saturation_closed
    class_compact class_connected class_compl class_segment

/-- Lewis's question has the same negative answer. -/
theorem lewis_disproved :
    ¬ PearlTopologyProceedings2.Lewis17ContinuousPlaneDecompositionHasHiElement :=
  disproved

end TopologyByExample.OpenProblems.Solutions.TbeOp1608

end

end _Consolidated_006

-- Source: TbeOp6680/Tips.lean
section _Consolidated_007

/-!
# Further properties of the fork with nondiscrete tips

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ForkTipsExamples

open FrontierMined ForkTips

private theorem has_anticompact : AnticompactSpace ForkTips := inferInstance

private theorem has_contractible : ContractibleSpace ForkTips := inferInstance

private theorem has_simplyConnected : SimplyConnectedSpace ForkTips := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence ForkTips)
    :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_fixedPointProperty : FixedPointProperty ForkTips := inferInstance

/-- TBE-OP-9224 follows from the fork with nondiscrete tips. -/
theorem op9224 : Curated100Frontier9224 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_contractible, not_locallyConnected⟩

/-- TBE-OP-9551 follows from the fork with nondiscrete tips. -/
theorem op9551 : Curated100Frontier9551 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_simplyConnected, not_locallyConnected⟩

/-- TBE-OP-9592 follows from the fork with nondiscrete tips. -/
theorem op9592 : Curated100Frontier9592 :=
  ⟨ForkTips, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_locallyPathConnected⟩

/-- TBE-OP-9825 follows from the fork with nondiscrete tips. -/
theorem op9825 : Curated100Frontier9825 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_contractible, not_locallyPathConnected⟩

/-- TBE-OP-9848 follows from the fork with nondiscrete tips. -/
theorem op9848 : Curated100Frontier9848 :=
  ⟨ForkTips, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_locallyConnected⟩

/-- TBE-OP-10061 follows from the fork with nondiscrete tips. -/
theorem op10061 : Curated100Frontier10061 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_simplyConnected, not_locallyPathConnected⟩

/-- TBE-OP-10078 follows from the fork with nondiscrete tips. -/
theorem op10078 : Curated100Frontier10078 :=
  ⟨ForkTips, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_locallyPathConnected⟩

/-- TBE-OP-10138 follows from the fork with nondiscrete tips. -/
theorem op10138 : Curated100Frontier10138 :=
  ⟨ForkTips, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_locallyConnected⟩

/-- TBE-OP-10549 follows from the fork with nondiscrete tips. -/
theorem op10549 : Curated100Frontier10549 :=
  ⟨ForkTips, inferInstance, has_anticompact, has_fixedPointProperty, not_ccc⟩

/-- TBE-OP-10699 follows from the fork with nondiscrete tips. -/
theorem op10699 : Curated100Frontier10699 :=
  ⟨ForkTips, inferInstance, has_fixedPointProperty, not_ccc, no_hasNontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.ForkTipsExamples

end

end _Consolidated_007

-- Source: TreeLike/NaturalExtension.lean
section _Consolidated_008

/-!
# The natural extension of a self-map

For a continuous self-map `f` of a space `X`, the *natural extension* `natExt f` is the inverse
limit of the constant inverse sequence `X ← X ← X ← ⋯` with every bonding map `f`, and the *shift*
`(x 0, x 1, …) ↦ (f (x 0), x 0, x 1, …)` is a self-homeomorphism of it, with inverse
`(x 0, x 1, …) ↦ (x 1, x 2, …)` (`shift`). The coordinate `0` of the `n`-th iterate of the shift is
`f^[n]` of the coordinate `0` (`proj_zero_iterate_shift`), so a periodic point of the shift
gives a periodic point of `f`. If `X` is a tree-like continuum and `f` is surjective, the natural
extension is again a tree-like continuum (`treeLike_natExt`), by the inverse-limit theorem
`treeLike_limit`.

Consequently a surjective self-map of a tree-like continuum without periodic points yields a
self-homeomorphism of a tree-like continuum without periodic points, and hence negative answers to
the self-map and homeomorphism forms of Edwards's periodic-point question and to the
Cook–Ingram–Lelek periodic-point problem (`PeriodicPoint.not_all_three_of_surjective_ppf`). The same
shift device, credited there to Fugate and Mohler, turns maps into homeomorphisms in P. Minc,
*A periodic point free homeomorphism of a tree-like continuum*, Trans. Amer. Math. Soc. 348 (1996),
Definition 2.8, where these questions are answered negatively. This file is a conditional
reduction: it constructs no map without periodic points, and none of the three questions is
settled here.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology TopologicalSpace TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.TreeLike

variable {X : Type*} [TopologicalSpace X] (f : C(X, X))

/-- The constant inverse sequence `X ← X ← ⋯` with every bonding map `f`. -/
abbrev constSys : ∀ n : ℕ, C((fun _ : ℕ ↦ X) (n + 1), (fun _ : ℕ ↦ X) n) := fun _ ↦ f

/-- The natural extension of `f`: the inverse limit of `X ← X ← ⋯` with every bonding map `f`. -/
abbrev natExt : Type _ := Limit (X := fun _ : ℕ ↦ X) (constSys f)

/-- The coordinate projections of the natural extension. -/
abbrev proj (n : ℕ) : C(natExt f, X) := projection (X := fun _ : ℕ ↦ X) (constSys f) n

/-- Consecutive coordinates of a point of the natural extension are related by `f`. -/
theorem proj_succ (n : ℕ) (x : natExt f) : f (proj f (n + 1) x) = proj f n x :=
  bonding_projection (X := fun _ : ℕ ↦ X) (constSys f) n x

/-- The coordinate maps of the shift: `f` of coordinate `0`, then coordinate `n` at `n + 1`. -/
def shiftCoord : ∀ _ : ℕ, C(natExt f, X)
  | 0 => f.comp (proj f 0)
  | n + 1 => proj f n

/-- The shift `(x 0, x 1, …) ↦ (f (x 0), x 0, x 1, …)` of the natural extension. -/
def shiftMap : C(natExt f, natExt f) :=
  lift (X := fun _ : ℕ ↦ X) (constSys f) (shiftCoord f) fun n x ↦ by
    cases n with
    | zero => rfl
    | succ n => exact proj_succ f n x

/-- The inverse shift `(x 0, x 1, …) ↦ (x 1, x 2, …)` of the natural extension. -/
def unshiftMap : C(natExt f, natExt f) :=
  lift (X := fun _ : ℕ ↦ X) (constSys f) (fun n ↦ proj f (n + 1)) fun n x ↦
    proj_succ f (n + 1) x

/-- The shift is a self-homeomorphism of the natural extension. -/
def shift : natExt f ≃ₜ natExt f where
  toFun := shiftMap f
  invFun := unshiftMap f
  left_inv x := Subtype.ext (funext fun _ ↦ rfl)
  right_inv x := Subtype.ext (funext fun n ↦ by
    cases n with
    | zero => exact x.property 0
    | succ n => rfl)
  continuous_toFun := (shiftMap f).continuous
  continuous_invFun := (unshiftMap f).continuous

/-- The coordinate `0` of the shift. -/
@[simp] theorem proj_zero_shift (x : natExt f) :
    proj f 0 (shift f x) = f (proj f 0 x) := rfl

/-- The coordinate `0` of the `n`-th iterate of the shift is `f^[n]` of the coordinate `0`. -/
theorem proj_zero_iterate_shift (n : ℕ) (x : natExt f) :
    proj f 0 ((⇑(shift f))^[n] x) = (⇑f)^[n] (proj f 0 x) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [Function.iterate_succ_apply', Function.iterate_succ_apply', proj_zero_shift, ih]

/-- A periodic point of the shift projects to a periodic point of `f`. -/
theorem iterate_eq_of_iterate_shift_eq {n : ℕ} {x : natExt f} (h : (⇑(shift f))^[n] x = x) :
    (⇑f)^[n] (proj f 0 x) = proj f 0 x := by
  rw [← proj_zero_iterate_shift, h]

/-- The natural extension of a surjective self-map of a tree-like continuum is a tree-like
continuum (in the unfolded form of the catalogue predicate). -/
theorem treeLike_natExt
    (hX : ((Nontrivial X ∧ CompactSpace X ∧ ConnectedSpace X ∧ T2Space X) ∧ MetrizableSpace X) ∧
      HasTreeRefinements X)
    (hf : Function.Surjective f) :
    ((Nontrivial (natExt f) ∧ CompactSpace (natExt f) ∧ ConnectedSpace (natExt f) ∧
      T2Space (natExt f)) ∧ MetrizableSpace (natExt f)) ∧ HasTreeRefinements (natExt f) := by
  obtain ⟨⟨⟨hnt, hc, hconn, ht2⟩, hm⟩, htr⟩ := hX
  exact treeLike_limit (X := fun _ : ℕ ↦ X) (constSys f) (fun _ ↦ hf)
    (fun _ ↦ hasTreeCovers_of_hasTreeRefinements htr)
    ((surjective_projection (X := fun _ : ℕ ↦ X) (constSys f) (fun _ ↦ hf) 0).nontrivial)

namespace PeriodicPoint

open TopologyByExample.OpenProblems

/-- If some tree-like continuum carries a continuous surjection without periodic points, then not
every self-homeomorphism of a tree-like continuum has a periodic point: the shift of the natural
extension is a counterexample. -/
theorem not_homeo_of_surjective_ppf
    (h : ∃ (X : Type) (_ : TopologicalSpace X) (f : X → X),
      Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X ∧ Continuous f ∧ Function.Surjective f ∧
        ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint := by
  obtain ⟨X, _, f, hX, hfc, hfs, hper⟩ := h
  intro H
  let F : C(X, X) := ⟨f, hfc⟩
  obtain ⟨n, x, hn, hx⟩ := H (natExt F) (shift F) (treeLike_natExt F hX hfs)
  exact hper n hn _ (iterate_eq_of_iterate_shift_eq F hx)

/-- A negative answer to the homeomorphism form of Edwards's question gives a negative answer to
the self-map form. -/
theorem not_selfMap_of_not_homeo
    (h : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint :=
  fun H ↦ h fun X _ g hX ↦ H X g hX g.continuous

/-- A negative answer to the homeomorphism form of Edwards's question gives a negative answer to
the Cook–Ingram–Lelek periodic-point problem. -/
theorem not_cookIngramLelek_of_not_homeo
    (h : ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint) :
    ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint := by
  intro H
  apply h
  intro X _ g hX
  obtain ⟨x, n, hn, hx⟩ := H X hX g g.continuous
  exact ⟨n, x, hn, hx⟩

/-- A continuous surjection without periodic points on a tree-like continuum gives negative
answers to all three catalogue forms of the periodic-point question for tree-like continua. -/
theorem not_all_three_of_surjective_ppf
    (h : ∃ (X : Type) (_ : TopologicalSpace X) (f : X → X),
      Opit1GeneralContinuaAlgCp.IsTreeLikeContinuum X ∧ Continuous f ∧ Function.Surjective f ∧
        ∀ n, 0 < n → ∀ x, f^[n] x ≠ x) :
    ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeHomeoHasPeriodicPoint ∧
      ¬ PearlTopologyProceedings2.Lewis35EdwardsTreeLikeSelfMapHasPeriodicPoint ∧
      ¬ Opit1GeneralContinuaAlgCp.CookIngramLelekTreeLikePeriodicPoint :=
  have h' := not_homeo_of_surjective_ppf h
  ⟨h', not_selfMap_of_not_homeo h', not_cookIngramLelek_of_not_homeo h'⟩

end PeriodicPoint

end TopologyByExample.TreeLike

end

end _Consolidated_008

-- Source: ZigzagFan.lean
section _Consolidated_009

/-!
# A hereditarily paracompact pseudocompact fan

Take one ray per real number. Each ray consists of alternating vertices and
edges. A vertex has to take its two incident edges into every neighbourhood.
The open singleton edges force every real-valued continuous map to be constant
along a ray by specialization. All rays tend to a common point, so the entire
map is constant.

Every neighbourhood of the common point contains all rays beyond a uniform
finite cutoff. After covering it, the principal neighbourhoods needed elsewhere
are locally finite, even on arbitrary subspaces. Each level of vertices is
uncountable and has no accumulation point anywhere in the space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.ZigzagFan

open FrontierMined

private inductive X
  | tip
  | vertex (a : ℝ) (n : ℕ)
  | edge (a : ℝ) (n : ℕ)

open X

private def star : X → Set X
  | tip => {tip}
  | edge a n => {edge a n}
  | vertex a n => {vertex a n, edge a n, edge a (n + 1)}

private def tail (k : ℕ) : Set X :=
  {x | match x with
    | tip => True
    | edge _ n | vertex _ n => k ≤ n}

private theorem self (x : X) : x ∈ star x := by cases x <;> simp [star]

private theorem tail_mono {n m : ℕ} (h : n ≤ m) : tail m ⊆ tail n := by
  rintro (_|⟨a,k⟩|⟨a,k⟩)
  · exact fun _ ↦ trivial
  · exact fun hk ↦ h.trans hk
  · exact fun hk ↦ h.trans hk

private instance : TopologicalSpace X where
  IsOpen U := (∀ x ∈ U, star x ⊆ U) ∧ (tip ∈ U → ∃ n, tail n ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ subset_univ _, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun x hx ↦ subset_inter (hu.1 x hx.1) (hv.1 x hx.2), fun h ↦ ?_⟩
    obtain ⟨n,hn⟩ := hu.2 h.1
    obtain ⟨m,hm⟩ := hv.2 h.2
    exact ⟨max n m,subset_inter ((tail_mono (le_max_left n m)).trans hn)
      ((tail_mono (le_max_right n m)).trans hm)⟩
  isOpen_sUnion F hF := by
    constructor
    · rintro x ⟨s,hs,hx⟩
      exact ((hF s hs).1 x hx).trans (subset_sUnion_of_mem hs)
    · rintro ⟨s,hs,hx⟩
      obtain ⟨n,hn⟩ := (hF s hs).2 hx
      exact ⟨n,hn.trans (subset_sUnion_of_mem hs)⟩

private theorem star_open (x : X) (hx : x ≠ tip) : IsOpen (star x) := by
  constructor
  · intro y hy
    cases x with
    | tip => contradiction
    | edge a n => simp only [star,mem_singleton_iff] at hy; rw [hy]
    | vertex a n =>
      simp only [star,mem_insert_iff,mem_singleton_iff] at hy
      rcases hy with rfl|rfl|rfl <;> simp [star]
  · intro h
    cases x <;> simp_all [star]

private theorem tail_open (n : ℕ) : IsOpen (tail n) := by
  refine ⟨?_,fun _ ↦ ⟨n,Subset.rfl⟩⟩
  rintro (_|⟨a,m⟩|⟨a,m⟩) hx
  · exact singleton_subset_iff.mpr hx
  · simp only [tail,mem_ofPred_eq] at hx
    simp only [star, tail, insert_subset_iff, mem_ofPred_eq, hx, singleton_subset_iff,
        hx.trans (Nat.le_succ m), and_self]
  · exact singleton_subset_iff.mpr hx

private theorem reaches_tail {x y : X} {n : ℕ} (h : y ∈ star x) (hy : y ∈ tail (n + 1)) :
    x ∈ tail n := by
  cases x with
  | tip => trivial
  | edge a m => exact tail_mono (Nat.le_succ n) (show edge a m ∈ tail (n+1) from
      (show y = edge a m from h) ▸ hy)
  | vertex a m =>
    simp only [star,mem_insert_iff,mem_singleton_iff] at h
    rcases h with rfl|rfl|rfl <;> simp only [tail,mem_ofPred_eq] at * <;> omega

private theorem neighbours (x : X) : {y | (star y ∩ star x).Nonempty}.Finite := by
  have hf (z : X) : {y | z ∈ star y}.Finite := by
    cases z with
    | tip =>
      apply (finite_singleton tip).subset
      intro y
      cases y <;> simp [star]
    | vertex a n =>
      apply (finite_singleton (vertex a n)).subset
      intro y
      cases y <;> simp [star]
      grind
    | edge a n =>
      apply (show ({edge a n, vertex a n, vertex a (n-1)} : Set X).Finite by simp).subset
      intro y
      cases y <;> simp [star] <;> grind
  have hs : (star x).Finite := by cases x <;> simp [star]
  apply (hs.biUnion fun z _ ↦ hf z).subset
  rintro y ⟨z,hy,hx⟩
  exact mem_iUnion₂.mpr ⟨z,hx,hy⟩

private instance : HereditarilyParacompactSpace X := by
  classical
  refine ⟨fun S ↦ ⟨fun ι U ho hcov ↦ ?_⟩⟩
  choose a ha using fun x : S ↦ mem_iUnion.mp (show x ∈ ⋃ i, U i by rw [hcov]; trivial)
  let A := {x : S | x.val = tip}
  have hf : A.Finite := (finite_singleton tip).preimage Subtype.val_injective.injOn
  let W := ⋃ x ∈ A, U (a x)
  let B (x : S) : Set S := Subtype.val ⁻¹' star x.val
  have hb (x : S) : B x ⊆ U (a x) := by
    obtain ⟨V,hv,he⟩ := isOpen_induced_iff.mp (ho (a x))
    have hx := ha x
    rw [← he] at hx ⊢
    exact preimage_mono (hv.1 x hx)
  let V (x : S) := if x ∈ A then U (a x) else if x ∈ W then ∅ else B x
  refine ⟨S,V,?_,?_,?_,?_⟩
  · intro x
    unfold V
    split_ifs with hx
    · exact ho _
    · exact isOpen_empty
    · exact (star_open x hx).preimage continuous_subtypeVal
  · apply eq_univ_of_forall
    intro x
    by_cases h : x ∈ W
    · obtain ⟨y,hy,h⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨y,by simpa only [hy, ↓reduceIte, V] using h⟩
    exact mem_iUnion.mpr ⟨x,by
      have hn : x ∉ A := fun hx ↦ h (mem_iUnion₂.mpr ⟨x,hx,ha x⟩)
      simpa only [hn, ↓reduceIte, h, mem_preimage, V, B] using self x.val⟩
  · intro x
    by_cases hx : x ∈ A
    · obtain ⟨D,hd,he⟩ := isOpen_induced_iff.mp (ho (a x))
      have h := ha x
      rw [← he] at h
      obtain ⟨n,hn⟩ := hd.2 (show tip ∈ D by rw [← show x.val = tip from hx]; exact h)
      refine ⟨Subtype.val ⁻¹' tail (n+1), ((tail_open _).preimage continuous_subtypeVal).mem_nhds
        (by change x.val ∈ tail (n+1); rw [show x.val = tip from hx]; trivial),hf.subset ?_⟩
      rintro y ⟨z,hz,ht⟩
      by_contra hy
      by_cases hw : y ∈ W
      · simp only [hy, ↓reduceIte, hw, mem_empty_iff_false, V] at hz
      rw [show V y = B y by simp only [hy, ↓reduceIte, hw, V]] at hz
      exact hw (mem_iUnion₂.mpr ⟨x,hx,by rw [← he]; exact hn (reaches_tail hz ht)⟩)
    · have hfin := (neighbours x.val).preimage
        (show InjOn (Subtype.val : S → X) _ from Subtype.val_injective.injOn)
      refine ⟨B x,((star_open x hx).preimage continuous_subtypeVal).mem_nhds (self x.val),
        (hf.union hfin).subset ?_⟩
      rintro y ⟨z,hz,hz'⟩
      by_cases hy : y ∈ A
      · exact Or.inl hy
      by_cases hw : y ∈ W
      · simp only [hy, ↓reduceIte, hw, mem_empty_iff_false, V] at hz
      rw [show V y = B y by simp only [hy, ↓reduceIte, hw, V]] at hz
      exact Or.inr ⟨z,hz,hz'⟩
  · intro x
    refine ⟨a x,?_⟩
    unfold V
    split_ifs <;> simp [hb]

private theorem constant (f : C(X, ℝ)) (x : X) : f x = f tip := by
  have he (p q : X) (h : q ∈ star p) : f p = f q := by
    by_contra hn
    have ho := (isClosed_singleton (x := f q)).isOpen_compl.preimage f.continuous
    exact ho.1 p hn h rfl
  have hv (a : ℝ) (n : ℕ) : f (vertex a n) = f (vertex a 0) := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [he (vertex a (n+1)) (edge a (n+1)) (by simp [star]),
        ← he (vertex a n) (edge a (n+1)) (by simp [star]),ih]
  have hr (a : ℝ) : f (vertex a 0) = f tip := by
    by_contra hn
    have ho := (isClosed_singleton (x := f (vertex a 0))).isOpen_compl.preimage f.continuous
    obtain ⟨n,h⟩ := ho.2 (Ne.symm hn)
    exact h (show vertex a n ∈ tail n from Nat.le_refl n) (hv a n)
  cases x with
  | tip => rfl
  | vertex a n => exact (hv a n).trans (hr a)
  | edge a n => exact (he (vertex a n) _ (by simp [star])).symm.trans ((hv a n).trans (hr a))

private instance : PseudocompactSpace X where
  bddAbove_and_bddBelow_range f := by
    have h : range f ⊆ {f tip} := by rintro _ ⟨x,rfl⟩; exact constant f x
    exact ⟨(bddAbove_singleton).mono h,(bddBelow_singleton).mono h⟩

private def row (n : ℕ) := range (fun a : ℝ ↦ vertex a n)

private theorem inj (n : ℕ) : Function.Injective (fun a : ℝ ↦ vertex a n) := by
  intro a b h
  exact (vertex.inj h).1

private theorem no_acc (n : ℕ) (x : X) : ¬ AccPt x (𝓟 (row n)) := by
  intro h
  by_cases hx : x = tip
  · subst x
    obtain ⟨y,⟨hy,⟨a,rfl⟩⟩,-⟩ := accPt_iff_nhds.mp h _
      ((tail_open (n + 1)).mem_nhds (show tip ∈ tail _ from trivial))
    exact Nat.not_succ_le_self _ hy
  obtain ⟨y,⟨hy,⟨a,rfl⟩⟩,hne⟩ := accPt_iff_nhds.mp h _
    ((star_open x hx).mem_nhds (self x))
  cases x <;> simp_all [star]

private theorem not_limit :
    ¬ (∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  obtain ⟨x,hx⟩ := h (row 0) (infinite_range_of_injective (inj 0))
  exact no_acc 0 x hx

private theorem not_seq : ¬ SeqCompactSpace X := by
  intro h
  obtain ⟨x,_,hx⟩ := isSeqCompact_univ.isCountablyCompact.exists_accPt_of_infinite
    (subset_univ (row 0)) (infinite_range_of_injective (inj 0))
  exact no_acc 0 x hx

private theorem not_weak : ¬ WeaklyLocallyCompactSpace X := by
  intro h
  obtain ⟨K,hk,hn⟩ := exists_compact_mem_nhds tip
  obtain ⟨U,hu,ho,hx⟩ := mem_nhds_iff.mp hn
  obtain ⟨n,h⟩ := ho.2 hx
  have hsub : row n ⊆ K := by
    rintro _ ⟨a,rfl⟩
    exact hu (h (show vertex a n ∈ tail n from Nat.le_refl n))
  obtain ⟨x,_,hx⟩ := hk.isCountablyCompact.exists_accPt_of_infinite hsub
    (infinite_range_of_injective (inj n))
  exact no_acc n x hx

private theorem not_lindelof : ¬ LindelofSpace X := by
  intro h
  let U (a : ℝ) := tail 1 ∪ star (vertex a 0)
  have ho (a : ℝ) : IsOpen (U a) := (tail_open _).union (star_open _ (by simp))
  have hc : (univ : Set X) ⊆ ⋃ a, U a := by
    intro x _
    cases x with
    | tip => exact mem_iUnion.mpr ⟨0,Or.inl trivial⟩
    | vertex a n =>
      exact mem_iUnion.mpr ⟨a,by cases n <;> simp [U,tail,star]⟩
    | edge a n =>
      exact mem_iUnion.mpr ⟨a,by cases n <;> simp [U,tail,star]⟩
  obtain ⟨S,hs,hs'⟩ := isLindelof_univ.elim_countable_subcover U ho hc
  apply not_countable_univ (α := ℝ)
  apply hs.mono
  intro a _
  obtain ⟨b,hb,h⟩ := mem_iUnion₂.mp (hs' (mem_univ (vertex a 0)))
  have he : a = b := by simpa [U,tail,star] using h
  exact he.symm ▸ hb

/-- TBE-OP-8383. The fan has an uncountable closed discrete first row. -/
public theorem op8383 : Curated100Frontier8383 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-8533. Even countable compactness fails. -/
public theorem op8533 : Curated100Frontier8533 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_seq⟩

/-- TBE-OP-9127. No neighbourhood of the tip is compact. -/
public theorem op9127 : Curated100Frontier9127 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun h ↦ not_weak h.2⟩

/-- TBE-OP-9694. A countable union of compacta would be Lindelöf. -/
public theorem op9694 : Curated100Frontier9694 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_lindelof inferInstance⟩

/-- TBE-OP-9862. Every neighbourhood of the tip contains a full row. -/
public theorem op9862 : Curated100Frontier9862 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_weak⟩

/-- TBE-OP-9863. The first row forces an uncountable subcover. -/
public theorem op9863 : Curated100Frontier9863 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_lindelof⟩

/-- TBE-OP-10096. Compact closure would give a compact neighbourhood. -/
public theorem op10096 : Curated100Frontier10096 :=
  ⟨X, inferInstance, inferInstance, inferInstance, fun _ ↦ not_weak inferInstance⟩

/-- TBE-OP-10327. The first row has no accumulation point. -/
public theorem op10327 : Curated100Frontier10327 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_limit⟩

end TopologyByExample.OpenProblems.Solutions.ZigzagFan

end _Consolidated_009
