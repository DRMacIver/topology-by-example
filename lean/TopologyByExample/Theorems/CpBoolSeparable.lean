/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpBoolSeparableDiagonal
public import Mathlib.Topology.Connected.TotallyDisconnected

/-!
# Sequentiality and the Fréchet property on separable totally separated domains

Evaluation on a countable dense set maps the pointwise function space
continuously and injectively to a first-countable Hausdorff space. This
allows us to prescribe the limit in the convergent diagonal theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous injection to a first-countable Hausdorff space lets us
prescribe the limit of a convergent diagonal. -/
theorem frechet_of_sequential_of_injection [T2Space Y] [Nontrivial Y]
    [SequentialSpace (PointwiseFunctionSpace X Y)]
    {U : ℕ → Set X} (hu : ∀ n, IsClopen (U n)) (hm : Antitone U)
    (hn : ¬IsOpen (⋂ n, U n))
    {Z : Type*} [TopologicalSpace Z] [FirstCountableTopology Z] [T2Space Z]
    {j : PointwiseFunctionSpace X Y → Z} (hj : Continuous j) (hi : Function.Injective j) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  constructor
  intro A
  refine closure_minimal subset_seqClosure (isSeqClosed_iff_isClosed.mp ?_)
  intro g f hg hf
  obtain ⟨O, ho, hO⟩ := (nhds_basis_opens (j f)).exists_antitone_subbasis
  have he (n : ℕ) : ∃ i ≥ n, j (g i) ∈ O n :=
    ((eventually_ge_atTop n).and (((hj.tendsto f).comp hf).eventually (hO.mem n))).exists
  choose i hi' hiO using he
  choose v hv ht using fun n ↦ hg (i n)
  have ht' (n : ℕ) : ∀ᶠ m in atTop, j (v n m) ∈ O n :=
    ((hj.tendsto _).comp (ht n)).eventually ((ho n).2.mem_nhds (hiO n))
  choose r hr using fun n ↦ eventually_atTop.mp (ht' n)
  let u (n m : ℕ) := v n (m + r n)
  have hrow (n : ℕ) : Tendsto (u n) atTop (𝓝 ((g ∘ i) n)) :=
    (ht n).comp (tendsto_add_atTop_nat (r n))
  have hlim : Tendsto (g ∘ i) atTop (𝓝 f) :=
    hf.comp (tendsto_atTop_mono hi' tendsto_id)
  obtain ⟨a, b, h, ha, hh⟩ := exists_convergent_diagonal hu hm hn hrow hlim
  have hjf : Tendsto (fun k ↦ j (u (a k) (b k))) atTop (𝓝 (j f)) := by
    intro V hV
    exact mem_map.mpr ((ha.eventually (hO.eventually_subset hV)).mono fun k hk ↦
      hk (hr (a k) (b k + r (a k)) (Nat.le_add_left _ _)))
  have eq : h = f := hi (tendsto_nhds_unique ((hj.tendsto h).comp hh) hjf)
  exact ⟨_, fun k ↦ hv (a k) (b k + r (a k)), eq ▸ hh⟩

/-- An uncountable separable totally separated space admits decreasing clopens
with a nonopen intersection. -/
theorem exists_clopen_nonopen_intersection [TotallySeparatedSpace X]
    [SeparableSpace X] [Uncountable X] :
    ∃ U : ℕ → Set X, (∀ n, IsClopen (U n)) ∧ Antitone U ∧ ¬IsOpen (⋂ n, U n) := by
  let d := denseSeq X
  have hd : ¬Function.Surjective d := fun h ↦ not_countable (Function.Surjective.countable h)
  unfold Function.Surjective at hd
  push Not at hd
  obtain ⟨p, hp⟩ := hd
  choose C hc hpc hdc using fun n ↦ exists_isClopen_of_totally_separated (hp n).symm
  let U (n : ℕ) := ⋂ i ∈ Finset.range (n + 1), C i
  have hu (n : ℕ) : IsClopen (U n) := isClopen_biInter_finset fun i _ ↦ hc i
  have hm : Antitone U := fun _ _ h _ hx ↦ mem_iInter₂.mpr fun i hi ↦
    mem_iInter₂.mp hx i (Finset.range_mono (Nat.add_le_add_right h 1) hi)
  refine ⟨U, hu, hm, fun ho ↦ ?_⟩
  have hpi : p ∈ ⋂ n, U n := mem_iInter.mpr fun _ ↦ mem_iInter₂.mpr fun i _ ↦ hpc i
  obtain ⟨n, hn⟩ := (denseRange_denseSeq X).exists_mem_open ho ⟨p, hpi⟩
  exact hdc n (mem_iInter₂.mp (mem_iInter.mp hn n) n (Finset.mem_range.mpr (Nat.lt_succ_self n)))

/-- On a separable totally separated domain, sequential pointwise convergence
into a first-countable Hausdorff space is Fréchet–Urysohn. -/
theorem frechet_of_sequential_of_separable (ht : TotallySeparatedSpace X)
    (hs : SeparableSpace X) (hc : FirstCountableTopology Y) (hy : T2Space Y)
    (h : SequentialSpace (PointwiseFunctionSpace X Y)) :
    FrechetUrysohnSpace (PointwiseFunctionSpace X Y) := by
  rcases subsingleton_or_nontrivial Y with hY | hY
  · have : Subsingleton (PointwiseFunctionSpace X Y) :=
      ⟨fun _ _ ↦ isEmbedding_toFun.injective (Subsingleton.elim _ _)⟩
    infer_instance
  by_cases hX : Countable X
  · exact isEmbedding_toFun.isInducing.frechetUrysohnSpace
  · have : Uncountable X := ⟨hX⟩
    obtain ⟨U, hu, hm, hn⟩ := exists_clopen_nonopen_intersection (X := X)
    let j (f : PointwiseFunctionSpace X Y) (n : ℕ) := f.toFun (denseSeq X n)
    have hj : Continuous j := continuous_pi fun n ↦ continuous_eval (denseSeq X n)
    refine frechet_of_sequential_of_injection hu hm hn hj fun f g he ↦ ?_
    exact isEmbedding_toFun.injective ((denseRange_denseSeq X).equalizer
      f.toContinuousMap.continuous g.toContinuousMap.continuous he)

end TopologyByExample.PointwiseFunctionSpace
