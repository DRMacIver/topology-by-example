/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.Sites

/-!
# Replacing a tail of the cones at a Miller split

Leave all nodes outside the indicated cones unchanged. Above the threshold,
retain only the supplied family of cone refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

namespace MillerPruneCone

variable {T s m J F i u v k : ZFSet.{u}}

/-- The original tree and an internal family of refinements on an
unbounded set of immediate successors. -/
structure Data (M : Set ZFSet.{u}) [TransitiveModel M] (T s J F : ZFSet.{u}) : Prop where
  tree : IsMillerTree M T
  base : s ∈ T
  indices : J ∈ M
  unbounded : IsInfiniteSubOmega J
  child : ∀ i ∈ J, snoc s i ∈ T
  family : F ∈ M
  functional : IsFunction F
  domain : dom F = J
  le : ∀ i ∈ J, (millerPoset M).Le (apply F i) (millerSubtree T (snoc s i))

/-- The node is outside every cone changed by the pruning. -/
def Outside (s m u : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, m ∈ i → ¬ snoc s i ⊆ u

/-- Change the cones at s strictly above m according to J and F. -/
def prune (T s m J F : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∀ i ∈ ZFSet.omega, m ∈ i → snoc s i ⊆ u →
    i ∈ J ∧ ∃ V ∈ ran F, ZFSet.pair i V ∈ F ∧ u ∈ V) T

private theorem definable_child_prefix (hs : s ∈ M) :
    Definable2 M (fun i u ↦ snoc s i ⊆ u) := by
  refine (DefinablePred.ex (((PureDelta0.isSnoc 0 2 1).toDefinablePred.spec hs).and
    (PureDelta0.subset 0 2).toDefinablePred)).of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, rfl, h⟩ ↦ h,
    fun h ↦ ⟨_, insert_mem (pair_mem (dom_mem hs) (hρ 0)) hs, rfl, h⟩⟩

namespace Data

variable (h : Data M T s J F)
include h

theorem internal (hm : m ∈ ZFSet.omega) : prune T s m J F ∈ M := by
  refine sep_mem_of_definable ?_ h.tree.1
  exact DefinablePred.ball_const trans omega_mem
    ((DefinablePred.const_mem (trans omega_mem hm) 0).imp
      ((definable_child_prefix (trans h.tree.1 h.base)).imp
        ((DefinablePred.mem_const h.indices 0).and
          (DefinablePred.bex_const trans (ran_mem h.family)
            ((Delta0Pred.pair_mem_const trans nonempty h.family 1 0).toDefinable.and
              (DefinablePred.mem nonempty 2 0))))))

theorem mem_iff : u ∈ prune T s m J F ↔ u ∈ T ∧
    ∀ i ∈ ZFSet.omega, m ∈ i → snoc s i ⊆ u → i ∈ J ∧ u ∈ apply F i := by
  rw [prune, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ ⟨fun hp i hi hmi hsu ↦ ?_, fun hp i hi hmi hsu ↦ ?_⟩
  · obtain ⟨hij, V, -, hv, hu⟩ := hp i hi hmi hsu
    exact ⟨hij, (apply_eq_of_mem h.functional hv).symm ▸ hu⟩
  obtain ⟨hij, hu⟩ := hp i hi hmi hsu
  have hpair := pair_apply_mem h.functional (h.domain.symm ▸ hij)
  exact ⟨hij, _, mem_ran.mpr ⟨i, hpair⟩, hpair, hu⟩

theorem piece (hi : i ∈ J) : IsMillerTree M (apply F i) :=
  (millerPoset_le_iff.mp (h.le _ hi)).1

theorem piece_subset (hi : i ∈ J) : apply F i ⊆ millerSubtree T (snoc s i) :=
  (millerPoset_le_iff.mp (h.le _ hi)).2.2

theorem child_in_piece (hi : i ∈ J) : snoc s i ∈ apply F i := by
  obtain ⟨u, hu, -, hsp⟩ := (h.piece hi).exists_split (h.piece hi).2.2.1
  have hv := h.child _ hi
  have hsub := h.piece_subset hi
  have hu' : snoc s i ∈ millerSubtree T (snoc s i) :=
    ZFSet.mem_sep.mpr ⟨hv, .inl fun _ hx ↦ hx⟩
  have hs := (hsp.mono hsub).above_trunk (h.tree.subtree hv).2.1 (hsub hu) hu'
    (fun _ hx ↦ (ZFSet.mem_sep.mp hx).2)
  exact (h.piece hi).prefix_mem hu (h.tree.2.1 hv) hs

/-- Every chosen piece survives, including those on the side of the
cutoff where no restriction is imposed. -/
theorem piece_survives (hi : i ∈ J) : apply F i ⊆ prune T s m J F := by
  intro u hu
  obtain ⟨ht, hcom⟩ := ZFSet.mem_sep.mp (h.piece_subset hi hu)
  refine h.mem_iff.mpr ⟨ht, fun j _ _ hj ↦ ?_⟩
  have he : j = i := by
    rcases hcom with hsub | hsub
    · exact snoc_index_eq_of_subset (h.tree.2.1 (h.child _ hi)) (fun _ hx ↦ hsub (hj hx))
        (fun _ hx ↦ hx)
    exact snoc_index_eq_of_subset (h.tree.2.1 ht) hj hsub
  exact he.symm ▸ ⟨hi, hu⟩

theorem cone_subset (hi : i ∈ ZFSet.omega) (hmi : m ∈ i)
    (hchild : snoc s i ∈ prune T s m J F) :
    i ∈ J ∧ millerSubtree (prune T s m J F) (snoc s i) ⊆ apply F i := by
  obtain ⟨hij, hc⟩ := (h.mem_iff.mp hchild).2 i hi hmi (fun _ hx ↦ hx)
  refine ⟨hij, fun u hu ↦ ?_⟩
  obtain ⟨hu, hus | hsu⟩ := ZFSet.mem_sep.mp hu
  · exact (h.piece hij).prefix_mem hc (h.tree.2.1 (ZFSet.mem_sep.mp hu).1) hus
  exact ((h.mem_iff.mp hu).2 i hi hmi hsu).2

theorem split : MillerSplit (prune T s m J F) s := by
  intro k hk
  obtain ⟨i, hi, hki⟩ := h.unbounded.2 _ hk
  exact ⟨i, h.unbounded.1 hi, hki, h.piece_survives hi (h.child_in_piece hi)⟩

end Data

end MillerPruneCone

end TopologyByExample.Forcing
