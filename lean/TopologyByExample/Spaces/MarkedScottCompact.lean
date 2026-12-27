/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MarkedScottCodes
import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular

/-!
# Compactness tests for marked Scott sums

With finitely many marks a single length suffices for the isolating
cylinders of any one support. Fixing this length and the depth gives
compact pieces. With dense marks, compact sets can only account for
nowhere dense sets of singleton supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology PiNat TopologicalSpace

namespace TopologyByExample.MarkedScottSum

open ScottTower (C)

variable {A : Set C}

private theorem outside_map (hA : IsMarking A) (k : ℕ) :
    ∃ d : C → C, Continuous d ∧ (∀ a, d a ∉ A) ∧ ∀ a, d a ∈ cylinder a k := by
  let cut (a : C) : C := fun j ↦ if j < k then a j else false
  choose u hu ht using fun a ↦ hA.outside a k
  refine ⟨fun a ↦ u (cut a), ?_, fun _ ↦ ht _, fun a ↦ ?_⟩
  · refine continuous_iff_continuousAt.mpr fun a ↦ tendsto_nhds_of_eventually_eq ?_
    filter_upwards [(isOpen_cylinder _ _ _).mem_nhds (self_mem_cylinder a k)] with b hb
    refine congrArg u (funext fun j ↦ ?_)
    by_cases hj : j < k
    · simp [cut, hj, (mem_cylinder_iff.mp hb) j hj]
    simp [cut, hj]
  exact mem_cylinder_iff.mpr fun j hj ↦
    ((mem_cylinder_iff.mp (hu (cut a))) j hj).trans (by simp [cut, hj])

private def stage (A : Set C) (n k : ℕ) := {x : C | ∀ a ∈ A, Alone a k (support n x)}

private theorem closed_stage (A : Set C) (n k : ℕ) : IsClosed (stage A n k) := by
  have he : stage A n k = ⋂ a ∈ A, ⋂ i, leaf n i ⁻¹' (cylinder a k \ {a})ᶜ := by
    ext x
    constructor
    · intro hx
      exact mem_iInter₂.mpr fun a ha ↦ mem_iInter.mpr fun i h ↦
        h.2 (hx a ha _ (mem_support.mpr ⟨i, rfl⟩) h.1)
    intro hx a ha b hb hc
    obtain ⟨i, rfl⟩ := mem_support.mp hb
    exact Classical.byContradiction fun h ↦
      mem_iInter.mp (mem_iInter₂.mp hx a ha) i ⟨hc, h⟩
  rw [he]
  exact isClosed_iInter fun a ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun i ↦
    ((isOpen_cylinder _ _ _).sdiff isClosed_singleton).isClosed_compl.preimage
      (continuous_leaf n i)

private theorem compact_piece (hA : IsMarking A) (n k : ℕ) :
    IsCompact {s : Tower A | ∃ x ∈ stage A n k, s.val = support n x} := by
  obtain ⟨d, hd, hout, hpref⟩ := outside_map hA k
  let B := stage A n k
  have : CompactSpace B := isCompact_iff_compactSpace.mp (closed_stage A n k).isCompact
  let f (x : B) : Parameters := (x.val, fun i ↦ d (leaf n i x.val))
  have hf : Continuous f := continuous_subtypeVal.prodMk (continuous_pi fun i ↦
    hd.comp ((continuous_leaf n i).comp continuous_subtypeVal))
  have hv (x : B) : Valid A n (f x) := by
    refine ⟨fun _ ↦ hout _, fun i ha l hl b hb hc ↦ x.property _ ha b hb ?_⟩
    have hk : k ≤ l := le_of_not_ge fun h ↦ hl (cylinder_anti _ h (hpref _))
    exact cylinder_anti _ hk hc
  have hcont : Continuous fun x : B ↦ point (hv x) := by
    refine continuous_point hf hv fun x i ha ↦ ?_
    have hi : Continuous fun y : B ↦ leaf n i y.val :=
      (continuous_leaf n i).comp continuous_subtypeVal
    filter_upwards [(hi.tendsto x).eventually_mem
      ((isOpen_cylinder _ _ _).mem_nhds (self_mem_cylinder (leaf n i x.val) k))] with y hy
    exact y.property _ ha _ (mem_support.mpr ⟨i, rfl⟩) hy
  have he : {s : Tower A | ∃ x ∈ stage A n k, s.val = support n x} =
      range fun x : B ↦ point (hv x) := by
    ext s
    constructor
    · rintro ⟨x, hx, hs⟩
      exact ⟨⟨x, hx⟩, Tower.ext hs.symm⟩
    rintro ⟨x, rfl⟩
    exact ⟨x.val, x.property, rfl⟩
  rw [he]
  exact isCompact_range hcont

