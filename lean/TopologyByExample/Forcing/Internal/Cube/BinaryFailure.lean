/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.BinaryRows
import TopologyByExample.Forcing.Combinatorics.Club

/-!
# The integer sequence has no convergent subsequence

Diamond guesses an alleged converging set of indices beyond the integer columns.
The limit cannot be an integer row. Its projection therefore triggers a split,
contradicting convergence at the new coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.InternalCube.Binary

open TransitiveModel
open Internal

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {Γ D r α B x : ZFSet.{u}}

/-- The guessing clause of the diamond principle. -/
def Guesses (M : Set ZFSet.{u}) [TransitiveModel M] (D : ZFSet.{u}) : Prop :=
  ∀ Z ∈ powersetIn M (aleph1In M),
    IsStationaryIn M (ZFSet.sep (fun δ ↦ apply D δ = Z ∩ δ) (aleph1In M))

/-- Diamond guesses every real beyond the natural-number coordinates. -/
theorem Guesses.real (h : Guesses M D) (hB : B ∈ powersetIn M ZFSet.omega) :
    ∃ α ∈ aleph1In M, ZFSet.omega ∈ α ∧ apply D α ∩ ZFSet.omega = B := by
  obtain ⟨hb, hs⟩ := (mem_powersetIn omega_mem).mp hB
  have hz := h B ((mem_powersetIn aleph1In_mem).mpr
    ⟨hb, fun _ hi ↦ omega_subset_aleph1In (hs hi)⟩)
  obtain ⟨hc, hc'⟩ := isClubIn_above (M := M) omega_mem_aleph1In
  obtain ⟨α, ha, ha'⟩ := hz.2 _ hc hc'
  obtain ⟨ha, he⟩ := ZFSet.mem_sep.mp ha
  have hw := (ZFSet.mem_sep.mp ha').2
  refine ⟨α, ha, hw, ?_⟩
  ext n
  rw [he, ZFSet.mem_inter, ZFSet.mem_inter]
  exact ⟨fun h ↦ h.1.1, fun hn ↦
    ⟨⟨hn, (isOrdinal_aleph1In.mem ha).isTransitive _ hw (hs hn)⟩, hs hn⟩⟩

private theorem Run.distinct (h : Run M Γ D r) (d : Rows M r) (hi : IsInfiniteSubOmega B)
    (hc : Converges (aleph1In M) d.seq.graph B x) (hα : α ∈ aleph1In M) (hw : ZFSet.omega ∈ α)
    {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) : ¬ Reads (restrict r α) n α x := by
  intro hr
  have hnα := (isOrdinal_aleph1In.mem hα).isTransitive _ hw hn
  have hnx : n ∈ x := by
    apply (hr n hnα).mp
    rw [h.restrict_eq hα n hnα, h.isolates hn]
    exact ZFSet.mem_singleton.mpr rfl
  have ht := OnTail.mono (hc n (omega_subset_aleph1In hn))
    (Q := fun i ↦ n ∈ apply d.seq.graph i) fun _ _ h ↦ h.mpr hnx
  have ht' : OnTail B fun i ↦ n ∈ i := ⟨n, hn, fun _ _ h ↦ h⟩
  obtain ⟨m, hm, hnm, hnm'⟩ := (ht.and ht' hi.1).exists hi
  have he := (d.reads m (hi.1 hm) n (omega_subset_aleph1In hn)).mpr hnm
  rw [h.isolates hn, ZFSet.mem_singleton] at he
  exact ZFSet.mem_irrefl n (he ▸ hnm')

/-- Each attempted subsequence forces its own split. -/
theorem Run.no_subsequence (h : Run M Γ D r) (hg : Guesses M D) (d : Rows M r) :
    ¬ d.seq.HasConvergentSubsequence := by
  rintro ⟨B, hb, hi, x, hx, hc⟩
  have hv := (convergesAlong_iff aleph1In_mem d.seq.mem_funs hi.1 hx).mp hc
  obtain ⟨α, ha, hw, he⟩ := hg.real hb
  have hn : α ∉ ZFSet.omega := fun h' ↦
    ZFSet.mem_irrefl α ((isOrdinal_aleph1In.mem ha).isTransitive _ hw h')
  have hs := ((h.step α ha).resolve_left (fun h ↦ hn h.1)).2.2
  rw [he] at hs
  have hp : Accumulates M α (restrict r α) B x := by
    intro E hE k hk
    have hE' := finSubsets_mono (trans aleph1In_mem ha) aleph1In_mem
      (isOrdinal_aleph1In.subset_of_mem ha) hE
    have ht : OnTail B fun n ↦ k ∈ n := ⟨k, hk, fun _ _ h ↦ h⟩
    have ht' := hc _ (cylinder_open aleph1In_mem hE' hx) (self_mem_cylinder _ hx)
    obtain ⟨n, hn, hkn, hn'⟩ := (ht.and ht' hi.1).exists hi
    refine ⟨n, hn, hkn, ?_, h.distinct d hi hv ha hw (hi.1 hn)⟩
    have hf := (d.reads n (hi.1 hn)).mono (subset_of_mem_finSubsetsIn aleph1In_mem hE')
    exact (hf.trans (mem_cylinder.mp hn').2).congr fun i hi' ↦
      (h.restrict_eq ha i (subset_of_mem_finSubsetsIn (trans aleph1In_mem ha) hE hi')).symm
  obtain ⟨k, hk, ht⟩ := hv α ha
  obtain ⟨⟨n, hn, hkn, hn'⟩, m, hm, hkm, hm'⟩ := hs ⟨x, hx, hp⟩ k hk
  have hnα := (d.reads n (hi.1 hn) α ha).mp hn'
  exact hm' ((d.reads m (hi.1 hm) α ha).mpr
    ((ht m hm hkm).mpr ((ht n hn hkn).mp hnα)))

/-- The row closure fails sequential compactness in the model. -/
theorem Run.not_seqCompact (h : Run M Γ D r) (hg : Guesses M D) (d : Rows M r) :
    ¬ Internal.SeqCompact M d.compactum.val d.compactum.traces := by
  intro hs
  exact h.no_subsequence hg d (d.seq.of_restrict
    (Space.seqCompact_iff (S := d.compactum.subspace) |>.mp hs
      (d.seq.restrict _ d.seq.range.subset_closure)))

end TopologyByExample.Forcing.InternalCube.Binary
