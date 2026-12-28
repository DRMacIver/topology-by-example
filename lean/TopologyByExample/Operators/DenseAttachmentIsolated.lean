/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.DenseAttachment
public import TopologyByExample.Theorems.DenseSets

/-!
# Isolated points of a repeated dense attachment

An open set missing the nonroot part of every leaf must contain a
finite open set. Otherwise, the finitely many coordinate restrictions
of a product neighbourhood would leave an entire leaf in the open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]
  {d : ℕ → X} {r : ℕ → T}

omit [TopologicalSpace X] [TopologicalSpace T] in
private theorem off_core {z : Space d r} (hz : z ∉ range (core d r)) :
    ∃ n, z.val.2 n ≠ r n :=
  not_forall.mp fun h ↦ hz ⟨_, (eq_core h).symm⟩

private theorem isolated_leaf {n : ℕ} {t : T} (ht : t ≠ r n) (ho : IsOpen ({t} : Set T)) :
    IsOpen ({leaf d r n t} : Set (Space d r)) := by
  have he : {leaf d r n t} = (fun z : Space d r ↦ z.val.2 n) ⁻¹' {t} := by
    ext z
    constructor
    · rintro rfl
      exact leaf_self d r n t
    intro hz
    have hz' : z.val.2 n = t := hz
    exact (eq_leaf (hz'.symm ▸ ht)).trans (congrArg (leaf d r n) hz')
  rw [he]
  exact ho.preimage ((continuous_apply n).comp continuous_subtypeVal.snd)

private theorem isolated_in_core [T1Space X] [T1Space T] [Nontrivial T]
    (hd : DenseRange d) {U : Set (Space d r)} (ho : IsOpen U) (hs : U ⊆ range (core d r))
    (x : X) (hx : core d r x ∈ U) : IsOpen ({core d r x} : Set (Space d r)) := by
  obtain ⟨W, hw, he⟩ := isOpen_induced_iff.mp ho
  obtain ⟨V, A, hv, ha, hxv, hr, hsub⟩ := isOpen_prod_iff.mp hw x r
    (show core d r x ∈ Subtype.val ⁻¹' W by rwa [he])
  obtain ⟨I, B, hb, hba⟩ := isOpen_pi_iff.mp ha r hr
  have hf : (V ∩ range d).Finite := by
    refine (I.finite_toSet.image d).subset ?_
    rintro _ ⟨hv', n, rfl⟩
    refine ⟨n, ?_, rfl⟩
    by_contra hn
    obtain ⟨t, ht⟩ := exists_ne (r n)
    have hl : leaf d r n t ∈ U := by
      rw [← he]
      refine hsub (show (leaf d r n t).val ∈ V ×ˢ A from ⟨hv', hba ?_⟩)
      intro i hi
      rw [leaf_other d r (show i ≠ n from fun e ↦ hn (e ▸ hi))]
      exact (hb i hi).2
    obtain ⟨y, hy⟩ := hs hl
    exact ht ((leaf_self d r n t).symm.trans (congrArg (fun z ↦ z.val.2 n) hy.symm))
  have hvf : V.Finite := hf.subset (fun y hy ↦ by
    by_contra hn
    obtain ⟨n, hn⟩ := hd.exists_mem_open (hv.sdiff hf.isClosed) ⟨y, hy, hn⟩
    exact hn.2 ⟨hn.1, mem_range_self n⟩)
  let S := U ∩ {z : Space d r | z.val.1 ∈ V}
  have hso : IsOpen S := ho.inter (hv.preimage continuous_subtypeVal.fst)
  refine isOpen_singleton_of_finite_mem_nhds _ (hso.mem_nhds ⟨hx, hxv⟩)
    ((hvf.image (core d r)).subset ?_)
  intro z hz
  obtain ⟨y, rfl⟩ := hs hz.1
  exact ⟨y, hz.2, rfl⟩

/-- Isolated points on the leaves suffice for density in the whole space. -/
theorem denseIsolated [T1Space X] [T1Space T] [Nontrivial T]
    (hd : DenseRange d) (ht : DenseIsolatedPoints T) : DenseIsolatedPoints (Space d r) := by
  refine dense_iff_inter_open.mpr fun U ho hU ↦ ?_
  by_cases hs : U ⊆ range (core d r)
  · obtain ⟨z, hz⟩ := hU
    obtain ⟨x, rfl⟩ := hs hz
    exact ⟨_, hz, isolated_in_core hd ho hs x hz⟩
  obtain ⟨z, hz, hzc⟩ := not_subset.mp hs
  obtain ⟨n, hn⟩ := off_core hzc
  have hu := (ho.preimage (continuous_leaf d r n)).inter
    (isClosed_singleton (x := r n)).isOpen_compl
  obtain ⟨t, ⟨hu, ht⟩, hm⟩ :=
    ht.inter_open_nonempty _ hu ⟨z.val.2 n, by rw [mem_preimage, ← eq_leaf hn]; exact hz, hn⟩
  exact ⟨_, hu, isolated_leaf ht hm⟩

end ArclessAttachment

namespace DenseAttachment

open ArclessAttachment

variable {X T : Type*} [TopologicalSpace X] [TopologicalSpace T]

/-- Attaching a nontrivial T₁ space with dense isolated points to a separable
T₁ core gives a dense set of isolated points. -/
theorem denseIsolated [Nonempty X] [SeparableSpace X] [T1Space X] [T1Space T]
    [Nontrivial T] (ht : DenseIsolatedPoints T) : DenseIsolatedPoints (DenseAttachment X T) := by
  have he : (∃ d : ℕ → X, DenseRange d) ∧ Nonempty T := ⟨exists_dense_seq X, inferInstance⟩
  change @DenseIsolatedPoints (bundle X T).1 (bundle X T).2
  rw [bundle, dite_eq_left he]
  refine ArclessAttachment.denseIsolated (he.1.choose_spec.mono ?_) ht
  rintro _ ⟨n, rfl⟩
  exact ⟨n * 2, by simp [twice]⟩

/-- A repeated dense attachment of compact T₁ spaces is compact. -/
theorem compact [T1Space X] [T1Space T] [CompactSpace X] [CompactSpace T] :
    CompactSpace (DenseAttachment X T) := by
  change @CompactSpace (bundle X T).1 (bundle X T).2
  by_cases he : (∃ d : ℕ → X, DenseRange d) ∧ Nonempty T
  · rw [bundle, dite_eq_left he]
    exact (ArclessAttachment.compactSpace_iff _ _).mpr inferInstance
  rw [bundle, dite_eq_right he]
  exact inferInstanceAs (CompactSpace (X × T))

end DenseAttachment

end TopologyByExample
