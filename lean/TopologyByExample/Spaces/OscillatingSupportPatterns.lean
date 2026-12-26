/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscretePartitionRetract
public import TopologyByExample.Spaces.OscillatingSupports
import all TopologyByExample.Spaces.OscillatingSupports

/-!
# Finite patterns in the oscillating supports

The sparsity requirement puts no restriction on changes at finitely
many ranks. At each such rank locally constant tests on the code space
can realise any finite pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.OscillatingSupports

/-- On the code space any assignment at finitely many points extends continuously. -/
private theorem extend_bits {S : Set Code} (hs : S.Finite) (v : Code → Bool) :
    ∃ f : Code → Bool, Continuous f ∧ EqOn f v S := by
  classical
  by_cases h : S.Nonempty
  · have : Nonempty S := h.to_subtype
    have : ZeroDimensionalSpace Code := inferInstance
    have : UltraparacompactSpace Code := ultra_of_zero_lindelof
    obtain ⟨g, hg, hp⟩ := UltraparacompactSpace.discrete_retract hs.isClosed hs.isDiscrete
    refine ⟨fun x ↦ v (g x).val, ?_, fun x hx ↦ congrArg (fun d : S ↦ v d.val) (hg ⟨x, hx⟩)⟩
    rw [continuous_iff_continuousAt]
    intro x
    obtain ⟨U, hu, hx, h⟩ := hp x
    refine ContinuousAt.congr (f := fun _ ↦ v (g x).val) continuousAt_const ?_
    filter_upwards [hu.mem_nhds hx] with y hy
    rw [h y hy]
  exact ⟨fun _ ↦ false, continuous_const, fun x hx ↦ (h ⟨x, hx⟩).elim⟩

/-- Modify a baseline at finitely many ranks by arbitrary continuous Boolean tests. -/
theorem modify_ranks (α : Ω) {R : Set Ω} [DecidablePred (· ∈ R)] (hr : R.Finite)
    (g : Ω → Code → Bool) (hg : ∀ β, Continuous (g β)) :
    ∃ a : Label, a.1 = α ∧ Valid a ∧ ∀ d ∈ earlier α,
      raw a d = if d.1 ∈ R then g d.1 d.2 else base α d := by
  let f (β : Ω) := if β ∈ R then g β else read (point z c α β)
  have hf (β : Ω) : Continuous (f β) := by
    unfold f
    split
    · exact hg β
    exact continuous_read _
  have hl : Local (earlier α) (fun d ↦ f d.1 d.2) := by
    intro d _
    let U := f d.1 ⁻¹' {f d.1 d.2}
    have hu : IsOpen U := (isOpen_discrete _).preimage (hf _)
    obtain ⟨A, ha, hx, hsub⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
      (show d.2 ∈ U from rfl) hu
    obtain ⟨n, hn⟩ := basic_surjective ⟨A, ha⟩
    refine ⟨n, by rw [hn]; exact hx, fun e _ h hmem ↦ ?_⟩
    change f e.1 e.2 = f d.1 d.2
    rw [h]
    rw [hn] at hmem
    exact hsub hmem
  have hsp : Sparse (earlier α) α (fun d ↦ f d.1 d.2) := by
    intro b _
    exact ⟨∅, finite_empty, empty_subset _, R, hr, fun d _ hd _ ↦ by simp [f, hd, base]⟩
  obtain ⟨a, ha, hvalid, hf'⟩ := admit_row α α le_rfl _ hl hsp
  refine ⟨a, ha, hvalid, fun d hd ↦ ?_⟩
  rw [hf' hd]
  simp only [f, base, ite_apply]

private theorem pattern_at (α : Ω) {K : Set Label} (hk : K.Finite)
    (hv : ∀ d ∈ K, d ∈ earlier α) (v : Label → Bool) :
    ∃ a : Label, a.1 = α ∧ Valid a ∧ EqOn (raw a) v K := by
  classical
  let R := Prod.fst '' K
  have hr : R.Finite := hk.image _
  let S (β : Ω) := {q : Code | (β, q) ∈ K}
  have hs (β : Ω) : (S β).Finite :=
    (hk.image Prod.snd).subset fun q hq ↦ ⟨(β, q), hq, rfl⟩
  choose g hg he using fun β ↦ extend_bits (hs β) (fun q ↦ v (β, q))
  obtain ⟨a, ha, hvalid, hf'⟩ := modify_ranks α hr g hg
  refine ⟨a, ha, hvalid, fun d hd ↦ ?_⟩
  rw [hf' d (hv d hd)]
  rw [ite_eq_left (show d.1 ∈ R from mem_image_of_mem _ hd)]
  exact he d.1 (show d.2 ∈ S d.1 from hd)

/-- There is a valid label of every countable rank. -/
theorem exists_rank (α : Ω) : ∃ d : Label, d.1 = α ∧ Valid d := by
  obtain ⟨a, h, hv, _⟩ := pattern_at α finite_empty (fun _ he ↦ he.elim) (fun _ ↦ false)
  exact ⟨a, h, hv⟩

/-- Projection on any finite set of valid labels is onto. -/
theorem finite_pattern {K : Set Label} (hk : K.Finite) (hv : ∀ d ∈ K, Valid d)
    (v : Label → Bool) : ∃ x : Space, EqOn x.val v K := by
  obtain ⟨β, hβ⟩ := OmegaOne.bddAbove_of_countable (hk.image Prod.fst).countable
  obtain ⟨α, hα⟩ := exists_gt β
  have h (d) (hd : d ∈ K) : d ∈ earlier α :=
    ⟨(hβ (mem_image_of_mem Prod.fst hd)).trans_lt hα, hv d hd⟩
  obtain ⟨a, _, ha, he⟩ := pattern_at α hk h v
  refine ⟨pt a ha, fun d hd ↦ ?_⟩
  change row a d = v d
  simp only [row, hv d hd, ↓reduceIte, he hd]

end TopologyByExample.OscillatingSupports
