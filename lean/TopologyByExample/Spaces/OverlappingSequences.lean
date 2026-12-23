/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Theorems.CoherentTotallyDisconnected
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Overlapping convergent sequences

Two convergent sequences of isolated points share infinitely many terms, and each has infinitely
many further terms. The space is compact, locally compact and semiregular, but it is not coherent.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OverlappingSequences

/-- Two limits and three sequences of isolated points. -/
inductive Space
  /-- The limit of the shared terms and of the terms marked `b`. -/
  | pole (b : Bool)
  /-- An isolated point, shared by both sequences when the mark is `none`. -/
  | dot (c : Option Bool) (n : ℕ)

open Space

instance : Countable Space := by
  let f : Space → Bool ⊕ Option Bool × ℕ
    | pole b => .inl b
    | dot c n => .inr (c, n)
  apply Function.Injective.countable (f := f)
  rintro (_ | _) (_ | _) h <;> simp_all [f]

instance : Nonempty Space := ⟨pole false⟩

/-- A point together with the sequence converging to it, if any. -/
def patch (x : Space) : Set Space :=
  insert x {z | match z with
    | dot c _ => ∃ b, x = pole b ∧ c ≠ some !b
    | pole _ => False}

@[simp] theorem self_patch (x : Space) : x ∈ patch x := Or.inl rfl

@[simp] theorem pole_mem {x : Space} {b : Bool} : pole b ∈ patch x ↔ pole b = x := by
  simp [patch]

@[simp] theorem dot_mem_pole {c : Option Bool} {n : ℕ} {b : Bool} :
    dot c n ∈ patch (pole b) ↔ c ≠ some !b := by
  simp [patch]

private theorem patch_dot (c : Option Bool) (n : ℕ) : patch (dot c n) = {dot c n} := by
  ext z
  cases z <;> simp [patch]

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, (patch x \ U).Finite
  isOpen_univ := by simp
  isOpen_inter _ _ hu hv := by
    rintro x ⟨hx, hy⟩
    exact ((hu x hx).union (hv x hy)).subset (by grind)
  isOpen_sUnion _ h := by
    rintro x ⟨U, hu, hx⟩
    exact (h U hu x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

private theorem open_dot (c : Option Bool) (n : ℕ) : IsOpen {dot c n} := by
  rintro _ rfl
  rw [patch_dot, sdiff_self]
  exact finite_empty

private theorem open_patch (x : Space) : IsOpen (patch x) := by
  rintro (b | ⟨c, n⟩) h
  · rw [pole_mem.mp h, sdiff_self]
    exact finite_empty
  · rw [patch_dot]
    exact (finite_singleton _).subset sdiff_subset

instance : T1Space Space where
  t1 x := isOpen_compl_iff.mp fun _ _ ↦ (finite_singleton x).subset
    fun _ h ↦ not_not.mp h.2

instance : FirstCountableTopology Space := by
  constructor
  intro x
  have hb : (𝓝 x).HasBasis (fun F : Finset Space ↦ x ∉ F)
      (fun F ↦ patch x \ (F : Set Space)) := by
    refine ⟨fun U ↦ ⟨fun h ↦ ?_, ?_⟩⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
      have hf := ho x hx
      exact ⟨hf.toFinset, by simpa using (show x ∉ patch x \ V from fun h ↦ h.2 hx),
        fun y hy ↦ hv (Classical.byContradiction fun hn ↦
          hy.2 (hf.mem_toFinset.mpr ⟨hy.1, hn⟩))⟩
    rintro ⟨F, hf, hs⟩
    exact mem_of_superset (((open_patch x).sdiff F.finite_toSet.isClosed).mem_nhds
      ⟨self_patch _, hf⟩) hs
  exact hb.isCountablyGenerated

private theorem compact_part {x : Space} {U : Set Space} (hx : x ∈ U) (hs : U ⊆ patch x) :
    IsCompact U := by
  refine isCompact_iff_ultrafilter_le_nhds.mpr fun f hf ↦ ?_
  have hm := le_principal_iff.mp hf
  rcases f.le_cofinite_or_eq_pure with hc | ⟨y, rfl⟩
  · refine ⟨x, hx, fun W hw ↦ ?_⟩
    obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hw
    exact mem_of_superset (inter_mem hm (hc (ho x hxv).compl_mem_cofinite)) fun z hz ↦
      hv (Classical.byContradiction fun hn ↦ hz.2 ⟨hs hz.1, hn⟩)
  exact ⟨y, hm, pure_le_nhds _⟩

private theorem compact_patch (x : Space) : IsCompact (patch x) :=
  compact_part (self_patch _) Subset.rfl

instance : CompactSpace Space := by
  refine ⟨((compact_patch (pole false)).union (compact_patch (pole true))).of_isClosed_subset
    isClosed_univ ?_⟩
  rintro (b | ⟨c, n⟩) -
  · cases b <;> simp
  · rcases c with _ | _ | _ <;> simp

instance : LocallyCompactSpace Space := by
  refine ⟨fun x U hu ↦ ?_⟩
  exact ⟨_, inter_mem hu ((open_patch x).mem_nhds (self_patch x)), inter_subset_left,
    compact_part ⟨mem_of_mem_nhds hu, self_patch x⟩ inter_subset_right⟩

private theorem infinite_line (c : Option Bool) : (range (dot c)).Infinite :=
  infinite_range_of_injective fun _ _ h ↦ (dot.inj h).2

private theorem line_avoiding {x : Space} {b : Bool} (h : pole b ≠ x) (n : ℕ) :
    dot (some b) n ∈ patch (pole b) ∧ (dot (some b) n ∈ patch x → dot (some b) n = x) := by
  refine ⟨by simp, ?_⟩
  cases x with
  | pole d => intro hd; cases b <;> cases d <;> simp_all
  | dot c m => rw [patch_dot]; exact id

private theorem regular_part {x : Space} {U : Set Space} (hx : x ∈ U)
    (ho : IsOpen U) (hs : U ⊆ patch x) : IsRegularOpen U := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure ho)
  have hd {c n} (hm : dot c n ∈ closure U) : dot c n ∈ U := by
    obtain ⟨_, rfl, hu⟩ := mem_closure_iff.mp hm _ (open_dot c n) rfl
    exact hu
  rintro (b | ⟨c, n⟩) hy
  · by_contra hn
    have hne : pole b ≠ x := fun e ↦ hn (e.symm ▸ hx)
    have hi : IsOpen (interior (closure U)) := isOpen_interior
    refine infinite_line (some b) (((hi _ hy).union (finite_singleton x)).subset ?_)
    rintro _ ⟨n, rfl⟩
    by_cases he : dot (some b) n ∈ interior (closure U)
    · exact Or.inr ((line_avoiding hne n).2 (hs (hd (interior_subset he))))
    · exact Or.inl ⟨(line_avoiding hne n).1, he⟩
  · exact hd (interior_subset hy)

