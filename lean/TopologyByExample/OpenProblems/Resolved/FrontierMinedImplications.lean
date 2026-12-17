/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman
-/
module

import Mathlib.Order.Zorn
public import TopologyByExample.OpenProblems.FrontierMined.Implications
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid
import TopologyByExample.Spaces.SparseTwin025
import TopologyByExample.Spaces.SparseTwin024
public import TopologyByExample.Spaces.CountableSubsetsOmegaOne
import TopologyByExample.Spaces.DeletedFortCube
import TopologyByExample.Spaces.DeletedTychonoffPlank
import TopologyByExample.Spaces.DyadicL2Group
import TopologyByExample.Spaces.HighDimDispersionPolishSpace
public import TopologyByExample.Spaces.SparseTwin008
public import TopologyByExample.Spaces.SparseTwin045
import TopologyByExample.Spaces.LongRay
import TopologyByExample.Spaces.SparseTwin051
import TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.PseudoArc
import TopologyByExample.Spaces.SparseTwin037
import TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish
import TopologyByExample.Spaces.TopologistsSineCurveChain
import TopologyByExample.Spaces.SparseTwin055
import TopologyByExample.Spaces.SorgenfreyPlane
import TopologyByExample.Spaces.WilanskyUltrafilterSpace
public import TopologyByExample.Theorems.SparseTwin015
public import TopologyByExample.Theorems.TinyBundle030
import TopologyByExample.Theorems.CompactHausdorffExistingHarvest
public import TopologyByExample.Theorems.Consolidated.GeneralLayer006
public import TopologyByExample.Theorems.Consolidated.GeneralLayer011
public import TopologyByExample.Theorems.Consolidated.GeneralLayer012
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013
public import TopologyByExample.Theorems.Consolidated.GeneralLayer025
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.EngelkingIntegration
public import TopologyByExample.Theorems.HomeomorphismGroupCore
import TopologyByExample.Theorems.HomeomorphismGroupExamples
import TopologyByExample.Theorems.LinesWithOrigins
public import TopologyByExample.Theorems.TinyBundle058
public import TopologyByExample.Theorems.TinyBundle012
public import TopologyByExample.Theorems.SpaceProperties.LineTwoOriginsPowerArc
public import TopologyByExample.Theorems.TinyBundle016
public import TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo
public import TopologyByExample.Theorems.TinyBundle025
public import TopologyByExample.Theorems.SparseTwin075
public import TopologyByExample.Theorems.SpaceProperties.DeletedPlankRadial
import TopologyByExample.Theorems.MultipleOriginArcs
import TopologyByExample.Spaces.SigmaProductCantorCube
import TopologyByExample.Theorems.LeafBundle031

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.FrontierMinedImplications`

Consolidated from 37 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: IntervalHomeomorphisms.lean
section _Consolidated_001

/-!
# Solution wrapper for `IntervalHomeomorphisms`

The space construction and property proofs live in
`TopologyByExample.Spaces.RationalIntervalsUpperSetSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.IntervalHomeomorphisms

open TopologyByExample.Spaces.RationalIntervalsUpperSetSpace in
/-- A homogeneous T₀ space with a compact-open topological homeomorphism group can fail T₁. -/
theorem disproved : ¬ FrontierMined.ImplicationT0HomogeneousCompactOpenHomeoGroupT1 :=
  fun h ↦ nonT1 (h Interval inferInstance compact_open homogeneous)

end TopologyByExample.OpenProblems.Solutions.IntervalHomeomorphisms

end
end _Consolidated_001

-- Source: SharpLayeredSpace.lean
section _Consolidated_002

/-!
# Solution wrapper for `SharpLayeredSpace`

