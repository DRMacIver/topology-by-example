/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-!
# Generating sequences from asymptotic pseudo-orbits

Support for TBE-OP-4304. In Wilson's terminology (contributed problems H17 and H18 of the
*Topology Proceedings* problem list), a sequence `S = (sₙ)` in `A × [0, 1]` is a generating
sequence for `g : A → A` if `A × {0}` is the derived set of `S`, the shift `sₙ ↦ sₙ₊₁` is
continuous on `S` and extends continuously to the closure of `S`, agreeing with `g` on `A × {0}`.

`generatingSequence`: if `A` is a compact metric space, `g` is continuous, and `(xₙ)` is a
sequence every point of `A` is a cluster point of, with `dist (g xₙ) xₙ₊₁ → 0`, then
`sₙ = (xₙ, 1 / (n + 1))` is a generating sequence for `g`. The extension is obtained by inverting
the first projection of the closure of the graph of the shift, a continuous bijection from a
compact space onto a Hausdorff space.

The argument and its formalization were written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4304

open Filter Set Topology

private theorem cluster_of_closure {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {v : ℕ → Y} {s : Set Y} (hs : s ⊆ range v) {y : Y} (hy : y ∈ closure s) (hn : y ∉ s) :
    MapClusterPt y atTop v := by
  apply mapClusterPt_atTop_iff_forall_mem_closure.mpr
  intro N
  let F := (v '' Iio N) \ {y}
  have hF : F.Finite := ((finite_lt_nat N).image v).subset sdiff_subset
  have hsub : s ⊆ F ∪ v '' Ici N := by
    intro z hz
    obtain ⟨n, rfl⟩ := hs hz
    by_cases h : n < N
    · exact Or.inl ⟨mem_image_of_mem _ h, fun he ↦ hn (he ▸ hz)⟩
    · exact Or.inr (mem_image_of_mem _ (le_of_not_gt h))
  have H := closure_mono hsub hy
  rw [closure_union, hF.isClosed.closure_eq] at H
  exact H.resolve_left (fun h ↦ h.2 rfl)

private noncomputable def height (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · exact (div_le_one (by positivity)).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n])⟩

private theorem height_lim : Tendsto height atTop (𝓝 0) :=
  tendsto_subtype_rng.mpr tendsto_one_div_add_atTop_nhds_zero_nat

private theorem height_ne (n : ℕ) : height n ≠ 0 := fun h ↦ by
  have H := congrArg Subtype.val h
  change 1 / ((n : ℝ) + 1) = 0 at H
  exact (ne_of_gt (by positivity)) H

private theorem height_inj : Function.Injective height := by
  intro i j h
  have H := congrArg Subtype.val h
  simpa [height, one_div] using H

