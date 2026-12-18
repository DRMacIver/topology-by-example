/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver
-/

import TopologyByExample.OpenProblems.CompactProfiles
import TopologyByExample.OpenProblems.DomainProfiles
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Spaces.SparseTwin039
import TopologyByExample.Theorems.BiconnectedObstructions
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CpOmegaOneIsolatedTopRealcompact

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.NonModuleProfiles`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyProfilesBiconnectedCompact.lean
section _Consolidated_001

/-!
# Limit-point-compact biconnected spaces are countably compact (`TBE-OP-8666`, `8947`, `9184`)

This module proves in ZFC that every limit-point-compact biconnected space is countably compact
(and hence countably paracompact and countably metacompact):

Suppose `X` is biconnected, limit-point compact (`∀ s, s.Infinite → ∃ x, AccPt x (𝓟 s)`), and not
countably compact. From a countable open cover `(V n)_{n : ℕ}` with no finite subcover, pass to an
increasing open cover `U n = ⋃ k ≤ n, V k` and recursively extract points
`x k ∈ U (m (k + 1)) \ U (m k)`. For any `k`, applying limit-point compactness to the tail
`{x j | j ≥ k}` yields an accumulation point `y` lying in some `U (m r)`; since `U (m r)` meets
the tail only in the finite set `{x j | k ≤ j < r}`, there exists `j ≥ k` with `y ≠ x j` and
`y ∈ closure {x j}`.

Applying this first at `k = 0` yields a non-singleton connected pair `{x j₀, y₀} ⊆ U (m r₀)`, and
applying it again at `k = r₀` yields a second non-singleton connected pair `{x j₁, y₁}` with
`x j₁ ∉ U (m r₀)` and `y₁ ∈ closure {x j₁} \ U (m r₀)` (since `U (m r₀)` is open and misses
`x j₁`). Thus `{x j₀, y₀}` and `{x j₁, y₁}` are disjoint non-singleton connected subsets of `X`,
contradicting `BiconnectedSpace.subsingleton_or_subsingleton`.

This disproves:
- `TBE-OP-8666`: biconnected, limit-point compact, not countably compact.
- `TBE-OP-8947`: biconnected, limit-point compact, not countably metacompact.
- `TBE-OP-9184`: biconnected, limit-point compact, not countably paracompact.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesBiconnectedCompact

/-- Every limit-point-compact biconnected space is countably compact. -/
private theorem countablyCompactSpace_of_biconnected_of_limitPointCompact {X : Type*}
    [TopologicalSpace X] [BiconnectedSpace X]
    (hlpc : ∀ s : Set X, s.Infinite → ∃ x : X, AccPt x (𝓟 s)) :
    CountablyCompactSpace X := by
  classical
  rw [← isCountablyCompact_univ_iff]
  by_contra hnc
  rw [isCountablyCompact_iff_countable_open_cover] at hnc
  push Not at hnc
  obtain ⟨U, hUo, hUcov, hnofin⟩ := hnc
  let W : ℕ → Set X := fun n ↦ ⋃ k ≤ n, U k
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hUo k
  have hWmono : Monotone W := fun a b hab x hx ↦ by
    obtain ⟨k, hka, hxk⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨k, le_trans hka hab, hxk⟩
  have hWcov : ∀ x : X, ∃ n, x ∈ W n := fun x ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hUcov (mem_univ x))
    exact ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hn⟩⟩
  have hWne : ∀ n, ∃ x : X, x ∉ W n := fun n ↦ by
    by_contra hall
    push Not at hall
    refine hnofin (Finset.range (n + 1)) fun x _ ↦ ?_
    obtain ⟨k, hkn, hxk⟩ := mem_iUnion₂.mp (hall x)
    exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), hxk⟩
  -- Recursively choose indices `idx k` and points `pts k` with `pts k ∉ W (idx k)` and
  -- `pts k ∈ W (idx (k + 1))`.
  let step : ℕ → ℕ × X := Nat.rec
    (0, (hWne 0).choose)
    (fun _ prev ↦
      let n' := max (prev.1 + 1) (hWcov prev.2).choose
      (n', (hWne n').choose))
  let idx : ℕ → ℕ := fun k ↦ (step k).1
  let pts : ℕ → X := fun k ↦ (step k).2
  have hidx_strict : StrictMono idx := strictMono_nat_of_lt_succ fun k ↦ by
    change (step k).1 < max ((step k).1 + 1) (hWcov (step k).2).choose
    exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hpts_out : ∀ k, pts k ∉ W (idx k) := fun k ↦ by
    cases k with
    | zero => exact (hWne 0).choose_spec
    | succ m => exact (hWne (max ((step m).1 + 1) (hWcov (step m).2).choose)).choose_spec
  have hpts_in : ∀ k, pts k ∈ W (idx (k + 1)) := fun k ↦ by
    have hmem : pts k ∈ W (hWcov (step k).2).choose := (hWcov (step k).2).choose_spec
    exact hWmono (le_max_right _ _) hmem
  have hpts_inj : Function.Injective pts := fun a b hab ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle : idx (a + 1) ≤ idx b := hidx_strict.monotone (Nat.succ_le_of_lt hlt)
      exact hpts_out b (hab ▸ hWmono hle (hpts_in a))
    · have hle : idx (b + 1) ≤ idx a := hidx_strict.monotone (Nat.succ_le_of_lt hgt)
      exact hpts_out a (hab.symm ▸ hWmono hle (hpts_in b))
  -- From any tail `{pts j | j ≥ k}`, extract a non-singleton pair `{pts j, y}` with
  -- `j ≥ k`, `y ≠ pts j`, `y ∈ closure {pts j}`, and `y ∉ W (idx k)`.
  have hpair : ∀ k : ℕ, ∃ j ≥ k, ∃ y : X,
      y ≠ pts j ∧ y ∈ closure ({pts j} : Set X) ∧ y ∉ W (idx k) := by
    intro k
    let T : Set X := pts '' Ici k
    have hTinf : T.Infinite := (Ici_infinite k).image hpts_inj.injOn
    obtain ⟨y, hyAcc⟩ := hlpc T hTinf
    obtain ⟨m, hym⟩ := hWcov y
    obtain ⟨r, hr⟩ : ∃ r : ℕ, m ≤ idx r := ⟨m, hidx_strict.id_le m⟩
    have hyWr : y ∈ W (idx r) := hWmono hr hym
    -- Show `y` lies in the closure of the finite set `F = (pts '' Ico k r) \ {y}`.
    let F : Set X := (pts '' Ico k r) \ {y}
    have hFfin : F.Finite := ((finite_Ico k r).image pts).sdiff
    have hyF : y ∈ closure F := by
      rw [mem_closure_iff]
      intro O hOo hyO
      have hOW : IsOpen (O ∩ W (idx r)) := hOo.inter (hWo (idx r))
      have hyOW : y ∈ O ∩ W (idx r) := ⟨hyO, hyWr⟩
      rw [accPt_principal_iff_clusterPt, clusterPt_principal_iff] at hyAcc
      obtain ⟨z, ⟨hzO, hzWr⟩, hzT, hzy⟩ := hyAcc (O ∩ W (idx r)) (hOW.mem_nhds hyOW)
      obtain ⟨j, hjk, rfl⟩ := hzT
      have hjr : j < r := by
        by_contra hge
        push Not at hge
        exact hpts_out j (hWmono (hidx_strict.monotone hge) hzWr)
      exact ⟨pts j, hzO, ⟨j, ⟨hjk, hjr⟩, rfl⟩, hzy⟩
    have hcl_eq : closure F = ⋃ z ∈ F, closure ({z} : Set X) := by
      have hFeq : F = ⋃ z ∈ F, ({z} : Set X) := by ext w; simp only [biUnion_of_singleton]
      conv_lhs => rw [hFeq]
      exact hFfin.closure_biUnion (fun z ↦ ({z} : Set X))
    rw [hcl_eq] at hyF
    obtain ⟨z, hzF, hyz⟩ := mem_iUnion₂.mp hyF
    obtain ⟨⟨j, ⟨hjk, _⟩, rfl⟩, hne⟩ := hzF
    have hy_out : y ∉ W (idx k) := by
      intro hyWk
      obtain ⟨w, hwW, hwEq⟩ := mem_closure_iff.mp hyz (W (idx k)) (hWo (idx k)) hyWk
      rw [mem_singleton_iff.mp hwEq] at hwW
      exact hpts_out j (hWmono (hidx_strict.monotone hjk) hwW)
    exact ⟨j, hjk, y, Ne.symm hne, hyz, hy_out⟩
  obtain ⟨j₀, -, y₀, hne₀, hcl₀, -⟩ := hpair 0
  obtain ⟨m₀, hy₀m⟩ := hWcov y₀
  let k₁ : ℕ := max (j₀ + 1) (m₀ + 1)
  have hj₀_in : pts j₀ ∈ W (idx k₁) :=
    hWmono (hidx_strict.monotone (le_max_left _ _)) (hpts_in j₀)
  have hy₀_in : y₀ ∈ W (idx k₁) :=
    hWmono (le_trans (Nat.le_succ m₀) (le_trans (le_max_right _ _) (hidx_strict.id_le k₁))) hy₀m
  obtain ⟨j₁, hj₁k₁, y₁, hne₁, hcl₁, hy₁out⟩ := hpair k₁
  have hj₁out : pts j₁ ∉ W (idx k₁) := fun h ↦
    hpts_out j₁ (hWmono (hidx_strict.monotone hj₁k₁) h)
  let s : Set X := {pts j₀, y₀}
  let t : Set X := {pts j₁, y₁}
  have hs_conn : IsPreconnected s :=
    (isPreconnected_singleton (x := pts j₀)).subset_closure (by simp [s]) (by
      rintro z (rfl | rfl)
      · exact subset_closure rfl
      · exact hcl₀)
  have ht_conn : IsPreconnected t :=
    (isPreconnected_singleton (x := pts j₁)).subset_closure (by simp [t]) (by
      rintro z (rfl | rfl)
      · exact subset_closure rfl
      · exact hcl₁)
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    rintro z (rfl | rfl) (h1 | h2)
    · exact hj₁out (h1 ▸ hj₀_in)
    · exact hy₁out (h2 ▸ hj₀_in)
    · exact hj₁out (h1 ▸ hy₀_in)
    · exact hy₁out (h2 ▸ hy₀_in)
  have hns : ¬s.Subsingleton := fun h ↦ hne₀ (h (Or.inr rfl) (Or.inl rfl))
  have hnt : ¬t.Subsingleton := fun h ↦ hne₁ (h (Or.inr rfl) (Or.inl rfl))
  exact (BiconnectedSpace.subsingleton_or_subsingleton hs_conn ht_conn hdisj).elim hns hnt

/-- Every countably compact space is countably paracompact. -/
private theorem countablyParacompactSpace_of_countablyCompact {X : Type*} [TopologicalSpace X]
    [CountablyCompactSpace X] : CountablyParacompactSpace X := by
  refine ⟨fun U hUcnt hUo hUcov ↦ ?_⟩
  obtain ⟨F, hFU, hFfin, hFcov⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover_image hUcnt
      (U := id) hUo (by simp only [id_eq, ← sUnion_eq_biUnion, hUcov]; exact subset_rfl)
  have : Finite F := hFfin.to_subtype
  refine ⟨F, fun v hv ↦ hUo v (hFU hv),
    univ_subset_iff.mp (by simpa only [id_eq, ← sUnion_eq_biUnion] using hFcov), ?_,
    fun v hv ↦ ⟨v, hFU hv, subset_rfl⟩⟩
  intro x
  exact ⟨univ, univ_mem, toFinite _⟩

/-- Every countably compact space is countably metacompact. -/
private theorem countablyMetacompactSpace_of_countablyCompact {X : Type*} [TopologicalSpace X]
    [CountablyCompactSpace X] : CountablyMetacompactSpace X := by
  refine ⟨fun U hUcnt hUo hUcov ↦ ?_⟩
  obtain ⟨F, hFU, hFfin, hFcov⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover_image hUcnt
      (U := id) hUo (by simp only [id_eq, ← sUnion_eq_biUnion, hUcov]; exact subset_rfl)
  have : Finite F := hFfin.to_subtype
  exact ⟨F, fun v hv ↦ hUo v (hFU hv),
    univ_subset_iff.mp (by simpa only [id_eq, ← sUnion_eq_biUnion] using hFcov),
    fun _ ↦ toFinite _, fun v hv ↦ ⟨v, hFU hv, subset_rfl⟩⟩

/-- Disproof of `TBE-OP-8666`: every limit-point-compact biconnected space is countably compact. -/
theorem not_op8666 : ¬Curated100Frontier8666 := by
  rintro ⟨X, _, hbic, hlpc, hnc⟩
  exact hnc (countablyCompactSpace_of_biconnected_of_limitPointCompact hlpc)

/-- Disproof of `TBE-OP-8947`: every limit-point-compact biconnected space is countably
metacompact. -/
theorem not_op8947 : ¬Curated100Frontier8947 := by
  rintro ⟨X, _, hbic, hlpc, hncm⟩
  have : CountablyCompactSpace X := countablyCompactSpace_of_biconnected_of_limitPointCompact hlpc
  exact hncm countablyMetacompactSpace_of_countablyCompact

/-- Disproof of `TBE-OP-9184`: every limit-point-compact biconnected space is countably
paracompact. -/
theorem not_op9184 : ¬Curated100Frontier9184 := by
  rintro ⟨X, _, hbic, hlpc, hncp⟩
  have : CountablyCompactSpace X := countablyCompactSpace_of_biconnected_of_limitPointCompact hlpc
  exact hncp countablyParacompactSpace_of_countablyCompact

end TopologyByExample.OpenProblems.Solutions.AgyProfilesBiconnectedCompact

end _Consolidated_001

-- Source: AgyProfilesConeEquiv.lean
section _Consolidated_002

/-!
# Cone equivalence between disconnected and connected sequentially compact countably tight
compacta (`TBE-OP-5809` ↔ `TBE-OP-5808`)

This module proves in ZFC that the existence of a connected non-ccc compact Hausdorff space of
cardinality `> 𝔠`, weight `≤ 𝔠`, countable tightness, sequential compactness, and failure of
complete normality (`TBE-OP-5809`) is equivalent to the existence of a disconnected,
non-zero-dimensional such space (`TBE-OP-5808`):

1. **Connected → disconnected (`X ↦ X ⊕ Unit`)**: adjoining an isolated point preserves
   compactness, Hausdorffness, cardinality `> 𝔠`, weight `≤ 𝔠`, failure of ccc, countable
   tightness, sequential compactness, and failure of complete normality; since `X` is connected
   and nontrivial (`#X > 𝔠`), `X ⊕ Unit` is neither connected nor zero-dimensional.
2. **Disconnected → connected (`X ↦ Cone X := (X × I) / (X × {0})`)**: collapsing the base
   `X × {0}` to a single apex produces a compact Hausdorff path-connected space containing a
   closed copy `X × {1}` of `X` (preserving `# > 𝔠`, `¬ccc`, and `¬CompletelyNormalSpace`).
   By compactness of `X`, the open slices `X × [0, 1/(n+1))` form a countable neighbourhood
   basis at the apex, yielding both `WeightAtMostContinuum (Cone X)` and countable tightness
   at the apex; away from the apex, countable tightness follows from the product theorem for
   a countably tight space and a first-countable space (`I`). Sequential compactness transfers
   from `X × I` through the continuous quotient surjection.
-/

open Filter Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv

open TopologyByExample
open TopologyByExample.OpenProblems.CompactProfiles

/-! ## General helper lemmas -/

section Helpers

