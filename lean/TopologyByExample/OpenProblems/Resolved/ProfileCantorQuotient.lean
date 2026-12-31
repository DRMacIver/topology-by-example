/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ProfileCantorRows
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A non-subparacompact quotient with a closed set which is not a Gδ

The rows cannot be covered by countably many closed sets missing the anchors.
Otherwise, on infinitely many rows a fixed member covers some fixed open patch
by Baire category. An anchor in the patch coding those rows then belongs to
that closed set.

A σ-discrete closed refinement of the cover by open sets meeting countably
many rows would give such a cover, by enumerating the rows separately in
each member and taking the union of the closed traces at any given position
in a discrete layer.

This file was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
-/

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CantorRows

open X Opit2Ch01To17

/-- The union of all ordinary rows. -/
@[expose] public def rows : Set X := ⋃ j, range (row j)

private theorem large : ¬ (univ : Set K).Countable := by
  intro h
  obtain ⟨f, hf⟩ := countable_iff_exists_surjective.mp (countable_univ_iff.mp h)
  obtain ⟨n, hn⟩ := hf fun i ↦ !(f i i)
  have he := congrFun hn n
  simp at he

/-- A closed set avoiding the anchors cannot cover copies of any fixed nonempty
open patch in infinitely many rows. -/
private theorem finite_rows {C : Set X} (hc : IsClosed C) (hs : C ⊆ rows)
    {V : Set K} (hv : IsOpen V) (hne : V.Nonempty) :
    {j : K | V ⊆ row j ⁻¹' C}.Finite := by
  let S := {j : K | V ⊆ row j ⁻¹' C}
  by_contra h
  let e := Set.Infinite.natEmbedding S h
  obtain ⟨a, ha, he⟩ := codes (Subtype.val_injective.comp e.injective) hv hne
  have hnot : anchor a ∈ Cᶜ := fun h ↦ by simpa [rows] using hs h
  obtain ⟨n, hn⟩ := (((open_iff _).mp hc.isOpen_compl).2 a hnot).exists
  apply hn
  rw [term, he]
  exact (e n).property ha

/-- The open union of the rows is not a countable union of closed sets. -/
public theorem no_cover {ι : Type} [Countable ι] (F : ι → Set X)
    (hc : ∀ i, IsClosed (F i)) (h : ⋃ i, F i = rows) : False := by
  obtain ⟨B, hb, hne, hB⟩ := exists_countable_basis K
  have hs (i : ι) : F i ⊆ rows := h ▸ subset_iUnion F i
  apply large
  refine (countable_iUnion fun i : ι ↦ hb.biUnion fun V hv ↦
    (finite_rows (hc i) (hs i) (hB.isOpen hv)
      (ne_empty_iff_nonempty.mp (fun he ↦ hne (he ▸ hv)))).countable).mono ?_
  intro j _
  have he : ⋃ i, row j ⁻¹' F i = univ := by
    rw [← preimage_iUnion, h]
    exact eq_univ_of_forall fun p ↦ mem_iUnion.mpr ⟨j, mem_range_self p⟩
  obtain ⟨i, p, hp⟩ := nonempty_interior_of_iUnion_of_closed
    (fun i ↦ (hc i).preimage (row_continuous j)) he
  obtain ⟨V, hv, -, hsub⟩ := hB.exists_subset_of_mem_open hp isOpen_interior
  exact mem_iUnion.mpr ⟨i, mem_iUnion₂.mpr ⟨V, hv, hsub.trans interior_subset⟩⟩

/-- TBE-OP-2234, negative. The closed set of anchors is not Gδ. -/
public theorem op2234 : ¬ TanakaQuotientCompactImageLocCompactMetricClosedGDelta := by
  intro h
  have ho : IsOpen rows := isOpen_iUnion fun j ↦ (row_range j).isOpen
  obtain ⟨V, hv, he⟩ :=
    (h X inferInstance inferInstance presentation _ ho.isClosed_compl).eq_iInter_nat
  exact no_cover (fun n ↦ (V n)ᶜ) (fun n ↦ (hv n).isClosed_compl)
    (by rw [← compl_iInter, ← he, compl_compl])

assert_standard_axioms op2234

/-- All open sets meeting at most countably many rows. -/
private def cover : Set (Set X) :=
  {U | IsOpen U ∧ ∃ e : ℕ → K, ∀ j p, row j p ∈ U → j ∈ range e}

private theorem covers : ⋃₀ cover = univ := by
  apply eq_univ_of_forall
  rintro (⟨j, p⟩ | ⟨a⟩)
  · refine mem_sUnion.mpr ⟨_, ⟨(row_range j).isOpen, fun _ ↦ j, ?_⟩, mem_range_self p⟩
    rintro k q ⟨r, hr⟩
    exact ⟨0, (row.inj hr).1⟩
  · let U := {anchor a} ∪ ⋃ n, range (row (decode a n))
    refine mem_sUnion.mpr ⟨U, ⟨(open_iff _).mpr ⟨?_, ?_⟩, decode a, ?_⟩, Or.inl rfl⟩
    · intro j
      have ht : row j ⁻¹' U = row j ⁻¹' (⋃ n, range (row (decode a n))) := by
        ext p
        simp [U]
      rw [ht]
      exact (isOpen_iUnion fun n ↦ (row_range (decode a n)).isOpen).preimage
        (row_continuous j)
    · rintro b (hb | hb)
      · obtain rfl : b = a := anchor.inj hb
        exact Eventually.of_forall fun n ↦ Or.inr (mem_iUnion.mpr ⟨n, mem_range_self _⟩)
      · obtain ⟨n, q, hq⟩ := mem_iUnion.mp hb
        cases hq
    · rintro j q (hj | hj)
      · cases hj
      obtain ⟨n, p, hp⟩ := mem_iUnion.mp hj
      exact ⟨n, (row.inj hp).1⟩

/-- TBE-OP-3075, negative. Enumerating the rows in a σ-discrete closed
refinement of `cover` would make their union an Fσ set. -/
public theorem op3075 : ¬ TanakaQuotientCompactImageLocCompactMetricSubparacompact := by
  intro h
  obtain ⟨ι, F, hf, hcov⟩ := h X inferInstance inferInstance presentation cover
    (fun _ hu ↦ hu.1) covers
  have hrows (n : ℕ) (i : ι n) : ∃ e : ℕ → K, ∀ j p, row j p ∈ F n i → j ∈ range e := by
    obtain ⟨U, ⟨-, e, he⟩, hs⟩ := ((hf n).2 i).2
    exact ⟨e, fun j p hj ↦ he j p (hs hj)⟩
  choose e he using hrows
  let G (x : ℕ × ℕ) (i : ι x.1) := F x.1 i ∩ range (row (e x.1 i x.2))
  refine no_cover (fun x ↦ ⋃ i, G x i) ?_ ?_
  · intro x
    have hl : LocallyFinite (G x) :=
      (hf x.1).1.locallyFinite.subset fun _ ↦ inter_subset_left
    exact hl.isClosed_iUnion fun i ↦
      ((hf x.1).2 i).1.inter (row_range (e x.1 i x.2)).isClosed
  · apply Subset.antisymm
    · refine iUnion_subset fun x ↦ iUnion_subset fun i ↦ inter_subset_right.trans ?_
      exact subset_iUnion (fun j ↦ range (row j)) _
    · refine iUnion_subset fun j ↦ ?_
      rintro _ ⟨p, rfl⟩
      obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp (hcov.symm ▸ mem_univ (row j p) :
        row j p ∈ ⋃ n, ⋃ i, F n i)
      obtain ⟨k, rfl⟩ := he n i j p hi
      exact mem_iUnion₂.mpr ⟨(n, k), i, hi, mem_range_self p⟩

assert_standard_axioms op3075

end TopologyByExample.OpenProblems.Resolved.CantorRows
