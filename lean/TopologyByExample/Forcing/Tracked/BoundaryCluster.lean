/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.Boundary
public import TopologyByExample.Forcing.Tracked.Exception.Closed
import TopologyByExample.Forcing.Tracked.Boundary.Sequence
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finding a fixed neighbourhood hit arbitrarily late

Choose representatives of the closed sets in the completion. They avoid
the prescribed exception and stay inside one lifted clopen set. Take
a cluster point there outside the exception and return to the original
algebra by taking the trace of a neighbourhood of that point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.Boundary

open TransitiveModel

variable {W : Set ZFSet.{u}} [TransitiveModel W] {A : Boundary.{u}} {T : Space.{u}}
  {H U J f : ZFSet.{u}}

private theorem representatives (hA : A.T.Internal W) (h : T.Good W)
    (hInt : ∀ B ∈ T.B, ∀ C ∈ T.B, B ∩ C ∈ T.B)
    (hl : ∀ b ∈ A.T.B, ∃ B ∈ T.B, B ∩ A.T.K = b)
    (hr : ∀ E ∈ W, A.Hit E → ∃ F ∈ W, T.Closed F ∧
      ∀ B ∈ T.B, B ∩ A.T.K ∈ E ↔ ∃ x ∈ F, x ∈ B)
    (hU : U ∈ T.B) (hJ : J ∈ W) (hj : J ⊆ A.T.K) (hf : f ∈ W)
    (ht : ∀ i ∈ ZFSet.omega, A.Hit (apply f i) ∧ ∃ b ∈ apply f i, b ⊆ (U ∩ A.T.K) \ J) :
    ∃ g ∈ W, ZFSet.IsFunc ZFSet.omega T.K g ∧ ∀ i ∈ ZFSet.omega, apply g i ∈ U ∧
      apply g i ∉ J ∧ ∀ B ∈ T.B, apply g i ∈ B → B ∩ A.T.K ∈ apply f i := by
  have hK := hA.k_mem
  have hB := h.b_mem
  have hm := trans hB hU
  have hw := omega_mem (M := W)
  refine exists_selector_of_definable hw h.k_mem (P := fun i x ↦ x ∈ U ∧ x ∉ J ∧
    ∀ B ∈ T.B, x ∈ B → B ∩ A.T.K ∈ apply f i) (by zfdef) fun i hi ↦ ?_
  obtain ⟨he, b, hb, hs⟩ := ht i hi
  obtain ⟨F, -, hF, hh⟩ := hr _ (apply_mem hf (trans hw hi)) he
  obtain ⟨B, hB', htr⟩ := hl _ (he.1 hb)
  have eq : B ∩ U ∩ A.T.K = b := by
    ext x
    constructor
    · intro hx
      obtain ⟨hx', hxK⟩ := ZFSet.mem_inter.mp hx
      exact htr ▸ ZFSet.mem_inter.mpr ⟨(ZFSet.mem_inter.mp hx').1, hxK⟩
    intro hx
    have hxB := ZFSet.mem_inter.mp (htr.symm ▸ hx : x ∈ B ∩ A.T.K)
    exact ZFSet.mem_inter.mpr ⟨ZFSet.mem_inter.mpr ⟨hxB.1,
      (ZFSet.mem_inter.mp (ZFSet.mem_sdiff.mp (hs hx)).1).1⟩, hxB.2⟩
  obtain ⟨x, hx, hxb⟩ := (hh _ (hInt _ hB' _ hU)).mp (eq.symm ▸ hb)
  refine ⟨x, hF.1 hx, (ZFSet.mem_inter.mp hxb).2, ?_, fun _ hB hxB ↦
    (hh _ hB).mpr ⟨x, hx, hxB⟩⟩
  exact fun hxJ ↦ (ZFSet.mem_sdiff.mp (hs (eq ▸ ZFSet.mem_inter.mpr ⟨hxb, hj hxJ⟩))).2 hxJ

/-- Countable compactness outside exceptions gives the required recurrence
for any represented family of hit codes. -/
theorem cluster_of_lines (hA : A.T.Internal W) (hj : A.J = exceptions W)
    (hK : branches W ⊆ A.T.K)
    (h : (space W H).Good W) (hs : Splits W H (aleph1In W)) (hf : Lines W H (aleph1In W))
    (hB : ∀ U ∈ (space W H).B, U ∩ A.T.K ∈ A.T.B)
    (hl : ∀ b ∈ A.T.B, ∃ U ∈ (space W H).B, U ∩ A.T.K = b)
    (hr : ∀ E ∈ W, A.Hit E → ∃ F ∈ W, (space W H).Closed F ∧
      ∀ U ∈ (space W H).B, U ∩ A.T.K ∈ E ↔ ∃ x ∈ F, x ∈ U)
    (hc : ∀ G ∈ W, (space W H).Closed G → G ⊆ (space W H).R → ∃ J ∈ A.J, G ⊆ J) :
    A.Cluster W := by
  intro b hb J hJ f hfw _ ht
  obtain ⟨U, hU, rfl⟩ := hl _ hb
  have hJ' : J ∈ exceptions W := hj ▸ hJ
  have hj' := exception_sub hJ'
  obtain ⟨g, hg, hgn, hu⟩ := representatives hA h
    (fun _ hB _ hC ↦ base_inter hs.mem aleph1In_mem hB hC) hl hr hU
    (trans exceptions_mem hJ') (hj'.trans hK) hfw ht
  obtain ⟨x, hx, hxJ, hh⟩ := Space.cluster_off h hj' (fun D hD hc' hd hd' ↦ by
    obtain ⟨K, hK', hsub⟩ := hc _ (Space.closure_mem h.toInternal hD)
      (Space.closed_closure _ _) hd'
    have hdK : D ⊆ K := (Space.subset_closure (T := space W H)
      (fun _ hy ↦ (ZFSet.mem_sdiff.mp (h.rem ▸ (ZFSet.mem_sdiff.mp (hd hy)).1 :
        _ ∈ (space W H).K \ (space W H).X)).1)).trans hsub
    exact fun _ hx' ↦ exception_avoids hs hf hJ' (hj ▸ hK') hD hc'
      (fun _ hy ↦ ZFSet.mem_sdiff.mpr ⟨hdK hy, (ZFSet.mem_sdiff.mp (hd hy)).2⟩) hx')
    hg hgn (fun i hi ↦ (hu i hi).2.1)
  have hxU := (h.clopen _ hU).1.2 _ hx fun B hb hxb ↦ by
    obtain ⟨m, hm, -, he⟩ := hh B hb hxb _ ZFSet.omega_zero
    exact ⟨_, (hu m hm).1, he⟩
  obtain ⟨C, hC, hxc, hd⟩ := (exception_closed hs hf hJ').avoid hx hxJ
  obtain ⟨B, hB', hxb, hsub⟩ := h.refine _ hU _ hC _ hxU hxc
  refine ⟨_, hB B hB', ?_, fun n hn ↦ ?_⟩
  · intro y hy
    obtain ⟨hyB, hyK⟩ := ZFSet.mem_inter.mp hy
    obtain ⟨hyU, hyC⟩ := ZFSet.mem_inter.mp (hsub hyB)
    exact ZFSet.mem_sdiff.mpr ⟨ZFSet.mem_inter.mpr ⟨hyU, hyK⟩, hd y hyC⟩
  · obtain ⟨m, hm, hnm, he⟩ := hh B hB' hxb n hn
    exact ⟨m, hm, hnm, (hu m hm).2.2 B hB' he⟩

end TopologyByExample.Forcing.Tracked.Boundary
