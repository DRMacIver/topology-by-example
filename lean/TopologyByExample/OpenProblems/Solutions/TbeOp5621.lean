/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedGHI
public import TopologyByExample.Spaces.HewittBernsteinTPD

/-!
# TBE-OP-5621: Hewitt's condensed Bernstein TPD corkscrew is not first countable

Fix an ordinary point `x₀ = ⟨p₀⟩` in `HewittBernsteinTPD.Space`. Infinitely many distinct corkscrew
copies have their `.pos` end attached to `p₀` and index distinct from `p₀.index`. Given any
countable neighbourhood base `B n` of `x₀`, we can pick an ordinary point `z n ∈ B n` inside the
`n`-th attached copy (using `DoubleJones.tendsto_pos`). Since the `z n` have pairwise distinct
indices different from `p₀.index`, the set `{z n | n : ℕ}` is closed by
`HewittBernsteinTPD.isClosed_of_injOn_index`, so its complement is an open neighbourhood of `x₀`
containing no `B n`. This is a short argument; not claimed as new.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5621

open TopologyByExample TopologyByExample.OpenProblems

/-- TBE-OP-5621: `HewittBernsteinTPD.Space` is not first countable. -/
theorem disproved : ¬ FrontierMined.PartialMatchHewittBernsteinTpdHasFirstCountable := by
  intro h
  have : FirstCountableTopology HewittBernsteinTPD.Space := h
  let p₀ : HewittBernsteinTPD.Point := ⟨0, 0, BernsteinTPDCorkscrew.axis 0⟩
  let x₀ : HewittBernsteinTPD.Space := ⟨p₀⟩
  let q (n : ℕ) : HewittBernsteinTPD.Point := ⟨(n : ℝ) + 1, 0, BernsteinTPDCorkscrew.axis 0⟩
  have hqinj : Function.Injective q := fun m n heq ↦ by
    have h1 := congrArg HewittBernsteinTPD.Point.index heq
    dsimp only [q] at h1
    exact_mod_cast (by linarith : (m : ℝ) = n)
  let rawIdx (n : ℕ) : ℝ := HewittBernsteinTPD.pairs.symm (p₀, q n)
  have hraw_inj : Function.Injective rawIdx := fun m n heq ↦
    hqinj (congrArg Prod.snd (HewittBernsteinTPD.pairs.symm.injective heq))
  let good : Set ℝ := range rawIdx \ {0}
  have hgood_inf : good.Infinite :=
    (Set.infinite_range_of_injective hraw_inj).sdiff (Set.finite_singleton 0)
  have : Infinite good := hgood_inf.to_subtype
  let idx : ℕ ↪ good := Infinite.natEmbedding good
  have hidx_pos : ∀ n : ℕ, HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val .pos =
      x₀ := fun n ↦ by
    obtain ⟨m, hm⟩ := (idx n).property.1
    change (⟨(HewittBernsteinTPD.pairs (idx n).val).1⟩ : HewittBernsteinTPD.Space) = ⟨p₀⟩
    rw [← hm]
    simp [rawIdx]
  obtain ⟨B, hB⟩ := (nhds x₀).exists_antitone_basis
  have hpick : ∀ n : ℕ, ∃ z : HewittBernsteinTPD.Space,
      z ∈ B n ∧ z.toPoint.index = (idx n).val := fun n ↦ by
    have hcont : Continuous (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val) :=
      HewittBernsteinTPD.continuous_copy (idx n).val
    have hmem : HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val ⁻¹' B n ∈
        𝓝 (DoubleJones.Space.pos : BernsteinTPDCorkscrew.Space) := by
      have h1 : B n ∈ 𝓝 (HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val .pos) := by
        rw [hidx_pos n]
        exact hB.mem n
      exact hcont.continuousAt.preimage_mem_nhds h1
    have htend := BernsteinTPDCorkscrew.gluing.tendsto_pos
      (fun _ : ℤ ↦ BernsteinTPDCorkscrew.axis 0)
    obtain ⟨k, hk⟩ := (htend.eventually hmem).exists
    refine ⟨HewittBernsteinTPD.copy HewittBernsteinTPD.pairs (idx n).val
      (BernsteinTPDCorkscrew.gluing.chart k (BernsteinTPDCorkscrew.axis 0)), hk, rfl⟩
  choose z hzB hzidx using hpick
  have hScl : IsClosed (range z) := by
    refine HewittBernsteinTPD.isClosed_of_injOn_index ?_
    rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hEq
    dsimp only at hEq
    rw [hzidx m, hzidx n] at hEq
    exact congrArg z (idx.injective (Subtype.ext hEq))
  have hx₀not : x₀ ∉ range z := by
    rintro ⟨n, hn⟩
    have h1 : (z n).toPoint.index = 0 := congrArg (fun x : HewittBernsteinTPD.Space ↦
      x.toPoint.index) hn
    rw [hzidx n] at h1
    exact (idx n).property.2 h1
  obtain ⟨n, hBn⟩ := hB.mem_iff.1 (hScl.isOpen_compl.mem_nhds hx₀not)
  exact hBn (hzB n) (mem_range_self n)

end TopologyByExample.OpenProblems.Solutions.TbeOp5621
