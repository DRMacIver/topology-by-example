/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.PSpaces
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Theorems.TinyBundle015`

Antichain bundle of 4 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.OnePointCompactlyGenerated
section _Consolidated_001

/-!
# Compact generation and ω-boundedness at the point at infinity

Compact generation ensures that the one-point compactification of a KC space is KC.
For an ω-bounded space, every countable subset of the old space stays away from
infinity. This both preserves sequential discreteness and obstructs countable
tightness if the old space is noncompact.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact generation allows one to test closedness on the compact subsets of the old space. -/
theorem kcSpace_onePoint_of_compactlyGeneratedSpace [CompactlyGeneratedSpace X] [KCSpace X] :
    KCSpace (OnePoint X) where
  isClosed_of_isCompact K hK := by
    by_cases h : ∞ ∈ K
    · apply (isClosed_iff_of_mem h).mpr
      apply CompactlyGeneratedSpace.isClosed
      intro C hC
      have hc : IsClosed (((↑) : X → OnePoint X) '' C) :=
        isClosed_image_coe.mpr ⟨KCSpace.isClosed_of_isCompact _ hC, hC⟩
      have ht := isOpenEmbedding_coe.isInducing.isCompact_preimage'
        (hK.inter_right hc) (inter_subset_right.trans (image_subset_range _ _))
      rw [preimage_inter, preimage_image_eq _ coe_injective] at ht
      exact KCSpace.isClosed_of_isCompact _ ht
    · have ht := isOpenEmbedding_coe.isInducing.isCompact_preimage' hK
        (show K ⊆ range ((↑) : X → OnePoint X) from fun z hz ↦ by
          induction z using OnePoint.rec with
          | infty => exact (h hz).elim
          | coe x => exact mem_range_self x)
      exact (isClosed_iff_of_notMem h).mpr ⟨KCSpace.isClosed_of_isCompact _ ht, ht⟩

variable (hb : ∀ s : Set X, s.Countable → IsCompact (closure s))

include hb in
/-- A countable subset of an ω-bounded space cannot accumulate at infinity. -/
theorem infty_notMem_closure_of_omegaBounded {s : Set (OnePoint X)}
    (hs : s.Countable) (h : ∞ ∉ s) : ∞ ∉ closure s := by
  let C : Set X := ((↑) : X → OnePoint X) ⁻¹' s
  have hc : IsClosed (((↑) : X → OnePoint X) '' closure C) :=
    isClosed_image_coe.mpr ⟨isClosed_closure, hb C (hs.preimage coe_injective)⟩
  refine fun hx ↦ infty_notMem_image_coe (closure_minimal ?_ hc hx)
  intro z hz
  induction z using OnePoint.rec with
  | infty => exact (h hz).elim
  | coe x => exact mem_image_of_mem _ (subset_closure (show x ∈ C from hz))

include hb in
/-- The one-point compactification of a noncompact ω-bounded space fails countable
tightness at infinity. -/
theorem not_countablyTightSpace_onePoint_of_omegaBounded (hn : ¬CompactSpace X) :
    ¬CountablyTightSpace (OnePoint X) := by
  have : NoncompactSpace X := not_compactSpace_iff.mp hn
  intro ht
  obtain ⟨s, hs, hc, hcl⟩ := ht.out _ _ (denseRange_coe (∞ : OnePoint X))
  exact infty_notMem_closure_of_omegaBounded hb hc (fun hi ↦ infty_notMem_range_coe (hs hi)) hcl

/-- Sequential discreteness persists at infinity if each sequence in the old space
visits a closed compact subset infinitely often. -/
theorem sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact
    [SequentiallyDiscreteSpace X]
    (h : ∀ v : ℕ → X, ∃ K : Set X, IsClosed K ∧ IsCompact K ∧ ∃ᶠ n in atTop, v n ∈ K) :
    SequentiallyDiscreteSpace (OnePoint X) where
  eventually_eq_of_tendsto u z hu := by
    induction z using OnePoint.rec with
    | infty =>
      by_contra hn
      obtain ⟨φ, hφ, hne⟩ := extraction_of_frequently_atTop (not_eventually.mp hn)
      choose v hv using fun n ↦ show u (φ n) ∈ range ((↑) : X → OnePoint X) from
        not_not.mp (fun ha ↦ hne n (notMem_range_coe_iff.mp ha))
      obtain ⟨K, hcl, hc, hf⟩ := h v
      have ho := isOpen_compl_image_coe.mpr ⟨hcl, hc⟩
      obtain ⟨n, hnv, hnot⟩ := (hf.and_eventually
        ((hu.comp hφ.tendsto_atTop).eventually (ho.eventually_mem infty_notMem_image_coe))).exists
      exact hnot ⟨v n, hnv, hv n⟩
    | coe x =>
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (hu.eventually (isOpen_range_coe.eventually_mem (mem_range_self x)))
      choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
      have ht : Tendsto v atTop (𝓝 x) :=
        isOpenEmbedding_coe.isEmbedding.tendsto_nhds_iff.mpr
          ((hu.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hv n).symm)
      obtain ⟨M, hM⟩ := eventually_atTop.mp
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v x ht)
      refine eventually_atTop.mpr ⟨M + N, fun n hn ↦ ?_⟩
      have he := hv (n - N)
      rw [hM _ (by omega), Nat.sub_add_cancel (by omega)] at he
      exact he.symm

include hb in
/-- One-point compactification preserves sequential discreteness for ω-bounded spaces. -/
theorem sequentiallyDiscreteSpace_onePoint_of_omegaBounded [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (OnePoint X) :=
  sequentiallyDiscreteSpace_onePoint_of_frequently_mem_compact fun v ↦
    ⟨closure (range v), isClosed_closure, hb _ (countable_range v),
      (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n)).frequently⟩

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.WeakConvergence
section _Consolidated_002

/-!
# Weak separation by convergent sequences

In a sequential space with unique sequential limits, every countable compact set is
closed. Intersecting a compact set with a convergent sequence and its limit then detects
whether the compact set contains that limit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A sequence eventually equal to each of its limits can have only one limit. -/
theorem uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace
    [SequentiallyDiscreteSpace X] : UniqueSequentialLimitsSpace X where
  eq_of_tendsto {u x y} hx hy := by
    obtain ⟨_, hnx, hny⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x hx).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u y hy)).exists
    exact hnx.symm.trans hny

variable [SequentialSpace X] [UniqueSequentialLimitsSpace X]

/-- Sequential compactness implies closedness in a sequential space with unique limits. -/
theorem isClosed_of_isSeqCompact_of_uniqueSequentialLimitsSpace {K : Set X}
    (hK : IsSeqCompact K) : IsClosed K := by
  refine IsSeqClosed.isClosed fun u x hu hx ↦ ?_
  obtain ⟨y, hy, φ, hφ, hlim⟩ := hK hu
  exact UniqueSequentialLimitsSpace.eq_of_tendsto hlim (hx.comp hφ.tendsto_atTop) ▸ hy

private theorem isClosed_of_countable_compact {K : Set X} (hK : K.Countable)
    (hc : IsCompact K) : IsClosed K := by
  have : Countable K := countable_coe_iff.2 hK
  have : CompactSpace K := isCompact_iff_compactSpace.1 hc
  exact isClosed_of_isSeqCompact_of_uniqueSequentialLimitsSpace
    (isSeqCompact_iff_seqCompactSpace.2 seqCompactSpace_of_compactSpace_of_countable)

/-- In a sequential space with unique sequential limits every compact set is closed. -/
theorem kcSpace_of_sequentialSpace_uniqueSequentialLimitsSpace : KCSpace X where
  isClosed_of_isCompact K hK := by
    refine IsSeqClosed.isClosed fun u x hu hx ↦ ?_
    have hcount := (countable_range u).insert x
    have hclosed := isClosed_of_countable_compact hcount hx.isCompact_insert_range
    have hinter := isClosed_of_countable_compact (hcount.mono inter_subset_right)
      (hK.inter_right hclosed)
    exact (hinter.mem_of_tendsto hx (.of_forall fun n ↦
      ⟨hu n, mem_insert_of_mem _ (mem_range_self n)⟩)).1

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountablyCompactSeqCompact
section _Consolidated_003

/-!
# Sequential compactness of countably compact P-spaces and radial spaces

This module proves two separation-free sequential compactness theorems:

* `TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_pSpace`:
  every countably compact P-space is sequentially compact.
* `TopologyByExample.seqCompactSpace_of_countablyCompactSpace_of_radialSpace`:
  every countably compact radial space is sequentially compact.

No separation axioms are assumed.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countably compact space, every sequence `x : ℕ → X` has a point `y` lying in the closure
of every tail `x '' Set.Ici n`. -/
private theorem exists_mem_closure_tail_of_countablyCompactSpace
    [CountablyCompactSpace X] (x : ℕ → X) :
    ∃ y : X, ∀ n : ℕ, y ∈ closure (x '' Set.Ici n) := by
  by_contra h
  push Not at h
  have hcov : (Set.univ : Set X) ⊆ ⋃ n : ℕ, (closure (x '' Set.Ici n))ᶜ := by
    intro y _
    obtain ⟨n, hn⟩ := h y
    exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨s, hsfin, hs⟩ := isCountablyCompact_iff_countable_open_cover'.mp
    (CountablyCompactSpace.isCountablyCompact_univ (E := X))
    (fun n ↦ (closure (x '' Set.Ici n))ᶜ)
    (fun _ ↦ isClosed_closure.isOpen_compl) hcov
  let M : ℕ := hsfin.toFinset.sup id
  have hmem := hs (mem_univ (x M))
  obtain ⟨n, hns, hxn⟩ := mem_iUnion₂.mp hmem
  have hnM : n ≤ M := Finset.le_sup (f := id) (hsfin.mem_toFinset.mpr hns)
  exact hxn (subset_closure ⟨M, hnM, rfl⟩)

/-- Every countably compact P-space is sequentially compact (with no separation assumptions). -/
theorem seqCompactSpace_of_countablyCompactSpace_of_pSpace
    [CountablyCompactSpace X] [PSpace X] : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := exists_mem_closure_tail_of_countablyCompactSpace x
  let S : Set ℕ := {n : ℕ | ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ x n ∉ U}
  have hpick : ∀ n : S, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ x n.val ∉ U := fun n ↦ n.property
  choose U hUo hyU hxU using hpick
  let W : Set X := ⋂ n : S, U n
  have hWGδ : IsGδ W := by
    refine ⟨Set.range U, ?_, countable_range U, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact hUo n
    · ext z; simp [W]
  have hWo : IsOpen W := PSpace.isOpen_of_isGδ W hWGδ
  have hyW : y ∈ W := mem_iInter.mpr hyU
  have hstep : ∀ k : ℕ, ∃ m : ℕ, k ≤ m ∧ x m ∈ W := fun k ↦ by
    obtain ⟨_, hmW, m, hkm, rfl⟩ := mem_closure_iff.mp (hy k) W hWo hyW
    exact ⟨m, hkm, hmW⟩
  let φ : ℕ → ℕ := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (prev + 1)).choose
  have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
    have hge : φ k + 1 ≤ (hstep (φ k + 1)).choose := (hstep (φ k + 1)).choose_spec.1
    exact Nat.lt_of_succ_le hge
  have hφ_mem : ∀ k : ℕ, x (φ k) ∈ W := fun k ↦ by
    cases k with
    | zero => exact (hstep 0).choose_spec.2
    | succ k => exact (hstep (φ k + 1)).choose_spec.2
  refine ⟨y, trivial, φ, hφ_mono, ?_⟩
  rw [tendsto_nhds]
  intro V hVo hyV
  refine Filter.Eventually.of_forall fun k ↦ ?_
  by_contra hnotV
  have hkS : φ k ∈ S := ⟨V, hVo, hyV, hnotV⟩
  have hmemU : x (φ k) ∈ U ⟨φ k, hkS⟩ := mem_iInter.mp (hφ_mem k) ⟨φ k, hkS⟩
  exact hxU ⟨φ k, hkS⟩ hmemU

/-- Every countably compact radial space is sequentially compact (no separation assumptions). -/
theorem seqCompactSpace_of_countablyCompactSpace_of_radialSpace
    [CountablyCompactSpace X] [hRad : RadialSpace X] : SeqCompactSpace X := by
  refine ⟨fun x _ ↦ ?_⟩
  obtain ⟨y, hy⟩ := exists_mem_closure_tail_of_countablyCompactSpace x
  by_cases hall : ∀ k : ℕ, ∃ m ≥ k, ∀ U : Set X, IsOpen U → y ∈ U → x m ∈ U
  · let φ : ℕ → ℕ := Nat.rec (hall 0).choose fun _ prev ↦ (hall (prev + 1)).choose
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦ by
      exact Nat.lt_of_succ_le (hall (φ k + 1)).choose_spec.1
    have hφ_all : ∀ k : ℕ, ∀ U : Set X, IsOpen U → y ∈ U → x (φ k) ∈ U := fun k ↦ by
      cases k with
      | zero => exact (hall 0).choose_spec.2
      | succ k => exact (hall (φ k + 1)).choose_spec.2
    refine ⟨y, trivial, φ, hφ_mono, ?_⟩
    rw [tendsto_nhds]
    intro V hVo hyV
    exact Filter.Eventually.of_forall fun k ↦ hφ_all k V hVo hyV
  · push Not at hall
    obtain ⟨k₀, hk₀⟩ := hall
    obtain ⟨S, hSne, hLin, hWF, hSsub, hStend⟩ := hRad.out (x '' Set.Ici k₀) y (hy k₀)
    let : Nonempty S := hSne
    let : LinearOrder S := hLin
    let : WellFoundedLT S := hWF
    -- `S` cannot have a top element, because a top element would belong to every open
    -- neighborhood of `y`, contradicting `hk₀`.
    have hno_top : ∀ s : S, ∃ t : S, s < t := by
      intro s
      by_contra hmax
      push Not at hmax
      obtain ⟨m, hmk, hxm⟩ := hSsub s.property
      obtain ⟨U, hUo, hyU, hxmU⟩ := hk₀ m hmk
      have hev : ∀ᶠ t : S in atTop, (t : X) ∈ U := hStend (hUo.mem_nhds hyU)
      obtain ⟨s₀, hs₀⟩ := Filter.eventually_atTop.mp hev
      have hsU : (s : X) ∈ U := hs₀ s (hmax s₀)
      exact hxmU (hxm ▸ hsU)
    -- `S` is countable since `S ⊆ x '' Set.Ici k₀`.
    have hScount : Countable S := ((Set.countable_range x).mono
      (hSsub.trans (image_subset_range x (Set.Ici k₀)))).to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat S
    -- Build a strictly increasing cofinal sequence `s : ℕ → S`.
    have hstep : ∀ (a b : S), ∃ t : S, max a b < t := fun a b ↦ hno_top (max a b)
    let s : ℕ → S := Nat.rec (e 0) fun n prev ↦ (hstep prev (e (n + 1))).choose
    have hs_mono : StrictMono s := strictMono_nat_of_lt_succ fun n ↦
      lt_of_le_of_lt (le_max_left _ _) (hstep (s n) (e (n + 1))).choose_spec
    have hs_cof : ∀ a : S, ∃ n : ℕ, a ≤ s n := fun a ↦ by
      obtain ⟨n, rfl⟩ := he a
      cases n with
      | zero => exact ⟨0, le_rfl⟩
      | succ n =>
        exact ⟨n + 1, (le_max_right (s n) (e (n + 1))).trans
          (hstep (s n) (e (n + 1))).choose_spec.le⟩
    have hs_tend : Tendsto (fun n ↦ (s n).val) atTop (𝓝 y) := by
      refine hStend.comp ?_
      rw [tendsto_atTop_atTop]
      intro a
      obtain ⟨n, hn⟩ := hs_cof a
      exact ⟨n, fun m hm ↦ hn.trans (hs_mono.monotone hm)⟩
    -- Pick indices `idx n ≥ k₀` with `x (idx n) = (s n).val`.
    have hidx_ex : ∀ n : ℕ, ∃ m : ℕ, k₀ ≤ m ∧ x m = (s n).val :=
      fun n ↦ hSsub (s n).property
    choose idx _ hidx_eq using hidx_ex
    have hidx_inj : Function.Injective idx := fun n₁ n₂ heq ↦ by
      have : (s n₁).val = (s n₂).val := by rw [← hidx_eq n₁, ← hidx_eq n₂, heq]
      exact hs_mono.injective (Subtype.ext this)
    -- Extract a strictly increasing `ψ : ℕ → ℕ` such that `idx ∘ ψ` is strictly increasing.
    have hnext : ∀ n : ℕ, ∃ m : ℕ, n < m ∧ idx n < idx m := fun n ↦ by
      have hfin : ({m : ℕ | m ≤ n ∨ idx m ≤ idx n}).Finite :=
        (Set.finite_le_nat n).union ((Set.finite_le_nat (idx n)).preimage hidx_inj.injOn)
      obtain ⟨m, hm⟩ := (Set.infinite_univ.sdiff hfin).nonempty
      have hm' : ¬(m ≤ n ∨ idx m ≤ idx n) := hm.2
      push Not at hm'
      exact ⟨m, hm'.1, hm'.2⟩
    let ψ : ℕ → ℕ := Nat.rec 0 fun _ prev ↦ (hnext prev).choose
    have hψ_mono : StrictMono ψ := strictMono_nat_of_lt_succ fun n ↦ (hnext (ψ n)).choose_spec.1
    have hidxψ_mono : StrictMono (idx ∘ ψ) :=
      strictMono_nat_of_lt_succ fun n ↦ (hnext (ψ n)).choose_spec.2
    refine ⟨y, trivial, idx ∘ ψ, hidxψ_mono, ?_⟩
    have hcomp : x ∘ (idx ∘ ψ) = fun n ↦ (s (ψ n)).val := funext fun n ↦ hidx_eq (ψ n)
    rw [hcomp]
    exact hs_tend.comp hψ_mono.tendsto_atTop

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PSpaceAnticompact
section _Consolidated_004

/-!
# P-spaces without nontrivial convergent sequences are anticompact

We prove that every P-space without nontrivial convergent sequences is anticompact (every compact
subset is finite), and hence both coherent and well-filtered.

The argument requires no separation axiom: if `K` is an infinite compact set and `y : ℕ → K` is an
injective sequence, then each tail union `C n = ⋃ k ≥ n, closure {y k}` is closed because countable
unions of closed sets are closed in a P-space; any point `z ∈ ⋂ n, C n` lies in `closure {y (k j)}`
for a strictly increasing subsequence `k`, giving an injective sequence converging to `z`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every P-space without nontrivial convergent sequences is anticompact: every compact subset is
finite. -/
theorem anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence
    [PSpace X] (hno : ¬ HasNontrivialConvergentSequence X) : AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have : Infinite K := Set.infinite_coe_iff.2 hinf
  let y : ℕ ↪ K := Infinite.natEmbedding K
  have hy_inj : Function.Injective y := y.injective
  let C : ℕ → Set X := fun n ↦ ⋃ k : {k : ℕ // n ≤ k}, closure ({(y k.val).val} : Set X)
  have hC_closed : ∀ n, IsClosed (C n) := fun n ↦ by
    rw [← isOpen_compl_iff]
    have heq : (C n)ᶜ = ⋂ k : {k : ℕ // n ≤ k}, (closure ({(y k.val).val} : Set X))ᶜ := by
      ext z; simp [C]
    rw [heq]
    exact PSpace.isOpen_iInter _ fun _ ↦ isClosed_closure.isOpen_compl
  have hC_anti : ∀ {m n : ℕ}, m ≤ n → C n ⊆ C m := by
    intro m n hmn z hz
    obtain ⟨⟨k, hk⟩, hzk⟩ := mem_iUnion.1 hz
    exact mem_iUnion.2 ⟨⟨k, hmn.trans hk⟩, hzk⟩
  have hInter_empty : (⋂ n : ℕ, C n) = ∅ := by
    ext z
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hz
    have hstep : ∀ n : ℕ, ∃ k : ℕ, n ≤ k ∧ z ∈ closure ({(y k).val} : Set X) := fun n ↦ by
      obtain ⟨⟨k, hk⟩, hzk⟩ := mem_iUnion.1 (hz n)
      exact ⟨k, hk, hzk⟩
    let k : ℕ → ℕ := Nat.rec (hstep 0).choose fun _ prev ↦ (hstep (prev + 1)).choose
    have hk_strict : StrictMono k := strictMono_nat_of_lt_succ fun j ↦
      Nat.lt_of_succ_le (hstep (k j + 1)).choose_spec.1
    have hk_mem : ∀ j : ℕ, z ∈ closure ({(y (k j)).val} : Set X) := by
      intro j
      cases j with
      | zero => exact (hstep 0).choose_spec.2
      | succ j => exact (hstep (k j + 1)).choose_spec.2
    apply hno
    refine ⟨fun j ↦ (y (k j)).val, z, ?_, ?_⟩
    · intro i j hij
      exact hk_strict.injective (hy_inj (Subtype.ext hij))
    · rw [tendsto_nhds]
      intro U hUo hzU
      refine Eventually.of_forall fun j ↦ ?_
      obtain ⟨w, hwU, hw_eq⟩ := mem_closure_iff.1 (hk_mem j) U hUo hzU
      rwa [mem_singleton_iff.1 hw_eq] at hwU
  have hcov : K ⊆ ⋃ n : ℕ, (C n)ᶜ := by
    intro z _
    by_contra hnot
    have hz : z ∈ ⋂ n : ℕ, C n := mem_iInter.2 fun n ↦ by
      by_contra hnc
      exact hnot (mem_iUnion.2 ⟨n, hnc⟩)
    rw [hInter_empty] at hz
    exact hz
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n ↦ (C n)ᶜ)
    (fun n ↦ (hC_closed n).isOpen_compl) hcov
  let N : ℕ := t.sup id + 1
  have hyN_mem : (y N).val ∈ ⋃ n ∈ t, (C n)ᶜ := ht (y N).property
  obtain ⟨n, hnt, hyN_not⟩ := mem_iUnion₂.1 hyN_mem
  have hn_le : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  apply hyN_not
  exact hC_anti hn_le (mem_iUnion.2 ⟨⟨N, le_rfl⟩, subset_closure rfl⟩)

/-- Every anticompact space is coherent (the intersection of two finite sets is finite). -/
theorem coherentSpace_of_anticompactSpace [AnticompactSpace X] : CoherentSpace X where
  isCompact_inter K₁ K₂ hK₁ _ _ _ :=
    ((AnticompactSpace.finite_of_isCompact K₁ hK₁).inter_of_left K₂).isCompact

/-- Every anticompact space is well-filtered: a filtered family of finite sets has a minimum
element. -/
theorem wellFilteredSpace_of_anticompactSpace [AnticompactSpace X] : WellFilteredSpace X where
  exists_subset_of_sInter_subset 𝒦 h𝒦ne h𝒦dir h𝒦comp U _ hsub := by
    obtain ⟨K₀, hK₀⟩ := h𝒦ne
    have hK₀fin : K₀.Finite := AnticompactSpace.finite_of_isCompact K₀ (h𝒦comp K₀ hK₀).1
    have hrem : (K₀ \ U).Finite := hK₀fin.sdiff
    have hchoose : ∀ x : ↑(K₀ \ U), ∃ K ∈ 𝒦, x.val ∉ K := fun x ↦ by
      by_contra h
      push Not at h
      exact x.property.2 (hsub (mem_sInter.2 h))
    choose g hg𝒦 hgx using hchoose
    let : Fintype ↑(K₀ \ U) := hrem.fintype
    -- Find a lower bound `K ∈ 𝒦` below `K₀` and all `g x` for `x : K₀ \ U`.
    have hfin_bound : ∀ s : Finset ↑(K₀ \ U), ∃ K ∈ 𝒦, K ⊆ K₀ ∧ ∀ x ∈ s, K ⊆ g x := by
      intro s
      induction s using Finset.cons_induction with
      | empty => exact ⟨K₀, hK₀, Subset.rfl, fun _ h ↦ (Finset.notMem_empty _ h).elim⟩
      | cons a s ha ih =>
        obtain ⟨K₁, hK₁𝒦, hK₁sub, hK₁s⟩ := ih
        obtain ⟨K₂, hK₂𝒦, hK₂K₁, hK₂ga⟩ := h𝒦dir K₁ hK₁𝒦 (g a) (hg𝒦 a)
        refine ⟨K₂, hK₂𝒦, hK₂K₁.trans hK₁sub, fun x hx ↦ ?_⟩
        rcases Finset.mem_cons.1 hx with rfl | hxs
        · exact hK₂ga
        · exact hK₂K₁.trans (hK₁s x hxs)
    obtain ⟨K, hK𝒦, hKK₀, hKg⟩ := hfin_bound Finset.univ
    refine ⟨K, hK𝒦, fun x hxK ↦ ?_⟩
    by_contra hxU
    have hxmem : x ∈ K₀ \ U := ⟨hKK₀ hxK, hxU⟩
    exact hgx ⟨x, hxmem⟩ (hKg ⟨x, hxmem⟩ (Finset.mem_univ _) hxK)

end TopologyByExample
end

end _Consolidated_004
