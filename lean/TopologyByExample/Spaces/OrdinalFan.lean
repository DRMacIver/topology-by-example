/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VaughanSpace
public import TopologyByExample.Spaces.CrossFan

/-!
# A countably compact Fréchet–Urysohn space with KC square which is not Hausdorff

Collapse the two distinguished closed sets in Vaughan's space to two different points.
The resulting map is closed. Every compact subspace of the quotient comes from a bounded
initial part of the original space, so it is Hausdorff. Nevertheless the two new points
have no disjoint neighbourhoods. A proposed pair of neighbourhoods would cover every
sufficiently high row, contradicting the interleaving of the two colours on such a row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The grid of Vaughan's space with one apex for each colour of extra point. -/
inductive OrdinalFan
  /-- A grid point of the given ordinal rank and natural height. -/
  | grid (α : OmegaOne) (i : ℕ)
  /-- The common image of the extra points of colour `c`. -/
  | apex (c : Bool)

namespace OrdinalFan

open VaughanSpace

/-- Collapse each of Vaughan's two closed sets of extra points to its own apex. -/
noncomputable def collapse : VaughanSpace → OrdinalFan
  | pt α i => grid α i
  | tip α _ => apex (tipColour α)
  | top _ _ c => apex c

noncomputable instance : TopologicalSpace OrdinalFan := coinduced collapse inferInstance

/-- The quotient projection is continuous. -/
theorem continuous_collapse : Continuous collapse := continuous_coinduced_rng

/-- Each grid point and each apex has a representative in Vaughan's space. -/
theorem surjective_collapse : Function.Surjective collapse := by
  rintro (⟨α, i⟩ | ⟨c⟩)
  · exact ⟨pt α i, rfl⟩
  obtain ⟨α, _, hα, hc⟩ := exists_gt_tipColour ⊥ c
  exact ⟨tip α hα, congrArg apex hc⟩

private theorem preimage_apex (c : Bool) :
    collapse ⁻¹' {apex c} = {x | IsExtra c x} := by
  ext x
  cases x <;> simp [collapse, IsExtra]

private theorem preimage_grid (α : OmegaOne) (i : ℕ) :
    collapse ⁻¹' {grid α i} = {pt α i} := by
  ext x
  cases x <;> simp [collapse]

instance : T1Space OrdinalFan where
  t1 x := by
    apply isClosed_coinduced.mpr
    cases x with
    | grid α i => rw [preimage_grid]; exact isClosed_singleton
    | apex c => rw [preimage_apex]; exact isClosed_setOf_isExtra c

/-- Saturating a closed set adds at most two closed fibres. -/
theorem isClosedMap_collapse : IsClosedMap collapse := by
  intro s hs
  apply isClosed_coinduced.mpr
  let C := {c | apex c ∈ collapse '' s}
  have he : collapse ⁻¹' (collapse '' s) = s ∪ ⋃ c ∈ C, {x | IsExtra c x} := by
    ext x
    constructor
    · intro hx
      cases x with
      | pt α i =>
        obtain ⟨y, hy, h⟩ := hx
        have he : y ∈ collapse ⁻¹' {grid α i} := h
        rw [preimage_grid] at he
        exact Or.inl ((mem_singleton_iff.mp he) ▸ hy)
      | tip α hα => exact Or.inr (mem_biUnion (x := tipColour α) hx rfl)
      | top μ hμ b => exact Or.inr (mem_biUnion (x := b) hx rfl)
    · rintro (hx | hx)
      · exact mem_image_of_mem collapse hx
      obtain ⟨c, hc, hx⟩ := mem_iUnion₂.mp hx
      rw [← preimage_apex] at hx
      change collapse x ∈ collapse '' s
      exact (show collapse x = apex c from hx).symm ▸ (show apex c ∈ collapse '' s from hc)
  rw [he]
  exact hs.union (C.toFinite.isClosed_biUnion fun c _ ↦ isClosed_setOf_isExtra c)