The space construction and property proofs live in `TopologyByExample.Spaces.SharpLayeredSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.SharpLayeredSpace

open TopologyByExample.Spaces.SharpLayeredSpace in
/-- Unique homogeneity alone does not force the homeomorphism group to be abelian. -/
theorem disproved : ¬ FrontierMined.SharpnessUniquelyHomogeneousAbelianHomeoGroup :=
  fun h ↦ noncomm (h X unique)

open TopologyByExample.Spaces.SharpLayeredSpace in
/-- The same space also disproves the corresponding implication with the T₀ hypothesis. -/
theorem t0_disproved : ¬ FrontierMined.ImplicationT0UniquelyHomogeneousAbelianHomeo :=
  fun h ↦ noncomm (h X inferInstance unique)

end TopologyByExample.OpenProblems.Solutions.SharpLayeredSpace

end
end _Consolidated_002

-- Source: StationaryProduct.lean
section _Consolidated_003

/-!
# Countable metacompactness can fail in a product of Tychonoff spaces

The space of countable subsets of ω₁, `TopologyByExample.CountableSubsetsOmegaOne`, and ω₁ are
countably metacompact Tychonoff spaces whose product is not countably metacompact
(`TopologyByExample.CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne`).

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.StationaryProduct

/-- TBE-OP-4960. The two factors can both be Hausdorff. -/
theorem hausdorff : ¬ FrontierMined.TransferProductHausdorffCountablyMetacompact :=
  fun h ↦ CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
    (h CountableSubsetsOmegaOne OmegaOne inferInstance inferInstance inferInstance inferInstance)

/-- TBE-OP-4961. The two factors can both be Tychonoff. -/
theorem tychonoff : ¬ FrontierMined.TransferProductTychonoffCountablyMetacompact :=
  fun h ↦ CountableSubsetsOmegaOne.not_countablyMetacompactSpace_prod_omegaOne
    (h CountableSubsetsOmegaOne OmegaOne inferInstance inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.StationaryProduct

end
end _Consolidated_003

-- Source: TbeOp4851.lean
section _Consolidated_004

/-!
# Compact first-countable `T₁` spaces have at most continuum many points

We prove `TopologyByExample.OpenProblems.FrontierMined.SharpnessCompactFirstCountableNotT2CardLeC`:
every compact, first-countable `T₁` space has cardinality at most `𝔠`. So Arhangel'skiĭ's bound
does extend from Hausdorff to `T₁` spaces in the first-countable case. This is a special case of
Gryzlov's theorem (1980): a compact `T₁` space of countable pseudocharacter has at most `𝔠`
points.

## Proof

Fix a countable open neighbourhood base `B x n` at every point. Close off along `ω₁` a set `M` of
cardinality at most `𝔠` under two operations:

* for every finite family of basic sets `B x n` with `x ∈ M` that does not cover `X`, add a point
  outside it;
* for every sequence in `M`, add a cluster point of it (it exists by compactness).

If some `q ∉ M`, pick for each `y ∈ M` a basic set `B y (idx y)` missing `q`. If finitely many of
these covered `M`, the first closure property would give a point of `M` outside them. Otherwise
the closed sets `(B y (idx y))ᶜ` have all finite intersections meeting `M`; extend them by Zorn's
lemma to a maximal family `𝒦` of closed sets with this property, and let `y` be a cluster point of
the traces on `M` of the finite intersections. Maximality gives, for each `n`, a finite
intersection `E` of members of `𝒦` with `M ∩ E ⊆ B y n`, and shows `y ∉ M`. Choosing points `z n`
of `M` in the accumulated finite intersections, a cluster point `z ∈ M` of `z` lies in every
`B y n`, so `z = y` by `T₁`, a contradiction. The argument follows the elementary-submodel proof
of Gryzlov's theorem, with the submodel replaced by a closing-off recursion.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4851

variable {X : Type} [TopologicalSpace X]

/-- The exhaustion step: a set closed under the two closing-off operations is everything. -/
theorem eq_univ_of_closed [CompactSpace X] [T1Space X] {M : Set X} (B : X → ℕ → Set X)
    (hBo : ∀ x n, IsOpen (B x n)) (hBx : ∀ x n, x ∈ B x n)
    (hBb : ∀ x, ∀ V ∈ 𝓝 x, ∃ n, B x n ⊆ V)
    (ha : ∀ s : Finset (X × ℕ), (∀ p ∈ s, p.1 ∈ M) → (⋃ p ∈ s, B p.1 p.2) ≠ univ →
      ∃ w ∈ M, w ∉ ⋃ p ∈ s, B p.1 p.2)
    (hb : ∀ f : ℕ → X, (∀ n, f n ∈ M) → ∃ z ∈ M, MapClusterPt z atTop f) : M = univ := by
  classical
  by_contra hne
  obtain ⟨q, hq⟩ := nonempty_compl.2 hne
  have havoid : ∀ y : M, ∃ n, q ∉ B y n := fun y ↦ by
    obtain ⟨n, hn⟩ := hBb y.val {q}ᶜ
      (isOpen_compl_singleton.mem_nhds fun h ↦ hq (h ▸ y.property))
    exact ⟨n, fun h ↦ hn h rfl⟩
  choose idx hidx using havoid
  let g : M → Set X := fun y ↦ (B y (idx y))ᶜ
  let P : Set (Set (Set X)) :=
    {𝒦 | (∀ K ∈ 𝒦, IsClosed K) ∧ ∀ t : Finset (Set X), ↑t ⊆ 𝒦 → (M ∩ ⋂₀ ↑t).Nonempty}
  -- the initial family has the finite intersection property relative to `M`
  have hK₀ : range g ∈ P := by
    refine ⟨?_, fun t ht ↦ ?_⟩
    · rintro _ ⟨y, rfl⟩
      exact (hBo _ _).isClosed_compl
    · rw [← image_univ] at ht
      obtain ⟨t', -, rfl⟩ := Finset.subset_set_image_iff.1 ht
      by_contra hempty
      let s : Finset (X × ℕ) := t'.image fun y ↦ (y.val, idx y)
      have hsM : ∀ p ∈ s, p.1 ∈ M := by
        intro p hp
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hp
        exact y.property
      have hsq : (⋃ p ∈ s, B p.1 p.2) ≠ univ := by
        intro h
        have hqU : q ∈ ⋃ p ∈ s, B p.1 p.2 := h ▸ mem_univ q
        obtain ⟨p, hp, hqp⟩ := mem_iUnion₂.1 hqU
        obtain ⟨y, -, rfl⟩ := Finset.mem_image.1 hp
        exact hidx y hqp
      obtain ⟨w, hwM, hw⟩ := ha s hsM hsq
      refine hempty ⟨w, hwM, ?_⟩
      simp only [Finset.coe_image, sInter_image, mem_iInter₂]
      intro y hy hwy
      exact hw (mem_iUnion₂.2 ⟨(y.val, idx y), Finset.mem_image_of_mem _ hy, hwy⟩)
  -- Zorn's lemma: a maximal such family
  obtain ⟨𝒦, h𝒦₀, h𝒦⟩ := zorn_subset_nonempty P (fun c hcP hc hcn ↦ by
    refine ⟨⋃₀ c, ⟨fun K hK ↦ ?_, fun t ht ↦ ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · obtain ⟨𝒦, h𝒦c, hK𝒦⟩ := mem_sUnion.1 hK
      exact (hcP h𝒦c).1 K hK𝒦
    · obtain ⟨𝒦, h𝒦c, ht𝒦⟩ := hc.directedOn.exists_mem_subset_of_finite_of_subset_sUnion hcn
        t.finite_toSet ht
      exact (hcP h𝒦c).2 t ht𝒦) (range g) hK₀
  have h𝒦P : 𝒦 ∈ P := h𝒦.prop
  -- a cluster point of the traces of the finite intersections
  let ι := {t : Finset (Set X) // ↑t ⊆ 𝒦}
  let F : Filter X := ⨅ t : ι, 𝓟 (M ∩ ⋂₀ ↑t.val)
  have : Nonempty ι := ⟨⟨∅, by simp⟩⟩
  have hF : NeBot F := by
    refine iInf_neBot_of_directed' (fun t₁ t₂ ↦ ?_) fun t ↦ ?_
    · refine ⟨⟨t₁.val ∪ t₂.val, ?_⟩, ?_, ?_⟩
      · rw [Finset.coe_union]
        exact union_subset t₁.property t₂.property
      · refine principal_mono.2 (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        simp
      · refine principal_mono.2 (inter_subset_inter_right _ (sInter_subset_sInter ?_))
        simp
    · exact principal_neBot_iff.2 (h𝒦P.2 t.val t.property)
  obtain ⟨y, hy⟩ := exists_clusterPt_of_compactSpace F
  have hyc : ∀ t : Finset (Set X), ↑t ⊆ 𝒦 → y ∈ closure (M ∩ ⋂₀ ↑t) := fun t ht ↦
    hy.mem_closure_of_mem _ (mem_iInf_of_mem (⟨t, ht⟩ : ι) (mem_principal_self _))
  have hnot : ∀ n, (B y n)ᶜ ∉ 𝒦 := by
    intro n hn
    have h1 := hyc {(B y n)ᶜ} (by simpa using hn)
    simp only [Finset.coe_singleton, sInter_singleton] at h1
    exact closure_minimal inter_subset_right (hBo y n).isClosed_compl h1 (hBx y n)
  have hyM : y ∉ M := fun hyM ↦ hnot (idx ⟨y, hyM⟩) (h𝒦₀ ⟨⟨y, hyM⟩, rfl⟩)
  have hsep : ∀ n, ∃ t : Finset (Set X), ↑t ⊆ 𝒦 ∧ M ∩ ⋂₀ ↑t ⊆ B y n := by
    intro n
    by_contra hcon
    push Not at hcon
    refine hnot n (h𝒦.2 ⟨fun K hK ↦ ?_, fun t ht ↦ ?_⟩ (subset_insert _ _) (mem_insert _ _))
    · rcases hK with rfl | hK
      · exact (hBo y n).isClosed_compl
      · exact h𝒦P.1 K hK
    · have ht' : ↑(t.erase (B y n)ᶜ) ⊆ 𝒦 := by
        intro K hK
        rw [Finset.coe_erase] at hK
        exact (ht hK.1).resolve_left hK.2
      obtain ⟨w, ⟨hwM, hw⟩, hwB⟩ := not_subset.1 (hcon _ ht')
      refine ⟨w, hwM, fun K hK ↦ ?_⟩
      by_cases hKe : K = (B y n)ᶜ
      · exact hKe ▸ hwB
      · exact hw K (Finset.mem_erase.2 ⟨hKe, hK⟩)
  choose t ht htB using hsep
  let T : ℕ → Finset (Set X) := fun n ↦ (Finset.range (n + 1)).biUnion t
  have hT : ∀ n, ↑(T n) ⊆ 𝒦 := by
    intro n K hK
    obtain ⟨k, -, hk⟩ := Finset.mem_biUnion.1 hK
    exact ht k hk
  choose z hzM hzT using fun n ↦ h𝒦P.2 (T n) (hT n)
  obtain ⟨zl, hzlM, hzl⟩ := hb z hzM
  have hzlB : ∀ n, zl ∈ B y n := by
    intro n
    refine htB n ⟨hzlM, fun K hK ↦ ?_⟩
    have hKc : IsClosed K := h𝒦P.1 K (ht n hK)
    have hev : K ∈ map z atTop := by
      refine mem_map.2 (mem_atTop_sets.2 ⟨n, fun m hm ↦ hzT m K ?_⟩)
      exact Finset.mem_biUnion.2 ⟨n, Finset.mem_range.2 (by omega), hK⟩
    exact hKc.closure_eq ▸ hzl.mem_closure_of_mem _ hev
  have hzy : zl = y := by
    by_contra hne'
    obtain ⟨n, hn⟩ := hBb y {zl}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hne'))
    exact hn (hzlB n) rfl
  exact hyM (hzy ▸ hzlM)

private theorem mk_iUnion_le_mul' {ι α : Type} (f : ι → Set α) {c : Cardinal}
    (hc : ∀ i, #(f i) ≤ c) : #(⋃ i, f i) ≤ #ι * c :=
  mk_iUnion_le_sum_mk.trans ((sum_le_sum _ _ hc).trans (sum_const' ι c).le)

private theorem mk_finset_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  by_cases hinf : Infinite α
  · rw [mk_finset_of_infinite]
    exact hα
  · have : Finite α := not_infinite_iff_finite.1 hinf
    exact mk_le_aleph0.trans aleph0_lt_continuum.le

private theorem mk_omegaOne_le_continuum : #OmegaOne ≤ 𝔠 := by
  have hmk : #OmegaOne = aleph 1 := by
    change #(ω₁ : Ordinal.{0}).ToType = _
    rw [mk_toType, Ordinal.card_omega]
  rw [hmk]
  exact aleph_one_le_continuum

private theorem continuum_add_self : (𝔠 : Cardinal) + 𝔠 = 𝔠 :=
  add_eq_self aleph0_lt_continuum.le

private theorem continuum_mul_self : (𝔠 : Cardinal) * 𝔠 = 𝔠 :=
  mul_eq_self aleph0_lt_continuum.le

/-- Every compact, first-countable `T₁` space has cardinality at most the continuum. -/
theorem mk_le_continuum (X : Type) [TopologicalSpace X] [CompactSpace X] [T1Space X]
    [FirstCountableTopology X] : #X ≤ 𝔠 := by
  classical
  cases isEmpty_or_nonempty X with
  | inl he => simp
  | inr hn =>
  obtain ⟨x₀⟩ := hn
  have hbase : ∀ x : X, ∃ B : ℕ → Set X, (∀ n, IsOpen (B n) ∧ x ∈ B n) ∧
      ∀ V ∈ 𝓝 x, ∃ n, B n ⊆ V := by
    intro x
    obtain ⟨u, hu⟩ := Filter.exists_antitone_basis (𝓝 x)
    choose B hBu hBo hxB using fun n ↦ mem_nhds_iff.1 (hu.mem n)
    refine ⟨B, fun n ↦ ⟨hBo n, hxB n⟩, fun V hV ↦ ?_⟩
    obtain ⟨n, hn⟩ := hu.mem_iff.1 hV
    exact ⟨n, (hBu n).trans hn⟩
  choose B hB hBb using hbase
  -- the two selection functions
  let pick : Finset (X × ℕ) → X := fun s ↦
    if h : (⋃ p ∈ s, B p.1 p.2) ≠ univ then Classical.choose (nonempty_compl.2 h) else x₀
  have hpick : ∀ s : Finset (X × ℕ), (⋃ p ∈ s, B p.1 p.2) ≠ univ →
      pick s ∉ ⋃ p ∈ s, B p.1 p.2 := fun s h ↦ by
    simp only [pick, dite_eq_left_of_eq_true (eq_true h)]
    exact Classical.choose_spec (nonempty_compl.2 h)
  let clu : (ℕ → X) → X := fun f ↦ Classical.choose (exists_clusterPt_of_compactSpace (map f atTop))
  have hclu : ∀ f : ℕ → X, MapClusterPt (clu f) atTop f := fun f ↦
    Classical.choose_spec (exists_clusterPt_of_compactSpace (map f atTop))
  let step : Set X → Set X := fun S ↦
    S ∪ range (fun u : Finset (↥S × ℕ) ↦ pick (u.image fun p ↦ (p.1.val, p.2))) ∪
      range (fun f : ℕ → ↥S ↦ clu fun n ↦ (f n).val)
  let F : OmegaOne → Set X :=
    WellFounded.fix (wellFounded_lt (α := OmegaOne)) fun α rec ↦
      step (⋃ β : Iio α, rec β.val β.property)
  have hF_eq : ∀ α : OmegaOne, F α = step (⋃ β : Iio α, F β.val) := fun α ↦ by
    dsimp only [F]
    rw [WellFounded.fix_eq]
  have hstep_sub : ∀ S : Set X, S ⊆ step S := fun S ↦ subset_union_left.trans subset_union_left
  have hF_sub : ∀ {β α : OmegaOne}, β < α → F β ⊆ F α := fun {β α} hβα ↦ by
    rw [hF_eq α]
    exact (subset_iUnion (fun γ : Iio α ↦ F γ.val) ⟨β, hβα⟩).trans (hstep_sub _)
  have hF_mono : Monotone F := fun β α hle ↦ by
    rcases hle.lt_or_eq with hlt | rfl
    · exact hF_sub hlt
    · exact Subset.rfl
  have hF_card : ∀ α : OmegaOne, #(F α) ≤ 𝔠 := by
    intro α
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      rw [hF_eq α]
      set S : Set X := ⋃ β : Iio α, F β.val
      have hS : #S ≤ 𝔠 := by
        calc
          #S ≤ #(Iio α) * 𝔠 := mk_iUnion_le_mul' _ fun β ↦ ih β.val β.property
          _ ≤ ℵ₀ * 𝔠 := mul_le_mul' (le_aleph0_iff_set_countable.2 (OmegaOne.countable_Iio α))
              le_rfl
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' aleph0_lt_continuum.le le_rfl
          _ = 𝔠 := continuum_mul_self
      have hprod : #(↥S × ℕ) ≤ 𝔠 := by
        rw [mk_prod, lift_id, lift_id, mk_nat]
        calc
          #S * ℵ₀ ≤ 𝔠 * 𝔠 := mul_le_mul' hS aleph0_lt_continuum.le
          _ = 𝔠 := continuum_mul_self
      have hseq : #(ℕ → ↥S) ≤ 𝔠 := by
        rw [← power_def, mk_nat]
        calc
          #S ^ ℵ₀ ≤ 𝔠 ^ ℵ₀ := power_le_power_right hS
          _ = 𝔠 := continuum_power_aleph0
      calc
        #(step S) ≤ #((S ∪ range (fun u : Finset (↥S × ℕ) ↦
              pick (u.image fun p ↦ (p.1.val, p.2))) : Set X)) +
            #(range (fun f : ℕ → ↥S ↦ clu fun n ↦ (f n).val)) := mk_union_le _ _
        _ ≤ (#S + #(Finset (↥S × ℕ))) + #(ℕ → ↥S) :=
            add_le_add ((mk_union_le _ _).trans (add_le_add le_rfl mk_range_le)) mk_range_le
        _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add hS (mk_finset_le_continuum hprod)) hseq
        _ = 𝔠 := by rw [continuum_add_self, continuum_add_self]
  let M : Set X := ⋃ α : OmegaOne, F α
  -- the closure properties of `M`
  have hcount : ∀ {ι : Type} [Countable ι] (x : ι → X), (∀ i, x i ∈ M) →
      ∃ γ : OmegaOne, ∀ i, x i ∈ ⋃ β : Iio (Order.succ γ), F β.val := by
    intro ι _ x hx
    choose α hα using fun i ↦ mem_iUnion.1 (hx i)
    obtain ⟨γ, hγ⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
    exact ⟨γ, fun i ↦ mem_iUnion.2 ⟨⟨γ, Order.lt_succ γ⟩, hF_mono (hγ ⟨i, rfl⟩) (hα i)⟩⟩
  have hMstep : ∀ γ : OmegaOne, step (⋃ β : Iio (Order.succ γ), F β.val) ⊆ M := fun γ ↦ by
    rw [← hF_eq]
    exact subset_iUnion F _
  have hMU : M = univ := by
    refine eq_univ_of_closed B (fun x n ↦ (hB x n).1) (fun x n ↦ (hB x n).2) hBb
      (fun s hs hsU ↦ ?_) (fun f hf ↦ ?_)
    · obtain ⟨γ, hγ⟩ := hcount (fun p : s ↦ p.val.1) fun p ↦ hs p.val p.property
      set S : Set X := ⋃ β : Iio (Order.succ γ), F β.val
      let u : Finset (↥S × ℕ) := s.attach.image fun p ↦ (⟨p.val.1, hγ p⟩, p.val.2)
      have hu : u.image (fun p ↦ (p.1.val, p.2)) = s := by
        ext p
        simp only [u, Finset.mem_image, Finset.mem_attach, true_and]
        constructor
        · rintro ⟨_, ⟨q, rfl⟩, rfl⟩
          exact q.property
        · intro hp
          exact ⟨_, ⟨⟨p, hp⟩, rfl⟩, rfl⟩
      refine ⟨pick s, hMstep γ (subset_union_left (subset_union_right ⟨u, ?_⟩)), hpick s hsU⟩
      exact congrArg pick hu
    · obtain ⟨γ, hγ⟩ := hcount f hf
      refine ⟨clu f, hMstep γ (subset_union_right ⟨fun n ↦ ⟨f n, hγ n⟩, rfl⟩), hclu f⟩
  calc
    #X = #(univ : Set X) := mk_univ.symm
    _ = #M := by rw [hMU]
    _ ≤ #OmegaOne * 𝔠 := mk_iUnion_le_mul' F hF_card
    _ ≤ 𝔠 * 𝔠 := mul_le_mul' mk_omegaOne_le_continuum le_rfl
    _ = 𝔠 := continuum_mul_self

/-- **TBE-OP-4851** is true: every compact, first-countable `T₁` space has at most `𝔠` points. -/
theorem proved :
    TopologyByExample.OpenProblems.FrontierMined.SharpnessCompactFirstCountableNotT2CardLeC :=
  fun X _ _ _ _ ↦ mk_le_continuum X

end TopologyByExample.OpenProblems.Solutions.TbeOp4851

end
end _Consolidated_004

-- Source: TbeOp4854.lean
section _Consolidated_005

/-!
# A Hausdorff ccc F-space that is not extremally disconnected

Problem TBE-OP-4854 asks whether every Hausdorff F-space with the countable chain condition is
extremally disconnected, that is, whether complete regularity can be dropped from the classical
theorem that a ccc F-space which is Tychonoff is extremally disconnected. It cannot.

The irrational slope topology on the rational upper half-plane is a countable Hausdorff space in
which the closures of any two nonempty open sets meet. Consequently every continuous real-valued
function on it is constant: two distinct values would have disjoint closed neighbourhoods, whose
preimages contain nonempty open sets with disjoint closures. So the F-space condition holds
trivially (of two disjoint cozero sets one is empty). The space is countable, hence has the
countable chain condition. It is not extremally disconnected: if the closure of an open set `U`
were open, then for an open set `V` disjoint from `U` the closures of `U` and `V` would be
disjoint, and the Hausdorff property provides nonempty such `U` and `V`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4854

open Set Topology

/-- Every continuous real-valued function on the irrational slope space is constant. -/
theorem continuousMap_eq (f : C(IrrationalSlope, ℝ)) (a b : IrrationalSlope) : f a = f b := by
  by_contra hne
  set r := dist (f a) (f b) / 3 with hr
  have hd : 0 < dist (f a) (f b) := dist_pos.2 hne
  have hr0 : 0 < r := by positivity
  have hU : IsOpen (f ⁻¹' Metric.ball (f a) r) := Metric.isOpen_ball.preimage f.continuous
  have hV : IsOpen (f ⁻¹' Metric.ball (f b) r) := Metric.isOpen_ball.preimage f.continuous
  obtain ⟨x, hxU, hxV⟩ := IrrationalSlope.closure_inter_closure_nonempty _ _ hU hV
    ⟨a, Metric.mem_ball_self hr0⟩ ⟨b, Metric.mem_ball_self hr0⟩
  have hcU : closure (f ⁻¹' Metric.ball (f a) r) ⊆ f ⁻¹' Metric.closedBall (f a) r :=
    closure_minimal (preimage_mono Metric.ball_subset_closedBall)
      (Metric.isClosed_closedBall.preimage f.continuous)
  have hcV : closure (f ⁻¹' Metric.ball (f b) r) ⊆ f ⁻¹' Metric.closedBall (f b) r :=
    closure_minimal (preimage_mono Metric.ball_subset_closedBall)
      (Metric.isClosed_closedBall.preimage f.continuous)
  have hdisj : Disjoint (Metric.closedBall (f a) r) (Metric.closedBall (f b) r) :=
    Metric.closedBall_disjoint_closedBall (by rw [hr]; linarith)
  exact hdisj.ne_of_mem (hcU hxU) (hcV hxV) rfl

/-- The irrational slope space is an F-space, since its cozero sets are empty or everything. -/
theorem fSpace : FSpace IrrationalSlope := by
  refine ⟨fun f g hfg ↦ ?_⟩
  by_cases hf : ∃ x, f x ≠ 0
  · obtain ⟨x₀, hx₀⟩ := hf
    have hfu : {x | f x ≠ 0} = univ :=
      eq_univ_of_forall fun x ↦ by simpa [continuousMap_eq f x x₀] using hx₀
    have hge : {x | g x ≠ 0} = ∅ := by
      rw [hfu] at hfg
      exact (univ_disjoint.1 hfg)
    rw [hge, closure_empty]
    exact disjoint_empty _
  · push Not at hf
    have hfe : {x | f x ≠ 0} = ∅ := eq_empty_of_forall_notMem fun x hx ↦ hx (hf x)
    rw [hfe, closure_empty]
    exact empty_disjoint _

/-- The irrational slope space has the countable chain condition, being countable. -/
theorem ccc : ∀ S : Set (Set IrrationalSlope),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  fun _ hS hd ↦ hd.countable_of_isOpen (fun s hs ↦ (hS s hs).1) fun s hs ↦ (hS s hs).2

/-- The irrational slope space is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ ExtremallyDisconnected IrrationalSlope := by
  intro hED
  obtain ⟨q, -, hq⟩ := IrrationalSlope.exists_ne_mem_nhd IrrationalSlope.top one_pos
  obtain ⟨U, V, hU, hV, hpU, hqV, hUV⟩ := t2_separation hq
  have hcU : IsOpen (closure U) := hED.open_closure U hU
  have hVc : Disjoint (closure U) V := (hUV.closure_left hV)
  obtain ⟨x, hxU, hxV⟩ := IrrationalSlope.closure_inter_closure_nonempty _ _ hU hV ⟨_, hpU⟩
    ⟨_, hqV⟩
  exact (hVc.closure_right hcU).ne_of_mem hxU hxV rfl

/-- **TBE-OP-4854** is false: complete regularity cannot be dropped from the theorem that a ccc
F-space is extremally disconnected. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessFSpaceCccDropCompletelyRegular :=
  fun h ↦ not_extremallyDisconnected (h IrrationalSlope inferInstance fSpace ccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp4854

end
end _Consolidated_005

-- Source: TbeOp4855.lean
section _Consolidated_006

/-!
# TBE-OP-4855: a hereditarily paracompact linearly ordered space need not be first countable

We disprove `SharpnessLinearlyOrderableHparFirstCountable`. The counterexample is the linear
order `ω₁ ×ₗ ℤ` (lexicographic) with a top element `⊤` adjoined, carrying its order topology.

* Every point `(α, n)` other than `⊤` has an immediate predecessor `(α, n - 1)` and an immediate
  successor `(α, n + 1)`, so it is the open interval between them and hence isolated.
* A space with at most one non-isolated point is paracompact: keep one member of the cover
  containing that point and refine the rest of the space into singletons. Every subspace again
  has at most one non-isolated point, so the space is hereditarily paracompact.
* The neighbourhoods `(x, ⊤]` form a base at `⊤`. A countable base would yield countably many
  `x < ⊤`, all bounded by some `y < ⊤` because every countable set of countable ordinals is
  bounded, and then `(y, ⊤]` would contain no member of the base.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4855

/-- **TBE-OP-4855** is false: `ω₁ ×ₗ ℤ` with a top point adjoined is a linearly ordered,
hereditarily paracompact space that is not first countable. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessLinearlyOrderableHparFirstCountable :=
  fun h ↦ not_firstCountableTopology
    (h Space ⟨inferInstance, inferInstance⟩ hereditarilyParacompactSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4855

end
end _Consolidated_006

-- Source: TbeOp4857.lean
section _Consolidated_007

/-!
# Thin wrapper for TBE-OP-4857
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4857

/-- Resolution of TbeOp4857 via `TopologyByExample.SpaceProperties.MysiorCantorBendixson`. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessRegularFiniteCbRankZdDropNormal :=
  fun h ↦ Mysior.not_zeroDimensionalSpace
    (h Mysior inferInstance inferInstance
      TopologyByExample.SpaceProperties.MysiorCantorBendixson.finiteCantorBendixsonRankSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4857

end
end _Consolidated_007

-- Source: TbeOp4896.lean
section _Consolidated_008

/-!
# Solution wrapper for `TbeOp4896`

The space construction and property proofs live in
`TopologyByExample.Spaces.CountableMetricHedgehog`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4896

open TopologyByExample.Spaces.CountableMetricHedgehog in
/-- The noncompact locally connected metric hedgehog is Polish and has the
fixed-point property. -/
theorem disproved : ¬ FrontierMined.SharpnessPolishLocallyConnectedNonCompactNotFpp := by
  intro H
  have : CompleteSpace Hedgehog := closed_carrier.isComplete.completeSpace_coe
  have : TopologicalSpace.SeparableSpace Hedgehog := separable
  exact H Hedgehog inferInstance separable locallyConnected not_compact fpp

end TopologyByExample.OpenProblems.Solutions.TbeOp4896

end
end _Consolidated_008

-- Source: TbeOp4910.lean
section _Consolidated_009

/-!
# Solution wrapper for `TbeOp4910`

The space construction and property proofs live in `TopologyByExample.Spaces.DeletedFortCube`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4910

open TopologyByExample.Spaces.DeletedFortCube in
/-- The coordinate cover of a zero-dimensional deleted Fort cube refutes the implication. -/
public theorem disproved : ¬ FrontierMined.SharpnessZeroDimensionalDimAtMostOneNoLindelof :=
  fun h ↦ not_dimAtMostOneSpace (h Space zeroDimensionalSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4910

end
end _Consolidated_009

-- Source: TbeOp4914.lean
section _Consolidated_010

/-!
# TBE-OP-4914: countable sober locally compact spaces are second countable

We prove `proved : SharpnessCountableSoberLocallyCompactSecondCountableNoCoherent`: every
countable, sober, locally compact space is second countable, with no coherence assumption.

Fix a point `x` and enumerate the space as `e 0, e 1, …`. Let `V n` be the whole space if
`x ∈ closure {e n}` and the complement of `closure {e n}` otherwise; each `V n` is an open
neighbourhood of `x`. Saturating a compact neighbourhood keeps it compact and inside any open set
containing it, so every neighbourhood of `x` contains a compact saturated one. Choose compact
saturated neighbourhoods `K (n + 1) ⊆ K n ∩ V n`. Every point outside an open neighbourhood `O`
of `x` is some `e n` with `x ∉ closure {e n}`, and it is not in `K (n + 1)`; so `⋂ n, K n ⊆ O`.
Sober spaces are well-filtered, so some `K n ⊆ O`. Hence the `K n` form a countable
neighbourhood basis at `x`, and a countable first-countable space is second countable.

The argument and its formal proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean. The agents know of no published source recording this result; it is
not claimed to be new (it may well be known).

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4914

private theorem nhds_countablyGenerated {X : Type*} [TopologicalSpace X] [Countable X]
    [LocallyCompactSpace X] [WellFilteredSpace X] (x : X) : (𝓝 x).IsCountablyGenerated := by
  classical
  let : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  let V (n : ℕ) : Set X := if e n ⤳ x then univ else (closure {e n})ᶜ
  have hV (n : ℕ) : V n ∈ 𝓝 x := by
    dsimp only [V]
    split_ifs with hn
    · exact univ_mem
    · exact isClosed_closure.isOpen_compl.mem_nhds (fun hx ↦ hn (specializes_iff_mem_closure.2 hx))
  let C := {K : Set X // K ∈ 𝓝 x ∧ IsCompact K ∧ IsSaturated K}
  have shrink (U : Set X) (hU : U ∈ 𝓝 x) : ∃ K : C, K.val ⊆ U := by
    obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hU
    obtain ⟨K, hk, hKO, hc⟩ := LocallyCompactSpace.local_compact_nhds x O (hO.mem_nhds hx)
    refine ⟨⟨saturation K, mem_of_superset hk (subset_saturation K),
      IsCompact.saturation hc, isSaturated_saturation K⟩, ?_⟩
    exact fun y hy ↦ hOU (hy O ⟨hO, hKO⟩)
  let K : ℕ → C :=
    Nat.rec (shrink univ univ_mem).choose fun n prev ↦
      (shrink (prev.val ∩ V n) (inter_mem prev.property.1 (hV n))).choose
  have step (n : ℕ) : (K (n + 1)).val ⊆ (K n).val ∩ V n :=
    (shrink _ (inter_mem (K n).property.1 (hV n))).choose_spec
  have anti : Antitone (fun n ↦ (K n).val) :=
    antitone_nat_of_succ_le fun n ↦ (step n).trans inter_subset_left
  have hb : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ (K n).val) := by
    apply hasBasis_iff.mpr
    intro U
    constructor
    · intro hu
      obtain ⟨O, hOU, hO, hx⟩ := mem_nhds_iff.mp hu
      let 𝒦 := range (fun n ↦ (K n).val)
      have hcap : ⋂₀ 𝒦 ⊆ O := by
        intro y hy
        obtain ⟨n, rfl⟩ := he y
        by_contra hout
        have hn : ¬ e n ⤳ x := fun h ↦ hout (h.mem_open hO hx)
        have hyV := (step n (hy _ ⟨n + 1, rfl⟩)).2
        have hnot : e n ∉ closure {e n} := by simpa [V, hn] using hyV
        exact hnot (subset_closure (mem_singleton _))
      obtain ⟨_, ⟨n, rfl⟩, hn⟩ := WellFilteredSpace.exists_subset_of_sInter_subset 𝒦
        (range_nonempty _) anti.directed_ge.directedOn_range
        (fun _ ⟨k, h⟩ ↦ h ▸ (K k).property.2) O hO hcap
      exact ⟨n, trivial, hn.trans hOU⟩
    · rintro ⟨n, -, hn⟩
      exact mem_of_superset (K n).property.1 hn
  exact hb.isCountablyGenerated

/-- Every countable sober locally compact space is second countable. -/
public theorem proved :
    FrontierMined.SharpnessCountableSoberLocallyCompactSecondCountableNoCoherent := by
  intro X _ _ _ _
  let : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  let : FirstCountableTopology X := ⟨nhds_countablyGenerated⟩
  infer_instance

end TopologyByExample.OpenProblems.Solutions.TbeOp4914

end _Consolidated_010

-- Source: TbeOp4915.lean
section _Consolidated_011

/-!
# TBE-OP-4915: compact scattered spaces are sequentially compact

We prove `proved : SharpnessCompactScatteredSeqCompactNoT2`: every compact scattered space is
sequentially compact, with no separation axiom.

Fix a sequence `u`. By compactness and Zorn's lemma there is a minimal closed set `K` that meets
the set of cluster points of every subsequence of `u` (for a chain of such sets, the closed sets
`C ∩ L`, with `L` the closed set of cluster points of a fixed subsequence, have the finite
intersection property). `K` is nonempty; let `x` be isolated in `K`, say `V ∩ K = {x}` with `V`
open. By minimality, `K \ V` fails the property, so some subsequence `v` has no cluster point in
`K \ V`. Every subsequence of `v` has a cluster point in `K`, which is a cluster point of `v`,
hence equals `x`. So every subsequence of `v` clusters at `x`, and therefore `v` converges to `x`.

The argument and its formal proof were written by OpenAI's Codex (GPT-6.2 Astra) and checked by
Claude agents and by Lean. The agents know of no published source recording this result; it is
not claimed to be new (it may well be known).

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Filter Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4915

variable {X : Type*} [TopologicalSpace X]

private def meetsSubsequences (u : ℕ → X) (K : Set X) : Prop :=
  ∀ φ : ℕ → ℕ, StrictMono φ → ∃ x ∈ K, MapClusterPt x atTop (u ∘ φ)

private theorem exists_minimal_closed [CompactSpace X] (u : ℕ → X) :
    ∃ K, Minimal (fun K ↦ IsClosed K ∧ meetsSubsequences u K) K := by
  let S : Set (Set X) := {K | IsClosed K ∧ meetsSubsequences u K}
  have hu : univ ∈ S := ⟨isClosed_univ, fun φ _ ↦
    isCompact_univ.exists_clusterPt (f := map (u ∘ φ) atTop) (le_principal_iff.2 univ_mem)⟩
  refine (zorn_superset_nonempty S ?_ univ hu).imp fun _ h ↦ h.2
  intro C hCS hchain hne
  have : Nonempty C := hne.to_subtype
  refine ⟨⋂ c : C, (c : Set X), ⟨isClosed_iInter (fun c ↦ (hCS c.property).1), ?_⟩,
    fun c hc ↦ iInter_subset (fun d : C ↦ (d : Set X)) ⟨c, hc⟩⟩
  intro φ hφ
  let L : Set X := {x | MapClusterPt x atTop (u ∘ φ)}
  have hcL (c : C) : IsClosed ((c : Set X) ∩ L) :=
    (hCS c.property).1.inter isClosed_setOfPred_clusterPt
  have hrev : IsChain (· ⊇ ·) C := hchain.symm
  have hd := hrev.directedOn.directed_val
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun c : C ↦ (c : Set X) ∩ L)
    (fun c d ↦ by
      obtain ⟨e, hec, hed⟩ := hd c d
      exact ⟨e, inter_subset_inter_left _ hec, inter_subset_inter_left _ hed⟩)
    (fun c ↦ (hCS c.property).2 φ hφ) (fun c ↦ (hcL c).isCompact) hcL
  exact ⟨x, mem_iInter.2 (fun c ↦ (mem_iInter.1 hx c).1),
    (mem_iInter.1 hx ⟨hne.some, hne.some_mem⟩).2⟩

/-- Every compact scattered space is sequentially compact, with no separation assumption. -/
theorem proved : FrontierMined.SharpnessCompactScatteredSeqCompactNoT2 := by
  intro X tX hcompact hscattered
  rw [seqCompactSpace_iff]
  intro u _
  obtain ⟨K, hK⟩ := exists_minimal_closed u
  obtain ⟨a, ha, -⟩ := hK.prop.2 id strictMono_id
  obtain ⟨x, hx, U, hU, hUK⟩ :=
    (scatteredSpace_iff_exists_isolated.1 hscattered) K ⟨a, ha⟩
  obtain ⟨V, hVU, hV, hxV⟩ := mem_nhds_iff.1 hU
  have hremove : ¬ meetsSubsequences u (K \ V) := by
    intro h
    have heq := hK.eq_of_subset ⟨hK.prop.1.sdiff hV, h⟩ sdiff_subset
    exact ((heq.symm ▸ hx : x ∈ K \ V).2 hxV)
  unfold meetsSubsequences at hremove
  push Not at hremove
  obtain ⟨φ, hφ, hav⟩ := hremove
  refine ⟨x, mem_univ x, φ, hφ, ?_⟩
  rw [tendsto_nhds]
  intro W hW hxW
  by_contra h
  obtain ⟨ψ, hψ, hout⟩ := extraction_of_frequently_atTop (not_eventually.1 h)
  obtain ⟨y, hy, hcl⟩ := hK.prop.2 (φ ∘ ψ) (hφ.comp hψ)
  have hcl' : MapClusterPt y atTop ((u ∘ φ) ∘ ψ) := hcl
  have hyV : y ∈ V := by
    by_contra hyV
    exact hav y ⟨hy, hyV⟩ (hcl'.of_comp hψ.tendsto_atTop)
  have hyx : y = x := hUK ⟨hVU hyV, hy⟩
  exact (hW.isClosed_compl.mem_of_mapClusterPt hcl' (Eventually.of_forall hout)) (hyx ▸ hxW)

end TopologyByExample.OpenProblems.Solutions.TbeOp4915

end
end _Consolidated_011

-- Source: TbeOp4916.lean
section _Consolidated_012

/-!
# Connected second-countable countable dense homogeneous spaces are homogeneous

Problem TBE-OP-4916 asks whether every preconnected, second-countable, countable dense
homogeneous space is homogeneous, without a Baire category hypothesis and without any separation
axiom. The answer is yes.

Fix `x` and let `O` be its orbit under the autohomeomorphisms. If `O` had empty interior, its
complement would be dense, and by second countability it would contain a countable dense set `D`.
An autohomeomorphism carrying the countable dense set `insert x D` onto `D` would send `x` into
`D`, outside the orbit of `x`, which is absurd. So `O` has an interior point, and translating
it by autohomeomorphisms shows that `O` is open. Every orbit is open, so `O` is also closed, and
preconnectedness gives `O = univ`.

## References and sources

* J. van Mill, "On countable dense and n-homogeneity", *Canad. Math. Bull.* 56 (2013),
  860–869, Introduction, Theorem 3.1 and Corollary 3.2 (read): for Tychonoff spaces, with
  separability included in the definition of countable dense homogeneity, every connected
  countable dense homogeneous space is homogeneous; van Mill attributes this to Fitzpatrick and
  Lauer, and the first countable case to Bennett. The statement proved here assumes no separation
  axiom.

The argument, which uses no separation axiom, was proposed by an AI model (OpenAI's Codex, GPT-6.2
Astra) asked for help on this problem, and checked by the agents and by Lean. The last step is
the library's `TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous`. Not claimed as
new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4916

variable {X : Type} [TopologicalSpace X]

/-- The orbit of `x` under the autohomeomorphisms of `X`. -/
def orbit (x : X) : Set X := {y | ∃ h : X ≃ₜ X, h x = y}

/-- An orbit with an interior point is open. -/
theorem isOpen_orbit_of_nonempty_interior {x : X} (hx : (interior (orbit x)).Nonempty) :
    IsOpen (orbit x) := by
  obtain ⟨z, hz⟩ := hx
  have hzO : z ∈ orbit x := interior_subset hz
  obtain ⟨m, rfl⟩ := hzO
  refine isOpen_iff_forall_mem_open.2 ?_
  rintro _ ⟨k, rfl⟩
  let φ : X ≃ₜ X := m.symm.trans k
  refine ⟨φ '' interior (orbit x), ?_, φ.isOpenMap _ isOpen_interior, ⟨m x, hz, by simp [φ]⟩⟩
  rintro _ ⟨_, hw, rfl⟩
  obtain ⟨j, rfl⟩ := interior_subset hw
  exact ⟨j.trans φ, rfl⟩

/-- In a second-countable countable dense homogeneous space every orbit has an interior point. -/
theorem nonempty_interior_orbit [SecondCountableTopology X]
    [TopologyByExample.CountableDenseHomogeneousSpace X] (x : X) :
    (interior (orbit x)).Nonempty := by
  by_contra hne
  rw [not_nonempty_iff_eq_empty, interior_eq_empty_iff_dense_compl] at hne
  obtain ⟨D, hDsub, hDc, hDd⟩ := hne.exists_countable_dense_subset
  obtain ⟨h, hh⟩ := TopologyByExample.CountableDenseHomogeneousSpace.out (insert x D) D
    (hDc.insert x) (hDd.mono (subset_insert _ _)) hDc hDd
  have : h x ∈ D := hh ▸ mem_image_of_mem h (mem_insert x D)
  exact hDsub this ⟨h, rfl⟩

/-- In a second-countable countable dense homogeneous space every orbit is open. -/
theorem openOrbitsSpace [SecondCountableTopology X]
    [TopologyByExample.CountableDenseHomogeneousSpace X] : TopologyByExample.OpenOrbitsSpace X :=
  ⟨fun x => isOpen_orbit_of_nonempty_interior (nonempty_interior_orbit x)⟩

/-- Every preconnected, second-countable, countable dense homogeneous space is homogeneous. -/
theorem homogeneousSpace [PreconnectedSpace X] [SecondCountableTopology X]
    [TopologyByExample.CountableDenseHomogeneousSpace X] :
    TopologyByExample.HomogeneousSpace X :=
  have := openOrbitsSpace (X := X)
  TopologyByExample.HomeoGroups.openOrbits_connected_homogeneous

/-- The answer to the problem is positive. -/
theorem proved : FrontierMined.SharpnessConnectedSecondCountableCdhHomogeneousNoBaire :=
  fun _ _ _ _ _ => homogeneousSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp4916

end
end _Consolidated_012

-- Source: TbeOp4919.lean
section _Consolidated_013

/-!
# Solution wrapper for `TbeOp4919`

The space construction and property proofs live in
`TopologyByExample.Spaces.TopologistsSineCurveChain`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4919

open TopologyByExample.Spaces.TopologistsSineCurveChain in
/-- The chain of sine curves is locally compact, noncompact and Polish, and has the
fixed-point property. This refutes the proposed removal of local connectedness. -/
theorem disproved : ¬ FrontierMined.SharpnessPolishLocallyCompactNonCompactNotFppNoLc :=
  fun h ↦ h Space inferInstance inferInstance inferInstance not_compact fixedPoint

end TopologyByExample.OpenProblems.Solutions.TbeOp4919

end
end _Consolidated_013

-- Source: TbeOp4920.lean
section _Consolidated_014

/-!
# Solution wrapper for `TbeOp4920`

The space construction and property proofs live in
`TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4920