/-- A finite set of marks gives a countable compact cover. -/
theorem sigma_compact (hA : A.Finite) : SigmaCompactSpace (Space A) := by
  classical
  have : Finite A := hA.to_subtype
  have : Finite (SmythPowerdomain A) :=
    Finite.of_injective SmythPowerdomain.val (fun _ _ ↦ SmythPowerdomain.ext)
  let L (j : ℕ × ℕ) := {s : Tower A | ∃ x ∈ stage A j.1 j.2, s.val = support j.1 x}
  have he : ⋃ j, L j = univ := by
    refine eq_univ_of_forall fun s ↦ ?_
    obtain ⟨n, x, hx⟩ := s.shape
    choose k hk using fun a : A ↦ s.isolates a.val a.property
    obtain ⟨l, hl⟩ := (finite_range k).bddAbove
    refine mem_iUnion.mpr ⟨(n, l), x, ?_, hx.symm⟩
    intro a ha b hb hc
    exact hk ⟨a, ha⟩ b (hx ▸ hb) (cylinder_anti _ (hl (mem_range_self ⟨a, ha⟩)) hc)
  have : SigmaCompactSpace (Tower A) := by
    rw [← isSigmaCompact_univ_iff, ← he]
    exact isSigmaCompact_iUnion_of_isCompact L fun _ ↦
      compact_piece (marking_countable hA.countable) _ _
  infer_instance

private def traceSet (K : Set (Tower A)) : Set C := ⋃ s ∈ K, s.val

private theorem trace_closed {K : Set (Tower A)} (hc : IsCompact K) :
    IsClosed (traceSet K) := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun a ha ↦ ?_)
  let V (k : ℕ) := {p : Tower A | Disjoint p.val (cylinder a k)}
  have hmono : Monotone V :=
    fun _ _ h _ hp ↦ Disjoint.mono_right (cylinder_anti _ h) hp
  have ho (k) : IsOpen (V k) := isOpen_disjoint fun p ↦
    (p.isClosed.inter (closed_cylinder a k)).isCompact
  have hcov : K ⊆ ⋃ k, V k := by
    intro p hp
    exact mem_iUnion.mpr (exists_disjoint_cylinder p.isClosed fun h ↦
      ha (mem_iUnion₂.mpr ⟨p, hp, h⟩))
  obtain ⟨k, hk⟩ := hc.elim_directed_cover V ho hcov hmono.directed_le
  refine mem_of_superset ((isOpen_cylinder _ _ _).mem_nhds (self_mem_cylinder a k)) ?_
  intro b hb h
  obtain ⟨p, hp, hbp⟩ := mem_iUnion₂.mp h
  exact disjoint_left.mp (hk hp) hbp hb

private theorem trace_nowhere {K : Set (Tower A)} (hA : Dense A) (hc : IsCompact K) :
    IsNowhereDense (traceSet K) := by
  rw [IsNowhereDense, (trace_closed hc).closure_eq]
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨a, ha, ha'⟩ := dense_iff_inter_open.mp hA _ isOpen_interior ⟨x, hx⟩
  obtain ⟨k, hk⟩ := uniform_isolation hc ⟨a, ha'⟩
  obtain ⟨l, hl⟩ := exists_disjoint_cylinder isOpen_interior.isClosed_compl
    (notMem_compl_iff.mpr ha)
  let b := Function.update a (max k l) (!(a (max k l)))
  have hb : b ∈ cylinder a (max k l) := update_mem_cylinder _ _ _
  have hb' : b ∈ interior (traceSet K) :=
    notMem_compl_iff.mp fun h ↦ disjoint_left.mp hl h (cylinder_anti _ (le_max_right _ _) hb)
  obtain ⟨p, hp, hp'⟩ := mem_iUnion₂.mp (interior_subset hb')
  have he : b = a := hk _ hp b hp' (cylinder_anti _ (le_max_left _ _) hb)
  simpa [b] using congrFun he (max k l)

/-- Dense marks make the trace of each compact set nowhere dense in Cantor space. -/
theorem not_sigma_compact (hA : Dense A) : ¬ SigmaCompactSpace (Space A) := by
  intro h
  have : SigmaCompactSpace (Tower A) :=
    (IsClosedEmbedding.inl (Y := SmythPowerdomain A)).sigmaCompactSpace
  obtain ⟨K, hk, hcov⟩ := SigmaCompactSpace_iff_exists_compact_covering.mp this
  have he : (⋃ i, traceSet (K i)) = univ := by
    refine eq_univ_of_forall fun a ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show atom A a ∈ ⋃ i, K i by rw [hcov]; trivial)
    exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨_, hi, mem_singleton a⟩⟩
  have hem := interior_iUnion_of_isClosed (fun i ↦ trace_closed (hk i))
    (fun i ↦ trace_nowhere hA (hk i))
  rw [he, interior_univ] at hem
  exact univ_nonempty.ne_empty hem

end TopologyByExample.MarkedScottSum
