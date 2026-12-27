/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PinchRoof
public import TopologyByExample.OpenProblems.Resolved.BridgeSeam
public import TopologyByExample.OpenProblems.Resolved.GluedBlocks
public import TopologyByExample.OpenProblems.Resolved.Helpers.TbeOp1242
import TopologyByExample.OpenProblems.Resolved.GeneralPosition
import TopologyByExample.OpenProblems.Resolved.GluedRim
import Mathlib.Tactic

/-!
# The product with glued bridges has small inductive dimension at most two

For each sequence of points of a fibre and each real number a space of bridges is glued to the
product of the pinched interval and the interval. The points of the resulting compact space have
small neighbourhoods whose boundaries have large inductive dimension at most one.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved

open ClosedUnions Solutions.TbeOp1242

namespace Glued

variable {B : Type} {ι : Type} {P : ι → Type} {g : ∀ i, P i → B} {M : ∀ i, Set (P i)}
  [TopologicalSpace B] [∀ i, TopologicalSpace (P i)] [CompactSpace B] [T2Space B]
  [∀ i, CompactSpace (P i)] [∀ i, T2Space (P i)]

/-- Neighbourhoods given by a neighbourhood in `B` and open subsets of the blocks. -/
theorem frontier_union (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i)) {L U : Set B}
    (hL : IsOpen L) (hU : IsClosed U) (hLU : L ⊆ U) {G : ∀ i, Set (P i)} (hG : ∀ i, IsOpen (G i))
    (hs : ∀ i, ∀ p ∈ M i, p ∈ G i ↔ g i p ∈ L) (E : Finset ι) (h1 : ∀ i ∉ E, g i ⁻¹' L ⊆ G i)
    (h2 : ∀ i ∉ E, closure (G i) ⊆ g i ⁻¹' U) :
    IsOpen (pt g M '' L ∪ ⋃ i, blk g M i '' G i) ∧
      frontier (pt g M '' L ∪ ⋃ i, blk g M i '' G i) ⊆
        pt g M '' (U \ L) ∪ ⋃ i, blk g M i '' (closure (G i) \ G i) := by
  have hp (b : B) : pt g M b ∈ pt g M '' L ∪ ⋃ i, blk g M i '' G i ↔ b ∈ L :=
    ⟨fun h ↦ pt_mem_union (fun i p hp hpG ↦ (hs i p hp).1 hpG) h, fun h ↦ .inl ⟨b, h, rfl⟩⟩
  have hb (i) (p) (hpM : p ∉ M i) :
      blk g M i p ∈ pt g M '' L ∪ ⋃ i, blk g M i '' G i ↔ p ∈ G i :=
    ⟨fun h ↦ blk_mem_union hpM h, fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩)⟩
  have ho : IsOpen (pt g M '' L ∪ ⋃ i, blk g M i '' G i) := by
    rw [← isClosed_compl_iff]
    convert isClosed_union hg hM hL.isClosed_compl (fun i ↦ (hG i).isClosed_compl) E
      (fun i hi p hp h ↦ hp (h1 i hi h)) using 1
    ext x
    rcases Glued.cases x with ⟨b, rfl⟩ | ⟨i, p, hpM, rfl⟩
    · exact (not_congr (hp b)).trans ⟨fun h ↦ .inl ⟨b, h, rfl⟩, fun h ↦
        pt_mem_union (P₀ := Lᶜ) (Q := fun i ↦ (G i)ᶜ)
          (fun i p hp hpG h ↦ hpG ((hs i p hp).2 h)) h⟩
    · exact (not_congr (hb i p hpM)).trans
        ⟨fun h ↦ .inr (mem_iUnion.2 ⟨i, p, h, rfl⟩), fun h ↦ blk_mem_union hpM h⟩
  refine ⟨ho, fun x hx ↦ ?_⟩
  rw [ho.frontier_eq] at hx
  have h3 := closure_minimal (union_subset_union (image_mono hLU)
    (iUnion_mono fun i ↦ image_mono subset_closure))
      (isClosed_union hg hM hU (fun i ↦ isClosed_closure (s := G i)) E h2) hx.1
  rcases h3 with ⟨b, hbU, rfl⟩ | h3
  · exact .inl ⟨b, ⟨hbU, fun h ↦ hx.2 ((hp b).2 h)⟩, rfl⟩
  · obtain ⟨i, p, hpG, rfl⟩ := mem_iUnion.1 h3
    exact .inr (mem_iUnion.2 ⟨i, p, ⟨hpG, fun h ↦ hx.2 (.inr (mem_iUnion.2 ⟨i, p, h, rfl⟩))⟩, rfl⟩)

/-- Neighbourhoods inside one block. -/
theorem frontier_image (hg : ∀ i, Continuous (g i)) (hM : ∀ i, IsClosed (M i)) {i : ι}
    {G : Set (P i)} (hG : IsOpen G) (h : Disjoint (closure G) (M i)) (h2 : Cut 2 (closure G \ G)) :
    IsOpen (blk g M i '' G) ∧ Cut 2 (frontier (blk g M i '' G)) := by
  have := compactSpace (M := M) hg
  have := t2Space hg hM
  have ho := isOpen_image_blk (g := g) hG (h.mono_left subset_closure)
  refine ⟨ho, (Splits.cut_image_injOn (continuous_blk hg i) (isClosed_closure.sdiff hG)
    (fun p hp q _ hpq ↦ Attach.block_injective g i (blk_eq (disjoint_left.1 h hp.1) hpq))
      h2).mono ?_⟩
  rw [ho.frontier_eq]
  rintro x ⟨hx, hxG⟩
  obtain ⟨p, hp, rfl⟩ := closure_minimal (image_mono subset_closure)
    (isClosed_closure.isCompact.image (continuous_blk hg i)).isClosed hx
  exact ⟨p, ⟨hp, fun h ↦ hxG ⟨p, h, rfl⟩⟩, rfl⟩

end Glued

namespace Pinch

open Bridge Attach Glued

variable {ι : Type} (A : Pinch ι) {S : Type} [TopologicalSpace S] [TopologicalSpace ι]
  (C : ι → Set S) (q₀ : S)

/-- The maps of the blocks. -/
noncomputable def maps (υ : Thread A × ℝ) : Bk C → A.J × I := υ.1.g

/-- The product of the pinched interval and the interval with the glued spaces of bridges. -/
abbrev Total : Type := Glue (maps A C) fun _ ↦ Bridge.seam C q₀

variable [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι]

theorem continuous_maps (υ : Thread A × ℝ) : Continuous (maps A C υ) := υ.1.continuous_g

instance : CompactSpace (Total A C q₀) := Glued.compactSpace (continuous_maps A C)

instance : T2Space (Total A C q₀) :=
  Glued.t2Space (continuous_maps A C) fun _ ↦ Bridge.isClosed_seam q₀

variable {A C q₀}

omit [TopologicalSpace ι] [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] in
/-- The values of the maps of the blocks on the seam. -/
theorem maps_seam {υ : Thread A × ℝ} {x : Bk C} (hx : x ∈ Bridge.seam C q₀) :
    maps A C υ x = (A.q (υ.1.x none), υ.1.t) ∨ ∃ j o, maps A C υ x = (A.q (υ.1.s j o), υ.1.t) := by
  rcases Attach.cases _ x with ⟨y, rfl⟩ | ⟨j, b, rfl⟩
  · exact .inl rfl
  · refine .inr ⟨j, ?_⟩
    have h := (block_mem_pieces.1 hx).1
    obtain ⟨w, rfl⟩ := Bridge.surjective_mk b
    rcases h with h | h
    · refine ⟨none, Prod.ext ?_ rfl⟩
      change υ.1.path j (arm w) (tau w) = _
      rw [show tau w = 0 from h, Thread.path_zero]
    · refine ⟨some (arm w), Prod.ext ?_ rfl⟩
      change υ.1.path j (arm w) (tau w) = _
      rw [show tau w = 1 from h, Thread.path_one]

omit [TopologicalSpace ι] [CompactSpace S] [T2Space S] [DiscreteTopology ι] [Finite ι] in
theorem notMem_rim {N : Nb A} {υ : Thread A × ℝ} (h1 : υ.1.t ∉ N.S ∩ N.S')
    (h2 : ∀ j o, υ.1.s j o ∉ N.P ∩ N.Q)
    (h3 : (A.q (υ.1.x none), υ.1.t) ∈ N.up → (A.q (υ.1.x none), υ.1.t) ∈ N.low) {x : Bk C}
    (hx : x ∈ Bridge.seam C q₀) (hu : maps A C υ x ∈ N.up) : maps A C υ x ∈ N.low := by
  rcases maps_seam (υ := υ) hx with h | ⟨j, o, h⟩
  · rw [h] at hu ⊢
    exact h3 hu
  · rw [h] at hu ⊢
    obtain ⟨⟨s, hs, hsq⟩, ht⟩ := hu
    obtain rfl := A.injOn_q _ (υ.1.notMem_Z j o) s hsq
    refine ⟨?_, fun h ↦ h1 ⟨ht, h⟩⟩
    rintro ⟨s', hs', h⟩
    obtain rfl := A.injOn_q _ (υ.1.notMem_Z j o) s' h
    exact h2 j o ⟨hs, hs'⟩

theorem small_total (hS : SmallRims S) (hC : ∀ c, IsClosed (C c)) (hC2 : ∀ c, Cut 2 (C c)) :
    SmallInductiveDimLe 2 (Total A C q₀) := by
  classical
  have hg := continuous_maps A C
  have hM (_ : Thread A × ℝ) : IsClosed (Bridge.seam C q₀) := Bridge.isClosed_seam q₀
  have hfin {V : Set (Total A C q₀)} (h : Cut 2 (frontier V)) :
      SmallInductiveDimLe 1 (frontier V) :=
    smallInductiveDimLe_of_largeInductiveDimLe ((cut_succ_iff isClosed_frontier).1 h)
  intro x O hO hx
  rcases Glued.cases x with ⟨⟨p, t⟩, rfl⟩ | ⟨υ, b, hb, rfl⟩
  swap
  · obtain ⟨G, h1, h2, h3, h4, h5⟩ :=
      exists_nhds_off hS hb (hO.preimage (continuous_blk hg υ)) hx
    obtain ⟨h6, h7⟩ := Glued.frontier_image hg hM h1 h4 h5
    exact ⟨_, h6, ⟨b, h2, rfl⟩, image_subset_iff.2 (subset_closure.trans h3), hfin h7⟩
  obtain ⟨V, E, hV, hpV, h1, h2⟩ := Attach.exists_nhds (g := maps A C) (b := (p, t))
    (hO.preimage (Glued.continuous_mk (M := fun _ ↦ Bridge.seam C q₀))) hx
  let R : Set (A.J × I) := ⋃ υ ∈ E, {(A.q (υ.1.x none), υ.1.t)} \ {(p, t)}
  have hR : IsClosed R := isClosed_biUnion_finset fun υ _ ↦
    ((finite_singleton _).subset sdiff_subset).isClosed
  obtain ⟨N, hN1, hN2, hN3, hN4, hN5⟩ := A.exists_nb (hV.sdiff hR) (p := p) (t := t)
    ⟨hpV, fun h ↦ by
      obtain ⟨υ, _, h⟩ := mem_iUnion₂.1 h
      exact h.2 rfl⟩ (D := ⋃ υ ∈ E, range fun a : ℕ × Option ι ↦ υ.1.s a.1 a.2)
    (T := (fun υ : Thread A × ℝ ↦ υ.1.t) '' E)
    (E.countable_toSet.biUnion fun υ _ ↦ countable_range _) (E.countable_toSet.image _)
  have key (υ) (hυ : υ ∈ E) {x : Bk C} (hx : x ∈ Bridge.seam C q₀)
      (hu : maps A C υ x ∈ N.up) : maps A C υ x ∈ N.low := by
    refine notMem_rim (fun h ↦ hN4.le_bot ⟨h, υ, hυ, rfl⟩) (fun j o h ↦ hN3.le_bot ⟨h, ?_⟩)
      (fun h ↦ ?_) hx hu
    · exact mem_iUnion₂.2 ⟨υ, hυ, (j, o), rfl⟩
    · by_cases h3 : (A.q (υ.1.x none), υ.1.t) = (p, t)
      · rwa [h3]
      · exact ((hN2 h).2 (mem_iUnion₂.2 ⟨υ, hυ, rfl, h3⟩)).elim
  have hblk (υ : Thread A × ℝ) {x : Bk C} (hx : x ∈ Bridge.seam C q₀)
      (hu : maps A C υ x ∈ N.low) : blk (maps A C) (fun _ ↦ Bridge.seam C q₀) υ x ∈ O := by
    rw [blk_seam (M := fun _ ↦ Bridge.seam C q₀) hx]
    exact h1 _ (hN2 (N.low_subset_up hu)).1
  have hex (υ) (hυ : υ ∈ E) : ∃ G : Set (Bk C), IsOpen G ∧
      Bridge.seam C q₀ ∩ maps A C υ ⁻¹' N.low ⊆ G ∧
      closure G ⊆ blk (maps A C) (fun _ ↦ Bridge.seam C q₀) υ ⁻¹' O ∧
      closure G ∩ Bridge.seam C q₀ ⊆ Bridge.seam C q₀ ∩ maps A C υ ⁻¹' N.low ∧
        Cut 2 (closure G \ G) := by
    refine exists_nhds_seam hS ?_ inter_subset_left ?_ (hO.preimage (continuous_blk hg υ))
      fun x hx ↦ hblk υ hx.1 hx.2
    · convert (hM υ).inter (N.isClosed_up.preimage (hg υ)) using 1
      exact Subset.antisymm (fun x hx ↦ ⟨hx.1, N.low_subset_up hx.2⟩) fun x hx ↦
        ⟨hx.1, key υ hυ hx.1 hx.2⟩
    · rw [sdiff_self_inter]
      exact (hM υ).sdiff (N.isOpen_low.preimage (hg υ))
  choose! G hG1 hG2 hG3 hG4 hG5 using hex
  let U (υ : Thread A × ℝ) : Set (Bk C) := if υ ∈ E then G υ else υ.1.roof N C q₀
  have hU1 {υ} (h : υ ∈ E) : U υ = G υ := ite_eq_left h
  have hU2 {υ} (h : υ ∉ E) : U υ = υ.1.roof N C q₀ := ite_eq_right h
  have hUo (υ) : IsOpen (U υ) := by
    by_cases h : υ ∈ E
    · rw [hU1 h]; exact hG1 υ h
    · rw [hU2 h]; exact υ.1.isOpen_roof N q₀
  have hroof (υ : Thread A × ℝ) : closure (υ.1.roof N C q₀) ⊆ maps A C υ ⁻¹' N.up :=
    closure_minimal (υ.1.roof_subset_up N q₀) (N.isClosed_up.preimage (hg υ))
  obtain ⟨h3, h4⟩ := Glued.frontier_union (M := fun _ ↦ Bridge.seam C q₀) hg hM N.isOpen_low
    N.isClosed_up N.low_subset_up hUo (fun υ x hx ↦ by
      by_cases h : υ ∈ E
      · rw [hU1 h]
        exact ⟨fun h5 ↦ (hG4 υ h ⟨subset_closure h5, hx⟩).2, fun h5 ↦ hG2 υ h ⟨hx, h5⟩⟩
      · rw [hU2 h]
        exact ⟨fun h5 ↦ υ.1.seam_roof N hx h5, fun h5 ↦ υ.1.low_subset_roof N q₀ h5⟩) E
    (fun υ h ↦ by rw [hU2 h]; exact υ.1.low_subset_roof N q₀)
    (fun υ h ↦ by rw [hU2 h]; exact hroof υ)
  refine ⟨_, h3, .inl ⟨_, hN1, rfl⟩, ?_, hfin (Cut.mono ?_ h4)⟩
  · refine union_subset ?_ (iUnion_subset fun υ ↦ ?_)
    · rintro _ ⟨y, hy, rfl⟩
      exact h1 y (hN2 (N.low_subset_up hy)).1
    · rintro _ ⟨x, hx, rfl⟩
      by_cases h : υ ∈ E
      · rw [hU1 h] at hx
        exact hG3 υ h (subset_closure hx)
      · rw [hU2 h] at hx
        exact h2 υ h x (hN2 (υ.1.roof_subset_up N q₀ hx)).1
  · refine Glued.cut_two_rim hg hM N.isClosed_rim hN5
      (fun υ ↦ isClosed_closure.sdiff (hUo υ)) (fun υ ↦ ?_) (fun υ ↦ ?_) (fun υ x hx ↦ ?_) E
        (fun υ h ↦ ?_) fun υ h ↦ ?_
    · by_cases h : υ ∈ E
      · rw [hU1 h]; exact hG5 υ h
      · rw [hU2 h]; exact υ.1.cut_rim N hC hC2 q₀
    · by_cases h : υ ∈ E
      · rw [hU1 h]
        exact fun x hx ↦ (hx.2.2 (hG2 υ h (hG4 υ h ⟨hx.2.1, hx.1⟩))).elim
      · rw [hU2 h]; exact υ.1.rim_inter_seam N q₀
    · by_cases h : υ ∈ E
      · rw [hU1 h] at hx
        exact (hx.2.2 (hG2 υ h (hG4 υ h ⟨hx.2.1, hx.1⟩))).elim
      · rw [hU2 h] at hx; exact υ.1.rim_mapsTo N q₀ hx.2
    · rw [hU2 h]; exact υ.1.rim_mapsTo N q₀
    · rw [hU2 h]; exact υ.1.lifts_rim N hC hC2 q₀

end Pinch

end TopologyByExample.OpenProblems.Resolved
