/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.PiBases
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Identifying the two ends of the long line

The one-point compactification of the long line has two path components.
The new point lies in the closure of the line but of no countable subset
of it. This gives the four local failures. A well-ordered net from either
unbounded end still suffices for radial convergence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter
open scoped OnePoint unitInterval

namespace TopologyByExample.IndependentProjection.LoopEnds

/-- The two ends of the long line are attached at a single point. -/
abbrev Space := OnePoint LongLine

instance : NoncompactSpace LongLine := ⟨fun h ↦ LongLine.not_compactSpace ⟨h⟩⟩

private theorem avoids {A : Set Space} (ha : A.Countable) :
    ∃ U : Set Space, IsOpen U ∧ ∞ ∈ U ∧ ∀ x : LongLine, (x : Space) ∈ A → (x : Space) ∉ U := by
  obtain ⟨⟨b, hb⟩, a, ha⟩ := LongLine.bddAbove_bddBelow_of_countable
    (ha.preimage OnePoint.coe_injective)
  have hc := (isCompact_Icc (a := a) (b := b)).image OnePoint.continuous_coe
  exact ⟨_, hc.isClosed.isOpen_compl, by simp, fun x hx h ↦ h ⟨x, ⟨ha hx, hb hx⟩, rfl⟩⟩

/-- Countable subsets retain countably generated neighbourhood filters. -/
theorem alpha : Alpha.Space .one Space := by
  apply Alpha.of_countably_generated
  intro x A ha
  cases x using OnePoint.rec with
  | infty =>
    obtain ⟨U, hu, hp, h⟩ := avoids ha
    apply Alpha.small_of_singleton
    refine mem_nhdsWithin_iff_exists_mem_nhds_inter.mpr ⟨_, hu.mem_nhds hp, ?_⟩
    rintro (_ | x) ⟨hx, ha⟩
    · rfl
    exact (h x ha hx).elim
  | coe x =>
    rw [nhdsWithin, OnePoint.nhds_coe_eq]
    infer_instance

theorem not_pi : ¬ CountablePiCharacter Space := by
  intro _
  obtain ⟨B, ⟨hB, hb⟩, hc⟩ := CountablePiCharacter.out (∞ : Space)
  have := hc.to_subtype
  have sel (V : B) : ∃ x : LongLine, (x : Space) ∈ V.val := by
    obtain ⟨_, hv, x, rfl⟩ := OnePoint.denseRange_coe.inter_open_nonempty V.val
      (hB V.val V.property).1 (hB V.val V.property).2
    exact ⟨x, hv⟩
  choose f hf using sel
  obtain ⟨U, hu, hp, h⟩ := avoids (countable_range (fun V ↦ (f V : Space)))
  obtain ⟨V, hv, hV⟩ := hb _ hu hp
  exact h _ (mem_range_self ⟨V, hv⟩) (hV (hf ⟨V, hv⟩))

private theorem seq_closed : IsSeqClosed (range (OnePoint.some : LongLine → Space)) := by
  intro x p hx hp
  cases p using OnePoint.rec with
  | infty =>
    obtain ⟨U, hu, hU, h⟩ := avoids (countable_range x)
    obtain ⟨n, hn⟩ := (hp.eventually (hu.mem_nhds hU)).exists
    obtain ⟨y, hy⟩ := hx n
    exact (h y ⟨n, hy.symm⟩ (hy.symm ▸ hn)).elim
  | coe y => exact ⟨y, rfl⟩

/-- A path starting on the line stays on the line. -/
theorem stays {x y : Space} (h : Joined x y)
    (hx : x ∈ range (OnePoint.some : LongLine → Space)) :
    y ∈ range (OnePoint.some : LongLine → Space) :=
  Joined.mem_of_isOpen_of_isSeqClosed OnePoint.isOpen_range_coe seq_closed h hx

theorem disjoint (x : LongLine) : ¬ Joined (x : Space) ∞ := by
  intro h
  obtain ⟨y, hy⟩ := stays h ⟨x, rfl⟩
  exact OnePoint.coe_ne_infty y hy

theorem component : pathComponent (∞ : Space) = {∞} := by
  ext x
  cases x using OnePoint.rec with
  | infty => exact iff_of_true (mem_pathComponent_self _) rfl
  | coe x => exact iff_of_false (fun h ↦ disjoint x (Joined.symm h)) (OnePoint.coe_ne_infty x)

private theorem hits {U : Set Space} (hu : U ∈ 𝓝 ∞) : ∃ x : LongLine, (x : Space) ∈ U := by
  obtain ⟨_, hx, x, rfl⟩ := mem_closure_iff_nhds.mp (OnePoint.denseRange_coe (∞ : Space)) U hu
  exact ⟨x, hx⟩

