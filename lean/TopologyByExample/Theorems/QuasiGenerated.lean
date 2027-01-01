/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import Mathlib.Topology.Compactness.CompactlyCoherentSpace

/-!
# Convergent play and compact coherence

Repeatedly marking a fixed point x produces a point with a countable local
base to which x specializes, subject to any countably many open conditions
at x. Apply this twice to test closed sets on compact subspaces. The first
play gives a compact principal upper set containing x. The second puts a
sequential limit of the tested set in any prescribed neighbourhood of x
within that upper set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

/-- In any countable intersection of neighbourhoods of x there is a point
to which x specializes and at which the neighbourhood filter has a countable
decreasing base. -/
theorem approximate (h : ConvergentlyStronglyChoquetSpace X) (x : X)
    (U : ℕ → Set X) (hu : ∀ n, U n ∈ 𝓝 x) :
    ∃ y, x ⤳ y ∧ (∀ n, y ∈ U n) ∧ ∃ B : ℕ → Set X, (𝓝 y).HasAntitoneBasis B := by
  obtain ⟨V, hv, hw⟩ := h
  let M (n : ℕ) := {W : Set X // W ∈ 𝓝 x ∧ IsOpen W ∧ W ⊆ U n}
  let move (n : ℕ) (W : Set X) (hw : W ∈ 𝓝 x) : M n :=
    ⟨interior (W ∩ U n), interior_mem_nhds.mpr (inter_mem hw (hu n)),
      isOpen_interior, interior_subset.trans inter_subset_right⟩
  let F (n : ℕ) (t : ∀ i < n, M i) : M n :=
    match n with
    | 0 => move 0 univ univ_mem
    | n + 1 =>
      let hist (i : Fin n) := (x, (t i (i.isLt.trans n.lt_succ_self)).val)
      let p := (x, (t n n.lt_succ_self).val)
      move (n + 1) (V n hist p) (hv n hist p (t n n.lt_succ_self).property.1).1
  let W := Nat.lt_wfRel.wf.fix F
  let p (n : ℕ) := (x, (W n).val)
  have hs (n : ℕ) : (p (n + 1)).2 ⊆ V n (fun i ↦ p i) (p n) := by
    have he : W (n + 1) = F (n + 1) (fun i _ ↦ W i) := WellFounded.fix_eq _ _ _
    change (W (n + 1)).val ⊆ _
    rw [he]
    exact interior_subset.trans inter_subset_left
  obtain ⟨y, hy, hb⟩ := hw p (fun n ↦ (W n).property.1) hs
  have basisW : (𝓝 y).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ (W n).val) := by
    refine ⟨fun S ↦ ⟨fun hS ↦ ?_, ?_⟩⟩
    · obtain ⟨n, hn⟩ := hb S hS
      exact ⟨n, trivial, hn⟩
    · rintro ⟨n, _, hn⟩
      exact mem_of_superset ((W n).property.2.1.mem_nhds (hy n)) hn
  refine ⟨y, ?_, fun n ↦ (W n).property.2.2 (hy n), _,
    basisW, antitone_nat_of_succ_le fun n ↦
      (hs n).trans (hv n _ (p n) (W n).property.1).2⟩
  exact basisW.ge_iff.mpr fun n _ ↦ (W n).property.1

/-- Convergence of the strong Choquet game suffices for compact coherence,
without any separation assumption. -/
theorem compactlyCoherent (h : ConvergentlyStronglyChoquetSpace X) :
    CompactlyCoherentSpace X := by
  refine CompactlyCoherentSpace.of_isClosed fun A ha ↦ isClosed_of_closure_subset fun x hx ↦ ?_
  obtain ⟨z, hz, _, B, hb⟩ := h.approximate x (fun _ ↦ univ) (fun _ ↦ univ_mem)
  let K := {w | w ⤳ z}
  have hk : IsCompact K := by
    refine isCompact_of_finite_subcover fun U ho hc ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show z ∈ K from specializes_rfl))
    exact ⟨{i}, fun w hw ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _,
      specializes_iff_forall_open.mp hw _ (ho i) hi⟩⟩
  by_contra hn
  obtain ⟨W, ho, he⟩ := IsEmbedding.subtypeVal.isInducing.isOpen_iff.mp (ha K hk).isOpen_compl
  have hxW : x ∈ W := show (⟨x, hz⟩ : K) ∈ Subtype.val ⁻¹' W from he.symm ▸ hn
  obtain ⟨y, hy, hym, C, hc⟩ := h.approximate x (fun n ↦ W ∩ B n)
    (fun n ↦ inter_mem (ho.mem_nhds hxW) (hz (hb.toHasBasis.mem_of_mem (i := n) trivial)))
  have hyK : y ∈ K := by
    refine specializes_iff_forall_open.mpr fun U hU hzu ↦ ?_
    obtain ⟨n, _, hn⟩ := hb.toHasBasis.mem_iff.mp (hU.mem_nhds hzu)
    exact hn (hym n).2
  have hyW : (⟨y, hyK⟩ : K) ∈ Subtype.val ⁻¹' W := (hym 0).1
  rw [he] at hyW
  choose a haC haA using fun n ↦ mem_closure_iff_nhds.mp hx (C n)
    (hy (hc.toHasBasis.mem_of_mem trivial))
  have ht : Tendsto a atTop (𝓝 y) :=
    hc.toHasBasis.tendsto_right_iff.mpr fun n _ ↦
      (eventually_ge_atTop n).mono fun i hi ↦ hc.antitone hi (haC i)
  let L := insert y (range a)
  let b (i : ℕ) : L := ⟨a i, mem_insert_of_mem _ (mem_range_self i)⟩
  have ht' : Tendsto b atTop (𝓝 (⟨y, mem_insert _ _⟩ : L)) := tendsto_subtype_rng.mpr ht
  exact hyW ((ha L ht.isCompact_insert_range).mem_of_tendsto ht' (.of_forall haA))

end TopologyByExample.ConvergentlyStronglyChoquetSpace
