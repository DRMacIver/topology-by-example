/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected

/-!
# A biconnected, non-sober space containing `βℕ` (TBE-OP-10557)

Let `U = βℕ × 2^ℕ`: a `T₁`, totally disconnected space without isolated points (the Cantor
factor has none). The ultrafilter double space over `U` is then `T₁` and biconnected, and its
open copy of `U` contains a copy of `βℕ`. Its free-ultrafilter copy of `ℕ` is irreducible, since
any two open sets meeting it trace members of one ultrafilter. The closure of that copy is an
irreducible closed set with more than one point, which in a `T₁` space has no generic point, so
the space is not sober.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10557

open OpenProblems.FrontierMined T1NonLocallyConnectedBiconnected

/-- No point of `βℕ × 2^ℕ` is isolated. -/
theorem not_isOpen_singleton_ultrafilter_prod_cantor (p : Ultrafilter ℕ × (ℕ → Bool)) :
    ¬IsOpen ({p} : Set (Ultrafilter ℕ × (ℕ → Bool))) := by
  intro h
  obtain ⟨u, c⟩ := p
  have hs : Tendsto (fun n : ℕ ↦ (u, Function.update c n (!c n))) atTop (𝓝 (u, c)) := by
    refine tendsto_const_nhds.prodMk_nhds (tendsto_pi_nhds.2 fun i ↦ ?_)
    refine tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_gt_atTop i] with n hn
    exact (Function.update_of_ne hn.ne _ _).symm
  obtain ⟨n, hn⟩ := (hs.eventually (h.mem_nhds rfl)).exists
  have := congrArg (fun q : Ultrafilter ℕ × (ℕ → Bool) ↦ q.2 n) hn
  simp at this

/-- TBE-OP-10557: some biconnected space contains a copy of `βℕ` and is not sober. -/
theorem curated100Frontier10557 : Curated100Frontier10557 := by
  have : T1Space (UltrafilterDoubleSpace (Ultrafilter ℕ × (ℕ → Bool))) :=
    UltrafilterDoubleSpace.t1Space
  refine ⟨UltrafilterDoubleSpace (Ultrafilter ℕ × (ℕ → Bool)), inferInstance,
    UltrafilterDoubleSpace.biconnectedSpace not_isOpen_singleton_ultrafilter_prod_cantor,
    ⟨⟨_, UltrafilterDoubleSpace.isOpenEmbedding_base.isEmbedding.comp
      (isEmbedding_prodMkLeft fun _ ↦ false)⟩⟩, fun hsober ↦ ?_⟩
  have hirr : IsIrreducible (range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubleSpace (Ultrafilter ℕ × (ℕ → Bool)))) := by
    refine ⟨range_nonempty _, fun u v hu hv ⟨_, ⟨m, rfl⟩, hm⟩ ⟨_, ⟨n, rfl⟩, hn⟩ ↦ ?_⟩
    obtain ⟨k, hku, hkv⟩ := Filter.nonempty_of_mem
      (inter_mem (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hu hm)
        (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hv hn))
    exact ⟨_, ⟨k, rfl⟩, hku, hkv⟩
  obtain ⟨x, hx⟩ := hsober.toQuasiSober.sober hirr.closure isClosed_closure
  have hx' : closure ({x} : Set _) = _ := hx
  rw [isClosed_singleton.closure_eq] at hx'
  have h0 : UltrafilterDoubleSpace.nat 0 ∈ ({x} : Set _) := hx' ▸ subset_closure ⟨0, rfl⟩
  have h1 : UltrafilterDoubleSpace.nat 1 ∈ ({x} : Set _) := hx' ▸ subset_closure ⟨1, rfl⟩
  exact absurd ((mem_singleton_iff.1 h0).trans (mem_singleton_iff.1 h1).symm) (by simp)

end TopologyByExample.OpenProblems.Solutions.TbeOp10557
