/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOneWeakRowsTests
public import TopologyByExample.Theorems.EventualCovers
import all TopologyByExample.Theorems.StarFiniteGame
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A strategic k-Menger selection at infinity

If each row meets a neighbourhood of every ordinary compact set in
finitely many points, use the strategy to choose sets covering each
compactum in all sufficiently late innings. For a k₁-space or a
pseudoradial space, finite intersections with compact sets alone suffice.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.OnePointTests

open CompactTests Alpha RadialMore

variable {X : Type*} [TopologicalSpace X]

/-- Neighbourhoods meeting the current row only finitely form a k-cover. -/
theorem alpha_of_game_opens (h : CoverGames.EventualCompactSelection X)
    (ho : ∀ S : Set (OnePoint X), S.Countable → Converges ∞ S →
      ∀ K : Set X, IsCompact K → ∃ U : Set X, IsOpen U ∧ K ⊆ U ∧
        (S ∩ ((↑) : X → OnePoint X) '' U).Finite)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) := by
  refine alpha_of_rows ?_ ha
  intro s hs
  let j : X → OnePoint X := (↑)
  let U (n : ℕ) := {A : Set X | IsOpen A ∧ (s n ∩ j '' A).Finite}
  have hu (n) (K : Set X) (hk : IsCompact K) : ∃ A ∈ U n, K ⊆ A := by
    obtain ⟨A, ha, hka, hf⟩ := ho _ (hs n).1 (hs n).2.2 K hk
    exact ⟨A, ⟨ha, hf⟩, hka⟩
  obtain ⟨V, hv, he⟩ := h.select U (fun _ _ hm ↦ hm.1) hu
  refine ⟨fun n ↦ ⋃₀ V n, fun n ↦ ?_, fun K hk ↦ (he _ hk).mono fun n hn ↦ ?_⟩
  · refine ((hv n).2.biUnion (t := fun A ↦ s n ∩ j '' A) fun _ hm ↦
      ((hv n).1 hm).2).subset ?_
    rintro _ ⟨hy, x, hx, rfl⟩
    obtain ⟨A, hA, hxA⟩ := mem_sUnion.mp hx
    exact mem_iUnion₂.mpr ⟨A, hA, hy, x, hxA, rfl⟩
  obtain ⟨A, hA, hs⟩ := hn
  exact hs.trans (subset_sUnion_of_mem hA)

open SatE

/-- For a countable set meeting compact sets only finitely, the union of
its point closures is closed. Test it on compact saturations. -/
private theorem closed_specialisations (ht : CompactlyCoherentSpace X ∨ Pseudo X)
    {B : Set X} (hb : B.Countable)
    (hf : ∀ K : Set X, IsCompact K → (B ∩ K).Finite) :
    IsClosed (⋃ x ∈ B, closure {x}) := by
  obtain ⟨f, hi⟩ := countable_iff_exists_injOn.mp hb
  let F (n : ℕ) := ⋃ x ∈ B ∩ f ⁻¹' {n}, closure {x}
  have he : (⋃ x ∈ B, closure {x}) = ⋃ n, F n := by
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion.mpr ⟨f y, mem_iUnion₂.mpr ⟨y, ⟨hy, rfl⟩, hyx⟩⟩
    intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp hn
    exact mem_iUnion₂.mpr ⟨y, hy.1, hyx⟩
  rw [he]
  apply CoverGames.closed_union_of_finite_trace ht
  · intro n
    have hs : (B ∩ f ⁻¹' {n}).Subsingleton :=
      fun x hx y hy ↦ hi hx.1 hy.1 ((show f x = n from hx.2).trans
        (show f y = n from hy.2).symm)
    exact hs.finite.isClosed_biUnion fun _ _ ↦ isClosed_closure
  intro K hk
  obtain ⟨b, hb⟩ := ((hf _ (IsCompact.saturation hk)).image f).bddAbove
  refine (eventually_gt_atTop b).mono fun n hn x hx hxf ↦ ?_
  obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hxf
  exact hn.not_ge (hb ⟨y, ⟨hy.1, mem_saturation_iff.mpr ⟨x, hx, hxy⟩⟩, hy.2⟩)

/-- A compact set has a neighbourhood meeting the row only finitely.
Remove the point closures of the row outside the saturation of that compact set. -/
theorem alpha_of_game (h : CoverGames.EventualCompactSelection X)
    (ht : CompactlyCoherentSpace X ∨ Pseudo X) (he : AvoidsCompacts X)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) := by
  refine alpha_of_game_opens h ?_ ha
  intro S hS hs K hk
  let j : X → OnePoint X := (↑)
  let B := j ⁻¹' S \ saturation K
  have hc : IsClosed (⋃ x ∈ B, closure {x}) := by
    refine closed_specialisations ht ((hS.preimage OnePoint.coe_injective).mono
      sdiff_subset) fun L hl ↦ ?_
    exact ((he S hS hs L hl).preimage OnePoint.coe_injective.injOn).subset
      fun _ hx ↦ ⟨hx.1.1, mem_image_of_mem _ hx.2⟩
  refine ⟨_, hc.isOpen_compl, fun x hx hxb ↦ ?_, (he S hS hs _
    (IsCompact.saturation hk)).subset ?_⟩
  · obtain ⟨y, hy, hxy⟩ := mem_iUnion₂.mp hxb
    exact hy.2 (mem_saturation_iff.mpr ⟨x, hx, hxy⟩)
  rintro _ ⟨hs, y, hy, rfl⟩
  refine ⟨hs, y, ?_, rfl⟩
  exact by_contra fun hn ↦ hy (mem_iUnion₂.mpr ⟨y, ⟨hs, hn⟩, subset_closure rfl⟩)

/-- Weak Hausdorffness makes the row left after removing a compact
set closed in the ordinary subspace. -/
theorem game_weakHausdorff [WeakHausdorffSpace (OnePoint X)]
    (h : CoverGames.EventualCompactSelection X)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) := by
  refine alpha_of_game_opens h ?_ ha
  intro S hS hs K hk
  let j : X → OnePoint X := (↑)
  have ht : Converges ∞ (S \ j '' K) := fun U hu ↦
    (hs U hu).subset (sdiff_subset_sdiff_left sdiff_subset)
  refine ⟨_, (closed_row_of_weak ht).isOpen_compl, fun x hx hn ↦
    hn.2 (mem_image_of_mem _ hx), (avoids_weakHausdorff S hS hs K hk).subset ?_⟩
  rintro _ ⟨hs, y, hy, rfl⟩
  exact ⟨hs, by_contra fun hn ↦ hy ⟨hs, hn⟩⟩

/-- Pseudoradiality and uniqueness of sequence limits suffice for the game. -/
theorem game_pseudo [Pseudo X] [UniqueSequentialLimitsSpace (OnePoint X)]
    (h : CoverGames.EventualCompactSelection X)
    {k : Kind} (ha : Space k X) : Space k (OnePoint X) :=
  alpha_of_game h (.inr inferInstance) avoids_pseudo ha

end TopologyByExample.OnePointTests