open TopologyByExample.Spaces.RigidNowhereLocallyCompactPolish in
/-- The zero-dimensionality hypothesis cannot be omitted. -/
theorem disproved : ¬FrontierMined.SharpnessPolishNowhereLocallyCompactRigidDiscreteNoZeroDim :=
  fun h ↦ not_discreteTopology
    (h Space isCompletelyMetrizableSpace separableSpace nowhereLocallyCompactSpace rigidSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4920

end
end _Consolidated_014

-- Source: TbeOp4921.lean
section _Consolidated_015

/-!
# Thin wrapper for TBE-OP-4921 importing `CdhSigmaCompactLocallyCompact`
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4921

open TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-4921: every σ-compact, second-countable Hausdorff countable dense homogeneous space is
locally compact. -/
theorem proved : SharpnessSigmaCompactSecondCountableT2CdhLocallyCompactNoBaire :=
  fun _ _ _ _ _ _ ↦ TopologyByExample.CdhLocallyCompact.locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp4921

end
end _Consolidated_015

-- Source: TbeOp4922.lean
section _Consolidated_016

/-!
# Solution wrapper for `TbeOp4922`

The space construction and property proofs live in
`TopologyByExample.Spaces.HighDimDispersionPolishSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4922

open TopologyByExample.Spaces.HighDimDispersionPolishSpace in
/-- A Polish space with a dispersion point can have covering dimension greater than one. -/
public theorem disproved : ¬ FrontierMined.ImplicationPolishDispersionPointDimAtMostOne :=
  fun h ↦ not_dimAtMostOneSpace
    (h Space isCompletelyMetrizableSpace separableSpace hasDispersionPoint)

end TopologyByExample.OpenProblems.Solutions.TbeOp4922

end
end _Consolidated_016

-- Source: TbeOp4923.lean
section _Consolidated_017

/-!
# Thin wrapper for TBE-OP-4923
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4923

/-- Resolution of TbeOp4923 via `TopologyByExample.SpaceProperties.ArclessDispersion`. -/
theorem disproved : ¬ FrontierMined.ImplicationPolishTotallyPathDiscCountableDispersionPunctiform :=
  fun h ↦ by
    let := TopologicalSpace.metrizableSpaceMetric SineInsertionConstruction.Space
    have hp := h SineInsertionConstruction.Space inferInstance inferInstance inferInstance
      TopologyByExample.SpaceProperties.ArclessDispersion.hasCountableDispersionSet
    exact not_subsingleton SineInsertionConstruction.Space ⟨fun a b ↦ hp.out Set.univ isCompact_univ
      isPreconnected_univ (Set.mem_univ a) (Set.mem_univ b)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4923

end
end _Consolidated_017

-- Source: TbeOp4924.lean
section _Consolidated_018

/-!
# Thin wrapper for TBE-OP-4924
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4924

/-- Resolution of TbeOp4924 via `TopologyByExample.SpaceProperties.PseudoArcPowerDim`. -/
public theorem disproved :
    ¬ FrontierMined.ImplicationPolishCompactTotallyPathDiscWeaklyInfiniteDim := by
  intro h
  let : TotallyPathDisconnectedSpace PseudoArcConstruction.Space :=
    PseudoArcConstruction.totallyPathDisconnectedSpace
  exact TopologyByExample.SpaceProperties.PseudoArcPowerDim.not_weaklyInfiniteDimensional
    (h (ℕ → PseudoArcConstruction.Space) inferInstance inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4924

end
end _Consolidated_018

-- Source: TbeOp4925.lean
section _Consolidated_019

/-!
# Solution wrapper for `TbeOp4925`

The space construction and property proofs live in
`TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4925

open TopologyByExample.Spaces.CompactT1NonCompactOpenHomeoSpace in
/-- There is a compact T₁ space with discontinuous compact-open inversion. -/
theorem disproved : ¬ FrontierMined.ImplicationCompactT1CompactOpenHomeoGroup :=
  fun h ↦ inversion_fails (h Point inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4925

end
end _Consolidated_019

-- Source: TbeOp4926.lean
section _Consolidated_020

/-!
# A countable dense homogeneous Polish group without strong local homogeneity

Use the dyadic subgroup of ℓ², whose nth coordinate is an integer multiple of 2⁻ⁿ
(`TopologyByExample.DyadicL2Group`). This separable group is countable dense homogeneous
and fails to be zero-dimensional. Its inclusion into Erdős space separates distinct points
by clopen sets. Strong local homogeneity would then give a clopen basis.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4926

/-- TBE-OP-4926 fails even for separable completely metrizable abelian groups. -/
public theorem disproved : ¬ FrontierMined.ImplicationT0CdhGroupStronglyLocallyHomogeneous :=
  fun h ↦ DyadicL2Group.not_stronglyLocallyHomogeneous
    (h DyadicL2Group inferInstance DyadicL2Group.countableDenseHomogeneous
      DyadicL2Group.admitsTopologicalGroupStructure)

end TopologyByExample.OpenProblems.Solutions.TbeOp4926

end _Consolidated_020

-- Source: TbeOp4927.lean
section _Consolidated_021

/-!
# TBE-OP-4927: a compact T₀ homogeneous space need not be bihomogeneous

The catalogue statement `FrontierMined.ImplicationCompactT0HomogeneousBihomogeneous` is an
implication proposed by this project's homeomorphism-group implication miner: is every compact
T₀ homogeneous space bihomogeneous? It assumes neither the Hausdorff property nor connectedness
nor metrizability. (A compact homogeneous T₀ space is automatically T₁, since a minimal nonempty
closed set of a compact T₀ space is a point, so the statement is the same for compact T₁ spaces;
this remark is not formalized here.)

The answer is no. The counterexample here is the integers with a compact T₁ topology in which
every homeomorphism is a translation
(`TopologyByExample.OpenProblems.Solutions.TbeOp4927.Space`): translations make it homogeneous,
and no translation exchanges two points. (The space is not Hausdorff, since any two nonempty
open sets meet; this is not formalized here.) The construction and its proof are the agents' own;
they are elementary and are not claimed as new.

This space is **not** Kuperberg's continuum and says nothing about Knaster's problem for
continua (compact connected metric spaces), which the catalogue prose mentions as context.
That problem was answered negatively by K. Kuperberg, *On the bihomogeneity problem of Knaster*,
Trans. Amer. Math. Soc. 321 (1990), whose homogeneous, non-bihomogeneous continuum also refutes
the statement here; that paper was not read and is not used or formalized.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

/-- **TBE-OP-4927, negative answer.** Not every compact T₀ homogeneous space is bihomogeneous:
the integers with the compact T₁ topology of
`TopologyByExample.OpenProblems.Solutions.TbeOp4927.Space`, in which every homeomorphism is a
translation, are a counterexample. This is not Kuperberg's continuum. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.ImplicationCompactT0HomogeneousBihomogeneous :=
  fun H => not_bihomogeneous (H Space inferInstance inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4927

end
end _Consolidated_021

-- Source: TbeOp4928.lean
section _Consolidated_022

/-!
# Thin wrapper for TbeOp4928 importing `TopologyByExample.Theorems.SpaceProperties.OpenLongRayHomeo`
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4928

/-- Resolution of TbeOp4928 via `TopologyByExample.SpaceProperties.OpenLongRayHomeo`. -/
public theorem disproved : ¬ FrontierMined.ImplicationT0HomogeneousHfppBihomogeneous := by
  intro hall
  exact TopologyByExample.SpaceProperties.OpenLongRayHomeo.not_bihomogeneous_openLongRay
    (hall OpenLongRay inferInstance
      TopologyByExample.SpaceProperties.OpenLongRayHomeo.homogeneous_openLongRay
      TopologyByExample.SpaceProperties.OpenLongRayHomeo.hfpp_openLongRay)

end TopologyByExample.OpenProblems.Solutions.TbeOp4928

end
end _Consolidated_022

-- Source: TbeOp4931.lean
section _Consolidated_023

/-!
# Solution wrapper for `TbeOp4931`

The space construction and property proofs live in
`TopologyByExample.Spaces.WilanskyUltrafilterSpace`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4931

open TopologyByExample.Spaces.WilanskyUltrafilterSpace in
/-- The natural-number sequence has two limits in the one-point compactification of a US space. -/
theorem disproved : ¬ FrontierMined.TransferOnePointUniqueSequentialLimits :=
  fun h ↦ not_uniqueSequentialLimits_onePoint (h Space unique)

end TopologyByExample.OpenProblems.Solutions.TbeOp4931

end
end _Consolidated_023

-- Source: TbeOp4932.lean
section _Consolidated_024

/-!
# Thin wrapper for TBE-OP-4932
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4932

/-- Resolution of TbeOp4932 via `TopologyByExample.SpaceProperties.DeletedPlankRadial`. -/
theorem disproved : ¬ FrontierMined.TransferOnePointRadial := by
  classical
  intro h
  have hrad := h DeletedTychonoffPlank
    TopologyByExample.SpaceProperties.DeletedPlankRadial.radial_deletedPlank
  let corner : OnePoint OmegaOne × OnePoint ℕ := (OnePoint.infty, OnePoint.infty)
  let eqv : OnePoint DeletedTychonoffPlank ≃ OnePoint OmegaOne × OnePoint ℕ :=
    { toFun := fun x ↦ match x with
        | OnePoint.infty => corner
        | (y : DeletedTychonoffPlank) => y.val
      invFun := fun x ↦
        if hx : x = corner then OnePoint.infty else (⟨x, hx⟩ : DeletedTychonoffPlank)
      left_inv := fun x ↦ by cases x with
        | infty => simp
        | coe y =>
          have hy : (y : OnePoint OmegaOne × OnePoint ℕ) ≠ corner := y.property
          simp [hy]
      right_inv := fun x ↦ by by_cases hx : x = corner <;> simp [hx] }
  have hcont : Continuous eqv := by
    rw [continuous_def]
    intro U hU
    by_cases hc : corner ∈ U
    · rw [OnePoint.isOpen_iff_of_mem hc]
      refine ⟨hU.isClosed_compl.preimage continuous_subtypeVal, ?_⟩
      have hcomp : IsCompact Uᶜ := hU.isClosed_compl.isCompact
      have hsub : Subtype.val '' (Subtype.val ⁻¹' Uᶜ : Set DeletedTychonoffPlank) = Uᶜ := by
        ext x; constructor
        · rintro ⟨y, hy, rfl⟩; exact hy
        · intro hx
          exact ⟨⟨x, fun hxc ↦ hx (hxc ▸ hc)⟩, hx, rfl⟩
      exact Topology.IsInducing.subtypeVal.isCompact_iff.2 (hsub ▸ hcomp)
    · rw [OnePoint.isOpen_iff_of_notMem hc]
      exact hU.preimage continuous_subtypeVal
  let e : OnePoint DeletedTychonoffPlank ≃ₜ OnePoint OmegaOne × OnePoint ℕ :=
    hcont.homeoOfEquivCompactToT2
  exact TopologyByExample.CompactHausdorff.tychonoffPlank_not_radial
    ((Homeomorph.radialSpace_iff (e.trans TychonoffPlank.onePointHomeomorph)).1 hrad)

end TopologyByExample.OpenProblems.Solutions.TbeOp4932

end
end _Consolidated_024

-- Source: TbeOp4933.lean
section _Consolidated_025

/-!
# Thin wrapper for TBE-OP-4933
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4933

/-- Resolution of TbeOp4933 via `TopologyByExample.SpaceProperties.CofinitePowerCoherent`. -/
theorem disproved : ¬ FrontierMined.TransferCountablePowerCoherent := fun h ↦
  TopologyByExample.SpaceProperties.CofinitePowerCoherent.not_coherentSpace
    (h (CofiniteTopology ℕ)
      ⟨fun _ _ _ _ _ _ ↦ TopologyByExample.CofiniteTopology.isCompact _⟩)

end TopologyByExample.OpenProblems.Solutions.TbeOp4933

end
end _Consolidated_025

-- Source: TbeOp4935.lean
section _Consolidated_026

/-!
# TBE-OP-4935: a countably paracompact space whose countable power is not countably paracompact

We disprove `FrontierMined.TransferCountablePowerCountablyParacompact`. The Sorgenfrey line is
paracompact, but its countable power contains the Sorgenfrey plane as a closed retract (the
first two coordinates), and the Sorgenfrey plane is not countably paracompact. Countable
paracompactness passes to closed subspaces. The argument is elementary given the failure for
the Sorgenfrey plane; it was proposed by OpenAI's Codex. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4935

open scoped SorgenfreyLine

/-- Countable paracompactness fails to be preserved by countable powers. -/
theorem disproved : ¬ FrontierMined.TransferCountablePowerCountablyParacompact := by
  intro h
  have : ParacompactSpace ℝₗ := paracompactSpace_of_regularSpace_of_lindelofSpace
  have : CountablyParacompactSpace (ℕ → ℝₗ) := h ℝₗ inferInstance
  let e (p : ℝₗ × ℝₗ) (n : ℕ) := if n = 0 then p.1 else p.2
  let r (f : ℕ → ℝₗ) := (f 0, f 1)
  have he : Continuous e := continuous_pi fun n ↦ by
    by_cases hn : n = 0
    · simpa [e, hn] using (continuous_fst : Continuous (Prod.fst : ℝₗ × ℝₗ → ℝₗ))
    · simpa [e, hn] using (continuous_snd : Continuous (Prod.snd : ℝₗ × ℝₗ → ℝₗ))
  have hr : Continuous r := (continuous_apply 0).prodMk (continuous_apply 1)
  have hleft : Function.LeftInverse r e := fun _ ↦ rfl
  exact SorgenfreyLine.not_countablyParacompactSpace_prod
    (hleft.isClosedEmbedding hr he).countablyParacompactSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp4935

end
end _Consolidated_026

-- Source: TbeOp4936.lean
section _Consolidated_027

/-!
# Thin wrapper for TBE-OP-4936
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4936

/-- Resolution of TbeOp4936 via `TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc`. -/
theorem disproved : ¬ OpenProblems.FrontierMined.TransferCountablePowerReflectsArcConnected :=
  fun h ↦ not_injectivelyPathConnectedSpace_lineWithOrigins (ι := Bool)
    (@ArcConnectedSpace.injectivelyPathConnectedSpace _ _
      (h _ TopologyByExample.SpaceProperties.LineTwoOriginsPowerArc.arcConnectedSpace))

end TopologyByExample.OpenProblems.Solutions.TbeOp4936

end
end _Consolidated_027

-- Source: TbeOp4938.lean
section _Consolidated_028

/-!
# Thin wrapper for TbeOp4938 importing `TopologyByExample.Theorems.SpaceProperties.NatProdOpcHomeo`
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4938

/-- Resolution of TbeOp4938 via `TopologyByExample.SpaceProperties.NatProdOpcHomeo`. -/
public theorem disproved : ¬ FrontierMined.TransferProductCompactOpenHomeoGroup := fun h ↦
  TopologyByExample.SpaceProperties.NatProdOpcHomeo.not_compactOpenHomeoGroup
    (h ℕ (OnePoint ℕ) HomeoGroups.discrete_compactOpenHomeoGroup
      HomeoGroups.compact_t2_compactOpenHomeoGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp4938

end
end _Consolidated_028

-- Source: TbeOp4939.lean
section _Consolidated_029

/-!
# Solution wrapper for `TbeOp4939`

The space construction and property proofs live in
`TopologyByExample.Spaces.NovakCofiniteExtension`.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4939

open TopologyByExample.Spaces.NovakCofiniteExtension in
/-- Binary products do not preserve countable metacompactness. -/
theorem disproved : ¬ FrontierMined.TransferProductCountablyMetacompact :=
  fun h ↦ not_countablyMetacompactSpace_square (h Space Space inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4939

end
end _Consolidated_029

-- Source: TbeOp4940.lean
section _Consolidated_030

/-!
# Thin wrapper for TbeOp4940 importing `TopologyByExample.Theorems.SpaceProperties.OpcSumNatHomeo`
-/

@[expose] public section

open TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4940

/-- Resolution of TbeOp4940 via `TopologyByExample.SpaceProperties.OpcSumNatHomeo`. -/
public theorem disproved : ¬ FrontierMined.TransferSumCompactOpenHomeoGroup := fun h ↦
  TopologyByExample.SpaceProperties.OpcSumNatHomeo.not_compactOpenHomeoGroup
    (h (OnePoint ℕ) ℕ HomeoGroups.compact_t2_compactOpenHomeoGroup
      HomeoGroups.discrete_compactOpenHomeoGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp4940

end
end _Consolidated_030

-- Source: TbeOp4941.lean
section _Consolidated_031

/-!
# TBE-OP-4941: open homeomorphism orbits pass to a summand

We prove `TransferSumReflectsOpenOrbits`: if every `Homeo(X ⊕ Y)`-orbit is open, then every
`Homeo(X)`-orbit is open. More generally, a clopen subspace `C` of a space `Z` with open orbits
has open orbits. Orbits of `Z` partition `Z`, so each is clopen. If `x, y ∈ C` lie in one
`Z`-orbit, some homeomorphism of `C` sends `x` to `y`: when a clopen set separates `x` from a
point of `D = C ∩ orbit(x)`, an involution that exchanges two disjoint clopen pieces of `C` by
an ambient homeomorphism (directly, or composed through a third point) does it; otherwise every
clopen set meeting `D` contains `D`, an ambient homeomorphism taking `x` to `y` maps `D` onto
itself, and it is used on `D` and the identity elsewhere. This removes the summand-invariance
hypothesis of `HomeoGroups.sum_openOrbits_reflects_of_inv`. The argument is elementary.

The construction and the proof were found and formalized by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean. No published source recording this
answer was checked; the result is not claimed as new and may well be known.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4941

variable {X : Type*} [TopologicalSpace X] {C : Set X}

/-- On a clopen invariant subset use the given homeomorphism, and elsewhere use the identity. -/
private theorem localize (h : X ≃ₜ X) {D : Set X} (hD : IsClopen D) (hDC : D ⊆ C)
    (hinv : ∀ t, t ∈ D ↔ h t ∈ D) {x y : C} (hx : ↑x ∈ D) (hxy : h x = y) :
    ∃ k : C ≃ₜ C, k x = y := by
  classical
  have hsym t : h.symm t ∈ D ↔ t ∈ D := by simpa using hinv (h.symm t)
  let k : X ≃ₜ X :=
    { toFun := D.piecewise h id
      invFun := D.piecewise h.symm id
      left_inv := fun t ↦ by
        by_cases ht : t ∈ D <;> simp [piecewise, ht, (hinv t).1]
      right_inv := fun t ↦ by
        by_cases ht : t ∈ D <;> simp [piecewise, ht, hsym]
      continuous_toFun := h.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id
      continuous_invFun := h.symm.continuous.piecewise (by simp [hD.frontier_eq]) continuous_id }
  have hC (t : X) : t ∈ C ↔ k t ∈ C := by
    change t ∈ C ↔ D.piecewise h id t ∈ C
    by_cases ht : t ∈ D
    · simp [piecewise, ht, hDC ht, hDC ((hinv t).1 ht)]
    · simp [piecewise, ht]
  exact ⟨k.subtype hC, Subtype.ext (by change D.piecewise h id x = ↑y; simp [piecewise, hx, hxy])⟩

/-- An ambient motion between clopen-separated points can be performed inside the patch. -/
private theorem exchange (hC : IsClopen C) {x y : C} (h : X ≃ₜ X) (hxy : h x = y)
    {S : Set X} (hS : IsClopen S) (hx : ↑x ∈ S) (hy : ↑y ∉ S) :
    ∃ k : C ≃ₜ C, k x = y := by
  classical
  let U := (C ∩ S) ∩ h ⁻¹' (C ∩ Sᶜ)
  let V := h.symm ⁻¹' U
  have hU : IsClopen U := (hC.inter hS).inter ((hC.inter hS.compl).preimage h.continuous)
  have hV : IsClopen V := hU.preimage h.symm.continuous
  have hxU : ↑x ∈ U := ⟨⟨x.property, hx⟩, by simpa [hxy] using And.intro y.property hy⟩
  have hUV (t : X) (ht : t ∈ V) : t ∈ C ∩ Sᶜ := by
    have H : h (h.symm t) ∈ C ∩ Sᶜ := ht.2
    simpa using H
  have disj (t : X) (ht : t ∈ V) : t ∉ U := fun hu ↦ (hUV t ht).2 hu.1.2
  have move (t : X) (ht : t ∈ U) : h t ∈ V := by simpa [V] using ht
  let f := U.piecewise h (V.piecewise h.symm id)
  have cont : Continuous f := h.continuous.piecewise (by simp [hU.frontier_eq])
    (h.symm.continuous.piecewise (by simp [hV.frontier_eq]) continuous_id)
  have invol (t : X) : f (f t) = t := by
    by_cases hu : t ∈ U
    · simp [f, piecewise, hu, disj _ (move _ hu), move _ hu]
    by_cases hv : t ∈ V
    · have hv' : h.symm t ∈ U := hv
      simp [f, piecewise, hu, hv, hv']
    · simp [f, piecewise, hu, hv]
  let k : X ≃ₜ X := ⟨⟨f, f, invol, invol⟩, cont, cont⟩
  have invC (t : X) : t ∈ C ↔ k t ∈ C := by
    change t ∈ C ↔ f t ∈ C
    by_cases hu : t ∈ U
    · simp [f, hu, hu.1.1, (hUV _ (move _ hu)).1]
    by_cases hv : t ∈ V
    · have hv' : h.symm t ∈ U := hv
      simp [f, piecewise, hu, hv, (hUV _ hv).1, hv'.1.1]
    · simp [f, piecewise, hu, hv]
  exact ⟨k.subtype invC, Subtype.ext (by change f x = ↑y; simp [f, hxU, hxy])⟩

private abbrev orbit (x : X) : Set X := {y | ∃ h : X ≃ₜ X, h x = y}

private theorem orbit_clopen [OpenOrbitsSpace X] (x : X) : IsClopen (orbit x) := by
  refine ⟨isOpen_compl_iff.mp ?_, OpenOrbitsSpace.out x⟩
  apply isOpen_iff_mem_nhds.mpr
  intro y hy
  refine Filter.mem_of_superset ((OpenOrbitsSpace.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
  rintro z ⟨h, rfl⟩ ⟨g, hg⟩
  exact hy ⟨g.trans h.symm, by simp [hg]⟩

/-- The part of an ambient orbit in a clopen patch lies in a single orbit of the patch. -/
private theorem restrictOrbit [OpenOrbitsSpace X] (hC : IsClopen C) (x y : C)
    (hy : ↑y ∈ orbit (x : X)) : ∃ k : C ≃ₜ C, k x = y := by
  classical
  let D := C ∩ orbit (x : X)
  have hD : IsClopen D := hC.inter (orbit_clopen _)
  have hxD : ↑x ∈ D := ⟨x.property, Homeomorph.refl X, rfl⟩
  have hyD : ↑y ∈ D := ⟨y.property, hy⟩
  obtain ⟨h, hxy⟩ := hy
  by_cases split : ∃ (S : Set X) (z : X), IsClopen S ∧ z ∈ D ∧ ↑x ∈ S ∧ z ∉ S
  · obtain ⟨S, z, hS, hzD, hxS, hzS⟩ := split
    by_cases hyS : ↑y ∈ S
    · obtain ⟨g, hg⟩ := hzD.2
      let z' : C := ⟨z, hzD.1⟩
      obtain ⟨a, ha⟩ := exchange (x := x) (y := z') hC g hg hS hxS hzS
      obtain ⟨b, hb⟩ := exchange (x := y) (y := z') hC (h.symm.trans g)
        (by simp [← hxy, hg, z']) hS hyS hzS
      exact ⟨a.trans b.symm, by simp [ha, ← hb]⟩
    · exact exchange hC h hxy hS hxS hyS
  · have all_mem {S : Set X} (hs : IsClopen S) (hxS : ↑x ∈ S) : D ⊆ S := by
      intro z hz
      by_contra h
      exact split ⟨S, z, hs, hz, hxS, h⟩
    have same {S : Set X} (hs : IsClopen S) (hyS : ↑y ∈ S) : ↑x ∈ S := by
      by_contra hxS
      exact (all_mem hs.compl hxS hyD) hyS
    have forward : D ⊆ h ⁻¹' D := all_mem (hD.preimage h.continuous) (by simpa [hxy] using hyD)
    have backward : D ⊆ h.symm ⁻¹' D := all_mem (hD.preimage h.symm.continuous)
      (same (hD.preimage h.symm.continuous) (by simpa [← hxy] using hxD))
    exact localize h hD inter_subset_left
      (fun t ↦ ⟨fun ht ↦ forward ht, fun ht ↦ by simpa using backward ht⟩) hxD hxy

private theorem clopen_openOrbits [OpenOrbitsSpace X] (hC : IsClopen C) : OpenOrbitsSpace C := by
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr fun y ⟨h, hxy⟩ ↦ ?_⟩
  have ho := (orbit_clopen (y : X)).isOpen.preimage (continuous_subtypeVal (p := (· ∈ C)))
  refine Filter.mem_of_superset (ho.mem_nhds (x := y) ⟨Homeomorph.refl X, rfl⟩) ?_
  intro z hz
  obtain ⟨k, hk⟩ := restrictOrbit hC y z hz
  exact ⟨h.trans k, by simp [hxy, hk]⟩

/-- Open homeomorphism orbits of a topological sum reflect to its left summand. -/
theorem proved : FrontierMined.TransferSumReflectsOpenOrbits := by
  intro X Y _ _ _
  exact (Homeomorph.openOrbitsSpace_iff (IsOpenEmbedding.inl (Y := Y)).isEmbedding.toHomeomorph).mpr
    (clopen_openOrbits isClopen_range_inl)

end TopologyByExample.OpenProblems.Solutions.TbeOp4941

end
end _Consolidated_031

-- Source: TbeOp4856.lean
section _Consolidated_032

/-!
# TBE-OP-4856: a metrizable zero-dimensional space need not be linearly orderable

We disprove `SharpnessMetrizableZdLinearlyOrderable`. The counterexample is Kulesza's space, a
subspace of the countable power of `ω₁`: it is metrizable and has a clopen base, but two of its
disjoint closed sets are separated by no clopen set. Every linearly ordered space with a clopen
base separates any two disjoint closed sets by a clopen set (Herrlich's lemma), so Kulesza's space
carries no linear order inducing its topology. See the files in
`TopologyByExample.OpenProblems.Solutions.Kulesza`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4856

open TopologyByExample.OpenProblems.Solutions.Kulesza

/-- **TBE-OP-4856** fails: Kulesza's space is metrizable and zero-dimensional but not linearly
orderable. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessMetrizableZdLinearlyOrderable := by
  intro h
  obtain ⟨o, ho⟩ := h KuleszaSpace metrizableSpace zeroDimensionalSpace
  exact not_clopenSeparated
    (@clopenSeparated_of_orderTopology KuleszaSpace _ o ho zeroDimensionalSpace)

end TopologyByExample.OpenProblems.Solutions.TbeOp4856

end
end _Consolidated_032

-- Source: TbeOp4852.lean
section _Consolidated_033

/-!
# Radial ccc Hausdorff spaces can have more than continuum many points

Problem TBE-OP-4852 asks whether compactness can be dropped from the theorem of Arhangel'skiĭ and
Šapirovskiĭ that a compact Hausdorff radial space with the countable chain condition has at most
`𝔠` points. It cannot: there is a Hausdorff, radial (indeed Fréchet–Urysohn), ccc space with
`2^𝔠` points.

The counterexample is the σ-product of the Cantor cube `Set ℝ → Bool`: the subspace of points
with only finitely many coordinates equal to `true`. It is Hausdorff as a subspace of a product
of discrete spaces, and it has the countable chain condition because it is dense in the Cantor
cube, which has it. It is a Fréchet–Urysohn space: if `x` lies in the closure of `A`, choose
recursively points of `A` agreeing with `x` on the support of `x` and on the supports of all
earlier choices; each coordinate of the resulting sequence is eventually that of `x`. The
points with a single `true` coordinate show that it has at least `2^𝔠` points, and that every
basis has at least `2^𝔠` members, since a basic neighbourhood of the point with only the
coordinate `i` true, chosen inside the open set where coordinate `i` is true, determines `i`.
See `TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4852

open TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

/-- **TBE-OP-4852** is false: a Hausdorff radial space with the countable chain condition
can have more than `𝔠` points. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessCompactT2RadialCccCardLeCDropCompact :=
  fun h ↦ not_cardinalityAtMostContinuum
    (h (SigmaProduct (Set ℝ)) inferInstance CompactHausdorff.frechetUrysohn_radial ccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp4852

end
end _Consolidated_033

-- Source: TbeOp4859.lean
section _Consolidated_034

/-!
# Countably tight ccc Hausdorff spaces can have weight above the continuum

Problem TBE-OP-4859 asks whether compactness can be dropped from Šapirovskiĭ's theorem that a
compact Hausdorff ccc space of countable tightness has weight at most `𝔠`. It cannot: there is a
Hausdorff ccc space of countable tightness (indeed Fréchet–Urysohn) whose weight is `2^𝔠`.

The counterexample is the σ-product of the Cantor cube `Set ℝ → Bool`: the subspace of points
with only finitely many coordinates equal to `true`. It is Hausdorff as a subspace of a product
of discrete spaces, and it has the countable chain condition because it is dense in the Cantor
cube, which has it. It is a Fréchet–Urysohn space: if `x` lies in the closure of `A`, choose
recursively points of `A` agreeing with `x` on the support of `x` and on the supports of all
earlier choices; each coordinate of the resulting sequence is eventually that of `x`. The
points with a single `true` coordinate show that it has at least `2^𝔠` points, and that every
basis has at least `2^𝔠` members, since a basic neighbourhood of the point with only the
coordinate `i` true, chosen inside the open set where coordinate `i` is true, determines `i`.
See `TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4859

open TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

/-- **TBE-OP-4859** is false: a Hausdorff countably tight space with the countable chain
condition can have weight greater than `𝔠`. -/
theorem disproved : ¬
    TopologyByExample.OpenProblems.FrontierMined.SharpnessT2CountablyTightCccWeightLeCDropCompact :=
  fun h ↦ not_weightAtMostContinuum
    (h (SigmaProduct (Set ℝ)) inferInstance CompactHausdorff.sequential_countablyTight ccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp4859

end
end _Consolidated_034

-- Source: TbeOp4860.lean
section _Consolidated_035

/-!
# Fréchet–Urysohn ccc Hausdorff spaces can have more than continuum many points

Problem TBE-OP-4860 asks whether every Hausdorff Fréchet–Urysohn space with the countable chain
condition has at most `𝔠` points, as compact ones do. It does not: there is a Hausdorff
Fréchet–Urysohn ccc space with `2^𝔠` points.

The counterexample is the σ-product of the Cantor cube `Set ℝ → Bool`: the subspace of points
with only finitely many coordinates equal to `true`. It is Hausdorff as a subspace of a product
of discrete spaces, and it has the countable chain condition because it is dense in the Cantor
cube, which has it. It is a Fréchet–Urysohn space: if `x` lies in the closure of `A`, choose
recursively points of `A` agreeing with `x` on the support of `x` and on the supports of all
earlier choices; each coordinate of the resulting sequence is eventually that of `x`. The
points with a single `true` coordinate show that it has at least `2^𝔠` points, and that every
basis has at least `2^𝔠` members, since a basic neighbourhood of the point with only the
coordinate `i` true, chosen inside the open set where coordinate `i` is true, determines `i`.
See `TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4860

open TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

/-- **TBE-OP-4860** is false: a Hausdorff Fréchet–Urysohn space with the countable chain
condition can have more than `𝔠` points. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessT2FrechetCccCardLeCDropCompact :=
  fun h ↦ not_cardinalityAtMostContinuum
    (h (SigmaProduct (Set ℝ)) inferInstance inferInstance ccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp4860

end
end _Consolidated_035

-- Source: TbeOp4934.lean
section _Consolidated_036

/-!
# TBE-OP-4934: the countable power of a Baire space need not be Baire

Problem TBE-OP-4934 (`FrontierMined.TransferCountablePowerBaire`) asks whether `ℕ → X` is a
Baire space whenever `X` is. The answer is no, in ZFC.

J. van Mill and R. Pol, *The Baire category theorem in products of linear spaces and topological
groups*, Topology Appl. 22 (1986), 267–282 (read), record in their introduction that the question
whether a product of two Baire spaces is Baire was answered in the negative by P. E. Cohen using
forcing, that work of J. C. Oxtoby and M. R. Krom gives two such spaces under the Continuum
Hypothesis, and that W. G. Fleissner and K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978),
229–240, obtained direct constructions and in addition constructed a single Baire space whose square
is not Baire. Since the square of a space is an open continuous image of its countable power, this
answers the question. The Fleissner–Kunen paper itself was not read; the argument below, through
stationary subsets of `ω₁`, was worked out by the agents and is not claimed as new.

## The proof

* Ulam's partition gives a stationary set `S ⊆ ω₁` whose complement is also stationary
  (`FirstCountableCorsonNonEberlein.exists_ulam_partition`, already in the library).
* For a stationary `S`, the space of sequences in the discrete `ω₁` whose supremum lies in `S`
  is a Baire space (`StationaryBaire.baireSpace_supSpace`).
* For disjoint unbounded `S` and `T`, the product of the two sequence spaces is not Baire. So
  the countable power of their disjoint sum is not Baire (`StationaryBaire.not_baireSpace_pi_sum`).
* The disjoint sum is Baire (`baireSpace_sum_iff`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4934

open StationaryBaire FirstCountableCorsonNonEberlein

/-- There is a Baire space `X : Type` whose countable power `ℕ → X` is not a Baire space: the
negation of `FrontierMined.TransferCountablePowerBaire`. -/
theorem disproved : ¬ FrontierMined.TransferCountablePowerBaire := by
  intro h
  obtain ⟨B, A, hB, hA, hdisj, -⟩ := exists_ulam_partition
  have hBc : FirstCountableCorsonNonEberlein.IsStationary Bᶜ := fun C hC ↦
    (hA 0 C hC).mono (inter_subset_inter_right _ fun _ hx ↦ disjoint_left.1 (hdisj 0).symm hx)
  have hX : BaireSpace (SupSpace B ⊕ SupSpace Bᶜ) :=
    baireSpace_sum_iff.2 ⟨baireSpace_supSpace hB, baireSpace_supSpace hBc⟩
  exact not_baireSpace_pi_sum (unbounded_of_isStationary hB) (unbounded_of_isStationary hBc)
    disjoint_compl_right (h _ hX)

end TopologyByExample.OpenProblems.Solutions.TbeOp4934

end
end _Consolidated_036

-- Source: TbeOp4937.lean
section _Consolidated_037

/-!
# TBE-OP-4937: the product of two Baire spaces need not be Baire

Problem TBE-OP-4937 (`FrontierMined.TransferProductBaire`) asks whether `X × Y` is a Baire space
whenever `X` and `Y` are. The answer is no, in ZFC.

J. van Mill and R. Pol, *The Baire category theorem in products of linear spaces and topological
groups*, Topology Appl. 22 (1986), 267–282 (read), record in their introduction that this question
was answered in the negative by P. E. Cohen using forcing, that work of J. C. Oxtoby and
M. R. Krom gives two such spaces under the Continuum Hypothesis, and that W. G. Fleissner and
K. Kunen, *Barely Baire spaces*, Fund. Math. 101 (1978), 229–240, obtained direct constructions;
van Mill and Pol themselves construct two Baire linear subspaces of a non-separable complete linear
space whose product is not Baire. The Fleissner–Kunen paper itself was not read; the argument
below, through stationary subsets of `ω₁`, was worked out by the agents and is not claimed as new.

## The proof

* Ulam's partition gives a stationary set `S ⊆ ω₁` whose complement is also stationary
  (`FirstCountableCorsonNonEberlein.exists_ulam_partition`, already in the library).
* For a stationary `S`, the space of sequences in the discrete `ω₁` whose supremum lies in `S`
  is a Baire space (`StationaryBaire.baireSpace_supSpace`).
* For disjoint unbounded `S` and `T`, the product of the two sequence spaces is not Baire
  (`StationaryBaire.not_baireSpace_prod`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4937

open StationaryBaire FirstCountableCorsonNonEberlein

/-- There are Baire spaces `X Y : Type` whose product `X × Y` is not a Baire space: the negation
of `FrontierMined.TransferProductBaire`. -/
theorem disproved : ¬ FrontierMined.TransferProductBaire := by
  intro h
  obtain ⟨B, A, hB, hA, hdisj, -⟩ := exists_ulam_partition
  have hBc : FirstCountableCorsonNonEberlein.IsStationary Bᶜ := fun C hC ↦
    (hA 0 C hC).mono (inter_subset_inter_right _ fun _ hx ↦ disjoint_left.1 (hdisj 0).symm hx)
  exact not_baireSpace_prod (unbounded_of_isStationary hB) (unbounded_of_isStationary hBc)
    disjoint_compl_right (h _ _ (baireSpace_supSpace hB) (baireSpace_supSpace hBc))

end TopologyByExample.OpenProblems.Solutions.TbeOp4937

end
end _Consolidated_037