theorem not_paths : ¬ LocalHomotopy.OpenPathComponents Space := by
  intro h
  obtain ⟨U, hu, hU⟩ := h ∞
  obtain ⟨x, hx⟩ := hits hu
  exact disjoint x (hU.joinedIn _ hx _ (mem_of_mem_nhds hu)).joined

theorem not_semi : ¬ LocalHomotopy.SemiContractible Space := by
  intro h
  obtain ⟨U, hu, y, ⟨F⟩⟩ := h ∞
  obtain ⟨x, hx⟩ := hits hu
  have hj (z : U) : Joined z.val y := ⟨⟨⟨fun t ↦ F (t, z),
    F.continuous.comp (continuous_id.prodMk continuous_const)⟩,
    F.apply_zero z, F.apply_one z⟩⟩
  exact disjoint x ((hj ⟨_, hx⟩).trans (hj ⟨_, mem_of_mem_nhds hu⟩).symm)

theorem tendsto_end {Y : Type} [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
    [Nonempty Y] [NoMaxOrder Y] : Tendsto (OnePoint.some : Y → OnePoint Y) atTop (𝓝 ∞) := by
  intro U hu
  obtain ⟨K, ⟨_, hk⟩, hs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hu
  obtain ⟨b, hb⟩ := hk.bddAbove
  exact (eventually_gt_atTop b).mono fun x hx ↦ hs (.inl ⟨x, fun h ↦ hx.not_ge (hb h), rfl⟩)

private theorem cofinal {Y : Type} [LinearOrder Y] [TopologicalSpace Y] [OrderTopology Y]
    [Nonempty Y] [NoMaxOrder Y] {A : Set (OnePoint Y)} (h : ¬ BddAbove (OnePoint.some ⁻¹' A)) :
    ∃ (S : Set (OnePoint Y)) (_ : Nonempty S) (_ : LinearOrder S) (_ : WellFoundedLT S),
      S ⊆ A ∧ Tendsto (Subtype.val : S → OnePoint Y) atTop (𝓝 ∞) := by
  obtain ⟨x, hx, -⟩ := not_bddAbove_iff.mp h (Classical.arbitrary Y)
  obtain ⟨S, hs, hn, hw, hc⟩ := CompactHausdorff.exists_cofinal_wellFounded
    (OnePoint.some ⁻¹' A) ⟨x, hx⟩
  have := hn.to_subtype
  have ht : Tendsto (Subtype.val : S → Y) atTop atTop := by
    refine tendsto_atTop.2 fun y ↦ ?_
    obtain ⟨z, hz, hy⟩ := not_bddAbove_iff.mp h y
    obtain ⟨u, hu, hzu⟩ := hc z hz
    exact (eventually_ge_atTop (⟨u, hu⟩ : S)).mono fun _ h' ↦ hy.le.trans (hzu.trans h')
  exact exists_wellOrdered_subset_of_net (fun i : S ↦ hs i.property) (tendsto_end.comp ht)

/-- Each closure at infinity is detected along at least one of the two ends. -/
theorem radial : RadialSpace Space := by
  constructor
  intro A p hp
  cases p using OnePoint.rec with
  | infty =>
    by_cases ha : ∞ ∈ A
    · exact exists_wellOrdered_subset_of_net (f := fun _ : ℕ ↦ ∞) (fun _ ↦ ha) tendsto_const_nhds
    by_cases hu : BddAbove (OnePoint.some ⁻¹' A)
    · apply cofinal (Y := LongLineᵒᵈ) (A := A)
      rintro ⟨a, hl⟩
      obtain ⟨b, hb⟩ := hu
      have hs : A ⊆ OnePoint.some '' Icc (OrderDual.ofDual a) b := by
        rintro (_ | x) hx
        · exact (ha hx).elim
        exact ⟨x, ⟨hl hx, hb hx⟩, rfl⟩
      obtain ⟨y, _, hy⟩ := closure_minimal hs
        (isCompact_Icc.image OnePoint.continuous_coe).isClosed hp
      exact OnePoint.coe_ne_infty y hy
    exact cofinal hu
  | coe x =>
    have hx : x ∈ closure (OnePoint.some ⁻¹' A) := by
      refine mem_closure_iff.mpr fun U hu hx ↦ ?_
      obtain ⟨_, ⟨y, hy, rfl⟩, h⟩ := mem_closure_iff.mp hp _
        (OnePoint.isOpenEmbedding_coe.isOpenMap U hu) (mem_image_of_mem _ hx)
      exact ⟨y, hy, h⟩
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp hx
    exact exists_wellOrdered_subset_of_net (fun i ↦ hu i)
      ((OnePoint.continuous_coe.tendsto _).comp ht)

end TopologyByExample.IndependentProjection.LoopEnds
