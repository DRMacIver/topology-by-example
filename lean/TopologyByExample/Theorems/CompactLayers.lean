/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Compactness.LocallyFinite
public import TopologyByExample.Theorems.AntiSequential
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase

/-!
# Paracompactness and `σ`-locally finite bases from locally relatively compact covers

In a locally relatively compact space, a `σ`-locally finite base yields paracompactness
without any separation axiom, and anticompactness yields a locally finite (hence
`σ`-locally finite) base of minimal open neighbourhoods.

Extracted from `TopologyByExample.OpenProblems.Solutions.CompactLayers` (written by Codex
under the direction of Evgenii Pavlov) by Gemini (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X] [LocallyRelativelyCompactSpace X]

private theorem paracompactSpace_of_compact_layers {I : Type u} (U : I → Set X) (r : I → ℕ)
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

/-- Every locally relatively compact space with a `σ`-locally finite base is paracompact. -/
theorem paracompactSpace_of_locallyRelativelyCompactSpace_of_sigmaLocallyFiniteBase
    [SigmaLocallyFiniteBase X] : ParacompactSpace X := by
  obtain ⟨B, hb, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let I := {p : ℕ × Set X // p.2 ∈ B p.1 ∧ IsCompact (closure p.2)}
  let U (i : I) := i.val.2
  refine paracompactSpace_of_compact_layers U (fun i ↦ i.val.1)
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

/-- Every locally relatively compact anticompact space has a `σ`-locally finite base. -/
theorem sigmaLocallyFiniteBase_of_locallyRelativelyCompactSpace_of_anticompactSpace
    [AnticompactSpace X] : SigmaLocallyFiniteBase X := by
  have : AlexandrovDiscrete X :=
    alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
  let cone (x : X) := nhdsKer {x}
  have hl : LocallyFinite cone := by
    intro x
    obtain ⟨K, ho, hx, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    refine ⟨K, ho.mem_nhds hx, (AnticompactSpace.finite_of_isCompact _ hc).subset ?_⟩
    rintro y ⟨z, hzy, hz⟩
    exact (mem_nhdsKer_singleton.mp hzy).mem_closed isClosed_closure (subset_closure hz)
  refine ⟨fun _ ↦ range cone, ?_, fun _ ↦ hl.on_range⟩
  rw [iUnion_const]
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x U hx ho ↦
    ⟨_, mem_range_self x, mem_nhdsKer_singleton.mpr (specializes_refl _),
      nhdsKer_singleton_subset_iff_mem_nhds.mpr (ho.mem_nhds hx)⟩
  rintro _ ⟨x, rfl⟩
  exact isOpen_nhdsKer

end TopologyByExample