/-- Sequences witnessing closure upstairs descend along the closed quotient map. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace OrdinalFan where
  closure_subset_seqClosure s x hx := by
    have h := isClosedMap_collapse.closure_image_subset (collapse ⁻¹' s)
    rw [image_preimage_eq s surjective_collapse] at h
    obtain ⟨y, hy, rfl⟩ := h hx
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hy
    exact ⟨collapse ∘ u, hu, (continuous_collapse.tendsto y).comp ht⟩

/-- The quotient is ω-bounded. A countable set lifts to one with compact closure,
whose image is compact and closed. -/
theorem omegaBounded : ∀ s : Set OrdinalFan, s.Countable → IsCompact (closure s) := by
  intro s hs
  choose f hf using surjective_collapse
  have hc := (isCompact_closure_of_countable (hs.image f)).image continuous_collapse
  apply hc.of_isClosed_subset isClosed_closure
  exact closure_minimal (fun x hx ↦ ⟨f x, subset_closure (mem_image_of_mem f hx), hf x⟩)
    (isClosedMap_collapse _ isClosed_closure)

instance instCountablyCompactSpace : CountablyCompactSpace OrdinalFan where
  isCountablyCompact_univ := by
    have h := CountablyCompactSpace.isCountablyCompact_univ.image continuous_collapse
    rwa [image_univ, surjective_collapse.range_eq] at h

private theorem row_closed (i : ℕ) : IsClosed (range fun α ↦ grid α i) := by
  apply isClosed_coinduced.mpr
  refine isClosed_of_forall fun y hy ↦ ?_
  obtain ⟨k, hk, hd⟩ := exists_basic_subset_ne_pt (i := i) (y := y)
    (by rintro δ rfl; exact hy ⟨δ, rfl⟩)
  refine ⟨k, hk, fun z hz h ↦ ?_⟩
  obtain ⟨δ, hδ⟩ := h
  have he : z ∈ collapse ⁻¹' {grid δ i} := hδ.symm
  rw [preimage_grid] at he
  exact hd z hz δ he

private theorem bounded_row {s : Set OrdinalFan} (hs : IsCompact s) (i : ℕ) :
    ∃ β, ∀ α, grid α i ∈ s → α ≤ β := by
  let U (β : OmegaOne) := {z | ∀ α, z = grid α i → α ≤ β}
  have ho (β : OmegaOne) : IsOpen (U β) := by
    apply isOpen_coinduced.mpr
    have he : collapse ⁻¹' U β = (collapse ⁻¹' (range fun α ↦ grid α i))ᶜ ∪
        {x | rank x ≤ β} := by
      ext x
      cases x <;> simp [U, collapse, rank]
      grind
    rw [he]
    exact ((row_closed i).preimage continuous_collapse).isOpen_compl.union
      (isOpen_setOf_rank_le β)
  have hcov : s ⊆ ⋃ β, U β := by
    rintro (⟨α, j⟩ | ⟨b⟩) _
    · exact mem_iUnion.mpr ⟨α, by simp [U]⟩
    · exact mem_iUnion.mpr ⟨⊥, by simp [U]⟩
  obtain ⟨β, hβ⟩ := hs.elim_directed_cover U ho hcov
    (fun a b ↦ ⟨max a b, fun _ hz α h ↦ le_max_of_le_left (hz α h),
      fun _ hz α h ↦ le_max_of_le_right (hz α h)⟩)
  exact ⟨β, fun α ha ↦ hβ ha α rfl⟩

/-- The ranks in a compact set are bounded, since each row has a bound and there are
only countably many rows. Choose representatives of both apices as well. -/
theorem bounded_of_isCompact {s : Set OrdinalFan} (hs : IsCompact s) :
    ∃ β, s ⊆ collapse '' {x | rank x ≤ β} := by
  choose b hb using bounded_row hs
  choose f hf using fun c ↦ surjective_collapse (apex c)
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable
    ((countable_range b).union (countable_range fun c ↦ rank (f c)))
  refine ⟨β, ?_⟩
  rintro (⟨α, i⟩ | ⟨c⟩) h
  · exact ⟨pt α i, (hb i α h).trans (hβ (Or.inl (mem_range_self i))), rfl⟩
  · exact ⟨f c, hβ (Or.inr (mem_range_self c)), hf c⟩

