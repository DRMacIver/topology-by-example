/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.SparseTwin016`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AntiSequential
section _Consolidated_001

/-!
# Anticompactness and Alexandrov spaces

In an anticompact space, convergent sequences have finite range and compact neighbourhoods
are finite. Either sequentiality or weak local compactness therefore makes the space Alexandrov.
No separation assumption is needed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*}

/-- A filter containing a finite set is closed under arbitrary intersections. -/
private theorem sInter_mem_of_finite_mem {F : Filter X} {K : Set X} (hK : K.Finite)
    (hKF : K ∈ F) {S : Set (Set X)} (hS : ∀ U ∈ S, U ∈ F) : ⋂₀ S ∈ F := by
  have hf : (𝒫 K ∩ F.sets).Finite := hK.powerset.subset inter_subset_left
  have hm := (Filter.sInter_mem hf (f := F)).2 fun _ h ↦ h.2
  refine mem_of_superset hm fun x hx U hU ↦ ?_
  exact (hx (K ∩ U) ⟨inter_subset_left, inter_mem hKF (hS U hU)⟩).2

variable [TopologicalSpace X]

/-- An anticompact space cannot contain an injective convergent sequence. -/
theorem not_hasNontrivialConvergentSequence_of_anticompactSpace [AnticompactSpace X] :
    ¬HasNontrivialConvergentSequence X := by
  rintro ⟨u, x, hu, hx⟩
  exact infinite_range_of_injective hu
    ((AnticompactSpace.finite_of_isCompact _ hx.isCompact_insert_range).subset
      (subset_insert x _))

/-- Without injective convergent sequences, every convergent sequence has finite range. -/
private theorem finite_range_of_tendsto {u : ℕ → X} {x : X}
    (h : ¬HasNontrivialConvergentSequence X) (hu : Tendsto u atTop (𝓝 x)) :
    (range u).Finite := by
  by_contra hi
  have : Infinite (range u) := Set.infinite_coe_iff.mpr hi
  let e := Infinite.natEmbedding (range u)
  choose φ hφ using fun n ↦ (e n).property
  have hinj : Function.Injective (u ∘ φ) := by
    intro i j hij
    exact e.injective (Subtype.ext ((hφ i).symm.trans (hij.trans (hφ j))))
  have ht : Tendsto φ atTop atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact (Function.Injective.of_comp hinj).tendsto_cofinite
  exact h ⟨u ∘ φ, x, hinj, hu.comp ht⟩

/-- A sequential space without injective convergent sequences is Alexandrov. -/
theorem alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
    [SequentialSpace X] (h : ¬HasNontrivialConvergentSequence X) : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isClosed_compl_iff.mp (IsSeqClosed.isClosed fun u x hu hx hxs ↦ ?_)
    have hm : ⋂₀ S ∈ map u atTop :=
      sInter_mem_of_finite_mem (finite_range_of_tendsto h hx) range_mem_map
        fun U hU ↦ hx ((hS U hU).mem_nhds (hxs U hU))
    obtain ⟨n, hn⟩ := (eventually_mem_set.mpr (mem_map.mp hm)).exists
    exact hu n hn

/-- Sequential anticompact spaces are Alexandrov. -/
theorem alexandrovDiscrete_of_anticompactSpace_of_sequentialSpace
    [AnticompactSpace X] [SequentialSpace X] : AlexandrovDiscrete X :=
  alexandrovDiscrete_of_sequentialSpace_of_not_hasNontrivialConvergentSequence
    not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- Weak local compactness gives a finite neighbourhood at every point of an anticompact
space, so arbitrary intersections of open sets are open. -/
theorem alexandrovDiscrete_of_anticompactSpace_of_weaklyLocallyCompactSpace
    [AnticompactSpace X] [WeaklyLocallyCompactSpace X] : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
    exact sInter_mem_of_finite_mem (AnticompactSpace.finite_of_isCompact _ hK) hKx
      fun U hU ↦ (hS U hU).mem_nhds (hx U hU)

/-- A sequentially compact anticompact space is finite. -/
theorem finite_of_anticompactSpace_of_seqCompactSpace
    [AnticompactSpace X] [SeqCompactSpace X] : Finite X := by
  by_contra hi
  have : Infinite X := not_finite_iff_infinite.mp hi
  let e := Infinite.natEmbedding X
  obtain ⟨x, φ, hφ, hx⟩ := SeqCompactSpace.tendsto_subseq e
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace
    ⟨e ∘ φ, x, e.injective.comp hφ.injective, hx⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.PointClosureGDelta
section _Consolidated_002

/-!
# Spaces in which the closure of every point is a Gδ set

In a perfectly normal space every closed set is a Gδ set; in particular the closure of every point
is one. Without the T₁ axiom a singleton need not be closed, so the arguments that use
"points are Gδ" have to be run with point closures instead. This file does that for two classical
facts about sequences. No separation axiom below normality is assumed anywhere.

## Main statements

* `TopologyByExample.r0Space_of_isGδ_closure_singleton`: if the closure of every point is a Gδ
  set, then specialization is symmetric (the space is R₀).
* `TopologyByExample.RadialSpace.frechetUrysohnSpace_of_isGδ_closure_singleton`: a radial space in
  which the closure of every point is a Gδ set is Fréchet–Urysohn. This extends
  `TopologyByExample.RadialSpace.frechetUrysohn_of_isGδ`, which assumes that singletons are Gδ.
* `TopologyByExample.RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace`: a radial perfectly
  normal space is Fréchet–Urysohn, hence sequential.
* `IsCompact.exists_injective_tendsto_of_infinite`: in a normal space in which the closure of every
  point is a Gδ set, every infinite compact set `K` contains an injective sequence converging to a
  point of `K`.
* `TopologyByExample.hasNontrivialConvergentSequence_of_not_anticompactSpace`: a perfectly normal
  space with an infinite compact subset has a nontrivial convergent sequence.

## Tags

perfectly normal, radial, Fréchet–Urysohn, convergent sequence, anticompact

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- If the closure of every point is a Gδ set, then specialization is symmetric. Indeed, let `y`
lie in the closure of `x` and write `closure {y} = ⋂ n, U n` with `U n` open. Each `U n` is an open
set containing `y`, so it contains `x`; hence `x` lies in the closure of `y`. -/
theorem r0Space_of_isGδ_closure_singleton (hg : ∀ x : X, IsGδ (closure ({x} : Set X))) :
    R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨U, hUo, hUe⟩ := (hg y).eq_iInter_nat
  rw [specializes_iff_mem_closure, hUe, mem_iInter]
  exact fun n ↦ h.mem_open (hUo n) (mem_iInter.1 (hUe.subset (subset_closure rfl)) n)

/-- A radial space in which the closure of every point is a Gδ set is Fréchet–Urysohn.

Let `x ∈ closure A`. If `A` meets `closure {x}` in a point `a`, then the constant sequence `a`
converges to `x`, since the space is R₀. Otherwise write `closure {x} = ⋂ n, U n` with `U n` open
and take a well-ordered subset `S ⊆ A` converging to `x`: each `U n` contains a tail of `S`, and
no point of `S` lies in all the `U n`, so the tails give a cofinal sequence in `S`. -/
theorem RadialSpace.frechetUrysohnSpace_of_isGδ_closure_singleton [hr : RadialSpace X]
    (hg : ∀ x : X, IsGδ (closure ({x} : Set X))) : FrechetUrysohnSpace X := by
  have := r0Space_of_isGδ_closure_singleton hg
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases ha : ∃ a ∈ A, a ∈ closure ({x} : Set X)
  · obtain ⟨a, haA, hax⟩ := ha
    have h : a ⤳ x := (specializes_iff_mem_closure.2 hax).symm
    exact ⟨fun _ ↦ a, fun _ ↦ haA, tendsto_const_nhds.mono_right h⟩
  obtain ⟨S, _, _, _, hs, ht⟩ := hr.out A x hx
  obtain ⟨U, ho, he⟩ := (hg x).eq_iInter_nat
  have hxU : ∀ n, x ∈ U n := mem_iInter.mp (he.subset (subset_closure rfl))
  choose s h using fun n ↦ mem_atTop_sets.mp (tendsto_nhds.mp ht (U n) (ho n) (hxU n))
  let r (n : ℕ) := (Finset.range (n + 1)).sup' ⟨n, Finset.mem_range.mpr (Nat.lt_succ_self n)⟩ s
  have hr' : Tendsto r atTop atTop := by
    refine tendsto_atTop.mpr fun t ↦ ?_
    have hne : t.val ∉ ⋂ n, U n := by
      rw [← he]
      exact fun htx ↦ ha ⟨t.val, hs t.prop, htx⟩
    obtain ⟨n, hn⟩ := not_forall.mp (mt mem_iInter.mpr hne)
    have hlt : t < s n := lt_of_not_ge (fun hle ↦ hn (h n t hle))
    exact eventually_atTop.mpr ⟨n, fun m hm ↦ hlt.le.trans <|
      Finset.le_sup' s (Finset.mem_range.mpr (Nat.lt_succ_of_le hm))⟩
  exact ⟨fun n ↦ (r n).val, fun n ↦ hs (r n).prop, ht.comp hr'⟩

/-- A radial perfectly normal space is Fréchet–Urysohn (no T₁ assumption). -/
theorem RadialSpace.frechetUrysohnSpace_of_perfectlyNormalSpace [PerfectlyNormalSpace X]
    [RadialSpace X] : FrechetUrysohnSpace X :=
  RadialSpace.frechetUrysohnSpace_of_isGδ_closure_singleton fun _ ↦
    PerfectlyNormalSpace.closed_gdelta isClosed_closure

/-- In a normal space in which the closure of every point is a Gδ set, every infinite compact set
`K` contains an injective sequence converging to a point of `K`.

By compactness some `x ∈ K` has every neighbourhood meeting `K` in an infinite set. Write
`closure {x} = ⋂ n, U n` with `U n` open and use normality to choose open `V n` with
`closure {x} ⊆ V n` and `closure (V n) ⊆ U n`. The finite intersections `W n = V 0 ∩ ⋯ ∩ V n`
form a neighbourhood base of `x` relative to `K`: if `G` is an open neighbourhood of `x` then
`closure {x} ⊆ G` (the space is R₀), so the compact set `K \ G` is covered by the open sets
`(closure (V n))ᶜ` and finitely many of them suffice. Choosing a fresh point of `K ∩ W n` at each
step gives the sequence. -/
theorem _root_.IsCompact.exists_injective_tendsto_of_infinite [NormalSpace X]
    (hg : ∀ x : X, IsGδ (closure ({x} : Set X))) {K : Set X} (hK : IsCompact K)
    (hinf : K.Infinite) :
    ∃ (f : ℕ → X) (x : X), x ∈ K ∧ (∀ n, f n ∈ K) ∧ Injective f ∧ Tendsto f atTop (𝓝 x) := by
  classical
  have := r0Space_of_isGδ_closure_singleton hg
  -- A point of `K` all of whose neighbourhoods meet `K` in an infinite set.
  obtain ⟨x, hxK, hx⟩ : ∃ x ∈ K, ∀ U ∈ 𝓝 x, (K ∩ U).Infinite := by
    by_contra hcon
    have hcon' : ∀ y ∈ K, ∃ U ∈ 𝓝 y, (K ∩ U).Finite := fun y hy ↦ by
      by_contra h
      exact hcon ⟨y, hy, fun U hU hf ↦ h ⟨U, hU, hf⟩⟩
    choose! U hU hfin using hcon'
    obtain ⟨t, htK, hcover⟩ := hK.elim_nhds_subcover U hU
    refine hinf ((t.finite_toSet.biUnion fun y hy ↦ hfin y (htK y hy)).subset fun y hy ↦ ?_)
    obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.1 (hcover hy)
    exact mem_iUnion₂.2 ⟨z, Finset.mem_coe.2 hz, hy, hyz⟩
  -- Open sets `V n` around `closure {x}` whose closures cut out `closure {x}`.
  obtain ⟨U, hUo, hUe⟩ := (hg x).eq_iInter_nat
  choose V hVo hxV hVU using fun n ↦
    normal_exists_closure_subset isClosed_closure (hUo n) (hUe.subset.trans (iInter_subset U n))
  let W : ℕ → Set X := fun n ↦ ⋂ i ∈ Iic n, V i
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ (finite_Iic n).isOpen_biInter fun i _ ↦ hVo i
  have hxW : ∀ n, x ∈ W n := fun n ↦ mem_iInter₂.2 fun i _ ↦ hxV i (subset_closure rfl)
  have hWanti : ∀ {m n}, m ≤ n → W n ⊆ W m := fun hmn y hy ↦
    mem_iInter₂.2 fun i hi ↦ mem_iInter₂.1 hy i (le_trans hi hmn)
  have hWinf : ∀ n, (K ∩ W n).Infinite := fun n ↦ hx _ ((hWo n).mem_nhds (hxW n))
  -- The sets `K ∩ W n` are eventually inside every open neighbourhood of `x`.
  have hkey : ∀ G, IsOpen G → x ∈ G → ∃ n, K ∩ W n ⊆ G := by
    intro G hGo hxG
    have hcov : K \ G ⊆ ⋃ n, (closure (V n))ᶜ := by
      rintro y ⟨hyK, hyG⟩
      have hy : y ∉ closure ({x} : Set X) := fun hyx ↦
        hyG ((specializes_iff_mem_closure.2 hyx).symm.mem_open hGo hxG)
      rw [hUe] at hy
      obtain ⟨n, hn⟩ := not_forall.1 (mt mem_iInter.2 hy)
      exact mem_iUnion.2 ⟨n, fun hyV ↦ hn (hVU n hyV)⟩
    obtain ⟨t, ht⟩ := (hK.diff hGo).elim_finite_subcover _
      (fun n ↦ isClosed_closure.isOpen_compl) hcov
    obtain ⟨N, hN⟩ := t.exists_nat_subset_range
    refine ⟨N, fun y hy ↦ by_contra fun hyG ↦ ?_⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht ⟨hy.1, hyG⟩)
    exact hyi (subset_closure (mem_iInter₂.1 hy.2 i (Finset.mem_range.1 (hN hi)).le))
  -- Choose a fresh point of `K ∩ W n` at each step.
  have hfresh : ∀ (F : Finset X) (n : ℕ), ∃ y, y ∈ K ∩ W n ∧ y ∉ F := fun F n ↦
    ((hWinf n).sdiff F.finite_toSet).nonempty.imp fun y hy ↦
      ⟨hy.1, fun h ↦ hy.2 (Finset.mem_coe.2 h)⟩
  choose g hg₁ hg₂ using hfresh
  let F : ℕ → Finset X := fun n ↦ Nat.rec ∅ (fun k Fk ↦ insert (g Fk k) Fk) n
  let f : ℕ → X := fun n ↦ g (F n) n
  have hFsucc : ∀ n, F (n + 1) = insert (f n) (F n) := fun n ↦ rfl
  have hFmono : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hFsucc]
    exact Finset.subset_insert _ _
  have hfF : ∀ {m n}, m < n → f m ∈ F n := fun {m n} hmn ↦
    hFmono (Nat.succ_le_of_lt hmn) (by rw [hFsucc]; exact Finset.mem_insert_self _ _)
  refine ⟨f, x, hxK, fun n ↦ (hg₁ _ n).1, .of_lt_imp_ne fun m n hmn he ↦
    hg₂ (F n) n (show f n ∈ F n from he ▸ hfF hmn), tendsto_nhds.2 fun G hGo hxG ↦ ?_⟩
  obtain ⟨N, hN⟩ := hkey G hGo hxG
  exact mem_atTop_sets.2 ⟨N, fun n hn ↦ hN ⟨(hg₁ _ n).1, hWanti hn (hg₁ _ n).2⟩⟩

/-- A perfectly normal space with an infinite compact subset has a nontrivial convergent
sequence (no T₁ assumption). -/
theorem hasNontrivialConvergentSequence_of_not_anticompactSpace [PerfectlyNormalSpace X]
    (h : ¬AnticompactSpace X) : HasNontrivialConvergentSequence X := by
  obtain ⟨K, hK, hKinf⟩ : ∃ K : Set X, IsCompact K ∧ K.Infinite := by
    by_contra hcon
    exact h ⟨fun s hs ↦ by_contra fun hfin ↦ hcon ⟨s, hs, hfin⟩⟩
  obtain ⟨f, x, -, -, hf, hfx⟩ := hK.exists_injective_tendsto_of_infinite
    (fun _ ↦ PerfectlyNormalSpace.closed_gdelta isClosed_closure) hKinf
  exact ⟨⟨f, x, hf, hfx⟩⟩

end TopologyByExample

end
end _Consolidated_002