/-- Product of a countably tight space and a first-countable space has countable tightness. -/
theorem countablyTightSpace_prod_of_firstCountable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyTightSpace X] [FirstCountableTopology Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨V, hV⟩ := exists_antitone_basis (𝓝 y)
  have hxcl : ∀ n : ℕ, x ∈ closure {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} := by
    intro n
    rw [mem_closure_iff]
    intro U hUo hxU
    have hnhds : U ×ˢ V n ∈ 𝓝 (x, y) :=
      prod_mem_nhds (hUo.mem_nhds hxU) (hV.mem n)
    obtain ⟨⟨x', y'⟩, ⟨hx'U, hy'V⟩, hmemA⟩ := mem_closure_iff_nhds.mp hxy _ hnhds
    exact ⟨x', hx'U, y', hy'V, hmemA⟩
  choose C hCsub hCcnt hxC using fun n : ℕ ↦
    CountablyTightSpace.out {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} x (hxcl n)
  let pick : ∀ (n : ℕ) (x' : C n), Y := fun n x' ↦ (hCsub n x'.prop).choose
  have hpick_mem : ∀ (n : ℕ) (x' : C n), pick n x' ∈ V n ∧ (x'.val, pick n x') ∈ A :=
    fun n x' ↦ (hCsub n x'.prop).choose_spec
  let D : Set (X × Y) := ⋃ n : ℕ, (fun x' : C n ↦ (x'.val, pick n x')) '' univ
  refine ⟨D, ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨n, rfl⟩, x', -, rfl⟩
    exact (hpick_mem n x').2
  · refine countable_iUnion fun n ↦ ?_
    have : Countable (C n) := (hCcnt n).to_subtype
    exact countable_univ.image _
  · rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, G, hG, hUG⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hVnG⟩ := hV.mem_iff.mp hG
    obtain ⟨x', hx'U₀, hx'C⟩ := mem_closure_iff.mp (hxC n) U₀ hU₀o hxU₀
    refine ⟨(x', pick n ⟨x', hx'C⟩), ?_, ?_⟩
    · exact hUG ⟨hU₀U hx'U₀, hVnG (hpick_mem n ⟨x', hx'C⟩).1⟩
    · exact mem_iUnion.mpr ⟨n, ⟨x', hx'C⟩, trivial, rfl⟩

/-- Product of two sequentially compact spaces is sequentially compact. -/
theorem seqCompactSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] [SeqCompactSpace Y] : SeqCompactSpace (X × Y) := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨a, -, φ, hφ, hlim₁⟩ := isSeqCompact_univ (x := fun n ↦ (u n).1)
    (fun _ ↦ trivial)
  obtain ⟨b, -, ψ, hψ, hlim₂⟩ := isSeqCompact_univ (x := fun n ↦ (u (φ n)).2)
    (fun _ ↦ trivial)
  refine ⟨(a, b), trivial, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rw [nhds_prod_eq, tendsto_prod_iff']
  exact ⟨hlim₁.comp hψ.tendsto_atTop, hlim₂⟩

/-- Every continuous surjective image of a sequentially compact space is sequentially compact. -/
theorem seqCompactSpace_of_surjective {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Function.Surjective f) :
    SeqCompactSpace Y := by
  refine ⟨fun u _ ↦ ?_⟩
  choose g hg using fun n ↦ hsurj (u n)
  obtain ⟨a, -, φ, hφ, hlim⟩ := isSeqCompact_univ (x := g) (fun _ ↦ trivial)
  refine ⟨f a, trivial, φ, hφ, ?_⟩
  have hcomp : (u ∘ φ) = f ∘ (g ∘ φ) := by
    funext n
    exact (hg (φ n)).symm
  rw [hcomp]
  exact (hf.tendsto a).comp hlim

/-- Complete normality passes backwards along topological embeddings. -/
theorem completelyNormalSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompletelyNormalSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  have h1 : Disjoint (closure (f '' A)) (f '' B) := by
    rw [Set.disjoint_left]
    rintro _ hyA ⟨b, hbB, rfl⟩
    have hbcl : b ∈ closure A := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyA
    exact Set.disjoint_left.mp hAB hbcl hbB
  have h2 : Disjoint (f '' A) (closure (f '' B)) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, haA, rfl⟩ hyB
    have hacl : a ∈ closure B := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyB
    exact Set.disjoint_left.mp hBA haA hacl
  have hdisj := CompletelyNormalSpace.completely_normal h1 h2
  rw [Filter.disjoint_iff] at hdisj ⊢
  rcases hdisj with ⟨U, hU, V, hV, hUV⟩
  obtain ⟨U₀, hU₀o, hAU₀, hU₀U⟩ := mem_nhdsSet_iff_exists.mp hU
  obtain ⟨V₀, hV₀o, hBV₀, hV₀V⟩ := mem_nhdsSet_iff_exists.mp hV
  refine ⟨f ⁻¹' U₀, (hU₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hAU₀),
    f ⁻¹' V₀, (hV₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hBV₀), ?_⟩
  rw [Set.disjoint_left]
  intro x hxU hxV
  exact Set.disjoint_left.mp hUV (hU₀U hxU) (hV₀V hxV)

end Helpers

/-! ## The topological cone `Cone X := (X × I) / (X × {0})` -/

section Cone

/-- Equivalence relation on `X × I` collapsing `X × {0}` to a single apex. -/
def coneSetoid (X : Type*) : Setoid (X × I) where
  r p q := p = q ∨ (p.2 = 0 ∧ q.2 = 0)
  iseqv := ⟨fun _ ↦ Or.inl rfl,
    fun {p q} h ↦ h.elim (fun he ↦ Or.inl he.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
    fun {p q r} h1 h2 ↦ by
      rcases h1 with rfl | ⟨hp, hq⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hr⟩
        · exact Or.inr ⟨hp, hq⟩
        · exact Or.inr ⟨hp, hr⟩⟩

/-- The topological cone over `X`, collapsing `X × {0}` to a single point. -/
def Cone (X : Type*) : Type _ := Quotient (coneSetoid X)

instance instTopCone (X : Type*) [TopologicalSpace X] : TopologicalSpace (Cone X) :=
  inferInstanceAs (TopologicalSpace (Quotient (coneSetoid X)))

/-- The quotient projection `X × I → Cone X`. -/
def coneMk {X : Type*} (p : X × I) : Cone X := Quotient.mk (coneSetoid X) p

/-- The apex of `Cone X`, defined whenever `X` is nonempty. -/
noncomputable def coneApex {X : Type*} [Nonempty X] : Cone X := coneMk (Classical.arbitrary X, 0)

variable {X : Type*}

lemma surjective_coneMk : Function.Surjective (coneMk (X := X)) := Quotient.mk_surjective

lemma coneMk_zero_eq [Nonempty X] (x : X) : coneMk (x, 0) = coneApex :=
  Quotient.sound (Or.inr ⟨rfl, rfl⟩)

lemma coneMk_eq_iff {p q : X × I} :
    coneMk p = coneMk q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) :=
  Quotient.eq (r := coneSetoid X)

/-- For `ε > 0`, the open collar `{t : I | (t : ℝ) < ε}` gives an open neighbourhood of the apex. -/
def coneCollar (ε : ℝ) : Set (Cone X) :=
  coneMk '' (univ ×ˢ {t : I | (t : ℝ) < ε})

lemma preimage_coneCollar {ε : ℝ} (hε : 0 < ε) :
    coneMk ⁻¹' (coneCollar (X := X) ε) = univ ×ˢ {t : I | (t : ℝ) < ε} := by
  ext ⟨x, t⟩
  constructor
  · rintro ⟨⟨x', t'⟩, ⟨-, ht'⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨_, ht0⟩
    · cases h
      exact ⟨trivial, ht'⟩
    · refine ⟨trivial, ?_⟩
      change (t : ℝ) < ε
      have htv : (t : ℝ) = 0 := congrArg Subtype.val ht0
      rw [htv]
      exact hε
  · intro h
    exact ⟨(x, t), h, rfl⟩

lemma apex_mem_coneCollar [Nonempty X] {ε : ℝ} (hε : 0 < ε) :
    coneApex ∈ coneCollar (X := X) ε :=
  ⟨(Classical.arbitrary X, 0), ⟨trivial, hε⟩, rfl⟩

variable [TopologicalSpace X]

lemma continuous_coneMk : Continuous (coneMk (X := X)) := continuous_quot_mk

/-- Any open subset of `X × I` disjoint from `X × {0}` is saturated and descends to an open
subset of `Cone X`. -/
lemma isOpen_image_coneMk_of_disjoint_base {S : Set (X × I)} (hSo : IsOpen S)
    (hdisj : ∀ p ∈ S, p.2 ≠ 0) : IsOpen (coneMk '' S) := by
  have hpre : coneMk ⁻¹' (coneMk '' S) = S := by
    ext p
    constructor
    · rintro ⟨q, hqS, hqp⟩
      rcases coneMk_eq_iff.mp hqp with rfl | ⟨hq0, _⟩
      · exact hqS
      · exact absurd hq0 (hdisj q hqS)
    · intro hpS
      exact ⟨p, hpS, rfl⟩
  change IsOpen (coneMk ⁻¹' (coneMk '' S))
  rw [hpre]
  exact hSo

lemma isOpen_coneCollar {ε : ℝ} (hε : 0 < ε) : IsOpen (coneCollar (X := X) ε) := by
  change IsOpen (coneMk (X := X) ⁻¹' coneCollar (X := X) ε)
  rw [preimage_coneCollar hε]
  exact (isOpen_univ (X := X)).prod ((isOpen_Iio (a := ε)).preimage continuous_subtypeVal)

/-- Tube lemma at the apex: when `X` is compact, every open neighbourhood of `coneApex` contains
`coneCollar (1 / (n + 1))` for some `n : ℕ`. -/
lemma exists_coneCollar_subset [CompactSpace X] [Nonempty X] {U : Set (Cone X)}
    (hUo : IsOpen U) (hap : coneApex ∈ U) :
    ∃ n : ℕ, coneCollar (X := X) (1 / ((n : ℝ) + 1)) ⊆ U := by
  have hWo : IsOpen (coneMk ⁻¹' U) := hUo.preimage continuous_coneMk
  have hpoint : ∀ x : X, ∃ (G : Set X) (ε : ℝ), IsOpen G ∧ x ∈ G ∧ 0 < ε ∧
      G ×ˢ {t : I | (t : ℝ) < ε} ⊆ coneMk ⁻¹' U := by
    intro x
    have hx0 : (x, (0 : I)) ∈ coneMk ⁻¹' U := by
      change coneMk (x, 0) ∈ U
      rw [coneMk_zero_eq]
      exact hap
    obtain ⟨G, H, hGo, hHo, hxG, h0H, hGH⟩ := isOpen_prod_iff.mp hWo x 0 hx0
    have hHnhds : H ∈ 𝓝 (0 : I) := hHo.mem_nhds h0H
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hHnhds
    refine ⟨G, ε, hGo, hxG, hε, ?_⟩
    rintro ⟨x', t⟩ ⟨hx'G, htε⟩
    refine hGH ⟨hx'G, hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl,
      sub_zero, abs_of_nonneg t.prop.1]
    exact htε
  choose G ε hGo hxG hε hsub using hpoint
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover G hGo
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxG x⟩)
  let δ : ℝ := F.inf' (by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    have hx := hFcov (mem_univ (Classical.arbitrary X))
    simp only [h, Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false] at hx) ε
  have hδ : 0 < δ := (Finset.lt_inf'_iff _).mpr fun x _ ↦ hε x
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨x, t⟩, ⟨-, ht⟩, rfl⟩
  obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hFcov (mem_univ x))
  have hδy : δ ≤ ε y := Finset.inf'_le ε hyF
  have ht' : (t : ℝ) < 1 / ((n : ℝ) + 1) := ht
  exact hsub y ⟨hxy, lt_of_lt_of_le (lt_trans ht' hn) hδy⟩

lemma compactSpace_cone [CompactSpace X] : CompactSpace (Cone X) := by
  constructor
  rw [← surjective_coneMk.range_eq]
  exact isCompact_range continuous_coneMk

lemma t2Space_cone [T2Space X] : T2Space (Cone X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨⟨x₁, t₁⟩, rfl⟩ := surjective_coneMk a
  obtain ⟨⟨x₂, t₂⟩, rfl⟩ := surjective_coneMk b
  by_cases ht₁ : t₁ = 0
  · subst ht₁
    have ht₂ : t₂ ≠ 0 := fun h ↦ hab (coneMk_eq_iff.mpr (Or.inr ⟨rfl, h⟩))
    have ht₂pos : (0 : ℝ) < (t₂ : ℝ) := lt_of_le_of_ne t₂.prop.1 (Ne.symm (by
      intro h; exact ht₂ (Subtype.ext h)))
    let ε : ℝ := (t₂ : ℝ) / 2
    have hε : 0 < ε := half_pos ht₂pos
    refine ⟨coneCollar ε, coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}),
      isOpen_coneCollar hε, isOpen_image_coneMk_of_disjoint_base
        (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
        (fun p hp h0 ↦ by
          have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
          have : ε < (p.2 : ℝ) := hp.2
          linarith),
      ⟨(x₁, 0), ⟨trivial, hε⟩, rfl⟩, ⟨(x₂, t₂), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨hs₂0, _⟩
    · cases h
      have h1 : (s₁ : ℝ) < ε := hs₁
      have h2 : ε < (s₁ : ℝ) := hs₂
      linarith
    · have hs₂v : (s₂ : ℝ) = 0 := congrArg Subtype.val hs₂0
      have h2 : ε < (s₂ : ℝ) := hs₂
      linarith
  · by_cases ht₂ : t₂ = 0
    · subst ht₂
      have ht₁pos : (0 : ℝ) < (t₁ : ℝ) := lt_of_le_of_ne t₁.prop.1 (Ne.symm (by
        intro h; exact ht₁ (Subtype.ext h)))
      let ε : ℝ := (t₁ : ℝ) / 2
      have hε : 0 < ε := half_pos ht₁pos
      refine ⟨coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}), coneCollar ε,
        isOpen_image_coneMk_of_disjoint_base
          (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
          (fun p hp h0 ↦ by
            have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
            have : ε < (p.2 : ℝ) := hp.2
            linarith),
        isOpen_coneCollar hε,
        ⟨(x₁, t₁), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ⟨(x₂, 0), ⟨trivial, hε⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
      rcases coneMk_eq_iff.mp hEq with h | ⟨_, hs₁0⟩
      · cases h
        have h1 : ε < (s₁ : ℝ) := hs₁
        have h2 : (s₁ : ℝ) < ε := hs₂
        linarith
      · have hs₁v : (s₁ : ℝ) = 0 := congrArg Subtype.val hs₁0
        have h1 : ε < (s₁ : ℝ) := hs₁
        linarith
    · have hne : (x₁, t₁) ≠ (x₂, t₂) := fun h ↦ hab (congrArg coneMk h)
      obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation hne
      let U' := U ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      let V' := V ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      have hU'o : IsOpen U' := hUo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      have hV'o : IsOpen V' := hVo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      refine ⟨coneMk '' U', coneMk '' V',
        isOpen_image_coneMk_of_disjoint_base hU'o (fun _ hp ↦ hp.2.2),
        isOpen_image_coneMk_of_disjoint_base hV'o (fun _ hp ↦ hp.2.2),
        ⟨(x₁, t₁), ⟨h1U, trivial, ht₁⟩, rfl⟩, ⟨(x₂, t₂), ⟨h2V, trivial, ht₂⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨p, hpU', rfl⟩ ⟨q, hqV', hEq⟩
      rcases coneMk_eq_iff.mp hEq with rfl | ⟨hq0, _⟩
      · exact Set.disjoint_left.mp hUV hpU'.1 hqV'.1
      · exact hqV'.2.2 hq0

lemma preconnectedSpace_cone [Nonempty X] : PreconnectedSpace (Cone X) := by
  have hjoin : ∀ z : Cone X, Joined coneApex z := fun z ↦ by
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
    let mulI : I → I := fun s ↦ ⟨(s : ℝ) * (t : ℝ), ⟨mul_nonneg s.prop.1 t.prop.1,
      (mul_le_of_le_one_left t.prop.1 s.prop.2).trans t.prop.2⟩⟩
    refine ⟨{
      toFun := fun s ↦ coneMk (x, mulI s)
      continuous_toFun := continuous_coneMk.comp
        (continuous_const.prodMk ((continuous_subtypeVal.mul continuous_const).subtype_mk _))
      source' := by
        have h0 : mulI 0 = 0 := Subtype.ext (by simp only [Icc.coe_zero, zero_mul, mulI])
        simpa only [h0] using coneMk_zero_eq x
      target' := by
        have h1 : mulI 1 = t := Subtype.ext (by simp only [Icc.coe_one, one_mul, mulI])
        simp only [h1] }⟩
  have hpc : PathConnectedSpace (Cone X) :=
    { nonempty := ⟨coneApex⟩
      joined := fun x y ↦ (hjoin x).symm.trans (hjoin y) }
  exact hpc.connectedSpace.toPreconnectedSpace

/-- The top slice `x ↦ coneMk (x, 1)` is an embedding of `X` into `Cone X`. -/
lemma isEmbedding_coneTop [CompactSpace X] [T2Space X] :
    IsEmbedding (fun x : X ↦ coneMk (x, 1)) := by
  have : T2Space (Cone X) := t2Space_cone
  have hcont : Continuous (fun x : X ↦ coneMk (x, 1)) :=
    continuous_coneMk.comp (continuous_id.prodMk continuous_const)
  have hinj : Function.Injective (fun x : X ↦ coneMk (x, 1)) := fun x₁ x₂ h ↦ by
    rcases coneMk_eq_iff.mp h with heq | ⟨h10, _⟩
    · exact congrArg Prod.fst heq
    · exact absurd h10 one_ne_zero
  exact hcont.isClosedEmbedding hinj |>.isEmbedding

lemma weightAtMostContinuum_cone {X : Type} [TopologicalSpace X]
    [CompactSpace X] [Nonempty X] [WeightAtMostContinuum X] :
    WeightAtMostContinuum (Cone X) := by
  obtain ⟨ℬ, hℬ, hℬcard⟩ := WeightAtMostContinuum.out (X := X)
  obtain ⟨ℬI, hℬIcnt, -, hℬI⟩ := exists_countable_basis I
  let f₁ : ℬ × ℬI → Set (Cone X) :=
    fun p ↦ coneMk '' (p.1.val ×ˢ (p.2.val ∩ ({(0 : I)}ᶜ : Set I)))
  let f₂ : ℕ → Set (Cone X) := fun n ↦ coneCollar (1 / ((n : ℝ) + 1))
  let 𝒞 : Set (Set (Cone X)) := range f₁ ∪ range f₂
  refine ⟨𝒞, ?_, ?_⟩
  · refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro U (⟨⟨B, V⟩, rfl⟩ | ⟨n, rfl⟩)
      · exact isOpen_image_coneMk_of_disjoint_base
          ((hℬ.isOpen B.prop).prod ((hℬI.isOpen V.prop).inter isClosed_singleton.isOpen_compl))
          (fun _ hp ↦ hp.2.2)
      · exact isOpen_coneCollar (by positivity)
    · intro z U hzU hUo
      obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
      by_cases ht : t = 0
      · subst ht
        rw [coneMk_zero_eq] at hzU ⊢
        obtain ⟨n, hn⟩ := exists_coneCollar_subset hUo hzU
        exact ⟨f₂ n, Or.inr ⟨n, rfl⟩, apex_mem_coneCollar (by positivity), hn⟩
      · have hWo : IsOpen (coneMk ⁻¹' U) := hUo.preimage continuous_coneMk
        obtain ⟨G, H, hGo, hHo, hxG, htH, hGH⟩ := isOpen_prod_iff.mp hWo x t hzU
        obtain ⟨B, hBℬ, hxB, hBG⟩ := hℬ.exists_subset_of_mem_open hxG hGo
        obtain ⟨V, hVℬI, htV, hVH⟩ := hℬI.exists_subset_of_mem_open htH hHo
        refine ⟨f₁ (⟨B, hBℬ⟩, ⟨V, hVℬI⟩), Or.inl ⟨(⟨B, hBℬ⟩, ⟨V, hVℬI⟩), rfl⟩,
          ⟨(x, t), ⟨hxB, htV, ht⟩, rfl⟩, ?_⟩
        rintro _ ⟨⟨x', t'⟩, ⟨hx'B, ht'V, -⟩, rfl⟩
        exact hGH ⟨hBG hx'B, hVH ht'V⟩
  · have h1 : #(range f₁) ≤ 𝔠 := by
      have hprod : #(ℬ × ℬI) = #ℬ * #ℬI := by simp only [Cardinal.mk_prod, Cardinal.lift_eq_id,
          id_eq]
      calc #(range f₁) ≤ #(ℬ × ℬI) := Cardinal.mk_range_le
        _ = #ℬ * #ℬI := hprod
        _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hℬcard (Cardinal.le_aleph0_iff_set_countable.mpr hℬIcnt)
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' le_rfl Cardinal.aleph0_le_continuum
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    have h2 : #(range f₂) ≤ 𝔠 :=
      le_trans Cardinal.mk_range_le (by simpa using Cardinal.aleph0_le_continuum)
    calc #𝒞 ≤ #(range f₁) + #(range f₂) := Cardinal.mk_union_le _ _
      _ ≤ 𝔠 + 𝔠 := add_le_add h1 h2
      _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum

lemma countablyTightSpace_cone [CompactSpace X] [Nonempty X] [CountablyTightSpace X] :
    CountablyTightSpace (Cone X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
  by_cases ht : t = 0
  · subst ht
    rw [coneMk_zero_eq] at hz ⊢
    have hne : ∀ n : ℕ, (A ∩ coneCollar (1 / ((n : ℝ) + 1))).Nonempty := fun n ↦ by
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz (coneCollar (1 / ((n : ℝ) + 1)))
        (isOpen_coneCollar (by positivity)) (apex_mem_coneCollar (by positivity))
      exact ⟨w, hw2, hw1⟩
    choose a haA haC using hne
    refine ⟨range a, ?_, countable_range a, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact haA n
    · rw [mem_closure_iff]
      intro U hUo hapU
      obtain ⟨n, hn⟩ := exists_coneCollar_subset hUo hapU
      exact ⟨a n, hn (haC n), n, rfl⟩
  · have : CountablyTightSpace (X × I) := countablyTightSpace_prod_of_firstCountable
    let P : Set (X × I) := univ ×ˢ ({(0 : I)}ᶜ : Set I)
    have hPo : IsOpen P := isOpen_univ.prod isClosed_singleton.isOpen_compl
    have hpP : (x, t) ∈ P := ⟨trivial, ht⟩
    let B : Set (X × I) := coneMk ⁻¹' A ∩ P
    have hclB : (x, t) ∈ closure B := by
      rw [mem_closure_iff]
      intro W hWo hpW
      let W' := W ∩ P
      have hW'o : IsOpen W' := hWo.inter hPo
      have hUo : IsOpen (coneMk '' W') :=
        isOpen_image_coneMk_of_disjoint_base hW'o (fun _ hp ↦ hp.2.2)
      obtain ⟨w, ⟨q, hqW', rfl⟩, hwA⟩ := mem_closure_iff.mp hz (coneMk '' W') hUo
        ⟨(x, t), ⟨hpW, hpP⟩, rfl⟩
      exact ⟨q, hqW'.1, hwA, hqW'.2⟩
    obtain ⟨C, hCB, hCcnt, hclC⟩ := CountablyTightSpace.out B (x, t) hclB
    refine ⟨coneMk '' C, ?_, hCcnt.image coneMk, ?_⟩
    · rintro _ ⟨q, hqC, rfl⟩; exact (hCB hqC).1
    · exact image_closure_subset_closure_image continuous_coneMk ⟨(x, t), hclC, rfl⟩

end Cone

/-! ## Equivalence `TBE-OP-5809` ↔ `TBE-OP-5808` -/

/-- Forward implication `TBE-OP-5809 → TBE-OP-5808` via `X ↦ X ⊕ Unit`. -/
private theorem op5809_imp_op5808 :
    CompactProfile0001000000101100000000000001 →
      CompactProfile0001000000101100000000000000 := by
  rintro ⟨X, tX, hK, hT2, hcard, hwt, hnccc, hct, hsc, hncn, hconn⟩
  let : TopologicalSpace X := tX
  have : CompactSpace X := hK
  have : T2Space X := hT2
  have : CountablyTightSpace X := hct
  have : SeqCompactSpace X := hsc
  have hXne : Nonempty X := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hcard (by simp only [Cardinal.mk_eq_zero, zero_le])
  have hXnt : Nontrivial X := by
    by_contra h
    rw [not_nontrivial_iff_subsingleton] at h
    have h1 : #X ≤ 1 := Cardinal.le_one_iff_subsingleton.mpr h
    exact hcard (le_trans h1 (le_trans (le_of_lt Cardinal.one_lt_aleph0)
      Cardinal.aleph0_le_continuum))
  have hinr_eq : ({Sum.inr ()} : Set (X ⊕ Unit)) = Sum.inr '' univ := by
    ext z
    rcases z with x | ⟨⟩ <;> simp
  have hisOpen_inr : IsOpen ({Sum.inr ()} : Set (X ⊕ Unit)) := by
    rw [hinr_eq]
    exact isOpenMap_inr univ isOpen_univ
  refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro hle
    exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
  · obtain ⟨ℬ, hℬ, hℬcard⟩ := hwt.out
    let ℬ' : Set (Set (X ⊕ Unit)) :=
      (fun U ↦ Sum.inl '' U) '' ℬ ∪ {{Sum.inr ()}}
    refine ⟨ℬ', isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
    · rintro W (⟨U, hU, rfl⟩ | hsing)
      · exact isOpenMap_inl _ (hℬ.isOpen hU)
      · rw [mem_singleton_iff.mp hsing]
        exact hisOpen_inr
    · intro z U hzU hUo
      cases z with
      | inl x =>
        obtain ⟨B, hBℬ, hxB, hBU⟩ := hℬ.exists_subset_of_mem_open hzU
          (hUo.preimage continuous_inl)
        exact ⟨Sum.inl '' B, Or.inl ⟨B, hBℬ, rfl⟩, ⟨x, hxB, rfl⟩, image_subset_iff.mpr hBU⟩
      | inr u =>
        cases u
        exact ⟨{Sum.inr ()}, Or.inr rfl, rfl, singleton_subset_iff.mpr hzU⟩
    · calc #ℬ' ≤ #((fun U ↦ Sum.inl '' U) '' ℬ) + #({({Sum.inr ()} : Set (X ⊕ Unit))} :
            Set (Set (X ⊕ Unit))) := Cardinal.mk_union_le _ _
        _ ≤ #ℬ + 1 := add_le_add Cardinal.mk_image_le (by simp)
        _ ≤ 𝔠 + 𝔠 := add_le_add hℬcard
            (le_trans (le_of_lt Cardinal.one_lt_aleph0) Cardinal.aleph0_le_continuum)
        _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_le_continuum
  · intro hccc
    refine hnccc fun S hSo hSdisj ↦ ?_
    let T : Set (Set (X ⊕ Unit)) := (fun U ↦ Sum.inl '' U) '' S
    have hTcnt : T.Countable := hccc T
      (by
        rintro _ ⟨U, hUS, rfl⟩
        exact ⟨isOpenMap_inl U (hSo U hUS).1, (hSo U hUS).2.image Sum.inl⟩)
      (by
        rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        change Disjoint (Sum.inl '' U) (Sum.inl '' V)
        exact (hSdisj hUS hVS hUV).image Sum.inl_injective.injOn (subset_univ _) (subset_univ _))
    exact (hTcnt.preimage (Set.image_injective.mpr Sum.inl_injective)).mono
      (subset_preimage_image _ _)
  · refine ⟨fun A z hz ↦ ?_⟩
    cases z with
    | inr u =>
      cases u
      have hmem : Sum.inr () ∈ A := by
        obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz {Sum.inr ()} hisOpen_inr rfl
        exact mem_singleton_iff.mp hw1 ▸ hw2
      exact ⟨{Sum.inr ()}, singleton_subset_iff.mpr hmem,
        countable_singleton _, subset_closure rfl⟩
    | inl x =>
      have hxcl : x ∈ closure (Sum.inl ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hxU
        obtain ⟨w, ⟨y, hyU, rfl⟩, hwA⟩ := mem_closure_iff.mp hz (Sum.inl '' U)
          (isOpenMap_inl U hUo) ⟨x, hxU, rfl⟩
        exact ⟨y, hyU, hwA⟩
      obtain ⟨C, hCA, hCcnt, hxC⟩ := CountablyTightSpace.out (Sum.inl ⁻¹' A) x hxcl
      exact ⟨Sum.inl '' C, image_subset_iff.mpr hCA, hCcnt.image Sum.inl,
        image_closure_subset_closure_image continuous_inl ⟨x, hxC, rfl⟩⟩
  · refine ⟨fun u _ ↦ ?_⟩
    by_cases hinf : (u ⁻¹' range Sum.inl).Infinite
    · have hne_n : ∀ k : ℕ, ∃ n ≥ k, ∃ x : X, u n = Sum.inl x := fun k ↦ by
        obtain ⟨n, hn, hge⟩ := hinf.exists_gt k
        rcases hn with ⟨x, hx⟩
        exact ⟨n, le_of_lt hge, x, hx.symm⟩
      let idx : ℕ → ℕ := Nat.rec (hne_n 0).choose fun _ prev ↦ (hne_n (prev + 1)).choose
      have hidx_strict : StrictMono idx := strictMono_nat_of_lt_succ fun n ↦
        Nat.lt_of_succ_le (hne_n (idx n + 1)).choose_spec.1
      have hidx_mem : ∀ n, ∃ x : X, u (idx n) = Sum.inl x := fun n ↦ by
        cases n with
        | zero => exact (hne_n 0).choose_spec.2
        | succ m => exact (hne_n (idx m + 1)).choose_spec.2
      choose v hv using hidx_mem
      obtain ⟨a, -, ψ, hψ, hlim⟩ := isSeqCompact_univ (x := v) (fun _ ↦ trivial)
      refine ⟨Sum.inl a, trivial, idx ∘ ψ, hidx_strict.comp hψ, ?_⟩
      have hcomp : u ∘ (idx ∘ ψ) = Sum.inl ∘ (v ∘ ψ) := by
        funext n; exact hv (ψ n)
      rw [hcomp]
      exact (continuous_inl.tendsto a).comp hlim
    · rw [Set.not_infinite] at hinf
      obtain ⟨N, hN⟩ := hinf.bddAbove
      refine ⟨Sum.inr (), trivial, fun k ↦ N + 1 + k,
        strictMono_nat_of_lt_succ (fun _ ↦ by omega),
        tendsto_const_nhds.congr fun k ↦ ?_⟩
      cases hu : u (N + 1 + k) with
      | inl x =>
        have hle : N + 1 + k ≤ N := hN ⟨x, hu.symm⟩
        omega
      | inr u₀ => cases u₀; exact hu.symm
  · intro hCN
    exact hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · intro hZD
    obtain ⟨x₁, x₂, hne⟩ := hXnt.exists_pair_ne
    obtain ⟨U, ⟨hUcl, hx₁U⟩, hUsub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hZD (Sum.inl x₁)).mem_iff.mp
      ((isClosed_singleton (x := Sum.inl x₂)).isOpen_compl.mem_nhds
        (by simpa only [mem_compl_iff, mem_singleton_iff, Sum.inl.injEq, ne_eq] using hne))
    let V : Set X := Sum.inl ⁻¹' U
    have hVcl : IsClopen V := hUcl.preimage continuous_inl
    rcases (preconnectedSpace_iff_clopen.mp hconn) V hVcl with hV0 | hV1
    · have : x₁ ∈ (∅ : Set X) := hV0 ▸ hx₁U
      exact this
    · have hx₂V : x₂ ∈ V := hV1 ▸ mem_univ x₂
      exact hUsub hx₂V rfl
  · intro hpc
    have hcl : IsClopen (range (Sum.inl : X → X ⊕ Unit)) :=
      ⟨isClosed_range_inl, isOpen_range_inl⟩
    rcases (preconnectedSpace_iff_clopen.mp hpc) _ hcl with h0 | h1
    · have : Sum.inl (Classical.arbitrary X) ∈ (∅ : Set (X ⊕ Unit)) := h0 ▸ ⟨_, rfl⟩
      exact this
    · have : Sum.inr () ∈ range (Sum.inl : X → X ⊕ Unit) := h1 ▸ mem_univ _
      rcases this with ⟨_, h⟩
      exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])

/-- Backward implication `TBE-OP-5808 → TBE-OP-5809` via the topological cone `Cone X`. -/
private theorem op5808_imp_op5809 :
    CompactProfile0001000000101100000000000000 →
      CompactProfile0001000000101100000000000001 := by
  rintro ⟨X, tX, hK, hT2, hcard, hwt, hnccc, hct, hsc, hncn, -, -⟩
  let : TopologicalSpace X := tX
  have : CompactSpace X := hK
  have : T2Space X := hT2
  have : WeightAtMostContinuum X := hwt
  have : CountablyTightSpace X := hct
  have : SeqCompactSpace X := hsc
  have : Nonempty X := by
    by_contra h
    rw [not_nonempty_iff] at h
    exact hcard (by simp only [Cardinal.mk_eq_zero, zero_le])
  have : T2Space (Cone X) := t2Space_cone
  have : SeqCompactSpace (X × I) := seqCompactSpace_prod
  refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_,
    weightAtMostContinuum_cone, ?_, countablyTightSpace_cone,
    seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_,
    preconnectedSpace_cone⟩
  · intro hle
    exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
  · intro hccc
    refine hnccc fun S hSo hSdisj ↦ ?_
    let lift : Set X → Set (Cone X) :=
      fun U ↦ coneMk '' (U ×ˢ {t : I | (1 / 2 : ℝ) < (t : ℝ)})
    have hlift_inj : Function.Injective lift := by
      intro U V hUV
      ext x
      have hiff : coneMk (x, 1) ∈ lift U ↔ coneMk (x, 1) ∈ lift V := by rw [hUV]
      constructor
      · intro hxU
        have h1 : coneMk (x, 1) ∈ lift U := ⟨(x, 1), ⟨hxU, by norm_num⟩, rfl⟩
        rcases hiff.mp h1 with ⟨⟨y, t⟩, ⟨hyV, _⟩, hEq⟩
        rcases coneMk_eq_iff.mp hEq with h | ⟨_, h10⟩
        · cases h; exact hyV
        · exact absurd h10 one_ne_zero
      · intro hxV
        have h1 : coneMk (x, 1) ∈ lift V := ⟨(x, 1), ⟨hxV, by norm_num⟩, rfl⟩
        rcases hiff.mpr h1 with ⟨⟨y, t⟩, ⟨hyU, _⟩, hEq⟩
        rcases coneMk_eq_iff.mp hEq with h | ⟨_, h10⟩
        · cases h; exact hyU
        · exact absurd h10 one_ne_zero
    have hTcnt : (lift '' S).Countable := hccc (lift '' S)
      (by
        rintro _ ⟨U, hUS, rfl⟩
        refine ⟨isOpen_image_coneMk_of_disjoint_base
          ((hSo U hUS).1.prod ((isOpen_Ioi (a := (1 / 2 : ℝ))).preimage continuous_subtypeVal))
          (fun p hp h0 ↦ by
            have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
            have : (1 / 2 : ℝ) < (p.2 : ℝ) := hp.2
            linarith), ?_⟩
        obtain ⟨x, hxU⟩ := (hSo U hUS).2
        exact ⟨coneMk (x, 1), (x, 1), ⟨hxU, by norm_num⟩, rfl⟩)
      (by
        rintro _ ⟨U, hUS, rfl⟩ _ ⟨V, hVS, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg lift h)
        change Disjoint (lift U) (lift V)
        rw [Set.disjoint_left]
        rintro z ⟨⟨x, t⟩, ⟨hxU, ht⟩, rfl⟩ ⟨⟨y, s⟩, ⟨hyV, hs⟩, hEq⟩
        rcases coneMk_eq_iff.mp hEq with h | ⟨hs0, _⟩
        · cases h
          exact Set.disjoint_left.mp (hSdisj hUS hVS hUV) hxU hyV
        · have hsv : (s : ℝ) = 0 := congrArg Subtype.val hs0
          have : (1 / 2 : ℝ) < (s : ℝ) := hs
          linarith)
    exact (hTcnt.preimage hlift_inj).mono (subset_preimage_image lift S)
  · intro hCN
    exact hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)

/-- Equivalence `TBE-OP-5809` ↔ `TBE-OP-5808`: connected vs. disconnected non-ccc sequentially
compact countably tight non-completely-normal compacta of cardinality `> 𝔠` and weight `≤ 𝔠`. -/
theorem op5809_iff_op5808 :
    CompactProfile0001000000101100000000000001 ↔
      CompactProfile0001000000101100000000000000 :=
  ⟨op5809_imp_op5808, op5808_imp_op5809⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv

end _Consolidated_002

-- Source: AgyProfilesConeEquiv2.lean
section _Consolidated_003

/-!
# Cone equivalences between disconnected and connected sequentially compact compacta
(`TBE-OP-5827` ↔ `TBE-OP-5826`, `TBE-OP-5845` ↔ `TBE-OP-5844`, `TBE-OP-5848` ↔ `TBE-OP-5847`)

This module proves in ZFC three connected-vs-disconnected equivalences among compact Hausdorff
profiles of cardinality `> 𝔠` that are sequentially compact and not completely normal:

1. `op5827_iff_op5826` (`TBE-OP-5827` ↔ `TBE-OP-5826`): non-separable, ccc, countably tight.
2. `op5845_iff_op5844` (`TBE-OP-5845` ↔ `TBE-OP-5844`): separable, countably tight,
   not hereditarily separable.
3. `op5848_iff_op5847` (`TBE-OP-5848` ↔ `TBE-OP-5847`): hereditarily separable.

In every case:
- **Connected → disconnected (`X ↦ X ⊕ Unit`)**: adjoining an isolated point preserves compactness,
  Hausdorffness, cardinality `> 𝔠`, separability and non-separability, ccc, countable tightness,
  sequential compactness, failure of complete normality, and hereditary separability (and its
  negation). Because `X` is connected and nontrivial (`#X > 𝔠`), `X ⊕ Unit` is neither connected
  nor zero-dimensional.
- **Disconnected → connected (`X ↦ Cone X := (X × I) / (X × {0})`)**: collapsing `X × {0}` to a
  single apex produces a compact Hausdorff path-connected space containing a closed copy
  `X × {1}` of `X` (preserving `# > 𝔠`, `¬SeparableSpace`, `¬CompletelyNormalSpace`, and
  `¬HereditarilySeparableSpace`), while preserving ccc (via a countable basis of `I`),
  separability, countable tightness (using the product theorem away from the apex and the
  countable collar basis at the apex), sequential compactness, and hereditary separability
  (via the product theorem for hereditarily separable × second-countable spaces and continuous
  quotient surjections).
-/

open Filter Set Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv2

open TopologyByExample
open TopologyByExample.OpenProblems.CompactProfiles

/-! ## General helper lemmas -/

section Helpers

/-- Product of a countably tight space and a first-countable space has countable tightness. -/
private theorem countablyTightSpace_prod_of_firstCountable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyTightSpace X] [FirstCountableTopology Y] :
    CountablyTightSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hxy ↦ ?_⟩
  obtain ⟨V, hV⟩ := exists_antitone_basis (𝓝 y)
  have hxcl : ∀ n : ℕ, x ∈ closure {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} := by
    intro n
    rw [mem_closure_iff]
    intro U hUo hxU
    have hnhds : U ×ˢ V n ∈ 𝓝 (x, y) :=
      prod_mem_nhds (hUo.mem_nhds hxU) (hV.mem n)
    obtain ⟨⟨x', y'⟩, ⟨hx'U, hy'V⟩, hmemA⟩ := mem_closure_iff_nhds.mp hxy _ hnhds
    exact ⟨x', hx'U, y', hy'V, hmemA⟩
  choose C hCsub hCcnt hxC using fun n : ℕ ↦
    CountablyTightSpace.out {x' : X | ∃ y' ∈ V n, (x', y') ∈ A} x (hxcl n)
  let pick : ∀ (n : ℕ) (x' : C n), Y := fun n x' ↦ (hCsub n x'.prop).choose
  have hpick_mem : ∀ (n : ℕ) (x' : C n), pick n x' ∈ V n ∧ (x'.val, pick n x') ∈ A :=
    fun n x' ↦ (hCsub n x'.prop).choose_spec
  let D : Set (X × Y) := ⋃ n : ℕ, (fun x' : C n ↦ (x'.val, pick n x')) '' univ
  refine ⟨D, ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨n, rfl⟩, x', -, rfl⟩
    exact (hpick_mem n x').2
  · refine countable_iUnion fun n ↦ ?_
    have : Countable (C n) := (hCcnt n).to_subtype
    exact countable_univ.image _
  · rw [mem_closure_iff_nhds]
    intro W hW
    obtain ⟨U, hU, G, hG, hUG⟩ := mem_nhds_prod_iff.mp hW
    obtain ⟨U₀, hU₀U, hU₀o, hxU₀⟩ := mem_nhds_iff.mp hU
    obtain ⟨n, hVnG⟩ := hV.mem_iff.mp hG
    obtain ⟨x', hx'U₀, hx'C⟩ := mem_closure_iff.mp (hxC n) U₀ hU₀o hxU₀
    refine ⟨(x', pick n ⟨x', hx'C⟩), ?_, ?_⟩
    · exact hUG ⟨hU₀U hx'U₀, hVnG (hpick_mem n ⟨x', hx'C⟩).1⟩
    · exact mem_iUnion.mpr ⟨n, ⟨x', hx'C⟩, trivial, rfl⟩

/-- Product of two sequentially compact spaces is sequentially compact. -/
private theorem seqCompactSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] [SeqCompactSpace Y] : SeqCompactSpace (X × Y) := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨a, -, φ, hφ, hlim₁⟩ := isSeqCompact_univ (x := fun n ↦ (u n).1)
    (fun _ ↦ trivial)
  obtain ⟨b, -, ψ, hψ, hlim₂⟩ := isSeqCompact_univ (x := fun n ↦ (u (φ n)).2)
    (fun _ ↦ trivial)
  refine ⟨(a, b), trivial, φ ∘ ψ, hφ.comp hψ, ?_⟩
  rw [nhds_prod_eq, tendsto_prod_iff']
  exact ⟨hlim₁.comp hψ.tendsto_atTop, hlim₂⟩

/-- Every continuous surjective image of a sequentially compact space is sequentially compact. -/
private theorem seqCompactSpace_of_surjective {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [SeqCompactSpace X] {f : X → Y} (hf : Continuous f) (hsurj : Function.Surjective f) :
    SeqCompactSpace Y := by
  refine ⟨fun u _ ↦ ?_⟩
  choose g hg using fun n ↦ hsurj (u n)
  obtain ⟨a, -, φ, hφ, hlim⟩ := isSeqCompact_univ (x := g) (fun _ ↦ trivial)
  refine ⟨f a, trivial, φ, hφ, ?_⟩
  have hcomp : (u ∘ φ) = f ∘ (g ∘ φ) := by
    funext n
    exact (hg (φ n)).symm
  rw [hcomp]
  exact (hf.tendsto a).comp hlim

/-- Complete normality passes backwards along topological embeddings. -/
private theorem completelyNormalSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [CompletelyNormalSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    CompletelyNormalSpace X := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  have h1 : Disjoint (closure (f '' A)) (f '' B) := by
    rw [Set.disjoint_left]
    rintro _ hyA ⟨b, hbB, rfl⟩
    have hbcl : b ∈ closure A := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyA
    exact Set.disjoint_left.mp hAB hbcl hbB
  have h2 : Disjoint (f '' A) (closure (f '' B)) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, haA, rfl⟩ hyB
    have hacl : a ∈ closure B := by
      rw [hf.isInducing.closure_eq_preimage_closure_image]
      exact hyB
    exact Set.disjoint_left.mp hBA haA hacl
  have hdisj := CompletelyNormalSpace.completely_normal h1 h2
  rw [Filter.disjoint_iff] at hdisj ⊢
  rcases hdisj with ⟨U, hU, V, hV, hUV⟩
  obtain ⟨U₀, hU₀o, hAU₀, hU₀U⟩ := mem_nhdsSet_iff_exists.mp hU
  obtain ⟨V₀, hV₀o, hBV₀, hV₀V⟩ := mem_nhdsSet_iff_exists.mp hV
  refine ⟨f ⁻¹' U₀, (hU₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hAU₀),
    f ⁻¹' V₀, (hV₀o.preimage hf.continuous).mem_nhdsSet.mpr (image_subset_iff.mp hBV₀), ?_⟩
  rw [Set.disjoint_left]
  intro x hxU hxV
  exact Set.disjoint_left.mp hUV (hU₀U hxU) (hV₀V hxV)

/-- Hereditary separability passes backwards along topological embeddings. -/
private theorem hereditarilySeparableSpace_of_isEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [HereditarilySeparableSpace Y] {f : X → Y} (hf : IsEmbedding f) :
    HereditarilySeparableSpace X := by
  refine ⟨fun S ↦ ?_⟩
  have hsep : SeparableSpace (f '' S) := HereditarilySeparableSpace.out (f '' S)
  obtain ⟨D, hDcnt, hDdense⟩ := @exists_countable_dense (f '' S) _ hsep
  let g : (f '' S) → S := fun p ↦ ⟨p.prop.choose, p.prop.choose_spec.1⟩
  have hfg : ∀ p : (f '' S), f (g p).val = p.val := fun p ↦ p.prop.choose_spec.2
  refine ⟨⟨g '' D, hDcnt.image g, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro W hWo ⟨⟨x, hxS⟩, hxW⟩
  obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
  obtain ⟨V, hVo, hVeq⟩ := hf.isInducing.isOpen_iff.mp hW₀o
  have hV'o : IsOpen ((Subtype.val : (f '' S) → Y) ⁻¹' V) := hVo.preimage continuous_subtypeVal
  have hxV : f x ∈ V := by rwa [← mem_preimage, hVeq]
  obtain ⟨d, hdV, hdD⟩ := dense_iff_inter_open.mp hDdense _ hV'o ⟨⟨f x, x, hxS, rfl⟩, hxV⟩
  refine ⟨g d, ?_, d, hdD, rfl⟩
  change (g d).val ∈ W₀
  rw [← hVeq, mem_preimage, hfg d]
  exact hdV

/-- Hereditary separability passes forward along continuous surjections. -/
private theorem hereditarilySeparableSpace_of_surjective {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [HereditarilySeparableSpace X] {f : X → Y}
    (hf : Continuous f) (hsurj : Function.Surjective f) :
    HereditarilySeparableSpace Y := by
  refine ⟨fun T ↦ ?_⟩
  have : SeparableSpace (f ⁻¹' T) := HereditarilySeparableSpace.out (f ⁻¹' T)
  let g : (f ⁻¹' T) → T := fun a ↦ ⟨f a.val, a.prop⟩
  have hg_cont : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  have hg_surj : Function.Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hsurj y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hg_surj.denseRange.separableSpace hg_cont

/-- Product of a hereditarily separable space and a second-countable space is hereditarily
separable. -/
private theorem hereditarilySeparableSpace_prod_of_secondCountable {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y]
    [HereditarilySeparableSpace X] [SecondCountableTopology Y] :
    HereditarilySeparableSpace (X × Y) := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨ℬ, hℬcnt, -, hℬ⟩ := exists_countable_basis Y
  have : Countable ℬ := hℬcnt.to_subtype
  let proj : ℬ → Set X := fun B ↦ {x : X | ∃ y ∈ B.val, (x, y) ∈ S}
  have hsep : ∀ B : ℬ, SeparableSpace (proj B) :=
    fun B ↦ HereditarilySeparableSpace.out (proj B)
  have hexD : ∀ B : ℬ, ∃ D : Set (proj B), D.Countable ∧ Dense D :=
    fun B ↦ @exists_countable_dense (proj B) _ (hsep B)
  choose D hDcnt hDdense using hexD
  let pick : ∀ (B : ℬ) (d : D B), Y := fun B d ↦ d.val.prop.choose
  have hpick : ∀ (B : ℬ) (d : D B), pick B d ∈ B.val ∧ (d.val.val, pick B d) ∈ S :=
    fun B d ↦ d.val.prop.choose_spec
  let E : Set S :=
    ⋃ B : ℬ, (fun d : D B ↦ (⟨(d.val.val, pick B d), (hpick B d).2⟩ : S)) '' univ
  refine ⟨⟨E, ?_, ?_⟩⟩
  · refine countable_iUnion fun B ↦ ?_
    have : Countable (D B) := (hDcnt B).to_subtype
    exact countable_univ.image _
  · rw [dense_iff_inter_open]
    intro W hWo ⟨⟨⟨x, y⟩, hxyS⟩, hxyW⟩
    obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := isOpen_prod_iff.mp hW₀o x y hxyW
    obtain ⟨B₀, hB₀ℬ, hyB₀, hB₀V⟩ := hℬ.exists_subset_of_mem_open hyV hVo
    let B : ℬ := ⟨B₀, hB₀ℬ⟩
    have hxB : x ∈ proj B := ⟨y, hyB₀, hxyS⟩
    have hUo' : IsOpen ((Subtype.val : proj B → X) ⁻¹' U) := hUo.preimage continuous_subtypeVal
    obtain ⟨d, hdU, hdD⟩ := dense_iff_inter_open.mp (hDdense B) _ hUo' ⟨⟨x, hxB⟩, hxU⟩
    let p : S := ⟨(d.val, pick B ⟨d, hdD⟩), (hpick B ⟨d, hdD⟩).2⟩
    refine ⟨p, ?_, ?_⟩
    · exact hUV ⟨hdU, hB₀V (hpick B ⟨d, hdD⟩).1⟩
    · exact mem_iUnion.mpr ⟨B, ⟨d, hdD⟩, trivial, rfl⟩

/-- `X ⊕ Unit` inherits countable tightness from `X`. -/
private theorem countablyTightSpace_sum_unit {X : Type*} [TopologicalSpace X]
    [CountablyTightSpace X] : CountablyTightSpace (X ⊕ Unit) := by
  have hisOpen_inr : IsOpen ({Sum.inr ()} : Set (X ⊕ Unit)) := by
    have heq : ({Sum.inr ()} : Set (X ⊕ Unit)) = Sum.inr '' univ := by
      ext z; rcases z with x | ⟨⟩ <;> simp
    rw [heq]; exact isOpenMap_inr univ isOpen_univ
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | inr u =>
    cases u
    have hmem : Sum.inr () ∈ A := by
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz {Sum.inr ()} hisOpen_inr rfl
      exact mem_singleton_iff.mp hw1 ▸ hw2
    exact ⟨{Sum.inr ()}, singleton_subset_iff.mpr hmem,
      countable_singleton _, subset_closure rfl⟩
  | inl x =>
    have hxcl : x ∈ closure (Sum.inl ⁻¹' A) := by
      rw [mem_closure_iff]
      intro U hUo hxU
      obtain ⟨w, ⟨y, hyU, rfl⟩, hwA⟩ := mem_closure_iff.mp hz (Sum.inl '' U)
        (isOpenMap_inl U hUo) ⟨x, hxU, rfl⟩
      exact ⟨y, hyU, hwA⟩
    obtain ⟨C, hCA, hCcnt, hxC⟩ := CountablyTightSpace.out (Sum.inl ⁻¹' A) x hxcl
    exact ⟨Sum.inl '' C, image_subset_iff.mpr hCA, hCcnt.image Sum.inl,
      image_closure_subset_closure_image continuous_inl ⟨x, hxC, rfl⟩⟩

/-- `X ⊕ Unit` inherits sequential compactness from `X`. -/
private theorem seqCompactSpace_sum_unit {X : Type*} [TopologicalSpace X]
    [SeqCompactSpace X] : SeqCompactSpace (X ⊕ Unit) := by
  refine ⟨fun u _ ↦ ?_⟩
  by_cases hinf : (u ⁻¹' range Sum.inl).Infinite
  · have hne_n : ∀ k : ℕ, ∃ n ≥ k, ∃ x : X, u n = Sum.inl x := fun k ↦ by
      obtain ⟨n, hn, hge⟩ := hinf.exists_gt k
      rcases hn with ⟨x, hx⟩
      exact ⟨n, le_of_lt hge, x, hx.symm⟩
    let idx : ℕ → ℕ := Nat.rec (hne_n 0).choose fun _ prev ↦ (hne_n (prev + 1)).choose
    have hidx_strict : StrictMono idx := strictMono_nat_of_lt_succ fun n ↦
      Nat.lt_of_succ_le (hne_n (idx n + 1)).choose_spec.1
    have hidx_mem : ∀ n, ∃ x : X, u (idx n) = Sum.inl x := fun n ↦ by
      cases n with
      | zero => exact (hne_n 0).choose_spec.2
      | succ m => exact (hne_n (idx m + 1)).choose_spec.2
    choose v hv using hidx_mem
    obtain ⟨a, -, ψ, hψ, hlim⟩ := isSeqCompact_univ (x := v) (fun _ ↦ trivial)
    refine ⟨Sum.inl a, trivial, idx ∘ ψ, hidx_strict.comp hψ, ?_⟩
    have hcomp : u ∘ (idx ∘ ψ) = Sum.inl ∘ (v ∘ ψ) := by
      funext n; exact hv (ψ n)
    rw [hcomp]
    exact (continuous_inl.tendsto a).comp hlim
  · rw [Set.not_infinite] at hinf
    obtain ⟨N, hN⟩ := hinf.bddAbove
    refine ⟨Sum.inr (), trivial, fun k ↦ N + 1 + k,
      strictMono_nat_of_lt_succ (fun _ ↦ by omega),
      tendsto_const_nhds.congr fun k ↦ ?_⟩
    cases hu : u (N + 1 + k) with
    | inl x =>
      have hle : N + 1 + k ≤ N := hN ⟨x, hu.symm⟩
      omega
    | inr u₀ => cases u₀; exact hu.symm

/-- `X ⊕ Unit` inherits ccc from `X`. -/
private theorem ccc_sum_unit {X : Type*} [TopologicalSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (X ⊕ Unit)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hSo hSdisj
  let S₁ : Set (Set (X ⊕ Unit)) := {U ∈ S | (Sum.inl ⁻¹' U).Nonempty}
  let S₂ : Set (Set (X ⊕ Unit)) := {U ∈ S | Sum.inl ⁻¹' U = ∅}
  have hSsub : S ⊆ S₁ ∪ S₂ := fun U hUS ↦ by
    by_cases h : (Sum.inl ⁻¹' U).Nonempty
    · exact Or.inl ⟨hUS, h⟩
    · exact Or.inr ⟨hUS, Set.not_nonempty_iff_eq_empty.mp h⟩
  have hS₂cnt : S₂.Countable := by
    refine Set.Subsingleton.countable fun U hU V hV ↦ ?_
    by_contra hne
    obtain ⟨z, hzU⟩ := (hSo U hU.1).2
    obtain ⟨w, hwV⟩ := (hSo V hV.1).2
    cases z with
    | inl x =>
      have : x ∈ (∅ : Set X) := hU.2 ▸ hzU
      exact this
    | inr u =>
      cases u
      cases w with
      | inl y =>
        have : y ∈ (∅ : Set X) := hV.2 ▸ hwV
        exact this
      | inr v =>
        cases v
        exact Set.disjoint_left.mp (hSdisj hU.1 hV.1 hne) hzU hwV
  have hS₁cnt : S₁.Countable := by
    let f : Set (X ⊕ Unit) → Set X := fun U ↦ Sum.inl ⁻¹' U
    have hTcnt : (f '' S₁).Countable := hccc (f '' S₁)
      (by
        rintro _ ⟨U, hU, rfl⟩
        exact ⟨(hSo U hU.1).1.preimage continuous_inl, hU.2⟩)
      (by
        rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg f h)
        change Disjoint (Sum.inl ⁻¹' U) (Sum.inl ⁻¹' V)
        exact (hSdisj hU.1 hV.1 hUV).preimage Sum.inl)
    have hinj : InjOn f S₁ := by
      intro U hU V hV hEq
      change Sum.inl ⁻¹' U = Sum.inl ⁻¹' V at hEq
      by_contra hne
      obtain ⟨x, hxU⟩ := hU.2
      have hxV : x ∈ Sum.inl ⁻¹' V := hEq ▸ hxU
      exact Set.disjoint_left.mp (hSdisj hU.1 hV.1 hne) hxU hxV
    have : Countable (f '' S₁) := hTcnt.to_subtype
    have : Countable S₁ := Function.Injective.countable
      (f := fun U : S₁ ↦ (⟨f U.val, ⟨U.val, U.prop, rfl⟩⟩ : f '' S₁))
      (fun U V h ↦ Subtype.ext (hinj U.prop V.prop (congrArg Subtype.val h)))
    exact Set.to_countable S₁
  exact (hS₁cnt.union hS₂cnt).mono hSsub

/-- `X ⊕ Unit` inherits hereditary separability from `X`. -/
private theorem hereditarilySeparableSpace_sum_unit {X : Type*} [TopologicalSpace X]
    [HereditarilySeparableSpace X] : HereditarilySeparableSpace (X ⊕ Unit) := by
  refine ⟨fun S ↦ ?_⟩
  have hsepX : SeparableSpace (Sum.inl ⁻¹' S : Set X) :=
    HereditarilySeparableSpace.out (Sum.inl ⁻¹' S)
  obtain ⟨D₁, hD₁cnt, hD₁dense⟩ := @exists_countable_dense (Sum.inl ⁻¹' S) _ hsepX
  let E₁ : Set S := (fun a : (Sum.inl ⁻¹' S : Set X) ↦ (⟨Sum.inl a.val, a.prop⟩ : S)) '' D₁
  by_cases hpt : Sum.inr () ∈ S
  · let E : Set S := insert ⟨Sum.inr (), hpt⟩ E₁
    refine ⟨⟨E, (hD₁cnt.image _).insert _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro W hWo ⟨⟨z, hzS⟩, hzW⟩
    obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
    cases z with
    | inr u =>
      cases u
      exact ⟨⟨Sum.inr (), hpt⟩, hzW, Or.inl rfl⟩
    | inl x =>
      have hUo : IsOpen ((Subtype.val : (Sum.inl ⁻¹' S : Set X) → X) ⁻¹' (Sum.inl ⁻¹' W₀)) :=
        (hW₀o.preimage continuous_inl).preimage continuous_subtypeVal
      obtain ⟨a, haW, haD⟩ := dense_iff_inter_open.mp hD₁dense _ hUo ⟨⟨x, hzS⟩, hzW⟩
      exact ⟨⟨Sum.inl a.val, a.prop⟩, haW, Or.inr ⟨a, haD, rfl⟩⟩
  · refine ⟨⟨E₁, hD₁cnt.image _, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro W hWo ⟨⟨z, hzS⟩, hzW⟩
    obtain ⟨W₀, hW₀o, rfl⟩ := isOpen_induced_iff.mp hWo
    cases z with
    | inr u =>
      cases u
      exact (hpt hzS).elim
    | inl x =>
      have hUo : IsOpen ((Subtype.val : (Sum.inl ⁻¹' S : Set X) → X) ⁻¹' (Sum.inl ⁻¹' W₀)) :=
        (hW₀o.preimage continuous_inl).preimage continuous_subtypeVal
      obtain ⟨a, haW, haD⟩ := dense_iff_inter_open.mp hD₁dense _ hUo ⟨⟨x, hzS⟩, hzW⟩
      exact ⟨⟨Sum.inl a.val, a.prop⟩, haW, ⟨a, haD, rfl⟩⟩

/-- If `X` is `T2`, connected, and nontrivial, then `X ⊕ Unit` is neither zero-dimensional nor
preconnected. -/
private theorem not_zeroDim_and_not_preconnected_sum_unit {X : Type*} [TopologicalSpace X]
    [T2Space X] [Nontrivial X] (hconn : PreconnectedSpace X) :
    ¬ZeroDimensionalSpace (X ⊕ Unit) ∧ ¬PreconnectedSpace (X ⊕ Unit) := by
  constructor
  · intro hZD
    obtain ⟨x₁, x₂, hne⟩ := exists_pair_ne X
    obtain ⟨U, ⟨hUcl, hx₁U⟩, hUsub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hZD (Sum.inl x₁)).mem_iff.mp
      ((isClosed_singleton (x := Sum.inl x₂)).isOpen_compl.mem_nhds
        (by simpa only [mem_compl_iff, mem_singleton_iff, Sum.inl.injEq, ne_eq] using hne))
    let V : Set X := Sum.inl ⁻¹' U
    have hVcl : IsClopen V := hUcl.preimage continuous_inl
    rcases (preconnectedSpace_iff_clopen.mp hconn) V hVcl with hV0 | hV1
    · have : x₁ ∈ (∅ : Set X) := hV0 ▸ hx₁U
      exact this
    · have hx₂V : x₂ ∈ V := hV1 ▸ mem_univ x₂
      exact hUsub hx₂V rfl
  · intro hpc
    have hcl : IsClopen (range (Sum.inl : X → X ⊕ Unit)) :=
      ⟨isClosed_range_inl, isOpen_range_inl⟩
    rcases (preconnectedSpace_iff_clopen.mp hpc) _ hcl with h0 | h1
    · have : Sum.inl (Classical.arbitrary X) ∈ (∅ : Set (X ⊕ Unit)) := h0 ▸ ⟨_, rfl⟩
      exact this
    · have : Sum.inr () ∈ range (Sum.inl : X → X ⊕ Unit) := h1 ▸ mem_univ _
      rcases this with ⟨_, h⟩
      exact absurd h (by simp only [reduceCtorEq, not_false_eq_true])

/-- Any type with cardinality `> 𝔠` is nontrivial. -/
private theorem nontrivial_of_not_card_le_continuum {X : Type} (hcard : ¬(#X ≤ 𝔠)) :
    Nontrivial X := by
  by_contra h
  rw [not_nontrivial_iff_subsingleton] at h
  have h1 : #X ≤ 1 := Cardinal.le_one_iff_subsingleton.mpr h
  exact hcard (le_trans h1 (le_trans (le_of_lt Cardinal.one_lt_aleph0)
    Cardinal.aleph0_le_continuum))

/-- `SeparableSpace (X ⊕ Unit)` implies `SeparableSpace X`. -/
private theorem separableSpace_of_sum_unit {X : Type*} [TopologicalSpace X]
    (hsep : SeparableSpace (X ⊕ Unit)) : SeparableSpace X := by
  obtain ⟨D, hDcnt, hDdense⟩ := @exists_countable_dense (X ⊕ Unit) _ hsep
  refine ⟨⟨Sum.inl ⁻¹' D, hDcnt.preimage Sum.inl_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨z, ⟨y, hyU, rfl⟩, hzD⟩ :=
    dense_iff_inter_open.mp hDdense (Sum.inl '' U) (isOpenMap_inl U hUo) ⟨Sum.inl x, x, hxU, rfl⟩
  exact ⟨y, hyU, hzD⟩

end Helpers

/-! ## The topological cone `Cone X := (X × I) / (X × {0})` -/

section Cone

/-- Equivalence relation on `X × I` collapsing `X × {0}` to a single apex. -/
private def coneSetoid (X : Type*) : Setoid (X × I) where
  r p q := p = q ∨ (p.2 = 0 ∧ q.2 = 0)
  iseqv := ⟨fun _ ↦ Or.inl rfl,
    fun {p q} h ↦ h.elim (fun he ↦ Or.inl he.symm) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h2, h1⟩),
    fun {p q r} h1 h2 ↦ by
      rcases h1 with rfl | ⟨hp, hq⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hr⟩
        · exact Or.inr ⟨hp, hq⟩
        · exact Or.inr ⟨hp, hr⟩⟩

/-- The topological cone over `X`, collapsing `X × {0}` to a single point. -/
private def Cone (X : Type*) : Type _ := Quotient (coneSetoid X)

private instance instTopCone (X : Type*) [TopologicalSpace X] : TopologicalSpace (Cone X) :=
  inferInstanceAs (TopologicalSpace (Quotient (coneSetoid X)))

/-- The quotient projection `X × I → Cone X`. -/
private def coneMk {X : Type*} (p : X × I) : Cone X := Quotient.mk (coneSetoid X) p

/-- The apex of `Cone X`, defined whenever `X` is nonempty. -/
private noncomputable def coneApex {X : Type*} [Nonempty X] : Cone X :=
  coneMk (Classical.arbitrary X, 0)

variable {X : Type*}

private lemma surjective_coneMk : Function.Surjective (coneMk (X := X)) := Quotient.mk_surjective

private lemma coneMk_zero_eq [Nonempty X] (x : X) : coneMk (x, 0) = coneApex :=
  Quotient.sound (Or.inr ⟨rfl, rfl⟩)

private lemma coneMk_eq_iff {p q : X × I} :
    coneMk p = coneMk q ↔ p = q ∨ (p.2 = 0 ∧ q.2 = 0) :=
  Quotient.eq (r := coneSetoid X)

/-- For `ε > 0`, the open collar `{t : I | (t : ℝ) < ε}` gives an open neighbourhood of the apex. -/
private def coneCollar (ε : ℝ) : Set (Cone X) :=
  coneMk '' (univ ×ˢ {t : I | (t : ℝ) < ε})

private lemma preimage_coneCollar {ε : ℝ} (hε : 0 < ε) :
    coneMk ⁻¹' (coneCollar (X := X) ε) = univ ×ˢ {t : I | (t : ℝ) < ε} := by
  ext ⟨x, t⟩
  constructor
  · rintro ⟨⟨x', t'⟩, ⟨-, ht'⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨_, ht0⟩
    · cases h
      exact ⟨trivial, ht'⟩
    · refine ⟨trivial, ?_⟩
      change (t : ℝ) < ε
      have htv : (t : ℝ) = 0 := congrArg Subtype.val ht0
      rw [htv]
      exact hε
  · intro h
    exact ⟨(x, t), h, rfl⟩

private lemma apex_mem_coneCollar [Nonempty X] {ε : ℝ} (hε : 0 < ε) :
    coneApex ∈ coneCollar (X := X) ε :=
  ⟨(Classical.arbitrary X, 0), ⟨trivial, hε⟩, rfl⟩

variable [TopologicalSpace X]

private lemma continuous_coneMk : Continuous (coneMk (X := X)) := continuous_quot_mk

/-- Any open subset of `X × I` disjoint from `X × {0}` is saturated and descends to an open
subset of `Cone X`. -/
private lemma isOpen_image_coneMk_of_disjoint_base {S : Set (X × I)} (hSo : IsOpen S)
    (hdisj : ∀ p ∈ S, p.2 ≠ 0) : IsOpen (coneMk '' S) := by
  have hpre : coneMk ⁻¹' (coneMk '' S) = S := by
    ext p
    constructor
    · rintro ⟨q, hqS, hqp⟩
      rcases coneMk_eq_iff.mp hqp with rfl | ⟨hq0, _⟩
      · exact hqS
      · exact absurd hq0 (hdisj q hqS)
    · intro hpS
      exact ⟨p, hpS, rfl⟩
  change IsOpen (coneMk ⁻¹' (coneMk '' S))
  rw [hpre]
  exact hSo

private lemma isOpen_coneCollar {ε : ℝ} (hε : 0 < ε) : IsOpen (coneCollar (X := X) ε) := by
  change IsOpen (coneMk (X := X) ⁻¹' coneCollar (X := X) ε)
  rw [preimage_coneCollar hε]
  exact (isOpen_univ (X := X)).prod ((isOpen_Iio (a := ε)).preimage continuous_subtypeVal)

/-- Tube lemma at the apex: when `X` is compact, every open neighbourhood of `coneApex` contains
`coneCollar (1 / (n + 1))` for some `n : ℕ`. -/
private lemma exists_coneCollar_subset [CompactSpace X] [Nonempty X] {U : Set (Cone X)}
    (hUo : IsOpen U) (hap : coneApex ∈ U) :
    ∃ n : ℕ, coneCollar (X := X) (1 / ((n : ℝ) + 1)) ⊆ U := by
  have hWo : IsOpen (coneMk ⁻¹' U) := hUo.preimage continuous_coneMk
  have hpoint : ∀ x : X, ∃ (G : Set X) (ε : ℝ), IsOpen G ∧ x ∈ G ∧ 0 < ε ∧
      G ×ˢ {t : I | (t : ℝ) < ε} ⊆ coneMk ⁻¹' U := by
    intro x
    have hx0 : (x, (0 : I)) ∈ coneMk ⁻¹' U := by
      change coneMk (x, 0) ∈ U
      rw [coneMk_zero_eq]
      exact hap
    obtain ⟨G, H, hGo, hHo, hxG, h0H, hGH⟩ := isOpen_prod_iff.mp hWo x 0 hx0
    have hHnhds : H ∈ 𝓝 (0 : I) := hHo.mem_nhds h0H
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hHnhds
    refine ⟨G, ε, hGo, hxG, hε, ?_⟩
    rintro ⟨x', t⟩ ⟨hx'G, htε⟩
    refine hGH ⟨hx'G, hball ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, show ((0 : I) : ℝ) = 0 from rfl,
      sub_zero, abs_of_nonneg t.prop.1]
    exact htε
  choose G ε hGo hxG hε hsub using hpoint
  obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover G hGo
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hxG x⟩)
  let δ : ℝ := F.inf' (by
    by_contra h
    rw [Finset.not_nonempty_iff_eq_empty] at h
    have hx := hFcov (mem_univ (Classical.arbitrary X))
    simp only [h, Finset.notMem_empty, iUnion_of_empty, iUnion_empty, mem_empty_iff_false] at hx) ε
  have hδ : 0 < δ := (Finset.lt_inf'_iff _).mpr fun x _ ↦ hε x
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  refine ⟨n, ?_⟩
  rintro _ ⟨⟨x, t⟩, ⟨-, ht⟩, rfl⟩
  obtain ⟨y, hyF, hxy⟩ := mem_iUnion₂.mp (hFcov (mem_univ x))
  have hδy : δ ≤ ε y := Finset.inf'_le ε hyF
  have ht' : (t : ℝ) < 1 / ((n : ℝ) + 1) := ht
  exact hsub y ⟨hxy, lt_of_lt_of_le (lt_trans ht' hn) hδy⟩

private lemma compactSpace_cone [CompactSpace X] : CompactSpace (Cone X) := by
  constructor
  rw [← surjective_coneMk.range_eq]
  exact isCompact_range continuous_coneMk

private lemma t2Space_cone [T2Space X] : T2Space (Cone X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨⟨x₁, t₁⟩, rfl⟩ := surjective_coneMk a
  obtain ⟨⟨x₂, t₂⟩, rfl⟩ := surjective_coneMk b
  by_cases ht₁ : t₁ = 0
  · subst ht₁
    have ht₂ : t₂ ≠ 0 := fun h ↦ hab (coneMk_eq_iff.mpr (Or.inr ⟨rfl, h⟩))
    have ht₂pos : (0 : ℝ) < (t₂ : ℝ) := lt_of_le_of_ne t₂.prop.1 (Ne.symm (by
      intro h; exact ht₂ (Subtype.ext h)))
    let ε : ℝ := (t₂ : ℝ) / 2
    have hε : 0 < ε := half_pos ht₂pos
    refine ⟨coneCollar ε, coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}),
      isOpen_coneCollar hε, isOpen_image_coneMk_of_disjoint_base
        (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
        (fun p hp h0 ↦ by
          have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
          have : ε < (p.2 : ℝ) := hp.2
          linarith),
      ⟨(x₁, 0), ⟨trivial, hε⟩, rfl⟩, ⟨(x₂, t₂), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ?_⟩
    rw [Set.disjoint_left]
    rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
    rcases coneMk_eq_iff.mp hEq with h | ⟨hs₂0, _⟩
    · cases h
      have h1 : (s₁ : ℝ) < ε := hs₁
      have h2 : ε < (s₁ : ℝ) := hs₂
      linarith
    · have hs₂v : (s₂ : ℝ) = 0 := congrArg Subtype.val hs₂0
      have h2 : ε < (s₂ : ℝ) := hs₂
      linarith
  · by_cases ht₂ : t₂ = 0
    · subst ht₂
      have ht₁pos : (0 : ℝ) < (t₁ : ℝ) := lt_of_le_of_ne t₁.prop.1 (Ne.symm (by
        intro h; exact ht₁ (Subtype.ext h)))
      let ε : ℝ := (t₁ : ℝ) / 2
      have hε : 0 < ε := half_pos ht₁pos
      refine ⟨coneMk '' (univ ×ˢ {t : I | ε < (t : ℝ)}), coneCollar ε,
        isOpen_image_coneMk_of_disjoint_base
          (isOpen_univ.prod ((isOpen_Ioi (a := ε)).preimage continuous_subtypeVal))
          (fun p hp h0 ↦ by
            have hpv : (p.2 : ℝ) = 0 := congrArg Subtype.val h0
            have : ε < (p.2 : ℝ) := hp.2
            linarith),
        isOpen_coneCollar hε,
        ⟨(x₁, t₁), ⟨trivial, by dsimp [ε]; linarith⟩, rfl⟩, ⟨(x₂, 0), ⟨trivial, hε⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨⟨a₁, s₁⟩, ⟨-, hs₁⟩, rfl⟩ ⟨⟨a₂, s₂⟩, ⟨-, hs₂⟩, hEq⟩
      rcases coneMk_eq_iff.mp hEq with h | ⟨_, hs₁0⟩
      · cases h
        have h1 : ε < (s₁ : ℝ) := hs₁
        have h2 : (s₁ : ℝ) < ε := hs₂
        linarith
      · have hs₁v : (s₁ : ℝ) = 0 := congrArg Subtype.val hs₁0
        have h1 : ε < (s₁ : ℝ) := hs₁
        linarith
    · have hne : (x₁, t₁) ≠ (x₂, t₂) := fun h ↦ hab (congrArg coneMk h)
      obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation hne
      let U' := U ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      let V' := V ∩ (univ ×ˢ ({(0 : I)}ᶜ : Set I))
      have hU'o : IsOpen U' := hUo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      have hV'o : IsOpen V' := hVo.inter (isOpen_univ.prod isClosed_singleton.isOpen_compl)
      refine ⟨coneMk '' U', coneMk '' V',
        isOpen_image_coneMk_of_disjoint_base hU'o (fun _ hp ↦ hp.2.2),
        isOpen_image_coneMk_of_disjoint_base hV'o (fun _ hp ↦ hp.2.2),
        ⟨(x₁, t₁), ⟨h1U, trivial, ht₁⟩, rfl⟩, ⟨(x₂, t₂), ⟨h2V, trivial, ht₂⟩, rfl⟩, ?_⟩
      rw [Set.disjoint_left]
      rintro z ⟨p, hpU', rfl⟩ ⟨q, hqV', hEq⟩
      rcases coneMk_eq_iff.mp hEq with rfl | ⟨hq0, _⟩
      · exact Set.disjoint_left.mp hUV hpU'.1 hqV'.1
      · exact hqV'.2.2 hq0

private lemma preconnectedSpace_cone [Nonempty X] : PreconnectedSpace (Cone X) := by
  have hjoin : ∀ z : Cone X, Joined coneApex z := fun z ↦ by
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
    let mulI : I → I := fun s ↦ ⟨(s : ℝ) * (t : ℝ), ⟨mul_nonneg s.prop.1 t.prop.1,
      (mul_le_of_le_one_left t.prop.1 s.prop.2).trans t.prop.2⟩⟩
    refine ⟨{
      toFun := fun s ↦ coneMk (x, mulI s)
      continuous_toFun := continuous_coneMk.comp
        (continuous_const.prodMk ((continuous_subtypeVal.mul continuous_const).subtype_mk _))
      source' := by
        have h0 : mulI 0 = 0 := Subtype.ext (by simp only [Icc.coe_zero, zero_mul, mulI])
        simpa only [h0] using coneMk_zero_eq x
      target' := by
        have h1 : mulI 1 = t := Subtype.ext (by simp only [Icc.coe_one, one_mul, mulI])
        simp only [h1] }⟩
  have hpc : PathConnectedSpace (Cone X) :=
    { nonempty := ⟨coneApex⟩
      joined := fun x y ↦ (hjoin x).symm.trans (hjoin y) }
  exact hpc.connectedSpace.toPreconnectedSpace

/-- The top slice `x ↦ coneMk (x, 1)` is an embedding of `X` into `Cone X`. -/
private lemma isEmbedding_coneTop [CompactSpace X] [T2Space X] :
    IsEmbedding (fun x : X ↦ coneMk (x, 1)) := by
  have : T2Space (Cone X) := t2Space_cone
  have hcont : Continuous (fun x : X ↦ coneMk (x, 1)) :=
    continuous_coneMk.comp (continuous_id.prodMk continuous_const)
  have hinj : Function.Injective (fun x : X ↦ coneMk (x, 1)) := fun x₁ x₂ h ↦ by
    rcases coneMk_eq_iff.mp h with heq | ⟨h10, _⟩
    · exact congrArg Prod.fst heq
    · exact absurd h10 one_ne_zero
  exact hcont.isClosedEmbedding hinj |>.isEmbedding

private lemma countablyTightSpace_cone [CompactSpace X] [Nonempty X] [CountablyTightSpace X] :
    CountablyTightSpace (Cone X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
  by_cases ht : t = 0
  · subst ht
    rw [coneMk_zero_eq] at hz ⊢
    have hne : ∀ n : ℕ, (A ∩ coneCollar (1 / ((n : ℝ) + 1))).Nonempty := fun n ↦ by
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.mp hz (coneCollar (1 / ((n : ℝ) + 1)))
        (isOpen_coneCollar (by positivity)) (apex_mem_coneCollar (by positivity))
      exact ⟨w, hw2, hw1⟩
    choose a haA haC using hne
    refine ⟨range a, ?_, countable_range a, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact haA n
    · rw [mem_closure_iff]
      intro U hUo hapU
      obtain ⟨n, hn⟩ := exists_coneCollar_subset hUo hapU
      exact ⟨a n, hn (haC n), n, rfl⟩
  · have : CountablyTightSpace (X × I) := countablyTightSpace_prod_of_firstCountable
    let P : Set (X × I) := univ ×ˢ ({(0 : I)}ᶜ : Set I)
    have hPo : IsOpen P := isOpen_univ.prod isClosed_singleton.isOpen_compl
    have hpP : (x, t) ∈ P := ⟨trivial, ht⟩
    let B : Set (X × I) := coneMk ⁻¹' A ∩ P
    have hclB : (x, t) ∈ closure B := by
      rw [mem_closure_iff]
      intro W hWo hpW
      let W' := W ∩ P
      have hW'o : IsOpen W' := hWo.inter hPo
      have hUo : IsOpen (coneMk '' W') :=
        isOpen_image_coneMk_of_disjoint_base hW'o (fun _ hp ↦ hp.2.2)
      obtain ⟨w, ⟨q, hqW', rfl⟩, hwA⟩ := mem_closure_iff.mp hz (coneMk '' W') hUo
        ⟨(x, t), ⟨hpW, hpP⟩, rfl⟩
      exact ⟨q, hqW'.1, hwA, hqW'.2⟩
    obtain ⟨C, hCB, hCcnt, hclC⟩ := CountablyTightSpace.out B (x, t) hclB
    refine ⟨coneMk '' C, ?_, hCcnt.image coneMk, ?_⟩
    · rintro _ ⟨q, hqC, rfl⟩; exact (hCB hqC).1
    · exact image_closure_subset_closure_image continuous_coneMk ⟨(x, t), hclC, rfl⟩

/-- `Cone X` inherits ccc from `X` via a countable basis of `I`. -/
private lemma ccc_cone
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) :
    ∀ S : Set (Set (Cone X)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro S hSo hSdisj
  obtain ⟨ℬI, hℬIcnt, -, hℬI⟩ := exists_countable_basis I
  have : Countable ℬI := hℬIcnt.to_subtype
  have hrect : ∀ U : S, ∃ (G : Set X) (B : ℬI),
      IsOpen G ∧ G.Nonempty ∧ B.val.Nonempty ∧ G ×ˢ B.val ⊆ coneMk ⁻¹' U.val := fun U ↦ by
    obtain ⟨z, hzU⟩ := (hSo U.val U.prop).2
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_coneMk z
    have hpreo : IsOpen (coneMk ⁻¹' U.val) := (hSo U.val U.prop).1.preimage continuous_coneMk
    obtain ⟨G, H, hGo, hHo, hxG, htH, hGH⟩ := isOpen_prod_iff.mp hpreo x t hzU
    obtain ⟨B₀, hB₀ℬI, htB₀, hB₀H⟩ := hℬI.exists_subset_of_mem_open htH hHo
    exact ⟨G, ⟨B₀, hB₀ℬI⟩, hGo, ⟨x, hxG⟩, ⟨t, htB₀⟩,
      fun p hp ↦ hGH ⟨hp.1, hB₀H hp.2⟩⟩
  choose G B hGo hGne hBne hGBsub using hrect
  have hScnt_B : ∀ B₀ : ℬI, ({U : S | B U = B₀}).Countable := fun B₀ ↦ by
    let T : Set (Set X) := G '' {U : S | B U = B₀}
    have hTcnt : T.Countable := hccc T
      (by
        rintro _ ⟨U, -, rfl⟩
        exact ⟨hGo U, hGne U⟩)
      (by
        rintro _ ⟨U, hUB, rfl⟩ _ ⟨V, hVB, rfl⟩ hne
        have hUV : U.val ≠ V.val := fun h ↦ hne (congrArg G (Subtype.ext h))
        change Disjoint (G U) (G V)
        rw [Set.disjoint_left]
        intro x hxU hxV
        obtain ⟨t, htB⟩ := hBne U
        have htBV : t ∈ (B V).val := by rw [hVB, ← hUB]; exact htB
        have h1 : coneMk (x, t) ∈ U.val := hGBsub U ⟨hxU, htB⟩
        have h2 : coneMk (x, t) ∈ V.val := hGBsub V ⟨hxV, htBV⟩
        exact Set.disjoint_left.mp (hSdisj U.prop V.prop hUV) h1 h2)
    have hinj : InjOn G {U : S | B U = B₀} := by
      intro U hUB V hVB hEq
      by_contra hne
      obtain ⟨x, hxU⟩ := hGne U
      have hxV : x ∈ G V := hEq ▸ hxU
      obtain ⟨t, htB⟩ := hBne U
      have htBV : t ∈ (B V).val := by rw [hVB, ← hUB]; exact htB
      have h1 : coneMk (x, t) ∈ U.val := hGBsub U ⟨hxU, htB⟩
      have h2 : coneMk (x, t) ∈ V.val := hGBsub V ⟨hxV, htBV⟩
      exact Set.disjoint_left.mp (hSdisj U.prop V.prop (fun h ↦ hne (Subtype.ext h))) h1 h2
    have : Countable T := hTcnt.to_subtype
    have : Countable ({U : S | B U = B₀}) := Function.Injective.countable
      (f := fun U : {U : S | B U = B₀} ↦ (⟨G U.val, ⟨U.val, U.prop, rfl⟩⟩ : T))
      (fun U V h ↦ Subtype.ext (hinj U.prop V.prop (congrArg Subtype.val h)))
    exact Set.to_countable _
  have huniv : (univ : Set S) = ⋃ B₀ : ℬI, {U : S | B U = B₀} := by
    ext U; simp only [mem_univ, iUnion_coe_set, mem_iUnion, mem_ofPred_eq,
        exists_eq_subtype_mk_iff, exists_eq']
  have hSsub_cnt : (univ : Set S).Countable := by
    rw [huniv]; exact countable_iUnion hScnt_B
  have hrange : S = range (Subtype.val : S → Set (Cone X)) := by ext U; simp only [
      Subtype.range_coe_subtype, ofPred_mem_eq]
  rw [hrange]
  have : Countable S := countable_univ_iff.mp hSsub_cnt
  exact countable_range _

/-- `SeparableSpace (Cone X)` implies `SeparableSpace X`. -/
private lemma separableSpace_of_cone (hsep : SeparableSpace (Cone X)) : SeparableSpace X := by
  obtain ⟨D, hDcnt, hDdense⟩ := @exists_countable_dense (Cone X) _ hsep
  choose p hp using fun z : Cone X ↦ surjective_coneMk (X := X) z
  refine ⟨⟨(fun z ↦ (p z).1) '' D, hDcnt.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  let W : Set (Cone X) := coneMk '' (U ×ˢ {t : I | (1 / 2 : ℝ) < (t : ℝ)})
  have hWo : IsOpen W :=
    isOpen_image_coneMk_of_disjoint_base
      (hUo.prod ((isOpen_Ioi (a := (1 / 2 : ℝ))).preimage continuous_subtypeVal))
      (fun q hq h0 ↦ by
        have hqv : (q.2 : ℝ) = 0 := congrArg Subtype.val h0
        have : (1 / 2 : ℝ) < (q.2 : ℝ) := hq.2
        linarith)
  have hWne : W.Nonempty := ⟨coneMk (x, 1), (x, 1), ⟨hxU, by norm_num⟩, rfl⟩
  obtain ⟨z, ⟨⟨y, t⟩, ⟨hyU, ht⟩, hzyt⟩, hzD⟩ := dense_iff_inter_open.mp hDdense W hWo hWne
  have hEq : coneMk (p z) = coneMk (y, t) := (hp z).trans hzyt.symm
  rcases coneMk_eq_iff.mp hEq with hpEq | ⟨_, ht0⟩
  · exact ⟨(p z).1, hpEq ▸ hyU, z, hzD, rfl⟩
  · have htv : (t : ℝ) = 0 := congrArg Subtype.val ht0
    have : (1 / 2 : ℝ) < (t : ℝ) := ht
    linarith

/-- `SeparableSpace X` implies `SeparableSpace (Cone X)`. -/
private lemma separableSpace_cone [SeparableSpace X] : SeparableSpace (Cone X) :=
  surjective_coneMk.denseRange.separableSpace continuous_coneMk

/-- `HereditarilySeparableSpace X` implies `HereditarilySeparableSpace (Cone X)`. -/
private lemma hereditarilySeparableSpace_cone [HereditarilySeparableSpace X] :
    HereditarilySeparableSpace (Cone X) := by
  have : HereditarilySeparableSpace (X × I) :=
    hereditarilySeparableSpace_prod_of_secondCountable
  exact hereditarilySeparableSpace_of_surjective continuous_coneMk surjective_coneMk

end Cone

/-! ## Equivalence 1: `TBE-OP-5827` ↔ `TBE-OP-5826` -/

/-- `TBE-OP-5827 ↔ TBE-OP-5826`: connected vs. disconnected non-separable ccc countably tight
sequentially compact non-completely-normal compacta of cardinality `> 𝔠`. -/
theorem op5827_iff_op5826 :
    CompactProfile0001001000101100000000000001 ↔
      CompactProfile0001001000101100000000000000 := by
  constructor
  · rintro ⟨X, tX, hK, hT2, hcard, hnsep, hccc, hct, hsc, hncn, hconn⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nontrivial X := nontrivial_of_not_card_le_continuum hcard
    have ⟨hnzd, hnpc⟩ := not_zeroDim_and_not_preconnected_sum_unit hconn
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_, ?_, ccc_sum_unit hccc,
      countablyTightSpace_sum_unit, seqCompactSpace_sum_unit, ?_, hnzd, hnpc⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
    · exact fun h ↦ hnsep (separableSpace_of_sum_unit h)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · rintro ⟨X, tX, hK, hT2, hcard, hnsep, hccc, hct, hsc, hncn, -, -⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nonempty X := (nontrivial_of_not_card_le_continuum hcard).to_nonempty
    have : SeqCompactSpace (X × I) := seqCompactSpace_prod
    refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_, ?_, ccc_cone hccc,
      countablyTightSpace_cone,
      seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_,
      preconnectedSpace_cone⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
    · exact fun h ↦ hnsep (separableSpace_of_cone h)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)

/-! ## Equivalence 2: `TBE-OP-5845` ↔ `TBE-OP-5844` -/

/-- `TBE-OP-5845 ↔ TBE-OP-5844`: connected vs. disconnected separable countably tight sequentially
compact non-completely-normal non-hereditarily-separable compacta of cardinality `> 𝔠`. -/
theorem op5845_iff_op5844 :
    CompactProfile0001011000101100000000000001 ↔
      CompactProfile0001011000101100000000000000 := by
  constructor
  · rintro ⟨X, tX, hK, hT2, hcard, hsep, hct, hsc, hncn, hnhs, hconn⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeparableSpace X := hsep
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nontrivial X := nontrivial_of_not_card_le_continuum hcard
    have ⟨hnzd, hnpc⟩ := not_zeroDim_and_not_preconnected_sum_unit hconn
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_, inferInstance,
      countablyTightSpace_sum_unit, seqCompactSpace_sum_unit, ?_, ?_, hnzd, hnpc⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
    · exact fun h ↦ hnhs (hereditarilySeparableSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · rintro ⟨X, tX, hK, hT2, hcard, hsep, hct, hsc, hncn, hnhs, -, -⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeparableSpace X := hsep
    have : CountablyTightSpace X := hct
    have : SeqCompactSpace X := hsc
    have : Nonempty X := (nontrivial_of_not_card_le_continuum hcard).to_nonempty
    have : SeqCompactSpace (X × I) := seqCompactSpace_prod
    refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_, separableSpace_cone,
      countablyTightSpace_cone,
      seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_, ?_,
      preconnectedSpace_cone⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)
    · exact fun h ↦ hnhs (hereditarilySeparableSpace_of_isEmbedding isEmbedding_coneTop)

/-! ## Equivalence 3: `TBE-OP-5848` ↔ `TBE-OP-5847` -/

/-- `TBE-OP-5848 ↔ TBE-OP-5847`: connected vs. disconnected hereditarily separable sequentially
compact non-completely-normal compacta of cardinality `> 𝔠`. -/
theorem op5848_iff_op5847 :
    CompactProfile0001011000101100001000000001 ↔
      CompactProfile0001011000101100001000000000 := by
  constructor
  · rintro ⟨X, tX, hK, hT2, hcard, hsc, hncn, hhs, hconn⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeqCompactSpace X := hsc
    have : HereditarilySeparableSpace X := hhs
    have : Nontrivial X := nontrivial_of_not_card_le_continuum hcard
    have ⟨hnzd, hnpc⟩ := not_zeroDim_and_not_preconnected_sum_unit hconn
    refine ⟨X ⊕ Unit, inferInstance, inferInstance, inferInstance, ?_,
      seqCompactSpace_sum_unit, ?_, hereditarilySeparableSpace_sum_unit, hnzd, hnpc⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective Sum.inl_injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding (Y := X ⊕ Unit) IsEmbedding.inl)
  · rintro ⟨X, tX, hK, hT2, hcard, hsc, hncn, hhs, -, -⟩
    let : TopologicalSpace X := tX
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : SeqCompactSpace X := hsc
    have : HereditarilySeparableSpace X := hhs
    have : Nonempty X := (nontrivial_of_not_card_le_continuum hcard).to_nonempty
    have : SeqCompactSpace (X × I) := seqCompactSpace_prod
    refine ⟨Cone X, inferInstance, compactSpace_cone, t2Space_cone, ?_,
      seqCompactSpace_of_surjective continuous_coneMk surjective_coneMk, ?_,
      hereditarilySeparableSpace_cone, preconnectedSpace_cone⟩
    · intro hle
      exact hcard (le_trans (Cardinal.mk_le_of_injective isEmbedding_coneTop.injective) hle)
    · exact fun h ↦ hncn (completelyNormalSpace_of_isEmbedding isEmbedding_coneTop)

end TopologyByExample.OpenProblems.Solutions.AgyProfilesConeEquiv2

end _Consolidated_003

-- Source: AgyProfilesDomainEquiv2.lean
section _Consolidated_004

/-!
# Baire vs. non-Baire ZFC equivalences for non-Scott core-compact `d`-spaces
(`TBE-OP-6107` ↔ `TBE-OP-6106`, `TBE-OP-6159` ↔ `TBE-OP-6158`)

This module proves in ZFC two Baire-vs-non-Baire equivalences among core-compact, coherent,
non-compact, non-locally-compact, non-Scott, non-well-filtered `d`-spaces:

1. `op6107_iff_op6106` (`TBE-OP-6107` ↔ `TBE-OP-6106`): `¬TDSpace` profile.
2. `op6159_iff_op6158` (`TBE-OP-6159` ↔ `TBE-OP-6158`): `TDSpace ∧ ¬T1Space` profile.

In both cases:
- **Baire → non-Baire (`X ↦ X ⊕ NatCofinite`)**: taking the disjoint sum with `ℕ` in the cofinite
  topology destroys the Baire property (`⋂_n {n}ᶜ = ∅` is an empty intersection of dense open sets)
  while preserving `T0Space`, `TDSpace` (and `¬TDSpace`), `¬T1Space`, `DSpace`,
  `¬ScottTopologySpace`, `CoreCompactSpace` (every subset of `NatCofinite` is compact),
  `¬CompactSpace`, `¬LocallyCompactSpace`, `CoherentSpace`, `¬FirstCountableTopology`,
  `¬Countable`, `¬SecondCountableTopology`, and `¬WellFilteredSpace`.
- **Non-Baire → Baire (`X ↦ TopExt X`)**: adjoining an isolated dense specialisation top `top`
  (open sets `∅` and `{top} ∪ coe '' U` for `U` open in `X`) yields a Baire space while
  preserving `T0Space`, `TDSpace` (and `¬TDSpace`), `¬T1Space` (for nonempty `X`), `DSpace`,
  `¬ScottTopologySpace`, `CoreCompactSpace`, `¬CompactSpace`, `¬LocallyCompactSpace`,
  `CoherentSpace`, `¬FirstCountableTopology`, `¬Countable`, `¬SecondCountableTopology`,
  and `¬WellFilteredSpace`.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.DomainProfiles

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesDomainEquiv2

/-! ## Part 1: `NatCofinite` (`ℕ` with the cofinite topology) -/

section NatCofinite

/-- `NatCofinite` is `ℕ` equipped with the cofinite topology. -/
@[ext]
private structure NatCofinite : Type where
  val : ℕ

namespace NatCofinite

private instance instTop : TopologicalSpace NatCofinite where
  IsOpen U := U = ∅ ∨ Uᶜ.Finite
  isOpen_univ := Or.inr (by simp only [compl_univ, finite_empty])
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUf
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | hVf
      · exact Or.inl (inter_empty U)
      · exact Or.inr (by rw [compl_inter]; exact hUf.union hVf)
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U ≠ ∅
    · obtain ⟨U, hUS, hUne⟩ := hne
      have hUf : Uᶜ.Finite := (hS U hUS).resolve_left hUne
      refine Or.inr (hUf.subset ?_)
      rw [compl_subset_compl]
      exact subset_sUnion_of_mem hUS
    · push Not at hne
      exact Or.inl (sUnion_eq_empty.mpr hne)

private lemma t1Space_nc : T1Space NatCofinite := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  exact Or.inr (by rw [compl_compl]; exact finite_singleton x)

private lemma tdSpace_nc : TDSpace NatCofinite := by
  have : T1Space NatCofinite := t1Space_nc
  refine ⟨fun x ↦ ?_⟩
  exact ⟨univ, {x}, isOpen_univ, isClosed_singleton, by simp only [subset_univ, inf_of_le_right]⟩

private lemma dSpace_nc : DSpace NatCofinite := by
  have : T1Space NatCofinite := t1Space_nc
  refine ⟨inferInstance, fun D ⟨d, hd⟩ hdir ↦ ?_⟩
  have hsing : ∀ a ∈ D, a = d := fun a ha ↦ by
    obtain ⟨c, _, hac, hdc⟩ := hdir a ha d hd
    have h1 : a = c := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hac
    have h2 : d = c := by simpa only [SpecLE, finite_singleton, Finite.isClosed,
        IsClosed.closure_eq, mem_singleton_iff] using hdc
    exact h1.trans h2.symm
  refine ⟨d, ⟨fun a ha ↦ hsing a ha ▸ specLE_refl d, fun u hu ↦ hu d hd⟩, subset_closure hd⟩

private lemma isCompact_any (S : Set NatCofinite) : IsCompact S := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
  by_cases hSne : S.Nonempty
  · obtain ⟨x₀, hx₀⟩ := hSne
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hx₀)
    have hU0ne : U i₀ ≠ ∅ := fun h ↦ by rw [h] at hi₀; exact hi₀
    have hU0c : (U i₀)ᶜ.Finite := (hUo i₀).resolve_left hU0ne
    have hdiff : (S \ U i₀).Finite := hU0c.subset (fun _ hx ↦ hx.2)
    have hpick : ∀ x ∈ S \ U i₀, ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.mp (hcov hx.1)
    choose f hf using hpick
    let F : Finset _ := insert i₀ (hdiff.toFinset.attach.image fun p ↦
      f p.val (hdiff.mem_toFinset.mp p.prop))
    refine ⟨F, fun x hx ↦ ?_⟩
    by_cases hx0 : x ∈ U i₀
    · exact mem_biUnion (Finset.mem_insert_self i₀ _) hx0
    · have hxd : x ∈ S \ U i₀ := ⟨hx, hx0⟩
      have hmem : f x hxd ∈ F := Finset.mem_insert_of_mem (Finset.mem_image.mpr
        ⟨⟨x, hdiff.mem_toFinset.mpr hxd⟩, Finset.mem_attach _ _, rfl⟩)
      exact mem_biUnion hmem (hf x hxd)
  · rw [Set.not_nonempty_iff_eq_empty] at hSne
    subst hSne
    exact ⟨∅, by simp only [Finset.notMem_empty, iUnion_of_empty, iUnion_empty, Std.le_refl]⟩

private lemma coreCompact_nc : CoreCompactSpace NatCofinite :=
  ⟨fun U hUo x hxU ↦ ⟨U, hUo, hxU, subset_rfl, fun 𝒰 h𝒰o hcov ↦ by
    obtain ⟨t, ht⟩ := (isCompact_any U).elim_finite_subcover (fun W : 𝒰 ↦ W.val)
      (fun W ↦ h𝒰o W.val W.prop)
      (fun y hy ↦ by
        obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hy)
        exact mem_iUnion.mpr ⟨⟨W, hW𝒰⟩, hyW⟩)
    refine ⟨Subtype.val '' (t : Set 𝒰), ?_, t.finite_toSet.image _, fun y hy ↦ ?_⟩
    · rintro _ ⟨W, -, rfl⟩; exact W.prop
    · obtain ⟨W, hWt, hyW⟩ := mem_iUnion₂.mp (ht hy)
      exact mem_sUnion.mpr ⟨W.val, ⟨W, hWt, rfl⟩, hyW⟩⟩⟩

private lemma coherentSpace_nc : CoherentSpace NatCofinite :=
  ⟨fun K₁ K₂ _ _ _ _ ↦ isCompact_any (K₁ ∩ K₂)⟩

private lemma not_baireSpace_nc : ¬BaireSpace NatCofinite := by
  intro hB
  let U : ℕ → Set NatCofinite := fun n ↦ ({⟨n⟩} : Set NatCofinite)ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ Or.inr (by simp only [compl_compl, finite_singleton, U])
  have hUdense : ∀ n, Dense (U n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro V hVo ⟨x, hxV⟩
    have hVne : V ≠ ∅ := fun h ↦ by rw [h] at hxV; exact hxV
    have hVc : Vᶜ.Finite := hVo.resolve_left hVne
    have hfin : (insert (⟨n⟩ : NatCofinite) Vᶜ).Finite := hVc.insert _
    have hinf : (univ : Set NatCofinite).Infinite := by
      intro hfinU
      have hinj : Function.Injective (NatCofinite.mk : ℕ → NatCofinite) :=
        fun _ _ h ↦ by cases h; rfl
      exact Set.infinite_univ (hfinU.preimage hinj.injOn)
    obtain ⟨y, _, hy⟩ := (hinf.sdiff hfin).nonempty
    exact ⟨y, by_contra fun hyV ↦ hy (Or.inr hyV), fun hyEq ↦ hy (Or.inl hyEq)⟩
  have hinter := hB.baire_property U hUo hUdense
  have hempty : (⋂ n, U n) = ∅ := by
    ext ⟨k⟩
    simp only [mem_iInter, U, mem_compl_iff, mem_singleton_iff, mem_empty_iff_false, iff_false,
      not_forall, not_not]
    exact ⟨k, rfl⟩
  rw [hempty] at hinter
  obtain ⟨_, _, hz⟩ := dense_iff_inter_open.mp hinter univ isOpen_univ ⟨⟨0⟩, trivial⟩
  exact hz

end NatCofinite

end NatCofinite

/-! ## Part 2: Disjoint sum `X ⊕ Y` preservation lemmas -/

section DisjointSum

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private lemma t0Space_sum [T0Space X] [T0Space Y] : T0Space (X ⊕ Y) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | inl x =>
    cases b with
    | inl x' =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro U hUo
      have h := hab.mem_open_iff (isOpenMap_inl U hUo)
      simpa only [mem_image, Sum.inl.injEq, exists_eq_right] using h
    | inr y =>
      have := (hab.mem_open_iff (isOpenMap_inl univ isOpen_univ)).mp ⟨x, trivial, rfl⟩
      simp only [image_univ, mem_range, reduceCtorEq, exists_false] at this
  | inr y =>
    cases b with
    | inl x =>
      have := (hab.mem_open_iff (isOpenMap_inr univ isOpen_univ)).mp ⟨y, trivial, rfl⟩
      simp only [image_univ, mem_range, reduceCtorEq, exists_false] at this
    | inr y' =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro V hVo
      have h := hab.mem_open_iff (isOpenMap_inr V hVo)
      simpa only [mem_image, Sum.inr.injEq, exists_eq_right] using h

private lemma not_t1Space_sum_of_left (h : ¬T1Space X) : ¬T1Space (X ⊕ Y) :=
  fun _ ↦ h (IsEmbedding.inl (Y := Y)).t1Space

private lemma specLE_sum_iff {a b : X ⊕ Y} :
    SpecLE a b ↔ (∃ x₁ x₂, a = Sum.inl x₁ ∧ b = Sum.inl x₂ ∧ SpecLE x₁ x₂) ∨
      (∃ y₁ y₂, a = Sum.inr y₁ ∧ b = Sum.inr y₂ ∧ SpecLE y₁ y₂) := by
  rw [specLE_iff_forall_isOpen]
  cases a with
  | inl x₁ =>
    cases b with
    | inl x₂ =>
      constructor
      · intro h
        refine Or.inl ⟨x₁, x₂, rfl, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hx₁ ↦ ?_⟩
        obtain ⟨x, hxU, hxEq⟩ := h (Sum.inl '' U) (isOpenMap_inl U hUo) ⟨x₁, hx₁, rfl⟩
        exact Sum.inl_injective hxEq ▸ hxU
      · rintro (⟨_, _, h1, h2, hle⟩ | ⟨_, _, h1, _, _⟩)
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2
          intro W hWo hx₁
          exact specLE_iff_forall_isOpen.mp hle (Sum.inl ⁻¹' W) (hWo.preimage continuous_inl) hx₁
        · cases h1
    | inr y₂ =>
      constructor
      · intro h
        obtain ⟨_, _, hEq⟩ := h (Sum.inl '' univ) (isOpenMap_inl univ isOpen_univ)
          ⟨x₁, trivial, rfl⟩
        cases hEq
      · rintro (⟨_, _, _, h2, _⟩ | ⟨_, _, h1, _, _⟩)
        · cases h2
        · cases h1
  | inr y₁ =>
    cases b with
    | inl x₂ =>
      constructor
      · intro h
        obtain ⟨_, _, hEq⟩ := h (Sum.inr '' univ) (isOpenMap_inr univ isOpen_univ)
          ⟨y₁, trivial, rfl⟩
        cases hEq
      · rintro (⟨_, _, h1, _, _⟩ | ⟨_, _, _, h2, _⟩)
        · cases h1
        · cases h2
    | inr y₂ =>
      constructor
      · intro h
        refine Or.inr ⟨y₁, y₂, rfl, rfl, specLE_iff_forall_isOpen.mpr fun V hVo hy₁ ↦ ?_⟩
        obtain ⟨y, hyV, hyEq⟩ := h (Sum.inr '' V) (isOpenMap_inr V hVo) ⟨y₁, hy₁, rfl⟩
        exact Sum.inr_injective hyEq ▸ hyV
      · rintro (⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, hle⟩)
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2
          intro W hWo hy₁
          exact specLE_iff_forall_isOpen.mp hle (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) hy₁

private lemma isSaturated_sum_iff {K : Set (X ⊕ Y)} :
    IsSaturated K ↔ IsSaturated (Sum.inl ⁻¹' K) ∧ IsSaturated (Sum.inr ⁻¹' K) := by
  rw [isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE]
  constructor
  · intro h
    refine ⟨fun x₁ hx₁ x₂ hle ↦
        h (Sum.inl x₁) hx₁ (Sum.inl x₂) (specLE_sum_iff.mpr (Or.inl ⟨x₁, x₂, rfl, rfl, hle⟩)),
      fun y₁ hy₁ y₂ hle ↦
        h (Sum.inr y₁) hy₁ (Sum.inr y₂) (specLE_sum_iff.mpr (Or.inr ⟨y₁, y₂, rfl, rfl, hle⟩))⟩
  · rintro ⟨h1, h2⟩ a ha b hab
    rcases specLE_sum_iff.mp hab with ⟨x₁, x₂, rfl, rfl, h⟩ | ⟨y₁, y₂, rfl, rfl, h⟩
    · exact h1 x₁ ha x₂ h
    · exact h2 y₁ ha y₂ h

private lemma isCompact_sum_iff {K : Set (X ⊕ Y)} :
    IsCompact K ↔ IsCompact (Sum.inl ⁻¹' K) ∧ IsCompact (Sum.inr ⁻¹' K) := by
  have heq : K = (Sum.inl '' (Sum.inl ⁻¹' K)) ∪ (Sum.inr '' (Sum.inr ⁻¹' K)) := by
    ext z; cases z <;> simp
  constructor
  · intro hK
    have hc1 : IsCompact (Sum.inl '' (Sum.inl ⁻¹' K) : Set (X ⊕ Y)) := by
      have : (Sum.inl '' (Sum.inl ⁻¹' K) : Set (X ⊕ Y)) = K ∩ range Sum.inl := by
        ext z; cases z <;> simp
      rw [this]; exact hK.inter_right (isClosed_range_inl (Y := Y))
    have hc2 : IsCompact (Sum.inr '' (Sum.inr ⁻¹' K) : Set (X ⊕ Y)) := by
      have : (Sum.inr '' (Sum.inr ⁻¹' K) : Set (X ⊕ Y)) = K ∩ range Sum.inr := by
        ext z; cases z <;> simp
      rw [this]; exact hK.inter_right (isClosed_range_inr (X := X))
    exact ⟨(IsEmbedding.inl (Y := Y)).isCompact_iff.mpr hc1,
      (IsEmbedding.inr (X := X)).isCompact_iff.mpr hc2⟩
  · rintro ⟨h1, h2⟩
    rw [heq]
    exact (h1.image continuous_inl).union (h2.image continuous_inr)

private lemma tdSpace_sum_iff : TDSpace (X ⊕ Y) ↔ TDSpace X ∧ TDSpace Y := by
  constructor
  · intro hTD
    refine ⟨⟨fun x ↦ ?_⟩, ⟨fun y ↦ ?_⟩⟩
    · have := (hTD.isLocallyClosed_singleton (Sum.inl x)).preimage continuous_inl
      convert this using 1; ext a; simp only [mem_singleton_iff, mem_preimage, Sum.inl.injEq]
    · have := (hTD.isLocallyClosed_singleton (Sum.inr y)).preimage continuous_inr
      convert this using 1; ext b; simp only [mem_singleton_iff, mem_preimage, Sum.inr.injEq]
  · rintro ⟨hX, hY⟩
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | inl x =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hX.isLocallyClosed_singleton x
      refine ⟨Sum.inl '' U, Sum.inl '' F, isOpenMap_inl U hUo, isClosedMap_inl (Y := Y) F hFc, ?_⟩
      ext w
      cases w with
      | inr _ => simp only [mem_singleton_iff, reduceCtorEq, mem_inter_iff, mem_image, and_false,
          exists_false, and_self]
      | inl a =>
        have ha : a = x ↔ a ∈ U ∧ a ∈ F := by
          simpa only [mem_singleton_iff, mem_inter_iff,
              eq_iff_iff] using congrFun (congrArg Membership.mem hEq) a
        simpa only [mem_singleton_iff, Sum.inl_injective.eq_iff, mem_inter_iff, mem_image,
            exists_eq_right] using ha
    | inr y =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hY.isLocallyClosed_singleton y
      refine ⟨Sum.inr '' U, Sum.inr '' F, isOpenMap_inr U hUo, isClosedMap_inr (X := X) F hFc, ?_⟩
      ext w
      cases w with
      | inl _ => simp only [mem_singleton_iff, reduceCtorEq, mem_inter_iff, mem_image, and_false,
          exists_false, and_self]
      | inr b =>
        have hb : b = y ↔ b ∈ U ∧ b ∈ F := by
          simpa only [mem_singleton_iff, mem_inter_iff,
              eq_iff_iff] using congrFun (congrArg Membership.mem hEq) b
        simpa only [mem_singleton_iff, Sum.inr_injective.eq_iff, mem_inter_iff, mem_image,
            exists_eq_right] using hb

private lemma dSpace_sum [T0Space X] [T0Space Y] (hX : DSpace X) (hY : DSpace Y) :
    DSpace (X ⊕ Y) := by
  refine ⟨t0Space_sum, fun D ⟨z₀, hz₀⟩ hdir ↦ ?_⟩
  cases z₀ with
  | inl x₀ =>
    have hD_inl : ∀ z ∈ D, ∃ x, z = Sum.inl x := fun z hz ↦ by
      obtain ⟨c, _, hz₀c, hzc⟩ := hdir (Sum.inl x₀) hz₀ z hz
      rcases specLE_sum_iff.mp hz₀c with ⟨_, c₀, _, rfl, _⟩ | ⟨_, _, h, _, _⟩
      · rcases specLE_sum_iff.mp hzc with ⟨x, _, rfl, _, _⟩ | ⟨_, _, _, h, _⟩
        · exact ⟨x, rfl⟩
        · cases h
      · cases h
    let D₀ : Set X := Sum.inl ⁻¹' D
    have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
      obtain ⟨c, hcD, hac, hbc⟩ := hdir (Sum.inl a) ha (Sum.inl b) hb
      obtain ⟨c₀, rfl⟩ := hD_inl c hcD
      refine ⟨c₀, hcD, ?_, ?_⟩
      · rcases specLE_sum_iff.mp hac with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
        · cases h1
      · rcases specLE_sum_iff.mp hbc with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
        · cases h1
    obtain ⟨s₀, hs₀LUB, hs₀Cl⟩ := hX.exists_lub_and_mem_closure D₀ ⟨x₀, hz₀⟩ hD₀dir
    refine ⟨Sum.inl s₀, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
    · obtain ⟨x, rfl⟩ := hD_inl z hz
      exact specLE_sum_iff.mpr (Or.inl ⟨x, s₀, rfl, rfl, hs₀LUB.1 x hz⟩)
    · cases u with
      | inr y =>
        rcases specLE_sum_iff.mp (hu (Sum.inl x₀) hz₀) with ⟨_, _, _, h, _⟩ | ⟨_, _, h, _, _⟩ <;>
          cases h
      | inl u₀ =>
        refine specLE_sum_iff.mpr (Or.inl ⟨s₀, u₀, rfl, rfl, hs₀LUB.2 u₀ fun d hd ↦ ?_⟩)
        rcases specLE_sum_iff.mp (hu (Sum.inl d) hd) with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
        · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
        · cases h1
    · rw [mem_closure_iff] at hs₀Cl ⊢
      intro W hWo hsW
      obtain ⟨d, hdW, hdD₀⟩ := hs₀Cl (Sum.inl ⁻¹' W) (hWo.preimage continuous_inl) hsW
      exact ⟨Sum.inl d, hdW, hdD₀⟩
  | inr y₀ =>
    have hD_inr : ∀ z ∈ D, ∃ y, z = Sum.inr y := fun z hz ↦ by
      obtain ⟨c, _, hz₀c, hzc⟩ := hdir (Sum.inr y₀) hz₀ z hz
      rcases specLE_sum_iff.mp hz₀c with ⟨_, _, h, _, _⟩ | ⟨_, c₀, _, rfl, _⟩
      · cases h
      · rcases specLE_sum_iff.mp hzc with ⟨_, _, _, h, _⟩ | ⟨y, _, rfl, _, _⟩
        · cases h
        · exact ⟨y, rfl⟩
    let D₀ : Set Y := Sum.inr ⁻¹' D
    have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
      obtain ⟨c, hcD, hac, hbc⟩ := hdir (Sum.inr a) ha (Sum.inr b) hb
      obtain ⟨c₀, rfl⟩ := hD_inr c hcD
      refine ⟨c₀, hcD, ?_, ?_⟩
      · rcases specLE_sum_iff.mp hac with ⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, h⟩
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2; exact h
      · rcases specLE_sum_iff.mp hbc with ⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, h⟩
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2; exact h
    obtain ⟨s₀, hs₀LUB, hs₀Cl⟩ := hY.exists_lub_and_mem_closure D₀ ⟨y₀, hz₀⟩ hD₀dir
    refine ⟨Sum.inr s₀, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
    · obtain ⟨y, rfl⟩ := hD_inr z hz
      exact specLE_sum_iff.mpr (Or.inr ⟨y, s₀, rfl, rfl, hs₀LUB.1 y hz⟩)
    · cases u with
      | inl x =>
        rcases specLE_sum_iff.mp (hu (Sum.inr y₀) hz₀) with ⟨_, _, h, _, _⟩ | ⟨_, _, _, h, _⟩ <;>
          cases h
      | inr u₀ =>
        refine specLE_sum_iff.mpr (Or.inr ⟨s₀, u₀, rfl, rfl, hs₀LUB.2 u₀ fun d hd ↦ ?_⟩)
        rcases specLE_sum_iff.mp (hu (Sum.inr d) hd) with ⟨_, _, h1, _, _⟩ | ⟨_, _, h1, h2, h⟩
        · cases h1
        · cases Sum.inr_injective h1; cases Sum.inr_injective h2; exact h
    · rw [mem_closure_iff] at hs₀Cl ⊢
      intro W hWo hsW
      obtain ⟨d, hdW, hdD₀⟩ := hs₀Cl (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) hsW
      exact ⟨Sum.inr d, hdW, hdD₀⟩

private lemma scottTopology_left_of_sum (hS : ScottTopologySpace (X ⊕ Y)) :
    ScottTopologySpace X := by
  refine ⟨fun U ↦ ?_⟩
  have h1 : IsOpen (Sum.inl '' U : Set (X ⊕ Y)) ↔ IsOpen U :=
    ⟨fun h ↦ by simpa only [preimage_image_eq _ Sum.inl_injective] using h.preimage continuous_inl,
     isOpenMap_inl U⟩
  have h2 : IsScottOpenSpec (Sum.inl '' U : Set (X ⊕ Y)) ↔ IsScottOpenSpec U := by
    constructor
    · rintro ⟨hsat, hdir⟩
      have hUsat : IsSaturated U := by
        have := (isSaturated_sum_iff.mp hsat).1
        rwa [preimage_image_eq _ Sum.inl_injective] at this
      refine ⟨hUsat, fun D hDne hDdir s hsLUB hsU ↦ ?_⟩
      have hD'dir : DirectedOn SpecLE (Sum.inl '' D : Set (X ⊕ Y)) := by
        rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
        obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
        exact ⟨Sum.inl c, ⟨c, hc, rfl⟩,
          specLE_sum_iff.mpr (Or.inl ⟨a, c, rfl, rfl, hac⟩),
          specLE_sum_iff.mpr (Or.inl ⟨b, c, rfl, rfl, hbc⟩)⟩
      have hLUB' : IsSpecLUB (Sum.inl '' D : Set (X ⊕ Y)) (Sum.inl s) :=
        ⟨by rintro _ ⟨d, hd, rfl⟩; exact specLE_sum_iff.mpr (Or.inl ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
         fun u hu ↦ by
          obtain ⟨d₀, hd₀⟩ := hDne
          cases u with
          | inr y =>
            rcases specLE_sum_iff.mp (hu (Sum.inl d₀) ⟨d₀, hd₀, rfl⟩) with
              ⟨_, _, _, h, _⟩ | ⟨_, _, h, _, _⟩ <;> cases h
          | inl u₀ =>
            refine specLE_sum_iff.mpr (Or.inl ⟨s, u₀, rfl, rfl, hsLUB.2 u₀ fun d hd ↦ ?_⟩)
            rcases specLE_sum_iff.mp (hu (Sum.inl d) ⟨d, hd, rfl⟩) with
              ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
            · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
            · cases h1⟩
      obtain ⟨_, ⟨d, hd, rfl⟩, ⟨a, haU, haEq⟩⟩ :=
        hdir (Sum.inl '' D) (hDne.image _) hD'dir (Sum.inl s) hLUB' ⟨s, hsU, rfl⟩
      exact ⟨d, hd, Sum.inl_injective haEq ▸ haU⟩
    · rintro ⟨hUsat, hUdir⟩
      have hsat : IsSaturated (Sum.inl '' U : Set (X ⊕ Y)) := by
        refine isSaturated_sum_iff.mpr ⟨by rwa [preimage_image_eq _ Sum.inl_injective], ?_⟩
        have : (Sum.inr ⁻¹' (Sum.inl '' U : Set (X ⊕ Y))) = ∅ := by ext y; simp only [
            preimage_inr_image_inl, mem_empty_iff_false]
        rw [this]; exact isOpen_empty.isSaturated
      refine ⟨hsat, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩
      obtain ⟨s₀, hs₀U, rfl⟩ := hsW
      have hD_inl : ∀ z ∈ D, ∃ x, z = Sum.inl x := fun z hz ↦ by
        rcases specLE_sum_iff.mp (hsLUB.1 z hz) with ⟨x, _, rfl, _, _⟩ | ⟨_, _, _, h, _⟩
        · exact ⟨x, rfl⟩
        · cases h
      let D₀ : Set X := Sum.inl ⁻¹' D
      have hD₀ne : D₀.Nonempty := by
        obtain ⟨z, hz⟩ := hDne; obtain ⟨x, rfl⟩ := hD_inl z hz; exact ⟨x, hz⟩
      have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
        obtain ⟨c, hcD, hac, hbc⟩ := hDdir (Sum.inl a) ha (Sum.inl b) hb
        obtain ⟨c₀, rfl⟩ := hD_inl c hcD
        refine ⟨c₀, hcD, ?_, ?_⟩
        · rcases specLE_sum_iff.mp hac with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
        · rcases specLE_sum_iff.mp hbc with ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
      have hLUB₀ : IsSpecLUB D₀ s₀ := by
        refine ⟨fun d hd ↦ ?_, fun u hu ↦ ?_⟩
        · rcases specLE_sum_iff.mp (hsLUB.1 (Sum.inl d) hd) with
            ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
        · have hub : ∀ z ∈ D, SpecLE z (Sum.inl u) := fun z hz ↦ by
            obtain ⟨d, rfl⟩ := hD_inl z hz
            exact specLE_sum_iff.mpr (Or.inl ⟨d, u, rfl, rfl, hu d hz⟩)
          rcases specLE_sum_iff.mp (hsLUB.2 (Sum.inl u) hub) with
            ⟨_, _, h1, h2, h⟩ | ⟨_, _, h1, _, _⟩
          · cases Sum.inl_injective h1; cases Sum.inl_injective h2; exact h
          · cases h1
      obtain ⟨d, hdD₀, hdU⟩ := hUdir D₀ hD₀ne hD₀dir s₀ hLUB₀ hs₀U
      exact ⟨Sum.inl d, hdD₀, ⟨d, hdU, rfl⟩⟩
  rw [← h1, hS.isOpen_iff_isScottOpenSpec, h2]

private lemma coreCompact_sum (hX : CoreCompactSpace X) (hY : CoreCompactSpace Y) :
    CoreCompactSpace (X ⊕ Y) := by
  refine ⟨fun U hUo z hzU ↦ ?_⟩
  cases z with
  | inl x =>
    obtain ⟨V, hVo, hxV, hVU, hwb⟩ := hX.exists_wayBelowOpen _ (hUo.preimage continuous_inl) x hzU
    refine ⟨Sum.inl '' V, isOpenMap_inl V hVo, ⟨x, hxV, rfl⟩, image_subset_iff.mpr hVU,
      fun 𝒰 h𝒰o hcov ↦ ?_⟩
    obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ Sum.inl ⁻¹' W) '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact (h𝒰o W hW).preimage continuous_inl)
      (fun a ha ↦ by
        obtain ⟨W, hW𝒰, haW⟩ := mem_sUnion.mp (hcov ha)
        exact mem_sUnion.mpr ⟨Sum.inl ⁻¹' W, ⟨W, hW𝒰, rfl⟩, haW⟩)
    choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
    have := hℱ₀fin.to_subtype
    refine ⟨range (fun p : ℱ₀ ↦ g p.val p.property), ?_, finite_range _, ?_⟩
    · rintro _ ⟨p, rfl⟩; exact hg𝒰 p.val p.property
    · rintro _ ⟨a, haV, rfl⟩
      obtain ⟨W₀, hW₀, haW₀⟩ := mem_sUnion.mp (hℱ₀cov haV)
      refine mem_sUnion.mpr ⟨g W₀ hW₀, ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
      have hEq : Sum.inl ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
      have : a ∈ Sum.inl ⁻¹' g W₀ hW₀ := by rw [hEq]; exact haW₀
      exact this
  | inr y =>
    obtain ⟨V, hVo, hyV, hVU, hwb⟩ := hY.exists_wayBelowOpen _ (hUo.preimage continuous_inr) y hzU
    refine ⟨Sum.inr '' V, isOpenMap_inr V hVo, ⟨y, hyV, rfl⟩, image_subset_iff.mpr hVU,
      fun 𝒰 h𝒰o hcov ↦ ?_⟩
    obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ Sum.inr ⁻¹' W) '' 𝒰)
      (by rintro _ ⟨W, hW, rfl⟩; exact (h𝒰o W hW).preimage continuous_inr)
      (fun b hb ↦ by
        obtain ⟨W, hW𝒰, hbW⟩ := mem_sUnion.mp (hcov hb)
        exact mem_sUnion.mpr ⟨Sum.inr ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hbW⟩)
    choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
    have := hℱ₀fin.to_subtype
    refine ⟨range (fun p : ℱ₀ ↦ g p.val p.property), ?_, finite_range _, ?_⟩
    · rintro _ ⟨p, rfl⟩; exact hg𝒰 p.val p.property
    · rintro _ ⟨b, hbV, rfl⟩
      obtain ⟨W₀, hW₀, hbW₀⟩ := mem_sUnion.mp (hℱ₀cov hbV)
      refine mem_sUnion.mpr ⟨g W₀ hW₀, ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
      have hEq : Sum.inr ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
      have : b ∈ Sum.inr ⁻¹' g W₀ hW₀ := by rw [hEq]; exact hbW₀
      exact this

private lemma coherentSpace_sum (hX : CoherentSpace X) (hY : CoherentSpace Y) :
    CoherentSpace (X ⊕ Y) := by
  refine ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩
  exact isCompact_sum_iff.mpr
    ⟨hX.isCompact_inter _ _ (isCompact_sum_iff.mp hc1).1 (isSaturated_sum_iff.mp hs1).1
       (isCompact_sum_iff.mp hc2).1 (isSaturated_sum_iff.mp hs2).1,
     hY.isCompact_inter _ _ (isCompact_sum_iff.mp hc1).2 (isSaturated_sum_iff.mp hs1).2
       (isCompact_sum_iff.mp hc2).2 (isSaturated_sum_iff.mp hs2).2⟩

private lemma compactSpace_left_of_sum (h : CompactSpace (X ⊕ Y)) : CompactSpace X := by
  rw [← isCompact_univ_iff]
  exact (isCompact_sum_iff.mp h.isCompact_univ).1

private lemma locallyCompact_left_of_sum (hLC : LocallyCompactSpace (X ⊕ Y)) :
    LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  obtain ⟨K, hKnhds, hKU, hKcomp⟩ := hLC.local_compact_nhds (Sum.inl x) (Sum.inl '' U)
    ((isOpenMap_inl U hUo).mem_nhds ⟨x, hxU, rfl⟩)
  refine ⟨Sum.inl ⁻¹' K, continuous_inl.continuousAt.preimage_mem_nhds hKnhds,
    fun a ha ↦ ?_, (isCompact_sum_iff.mp hKcomp).1⟩
  obtain ⟨b, hbU, hEq⟩ := hKU ha
  exact Sum.inl_injective hEq ▸ hUs hbU

private lemma baireSpace_right_of_sum (hB : BaireSpace (X ⊕ Y)) : BaireSpace Y := by
  refine ⟨fun f hfo hfd ↦ ?_⟩
  let g : ℕ → Set (X ⊕ Y) := fun n ↦ (Sum.inl '' univ) ∪ (Sum.inr '' f n)
  have hgo : ∀ n, IsOpen (g n) := fun n ↦
    (isOpenMap_inl univ isOpen_univ).union (isOpenMap_inr (f n) (hfo n))
  have hgd : ∀ n, Dense (g n) := fun n ↦ by
    rw [dense_iff_inter_open]
    intro W hWo ⟨z, hzW⟩
    cases z with
    | inl x => exact ⟨Sum.inl x, hzW, Or.inl ⟨x, trivial, rfl⟩⟩
    | inr y =>
      obtain ⟨b, hbW, hbf⟩ := dense_iff_inter_open.mp (hfd n)
        (Sum.inr ⁻¹' W) (hWo.preimage continuous_inr) ⟨y, hzW⟩
      exact ⟨Sum.inr b, hbW, Or.inr ⟨b, hbf, rfl⟩⟩
  have hinter := hB.baire_property g hgo hgd
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨z, ⟨b, hbV, rfl⟩, hzg⟩ := dense_iff_inter_open.mp hinter
    (Sum.inr '' V) (isOpenMap_inr V hVo) (hVne.image Sum.inr)
  refine ⟨b, hbV, mem_iInter.mpr fun n ↦ ?_⟩
  rcases mem_iInter.mp hzg n with ⟨_, _, h⟩ | ⟨c, hcf, hEq⟩
  · cases h
  · exact Sum.inr_injective hEq ▸ hcf

private lemma wellFiltered_left_of_sum (hWF : WellFilteredSpace (X ⊕ Y)) : WellFilteredSpace X := by
  refine ⟨fun 𝒦 h𝒦ne h𝒦dir h𝒦cs U hUo hsub ↦ ?_⟩
  let 𝒦' : Set (Set (X ⊕ Y)) := (fun K ↦ Sum.inl '' K) '' 𝒦
  obtain ⟨K', ⟨K, hK𝒦, rfl⟩, hK'sub⟩ := hWF.exists_subset_of_sInter_subset 𝒦' (h𝒦ne.image _)
    (by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, h31, h32⟩ := h𝒦dir K₁ hK₁ K₂ hK₂
      exact ⟨Sum.inl '' K₃, ⟨K₃, hK₃, rfl⟩, image_mono h31, image_mono h32⟩)
    (by
      rintro _ ⟨K, hK, rfl⟩
      refine ⟨(h𝒦cs K hK).1.image continuous_inl, ?_⟩
      refine isSaturated_sum_iff.mpr
        ⟨by rw [preimage_image_eq _ Sum.inl_injective]; exact (h𝒦cs K hK).2, ?_⟩
      have : (Sum.inr ⁻¹' (Sum.inl '' K : Set (X ⊕ Y))) = ∅ := by ext y; simp only [
          preimage_inr_image_inl, mem_empty_iff_false]
      rw [this]; exact isOpen_empty.isSaturated)
    (Sum.inl '' U) (isOpenMap_inl U hUo)
    (by
      intro z hz
      obtain ⟨K₀, hK₀⟩ := h𝒦ne
      obtain ⟨x, _, rfl⟩ := hz (Sum.inl '' K₀) ⟨K₀, hK₀, rfl⟩
      have hx : x ∈ ⋂₀ 𝒦 := fun K hK ↦ by
        obtain ⟨a, haK, haEq⟩ := hz (Sum.inl '' K) ⟨K, hK, rfl⟩
        exact Sum.inl_injective haEq ▸ haK
      exact ⟨x, hsub hx, rfl⟩)
  exact ⟨K, hK𝒦, fun x hx ↦ by
    obtain ⟨a, haU, haEq⟩ := hK'sub ⟨x, hx, rfl⟩
    exact Sum.inl_injective haEq ▸ haU⟩

end DisjointSum

/-! ## Part 3: `TopExt X` (adjoining an isolated dense specialisation top `top`) -/

section TopExt

/-- `TopExt X` adjoins an isolated dense specialisation top `top` to `X`. -/
private inductive TopExt (X : Type) : Type
  | top : TopExt X
  | coe : X → TopExt X

namespace TopExt

private lemma coe_injective {X : Type} : Function.Injective (coe : X → TopExt X) :=
  fun _ _ h ↦ by injection h

@[instance_reducible]
private def instTop (X : Type) [TopologicalSpace X] : TopologicalSpace (TopExt X) where
  IsOpen U := U = ∅ ∨ (top ∈ U ∧ IsOpen (coe ⁻¹' U))
  isOpen_univ := Or.inr ⟨trivial, isOpen_univ⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUt, hUo⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨hVt, hVo⟩
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨⟨hUt, hVt⟩, hUo.inter hVo⟩
  isOpen_sUnion S hS := by
    by_cases hne : (⋃₀ S).Nonempty
    · obtain ⟨z, hz⟩ := hne
      obtain ⟨U, hUS, hzU⟩ := mem_sUnion.mp hz
      have htop : (top : TopExt X) ∈ ⋃₀ S := by
        rcases hS U hUS with rfl | ⟨hUt, _⟩
        · exact hzU.elim
        · exact mem_sUnion.mpr ⟨U, hUS, hUt⟩
      refine Or.inr ⟨htop, ?_⟩
      rw [preimage_sUnion]
      refine isOpen_biUnion fun V hVS ↦ ?_
      rcases hS V hVS with rfl | ⟨_, hVo⟩
      · exact isOpen_empty
      · exact hVo
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)

section TEProps

variable {X : Type} [TopologicalSpace X]

attribute [local instance] instTop

omit [TopologicalSpace X] in
private lemma preimage_coe_insert (U : Set X) :
    (coe : X → TopExt X) ⁻¹' insert top (coe '' U) = U := by
  ext x
  constructor
  · rintro (h | ⟨a, haU, haeq⟩)
    · cases h
    · exact coe_injective haeq ▸ haU
  · intro hx; exact Or.inr ⟨x, hx, rfl⟩

private lemma isOpen_insert {U : Set X} (hU : IsOpen U) :
    IsOpen (insert (top : TopExt X) (coe '' U)) :=
  Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩

private lemma isOpen_preimage_coe {U : Set (TopExt X)} (hU : IsOpen U) :
    IsOpen ((coe : X → TopExt X) ⁻¹' U) := by
  rcases hU with rfl | ⟨_, hUo⟩
  · exact isOpen_empty
  · exact hUo

private lemma isOpen_singleton_top : IsOpen ({(top : TopExt X)} : Set (TopExt X)) :=
  Or.inr ⟨rfl, by
    have : (coe : X → TopExt X) ⁻¹' {top} = ∅ := by ext x; simp only [mem_preimage,
        mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]
    rw [this]; exact isOpen_empty⟩

private lemma isClosedEmbedding_coe : IsClosedEmbedding (coe : X → TopExt X) := by
  have hcont : Continuous (coe : X → TopExt X) := by
    rw [continuous_def]; exact fun _ hU ↦ isOpen_preimage_coe hU
  have hcl : IsClosed (range (coe : X → TopExt X)) := by
    rw [← isOpen_compl_iff]
    have heq : (range (coe : X → TopExt X))ᶜ = {top} := by
      ext z; cases z with
      | top => exact ⟨fun _ ↦ rfl, fun _ ⟨_, h⟩ ↦ by cases h⟩
      | coe x => exact ⟨fun h ↦ (h ⟨x, rfl⟩).elim, fun h ↦ by cases h⟩
    rw [heq]; exact isOpen_singleton_top
  have hind : IsInducing (coe : X → TopExt X) := by
    rw [isInducing_iff]
    apply TopologicalSpace.ext
    funext U
    apply propext
    constructor
    · intro hUo
      exact ⟨insert top (coe '' U), isOpen_insert hUo, preimage_coe_insert U⟩
    · rintro ⟨V, hVo, rfl⟩
      exact isOpen_preimage_coe hVo
  exact ⟨⟨hind, coe_injective⟩, hcl⟩

private lemma baireSpace_te : BaireSpace (TopExt X) := by
  refine ⟨fun f hf_open hf_dense ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  have htopU : (top : TopExt X) ∈ U := by
    rcases hUo with rfl | ⟨hUt, _⟩
    · exact absurd rfl hUne.ne_empty
    · exact hUt
  refine ⟨top, htopU, mem_iInter.mpr fun n ↦ ?_⟩
  rcases hf_open n with hEq | ⟨hft, _⟩
  · obtain ⟨z, _, hz⟩ := dense_iff_inter_open.mp (hf_dense n) univ isOpen_univ ⟨top, trivial⟩
    rw [hEq] at hz; exact hz.elim
  · exact hft

private lemma t0Space_te [T0Space X] : T0Space (TopExt X) := by
  refine ⟨fun a b hab ↦ ?_⟩
  cases a with
  | top =>
    cases b with
    | top => rfl
    | coe y => cases (hab.mem_open_iff isOpen_singleton_top).mp rfl
  | coe x =>
    cases b with
    | top => cases (hab.mem_open_iff isOpen_singleton_top).mpr rfl
    | coe y =>
      congr 1
      apply Inseparable.eq
      rw [inseparable_iff_forall_isOpen]
      intro U hUo
      have h := hab.mem_open_iff (isOpen_insert hUo)
      constructor
      · intro hx
        rcases h.mp (Or.inr ⟨x, hx, rfl⟩) with h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU
      · intro hy
        rcases h.mpr (Or.inr ⟨y, hy, rfl⟩) with h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU

private lemma not_t1Space_te [Nonempty X] : ¬T1Space (TopExt X) := by
  intro hT1
  obtain ⟨x⟩ := ‹Nonempty X›
  have hopen : IsOpen ({(top : TopExt X)}ᶜ : Set (TopExt X)) := isClosed_singleton.isOpen_compl
  rcases hopen with hEq | ⟨hUt, _⟩
  · have : (coe x : TopExt X) ∈ ({(top : TopExt X)}ᶜ : Set (TopExt X)) := fun h ↦ by cases h
    rw [hEq] at this; exact this
  · exact hUt rfl

private lemma specLE_te_iff {a b : TopExt X} :
    SpecLE a b ↔ b = top ∨ ∃ x y, a = coe x ∧ b = coe y ∧ SpecLE x y := by
  rw [specLE_iff_forall_isOpen]
  cases b with
  | top =>
    constructor
    · intro _; exact Or.inl rfl
    · intro _ U hUo haU
      rcases hUo with rfl | ⟨hUt, _⟩
      · exact haU.elim
      · exact hUt
  | coe y =>
    cases a with
    | top =>
      constructor
      · intro h; cases (h {top} isOpen_singleton_top rfl)
      · rintro (h | ⟨_, _, h, _, _⟩) <;> cases h
    | coe x =>
      constructor
      · intro h
        refine Or.inr ⟨x, y, rfl, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hxU ↦ ?_⟩
        rcases h (insert top (coe '' U)) (isOpen_insert hUo) (Or.inr ⟨x, hxU, rfl⟩) with
          h1 | ⟨a, haU, haeq⟩
        · cases h1
        · exact coe_injective haeq ▸ haU
      · rintro (h | ⟨_, _, h1, h2, hxy⟩)
        · cases h
        · cases coe_injective h1; cases coe_injective h2
          intro U hUo hxU
          exact specLE_iff_forall_isOpen.mp hxy (coe ⁻¹' U) (isOpen_preimage_coe hUo) hxU

private lemma isSaturated_te_iff {K : Set (TopExt X)} :
    IsSaturated K ↔ K = ∅ ∨ (top ∈ K ∧ IsSaturated ((coe : X → TopExt X) ⁻¹' K)) := by
  rw [isSaturated_iff_forall_specLE, isSaturated_iff_forall_specLE]
  constructor
  · intro h
    by_cases hne : K.Nonempty
    · obtain ⟨a, ha⟩ := hne
      refine Or.inr ⟨h a ha top (specLE_te_iff.mpr (Or.inl rfl)), fun x hx y hxy ↦ ?_⟩
      exact h (coe x) hx (coe y) (specLE_te_iff.mpr (Or.inr ⟨x, y, rfl, rfl, hxy⟩))
    · exact Or.inl (Set.not_nonempty_iff_eq_empty.mp hne)
  · rintro (rfl | ⟨htop, hsat⟩) a ha b hab
    · exact ha.elim
    · rcases specLE_te_iff.mp hab with rfl | ⟨x, y, rfl, rfl, hxy⟩
      · exact htop
      · exact hsat x ha y hxy

private lemma isCompact_te_iff {K : Set (TopExt X)} :
    IsCompact K ↔ IsCompact ((coe : X → TopExt X) ⁻¹' K) := by
  constructor
  · intro hK
    have hK' : IsCompact (coe '' (coe ⁻¹' K)) := by
      have heq : (coe : X → TopExt X) '' (coe ⁻¹' K) = K ∩ range coe := by
        ext z
        cases z with
        | top => exact ⟨(by rintro ⟨_, _, h⟩; cases h), (by rintro ⟨_, _, h⟩; cases h)⟩
        | coe x => exact ⟨fun ⟨a, ha, h⟩ ↦ ⟨coe_injective h ▸ ha, x, rfl⟩,
            fun ⟨h, _⟩ ↦ ⟨x, h, rfl⟩⟩
      rw [heq]; exact hK.inter_right isClosedEmbedding_coe.isClosed_range
    exact isClosedEmbedding_coe.isEmbedding.isCompact_iff.mpr hK'
  · intro hK
    classical
    have hc : IsCompact (coe '' (coe ⁻¹' K)) := hK.image isClosedEmbedding_coe.continuous
    refine isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_
    obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hUo fun z hz ↦ by
      rcases hz with ⟨x, hx, rfl⟩; exact hcov hx
    by_cases htop : (top : TopExt X) ∈ K
    · obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov htop)
      refine ⟨insert i₀ t, fun z hz ↦ ?_⟩
      cases z with
      | top => exact mem_biUnion (Finset.mem_insert_self i₀ t) hi₀
      | coe x =>
        obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht ⟨x, hz, rfl⟩)
        exact mem_biUnion (Finset.mem_insert_of_mem hj) hxj
    · refine ⟨t, fun z hz ↦ ?_⟩
      cases z with
      | top => exact (htop hz).elim
      | coe x => exact ht ⟨x, hz, rfl⟩

private lemma tdSpace_te_iff : TDSpace (TopExt X) ↔ TDSpace X := by
  constructor
  · intro hTD
    refine ⟨fun x ↦ ?_⟩
    have := (hTD.isLocallyClosed_singleton (coe x)).preimage isClosedEmbedding_coe.continuous
    convert this using 1
    ext y; exact ⟨fun h ↦ h ▸ rfl, fun h ↦ coe_injective h⟩
  · intro hTD
    refine ⟨fun z ↦ ?_⟩
    cases z with
    | top => exact isOpen_singleton_top.isLocallyClosed
    | coe x =>
      obtain ⟨U, F, hUo, hFc, hEq⟩ := hTD.isLocallyClosed_singleton x
      refine ⟨insert top (coe '' U), coe '' F, isOpen_insert hUo,
        isClosedEmbedding_coe.isClosedMap F hFc, ?_⟩
      ext z
      cases z with
      | top => exact ⟨(by intro h; cases h), (by rintro ⟨_, _, _, h⟩; cases h)⟩
      | coe y =>
        have hy : y = x ↔ y ∈ U ∧ y ∈ F := by
          simpa only [mem_singleton_iff, mem_inter_iff,
              eq_iff_iff] using congrFun (congrArg Membership.mem hEq) y
        constructor
        · intro h
          cases coe_injective h
          have h1 := hy.mp rfl
          exact ⟨Or.inr ⟨x, h1.1, rfl⟩, ⟨x, h1.2, rfl⟩⟩
        · rintro ⟨h1, ⟨b, hbF, hbeq⟩⟩
          cases coe_injective hbeq
          rcases h1 with h | ⟨a, haU, haeq⟩
          · cases h
          · cases coe_injective haeq
            exact congrArg coe (hy.mpr ⟨haU, hbF⟩)

private lemma dSpace_te [T0Space X] (hD : DSpace X) : DSpace (TopExt X) := by
  refine ⟨t0Space_te, fun D hDne hDdir ↦ ?_⟩
  by_cases htopD : (top : TopExt X) ∈ D
  · exact ⟨top, ⟨fun _ _ ↦ specLE_te_iff.mpr (Or.inl rfl), fun u hu ↦ hu top htopD⟩,
      subset_closure htopD⟩
  · let D₀ : Set X := coe ⁻¹' D
    have hDeq : D = coe '' D₀ := by
      ext z
      cases z with
      | top => exact ⟨fun h ↦ (htopD h).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
      | coe a => exact ⟨fun h ↦ ⟨a, h, rfl⟩, fun ⟨b, hb, h⟩ ↦ coe_injective h ▸ hb⟩
    have hD₀ne : D₀.Nonempty := by
      obtain ⟨z, hz⟩ := hDne
      cases z with
      | top => exact (htopD hz).elim
      | coe a => exact ⟨a, hz⟩
    have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
      obtain ⟨c, hcD, hac, hbc⟩ := hDdir (coe a) ha (coe b) hb
      cases c with
      | top => exact (htopD hcD).elim
      | coe c₀ =>
        refine ⟨c₀, hcD, ?_, ?_⟩
        · rcases specLE_te_iff.mp hac with h | ⟨_, _, hx, hy, hxy⟩
          · cases h
          · cases coe_injective hx; cases coe_injective hy; exact hxy
        · rcases specLE_te_iff.mp hbc with h | ⟨_, _, hx, hy, hxy⟩
          · cases h
          · cases coe_injective hx; cases coe_injective hy; exact hxy
    obtain ⟨s₀, hs₀LUB, hs₀Cl⟩ := hD.exists_lub_and_mem_closure D₀ hD₀ne hD₀dir
    refine ⟨coe s₀, ⟨fun z hz ↦ ?_, fun u hu ↦ ?_⟩, ?_⟩
    · rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
      exact specLE_te_iff.mpr (Or.inr ⟨d, s₀, rfl, rfl, hs₀LUB.1 d hd⟩)
    · cases u with
      | top => exact specLE_te_iff.mpr (Or.inl rfl)
      | coe u₀ =>
        refine specLE_te_iff.mpr (Or.inr ⟨s₀, u₀, rfl, rfl, hs₀LUB.2 u₀ fun d hd ↦ ?_⟩)
        rcases specLE_te_iff.mp (hu (coe d) hd) with h | ⟨_, _, hx, hy, hxy⟩
        · cases h
        · cases coe_injective hx; cases coe_injective hy; exact hxy
    · rw [mem_closure_iff] at hs₀Cl ⊢
      intro U hUo hsU
      obtain ⟨d, hdU, hdD₀⟩ := hs₀Cl (coe ⁻¹' U) (isOpen_preimage_coe hUo) hsU
      exact ⟨coe d, hdU, hdD₀⟩

private lemma not_scottTopology_te (h : ¬ScottTopologySpace X) :
    ¬ScottTopologySpace (TopExt X) := by
  intro hSc
  by_cases hdir : ∃ D : Set X, D.Nonempty ∧ DirectedOn SpecLE D ∧ ¬∃ u : X, ∀ d ∈ D, SpecLE d u
  · obtain ⟨D, hDne, hDdir, hno⟩ := hdir
    have hsc := (hSc.isOpen_iff_isScottOpenSpec {top}).mp isOpen_singleton_top
    let D' : Set (TopExt X) := coe '' D
    have hD'dir : DirectedOn SpecLE D' := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
      exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_te_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
        specLE_te_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
    have hLUB : IsSpecLUB D' top := by
      refine ⟨fun _ _ ↦ specLE_te_iff.mpr (Or.inl rfl), fun u hu ↦ ?_⟩
      cases u with
      | top => exact specLE_refl top
      | coe u₀ =>
        exfalso
        refine hno ⟨u₀, fun d hd ↦ ?_⟩
        rcases specLE_te_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
        · cases h
        · cases coe_injective hx; cases coe_injective hy; exact hxy
    obtain ⟨_, ⟨d, _, rfl⟩, hz⟩ := hsc.2 D' (hDne.image _) hD'dir top hLUB rfl
    cases hz
  · push Not at hdir
    apply h
    refine ⟨fun U ↦ ?_⟩
    by_cases hU : U = ∅
    · subst hU
      exact ⟨fun _ ↦ ⟨isOpen_empty.isSaturated, fun _ _ _ _ _ he ↦ he.elim⟩,
        fun _ ↦ isOpen_empty⟩
    · let W : Set (TopExt X) := insert top (coe '' U)
      have hopen_iff : IsOpen W ↔ IsOpen U :=
        ⟨fun hWo ↦ by rw [← preimage_coe_insert U]; exact isOpen_preimage_coe hWo, isOpen_insert⟩
      have hsc_iff : IsScottOpenSpec W ↔ IsScottOpenSpec U := by
        constructor
        · rintro ⟨hWsat, hWdir⟩
          have hUsat : IsSaturated U := by
            rcases isSaturated_te_iff.mp hWsat with he | ⟨_, hpre⟩
            · exact absurd (he ▸ Or.inl rfl : (top : TopExt X) ∈ (∅ : Set (TopExt X))) id
            · rwa [preimage_coe_insert] at hpre
          refine ⟨hUsat, fun D hDne hDdir s hsLUB hsU ↦ ?_⟩
          let D' : Set (TopExt X) := coe '' D
          have hD'dir : DirectedOn SpecLE D' := by
            rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
            obtain ⟨c, hc, hac, hbc⟩ := hDdir a ha b hb
            exact ⟨coe c, ⟨c, hc, rfl⟩, specLE_te_iff.mpr (Or.inr ⟨a, c, rfl, rfl, hac⟩),
              specLE_te_iff.mpr (Or.inr ⟨b, c, rfl, rfl, hbc⟩)⟩
          have hLUB' : IsSpecLUB D' (coe s) :=
            ⟨by rintro _ ⟨d, hd, rfl⟩
                exact specLE_te_iff.mpr (Or.inr ⟨d, s, rfl, rfl, hsLUB.1 d hd⟩),
             fun u hu ↦ by
              cases u with
              | top => exact specLE_te_iff.mpr (Or.inl rfl)
              | coe u₀ =>
                refine specLE_te_iff.mpr (Or.inr ⟨s, u₀, rfl, rfl, hsLUB.2 u₀ fun d hd ↦ ?_⟩)
                rcases specLE_te_iff.mp (hu (coe d) ⟨d, hd, rfl⟩) with h | ⟨_, _, hx, hy, hxy⟩
                · cases h
                · cases coe_injective hx; cases coe_injective hy; exact hxy⟩
          obtain ⟨_, ⟨d, hd, rfl⟩, hzW⟩ :=
            hWdir D' (hDne.image _) hD'dir (coe s) hLUB' (Or.inr ⟨s, hsU, rfl⟩)
          rcases hzW with h1 | ⟨a, haU, haeq⟩
          · cases h1
          · exact ⟨d, hd, coe_injective haeq ▸ haU⟩
        · rintro ⟨hUsat, hUdir⟩
          have hWsat : IsSaturated W :=
            isSaturated_te_iff.mpr (Or.inr ⟨Or.inl rfl, by rwa [preimage_coe_insert]⟩)
          refine ⟨hWsat, fun D hDne hDdir s hsLUB hsW ↦ ?_⟩
          by_cases htopD : (top : TopExt X) ∈ D
          · exact ⟨top, htopD, Or.inl rfl⟩
          · let D₀ : Set X := coe ⁻¹' D
            have hDeq : D = coe '' D₀ := by
              ext z
              cases z with
              | top => exact ⟨fun h ↦ (htopD h).elim, fun ⟨_, _, h⟩ ↦ by cases h⟩
              | coe a => exact ⟨fun h ↦ ⟨a, h, rfl⟩, fun ⟨b, hb, h⟩ ↦ coe_injective h ▸ hb⟩
            have hD₀ne : D₀.Nonempty := by
              obtain ⟨z, hz⟩ := hDne
              cases z with
              | top => exact (htopD hz).elim
              | coe a => exact ⟨a, hz⟩
            have hD₀dir : DirectedOn SpecLE D₀ := fun a ha b hb ↦ by
              obtain ⟨c, hcD, hac, hbc⟩ := hDdir (coe a) ha (coe b) hb
              cases c with
              | top => exact (htopD hcD).elim
              | coe c₀ =>
                refine ⟨c₀, hcD, ?_, ?_⟩
                · rcases specLE_te_iff.mp hac with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy
                · rcases specLE_te_iff.mp hbc with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy
            cases s with
            | top =>
              obtain ⟨u₀, hu₀⟩ := hdir D₀ hD₀ne hD₀dir
              have hub : ∀ z ∈ D, SpecLE z (coe u₀) := fun z hz ↦ by
                rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
                exact specLE_te_iff.mpr (Or.inr ⟨d, u₀, rfl, rfl, hu₀ d hd⟩)
              rcases specLE_te_iff.mp (hsLUB.2 (coe u₀) hub) with h | ⟨_, _, h, _, _⟩ <;> cases h
            | coe s₀ =>
              have hs₀U : s₀ ∈ U := by
                rcases hsW with h | ⟨a, haU, haeq⟩
                · cases h
                · exact coe_injective haeq ▸ haU
              have hlub₀ : IsSpecLUB D₀ s₀ :=
                ⟨fun d hd ↦ by
                  rcases specLE_te_iff.mp (hsLUB.1 (coe d) hd) with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy,
                 fun u hu ↦ by
                  have hub : ∀ z ∈ D, SpecLE z (coe u) := fun z hz ↦ by
                    rw [hDeq] at hz; obtain ⟨d, hd, rfl⟩ := hz
                    exact specLE_te_iff.mpr (Or.inr ⟨d, u, rfl, rfl, hu d hd⟩)
                  rcases specLE_te_iff.mp (hsLUB.2 (coe u) hub) with h | ⟨_, _, hx, hy, hxy⟩
                  · cases h
                  · cases coe_injective hx; cases coe_injective hy; exact hxy⟩
              obtain ⟨d, hdD₀, hdU⟩ := hUdir D₀ hD₀ne hD₀dir s₀ hlub₀ hs₀U
              exact ⟨coe d, hdD₀, Or.inr ⟨d, hdU, rfl⟩⟩
      rw [← hopen_iff, hSc.isOpen_iff_isScottOpenSpec, hsc_iff]

private lemma coreCompact_te (hCC : CoreCompactSpace X) : CoreCompactSpace (TopExt X) := by
  refine ⟨fun U hUo z hzU ↦ ?_⟩
  rcases hUo with rfl | ⟨hUt, hpre⟩
  · exact hzU.elim
  · cases z with
    | top =>
      refine ⟨{top}, isOpen_singleton_top, rfl, singleton_subset_iff.mpr hUt,
        fun 𝒰 _ hcov ↦ ?_⟩
      obtain ⟨W, hW𝒰, hWt⟩ := mem_sUnion.mp (hcov hUt)
      exact ⟨{W}, singleton_subset_iff.mpr hW𝒰, finite_singleton _,
        fun w hw ↦ mem_sUnion.mpr ⟨W, mem_singleton _, (mem_singleton_iff.mp hw) ▸ hWt⟩⟩
    | coe x =>
      obtain ⟨V₀, hV₀o, hxV₀, hV₀U, hwb⟩ := hCC.exists_wayBelowOpen _ hpre x hzU
      refine ⟨insert top (coe '' V₀), isOpen_insert hV₀o, Or.inr ⟨x, hxV₀, rfl⟩,
        by rintro w (rfl | ⟨y, hy, rfl⟩)
           · exact hUt
           · exact hV₀U hy, fun 𝒰 h𝒰o hcov ↦ ?_⟩
      obtain ⟨ℱ₀, hℱ₀sub, hℱ₀fin, hℱ₀cov⟩ := hwb ((fun W ↦ coe ⁻¹' W) '' 𝒰)
        (by rintro _ ⟨W, hW, rfl⟩; exact isOpen_preimage_coe (h𝒰o W hW))
        (fun y hy ↦ by
          obtain ⟨W, hW𝒰, hyW⟩ := mem_sUnion.mp (hcov hy)
          exact mem_sUnion.mpr ⟨coe ⁻¹' W, ⟨W, hW𝒰, rfl⟩, hyW⟩)
      obtain ⟨W₁, hW₁𝒰, hW₁t⟩ := mem_sUnion.mp (hcov hUt)
      choose g hg𝒰 hgeq using fun W₀ (hW₀ : W₀ ∈ ℱ₀) ↦ hℱ₀sub hW₀
      let ℱ : Set (Set (TopExt X)) := insert W₁ (range (fun p : ℱ₀ ↦ g p.val p.property))
      have := hℱ₀fin.to_subtype
      refine ⟨ℱ, ?_, (finite_range _).insert W₁, ?_⟩
      · rintro W (rfl | ⟨p, rfl⟩)
        · exact hW₁𝒰
        · exact hg𝒰 p.val p.property
      · rintro w (rfl | ⟨y, hyV₀, rfl⟩)
        · exact mem_sUnion.mpr ⟨W₁, Or.inl rfl, hW₁t⟩
        · obtain ⟨W₀, hW₀, hyW₀⟩ := mem_sUnion.mp (hℱ₀cov hyV₀)
          refine mem_sUnion.mpr ⟨g W₀ hW₀, Or.inr ⟨⟨W₀, hW₀⟩, rfl⟩, ?_⟩
          have hEq : coe ⁻¹' g W₀ hW₀ = W₀ := hgeq W₀ hW₀
          have : y ∈ coe ⁻¹' g W₀ hW₀ := by rw [hEq]; exact hyW₀
          exact this

private lemma coherentSpace_te (hC : CoherentSpace X) : CoherentSpace (TopExt X) := by
  refine ⟨fun K₁ K₂ hc1 hs1 hc2 hs2 ↦ ?_⟩
  rcases isSaturated_te_iff.mp hs1 with rfl | ⟨_, hsat1⟩
  · simp only [empty_subset, inf_of_le_left, finite_empty, Finite.isCompact]
  · rcases isSaturated_te_iff.mp hs2 with rfl | ⟨_, hsat2⟩
    · simp only [empty_subset, inf_of_le_right, finite_empty, Finite.isCompact]
    · exact isCompact_te_iff.mpr (hC.isCompact_inter _ _ (isCompact_te_iff.mp hc1) hsat1
        (isCompact_te_iff.mp hc2) hsat2)

private lemma compactSpace_of_te (h : CompactSpace (TopExt X)) : CompactSpace X := by
  rw [← isCompact_univ_iff]
  simpa only [
      preimage_univ] using (isCompact_te_iff (K := (univ : Set (TopExt X)))).mp h.isCompact_univ

private lemma locallyCompact_of_te (hLC : LocallyCompactSpace (TopExt X)) :
    LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  obtain ⟨K, hKnhds, hKU, hKcomp⟩ := hLC.local_compact_nhds (coe x)
    (insert top (coe '' U)) ((isOpen_insert hUo).mem_nhds (Or.inr ⟨x, hxU, rfl⟩))
  refine ⟨coe ⁻¹' K, isClosedEmbedding_coe.continuous.continuousAt.preimage_mem_nhds hKnhds,
    fun y hy ↦ hUs ?_, isCompact_te_iff.mp hKcomp⟩
  rcases hKU hy with h | ⟨a, haU, haeq⟩
  · cases h
  · exact coe_injective haeq ▸ haU

private lemma wellFiltered_of_te (hWF : WellFilteredSpace (TopExt X)) : WellFilteredSpace X := by
  refine ⟨fun 𝒦 h𝒦ne h𝒦dir h𝒦cs U hUo hsub ↦ ?_⟩
  let lift : Set X → Set (TopExt X) := fun K ↦ insert top (coe '' K)
  obtain ⟨K', ⟨K, hK𝒦, rfl⟩, hK'sub⟩ := hWF.exists_subset_of_sInter_subset (lift '' 𝒦)
    (h𝒦ne.image lift)
    (by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, h31, h32⟩ := h𝒦dir K₁ hK₁ K₂ hK₂
      exact ⟨lift K₃, ⟨K₃, hK₃, rfl⟩, insert_subset_insert (image_mono h31),
        insert_subset_insert (image_mono h32)⟩)
    (by
      rintro _ ⟨K, hK, rfl⟩
      exact ⟨isCompact_te_iff.mpr (by rw [preimage_coe_insert]; exact (h𝒦cs K hK).1),
        isSaturated_te_iff.mpr
          (Or.inr ⟨Or.inl rfl, by rw [preimage_coe_insert]; exact (h𝒦cs K hK).2⟩)⟩)
    (lift U) (isOpen_insert hUo)
    (by
      intro z hz
      cases z with
      | top => exact Or.inl rfl
      | coe x =>
        have hx : x ∈ ⋂₀ 𝒦 := fun K hK ↦ by
          rcases hz (lift K) ⟨K, hK, rfl⟩ with h | ⟨a, haK, haEq⟩
          · cases h
          · exact coe_injective haEq ▸ haK
        exact Or.inr ⟨x, hsub hx, rfl⟩)
  refine ⟨K, hK𝒦, fun x hx ↦ ?_⟩
  rcases hK'sub (Or.inr ⟨x, hx, rfl⟩) with h | ⟨a, haU, haEq⟩
  · cases h
  · exact coe_injective haEq ▸ haU

end TEProps

end TopExt

end TopExt

/-! ## Part 4: The Two D4 `DomainProfiles` Baire Equivalences (`+240` points) -/

section Equivalences

private lemma nonempty_of_not_compactSpace {X : Type} [TopologicalSpace X]
    (h : ¬CompactSpace X) : Nonempty X := by
  by_contra hne
  rw [not_nonempty_iff] at hne
  exact h inferInstance

/-- `TBE-OP-6107 ↔ TBE-OP-6106`: Baire vs. non-Baire ZFC equivalence for non-`T_D`, non-Scott,
core-compact, coherent `d`-spaces via `X ⊕ NatCofinite` and `TopExt X`. -/
theorem op6107_iff_op6106 :
    DomainProfile00001000000100010000001 ↔ DomainProfile00001000000100010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, hNC, hNLC, hCoh, hN1, _, hNCnt, hN2, hNWF⟩
    have : T0Space NatCofinite := by
      have := NatCofinite.t1Space_nc; infer_instance
    refine ⟨X ⊕ NatCofinite, inferInstance,
      t0Space_sum,
      fun h ↦ hNTD (tdSpace_sum_iff.mp h).1,
      dSpace_sum hD NatCofinite.dSpace_nc,
      fun h ↦ hNSc (scottTopology_left_of_sum h),
      coreCompact_sum hCC NatCofinite.coreCompact_nc,
      fun h ↦ hNC (compactSpace_left_of_sum h),
      fun h ↦ hNLC (locallyCompact_left_of_sum h),
      coherentSpace_sum hCoh NatCofinite.coherentSpace_nc,
      fun h ↦ hN1 (IsEmbedding.inl (Y := NatCofinite)).firstCountableTopology,
      fun h ↦ NatCofinite.not_baireSpace_nc (baireSpace_right_of_sum h),
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X NatCofinite)),
      fun h ↦ hN2 (IsEmbedding.inl (Y := NatCofinite)).secondCountableTopology,
      fun h ↦ hNWF (wellFiltered_left_of_sum h)⟩
  · rintro ⟨X, _, hT0, hNTD, hD, hNSc, hCC, hNC, hNLC, hCoh, hN1, _, hNCnt, hN2, hNWF⟩
    let := TopExt.instTop X
    refine ⟨TopExt X, TopExt.instTop X,
      TopExt.t0Space_te,
      fun h ↦ hNTD (TopExt.tdSpace_te_iff.mp h),
      TopExt.dSpace_te hD,
      TopExt.not_scottTopology_te hNSc,
      TopExt.coreCompact_te hCC,
      fun h ↦ hNC (TopExt.compactSpace_of_te h),
      fun h ↦ hNLC (TopExt.locallyCompact_of_te h),
      TopExt.coherentSpace_te hCoh,
      fun h ↦ hN1 TopExt.isClosedEmbedding_coe.isEmbedding.firstCountableTopology,
      TopExt.baireSpace_te,
      fun h ↦ hNCnt (Function.Injective.countable TopExt.coe_injective),
      fun h ↦ hN2 TopExt.isClosedEmbedding_coe.isEmbedding.secondCountableTopology,
      fun h ↦ hNWF (TopExt.wellFiltered_of_te h)⟩

/-- `TBE-OP-6159 ↔ TBE-OP-6158`: Baire vs. non-Baire ZFC equivalence for `T_D`, non-`T_1`,
non-Scott, core-compact, coherent `d`-spaces via `X ⊕ NatCofinite` and `TopExt X`. -/
theorem op6159_iff_op6158 :
    DomainProfile10001000000100010000001 ↔ DomainProfile10001000000100010000000 := by
  constructor
  · rintro ⟨X, _, hT0, hTD, hNT1, hD, hCC, hNC, hNLC, hCoh, hN1, _, hNSc, hNCnt, hN2, hNWF⟩
    have : T0Space NatCofinite := by
      have := NatCofinite.t1Space_nc; infer_instance
    refine ⟨X ⊕ NatCofinite, inferInstance,
      t0Space_sum,
      tdSpace_sum_iff.mpr ⟨hTD, NatCofinite.tdSpace_nc⟩,
      not_t1Space_sum_of_left hNT1,
      dSpace_sum hD NatCofinite.dSpace_nc,
      coreCompact_sum hCC NatCofinite.coreCompact_nc,
      fun h ↦ hNC (compactSpace_left_of_sum h),
      fun h ↦ hNLC (locallyCompact_left_of_sum h),
      coherentSpace_sum hCoh NatCofinite.coherentSpace_nc,
      fun h ↦ hN1 (IsEmbedding.inl (Y := NatCofinite)).firstCountableTopology,
      fun h ↦ NatCofinite.not_baireSpace_nc (baireSpace_right_of_sum h),
      fun h ↦ hNSc (scottTopology_left_of_sum h),
      fun h ↦ hNCnt (Function.Injective.countable (@Sum.inl_injective X NatCofinite)),
      fun h ↦ hN2 (IsEmbedding.inl (Y := NatCofinite)).secondCountableTopology,
      fun h ↦ hNWF (wellFiltered_left_of_sum h)⟩
  · rintro ⟨X, _, hT0, hTD, _, hD, hCC, hNC, hNLC, hCoh, hN1, _, hNSc, hNCnt, hN2, hNWF⟩
    have : Nonempty X := nonempty_of_not_compactSpace hNC
    let := TopExt.instTop X
    refine ⟨TopExt X, TopExt.instTop X,
      TopExt.t0Space_te,
      TopExt.tdSpace_te_iff.mpr hTD,
      TopExt.not_t1Space_te,
      TopExt.dSpace_te hD,
      TopExt.coreCompact_te hCC,
      fun h ↦ hNC (TopExt.compactSpace_of_te h),
      fun h ↦ hNLC (TopExt.locallyCompact_of_te h),
      TopExt.coherentSpace_te hCoh,
      fun h ↦ hN1 TopExt.isClosedEmbedding_coe.isEmbedding.firstCountableTopology,
      TopExt.baireSpace_te,
      TopExt.not_scottTopology_te hNSc,
      fun h ↦ hNCnt (Function.Injective.countable TopExt.coe_injective),
      fun h ↦ hN2 TopExt.isClosedEmbedding_coe.isEmbedding.secondCountableTopology,
      fun h ↦ hNWF (TopExt.wellFiltered_of_te h)⟩

end Equivalences

end TopologyByExample.OpenProblems.Solutions.AgyProfilesDomainEquiv2

end _Consolidated_004

-- Source: AgyProfilesEquiv10.lean
section _Consolidated_005

/-!
# Equivalence of Kunen's and Arhangel'skii's homogeneous-product problems for zero-dimensional
compacta (`TBE-OP-0790` ↔ `TBE-OP-0400`)

This file proves in ZFC that Kunen's problem (`TBE-OP-0400`: every nonempty zero-dimensional
compact Hausdorff space `X` is a factor of a homogeneous compact Hausdorff product `X × Y`) is
equivalent to Arhangel'skii's problem (`TBE-OP-0790`: every nonempty zero-dimensional compact
Hausdorff space `X` is a factor of a homogeneous compact Hausdorff product `X × Z` with `Z` also
zero-dimensional).

Given a compact Hausdorff space `Y` such that `X × Y` is homogeneous, we pass to the space
`Z := ConnectedComponents Y` of connected components of `Y`:
1. By Šura-Bura's theorem (`connectedComponent_eq_iInter_isClopen`), every connected component of
   a compact Hausdorff space equals the intersection of all clopen sets containing it. Hence
   `ConnectedComponents Y` is compact, Hausdorff, and zero-dimensional (saturated clopen sets in
   `Y` descend to a clopen basis of `ConnectedComponents Y`).
2. Because `X` is zero-dimensional and Hausdorff, it is totally disconnected, so the connected
   component of `(x, y)` in `X × Y` is `{x} × connectedComponent y`. The quotient projection
   `ConnectedComponents (X × Y) → X × ConnectedComponents Y` is therefore a continuous bijection
   between compact Hausdorff spaces, hence a homeomorphism.
3. Every autohomeomorphism `h` of `X × Y` induces an autohomeomorphism of
   `ConnectedComponents (X × Y)`. Conjugating by the canonical homeomorphism shows that
   `X × ConnectedComponents Y` is homogeneous.
-/

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv10

open TopologyByExample
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
open TopologyByExample.OpenProblems.QagtPartQ1

section ConnectedComponentsCompact

variable {Y : Type*} [TopologicalSpace Y]

/-- A clopen set in any topological space is saturated with respect to connected components. -/
private lemma mem_isClopen_iff_of_connectedComponent_eq {C : Set Y} (hC : IsClopen C)
    {y₁ y₂ : Y} (h : connectedComponent y₁ = connectedComponent y₂) : y₁ ∈ C ↔ y₂ ∈ C := by
  have h12 : y₂ ∈ connectedComponent y₁ := h ▸ mem_connectedComponent
  constructor
  · intro hy₁
    by_contra hy₂
    have hsub : connectedComponent y₁ ⊆ C ∪ Cᶜ := fun _ _ ↦ em _
    rcases isPreconnected_connectedComponent.subset_or_subset hC.isOpen hC.compl.isOpen
      disjoint_compl_right hsub with hle | hle
    · exact hy₂ (hle h12)
    · exact hle mem_connectedComponent hy₁
  · intro hy₂
    by_contra hy₁
    have hsub : connectedComponent y₁ ⊆ C ∪ Cᶜ := fun _ _ ↦ em _
    rcases isPreconnected_connectedComponent.subset_or_subset hC.isOpen hC.compl.isOpen
      disjoint_compl_right hsub with hle | hle
    · exact hy₁ (hle mem_connectedComponent)
    · exact hle h12 hy₂

/-- The image of a clopen set in `ConnectedComponents Y` has preimage equal to the original set,
hence is clopen in the quotient topology. -/
private lemma isClopen_image_connectedComponents {C : Set Y} (hC : IsClopen C) :
    IsClopen (ConnectedComponents.mk '' C) := by
  have hpre : ConnectedComponents.mk ⁻¹' (ConnectedComponents.mk '' C) = C := by
    ext y
    constructor
    · rintro ⟨z, hzC, hzy⟩
      have hcc : connectedComponent z = connectedComponent y :=
        ConnectedComponents.coe_eq_coe.mp hzy
      exact (mem_isClopen_iff_of_connectedComponent_eq hC hcc).mp hzC
    · intro hyC
      exact ⟨y, hyC, rfl⟩
  constructor
  · rw [← isOpen_compl_iff]
    change IsOpen (ConnectedComponents.mk ⁻¹' (ConnectedComponents.mk '' C)ᶜ)
    rw [preimage_compl, hpre]
    exact hC.compl.isOpen
  · change IsOpen (ConnectedComponents.mk ⁻¹' (ConnectedComponents.mk '' C))
    rw [hpre]
    exact hC.isOpen

/-- The space of connected components of a compact space is compact. -/
private lemma compactSpace_connectedComponents [CompactSpace Y] :
    CompactSpace (ConnectedComponents Y) := by
  constructor
  rw [← ConnectedComponents.surjective_coe.range_eq]
  exact isCompact_range ConnectedComponents.continuous_coe

/-- By Šura-Bura's theorem, the space of connected components of a compact Hausdorff space is
Hausdorff. -/
private lemma t2Space_connectedComponents [CompactSpace Y] [T2Space Y] :
    T2Space (ConnectedComponents Y) := by
  refine ⟨fun c₁ c₂ hne ↦ ?_⟩
  obtain ⟨y₁, rfl⟩ := ConnectedComponents.surjective_coe c₁
  obtain ⟨y₂, rfl⟩ := ConnectedComponents.surjective_coe c₂
  have hnotmem : y₂ ∉ connectedComponent y₁ := fun h ↦
    hne (ConnectedComponents.coe_eq_coe.mpr (connectedComponent_eq h))
  rw [connectedComponent_eq_iInter_isClopen y₁] at hnotmem
  simp only [mem_iInter, not_forall] at hnotmem
  rcases hnotmem with ⟨C, hy₂C⟩
  have hUcl : IsClopen (ConnectedComponents.mk '' C.val) :=
    isClopen_image_connectedComponents C.prop.1
  refine ⟨ConnectedComponents.mk '' C.val, (ConnectedComponents.mk '' C.val)ᶜ,
    hUcl.isOpen, hUcl.compl.isOpen, ⟨y₁, C.prop.2, rfl⟩, ?_, disjoint_compl_right⟩
  rintro ⟨z, hzC, hzy⟩
  have hcc : connectedComponent z = connectedComponent y₂ :=
    ConnectedComponents.coe_eq_coe.mp hzy
  exact hy₂C ((mem_isClopen_iff_of_connectedComponent_eq C.prop.1 hcc).mp hzC)

/-- By Šura-Bura's theorem, the space of connected components of a compact Hausdorff space is
zero-dimensional (saturated clopen sets form a clopen basis). -/
private lemma zeroDimensionalSpace_connectedComponents [CompactSpace Y] [T2Space Y] :
    ZeroDimensionalSpace (ConnectedComponents Y) := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro c
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hUs, hUo, hcU⟩ := mem_nhds_iff.mp hs
    obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe c
    let W : Set Y := ConnectedComponents.mk ⁻¹' U
    have hWo : IsOpen W := hUo.preimage ConnectedComponents.continuous_coe
    have hcc_sub : connectedComponent y ⊆ W := by
      intro z hz
      change ConnectedComponents.mk z ∈ U
      rw [← ConnectedComponents.coe_eq_coe.mpr (connectedComponent_eq hz)]
      exact hcU
    have hWc_compact : IsCompact Wᶜ := hWo.isClosed_compl.isCompact
    let 𝒞 := {C : Set Y // IsClopen C ∧ y ∈ C}
    have hcov : Wᶜ ⊆ ⋃ C : 𝒞, C.valᶜ := by
      intro z hzW
      have hz_not : z ∉ connectedComponent y := fun hz ↦ hzW (hcc_sub hz)
      rw [connectedComponent_eq_iInter_isClopen y] at hz_not
      simp only [mem_iInter, not_forall] at hz_not
      rcases hz_not with ⟨C, hzC⟩
      exact mem_iUnion.mpr ⟨C, hzC⟩
    obtain ⟨F, hFcov⟩ := hWc_compact.elim_finite_subcover (fun C : 𝒞 ↦ C.valᶜ)
      (fun C ↦ C.prop.1.compl.isOpen) hcov
    let K : Set Y := ⋂ C ∈ F, C.val
    have hyK : y ∈ K := mem_iInter₂.mpr fun C _ ↦ C.prop.2
    have hKcl : IsClopen K := isClopen_biInter_finset fun C _ ↦ C.prop.1
    have hKW : K ⊆ W := by
      intro z hzK
      by_contra hzW
      obtain ⟨C, hCF, hzCc⟩ := mem_iUnion₂.mp (hFcov hzW)
      exact hzCc (mem_iInter₂.mp hzK C hCF)
    refine ⟨ConnectedComponents.mk '' K,
      ⟨isClopen_image_connectedComponents hKcl, ⟨y, hyK, rfl⟩⟩, ?_⟩
    rintro _ ⟨z, hzK, rfl⟩
    exact hUs (hKW hzK)
  · rintro ⟨V, ⟨hVcl, hcV⟩, hVs⟩
    exact Filter.mem_of_superset (hVcl.isOpen.mem_nhds hcV) hVs

/-- Functorial action of a homeomorphism on `ConnectedComponents`. -/
private def connectedComponentsHomeomorph {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    (h : A ≃ₜ B) : ConnectedComponents A ≃ₜ ConnectedComponents B where
  toFun := Quotient.lift (fun a ↦ ConnectedComponents.mk (h a)) fun a₁ a₂ hab ↦ by
    apply ConnectedComponents.coe_eq_coe.mpr
    have ha₂ : a₂ ∈ connectedComponent a₁ := by
      have : connectedComponent a₁ = connectedComponent a₂ := hab
      rw [this]
      exact mem_connectedComponent
    exact connectedComponent_eq (h.continuous.mapsTo_connectedComponent a₁ ha₂)
  invFun := Quotient.lift (fun b ↦ ConnectedComponents.mk (h.symm b)) fun b₁ b₂ hbb ↦ by
    apply ConnectedComponents.coe_eq_coe.mpr
    have hb₂ : b₂ ∈ connectedComponent b₁ := by
      have : connectedComponent b₁ = connectedComponent b₂ := hbb
      rw [this]
      exact mem_connectedComponent
    exact connectedComponent_eq (h.symm.continuous.mapsTo_connectedComponent b₁ hb₂)
  left_inv c := by
    obtain ⟨a, rfl⟩ := ConnectedComponents.surjective_coe c
    change ConnectedComponents.mk (h.symm (h a)) = ConnectedComponents.mk a
    simp only [Homeomorph.symm_apply_apply]
  right_inv c := by
    obtain ⟨b, rfl⟩ := ConnectedComponents.surjective_coe c
    change ConnectedComponents.mk (h (h.symm b)) = ConnectedComponents.mk b
    simp only [Homeomorph.apply_symm_apply]
  continuous_toFun := continuous_quot_lift _ (ConnectedComponents.continuous_coe.comp h.continuous)
  continuous_invFun :=
    continuous_quot_lift _ (ConnectedComponents.continuous_coe.comp h.symm.continuous)

/-- For a zero-dimensional compact Hausdorff space `X` and any compact Hausdorff space `Y`, the
canonical map `ConnectedComponents (X × Y) → X × ConnectedComponents Y` is a homeomorphism. -/
private noncomputable def connectedComponentsProdHomeomorph
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    [CompactSpace Y] [T2Space Y] :
    ConnectedComponents (X × Y) ≃ₜ X × ConnectedComponents Y := by
  have : CompactSpace (ConnectedComponents Y) := compactSpace_connectedComponents
  have : T2Space (ConnectedComponents Y) := t2Space_connectedComponents
  have : CompactSpace (ConnectedComponents (X × Y)) := compactSpace_connectedComponents
  have hX_td : TotallyDisconnectedSpace X := by
    refine ⟨fun S _ hS x₁ hx₁ x₂ hx₂ ↦ ?_⟩
    by_contra hne
    obtain ⟨U, ⟨hUcl, hx₁U⟩, hUsub⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp
        (inferInstance : ZeroDimensionalSpace X) x₁).mem_iff.mp
        ((isClosed_singleton (x := x₂)).isOpen_compl.mem_nhds (by simpa using hne))
    rcases hS.subset_or_subset hUcl.isOpen hUcl.compl.isOpen disjoint_compl_right
      (fun _ _ ↦ em _) with hle | hle
    · exact hUsub (hle hx₂) rfl
    · exact hle hx₁ hx₁U
  let fwd : ConnectedComponents (X × Y) → X × ConnectedComponents Y :=
    Quotient.lift (fun p : X × Y ↦ (p.1, ConnectedComponents.mk p.2)) fun p₁ p₂ hp ↦ by
      have hp₂ : p₂ ∈ connectedComponent p₁ := by
        have : connectedComponent p₁ = connectedComponent p₂ := hp
        rw [this]
        exact mem_connectedComponent
      have h1 : p₁.1 = p₂.1 := by
        have hpre : IsPreconnected (Prod.fst '' connectedComponent p₁) :=
          isPreconnected_connectedComponent.image Prod.fst continuous_fst.continuousOn
        exact hX_td.isTotallyDisconnected_univ _ (subset_univ _) hpre
          ⟨p₁, mem_connectedComponent, rfl⟩ ⟨p₂, hp₂, rfl⟩
      have h2 : ConnectedComponents.mk p₁.2 = ConnectedComponents.mk p₂.2 := by
        apply ConnectedComponents.coe_eq_coe.mpr
        exact connectedComponent_eq (continuous_snd.mapsTo_connectedComponent p₁ hp₂)
      exact Prod.ext h1 h2
  let bwd : X × ConnectedComponents Y → ConnectedComponents (X × Y) :=
    fun q ↦ Quotient.liftOn q.2 (fun y ↦ ConnectedComponents.mk (q.1, y)) fun y₁ y₂ hy ↦ by
      apply ConnectedComponents.coe_eq_coe.mpr
      have hy₂ : y₂ ∈ connectedComponent y₁ := by
        have : connectedComponent y₁ = connectedComponent y₂ := hy
        rw [this]
        exact mem_connectedComponent
      have hconn : IsPreconnected ((fun y : Y ↦ (q.1, y)) '' connectedComponent y₁) :=
        isPreconnected_connectedComponent.image _
          (continuous_const.prodMk continuous_id).continuousOn
      have hsub : (fun y : Y ↦ (q.1, y)) '' connectedComponent y₁ ⊆
          connectedComponent (q.1, y₁) :=
        hconn.subset_connectedComponent ⟨y₁, mem_connectedComponent, rfl⟩
      exact connectedComponent_eq (hsub ⟨y₂, hy₂, rfl⟩)
  let eqv : ConnectedComponents (X × Y) ≃ X × ConnectedComponents Y :=
    { toFun := fwd
      invFun := bwd
      left_inv := fun c ↦ by
        obtain ⟨⟨x, y⟩, rfl⟩ := ConnectedComponents.surjective_coe c
        rfl
      right_inv := fun ⟨x, cy⟩ ↦ by
        obtain ⟨y, rfl⟩ := ConnectedComponents.surjective_coe cy
        rfl }
  have hcont : Continuous eqv :=
    continuous_quot_lift _ (continuous_fst.prodMk (ConnectedComponents.continuous_coe.comp
      continuous_snd))
  exact Continuous.homeoOfEquivCompactToT2 (f := eqv) hcont

/-- If `X` is zero-dimensional compact Hausdorff, `Y` is compact Hausdorff, and `X × Y` is
homogeneous, then `X × ConnectedComponents Y` is homogeneous. -/
theorem isHomogeneous_prod_connectedComponents
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X] [ZeroDimensionalSpace X]
    [CompactSpace Y] [T2Space Y] (hHom : IsHomogeneousSpace (X × Y)) :
    IsHomogeneousSpace (X × ConnectedComponents Y) := by
  intro p₁ p₂
  obtain ⟨x₁, c₁⟩ := p₁
  obtain ⟨x₂, c₂⟩ := p₂
  obtain ⟨y₁, rfl⟩ := ConnectedComponents.surjective_coe c₁
  obtain ⟨y₂, rfl⟩ := ConnectedComponents.surjective_coe c₂
  obtain ⟨h, hh⟩ := hHom (x₁, y₁) (x₂, y₂)
  let φ : ConnectedComponents (X × Y) ≃ₜ X × ConnectedComponents Y :=
    connectedComponentsProdHomeomorph
  refine ⟨φ.symm.trans ((connectedComponentsHomeomorph h).trans φ), ?_⟩
  change φ (connectedComponentsHomeomorph h (φ.symm (x₁, ConnectedComponents.mk y₁))) =
    (x₂, ConnectedComponents.mk y₂)
  have hsym : φ.symm (x₁, ConnectedComponents.mk y₁) = ConnectedComponents.mk (x₁, y₁) := rfl
  rw [hsym]
  have hmap : connectedComponentsHomeomorph h (ConnectedComponents.mk (x₁, y₁)) =
      ConnectedComponents.mk (x₂, y₂) := by
    change ConnectedComponents.mk (h (x₁, y₁)) = ConnectedComponents.mk (x₂, y₂)
    rw [hh]
  rw [hmap]
  rfl

end ConnectedComponentsCompact

/-- Equivalence `TBE-OP-0790` ↔ `TBE-OP-0400`: Kunen's problem on whether every zero-dimensional
compact Hausdorff space is a factor of a homogeneous compactum is equivalent in ZFC to
Arhangel'skii's problem requiring the cofactor to be zero-dimensional as well. -/
theorem op0790_iff_op0400 :
    ArhangelskiiEveryZeroDimCompactHasHomogeneousProduct ↔
      KunenEveryZdCompactumFactorOfHomogeneous := by
  constructor
  · intro h X _ hne hK hT2 hZD
    obtain ⟨Z, tZ, hZne, hZK, hZT2, _, hHom⟩ := h X hne hK hT2 hZD
    exact ⟨Z, tZ, hZne, hZK, hZT2, hHom⟩
  · intro h X _ hne hK hT2 hZD
    obtain ⟨Y, tY, hYne, hYK, hYT2, hHom⟩ := h X hne hK hT2 hZD
    let : TopologicalSpace Y := tY
    have : Nonempty Y := hYne
    have : CompactSpace Y := hYK
    have : T2Space Y := hYT2
    have : CompactSpace X := hK
    have : T2Space X := hT2
    have : ZeroDimensionalSpace X := hZD
    refine ⟨ConnectedComponents Y, inferInstance,
      ⟨ConnectedComponents.mk (Classical.arbitrary Y)⟩,
      compactSpace_connectedComponents, t2Space_connectedComponents,
      zeroDimensionalSpace_connectedComponents,
      isHomogeneous_prod_connectedComponents hHom⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv10

end _Consolidated_005

-- Source: AgyProfilesWave12.lean
section _Consolidated_006

/-!
# Wave 12 ZFC `Curated100` Obstructions and Constructions

This module resolves seven `Curated100` frontier problems in ZFC across three
self-contained constructions and structural theorems:

1. **Completely normal preirreducible spaces are locally compact** (`TBE-OP-10162`,
   `TBE-OP-9931`, `TBE-OP-10961`, all disproved):
   In any `CompletelyNormalSpace` that is `PreirreducibleSpace` (with no separation
   axioms assumed), every open neighbourhood `W` of a point `x` contains an open
   neighbourhood `U` and a compact set `K` with `U ⊆ K ⊆ W`. Indeed, either `W` is
   the minimal open neighbourhood of `x` (hence compact), or some open `U ⊂ W` with
   `x ∈ U` misses a point `m ∈ W \ U`, in which case `K = U ∪ {m}` is compact because
   any open set `V ∋ m` must contain all of `U` (otherwise `y ∈ U \ V` and `m` have
   separated singletons `{y}` and `{m}`, yielding disjoint nonempty open
   neighbourhoods). Hence `LocallyCompactSpace`, `WeaklyLocallyCompactSpace`, and
   `CoreCompactSpace` all hold automatically.

2. **Nonempty finite subsets of `ℝ` with the upset topology** (`TBE-OP-10527` proved;
   also proves `op10170`; that problem is recorded by a separate pull request):
   On `X := {A : Finset ℝ // A.Nonempty}` with `U` open iff upward-closed under `⊆`,
   the space is `PreirreducibleSpace` (via `A ∪ B`), `MetacompactSpace` (the
   principal upsets `U_A = {B | A ⊆ B}` refine every open cover and are point-finite
   since `B.powerset` is finite), and neither `LindelofSpace` nor
   `SigmaCompactSpace` (the open cover `V_r = {B | r ∈ B}` indexed by `r : ℝ` has no
   countable subcover).

3. **Cocountable-tail extension of `βℕ`** (`TBE-OP-7442`, `TBE-OP-8702`,
   `TBE-OP-8737`, all proved):
   On `X := Ultrafilter ℕ ⊕ ℝ` with `U` open iff `U = ∅` or `inl ⁻¹' U` is open in
   `Ultrafilter ℕ` and `(inr ⁻¹' U)ᶜ` is countable, `inl : Ultrafilter ℕ → X` is a
   topological embedding, `X` is `PreirreducibleSpace` (any two cocountable subsets
   of `ℝ` intersect), and `X` is `SequentiallyDiscreteSpace` (via a direct proof
   that `Ultrafilter ℕ` has no nontrivial convergent sequences). Every sequentially
   discrete space is `TotallyPathDisconnectedSpace`, and a nontrivial preirreducible
   totally path-disconnected space cannot be `LocallyPathConnectedSpace`.
-/

open Filter Set Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesWave12

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ## Part 1: Completely normal preirreducible spaces are locally compact -/

section CompletelyNormalPreirreducible

variable {X : Type*} [TopologicalSpace X]

/-- In a completely normal preirreducible space, every open neighbourhood `W` of `x`
contains an open neighbourhood `U ⊆ W` of `x` and a compact set `K` with
`U ⊆ K ⊆ W`. -/
theorem exists_open_subset_compact_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X]
    (x : X) (W : Set X) (hWo : IsOpen W) (hxW : x ∈ W) :
    ∃ U K : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ K ∧ K ⊆ W ∧ IsCompact K := by
  by_cases hprop : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ U ⊆ W ∧ ∃ m ∈ W, m ∉ U
  · rcases hprop with ⟨U, hUo, hxU, hUW, m, hmW, hmU⟩
    refine ⟨U, U ∪ {m}, hUo, hxU, subset_union_left,
      union_subset hUW (singleton_subset_iff.mpr hmW), ?_⟩
    rw [isCompact_iff_finite_subcover]
    intro ι V hVo hcov
    have hm_cov : m ∈ ⋃ i, V i := hcov (Or.inr rfl)
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hm_cov
    refine ⟨{i₀}, ?_⟩
    rintro y hyK
    refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, ?_⟩
    rcases hyK with hyU | rfl
    · by_contra hyV
      have hsep1 : Disjoint (closure ({m} : Set X)) ({y} : Set X) := by
        rw [disjoint_singleton_right]
        intro hm_cl
        obtain ⟨z, hzU, hz_eq⟩ := mem_closure_iff.mp hm_cl U hUo hyU
        exact hmU (mem_singleton_iff.mp hz_eq ▸ hzU)
      have hsep2 : Disjoint ({m} : Set X) (closure ({y} : Set X)) := by
        rw [disjoint_singleton_left]
        intro hy_cl
        obtain ⟨z, hzV, hz_eq⟩ := mem_closure_iff.mp hy_cl (V i₀) (hVo i₀) hi₀
        exact hyV (mem_singleton_iff.mp hz_eq ▸ hzV)
      have hdisj : Disjoint (𝓝ˢ ({m} : Set X)) (𝓝ˢ ({y} : Set X)) :=
        CompletelyNormalSpace.completely_normal hsep1 hsep2
      rw [Filter.disjoint_iff] at hdisj
      rcases hdisj with ⟨s, hs, t, ht, hst⟩
      obtain ⟨G₁, hG₁o, hmG₁, hG₁s⟩ := mem_nhdsSet_iff_exists.mp hs
      obtain ⟨G₂, hG₂o, hyG₂, hG₂t⟩ := mem_nhdsSet_iff_exists.mp ht
      obtain ⟨z, _, hz₁, hz₂⟩ := PreirreducibleSpace.isPreirreducible_univ G₁ G₂ hG₁o hG₂o
        ⟨m, trivial, hmG₁ rfl⟩ ⟨y, trivial, hyG₂ rfl⟩
      exact Set.disjoint_left.mp hst (hG₁s hz₁) (hG₂t hz₂)
    · exact hi₀
  · refine ⟨W, W, hWo, hxW, Subset.rfl, Subset.rfl, ?_⟩
    rw [isCompact_iff_finite_subcover]
    intro ι V hVo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov hxW)
    refine ⟨{i₀}, ?_⟩
    intro y hyW
    refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, ?_⟩
    by_contra hyV
    exact hprop ⟨V i₀ ∩ W, (hVo i₀).inter hWo, ⟨hi₀, hxW⟩, inter_subset_right,
      y, hyW, fun h ↦ hyV h.1⟩

/-- Every completely normal preirreducible space is locally compact. -/
theorem locallyCompactSpace_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨W, hWs, hWo, hxW⟩ := mem_nhds_iff.mp hs
  obtain ⟨U, K, hUo, hxU, hUK, hKW, hKc⟩ :=
    exists_open_subset_compact_of_completelyNormal_preirreducible x W hWo hxW
  exact ⟨K, Filter.mem_of_superset (hUo.mem_nhds hxU) hUK, hKW.trans hWs, hKc⟩

/-- Every completely normal preirreducible space is core-compact. -/
theorem coreCompactSpace_of_completelyNormal_preirreducible
    [CompletelyNormalSpace X] [PreirreducibleSpace X] : CoreCompactSpace X := by
  refine ⟨fun W hWo x hxW ↦ ?_⟩
  obtain ⟨U, K, hUo, hxU, hUK, hKW, hKc⟩ :=
    exists_open_subset_compact_of_completelyNormal_preirreducible x W hWo hxW
  refine ⟨U, hUo, hxU, hUK.trans hKW, fun 𝒰 h𝒰o hcov ↦ ?_⟩
  obtain ⟨ℱ, hℱsub, hℱfin, hKcov⟩ := hKc.elim_finite_subcover_image (fun V hV ↦ h𝒰o V hV)
    (by rw [← sUnion_eq_biUnion]; exact hKW.trans hcov)
  refine ⟨ℱ, hℱsub, hℱfin, ?_⟩
  rw [sUnion_eq_biUnion]
  exact hUK.trans hKcov

/-- Disproof of `TBE-OP-10162`: every completely normal preirreducible space is locally compact. -/
theorem not_op10162 : ¬Curated100Frontier10162 := by
  rintro ⟨X, _, hCN, hPre, hnotLC⟩
  exact hnotLC locallyCompactSpace_of_completelyNormal_preirreducible

/-- Disproof of `TBE-OP-9931`: every completely normal preirreducible space is weakly locally
compact. -/
theorem not_op9931 : ¬Curated100Frontier9931 := by
  rintro ⟨X, _, hCN, hPre, hnotWLC⟩
  have : LocallyCompactSpace X := locallyCompactSpace_of_completelyNormal_preirreducible
  exact hnotWLC inferInstance

/-- Disproof of `TBE-OP-10961`: every completely normal preirreducible space is core-compact. -/
theorem not_op10961 : ¬Curated100Frontier10961 := by
  rintro ⟨X, _, hCN, hPre, hnotCC⟩
  exact hnotCC coreCompactSpace_of_completelyNormal_preirreducible

end CompletelyNormalPreirreducible

/-! ## Part 2: Nonempty finite subsets of `ℝ` with the upset topology -/

section NonemptyFinsetReal

/-- Nonempty finite subsets of `ℝ`, equipped with the upward-closed (Alexandrov upset) topology. -/
def NonemptyFinsetReal : Type := {A : Finset ℝ // A.Nonempty}

/-- The Alexandrov upset topology on `NonemptyFinsetReal`: `U` is open iff upward-closed under
inclusion. -/
@[instance_reducible]
def instTopNonemptyFinsetReal : TopologicalSpace NonemptyFinsetReal where
  IsOpen U := ∀ A ∈ U, ∀ B : NonemptyFinsetReal, A.val ⊆ B.val → B ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hU hV A hA B hAB := ⟨hU A hA.1 B hAB, hV A hA.2 B hAB⟩
  isOpen_sUnion _ hS A hA B hAB := by
    rcases mem_sUnion.mp hA with ⟨U, hUS, hAU⟩
    exact mem_sUnion.mpr ⟨U, hUS, hS U hUS A hAU B hAB⟩

attribute [local instance] instTopNonemptyFinsetReal

/-- `NonemptyFinsetReal` is preirreducible: any two nonempty open upsets meet at `A ∪ B`. -/
lemma preirreducible_nonemptyFinsetReal : PreirreducibleSpace NonemptyFinsetReal := by
  refine ⟨fun U V hUo hVo ⟨A, _, hAU⟩ ⟨B, _, hBV⟩ ↦ ?_⟩
  let C : NonemptyFinsetReal := ⟨A.val ∪ B.val, A.prop.mono Finset.subset_union_left⟩
  exact ⟨C, trivial, hUo A hAU C Finset.subset_union_left, hVo B hBV C Finset.subset_union_right⟩

/-- `NonemptyFinsetReal` is metacompact: the principal upsets `{B | A ⊆ B}` form a point-finite
open refinement of every open cover. -/
lemma metacompact_nonemptyFinsetReal : MetacompactSpace NonemptyFinsetReal := by
  refine ⟨fun 𝒰 h𝒰o h𝒰cov ↦ ?_⟩
  let prin : NonemptyFinsetReal → Set NonemptyFinsetReal := fun A ↦ {B | A.val ⊆ B.val}
  let 𝒱 : Set (Set NonemptyFinsetReal) := range prin
  have hprin_open : ∀ A : NonemptyFinsetReal, IsOpen (prin A) :=
    fun A B hAB C hBC ↦ hAB.trans hBC
  refine ⟨𝒱, ?_, ?_, ?_, ?_⟩
  · rintro v ⟨A, rfl⟩
    exact hprin_open A
  · ext B
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨prin B, ⟨B, rfl⟩, Subset.rfl⟩
  · intro B
    have hsub_fin : {A : NonemptyFinsetReal | A.val ⊆ B.val}.Finite := by
      refine (B.val.powerset.finite_toSet.preimage
        (fun A₁ _ A₂ _ h ↦ Subtype.ext h)).subset ?_
      intro A hAB
      exact Finset.mem_powerset.mpr hAB
    have himg_fin : (prin '' {A : NonemptyFinsetReal | A.val ⊆ B.val}).Finite :=
      hsub_fin.image prin
    refine (himg_fin.preimage (Subtype.val_injective.injOn)).subset ?_
    rintro ⟨v, ⟨A, rfl⟩⟩ hvB
    exact ⟨A, hvB, rfl⟩
  · rintro v ⟨A, rfl⟩
    have hAcov : A ∈ ⋃₀ 𝒰 := by rw [h𝒰cov]; trivial
    rcases mem_sUnion.mp hAcov with ⟨u, hu𝒰, hAu⟩
    exact ⟨u, hu𝒰, fun B hAB ↦ h𝒰o u hu𝒰 A hAu B hAB⟩

/-- `NonemptyFinsetReal` is not Lindelöf: `{B | r ∈ B}` (`r : ℝ`) has no countable subcover. -/
lemma not_lindelof_nonemptyFinsetReal : ¬LindelofSpace NonemptyFinsetReal := by
  intro hL
  let V : ℝ → Set NonemptyFinsetReal := fun r ↦ {B | r ∈ B.val}
  have hVo : ∀ r : ℝ, IsOpen (V r) := fun r A hA B hAB ↦ hAB hA
  have hcov : (univ : Set NonemptyFinsetReal) ⊆ ⋃ r : ℝ, V r := by
    intro B _
    obtain ⟨r, hr⟩ := B.prop
    exact mem_iUnion.mpr ⟨r, hr⟩
  obtain ⟨C, hCcnt, hCcov⟩ := hL.isLindelof_univ.elim_countable_subcover V hVo hcov
  have hnot_univ : C ≠ univ := fun h ↦ by
    rw [h] at hCcnt
    exact Cardinal.not_countable_real hCcnt
  obtain ⟨r₀, hr₀⟩ : ∃ r₀ : ℝ, r₀ ∉ C := by
    by_contra h
    push Not at h
    exact hnot_univ (eq_univ_iff_forall.mpr h)
  let B₀ : NonemptyFinsetReal := ⟨{r₀}, Finset.singleton_nonempty r₀⟩
  have hB₀ : B₀ ∈ ⋃ r ∈ C, V r := hCcov (mem_univ B₀)
  rcases mem_iUnion₂.mp hB₀ with ⟨r, hrC, hrB₀⟩
  exact hr₀ (Finset.mem_singleton.mp hrB₀ ▸ hrC)

/-- Proof of `TBE-OP-10170`: there exists a preirreducible metacompact non-Lindelöf space. -/
theorem op10170 : Curated100Frontier10170 :=
  ⟨NonemptyFinsetReal, instTopNonemptyFinsetReal, preirreducible_nonemptyFinsetReal,
    metacompact_nonemptyFinsetReal, not_lindelof_nonemptyFinsetReal⟩

/-- Proof of `TBE-OP-10527`: there exists a preirreducible metacompact non-`σ`-compact space. -/
theorem op10527 : Curated100Frontier10527 := by
  refine ⟨NonemptyFinsetReal, instTopNonemptyFinsetReal, preirreducible_nonemptyFinsetReal,
    metacompact_nonemptyFinsetReal, fun hSC ↦ ?_⟩
  have : SigmaCompactSpace NonemptyFinsetReal := hSC
  exact not_lindelof_nonemptyFinsetReal inferInstance

end NonemptyFinsetReal

/-! ## Part 3: Cocountable-tail extension of `βℕ` -/

section BetaNatCocountableTail

/-- Every convergent sequence in `Ultrafilter ℕ` is eventually constant. -/
theorem sequentiallyDiscrete_ultrafilterNat : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
  refine ⟨fun u p hup ↦ ?_⟩
  by_contra hnot
  rw [Filter.eventually_atTop] at hnot
  push Not at hnot
  have hstep : ∀ (N : ℕ) (P : Set ℕ), P ∉ p →
      ∃ (m : ℕ) (T : Set ℕ), N ≤ m ∧ T ∈ u m ∧ T ∉ p ∧ Disjoint P T := by
    intro N P hPp
    have hPc : Pᶜ ∈ p := (Ultrafilter.compl_mem_iff_notMem).mpr hPp
    have hUo : IsOpen {q : Ultrafilter ℕ | Pᶜ ∈ q} := ultrafilter_isOpen_basic Pᶜ
    have hmem : ∀ᶠ m in atTop, Pᶜ ∈ u m := hup (hUo.mem_nhds hPc)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hmem
    obtain ⟨m, hmge, hmne⟩ := hnot (max N M)
    have hPm : Pᶜ ∈ u m := hM m (le_trans (le_max_right N M) hmge)
    have hexB : ∃ B : Set ℕ, B ∈ u m ∧ B ∉ p := by
      by_contra hall
      push Not at hall
      refine hmne (Ultrafilter.ext fun B ↦ ⟨fun hB ↦ hall B hB, fun hBp ↦ ?_⟩)
      by_contra hBm
      have hBcm : Bᶜ ∈ u m := (Ultrafilter.compl_mem_iff_notMem).mpr hBm
      exact (Ultrafilter.compl_mem_iff_notMem.mp (hall Bᶜ hBcm)) hBp
    rcases hexB with ⟨B, hBm, hBp⟩
    refine ⟨m, B ∩ Pᶜ, le_trans (le_max_left N M) hmge, Filter.inter_mem hBm hPm, ?_, ?_⟩
    · intro hmem_p
      exact hBp (Filter.mem_of_superset hmem_p inter_subset_left)
    · rw [Set.disjoint_left]
      intro a haP haT
      exact haT.2 haP
  let State := {t : ℕ × Set ℕ × Set ℕ // t.2.1 ∈ u t.1 ∧ t.2.1 ∉ p ∧ t.2.2 ∉ p ∧
    t.2.1 ⊆ t.2.2}
  have hinit : ∃ s : State, True := by
    obtain ⟨m, T, _, hTm, hTp, _⟩ := hstep 0 ∅ (by simp)
    exact ⟨⟨(m, T, T), hTm, hTp, hTp, Subset.rfl⟩, trivial⟩
  have hnext : ∀ s : State, ∃ s' : State,
      s.val.1 < s'.val.1 ∧ Disjoint s.val.2.2 s'.val.2.1 ∧ s.val.2.2 ⊆ s'.val.2.2 := by
    intro s
    obtain ⟨m, T, hm, hTm, hTp, hdisj⟩ := hstep (s.val.1 + 1) s.val.2.2 s.prop.2.2.1
    have hunion_not : s.val.2.2 ∪ T ∉ p := by
      intro hmem
      rcases (Ultrafilter.union_mem_iff).mp hmem with h1 | h2
      · exact s.prop.2.2.1 h1
      · exact hTp h2
    refine ⟨⟨(m, T, s.val.2.2 ∪ T), hTm, hTp, hunion_not, subset_union_right⟩,
      Nat.lt_of_succ_le hm, hdisj, subset_union_left⟩
  let seq : ℕ → State := Nat.rec (Classical.choose hinit) (fun _ s ↦ Classical.choose (hnext s))
  let k : ℕ → ℕ := fun n ↦ (seq n).val.1
  let S : ℕ → Set ℕ := fun n ↦ (seq n).val.2.1
  let P : ℕ → Set ℕ := fun n ↦ (seq n).val.2.2
  have hk_strict : StrictMono k := strictMono_nat_of_lt_succ fun n ↦
    (Classical.choose_spec (hnext (seq n))).1
  have hP_mono : Monotone P := monotone_nat_of_le_succ fun n ↦
    (Classical.choose_spec (hnext (seq n))).2.2
  have hS_sub_P : ∀ n, S n ⊆ P n := fun n ↦ (seq n).prop.2.2.2
  have hS_disj : ∀ i j, i < j → Disjoint (S i) (S j) := by
    intro i j hij
    cases j with
    | zero => omega
    | succ m =>
      have him : i ≤ m := by omega
      have hdisj_m : Disjoint (P m) (S (m + 1)) :=
        (Classical.choose_spec (hnext (seq m))).2.1
      exact hdisj_m.mono_left ((hS_sub_P i).trans (hP_mono him))
  let E : Set ℕ := ⋃ j : ℕ, S (2 * j)
  rcases Ultrafilter.mem_or_compl_mem p E with hEp | hEcp
  · have hmem : ∀ᶠ m in atTop, E ∈ u m := hup ((ultrafilter_isOpen_basic E).mem_nhds hEp)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hmem
    have hge : M ≤ k (2 * M + 1) := le_trans (by dsimp; omega) (hk_strict.id_le (2 * M + 1))
    have hEu : E ∈ u (k (2 * M + 1)) := hM (k (2 * M + 1)) hge
    have hSu : S (2 * M + 1) ∈ u (k (2 * M + 1)) := (seq (2 * M + 1)).prop.1
    obtain ⟨a, haE, haS⟩ := (u (k (2 * M + 1))).nonempty_of_mem (Filter.inter_mem hEu hSu)
    obtain ⟨j, hj⟩ := mem_iUnion.mp haE
    rcases lt_or_gt_of_ne (show 2 * j ≠ 2 * M + 1 by omega) with hlt | hgt
    · exact Set.disjoint_left.mp (hS_disj _ _ hlt) hj haS
    · exact Set.disjoint_left.mp (hS_disj _ _ hgt) haS hj
  · have hmem : ∀ᶠ m in atTop, Eᶜ ∈ u m := hup ((ultrafilter_isOpen_basic Eᶜ).mem_nhds hEcp)
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp hmem
    have hge : M ≤ k (2 * M) := le_trans (by dsimp only [id_eq]; omega) (hk_strict.id_le (2 * M))
    have hEcu : Eᶜ ∈ u (k (2 * M)) := hM (k (2 * M)) hge
    have hSu : S (2 * M) ∈ u (k (2 * M)) := (seq (2 * M)).prop.1
    obtain ⟨a, haEc, haS⟩ := (u (k (2 * M))).nonempty_of_mem (Filter.inter_mem hEcu hSu)
    exact haEc (mem_iUnion.mpr ⟨M, haS⟩)

/-- Every sequentially discrete space is totally path-disconnected. -/
theorem totallyPathDisconnected_of_sequentiallyDiscrete
    {X : Type*} [TopologicalSpace X] [SequentiallyDiscreteSpace X] :
    TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨γ⟩ := hxy
  let S : Set I := {t : I | γ t = x}
  have hS_closed : IsClosed S := IsSeqClosed.isClosed fun u t huS hut ↦ by
    have hlim : Tendsto (fun n ↦ γ (u n)) atTop (𝓝 (γ t)) :=
      γ.continuous.continuousAt.tendsto.comp hut
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun n ↦ γ (u n)) (γ t) hlim)
    have hEq : γ (u N) = γ t := hN N le_rfl
    exact hEq.symm.trans (huS N)
  have hSc_closed : IsClosed Sᶜ := IsSeqClosed.isClosed fun u t huSc hut ↦ by
    have hlim : Tendsto (fun n ↦ γ (u n)) atTop (𝓝 (γ t)) :=
      γ.continuous.continuousAt.tendsto.comp hut
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto (fun n ↦ γ (u n)) (γ t) hlim)
    intro htS
    have hEq : γ (u N) = x := (hN N le_rfl).trans htS
    exact huSc N hEq
  have hclopen : IsClopen S := ⟨hS_closed, isClosed_compl_iff.mp hSc_closed⟩
  have hSuniv : S = univ := isClopen_iff.mp hclopen |>.resolve_left
    (Set.ne_empty_iff_nonempty.mpr ⟨0, γ.source⟩)
  have h1 : (1 : I) ∈ S := hSuniv ▸ mem_univ (1 : I)
  exact (γ.target.symm.trans h1).symm

/-- `BetaNatCocountableTail` is `Ultrafilter ℕ ⊕ ℝ` where nonempty open sets are open on
`Ultrafilter ℕ` and cocountable on `ℝ`. -/
abbrev BetaNatCocountableTail : Type := Ultrafilter ℕ ⊕ ℝ

/-- The cocountable-tail topology on `BetaNatCocountableTail`. -/
@[instance_reducible]
def instTopBetaNatCocountableTail : TopologicalSpace BetaNatCocountableTail where
  IsOpen U := U = ∅ ∨ (IsOpen (Sum.inl ⁻¹' U) ∧ (Sum.inr ⁻¹' U)ᶜ.Countable)
  isOpen_univ := Or.inr ⟨isOpen_univ, by
    rw [preimage_univ, compl_univ]
    exact countable_empty⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUl, hUr⟩
    · exact Or.inl (empty_inter V)
    · rcases hV with rfl | ⟨hVl, hVr⟩
      · exact Or.inl (inter_empty U)
      · exact Or.inr ⟨hUl.inter hVl, by
          change (Sum.inr ⁻¹' U ∩ Sum.inr ⁻¹' V)ᶜ.Countable
          rw [compl_inter]
          exact hUr.union hVr⟩
  isOpen_sUnion S hS := by
    by_cases hempty : ⋃₀ S = ∅
    · exact Or.inl hempty
    · obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hempty
      rcases mem_sUnion.mp hx with ⟨U, hUS, hxU⟩
      have hUne : U ≠ ∅ := Set.ne_empty_iff_nonempty.mpr ⟨x, hxU⟩
      have hUr : (Sum.inr ⁻¹' U)ᶜ.Countable := (hS U hUS).resolve_left hUne |>.2
      refine Or.inr ⟨?_, hUr.mono (compl_subset_compl.mpr
        (preimage_mono (subset_sUnion_of_mem hUS)))⟩
      change IsOpen (Sum.inl ⁻¹' ⋃₀ S)
      rw [preimage_sUnion]
      refine isOpen_biUnion fun V hVS ↦ ?_
      rcases hS V hVS with rfl | ⟨hVl, _⟩
      · simp only [preimage_empty, isOpen_empty]
      · exact hVl

attribute [local instance] instTopBetaNatCocountableTail

/-- `BetaNatCocountableTail` contains an embedded copy of `Ultrafilter ℕ`. -/
lemma containsBetaNat_tail : ContainsBetaNat BetaNatCocountableTail := by
  refine ⟨Sum.inl, { eq_induced := ?_, injective := Sum.inl_injective }⟩
  ext W
  rw [isOpen_induced_iff]
  constructor
  · intro hW
    refine ⟨Sum.inl '' W ∪ range Sum.inr, Or.inr ⟨?_, ?_⟩, ?_⟩
    · convert hW using 1
      ext p
      simp only [preimage_union, preimage_inl_range_inr, empty_subset, sup_of_le_left,
          mem_preimage, mem_image, Sum.inl.injEq, exists_eq_right]
    · have : (Sum.inr ⁻¹' (Sum.inl '' W ∪ range Sum.inr : Set BetaNatCocountableTail))ᶜ = ∅ := by
        ext r
        simp only [preimage_union, preimage_inr_image_inl, preimage_range, subset_univ,
            sup_of_le_right, compl_univ, mem_empty_iff_false]
      rw [this]
      exact countable_empty
    · ext p
      simp only [preimage_union, preimage_inl_range_inr, empty_subset, sup_of_le_left,
          mem_preimage, mem_image, Sum.inl.injEq, exists_eq_right]
  · rintro ⟨U, rfl | ⟨hUl, _⟩, rfl⟩
    · simp only [preimage_empty, isOpen_empty]
    · exact hUl

/-- `BetaNatCocountableTail` is preirreducible: any two nonempty open sets meet in `ℝ`. -/
lemma preirreducible_tail : PreirreducibleSpace BetaNatCocountableTail := by
  refine ⟨fun U V hUo hVo ⟨a, _, haU⟩ ⟨b, _, hbV⟩ ↦ ?_⟩
  have hUr : (Sum.inr ⁻¹' U)ᶜ.Countable :=
    hUo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨a, haU⟩) |>.2
  have hVr : (Sum.inr ⁻¹' V)ᶜ.Countable :=
    hVo.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨b, hbV⟩) |>.2
  have hcnt : ((Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ).Countable := hUr.union hVr
  have hne : ((Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ) ≠ univ := fun h ↦ by
    rw [h] at hcnt
    exact Cardinal.not_countable_real hcnt
  obtain ⟨r, hr⟩ : ∃ r : ℝ, r ∉ (Sum.inr ⁻¹' U)ᶜ ∪ (Sum.inr ⁻¹' V)ᶜ := by
    by_contra hall
    push Not at hall
    exact hne (eq_univ_iff_forall.mpr hall)
  rw [mem_union, mem_compl_iff, mem_compl_iff, not_or, not_not, not_not] at hr
  exact ⟨Sum.inr r, trivial, hr.1, hr.2⟩

/-- `BetaNatCocountableTail` is sequentially discrete. -/
lemma sequentiallyDiscrete_tail : SequentiallyDiscreteSpace BetaNatCocountableTail := by
  have : SequentiallyDiscreteSpace (Ultrafilter ℕ) := sequentiallyDiscrete_ultrafilterNat
  refine ⟨fun u x hux ↦ ?_⟩
  cases x with
  | inr r =>
    let C : Set ℝ := {s : ℝ | s ≠ r ∧ ∃ n : ℕ, u n = Sum.inr s}
    have hCcnt : C.Countable := by
      have hsub : C ⊆ range (fun n : ℕ ↦ match u n with | Sum.inr s => s | Sum.inl _ => r) := by
        rintro s ⟨_, n, hn⟩
        exact ⟨n, by simp only [hn]⟩
      exact (countable_range _).mono hsub
    let U : Set BetaNatCocountableTail := Sum.inr '' Cᶜ
    have hUo : IsOpen U := Or.inr ⟨by
      have : Sum.inl ⁻¹' U = ∅ := by ext p; simp only [preimage_inl_image_inr, mem_empty_iff_false,
          U]
      rw [this]; exact isOpen_empty, by
      have : (Sum.inr ⁻¹' U)ᶜ = C := by ext s; simp only [mem_compl_iff, mem_preimage, mem_image,
          Sum.inr.injEq, exists_eq_right, not_not, U]
      rw [this]; exact hCcnt⟩
    have hrU : Sum.inr r ∈ U := ⟨r, fun h ↦ h.1 rfl, rfl⟩
    have hev : ∀ᶠ n in atTop, u n ∈ U := hux (hUo.mem_nhds hrU)
    refine hev.mono fun n hn ↦ ?_
    rcases hn with ⟨s, hsC, hns⟩
    have hsr : s = r := by
      by_contra hne
      exact hsC ⟨hne, n, hns.symm⟩
    rw [← hns, hsr]
  | inl p =>
    let C : Set ℝ := {s : ℝ | ∃ n : ℕ, u n = Sum.inr s}
    have hCcnt : C.Countable := by
      have hsub : C ⊆ range (fun n : ℕ ↦ match u n with | Sum.inr s => s | Sum.inl _ => (0 : ℝ)) :=
        by rintro s ⟨n, hn⟩; exact ⟨n, by simp only [hn]⟩
      exact (countable_range _).mono hsub
    let U : Set BetaNatCocountableTail := (Sum.inr '' C)ᶜ
    have hUo : IsOpen U := Or.inr ⟨by
      have : Sum.inl ⁻¹' U = univ := by ext q; simp only [preimage_compl, preimage_inl_image_inr,
          compl_empty, mem_univ, U]
      rw [this]; exact isOpen_univ, by
      have : (Sum.inr ⁻¹' U)ᶜ = C := by ext s; simp only [preimage_compl, compl_compl,
          mem_preimage, mem_image, Sum.inr.injEq, exists_eq_right, U]
      rw [this]; exact hCcnt⟩
    have hpU : Sum.inl p ∈ U := by simp only [mem_compl_iff, mem_image, reduceCtorEq, and_false,
        exists_const, not_false_eq_true, U]
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hux (hUo.mem_nhds hpU))
    have hinl : ∀ n ≥ N, ∃ q : Ultrafilter ℕ, u n = Sum.inl q := by
      intro n hn
      cases hun : u n with
      | inl q => exact ⟨q, rfl⟩
      | inr s => exact absurd ⟨s, ⟨n, hun⟩, rfl⟩ (hun ▸ hN n hn)
    let v : ℕ → Ultrafilter ℕ := fun n ↦
      match u (N + n) with
      | Sum.inl q => q
      | Sum.inr _ => p
    have hv_eq : ∀ n, u (N + n) = Sum.inl (v n) := fun n ↦ by
      obtain ⟨q, hq⟩ := hinl (N + n) (Nat.le_add_right N n)
      simp only [hq, v]
    have hvp : Tendsto v atTop (𝓝 p) := by
      rw [tendsto_nhds]
      intro W hWo hpW
      let U' : Set BetaNatCocountableTail := Sum.inl '' W ∪ range Sum.inr
      have hU'o : IsOpen U' := Or.inr ⟨by
        have : Sum.inl ⁻¹' U' = W := by ext q; simp only [preimage_union, preimage_inl_range_inr,
            empty_subset, sup_of_le_left, mem_preimage, mem_image, Sum.inl.injEq, exists_eq_right,
            U']
        rw [this]; exact hWo, by
        have : (Sum.inr ⁻¹' U')ᶜ = ∅ := by ext r; simp only [preimage_union,
            preimage_inr_image_inl, preimage_range, subset_univ, sup_of_le_right, compl_univ,
            mem_empty_iff_false, U']
        rw [this]; exact countable_empty⟩
      have hpU' : Sum.inl p ∈ U' := Or.inl ⟨p, hpW, rfl⟩
      obtain ⟨K, hK⟩ := Filter.eventually_atTop.mp (hux (hU'o.mem_nhds hpU'))
      have hev : ∀ᶠ n in atTop, u (N + n) ∈ U' :=
        Filter.eventually_atTop.mpr ⟨K, fun n hn ↦ hK (N + n) (by omega)⟩
      refine hev.mono fun n hn ↦ ?_
      rw [hv_eq n] at hn
      rcases hn with ⟨q, hqW, hqp⟩ | ⟨r, hr⟩
      · exact (Sum.inl_injective hqp) ▸ hqW
      · exact absurd hr (by simp only [reduceCtorEq, not_false_eq_true])
    obtain ⟨M, hM⟩ := Filter.eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto v p hvp)
    rw [Filter.eventually_atTop]
    refine ⟨N + M, fun n hn ↦ ?_⟩
    have h1 : n = N + (n - N) := by omega
    rw [h1, hv_eq (n - N), hM (n - N) (by omega)]

/-- Proof of `TBE-OP-8702`: there exists a preirreducible sequentially discrete space containing
`βℕ`. -/
theorem op8702 : Curated100Frontier8702 :=
  ⟨BetaNatCocountableTail, instTopBetaNatCocountableTail, containsBetaNat_tail,
    preirreducible_tail, sequentiallyDiscrete_tail⟩

/-- Proof of `TBE-OP-8737`: there exists a preirreducible totally path-disconnected space
containing `βℕ`. -/
theorem op8737 : Curated100Frontier8737 := by
  have : SequentiallyDiscreteSpace BetaNatCocountableTail := sequentiallyDiscrete_tail
  exact ⟨BetaNatCocountableTail, instTopBetaNatCocountableTail, containsBetaNat_tail,
    preirreducible_tail, totallyPathDisconnected_of_sequentiallyDiscrete⟩

/-- Proof of `TBE-OP-7442`: there exists a preirreducible space containing `βℕ` that is not
locally path-connected. -/
theorem op7442 : Curated100Frontier7442 := by
  have : SequentiallyDiscreteSpace BetaNatCocountableTail := sequentiallyDiscrete_tail
  have : TotallyPathDisconnectedSpace BetaNatCocountableTail :=
    totallyPathDisconnected_of_sequentiallyDiscrete
  have : PreirreducibleSpace BetaNatCocountableTail := preirreducible_tail
  refine ⟨BetaNatCocountableTail, instTopBetaNatCocountableTail, containsBetaNat_tail,
    preirreducible_tail, fun hLPC ↦ ?_⟩
  have hsing : ∀ x : BetaNatCocountableTail, IsOpen ({x} : Set BetaNatCocountableTail) := by
    intro x
    rw [isOpen_iff_mem_nhds]
    intro y hy
    rw [mem_singleton_iff.mp hy]
    obtain ⟨V, ⟨hVnhds, hVpc⟩, _⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis x).mem_iff.mp (univ_mem : univ ∈ 𝓝 x)
    have hVsub : V ⊆ {x} := fun z hzV ↦
      (TotallyPathDisconnectedSpace.eq_of_joined x z
        (hVpc.joinedIn x (mem_of_mem_nhds hVnhds) z hzV).joined).symm
    exact Filter.mem_of_superset hVnhds hVsub
  obtain ⟨z, _, hz0, hz1⟩ := PreirreducibleSpace.isPreirreducible_univ
    ({Sum.inr (0 : ℝ)} : Set BetaNatCocountableTail)
    ({Sum.inr (1 : ℝ)} : Set BetaNatCocountableTail)
    (hsing _) (hsing _) ⟨Sum.inr 0, trivial, rfl⟩ ⟨Sum.inr 1, trivial, rfl⟩
  have h01 : (0 : ℝ) = 1 := Sum.inr_injective ((mem_singleton_iff.mp hz0).symm.trans
    (mem_singleton_iff.mp hz1))
  exact zero_ne_one h01

end BetaNatCocountableTail

end TopologyByExample.OpenProblems.Solutions.AgyProfilesWave12

end _Consolidated_006

-- Source: TbeOp2308.lean
section _Consolidated_007

/-!
# Solution to `TBE-OP-2308` (Tkachuk Vol. 2, Open Problem 4.3.6)

Refutes `CpUniformlyDenseRealcompactImpliesRealcompact` in ZFC: the Tychonoff space
`OmegaOneIsolatedTop` has non-realcompact `C_p(X)` yet `C_p(X)` contains a uniformly dense
realcompact subspace. This formalizes the negative ZFC resolution originally established by
Aguilar-Velázquez, Rojas-Hernández, and Tkachuk (2023).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OpenProblems.TkachukCpOpenProblems
open TopologyByExample.CpOmegaOneIsolatedTopRealcompact

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2308

/-- Negative ZFC resolution of `TBE-OP-2308` (`CpUniformlyDenseRealcompactImpliesRealcompact`). -/
theorem not_cpUniformlyDenseRealcompactImpliesRealcompact :
    ¬ CpUniformlyDenseRealcompactImpliesRealcompact := by
  intro h
  obtain ⟨Y, hYdense, hYrc⟩ := exists_uniformlyDense_realcompact
  exact not_realcompactSpace_cpX (h OmegaOneIsolatedTop Y inferInstance hYdense hYrc)

end TopologyByExample.OpenProblems.Solutions.TbeOp2308

end
end _Consolidated_007

-- Source: TbeOpBatch45.lean
section _Consolidated_008

/-!
# Solution to `TBE-OP-10166` via `BoundedOmegaOneUltrafilters`

Resolves `TBE-OP-10166` in ZFC using `BoundedOmegaOneUltrafilters`, the open subspace of
`Ultrafilter ω₁` consisting of ultrafilters containing a bounded initial segment of `ω₁`:
extremally disconnected, locally relatively compact, countably compact, and non-compact
(hence not paracompact).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOpBatch45

noncomputable section

/-! ### Shared ordinal index helpers (`ω₁` and `ω₂`) -/

section OrdinalHelpers

/-- Cardinal `ℵ₁ = succ ℵ₀` in `Type 0`. -/
private abbrev κ₁ : Cardinal.{0} := Order.succ Cardinal.aleph0

/-- Cardinal `ℵ₂ = succ ℵ₁` in `Type 0`. -/
private abbrev κ₂ : Cardinal.{0} := Order.succ κ₁

/-- Initial ordinal `ω₁` as a well-ordered type. -/
private abbrev OmegaOneIdx : Type := κ₁.ord.ToType

/-- Initial ordinal `ω₂` as a well-ordered type. -/
private abbrev OmegaTwoIdx : Type := κ₂.ord.ToType

private lemma aleph0_lt_κ₁ : Cardinal.aleph0 < κ₁ := Order.lt_succ Cardinal.aleph0

private lemma κ₁_lt_κ₂ : κ₁ < κ₂ := Order.lt_succ κ₁

private lemma aleph0_le_κ₁ : Cardinal.aleph0 ≤ κ₁ := aleph0_lt_κ₁.le

private lemma aleph0_le_κ₂ : Cardinal.aleph0 ≤ κ₂ := aleph0_le_κ₁.trans κ₁_lt_κ₂.le

private lemma mk_omegaOneIdx : #OmegaOneIdx = κ₁ := by
  simp only [OmegaOneIdx, succ_aleph0, ord_aleph, mk_toType, Ordinal.card_omega]

private lemma mk_omegaTwoIdx : #OmegaTwoIdx = κ₂ := by
  simp only [OmegaTwoIdx, mk_toType, card_ord]

private lemma omegaOneIdx_nonempty : Nonempty OmegaOneIdx := by
  rw [Ordinal.nonempty_toType_iff]
  intro h
  have hc := congrArg Ordinal.card h
  simp only [Cardinal.card_ord, Ordinal.card_zero] at hc
  exact (lt_of_lt_of_le Cardinal.aleph0_pos aleph0_le_κ₁).ne' hc

private lemma omegaTwoIdx_nonempty : Nonempty OmegaTwoIdx := by
  rw [Ordinal.nonempty_toType_iff]
  intro h
  have hc := congrArg Ordinal.card h
  simp only [Cardinal.card_ord, Ordinal.card_zero] at hc
  exact (lt_of_lt_of_le Cardinal.aleph0_pos aleph0_le_κ₂).ne' hc

private lemma mk_Iic_omegaOneIdx_le (α : OmegaOneIdx) :
    #(Set.Iic α) ≤ Cardinal.aleph0 := by
  have hlt : Ordinal.typein (· < · : OmegaOneIdx → OmegaOneIdx → Prop) α < κ₁.ord := by
    simpa only [OmegaOneIdx, succ_aleph0, ord_aleph] using Ordinal.typein_lt_self α
  have hcard : #(Set.Iio α) < κ₁ := by
    have h := Cardinal.lt_ord.mp hlt
    change (Ordinal.type (Subrel (· < · : OmegaOneIdx → OmegaOneIdx → Prop) (· < α))).card < κ₁
      at h
    rwa [Ordinal.card_type] at h
  have hle0 : #(Set.Iio α) ≤ Cardinal.aleph0 := Order.le_of_lt_succ hcard
  have heq : Set.Iic α = insert α (Set.Iio α) := by
    ext x; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]
  rw [heq]
  calc #(insert α (Set.Iio α) : Set OmegaOneIdx)
      ≤ #(Set.Iio α) + 1 := Cardinal.mk_insert_le
    _ ≤ Cardinal.aleph0 + 1 := add_le_add hle0 le_rfl
    _ = Cardinal.aleph0 := Cardinal.add_one_eq le_rfl

private lemma mk_Iic_omegaTwoIdx_le (β : OmegaTwoIdx) :
    #(Set.Iic β) ≤ κ₁ := by
  have hlt : Ordinal.typein (· < · : OmegaTwoIdx → OmegaTwoIdx → Prop) β < κ₂.ord := by
    simpa only [OmegaTwoIdx] using Ordinal.typein_lt_self β
  have hcard : #(Set.Iio β) < κ₂ := by
    have h := Cardinal.lt_ord.mp hlt
    change (Ordinal.type (Subrel (· < · : OmegaTwoIdx → OmegaTwoIdx → Prop) (· < β))).card < κ₂
      at h
    rwa [Ordinal.card_type] at h
  have hle1 : #(Set.Iio β) ≤ κ₁ := Order.le_of_lt_succ hcard
  have heq : Set.Iic β = insert β (Set.Iio β) := by
    ext x; simp only [mem_Iic, le_iff_eq_or_lt, insert_Iio]
  rw [heq]
  calc #(insert β (Set.Iio β) : Set OmegaTwoIdx)
      ≤ #(Set.Iio β) + 1 := Cardinal.mk_insert_le
    _ ≤ κ₁ + 1 := add_le_add hle1 le_rfl
    _ = κ₁ := Cardinal.add_one_eq aleph0_le_κ₁

private lemma omegaOneIdx_exists_strict_upper_of_countable (f : ℕ → OmegaOneIdx) :
    ∃ α : OmegaOneIdx, ∀ n : ℕ, f n < α := by
  by_contra h
  push Not at h
  have huniv : (⋃ n : ℕ, Set.Iic (f n)) = Set.univ := by
    ext α
    simp only [mem_iUnion, mem_Iic, mem_univ, iff_true]
    exact h α
  have hle : #OmegaOneIdx ≤ #(⋃ n : ℕ, Set.Iic (f n)) := by
    rw [huniv, Cardinal.mk_univ]
  have hsum : #(⋃ n : ℕ, Set.Iic (f n)) ≤ Cardinal.aleph0 := by
    calc #(⋃ n : ℕ, Set.Iic (f n))
        ≤ Cardinal.sum fun n : ℕ => #(Set.Iic (f n)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum fun _ : ℕ => Cardinal.aleph0 :=
          Cardinal.sum_le_sum _ _ fun n => mk_Iic_omegaOneIdx_le (f n)
      _ = #ℕ * Cardinal.aleph0 := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = Cardinal.aleph0 := by
          rw [Cardinal.mk_nat, Cardinal.mul_eq_self le_rfl]
  have h10 : κ₁ ≤ Cardinal.aleph0 := mk_omegaOneIdx ▸ hle.trans hsum
  exact not_lt_of_ge h10 aleph0_lt_κ₁

private lemma omegaTwoIdx_exists_strict_upper_of_omegaOne (f : OmegaOneIdx → OmegaTwoIdx) :
    ∃ β : OmegaTwoIdx, ∀ α : OmegaOneIdx, f α < β := by
  by_contra h
  push Not at h
  have huniv : (⋃ α : OmegaOneIdx, Set.Iic (f α)) = Set.univ := by
    ext β
    simp only [mem_iUnion, mem_Iic, mem_univ, iff_true]
    exact h β
  have hle : #OmegaTwoIdx ≤ #(⋃ α : OmegaOneIdx, Set.Iic (f α)) := by
    rw [huniv, Cardinal.mk_univ]
  have hsum : #(⋃ α : OmegaOneIdx, Set.Iic (f α)) ≤ κ₁ := by
    calc #(⋃ α : OmegaOneIdx, Set.Iic (f α))
        ≤ Cardinal.sum fun α : OmegaOneIdx => #(Set.Iic (f α)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum fun _ : OmegaOneIdx => κ₁ :=
          Cardinal.sum_le_sum _ _ fun α => mk_Iic_omegaTwoIdx_le (f α)
      _ = #OmegaOneIdx * κ₁ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ₁ := by rw [mk_omegaOneIdx, Cardinal.mul_eq_self aleph0_le_κ₁]
  have h21 : κ₂ ≤ κ₁ := mk_omegaTwoIdx ▸ hle.trans hsum
  exact not_lt_of_ge h21 κ₁_lt_κ₂

private lemma omegaTwoIdx_exists_strict_upper_of_countable (f : ℕ → OmegaTwoIdx) :
    ∃ β : OmegaTwoIdx, ∀ n : ℕ, f n < β := by
  by_contra h
  push Not at h
  have huniv : (⋃ n : ℕ, Set.Iic (f n)) = Set.univ := by
    ext β
    simp only [mem_iUnion, mem_Iic, mem_univ, iff_true]
    exact h β
  have hle : #OmegaTwoIdx ≤ #(⋃ n : ℕ, Set.Iic (f n)) := by
    rw [huniv, Cardinal.mk_univ]
  have hsum : #(⋃ n : ℕ, Set.Iic (f n)) ≤ κ₁ := by
    calc #(⋃ n : ℕ, Set.Iic (f n))
        ≤ Cardinal.sum fun n : ℕ => #(Set.Iic (f n)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum fun _ : ℕ => κ₁ :=
          Cardinal.sum_le_sum _ _ fun n => mk_Iic_omegaTwoIdx_le (f n)
      _ = #ℕ * κ₁ := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
      _ = κ₁ := by
          rw [Cardinal.mk_nat,
            Cardinal.mul_eq_right aleph0_le_κ₁ aleph0_le_κ₁ Cardinal.aleph0_ne_zero]
  have h21 : κ₂ ≤ κ₁ := mk_omegaTwoIdx ▸ hle.trans hsum
  exact not_lt_of_ge h21 κ₁_lt_κ₂

private lemma omegaOneIdx_noMaxOrder : NoMaxOrder OmegaOneIdx := by
  refine ⟨fun α => ?_⟩
  rcases omegaOneIdx_exists_strict_upper_of_countable (fun _ => α) with ⟨γ, hγ⟩
  exact ⟨γ, hγ 0⟩

private lemma omegaTwoIdx_noMaxOrder : NoMaxOrder OmegaTwoIdx := by
  refine ⟨fun β => ?_⟩
  rcases omegaTwoIdx_exists_strict_upper_of_countable (fun _ => β) with ⟨γ, hγ⟩
  exact ⟨γ, hγ 0⟩

end OrdinalHelpers

/-! ### Part 1: `BoundedOmegaOneUltrafilters` (solves `TBE-OP-10166`, `10525`) -/

section BoundedOmegaOneUltrafiltersSection

/-- The open subset of `Ultrafilter ω₁` consisting of ultrafilters containing a bounded
initial segment `{β | β ≤ α}` of `ω₁`. -/
private def boundedSet : Set (Ultrafilter OmegaOneIdx) :=
  { u | ∃ α : OmegaOneIdx, Set.Iic α ∈ u }

/-- The open subspace of `Ultrafilter ω₁` consisting of ultrafilters that contain a bounded
initial segment `{β | β ≤ α}` of `ω₁`. -/
private abbrev BoundedOmegaOneUltrafilters : Type := boundedSet

private lemma isOpen_boundedSet : IsOpen boundedSet := by
  have heq : boundedSet =
      ⋃ α : OmegaOneIdx, { u : Ultrafilter OmegaOneIdx | Set.Iic α ∈ u } := by
    ext u; simp only [boundedSet, mem_ofPred_eq, mem_iUnion]
  rw [heq]
  exact isOpen_iUnion fun α => ultrafilter_isOpen_basic (Set.Iic α)

private lemma extremallyDisconnected_ultrafilter (α : Type*) :
    ExtremallyDisconnected (Ultrafilter α) := by
  refine ⟨fun U hU => ?_⟩
  let A : Set α := { a | (pure a : Ultrafilter α) ∈ U }
  have hcl : closure U = { u : Ultrafilter α | A ∈ u } := by
    ext u
    constructor
    · intro hu
      by_contra hnot
      have hAc : Aᶜ ∈ u := Ultrafilter.compl_mem_iff_notMem.mpr hnot
      have hWopen : IsOpen { v : Ultrafilter α | Aᶜ ∈ v } := ultrafilter_isOpen_basic Aᶜ
      rcases mem_closure_iff.mp hu _ hWopen hAc with ⟨v, hvW, hvU⟩
      have hne : ({ w : Ultrafilter α | Aᶜ ∈ w } ∩ U).Nonempty := ⟨v, hvW, hvU⟩
      have hopen : IsOpen ({ w : Ultrafilter α | Aᶜ ∈ w } ∩ U) := hWopen.inter hU
      rcases denseRange_pure.inter_open_nonempty _ hopen hne with ⟨_, ⟨haW, haU⟩, ⟨a, rfl⟩⟩
      exact haW haU
    · intro huA
      rw [mem_closure_iff]
      intro V hVopen huV
      have hopen : IsOpen (V ∩ { v : Ultrafilter α | A ∈ v }) :=
        hVopen.inter (ultrafilter_isOpen_basic A)
      have hne : (V ∩ { v : Ultrafilter α | A ∈ v }).Nonempty := ⟨u, huV, huA⟩
      rcases denseRange_pure.inter_open_nonempty _ hopen hne with ⟨_, ⟨haV, haA⟩, ⟨a, rfl⟩⟩
      exact ⟨pure a, haV, haA⟩
  rw [hcl]
  exact ultrafilter_isOpen_basic A

private lemma extremallyDisconnected_boundedOmegaOneUltrafilters :
    ExtremallyDisconnected BoundedOmegaOneUltrafilters := by
  have hED := extremallyDisconnected_ultrafilter OmegaOneIdx
  refine ⟨fun U hU => ?_⟩
  have hval_open : IsOpen (Subtype.val '' U : Set (Ultrafilter OmegaOneIdx)) :=
    isOpen_boundedSet.isOpenMap_subtypeVal U hU
  have hcl_open : IsOpen (closure (Subtype.val '' U : Set (Ultrafilter OmegaOneIdx))) :=
    hED.open_closure _ hval_open
  have hcl_eq : closure U =
      Subtype.val ⁻¹' closure (Subtype.val '' U : Set (Ultrafilter OmegaOneIdx)) :=
    Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image U
  rw [hcl_eq]
  exact hcl_open.preimage continuous_subtypeVal

private lemma isCompact_slice (α : OmegaOneIdx) :
    IsCompact ({ u : BoundedOmegaOneUltrafilters | Set.Iic α ∈ u.val }) := by
  have himg : Subtype.val '' { u : BoundedOmegaOneUltrafilters | Set.Iic α ∈ u.val } =
      { v : Ultrafilter OmegaOneIdx | Set.Iic α ∈ v } := by
    ext v
    simp only [mem_image, Subtype.exists]
    exact ⟨fun ⟨_, _, hα, rfl⟩ => hα, fun hα => ⟨v, ⟨α, hα⟩, hα, rfl⟩⟩
  rw [Topology.IsInducing.subtypeVal.isCompact_iff, himg]
  exact (ultrafilter_isClosed_basic (Set.Iic α)).isCompact

private lemma locallyRelativelyCompactSpace_boundedOmegaOneUltrafilters :
    LocallyRelativelyCompactSpace BoundedOmegaOneUltrafilters := by
  refine ⟨fun u => ?_⟩
  rcases u.property with ⟨α, hα⟩
  let V : Set BoundedOmegaOneUltrafilters := { v | Set.Iic α ∈ v.val }
  have hVopen : IsOpen V := (ultrafilter_isOpen_basic (Set.Iic α)).preimage continuous_subtypeVal
  have hVclosed : IsClosed V :=
    (ultrafilter_isClosed_basic (Set.Iic α)).preimage continuous_subtypeVal
  refine ⟨V, hVopen, hα, ?_⟩
  rw [hVclosed.closure_eq]
  exact isCompact_slice α

private lemma countablyCompactSpace_boundedOmegaOneUltrafilters :
    CountablyCompactSpace BoundedOmegaOneUltrafilters := by
  refine ⟨isCountablyCompact_iff_countable_open_cover'.2 fun U hUopen hUcov => ?_⟩
  by_contra hnofin
  have hex : ∀ n : ℕ, ∃ x : BoundedOmegaOneUltrafilters, x ∉ ⋃ k ∈ Finset.range (n + 1), U k := by
    intro n
    by_contra hall
    push Not at hall
    apply hnofin
    exact ⟨Finset.range (n + 1), (Finset.range (n + 1)).finite_toSet, fun x _ => hall x⟩
  let x : ℕ → BoundedOmegaOneUltrafilters := fun n => Classical.choose (hex n)
  have hx : ∀ n : ℕ, x n ∉ ⋃ k ∈ Finset.range (n + 1), U k := fun n => Classical.choose_spec (hex n)
  let α : ℕ → OmegaOneIdx := fun n => Classical.choose (x n).property
  have hα : ∀ n : ℕ, Set.Iic (α n) ∈ (x n).val := fun n => Classical.choose_spec (x n).property
  rcases omegaOneIdx_exists_strict_upper_of_countable α with ⟨γ, hγ⟩
  have hKcomp : IsCompact { v : BoundedOmegaOneUltrafilters | Set.Iic γ ∈ v.val } :=
    isCompact_slice γ
  rcases hKcomp.elim_finite_subcover U hUopen (fun v _ => hUcov (mem_univ v)) with ⟨F, hFcov⟩
  let N : ℕ := F.sup id
  have hxN_in_K : x N ∈ { v : BoundedOmegaOneUltrafilters | Set.Iic γ ∈ v.val } :=
    Filter.mem_of_superset (hα N) (Set.Iic_subset_Iic.mpr (hγ N).le)
  rcases mem_iUnion₂.mp (hFcov hxN_in_K) with ⟨k, hkF, hxNk⟩
  have hk_le : k ≤ N := Finset.le_sup (f := id) hkF
  exact hx N (mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hk_le), hxNk⟩)

private lemma not_compactSpace_boundedOmegaOneUltrafilters :
    ¬ CompactSpace BoundedOmegaOneUltrafilters := by
  intro hcomp
  let U : OmegaOneIdx → Set BoundedOmegaOneUltrafilters := fun α => { v | Set.Iic α ∈ v.val }
  have hUopen : ∀ α, IsOpen (U α) := fun α =>
    (ultrafilter_isOpen_basic (Set.Iic α)).preimage continuous_subtypeVal
  have hUcov : (univ : Set BoundedOmegaOneUltrafilters) ⊆ ⋃ α, U α := by
    intro v _
    rcases v.property with ⟨α, hα⟩
    exact mem_iUnion.mpr ⟨α, hα⟩
  rcases isCompact_univ.elim_finite_subcover U hUopen hUcov with ⟨F, hFcov⟩
  have : NoMaxOrder OmegaOneIdx := omegaOneIdx_noMaxOrder
  have : Nonempty OmegaOneIdx := omegaOneIdx_nonempty
  obtain ⟨γ, hγ⟩ : ∃ γ : OmegaOneIdx, ∀ α ∈ F, α < γ := by
    by_cases hF : F.Nonempty
    · obtain ⟨γ, hγ⟩ := exists_gt (F.max' hF)
      exact ⟨γ, fun α hα => lt_of_le_of_lt (F.le_max' α hα) hγ⟩
    · rw [Finset.not_nonempty_iff_eq_empty] at hF
      subst hF
      exact ⟨Classical.arbitrary OmegaOneIdx, fun _ h => absurd h (Finset.notMem_empty _)⟩
  let p : BoundedOmegaOneUltrafilters :=
    ⟨pure γ, ⟨γ, Ultrafilter.mem_pure.mpr (Set.mem_Iic.mpr le_rfl)⟩⟩
  rcases mem_iUnion₂.mp (hFcov (mem_univ p)) with ⟨α, hαF, hpα⟩
  have hle : γ ≤ α := hpα
  exact not_lt_of_ge hle (hγ α hαF)

private lemma not_metacompactSpace_boundedOmegaOneUltrafilters :
    ¬ MetacompactSpace BoundedOmegaOneUltrafilters := by
  intro hmeta
  have := countablyCompactSpace_boundedOmegaOneUltrafilters
  exact not_compactSpace_boundedOmegaOneUltrafilters
    compactSpace_of_metacompactSpace_of_countablyCompactSpace

private lemma not_paracompactSpace_boundedOmegaOneUltrafilters :
    ¬ ParacompactSpace BoundedOmegaOneUltrafilters := by
  intro hpara
  have := countablyCompactSpace_boundedOmegaOneUltrafilters
  exact not_compactSpace_boundedOmegaOneUltrafilters
    compactSpace_of_paracompactSpace_of_countablyCompactSpace

end BoundedOmegaOneUltrafiltersSection


/-- Solution to `TBE-OP-10166`: extremally disconnected, locally relatively compact,
not paracompact. -/
theorem tbe_op_10166 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10166 :=
  ⟨BoundedOmegaOneUltrafilters, inferInstance,
    extremallyDisconnected_boundedOmegaOneUltrafilters,
    locallyRelativelyCompactSpace_boundedOmegaOneUltrafilters,
    not_paracompactSpace_boundedOmegaOneUltrafilters⟩

end

end TopologyByExample.OpenProblems.Solutions.TbeOpBatch45

end _Consolidated_008

-- Source: TbeOpIrrationalWindingAndArc.lean
section _Consolidated_009

/-!
# Solution to `TBE-OP-8172` via the irrational winding line

Resolves `TBE-OP-8172` in ZFC using `TopologyByExample.IrrationalWindingLine`: an arc-connected
homogeneous space (topological additive group) that is not locally path-connected.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions

/-- `TBE-OP-8172`: `IrrationalWindingLine` is arc-connected, homogeneous, and not locally
path-connected. -/
theorem tbe_op_8172 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8172 :=
  ⟨IrrationalWindingLine, inferInstance,
    IrrationalWindingLine.arcConnectedSpace,
    IrrationalWindingLine.homogeneousSpace,
    IrrationalWindingLine.not_locallyPathConnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_009