/-- An asymptotic pseudo-orbit whose tails are dense gives an elevated generating
sequence. The extension is obtained by inverting the first projection of its closed graph. -/
public theorem generatingSequence {A : Type} [MetricSpace A] [CompactSpace A]
    {g : A → A} (hg : Continuous g) {x : ℕ → A} (hd : ∀ a, MapClusterPt a atTop x)
    (herr : Tendsto (fun n ↦ dist (g (x n)) (x (n + 1))) atTop (𝓝 0)) :
    ∃ (s : ℕ → A × unitInterval) (T : ↥(closure (range s)) → ↥(closure (range s))),
      (∀ a : A, (a, (0 : unitInterval)) ∈ closure (range s)) ∧
      (∀ b ∈ closure (range s), b.2 = 0 ↔ b ∈ closure (range s \ {b})) ∧ Continuous T ∧
      (∀ n, (T ⟨s n, subset_closure (mem_range_self n)⟩).val = s (n + 1)) ∧
      (∀ a : A, ∀ h : (a, (0 : unitInterval)) ∈ closure (range s),
        (T ⟨(a, 0), h⟩).val = (g a, 0)) := by
  classical
  let s := fun n ↦ (x n, height n)
  let edge := fun n ↦ (s n, s (n + 1))
  let C := closure (range s)
  let G := closure (range edge)
  have hbase (a : A) : (a, 0) ∈ C := by
    obtain ⟨f, hx, hf⟩ := (hd a).exists_seq_tendsto
    exact mem_closure_of_tendsto (hx.prodMk_nhds (height_lim.comp hf))
      (.of_forall fun n ↦ mem_range_self (f n))
  have htrace {z : (A × unitInterval) × (A × unitInterval)} (hz : z ∈ G) :
      (∃ n, z = edge n) ∨ (z.1.2 = 0 ∧ z.2 = (g z.1.1, 0)) := by
    by_cases h : z ∈ range edge
    · exact Or.inl (by simpa [eq_comm] using h)
    obtain ⟨f, ht, hf⟩ := (cluster_of_closure Subset.rfl hz h).exists_seq_tendsto
    have h0 := height_lim.comp hf
    have h1 := height_lim.comp ((tendsto_add_atTop_nat 1).comp hf)
    have ht' : Tendsto (fun k ↦ x (f k)) atTop (𝓝 z.1.1) := ht.fst_nhds.fst_nhds
    have hnext : Tendsto (fun k ↦ x (f k + 1)) atTop (𝓝 (g z.1.1)) :=
      ((hg.tendsto _).comp ht').congr_dist (herr.comp hf)
    exact Or.inr ⟨tendsto_nhds_unique ht.fst_nhds.snd_nhds h0,
      Prod.ext (tendsto_nhds_unique ht.snd_nhds.fst_nhds hnext)
        (tendsto_nhds_unique ht.snd_nhds.snd_nhds h1)⟩
  have uniq {z w : (A × unitInterval) × (A × unitInterval)} (hz : z ∈ G) (hw : w ∈ G)
      (h : z.1 = w.1) : z = w := by
    obtain ⟨i, rfl⟩ | ⟨hz0, hzs⟩ := htrace hz <;>
      obtain ⟨j, rfl⟩ | ⟨hw0, hws⟩ := htrace hw
    · rw [height_inj (congrArg Prod.snd h : height i = height j)]
    · exact (height_ne i ((congrArg Prod.snd h).trans hw0)).elim
    · exact (height_ne j ((congrArg Prod.snd h.symm).trans hz0)).elim
    · exact Prod.ext h (hzs.trans (by rw [h, hws]))
  have hproj {i : ((A × unitInterval) × (A × unitInterval)) → A × unitInterval}
      (hi : Continuous i) (hi' : ∀ n, i (edge n) ∈ C) : MapsTo i G C :=
    (isClosed_closure.preimage hi).closure_subset_iff.mpr (by simpa [range_subset_iff] using hi')
  let proj : G → C := fun z ↦ ⟨z.val.1, hproj continuous_fst
    (fun n ↦ subset_closure (mem_range_self n)) z.property⟩
  have hp : Continuous proj := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
  have : CompactSpace G := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hsur : Function.Surjective proj := by
    have hclosed : IsClosed (range (fun z : G ↦ z.val.1)) :=
      (isCompact_range (continuous_fst.comp continuous_subtypeVal)).isClosed
    have hsub : C ⊆ range (fun z : G ↦ z.val.1) := hclosed.closure_subset_iff.mpr (by
      rintro _ ⟨n, rfl⟩
      exact ⟨⟨edge n, subset_closure (mem_range_self n)⟩, rfl⟩)
    intro b
    obtain ⟨z, hz⟩ := hsub b.property
    exact ⟨z, Subtype.ext hz⟩
  have hinj : Function.Injective proj := fun v w h ↦
    Subtype.ext (uniq v.property w.property (congrArg Subtype.val h))
  let e : G ≃ₜ C := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective proj ⟨hinj, hsur⟩) hp
  let second : G → C := fun z ↦ ⟨z.val.2, hproj continuous_snd
    (fun n ↦ subset_closure (mem_range_self (n + 1))) z.property⟩
  have es (z : C) : (e.symm z).val.1 = z.val := congrArg Subtype.val (e.apply_symm_apply z)
  refine ⟨s, second ∘ e.symm, hbase, ?_, ?_, ?_, ?_⟩
  · intro b hb
    constructor
    · intro hb0
      apply closure_mono _ hb
      rintro _ ⟨n, rfl⟩
      exact ⟨mem_range_self n, fun he ↦ height_ne n ((congrArg Prod.snd he).trans hb0)⟩
    · intro h
      obtain ⟨f, ht, hf⟩ := (cluster_of_closure sdiff_subset h
        (fun h ↦ h.2 rfl)).exists_seq_tendsto
      exact tendsto_nhds_unique ht.snd_nhds (height_lim.comp hf)
  · exact ((continuous_snd.comp continuous_subtypeVal).subtype_mk _).comp e.symm.continuous
  · intro n
    let z : G := ⟨edge n, subset_closure (mem_range_self n)⟩
    exact congrArg (fun v : (A × unitInterval) × (A × unitInterval) ↦ v.2)
      (uniq (e.symm _).property z.property (es _))
  · intro a ha
    let b : C := ⟨(a, 0), ha⟩
    have hz := es b
    obtain ⟨n, h⟩ | ⟨_, h⟩ := htrace (e.symm b).property
    · exact (height_ne n (congrArg Prod.snd (h ▸ hz))).elim
    · exact h.trans (by rw [hz])

end TopologyByExample.OpenProblems.Solutions.TbeOp4304
