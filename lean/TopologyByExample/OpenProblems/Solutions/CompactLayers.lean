/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import Mathlib.Topology.Compactness.LocallyFinite
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.SigmaLocallyFiniteBase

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