instance : SemiregularSpace Space := by
  refine semiregularSpace_iff_isRegularOpen.mpr
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_)
  intro x U hx ho
  have hm := show x ∈ U ∩ patch x from ⟨hx, self_patch _⟩
  exact ⟨_, regular_part hm (ho.inter (open_patch x)) inter_subset_right, hm, inter_subset_left⟩

instance : ScatteredSpace Space := by
  refine scatteredSpace_iff_exists_isolated.mpr fun S hs ↦ ?_
  by_cases hd : ∃ c n, dot c n ∈ S
  · obtain ⟨c, n, h⟩ := hd
    exact ⟨_, h, _, (open_dot c n).mem_nhds rfl, inter_subset_left⟩
  obtain ⟨x, hx⟩ := hs
  refine ⟨_, hx, _, (open_patch x).mem_nhds (self_patch x), ?_⟩
  rintro (b | ⟨c, n⟩) ⟨h, hm⟩
  · exact pole_mem.mp h
  exact (hd ⟨_, _, hm⟩).elim

/-- The shared terms form a noncompact intersection of two compact sets. -/
theorem not_coherent : ¬ CoherentSpace Space := by
  intro hc
  have hk := hc.isCompact_inter _ _ (compact_patch (pole false))
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
    (compact_patch (pole true))
    (CoherentTotallyDisconnected.isSaturated_of_t1 _)
  refine infinite_line none ((hk.finite
    (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_)).subset ?_)
  · rintro (b | ⟨c, n⟩) h
    · cases b <;> simp at h
    exact ⟨_, open_dot c n, inter_eq_self_of_subset_left (singleton_subset_iff.mpr h)⟩
  rintro _ ⟨n, rfl⟩
  simp

end TopologyByExample.OverlappingSequences
