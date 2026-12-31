/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AlphaRothbergerBasic
public import TopologyByExample.Spaces.TraceFanSpace
import all TopologyByExample.Spaces.TraceFanSpace
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The amalgamation properties and compact sets of the fan

The orthogonal witnesses identify the converging sets and compact
traces with the same ideal. The rows therefore witness the negative
property, while the amalgamations give the positive one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Rothberger

open TraceFan

variable {p : Matrix.Plan} {G : I → Family} {A : I → Set Y}

private theorem cap_trace (S : Set (Point A)) : S ⊆ cap A (pt A ⁻¹' S) := by
  rintro (_ | y) hy
  · exact Or.inl rfl
  exact Or.inr ⟨y, hy, rfl⟩

/-- A compact subset, after adjoining the tip, has a small trace. -/
theorem System.compact_bound (h : System p G A) {K : Set (Point A)} (hk : IsCompact K) :
    ∃ B, Small A B ∧ K ⊆ cap A B := by
  refine ⟨pt A ⁻¹' K, ?_, cap_trace K⟩
  by_contra hn
  obtain ⟨D, hd, hi, ho⟩ := h.witness _ hn
  have hf := TraceFan.finite_grid ho hk
  rw [inter_eq_left.mpr (image_subset_iff.mpr hd)] at hf
  exact hi (hf.of_finite_image (pt_injective A).injOn)

/-- Convergence to the tip is equivalent to having a small trace. -/
theorem System.converges_iff (h : System p G A) (S : Set (Point A)) :
    Converges (tip A) S ↔ Small A (pt A ⁻¹' S) := by
  constructor
  · intro hs
    by_contra hn
    obtain ⟨D, hd, hi, ho⟩ := h.witness _ hn
    have ht : tip A ∉ pt A '' D := by rintro ⟨y, _, he⟩; cases he
    have hf := hs _ ((TraceFan.closed_orth ho).isOpen_compl.mem_nhds ht)
    refine hi (Set.Finite.of_finite_image (f := pt A) (hf.subset ?_) (pt_injective A).injOn)
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨hd hy, fun h' ↦ h' ⟨y, hy, rfl⟩⟩
  intro hs U hu
  obtain ⟨V, hv, ho, ht⟩ := mem_nhds_iff.mp hu
  refine ((TraceFan.orth_inter (missing ho ht) hs).image (pt A)).subset ?_
  rintro (_ | y) hy
  · exact (hy.2 (hv ht)).elim
  exact ⟨y, ⟨fun h' ↦ hy.2 (hv h'), hy.1⟩, rfl⟩

private theorem capture {k : Kind} {s : ℕ → Set (Point A)} {H : Set Y}
    (hc : Captures (fun i ↦ pt A ⁻¹' s i) H k) : Captures s (pt A '' H) k := by
  have hd (i) (hi : (pt A ⁻¹' s i \ H).Finite) : (s i \ pt A '' H).Finite := by
    refine ((hi.image (pt A)).insert (tip A)).subset ?_
    rintro (_ | y) hy
    · exact Or.inl rfl
    exact Or.inr ⟨y, ⟨hy.1, fun h ↦ hy.2 ⟨y, h, rfl⟩⟩, rfl⟩
  have hsub (i) : pt A '' (pt A ⁻¹' s i ∩ H) ⊆ s i ∩ pt A '' H := by
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨hy.1, mem_image_of_mem _ hy.2⟩
  have hi (i) (h : (pt A ⁻¹' s i ∩ H).Infinite) : (s i ∩ pt A '' H).Infinite :=
    (h.image (pt_injective A).injOn).mono (hsub i)
  cases k <;> simp only [Captures] at hc ⊢
  · exact fun i ↦ hd i (hc i)
  · exact hc.mono fun i ↦ hd i
  · exact fun i ↦ hi i (hc i)
  · exact hc.mono fun i ↦ hi i
  exact hc.mono fun i h ↦ Set.Nonempty.mono (hsub i) (image_nonempty.mpr h)

/-- Every eligible array of converging sets has the prescribed amalgamation. -/
theorem System.positive (h : System p G A) : Space p.yes (Point A) := by
  constructor
  intro x s hs hd
  cases x with
  | isolated y =>
    have hf := (hs 0).2.2 _ ((TraceFan.open_pt y).mem_nhds rfl)
    exact ((hs 0).2.1 (hf.of_sdiff (finite_singleton _))).elim
  | apex =>
    let t (i : ℕ) := pt A ⁻¹' s i
    have he : Matrix.Eligible p.yes t := by
      refine ⟨fun i hf ↦ ?_, fun hk i j hij ↦ disjoint_left.mpr fun _ h1 h2 ↦
        disjoint_left.mp (hd hk hij) h1 h2⟩
      exact (hs i).2.1 (((hf.image (pt A)).insert (tip A)).subset (cap_trace _))
    obtain ⟨H, hH, hi, ht, hc⟩ :=
      h.amalgamate t he (fun i ↦ (h.converges_iff _).mp (hs i).2.2)
    refine ⟨pt A '' H, ?_, to_countable _, hi.image (pt_injective A).injOn,
      (h.converges_iff _).mpr ?_, capture hc⟩
    · rintro _ ⟨y, hy, rfl⟩
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hH hy)
      exact mem_iUnion.mpr ⟨i, hi⟩
    rwa [preimage_image_eq _ (pt_injective A)]

/-- The horizontal rows prevent the stronger amalgamation property. -/
theorem System.negative (h : System p G A) : ¬Space p.no (Point A) := by
  intro he
  have hi := pt_injective A
  have hd : Pairwise (Disjoint on Matrix.row) := by
    intro i j hij
    exact disjoint_left.mpr fun x h1 h2 ↦ hij ((show x.1 = i from h1).symm.trans h2)
  obtain ⟨H, hs, _, _, ht, hc⟩ := he.out (tip A) (fun i ↦ pt A '' Matrix.row i)
    (fun i ↦ ⟨to_countable _, (Matrix.row_infinite i).image hi.injOn,
      (h.converges_iff _).mpr (by rw [preimage_image_eq _ hi]; exact h.rows i)⟩)
    (fun _ _ _ hij ↦ disjoint_image_of_injective hi (hd hij))
  have hH : pt A '' (pt A ⁻¹' H) = H :=
    image_preimage_eq_of_subset (hs.trans (iUnion_subset fun _ ↦ image_subset_range _ _))
  apply p.block _ (h.bound _ ((h.converges_iff _).mp ht))
  exact Alpha.captures_image hi (by rwa [hH])

end TopologyByExample.Alpha.Rothberger