/-- Inside a bounded initial part, fibres of distinct points are disjoint compacta
in a Hausdorff space. Their separation descends to the quotient of this part. -/
theorem t2Space_of_isCompact {s : Set OrdinalFan} (hs : IsCompact s) : T2Space s where
  t2 x y h := by
    obtain ⟨β, hβ⟩ := bounded_of_isCompact hs
    let B := {z : VaughanSpace | rank z ≤ β}
    have hb : IsCompact B := isCompact_setOf_rank_le β
    have hf (z : OrdinalFan) : IsCompact (B ∩ collapse ⁻¹' {z}) :=
      hb.inter_right (isClosed_singleton.preimage continuous_collapse)
    obtain ⟨u, v, hu, hv, hxu, hyv, hd⟩ := SeparatedNhds.of_isCompact_isCompact
      (hf x) (hf y) (disjoint_left.mpr fun _ hx hy ↦ h
        (Subtype.ext ((show _ = x.val from hx.2).symm.trans hy.2)))
    have ho (u : Set VaughanSpace) (hu : IsOpen u) : IsOpen (collapse '' (B \ u))ᶜ :=
      (isClosedMap_collapse _ (hb.isClosed.sdiff hu)).isOpen_compl
    refine ⟨_, _, (ho _ hu).preimage continuous_subtypeVal,
      (ho _ hv).preimage continuous_subtypeVal, ?_, ?_, ?_⟩
    · rintro ⟨z, hz, he⟩
      exact hz.2 (hxu ⟨hz.1, he⟩)
    · rintro ⟨z, hz, he⟩
      exact hz.2 (hyv ⟨hz.1, he⟩)
    · refine disjoint_left.mpr fun z hz₁ hz₂ ↦ ?_
      obtain ⟨w, hw, he⟩ := hβ z.property
      exact disjoint_left.mp hd (show w ∈ u from by_contra fun hn ↦ hz₁ ⟨w, ⟨hw, hn⟩, he⟩)
        (show w ∈ v from by_contra fun hn ↦ hz₂ ⟨w, ⟨hw, hn⟩, he⟩)

/-- All compact subspaces are Hausdorff, hence the square is KC. -/
instance instKCSquare : KCSquare OrdinalFan :=
  kcSquare_iff_compact_subspaces_t2.mpr fun _ ↦ t2Space_of_isCompact

private theorem high_rows {u : Set OrdinalFan} (hu : IsOpen u) (h : ∀ c, apex c ∈ u) :
    ∃ n, ∀ i ≥ n, ∀ α, grid α i ∈ u := by
  let V (n : ℕ) := {z | ∃ α i, z = grid α i ∧ i < n}
  have ho (n : ℕ) : IsOpen (V n) := by
    apply isOpen_coinduced.mpr
    refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
    obtain ⟨α, i, he, hi⟩ := hy
    have hy : y ∈ collapse ⁻¹' {grid α i} := he
    rw [preimage_grid] at hy
    obtain rfl : y = pt α i := hy
    refine (hasBasis_nhds _).mem_of_superset (isIndex_bot _ 0) fun z hz ↦ ?_
    obtain ⟨δ, rfl⟩ := exists_pt_of_mem_basic_pt hz
    exact ⟨δ, i, rfl, hi⟩
  have hcov : uᶜ ⊆ ⋃ n, V n := by
    rintro (⟨α, i⟩ | ⟨c⟩) hx
    · exact mem_iUnion.mpr ⟨i + 1, α, i, rfl, Nat.lt_succ_self _⟩
    · exact (hx (h c)).elim
  have hm : Monotone V := by
    rintro m n hmn _ ⟨α, i, rfl, hi⟩
    exact ⟨α, i, rfl, hi.trans_le hmn⟩
  obtain ⟨n, hn⟩ := hu.isClosed_compl.isCountablyCompact.elim_directed_cover V ho hcov
    hm.directed_le
  refine ⟨n, fun i hi α ↦ by_contra fun hx ↦ ?_⟩
  obtain ⟨β, j, he, hj⟩ := hn (show grid α i ∈ uᶜ from hx)
  exact hi.not_gt ((grid.inj he).2.symm ▸ hj)

private theorem closure_on_row {s : Set VaughanSpace} {m i : ℕ} (hi : m ≤ i)
    {μ : OmegaOne} (hμ : Order.IsSuccLimit μ)
    (h : ∀ β < μ, ∃ α ∈ {a | ∀ j, m ≤ j → pt a j ∈ s}, β < α ∧ α < μ) :
    pt μ i ∈ closure s := by
  refine (mem_closure_iff_nhds_basis (hasBasis_nhds _)).mpr fun k hk ↦ ?_
  obtain ⟨α, hα, h₁, h₂⟩ := h k.1 (hk.lt hμ)
  exact ⟨pt α i, hα i hi, ⟨α, rfl, fun _ ↦ ⟨h₁, h₂.le⟩, fun hn ↦ (hn hμ).elim⟩⟩

/-- Disjoint open neighbourhoods of the apices would cover every sufficiently high row.
Vaughan's two unbounded sets of columns interleave at a limit rank, placing a point of
that row in the closures of both neighbourhoods, although it belongs to one of them. -/
theorem not_t2Space : ¬ T2Space OrdinalFan := by
  intro h
  obtain ⟨u, v, hu, hv, hp, hq, hd⟩ := t2_separation (show apex true ≠ apex false by simp)
  obtain ⟨n, hn⟩ := high_rows (hu.union hv) (by
    rintro (_ | _)
    · exact Or.inr hq
    · exact Or.inl hp)
  have hu' := hu.preimage continuous_collapse
  have hv' := hv.preimage continuous_collapse
  obtain ⟨a, ha⟩ := exists_not_bddAbove_of_isOpen true hu'
    (by rw [← preimage_apex]; exact preimage_mono (singleton_subset_iff.mpr hp))
  obtain ⟨b, hb⟩ := exists_not_bddAbove_of_isOpen false hv'
    (by rw [← preimage_apex]; exact preimage_mono (singleton_subset_iff.mpr hq))
  obtain ⟨μ, hμ, he⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove ha hb
  let i := max n (max a b)
  have h₁ : pt μ i ∈ closure (collapse ⁻¹' u) :=
    closure_on_row (le_max_of_le_right (le_max_left _ _)) hμ fun β hβ ↦ (he β hβ).1
  have h₂ : pt μ i ∈ closure (collapse ⁻¹' v) :=
    closure_on_row (le_max_of_le_right (le_max_right _ _)) hμ fun β hβ ↦ (he β hβ).2
  rcases hn i (le_max_left _ _) μ with hx | hx
  · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h₂ _ hu' hx
    exact disjoint_left.mp hd hz hz'
  · obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp h₁ _ hv' hx
    exact disjoint_left.mp hd hz' hz

end OrdinalFan
end TopologyByExample
