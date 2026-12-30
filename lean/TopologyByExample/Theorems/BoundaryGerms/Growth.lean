/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Perfect
import Mathlib.Topology.Sequences
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic.TypeStar

/-!
# Growing countable closed sets inside a dense set

In a perfect Baire metric space, grow a countable closed set
by attaching a sequence of new points to each point. Taking
only finitely many large steps over the whole construction
keeps the result closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BoundaryGerms

variable {Z : Type*} [MetricSpace Z] [BaireSpace Z] [PerfectSpace Z] {A S : Set Z}

private theorem avoid (hd : Dense A) (hs : IsClosed S) (hc : S.Countable) :
    Dense (A \ S) := by
  have : Countable S := hc
  have he : Sᶜ = ⋂ x : S, {x.val}ᶜ := by
    ext z
    constructor
    · exact fun h ↦ mem_iInter.mpr fun x hz ↦ h ((show z = x.val from hz).symm ▸ x.property)
    exact fun h hz ↦ mem_iInter.mp h ⟨z, hz⟩ rfl
  apply hd.inter_of_isOpen_right _ hs.isOpen_compl
  rw [he]
  exact dense_iInter_of_isOpen (fun _ ↦ isOpen_compl_singleton)
    (fun _ ↦ dense_compl_singleton _)

theorem grow (hd : Dense A) (hs : IsClosed S) (hc : S.Countable) :
    ∃ T ⊆ A \ S, T.Countable ∧ IsClosed (S ∪ T) ∧ S ⊆ closure T := by
  have : Countable S := hc
  obtain ⟨r, -, hpos, ht⟩ := exists_seq_strictAnti_tendsto (0 : ℝ)
  obtain ⟨e, he⟩ := Countable.exists_injective_nat (S × ℕ)
  have hr : Tendsto (r ∘ e) cofinite (𝓝 0) :=
    ht.comp (Nat.cofinite_eq_atTop ▸ he.tendsto_cofinite)
  choose y hy hn using fun i : S × ℕ ↦
    Metric.mem_closure_iff.mp (avoid hd hs hc i.1.val) _ (hpos (e i))
  refine ⟨range y, range_subset_iff.mpr hy, countable_range _, ?_, ?_⟩
  · apply isOpen_compl_iff.mp
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    have hzs : z ∈ Sᶜ := fun h ↦ hz (.inl h)
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp (hs.isOpen_compl.mem_nhds hzs)
    let F := {i | (r ∘ e) i < ε / 2}ᶜ
    have hf : F.Finite := mem_cofinite.mp (hr.eventually (gt_mem_nhds (half_pos hε)))
    have hzf : z ∈ (y '' F)ᶜ := fun h ↦ hz (.inr (image_subset_range _ _ h))
    refine mem_of_superset
      (inter_mem (Metric.ball_mem_nhds _ (half_pos hε))
        ((hf.image y).isClosed.isOpen_compl.mem_nhds hzf)) ?_
    rintro u ⟨hu, hm⟩ (hs' | ⟨i, rfl⟩)
    · exact hball (Metric.ball_subset_ball (half_le_self hε.le) hu) hs'
    have hi : (r ∘ e) i < ε / 2 := by
      by_contra h
      exact hm ⟨i, h, rfl⟩
    apply hball _ i.1.property
    rw [Metric.mem_ball]
    exact lt_of_le_of_lt (dist_triangle _ (y i) _)
      ((add_lt_add ((hn i).trans hi) (Metric.mem_ball.mp hu)).trans_eq (add_halves _))
  intro x hx
  apply Metric.mem_closure_iff.mpr
  intro ε hε
  let p (k : ℕ) : S × ℕ := (⟨x, hx⟩, k)
  have hp : Injective p := fun _ _ h ↦ congrArg Prod.snd h
  obtain ⟨k, hk⟩ := ((hr.comp hp.tendsto_cofinite).eventually (gt_mem_nhds hε)).exists
  exact ⟨y (p k), mem_range_self _, (hn (p k)).trans hk⟩

end TopologyByExample.BoundaryGerms
